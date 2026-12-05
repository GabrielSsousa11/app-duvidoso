import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/database/app_database.dart';
import 'package:ortho_life/features/adherence/domain/adherence_engine.dart';
import 'package:ortho_life/features/dashboard/domain/missions.dart';
import 'package:ortho_life/features/elastics/domain/elastic_schedule_engine.dart';
import 'package:ortho_life/features/hygiene/data/routine_repository.dart';
import 'package:ortho_life/features/wear/data/wear_repository.dart';
import 'package:ortho_life/features/wear/domain/wear_calculator.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;

import '../helpers/harness.dart';

const _times = ElasticDetails(protocol: 'times', slots: '@420;@780;@1260', elasticClass: 'Classe II', size: '1/4"', force: 'Médio');

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Harness h;
  setUp(() async => h = await Harness.create(DateTime(2026, 6, 10, 7, 5)));
  tearDown(() => h.dispose());

  Future<void> prescribe({double? hours = 22, ElasticDetails elastic = _times, String status = 'active'}) =>
      h.wear.savePrescription(kind: WearKind.elastics, hoursPerDay: hours, elastic: elastic, status: status,
          startDate: h.clock());

  test('toque duplo não cria troca duplicada; XP 15 uma vez', () async {
    await prescribe();
    final a = await h.engine.logElasticChange();
    final b = await h.engine.logElasticChange();
    expect(a.replacementId, isNotNull);
    expect(b.duplicate, isTrue);
    expect(await h.gamification.keysWithPrefix('elastic_change:'), hasLength(1));
    final w = await h.wear.replacements(DateTime(2026, 6, 10), DateTime(2026, 6, 11));
    expect(w, hasLength(1));
  });

  test('trocas extras legítimas são registradas, mas XP limitado às programadas', () async {
    await prescribe();
    for (var i = 0; i < 5; i++) {
      await h.engine.logElasticChange();
      h.clock.advance(const Duration(minutes: 30));
    }
    final w = await h.wear.replacements(DateTime(2026, 6, 10), DateTime(2026, 6, 11));
    expect(w, hasLength(5));
    expect(await h.gamification.keysWithPrefix('elastic_change:'), hasLength(3));
  });

  test('desfazer remove o registro e o XP; refazer não duplica', () async {
    await prescribe();
    final before = await h.gamification.totalXp();
    final o = await h.engine.logElasticChange();
    expect(await h.gamification.totalXp(), before + 15);
    expect(await h.engine.undoElasticChange(o.replacementId!), 15);
    expect(await h.gamification.totalXp(), before);
    final status = await h.engine.elasticStatus();
    expect(status.doneToday, 0);
    h.clock.advance(const Duration(minutes: 3));
    await h.engine.logElasticChange();
    expect(await h.gamification.keysWithPrefix('elastic_change:'), hasLength(1));
    expect(await h.engine.undoElasticChange(o.replacementId!), 0, reason: 'já desfeito');
  });

  test('sem prescrição: troca registrada sem XP e cartão neutro', () async {
    final o = await h.engine.logElasticChange();
    expect(o.replacementId, isNotNull);
    expect(o.xpGained, 0);
    expect((await h.engine.elasticStatus()).state, ElasticCardState.noRoutine);
  });

  test('cartão: próxima troca persiste entre "reinícios" (novo motor, mesmo banco)', () async {
    await prescribe();
    await h.engine.logElasticChange();
    h.clock.value = DateTime(2026, 6, 10, 12, 30);
    final s = await h.engine.elasticStatus();
    expect(s.state, ElasticCardState.approaching);
    expect(s.nextChange, DateTime(2026, 6, 10, 13));
    expect(s.scheduledToday, 3);
  });

  test('alteração de prescrição não é retroativa (meta congelada no registro do dia)', () async {
    await prescribe(hours: 20);
    await h.wear.addManual(WearKind.elastics, DateTime(2026, 6, 10, 0, 0), DateTime(2026, 6, 10, 7, 0));
    await h.engine.checkDay(h.clock());
    h.clock.value = DateTime(2026, 6, 11, 9);
    await h.engine.catchUp(); // finaliza o dia 10
    await prescribe(hours: 10);
    final d10 = await h.engine.adherence.day(DateTime(2026, 6, 10));
    final cat = d10.result.categories.firstWhere((c) => c.category == AdherenceCategory.elastics);
    expect(cat.input.goal, 20);
    final d11 = await h.engine.adherence.day(DateTime(2026, 6, 11));
    expect(d11.result.categories.firstWhere((c) => c.category == AdherenceCategory.elastics).input.goal, 10);
  });

  test('adesão: elásticos + higiene, pausa e ausência de metas', () async {
    expect((await h.engine.adherence.day(h.clock())).result.overall, isNull);
    await prescribe(hours: 22);
    await h.routine.addItem(kind: RoutineKind.brushing, title: 'Manhã', minutesOfDay: 420);
    await h.routine.addItem(kind: RoutineKind.brushing, title: 'Almoço', minutesOfDay: 780);
    await h.routine.addItem(kind: RoutineKind.brushing, title: 'Noite', minutesOfDay: 1260);
    final items = (await h.routine.items()).map(toSpec).toList();
    await h.wear.addManual(WearKind.elastics, DateTime(2026, 6, 9, 22), DateTime(2026, 6, 10, 7));
    h.clock.value = DateTime(2026, 6, 10, 20);
    await h.wear.addManual(WearKind.elastics, DateTime(2026, 6, 10, 8), DateTime(2026, 6, 10, 19));
    await h.engine.completeRoutineItem(items[0], h.clock());
    await h.engine.completeRoutineItem(items[1], h.clock());
    final r = (await h.engine.adherence.day(h.clock())).result;
    // 18 h de 22 (sessão que atravessa a meia-noite conta só a parte do dia) e 2 de 3.
    expect(r.categories.firstWhere((c) => c.category == AdherenceCategory.elastics).input.registered, 18);
    expect(r.displayPercent, 74);
    await h.gamification.startPause('Orientação do ortodontista');
    final paused = (await h.engine.adherence.day(h.clock())).result;
    expect(paused.overall, isNull, reason: 'pausa não reduz nem zera a adesão');
  });

  test('desafio 7 dias: +150 XP uma única vez e medalha', () async {
    await h.wear.savePrescription(
        kind: WearKind.elastics, hoursPerDay: 2, startDate: DateTime(2026, 6, 1), elastic: const ElasticDetails(protocol: 'free', changesPerDay: 1));
    for (var d = 8; d <= 14; d++) {
      h.clock.value = DateTime(2026, 6, d, 8);
      await h.wear.addManual(WearKind.elastics, DateTime(2026, 6, d, 5), DateTime(2026, 6, d, 7, 30));
      await h.engine.logElasticChange();
    }
    final keys = await h.gamification.keysWithPrefix('challenge:elastic7:');
    expect(keys, ['challenge:elastic7:2026-W24']);
    expect(await h.gamification.unlockedIds(), contains('mestre_elasticos'));
    await h.engine.checkDay(h.clock());
    expect(await h.gamification.keysWithPrefix('challenge:elastic7:'), hasLength(1));
    final ch = await h.adherence.challenge('elastic7', '2026-W24');
    expect(ch!.status, 'completed');
    expect(ch.daysMet, 7);
  });

  test('prescrição remota do profissional não é sobrescrita pelo paciente (novos campos)', () async {
    await h.wear.savePrescription(
        kind: WearKind.elastics, hoursPerDay: 22, source: PrescriptionSource.professionalRemote, elastic: _times);
    expect(() => prescribe(hours: 10), throwsStateError);
  });

  test('migração v2 → v3 preserva dados', () async {
    final dir = await Directory.systemTemp.createTemp('mig');
    final f = File('${dir.path}/db.sqlite');
    var db = AppDatabase(NativeDatabase(f));
    await db.into(db.elasticReplacements).insert(ElasticReplacementsCompanion.insert(id: 'r1', at: DateTime.utc(2026)));
    await db.into(db.prescriptions).insert(PrescriptionsCompanion.insert(
        id: 'p1', seriesId: 's', kind: 'elastics', source: 'patient_entered', createdAt: DateTime.utc(2026),
        hoursPerDay: const Value(20), changeEveryHours: const Value(8)));
    // Simula o esquema v2: remove colunas/tabelas novas.
    for (final c in ['elastic_type', 'elastic_class', 'elastic_size', 'elastic_force', 'positioning', 'change_protocol',
      'change_slots', 'changes_per_day', 'status', 'end_date']) {
      await db.customStatement('ALTER TABLE prescriptions DROP COLUMN $c');
    }
    for (final c in ['origin', 'xp_key', 'prescription_id', 'deleted_at']) {
      await db.customStatement('ALTER TABLE elastic_replacements DROP COLUMN $c');
    }
    for (final c in ['body', 'route', 'read_at']) {
      await db.customStatement('ALTER TABLE notification_history DROP COLUMN $c');
    }
    await db.customStatement('DROP TABLE daily_adherence_records');
    await db.customStatement('DROP TABLE challenge_progress');
    await db.customStatement('PRAGMA user_version = 2');
    await db.close();

    db = AppDatabase(NativeDatabase(f));
    final r = await db.select(db.elasticReplacements).getSingle();
    expect(r.id, 'r1');
    expect(r.origin, 'button');
    expect(r.deletedAt, isNull);
    final p = await db.select(db.prescriptions).getSingle();
    expect(p.status, 'active');
    expect(p.hoursPerDay, 20);
    expect(ElasticChangePlan.from(changeEveryHours: p.changeEveryHours, hoursPerDay: p.hoursPerDay)!.protocol,
        ChangeProtocol.interval);
    expect(await db.select(db.dailyAdherenceRecords).get(), isEmpty);
    await db.close();
    await dir.delete(recursive: true);
  });
}
