import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/security/key_manager.dart';
import '../../../core/security/secure_file_store.dart';

/// Direitos do titular (LGPD art. 18): portabilidade e eliminação.
class PrivacyService {
  PrivacyService({required this.db, required this.files, required this.keys, this.wipeCredentials});
  final AppDatabase db;
  final SecureFileStore files;
  final KeyManager keys;

  /// Apaga verificadores de PIN/senha, contadores e a chave biométrica.
  final Future<void> Function()? wipeCredentials;

  /// Exporta todos os dados em JSON legível por máquina. Caminhos internos de
  /// arquivos criptografados são omitidos; as fotos podem ser exportadas à
  /// parte, decriptadas, por decisão do usuário.
  Future<Map<String, Object?>> exportAll() async {
    final out = <String, Object?>{
      'format': 'ortholife-export',
      'formatVersion': 1,
      'schemaVersion': db.schemaVersion,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
    };
    final tables = <String, Object?>{};
    for (final t in db.allTables) {
      if (t.actualTableName == 'sync_queue') continue;
      final rows = await db.select(t).get();
      tables[t.actualTableName] = [
        for (final r in rows)
          (r as DataClass).toJson(serializer: const ValueSerializer.defaults(serializeDateTimeValuesAsString: true))
            ..remove('filePath')
            ..remove('photoPath'),
      ];
    }
    out['tables'] = tables;
    return out;
  }

  Future<String> exportJsonString() async => const JsonEncoder.withIndent('  ').convert(await exportAll());

  /// Exclusão de conta local: apaga banco, arquivos e chaves. Irreversível.
  Future<void> deleteEverything({required File databaseFile}) async {
    await db.close();
    for (final suffix in ['', '-wal', '-shm', '-journal']) {
      final f = File('${databaseFile.path}$suffix');
      if (await f.exists()) await f.delete();
    }
    await files.wipeAll();
    await keys.destroyAll();
    await wipeCredentials?.call();
  }
}
