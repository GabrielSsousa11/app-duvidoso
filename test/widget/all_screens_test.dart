import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ortho_life/app/bootstrap.dart';
import 'package:ortho_life/core/localization/generated/app_localizations.dart';
import 'package:ortho_life/core/providers.dart';
import 'package:ortho_life/core/security/key_manager.dart';
import 'package:ortho_life/core/theme/app_theme.dart';
import 'package:ortho_life/features/adherence/presentation/adherence_history_screen.dart';
import 'package:ortho_life/features/assistant/presentation/assistant_screen.dart';
import 'package:ortho_life/features/elastics/presentation/elastic_history_screen.dart';
import 'package:ortho_life/features/notifications_center/presentation/notification_center_screen.dart';
import 'package:ortho_life/features/calendar/presentation/appointment_form_screen.dart';
import 'package:ortho_life/features/calendar/presentation/calendar_screen.dart';
import 'package:ortho_life/features/dashboard/domain/missions.dart';
import 'package:ortho_life/features/dashboard/presentation/dashboard_screen.dart';
import 'package:ortho_life/features/discomfort/presentation/discomfort_form_screen.dart';
import 'package:ortho_life/features/discomfort/presentation/discomfort_screen.dart';
import 'package:ortho_life/features/evolution/presentation/compare_screen.dart';
import 'package:ortho_life/features/evolution/presentation/evolution_screen.dart';
import 'package:ortho_life/features/evolution/presentation/photos_screen.dart';
import 'package:ortho_life/features/gamification/presentation/achievements_screen.dart';
import 'package:ortho_life/features/hygiene/presentation/brushing_timer_screen.dart';
import 'package:ortho_life/features/hygiene/presentation/hygiene_screen.dart';
import 'package:ortho_life/features/hygiene/presentation/routine_editor_screen.dart';
import 'package:ortho_life/features/instructions/presentation/instruction_form_screen.dart';
import 'package:ortho_life/features/instructions/presentation/instructions_screen.dart';
import 'package:ortho_life/features/mascot/presentation/mascot_screen.dart';
import 'package:ortho_life/features/onboarding/presentation/onboarding_screen.dart';
import 'package:ortho_life/features/privacy/presentation/privacy_screen.dart';
import 'package:ortho_life/features/profile/presentation/profile_edit_screen.dart';
import 'package:ortho_life/features/profile/presentation/profile_screen.dart';
import 'package:ortho_life/features/reports/presentation/reports_screen.dart';
import 'package:ortho_life/features/settings/presentation/notification_settings_screen.dart';
import 'package:ortho_life/features/settings/presentation/settings_screen.dart';
import 'package:ortho_life/features/treatment/presentation/treatment_screen.dart';
import 'package:ortho_life/features/treatment_journey/presentation/journey_screen.dart';
import 'package:ortho_life/features/wear/domain/wear_calculator.dart';
import 'package:ortho_life/features/wear/presentation/bedtime_screen.dart';
import 'package:ortho_life/features/wear/presentation/prescription_form_screen.dart';
import 'package:ortho_life/features/wear/presentation/wear_screen.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:ortho_life/core/database/app_database.dart';
import 'package:ortho_life/features/treatment/domain/device_type.dart';
import 'package:ortho_life/core/notifications/notification_service.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;

import 'package:ortho_life/features/security/presentation/app_lock_screen.dart';
import 'package:ortho_life/features/security/presentation/password_setup_screen.dart';
import 'package:ortho_life/features/security/presentation/pin_setup_screen.dart';
import 'package:ortho_life/features/security/presentation/recovery_code_screen.dart';
import 'package:ortho_life/features/security/presentation/recovery_screen.dart';
import 'package:ortho_life/features/security/presentation/security_history_screen.dart';
import 'package:ortho_life/features/security/presentation/security_settings_screen.dart';
import 'package:ortho_life/features/security/services/sensitive_route_guard.dart';

import '../helpers/harness.dart';
import '../helpers/security_fakes.dart';

/// Abre cada tela com banco real (em memória) e dados de exemplo. Pega erros
/// de execução e overflow de layout em tela pequena e com fonte ampliada.
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final screens = <String, Widget Function()>{
    'dashboard': () => const DashboardScreen(),
    'treatment': () => const TreatmentScreen(),
    'evolution': () => const EvolutionScreen(),
    'achievements': () => const AchievementsScreen(),
    'profile': () => const ProfileScreen(),
    'profile edit': () => const ProfileEditScreen(),
    'hygiene': () => const HygieneScreen(),
    'brushing timer': () => const BrushingTimerScreen(),
    'routine editor': () => const RoutineEditorScreen(),
    'wear elastics': () => const WearScreen(kind: WearKind.elastics),
    'wear retainer': () => const WearScreen(kind: WearKind.retainer),
    'wear removable': () => const WearScreen(kind: WearKind.removable),
    'wear aligner': () => const WearScreen(kind: WearKind.aligner),
    'prescription': () => const PrescriptionFormScreen(kind: WearKind.elastics),
    'bedtime': () => const BedtimeScreen(),
    'instructions': () => const InstructionsScreen(),
    'instruction form': () => const InstructionFormScreen(),
    'calendar': () => const CalendarScreen(),
    'appointment form': () => const AppointmentFormScreen(),
    'discomfort': () => const DiscomfortScreen(),
    'discomfort form': () => const DiscomfortFormScreen(),
    'photos': () => const PhotosScreen(),
    'compare': () => const CompareScreen(),
    'journey': () => const JourneyScreen(),
    'reports': () => const ReportsScreen(),
    'mascot': () => const MascotScreen(),
    'assistant': () => const AssistantScreen(),
    'privacy': () => const PrivacyScreen(),
    'settings': () => const SettingsScreen(),
    'notification settings': () => const NotificationSettingsScreen(),
    'onboarding': () => const OnboardingScreen(),
    'security settings': () => const SecuritySettingsScreen(),
    'security history': () => const SecurityHistoryScreen(),
    'pin setup': () => const PinSetupScreen(),
    'password setup': () => const PasswordSetupScreen(),
    'recovery code': () => const RecoveryCodeScreen(code: 'ABCDE12345FGHJK67890'),
    'recovery': () => const RecoveryScreen(),
    'lock screen': () => const AppLockScreen(),
    'step up': () => const StepUpScreen(reason: 'Confirme para exportar seus dados'),
    'elastics center': () => const ElasticHistoryScreen(),
    'adherence stats': () => const AdherenceHistoryScreen(),
    'notification center': () => const NotificationCenterScreen(),
    'dashboard dark': () => const DashboardScreen(),
    'elastics center dark': () => const ElasticHistoryScreen(),
    'adherence stats dark': () => const AdherenceHistoryScreen(),
  };
  const darkKeys = {'dashboard dark', 'elastics center dark', 'adherence stats dark'};

  Future<Harness> seed() async {
    final h = await Harness.create(DateTime.now());
    final now = DateTime.now();
    await h.profile.saveProfile(PatientProfilesCompanion(
      displayName: const Value('Ana'),
      ageRange: const Value('teen'),
      orthodontistName: const Value('Dra. Teste'),
    ));
    await h.profile.setDevices({
      DeviceType.fixedMetal,
      DeviceType.aligners,
      DeviceType.removableRetainer,
      DeviceType.removable,
    });
    for (final k in RoutineKind.values) {
      await h.routine.addItem(kind: k, title: k.label, minutesOfDay: 8 * 60 + k.index * 90);
    }
    for (final k in WearKind.values) {
      await h.wear.savePrescription(kind: k, hoursPerDay: 12, changeEveryHours: k == WearKind.elastics ? 24 : null, startDate: now.subtract(const Duration(days: 10)));
      await h.wear.addManual(k, now.subtract(const Duration(hours: 5)), now.subtract(const Duration(hours: 2)));
    }
    await h.wear.start(WearKind.removable);
    await h.wear.startAlignerCycle(number: 3, total: 20, startDate: now.subtract(const Duration(days: 4)));
    await h.appointments.save(type: 'maintenance', startAt: now.add(const Duration(days: 5)));
    await h.discomfort.add(at: now, intensity: 6, regions: {'ur'}, symptoms: {'dor'}, notes: 'teste');
    await h.instructions.add(title: 'Usar elásticos', body: 'Conforme orientado', category: 'elastics', source: 'patient');
    await h.journey.seedTemplateIfEmpty();
    await h.engine.logElasticChange();
    await h.adherence.addInbox(kind: 'achievement', title: 'Nova medalha: Primeiros Passos', route: '/achievements', dedupeKey: 'seed');
    await h.engine.catchUp();
    return h;
  }

  for (final entry in screens.entries) {
    for (final scale in [1.0, 1.6]) {
      testWidgets('${entry.key} (fonte ×$scale)', (tester) async {
        tester.view.physicalSize = const Size(360 * 2, 740 * 2);
        tester.view.devicePixelRatio = 2;
        addTearDown(tester.view.reset);
        final errors = <String>[];
        final oldHandler = FlutterError.onError;
        FlutterError.onError = (d) {
          final msg = d.exceptionAsString();
          if (msg.contains('is not supported by all of its localization delegates')) return;
          final where = d.context?.toString() ?? '';
          final creator = RegExp(r'creator: ([^\n]+)').firstMatch(d.toString())?.group(1) ?? '';
          final loc = RegExp(r'app-duvidoso/(lib/[\w/]+\.dart:\d+)').firstMatch(d.toString())?.group(1) ?? '';
          errors.add('${msg.split('\n').first} | $loc $creator $where');
          // ignore: avoid_print
          print('ERR> ${entry.key} x$scale: ${msg.split('\n').first} @ $loc ${creator.split(' ← ').first}');
        };
        addTearDown(() => FlutterError.onError = oldHandler);
        final h = (await tester.runAsync(seed))!;
        final container = ProviderContainer(overrides: [
          databaseProvider.overrideWithValue(h.db),
          keyManagerProvider.overrideWithValue(KeyManager(InMemorySecretStore())),
          secureFileStoreProvider.overrideWithValue(h.files),
      ...securityOverrides(),
          notificationServiceProvider.overrideWithValue(NotificationService()),
        ]);
        final router = GoRouter(routes: [
          GoRoute(path: '/', builder: (_, _) => entry.value()),
          GoRoute(path: '/:any(.*)', builder: (_, _) => const Scaffold(body: Text('destino'))),
        ]);
        await tester.pumpWidget(UncontrolledProviderScope(
          container: container,
          child: MaterialApp.router(
            theme: darkKeys.contains(entry.key)
                ? AppTheme.build(brightness: Brightness.dark)
                : AppTheme.build(brightness: Brightness.light, seed: ThemeSeed.emerald),
            locale: const Locale('pt', 'BR'),
            supportedLocales: const [Locale('pt', 'BR')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
              child: child!,
            ),
            routerConfig: router,
          ),
        ));
        // Deixa os streams do banco entregarem dados reais.
        for (var i = 0; i < 6; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
          await tester.pump(const Duration(milliseconds: 100));
        }
        FlutterError.onError = oldHandler; // restaura antes de qualquer expect
        expect(errors, isEmpty);
        await tester.pumpWidget(const SizedBox());
        await tester.runAsync(() async {
          container.dispose();
          await h.dispose();
        });
        await tester.pump(const Duration(seconds: 1));
      });
    }
  }
}
