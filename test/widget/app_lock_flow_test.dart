import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ortho_life/app/app.dart';
import 'package:ortho_life/app/bootstrap.dart';
import 'package:ortho_life/app/notification_actions.dart';
import 'package:ortho_life/core/database/app_database.dart';
import 'package:ortho_life/core/notifications/notification_service.dart';
import 'package:ortho_life/core/providers.dart';
import 'package:ortho_life/core/security/key_manager.dart';
import 'package:ortho_life/core/settings/settings_repository.dart';
import 'package:ortho_life/features/evolution/presentation/photos_screen.dart';
import 'package:ortho_life/features/security/data/secure_credential_service.dart';
import 'package:ortho_life/features/security/data/security_preferences_repository.dart';
import 'package:ortho_life/features/security/domain/security_models.dart';
import 'package:ortho_life/features/security/services/app_lock_service.dart';

import '../helpers/harness.dart';
import '../helpers/security_fakes.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late Harness h;
  late ProviderContainer container;
  late NotificationActionHandler actions;

  Future<void> settle(WidgetTester tester, [int n = 6]) async {
    for (var i = 0; i < n; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  /// App completo com bloqueio já configurado (como após reiniciar o celular).
  Future<void> pumpLockedApp(WidgetTester tester, {SecretKind kind = SecretKind.pin, String secret = '739104'}) async {
    tester.view.physicalSize = const Size(360 * 2, 740 * 2);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final store = InMemorySecretStore();
    h = (await tester.runAsync(() async {
      final h = await Harness.create(DateTime.now());
      await h.profile.saveProfile(const PatientProfilesCompanion(displayName: Value('Ana Souza'), ageRange: Value('adult')));
      await SettingsRepository(h.db).setBool(SettingKeys.onboardingDone, true);
      await SecureCredentialService(store, params: const KdfParams.test(), runInIsolate: false).setSecret(kind, secret);
      await SecurityPreferencesRepository(h.db, DateTime.now).save(SecurityPrefs(appLockEnabled: true, secret: kind, autoLockSeconds: 0));
      return h;
    }))!;
    container = ProviderContainer(overrides: [
      databaseProvider.overrideWithValue(h.db),
      keyManagerProvider.overrideWithValue(KeyManager(InMemorySecretStore())),
      secureFileStoreProvider.overrideWithValue(h.files),
      notificationServiceProvider.overrideWithValue(NotificationService()),
      ...securityOverrides(store: store),
    ]);
    actions = NotificationActionHandler(container);
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: OrthoLifeApp(actions: actions)));
    await settle(tester);
  }

  Future<void> typePin(WidgetTester tester, String pin) async {
    for (final d in pin.split('')) {
      await tester.tap(find.bySemanticsLabel('Número $d'));
      await tester.pump();
    }
    await settle(tester);
  }

  Future<void> teardown(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() async {
      container.dispose();
      await h.dispose();
    });
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('abre bloqueado, sem dados pessoais, e desbloqueia com o PIN', (tester) async {
    await pumpLockedApp(tester);
    expect(find.text('Seu sorriso está protegido.'), findsOneWidget);
    expect(find.textContaining('Ana'), findsNothing, reason: 'nada pessoal antes de autenticar');

    await typePin(tester, '000000');
    expect(find.textContaining('PIN incorreto'), findsOneWidget);
    expect(container.read(appLockProvider).locked, isTrue);

    await typePin(tester, '739104');
    expect(container.read(appLockProvider).locked, isFalse);
    expect(find.text('Seu sorriso está protegido.'), findsNothing);
    expect(find.textContaining('Ana'), findsWidgets, reason: 'painel visível após desbloquear');
    await teardown(tester);
  });

  testWidgets('notificação/deep link e botão voltar não contornam o bloqueio', (tester) async {
    await pumpLockedApp(tester);
    actions.router!.push('/photos'); // como um toque em notificação de foto
    await settle(tester);
    expect(find.text('Seu sorriso está protegido.'), findsOneWidget);
    expect(find.byType(PhotosScreen), findsNothing);

    final handled = await tester.binding.handlePopRoute();
    await settle(tester);
    expect(handled, isTrue);
    expect(container.read(appLockProvider).locked, isTrue);
    expect(find.text('Seu sorriso está protegido.'), findsOneWidget);

    await typePin(tester, '739104');
    expect(find.byType(PhotosScreen), findsOneWidget, reason: 'autenticação recente libera a área protegida');
    await teardown(tester);
  });

  testWidgets('área sensível pede confirmação quando a autenticação não é recente', (tester) async {
    await pumpLockedApp(tester);
    await typePin(tester, '739104');
    // Simula autenticação antiga.
    container.read(appLockProvider.notifier).state =
        container.read(appLockProvider).copyWith(lastAuthAt: DateTime.now().subtract(const Duration(minutes: 10)));
    actions.router!.push('/photos');
    await settle(tester);
    expect(find.text('Área protegida'), findsOneWidget);
    expect(find.byType(PhotosScreen), findsNothing);
    await typePin(tester, '739104');
    expect(find.byType(PhotosScreen), findsOneWidget);
    await teardown(tester);
  });

  testWidgets('senha personalizada com visualização opcional', (tester) async {
    await pumpLockedApp(tester, kind: SecretKind.password, secret: 'meu cachorro gosta de pipoca');
    expect(find.text('Senha do ORTHO LIFE'), findsOneWidget);
    await tester.tap(find.byTooltip('Mostrar senha'));
    await tester.pump();
    expect(find.byTooltip('Ocultar senha'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'senha errada qualquer');
    await tester.tap(find.text('Desbloquear'));
    await settle(tester);
    expect(find.textContaining('Senha incorreta'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'meu cachorro gosta de pipoca');
    await tester.tap(find.text('Desbloquear'));
    await settle(tester);
    expect(container.read(appLockProvider).locked, isFalse);
    await teardown(tester);
  });
}
