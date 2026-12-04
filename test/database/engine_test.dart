import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:ortho_life/features/dashboard/domain/missions.dart';
import 'package:ortho_life/features/hygiene/data/routine_repository.dart';
import 'package:ortho_life/features/wear/data/wear_repository.dart';
import 'package:ortho_life/features/wear/domain/wear_calculator.dart';

import '../helpers/harness.dart';

void main() {
  late Harness h;
  setUp(() async => h = await Harness.create(DateTime(2026, 6, 10, 8)));
  tearDown(() => h.dispose());

  test('concluir a mesma tarefa várias vezes não duplica XP', () async {
    final id = await h.routine.addItem(kind: RoutineKind.brushing, title: 'Escovação da manhã', minutesOfDay: 420);
    final item = toSpec((await h.routine.items()).firstWhere((i) => i.id == id));
    final first = await h.engine.completeRoutineItem(item, h.clock());
    await h.engine.undo(item.taskKey, h.clock()); // correção
    await h.engine.completeRoutineItem(item, h.clock());
    await h.engine.completeRoutineItem(item, h.clock());
    // 20 (escovação) + 50 (rotina diária: único item) — apenas uma vez.
    expect(first.xpGained, 70);
    expect(await h.gamification.totalXp(), 70);
    expect(first.newAchievements, contains('primeiros_passos'));
  });

  test('cronômetro: iniciar duas vezes mantém uma sessão; sobrevive ao "fechamento"', () async {
    await h.wear.savePrescription(kind: WearKind.elastics, hoursPerDay: 2);
    final a = await h.wear.start(WearKind.elastics);
    final b = await h.wear.start(WearKind.elastics);
    expect(a, b);
    h.clock.advance(const Duration(hours: 2, minutes: 5)); // app fechado nesse período
    final snap = await h.engine.snapshot(h.clock());
    expect(snap.wear[WearKind.elastics]!.worn, const Duration(hours: 2, minutes: 5));
    expect(snap.wear[WearKind.elastics]!.goalMet, isTrue);
    final out = await h.engine.checkDay(h.clock());
    expect(out.xpGained, greaterThanOrEqualTo(50));
    final again = await h.engine.checkDay(h.clock());
    expect(again.xpGained, 0, reason: 'meta do dia pontua uma única vez');
  });

  test('prescrição versionada e protegida contra sobrescrita local', () async {
    await h.wear.savePrescription(kind: WearKind.retainer, hoursPerDay: 10);
    h.clock.advance(const Duration(days: 2));
    await h.wear.savePrescription(kind: WearKind.retainer, hoursPerDay: 12);
    final all = await h.wear.allPrescriptions();
    expect(all.map((p) => p.version), [1, 2]);
    expect(WearRepository.targetForDay(all, WearKind.retainer, DateTime(2026, 6, 10)), 10);
    expect(WearRepository.targetForDay(all, WearKind.retainer, DateTime(2026, 6, 12)), 12);

    await h.wear.savePrescription(
        kind: WearKind.removable, hoursPerDay: 8, source: PrescriptionSource.professionalRemote);
    expect(() => h.wear.savePrescription(kind: WearKind.removable, hoursPerDay: 4), throwsStateError);
    expect(() => h.wear.savePrescription(kind: WearKind.removable, hoursPerDay: 30), throwsArgumentError);
  });

  test('trocas de elásticos pontuam só até a frequência prescrita', () async {
    await h.wear.savePrescription(kind: WearKind.elastics, hoursPerDay: 22, changeEveryHours: 12);
    final o1 = await h.engine.logElasticChange();
    final o2 = await h.engine.logElasticChange();
    expect(o1.xpGained, 15);
    expect(o2.xpGained, 0);
  });

  test('leitura de orientação pontua uma vez e libera Sorriso Organizado', () async {
    final id = await h.instructions.add(title: 'Cuidados', body: 'Texto', category: 'hygiene', source: 'patient_entered');
    final o = await h.engine.onInstructionRead(id);
    expect(o.xpGained, 10);
    expect(o.newAchievements, contains('sorriso_organizado'));
    expect((await h.engine.onInstructionRead(id)).xpGained, 0);
  });

  test('foto: metadados removidos, arquivo criptografado, sequência completa', () async {
    final image = img.Image(width: 40, height: 30);
    final jpg = Uint8List.fromList(img.encodeJpg(image));
    for (final a in ['front', 'right', 'left', 'smile']) {
      await h.photos.add(jpg, angle: a);
    }
    final list = await h.photos.all();
    expect(list, hasLength(4));
    final decrypted = await h.photos.bytes(list.first);
    expect(decrypted.sublist(0, 2), [0xFF, 0xD8]);
    final o = await h.engine.onPhotoAdded();
    expect(o.newAchievements, contains('minha_evolucao'));
    await expectLater(h.photos.add(Uint8List.fromList(List.filled(100, 1)), angle: 'front'), throwsFormatException);
  });

  test('consulta reagendada mantém histórico; comparecimento pontua uma vez', () async {
    final id = await h.appointments.save(type: 'maintenance', startAt: DateTime(2026, 6, 20, 14));
    await h.appointments.save(id: id, type: 'maintenance', startAt: DateTime(2026, 6, 21, 15));
    final hist = await h.appointments.watchHistory(id).first;
    expect(hist.map((e) => e.change), containsAll(['Consulta registrada', 'Reagendada']));
    expect((await h.engine.onAppointmentAttended(id)).xpGained, 100);
    expect((await h.engine.onAppointmentAttended(id)).xpGained, 0);
  });

  test('foguinho conta dias completos e respeita pausa', () async {
    final id = await h.routine.addItem(kind: RoutineKind.brushing, title: 'Escovar', minutesOfDay: 480);
    final item = toSpec((await h.routine.items()).firstWhere((i) => i.id == id));
    for (var d = 0; d < 3; d++) {
      await h.engine.completeRoutineItem(item, h.clock());
      h.clock.advance(const Duration(days: 1));
    }
    expect((await h.engine.hygieneStreak()).current, 3);
    await h.gamification.startPause('Viagem');
    h.clock.advance(const Duration(days: 2));
    await h.gamification.endPause();
    expect((await h.engine.hygieneStreak()).current, 3, reason: 'pausa não quebra');
  });
}
