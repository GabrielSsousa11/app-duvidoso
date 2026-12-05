import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/notifications/reminder_planner.dart';

void main() {
  final now = DateTime(2026, 6, 10, 9);
  const brush = ReminderRoutineInput(id: 'b', kind: 'brushing', title: 'Escovação noturna', minutesOfDay: 22 * 60);
  const lateFloss = ReminderRoutineInput(id: 'f', kind: 'floss', title: 'Fio', minutesOfDay: 23 * 60 + 30);

  test('IDs estáveis e sem duplicidade ao reagendar', () {
    final a = planReminders(now: now, prefs: const ReminderPrefs(), routine: [brush]);
    final b = planReminders(now: now, prefs: const ReminderPrefs(), routine: [brush]);
    expect(a.single.id, b.single.id);
    expect(stableId('x'), isNot(stableId('y')));
  });

  test('horário silencioso suprime diários e adia únicos', () {
    const prefs = ReminderPrefs(quietStart: 23 * 60, quietEnd: 7 * 60);
    final r = planReminders(
      now: now,
      prefs: prefs,
      routine: [brush, lateFloss],
      appointments: [
        ReminderAppointmentInput(id: 'a', startAt: DateTime(2026, 6, 12, 8), label: 'Manutenção', offsetsMinutes: [120])
      ],
    );
    expect(r.where((e) => e.daily).map((e) => e.key), ['routine:b']);
    final appt = r.firstWhere((e) => e.category == ReminderCategory.appointments);
    expect(appt.at, DateTime(2026, 6, 12, 7)); // 06:00 → fim do silêncio
  });

  test('categoria desativada e notificações desligadas', () {
    expect(planReminders(now: now, prefs: const ReminderPrefs(enabled: false), routine: [brush]), isEmpty);
    expect(
        planReminders(now: now, prefs: const ReminderPrefs(disabledCategories: {ReminderCategory.brushing}), routine: [brush]),
        isEmpty);
  });


  test('consulta: só antecedências futuras', () {
    final r = planReminders(now: now, prefs: const ReminderPrefs(), appointments: [
      ReminderAppointmentInput(id: 'a', startAt: DateTime(2026, 6, 11, 10), label: 'X', offsetsMinutes: [4320, 1440, 120]),
    ]);
    expect(r.map((e) => e.at), [DateTime(2026, 6, 10, 10), DateTime(2026, 6, 11, 8)]);
  });

  test('troca de elásticos segue a frequência prescrita', () {
    final r = planReminders(
        now: now, prefs: const ReminderPrefs(), lastElasticChange: DateTime(2026, 6, 10, 8), elasticChangeEveryHours: 12);
    expect(r.single.at, DateTime(2026, 6, 10, 20));
    expect(planReminders(now: now, prefs: const ReminderPrefs(), lastElasticChange: DateTime(2026, 6, 10, 8)), isEmpty);
  });

  test('sugestão de horário a partir do padrão de uso', () {
    final times = [for (var d = 1; d <= 6; d++) DateTime(2026, 6, d, 23, 10)];
    expect(suggestReminderShift(times, 21 * 60), 23 * 60);
    expect(suggestReminderShift(times.take(3).toList(), 21 * 60), isNull);
    expect(suggestReminderShift(times, 23 * 60), isNull);
  });

  test('trocas de elásticos: um lembrete por horário da agenda, sem duplicatas, respeitando silêncio e categoria', () {
    const prefs = ReminderPrefs(quietStart: 23 * 60, quietEnd: 7 * 60);
    final up = [
      DateTime(2026, 6, 10, 13),
      DateTime(2026, 6, 10, 13), // duplicado
      DateTime(2026, 6, 10, 23, 30), // silencioso → adiado para 07:00
      DateTime(2026, 6, 10, 8), // passado
    ];
    final r = planReminders(now: now, prefs: prefs, elasticUpcoming: up).where((x) => x.category == ReminderCategory.elastics).toList();
    expect(r.map((x) => x.at), [DateTime(2026, 6, 10, 13), DateTime(2026, 6, 11, 7)]);
    expect(r.first.actions, contains('done'));
    expect(r.map((x) => x.id).toSet(), hasLength(2));
    final off = planReminders(
        now: now, prefs: const ReminderPrefs(disabledCategories: {ReminderCategory.elastics}), elasticUpcoming: up);
    expect(off, isEmpty);
    expect(discreet(r.first).body, isNot(contains('elástico')));
  });
}
