import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/notifications/notification_service.dart';
import '../features/dashboard/domain/missions.dart';
import '../features/hygiene/data/routine_repository.dart';
import '../features/wear/domain/wear_calculator.dart';
import 'bootstrap.dart';
import 'providers.dart';

/// Ações rápidas a partir das notificações (Concluir, Coloquei o aparelho)
/// e navegação ao tocar.
class NotificationActionHandler {
  NotificationActionHandler(this._container);
  final ProviderContainer _container;
  NotificationResponse? pending;
  GoRouter? router;

  Future<void> handle(NotificationResponse r) async {
    if (router == null) {
      pending = r;
      return;
    }
    try {
      await _handle(r);
    } on Object {
      // Falha em ação de notificação nunca derruba o app; abre a tela inicial.
      router?.go('/home');
    }
  }

  Future<void> _handle(NotificationResponse r) async {
    final p = NotificationPayload.decode(r.payload);
    final target = p?.target ?? '';
    final engine = _container.read(routineEngineProvider);
    final now = _container.read(clockProvider)();

    if (r.actionId == 'snooze' && p != null) {
      await _container.read(notificationServiceProvider).snooze(p);
      return;
    }
    if (r.actionId == 'done') {
      if (target.startsWith('routine:')) {
        final id = target.substring(8);
        final item = (await _container.read(routineRepositoryProvider).items()).where((i) => i.id == id).firstOrNull;
        if (item != null) await engine.completeRoutineItem(toSpec(item), now);
      } else if (target == 'elastic_change') {
        // Registro rápido pela notificação: mesmas regras do botão (sem
        // duplicar, XP limitado). A tela continua atrás do bloqueio do app.
        await engine.logElasticChange(origin: 'notification');
      }
      router!.go('/home');
      return;
    }
    if (r.actionId == 'start_wear') {
      final modules = _container.read(wearModulesProvider);
      final kind = modules.contains(WearKind.removable) ? WearKind.removable : WearKind.retainer;
      await _container.read(wearRepositoryProvider).start(kind);
      if (target.startsWith('routine:')) {
        // Passa pelo motor para conceder XP/medalhas como qualquer conclusão.
        final id = target.substring(8);
        final item = (await _container.read(routineRepositoryProvider).items()).where((i) => i.id == id).firstOrNull;
        if (item != null) await engine.completeRoutineItem(toSpec(item), now);
      }
      router!.go('/wear/${kind.name}');
      return;
    }
    // Toque simples: abre a tela relacionada.
    if (target.startsWith('appointment:')) {
      router!.push('/appointment/${target.substring(12)}');
    } else if (target == 'elastic_change') {
      router!.push('/elastics');
    } else if (target == 'photo') {
      router!.push('/photos');
    } else if (target.startsWith('routine:')) {
      final id = target.substring(8);
      final item = (await _container.read(routineRepositoryProvider).items()).where((i) => i.id == id).firstOrNull;
      if (item != null && RoutineKind.byName(item.kind) == RoutineKind.bedtime) {
        router!.push('/bedtime');
      } else {
        router!.go('/home');
      }
    }
  }

  Future<void> flushPending() async {
    final p = pending;
    pending = null;
    if (p != null) await handle(p);
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
