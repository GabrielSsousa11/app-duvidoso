import 'package:drift/drift.dart';

import '../../../core/audit.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/utils/time_utils.dart';
import '../../dashboard/domain/missions.dart';

class RoutineRepository {
  RoutineRepository(this._db, this._audit, this._now);
  final AppDatabase _db;
  final AuditLogger _audit;
  final DateTime Function() _now;

  Stream<List<RoutineItem>> watchItems() => (_db.select(_db.routineItems)
        ..orderBy([(t) => OrderingTerm.asc(t.minutesOfDay), (t) => OrderingTerm.asc(t.sortOrder)]))
      .watch();

  Future<List<RoutineItem>> items() => _db.select(_db.routineItems).get();

  Future<String> addItem({
    required RoutineKind kind,
    required String title,
    int? minutesOfDay,
    int daysMask = everyDayMask,
    TaskOrigin origin = TaskOrigin.personal,
    bool remind = true,
  }) async {
    final id = newId();
    await _db.into(_db.routineItems).insert(RoutineItemsCompanion.insert(
          id: id,
          kind: kind.name,
          title: title.trim(),
          minutesOfDay: Value(minutesOfDay),
          daysMask: Value(daysMask),
          origin: Value(origin.name),
          remind: Value(remind),
          createdAt: _now().toUtc(),
        ));
    return id;
  }

  Future<void> updateItem(String id, RoutineItemsCompanion data) =>
      (_db.update(_db.routineItems)..where((t) => t.id.equals(id))).write(data);

  Future<void> deleteItem(String id) async {
    await (_db.delete(_db.routineItems)..where((t) => t.id.equals(id))).go();
    await _audit.log('routine.delete', 'routine_items', entityId: id);
  }

  Stream<List<TaskCompletion>> watchCompletions(String fromDayKey, String toDayKey) =>
      (_db.select(_db.taskCompletions)
            ..where((t) => t.dayKey.isBetweenValues(fromDayKey, toDayKey)))
          .watch();

  Future<List<TaskCompletion>> completions(String fromDayKey, String toDayKey) =>
      (_db.select(_db.taskCompletions)
            ..where((t) => t.dayKey.isBetweenValues(fromDayKey, toDayKey)))
          .get();

  /// Conclui ou justifica uma tarefa do dia. Idempotente por (tarefa, dia).
  Future<void> setCompletion(String taskKey, DateTime day,
      {required String status, String? justification}) async {
    assert(status == 'done' || status == 'justified');
    await _db.into(_db.taskCompletions).insert(
          TaskCompletionsCompanion.insert(
            id: newId(),
            taskKey: taskKey,
            dayKey: dayKey(day),
            status: status,
            justification: Value(justification),
            completedAt: _now().toUtc(),
          ),
          onConflict: DoUpdate(
            (old) => TaskCompletionsCompanion(
              status: Value(status),
              justification: Value(justification),
              completedAt: Value(_now().toUtc()),
            ),
            target: [_db.taskCompletions.taskKey, _db.taskCompletions.dayKey],
          ),
        );
  }

  /// Corrige (desfaz) um registro. O XP já concedido não é duplicado ao
  /// concluir novamente, pois a chave de idempotência permanece.
  Future<void> clearCompletion(String taskKey, DateTime day) async {
    await (_db.delete(_db.taskCompletions)
          ..where((t) => t.taskKey.equals(taskKey) & t.dayKey.equals(dayKey(day))))
        .go();
    await _audit.log('task.correct', 'task_completions', detail: taskKey);
  }

  Future<void> logHygiene({
    required RoutineKind type,
    required DateTime at,
    int? durationSeconds,
    String? routineItemId,
    String method = 'manual',
  }) =>
      _db.into(_db.hygieneLogs).insert(HygieneLogsCompanion.insert(
            id: newId(),
            type: type.name,
            at: at.toUtc(),
            durationSeconds: Value(durationSeconds),
            routineItemId: Value(routineItemId),
            method: Value(method),
          ));

  Stream<List<HygieneLog>> watchHygieneLogs(DateTime from, DateTime to) => (_db.select(_db.hygieneLogs)
        ..where((t) => t.deletedAt.isNull() & t.at.isBetweenValues(from.toUtc(), to.toUtc()))
        ..orderBy([(t) => OrderingTerm.desc(t.at)]))
      .watch();

  Future<List<HygieneLog>> hygieneLogs(DateTime from, DateTime to) => (_db.select(_db.hygieneLogs)
        ..where((t) => t.deletedAt.isNull() & t.at.isBetweenValues(from.toUtc(), to.toUtc())))
      .get();

  Future<void> deleteHygieneLog(String id) =>
      (_db.update(_db.hygieneLogs)..where((t) => t.id.equals(id)))
          .write(HygieneLogsCompanion(deletedAt: Value(_now().toUtc())));
}

RoutineItemSpec toSpec(RoutineItem r) => RoutineItemSpec(
      id: r.id,
      kind: RoutineKind.byName(r.kind),
      title: r.title,
      minutesOfDay: r.minutesOfDay,
      daysMask: r.daysMask,
      enabled: r.enabled,
      origin: TaskOrigin.byName(r.origin),
    );
