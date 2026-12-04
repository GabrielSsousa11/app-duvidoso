import 'package:drift/drift.dart';

import '../../../core/audit.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';

/// Categorias de orientação pós-consulta.
const instructionCategories = <String, String>{
  'elastics': 'Utilização de elásticos',
  'maintenance': 'Cuidados após manutenção',
  'hygiene': 'Higiene',
  'food': 'Alimentação',
  'retainer': 'Contenção',
  'removable': 'Aparelho móvel',
  'aligners': 'Alinhadores',
  'devices': 'Cuidados com dispositivos',
  'individual': 'Recomendações individuais',
};

const instructionStatusLabels = <String, String>{
  'new': 'Nova orientação',
  'viewed': 'Visualizada',
  'following': 'Em acompanhamento',
  'closed': 'Encerrada',
};

class InstructionRepository {
  InstructionRepository(this._db, this._audit, this._now);
  final AppDatabase _db;
  final AuditLogger _audit;
  final DateTime Function() _now;

  /// Versões vigentes (não substituídas), mais recentes primeiro.
  Stream<List<Instruction>> watchCurrent() => (_db.select(_db.instructions)
        ..where((t) => t.supersededAt.isNull())
        ..orderBy([(t) => OrderingTerm.desc(t.priority), (t) => OrderingTerm.desc(t.createdAt)]))
      .watch();

  Future<List<Instruction>> current() =>
      (_db.select(_db.instructions)..where((t) => t.supersededAt.isNull())).get();

  Stream<Instruction?> watchOne(String id) =>
      (_db.select(_db.instructions)..where((t) => t.id.equals(id))).watchSingleOrNull();

  Stream<List<Instruction>> watchVersions(String seriesId) => (_db.select(_db.instructions)
        ..where((t) => t.seriesId.equals(seriesId))
        ..orderBy([(t) => OrderingTerm.desc(t.version)]))
      .watch();

  Stream<int> watchUnreadCount() => watchCurrent()
      .map((l) => l.where((i) => i.readAt == null && i.status != 'closed').length);

  Future<String> add({
    required String title,
    required String body,
    required String category,
    int priority = 1,
    DateTime? startDate,
    DateTime? endDate,
    String? frequency,
    required String source,
    String? authorName,
    String? appointmentId,
  }) async {
    _validate(title, body, category);
    final id = newId();
    await _db.into(_db.instructions).insert(InstructionsCompanion.insert(
          id: id,
          seriesId: newId(),
          title: title.trim(),
          body: body.trim(),
          category: category,
          priority: Value(priority.clamp(0, 2)),
          startDate: Value(startDate?.toUtc()),
          endDate: Value(endDate?.toUtc()),
          frequency: Value(frequency),
          source: source,
          authorName: Value(authorName),
          appointmentId: Value(appointmentId),
          createdAt: _now().toUtc(),
        ));
    await _audit.log('instruction.add', 'instructions', entityId: id, detail: source);
    return id;
  }

  /// Alteração gera nova versão com autor e data; a anterior é preservada.
  Future<String> revise(String id, {required String title, required String body, required String category,
      int? priority, String? authorName, required String source}) async {
    _validate(title, body, category);
    return _db.transaction(() async {
      final old = await (_db.select(_db.instructions)..where((t) => t.id.equals(id))).getSingle();
      final now = _now().toUtc();
      await (_db.update(_db.instructions)..where((t) => t.id.equals(id)))
          .write(InstructionsCompanion(supersededAt: Value(now)));
      final newIdValue = newId();
      await _db.into(_db.instructions).insert(old.toCompanion(true).copyWith(
            id: Value(newIdValue),
            version: Value(old.version + 1),
            title: Value(title.trim()),
            body: Value(body.trim()),
            category: Value(category),
            priority: Value(priority ?? old.priority),
            authorName: Value(authorName),
            source: Value(source),
            status: const Value('new'),
            readAt: const Value(null),
            createdAt: Value(now),
            supersededAt: const Value(null),
          ));
      await _audit.log('instruction.revise', 'instructions', entityId: newIdValue);
      return newIdValue;
    });
  }

  Future<Instruction?> getById(String id) =>
      (_db.select(_db.instructions)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Confirmação de leitura. Retorna `true` se foi a primeira leitura.
  Future<bool> markRead(String id) async {
    final updated = await (_db.update(_db.instructions)..where((t) => t.id.equals(id) & t.readAt.isNull()))
        .write(InstructionsCompanion(readAt: Value(_now().toUtc()), status: const Value('viewed')));
    return updated > 0;
  }

  Future<void> setStatus(String id, String status) async {
    assert(instructionStatusLabels.containsKey(status));
    await (_db.update(_db.instructions)..where((t) => t.id.equals(id)))
        .write(InstructionsCompanion(status: Value(status)));
  }

  Future<void> delete(String id) async {
    await _db.transaction(() async {
      await (_db.delete(_db.instructionAttachments)..where((t) => t.instructionId.equals(id))).go();
      await (_db.delete(_db.instructions)..where((t) => t.id.equals(id))).go();
    });
    await _audit.log('instruction.delete', 'instructions', entityId: id);
  }

  // Anexos
  Stream<List<InstructionAttachment>> watchAttachments(String instructionId) =>
      (_db.select(_db.instructionAttachments)..where((t) => t.instructionId.equals(instructionId))).watch();

  Future<void> addAttachment(String instructionId, String filePath, String mime) =>
      _db.into(_db.instructionAttachments).insert(InstructionAttachmentsCompanion.insert(
          id: newId(), instructionId: instructionId, filePath: filePath, mimeType: mime, createdAt: _now().toUtc()));

  // Modelos reutilizáveis
  Stream<List<InstructionTemplate>> watchTemplates() =>
      (_db.select(_db.instructionTemplates)..orderBy([(t) => OrderingTerm.asc(t.title)])).watch();

  Future<void> saveTemplate(String title, String body, String category) {
    _validate(title, body, category);
    return _db.into(_db.instructionTemplates).insert(InstructionTemplatesCompanion.insert(
        id: newId(), title: title.trim(), body: body.trim(), category: category, createdAt: _now().toUtc()));
  }

  Future<void> deleteTemplate(String id) =>
      (_db.delete(_db.instructionTemplates)..where((t) => t.id.equals(id))).go();

  void _validate(String title, String body, String category) {
    if (title.trim().isEmpty || title.length > 120) throw ArgumentError('Título inválido.');
    if (body.trim().isEmpty || body.length > 10000) throw ArgumentError('Descrição inválida.');
    if (!instructionCategories.containsKey(category)) throw ArgumentError('Categoria inválida.');
  }
}
