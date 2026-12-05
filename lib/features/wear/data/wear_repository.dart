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

/// Detalhes dos elásticos e do protocolo de troca (todos opcionais).
class ElasticDetails {
  const ElasticDetails({
    this.type,
    this.elasticClass,
    this.size,
    this.force,
    this.positioning,
    this.protocol,
    this.slots,
    this.changesPerDay,
  });
  final String? type;
  final String? elasticClass;
  final String? size;
  final String? force;
  final String? positioning;
  final String? protocol;
  final String? slots;
  final int? changesPerDay;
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
    ElasticDetails? elastic,
    String status = 'active',
    DateTime? endDate,
  }) async {
    if (!const {'active', 'paused', 'suspended', 'completed'}.contains(status)) {
      throw ArgumentError('Situação da prescrição inválida.');
    }
    if (elastic?.changesPerDay != null && (elastic!.changesPerDay! < 1 || elastic.changesPerDay! > 12)) {
      throw ArgumentError('Quantidade de trocas por dia deve estar entre 1 e 12.');
    }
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
            elasticType: Value(elastic?.type),
            elasticClass: Value(elastic?.elasticClass),
            elasticSize: Value(elastic?.size),
            elasticForce: Value(elastic?.force),
            positioning: Value(elastic?.positioning),
            changeProtocol: Value(elastic?.protocol),
            changeSlots: Value(elastic?.slots),
            changesPerDay: Value(elastic?.changesPerDay),
            status: Value(status),
            endDate: Value(endDate?.toUtc()),
          ));
    });
    await _audit.log('prescription.save', 'prescriptions', detail: kind.name);
  }

  /// Meta vigente em um dia, considerando o histórico de versões. Cada
  /// versão vale a partir da data de início informada (ou do registro).
  static double? targetForDay(List<Prescription> history, WearKind kind, DateTime day) {
    final p = prescriptionForDay(history, kind, day);
    if (p == null || p.status != 'active') return null;
    if (p.endDate != null && !p.endDate!.isAfter(localDayInterval(day).start)) return null;
    return p.hoursPerDay;
  }

  /// Versão da prescrição vigente em um dia (qualquer situação).
  static Prescription? prescriptionForDay(List<Prescription> history, WearKind kind, DateTime day) {
    final w = localDayInterval(day);
    Prescription? best;
    for (final p in history.where((p) => p.kind == kind.name)) {
      // `end` é exclusivo (00:00 do dia seguinte): início nesse instante vale só a partir de amanhã.
      if (!(p.startDate ?? p.createdAt).isBefore(w.end)) continue;
      if (p.supersededAt != null && !p.supersededAt!.isAfter(w.start)) continue;
      if (best == null || p.version > best.version) best = p;
    }
    return best;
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

  /// Intervalo mínimo entre dois registros automáticos (toque duplo,
  /// notificação + botão). Registros manuais com horário informado não usam.
  static const duplicateWindow = Duration(minutes: 2);

  /// Registra a troca. Retorna o id, ou `null` quando já existe um registro
  /// nos últimos [duplicateWindow] (proteção contra cliques repetidos).
  Future<String?> logElasticReplacement({
    String? note,
    String origin = 'button',
    DateTime? at,
    String? prescriptionId,
  }) async {
    final when = (at ?? _now()).toUtc();
    if (at != null && at.isAfter(_now().add(const Duration(minutes: 1)))) {
      throw ArgumentError('O horário da troca não pode estar no futuro.');
    }
    final id = await _db.transaction(() async {
      if (at == null) {
        final recent = await (_db.select(_db.elasticReplacements)
              ..where((t) =>
                  t.deletedAt.isNull() &
                  t.at.isBiggerThanValue(when.subtract(duplicateWindow)) &
                  t.at.isSmallerOrEqualValue(when.add(const Duration(seconds: 1))))
              ..limit(1))
            .getSingleOrNull();
        if (recent != null) return null;
      }
      final id = newId();
      await _db.into(_db.elasticReplacements).insert(ElasticReplacementsCompanion.insert(
            id: id,
            at: when,
            note: Value(note),
            origin: Value(at != null ? 'manual' : origin),
            prescriptionId: Value(prescriptionId),
          ));
      return id;
    });
    if (id != null) await _audit.log('elastic.change', 'elastic_replacements', entityId: id);
    return id;
  }

  Future<void> setReplacementXpKey(String id, String key) =>
      (_db.update(_db.elasticReplacements)..where((t) => t.id.equals(id)))
          .write(ElasticReplacementsCompanion(xpKey: Value(key)));

  Future<ElasticReplacement?> replacementById(String id) =>
      (_db.select(_db.elasticReplacements)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Exclusão lógica (o histórico de correções é preservado).
  Future<void> deleteReplacement(String id) async {
    await (_db.update(_db.elasticReplacements)..where((t) => t.id.equals(id)))
        .write(ElasticReplacementsCompanion(deletedAt: Value(_now().toUtc())));
    await _audit.log('elastic.delete', 'elastic_replacements', entityId: id);
  }

  Stream<List<ElasticReplacement>> watchReplacements(DateTime from) => (_db.select(_db.elasticReplacements)
        ..where((t) => t.deletedAt.isNull() & t.at.isBiggerOrEqualValue(from.toUtc()))
        ..orderBy([(t) => OrderingTerm.desc(t.at)]))
      .watch();

  Future<List<ElasticReplacement>> replacements(DateTime from, DateTime to) => (_db.select(_db.elasticReplacements)
        ..where((t) => t.deletedAt.isNull() & t.at.isBiggerOrEqualValue(from.toUtc()) & t.at.isSmallerThanValue(to.toUtc()))
        ..orderBy([(t) => OrderingTerm.asc(t.at)]))
      .get();

  Future<ElasticReplacement?> lastReplacement() => (_db.select(_db.elasticReplacements)
        ..where((t) => t.deletedAt.isNull())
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
