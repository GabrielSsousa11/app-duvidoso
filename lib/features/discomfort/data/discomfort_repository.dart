import 'package:drift/drift.dart';

import '../../../core/audit.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';

class DiscomfortRepository {
  DiscomfortRepository(this._db, this._audit, this._now, {this.deleteFile});
  final AppDatabase _db;
  /// Remove o arquivo criptografado de um anexo.
  final Future<void> Function(String path)? deleteFile;
  final AuditLogger _audit;
  final DateTime Function() _now;

  Stream<List<DiscomfortLog>> watchRange(DateTime from, DateTime to) => (_db.select(_db.discomfortLogs)
        ..where((t) => t.at.isBetweenValues(from.toUtc(), to.toUtc()))
        ..orderBy([(t) => OrderingTerm.desc(t.at)]))
      .watch();

  Future<List<DiscomfortLog>> range(DateTime from, DateTime to) => (_db.select(_db.discomfortLogs)
        ..where((t) => t.at.isBetweenValues(from.toUtc(), to.toUtc()))
        ..orderBy([(t) => OrderingTerm.asc(t.at)]))
      .get();

  Future<String> add({
    required DateTime at,
    required int intensity,
    required Set<String> regions,
    required Set<String> symptoms,
    String? notes,
    List<String> attachmentPaths = const [],
  }) async {
    if (intensity < 0 || intensity > 10) throw ArgumentError('Intensidade deve estar entre 0 e 10.');
    final id = newId();
    await _db.transaction(() async {
      await _db.into(_db.discomfortLogs).insert(DiscomfortLogsCompanion.insert(
            id: id,
            at: at.toUtc(),
            intensity: intensity,
            regions: Value(regions.join(',')),
            symptoms: Value(symptoms.join(',')),
            notes: Value(notes?.trim().isEmpty ?? true ? null : notes!.trim()),
            createdAt: _now().toUtc(),
          ));
      for (final p in attachmentPaths) {
        await _db.into(_db.discomfortAttachments).insert(
            DiscomfortAttachmentsCompanion.insert(id: newId(), logId: id, filePath: p, createdAt: _now().toUtc()));
      }
    });
    await _audit.log('discomfort.add', 'discomfort_logs', entityId: id);
    return id;
  }

  Future<List<DiscomfortAttachment>> attachments(String logId) =>
      (_db.select(_db.discomfortAttachments)..where((t) => t.logId.equals(logId))).get();

  Future<void> delete(String id) async {
    final files = await attachments(id);
    await (_db.delete(_db.discomfortLogs)..where((t) => t.id.equals(id))).go();
    for (final a in files) {
      await deleteFile?.call(a.filePath);
    }
    await _audit.log('discomfort.delete', 'discomfort_logs', entityId: id);
  }
}
