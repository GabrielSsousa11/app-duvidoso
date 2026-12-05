import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../../core/security/key_manager.dart';
import 'platform_security.dart';

enum BioOutcomeKind { success, canceled, fallback, invalidated, lockedOut, unavailable }

class BioOutcome {
  const BioOutcome(this.kind, [this.message]);
  final BioOutcomeKind kind;
  final String? message;
  bool get success => kind == BioOutcomeKind.success;
}

/// Espera o app estar em primeiro plano antes de abrir um prompt do sistema:
/// aberto durante a transição, o BiometricPrompt é cancelado pelo Android.
Future<void> waitUntilResumed({Duration settle = const Duration(milliseconds: 300)}) async {
  final binding = WidgetsBinding.instance;
  final state = binding.lifecycleState;
  if (state != null && state != AppLifecycleState.resumed) {
    final done = Completer<void>();
    final listener = AppLifecycleListener(
      onResume: () {
        if (!done.isCompleted) done.complete();
      },
    );
    try {
      await done.future.timeout(const Duration(seconds: 30), onTimeout: () {});
    } finally {
      listener.dispose();
    }
  }
  if (settle > Duration.zero) await Future<void>.delayed(settle);
}

/// Biometria pelos mecanismos oficiais (BiometricPrompt / LocalAuthentication).
///
/// Android: exige biometria forte (classe 3) e uma chave AES do Keystore
/// vinculada a ela, invalidada pelo sistema quando uma nova biometria é
/// cadastrada. iOS: compara `evaluatedPolicyDomainState` para detectar a
/// mesma situação. Em ambos os casos a biometria é desativada e o PIN/senha
/// passa a ser exigido até a pessoa reativá-la.
class BiometricAuthService {
  BiometricAuthService(this._platform, this._store, {this.settle = const Duration(milliseconds: 300)});
  final PlatformSecurity _platform;
  final SecretStore _store;
  final Duration settle;

  static const domainKey = 'ortholife.sec.bio_domain.v1';

  Future<DeviceSecurityInfo> capabilities() => _platform.capabilities();

  BioOutcome _map(PlatformAuthResult r) => switch (r) {
    PlatformAuthResult.success => const BioOutcome(BioOutcomeKind.success),
    PlatformAuthResult.fallback => const BioOutcome(BioOutcomeKind.fallback),
    PlatformAuthResult.canceled || PlatformAuthResult.inProgress => const BioOutcome(BioOutcomeKind.canceled),
    PlatformAuthResult.keyInvalidated || PlatformAuthResult.noKey => const BioOutcome(
      BioOutcomeKind.invalidated,
      'As biometrias do aparelho foram alteradas. Por segurança, use seu método alternativo e reative a biometria.',
    ),
    PlatformAuthResult.lockedOut => const BioOutcome(
      BioOutcomeKind.lockedOut,
      'Muitas tentativas de biometria. Use seu método alternativo.',
    ),
    PlatformAuthResult.lockedOutPermanent => const BioOutcome(
      BioOutcomeKind.lockedOut,
      'Biometria bloqueada pelo sistema. Desbloqueie o aparelho com o PIN dele e use seu método alternativo aqui.',
    ),
    PlatformAuthResult.notEnrolled => const BioOutcome(BioOutcomeKind.unavailable, 'Nenhuma biometria cadastrada no aparelho.'),
    PlatformAuthResult.failed => const BioOutcome(BioOutcomeKind.canceled, 'Não reconhecido. Tente novamente.'),
    _ => const BioOutcome(BioOutcomeKind.unavailable, 'Biometria indisponível no momento.'),
  };

  Future<BioOutcome> authenticate({required String reason, String? fallbackLabel}) async {
    await waitUntilResumed(settle: settle);
    final r = await _platform.authenticate(
      mode: PlatformAuthMode.biometric,
      title: 'ORTHO LIFE',
      subtitle: reason,
      fallbackLabel: fallbackLabel,
    );
    if (r.result == PlatformAuthResult.success) {
      final stored = await _store.read(domainKey);
      if (r.domainState != null && stored != null && stored != r.domainState) {
        return _map(PlatformAuthResult.keyInvalidated);
      }
    }
    return _map(r.result);
  }

  /// Ativa a biometria: cria a chave vinculada e confirma com o prompt oficial.
  Future<BioOutcome> enroll({required String reason}) async {
    if (!await _platform.enrollBiometric()) {
      return const BioOutcome(BioOutcomeKind.unavailable, 'Não foi possível preparar a biometria neste aparelho.');
    }
    await waitUntilResumed(settle: settle);
    final r = await _platform.authenticate(
      mode: PlatformAuthMode.biometric,
      title: 'ORTHO LIFE',
      subtitle: reason,
      fallbackLabel: 'Cancelar',
    );
    if (r.result == PlatformAuthResult.success) {
      if (r.domainState != null) await _store.write(domainKey, r.domainState!);
      return const BioOutcome(BioOutcomeKind.success);
    }
    await disable();
    final m = _map(r.result);
    return m.kind == BioOutcomeKind.fallback ? const BioOutcome(BioOutcomeKind.canceled) : m;
  }

  Future<void> disable() async {
    await _platform.removeBiometric();
    await _store.delete(domainKey);
  }

  /// Credencial do aparelho (PIN/padrão/senha do sistema), opcionalmente
  /// aceitando também a biometria forte no mesmo prompt.
  Future<PlatformAuthResult> device({required String reason, bool allowBiometric = false}) async {
    await waitUntilResumed(settle: settle);
    final r = await _platform.authenticate(
      mode: allowBiometric ? PlatformAuthMode.biometricOrDevice : PlatformAuthMode.device,
      title: 'ORTHO LIFE',
      subtitle: reason,
    );
    return r.result;
  }
}
