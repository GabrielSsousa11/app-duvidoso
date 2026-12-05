import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../mascot/presentation/mascot_painter.dart';
import '../widgets/auth_panel.dart';
import 'recovery_screen.dart';

/// Camada de bloqueio sobre todo o app, com navegação própria (recuperação).
/// O botão "voltar" é consumido pelo app raiz enquanto bloqueado, para não
/// revelar nem fechar telas por baixo.
class AppLockOverlay extends StatefulWidget {
  const AppLockOverlay({super.key, this.navigatorKey});
  final GlobalKey<NavigatorState>? navigatorKey;
  @override
  State<AppLockOverlay> createState() => _AppLockOverlayState();
}

class _AppLockOverlayState extends State<AppLockOverlay> {
  @override
  void initState() {
    super.initState();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  @override
  Widget build(BuildContext context) => Navigator(
        key: widget.navigatorKey,
        onGenerateRoute: (_) => MaterialPageRoute(builder: (_) => const AppLockScreen()),
      );
}

/// Tela de desbloqueio. Não mostra nome, fotos nem dados de tratamento.
class AppLockScreen extends ConsumerWidget {
  const AppLockScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final prefs = ref.watch(appSettingsProvider).value;
    final reduce = (prefs?.reduceMotion ?? false) || MediaQuery.of(context).disableAnimations;
    final c = t.colorScheme;
    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [c.primaryContainer.withValues(alpha: .65), c.surface, c.surface],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shield_rounded, color: c.primary, size: 22),
                        const SizedBox(width: 6),
                        Text('ORTHO LIFE', style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, letterSpacing: 2)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ExcludeSemantics(child: OrthoMascot(size: 96, animate: !reduce)),
                    const SizedBox(height: 12),
                    Text(
                      'Seu sorriso está protegido.',
                      style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Utilize seu método de segurança para acessar o ORTHO LIFE.',
                      style: t.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    AuthPanel(
                      reason: 'Desbloqueie para continuar',
                      onSuccess: () {},
                      onForgot: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RecoveryScreen())),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
