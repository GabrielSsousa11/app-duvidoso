import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/database/database_opener.dart';
import 'package:ortho_life/core/security/key_manager.dart';
import 'package:ortho_life/core/security/secure_file_store.dart';
import 'package:ortho_life/features/privacy/data/privacy_service.dart';
import 'package:ortho_life/features/dashboard/domain/missions.dart';

import '../helpers/harness.dart';

void main() {
  test('exportação contém registros e omite caminhos internos', () async {
    final h = await Harness.create(DateTime(2026, 6, 10, 9));
    await h.routine.addItem(kind: RoutineKind.brushing, title: 'Escovação', minutesOfDay: 480);
    await h.discomfort.add(at: h.clock(), intensity: 2, regions: {}, symptoms: {}, notes: 'leve');
    final keys = KeyManager(InMemorySecretStore());
    final json = await PrivacyService(db: h.db, files: h.files, keys: keys).exportJsonString();
    final m = jsonDecode(json) as Map<String, dynamic>;
    final tables = m['tables'] as Map<String, dynamic>;
    expect((tables['routine_items'] as List).single['title'], 'Escovação');
    expect((tables['discomfort_logs'] as List).single['notes'], 'leve');
    expect(tables.containsKey('sync_queue'), isFalse);
    final created = (tables['routine_items'] as List).single['createdAt'] as String;
    expect(DateTime.tryParse(created), isNotNull, reason: 'datas em ISO-8601, legíveis');
    expect(json.contains('filePath'), isFalse);
    await h.dispose();
  });

  test('exclusão apaga banco, arquivos e chaves', () async {
    final dir = await Directory.systemTemp.createTemp('ortho_del');
    final store = InMemorySecretStore();
    final keys = KeyManager(store);
    final file = File('${dir.path}/x.db');
    final db = openEncryptedDatabase(file, await keys.databaseKeyHex());
    await db.customSelect('SELECT 1').get();
    final files = SecureFileStore(rootDir: Directory('${dir.path}/secure'), keyProvider: keys.fileKey);
    final path = await files.writeBytes(utf8.encode('segredo'));
    expect(await File(path).exists(), isTrue);
    await PrivacyService(db: db, files: files, keys: keys).deleteEverything(databaseFile: file);
    expect(await file.exists(), isFalse);
    expect(await File(path).exists(), isFalse);
    expect(await store.read(KeyManager.dbKeyName), isNull);
    expect(await store.read(KeyManager.fileKeyName), isNull);
    await dir.delete(recursive: true);
  });
}
