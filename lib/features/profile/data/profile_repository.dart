import 'package:drift/drift.dart';

import '../../../core/audit.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../treatment/domain/device_type.dart';

class ProfileRepository {
  ProfileRepository(this._db, this._audit, this._now);
  final AppDatabase _db;
  final AuditLogger _audit;
  final DateTime Function() _now;

  Stream<PatientProfile?> watchProfile() =>
      (_db.select(_db.patientProfiles)..limit(1)).watchSingleOrNull();

  Future<PatientProfile?> getProfile() => (_db.select(_db.patientProfiles)..limit(1)).getSingleOrNull();

  Future<void> saveProfile(PatientProfilesCompanion data) async {
    final existing = await getProfile();
    final now = _now().toUtc();
    if (existing == null) {
      await _db.into(_db.patientProfiles).insert(data.copyWith(
            id: Value(newId()),
            createdAt: Value(now),
            updatedAt: Value(now),
          ));
    } else {
      await (_db.update(_db.patientProfiles)..where((t) => t.id.equals(existing.id)))
          .write(data.copyWith(id: const Value.absent(), updatedAt: Value(now)));
    }
    await _audit.log('profile.save', 'patient_profiles');
  }

  Stream<List<TreatmentDevice>> watchActiveDevices() =>
      (_db.select(_db.treatmentDevices)..where((t) => t.active.equals(true))).watch();

  Future<List<TreatmentDevice>> activeDevices() =>
      (_db.select(_db.treatmentDevices)..where((t) => t.active.equals(true))).get();

  /// Define os dispositivos ativos; removidos são desativados (histórico mantido).
  Future<void> setDevices(Set<DeviceType> types, {DateTime? startDate}) async {
    await _db.transaction(() async {
      final current = await _db.select(_db.treatmentDevices).get();
      for (final d in current) {
        final keep = types.contains(DeviceType.byName(d.type));
        if (d.active != keep) {
          await (_db.update(_db.treatmentDevices)..where((t) => t.id.equals(d.id)))
              .write(TreatmentDevicesCompanion(active: Value(keep)));
        }
      }
      final known = current.map((d) => d.type).toSet();
      for (final t in types.where((t) => !known.contains(t.name))) {
        await _db.into(_db.treatmentDevices).insert(TreatmentDevicesCompanion.insert(
              id: newId(),
              type: t.name,
              startDate: Value(startDate?.toUtc()),
              createdAt: _now().toUtc(),
            ));
      }
    });
    await _audit.log('devices.update', 'treatment_devices');
  }
}
