import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'database/app_database.dart';
import 'security/key_manager.dart';
import 'security/secure_file_store.dart';

/// Substituídos em `bootstrap()` (e nos testes).
final databaseProvider = Provider<AppDatabase>((ref) => throw UnimplementedError('databaseProvider'));
final keyManagerProvider = Provider<KeyManager>((ref) => throw UnimplementedError('keyManagerProvider'));
final secureFileStoreProvider =
    Provider<SecureFileStore>((ref) => throw UnimplementedError('secureFileStoreProvider'));

/// Relógio injetável (testes de meia-noite/fuso).
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

const _uuid = Uuid();
String newId() => _uuid.v4();
