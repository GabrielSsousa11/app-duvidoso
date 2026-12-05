import '../../../core/database/app_database.dart';
import '../../../core/utils/time_utils.dart';
import '../../adherence/data/adherence_repository.dart';
import '../../adherence/data/adherence_service.dart';
import '../../elastics/domain/challenge_engine.dart';
import '../../elastics/domain/elastic_schedule_engine.dart';
import '../../calendar/data/appointment_repository.dart';
import '../../dashboard/domain/missions.dart';
import '../../evolution/data/photo_repository.dart';
import '../../hygiene/data/routine_repository.dart';
import '../../instructions/data/instruction_repository.dart';
import '../../mascot/domain/mascot_catalog.dart';
import '../../wear/data/wear_repository.dart';
import '../../wear/domain/incidents.dart';
import '../../wear/domain/wear_calculator.dart';
import '../domain/achievements.dart';
import '../domain/levels.dart';
import '../domain/streak.dart';
import '../domain/xp_rules.dart';
import 'gamification_repository.dart';

class DaySnapshot {
  const DaySnapshot({
    required this.day,
    required this.missions,
    required this.routine,
    required this.completions,
    required this.wear,
  });
  final DateTime day;
  final List<Mission> missions;
  final List<RoutineItemSpec> routine;
  final Map<String, String> completions;
  final Map<WearKind, DailyWear> wear;
  bool get dailyComplete => isDailyRoutineComplete(missions);
}

/// Resultado de uma ação do paciente, para feedback/celebração.
class EngineOutcome {
  const EngineOutcome({
    this.xpGained = 0,
    this.newAchievements = const [],
    this.levelUpTo,
    this.replacementId,
    this.duplicate = false,
    this.challengesCompleted = const [],
  });
  final int xpGained;
  final List<String> newAchievements;
  final int? levelUpTo;

  /// Troca de elásticos registrada nesta ação (para "Desfazer").
  final String? replacementId;

  /// A ação foi ignorada por ser repetida (toque duplo/registro em sequência).
  final bool duplicate;
  final List<String> challengesCompleted;

  EngineOutcome merge(EngineOutcome o) => EngineOutcome(
        xpGained: xpGained + o.xpGained,
        newAchievements: [...newAchievements, ...o.newAchievements],
        levelUpTo: o.levelUpTo ?? levelUpTo,
        replacementId: o.replacementId ?? replacementId,
        duplicate: duplicate || o.duplicate,
        challengesCompleted: [...challengesCompleted, ...o.challengesCompleted],
      );
}

XpActivity _goalActivity(WearKind k) => switch (k) {
      WearKind.elastics => XpActivity.elasticGoal,
      WearKind.retainer => XpActivity.retainerGoal,
      WearKind.removable => XpActivity.removableGoal,
      WearKind.aligner => XpActivity.alignerGoal,
    };

/// Orquestra rotina → missões → XP → medalhas. Toda concessão de XP passa
/// por chaves de idempotência, portanto reexecutar é seguro.
class RoutineEngine {
  RoutineEngine({
    required this.routine,
    required this.wear,
    required this.appointments,
    required this.instructions,
    required this.photos,
    required this.gamification,
    required this.now,
    this.adherenceRepo,
  });
  final RoutineRepository routine;
  final WearRepository wear;
  final AppointmentRepository appointments;
  final InstructionRepository instructions;
  final PhotoRepository photos;
  final GamificationRepository gamification;
  final DateTime Function() now;
  final AdherenceRepository? adherenceRepo;

  late final adherence = AdherenceService(
    wear: wear,
    routine: routine,
    gamification: gamification,
    records: adherenceRepo,
    now: now,
  );

  Future<DaySnapshot> snapshot(DateTime day) async {
    final n = now();
    final window = localDayInterval(day);
    final items = (await routine.items()).map(toSpec).toList();
    final comps = {
      for (final c in await routine.completions(dayKey(day), dayKey(day))) c.taskKey: c.status,
    };
    final history = await wear.allPrescriptions();
    final sessions = await wear.sessions(null, window.start, window.end);
    final wearByKind = <WearKind, DailyWear>{};
    final goals = <WearGoalSpec>[];
    final activeKinds = history.where((p) => p.supersededAt == null).map((p) => WearKind.byName(p.kind)).toSet();
    final kindsWithSessions = sessions.map((s) => WearKind.byName(s.kind)).toSet();
    for (final k in {...activeKinds, ...kindsWithSessions}) {
      final spans = sessions.where((s) => s.kind == k.name).map((s) => WearSpan(start: s.startAt, end: s.endAt));
      final target = WearRepository.targetForDay(history, k, day);
      final d = wearForDay(spans, day, now: n, targetHours: target);
      wearByKind[k] = d;
      if (target != null) {
        goals.add(WearGoalSpec(
          kind: k,
          targetHours: target,
          worn: d.worn,
          running: sessions.any((s) => s.kind == k.name && s.endAt == null),
        ));
      }
    }
    final appts = (await appointments.between(window.start, window.end))
        .where((a) => a.status != 'cancelled')
        .map((a) => AppointmentToday(
            id: a.id, at: a.startAt, title: appointmentTypes[a.type] ?? 'Consulta', attended: a.status == 'attended'))
        .toList();
    final unread = dayKey(day) == dayKey(n)
        ? (await instructions.current()).where((i) => i.readAt == null && i.status != 'closed').length
        : 0;
    final missions = buildMissions(
      day: day,
      now: n,
      routine: items,
      completionStatusByKey: comps,
      wearGoals: goals,
      appointments: appts,
      unreadInstructions: unread,
    );
    return DaySnapshot(day: day, missions: missions, routine: items, completions: comps, wear: wearByKind);
  }

  Future<EngineOutcome> _award(XpGrant g, {String? reason}) async {
    final before = levelFromTotalXp(await gamification.totalXp()).level;
    final inserted = await gamification.award(g, reason: reason);
    if (!inserted) return const EngineOutcome();
    final after = levelFromTotalXp(await gamification.totalXp()).level;
    return EngineOutcome(xpGained: g.amount, levelUpTo: after > before ? after : null);
  }

  /// Conclui item da rotina (registrando higiene quando aplicável).
  Future<EngineOutcome> completeRoutineItem(RoutineItemSpec item, DateTime day,
      {int? durationSeconds, String method = 'manual'}) async {
    var out = const EngineOutcome();
    await routine.setCompletion(item.taskKey, day, status: 'done');
    // Um registro de higiene por item/dia: toques repetidos ou desfazer + refazer não duplicam.
    final window = localDayInterval(day);
    final alreadyLogged = item.kind.hygiene &&
        (await routine.hygieneLogs(window.start, window.end)).any((l) => l.routineItemId == item.id);
    if (item.kind.hygiene && !alreadyLogged) {
      await routine.logHygiene(
        type: item.kind,
        at: dayKey(day) == dayKey(now()) ? now() : localDayInterval(day).start.add(Duration(minutes: item.minutesOfDay ?? 720)),
        durationSeconds: durationSeconds,
        routineItemId: item.id,
        method: method,
      );
    }
    if (item.kind == RoutineKind.elasticChange) {
      out = out.merge(await logElasticChange(fromRoutine: true));
    } else if (item.kind == RoutineKind.photo) {
      // XP de fotografia é concedido ao salvar a foto.
    } else if (item.kind.xp != null) {
      out = out.merge(await _award(XpGrant(item.kind.xp!, XpKeys.routineItem(item.id, day))));
    }
    return out.merge(await checkDay(day));
  }

  Future<EngineOutcome> justify(String taskKey, DateTime day, String reason) async {
    await routine.setCompletion(taskKey, day, status: 'justified', justification: reason);
    // Justificativas resolvem a missão sem conceder XP da atividade.
    return checkDay(day);
  }

  Future<void> undo(String taskKey, DateTime day) => routine.clearCompletion(taskKey, day);

  /// Prescrição de elásticos vigente agora (ou `null`).
  Future<Prescription?> activeElasticPrescription() async =>
      WearRepository.prescriptionForDay(await wear.allPrescriptions(), WearKind.elastics, now());

  /// Registra troca de elásticos. XP só para trocas programadas do dia (no
  /// máximo a quantidade prescrita); trocas extras legítimas são registradas
  /// sem XP. Toques repetidos em sequência não criam registros duplicados.
  Future<EngineOutcome> logElasticChange({bool fromRoutine = false, String origin = 'button', DateTime? at}) async {
    final p = await activeElasticPrescription();
    final id = await wear.logElasticReplacement(origin: fromRoutine ? 'routine' : origin, at: at, prescriptionId: p?.id);
    if (id == null) return const EngineOutcome(duplicate: true);
    final when = at ?? now();
    final w = localDayInterval(when);
    final count = (await wear.replacements(w.start, w.end)).length;
    final plan = (p != null && p.status == 'active') ? elasticPlanFor(p) : null;
    final maxN = plan?.scheduledPerDay ?? 0;
    var out = EngineOutcome(replacementId: id);
    // Registros manuais retroativos não pontuam (evita XP por edição).
    if (at == null && count <= maxN) {
      final key = XpKeys.elasticChange(when, count);
      final o = await _award(XpGrant(XpActivity.elasticChange, key));
      if (o.xpGained > 0) await wear.setReplacementXpKey(id, key);
      out = out.merge(o);
    }
    if (!fromRoutine && at == null) {
      // Marca a tarefa de troca do dia, se existir, para não pedir duas vezes.
      final items = (await routine.items()).map(toSpec).where((r) => r.kind == RoutineKind.elasticChange && r.scheduledOn(when));
      final comps = {for (final c in await routine.completions(dayKey(when), dayKey(when))) c.taskKey};
      final pending = items.where((r) => !comps.contains(r.taskKey)).firstOrNull;
      if (pending != null) await routine.setCompletion(pending.taskKey, when, status: 'done');
    }
    return out.merge(await checkDay(when));
  }

  /// Desfaz uma troca recém-registrada: remove o registro (exclusão lógica) e
  /// o XP concedido por ela. Refazer não gera XP em dobro (mesma chave).
  Future<int> undoElasticChange(String replacementId) async {
    final r = await wear.replacementById(replacementId);
    if (r == null || r.deletedAt != null) return 0;
    await wear.deleteReplacement(replacementId);
    var revoked = 0;
    if (r.xpKey != null) revoked = await gamification.revoke(r.xpKey!);
    if (r.origin != 'routine' && r.origin != 'manual') {
      final day = r.at.toLocal();
      final w = localDayInterval(day);
      final remaining = (await wear.replacements(w.start, w.end)).length;
      final items = (await routine.items()).map(toSpec).where((i) => i.kind == RoutineKind.elasticChange && i.scheduledOn(day)).toList();
      final comps = {for (final c in await routine.completions(dayKey(day), dayKey(day))) if (c.status == 'done') c.taskKey};
      final done = items.where((i) => comps.contains(i.taskKey)).toList();
      if (done.length > remaining) await routine.clearCompletion(done.last.taskKey, day);
    }
    return revoked;
  }

  /// Entradas do motor de agenda: plano vigente e trocas/justificativas
  /// persistidas (a contagem regressiva na tela é recalculada a partir delas).
  Future<ElasticInputs> elasticInputs() async {
    final n = now();
    final p = await activeElasticPrescription();
    final from = DateTime(n.year, n.month, n.day - 2);
    final to = DateTime(n.year, n.month, n.day + 2);
    final recent = await wear.replacements(from, to);
    final last = await wear.lastReplacement();
    final acks = (await wear.incidents(from, to))
        .where((i) => i.deviceKind == WearKind.elastics.name && i.kind == justifiedChangeKind)
        .map((i) => i.at.toLocal())
        .toList();
    return ElasticInputs(
      prescription: p,
      plan: elasticPlanFor(p),
      changes: {...recent.map((r) => r.at.toLocal()), if (last != null) last.at.toLocal()}.toList()..sort(),
      acknowledged: acks,
      recent: recent,
    );
  }

  /// Estado atual do cartão de trocas (calculado de timestamps persistidos).
  Future<ElasticScheduleStatus> elasticStatus() async => (await elasticInputs()).evaluate(now());

  /// Justifica uma troca pendente (sem XP): resolve o alerta do horário.
  Future<void> justifyElasticChange(String reason) =>
      wear.logIncident(WearKind.elastics, justifiedChangeKind, note: reason);

  /// Avalia os desafios de elásticos (semana atual e sequência de 30 dias).
  Future<EngineOutcome> evaluateElasticChallenges(DateTime day) async {
    final t = startOfLocalDay(day);
    final monday = ChallengeEngine.mondayOf(t);
    final from = DateTime(t.year, t.month, t.day - 60).isBefore(monday) ? DateTime(t.year, t.month, t.day - 60) : monday;
    final days = await adherence.range(from, t);
    final byKey = {for (final d in days) dayKey(d.day): d.elastic};
    ChallengeDayInput input(DateTime d) => byKey[dayKey(d)] ?? ChallengeDayInput(day: d);
    if (!days.any((d) => d.elastic.hasPrescription)) return const EngineOutcome();

    var out = const EngineOutcome();
    final week = ChallengeEngine.week(today: t, dayInput: input);
    await adherenceRepo?.saveChallenge(
      challengeId: 'elastic7',
      periodKey: week.periodKey,
      startDay: dayKey(week.weekStart),
      endDay: dayKey(DateTime(monday.year, monday.month, monday.day + 6)),
      daysMet: week.metCount,
      daysRequired: WeeklyChallengeStatus.required,
      completed: week.completed,
    );
    if (week.completed) {
      final o = await _award(XpGrant(XpActivity.elasticChallenge7, XpKeys.elasticChallenge7(week.periodKey)));
      if (o.xpGained > 0) {
        out = out.merge(o).merge(const EngineOutcome(challengesCompleted: ['elastic7']));
        await adherenceRepo?.addInbox(
          kind: 'challenge',
          title: 'Desafio 7 Dias de Elásticos concluído',
          body: '+${XpActivity.elasticChallenge7.amount} XP',
          route: '/elastics',
          dedupeKey: 'elastic7:${week.periodKey}',
        );
      }
    }
    final run = ChallengeEngine.currentRun(today: t, dayInput: input, lookbackDays: 60);
    if (run.start != null && run.length >= 30) {
      final block = run.length ~/ 30;
      final o = await _award(XpGrant(XpActivity.elasticChallenge30, XpKeys.elasticChallenge30(dayKey(run.start!), block)));
      await adherenceRepo?.saveChallenge(
        challengeId: 'elastic30',
        periodKey: '${dayKey(run.start!)}:$block',
        startDay: dayKey(run.start!),
        endDay: dayKey(t),
        daysMet: run.length,
        daysRequired: 30 * block,
        completed: true,
      );
      if (o.xpGained > 0) out = out.merge(o).merge(const EngineOutcome(challengesCompleted: ['elastic30']));
    }
    return out;
  }

  Future<EngineOutcome> onInstructionRead(String id) async {
    final first = await instructions.markRead(id);
    if (!first) return const EngineOutcome();
    // Chave pela série: revisar a orientação não gera XP de leitura de novo.
    final seriesId = (await instructions.getById(id))?.seriesId ?? id;
    return (await _award(XpGrant(XpActivity.instructionRead, XpKeys.instruction(seriesId)))).merge(await evaluateAchievements());
  }

  Future<EngineOutcome> onAppointmentAttended(String id) async {
    await appointments.setStatus(id, 'attended');
    return (await _award(XpGrant(XpActivity.appointmentAttended, XpKeys.appointment(id))))
        .merge(await evaluateAchievements());
  }

  Future<EngineOutcome> onPhotoAdded() async {
    final day = now();
    var out = await _award(XpGrant(XpActivity.scheduledPhoto, XpKeys.photo(day)));
    final items = (await routine.items()).map(toSpec).where((r) => r.kind == RoutineKind.photo && r.scheduledOn(day));
    for (final i in items) {
      await routine.setCompletion(i.taskKey, day, status: 'done');
    }
    out = out.merge(await checkDay(day));
    return out;
  }

  /// Avalia metas de uso, rotina diária e semanal do dia. Idempotente.
  Future<EngineOutcome> checkDay(DateTime day) async {
    var out = const EngineOutcome();
    final snap = await snapshot(day);
    for (final e in snap.wear.entries) {
      if (e.value.goalMet) {
        out = out.merge(await _award(XpGrant(_goalActivity(e.key), XpKeys.wearGoal(e.key.name, day))));
      }
    }
    if (snap.dailyComplete) {
      out = out.merge(await _award(XpGrant(XpActivity.dailyRoutine, XpKeys.daily(day))));
      final week = isoWeekKey(day);
      final dailyKeys = (await gamification.keysWithPrefix('daily:')).map((k) => k.substring(6)).toSet();
      final start = startOfLocalDay(day);
      final monday = DateTime(start.year, start.month, start.day - (start.weekday - 1));
      final allWeek = List.generate(7, (i) => DateTime(monday.year, monday.month, monday.day + i))
          .every((d) => dailyKeys.contains(dayKey(d)));
      if (allWeek && isoWeekKey(monday) == week) {
        out = out.merge(await _award(XpGrant(XpActivity.weeklyRoutine, XpKeys.weekly(day))));
      }
    }
    if (adherenceRepo != null) {
      await adherence.persist([await adherence.day(day)]);
    }
    out = out.merge(await evaluateElasticChallenges(day));
    return out.merge(await evaluateAchievements());
  }

  /// Foguinho de higiene (sequência).
  Future<StreakResult> hygieneStreak({int lookbackDays = 400}) async {
    final n = now();
    final from = DateTime(n.year, n.month, n.day - lookbackDays);
    final items = (await routine.items()).map(toSpec).toList();
    final comps = await routine.completions(dayKey(from), dayKey(n));
    final byDay = <String, Map<String, String>>{};
    for (final c in comps) {
      byDay.putIfAbsent(c.dayKey, () => {})[c.taskKey] = c.status;
    }
    final pauses = await gamification.pauses();
    final created = items.isEmpty ? n : null;
    return computeStreak(
      (d) {
        if (created != null) return DayStatus.noRoutine;
        return hygieneDayStatus(
          day: d,
          routine: items,
          completionStatusByKey: byDay[dayKey(d)] ?? const {},
          paused: GamificationRepository.isPaused(pauses, d),
        );
      },
      today: n,
      lookbackDays: lookbackDays,
    );
  }

  Future<AchievementStats> stats() async {
    Iterable<String> days(List<String> keys, String prefix) => keys.map((k) => k.substring(prefix.length));
    final daily = await gamification.keysWithPrefix('daily:');
    final elastic = await gamification.keysWithPrefix('wear:elastics:');
    final retainer = await gamification.keysWithPrefix('wear:retainer:');
    final removable = await gamification.keysWithPrefix('wear:removable:');
    final instr = (await instructions.current()).where((i) => i.status != 'closed' || i.readAt != null).toList();
    final appts = await appointments.all();
    final streak = await hygieneStreak();
    return AchievementStats(
      dailyRoutineDays: daily.length,
      hygieneBestStreak: streak.best,
      elasticBestRun: bestConsecutiveRun(days(elastic, 'wear:elastics:')),
      elasticGoalDays: elastic.length,
      nightBestRun: bestConsecutiveRun({
        ...days(retainer, 'wear:retainer:'),
        ...days(removable, 'wear:removable:'),
      }),
      retainerGoalDays: retainer.length,
      attendedAppointments: appts.where((a) => a.status == 'attended').length,
      instructionsTotal: instr.length,
      instructionsRead: instr.where((i) => i.readAt != null).length,
      completePhotoSets: PhotoRepository.completeSets(await photos.all()),
      elasticChallengesWeekly: (await gamification.keysWithPrefix('challenge:elastic7:')).length,
      elasticChallengesMonthly: (await gamification.keysWithPrefix('challenge:elastic30:')).length,
    );
  }

  Future<EngineOutcome> evaluateAchievements() async {
    final already = await gamification.unlockedIds();
    final fresh = newlyUnlocked(await stats(), already);
    if (fresh.isNotEmpty) {
      await gamification.unlock(fresh);
      for (final id in fresh) {
        await adherenceRepo?.addInbox(
          kind: 'achievement',
          title: 'Nova medalha: ${achievementById(id)?.title ?? id}',
          route: '/achievements',
          dedupeKey: 'medal:$id',
        );
      }
    }
    final level = levelFromTotalXp(await gamification.totalXp()).level;
    final all = {...already, ...fresh};
    await gamification.unlockItems(
        mascotCatalog.where((i) => i.unlockedBy(level: level, achievements: all)).map((i) => i.id));
    return EngineOutcome(newAchievements: fresh);
  }

  /// Executado ao abrir o app: reavalia ontem e hoje (sessões noturnas).
  Future<EngineOutcome> catchUp() async {
    final n = now();
    final y = await checkDay(DateTime(n.year, n.month, n.day - 1));
    return y.merge(await checkDay(n));
  }
}

class ElasticInputs {
  const ElasticInputs({
    required this.prescription,
    required this.plan,
    required this.changes,
    required this.acknowledged,
    required this.recent,
  });
  final Prescription? prescription;
  final ElasticChangePlan? plan;
  final List<DateTime> changes;
  final List<DateTime> acknowledged;
  final List<ElasticReplacement> recent;

  ElasticScheduleStatus evaluate(DateTime now) =>
      ElasticScheduleEngine.evaluate(plan: plan, changes: changes, now: now, acknowledged: acknowledged);
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
