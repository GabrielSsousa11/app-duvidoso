// ignore: deprecated_member_use
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations, GlobalCupertinoLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:local_auth/local_auth.dart';
import 'package:material_ui/material_ui.dart';

import '../core/localization/generated/app_localizations.dart';
import '../core/security/auth_guard.dart';
import '../core/theme/app_theme.dart';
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
  bool _locked = false;
  bool _lockEvaluated = false;
  DateTime? _backgroundAt;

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

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final prefs = ref.read(appSettingsProvider).value;
    if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden) {
      if (!AuthGuard.active) _backgroundAt ??= DateTime.now();
    } else if (state == AppLifecycleState.resumed) {
      final away = _backgroundAt == null ? Duration.zero : DateTime.now().difference(_backgroundAt!);
      final fromAuthPrompt = AuthGuard.active;
      _backgroundAt = null;
      if (!fromAuthPrompt && prefs != null && prefs.biometricLock && away.inMinutes >= prefs.autoLockMinutes) {
        setState(() => _locked = true);
      }
      ref.invalidate(todaySnapshotProvider);
      try {
        ref.read(reminderSyncProvider).onResume();
        ref.read(routineEngineProvider).catchUp();
      } catch (_) {}
    }
  }

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(appSettingsProvider).value;
    if (prefs != null && !_lockEvaluated) {
      _lockEvaluated = true;
      _locked = prefs.biometricLock;
    }
    final seed = prefs?.seed ?? ThemeSeed.emerald;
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
        // ignore: deprecated_member_use
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: _router,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        final content = MediaQuery(
          data: mq.copyWith(disableAnimations: mq.disableAnimations || (prefs?.reduceMotion ?? false)),
          child: child ?? const SizedBox.shrink(),
        );
        if (prefs == null) return const ColoredBox(color: OrthoColors.background);
        return Stack(children: [
          content,
          if (_locked) Positioned.fill(child: LockScreen(onUnlocked: () => setState(() => _locked = false))),
        ]);
      },
    );
  }
}

/// Tela de bloqueio (biometria ou credencial do aparelho).
class LockScreen extends StatefulWidget {
  const LockScreen({super.key, required this.onUnlocked});
  final VoidCallback onUnlocked;
  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  final _auth = LocalAuthentication();
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _unlock());
  }

  Future<void> _unlock() async {
    final l = AppLocalizations.of(context);
    try {
      final ok = await AuthGuard.run(() => _auth.authenticate(localizedReason: l.unlockReason));
      if (ok) {
        widget.onUnlocked();
      } else if (mounted) {
        setState(() => _error = 'Não foi possível confirmar. Tente novamente.');
      }
    } catch (_) {
      if (mounted) setState(() => _error = 'Biometria indisponível. Use o bloqueio de tela do aparelho.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context);
    return Material(
      color: t.colorScheme.surface,
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.lock_rounded, size: 64, color: t.colorScheme.primary),
              const SizedBox(height: 16),
              Text(l.unlockTitle, style: t.textTheme.titleLarge, textAlign: TextAlign.center),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(_error!, textAlign: TextAlign.center, style: TextStyle(color: t.colorScheme.error)),
              ],
              const SizedBox(height: 24),
              FilledButton.icon(onPressed: _unlock, icon: const Icon(Icons.fingerprint), label: Text(l.unlockAction)),
            ]),
          ),
        ),
      ),
    );
  }
}
