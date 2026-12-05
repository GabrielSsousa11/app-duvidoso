import 'dart:convert';
import 'dart:isolate';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

import '../../../core/security/key_manager.dart';
import '../domain/security_models.dart';
import '../domain/security_policy.dart';

/// Custo do Argon2id. Padrão: perfil mínimo recomendado pela OWASP
/// (m = 19 MiB, t = 2, p = 1). Testes usam custo menor.
class KdfParams {
  const KdfParams({this.memoryKiB = 19456, this.iterations = 2, this.parallelism = 1});
  const KdfParams.test() : this(memoryKiB: 64, iterations: 1);
  final int memoryKiB;
  final int iterations;
  final int parallelism;
}

/// Verificador armazenado: algoritmo, parâmetros, salt e hash. Nunca o segredo.
class CredentialVerifier {
  const CredentialVerifier({required this.kind, required this.length, required this.params, required this.salt, required this.hash});
  final String kind; // pin | password | recovery
  final int length; // nº de dígitos do PIN (0 para outros)
  final KdfParams params;
  final List<int> salt;
  final List<int> hash;

  String encode() => jsonEncode({
    'v': 1,
    'alg': 'argon2id',
    'kind': kind,
    'len': length,
    'm': params.memoryKiB,
    't': params.iterations,
    'p': params.parallelism,
    'salt': base64Encode(salt),
    'hash': base64Encode(hash),
  });

  static CredentialVerifier? decode(String? s) {
    if (s == null) return null;
    try {
      final m = jsonDecode(s) as Map<String, dynamic>;
      if (m['alg'] != 'argon2id') return null;
      return CredentialVerifier(
        kind: m['kind'] as String,
        length: m['len'] as int,
        params: KdfParams(memoryKiB: m['m'] as int, iterations: m['t'] as int, parallelism: m['p'] as int),
        salt: base64Decode(m['salt'] as String),
        hash: base64Decode(m['hash'] as String),
      );
    } on Object {
      return null;
    }
  }
}

Future<List<int>> _argon2id(String secret, List<int> salt, KdfParams p) async {
  final algo = Argon2id(parallelism: p.parallelism, memory: p.memoryKiB, iterations: p.iterations, hashLength: 32);
  final key = await algo.deriveKey(secretKey: SecretKey(utf8.encode(secret)), nonce: salt);
  return key.extractBytes();
}

bool _constantTimeEquals(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  var diff = 0;
  for (var i = 0; i < a.length; i++) {
    diff |= a[i] ^ b[i];
  }
  return diff == 0;
}

/// Cria e confere verificadores de PIN, senha e código de recuperação.
///
/// - Argon2id com salt aleatório de 16 bytes por credencial;
/// - armazenamento no cofre do sistema (Android Keystore / iOS Keychain);
/// - derivação em outro isolate para não travar a interface;
/// - nenhum valor é registrado em log.
///
/// O PIN não é usado como chave de criptografia dos dados: o banco usa uma
/// chave aleatória de 256 bits guardada no cofre ([KeyManager]). Por isso
/// redefinir o PIN não apaga nem expõe dados.
class SecureCredentialService {
  SecureCredentialService(this._store, {this.params = const KdfParams(), Random? random, this.runInIsolate = true})
    : _random = random ?? Random.secure();
  final SecretStore _store;
  final KdfParams params;
  final Random _random;
  final bool runInIsolate;

  static const secretKey = 'ortholife.sec.verifier.secret.v1';
  static const recoveryKey = 'ortholife.sec.verifier.recovery.v1';
  static const allKeys = [secretKey, recoveryKey];

  Future<List<int>> _derive(String secret, List<int> salt, KdfParams p) =>
      runInIsolate ? Isolate.run(() => _argon2id(secret, salt, p)) : _argon2id(secret, salt, p);

  Future<CredentialVerifier> _make(String kind, String secret, int length) async {
    final salt = List<int>.generate(16, (_) => _random.nextInt(256));
    final hash = await _derive(secret, salt, params);
    return CredentialVerifier(kind: kind, length: length, params: params, salt: salt, hash: hash);
  }

  Future<bool> _verify(String storeKey, String secret) async {
    final v = CredentialVerifier.decode(await _store.read(storeKey));
    if (v == null) return false;
    final hash = await _derive(secret, v.salt, v.params);
    return _constantTimeEquals(hash, v.hash);
  }

  /// Grava o PIN ou a senha (substitui o anterior).
  Future<void> setSecret(SecretKind kind, String secret) async {
    assert(kind != SecretKind.device);
    final v = await _make(kind.name, secret, kind == SecretKind.pin ? secret.length : 0);
    await _store.write(secretKey, v.encode());
  }

  Future<bool> verifySecret(String secret) => _verify(secretKey, secret);

  Future<CredentialVerifier?> currentSecret() async => CredentialVerifier.decode(await _store.read(secretKey));

  Future<void> clearSecret() => _store.delete(secretKey);

  /// Gera um novo código de recuperação (100 bits) e guarda só o verificador.
  /// O código retornado deve ser mostrado uma única vez ao usuário.
  Future<String> createRecoveryCode() async {
    final code = String.fromCharCodes(
      List.generate(recoveryCodeLength, (_) => recoveryAlphabet.codeUnitAt(_random.nextInt(recoveryAlphabet.length))),
    );
    final v = await _make('recovery', code, 0);
    await _store.write(recoveryKey, v.encode());
    return code;
  }

  Future<bool> hasRecoveryCode() async => (await _store.read(recoveryKey)) != null;

  Future<bool> verifyRecoveryCode(String input) => _verify(recoveryKey, normalizeRecoveryCode(input));

  Future<void> clearAll() async {
    for (final k in allKeys) {
      await _store.delete(k);
    }
  }
}
