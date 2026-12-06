/// Marca quando uma autenticação local (biometria/PIN) ou uma atividade
/// externa iniciada pelo próprio app está em andamento.
///
/// O prompt do sistema pausa/retoma o app; sem esta guarda, com bloqueio
/// "imediato" o app se bloquearia de novo logo após desbloquear. O mesmo vale
/// para galeria, câmera/permissões, compartilhamento e impressão: abrir essas
/// telas a pedido do usuário não deve exigir a biometria outra vez na volta.
abstract final class AuthGuard {
  static bool _busy = false;
  static DateTime? _endedAt;
  static int _external = 0;
  static DateTime? _externalEndedAt;

  /// Tempo máximo fora do app em uma atividade externa antes de bloquear
  /// mesmo assim (ex.: a pessoa deixou o compartilhamento aberto e saiu).
  static const externalMaxAway = Duration(minutes: 5);

  static bool get active =>
      _busy || (_endedAt != null && DateTime.now().difference(_endedAt!) < const Duration(seconds: 3));

  /// Atividade externa iniciada pelo app em andamento (ou recém-encerrada).
  static bool get externalActive =>
      _external > 0 ||
      (_externalEndedAt != null && DateTime.now().difference(_externalEndedAt!) < const Duration(seconds: 1));

  static Future<T> run<T>(Future<T> Function() body) async {
    _busy = true;
    try {
      return await body();
    } finally {
      _busy = false;
      _endedAt = DateTime.now();
    }
  }

  /// Envolve chamadas que abrem telas de outro app/sistema a pedido do
  /// usuário (seletor de fotos, câmera, compartilhar, imprimir, permissões).
  static Future<T> external<T>(Future<T> Function() body) async {
    _external++;
    try {
      return await body();
    } finally {
      _external--;
      _externalEndedAt = DateTime.now();
    }
  }
}
