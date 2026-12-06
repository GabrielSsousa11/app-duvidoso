import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/security/auth_guard.dart';
import 'package:ortho_life/features/security/services/app_lifecycle_security_observer.dart';

/// Regressão: abrir galeria, câmera/permissão, compartilhar ou imprimir a
/// pedido do usuário não pode rebloquear o app (biometria pedida "inúmeras vezes").
void main() {
  late int backgrounds;
  late List<Duration> foregrounds;
  AppLifecycleSecurityObserver make({Duration maxAway = AuthGuard.externalMaxAway}) {
    backgrounds = 0;
    foregrounds = [];
    return AppLifecycleSecurityObserver(
      onBackground: () => backgrounds++,
      onForeground: foregrounds.add,
      externalMaxAway: maxAway,
    );
  }

  test('saída comum do app conta como segundo plano', () {
    final o = make();
    o.handle(AppLifecycleState.paused);
    o.handle(AppLifecycleState.resumed);
    expect(backgrounds, 1);
    expect(foregrounds, hasLength(1));
  });

  test('atividade externa aberta pelo app não bloqueia na volta', () async {
    final o = make();
    await AuthGuard.external(() async {
      o.handle(AppLifecycleState.inactive);
      o.handle(AppLifecycleState.hidden);
      o.handle(AppLifecycleState.paused);
    });
    o.handle(AppLifecycleState.resumed);
    expect(backgrounds, 0);
    expect(foregrounds, isEmpty);
  });

  test('várias atividades externas seguidas (foto, compartilhar, foto) não bloqueiam', () async {
    final o = make();
    for (var i = 0; i < 3; i++) {
      await AuthGuard.external(() async => o.handle(AppLifecycleState.paused));
      o.handle(AppLifecycleState.resumed);
    }
    expect(backgrounds, 0);
    expect(foregrounds, isEmpty);
  });

  test('ficar fora tempo demais durante a atividade externa bloqueia', () async {
    final o = make(maxAway: Duration.zero);
    await AuthGuard.external(() async {
      o.handle(AppLifecycleState.paused);
      await Future<void>.delayed(const Duration(milliseconds: 5));
    });
    o.handle(AppLifecycleState.resumed);
    expect(foregrounds, hasLength(1));
    expect(foregrounds.single, greaterThan(Duration.zero));
  });

  test('prompt de biometria não conta como saída', () async {
    final o = make();
    await AuthGuard.run(() async => o.handle(AppLifecycleState.paused));
    o.handle(AppLifecycleState.resumed);
    expect(backgrounds, 0);
    expect(foregrounds, isEmpty);
  });
}
