import 'dart:convert';

import '../../../core/security/key_manager.dart';
import '../domain/security_policy.dart';

class AttemptState {
  const AttemptState({this.failures = 0, this.lockedUntil, this.lastFailureAt});
  final int failures;
  final DateTime? lockedUntil;
  final DateTime? lastFailureAt;

  String encode() =>
      jsonEncode({'f': failures, 'u': lockedUntil?.toUtc().toIso8601String(), 'l': lastFailureAt?.toUtc().toIso8601String()});

  static AttemptState decode(String? s) {
    if (s == null) return const AttemptState();
    try {
      final m = jsonDecode(s) as Map<String, dynamic>;
      DateTime? t(Object? v) => v == null ? null : DateTime.parse(v as String);
      return AttemptState(failures: m['f'] as int, lockedUntil: t(m['u']), lastFailureAt: t(m['l']));
    } on Object {
      // Estado corrompido: assume o pior caso razoável em vez de zerar.
      return const AttemptState(failures: 15);
    }
  }
}

/// Resultado de consultar/registrar tentativas.
class AttemptStatus {
  const AttemptStatus({required this.failures, this.lockedFor});
  final int failures;

  /// Tempo restante de bloqueio temporário (null = pode tentar).
  final Duration? lockedFor;
  bool get locked => lockedFor != null;
  bool get offerRecovery => failures >= recoveryOfferAfter;
}

/// Limita tentativas de PIN/senha/código com estado persistido no cofre do
/// sistema: fechar e abrir o app não zera os contadores. Se o relógio do
/// aparelho for atrasado durante um bloqueio, o bloqueio recomeça do "agora".
class AuthenticationAttemptLimiter {
  AuthenticationAttemptLimiter(this._store, this._now, {this.scope = 'secret'});
  final SecretStore _store;
  final DateTime Function() _now;
  final String scope;

  String get _key => 'ortholife.sec.attempts.$scope.v1';
  static const allScopes = ['secret', 'recovery'];
  static String keyFor(String scope) => 'ortholife.sec.attempts.$scope.v1';

  Future<AttemptState> _read() async => AttemptState.decode(await _store.read(_key));

  Future<AttemptStatus> status() async {
    var s = await _read();
    final now = _now().toUtc();
    if (s.lockedUntil != null && s.lastFailureAt != null && now.isBefore(s.lastFailureAt!)) {
      // Relógio voltou no tempo: reinicia o bloqueio a partir de agora.
      final d = s.lockedUntil!.difference(s.lastFailureAt!);
      s = AttemptState(failures: s.failures, lockedUntil: now.add(d), lastFailureAt: now);
      await _store.write(_key, s.encode());
    }
    final until = s.lockedUntil;
    final left = until == null || !until.isAfter(now) ? null : until.difference(now);
    return AttemptStatus(failures: s.failures, lockedFor: left);
  }

  /// Registra um erro e retorna o novo estado (com bloqueio, se aplicável).
  Future<AttemptStatus> recordFailure() async {
    final s = await _read();
    final now = _now().toUtc();
    final failures = s.failures + 1;
    final d = lockoutFor(failures);
    final next = AttemptState(failures: failures, lockedUntil: d == null ? s.lockedUntil : now.add(d), lastFailureAt: now);
    await _store.write(_key, next.encode());
    return AttemptStatus(failures: failures, lockedFor: d);
  }

  Future<void> reset() => _store.delete(_key);
}
