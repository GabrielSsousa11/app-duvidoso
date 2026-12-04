import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/utils/time_utils.dart';
import 'package:ortho_life/features/gamification/domain/achievements.dart';
import 'package:ortho_life/features/gamification/domain/levels.dart';
import 'package:ortho_life/features/gamification/domain/streak.dart';
import 'package:ortho_life/features/gamification/domain/xp_rules.dart';

void main() {
  group('níveis', () {
    test('fórmula ceil(100 × nível^1,35)', () {
      expect(xpToAdvance(1), 100);
      expect(xpToAdvance(2), 255); // 100 × 2^1,35 = 254,9…
      expect(xpToAdvance(10), 2239);
    });
    test('nível a partir do XP total', () {
      expect(levelFromTotalXp(0).level, 1);
      expect(levelFromTotalXp(99).level, 1);
      final s = levelFromTotalXp(100);
      expect(s.level, 2);
      expect(s.xpIntoLevel, 0);
      expect(levelFromTotalXp(355).level, 3);
    });
    test('títulos', () {
      expect(levelTitle(1), 'Iniciante do Sorriso');
      expect(levelTitle(7), 'Aprendiz da Higiene');
      expect(levelTitle(100), 'Lenda Ortodôntica');
      expect(nextTitleMilestone(10)!.key, 20);
    });
  });

  group('sequência (foguinho)', () {
    final today = DateTime(2026, 6, 10);
    DayStatus Function(DateTime) from(Map<String, DayStatus> m) =>
        (d) => m[dayKey(d)] ?? DayStatus.incomplete;

    test('hoje incompleto não quebra a sequência', () {
      final r = computeStreak(from({
        '2026-06-09': DayStatus.complete,
        '2026-06-08': DayStatus.complete,
        '2026-06-07': DayStatus.complete,
      }), today: today);
      expect(r.current, 3);
      expect(r.todayDone, isFalse);
      expect(r.milestoneIndex, 0);
      expect(r.nextMilestone, 7);
    });

    test('pausa justificada não quebra nem conta', () {
      final r = computeStreak(from({
        '2026-06-10': DayStatus.complete,
        '2026-06-09': DayStatus.paused,
        '2026-06-08': DayStatus.paused,
        '2026-06-07': DayStatus.complete,
        '2026-06-06': DayStatus.incomplete,
        '2026-06-05': DayStatus.complete,
        '2026-06-04': DayStatus.complete,
        '2026-06-03': DayStatus.complete,
      }), today: today);
      expect(r.current, 2);
      expect(r.best, 3);
    });
  });

  test('maior sequência consecutiva', () {
    expect(bestConsecutiveRun(['2026-01-01', '2026-01-02', '2026-01-04', '2026-01-05', '2026-01-06']), 3);
    expect(bestConsecutiveRun([]), 0);
    expect(bestConsecutiveRun(['2026-02-28', '2026-03-01']), 2);
  });

  test('limite de trocas de elásticos pontuadas', () {
    expect(maxScoredElasticChanges(changeEveryHours: null), 0);
    expect(maxScoredElasticChanges(changeEveryHours: 12, hoursPerDay: 22), 1);
    expect(maxScoredElasticChanges(changeEveryHours: 8), 3);
    expect(maxScoredElasticChanges(changeEveryHours: 48), 1);
  });

  test('chaves de idempotência estáveis', () {
    final d = DateTime(2026, 6, 10, 9);
    expect(XpKeys.routineItem('abc', d), 'routine:abc:2026-06-10');
    expect(XpKeys.weekly(d), 'weekly:2026-W24');
  });

  group('medalhas', () {
    test('desbloqueio por estatísticas', () {
      const s = AchievementStats(dailyRoutineDays: 30, hygieneBestStreak: 7, attendedAppointments: 2);
      final ids = newlyUnlocked(s, {'primeiros_passos'});
      expect(ids, containsAll(['sorriso_em_chamas', 'guardiao_sorriso']));
      expect(ids, isNot(contains('primeiros_passos')));
      expect(ids, isNot(contains('pontualidade')));
    });
    test('Sorriso Organizado exige pelo menos uma orientação', () {
      expect(newlyUnlocked(const AchievementStats(), {}), isEmpty);
      expect(newlyUnlocked(const AchievementStats(instructionsTotal: 2, instructionsRead: 2), {}),
          ['sorriso_organizado']);
    });
  });
}
