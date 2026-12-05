import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ortho_life/app/bootstrap.dart';
import 'package:ortho_life/core/database/app_database.dart';
import 'package:ortho_life/core/localization/generated/app_localizations.dart';
import 'package:ortho_life/core/notifications/notification_service.dart';
import 'package:ortho_life/core/providers.dart';
import 'package:ortho_life/core/security/key_manager.dart';
import 'package:ortho_life/core/theme/app_theme.dart';
import 'package:ortho_life/features/dashboard/domain/missions.dart';
import 'package:ortho_life/features/dashboard/presentation/dashboard_screen.dart';
import 'package:ortho_life/features/treatment/domain/device_type.dart';
import 'package:ortho_life/features/wear/domain/wear_calculator.dart';
import 'package:ortho_life/features/wear/presentation/wear_screen.dart';
import 'package:drift/drift.dart' show Value;

import '../helpers/harness.dart';
import '../helpers/security_fakes.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late Harness h;
  late ProviderContainer container;

  Future<void> pumpApp(WidgetTester tester, Widget home) async {
    tester.view.physicalSize = const Size(360 * 2, 740 * 2);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    h = (await tester.runAsync(() => Harness.create(DateTime.now())))!;
    await tester.runAsync(() async {
      await h.profile.saveProfile(const PatientProfilesCompanion(displayName: Value('Ana'), ageRange: Value('adult')));
      await h.profile.setDevices({DeviceType.removableRetainer});
      await h.routine.addItem(kind: RoutineKind.brushing, title: 'Escovação da manhã', minutesOfDay: 7 * 60);
      await h.wear.savePrescription(kind: WearKind.retainer, hoursPerDay: 8, startDate: DateTime.now().subtract(const Duration(days: 3)));
    });
    container = ProviderContainer(overrides: [
      databaseProvider.overrideWithValue(h.db),
      keyManagerProvider.overrideWithValue(KeyManager(InMemorySecretStore())),
      secureFileStoreProvider.overrideWithValue(h.files),
      ...securityOverrides(),
      notificationServiceProvider.overrideWithValue(NotificationService()),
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
        routerConfig: GoRouter(routes: [
          GoRoute(path: '/', builder: (_, _) => home),
          GoRoute(path: '/:any(.*)', builder: (_, _) => const Scaffold(body: Text('destino'))),
        ]),
      ),
    ));
  }

  Future<void> settle(WidgetTester tester, [int n = 4]) async {
    for (var i = 0; i < n; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  Future<void> teardown(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() async {
      container.dispose();
      await h.dispose();
    });
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('concluir missão de escovação pelo painel registra tarefa, higiene e XP', (tester) async {
    await pumpApp(tester, const DashboardScreen());
    await settle(tester);
    // Sugestão "Proteja seu sorriso" aparece no painel e pode ser adiada.
    expect(find.text('Proteja seu sorriso'), findsOneWidget);
    await tester.tap(find.text('Configurar depois'));
    await settle(tester);
    expect(find.text('Proteja seu sorriso'), findsNothing);
    // O painel agora começa pela adesão de hoje; a missão fica mais abaixo.
    await tester.dragUntilVisible(find.text('Escovação da manhã'), find.byType(Scrollable).first, const Offset(0, -200));
    await settle(tester);
    await tester.tap(find.text('Escovação da manhã').first);
    await settle(tester);
    await tester.tap(find.text('Concluir').first);
    await settle(tester, 8);

    final comps = (await tester.runAsync(() => h.db.select(h.db.taskCompletions).get()))!;
    expect(comps.where((c) => c.status == 'done'), hasLength(1));
    final logs = (await tester.runAsync(() => h.db.select(h.db.hygieneLogs).get()))!;
    expect(logs, hasLength(1));
    expect((await tester.runAsync(() => h.gamification.totalXp()))!, greaterThan(0));
    await teardown(tester);
  });

  testWidgets('cronômetro da contenção: iniciar e pausar grava a sessão', (tester) async {
    await pumpApp(tester, const WearScreen(kind: WearKind.retainer));
    await settle(tester);
    await tester.tap(find.text('Iniciar / colocar'));
    await settle(tester);
    var sessions = (await tester.runAsync(() => h.db.select(h.db.wearSessions).get()))!;
    expect(sessions, hasLength(1));
    expect(sessions.single.endAt, isNull);
    expect(find.text('Pausar / retirar'), findsOneWidget);

    await tester.tap(find.text('Pausar / retirar'));
    await settle(tester, 8);
    sessions = (await tester.runAsync(() => h.db.select(h.db.wearSessions).get()))!;
    expect(sessions.single.endAt, isNotNull);
    expect(find.text('Iniciar / colocar'), findsOneWidget);
    await teardown(tester);
  });
}
