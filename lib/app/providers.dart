import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' show TableUpdateQuery;
import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../core/audit.dart';
import '../core/database/app_database.dart';
import '../core/providers.dart';
import '../core/settings/settings_repository.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/time_utils.dart';
import '../features/adherence/data/adherence_repository.dart';
import '../features/adherence/data/adherence_service.dart';
import '../features/calendar/data/appointment_repository.dart';
import '../features/elastics/domain/challenge_engine.dart';
import '../features/elastics/domain/elastic_schedule_engine.dart';
import '../features/discomfort/data/discomfort_repository.dart';
import '../features/evolution/data/photo_repository.dart';
import '../features/gamification/data/gamification_repository.dart';
import '../features/gamification/data/routine_engine.dart';
import '../features/gamification/domain/levels.dart';
import '../features/hygiene/data/routine_repository.dart';
import '../features/instructions/data/instruction_repository.dart';
import '../features/profile/data/profile_repository.dart';
import '../features/treatment/domain/device_type.dart';
import '../features/treatment_journey/data/journey_repository.dart';
import '../features/wear/data/wear_repository.dart';
import '../features/wear/domain/wear_calculator.dart';

export '../core/providers.dart';

DateTime Function() _clock(Ref ref) => ref.watch(clockProvider);

final auditProvider = Provider((ref) => AuditLogger(ref.watch(databaseProvider), _clock(ref)));
final settingsRepositoryProvider = Provider((ref) => SettingsRepository(ref.watch(databaseProvider)));
final profileRepositoryProvider =
    Provider((ref) => ProfileRepository(ref.watch(databaseProvider), ref.watch(auditProvider), _clock(ref)));
final routineRepositoryProvider =
    Provider((ref) => RoutineRepository(ref.watch(databaseProvider), ref.watch(auditProvider), _clock(ref)));
final wearRepositoryProvider =
    Provider((ref) => WearRepository(ref.watch(databaseProvider), ref.watch(auditProvider), _clock(ref)));
final appointmentRepositoryProvider =
    Provider((ref) => AppointmentRepository(ref.watch(databaseProvider), ref.watch(auditProvider), _clock(ref)));
final instructionRepositoryProvider =
    Provider((ref) => InstructionRepository(ref.watch(databaseProvider), ref.watch(auditProvider), _clock(ref)));
final discomfortRepositoryProvider =
    Provider((ref) => DiscomfortRepository(ref.watch(databaseProvider), ref.watch(auditProvider), _clock(ref),
        deleteFile: ref.watch(secureFileStoreProvider).delete));
final photoRepositoryProvider = Provider((ref) => PhotoRepository(
    ref.watch(databaseProvider), ref.watch(secureFileStoreProvider), ref.watch(auditProvider), _clock(ref)));
final journeyRepositoryProvider =
    Provider((ref) => JourneyRepository(ref.watch(databaseProvider), ref.watch(auditProvider), _clock(ref)));
final gamificationRepositoryProvider =
    Provider((ref) => GamificationRepository(ref.watch(databaseProvider), _clock(ref)));
final adherenceRepositoryProvider =
    Provider((ref) => AdherenceRepository(ref.watch(databaseProvider), _clock(ref)));

final routineEngineProvider = Provider((ref) => RoutineEngine(
      routine: ref.watch(routineRepositoryProvider),
      wear: ref.watch(wearRepositoryProvider),
      appointments: ref.watch(appointmentRepositoryProvider),
      instructions: ref.watch(instructionRepositoryProvider),
      photos: ref.watch(photoRepositoryProvider),
      gamification: ref.watch(gamificationRepositoryProvider),
      now: _clock(ref),
      adherenceRepo: ref.watch(adherenceRepositoryProvider),
    ));

// ---------------- Preferências ----------------

class AppPrefs {
  const AppPrefs(this.raw);
  final Map<String, String> raw;

  ThemeMode get themeMode => switch (raw[SettingKeys.themeMode]) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };
  ThemeSeed get seed => ThemeSeed.byName(raw[SettingKeys.themeSeed]);
  bool get reduceMotion => raw.flag(SettingKeys.reduceMotion);
  bool get haptics => raw.flag(SettingKeys.haptics, fallback: true);
  bool get mascotEnabled => raw.flag(SettingKeys.mascotEnabled, fallback: true);
  bool get biometricLock => raw.flag(SettingKeys.biometricLock);
  int get autoLockMinutes => raw.integer(SettingKeys.autoLockMinutes, 5);
  bool get notificationsEnabled => raw.flag(SettingKeys.notifEnabled, fallback: true);
  int? get quietStart => int.tryParse(raw[SettingKeys.notifQuietStart] ?? '');
  int? get quietEnd => int.tryParse(raw[SettingKeys.notifQuietEnd] ?? '');
  bool get lockScreenDetails => raw.flag(SettingKeys.notifLockScreenDetails);
  bool categoryEnabled(String c) => raw.flag('${SettingKeys.notifCategoryPrefix}$c', fallback: true);
  int get photoEveryDays => raw.integer(SettingKeys.photoReminderDays, 0);
  bool get onboardingDone => raw.flag(SettingKeys.onboardingDone);
  String get mascotOutfit => raw[SettingKeys.mascotOutfit] ?? 'outfit_none';
  String get mascotAccessory => raw[SettingKeys.mascotAccessory] ?? 'acc_none';
  String get mascotScene => raw[SettingKeys.mascotScene] ?? 'scene_meadow';
}

final appSettingsProvider = StreamProvider<AppPrefs>(
    (ref) => ref.watch(settingsRepositoryProvider).watchAll().map(AppPrefs.new));

// ---------------- Estado observável ----------------

final profileProvider = StreamProvider<PatientProfile?>((ref) => ref.watch(profileRepositoryProvider).watchProfile());

final devicesProvider = StreamProvider<List<DeviceType>>((ref) => ref
    .watch(profileRepositoryProvider)
    .watchActiveDevices()
    .map((l) => l.map((d) => DeviceType.byName(d.type)).toList()));

final activePrescriptionsProvider =
    StreamProvider<List<Prescription>>((ref) => ref.watch(wearRepositoryProvider).watchActivePrescriptions());

/// Módulos de uso exibidos conforme o tratamento cadastrado.
final wearModulesProvider = Provider<Set<WearKind>>((ref) {
  final devices = ref.watch(devicesProvider).value ?? const [];
  final pres = ref.watch(activePrescriptionsProvider).value ?? const [];
  return relevantWearKinds(devices, withPrescription: pres.map((p) => WearKind.byName(p.kind)).toSet());
});

final openSessionsProvider =
    StreamProvider<List<WearSession>>((ref) => ref.watch(wearRepositoryProvider).watchOpenSessions());

final totalXpProvider = StreamProvider<int>((ref) => ref.watch(gamificationRepositoryProvider).watchTotalXp());

final levelProvider = Provider<LevelState>((ref) => levelFromTotalXp(ref.watch(totalXpProvider).value ?? 0));

final achievementsProvider =
    StreamProvider<List<UserAchievement>>((ref) => ref.watch(gamificationRepositoryProvider).watchAchievements());

final inventoryProvider = StreamProvider<Set<String>>((ref) => ref.watch(gamificationRepositoryProvider).watchInventory());

final unreadInstructionsProvider =
    StreamProvider<int>((ref) => ref.watch(instructionRepositoryProvider).watchUnreadCount());

final nextAppointmentProvider =
    StreamProvider<Appointment?>((ref) => ref.watch(appointmentRepositoryProvider).watchNext());

final routineItemsProvider = StreamProvider<List<RoutineItem>>((ref) => ref.watch(routineRepositoryProvider).watchItems());

/// Emite a chave do dia local e novamente a cada meia-noite, para que o painel
/// vire o dia mesmo com o app aberto.
final _dayRolloverProvider = StreamProvider<String>((ref) {
  final controller = StreamController<String>();
  Timer? timer;
  void schedule() {
    final now = ref.read(clockProvider)();
    if (!controller.isClosed) controller.add(dayKey(now));
    final next = DateTime(now.year, now.month, now.day + 1);
    timer = Timer(next.difference(now) + const Duration(seconds: 1), schedule);
  }

  schedule();
  ref.onDispose(() {
    timer?.cancel();
    controller.close();
  });
  return controller.stream;
});

/// "Pulso" para recalcular o painel quando algo relevante muda.
final _todayTriggerProvider = StreamProvider<int>((ref) {
  ref.watch(_dayRolloverProvider);
  final db = ref.watch(databaseProvider);
  return db
      .tableUpdates(TableUpdateQuery.onAllTables([
        db.taskCompletions,
        db.wearSessions,
        db.routineItems,
        db.prescriptions,
        db.appointments,
        db.instructions,
        db.xpTransactions,
        db.elasticReplacements,
        db.streakPauses,
        db.hygieneLogs,
      ]))
      .map((_) => DateTime.now().microsecondsSinceEpoch);
});

final todaySnapshotProvider = FutureProvider<DaySnapshot>((ref) async {
  ref.watch(_todayTriggerProvider);
  final now = ref.watch(clockProvider)();
  return ref.watch(routineEngineProvider).snapshot(now);
});

final hygieneStreakProvider = FutureProvider((ref) async {
  ref.watch(_todayTriggerProvider);
  return ref.watch(routineEngineProvider).hygieneStreak();
});

final weekSummaryProvider = FutureProvider<List<DaySnapshot>>((ref) async {
  ref.watch(_todayTriggerProvider);
  final now = ref.watch(clockProvider)();
  final engine = ref.watch(routineEngineProvider);
  return [
    for (var i = 6; i >= 0; i--) await engine.snapshot(DateTime(now.year, now.month, now.day - i)),
  ];
});

// ---------------- Adesão e Central de Elásticos ----------------

/// Adesão de hoje (recalcula a cada mudança relevante e na virada do dia).
final todayAdherenceProvider = FutureProvider<DayAdherence>((ref) async {
  ref.watch(_todayTriggerProvider);
  final now = ref.watch(clockProvider)();
  return ref.watch(routineEngineProvider).adherence.day(now);
});

/// Estado do cartão de trocas. A contagem regressiva na tela é só exibição;
/// a fonte da verdade são os horários persistidos.
final elasticStatusProvider = FutureProvider<ElasticScheduleStatus>((ref) async {
  ref.watch(_todayTriggerProvider);
  return ref.watch(routineEngineProvider).elasticStatus();
});

/// Desafio 7 Dias de Elásticos (semana atual, segunda a domingo).
final elasticWeekProvider = FutureProvider<WeeklyChallengeStatus>((ref) async {
  ref.watch(_todayTriggerProvider);
  final now = ref.watch(clockProvider)();
  final monday = ChallengeEngine.mondayOf(now);
  final days = await ref.watch(routineEngineProvider).adherence.range(monday, now);
  final byKey = {for (final d in days) dayKey(d.day): d.elastic};
  return ChallengeEngine.week(today: now, dayInput: (d) => byKey[dayKey(d)] ?? ChallengeDayInput(day: d));
});

/// Período do histórico de adesão (em dias).
final adherenceRangeProvider = FutureProvider.family<List<DayAdherence>, int>((ref, days) async {
  ref.watch(_todayTriggerProvider);
  final now = ref.watch(clockProvider)();
  return ref.watch(routineEngineProvider).adherence.range(DateTime(now.year, now.month, now.day - days + 1), now);
});

final inboxProvider = StreamProvider((ref) => ref.watch(adherenceRepositoryProvider).watchInbox());
final unreadInboxProvider = StreamProvider<int>((ref) => ref.watch(adherenceRepositoryProvider).watchUnreadCount());
