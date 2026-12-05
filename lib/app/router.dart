import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/localization/generated/app_localizations.dart';
import '../features/adherence/presentation/adherence_history_screen.dart';
import '../features/elastics/presentation/elastic_history_screen.dart';
import '../features/notifications_center/presentation/notification_center_screen.dart';
import '../features/assistant/presentation/assistant_screen.dart';
import '../features/calendar/presentation/appointment_detail_screen.dart';
import '../features/calendar/presentation/appointment_form_screen.dart';
import '../features/calendar/presentation/calendar_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/discomfort/presentation/discomfort_form_screen.dart';
import '../features/discomfort/presentation/discomfort_screen.dart';
import '../features/evolution/presentation/capture_screen.dart';
import '../features/evolution/presentation/compare_screen.dart';
import '../features/evolution/presentation/evolution_screen.dart';
import '../features/evolution/presentation/photos_screen.dart';
import '../features/gamification/presentation/achievements_screen.dart';
import '../features/hygiene/presentation/brushing_timer_screen.dart';
import '../features/hygiene/presentation/hygiene_screen.dart';
import '../features/hygiene/presentation/routine_editor_screen.dart';
import '../features/instructions/presentation/instruction_detail_screen.dart';
import '../features/instructions/presentation/instruction_form_screen.dart';
import '../features/instructions/presentation/instructions_screen.dart';
import '../features/mascot/presentation/mascot_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/privacy/presentation/legal_screen.dart';
import '../features/privacy/presentation/privacy_screen.dart';
import '../features/professional/presentation/professional_screen.dart';
import '../features/profile/presentation/profile_edit_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/reports/presentation/reports_screen.dart';
import '../features/security/presentation/security_history_screen.dart';
import '../features/security/presentation/security_settings_screen.dart';
import '../features/security/services/sensitive_route_guard.dart';
import '../features/settings/presentation/notification_settings_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/treatment/presentation/treatment_screen.dart';
import '../features/treatment_journey/presentation/journey_screen.dart';
import '../features/wear/domain/wear_calculator.dart';
import '../features/wear/presentation/bedtime_screen.dart';
import '../features/wear/presentation/prescription_form_screen.dart';
import '../features/wear/presentation/wear_screen.dart';
import 'providers.dart';

/// Notifica o GoRouter quando o estado do onboarding muda.
class _RouterRefresh extends ChangeNotifier {
  void ping() => notifyListeners();
}

GoRouter buildRouter(WidgetRef ref) {
  final refresh = _RouterRefresh();
  ref.listenManual(appSettingsProvider, (_, _) => refresh.ping());

  GoRoute r(String path, Widget Function(GoRouterState s) b) =>
      GoRoute(path: path, builder: (_, s) => b(s));

  return GoRouter(
    initialLocation: '/home',
    refreshListenable: refresh,
    redirect: (context, state) {
      final prefs = ref.read(appSettingsProvider).value;
      if (prefs == null) return null;
      final onboarding = state.matchedLocation == '/onboarding';
      if (!prefs.onboardingDone && !onboarding) return '/onboarding';
      if (prefs.onboardingDone && onboarding) return '/home';
      return null;
    },
    routes: [
      r('/onboarding', (_) => const OnboardingScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => _Shell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [r('/home', (_) => const DashboardScreen())]),
          StatefulShellBranch(routes: [r('/treatment', (_) => const TreatmentScreen())]),
          StatefulShellBranch(routes: [r('/evolution', (_) => const EvolutionScreen())]),
          StatefulShellBranch(routes: [r('/achievements', (_) => const AchievementsScreen())]),
          StatefulShellBranch(routes: [r('/profile', (_) => const ProfileScreen())]),
        ],
      ),
      r('/hygiene', (_) => const HygieneScreen()),
      r('/hygiene/timer', (s) => BrushingTimerScreen(routineItemId: s.uri.queryParameters['item'])),
      r('/routine', (_) => const RoutineEditorScreen()),
      r('/wear/:kind', (s) => WearScreen(kind: WearKind.byName(s.pathParameters['kind']!))),
      r('/prescription/:kind', (s) => PrescriptionFormScreen(kind: WearKind.byName(s.pathParameters['kind']!))),
      r('/bedtime', (_) => const BedtimeScreen()),
      r('/elastics', (_) => const ElasticHistoryScreen()),
      r('/adherence', (_) => const AdherenceHistoryScreen()),
      r('/notifications', (_) => const NotificationCenterScreen()),
      r('/instructions', (_) => const InstructionsScreen()),
      r('/instructions/new', (s) => InstructionFormScreen(reviseId: s.uri.queryParameters['revise'])),
      r('/instructions/:id', (s) => InstructionDetailScreen(id: s.pathParameters['id']!)),
      r('/calendar', (_) => const CalendarScreen()),
      r('/appointment/new', (s) => AppointmentFormScreen(
          initialDay: DateTime.tryParse(s.uri.queryParameters['day'] ?? ''))),
      r('/appointment/:id/edit', (s) => AppointmentFormScreen(id: s.pathParameters['id'])),
      r('/appointment/:id', (s) => AppointmentDetailScreen(id: s.pathParameters['id']!)),
      r('/discomfort', (_) => const DiscomfortScreen()),
      r('/discomfort/new', (_) => const DiscomfortFormScreen()),
      // Áreas sensíveis: exigem autenticação recente (inclusive via deep link/notificação).
      r('/photos', (_) => const SensitiveGate(title: 'Fotografias', child: PhotosScreen())),
      r('/photos/capture', (s) => CaptureScreen(angle: s.uri.queryParameters['angle'] ?? 'front')),
      r('/photos/compare', (_) => const SensitiveGate(title: 'Comparar fotos', child: CompareScreen())),
      r('/journey', (_) => const JourneyScreen()),
      r('/reports', (_) => const SensitiveGate(title: 'Relatórios', child: ReportsScreen())),
      r('/mascot', (_) => const MascotScreen()),
      r('/assistant', (_) => const AssistantScreen()),
      r('/privacy', (_) => const PrivacyScreen()),
      r('/legal/:doc', (s) => LegalScreen(doc: s.pathParameters['doc']!)),
      r('/settings', (_) => const SettingsScreen()),
      r('/settings/notifications', (_) => const NotificationSettingsScreen()),
      r('/settings/security', (_) => const SecuritySettingsScreen()),
      r('/settings/security/history', (_) => const SecurityHistoryScreen()),
      r('/profile/edit', (_) => const ProfileEditScreen()),
      r('/professional', (_) => const ProfessionalScreen()),
    ],
  );
}

class _Shell extends StatelessWidget {
  const _Shell({required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home_rounded), label: l.navHome),
          NavigationDestination(
              icon: const Icon(Icons.medical_services_outlined),
              selectedIcon: const Icon(Icons.medical_services_rounded),
              label: l.navTreatment),
          NavigationDestination(
              icon: const Icon(Icons.auto_graph_outlined), selectedIcon: const Icon(Icons.auto_graph_rounded), label: l.navEvolution),
          NavigationDestination(
              icon: const Icon(Icons.emoji_events_outlined),
              selectedIcon: const Icon(Icons.emoji_events_rounded),
              label: l.navAchievements),
          NavigationDestination(
              icon: const Icon(Icons.person_outline_rounded), selectedIcon: const Icon(Icons.person_rounded), label: l.navProfile),
        ],
      ),
    );
  }
}
