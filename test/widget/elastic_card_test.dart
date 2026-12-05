import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ortho_life/app/bootstrap.dart';
import 'package:ortho_life/core/localization/generated/app_localizations.dart';
import 'package:ortho_life/core/notifications/notification_service.dart';
import 'package:ortho_life/core/providers.dart';
import 'package:ortho_life/core/security/key_manager.dart';
import 'package:ortho_life/core/theme/app_theme.dart';
import 'package:ortho_life/features/adherence/domain/adherence_engine.dart';
import 'package:ortho_life/features/adherence/presentation/adherence_widgets.dart';
import 'package:ortho_life/features/elastics/presentation/elastic_widgets.dart';
import 'package:ortho_life/features/wear/data/wear_repository.dart';
import 'package:ortho_life/features/wear/domain/wear_calculator.dart';

import '../helpers/harness.dart';
import '../helpers/security_fakes.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Harness h;
  late ProviderContainer container;

  Future<void> pump(WidgetTester tester, {required bool prescribe, Brightness b = Brightness.light}) async {
    tester.view.physicalSize = const Size(360 * 2, 900 * 2);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    h = (await tester.runAsync(() => Harness.create(DateTime.now())))!;
    if (prescribe) {
      await tester.runAsync(() => h.wear.savePrescription(
            kind: WearKind.elastics,
            hoursPerDay: 22,
            startDate: DateTime.now().subtract(const Duration(days: 1)),
            elastic: const ElasticDetails(protocol: 'free', changesPerDay: 3, elasticClass: 'Classe II', size: '1/4"', force: 'Médio'),
          ));
    }
    container = ProviderContainer(overrides: [
      databaseProvider.overrideWithValue(h.db),
      keyManagerProvider.overrideWithValue(KeyManager(InMemorySecretStore())),
      secureFileStoreProvider.overrideWithValue(h.files),
      ...securityOverrides(),
      notificationServiceProvider.overrideWithValue(NotificationService()),
    ]);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: AppTheme.build(brightness: b),
        locale: const Locale('pt', 'BR'),
        supportedLocales: const [Locale('pt', 'BR')],
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: Scaffold(
          body: ListView(padding: const EdgeInsets.all(16), children: const [
            ElasticReplacementCard(showWhenEmpty: true),
            SizedBox(height: 16),
            DailyAdherenceCard(),
          ]),
        ),
      ),
    ));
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

  testWidgets('sem orientação: estado neutro e sem meta de adesão', (tester) async {
    await pump(tester, prescribe: false);
    expect(find.text('Nenhuma rotina de troca cadastrada.'), findsOneWidget);
    expect(find.text('Cadastrar orientação de troca'), findsOneWidget);
    expect(find.textContaining('Troquei os Elásticos'), findsNothing);
    expect(find.text(noGoalsMessage), findsOneWidget);
    expect(find.text('0%'), findsNothing, reason: 'nunca 0% automático');
    await teardown(tester);
  });

  testWidgets('registrar troca: um registro por toque duplo, contador e desfazer', (tester) async {
    await pump(tester, prescribe: true, b: Brightness.dark);
    expect(find.text('Elásticos Classe II (1/4" Médio)'), findsOneWidget);
    expect(find.text('Informado por você'), findsOneWidget, reason: 'nunca exibido como prescrição verificada');
    expect(find.text('0 de 3'), findsOneWidget);
    final button = find.text('Troquei os Elásticos Agora (+15 XP)');
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pump();
    await tester.tap(find.byType(FilledButton).first, warnIfMissed: false); // segundo toque imediato
    await settle(tester, 8);
    var rows = (await tester.runAsync(() => h.db.select(h.db.elasticReplacements).get()))!;
    expect(rows.where((r) => r.deletedAt == null), hasLength(1));
    expect(find.text('1 de 3'), findsOneWidget, reason: 'painel atualiza sozinho');
    expect((await tester.runAsync(() => h.gamification.totalXp()))!, 15);

    await tester.tap(find.text('Desfazer'));
    await settle(tester, 8);
    rows = (await tester.runAsync(() => h.db.select(h.db.elasticReplacements).get()))!;
    expect(rows.where((r) => r.deletedAt == null), isEmpty);
    expect((await tester.runAsync(() => h.gamification.totalXp()))!, 0);
    expect(find.text('0 de 3'), findsOneWidget);
    await teardown(tester);
  });
}

Future<void> settle(WidgetTester tester, [int n = 5]) async {
  for (var i = 0; i < n; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
    await tester.pump(const Duration(milliseconds: 300));
  }
}
