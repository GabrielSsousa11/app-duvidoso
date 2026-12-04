import '../../../core/utils/time_utils.dart';

enum DayStatus { complete, incomplete, paused, noRoutine }

/// Marcos do "foguinho" de higiene.
const streakMilestones = [3, 7, 15, 30, 60, 90, 180, 365];

class StreakResult {
  const StreakResult({required this.current, required this.best, required this.todayDone});
  final int current;
  final int best;
  final bool todayDone;

  int? get nextMilestone {
    for (final m in streakMilestones) {
      if (m > current) return m;
    }
    return null;
  }

  /// Índice do maior marco alcançado (‑1 se nenhum) — usado para o tamanho
  /// da chama.
  int get milestoneIndex {
    var idx = -1;
    for (var i = 0; i < streakMilestones.length; i++) {
      if (current >= streakMilestones[i]) idx = i;
    }
    return idx;
  }
}

/// Calcula a sequência. Dias pausados (pausa justificada) e dias sem rotina
/// programada não quebram nem contam — retomar não pune o paciente.
/// O dia de hoje ainda em andamento não quebra a sequência.
StreakResult computeStreak(
  DayStatus Function(DateTime day) statusOf, {
  required DateTime today,
  int lookbackDays = 400,
}) {
  final t = startOfLocalDay(today);
  final todayStatus = statusOf(t);
  final todayDone = todayStatus == DayStatus.complete;

  int current = 0;
  bool currentOpen = true;
  int run = 0;
  int best = 0;

  for (var i = 0; i < lookbackDays; i++) {
    final d = DateTime(t.year, t.month, t.day - i);
    final s = statusOf(d);
    switch (s) {
      case DayStatus.complete:
        run++;
        if (currentOpen) current = run;
        if (run > best) best = run;
      case DayStatus.paused:
      case DayStatus.noRoutine:
        break;
      case DayStatus.incomplete:
        if (i == 0) break; // hoje ainda pode ser concluído
        currentOpen = false;
        run = 0;
    }
  }
  return StreakResult(current: current, best: best, todayDone: todayDone);
}

/// Maior sequência de dias consecutivos dentro de um conjunto de dias.
int bestConsecutiveRun(Iterable<String> dayKeys) {
  final days = dayKeys.map(parseDayKey).toSet().toList()..sort();
  var best = 0, run = 0;
  DateTime? prev;
  for (final d in days) {
    if (prev != null && DateTime(prev.year, prev.month, prev.day + 1) == d) {
      run++;
    } else {
      run = 1;
    }
    if (run > best) best = run;
    prev = d;
  }
  return best;
}
