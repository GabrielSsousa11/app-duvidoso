import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../dashboard/presentation/dashboard_widgets.dart';
import '../../gamification/presentation/celebration.dart';
import '../data/wear_repository.dart';
import '../domain/incidents.dart';
import '../domain/wear_calculator.dart';
import 'aligner_section.dart';
import '../../security/services/sensitive_route_guard.dart';

final _activePrescription = StreamProvider.family<Prescription?, WearKind>(
    (ref, k) => ref.watch(wearRepositoryProvider).watchActivePrescription(k));

final _openSession = StreamProvider.family<WearSession?, WearKind>((ref, k) => ref.watch(wearRepositoryProvider).watchOpenSession(k));

final _recentSessions = StreamProvider.family<List<WearSession>, WearKind>((ref, k) {
  final now = ref.watch(clockProvider)();
  return ref.watch(wearRepositoryProvider).watchSessions(k, DateTime(now.year, now.month, now.day - 30), now.add(const Duration(days: 1)));
});

final _incidents = StreamProvider.family<List<DeviceIncident>, WearKind>((ref, k) => ref.watch(wearRepositoryProvider).watchIncidents(k));

final _replacements = StreamProvider((ref) {
  final now = ref.watch(clockProvider)();
  return ref.watch(wearRepositoryProvider).watchReplacements(DateTime(now.year, now.month, now.day - 7));
});

final _prescriptionHistory = StreamProvider((ref) => ref.watch(wearRepositoryProvider).watchActivePrescriptions());


class WearScreen extends ConsumerWidget {
  const WearScreen({super.key, required this.kind});
  final WearKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pres = ref.watch(_activePrescription(kind)).value;
    final open = ref.watch(_openSession(kind)).value;
    final sessions = ref.watch(_recentSessions(kind));
    return Scaffold(
      appBar: AppBar(title: Text(kind.label), actions: [
        IconButton(
          tooltip: 'Registro manual',
          icon: const Icon(Icons.edit_calendar_rounded),
          onPressed: () => _manualEntry(context, ref, kind),
        ),
      ]),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
        _TimerCard(kind: kind, open: open, target: pres?.hoursPerDay),
        const SizedBox(height: 12),
        if (kind == WearKind.aligner) ...[const AlignerSection(), const SizedBox(height: 12)],
        if (kind == WearKind.elastics) ...[_ElasticChangeCard(prescription: pres), const SizedBox(height: 12)],
        _PrescriptionCard(kind: kind, prescription: pres),
        const SizedBox(height: 12),
        sessions.when(
          data: (s) => _AdherenceChart(kind: kind, sessions: s),
          loading: () => const Skeleton(height: 200),
          error: (_, _) => const SizedBox.shrink(),
        ),
        const SizedBox(height: 12),
        _IncidentsCard(kind: kind),
        const SizedBox(height: 12),
        sessions.when(
          data: (s) => _HistoryCard(kind: kind, sessions: s),
          loading: () => const SizedBox.shrink(),
          error: (_, _) => const SizedBox.shrink(),
        ),
        const SizedBox(height: 12),
        const ClinicalNotice(
            text: 'O app não recomenda mudanças de força, quantidade, posição ou tempo de uso. Siga a orientação do seu ortodontista.'),
      ]),
    );
  }

  static Future<void> _manualEntry(BuildContext context, WidgetRef ref, WearKind kind, {WearSession? editing}) async {
    final now = DateTime.now();
    var start = editing?.startAt.toLocal() ?? now.subtract(const Duration(hours: 1));
    DateTime? end = editing == null ? now : editing.endAt?.toLocal();
    Future<DateTime?> pick(DateTime initial) async {
      final d = await showDatePicker(context: context, firstDate: DateTime(now.year - 1), lastDate: now, initialDate: initial);
      if (d == null || !context.mounted) return null;
      final t = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(initial));
      if (t == null) return null;
      return DateTime(d.year, d.month, d.day, t.hour, t.minute);
    }

    await showModalBottomSheet<void>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, set) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(editing == null ? 'Registro manual' : 'Corrigir registro', style: Theme.of(c).textTheme.titleLarge),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Início'),
                trailing: Text(DateFormat('dd/MM HH:mm').format(start)),
                onTap: () async {
                  final v = await pick(start);
                  if (v != null) set(() => start = v);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Término'),
                trailing: Text(end == null ? 'Em uso' : DateFormat('dd/MM HH:mm').format(end!)),
                onTap: () async {
                  final v = await pick(end ?? now);
                  if (v != null) set(() => end = v);
                },
              ),
              const SizedBox(height: 12),
              Row(children: [
                if (editing != null)
                  TextButton.icon(
                    onPressed: () async {
                      if (!await confirmIdentity(c, reason: 'Confirme para excluir o registro de uso')) return;
                      await ref.read(wearRepositoryProvider).remove(editing.id);
                      if (c.mounted) Navigator.pop(c);
                    },
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Excluir'),
                  ),
                const Spacer(),
                FilledButton(
                  onPressed: () async {
                    try {
                      final repo = ref.read(wearRepositoryProvider);
                      if (editing == null) {
                        if (end == null) throw ArgumentError('Informe o término.');
                        await repo.addManual(kind, start, end!);
                      } else {
                        await repo.correct(editing.id, start, end);
                      }
                      final engine = ref.read(routineEngineProvider);
                      var o = await engine.checkDay(start);
                      if (end != null && dayKey(end!) != dayKey(start)) o = o.merge(await engine.checkDay(end!));
                      if (c.mounted) Navigator.pop(c);
                      if (context.mounted) await celebrate(context, ref, o);
                    } on ArgumentError catch (e) {
                      if (c.mounted) showSnack(c, '${e.message}');
                    }
                  },
                  child: const Text('Salvar'),
                ),
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}

class _TimerCard extends ConsumerWidget {
  const _TimerCard({required this.kind, required this.open, required this.target});
  final WearKind kind;
  final WearSession? open;
  final double? target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final sessions = ref.watch(_recentSessions(kind)).value ?? const <WearSession>[];
    final running = open != null;
    return SectionCard(
      child: TickerBuilder(builder: (context) {
        final now = DateTime.now();
        // Calculado a partir dos timestamps persistidos: correto mesmo após
        // o app ter sido fechado.
        final todayWorn = wearForDay(sessions.map((s) => WearSpan(start: s.startAt, end: s.endAt)), now, now: now).worn;
        final pct = adherence(todayWorn, target);
        final current = running ? now.difference(open!.startAt.toLocal()) : Duration.zero;
        return Column(children: [
          ProgressRing(
            value: (pct ?? 0) / 100,
            size: 200,
            stroke: 14,
            semanticsLabel: 'Adesão de hoje',
            center: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(running ? formatClock(current) : formatDurationShort(todayWorn), style: t.textTheme.headlineMedium),
              Text(running ? 'sessão atual' : 'registradas hoje', style: t.textTheme.bodySmall),
              if (pct != null) Text('${pct.round()}% da meta', style: t.textTheme.titleSmall?.copyWith(color: t.colorScheme.primary)),
            ]),
          ),
          const SizedBox(height: 8),
          Text(
            target == null
                ? 'Sem meta prescrita registrada · ${formatDurationShort(todayWorn)} hoje'
                : '${formatDurationShort(todayWorn)} de ${target!.toStringAsFixed(target! % 1 == 0 ? 0 : 1)} h prescritas',
            style: t.textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(
              child: FilledButton.icon(
                style: running ? FilledButton.styleFrom(backgroundColor: OrthoColors.gold, foregroundColor: OrthoColors.ink) : null,
                onPressed: () async {
                  haptic(ref, strong: true);
                  final repo = ref.read(wearRepositoryProvider);
                  if (running) {
                    await repo.stop(kind);
                    // Ontem também: sessões noturnas atravessam a meia-noite.
                    final o = await ref.read(routineEngineProvider).catchUp();
                    if (context.mounted) await celebrate(context, ref, o);
                  } else {
                    await repo.start(kind);
                  }
                },
                icon: Icon(running ? Icons.pause_rounded : Icons.play_arrow_rounded),
                label: Text(running ? 'Pausar / retirar' : 'Iniciar / colocar'),
              ),
            ),
          ]),
          const SizedBox(height: 6),
          Text('O tempo continua contando mesmo com o app fechado.', style: t.textTheme.labelSmall),
        ]);
      }),
    );
  }
}

class _ElasticChangeCard extends ConsumerWidget {
  const _ElasticChangeCard({required this.prescription});
  final Prescription? prescription;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(_replacements).value ?? const [];
    final last = list.isEmpty ? null : list.first;
    final every = prescription?.changeEveryHours;
    final next = last != null && every != null ? last.at.toLocal().add(Duration(minutes: (every * 60).round())) : null;
    final today = list.where((r) => dayKey(r.at) == dayKey(DateTime.now())).length;
    return SectionCard(
      title: 'Trocas de elásticos',
      icon: Icons.all_inclusive_rounded,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(last == null ? 'Nenhuma troca registrada nos últimos 7 dias.' : 'Última troca: ${DateFormat("dd/MM 'às' HH:mm").format(last.at.toLocal())}'),
        if (next != null) Text('Próxima troca prevista: ${DateFormat("dd/MM 'às' HH:mm").format(next)}'),
        if (every == null) const Text('Frequência de troca não registrada.'),
        Text('Trocas hoje: $today'),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.tonalIcon(
            onPressed: () async {
              final o = await ref.read(routineEngineProvider).logElasticChange();
              if (context.mounted) await celebrate(context, ref, o);
            },
            icon: const Icon(Icons.swap_horiz_rounded),
            label: const Text('Registrar troca'),
          ),
        ),
      ]),
    );
  }
}

class _PrescriptionCard extends StatelessWidget {
  const _PrescriptionCard({required this.kind, required this.prescription});
  final WearKind kind;
  final Prescription? prescription;
  @override
  Widget build(BuildContext context) {
    final p = prescription;
    final df = DateFormat('dd/MM/yyyy');
    return SectionCard(
      title: 'Orientação prescrita',
      icon: Icons.assignment_turned_in_rounded,
      trailing: TextButton(onPressed: () => context.push('/prescription/${kind.name}'), child: Text(p == null ? 'Registrar' : 'Atualizar')),
      child: p == null
          ? const Text('Nenhuma meta registrada. Registre a orientação do seu ortodontista para acompanhar a adesão.')
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (p.hoursPerDay != null) Text('Horas por dia: ${p.hoursPerDay!.toStringAsFixed(p.hoursPerDay! % 1 == 0 ? 0 : 1)} h'),
              if (p.changeEveryHours != null) Text('Troca a cada: ${p.changeEveryHours!.toStringAsFixed(p.changeEveryHours! % 1 == 0 ? 0 : 1)} h'),
              if (p.wearPeriod != null) Text('Período: ${{'day': 'Diurno', 'night': 'Noturno', 'full': 'Integral'}[p.wearPeriod]}'),
              if (p.scheduleNote != null) Text('Horários: ${p.scheduleNote}'),
              if (p.reviewDate != null) Text('Revisão: ${df.format(p.reviewDate!.toLocal())}'),
              if (p.notes != null) Text('Observações: ${p.notes}'),
              const SizedBox(height: 6),
              InfoPill(label: '${PrescriptionSource.label(p.source)} · v${p.version}', icon: Icons.verified_user_outlined),
              if (p.authorName != null) Text('Responsável: ${p.authorName}', style: Theme.of(context).textTheme.bodySmall),
            ]),
    );
  }
}

class _AdherenceChart extends ConsumerWidget {
  const _AdherenceChart({required this.kind, required this.sessions});
  final WearKind kind;
  final List<WearSession> sessions;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final history = ref.watch(_prescriptionHistory).value;
    final now = DateTime.now();
    final allPres = ref.watch(_allPrescriptions).value ?? const <Prescription>[];
    final series = wearSeries(
      sessions.map((s) => WearSpan(start: s.startAt, end: s.endAt)),
      from: DateTime(now.year, now.month, now.day - 13),
      to: now,
      now: now,
      targetFor: (d) => WearRepository.targetForDay(allPres, kind, d),
    );
    if (history == null) return const Skeleton(height: 200);
    final hasTarget = series.any((d) => d.targetHours != null);
    final maxY = [24.0, ...series.map((d) => d.worn.inMinutes / 60)].reduce((a, b) => a > b ? a : b);
    return SectionCard(
      title: 'Últimos 14 dias',
      icon: Icons.bar_chart_rounded,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(
          height: 180,
          child: BarChart(BarChartData(
            maxY: maxY,
            gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 6,
                getDrawingHorizontalLine: (_) => FlLine(color: t.colorScheme.outlineVariant.withValues(alpha: .4), strokeWidth: 1)),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(),
              rightTitles: const AxisTitles(),
              leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: true, reservedSize: 28, interval: 6,
                      getTitlesWidget: (v, _) => Text('${v.toInt()}h', style: t.textTheme.labelSmall))),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (v, _) => v.toInt() % 2 == 0
                      ? Text(DateFormat('dd').format(series[v.toInt()].day), style: t.textTheme.labelSmall)
                      : const SizedBox.shrink(),
                ),
              ),
            ),
            barTouchData: BarTouchData(
              touchTooltipData: BarTouchTooltipData(
                getTooltipItem: (g, _, rod, _) {
                  final d = series[g.x];
                  final pct = d.adherencePercent;
                  return BarTooltipItem(
                    '${DateFormat('dd/MM').format(d.day)}\n${formatDurationShort(d.worn)}${pct != null ? ' · ${pct.round()}%' : ''}',
                    const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                  );
                },
              ),
            ),
            barGroups: [
              for (var i = 0; i < series.length; i++)
                BarChartGroupData(x: i, barRods: [
                  BarChartRodData(
                    toY: series[i].worn.inMinutes / 60,
                    width: 12,
                    borderRadius: BorderRadius.circular(6),
                    color: series[i].goalMet ? OrthoColors.emerald : OrthoColors.blue,
                    backDrawRodData: series[i].targetHours == null
                        ? null
                        : BackgroundBarChartRodData(show: true, toY: series[i].targetHours!, color: t.colorScheme.outlineVariant.withValues(alpha: .35)),
                  ),
                ]),
            ],
          )),
        ),
        const SizedBox(height: 8),
        Text(hasTarget
            ? 'Barra verde = meta prescrita cumprida. Fundo cinza = meta do dia. Dias sem barra = sem registro (não indica descumprimento confirmado).'
            : 'Sem meta prescrita: exibindo apenas o tempo registrado.',
            style: t.textTheme.bodySmall),
      ]),
    );
  }
}

final _allPrescriptions = FutureProvider((ref) {
  ref.watch(_prescriptionHistory);
  return ref.watch(wearRepositoryProvider).allPrescriptions();
});

class _IncidentsCard extends ConsumerWidget {
  const _IncidentsCard({required this.kind});
  final WearKind kind;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(_incidents(kind)).value ?? const [];
    return SectionCard(
      title: 'Ocorrências',
      icon: Icons.report_gmailerrorred_rounded,
      trailing: TextButton(onPressed: () => _add(context, ref), child: const Text('Registrar')),
      child: list.isEmpty
          ? const Text('Nenhuma ocorrência registrada.')
          : Column(children: [
              for (final i in list.take(5))
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.circle, size: 10),
                  title: Text(incidentKinds[i.kind] ?? i.kind),
                  subtitle: Text([DateFormat('dd/MM/yyyy HH:mm').format(i.at.toLocal()), if (i.note != null) i.note!].join(' · ')),
                ),
            ]),
    );
  }

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    String kindSel = 'forgot';
    final note = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, set) => AlertDialog(
          title: const Text('Registrar ocorrência'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            RadioGroup<String>(
              groupValue: kindSel,
              onChanged: (v) => set(() => kindSel = v ?? kindSel),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                for (final e in incidentKinds.entries) RadioListTile<String>(value: e.key, title: Text(e.value)),
              ]),
            ),
            TextField(controller: note, decoration: const InputDecoration(labelText: 'Observação (opcional)')),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Salvar')),
          ],
        ),
      ),
    );
    if (ok == true) {
      await ref.read(wearRepositoryProvider).logIncident(kind, kindSel, note: note.text.trim().isEmpty ? null : note.text.trim());
      if (context.mounted && (kindSel == 'lost' || kindSel == 'broken')) {
        showSnack(context, 'Entre em contato com seu ortodontista para orientação sobre o dispositivo.');
      }
    }
  }
}

class _HistoryCard extends ConsumerWidget {
  const _HistoryCard({required this.kind, required this.sessions});
  final WearKind kind;
  final List<WearSession> sessions;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final df = DateFormat('dd/MM HH:mm');
    return SectionCard(
      title: 'Histórico de uso',
      icon: Icons.history_rounded,
      child: sessions.isEmpty
          ? const Text('Nenhum registro nos últimos 30 dias.')
          : Column(children: [
              for (final s in sessions.take(20))
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text('${df.format(s.startAt.toLocal())} → ${s.endAt == null ? 'em uso' : df.format(s.endAt!.toLocal())}'),
                  subtitle: Text([
                    formatDurationShort((s.endAt ?? DateTime.now().toUtc()).difference(s.startAt)),
                    if (s.origin == 'manual') 'manual',
                    if (s.origin == 'correction') 'corrigido',
                  ].join(' · ')),
                  trailing: IconButton(
                    tooltip: 'Corrigir',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => WearScreen._manualEntry(context, ref, kind, editing: s),
                  ),
                ),
            ]),
    );
  }
}
