import 'dart:async';
import 'package:drift/drift.dart' show TableUpdateQuery;

import '../../features/calendar/data/appointment_repository.dart';
import '../../features/evolution/data/photo_repository.dart';
import '../../features/hygiene/data/routine_repository.dart';
import '../../features/wear/data/wear_repository.dart';
import '../../features/wear/domain/wear_calculator.dart';
import '../database/app_database.dart';
import '../providers.dart';
import '../settings/settings_repository.dart';
import 'notification_service.dart';
import 'reminder_planner.dart';

/// Recalcula e reaplica os lembretes locais sempre que rotina, prescrições,
/// consultas ou preferências mudam (com debounce), na abertura do app e
/// quando o fuso horário muda.
class ReminderSync {
  ReminderSync({
    required this.db,
    required this.service,
    required this.routine,
    required this.wear,
    required this.appointments,
    required this.photos,
    required this.settings,
    required this.now,
  });
  final AppDatabase db;
  final NotificationService service;
  final RoutineRepository routine;
  final WearRepository wear;
  final AppointmentRepository appointments;
  final PhotoRepository photos;
  final SettingsRepository settings;
  final DateTime Function() now;
  StreamSubscription<void>? _sub;
  Timer? _debounce;

  void start() {
    _sub = db
        .tableUpdates(TableUpdateQuery.onAllTables([
          db.routineItems,
          db.prescriptions,
          db.appointments,
          db.elasticReplacements,
          db.appSettings,
          db.progressPhotos,
        ]))
        .listen((_) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 800), () => resync());
    });
  }

  Future<int> resync() async {
    final s = await settings.getAll();
    final prefs = ReminderPrefs(
      enabled: s.flag(SettingKeys.notifEnabled, fallback: true),
      quietStart: int.tryParse(s[SettingKeys.notifQuietStart] ?? ''),
      quietEnd: int.tryParse(s[SettingKeys.notifQuietEnd] ?? ''),
      disabledCategories: {
        for (final c in ReminderCategory.values)
          if (!s.flag('${SettingKeys.notifCategoryPrefix}${c.name}', fallback: true)) c,
      },
      photoEveryDays: s.integer(SettingKeys.photoReminderDays, 0),
    );
    final n = now();
    final items = await routine.items();
    final appts = (await appointments.all()).where((a) => a.status == 'scheduled' && a.startAt.isAfter(n.toUtc()));
    final pres = (await wear.allPrescriptions())
        .where((p) => p.kind == WearKind.elastics.name && p.supersededAt == null)
        .firstOrNull;
    final last = await wear.lastReplacement();
    final allPhotos = await photos.all();
    final plan = planReminders(
      now: n,
      prefs: prefs,
      routine: [
        for (final r in items)
          ReminderRoutineInput(
            id: r.id,
            kind: r.kind,
            title: r.title,
            minutesOfDay: r.minutesOfDay,
            daysMask: r.daysMask,
            remind: r.remind,
            enabled: r.enabled,
          ),
      ],
      appointments: [
        for (final a in appts)
          ReminderAppointmentInput(
            id: a.id,
            startAt: a.startAt.toLocal(),
            label: appointmentTypes[a.type] ?? 'Consulta',
            offsetsMinutes: a.reminderOffsets.split(',').map(int.tryParse).whereType<int>().toList(),
          ),
      ],
      lastElasticChange: last?.at.toLocal(),
      elasticChangeEveryHours: pres?.changeEveryHours,
      lastPhoto: allPhotos.isEmpty ? null : allPhotos.last.takenAt.toLocal(),
    );
    final count = await service.applyPlan(plan, lockScreenDetails: s.flag(SettingKeys.notifLockScreenDetails));
    await db.into(db.notificationHistory).insert(NotificationHistoryCompanion.insert(
          id: newId(),
          notificationId: 0,
          kind: 'resync',
          title: '$count lembretes agendados',
          event: 'scheduled',
          createdAt: n.toUtc(),
        ));
    return count;
  }

  /// Chamado ao retomar o app: reagenda se o fuso mudou.
  Future<void> onResume() async {
    if (await service.refreshTimezone()) await resync();
  }

  void dispose() {
    _debounce?.cancel();
    _sub?.cancel();
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
