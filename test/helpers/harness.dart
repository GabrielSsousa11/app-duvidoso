import 'dart:io';

import 'package:ortho_life/core/audit.dart';
import 'package:ortho_life/core/database/app_database.dart';
import 'package:ortho_life/core/database/database_opener.dart';
import 'package:ortho_life/core/security/key_manager.dart';
import 'package:ortho_life/core/security/secure_file_store.dart';
import 'package:ortho_life/features/adherence/data/adherence_repository.dart';
import 'package:ortho_life/features/calendar/data/appointment_repository.dart';
import 'package:ortho_life/features/discomfort/data/discomfort_repository.dart';
import 'package:ortho_life/features/evolution/data/photo_repository.dart';
import 'package:ortho_life/features/gamification/data/gamification_repository.dart';
import 'package:ortho_life/features/gamification/data/routine_engine.dart';
import 'package:ortho_life/features/hygiene/data/routine_repository.dart';
import 'package:ortho_life/features/instructions/data/instruction_repository.dart';
import 'package:ortho_life/features/profile/data/profile_repository.dart';
import 'package:ortho_life/features/treatment_journey/data/journey_repository.dart';
import 'package:ortho_life/features/wear/data/wear_repository.dart';

/// Relógio controlável para testes.
class FakeClock {
  FakeClock(this.value);
  DateTime value;
  DateTime call() => value;
  void advance(Duration d) => value = value.add(d);
}

class Harness {
  Harness._(this.db, this.clock, this.files);
  final AppDatabase db;
  final FakeClock clock;
  final SecureFileStore files;

  static Future<Harness> create(DateTime start) async {
    final clock = FakeClock(start);
    final dir = await Directory.systemTemp.createTemp('ortho_files');
    final keys = KeyManager(InMemorySecretStore());
    return Harness._(openInMemoryDatabase(), clock, SecureFileStore(rootDir: dir, keyProvider: keys.fileKey));
  }

  late final audit = AuditLogger(db, clock.call);
  late final profile = ProfileRepository(db, audit, clock.call);
  late final routine = RoutineRepository(db, audit, clock.call);
  late final wear = WearRepository(db, audit, clock.call);
  late final appointments = AppointmentRepository(db, audit, clock.call);
  late final instructions = InstructionRepository(db, audit, clock.call);
  late final photos = PhotoRepository(db, files, audit, clock.call);
  late final discomfort = DiscomfortRepository(db, audit, clock.call);
  late final gamification = GamificationRepository(db, clock.call);
  late final journey = JourneyRepository(db, audit, clock.call);
  late final adherence = AdherenceRepository(db, clock.call);
  late final engine = RoutineEngine(
    routine: routine,
    wear: wear,
    appointments: appointments,
    instructions: instructions,
    photos: photos,
    gamification: gamification,
    now: clock.call,
    adherenceRepo: adherence,
  );

  Future<void> dispose() async {
    await db.close();
    await files.wipeAll();
  }
}
