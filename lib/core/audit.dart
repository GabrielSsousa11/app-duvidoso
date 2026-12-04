import 'package:drift/drift.dart' show Value;

import 'database/app_database.dart';
import 'providers.dart';

/// Auditoria de operações sensíveis. Nunca registra conteúdo clínico —
/// apenas ação, entidade e identificador.
class AuditLogger {
  AuditLogger(this._db, this._now);
  final AppDatabase _db;
  final DateTime Function() _now;

  Future<void> log(String action, String entity, {String? entityId, String? detail}) =>
      _db.into(_db.auditLogs).insert(AuditLogsCompanion.insert(
            id: newId(),
            at: _now().toUtc(),
            action: action,
            entity: entity,
            entityId: Value(entityId),
            detail: Value(detail),
          ));
}
