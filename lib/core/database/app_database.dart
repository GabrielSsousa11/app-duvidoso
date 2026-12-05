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
  SecurityPreferences,
  SecurityEvents,
  DailyAdherenceRecords,
  ChallengeProgress,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Incrementar a cada alteração de esquema e adicionar o passo em
  /// [migration]. Os esquemas exportados ficam em `drift_schemas/`.
  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createIndexes();
        },
        onUpgrade: (m, from, to) async {
          // Nunca apagar tabelas com dados do paciente em uma atualização.
          if (from < 2) {
            // v2: Central de Segurança. Só cria tabelas novas; as
            // preferências antigas (security.*) são migradas pelo
            // SecurityPreferencesRepository na primeira leitura.
            await m.createTable(securityPreferences);
            await m.createTable(securityEvents);
          }
          if (from < 3) {
            // v3: Central de Elásticos e Adesão. Apenas colunas anuláveis/com
            // padrão e tabelas novas — nenhum dado existente é alterado.
            for (final c in [
              prescriptions.elasticType,
              prescriptions.elasticClass,
              prescriptions.elasticSize,
              prescriptions.elasticForce,
              prescriptions.positioning,
              prescriptions.changeProtocol,
              prescriptions.changeSlots,
              prescriptions.changesPerDay,
              prescriptions.status,
              prescriptions.endDate,
            ]) {
              await _addColumnIfMissing(m, prescriptions, c);
            }
            for (final c in [
              elasticReplacements.origin,
              elasticReplacements.xpKey,
              elasticReplacements.prescriptionId,
              elasticReplacements.deletedAt,
            ]) {
              await _addColumnIfMissing(m, elasticReplacements, c);
            }
            for (final c in [notificationHistory.body, notificationHistory.route, notificationHistory.readAt]) {
              await _addColumnIfMissing(m, notificationHistory, c);
            }
            for (final t in <TableInfo>[dailyAdherenceRecords, challengeProgress]) {
              if (!await _tableExists(t.actualTableName)) await m.createTable(t);
            }
          }
          await _createIndexes();
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Migrações idempotentes: uma atualização interrompida pode ser repetida
  /// sem erro e sem tocar nos dados existentes.
  Future<void> _addColumnIfMissing(Migrator m, TableInfo table, GeneratedColumn column) async {
    final cols = await customSelect('PRAGMA table_info("${table.actualTableName}")').get();
    if (cols.any((r) => r.read<String>('name') == column.name)) return;
    await m.addColumn(table, column);
  }

  Future<bool> _tableExists(String name) async =>
      (await customSelect("SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?",
              variables: [Variable.withString(name)])
          .get())
      .isNotEmpty;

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
      'CREATE INDEX IF NOT EXISTS idx_security_events_at ON security_events (created_at)',
      'CREATE INDEX IF NOT EXISTS idx_elastic_replacements_at ON elastic_replacements (at)',
      'CREATE INDEX IF NOT EXISTS idx_adherence_day ON daily_adherence_records (day_key)',
    ];
    for (final s in stmts) {
      await customStatement(s);
    }
  }
}
