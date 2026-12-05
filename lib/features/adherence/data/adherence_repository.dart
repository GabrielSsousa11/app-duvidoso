import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';

/// Persistência da adesão consolidada, dos desafios e da central de
/// notificações do app. Nenhum texto clínico é gravado nas mensagens.
class AdherenceRepository {
  AdherenceRepository(this._db, this._now);
  final AppDatabase _db;
  final DateTime Function() _now;

  Future<List<DailyAdherenceRecord>> records(String fromDayKey, String toDayKey) =>
      (_db.select(_db.dailyAdherenceRecords)..where((t) => t.dayKey.isBetweenValues(fromDayKey, toDayKey))).get();

  /// Grava/atualiza o registro do dia. Registros finalizados mantêm a meta e
  /// a versão usadas (alterações de prescrição não são retroativas); apenas o
  /// valor registrado é atualizado (correções manuais).
  Future<void> upsert({
    required String dayKey,
    required String category,
    required String goalState,
    double? goalValue,
    double? registeredValue,
    double? percent,
    String? goalVersionId,
    required bool hasRecords,
    required bool finalize,
  }) async {
    await _db.transaction(() async {
      final existing = await (_db.select(
        _db.dailyAdherenceRecords,
      )..where((t) => t.dayKey.equals(dayKey) & t.category.equals(category))).getSingleOrNull();
      final now = _now().toUtc();
      if (existing == null) {
        await _db
            .into(_db.dailyAdherenceRecords)
            .insert(
              DailyAdherenceRecordsCompanion.insert(
                id: newId(),
                dayKey: dayKey,
                category: category,
                goalState: goalState,
                goalValue: Value(goalValue),
                registeredValue: Value(registeredValue),
                percent: Value(percent),
                goalVersionId: Value(goalVersionId),
                hasRecords: Value(hasRecords),
                finalized: Value(finalize),
                computedAt: now,
              ),
            );
        return;
      }
      await (_db.update(_db.dailyAdherenceRecords)..where((t) => t.id.equals(existing.id))).write(
        existing.finalized
            ? DailyAdherenceRecordsCompanion(
                registeredValue: Value(registeredValue),
                percent: Value(percent),
                hasRecords: Value(hasRecords),
                computedAt: Value(now),
              )
            : DailyAdherenceRecordsCompanion(
                goalState: Value(goalState),
                goalValue: Value(goalValue),
                registeredValue: Value(registeredValue),
                percent: Value(percent),
                goalVersionId: Value(goalVersionId),
                hasRecords: Value(hasRecords),
                finalized: Value(finalize),
                computedAt: Value(now),
              ),
      );
    });
  }

  // ---------- Desafios ----------

  Future<ChallengeProgressRecord?> challenge(String challengeId, String periodKey) => (_db.select(
    _db.challengeProgress,
  )..where((t) => t.challengeId.equals(challengeId) & t.periodKey.equals(periodKey))).getSingleOrNull();

  Stream<List<ChallengeProgressRecord>> watchChallenges() =>
      (_db.select(_db.challengeProgress)..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).watch();

  Future<List<ChallengeProgressRecord>> completedChallenges() =>
      (_db.select(_db.challengeProgress)
            ..where((t) => t.status.equals('completed'))
            ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]))
          .get();

  Future<void> saveChallenge({
    required String challengeId,
    required String periodKey,
    required String startDay,
    required String endDay,
    required int daysMet,
    required int daysRequired,
    required bool completed,
  }) async {
    await _db.transaction(() async {
      final now = _now().toUtc();
      final existing = await challenge(challengeId, periodKey);
      if (existing == null) {
        await _db
            .into(_db.challengeProgress)
            .insert(
              ChallengeProgressCompanion.insert(
                id: newId(),
                challengeId: challengeId,
                periodKey: periodKey,
                startDay: startDay,
                endDay: endDay,
                daysMet: Value(daysMet),
                daysRequired: daysRequired,
                status: completed ? 'completed' : 'active',
                completedAt: Value(completed ? now : null),
                updatedAt: now,
              ),
            );
        return;
      }
      // Desafio concluído permanece concluído (a recompensa já foi registrada).
      final done = existing.status == 'completed' || completed;
      await (_db.update(_db.challengeProgress)..where((t) => t.id.equals(existing.id))).write(
        ChallengeProgressCompanion(
          daysMet: Value(daysMet > existing.daysMet || existing.status != 'completed' ? daysMet : existing.daysMet),
          status: Value(done ? 'completed' : 'active'),
          completedAt: Value(existing.completedAt ?? (completed ? now : null)),
          updatedAt: Value(now),
        ),
      );
    });
  }

  // ---------- Central de notificações (no app) ----------

  Stream<List<NotificationRecord>> watchInbox({int limit = 100}) =>
      (_db.select(_db.notificationHistory)
            ..where((t) => t.event.equals('inbox'))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
            ..limit(limit))
          .watch();

  Stream<int> watchUnreadCount() {
    final c = _db.notificationHistory.id.count();
    return (_db.selectOnly(_db.notificationHistory)
          ..addColumns([c])
          ..where(_db.notificationHistory.event.equals('inbox') & _db.notificationHistory.readAt.isNull()))
        .map((r) => r.read(c) ?? 0)
        .watchSingle();
  }

  /// Adiciona uma mensagem à central. [dedupeKey] evita mensagens repetidas.
  Future<void> addInbox({
    required String kind,
    required String title,
    String? body,
    String? route,
    required String dedupeKey,
  }) async {
    final id = stableInboxId(dedupeKey);
    final exists = await (_db.select(
      _db.notificationHistory,
    )..where((t) => t.event.equals('inbox') & t.notificationId.equals(id) & t.kind.equals(kind))).get();
    if (exists.isNotEmpty) return;
    await _db
        .into(_db.notificationHistory)
        .insert(
          NotificationHistoryCompanion.insert(
            id: newId(),
            notificationId: id,
            kind: kind,
            title: title,
            event: 'inbox',
            createdAt: _now().toUtc(),
            body: Value(body),
            route: Value(route),
          ),
        );
  }

  Future<void> markRead(String id) => (_db.update(
    _db.notificationHistory,
  )..where((t) => t.id.equals(id))).write(NotificationHistoryCompanion(readAt: Value(_now().toUtc())));

  Future<void> markAllRead() =>
      (_db.update(_db.notificationHistory)..where((t) => t.event.equals('inbox') & t.readAt.isNull())).write(
        NotificationHistoryCompanion(readAt: Value(_now().toUtc())),
      );

  Future<void> clearInbox() => (_db.delete(_db.notificationHistory)..where((t) => t.event.equals('inbox'))).go();

  /// FNV-1a 31 bits (estável entre execuções).
  static int stableInboxId(String key) {
    var h = 0x811c9dc5;
    for (final c in key.codeUnits) {
      h ^= c;
      h = (h * 0x01000193) & 0xffffffff;
    }
    return h & 0x7fffffff;
  }
}
