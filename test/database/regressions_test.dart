import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/notifications/reminder_planner.dart';
import 'package:ortho_life/features/discomfort/data/discomfort_repository.dart';
import 'package:ortho_life/features/dashboard/domain/missions.dart';
import 'package:ortho_life/features/hygiene/data/routine_repository.dart';
import 'package:ortho_life/features/wear/data/wear_repository.dart';
import 'package:ortho_life/features/wear/domain/wear_calculator.dart';
import 'dart:io';
import 'dart:typed_data';

import '../helpers/harness.dart';

void main() {
  late Harness h;
  setUp(() async => h = await Harness.create(DateTime(2026, 6, 10, 8)));
  tearDown(() => h.dispose());

  test('editar consulta sem mudar o horário não reagenda nem reabre o status', () async {
    final at = DateTime(2026, 6, 20, 14);
    final id = await h.appointments.save(type: 'maintenance', startAt: at);
    await h.appointments.setStatus(id, 'attended');
    await h.appointments.save(id: id, type: 'maintenance', startAt: at, notes: 'levar exames');
    var a = (await h.appointments.all()).single;
    expect(a.status, 'attended');
    final history = await h.appointments.watchHistory(id).first;
    expect(history.where((e) => e.change == 'Reagendada'), isEmpty);

    await h.appointments.save(id: id, type: 'maintenance', startAt: at.add(const Duration(days: 1)));
    a = (await h.appointments.all()).single;
    expect(a.status, 'scheduled', reason: 'mudar o horário volta a consulta para agendada');
    expect((await h.appointments.watchHistory(id).first).where((e) => e.change == 'Reagendada'), hasLength(1));
  });

  test('prescrição com início futuro não deixa dias sem meta', () async {
    await h.wear.savePrescription(kind: WearKind.elastics, hoursPerDay: 20, startDate: DateTime(2026, 6, 1));
    h.clock.advance(const Duration(hours: 1));
    await h.wear.savePrescription(kind: WearKind.elastics, hoursPerDay: 22, startDate: DateTime(2026, 6, 15));
    final all = await h.wear.allPrescriptions();
    expect(WearRepository.targetForDay(all, WearKind.elastics, DateTime(2026, 6, 12)), 20);
    expect(WearRepository.targetForDay(all, WearKind.elastics, DateTime(2026, 6, 14)), 20);
    expect(WearRepository.targetForDay(all, WearKind.elastics, DateTime(2026, 6, 15)), 22);
  });

  test('excluir registro de desconforto apaga os anexos criptografados', () async {
    final repo = DiscomfortRepository(h.db, h.audit, h.clock.call, deleteFile: h.files.delete);
    final path = await h.files.writeBytes(Uint8List.fromList([1, 2, 3]), folder: 'discomfort');
    final id = await repo.add(
        at: h.clock(), intensity: 4, regions: {}, symptoms: {}, attachmentPaths: [path]);
    expect(await File(path).exists(), isTrue);
    await repo.delete(id);
    expect(await File(path).exists(), isFalse);
    expect(await repo.attachments(id), isEmpty);
  });

  test('concluir a mesma higiene várias vezes gera um único registro', () async {
    final id = await h.routine.addItem(kind: RoutineKind.brushing, title: 'Escovação', minutesOfDay: 480);
    final item = toSpec((await h.routine.items()).single);
    await h.engine.completeRoutineItem(item, h.clock());
    await h.engine.undo(item.taskKey, h.clock());
    await h.engine.completeRoutineItem(item, h.clock());
    await h.engine.completeRoutineItem(item, h.clock());
    final logs = await h.routine.hygieneLogs(DateTime(2026, 6, 10), DateTime(2026, 6, 11));
    expect(logs.where((l) => l.routineItemId == id), hasLength(1));
  });

  test('revisar uma orientação não rende XP de leitura outra vez', () async {
    final id = await h.instructions.add(title: 'Elásticos', body: 'Conforme orientado', category: 'elastics', source: 'patient');
    await h.engine.onInstructionRead(id);
    final xp1 = await h.gamification.totalXp();
    final id2 = await h.instructions.revise(id, title: 'Elásticos', body: 'Nova redação', category: 'elastics', source: 'patient');
    await h.engine.onInstructionRead(id2);
    expect(xp1, greaterThan(0));
    expect(await h.gamification.totalXp(), xp1);
  });

  group('lembrete de fotografia', () {
    final now = DateTime(2026, 6, 10, 9);
    PlannedReminder? photo(DateTime? last, DateTime at) => planReminders(
          now: at,
          prefs: const ReminderPrefs(photoEveryDays: 7),
          lastPhoto: last,
        ).where((r) => r.key == 'photo:next').firstOrNull;

    test('atrasado dispara hoje às 10h (não é empurrado a cada abertura)', () {
      final r = photo(DateTime(2026, 5, 20), now)!;
      expect(r.at, DateTime(2026, 6, 10, 10));
    });

    test('depois das 10h, fica para amanhã', () {
      final r = photo(DateTime(2026, 5, 20), DateTime(2026, 6, 10, 11))!;
      expect(r.at, DateTime(2026, 6, 11, 10));
    });

    test('âncora estável: mesma data independentemente do horário da abertura', () {
      final anchor = DateTime(2026, 6, 8);
      expect(photo(anchor, DateTime(2026, 6, 9, 8))!.at, photo(anchor, DateTime(2026, 6, 12, 20))!.at);
    });
  });
}
