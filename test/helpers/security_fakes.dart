import 'dart:async';

import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:ortho_life/core/security/key_manager.dart';
import 'package:ortho_life/features/security/data/secure_credential_service.dart';
import 'package:ortho_life/features/security/services/app_lock_service.dart';
import 'package:ortho_life/features/security/services/biometric_auth_service.dart';
import 'package:ortho_life/features/security/services/platform_security.dart';

/// Sistema operacional simulado: capacidades e respostas de prompt configuráveis.
class FakePlatformSecurity implements PlatformSecurity {
  FakePlatformSecurity({DeviceSecurityInfo? info})
      : info = info ??
            const DeviceSecurityInfo(
              os: 'android',
              sdk: 34,
              strong: BioStatus.ok,
              deviceCredential: true,
              modalities: {BiometricModality.fingerprint},
            );

  DeviceSecurityInfo info;

  /// Próximas respostas do prompt (a última se repete).
  final List<PlatformAuthResponse> responses = [const PlatformAuthResponse(PlatformAuthResult.success)];
  final List<PlatformAuthMode> modes = [];
  bool keyEnrolled = false;
  bool? secure;
  bool? cover;
  final _capture = StreamController<bool>.broadcast();

  void respond(PlatformAuthResult r, {String? domainState}) => responses
    ..clear()
    ..add(PlatformAuthResponse(r, domainState: domainState));

  void emitCapture(bool v) => _capture.add(v);

  @override
  Future<DeviceSecurityInfo> capabilities() async => info;

  @override
  Future<PlatformAuthResponse> authenticate(
      {required PlatformAuthMode mode, required String title, required String subtitle, String? fallbackLabel}) async {
    modes.add(mode);
    if (mode == PlatformAuthMode.biometric && !keyEnrolled && info.os == 'android') {
      return const PlatformAuthResponse(PlatformAuthResult.noKey);
    }
    return responses.length > 1 ? responses.removeAt(0) : responses.first;
  }

  @override
  Future<bool> enrollBiometric() async => keyEnrolled = true;

  @override
  Future<void> removeBiometric() async => keyEnrolled = false;

  @override
  Future<void> setSecureScreen(bool s) async => secure = s;

  @override
  Future<void> setPrivacyCover(bool e) async => cover = e;

  @override
  Stream<bool> get captureChanges => _capture.stream;
}

/// Overrides de segurança para testes: cofre em memória, Argon2id de custo
/// baixo, prompts simulados e ciclo de vida desligado.
List<Override> securityOverrides({FakePlatformSecurity? platform, SecretStore? store, bool lifecycle = false}) => [
      platformSecurityProvider.overrideWithValue(platform ?? FakePlatformSecurity()),
      credentialStoreProvider.overrideWithValue(store ?? InMemorySecretStore()),
      credentialServiceProvider.overrideWith(
          (ref) => SecureCredentialService(ref.watch(credentialStoreProvider), params: const KdfParams.test(), runInIsolate: false)),
      biometricServiceProvider.overrideWith((ref) =>
          BiometricAuthService(ref.watch(platformSecurityProvider), ref.watch(credentialStoreProvider), settle: Duration.zero)),
      lockLifecycleEnabledProvider.overrideWithValue(lifecycle),
    ];
