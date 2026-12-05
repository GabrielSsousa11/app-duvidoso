import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:local_auth/local_auth.dart';

import 'auth_guard.dart';

/// Resultado de uma tentativa de autenticação local.
class AuthOutcome {
  const AuthOutcome._(this.success, this.message);
  const AuthOutcome.success() : this._(true, null);
  const AuthOutcome.canceled() : this._(false, null);
  const AuthOutcome.failed(String message) : this._(false, message);

  final bool success;

  /// Mensagem para o usuário; `null` quando ele mesmo cancelou.
  final String? message;
}

/// Métodos que o sistema oferece para autenticar no app.
class AuthMethods {
  const AuthMethods(
      {required this.deviceSupported, this.fingerprint = false, this.face = false, this.iris = false, this.generic = false});
  final bool deviceSupported;
  final bool fingerprint;
  final bool face;
  final bool iris;

  /// Android só informa a classe ("forte"/"fraca"), não se é digital ou rosto.
  final bool generic;

  bool get anyBiometric => fingerprint || face || iris || generic;

  String get description {
    final parts = [if (fingerprint) 'digital', if (face) 'reconhecimento facial', if (iris) 'íris'];
    if (parts.isNotEmpty) return '${parts.join(', ')} ou PIN do aparelho';
    if (generic) return 'biometria cadastrada no aparelho (digital ou rosto) ou PIN';
    return 'PIN, padrão ou senha do aparelho';
  }
}

/// Autenticação local usando somente APIs do sistema (BiometricPrompt no
/// Android, Face ID / Touch ID no iOS). Nenhum dado biométrico passa pelo app:
/// o sistema apenas informa se a pessoa foi confirmada.
class AppAuthenticator {
  AppAuthenticator([LocalAuthentication? auth]) : _auth = auth ?? LocalAuthentication();
  final LocalAuthentication _auth;

  Future<AuthMethods> methods() async {
    try {
      final supported = await _auth.isDeviceSupported();
      final types = supported ? await _auth.getAvailableBiometrics() : const <BiometricType>[];
      return AuthMethods(
        deviceSupported: supported,
        fingerprint: types.contains(BiometricType.fingerprint),
        face: types.contains(BiometricType.face),
        iris: types.contains(BiometricType.iris),
        generic: types.contains(BiometricType.strong) || types.contains(BiometricType.weak),
      );
    } on Object {
      return const AuthMethods(deviceSupported: false);
    }
  }

  Future<AuthOutcome> authenticate(String reason) async {
    // O BiometricPrompt é cancelado pelo sistema se aberto enquanto o app
    // ainda está voltando do segundo plano; espera o app estar em primeiro plano.
    await _waitUntilResumed();
    try {
      final ok = await AuthGuard.run(() => _auth.authenticate(
            localizedReason: reason,
            // Permite PIN/padrão/senha como alternativa à biometria.
            biometricOnly: false,
            // Sem botão "Confirmar" extra após reconhecimento facial.
            sensitiveTransaction: false,
            // Se o sistema pausar o app durante o prompt, retoma em vez de falhar.
            persistAcrossBackgrounding: true,
          ));
      return ok ? const AuthOutcome.success() : const AuthOutcome.failed('Não foi possível confirmar. Tente novamente.');
    } on LocalAuthException catch (e) {
      return switch (e.code) {
        LocalAuthExceptionCode.userCanceled ||
        LocalAuthExceptionCode.systemCanceled ||
        LocalAuthExceptionCode.timeout =>
          const AuthOutcome.canceled(),
        LocalAuthExceptionCode.authInProgress => const AuthOutcome.canceled(),
        LocalAuthExceptionCode.noCredentialsSet =>
          const AuthOutcome.failed('Configure um bloqueio de tela (PIN, padrão ou senha) no aparelho.'),
        LocalAuthExceptionCode.temporaryLockout || LocalAuthExceptionCode.biometricLockout =>
          const AuthOutcome.failed('Muitas tentativas. Aguarde um pouco ou use o PIN do aparelho.'),
        _ => const AuthOutcome.failed('Não foi possível usar a biometria agora. Tente novamente.'),
      };
    } on Object {
      return const AuthOutcome.failed('Não foi possível usar a biometria agora. Tente novamente.');
    }
  }

  static Future<void> _waitUntilResumed() async {
    final binding = WidgetsBinding.instance;
    final state = binding.lifecycleState;
    if (state == null || state == AppLifecycleState.resumed) {
      // Pequena folga para a janela recuperar o foco após a transição.
      await Future<void>.delayed(const Duration(milliseconds: 300));
      return;
    }
    final done = Completer<void>();
    final listener = AppLifecycleListener(onResume: () {
      if (!done.isCompleted) done.complete();
    });
    try {
      await done.future.timeout(const Duration(seconds: 30), onTimeout: () {});
    } finally {
      listener.dispose();
    }
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }
}
