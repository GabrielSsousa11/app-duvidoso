import 'package:flutter/widgets.dart';

import '../../../core/security/auth_guard.dart';

/// Observa o ciclo de vida e mede o tempo em segundo plano com relógio
/// monotônico (não é afetado por mudanças de horário do aparelho).
///
/// Prompts do sistema (biometria/credencial) também pausam o app; enquanto
/// [AuthGuard] está ativo essas pausas são ignoradas. Atividades externas
/// abertas pelo próprio app ([AuthGuard.external]) só bloqueiam se a pessoa
/// ficar fora por mais de [AuthGuard.externalMaxAway].
class AppLifecycleSecurityObserver with WidgetsBindingObserver {
  AppLifecycleSecurityObserver({
    required this.onBackground,
    required this.onForeground,
    this.externalMaxAway = AuthGuard.externalMaxAway,
  });
  final Duration externalMaxAway;
  final void Function() onBackground;
  final void Function(Duration away) onForeground;
  final Stopwatch _away = Stopwatch();
  bool _externalPause = false;

  void attach() => WidgetsBinding.instance.addObserver(this);
  void detach() => WidgetsBinding.instance.removeObserver(this);

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => handle(state);

  @visibleForTesting
  void handle(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused || AppLifecycleState.hidden:
        if (AuthGuard.active) return;
        if (!_away.isRunning) {
          _away
            ..reset()
            ..start();
          _externalPause = AuthGuard.externalActive;
          if (!_externalPause) onBackground();
        }
      case AppLifecycleState.resumed:
        if (!_away.isRunning) return;
        _away.stop();
        final away = _away.elapsed;
        _away.reset();
        if (_externalPause) {
          _externalPause = false;
          // Volta da galeria/compartilhar/câmera: só bloqueia se demorou demais.
          if (away > externalMaxAway) onForeground(away);
          return;
        }
        onForeground(AuthGuard.active ? Duration.zero : away);
      case AppLifecycleState.inactive || AppLifecycleState.detached:
        break;
    }
  }
}
