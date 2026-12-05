import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../adherence/data/adherence_service.dart';
import '../../adherence/domain/adherence_engine.dart';
import '../../adherence/presentation/adherence_charts.dart';
import '../../adherence/presentation/adherence_widgets.dart';
import '../../dashboard/presentation/dashboard_widgets.dart';
import '../../gamification/domain/achievements.dart';
import '../../gamification/presentation/achievement_visuals.dart';
import '../../gamification/presentation/celebration.dart';
import '../../security/services/sensitive_route_guard.dart';
import '../../wear/data/wear_repository.dart';
import '../../wear/domain/wear_calculator.dart';
import 'elastic_widgets.dart';

final _recentChangesProvider = StreamProvider<List<ElasticReplacement>>((ref) {
  final now = ref.watch(clockProvider)();
  return ref.watch(wearRepositoryProvider).watchReplacements(DateTime(now.year, now.month, now.day - 13));
});

const _originLabels = {
  'button': 'Botão',
  'notification': 'Notificação',
  'routine': 'Rotina',
  'manual': 'Registro manual',
};

/// Central de Elásticos: tempo de uso, trocas, histórico, calendário e medalhas.
/// Tempo de uso e frequência de troca são acompanhados separadamente.
class ElasticHistoryScreen extends ConsumerStatefulWidget {
  const ElasticHistoryScreen({super.key});
  @override
  ConsumerState<ElasticHistoryScreen> createState() => _ElasticHistoryScreenState();
}

class _ElasticHistoryScreenState extends ConsumerState<ElasticHistoryScreen> {
  int _period = 7;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final range = ref.watch(adherenceRangeProvider(_period == 7 ? 7 : 30));
    final month = ref.watch(adherenceRangeProvider(35));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Central de Elásticos'),
        actions: [
          IconButton(
            tooltip: 'Orientação dos elásticos',
            icon: const Icon(Icons.edit_note_rounded),
            onPressed: () => context.push('/prescription/elastics'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          const ElasticReplacementCard(showWhenEmpty: true),
          const SizedBox(height: 16),
          const _WearToday(),
          const SizedBox(height: 16),
          const WeeklyElasticChallengeCard(bottomSpacing: 16),
          SectionCard(
            title: 'Histórico de uso',
            icon: Icons.bar_chart_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 7, label: Text('Semana')),
                    ButtonSegment(value: 30, label: Text('Mês')),
                  ],
                  selected: {_period},
                  onSelectionChanged: (s) => setState(() => _period = s.first),
                ),
                const SizedBox(height: 12),
                AsyncView<List<DayAdherence>>(
                  value: range,
                  loading: const Skeleton(height: 180),
                  data: (days) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HoursBarChart(days: days, category: AdherenceCategory.elastics),
                      const SizedBox(height: 12),
                      _PeriodSummary(days: days),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionCard(
            title: 'Calendário de adesão',
            icon: Icons.calendar_month_rounded,
            child: AsyncView<List<DayAdherence>>(
              value: month,
              loading: const Skeleton(height: 200),
              data: (days) => AdherenceCalendar(days: days, category: AdherenceCategory.elastics),
            ),
          ),
          const SizedBox(height: 16),
          const _ChangesHistory(),
          const SizedBox(height: 16),
          const _PrescriptionDetails(),
          const SizedBox(height: 16),
          const _RelatedMedals(),
          const SizedBox(height: 12),
          Text(
            'Todos os registros são autorrelatados e servem para acompanhamento; não substituem a avaliação do ortodontista.',
            style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _PeriodSummary extends StatelessWidget {
  const _PeriodSummary({required this.days});
  final List<DayAdherence> days;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final cats = [for (final d in days) categoryIn(d, AdherenceCategory.elastics)];
    final measured = cats.where((c) => c != null && c.counts && c.input.hasRecords).toList();
    final avg = measured.isEmpty ? null : measured.map((c) => c!.percent!).reduce((a, b) => a + b) / measured.length;
    final noData = cats.where((c) => c != null && c.counts && !c.input.hasRecords).length;
    final met = measured.where((c) => c!.percent! >= 100).length;
    final hours = cats.whereType<CategoryResult>().fold<double>(0, (a, c) => a + c.input.registered);
    Widget stat(String label, String value) => Expanded(
      child: Column(
        children: [
          Text(value, style: t.textTheme.titleMedium),
          Text(label, textAlign: TextAlign.center, style: t.textTheme.labelSmall),
        ],
      ),
    );
    return Row(
      children: [
        stat('Média de adesão', avg == null ? '—' : '${avg.round()}%'),
        stat('Dias com meta', '$met'),
        stat('Horas registradas', fmtHours(hours)),
        stat('Sem registro', '$noData'),
      ],
    );
  }
}

class _WearToday extends ConsumerWidget {
  const _WearToday();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final open = ref.watch(openSessionsProvider).value ?? const [];
    final running = open.any((s) => s.kind == WearKind.elastics.name);
    final adherence = ref.watch(todayAdherenceProvider).value;
    final snap = ref.watch(todaySnapshotProvider).value;
    final cat = adherence == null ? null : categoryIn(adherence, AdherenceCategory.elastics);
    return SectionCard(
      title: 'Tempo de uso hoje',
      icon: Icons.timer_rounded,
      trailing: TextButton(onPressed: () => context.push('/wear/elastics'), child: const Text('Corrigir')),
      child: TickerBuilder(
        period: const Duration(seconds: 30),
        builder: (context) {
          final worn = snap?.wear[WearKind.elastics]?.worn ?? Duration.zero;
          final goal = (cat != null && cat.counts) ? cat.input.goal : null;
          final remaining = goal == null ? null : (goal - worn.inMinutes / 60).clamp(0, 24).toDouble();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(child: _big(context, 'Registrado', formatDurationShort(worn))),
                  Expanded(child: _big(context, 'Prescrito', goal == null ? '—' : fmtHours(goal))),
                  Expanded(child: _big(context, 'Restante', remaining == null ? '—' : fmtHours(remaining))),
                ],
              ),
              if (goal != null) ...[
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: ((worn.inMinutes / 60) / goal).clamp(0, 1).toDouble(),
                    minHeight: 10,
                    color: OrthoColors.elasticOrange,
                    backgroundColor: OrthoColors.elasticOrange.withValues(alpha: .14),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () async {
                        haptic(ref);
                        final repo = ref.read(wearRepositoryProvider);
                        if (running) {
                          await repo.stop(WearKind.elastics);
                          final o = await ref.read(routineEngineProvider).checkDay(ref.read(clockProvider)());
                          if (context.mounted) await celebrate(context, ref, o);
                        } else {
                          await repo.start(WearKind.elastics);
                        }
                      },
                      icon: Icon(running ? Icons.pause_rounded : Icons.play_arrow_rounded),
                      label: Text(running ? 'Pausar uso' : (worn > Duration.zero ? 'Retomar uso' : 'Iniciar uso')),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                running ? 'Em uso — o tempo continua contando mesmo com o app fechado.' : 'Pausar encerra o período atual; retomar inicia outro. Períodos sobrepostos não são contados em dobro.',
                style: t.textTheme.bodySmall,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _big(BuildContext context, String label, String value) {
    final t = Theme.of(context);
    return Column(
      children: [
        FittedBox(child: Text(value, style: t.textTheme.headlineSmall)),
        Text(label, style: t.textTheme.labelSmall),
      ],
    );
  }
}

class _ChangesHistory extends ConsumerWidget {
  const _ChangesHistory();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final list = ref.watch(_recentChangesProvider).value ?? const [];
    final byDay = <String, List<ElasticReplacement>>{};
    for (final r in list) {
      byDay.putIfAbsent(dayKey(r.at.toLocal()), () => []).add(r);
    }
    return SectionCard(
      title: 'Trocas registradas (14 dias)',
      icon: Icons.history_rounded,
      trailing: IconButton(
        tooltip: 'Registrar troca em outro horário',
        icon: const Icon(Icons.more_time_rounded),
        onPressed: () => _addManual(context, ref),
      ),
      child: list.isEmpty
          ? const Text('Nenhuma troca registrada nos últimos 14 dias.')
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final e in byDay.entries) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 2),
                    child: Text(
                      '${DateFormat("EEEE, dd/MM", 'pt_BR').format(parseDayKey(e.key))} · ${e.value.length} troca(s)',
                      style: t.textTheme.labelLarge,
                    ),
                  ),
                  for (final r in e.value)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.autorenew_rounded, color: OrthoColors.elasticOrange),
                      title: Text(hhmm(r.at)),
                      subtitle: Text(
                        [
                          _originLabels[r.origin] ?? r.origin,
                          if (r.xpKey != null) '+15 XP',
                          'autorrelatado',
                        ].join(' · '),
                      ),
                      trailing: IconButton(
                        tooltip: 'Excluir registro',
                        icon: const Icon(Icons.delete_outline_rounded),
                        onPressed: () async {
                          final ok = await confirmDialog(
                            context,
                            title: 'Excluir esta troca?',
                            message: 'O registro sai do histórico. O XP já concedido não é recalculado.',
                          );
                          if (!ok || !context.mounted) return;
                          final id = await confirmIdentity(
                            context,
                            reason: 'Confirme sua identidade para excluir o registro.',
                          );
                          if (!id) return;
                          await ref.read(wearRepositoryProvider).deleteReplacement(r.id);
                          if (context.mounted) showSnack(context, 'Registro excluído.');
                        },
                      ),
                    ),
                ],
              ],
            ),
    );
  }

  Future<void> _addManual(BuildContext context, WidgetRef ref) async {
    final now = ref.read(clockProvider)();
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year, now.month, now.day - 13),
      lastDate: now,
      initialDate: now,
      helpText: 'Dia da troca',
    );
    if (date == null || !context.mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now),
      helpText: 'Horário da troca',
    );
    if (time == null || !context.mounted) return;
    final at = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    try {
      await ref.read(routineEngineProvider).logElasticChange(at: at);
      if (context.mounted) showSnack(context, 'Troca registrada (registros manuais não geram XP).');
    } on ArgumentError catch (e) {
      if (context.mounted) showSnack(context, '${e.message}');
    }
  }
}

class _PrescriptionDetails extends ConsumerWidget {
  const _PrescriptionDetails();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final inputs = ref.watch(elasticInputsProvider).value;
    final p = inputs?.prescription;
    return SectionCard(
      title: 'Orientação dos elásticos',
      icon: Icons.assignment_rounded,
      onTap: () => context.push('/prescription/elastics'),
      child: p == null
          ? const Text('Nenhuma orientação registrada. Toque para transcrever a orientação do seu ortodontista.')
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(elasticTitle(p), style: t.textTheme.titleSmall),
                const SizedBox(height: 6),
                for (final (k, v) in [
                  ('Tipo', p.elasticType),
                  ('Posicionamento', p.positioning),
                  ('Uso prescrito', p.hoursPerDay == null ? null : '${fmtNumber(p.hoursPerDay!)} h/dia'),
                  ('Troca', protocolLabel(p, inputs?.plan)),
                  (
                    'Situação',
                    switch (p.status) {
                      'paused' => 'Pausada',
                      'suspended' => 'Suspensa',
                      'completed' => 'Concluída',
                      _ => 'Ativa',
                    },
                  ),
                  ('Início', p.startDate == null ? null : DateFormat('dd/MM/yyyy').format(p.startDate!.toLocal())),
                  ('Término', p.endDate == null ? null : DateFormat('dd/MM/yyyy').format(p.endDate!.toLocal())),
                  ('Observações', p.notes),
                  ('Versão', 'v${p.version} · ${PrescriptionSource.label(p.source)}'),
                ])
                  if (v != null && v.trim().isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '$k: ',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            TextSpan(text: v),
                          ],
                        ),
                      ),
                    ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: () => context.push('/instructions'),
                      child: const Text('Orientações pós-consulta'),
                    ),
                    TextButton(
                      onPressed: () => context.push('/prescription/elastics'),
                      child: const Text('Histórico de versões'),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}

class _RelatedMedals extends ConsumerWidget {
  const _RelatedMedals();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unlocked = (ref.watch(achievementsProvider).value ?? const []).map((a) => a.achievementId).toSet();
    final medals = ['mestre_elasticos', 'elasticos_30'].map(achievementById).whereType<AchievementDef>().toList();
    return SectionCard(
      title: 'Medalhas dos elásticos',
      icon: Icons.military_tech_rounded,
      onTap: () => context.go('/achievements'),
      child: Row(
        children: [
          for (final m in medals)
            Expanded(
              child: Column(
                children: [
                  MedalBadge(def: m, unlocked: unlocked.contains(m.id), size: 56),
                  const SizedBox(height: 4),
                  Text(m.title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.labelMedium),
                  Text(
                    unlocked.contains(m.id) ? 'Conquistada' : 'Bloqueada',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
