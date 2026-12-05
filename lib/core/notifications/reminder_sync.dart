import 'dart:async';
import 'package:drift/drift.dart' show TableUpdateQuery;

import '../../features/calendar/data/appointment_repository.dart';
import '../../features/evolution/data/photo_repository.dart';
import '../../features/hygiene/data/routine_repository.dart';
import '../../features/adherence/data/adherence_service.dart';
import '../../features/elastics/domain/elastic_schedule_engine.dart';
import '../../features/wear/data/wear_repository.dart';
import '../../features/wear/domain/incidents.dart';
import '../../features/wear/domain/wear_calculator.dart';
import '../database/app_database.dart';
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
          db.deviceIncidents,
          db.appSettings,
          db.progressPhotos,
          db.securityPreferences,
        ]))
        .listen((_) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 800), () => resync());
    });
  }

  Future<int>? _inFlight;
  bool _again = false;

  /// Reagenda os lembretes. Chamadas concorrentes são serializadas para que
  /// `cancelAll` + novos agendamentos nunca se intercalem.
  Future<int> resync() {
    final running = _inFlight;
    if (running != null) {
      _again = true;
      return running;
    }
    final f = () async {
      try {
        var n = await _resync();
        while (_again) {
          _again = false;
          n = await _resync();
        }
        return n;
      } finally {
        _inFlight = null;
      }
    }();
    return _inFlight = f;
  }

  Future<int> _resync() async {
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
    final pres = WearRepository.prescriptionForDay(await wear.allPrescriptions(), WearKind.elastics, n);
    final last = await wear.lastReplacement();
    final from = DateTime(n.year, n.month, n.day - 1);
    final recent = await wear.replacements(from, n.add(const Duration(days: 2)));
    final acks = (await wear.incidents(from, n.add(const Duration(days: 2))))
        .where((i) => i.deviceKind == WearKind.elastics.name && i.kind == justifiedChangeKind)
        .map((i) => i.at.toLocal())
        .toList();
    final upcoming = ElasticScheduleEngine.upcoming(
      plan: elasticPlanFor(pres),
      changes: {...recent.map((r) => r.at.toLocal()), if (last != null) last.at.toLocal()}.toList(),
      acknowledged: acks,
      now: n,
    );
    final allPhotos = await photos.all();
    // Sem fotos, a âncora é a criação do perfil (estável). Usar "agora"
    // empurraria o lembrete para frente a cada abertura do app.
    final profileCreated = (await db.select(db.patientProfiles).getSingleOrNull())?.createdAt;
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
      elasticUpcoming: upcoming.map((u) => u.at).toList(),
      lastPhoto: allPhotos.isEmpty ? profileCreated?.toLocal() : allPhotos.last.takenAt.toLocal(),
    );
    // Notificações discretas por padrão (Segurança e acesso).
    final security = await db.select(db.securityPreferences).get();
    final hide = security.isEmpty || security.first.hideNotificationContent;
    final count = await service.applyPlan(hide ? plan.map(discreet).toList() : plan,
        lockScreenDetails: s.flag(SettingKeys.notifLockScreenDetails));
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
