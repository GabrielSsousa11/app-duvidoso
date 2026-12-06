import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/auth_panel.dart';
import 'app_lock_service.dart';

/// Autenticação reforçada antes de operações sensíveis (exportar,
/// compartilhar, excluir, alterar segurança), mesmo com o app desbloqueado.
///
/// Retorna `true` se a operação pode prosseguir. Sem bloqueio configurado não
/// há o que confirmar. As permissões do servidor continuam sendo verificadas
/// por RLS independentemente desta confirmação local.
Future<bool> confirmIdentity(BuildContext context, {required String reason, Sensitivity sensitivity = Sensitivity.critical}) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final lock = container.read(appLockProvider.notifier);
  if (lock.canSkipConfirmation(sensitivity)) return true;
  final ok = await Navigator.of(
    context,
    rootNavigator: true,
  ).push<bool>(MaterialPageRoute(fullscreenDialog: true, builder: (_) => StepUpScreen(reason: reason)));
  return ok ?? false;
}

class StepUpScreen extends StatelessWidget {
  const StepUpScreen({super.key, required this.reason});
  final String reason;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Confirme sua identidade')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified_user_rounded, size: 48, color: t.colorScheme.primary),
                const SizedBox(height: 12),
                Text(reason, textAlign: TextAlign.center, style: t.textTheme.titleMedium),
                const SizedBox(height: 24),
                AuthPanel(reason: reason, unlock: false, onSuccess: () => Navigator.of(context).pop(true)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Protege uma rota inteira (fotos, comparação, relatórios): o conteúdo só é
/// construído após autenticação recente. Deep links e toques em notificação
/// passam pela mesma rota, portanto não contornam a proteção.
class SensitiveGate extends ConsumerStatefulWidget {
  const SensitiveGate({super.key, required this.title, required this.child});
  final String title;
  final Widget child;
  @override
  ConsumerState<SensitiveGate> createState() => _SensitiveGateState();
}

class _SensitiveGateState extends ConsumerState<SensitiveGate> {
  bool _authorized = false;
  late final AppLockController _lock = ref.read(appLockProvider.notifier);

  @override
  void initState() {
    super.initState();
    _lock.sensitiveScreenShown();
  }

  @override
  void dispose() {
    if (_authorized) _lock.sensitiveAccessEnded();
    _lock.sensitiveScreenHidden();
    super.dispose();
  }

  void _grant() {
    if (_authorized) return;
    _authorized = true;
    _lock.sensitiveAccessGranted();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appLockProvider);
    if (!_authorized && state.ready && !state.locked && _lock.canSkipConfirmation(Sensitivity.view)) _grant();
    final Widget body;
    if (_authorized) {
      body = widget.child;
    } else {
      final t = Theme.of(context);
      body = Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_person_rounded, size: 56, color: t.colorScheme.primary),
                  const SizedBox(height: 12),
                  Text('Área protegida', style: t.textTheme.titleLarge),
                  const SizedBox(height: 4),
                  const Text('Confirme sua identidade para ver este conteúdo.', textAlign: TextAlign.center),
                  const SizedBox(height: 24),
                  if (state.ready && !state.locked)
                    AuthPanel(
                      reason: 'Confirme para acessar: ${widget.title}',
                      unlock: false,
                      onSuccess: () => setState(_grant),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    if (!state.captured) return body;
    return Stack(
      children: [
        body,
        Positioned.fill(
          child: Material(
            color: Theme.of(context).colorScheme.surface,
            child: const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text('Conteúdo oculto enquanto a tela está sendo gravada ou espelhada.', textAlign: TextAlign.center),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
