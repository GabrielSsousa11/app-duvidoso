import 'dart:async';

import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:material_ui/material_ui.dart' show Icons, IconData;

import '../../../core/security/auth_guard.dart';

/// Situação da biometria *forte* (Android classe 3 / Face ID / Touch ID).
enum BioStatus { ok, noneEnrolled, noHardware, unavailable, lockedOut, updateRequired }

BioStatus _status(String? s) => switch (s) {
  'ok' => BioStatus.ok,
  'none_enrolled' => BioStatus.noneEnrolled,
  'no_hardware' || 'unsupported' => BioStatus.noHardware,
  'locked_out' => BioStatus.lockedOut,
  'update_required' => BioStatus.updateRequired,
  _ => BioStatus.unavailable,
};

enum BiometricModality { fingerprint, face, iris, faceId, touchId, opticId }

/// O que o sistema operacional informa sobre a segurança do aparelho.
class DeviceSecurityInfo {
  const DeviceSecurityInfo({
    required this.os,
    required this.strong,
    this.weakAvailable = false,
    this.deviceCredential = false,
    this.modalities = const {},
    this.sdk,
  });

  final String os; // android | ios | other
  final BioStatus strong;

  /// Android: há biometria cadastrada, porém só de classe fraca (ex.: alguns
  /// desbloqueios faciais por câmera). Não é aceita para proteger os dados.
  final bool weakAvailable;
  final bool deviceCredential;
  final Set<BiometricModality> modalities;
  final int? sdk;

  bool get biometricUsable => strong == BioStatus.ok;
  bool get hasBiometricHardware => strong != BioStatus.noHardware || weakAvailable || modalities.isNotEmpty;
  bool get weakOnly => !biometricUsable && weakAvailable;

  /// Nome exibido: "Face ID", "Touch ID", "Impressão digital",
  /// "Reconhecimento facial" ou o genérico "Biometria do aparelho" quando o
  /// Android não permite saber/escolher a modalidade.
  String get biometricLabel {
    if (modalities.contains(BiometricModality.faceId)) return 'Face ID';
    if (modalities.contains(BiometricModality.touchId)) return 'Touch ID';
    if (modalities.contains(BiometricModality.opticId)) return 'Optic ID';
    final android = modalities.where(
      (m) => m == BiometricModality.fingerprint || m == BiometricModality.face || m == BiometricModality.iris,
    );
    if (android.length == 1) {
      return switch (android.first) {
        BiometricModality.fingerprint => 'Impressão digital',
        BiometricModality.face => 'Reconhecimento facial',
        _ => 'Reconhecimento de íris',
      };
    }
    return 'Biometria do aparelho';
  }

  IconData get biometricIcon {
    if (modalities.contains(BiometricModality.faceId) ||
        (modalities.contains(BiometricModality.face) && !modalities.contains(BiometricModality.fingerprint))) {
      return Icons.face_rounded;
    }
    if (modalities.contains(BiometricModality.iris) || modalities.contains(BiometricModality.opticId)) {
      return Icons.remove_red_eye_outlined;
    }
    return Icons.fingerprint;
  }

  /// Explicação quando a biometria não pode ser usada (null = disponível).
  String? get biometricUnavailableReason {
    if (biometricUsable) return null;
    if (weakOnly) {
      return 'A biometria cadastrada é classificada pelo Android como de segurança básica '
          '(comum em reconhecimento facial por câmera). Para proteger dados de saúde, use PIN, '
          'senha ou a credencial do aparelho.';
    }
    return switch (strong) {
      BioStatus.noneEnrolled => 'Nenhuma biometria cadastrada. Cadastre nas configurações do aparelho.',
      BioStatus.noHardware => 'Este aparelho não possui biometria compatível.',
      BioStatus.lockedOut => 'Biometria bloqueada pelo sistema após várias tentativas. Desbloqueie o aparelho e tente de novo.',
      BioStatus.updateRequired => 'O sistema exige uma atualização de segurança para usar a biometria.',
      _ => 'Biometria indisponível no momento.',
    };
  }

  static DeviceSecurityInfo fromMap(Map<Object?, Object?> m) {
    final os = m['platform'] as String? ?? 'other';
    if (os == 'ios') {
      final b = m['biometry'] as String?;
      return DeviceSecurityInfo(
        os: os,
        strong: b == 'none' ? BioStatus.noHardware : _status(m['status'] as String?),
        deviceCredential: m['device'] == true,
        modalities: {
          if (b == 'faceID') BiometricModality.faceId,
          if (b == 'touchID') BiometricModality.touchId,
          if (b == 'opticID') BiometricModality.opticId,
        },
      );
    }
    final weak = _status(m['weak'] as String?);
    return DeviceSecurityInfo(
      os: os,
      sdk: m['sdk'] as int?,
      strong: _status(m['strong'] as String?),
      weakAvailable: weak == BioStatus.ok,
      deviceCredential: m['device'] == true,
      modalities: {
        if (m['fingerprint'] == true) BiometricModality.fingerprint,
        if (m['face'] == true) BiometricModality.face,
        if (m['iris'] == true) BiometricModality.iris,
      },
    );
  }
}

enum PlatformAuthMode {
  /// Somente biometria forte (Android: BIOMETRIC_STRONG + chave do Keystore).
  biometric,

  /// Biometria forte ou PIN/padrão/senha do aparelho.
  biometricOrDevice,

  /// Somente a credencial do aparelho (Android 11+; antes disso o sistema
  /// pode oferecer também a biometria cadastrada).
  device,
}

enum PlatformAuthResult {
  success,
  canceled,
  fallback,
  failed,
  lockedOut,
  lockedOutPermanent,
  keyInvalidated,
  noKey,
  notEnrolled,
  noCredential,
  unavailable,
  inProgress,
  error;

  static PlatformAuthResult parse(String? s) => switch (s) {
    'success' => success,
    'canceled' => canceled,
    'fallback' => fallback,
    'failed' => failed,
    'locked_out' => lockedOut,
    'locked_out_permanent' => lockedOutPermanent,
    'key_invalidated' => keyInvalidated,
    'no_key' => noKey,
    'not_enrolled' => notEnrolled,
    'no_credential' => noCredential,
    'unavailable' => unavailable,
    'in_progress' => inProgress,
    _ => error,
  };
}

class PlatformAuthResponse {
  const PlatformAuthResponse(this.result, {this.domainState});
  final PlatformAuthResult result;

  /// iOS: `evaluatedPolicyDomainState` (muda quando as biometrias mudam).
  final String? domainState;
}

/// Ponte com os mecanismos oficiais do sistema. Nenhum dado biométrico
/// trafega: o sistema apenas informa se a pessoa foi confirmada.
abstract interface class PlatformSecurity {
  Future<DeviceSecurityInfo> capabilities();
  Future<PlatformAuthResponse> authenticate({
    required PlatformAuthMode mode,
    required String title,
    required String subtitle,
    String? fallbackLabel,
  });

  /// Android: cria a chave AES do Keystore vinculada à biometria (invalidada
  /// se uma nova biometria for cadastrada).
  Future<bool> enrollBiometric();
  Future<void> removeBiometric();

  /// Android: FLAG_SECURE (oculta em "recentes" e bloqueia capturas).
  Future<void> setSecureScreen(bool secure);

  /// iOS: camada de privacidade no seletor de apps.
  Future<void> setPrivacyCover(bool enabled);

  /// iOS: gravação/espelhamento de tela em andamento.
  Stream<bool> get captureChanges;
}

class MethodChannelPlatformSecurity implements PlatformSecurity {
  MethodChannelPlatformSecurity({MethodChannel? channel, LocalAuthentication? localAuth})
    : _channel = channel ?? const MethodChannel('com.ortholife.app/security'),
      _local = localAuth ?? LocalAuthentication() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'captureChanged') _capture.add(call.arguments == true);
    });
  }
  final MethodChannel _channel;
  final LocalAuthentication _local;
  final _capture = StreamController<bool>.broadcast();
  bool _nativeMissing = false;

  @override
  Stream<bool> get captureChanges => _capture.stream;

  Future<T?> _call<T>(String method, [Map<String, Object?>? args]) async {
    if (_nativeMissing) return null;
    try {
      return await _channel.invokeMethod<T>(method, args);
    } on MissingPluginException {
      _nativeMissing = true;
      return null;
    }
  }

  @override
  Future<DeviceSecurityInfo> capabilities() async {
    try {
      final m = await _call<Map<Object?, Object?>>('capabilities');
      if (m != null) return DeviceSecurityInfo.fromMap(m);
    } on PlatformException {
      // cai no caminho genérico abaixo
    }
    // Plataforma sem o canal nativo: usa o local_auth (sem classe/vinculação).
    try {
      final supported = await _local.isDeviceSupported();
      final types = supported ? await _local.getAvailableBiometrics() : const <BiometricType>[];
      return DeviceSecurityInfo(
        os: 'other',
        strong: types.contains(BiometricType.strong) || types.contains(BiometricType.face) || types.contains(BiometricType.fingerprint)
            ? BioStatus.ok
            : (supported ? BioStatus.noneEnrolled : BioStatus.noHardware),
        weakAvailable: types.contains(BiometricType.weak),
        deviceCredential: supported,
        modalities: {
          if (types.contains(BiometricType.fingerprint)) BiometricModality.fingerprint,
          if (types.contains(BiometricType.face)) BiometricModality.face,
          if (types.contains(BiometricType.iris)) BiometricModality.iris,
        },
      );
    } on Object {
      return const DeviceSecurityInfo(os: 'other', strong: BioStatus.noHardware);
    }
  }

  @override
  Future<PlatformAuthResponse> authenticate({
    required PlatformAuthMode mode,
    required String title,
    required String subtitle,
    String? fallbackLabel,
  }) async {
    return AuthGuard.run(() async {
      try {
        final m = await _call<Map<Object?, Object?>>('authenticate', {
          'mode': mode.name,
          'title': title,
          'subtitle': subtitle,
          'negative': fallbackLabel ?? 'Cancelar',
        });
        if (m != null) {
          return PlatformAuthResponse(PlatformAuthResult.parse(m['result'] as String?), domainState: m['domainState'] as String?);
        }
      } on PlatformException {
        return const PlatformAuthResponse(PlatformAuthResult.error);
      }
      try {
        final ok = await _local.authenticate(
          localizedReason: subtitle,
          biometricOnly: mode == PlatformAuthMode.biometric,
          sensitiveTransaction: false,
          persistAcrossBackgrounding: true,
        );
        return PlatformAuthResponse(ok ? PlatformAuthResult.success : PlatformAuthResult.failed);
      } on LocalAuthException catch (e) {
        return PlatformAuthResponse(switch (e.code) {
          LocalAuthExceptionCode.userCanceled ||
          LocalAuthExceptionCode.systemCanceled ||
          LocalAuthExceptionCode.timeout => PlatformAuthResult.canceled,
          LocalAuthExceptionCode.temporaryLockout => PlatformAuthResult.lockedOut,
          LocalAuthExceptionCode.biometricLockout => PlatformAuthResult.lockedOutPermanent,
          LocalAuthExceptionCode.noCredentialsSet => PlatformAuthResult.noCredential,
          LocalAuthExceptionCode.noBiometricsEnrolled => PlatformAuthResult.notEnrolled,
          LocalAuthExceptionCode.authInProgress => PlatformAuthResult.inProgress,
          _ => PlatformAuthResult.unavailable,
        });
      } on Object {
        return const PlatformAuthResponse(PlatformAuthResult.unavailable);
      }
    });
  }

  @override
  Future<bool> enrollBiometric() async {
    try {
      return await _call<bool>('enrollBiometric') ?? true;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<void> removeBiometric() async {
    try {
      await _call<bool>('removeBiometric');
    } on PlatformException {
      // ignorado: a chave pode já não existir
    }
  }

  @override
  Future<void> setSecureScreen(bool secure) async {
    try {
      await _call<void>('setSecure', {'secure': secure});
    } on PlatformException {
      // sem suporte
    }
  }

  @override
  Future<void> setPrivacyCover(bool enabled) async {
    try {
      await _call<void>('setPrivacyCover', {'enabled': enabled});
    } on PlatformException {
      // sem suporte
    }
  }
}
