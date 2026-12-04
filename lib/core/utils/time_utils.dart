/// Utilitários de tempo puros (sem dependência de Flutter) para cálculos
/// de rotina. Todos os cálculos de "dia" usam o horário LOCAL do aparelho,
/// enquanto os instantes são persistidos em UTC no banco.
library;

/// Intervalo semiaberto [start, end).
class TimeInterval {
  const TimeInterval(this.start, this.end);
  final DateTime start;
  final DateTime end;

  Duration get duration => end.isAfter(start) ? end.difference(start) : Duration.zero;

  /// Interseção com outro intervalo, ou `null` se não houver.
  TimeInterval? intersect(TimeInterval other) {
    final s = start.isAfter(other.start) ? start : other.start;
    final e = end.isBefore(other.end) ? end : other.end;
    return e.isAfter(s) ? TimeInterval(s, e) : null;
  }

  @override
  String toString() => 'TimeInterval($start → $end)';
}

/// Início do dia local que contém [t].
DateTime startOfLocalDay(DateTime t) {
  final l = t.toLocal();
  return DateTime(l.year, l.month, l.day);
}

/// Intervalo do dia local (lida com horário de verão: usa a data seguinte à
/// meia-noite em vez de somar 24h).
TimeInterval localDayInterval(DateTime day) {
  final s = startOfLocalDay(day);
  final e = DateTime(s.year, s.month, s.day + 1);
  return TimeInterval(s, e);
}

/// Chave estável de dia no formato `aaaa-mm-dd` (horário local).
String dayKey(DateTime t) {
  final l = t.toLocal();
  return '${l.year.toString().padLeft(4, '0')}-'
      '${l.month.toString().padLeft(2, '0')}-'
      '${l.day.toString().padLeft(2, '0')}';
}

DateTime parseDayKey(String key) {
  final p = key.split('-').map(int.parse).toList();
  return DateTime(p[0], p[1], p[2]);
}

/// Chave da semana ISO-8601 (ex.: `2026-W49`).
String isoWeekKey(DateTime t) {
  final d = startOfLocalDay(t);
  // Quinta-feira da mesma semana define o ano ISO.
  final thursday = DateTime(d.year, d.month, d.day + (4 - d.weekday));
  final firstJan = DateTime(thursday.year, 1, 1);
  final week = ((thursday.difference(firstJan).inHours / 24).round() ~/ 7) + 1;
  return '${thursday.year}-W${week.toString().padLeft(2, '0')}';
}

/// Une intervalos sobrepostos ou adjacentes, para que registros duplicados
/// ou sobrepostos não sejam contados duas vezes.
List<TimeInterval> mergeIntervals(Iterable<TimeInterval> input) {
  final list = input.where((i) => i.end.isAfter(i.start)).toList()
    ..sort((a, b) => a.start.compareTo(b.start));
  final out = <TimeInterval>[];
  for (final i in list) {
    if (out.isNotEmpty && !i.start.isAfter(out.last.end)) {
      final last = out.removeLast();
      out.add(TimeInterval(last.start, i.end.isAfter(last.end) ? i.end : last.end));
    } else {
      out.add(i);
    }
  }
  return out;
}

/// Soma do tempo dos [intervals] (após união) dentro de [window].
Duration coveredDuration(Iterable<TimeInterval> intervals, TimeInterval window) {
  var total = Duration.zero;
  for (final i in mergeIntervals(intervals)) {
    final x = i.intersect(window);
    if (x != null) total += x.duration;
  }
  return total;
}

/// Formata minutos do dia como HH:mm.
String formatMinutesOfDay(int minutes) {
  final h = (minutes ~/ 60) % 24;
  final m = minutes % 60;
  return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
}

/// Formata uma duração como "3 h 25 min" / "12 min".
String formatDurationShort(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes % 60;
  if (h == 0) return '$m min';
  if (m == 0) return '$h h';
  return '$h h $m min';
}

/// Formata cronômetro HH:MM:SS.
String formatClock(Duration d) {
  final h = d.inHours.toString().padLeft(2, '0');
  final m = (d.inMinutes % 60).toString().padLeft(2, '0');
  final s = (d.inSeconds % 60).toString().padLeft(2, '0');
  return '$h:$m:$s';
}

/// Bit do dia da semana (segunda = bit 0 … domingo = bit 6).
int weekdayBit(DateTime t) => 1 << (t.toLocal().weekday - 1);
const int everyDayMask = 0x7F;
