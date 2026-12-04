/// Gera um arquivo iCalendar (RFC 5545) para exportar a consulta a um
/// calendário externo, sem dependências nem permissões de calendário.
String buildIcs({
  required String uid,
  required DateTime start,
  required int durationMinutes,
  required String summary,
  String? location,
  String? description,
  List<int> alarmsMinutesBefore = const [],
  DateTime? stamp,
}) {
  String fmt(DateTime t) {
    final u = t.toUtc();
    String two(int v) => v.toString().padLeft(2, '0');
    return '${u.year}${two(u.month)}${two(u.day)}T${two(u.hour)}${two(u.minute)}${two(u.second)}Z';
  }

  String esc(String s) =>
      s.replaceAll(r'\', r'\\').replaceAll(';', r'\;').replaceAll(',', r'\,').replaceAll('\n', r'\n');

  final lines = <String>[
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    'PRODID:-//ORTHO LIFE//Smart Orthodontic Care//PT-BR',
    'CALSCALE:GREGORIAN',
    'BEGIN:VEVENT',
    'UID:$uid@ortholife.app',
    'DTSTAMP:${fmt(stamp ?? DateTime.now())}',
    'DTSTART:${fmt(start)}',
    'DTEND:${fmt(start.add(Duration(minutes: durationMinutes)))}',
    'SUMMARY:${esc(summary)}',
    if (location != null && location.isNotEmpty) 'LOCATION:${esc(location)}',
    if (description != null && description.isNotEmpty) 'DESCRIPTION:${esc(description)}',
    for (final m in alarmsMinutesBefore) ...[
      'BEGIN:VALARM',
      'ACTION:DISPLAY',
      'DESCRIPTION:${esc(summary)}',
      'TRIGGER:-PT${m}M',
      'END:VALARM',
    ],
    'END:VEVENT',
    'END:VCALENDAR',
  ];
  return '${lines.join('\r\n')}\r\n';
}
