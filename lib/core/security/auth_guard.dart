/// Marca quando uma autenticação local (biometria/PIN) está em andamento.
///
/// O prompt do sistema pausa/retoma o app; sem esta guarda, com bloqueio
/// "imediato" o app se bloquearia de novo logo após desbloquear.
abstract final class AuthGuard {
  static bool _busy = false;
  static DateTime? _endedAt;

  static bool get active =>
      _busy || (_endedAt != null && DateTime.now().difference(_endedAt!) < const Duration(seconds: 3));

  static Future<T> run<T>(Future<T> Function() body) async {
    _busy = true;
    try {
      return await body();
    } finally {
      _busy = false;
      _endedAt = DateTime.now();
    }
  }
}
