import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/features/adherence/domain/adherence_engine.dart';
import 'package:ortho_life/features/elastics/domain/challenge_engine.dart';
import 'package:ortho_life/features/elastics/domain/elastic_schedule_engine.dart';

CategoryInput _c(AdherenceCategory c, double reg, double? goal, {GoalState s = GoalState.active, bool rec = true}) =>
    CategoryInput(category: c, state: s, goal: goal, registered: reg, hasRecords: rec);

void main() {
  group('AdherenceEngine', () {
    test('exemplo do documento: (81,82 + 66,67)/2 = 74,24 → 74%', () {
      final r = AdherenceEngine.compute([
        _c(AdherenceCategory.elastics, 18, 22),
        _c(AdherenceCategory.hygiene, 2, 3),
      ]);
      expect(r.categories[0].percent, closeTo(81.82, .01));
      expect(r.categories[1].percent, closeTo(66.67, .01));
      expect(r.overall, closeTo(74.24, .01));
      expect(r.displayPercent, 74);
      expect(r.band, AdherenceBand.close);
    });

    test('exceder a meta não passa de 100% por categoria', () {
      expect(AdherenceEngine.categoryPercent(30, 22), 100);
    });

    test('metas inativas não reduzem a adesão', () {
      final r = AdherenceEngine.compute([
        _c(AdherenceCategory.elastics, 22, 22),
        _c(AdherenceCategory.retainer, 0, 8, s: GoalState.paused),
        _c(AdherenceCategory.removable, 0, 10, s: GoalState.suspended),
        _c(AdherenceCategory.aligner, 0, 22, s: GoalState.notStarted),
        _c(AdherenceCategory.hygiene, 0, null, s: GoalState.noGoal),
      ]);
      expect(r.overall, 100);
      expect(r.displayPercent, 100);
      expect(r.band, AdherenceBand.complete);
    });

    test('sem metas: nunca 0% nem 100% automaticamente', () {
      final r = AdherenceEngine.compute([_c(AdherenceCategory.elastics, 5, null, s: GoalState.noGoal)]);
      expect(r.overall, isNull);
      expect(r.displayPercent, isNull);
      expect(r.hasGoals, isFalse);
      expect(AdherenceEngine.compute(const []).overall, isNull);
    });

    test('99,6% não é exibido como 100%', () {
      final r = AdherenceEngine.compute([_c(AdherenceCategory.elastics, 21.92, 22)]);
      expect(r.displayPercent, 99);
    });

    test('pesos configuráveis', () {
      final r = AdherenceEngine.compute(
        [_c(AdherenceCategory.elastics, 22, 22), _c(AdherenceCategory.hygiene, 0, 3)],
        weights: {AdherenceCategory.elastics: 3},
      );
      expect(r.overall, 75);
    });

    test('faixas de cor', () {
      expect(AdherenceBand.of(0), AdherenceBand.starting);
      expect(AdherenceBand.of(39), AdherenceBand.starting);
      expect(AdherenceBand.of(40), AdherenceBand.building);
      expect(AdherenceBand.of(70), AdherenceBand.close);
      expect(AdherenceBand.of(90), AdherenceBand.almost);
      expect(AdherenceBand.of(100), AdherenceBand.complete);
    });

    test('estatísticas: dias sem registro não entram na média', () {
      AdherenceDay day(int i, double? reg, {bool rec = true}) => AdherenceDay(
            day: DateTime(2026, 6, i),
            result: AdherenceEngine.compute(reg == null ? const [] : [_c(AdherenceCategory.elastics, reg, 20, rec: rec)]),
          );
      final s = AdherenceSummary.of([
        day(1, 20),
        day(2, 10),
        day(3, 0, rec: false), // sem registro: sinalizado, fora da média
        day(4, null), // sem meta
        day(5, 20),
        day(6, 20),
      ]);
      expect(s.average, closeTo((100 + 50 + 100 + 100) / 4, .001));
      expect(s.daysWithoutData, 1);
      expect(s.goalDays, 3);
      expect(s.incompleteDays, 1);
      expect(s.bestStreak, 2);
      expect(s.currentStreak, 2);
    });
  });

  group('ElasticScheduleEngine', () {
    final day = DateTime(2026, 6, 10);
    DateTime at(int h, [int m = 0]) => DateTime(day.year, day.month, day.day, h, m);
    const times = ElasticChangePlan(
      protocol: ChangeProtocol.times,
      slots: [ChangeSlot(7 * 60), ChangeSlot(13 * 60), ChangeSlot(21 * 60)],
    );

    test('três trocas em horários específicos não viram "a cada 8 h"', () {
      expect(times.scheduledPerDay, 3);
      final s = ElasticScheduleEngine.evaluate(plan: times, changes: [at(7, 5)], now: at(9));
      expect(s.nextChange, at(13));
      expect(s.state, ElasticCardState.upToDate);
      expect(s.doneToday, 1);
    });

    test('estados: chegando, hora da troca, pendente, concluído', () {
      expect(ElasticScheduleEngine.evaluate(plan: times, changes: [at(7)], now: at(12, 30)).state,
          ElasticCardState.approaching);
      expect(ElasticScheduleEngine.evaluate(plan: times, changes: [at(7)], now: at(13, 20)).state, ElasticCardState.due);
      expect(ElasticScheduleEngine.evaluate(plan: times, changes: [at(7)], now: at(15)).state,
          ElasticCardState.overdue);
      final done = ElasticScheduleEngine.evaluate(plan: times, changes: [at(7), at(13), at(21)], now: at(22));
      expect(done.state, ElasticCardState.allDone);
      expect(done.nextChange, DateTime(2026, 6, 11, 7), reason: 'próxima troca amanhã');
    });

    test('sem prescrição: estado neutro, sem alarmes', () {
      final s = ElasticScheduleEngine.evaluate(plan: null, changes: [at(7)], now: at(9));
      expect(s.state, ElasticCardState.noRoutine);
      expect(s.nextChange, isNull);
      expect(ElasticScheduleEngine.upcoming(plan: null, changes: const [], now: at(9)), isEmpty);
    });

    test('intervalo: conta a partir da última troca persistida (atravessa a meia-noite)', () {
      final plan = ElasticChangePlan.from(changeEveryHours: 8, hoursPerDay: 22)!;
      expect(plan.protocol, ChangeProtocol.interval);
      expect(plan.scheduledPerDay, 2);
      final s = ElasticScheduleEngine.evaluate(plan: plan, changes: [at(20)], now: DateTime(2026, 6, 11, 3));
      expect(s.nextChange, DateTime(2026, 6, 11, 4));
      expect(s.state, ElasticCardState.approaching);
      expect(s.doneToday, 0);
      expect(s.countdown, const Duration(hours: 1));
    });

    test('mesmo resultado após "reiniciar" (função pura de timestamps)', () {
      final a = ElasticScheduleEngine.evaluate(plan: times, changes: [at(7)], now: at(10));
      final b = ElasticScheduleEngine.evaluate(plan: times, changes: [at(7)], now: at(10));
      expect(a.nextChange, b.nextChange);
      expect(a.state, b.state);
    });

    test('mudança de horário do aparelho para trás não gera estado inválido', () {
      final s = ElasticScheduleEngine.evaluate(plan: times, changes: [at(13)], now: at(8));
      expect(s.lastChange, isNull, reason: 'registro "no futuro" não é tratado como última troca');
      expect(s.doneToday, 1);
    });

    test('pausado por orientação', () {
      final p = ElasticChangePlan.from(changeEveryHours: 8, status: 'paused')!;
      expect(ElasticScheduleEngine.evaluate(plan: p, changes: const [], now: at(9)).state, ElasticCardState.paused);
    });

    test('slots: codificação persistida', () {
      final enc = ChangeSlot.encode(const [ChangeSlot(780, label: 'Após almoço'), ChangeSlot(420)]);
      expect(ChangeSlot.decode(enc), const [ChangeSlot(420), ChangeSlot(780, label: 'Após almoço')]);
      expect(ChangeSlot.decode('x@abc;@2000'), isEmpty);
    });

    test('próximos lembretes: só horários não cumpridos', () {
      final up = ElasticScheduleEngine.upcoming(plan: times, changes: [at(7)], now: at(9), days: 1);
      expect(up.map((u) => u.at), [at(13), at(21)]);
    });
  });

  group('ChallengeEngine', () {
    final wednesday = DateTime(2026, 6, 10, 15); // quarta-feira
    test('estados da semana e contagem x/7', () {
      final s = ChallengeEngine.week(
        today: wednesday,
        dayInput: (d) => switch (d.day) {
          8 => ChallengeDayInput(day: d, targetHours: 20, wornHours: 21, scheduledChanges: 3, changes: 3),
          9 => ChallengeDayInput(day: d, targetHours: 20, wornHours: 21, scheduledChanges: 3, changes: 1),
          10 => ChallengeDayInput(day: d, targetHours: 20, wornHours: 5),
          _ => ChallengeDayInput(day: d),
        },
      );
      expect(s.days.map((d) => d.state), [
        ChallengeDayState.met,
        ChallengeDayState.insufficient, // horas ok mas trocas não
        ChallengeDayState.today,
        ChallengeDayState.future,
        ChallengeDayState.future,
        ChallengeDayState.future,
        ChallengeDayState.future,
      ]);
      expect(s.metCount, 1);
      expect(s.completed, isFalse);
    });

    test('considera horas, não apenas trocas', () {
      final i = ChallengeDayInput(day: wednesday, targetHours: 22, wornHours: 4, scheduledChanges: 3, changes: 3);
      expect(i.eligible, isFalse);
    });

    test('pausa autorizada e dias sem prescrição', () {
      final s = ChallengeEngine.week(
        today: DateTime(2026, 6, 14),
        dayInput: (d) => d.day == 8 ? ChallengeDayInput(day: d, paused: true, targetHours: 20) : ChallengeDayInput(day: d),
      );
      expect(s.days.first.state, ChallengeDayState.paused);
      expect(s.days[1].state, ChallengeDayState.noPrescription);
    });

    test('7 dias elegíveis concluem o desafio', () {
      final s = ChallengeEngine.week(
        today: DateTime(2026, 6, 14, 23),
        dayInput: (d) => ChallengeDayInput(day: d, targetHours: 20, wornHours: 20),
      );
      expect(s.completed, isTrue);
      expect(s.periodKey, '2026-W24');
    });

    test('sequência atual ignora pausas e hoje em andamento', () {
      final r = ChallengeEngine.currentRun(
        today: DateTime(2026, 6, 10),
        dayInput: (d) => switch (d.day) {
          10 => ChallengeDayInput(day: d, targetHours: 20, wornHours: 1),
          8 => ChallengeDayInput(day: d, paused: true),
          5 => ChallengeDayInput(day: d, targetHours: 20, wornHours: 1),
          _ => ChallengeDayInput(day: d, targetHours: 20, wornHours: 20),
        },
      );
      expect(r.length, 3); // 9, 7, 6
      expect(r.start, DateTime(2026, 6, 6));
    });
  });
}
