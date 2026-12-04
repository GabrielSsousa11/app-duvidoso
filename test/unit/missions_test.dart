import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/features/dashboard/domain/missions.dart';
import 'package:ortho_life/features/gamification/domain/streak.dart';
import 'package:ortho_life/features/wear/domain/wear_calculator.dart';

void main() {
  final day = DateTime(2026, 6, 10); // quarta-feira
  final now = DateTime(2026, 6, 10, 21, 0);
  const brushAm = RoutineItemSpec(id: 'b1', kind: RoutineKind.brushing, title: 'Escovação da manhã', minutesOfDay: 420);
  const brushPm = RoutineItemSpec(id: 'b2', kind: RoutineKind.brushing, title: 'Escovação noturna', minutesOfDay: 1320);
  const flossWeekend = RoutineItemSpec(
      id: 'f1', kind: RoutineKind.floss, title: 'Fio dental', minutesOfDay: 1330, daysMask: 0x60);

  test('gera apenas itens programados para o dia', () {
    final m = buildMissions(day: day, now: now, routine: [brushAm, brushPm, flossWeekend], completionStatusByKey: {});
    expect(m.map((e) => e.key), ['routine:b1', 'routine:b2']);
    expect(m.first.status, MissionStatus.overdue); // 07:00 + 2h já passou
    expect(m.last.status, MissionStatus.pending);
  });

  test('sem meta prescrita não há missão de uso', () {
    final m = buildMissions(day: day, now: now, routine: [], completionStatusByKey: {});
    expect(m, isEmpty);
    expect(isDailyRoutineComplete(m), isFalse);
  });

  test('meta de uso e rotina diária concluída', () {
    final m = buildMissions(
      day: day, now: now, routine: [brushAm],
      completionStatusByKey: {'routine:b1': 'done'},
      wearGoals: [const WearGoalSpec(kind: WearKind.elastics, targetHours: 20, worn: Duration(hours: 20))],
    );
    expect(m.every((e) => e.isResolved), isTrue);
    expect(isDailyRoutineComplete(m), isTrue);
  });

  test('justificativa resolve a missão sem punição', () {
    final m = buildMissions(day: day, now: now, routine: [brushAm], completionStatusByKey: {'routine:b1': 'justified'});
    expect(m.single.status, MissionStatus.justified);
    expect(isDailyRoutineComplete(m), isTrue);
  });

  test('status de higiene do dia', () {
    expect(hygieneDayStatus(day: day, routine: [flossWeekend], completionStatusByKey: {}, paused: false),
        DayStatus.noRoutine);
    expect(hygieneDayStatus(day: day, routine: [brushAm], completionStatusByKey: {}, paused: true), DayStatus.paused);
    expect(hygieneDayStatus(day: day, routine: [brushAm, brushPm], completionStatusByKey: {'routine:b1': 'done'}, paused: false),
        DayStatus.incomplete);
  });
}
