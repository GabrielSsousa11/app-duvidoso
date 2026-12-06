import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ortho_life/core/database/app_database.dart';
import 'package:ortho_life/core/database/database_opener.dart';
import 'package:ortho_life/core/providers.dart';
import 'package:ortho_life/core/security/key_manager.dart';
import 'package:ortho_life/core/settings/settings_repository.dart';
import 'package:ortho_life/features/security/data/attempt_limiter.dart';
import 'package:ortho_life/features/security/data/secure_credential_service.dart';
import 'package:ortho_life/features/security/data/security_preferences_repository.dart';
import 'package:ortho_life/features/security/domain/security_models.dart';
import 'package:ortho_life/features/security/services/app_lock_service.dart';
import 'package:ortho_life/features/security/services/biometric_auth_service.dart';
import 'package:ortho_life/features/security/services/platform_security.dart';
import 'package:ortho_life/features/wear/domain/wear_calculator.dart';

import '../helpers/harness.dart';
import '../helpers/security_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  group('SecureCredentialService (Argon2id)', () {
    test('PIN correto/incorreto, sem texto puro e salt individual', () async {
      final store = InMemorySecretStore();
      final s = SecureCredentialService(store, params: const KdfParams.test(), runInIsolate: false);
      await s.setSecret(SecretKind.pin, '739104');
      expect(await s.verifySecret('739104'), isTrue);
      expect(await s.verifySecret('739105'), isFalse);
      final raw = (await store.read(SecureCredentialService.secretKey))!;
      expect(raw, isNot(contains('739104')));
      final m = jsonDecode(raw) as Map<String, dynamic>;
      expect(m['alg'], 'argon2id');
      expect(m['len'], 6);
      final salt1 = m['salt'];
      await s.setSecret(SecretKind.pin, '739104');
      final salt2 = (jsonDecode((await store.read(SecureCredentialService.secretKey))!) as Map)['salt'];
      expect(salt2, isNot(salt1));
    });

    test('custo padrão OWASP (19 MiB, t=2) funciona e é registrado no verificador', () async {
      final store = InMemorySecretStore();
      final s = SecureCredentialService(store, runInIsolate: false);
      await s.setSecret(SecretKind.password, 'meu cachorro gosta de pipoca');
      expect(await s.verifySecret('meu cachorro gosta de pipoca'), isTrue);
      final v = (await s.currentSecret())!;
      expect(v.params.memoryKiB, 19456);
      expect(v.params.iterations, 2);
    }, timeout: const Timeout(Duration(minutes: 2)));

    test('código de recuperação aceita formatação e confusões comuns', () async {
      final s = SecureCredentialService(InMemorySecretStore(), params: const KdfParams.test(), runInIsolate: false);
      final code = await s.createRecoveryCode();
      expect(code, hasLength(20));
      final typed = '${code.substring(0, 5)}-${code.substring(5, 10)} ${code.substring(10)}'.toLowerCase();
      expect(await s.verifyRecoveryCode(typed), isTrue);
      expect(await s.verifyRecoveryCode('AAAAA-AAAAA-AAAAA-AAAAA'), isFalse);
    });
  });

  group('AuthenticationAttemptLimiter', () {
    test('bloqueios progressivos persistem entre "reinícios" do app', () async {
      final store = InMemorySecretStore();
      final clock = FakeClock(DateTime.utc(2026, 12, 5, 10));
      var l = AuthenticationAttemptLimiter(store, clock.call);
      for (var i = 0; i < 4; i++) {
        expect((await l.recordFailure()).locked, isFalse);
      }
      final fifth = await l.recordFailure();
      expect(fifth.lockedFor, const Duration(seconds: 30));

      // Reinício: nova instância lendo o mesmo cofre.
      l = AuthenticationAttemptLimiter(store, clock.call);
      expect((await l.status()).locked, isTrue);
      clock.advance(const Duration(seconds: 31));
      expect((await l.status()).locked, isFalse);

      for (var i = 0; i < 5; i++) {
        await l.recordFailure();
      }
      expect((await l.status()).lockedFor, const Duration(minutes: 5));
      clock.advance(const Duration(minutes: 6));
      for (var i = 0; i < 5; i++) {
        await l.recordFailure();
      }
      final st = await l.status();
      expect(st.lockedFor, const Duration(minutes: 30));
      expect(st.offerRecovery, isTrue);
    });

    test('atrasar o relógio não encurta o bloqueio', () async {
      final store = InMemorySecretStore();
      final clock = FakeClock(DateTime.utc(2026, 12, 5, 10));
      final l = AuthenticationAttemptLimiter(store, clock.call);
      for (var i = 0; i < 5; i++) {
        await l.recordFailure();
      }
      clock.value = DateTime.utc(2026, 12, 4, 10); // um dia para trás
      expect((await l.status()).lockedFor, const Duration(seconds: 30));
    });
  });

  group('migração e preferências', () {
    test('v1 → v2 cria tabelas de segurança sem perder dados e migra o bloqueio antigo', () async {
      final dir = await Directory.systemTemp.createTemp('ortho_mig');
      final file = File('${dir.path}/db.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      await db.into(db.patientProfiles).insert(PatientProfilesCompanion.insert(
          id: 'p1', displayName: 'Ana', ageRange: 'adult', createdAt: DateTime.utc(2026), updatedAt: DateTime.utc(2026)));
      await SettingsRepository(db).setBool(SettingKeys.biometricLock, true);
      await SettingsRepository(db).set(SettingKeys.autoLockMinutes, '1');
      // Simula um banco da versão 1 (antes da Central de Segurança).
      await db.customStatement('DROP TABLE security_preferences');
      await db.customStatement('DROP TABLE security_events');
      await db.customStatement('PRAGMA user_version = 1');
      await db.close();

      db = AppDatabase(NativeDatabase(file));
      expect((await db.select(db.patientProfiles).get()).single.displayName, 'Ana');
      final repo = SecurityPreferencesRepository(db, DateTime.now);
      final p = await repo.ensure();
      expect(p.appLockEnabled, isTrue);
      expect(p.secret, SecretKind.device, reason: 'o bloqueio antigo usava a credencial do aparelho');
      expect(p.autoLockSeconds, 60);
      expect(p.hideNotificationContent, isTrue);
      await db.close();
      await dir.delete(recursive: true);
    });

    test('histórico com retenção de 90 dias e sem credenciais', () async {
      final db = openInMemoryDatabase();
      final clock = FakeClock(DateTime.utc(2026, 1, 1));
      final repo = SecurityPreferencesRepository(db, clock.call);
      await repo.logEvent(SecurityEventType.authFailure, method: AuthMethodUsed.pin, success: false);
      clock.advance(const Duration(days: 91));
      await repo.logEvent(SecurityEventType.authSuccess, method: AuthMethodUsed.biometric);
      final events = await db.select(db.securityEvents).get();
      expect(events, hasLength(1));
      expect(events.single.eventType, 'authSuccess');
      await db.close();
    });
  });

  group('AppLockController', () {
    late Harness h;
    late ProviderContainer c;
    late FakePlatformSecurity platform;
    late InMemorySecretStore store;

    Future<ProviderContainer> make({FakeClock? clock}) async {
      final container = ProviderContainer(overrides: [
        databaseProvider.overrideWithValue(h.db),
        clockProvider.overrideWithValue((clock ?? h.clock).call),
        ...securityOverrides(platform: platform, store: store),
      ]);
      container.read(appLockProvider);
      for (var i = 0; i < 20 && !container.read(appLockProvider).ready; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      return container;
    }

    setUp(() async {
      h = await Harness.create(DateTime(2026, 12, 5, 9));
      platform = FakePlatformSecurity();
      store = InMemorySecretStore();
      c = await make();
    });
    tearDown(() async {
      c.dispose();
      await h.dispose();
    });

    AppLockController ctrl() => c.read(appLockProvider.notifier);

    test('sem método configurado o app não bloqueia', () {
      expect(c.read(appLockProvider).ready, isTrue);
      expect(c.read(appLockProvider).locked, isFalse);
      expect(ctrl().canSkipConfirmation(Sensitivity.critical), isTrue);
    });

    test('PIN: ativar, reabrir bloqueado, errar, bloqueio temporário e acertar', () async {
      final code = await ctrl().setMethod(SecretKind.pin, '739104');
      expect(code, isNotNull, reason: 'código de recuperação criado na ativação');
      expect((await h.db.select(h.db.securityPreferences).getSingle()).authenticationMethod, 'pin');

      // "Reinício" do app: sempre começa bloqueado.
      c.dispose();
      c = await make();
      expect(c.read(appLockProvider).locked, isTrue);

      for (var i = 0; i < 4; i++) {
        expect((await ctrl().verifySecret('000000')).kind, SecretResultKind.wrong);
      }
      final fifth = await ctrl().verifySecret('000000');
      expect(fifth.kind, SecretResultKind.locked);
      expect((await ctrl().verifySecret('739104')).kind, SecretResultKind.locked, reason: 'nem o PIN certo durante a pausa');

      h.clock.advance(const Duration(seconds: 31));
      expect((await ctrl().verifySecret('739104')).success, isTrue);
      expect(c.read(appLockProvider).locked, isFalse);

      final events = await h.db.select(h.db.securityEvents).get();
      expect(events.map((e) => e.eventType), containsAll(['lockEnabled', 'authFailure', 'temporaryLockout', 'authSuccess']));
      // Nenhum valor de PIN chega ao banco.
      for (final e in events) {
        expect(e.toString(), isNot(contains('739104')));
      }
    });

    test('bloqueio automático, imediato e "bloquear agora"', () async {
      await ctrl().setMethod(SecretKind.pin, '739104');
      await ctrl().updatePrefs((p) => p.copyWith(autoLockSeconds: 60));
      ctrl().debugLifecycle(background: true, foregroundAfter: const Duration(seconds: 30));
      expect(c.read(appLockProvider).locked, isFalse);
      ctrl().debugLifecycle(background: true, foregroundAfter: const Duration(seconds: 61));
      expect(c.read(appLockProvider).locked, isTrue);

      await ctrl().verifySecret('739104');
      await ctrl().updatePrefs((p) => p.copyWith(autoLockSeconds: 0));
      ctrl().debugLifecycle(background: true);
      expect(c.read(appLockProvider).locked, isTrue, reason: 'imediato: bloqueia ao ir para segundo plano');

      await ctrl().verifySecret('739104');
      ctrl().lockNow();
      expect(c.read(appLockProvider).locked, isTrue);
    });

    test('biometria forte: ativa, desbloqueia e é desativada se as biometrias mudarem', () async {
      await ctrl().setMethod(SecretKind.pin, '739104');
      expect((await ctrl().setBiometric(true)).success, isTrue);
      expect(platform.keyEnrolled, isTrue);
      expect(c.read(appLockProvider).prefs.biometricEnabled, isTrue);

      ctrl().lockNow();
      expect((await ctrl().biometric(reason: 'x')).success, isTrue);
      expect(c.read(appLockProvider).locked, isFalse);
      expect(platform.modes.last, PlatformAuthMode.biometric);

      // Nova digital cadastrada: o Keystore invalida a chave.
      ctrl().lockNow();
      platform.respond(PlatformAuthResult.keyInvalidated);
      final r = await ctrl().biometric(reason: 'x');
      expect(r.kind, BioOutcomeKind.invalidated);
      expect(c.read(appLockProvider).locked, isTrue);
      expect(c.read(appLockProvider).prefs.biometricEnabled, isFalse);
      expect((await ctrl().verifySecret('739104')).success, isTrue, reason: 'PIN continua funcionando');
    });

    test('iOS: mudança no domainState invalida a biometria', () async {
      platform.info = const DeviceSecurityInfo(os: 'ios', strong: BioStatus.ok, deviceCredential: true, modalities: {BiometricModality.faceId});
      platform.respond(PlatformAuthResult.success, domainState: 'AAA');
      await ctrl().setMethod(SecretKind.password, 'meu cachorro gosta de pipoca');
      expect((await ctrl().setBiometric(true)).success, isTrue);
      platform.respond(PlatformAuthResult.success, domainState: 'BBB');
      expect((await ctrl().biometric(reason: 'x')).kind, BioOutcomeKind.invalidated);
      expect(c.read(appLockProvider).prefs.biometricEnabled, isFalse);
    });

    test('cancelamento não desbloqueia nem conta como tentativa', () async {
      await ctrl().setMethod(SecretKind.pin, '739104');
      await ctrl().setBiometric(true);
      ctrl().lockNow();
      platform.respond(PlatformAuthResult.canceled);
      expect((await ctrl().biometric(reason: 'x')).kind, BioOutcomeKind.canceled);
      expect(c.read(appLockProvider).locked, isTrue);
      expect((await ctrl().attemptStatus()).failures, 0);
    });

    test('credencial do aparelho como método', () async {
      await ctrl().setMethod(SecretKind.device, null);
      ctrl().lockNow();
      expect(await ctrl().device(reason: 'x'), PlatformAuthResult.success);
      expect(platform.modes.last, PlatformAuthMode.device);
      expect(c.read(appLockProvider).locked, isFalse);
    });

    test('recuperação: código errado, certo, novo PIN e dados preservados', () async {
      await h.profile.saveProfile(const PatientProfilesCompanion(displayName: Value('Ana'), ageRange: Value('adult')));
      final code = (await ctrl().setMethod(SecretKind.pin, '739104'))!;
      ctrl().lockNow();
      expect((await ctrl().verifyRecoveryCode('AAAAAAAAAAAAAAAAAAAA')).success, isFalse);
      expect((await ctrl().verifyRecoveryCode(code)).success, isTrue);
      final newCode = await ctrl().completeRecovery(SecretKind.pin, '582936');
      expect(newCode, isNot(code), reason: 'o código usado é substituído');
      expect(c.read(appLockProvider).locked, isFalse);
      expect((await ctrl().verifySecret('739104')).success, isFalse);
      expect((await ctrl().verifySecret('582936')).success, isTrue);
      expect((await h.db.select(h.db.patientProfiles).getSingle()).displayName, 'Ana');
      expect((await h.db.select(h.db.securityEvents).get()).map((e) => e.eventType), contains('recovery'));
    });

    test('recuperação pela credencial do aparelho só se autorizada', () async {
      await ctrl().setMethod(SecretKind.pin, '739104');
      expect(await ctrl().recoverWithDevice(), isFalse);
      await ctrl().updatePrefs((p) => p.copyWith(allowDeviceRecovery: true));
      expect(await ctrl().recoverWithDevice(), isTrue);
    });

    test('desativar apaga verificadores e libera o app', () async {
      await ctrl().setMethod(SecretKind.pin, '739104');
      await ctrl().setBiometric(true);
      await ctrl().disableLock();
      expect(c.read(appLockProvider).prefs.effective, isFalse);
      expect(await store.read(SecureCredentialService.secretKey), isNull);
      expect(await store.read(SecureCredentialService.recoveryKey), isNull);
      expect(platform.keyEnrolled, isFalse);
    });

    test('confirmação reforçada: visualização usa janela curta, críticas só logo após autenticar', () async {
      await ctrl().setMethod(SecretKind.pin, '739104');
      expect(ctrl().canSkipConfirmation(Sensitivity.view), isTrue, reason: 'acabou de autenticar');
      expect(ctrl().canSkipConfirmation(Sensitivity.critical), isTrue, reason: 'sem pedir duas vezes seguidas');
      expect(ctrl().canSkipConfirmation(Sensitivity.security), isFalse);
      h.clock.advance(const Duration(seconds: 31));
      expect(ctrl().canSkipConfirmation(Sensitivity.critical), isFalse);
      h.clock.advance(const Duration(minutes: 3));
      expect(ctrl().canSkipConfirmation(Sensitivity.view), isFalse);
      await ctrl().updatePrefs((p) => p.copyWith(protectSensitiveScreens: false));
      expect(ctrl().canSkipConfirmation(Sensitivity.critical), isTrue);
      expect(ctrl().canSkipConfirmation(Sensitivity.security), isFalse, reason: 'segurança sempre exige');
    });

    test('sessão sensível: navegar entre áreas protegidas não pede biometria de novo; bloqueio encerra', () async {
      await ctrl().setMethod(SecretKind.pin, '739104');
      // Abre Fotografias logo após autenticar e fica usando por 10 minutos.
      ctrl().sensitiveScreenShown();
      expect(ctrl().canSkipConfirmation(Sensitivity.view), isTrue);
      ctrl().sensitiveAccessGranted();
      h.clock.advance(const Duration(minutes: 10));
      // Abre a comparação por cima: continua liberado.
      expect(ctrl().canSkipConfirmation(Sensitivity.view), isTrue);
      // Fecha as fotos e volta em seguida: ainda liberado.
      ctrl().sensitiveAccessEnded();
      ctrl().sensitiveScreenHidden();
      h.clock.advance(const Duration(minutes: 1));
      expect(ctrl().canSkipConfirmation(Sensitivity.view), isTrue);
      // Muito tempo depois: pede de novo.
      h.clock.advance(const Duration(minutes: 5));
      expect(ctrl().canSkipConfirmation(Sensitivity.view), isFalse);
      // Com área aberta, um bloqueio sempre exige nova autenticação.
      ctrl().sensitiveAccessGranted();
      ctrl().lockNow();
      expect(ctrl().canSkipConfirmation(Sensitivity.view), isFalse);
      expect(ctrl().canSkipConfirmation(Sensitivity.critical), isFalse);
    });

    test('proteção de tela: FLAG_SECURE global ou só em telas sensíveis', () async {
      expect(platform.secure, isTrue, reason: 'padrão: protegido');
      await ctrl().updatePrefs((p) => p.copyWith(protectRecentApps: false));
      expect(platform.secure, isFalse);
      ctrl().sensitiveScreenShown();
      await Future<void>.delayed(Duration.zero);
      expect(platform.secure, isTrue);
      ctrl().sensitiveScreenHidden();
      await Future<void>.delayed(Duration.zero);
      expect(platform.secure, isFalse);
    });

    test('cronômetro de uso continua contando com o app bloqueado', () async {
      await ctrl().setMethod(SecretKind.pin, '739104');
      await h.wear.start(WearKind.retainer);
      ctrl().lockNow();
      h.clock.advance(const Duration(hours: 2));
      await ctrl().verifySecret('739104');
      final s = (await h.db.select(h.db.wearSessions).get()).single;
      expect(s.endAt, isNull, reason: 'o bloqueio não encerra sessões em andamento');
    });
  });
}
