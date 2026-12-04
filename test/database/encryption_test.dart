import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/database/app_database.dart';
import 'package:ortho_life/core/database/database_opener.dart';
import 'package:ortho_life/core/security/key_manager.dart';

void main() {
  test('banco é criptografado em repouso e exige a chave correta', () async {
    final dir = await Directory.systemTemp.createTemp('ortho_db');
    final file = File('${dir.path}/t.db');
    final keys = KeyManager(InMemorySecretStore());
    final key = await keys.databaseKeyHex();
    expect(key, matches(RegExp(r'^[0-9a-f]{64}$')));
    expect(await keys.databaseKeyHex(), key, reason: 'chave persistida');

    final db = openEncryptedDatabase(file, key);
    final now = DateTime.now();
    await db.into(db.appSettings).insert(AppSettingsCompanion.insert(key: 'k', value: 'dado sensível'));
    await db.into(db.patientProfiles).insert(PatientProfilesCompanion.insert(
        id: 'p1', displayName: 'Ana', ageRange: 'adult', createdAt: now, updatedAt: now));
    await db.close();

    final header = (await file.readAsBytes()).sublist(0, 16);
    expect(String.fromCharCodes(header).startsWith('SQLite format 3'), isFalse);
    final content = String.fromCharCodes(await file.readAsBytes());
    expect(content.contains('dado sensível'), isFalse);

    final reopened = openEncryptedDatabase(file, key);
    final row = await reopened.select(reopened.appSettings).getSingle();
    expect(row.value, 'dado sensível');
    await reopened.close();

    final wrong = openEncryptedDatabase(file, 'ab' * 32);
    await expectLater(wrong.select(wrong.appSettings).get(), throwsA(anything));
    await wrong.close().catchError((_) {});
    await dir.delete(recursive: true);
  });

  test('chave única de idempotência impede XP duplicado', () async {
    final db = openInMemoryDatabase();
    final now = DateTime.now();
    for (var i = 0; i < 3; i++) {
      await db.into(db.xpTransactions).insert(
            XpTransactionsCompanion.insert(id: 'id$i', idempotencyKey: 'daily:2026-01-01', amount: 50, reason: 'r', at: now),
            mode: InsertMode.insertOrIgnore,
          );
    }
    final rows = await db.select(db.xpTransactions).get();
    expect(rows, hasLength(1));
    await db.close();
  });

  test('intensidade do desconforto limitada a 0–10', () async {
    final db = openInMemoryDatabase();
    final now = DateTime.now();
    await expectLater(
      db.into(db.discomfortLogs).insert(DiscomfortLogsCompanion.insert(id: 'd', at: now, intensity: 11, createdAt: now)),
      throwsA(anything),
    );
    await db.close();
  });
}
