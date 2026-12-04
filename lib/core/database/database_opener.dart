import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import 'app_database.dart';

const databaseFileName = 'ortholife.db';

Future<File> databaseFile() async {
  final dir = await getApplicationSupportDirectory();
  return File(p.join(dir.path, databaseFileName));
}

/// Aplica a chave do SQLite3MultipleCiphers e falha se a criptografia não
/// estiver disponível (nunca cai silenciosamente para banco em texto claro).
void applyEncryptionKey(Database raw, String hexKey) {
  final cipher = raw.select('PRAGMA cipher');
  if (cipher.isEmpty) {
    throw StateError('Build do SQLite sem suporte a criptografia.');
  }
  raw.execute("PRAGMA hexkey = '$hexKey'");
  // Força a validação da chave já na abertura.
  raw.select('SELECT count(*) FROM sqlite_master');
}

/// Abre o banco local criptografado em um isolate de segundo plano.
AppDatabase openEncryptedDatabase(File file, String hexKey) {
  assert(RegExp(r'^[0-9a-f]{64}$').hasMatch(hexKey));
  return AppDatabase(
    NativeDatabase.createInBackground(
      file,
      setup: (raw) => applyEncryptionKey(raw, hexKey),
    ),
  );
}

/// Banco em memória para testes.
AppDatabase openInMemoryDatabase() => AppDatabase(NativeDatabase.memory());
