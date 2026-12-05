import 'package:flutter/foundation.dart' show immutable;

import '../../../core/utils/time_utils.dart';

/// Estado de cada dia no "Desafio 7 Dias de Elásticos".
enum ChallengeDayState {
  /// Meta prescrita cumprida (horas e trocas programadas).
  met('Meta registrada'),

  /// Dia atual, ainda em andamento.
  today('Hoje'),

  /// Dia futuro.
  future('Ainda não chegou'),

  /// Sem prescrição de elásticos nesse dia.
  noPrescription('Sem prescrição'),

  /// Registros insuficientes para confirmar a meta (não é falha confirmada).
  insufficient('Registro insuficiente'),

  /// Pausa autorizada (orientação profissional ou pausa declarada).
  paused('Pausa autorizada');

  const ChallengeDayState(this.label);
  final String label;
}

/// Dados de um dia para avaliar o desafio. Os valores são autorrelatados.
@immutable
class ChallengeDayInput {
  const ChallengeDayInput({
    required this.day,
    this.targetHours,
    this.wornHours = 0,
    this.scheduledChanges = 0,
    this.changes = 0,
    this.paused = false,
  });
  final DateTime day;
  final double? targetHours;
  final double wornHours;
  final int scheduledChanges;
  final int changes;
  final bool paused;

  bool get hasPrescription => (targetHours != null && targetHours! > 0) || scheduledChanges > 0;

  /// Elegível quando as horas registradas alcançam a meta (se houver) e as
  /// trocas programadas foram registradas (se houver). Considera horas, não só
  /// o número de trocas.
  bool get eligible {
    if (!hasPrescription) return false;
    final hoursOk = targetHours == null || targetHours! <= 0 || wornHours + 1e-9 >= targetHours!;
    final changesOk = scheduledChanges <= 0 || changes >= scheduledChanges;
    return hoursOk && changesOk;
  }
}

@immutable
class WeeklyChallengeStatus {
  const WeeklyChallengeStatus({
    required this.weekStart,
    required this.days,
    required this.metCount,
  });
  final DateTime weekStart;
  final List<({DateTime day, ChallengeDayState state})> days;
  final int metCount;

  static const required = 7;
  bool get completed => metCount >= required;
  String get periodKey => isoWeekKey(weekStart);
}

abstract final class ChallengeEngine {
  /// XP do desafio semanal (configurável na tabela de XP).
  static DateTime mondayOf(DateTime d) {
    final s = startOfLocalDay(d);
    return DateTime(s.year, s.month, s.day - (s.weekday - 1));
  }

  /// Avalia a semana (segunda a domingo) que contém [today].
  static WeeklyChallengeStatus week({
    required DateTime today,
    required ChallengeDayInput Function(DateTime day) dayInput,
  }) {
    final monday = mondayOf(today);
    final todayKey = dayKey(today);
    final out = <({DateTime day, ChallengeDayState state})>[];
    var met = 0;
    for (var i = 0; i < 7; i++) {
      final d = DateTime(monday.year, monday.month, monday.day + i);
      final k = dayKey(d);
      ChallengeDayState st;
      if (k.compareTo(todayKey) > 0) {
        st = ChallengeDayState.future;
      } else {
        final input = dayInput(d);
        if (input.paused) {
          st = ChallengeDayState.paused;
        } else if (!input.hasPrescription) {
          st = ChallengeDayState.noPrescription;
        } else if (input.eligible) {
          st = ChallengeDayState.met;
          met++;
        } else if (k == todayKey) {
          st = ChallengeDayState.today;
        } else {
          st = ChallengeDayState.insufficient;
        }
      }
      out.add((day: d, state: st));
    }
    return WeeklyChallengeStatus(weekStart: monday, days: out, metCount: met);
  }

  /// Sequência de dias elegíveis consecutivos terminando em [today] (o dia
  /// atual só conta se já estiver elegível). Pausas autorizadas e dias sem
  /// prescrição não quebram nem somam.
  static ({int length, DateTime? start}) currentRun({
    required DateTime today,
    required ChallengeDayInput Function(DateTime day) dayInput,
    int lookbackDays = 120,
  }) {
    var len = 0;
    DateTime? start;
    final t = startOfLocalDay(today);
    for (var i = 0; i <= lookbackDays; i++) {
      final d = DateTime(t.year, t.month, t.day - i);
      final input = dayInput(d);
      if (input.paused || !input.hasPrescription) {
        if (i == 0) continue;
        continue;
      }
      if (input.eligible) {
        len++;
        start = d;
      } else if (i == 0) {
        continue; // hoje ainda em andamento
      } else {
        break;
      }
    }
    return (length: len, start: start);
  }
}
