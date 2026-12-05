import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/utils/time_utils.dart';
import '../domain/xp_rules.dart';

class GamificationRepository {
  GamificationRepository(this._db, this._now);
  final AppDatabase _db;
  final DateTime Function() _now;

  /// Concede XP de forma atômica e idempotente. Retorna `true` se inseriu.
  Future<bool> award(XpGrant grant, {String? reason}) async {
    final inserted = await _db.into(_db.xpTransactions).insertReturningOrNull(
          XpTransactionsCompanion.insert(
            id: newId(),
            idempotencyKey: grant.idempotencyKey,
            amount: grant.amount,
            reason: reason ?? grant.activity.label,
            at: _now().toUtc(),
          ),
          mode: InsertMode.insertOrIgnore,
        );
    return inserted != null;
  }

  /// Desfaz uma concessão recém-feita (ex.: "Desfazer" logo após registrar a
  /// troca). Refazer a ação concede de novo pela mesma chave: nunca duplica.
  Future<int> revoke(String key) async {
    final rows = await (_db.select(_db.xpTransactions)..where((t) => t.idempotencyKey.equals(key))).get();
    await (_db.delete(_db.xpTransactions)..where((t) => t.idempotencyKey.equals(key))).go();
    return rows.fold<int>(0, (a, r) => a + r.amount);
  }

  Future<bool> hasKey(String key) async =>
      (await (_db.select(_db.xpTransactions)..where((t) => t.idempotencyKey.equals(key))).getSingleOrNull()) != null;

  Stream<int> watchTotalXp() {
    final sum = _db.xpTransactions.amount.sum();
    return (_db.selectOnly(_db.xpTransactions)..addColumns([sum])).watchSingle().map((r) => r.read(sum) ?? 0);
  }

  Future<int> totalXp() async {
    final sum = _db.xpTransactions.amount.sum();
    return (await (_db.selectOnly(_db.xpTransactions)..addColumns([sum])).getSingle()).read(sum) ?? 0;
  }

  Stream<List<XpTransaction>> watchRecent({int limit = 30}) => (_db.select(_db.xpTransactions)
        ..orderBy([(t) => OrderingTerm.desc(t.at)])
        ..limit(limit))
      .watch();

  Future<List<String>> keysWithPrefix(String prefix) async => (await (_db.select(_db.xpTransactions)
            ..where((t) => t.idempotencyKey.like('$prefix%')))
          .get())
      .map((e) => e.idempotencyKey)
      .toList();

  // Medalhas
  Stream<List<UserAchievement>> watchAchievements() =>
      (_db.select(_db.userAchievements)..orderBy([(t) => OrderingTerm.desc(t.unlockedAt)])).watch();

  Future<Set<String>> unlockedIds() async =>
      (await _db.select(_db.userAchievements).get()).map((e) => e.achievementId).toSet();

  Future<void> unlock(Iterable<String> ids) => _db.batch((b) {
        for (final id in ids) {
          b.insert(_db.userAchievements, UserAchievementsCompanion.insert(achievementId: id, unlockedAt: _now().toUtc()),
              mode: InsertMode.insertOrIgnore);
        }
      });

  Future<void> markAchievementsSeen() =>
      _db.update(_db.userAchievements).write(const UserAchievementsCompanion(seen: Value(true)));

  // Inventário do mascote
  Stream<Set<String>> watchInventory() =>
      _db.select(_db.userInventory).watch().map((l) => l.map((e) => e.itemId).toSet());

  Future<void> unlockItems(Iterable<String> ids) => _db.batch((b) {
        for (final id in ids) {
          b.insert(_db.userInventory, UserInventoryCompanion.insert(itemId: id, unlockedAt: _now().toUtc()),
              mode: InsertMode.insertOrIgnore);
        }
      });

  // Pausas justificadas do foguinho
  Stream<List<StreakPause>> watchPauses() =>
      (_db.select(_db.streakPauses)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();

  Future<List<StreakPause>> pauses() => _db.select(_db.streakPauses).get();

  Future<void> startPause(String reason, {DateTime? from}) async {
    final open = await (_db.select(_db.streakPauses)..where((t) => t.endDay.isNull())).get();
    if (open.isNotEmpty) return;
    await _db.into(_db.streakPauses).insert(StreakPausesCompanion.insert(
        id: newId(), startDay: dayKey(from ?? _now()), reason: reason, createdAt: _now().toUtc()));
  }

  /// Retomada: a pausa termina ontem; hoje volta a contar normalmente.
  Future<void> endPause() async {
    final n = _now();
    final yesterday = DateTime(n.year, n.month, n.day - 1);
    final open = await (_db.select(_db.streakPauses)..where((t) => t.endDay.isNull())).get();
    for (final p in open) {
      final end = parseDayKey(p.startDay).isAfter(yesterday) ? p.startDay : dayKey(yesterday);
      await (_db.update(_db.streakPauses)..where((t) => t.id.equals(p.id)))
          .write(StreakPausesCompanion(endDay: Value(end)));
    }
  }

  static bool isPaused(List<StreakPause> pauses, DateTime day) {
    final k = dayKey(day);
    return pauses.any((p) => p.startDay.compareTo(k) <= 0 && (p.endDay == null || p.endDay!.compareTo(k) >= 0));
  }
}
