import 'package:flutter/widgets.dart';

import '../../../core/security/auth_guard.dart';

/// Observa o ciclo de vida e mede o tempo em segundo plano com relógio
/// monotônico (não é afetado por mudanças de horário do aparelho).
///
/// Prompts do sistema (biometria/credencial) também pausam o app; enquanto
/// [AuthGuard] está ativo essas pausas são ignoradas.
class AppLifecycleSecurityObserver with WidgetsBindingObserver {
  AppLifecycleSecurityObserver({required this.onBackground, required this.onForeground});
  final void Function() onBackground;
  final void Function(Duration away) onForeground;
  final Stopwatch _away = Stopwatch();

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
          onBackground();
        }
      case AppLifecycleState.resumed:
        if (!_away.isRunning) return;
        _away.stop();
        final away = _away.elapsed;
        _away.reset();
        onForeground(AuthGuard.active ? Duration.zero : away);
      case AppLifecycleState.inactive || AppLifecycleState.detached:
        break;
    }
  }
}
