import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/notifications/reminder_planner.dart';
import 'package:ortho_life/features/security/domain/security_models.dart';
import 'package:ortho_life/features/security/domain/security_policy.dart';
import 'package:ortho_life/features/security/services/platform_security.dart';

void main() {
  group('tentativas excessivas', () {
    test('5 → 30 s, 10 → 5 min, 15+ → 30 min', () {
      expect(lockoutFor(4), isNull);
      expect(lockoutFor(5), const Duration(seconds: 30));
      expect(lockoutFor(6), isNull);
      expect(lockoutFor(10), const Duration(minutes: 5));
      expect(lockoutFor(14), isNull);
      expect(lockoutFor(15), const Duration(minutes: 30));
      expect(lockoutFor(16), const Duration(minutes: 30));
    });
  });

  group('PIN', () {
    test('recusa previsíveis', () {
      for (final p in ['0000', '1234', '123456', '4321', '654321', '111111', '1212', '121212', '123123', '2580', '1990', '2024', '250399']) {
        expect(pinWeakness(p), isNotNull, reason: p);
      }
    });
    test('aceita PINs razoáveis', () {
      for (final p in ['4823', '739104', '582936', '9146']) {
        expect(pinWeakness(p), isNull, reason: p);
      }
    });
    test('só 4 ou 6 dígitos numéricos', () {
      expect(pinWeakness('48231'), isNotNull);
      expect(pinWeakness('12a4'), isNotNull);
    });
  });

  group('senha', () {
    test('comprimento mínimo, comuns e sequências', () {
      expect(checkPassword('abc').acceptable, isFalse);
      expect(checkPassword('senha123').acceptable, isFalse);
      expect(checkPassword('Password1').acceptable, isFalse);
      expect(checkPassword('qwertyuiop').acceptable, isFalse);
      expect(checkPassword('aaaaaaaaaa').acceptable, isFalse);
      expect(checkPassword('x' * 129).acceptable, isFalse);
    });
    test('prioriza comprimento sem exigir símbolos', () {
      final frase = checkPassword('meu cachorro gosta de pipoca');
      expect(frase.acceptable, isTrue);
      expect(frase.strength.index, greaterThanOrEqualTo(PasswordStrength.good.index));
      expect(checkPassword('girassol7').strength, PasswordStrength.fair);
    });
  });

  group('código de recuperação', () {
    test('normaliza confusões comuns e formata em blocos', () {
      expect(normalizeRecoveryCode(' abcde-0o1il '), 'ABCDE00111');
      expect(formatRecoveryCode('ABCDE12345FGHJK67890'), 'ABCDE-12345-FGHJK-67890');
    });
  });

  test('bloqueio automático por tempo em segundo plano', () {
    expect(shouldAutoLock(enabled: true, autoLockSeconds: 0, away: Duration.zero), isTrue);
    expect(shouldAutoLock(enabled: true, autoLockSeconds: 30, away: const Duration(seconds: 29)), isFalse);
    expect(shouldAutoLock(enabled: true, autoLockSeconds: 30, away: const Duration(seconds: 30)), isTrue);
    expect(shouldAutoLock(enabled: false, autoLockSeconds: 0, away: const Duration(hours: 1)), isFalse);
    expect(autoLockOptions.keys, [0, 30, 60, 120, 300, 600, 900, 1800]);
  });

  test('colunas authentication_method / fallback_method', () {
    const pin = SecurityPrefs(appLockEnabled: true, secret: SecretKind.pin);
    expect(pin.authenticationMethod, 'pin');
    expect(pin.fallbackMethod, isNull);
    final bio = pin.copyWith(biometricEnabled: true);
    expect(bio.authenticationMethod, 'biometric');
    expect(bio.fallbackMethod, 'pin');
    expect(const SecurityPrefs(appLockEnabled: true).effective, isFalse, reason: 'sem método não bloqueia');
  });

  group('detecção do aparelho', () {
    test('iOS Face ID e Touch ID', () {
      final face = DeviceSecurityInfo.fromMap({'platform': 'ios', 'biometry': 'faceID', 'status': 'ok', 'device': true});
      expect(face.biometricLabel, 'Face ID');
      expect(face.biometricUsable, isTrue);
      final touch = DeviceSecurityInfo.fromMap({'platform': 'ios', 'biometry': 'touchID', 'status': 'none_enrolled', 'device': true});
      expect(touch.biometricLabel, 'Touch ID');
      expect(touch.biometricUsable, isFalse);
      expect(touch.biometricUnavailableReason, contains('Nenhuma biometria cadastrada'));
    });

    test('Android: digital forte, rosto fraco e genérico', () {
      final fp = DeviceSecurityInfo.fromMap(
          {'platform': 'android', 'sdk': 34, 'strong': 'ok', 'weak': 'ok', 'device': true, 'fingerprint': true, 'face': false});
      expect(fp.biometricLabel, 'Impressão digital');
      expect(fp.biometricUsable, isTrue);

      // Rosto por câmera (classe 2): não é oferecido como disponível.
      final weakFace = DeviceSecurityInfo.fromMap(
          {'platform': 'android', 'strong': 'none_enrolled', 'weak': 'ok', 'device': true, 'fingerprint': false, 'face': true});
      expect(weakFace.biometricUsable, isFalse);
      expect(weakFace.weakOnly, isTrue);
      expect(weakFace.biometricUnavailableReason, contains('segurança básica'));

      final both = DeviceSecurityInfo.fromMap(
          {'platform': 'android', 'strong': 'ok', 'weak': 'ok', 'device': true, 'fingerprint': true, 'face': true});
      expect(both.biometricLabel, 'Biometria do aparelho');
    });

    test('sem hardware e sem credencial', () {
      final none = DeviceSecurityInfo.fromMap(
          {'platform': 'android', 'strong': 'no_hardware', 'weak': 'no_hardware', 'device': false, 'fingerprint': false});
      expect(none.biometricUsable, isFalse);
      expect(none.deviceCredential, isFalse);
      expect(none.biometricUnavailableReason, contains('não possui biometria'));
    });
  });

  test('notificações discretas não revelam o tratamento', () {
    const r = PlannedReminder(
        key: 'elastic_change:next', category: ReminderCategory.elastics, title: 'Troca de elásticos', body: 'Conforme a frequência registrada.', payload: 'elastic_change');
    final d = discreet(r);
    expect(d.title, 'ORTHO LIFE');
    expect(d.body, 'Você possui uma tarefa pendente no ORTHO LIFE.');
    expect(d.payload, r.payload);
    expect(d.id, r.id, reason: 'mesmo ID estável: reagendar não duplica');
    expect(discreet(const PlannedReminder(key: 'b', category: ReminderCategory.bedtime, title: 'x', body: 'y')).body,
        'Está na hora da sua rotina noturna.');
  });
}
