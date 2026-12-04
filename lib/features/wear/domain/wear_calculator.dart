import '../../../core/utils/time_utils.dart';

/// Tipos de dispositivo cujo tempo de uso é cronometrado.
enum WearKind {
  elastics('Elásticos'),
  retainer('Contenção'),
  removable('Aparelho móvel'),
  aligner('Alinhadores');

  const WearKind(this.label);
  final String label;

  static WearKind byName(String n) => WearKind.values.firstWhere((e) => e.name == n);
}

/// Sessão de uso registrada (independente da camada de dados).
class WearSpan {
  const WearSpan({required this.start, this.end});
  final DateTime start;
  final DateTime? end;

  /// Sessões abertas contam até [now]. Usa timestamps persistidos, portanto o
  /// cálculo continua correto mesmo após o app ser fechado.
  TimeInterval toInterval(DateTime now) => TimeInterval(start, end ?? now);
}

class DailyWear {
  const DailyWear({required this.day, required this.worn, this.targetHours});
  final DateTime day;
  final Duration worn;
  final double? targetHours;

  /// Adesão = min(100, horas registradas ÷ horas prescritas × 100).
  /// `null` quando não há meta prescrita registrada: só o tempo é exibido.
  double? get adherencePercent => adherence(worn, targetHours);

  bool get goalMet => adherencePercent != null && adherencePercent! >= 100;
}

double? adherence(Duration worn, double? targetHours) {
  if (targetHours == null || targetHours <= 0) return null;
  final pct = worn.inSeconds / 3600 / targetHours * 100;
  return pct > 100 ? 100 : pct;
}

/// Tempo usado em cada dia local. Sessões que atravessam a meia-noite são
/// divididas entre os dias; sessões sobrepostas são unidas.
DailyWear wearForDay(
  Iterable<WearSpan> spans,
  DateTime day, {
  required DateTime now,
  double? targetHours,
}) {
  final window = localDayInterval(day);
  final clipped = TimeInterval(
    window.start,
    window.end.isAfter(now) ? (now.isAfter(window.start) ? now : window.start) : window.end,
  );
  final worn = coveredDuration(spans.map((s) => s.toInterval(now)), clipped);
  return DailyWear(day: window.start, worn: worn, targetHours: targetHours);
}

List<DailyWear> wearSeries(
  Iterable<WearSpan> spans, {
  required DateTime from,
  required DateTime to,
  required DateTime now,
  double? Function(DateTime day)? targetFor,
}) {
  final out = <DailyWear>[];
  var d = startOfLocalDay(from);
  final last = startOfLocalDay(to);
  final list = spans.toList();
  while (!d.isAfter(last)) {
    out.add(wearForDay(list, d, now: now, targetHours: targetFor?.call(d)));
    d = DateTime(d.year, d.month, d.day + 1);
  }
  return out;
}

/// Valida um registro manual/corrigido. Retorna mensagem de erro ou `null`.
String? validateSpan(DateTime start, DateTime? end, {required DateTime now}) {
  if (start.isAfter(now.add(const Duration(minutes: 1)))) {
    return 'O início não pode estar no futuro.';
  }
  if (end != null) {
    if (!end.isAfter(start)) return 'O término deve ser depois do início.';
    if (end.isAfter(now.add(const Duration(minutes: 1)))) {
      return 'O término não pode estar no futuro.';
    }
    if (end.difference(start) > const Duration(hours: 48)) {
      return 'Um único registro não pode passar de 48 horas. Divida em partes.';
    }
  }
  return null;
}
