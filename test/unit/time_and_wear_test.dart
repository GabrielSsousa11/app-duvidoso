import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/utils/time_utils.dart';
import 'package:ortho_life/features/wear/domain/wear_calculator.dart';

void main() {
  group('mergeIntervals', () {
    test('une sobrepostos e adjacentes, ignora vazios', () {
      final a = DateTime(2026, 1, 1, 8);
      final merged = mergeIntervals([
        TimeInterval(a, a.add(const Duration(hours: 2))),
        TimeInterval(a.add(const Duration(hours: 1)), a.add(const Duration(hours: 3))),
        TimeInterval(a.add(const Duration(hours: 3)), a.add(const Duration(hours: 4))),
        TimeInterval(a.add(const Duration(hours: 6)), a.add(const Duration(hours: 5))),
      ]);
      expect(merged, hasLength(1));
      expect(merged.single.duration, const Duration(hours: 4));
    });
  });

  group('wearForDay', () {
    test('sessão que atravessa a meia-noite é dividida entre os dias', () {
      final spans = [WearSpan(start: DateTime(2026, 3, 10, 22), end: DateTime(2026, 3, 11, 7))];
      final now = DateTime(2026, 3, 12);
      expect(wearForDay(spans, DateTime(2026, 3, 10), now: now).worn, const Duration(hours: 2));
      expect(wearForDay(spans, DateTime(2026, 3, 11), now: now).worn, const Duration(hours: 7));
    });

    test('registros sobrepostos não são contados duas vezes', () {
      final spans = [
        WearSpan(start: DateTime(2026, 3, 10, 8), end: DateTime(2026, 3, 10, 12)),
        WearSpan(start: DateTime(2026, 3, 10, 10), end: DateTime(2026, 3, 10, 14)),
      ];
      final d = wearForDay(spans, DateTime(2026, 3, 10), now: DateTime(2026, 3, 11), targetHours: 12);
      expect(d.worn, const Duration(hours: 6));
      expect(d.adherencePercent, closeTo(50, 0.001));
    });

    test('sessão aberta conta até agora (persistência por timestamp)', () {
      final now = DateTime(2026, 3, 10, 15, 30);
      final spans = [WearSpan(start: DateTime(2026, 3, 10, 14))];
      expect(wearForDay(spans, DateTime(2026, 3, 10), now: now).worn, const Duration(minutes: 90));
    });

    test('adesão limitada a 100% e nula sem meta', () {
      expect(adherence(const Duration(hours: 30), 22), 100);
      expect(adherence(const Duration(hours: 11), 22), closeTo(50, 1e-9));
      expect(adherence(const Duration(hours: 5), null), isNull);
      expect(adherence(const Duration(hours: 5), 0), isNull);
    });

    test('série diária respeita o intervalo', () {
      final s = wearSeries([], from: DateTime(2026, 1, 30), to: DateTime(2026, 2, 2), now: DateTime(2026, 2, 3));
      expect(s.map((e) => dayKey(e.day)), ['2026-01-30', '2026-01-31', '2026-02-01', '2026-02-02']);
    });
  });

  group('validateSpan', () {
    final now = DateTime(2026, 5, 5, 12);
    test('rejeita término antes do início e futuro', () {
      expect(validateSpan(now, now.subtract(const Duration(hours: 1)), now: now), isNotNull);
      expect(validateSpan(now.add(const Duration(hours: 2)), null, now: now), isNotNull);
      expect(validateSpan(now.subtract(const Duration(hours: 3)), now, now: now), isNull);
      expect(validateSpan(now.subtract(const Duration(hours: 60)), now, now: now), isNotNull);
    });
  });

  test('isoWeekKey e dayKey', () {
    expect(isoWeekKey(DateTime(2026, 1, 1)), '2026-W01');
    expect(isoWeekKey(DateTime(2027, 1, 1)), '2026-W53');
    expect(dayKey(DateTime(2026, 12, 4, 23, 59)), '2026-12-04');
    expect(parseDayKey('2026-02-09'), DateTime(2026, 2, 9));
  });
}
