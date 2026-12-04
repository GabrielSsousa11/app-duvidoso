import 'package:drift/drift.dart';

import '../../../core/audit.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';

const appointmentTypes = <String, String>{
  'maintenance': 'Manutenção ortodôntica',
  'return': 'Retorno',
  'evaluation': 'Avaliação',
  'installation': 'Instalação',
  'removal': 'Remoção do aparelho',
  'retainer': 'Acompanhamento da contenção',
  'other': 'Outra',
};

const appointmentStatusLabels = <String, String>{
  'scheduled': 'Agendada',
  'attended': 'Compareci',
  'missed': 'Não compareci',
  'cancelled': 'Cancelada',
};

/// Antecedências de lembrete disponíveis (minutos).
const reminderOffsetOptions = <int, String>{
  10080: '7 dias antes',
  4320: '3 dias antes',
  1440: '24 horas antes',
  120: '2 horas antes',
};

class AppointmentRepository {
  AppointmentRepository(this._db, this._audit, this._now);
  final AppDatabase _db;
  final AuditLogger _audit;
  final DateTime Function() _now;

  Stream<List<Appointment>> watchAll() =>
      (_db.select(_db.appointments)..orderBy([(t) => OrderingTerm.asc(t.startAt)])).watch();

  Future<List<Appointment>> all() => _db.select(_db.appointments).get();

  Stream<Appointment?> watchOne(String id) =>
      (_db.select(_db.appointments)..where((t) => t.id.equals(id))).watchSingleOrNull();

  Stream<Appointment?> watchNext() => (_db.select(_db.appointments)
        ..where((t) => t.status.equals('scheduled') & t.startAt.isBiggerOrEqualValue(_now().toUtc()))
        ..orderBy([(t) => OrderingTerm.asc(t.startAt)])
        ..limit(1))
      .watchSingleOrNull();

  Future<List<Appointment>> between(DateTime from, DateTime to) => (_db.select(_db.appointments)
        ..where((t) => t.startAt.isBetweenValues(from.toUtc(), to.toUtc())))
      .get();

  Stream<List<AppointmentHistoryEntry>> watchHistory(String id) => (_db.select(_db.appointmentHistory)
        ..where((t) => t.appointmentId.equals(id))
        ..orderBy([(t) => OrderingTerm.desc(t.at)]))
      .watch();

  Future<String> save({
    String? id,
    required String type,
    required DateTime startAt,
    int durationMinutes = 30,
    String? professional,
    String? clinic,
    String? address,
    String? notes,
    List<int> reminderOffsets = const [1440, 120],
  }) async {
    if (!appointmentTypes.containsKey(type)) throw ArgumentError('Tipo inválido.');
    final now = _now().toUtc();
    final offsets = reminderOffsets.where(reminderOffsetOptions.containsKey).join(',');
    return _db.transaction(() async {
      if (id == null) {
        final newIdValue = newId();
        await _db.into(_db.appointments).insert(AppointmentsCompanion.insert(
              id: newIdValue,
              type: type,
              startAt: startAt.toUtc(),
              durationMinutes: Value(durationMinutes),
              professional: Value(professional),
              clinic: Value(clinic),
              address: Value(address),
              notes: Value(notes),
              reminderOffsets: Value(offsets),
              createdAt: now,
              updatedAt: now,
            ));
        await _history(newIdValue, 'Consulta registrada', null);
        return newIdValue;
      }
      final old = await (_db.select(_db.appointments)..where((t) => t.id.equals(id))).getSingle();
      // DateTime == também compara UTC/local; o banco devolve horário local.
      final moved = !old.startAt.isAtSameMomentAs(startAt);
      await (_db.update(_db.appointments)..where((t) => t.id.equals(id))).write(AppointmentsCompanion(
        type: Value(type),
        startAt: Value(startAt.toUtc()),
        durationMinutes: Value(durationMinutes),
        professional: Value(professional),
        clinic: Value(clinic),
        address: Value(address),
        notes: Value(notes),
        reminderOffsets: Value(offsets),
        updatedAt: Value(now),
        status: moved && old.status != 'scheduled'
            ? const Value('scheduled')
            : const Value.absent(),
      ));
      if (moved) {
        await _history(id, 'Reagendada', old.startAt);
      } else {
        await _history(id, 'Dados atualizados', null);
      }
      return id;
    });
  }

  Future<void> setStatus(String id, String status) async {
    assert(appointmentStatusLabels.containsKey(status));
    await (_db.update(_db.appointments)..where((t) => t.id.equals(id)))
        .write(AppointmentsCompanion(status: Value(status), updatedAt: Value(_now().toUtc())));
    await _history(id, 'Status: ${appointmentStatusLabels[status]}', null);
    await _audit.log('appointment.status', 'appointments', entityId: id, detail: status);
  }

  Future<void> delete(String id) async {
    await (_db.delete(_db.appointments)..where((t) => t.id.equals(id))).go();
    await _audit.log('appointment.delete', 'appointments', entityId: id);
  }

  Future<void> _history(String id, String change, DateTime? previous) =>
      _db.into(_db.appointmentHistory).insert(AppointmentHistoryCompanion.insert(
          id: newId(), appointmentId: id, change: change, previousStartAt: Value(previous), at: _now().toUtc()));
}
