import 'package:drift/drift.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  PatientProfiles,
  TreatmentDevices,
  Prescriptions,
  WearSessions,
  ElasticReplacements,
  DeviceIncidents,
  HygieneLogs,
  RoutineItems,
  TaskCompletions,
  AlignerCycles,
  Instructions,
  InstructionAttachments,
  InstructionTemplates,
  Appointments,
  AppointmentHistory,
  DiscomfortLogs,
  DiscomfortAttachments,
  ProgressPhotos,
  TreatmentStages,
  XpTransactions,
  UserAchievements,
  StreakPauses,
  UserInventory,
  AppSettings,
  NotificationHistory,
  ConsentRecords,
  AuditLogs,
  SyncQueue,
  Reports,
  ReportShares,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Incrementar a cada alteração de esquema e adicionar o passo em
  /// [migration]. Os esquemas exportados ficam em `drift_schemas/`.
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createIndexes();
        },
        onUpgrade: (m, from, to) async {
          // Migrações versionadas futuras: `if (from < 2) { ... }`.
          // Nunca apagar tabelas com dados do paciente em uma atualização.
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  Future<void> _createIndexes() async {
    const stmts = [
      'CREATE INDEX IF NOT EXISTS idx_wear_kind_start ON wear_sessions (kind, start_at)',
      'CREATE INDEX IF NOT EXISTS idx_hygiene_at ON hygiene_logs (at)',
      'CREATE INDEX IF NOT EXISTS idx_completion_day ON task_completions (day_key)',
      'CREATE INDEX IF NOT EXISTS idx_appointments_start ON appointments (start_at)',
      'CREATE INDEX IF NOT EXISTS idx_discomfort_at ON discomfort_logs (at)',
      'CREATE INDEX IF NOT EXISTS idx_photos_taken ON progress_photos (taken_at)',
      'CREATE INDEX IF NOT EXISTS idx_xp_at ON xp_transactions (at)',
      'CREATE INDEX IF NOT EXISTS idx_prescription_series ON prescriptions (series_id, version)',
      'CREATE INDEX IF NOT EXISTS idx_sync_next ON sync_queue (next_attempt_at)',
    ];
    for (final s in stmts) {
      await customStatement(s);
    }
  }
}
