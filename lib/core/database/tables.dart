import 'package:drift/drift.dart';

/// Colunas comuns: UUID v4 como chave primária e timestamps em UTC.
mixin _Id on Table {
  TextColumn get id => text()();
  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('PatientProfile')
class PatientProfiles extends Table with _Id {
  TextColumn get displayName => text().withLength(min: 1, max: 60)();
  TextColumn get ageRange => text()(); // child | teen | adult
  DateTimeColumn get treatmentStart => dateTime().nullable()();
  TextColumn get orthodontistName => text().nullable()();
  TextColumn get clinicName => text().nullable()();
  IntColumn get wakeMinutes => integer().withDefault(const Constant(420))();
  IntColumn get sleepMinutes => integer().withDefault(const Constant(1380))();
  TextColumn get avatarIcon => text().withDefault(const Constant('smile'))();
  IntColumn get avatarColor => integer().withDefault(const Constant(0xFF289775))();
  TextColumn get photoPath => text().nullable()();
  BoolColumn get guardianConsent => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

@DataClassName('TreatmentDevice')
class TreatmentDevices extends Table with _Id {
  TextColumn get type => text()(); // DeviceType.name
  TextColumn get label => text().nullable()();
  DateTimeColumn get startDate => dateTime().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
}

/// Prescrições versionadas: cada alteração cria nova linha com o mesmo
/// [seriesId] e versão incrementada; a anterior recebe [supersededAt].
@DataClassName('Prescription')
class Prescriptions extends Table with _Id {
  TextColumn get seriesId => text()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get kind => text()(); // WearKind.name
  RealColumn get hoursPerDay => real().nullable()();
  RealColumn get changeEveryHours => real().nullable()();
  TextColumn get wearPeriod => text().nullable()(); // day | night | full
  TextColumn get scheduleNote => text().nullable()();
  DateTimeColumn get startDate => dateTime().nullable()();
  DateTimeColumn get reviewDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get source => text()(); // patient_entered | professional_in_person | professional_remote
  TextColumn get authorName => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get supersededAt => dateTime().nullable()();
  // v3 — detalhes dos elásticos e protocolo de troca (todos opcionais:
  // só existem se foram informados/orientados).
  TextColumn get elasticType => text().nullable()(); // ex.: intermaxilar
  TextColumn get elasticClass => text().nullable()(); // ex.: Classe II
  TextColumn get elasticSize => text().nullable()(); // ex.: 1/4"
  TextColumn get elasticForce => text().nullable()(); // ex.: Médio
  TextColumn get positioning => text().nullable()();
  TextColumn get changeProtocol => text().nullable()(); // interval | times | moments | free
  TextColumn get changeSlots => text().nullable()(); // "rótulo@minutos;..." (times/moments)
  IntColumn get changesPerDay => integer().nullable()();
  TextColumn get status => text().withDefault(const Constant('active'))(); // active | paused | suspended | completed
  DateTimeColumn get endDate => dateTime().nullable()();
}

/// Sessões de uso unificadas (elásticos, contenção, aparelho móvel, alinhadores).
@DataClassName('WearSession')
class WearSessions extends Table with _Id {
  TextColumn get kind => text()();
  DateTimeColumn get startAt => dateTime()();
  DateTimeColumn get endAt => dateTime().nullable()();
  TextColumn get note => text().nullable()();
  TextColumn get origin => text().withDefault(const Constant('timer'))(); // timer | manual | correction
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get editedAt => dateTime().nullable()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
}

@DataClassName('ElasticReplacement')
class ElasticReplacements extends Table with _Id {
  DateTimeColumn get at => dateTime()();
  TextColumn get note => text().nullable()();
  // v3
  TextColumn get origin => text().withDefault(const Constant('button'))(); // button | notification | routine | manual
  TextColumn get xpKey => text().nullable()(); // chave de XP concedida (para desfazer)
  TextColumn get prescriptionId => text().nullable()(); // versão vigente no registro
  DateTimeColumn get deletedAt => dateTime().nullable()();
}

/// Ocorrências: esquecimento, perda, quebra, problema.
@DataClassName('DeviceIncident')
class DeviceIncidents extends Table with _Id {
  TextColumn get deviceKind => text()();
  TextColumn get kind => text()(); // forgot | lost | broken | problem
  DateTimeColumn get at => dateTime()();
  TextColumn get note => text().nullable()();
}

@DataClassName('HygieneLog')
class HygieneLogs extends Table with _Id {
  TextColumn get type => text()(); // RoutineKind.name (higiene)
  DateTimeColumn get at => dateTime()();
  IntColumn get durationSeconds => integer().nullable()();
  TextColumn get routineItemId => text().nullable()();
  TextColumn get method => text().withDefault(const Constant('manual'))(); // timer | manual
  DateTimeColumn get deletedAt => dateTime().nullable()();
}

/// Definição dos itens da rotina (base das missões diárias).
@DataClassName('RoutineItem')
class RoutineItems extends Table with _Id {
  TextColumn get kind => text()();
  TextColumn get title => text().withLength(min: 1, max: 80)();
  IntColumn get minutesOfDay => integer().nullable()();
  IntColumn get daysMask => integer().withDefault(const Constant(0x7F))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  BoolColumn get remind => boolean().withDefault(const Constant(true))();
  TextColumn get origin => text().withDefault(const Constant('personal'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('TaskCompletion')
class TaskCompletions extends Table with _Id {
  TextColumn get taskKey => text()();
  TextColumn get dayKey => text()();
  TextColumn get status => text()(); // done | justified
  TextColumn get justification => text().nullable()();
  DateTimeColumn get completedAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {taskKey, dayKey},
      ];
}

@DataClassName('AlignerCycle')
class AlignerCycles extends Table with _Id {
  IntColumn get number => integer()();
  IntColumn get total => integer().nullable()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get plannedChangeDate => dateTime().nullable()();
  DateTimeColumn get confirmedChangeAt => dateTime().nullable()();
  TextColumn get note => text().nullable()();
}

@DataClassName('Instruction')
class Instructions extends Table with _Id {
  TextColumn get seriesId => text()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get title => text().withLength(min: 1, max: 120)();
  TextColumn get body => text()();
  TextColumn get category => text()();
  IntColumn get priority => integer().withDefault(const Constant(1))(); // 0 baixa, 1 normal, 2 alta
  DateTimeColumn get startDate => dateTime().nullable()();
  DateTimeColumn get endDate => dateTime().nullable()();
  TextColumn get frequency => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('new'))(); // new | viewed | following | closed
  TextColumn get authorName => text().nullable()();
  TextColumn get source => text()(); // patient_entered | professional_in_person | professional_remote
  TextColumn get appointmentId => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get readAt => dateTime().nullable()();
  DateTimeColumn get supersededAt => dateTime().nullable()();
}

@DataClassName('InstructionAttachment')
class InstructionAttachments extends Table with _Id {
  TextColumn get instructionId => text().references(Instructions, #id)();
  TextColumn get filePath => text()(); // arquivo criptografado
  TextColumn get mimeType => text()();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('InstructionTemplate')
class InstructionTemplates extends Table with _Id {
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get category => text()();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('Appointment')
class Appointments extends Table with _Id {
  TextColumn get type => text()(); // maintenance | return | evaluation | installation | removal | other
  DateTimeColumn get startAt => dateTime()();
  IntColumn get durationMinutes => integer().withDefault(const Constant(30))();
  TextColumn get professional => text().nullable()();
  TextColumn get clinic => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('scheduled'))(); // scheduled | attended | missed | cancelled
  BoolColumn get confirmedByClinic => boolean().withDefault(const Constant(false))();
  TextColumn get reminderOffsets => text().withDefault(const Constant('1440,120'))(); // minutos, CSV
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

@DataClassName('AppointmentHistoryEntry')
class AppointmentHistory extends Table with _Id {
  TextColumn get appointmentId => text().references(Appointments, #id, onDelete: KeyAction.cascade)();
  TextColumn get change => text()();
  DateTimeColumn get previousStartAt => dateTime().nullable()();
  DateTimeColumn get at => dateTime()();
}

@DataClassName('DiscomfortLog')
class DiscomfortLogs extends Table with _Id {
  DateTimeColumn get at => dateTime()();
  // ignore: recursive_getters
  IntColumn get intensity => integer().check(intensity.isBetweenValues(0, 10))();
  TextColumn get regions => text().withDefault(const Constant(''))(); // CSV
  TextColumn get symptoms => text().withDefault(const Constant(''))(); // CSV
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('DiscomfortAttachment')
class DiscomfortAttachments extends Table with _Id {
  TextColumn get logId => text().references(DiscomfortLogs, #id, onDelete: KeyAction.cascade)();
  TextColumn get filePath => text()();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('ProgressPhoto')
class ProgressPhotos extends Table with _Id {
  DateTimeColumn get takenAt => dateTime()();
  TextColumn get angle => text()(); // front | right | left | smile | other
  TextColumn get filePath => text()(); // arquivo criptografado (AES-GCM)
  TextColumn get stageId => text().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('TreatmentStage')
class TreatmentStages extends Table with _Id {
  TextColumn get name => text().withLength(min: 1, max: 80)();
  IntColumn get sortOrder => integer()();
  DateTimeColumn get startedAt => dateTime().nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isMilestone => boolean().withDefault(const Constant(false))();
  TextColumn get estimate => text().nullable()(); // estimativa informada pelo profissional
  TextColumn get source => text().withDefault(const Constant('template'))();
}

/// Livro-razão de XP. [idempotencyKey] único impede duplicidade.
@DataClassName('XpTransaction')
class XpTransactions extends Table with _Id {
  TextColumn get idempotencyKey => text().unique()();
  IntColumn get amount => integer()();
  TextColumn get reason => text()();
  DateTimeColumn get at => dateTime()();
}

@DataClassName('UserAchievement')
class UserAchievements extends Table {
  TextColumn get achievementId => text()();
  DateTimeColumn get unlockedAt => dateTime()();
  BoolColumn get seen => boolean().withDefault(const Constant(false))();
  @override
  Set<Column<Object>> get primaryKey => {achievementId};
}

@DataClassName('StreakPause')
class StreakPauses extends Table with _Id {
  TextColumn get startDay => text()();
  TextColumn get endDay => text().nullable()();
  TextColumn get reason => text()();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('InventoryItem')
class UserInventory extends Table {
  TextColumn get itemId => text()();
  DateTimeColumn get unlockedAt => dateTime()();
  @override
  Set<Column<Object>> get primaryKey => {itemId};
}

@DataClassName('AppSetting')
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DataClassName('NotificationRecord')
class NotificationHistory extends Table with _Id {
  IntColumn get notificationId => integer()();
  TextColumn get kind => text()();
  TextColumn get title => text()();
  DateTimeColumn get scheduledFor => dateTime().nullable()();
  TextColumn get event => text()(); // scheduled | shown | action | snoozed | inbox
  DateTimeColumn get createdAt => dateTime()();
  // v3 — central de notificações no app (texto genérico, sem dados clínicos).
  TextColumn get body => text().nullable()();
  TextColumn get route => text().nullable()();
  DateTimeColumn get readAt => dateTime().nullable()();
}

/// v3 — adesão diária consolidada por categoria. Guarda a meta e a versão da
/// prescrição usadas no cálculo, para que mudanças futuras não sejam retroativas.
@DataClassName('DailyAdherenceRecord')
class DailyAdherenceRecords extends Table with _Id {
  TextColumn get dayKey => text()();
  TextColumn get category => text()(); // AdherenceCategory.name
  TextColumn get goalState => text()(); // GoalState.name
  RealColumn get goalValue => real().nullable()();
  RealColumn get registeredValue => real().nullable()();
  RealColumn get percent => real().nullable()();
  TextColumn get goalVersionId => text().nullable()();
  BoolColumn get hasRecords => boolean().withDefault(const Constant(false))();
  BoolColumn get finalized => boolean().withDefault(const Constant(false))();
  DateTimeColumn get computedAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {dayKey, category},
      ];
}

/// v3 — progresso de desafios (ex.: 7 dias de elásticos).
@DataClassName('ChallengeProgressRecord')
class ChallengeProgress extends Table with _Id {
  TextColumn get challengeId => text()(); // elastic7 | elastic30
  TextColumn get periodKey => text()(); // semana ISO ou início da sequência
  TextColumn get startDay => text()();
  TextColumn get endDay => text()();
  IntColumn get daysMet => integer().withDefault(const Constant(0))();
  IntColumn get daysRequired => integer()();
  TextColumn get status => text()(); // active | completed | expired
  DateTimeColumn get completedAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {challengeId, periodKey},
      ];
}

@DataClassName('ConsentRecord')
class ConsentRecords extends Table with _Id {
  TextColumn get consentType => text()();
  TextColumn get documentVersion => text()();
  BoolColumn get granted => boolean()();
  DateTimeColumn get at => dateTime()();
}

@DataClassName('AuditLog')
class AuditLogs extends Table with _Id {
  DateTimeColumn get at => dateTime()();
  TextColumn get action => text()();
  TextColumn get entity => text()();
  TextColumn get entityId => text().nullable()();
  TextColumn get detail => text().nullable()(); // nunca dados clínicos
}

@DataClassName('SyncQueueEntry')
class SyncQueue extends Table with _Id {
  TextColumn get entity => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()(); // upsert | delete
  TextColumn get payload => text()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextAttemptAt => dateTime()();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('ReportRecord')
class Reports extends Table with _Id {
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get periodStart => dateTime()();
  DateTimeColumn get periodEnd => dateTime()();
  TextColumn get sections => text()();
  TextColumn get filePath => text().nullable()();
}

@DataClassName('ReportShare')
class ReportShares extends Table with _Id {
  TextColumn get reportId => text().references(Reports, #id, onDelete: KeyAction.cascade)();
  TextColumn get channel => text()(); // native_share | email | whatsapp | internal
  DateTimeColumn get at => dateTime()();
}

/// Preferências de segurança e acesso (uma linha por usuário local).
/// Nunca contém PIN, senha, código de recuperação ou dado biométrico: os
/// verificadores ficam no cofre do sistema (Keystore/Keychain).
@DataClassName('SecurityPreferenceRow')
class SecurityPreferences extends Table {
  TextColumn get userId => text()();
  BoolColumn get appLockEnabled => boolean().withDefault(const Constant(false))();
  TextColumn get authenticationMethod => text().withDefault(const Constant('none'))(); // biometric | pin | password | device | none
  BoolColumn get biometricEnabled => boolean().withDefault(const Constant(false))();
  TextColumn get fallbackMethod => text().nullable()(); // pin | password | device
  IntColumn get autoLockSeconds => integer().withDefault(const Constant(0))();
  BoolColumn get protectRecentApps => boolean().withDefault(const Constant(true))();
  BoolColumn get protectSensitiveScreens => boolean().withDefault(const Constant(true))();
  BoolColumn get hideNotificationContent => boolean().withDefault(const Constant(true))();
  BoolColumn get allowDeviceRecovery => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  @override
  Set<Column<Object>> get primaryKey => {userId};
}

/// Histórico local de eventos de acesso (retenção limitada). Sem credenciais.
@DataClassName('SecurityEvent')
class SecurityEvents extends Table with _Id {
  TextColumn get userId => text()();
  TextColumn get eventType => text()(); // SecurityEventType.name
  TextColumn get authenticationMethod => text().nullable()(); // AuthMethodUsed.name
  BoolColumn get success => boolean()();
  DateTimeColumn get createdAt => dateTime()();
}
