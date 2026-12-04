import 'package:drift/drift.dart';

import '../../../core/audit.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/utils/time_utils.dart';
import '../domain/wear_calculator.dart';

/// Origem de uma prescrição registrada.
abstract final class PrescriptionSource {
  /// Paciente transcreveu a orientação recebida do ortodontista.
  static const patientEntered = 'patient_entered';
  /// Ortodontista registrou presencialmente no aparelho do paciente.
  static const professionalInPerson = 'professional_in_person';
  /// Ortodontista verificado, via portal sincronizado.
  static const professionalRemote = 'professional_remote';

  static String label(String s) => switch (s) {
        professionalInPerson => 'Registrada pelo ortodontista no consultório',
        professionalRemote => 'Enviada pelo ortodontista vinculado',
        _ => 'Informada pelo paciente conforme orientação recebida',
      };
}

class WearRepository {
  WearRepository(this._db, this._audit, this._now);
  final AppDatabase _db;
  final AuditLogger _audit;
  final DateTime Function() _now;

  // ---------- Prescrições (versionadas) ----------

  Stream<Prescription?> watchActivePrescription(WearKind kind) => (_db.select(_db.prescriptions)
        ..where((t) => t.kind.equals(kind.name) & t.supersededAt.isNull())
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
        ..limit(1))
      .watchSingleOrNull();

  Stream<List<Prescription>> watchActivePrescriptions() =>
      (_db.select(_db.prescriptions)..where((t) => t.supersededAt.isNull())).watch();

  Future<List<Prescription>> allPrescriptions() => (_db.select(_db.prescriptions)
        ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
      .get();

  Stream<List<Prescription>> watchHistory(WearKind kind) => (_db.select(_db.prescriptions)
        ..where((t) => t.kind.equals(kind.name))
        ..orderBy([(t) => OrderingTerm.desc(t.version)]))
      .watch();

  /// Salva uma nova versão; a anterior é preservada no histórico.
  /// Prescrições profissionais remotas não podem ser sobrescritas por
  /// edições locais do paciente.
  Future<void> savePrescription({
    required WearKind kind,
    double? hoursPerDay,
    double? changeEveryHours,
    String? wearPeriod,
    String? scheduleNote,
    DateTime? startDate,
    DateTime? reviewDate,
    String? notes,
    String source = PrescriptionSource.patientEntered,
    String? authorName,
  }) async {
    if (hoursPerDay != null && (hoursPerDay <= 0 || hoursPerDay > 24)) {
      throw ArgumentError('Horas por dia devem estar entre 0 e 24.');
    }
    if (changeEveryHours != null && changeEveryHours <= 0) {
      throw ArgumentError('Frequência de troca inválida.');
    }
    await _db.transaction(() async {
      final now = _now().toUtc();
      final current = await (_db.select(_db.prescriptions)
            ..where((t) => t.kind.equals(kind.name) & t.supersededAt.isNull()))
          .getSingleOrNull();
      if (current != null &&
          current.source == PrescriptionSource.professionalRemote &&
          source == PrescriptionSource.patientEntered) {
        throw StateError(
            'Esta prescrição foi enviada pelo ortodontista e só pode ser alterada por ele.');
      }
      if (current != null) {
        // A versão anterior continua valendo até a nova entrar em vigor
        // (início no futuro não pode deixar dias sem meta).
        final effective = (startDate != null && startDate.toUtc().isAfter(now)) ? startDate.toUtc() : now;
        await (_db.update(_db.prescriptions)..where((t) => t.id.equals(current.id)))
            .write(PrescriptionsCompanion(supersededAt: Value(effective)));
      }
      await _db.into(_db.prescriptions).insert(PrescriptionsCompanion.insert(
            id: newId(),
            seriesId: current?.seriesId ?? newId(),
            version: Value((current?.version ?? 0) + 1),
            kind: kind.name,
            hoursPerDay: Value(hoursPerDay),
            changeEveryHours: Value(changeEveryHours),
            wearPeriod: Value(wearPeriod),
            scheduleNote: Value(scheduleNote),
            startDate: Value(startDate?.toUtc()),
            reviewDate: Value(reviewDate?.toUtc()),
            notes: Value(notes),
            source: source,
            authorName: Value(authorName),
            createdAt: now,
          ));
    });
    await _audit.log('prescription.save', 'prescriptions', detail: kind.name);
  }

  /// Meta vigente em um dia, considerando o histórico de versões. Cada
  /// versão vale a partir da data de início informada (ou do registro).
  static double? targetForDay(List<Prescription> history, WearKind kind, DateTime day) {
    final end = localDayInterval(day).end;
    Prescription? best;
    for (final p in history.where((p) => p.kind == kind.name)) {
      // `end` é exclusivo (00:00 do dia seguinte): início nesse instante vale só a partir de amanhã.
      if (!(p.startDate ?? p.createdAt).isBefore(end)) continue;
      if (p.supersededAt != null && !p.supersededAt!.isAfter(localDayInterval(day).start)) continue;
      if (best == null || p.version > best.version) best = p;
    }
    return best?.hoursPerDay;
  }

  // ---------- Sessões ----------

  Stream<WearSession?> watchOpenSession(WearKind kind) => (_db.select(_db.wearSessions)
        ..where((t) => t.kind.equals(kind.name) & t.endAt.isNull() & t.deletedAt.isNull())
        ..limit(1))
      .watchSingleOrNull();

  Stream<List<WearSession>> watchOpenSessions() => (_db.select(_db.wearSessions)
        ..where((t) => t.endAt.isNull() & t.deletedAt.isNull()))
      .watch();

  Stream<List<WearSession>> watchSessions(WearKind kind, DateTime from, DateTime to) =>
      _sessionsQuery(kind, from, to).watch();

  Future<List<WearSession>> sessions(WearKind? kind, DateTime from, DateTime to) =>
      _sessionsQuery(kind, from, to).get();

  SimpleSelectStatement<$WearSessionsTable, WearSession> _sessionsQuery(
      WearKind? kind, DateTime from, DateTime to) {
    // Inclui sessões que começaram antes da janela mas a atravessam.
    return _db.select(_db.wearSessions)
      ..where((t) =>
          (kind == null ? const Constant(true) : t.kind.equals(kind.name)) &
          t.deletedAt.isNull() &
          t.startAt.isSmallerThanValue(to.toUtc()) &
          (t.endAt.isNull() | t.endAt.isBiggerThanValue(from.toUtc())))
      ..orderBy([(t) => OrderingTerm.desc(t.startAt)]);
  }

  /// Inicia o cronômetro. Se já houver sessão aberta, retorna-a (evita
  /// sessões duplicadas por toques repetidos).
  Future<String> start(WearKind kind) async {
    return _db.transaction(() async {
      final open = await (_db.select(_db.wearSessions)
            ..where((t) => t.kind.equals(kind.name) & t.endAt.isNull() & t.deletedAt.isNull()))
          .get();
      if (open.isNotEmpty) return open.first.id;
      final id = newId();
      final now = _now().toUtc();
      await _db.into(_db.wearSessions).insert(WearSessionsCompanion.insert(
            id: id, kind: kind.name, startAt: now, createdAt: now));
      return id;
    });
  }

  /// Pausa/finaliza: fecha a sessão aberta. Retomar = iniciar nova sessão.
  Future<void> stop(WearKind kind) async {
    final now = _now().toUtc();
    await (_db.update(_db.wearSessions)
          ..where((t) => t.kind.equals(kind.name) & t.endAt.isNull() & t.deletedAt.isNull()))
        .write(WearSessionsCompanion(endAt: Value(now)));
  }

  Future<void> addManual(WearKind kind, DateTime start, DateTime end, {String? note}) async {
    final err = validateSpan(start, end, now: _now());
    if (err != null) throw ArgumentError(err);
    await _db.into(_db.wearSessions).insert(WearSessionsCompanion.insert(
          id: newId(),
          kind: kind.name,
          startAt: start.toUtc(),
          endAt: Value(end.toUtc()),
          note: Value(note),
          origin: const Value('manual'),
          createdAt: _now().toUtc(),
        ));
    await _audit.log('wear.manual', 'wear_sessions', detail: kind.name);
  }

  Future<void> correct(String id, DateTime start, DateTime? end) async {
    final err = validateSpan(start, end, now: _now());
    if (err != null) throw ArgumentError(err);
    await (_db.update(_db.wearSessions)..where((t) => t.id.equals(id))).write(WearSessionsCompanion(
      startAt: Value(start.toUtc()),
      endAt: Value(end?.toUtc()),
      editedAt: Value(_now().toUtc()),
      origin: const Value('correction'),
    ));
    await _audit.log('wear.correct', 'wear_sessions', entityId: id);
  }

  Future<void> remove(String id) async {
    await (_db.update(_db.wearSessions)..where((t) => t.id.equals(id)))
        .write(WearSessionsCompanion(deletedAt: Value(_now().toUtc())));
    await _audit.log('wear.delete', 'wear_sessions', entityId: id);
  }

  // ---------- Trocas de elásticos ----------

  Future<void> logElasticReplacement({String? note}) => _db.into(_db.elasticReplacements).insert(
      ElasticReplacementsCompanion.insert(id: newId(), at: _now().toUtc(), note: Value(note)));

  Stream<List<ElasticReplacement>> watchReplacements(DateTime from) => (_db.select(_db.elasticReplacements)
        ..where((t) => t.at.isBiggerOrEqualValue(from.toUtc()))
        ..orderBy([(t) => OrderingTerm.desc(t.at)]))
      .watch();

  Future<List<ElasticReplacement>> replacements(DateTime from, DateTime to) => (_db.select(_db.elasticReplacements)
        ..where((t) => t.at.isBetweenValues(from.toUtc(), to.toUtc())))
      .get();

  Future<ElasticReplacement?> lastReplacement() => (_db.select(_db.elasticReplacements)
        ..orderBy([(t) => OrderingTerm.desc(t.at)])
        ..limit(1))
      .getSingleOrNull();

  // ---------- Ocorrências ----------

  Future<void> logIncident(WearKind deviceKind, String kind, {String? note, DateTime? at}) =>
      _db.into(_db.deviceIncidents).insert(DeviceIncidentsCompanion.insert(
            id: newId(),
            deviceKind: deviceKind.name,
            kind: kind,
            at: (at ?? _now()).toUtc(),
            note: Value(note),
          ));

  Stream<List<DeviceIncident>> watchIncidents(WearKind deviceKind) => (_db.select(_db.deviceIncidents)
        ..where((t) => t.deviceKind.equals(deviceKind.name))
        ..orderBy([(t) => OrderingTerm.desc(t.at)]))
      .watch();

  Future<List<DeviceIncident>> incidents(DateTime from, DateTime to) => (_db.select(_db.deviceIncidents)
        ..where((t) => t.at.isBetweenValues(from.toUtc(), to.toUtc())))
      .get();

  // ---------- Alinhadores ----------

  Stream<List<AlignerCycle>> watchAlignerCycles() =>
      (_db.select(_db.alignerCycles)..orderBy([(t) => OrderingTerm.desc(t.number)])).watch();

  /// Registra a placa atual. Nunca avança automaticamente: o paciente
  /// confirma a troca conforme orientação profissional.
  Future<void> startAlignerCycle({
    required int number,
    int? total,
    required DateTime startDate,
    DateTime? plannedChangeDate,
    String? note,
  }) async {
    if (number < 1 || (total != null && number > total)) {
      throw ArgumentError('Número de placa inválido.');
    }
    await _db.transaction(() async {
      await (_db.update(_db.alignerCycles)..where((t) => t.confirmedChangeAt.isNull()))
          .write(AlignerCyclesCompanion(confirmedChangeAt: Value(_now().toUtc())));
      await _db.into(_db.alignerCycles).insert(AlignerCyclesCompanion.insert(
            id: newId(),
            number: number,
            total: Value(total),
            startDate: startDate.toUtc(),
            plannedChangeDate: Value(plannedChangeDate?.toUtc()),
            note: Value(note),
          ));
    });
    await _audit.log('aligner.cycle', 'aligner_cycles', detail: '$number');
  }
}
