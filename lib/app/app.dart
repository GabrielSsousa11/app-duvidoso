import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter/services.dart' show PredictiveBackEvent;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/localization/generated/app_localizations.dart';
import '../core/theme/app_theme.dart';
import '../features/security/presentation/app_lock_screen.dart';
import '../features/security/services/app_lock_service.dart';
import 'bootstrap.dart';
import 'notification_actions.dart';
import 'providers.dart';
import 'router.dart';

class OrthoLifeApp extends ConsumerStatefulWidget {
  const OrthoLifeApp({super.key, this.actions});
  final NotificationActionHandler? actions;
  @override
  ConsumerState<OrthoLifeApp> createState() => _OrthoLifeAppState();
}

class _OrthoLifeAppState extends ConsumerState<OrthoLifeApp> with WidgetsBindingObserver {
  late final GoRouter _router = buildRouter(ref);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.actions?.router = _router;
    WidgetsBinding.instance.addPostFrameCallback((_) => widget.actions?.flushPending());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Navegação própria da tela de bloqueio (recuperação de acesso).
  final _lockNav = GlobalKey<NavigatorState>();

  // Este observer é registrado antes do roteador; com o app bloqueado ele
  // consome o "voltar" (inclusive o gesto preditivo) para que nenhuma rota
  // protegida por baixo seja fechada ou revelada.
  @override
  Future<bool> didPopRoute() async {
    if (!ref.read(appLockProvider).locked) return false;
    final nav = _lockNav.currentState;
    if (nav != null && nav.canPop()) nav.pop();
    return true;
  }

  @override
  bool handleStartBackGesture(PredictiveBackEvent backEvent) => ref.read(appLockProvider).locked;

  @override
  void handleCommitBackGesture() {
    final nav = _lockNav.currentState;
    if (nav != null && nav.canPop()) nav.pop();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // O bloqueio é tratado pelo AppLockController (features/security).
    if (state != AppLifecycleState.resumed) return;
    ref.invalidate(todaySnapshotProvider);
    try {
      ref.read(reminderSyncProvider).onResume();
      ref.read(routineEngineProvider).catchUp();
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(appSettingsProvider).value;
    final lock = ref.watch(appLockProvider);
    final seed = prefs?.seed ?? ThemeSeed.turquoise;
    return MaterialApp.router(
      title: 'ORTHO LIFE',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(brightness: Brightness.light, seed: seed),
      darkTheme: AppTheme.build(brightness: Brightness.dark, seed: seed),
      themeMode: prefs?.themeMode ?? ThemeMode.system,
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [Locale('pt', 'BR'), Locale('en')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: _router,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        final content = MediaQuery(
          data: mq.copyWith(disableAnimations: mq.disableAnimations || (prefs?.reduceMotion ?? false)),
          child: child ?? const SizedBox.shrink(),
        );
        // Até saber se há bloqueio, nada do conteúdo é mostrado.
        if (prefs == null || !lock.ready) return const ColoredBox(color: OrthoColors.background);
        // Bloqueado: o app continua vivo por baixo (cronômetros e lembretes
        // seguem), mas fora da tela, da acessibilidade e sem receber toques.
        return Stack(children: [
          Offstage(offstage: lock.locked, child: TickerMode(enabled: !lock.locked, child: content)),
          if (lock.locked) Positioned.fill(child: AppLockOverlay(navigatorKey: _lockNav)),
        ]);
      },
    );
  }
}
