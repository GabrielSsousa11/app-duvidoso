import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ortho_life/app/bootstrap.dart';
import 'package:ortho_life/core/localization/generated/app_localizations.dart';
import 'package:ortho_life/core/notifications/notification_service.dart';
import 'package:ortho_life/app/providers.dart' show settingsRepositoryProvider;
import 'package:ortho_life/core/providers.dart';
import 'package:ortho_life/core/security/key_manager.dart';
import 'package:ortho_life/core/theme/app_theme.dart';
import 'package:ortho_life/features/onboarding/presentation/onboarding_screen.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;

import '../helpers/harness.dart';
import '../helpers/security_fakes.dart';

class _FakeNotifications extends NotificationService {
  @override
  Future<bool> requestPermission() async => true;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  testWidgets('fluxo completo do onboarding grava tudo e conclui', (tester) async {
    tester.view.physicalSize = const Size(360 * 2, 740 * 2);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final h = (await tester.runAsync(() => Harness.create(DateTime.now())))!;
    final container = ProviderContainer(overrides: [
      databaseProvider.overrideWithValue(h.db),
      keyManagerProvider.overrideWithValue(KeyManager(InMemorySecretStore())),
      secureFileStoreProvider.overrideWithValue(h.files),
      ...securityOverrides(),
      notificationServiceProvider.overrideWithValue(_FakeNotifications()),
    ]);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: AppTheme.build(brightness: Brightness.light, seed: ThemeSeed.emerald),
        locale: const Locale('pt', 'BR'),
        supportedLocales: const [Locale('pt', 'BR')],
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        routerConfig: GoRouter(routes: [GoRoute(path: '/', builder: (_, _) => const OnboardingScreen())]),
      ),
    ));

    Future<void> settle() async {
      for (var i = 0; i < 3; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
        await tester.pump(const Duration(milliseconds: 400));
      }
    }

    Future<void> next([String label = 'Continuar']) async {
      await tester.tap(find.text(label));
      await settle();
    }

    await settle();
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Continuar')).onPressed, isNull,
        reason: 'sem aceite dos termos não avança');
    for (final text in ['Li e aceito', 'Autorizo o tratamento']) {
      await tester.scrollUntilVisible(find.textContaining(text), 200, scrollable: find.descendant(of: find.byType(ListView).first, matching: find.byType(Scrollable)).first);
      await tester.tap(find.textContaining(text));
      await tester.pump();
    }
    await tester.pump();
    await next();

    await tester.enterText(find.byType(TextField).first, 'Ana');
    await tester.pump();
    await next();

    await tester.tap(find.text('Aparelho fixo metálico'));
    await tester.tap(find.text('Alinhadores transparentes'));
    await tester.pump();
    await next();
    await next(); // cuidados
    await next(); // horários
    await next(); // rotina
    await tester.enterText(find.widgetWithText(TextField, 'Alinhadores: horas por dia prescritas'), '22');
    await tester.pump();
    await next();
    await next('Começar');
    await settle();

    final profile = await tester.runAsync(() => h.profile.getProfile());
    expect(profile?.displayName, 'Ana');
    expect((await tester.runAsync(() => h.profile.activeDevices()))!, hasLength(2));
    expect((await tester.runAsync(() => h.routine.items()))!, isNotEmpty);
    final pres = (await tester.runAsync(() => h.wear.allPrescriptions()))!;
    expect(pres.where((p) => p.kind == 'aligner' && p.hoursPerDay == 22), hasLength(1));
    final consents = (await tester.runAsync(() => h.db.select(h.db.consentRecords).get()))!;
    expect(consents.where((c) => c.granted).length, greaterThanOrEqualTo(3));
    final done = (await tester.runAsync(() => container.read(settingsRepositoryProvider).get('onboarding.done')));
    expect(done, '1');

    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() async {
      container.dispose();
      await h.dispose();
    });
    await tester.pump(const Duration(seconds: 1));
  });
}
