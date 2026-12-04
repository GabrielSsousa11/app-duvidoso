import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../dashboard/domain/missions.dart';
import '../../gamification/data/gamification_repository.dart';
import '../../gamification/domain/streak.dart';
import '../data/routine_repository.dart';

class _HygieneData {
  _HygieneData(this.logs, this.statusByDay);
  final List<HygieneLog> logs;
  final Map<String, DayStatus> statusByDay;
}

final _hygieneMonthProvider = FutureProvider.family<_HygieneData, DateTime>((ref, month) async {
  ref.watch(routineItemsProvider);
  ref.watch(todaySnapshotProvider);
  final repo = ref.watch(routineRepositoryProvider);
  final first = DateTime(month.year, month.month, 1);
  final last = DateTime(month.year, month.month + 1, 0);
  final items = (await repo.items()).map(toSpec).toList();
  final comps = await repo.completions(dayKey(first), dayKey(last));
  final byDay = <String, Map<String, String>>{};
  for (final c in comps) {
    byDay.putIfAbsent(c.dayKey, () => {})[c.taskKey] = c.status;
  }
  final pauses = await ref.watch(gamificationRepositoryProvider).pauses();
  final status = <String, DayStatus>{};
  for (var d = first; !d.isAfter(last); d = DateTime(d.year, d.month, d.day + 1)) {
    status[dayKey(d)] = hygieneDayStatus(
      day: d,
      routine: items,
      completionStatusByKey: byDay[dayKey(d)] ?? const {},
      paused: GamificationRepository.isPaused(pauses, d),
    );
  }
  final logs = await repo.hygieneLogs(DateTime(month.year, month.month - 1, 1), DateTime(month.year, month.month + 1, 1));
  return _HygieneData(logs, status);
});

final _pausesProvider = StreamProvider((ref) => ref.watch(gamificationRepositoryProvider).watchPauses());

class HygieneScreen extends ConsumerStatefulWidget {
  const HygieneScreen({super.key});
  @override
  ConsumerState<HygieneScreen> createState() => _HygieneScreenState();
}

class _HygieneScreenState extends ConsumerState<HygieneScreen> {
  late DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final streak = ref.watch(hygieneStreakProvider).value;
    final data = ref.watch(_hygieneMonthProvider(_month));
    final pauses = ref.watch(_pausesProvider).value ?? const [];
    final paused = pauses.any((p) => p.endDay == null);
    return Scaffold(
      appBar: AppBar(title: const Text('Higiene bucal')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/hygiene/timer'),
        icon: const Icon(Icons.timer_rounded),
        label: const Text('Cronômetro'),
      ),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 100), children: [
        SectionCard(
          child: Row(children: [
            FlameBadge(days: streak?.current ?? 0, milestoneIndex: streak?.milestoneIndex ?? -1, size: 72),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${streak?.current ?? 0} dias de sequência', style: t.textTheme.titleLarge),
                Text('Recorde: ${streak?.best ?? 0} dias', style: t.textTheme.bodySmall),
                if (streak?.nextMilestone != null)
                  Text('Próximo marco: ${streak!.nextMilestone} dias', style: t.textTheme.bodySmall),
                const SizedBox(height: 6),
                Wrap(spacing: 4, runSpacing: 4, children: [
                  for (final m in streakMilestones)
                    InfoPill(
                      label: '$m',
                      color: (streak?.best ?? 0) >= m ? OrthoColors.flame : t.colorScheme.outline,
                    ),
                ]),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: paused ? 'Sequência em pausa' : 'Pausa justificada',
          icon: Icons.pause_circle_rounded,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(paused
                ? 'Os dias em pausa não quebram nem somam à sequência. Retome quando quiser.'
                : 'Precisa de uma pausa (viagem, orientação do ortodontista, saúde)? Sua sequência fica protegida.'),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: paused
                  ? FilledButton(onPressed: () => ref.read(gamificationRepositoryProvider).endPause(), child: const Text('Retomar'))
                  : OutlinedButton(onPressed: () => _pause(context), child: const Text('Pausar')),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Calendário de higiene',
          icon: Icons.calendar_view_month_rounded,
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(
                tooltip: 'Mês anterior',
                onPressed: () => setState(() => _month = DateTime(_month.year, _month.month - 1)),
                icon: const Icon(Icons.chevron_left)),
            Text(DateFormat('MMM yyyy', 'pt_BR').format(_month)),
            IconButton(
                tooltip: 'Próximo mês',
                onPressed: () => setState(() => _month = DateTime(_month.year, _month.month + 1)),
                icon: const Icon(Icons.chevron_right)),
          ]),
          child: AsyncView<_HygieneData>(
            value: data,
            loading: const Skeleton(height: 220),
            data: (d) => Column(children: [
              _MonthGrid(month: _month, status: d.statusByDay),
              const SizedBox(height: 8),
              Wrap(spacing: 12, children: const [
                _Legend(color: OrthoColors.emerald, label: 'Completo'),
                _Legend(color: OrthoColors.gold, label: 'Parcial/pendente'),
                _Legend(color: OrthoColors.blue, label: 'Pausa'),
              ]),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        data.when(
          data: (d) => _Consistency(logs: d.logs, status: d.statusByDay),
          loading: () => const SizedBox.shrink(),
          error: (_, _) => const SizedBox.shrink(),
        ),
        const SizedBox(height: 12),
        const ClinicalNotice(
            text: 'Siga a frequência de higiene orientada pelo seu ortodontista. Mais não é melhor: escovação excessiva ou com força pode prejudicar gengivas e dentes.'),
      ]),
    );
  }

  Future<void> _pause(BuildContext context) async {
    final ctrl = TextEditingController();
    final r = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Pausar sequência'),
        content: TextField(controller: ctrl, decoration: const InputDecoration(labelText: 'Motivo')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(c, ctrl.text.trim()), child: const Text('Pausar')),
        ],
      ),
    );
    if (r != null && r.isNotEmpty) await ref.read(gamificationRepositoryProvider).startPause(r);
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});
  final Color color;
  final String label;
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ]);
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({required this.month, required this.status});
  final DateTime month;
  final Map<String, DayStatus> status;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final first = DateTime(month.year, month.month, 1);
    final days = DateTime(month.year, month.month + 1, 0).day;
    final offset = first.weekday - 1;
    final today = dayKey(DateTime.now());
    return Column(children: [
      Row(children: [
        for (final d in ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'])
          Expanded(child: Center(child: Text(d, style: t.textTheme.labelSmall))),
      ]),
      const SizedBox(height: 4),
      GridView.count(
        crossAxisCount: 7,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (var i = 0; i < offset; i++) const SizedBox.shrink(),
          for (var d = 1; d <= days; d++)
            Builder(builder: (_) {
              final date = DateTime(month.year, month.month, d);
              final k = dayKey(date);
              final s = status[k];
              final future = date.isAfter(DateTime.now());
              final color = future
                  ? Colors.transparent
                  : switch (s) {
                      DayStatus.complete => OrthoColors.emerald,
                      DayStatus.incomplete => OrthoColors.gold.withValues(alpha: .7),
                      DayStatus.paused => OrthoColors.blue.withValues(alpha: .6),
                      _ => Colors.transparent,
                    };
              return Semantics(
                label: '$d: ${s?.name ?? ''}',
                child: Container(
                  margin: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: k == today ? Border.all(color: t.colorScheme.primary, width: 2) : null,
                  ),
                  alignment: Alignment.center,
                  child: Text('$d',
                      style: t.textTheme.labelSmall?.copyWith(
                          color: color == Colors.transparent ? t.colorScheme.onSurface : Colors.white, fontWeight: FontWeight.w700)),
                ),
              );
            }),
        ],
      ),
    ]);
  }
}

class _Consistency extends StatelessWidget {
  const _Consistency({required this.logs, required this.status});
  final List<HygieneLog> logs;
  final Map<String, DayStatus> status;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final past = status.entries.where((e) => !parseDayKey(e.key).isAfter(DateTime.now()));
    final scheduled = past.where((e) => e.value == DayStatus.complete || e.value == DayStatus.incomplete).length;
    final complete = past.where((e) => e.value == DayStatus.complete).length;
    final weekAgo = DateTime.now().subtract(const Duration(days: 7));
    final week = logs.where((l) => l.at.isAfter(weekAgo)).toList();
    int count(RoutineKind k) => week.where((l) => l.type == k.name).length;
    final timed = week.where((l) => l.durationSeconds != null).toList();
    final avg = timed.isEmpty ? null : timed.map((l) => l.durationSeconds!).reduce((a, b) => a + b) ~/ timed.length;
    return SectionCard(
      title: 'Consistência',
      icon: Icons.query_stats_rounded,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          ProgressRing(
            value: scheduled == 0 ? 0 : complete / scheduled,
            size: 72,
            center: Text(scheduled == 0 ? '–' : '${(complete / scheduled * 100).round()}%', style: t.textTheme.titleMedium),
          ),
          const SizedBox(width: 16),
          Expanded(child: Text('$complete de $scheduled dias do mês com a rotina de higiene completa.')),
        ]),
        const Divider(height: 24),
        Text('Últimos 7 dias', style: t.textTheme.titleSmall),
        const SizedBox(height: 6),
        Text('Escovações: ${count(RoutineKind.brushing)} · Fio dental: ${count(RoutineKind.floss)} · '
            'Interdental: ${count(RoutineKind.interdental)} · Aparelho: ${count(RoutineKind.deviceCleaning)}'),
        if (avg != null) Text('Tempo médio cronometrado: ${avg ~/ 60} min ${avg % 60} s'),
      ]),
    );
  }
}
