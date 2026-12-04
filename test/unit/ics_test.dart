import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/features/calendar/domain/ics.dart';

void main() {
  test('gera iCalendar válido com escape e alarmes', () {
    final ics = buildIcs(
      uid: 'abc',
      start: DateTime.utc(2026, 7, 1, 17, 30),
      durationMinutes: 45,
      summary: 'Manutenção; ortodôntica, retorno',
      location: 'Clínica Sorriso',
      alarmsMinutesBefore: [1440, 120],
      stamp: DateTime.utc(2026, 6, 1),
    );
    expect(ics, contains('DTSTART:20260701T173000Z'));
    expect(ics, contains('DTEND:20260701T181500Z'));
    expect(ics, contains(r'SUMMARY:Manutenção\; ortodôntica\, retorno'));
    expect(RegExp('BEGIN:VALARM').allMatches(ics).length, 2);
    expect(ics, contains('TRIGGER:-PT120M'));
    expect(ics.endsWith('END:VCALENDAR\r\n'), isTrue);
  });
}
