import '../../../core/database/app_database.dart';
import '../../../core/utils/time_utils.dart';
import '../../dashboard/domain/missions.dart';
import '../../elastics/domain/challenge_engine.dart';
import '../../elastics/domain/elastic_schedule_engine.dart';
import '../../gamification/data/gamification_repository.dart';
import '../../hygiene/data/routine_repository.dart';
import '../../wear/data/wear_repository.dart';
import '../../wear/domain/wear_calculator.dart';
import '../domain/adherence_engine.dart';
import 'adherence_repository.dart';

/// Adesão e dados do desafio de um dia, calculados só com registros reais.
class DayAdherence {
  const DayAdherence({required this.day, required this.result, required this.elastic});
  final DateTime day;
  final AdherenceResult result;
  final ChallengeDayInput elastic;
  AdherenceDay get summary => AdherenceDay(day: day, result: result);
}

AdherenceCategory categoryOf(WearKind k) => switch (k) {
  WearKind.elastics => AdherenceCategory.elastics,
  WearKind.retainer => AdherenceCategory.retainer,
  WearKind.removable => AdherenceCategory.removable,
  WearKind.aligner => AdherenceCategory.aligner,
};

/// Plano de troca vigente em um dia (respeita versões e pausas).
ElasticChangePlan? elasticPlanFor(Prescription? p) => p == null
    ? null
    : ElasticChangePlan.from(
        protocol: p.changeProtocol,
        changeEveryHours: p.changeEveryHours,
        slots: p.changeSlots,
        changesPerDay: p.changesPerDay,
        hoursPerDay: p.hoursPerDay,
        status: p.status,
      );

/// Monta as entradas do [AdherenceEngine] e do [ChallengeEngine] em lote
/// (uma consulta por tabela para todo o período).
class AdherenceService {
  AdherenceService({
    required this.wear,
    required this.routine,
    required this.gamification,
    this.records,
    required this.now,
  });
  final WearRepository wear;
  final RoutineRepository routine;
  final GamificationRepository gamification;
  final AdherenceRepository? records;
  final DateTime Function() now;

  Future<List<DayAdherence>> range(DateTime from, DateTime to) async {
    final n = now();
    final start = startOfLocalDay(from);
    final last = startOfLocalDay(to);
    final end = localDayInterval(last).end;
    final history = await wear.allPrescriptions();
    final sessions = await wear.sessions(null, start, end);
    final changes = await wear.replacements(start, end);
    final items = await routine.items();
    final comps = await routine.completions(dayKey(start), dayKey(last));
    final pauses = await gamification.pauses();
    final stored = records == null
        ? const <DailyAdherenceRecord>[]
        : await records!.records(dayKey(start), dayKey(last));
    final frozen = {for (final r in stored.where((r) => r.finalized)) '${r.dayKey}|${r.category}': r};
    final compsByDay = <String, Map<String, String>>{};
    for (final c in comps) {
      compsByDay.putIfAbsent(c.dayKey, () => {})[c.taskKey] = c.status;
    }
    final kindsInUse = {...history.map((p) => p.kind), ...sessions.map((s) => s.kind)}.map(WearKind.byName).toSet();

    final out = <DayAdherence>[];
    var d = start;
    while (!d.isAfter(last)) {
      final w = localDayInterval(d);
      final dk = dayKey(d);
      final paused = GamificationRepository.isPaused(pauses, d);
      final inputs = <CategoryInput>[];
      ChallengeDayInput? elasticInput;

      for (final k in WearKind.values) {
        if (!kindsInUse.contains(k)) continue;
        final cat = categoryOf(k);
        final spans = sessions.where((s) => s.kind == k.name).map((s) => WearSpan(start: s.startAt, end: s.endAt));
        final worn = wearForDay(spans, d, now: n).worn;
        final hasRecords = sessions.any(
          (s) => s.kind == k.name && s.startAt.isBefore(w.end) && (s.endAt == null || s.endAt!.isAfter(w.start)),
        );
        final p = WearRepository.prescriptionForDay(history, k, d);
        var state = _stateFor(p, history, k, d, paused);
        var goal = state == GoalState.active ? p?.hoursPerDay : null;
        if (state == GoalState.active && goal == null) state = GoalState.noGoal;
        var version = p?.id;
        final fz = frozen['$dk|${cat.name}'];
        if (fz != null) {
          state = GoalState.parse(fz.goalState);
          goal = fz.goalValue;
          version = fz.goalVersionId;
        }
        final hours = worn.inSeconds / 3600;
        inputs.add(
          CategoryInput(
            category: cat,
            state: state,
            goal: goal,
            registered: hours,
            hasRecords: hasRecords,
            goalVersionId: version,
          ),
        );
        if (k == WearKind.elastics) {
          final plan = (p != null && p.status == 'active') ? elasticPlanFor(p) : null;
          final dayChanges = changes.where((c) => !c.at.isBefore(w.start) && c.at.isBefore(w.end)).length;
          elasticInput = ChallengeDayInput(
            day: d,
            targetHours: state == GoalState.active ? goal : null,
            wornHours: hours,
            scheduledChanges: paused ? 0 : (plan?.scheduledPerDay ?? 0),
            changes: dayChanges,
            paused: paused || (p != null && (p.status == 'paused' || p.status == 'suspended')),
          );
        }
      }

      // Higiene: itens programados no dia (criados até o fim do dia).
      final hygieneItems = items
          .where((i) => RoutineKind.byName(i.kind).hygiene && i.createdAt.isBefore(w.end))
          .map(toSpec)
          .where((i) => i.scheduledOn(d))
          .toList();
      if (items.any((i) => RoutineKind.byName(i.kind).hygiene)) {
        final c = compsByDay[dk] ?? const {};
        final justified = hygieneItems.where((i) => c[i.taskKey] == 'justified').length;
        final done = hygieneItems.where((i) => c[i.taskKey] == 'done').length;
        final goal = hygieneItems.length - justified;
        var state = paused ? GoalState.paused : (goal > 0 ? GoalState.active : GoalState.noGoal);
        double? g = goal > 0 ? goal.toDouble() : null;
        final fz = frozen['$dk|${AdherenceCategory.hygiene.name}'];
        if (fz != null) {
          state = GoalState.parse(fz.goalState);
          g = fz.goalValue;
        }
        inputs.add(
          CategoryInput(
            category: AdherenceCategory.hygiene,
            state: state,
            goal: g,
            registered: done.toDouble(),
            hasRecords: c.values.isNotEmpty,
          ),
        );
      }

      out.add(
        DayAdherence(
          day: d,
          result: AdherenceEngine.compute(inputs),
          elastic: elasticInput ?? ChallengeDayInput(day: d, paused: paused),
        ),
      );
      d = DateTime(d.year, d.month, d.day + 1);
    }
    return out;
  }

  Future<DayAdherence> day(DateTime day) async => (await range(day, day)).single;

  /// Persiste os registros consolidados. Dias anteriores a hoje são
  /// finalizados (meta e versão congeladas).
  Future<void> persist(List<DayAdherence> days) async {
    final r = records;
    if (r == null) return;
    final today = dayKey(now());
    for (final d in days) {
      final dk = dayKey(d.day);
      for (final c in d.result.categories) {
        await r.upsert(
          dayKey: dk,
          category: c.category.name,
          goalState: c.input.state.name,
          goalValue: c.input.goal,
          registeredValue: c.input.registered,
          percent: c.percent,
          goalVersionId: c.input.goalVersionId,
          hasRecords: c.input.hasRecords,
          finalize: dk.compareTo(today) < 0,
        );
      }
    }
  }

  static GoalState _stateFor(Prescription? p, List<Prescription> history, WearKind k, DateTime d, bool paused) {
    final w = localDayInterval(d);
    if (p == null) {
      // Existe prescrição que ainda vai começar?
      final future = history.any((x) => x.kind == k.name && !(x.startDate ?? x.createdAt).isBefore(w.end));
      return future ? GoalState.notStarted : GoalState.notApplicable;
    }
    if (paused) return GoalState.paused;
    switch (p.status) {
      case 'paused':
        return GoalState.paused;
      case 'suspended':
        return GoalState.suspended;
      case 'completed':
        return GoalState.completed;
    }
    if (p.endDate != null && !p.endDate!.isAfter(w.start)) return GoalState.completed;
    return GoalState.active;
  }
}
