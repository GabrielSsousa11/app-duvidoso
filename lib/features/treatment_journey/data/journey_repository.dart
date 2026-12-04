import 'package:drift/drift.dart';

import '../../../core/audit.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';

/// Modelo ilustrativo de etapas — personalizável pelo ortodontista/paciente.
const defaultStageTemplate = [
  'Avaliação inicial',
  'Início do tratamento',
  'Adaptação',
  'Alinhamento',
  'Nivelamento',
  'Correções planejadas',
  'Finalização',
  'Remoção do aparelho',
  'Contenção',
  'Acompanhamento',
];

class JourneyRepository {
  JourneyRepository(this._db, this._audit, this._now);
  final AppDatabase _db;
  final AuditLogger _audit;
  final DateTime Function() _now;

  Stream<List<TreatmentStage>> watchStages() =>
      (_db.select(_db.treatmentStages)..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).watch();

  Future<List<TreatmentStage>> stages() =>
      (_db.select(_db.treatmentStages)..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).get();

  Future<void> seedTemplateIfEmpty() async {
    final existing = await _db.select(_db.treatmentStages).get();
    if (existing.isNotEmpty) return;
    await _db.batch((b) {
      for (var i = 0; i < defaultStageTemplate.length; i++) {
        b.insert(_db.treatmentStages,
            TreatmentStagesCompanion.insert(id: newId(), name: defaultStageTemplate[i], sortOrder: i));
      }
    });
  }

  Future<void> add(String name) async {
    final all = await stages();
    await _db.into(_db.treatmentStages).insert(TreatmentStagesCompanion.insert(
        id: newId(), name: name.trim(), sortOrder: all.length, source: const Value('custom')));
  }

  Future<void> update(String id, TreatmentStagesCompanion data) async {
    await (_db.update(_db.treatmentStages)..where((t) => t.id.equals(id))).write(data);
    await _audit.log('stage.update', 'treatment_stages', entityId: id);
  }

  Future<void> start(String id) => update(id, TreatmentStagesCompanion(startedAt: Value(_now().toUtc())));
  Future<void> complete(String id) => update(id, TreatmentStagesCompanion(completedAt: Value(_now().toUtc())));
  Future<void> reopen(String id) => update(id, const TreatmentStagesCompanion(completedAt: Value(null)));

  Future<void> delete(String id) => (_db.delete(_db.treatmentStages)..where((t) => t.id.equals(id))).go();

  Future<void> reorder(List<String> orderedIds) => _db.transaction(() async {
        for (var i = 0; i < orderedIds.length; i++) {
          await (_db.update(_db.treatmentStages)..where((t) => t.id.equals(orderedIds[i])))
              .write(TreatmentStagesCompanion(sortOrder: Value(i)));
        }
      });

  /// Etapa atual = primeira iniciada e não concluída (ou a última concluída).
  static TreatmentStage? currentStage(List<TreatmentStage> s) {
    for (final st in s) {
      if (st.startedAt != null && st.completedAt == null) return st;
    }
    final done = s.where((x) => x.completedAt != null).toList();
    return done.isEmpty ? null : done.last;
  }
}
