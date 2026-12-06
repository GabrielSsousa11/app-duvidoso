import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../core/security/key_manager.dart';
import '../data/attempt_limiter.dart';
import '../data/secure_credential_service.dart';
import '../data/security_preferences_repository.dart';
import '../domain/security_models.dart';
import '../domain/security_policy.dart';
import 'app_lifecycle_security_observer.dart';
import 'biometric_auth_service.dart';
import 'platform_security.dart';

// ---------------- Providers de infraestrutura (substituíveis nos testes) ----------------

final platformSecurityProvider = Provider<PlatformSecurity>((ref) => MethodChannelPlatformSecurity());
final credentialStoreProvider = Provider<SecretStore>((ref) => const PlatformSecretStore.credentials());
final credentialServiceProvider = Provider((ref) => SecureCredentialService(ref.watch(credentialStoreProvider)));
final biometricServiceProvider = Provider(
  (ref) => BiometricAuthService(ref.watch(platformSecurityProvider), ref.watch(credentialStoreProvider)),
);
final securityPrefsRepositoryProvider = Provider(
  (ref) => SecurityPreferencesRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final attemptLimiterProvider = Provider(
  (ref) => AuthenticationAttemptLimiter(ref.watch(credentialStoreProvider), ref.watch(clockProvider)),
);
final recoveryLimiterProvider = Provider(
  (ref) => AuthenticationAttemptLimiter(ref.watch(credentialStoreProvider), ref.watch(clockProvider), scope: 'recovery'),
);

final deviceSecurityProvider = FutureProvider<DeviceSecurityInfo>((ref) => ref.watch(biometricServiceProvider).capabilities());

final securityEventsProvider = StreamProvider((ref) => ref.watch(securityPrefsRepositoryProvider).watchEvents());

/// Liga o ciclo de vida ao bloqueio. Desligado nos testes de widget que não
/// tratam de segurança.
final lockLifecycleEnabledProvider = Provider<bool>((ref) => true);

// ---------------- Estado ----------------

class AppLockState {
  const AppLockState({this.ready = false, this.locked = false, this.prefs = const SecurityPrefs(), this.lastAuthAt, this.captured = false});
  final bool ready;
  final bool locked;
  final SecurityPrefs prefs;
  final DateTime? lastAuthAt;

  /// iOS: tela sendo gravada/espelhada.
  final bool captured;

  AppLockState copyWith({bool? ready, bool? locked, SecurityPrefs? prefs, DateTime? lastAuthAt, bool? captured}) => AppLockState(
    ready: ready ?? this.ready,
    locked: locked ?? this.locked,
    prefs: prefs ?? this.prefs,
    lastAuthAt: lastAuthAt ?? this.lastAuthAt,
    captured: captured ?? this.captured,
  );
}

enum SecretResultKind { success, wrong, locked }

class SecretAttemptResult {
  const SecretAttemptResult(this.kind, {this.status});
  final SecretResultKind kind;
  final AttemptStatus? status;
  bool get success => kind == SecretResultKind.success;
}

/// Nível de proteção de uma ação.
enum Sensitivity {
  /// Visualizar fotos/relatórios: dispensa nova confirmação logo após uma
  /// autenticação (janela curta).
  view,

  /// Exportar, compartilhar, excluir: sempre pede, se "proteger áreas
  /// sensíveis" estiver ativo.
  critical,

  /// Alterar a própria segurança: sempre pede (com bloqueio ativo).
  security,
}

/// Serviço central do bloqueio do app (AppLockService).
class AppLockController extends Notifier<AppLockState> {
  AppLifecycleSecurityObserver? _observer;
  StreamSubscription<SecurityPrefs>? _prefsSub;
  StreamSubscription<bool>? _captureSub;
  int _sensitiveVisible = 0;

  SecurityPreferencesRepository get _repo => ref.read(securityPrefsRepositoryProvider);
  SecureCredentialService get _cred => ref.read(credentialServiceProvider);
  BiometricAuthService get _bio => ref.read(biometricServiceProvider);
  AuthenticationAttemptLimiter get _limiter => ref.read(attemptLimiterProvider);
  DateTime _now() => ref.read(clockProvider)();

  @override
  AppLockState build() {
    ref.onDispose(() {
      _observer?.detach();
      _prefsSub?.cancel();
      _captureSub?.cancel();
    });
    if (ref.watch(lockLifecycleEnabledProvider)) {
      _observer = AppLifecycleSecurityObserver(onBackground: _onBackground, onForeground: _onForeground)..attach();
    }
    _captureSub = ref.read(platformSecurityProvider).captureChanges.listen((c) => state = state.copyWith(captured: c));
    Future.microtask(_init);
    return const AppLockState();
  }

  Future<void> _init() async {
    final prefs = await _repo.ensure();
    // Abertura do app (inclusive após reinício do aparelho): sempre bloqueia.
    state = state.copyWith(ready: true, locked: prefs.effective, prefs: prefs);
    await _applyScreenProtection();
    _prefsSub = _repo.watch().listen((p) {
      state = state.copyWith(prefs: p, locked: p.effective ? state.locked : false);
      _applyScreenProtection();
    });
  }

  // ---------------- Ciclo de vida ----------------

  void _onBackground() {
    if (state.prefs.effective && state.prefs.autoLockSeconds == 0) state = state.copyWith(locked: true);
  }

  void _onForeground(Duration away) {
    final p = state.prefs;
    if (shouldAutoLock(enabled: p.effective, autoLockSeconds: p.autoLockSeconds, away: away)) {
      state = state.copyWith(locked: true);
    }
  }

  /// Exposto para testes do fluxo de bloqueio automático.
  void debugLifecycle({bool background = false, Duration? foregroundAfter}) {
    if (background) _onBackground();
    if (foregroundAfter != null) _onForeground(foregroundAfter);
  }

  // ---------------- Bloquear / desbloquear ----------------

  void lockNow() {
    if (state.prefs.effective) state = state.copyWith(locked: true);
  }

  Future<void> _authenticated(AuthMethodUsed m, {bool log = true}) async {
    state = state.copyWith(locked: false, lastAuthAt: _now());
    if (log) await _repo.logEvent(SecurityEventType.authSuccess, method: m);
  }

  Future<AttemptStatus> attemptStatus() => _limiter.status();

  /// Confere PIN/senha respeitando o limite de tentativas persistente.
  Future<SecretAttemptResult> verifySecret(String input, {bool unlock = true}) async {
    final st = await _limiter.status();
    if (st.locked) return SecretAttemptResult(SecretResultKind.locked, status: st);
    final kind = state.prefs.secret == SecretKind.password ? AuthMethodUsed.password : AuthMethodUsed.pin;
    if (await _cred.verifySecret(input)) {
      await _limiter.reset();
      if (unlock) {
        await _authenticated(kind);
      } else {
        state = state.copyWith(lastAuthAt: _now());
        await _repo.logEvent(SecurityEventType.authSuccess, method: kind);
      }
      return const SecretAttemptResult(SecretResultKind.success);
    }
    final next = await _limiter.recordFailure();
    await _repo.logEvent(SecurityEventType.authFailure, method: kind, success: false);
    if (next.locked) await _repo.logEvent(SecurityEventType.temporaryLockout, method: kind, success: false);
    return SecretAttemptResult(next.locked ? SecretResultKind.locked : SecretResultKind.wrong, status: next);
  }

  /// Biometria (com detecção de troca de biometrias cadastradas).
  Future<BioOutcome> biometric({required String reason, bool unlock = true}) async {
    final fallback = switch (state.prefs.secret) {
      SecretKind.pin => 'Usar PIN',
      SecretKind.password => 'Usar senha',
      _ => 'Cancelar',
    };
    final r = await _bio.authenticate(reason: reason, fallbackLabel: fallback);
    if (r.success) {
      if (unlock) {
        await _authenticated(AuthMethodUsed.biometric);
      } else {
        state = state.copyWith(lastAuthAt: _now());
        await _repo.logEvent(SecurityEventType.authSuccess, method: AuthMethodUsed.biometric);
      }
    } else if (r.kind == BioOutcomeKind.invalidated) {
      await _bio.disable();
      await _save(state.prefs.copyWith(biometricEnabled: false));
      await _repo.logEvent(SecurityEventType.biometricInvalidated, method: AuthMethodUsed.biometric, success: false);
    }
    return r;
  }

  /// Credencial do aparelho (método principal "credencial do aparelho" ou
  /// recuperação autorizada).
  Future<PlatformAuthResult> device({required String reason, bool unlock = true}) async {
    final r = await _bio.device(reason: reason, allowBiometric: state.prefs.biometricEnabled);
    if (r == PlatformAuthResult.success) {
      if (unlock) {
        await _authenticated(AuthMethodUsed.device);
      } else {
        state = state.copyWith(lastAuthAt: _now());
        await _repo.logEvent(SecurityEventType.authSuccess, method: AuthMethodUsed.device);
      }
    } else if (r == PlatformAuthResult.failed) {
      await _repo.logEvent(SecurityEventType.authFailure, method: AuthMethodUsed.device, success: false);
    }
    return r;
  }

  /// Se a confirmação de identidade pode ser dispensada para esta ação.
  bool canSkipConfirmation(Sensitivity s) {
    final p = state.prefs;
    if (!p.effective) return true;
    if (s == Sensitivity.security) return false;
    if (state.locked) return false;
    final last = state.lastAuthAt;
    final now = _now();
    if (s == Sensitivity.view) {
      if (!p.protectSensitiveScreens) return true;
      // Sessão sensível: enquanto há área sensível aberta, ou até
      // [sensitiveViewGrace] depois da última, não pede de novo.
      if (_authorizedVisible > 0 && _sensitiveSessionValid) return true;
      final touch = _sensitiveTouchedAt;
      if (_sensitiveSessionValid && touch != null && now.difference(touch) < sensitiveViewGrace) return true;
      return last != null && now.difference(last) < sensitiveViewGrace;
    }
    if (!p.protectSensitiveScreens) return true;
    return last != null && now.difference(last) < criticalActionGrace;
  }

  DateTime? _sensitiveTouchedAt;

  /// A sessão sensível só vale depois de uma autenticação feita após o último
  /// bloqueio.
  bool get _sensitiveSessionValid => !state.locked && state.lastAuthAt != null;

  int _authorizedVisible = 0;

  /// Uma área sensível foi liberada (após autenticação ou dentro da janela).
  void sensitiveAccessGranted() {
    _authorizedVisible++;
    _sensitiveTouchedAt = _now();
  }

  /// A área sensível liberada foi fechada: a janela conta a partir daqui.
  void sensitiveAccessEnded() {
    if (_authorizedVisible > 0) _authorizedVisible--;
    _sensitiveTouchedAt = _now();
  }

  // ---------------- Recuperação ----------------

  /// Confere o código de recuperação (limite de tentativas próprio, para que
  /// o bloqueio do PIN não impeça a recuperação). Não desbloqueia: a pessoa
  /// precisa definir um novo PIN/senha em seguida.
  Future<SecretAttemptResult> verifyRecoveryCode(String code) async {
    final limiter = ref.read(recoveryLimiterProvider);
    final st = await limiter.status();
    if (st.locked) return SecretAttemptResult(SecretResultKind.locked, status: st);
    if (await _cred.verifyRecoveryCode(code)) {
      await limiter.reset();
      await _limiter.reset();
      await _repo.logEvent(SecurityEventType.recovery, method: AuthMethodUsed.recoveryCode);
      return const SecretAttemptResult(SecretResultKind.success);
    }
    final next = await limiter.recordFailure();
    await _repo.logEvent(SecurityEventType.authFailure, method: AuthMethodUsed.recoveryCode, success: false);
    return SecretAttemptResult(next.locked ? SecretResultKind.locked : SecretResultKind.wrong, status: next);
  }

  /// Recuperação pela credencial do aparelho, se o usuário autorizou.
  Future<bool> recoverWithDevice() async {
    if (!state.prefs.allowDeviceRecovery) return false;
    final r = await _bio.device(reason: 'Confirme com o bloqueio de tela do aparelho para redefinir o acesso');
    if (r != PlatformAuthResult.success) return false;
    await _limiter.reset();
    await _repo.logEvent(SecurityEventType.recovery, method: AuthMethodUsed.device);
    return true;
  }

  /// Conclui a recuperação: novo PIN/senha (ou credencial do aparelho).
  Future<String?> completeRecovery(SecretKind kind, String? secret) async {
    final code = await setMethod(kind, secret, rotateRecovery: true);
    await _authenticated(AuthMethodUsed.recoveryCode, log: false);
    return code;
  }

  // ---------------- Configuração (chamar só após confirmar identidade) ----------------

  Future<void> _save(SecurityPrefs p) async {
    await _repo.save(p);
    state = state.copyWith(prefs: p);
    await _applyScreenProtection();
  }

  /// Define o método (PIN/senha/credencial do aparelho) e ativa o bloqueio.
  /// Retorna um novo código de recuperação quando um é criado (mostrar uma vez).
  Future<String?> setMethod(SecretKind kind, String? secret, {bool rotateRecovery = false}) async {
    final wasEnabled = state.prefs.effective;
    if (kind == SecretKind.device) {
      await _cred.clearSecret();
    } else {
      await _cred.setSecret(kind, secret!);
    }
    await _limiter.reset();
    String? code;
    if (kind != SecretKind.device && (rotateRecovery || !await _cred.hasRecoveryCode())) {
      code = await _cred.createRecoveryCode();
    }
    await _save(state.prefs.copyWith(appLockEnabled: true, secret: kind));
    await _repo.logEvent(wasEnabled ? SecurityEventType.methodChanged : SecurityEventType.lockEnabled);
    state = state.copyWith(lastAuthAt: _now());
    return code;
  }

  Future<String> regenerateRecoveryCode() async {
    final code = await _cred.createRecoveryCode();
    await _repo.logEvent(SecurityEventType.methodChanged);
    return code;
  }

  Future<BioOutcome> setBiometric(bool enable) async {
    if (!enable) {
      await _bio.disable();
      await _save(state.prefs.copyWith(biometricEnabled: false));
      await _repo.logEvent(SecurityEventType.methodChanged);
      return const BioOutcome(BioOutcomeKind.success);
    }
    final r = await _bio.enroll(reason: 'Confirme para ativar o desbloqueio por biometria');
    if (r.success) {
      await _save(state.prefs.copyWith(biometricEnabled: true));
      await _repo.logEvent(SecurityEventType.methodChanged, method: AuthMethodUsed.biometric);
    }
    return r;
  }

  /// Desativa o bloqueio e descarta verificadores (nenhum dado clínico é tocado).
  Future<void> disableLock() async {
    await _cred.clearAll();
    await _limiter.reset();
    await ref.read(recoveryLimiterProvider).reset();
    await _bio.disable();
    await _save(state.prefs.copyWith(appLockEnabled: false, clearSecret: true, biometricEnabled: false, allowDeviceRecovery: false));
    await _repo.logEvent(SecurityEventType.lockDisabled);
    state = state.copyWith(locked: false);
  }

  Future<void> updatePrefs(SecurityPrefs Function(SecurityPrefs p) change) => _save(change(state.prefs));

  // ---------------- Proteção de tela ----------------

  /// Telas sensíveis visíveis (fotos, relatórios...) ligam o FLAG_SECURE mesmo
  /// com a proteção global desligada.
  void sensitiveScreenShown() {
    _sensitiveVisible++;
    _applyScreenProtection();
  }

  void sensitiveScreenHidden() {
    if (_sensitiveVisible > 0) _sensitiveVisible--;
    _applyScreenProtection();
  }

  Future<void> _applyScreenProtection() async {
    final p = state.prefs;
    final platform = ref.read(platformSecurityProvider);
    final secure = p.protectRecentApps || (p.protectSensitiveScreens && _sensitiveVisible > 0);
    await platform.setSecureScreen(secure);
    await platform.setPrivacyCover(p.protectRecentApps || p.effective);
  }
}

final appLockProvider = NotifierProvider<AppLockController, AppLockState>(AppLockController.new);
