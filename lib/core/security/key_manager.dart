import 'dart:convert';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstração do cofre de chaves para permitir testes.
abstract interface class SecretStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

/// Implementação Android/iOS: flutter_secure_storage cifra os valores com
/// chaves mantidas no Android Keystore / iOS Keychain.
class PlatformSecretStore implements SecretStore {
  const PlatformSecretStore() : _credentials = false;

  /// Cofre dos verificadores de PIN/senha e contadores de tentativas. No iOS
  /// só é legível com o aparelho desbloqueado e nunca migra para outro
  /// aparelho via backup (`unlocked_this_device`).
  const PlatformSecretStore.credentials() : _credentials = true;
  final bool _credentials;

  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock_this_device),
  );
  static const _credentialStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.unlocked_this_device),
  );
  FlutterSecureStorage get _s => _credentials ? _credentialStorage : _storage;

  @override
  Future<String?> read(String key) => _s.read(key: key);
  @override
  Future<void> write(String key, String value) => _s.write(key: key, value: value);
  @override
  Future<void> delete(String key) => _s.delete(key: key);
}

class InMemorySecretStore implements SecretStore {
  final Map<String, String> _m = {};
  @override
  Future<String?> read(String key) async => _m[key];
  @override
  Future<void> write(String key, String value) async => _m[key] = value;
  @override
  Future<void> delete(String key) async => _m.remove(key);
}

/// Gerencia as chaves de criptografia locais (banco e arquivos).
/// As chaves nunca saem do aparelho e nunca são registradas em logs.
class KeyManager {
  KeyManager(this._store, {Random? random}) : _random = random ?? Random.secure();
  final SecretStore _store;
  final Random _random;

  static const dbKeyName = 'ortholife.db_key.v1';
  static const fileKeyName = 'ortholife.file_key.v1';

  Future<List<int>> _getOrCreate(String name) async {
    final existing = await _store.read(name);
    if (existing != null) return base64Decode(existing);
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));
    await _store.write(name, base64Encode(bytes));
    return bytes;
  }

  /// Chave de 256 bits do banco em hexadecimal (para `PRAGMA hexkey`).
  Future<String> databaseKeyHex() async {
    final k = await _getOrCreate(dbKeyName);
    return k.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  Future<List<int>> fileKey() => _getOrCreate(fileKeyName);

  /// Exclusão de conta: descartar as chaves torna inacessível qualquer
  /// resíduo de dados criptografados.
  Future<void> destroyAll() async {
    await _store.delete(dbKeyName);
    await _store.delete(fileKeyName);
  }
}
