/// Modelos do bloqueio do app. Nada aqui guarda segredo: PIN, senha e código
/// de recuperação existem apenas como verificadores Argon2id no cofre seguro.
library;

/// Fator de conhecimento (ou credencial do sistema) que protege o app.
enum SecretKind {
  pin('PIN de segurança'),
  password('Senha personalizada'),
  device('Credencial do aparelho');

  const SecretKind(this.label);
  final String label;

  static SecretKind? byName(String? n) => values.where((v) => v.name == n).firstOrNull;
}

/// Forma como o desbloqueio foi feito (para histórico, nunca o valor).
enum AuthMethodUsed { biometric, pin, password, device, recoveryCode }

enum SecurityEventType {
  lockEnabled('Bloqueio ativado'),
  lockDisabled('Bloqueio desativado'),
  methodChanged('Método alterado'),
  authSuccess('Autenticação bem-sucedida'),
  authFailure('Tentativa incorreta'),
  temporaryLockout('Bloqueio temporário'),
  recovery('Recuperação de acesso'),
  biometricInvalidated('Biometria do aparelho alterada');

  const SecurityEventType(this.label);
  final String label;

  static SecurityEventType byName(String n) => values.firstWhere((v) => v.name == n, orElse: () => authFailure);
}

/// Opções de bloqueio automático, em segundos.
const autoLockOptions = <int, String>{
  0: 'Imediatamente',
  30: 'Após 30 segundos',
  60: 'Após 1 minuto',
  120: 'Após 2 minutos',
  300: 'Após 5 minutos',
  600: 'Após 10 minutos',
  900: 'Após 15 minutos',
  1800: 'Após 30 minutos',
};

/// Preferências de segurança (tabela `security_preferences`).
class SecurityPrefs {
  const SecurityPrefs({
    this.appLockEnabled = false,
    this.secret,
    this.biometricEnabled = false,
    this.autoLockSeconds = 0,
    this.protectRecentApps = true,
    this.protectSensitiveScreens = true,
    this.hideNotificationContent = true,
    this.allowDeviceRecovery = false,
  });

  final bool appLockEnabled;
  final SecretKind? secret;
  final bool biometricEnabled;
  final int autoLockSeconds;
  final bool protectRecentApps;
  final bool protectSensitiveScreens;
  final bool hideNotificationContent;
  final bool allowDeviceRecovery;

  /// Valor da coluna `authentication_method`.
  String get authenticationMethod => biometricEnabled ? 'biometric' : (secret?.name ?? 'none');

  /// Valor da coluna `fallback_method`: o fator alternativo à biometria.
  String? get fallbackMethod => biometricEnabled ? secret?.name : null;

  /// Bloqueio só é efetivo com um método configurado.
  bool get effective => appLockEnabled && secret != null;

  SecurityPrefs copyWith({
    bool? appLockEnabled,
    SecretKind? secret,
    bool clearSecret = false,
    bool? biometricEnabled,
    int? autoLockSeconds,
    bool? protectRecentApps,
    bool? protectSensitiveScreens,
    bool? hideNotificationContent,
    bool? allowDeviceRecovery,
  }) => SecurityPrefs(
    appLockEnabled: appLockEnabled ?? this.appLockEnabled,
    secret: clearSecret ? null : (secret ?? this.secret),
    biometricEnabled: biometricEnabled ?? this.biometricEnabled,
    autoLockSeconds: autoLockSeconds ?? this.autoLockSeconds,
    protectRecentApps: protectRecentApps ?? this.protectRecentApps,
    protectSensitiveScreens: protectSensitiveScreens ?? this.protectSensitiveScreens,
    hideNotificationContent: hideNotificationContent ?? this.hideNotificationContent,
    allowDeviceRecovery: allowDeviceRecovery ?? this.allowDeviceRecovery,
  );
}
