import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/localization/generated/app_localizations.dart';
import '../core/security/app_authenticator.dart';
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

/// Tela de bloqueio (biometria — digital ou rosto — ou credencial do aparelho).
class LockScreen extends StatefulWidget {
  const LockScreen({super.key, required this.onUnlocked, this.authenticator});
  final VoidCallback onUnlocked;
  final AppAuthenticator? authenticator;
  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  late final AppAuthenticator _auth = widget.authenticator ?? AppAuthenticator();
  late final AppLifecycleListener _lifecycle;
  AuthMethods? _methods;
  String? _error;
  bool _busy = false;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    // Ao voltar do segundo plano com o app ainda bloqueado, pede de novo —
    // mas não quando o "retorno" é o próprio prompt de biometria fechando.
    _lifecycle = AppLifecycleListener(onResume: () {
      if (!AuthGuard.active) _unlock();
    });
    _auth.methods().then((m) {
      if (mounted) setState(() => _methods = m);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _unlock());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _unlock() async {
    if (_busy || _done || !mounted) return;
    final reason = AppLocalizations.of(context).unlockReason;
    setState(() {
      _busy = true;
      _error = null;
    });
    final r = await _auth.authenticate(reason);
    if (!mounted) return;
    if (r.success) {
      _done = true;
      widget.onUnlocked();
      return;
    }
    setState(() {
      _busy = false;
      _error = r.message;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context);
    final m = _methods;
    final faceOnly = m != null && m.face && !m.fingerprint;
    return Material(
      color: t.colorScheme.surface,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.lock_rounded, size: 64, color: t.colorScheme.primary),
              const SizedBox(height: 16),
              Text(l.unlockTitle, style: t.textTheme.titleLarge, textAlign: TextAlign.center),
              if (m != null) ...[
                const SizedBox(height: 8),
                Text('Use ${m.description}.', textAlign: TextAlign.center, style: t.textTheme.bodyMedium),
              ],
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(_error!, textAlign: TextAlign.center, style: TextStyle(color: t.colorScheme.error)),
              ],
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _busy ? null : _unlock,
                icon: Icon(faceOnly ? Icons.face_rounded : Icons.fingerprint),
                label: Text(l.unlockAction),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
