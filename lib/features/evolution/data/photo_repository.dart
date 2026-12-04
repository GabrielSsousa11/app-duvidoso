
import 'dart:isolate';

import 'package:drift/drift.dart';

import '../../../core/audit.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/security/secure_file_store.dart';
import '../../../core/utils/time_utils.dart';

const photoAngles = <String, String>{
  'front': 'Frontal',
  'right': 'Lateral direita',
  'left': 'Lateral esquerda',
  'smile': 'Sorriso',
  'other': 'Outra',
};

const requiredPhotoSet = {'front', 'right', 'left', 'smile'};

class PhotoRepository {
  PhotoRepository(this._db, this._files, this._audit, this._now);
  final AppDatabase _db;
  final SecureFileStore _files;
  final AuditLogger _audit;
  final DateTime Function() _now;

  Stream<List<ProgressPhoto>> watchAll() =>
      (_db.select(_db.progressPhotos)..orderBy([(t) => OrderingTerm.desc(t.takenAt)])).watch();

  Future<List<ProgressPhoto>> all() =>
      (_db.select(_db.progressPhotos)..orderBy([(t) => OrderingTerm.asc(t.takenAt)])).get();

  Future<ProgressPhoto?> latestForAngle(String angle) => (_db.select(_db.progressPhotos)
        ..where((t) => t.angle.equals(angle))
        ..orderBy([(t) => OrderingTerm.desc(t.takenAt)])
        ..limit(1))
      .getSingleOrNull();

  /// Valida, remove metadados e grava criptografado.
  Future<String> add(Uint8List rawBytes, {required String angle, DateTime? takenAt, String? stageId, String? note}) async {
    if (!photoAngles.containsKey(angle)) throw ArgumentError('Ângulo inválido.');
    if (!looksLikeSupportedImage(rawBytes)) {
      throw const FormatException('Arquivo não reconhecido como imagem suportada.');
    }
    // Decodificar/recodificar fotos grandes é pesado: fora da thread da interface.
    final clean = await Isolate.run(() => sanitizeImage(rawBytes));
    final path = await _files.writeBytes(clean, folder: 'photos', ext: 'jpg');
    final id = newId();
    try {
      await _db.into(_db.progressPhotos).insert(ProgressPhotosCompanion.insert(
            id: id,
            takenAt: (takenAt ?? _now()).toUtc(),
            angle: angle,
            filePath: path,
            stageId: Value(stageId),
            note: Value(note),
            createdAt: _now().toUtc(),
          ));
    } on Object {
      await _files.delete(path); // não deixa arquivo órfão
      rethrow;
    }
    await _audit.log('photo.add', 'progress_photos', entityId: id);
    return id;
  }

  Future<Uint8List> bytes(ProgressPhoto p) => _files.readBytes(p.filePath);

  Future<void> delete(ProgressPhoto p) async {
    await (_db.delete(_db.progressPhotos)..where((t) => t.id.equals(p.id))).go();
    await _files.delete(p.filePath);
    await _audit.log('photo.delete', 'progress_photos', entityId: p.id);
  }

  /// Quantidade de dias com a sequência completa (frontal, laterais, sorriso).
  static int completeSets(List<ProgressPhoto> photos) {
    final byDay = <String, Set<String>>{};
    for (final p in photos) {
      byDay.putIfAbsent(dayKey(p.takenAt), () => {}).add(p.angle);
    }
    return byDay.values.where((s) => s.containsAll(requiredPhotoSet)).length;
  }
}
