import '../../../core/utils/time_utils.dart';
import '../../adherence/data/adherence_service.dart';
import '../../calendar/data/appointment_repository.dart';
import '../../dashboard/domain/missions.dart';
import '../../discomfort/domain/safety_rules.dart';
import '../../evolution/data/photo_repository.dart';
import '../../gamification/data/gamification_repository.dart';
import '../../hygiene/data/routine_repository.dart';
import '../../instructions/data/instruction_repository.dart';
import '../../profile/data/profile_repository.dart';
import '../../treatment/domain/device_type.dart';
import '../../treatment_journey/data/journey_repository.dart';
import '../../wear/data/wear_repository.dart';
import '../../wear/domain/wear_calculator.dart';
import '../../discomfort/data/discomfort_repository.dart';
import '../../wear/domain/incidents.dart';
import '../domain/report_data.dart';

/// Agrega os dados locais do período. Nada é enviado: o paciente escolhe as
/// seções e decide se e como compartilhar.
class ReportService {
  ReportService({
    required this.profile,
    required this.routine,
    required this.wear,
    required this.appointments,
    required this.instructions,
    required this.discomfort,
    required this.photos,
    required this.journey,
    required this.gamification,
    required this.now,
  });
  final ProfileRepository profile;
  final RoutineRepository routine;
  final WearRepository wear;
  final AppointmentRepository appointments;
  final InstructionRepository instructions;
  final DiscomfortRepository discomfort;
  final PhotoRepository photos;
  final JourneyRepository journey;
  final GamificationRepository gamification;
  final DateTime Function() now;

  Future<ReportData> build({required DateTime from, required DateTime to, required Set<ReportSection> sections, String? notes}) async {
    final n = now();
    final start = startOfLocalDay(from);
    final endDay = startOfLocalDay(to);
    final end = DateTime(endDay.year, endDay.month, endDay.day + 1);
    final p = await profile.getProfile();
    final devices = (await profile.activeDevices()).map((d) => DeviceType.byName(d.type).label).toList();
    final stages = await journey.stages();

    final presAll = await wear.allPrescriptions();
    final sessions = await wear.sessions(null, start, end);
    final kinds = {...presAll.map((x) => WearKind.byName(x.kind)), ...sessions.map((s) => WearKind.byName(s.kind))};
    final wearReports = [
      for (final k in WearKind.values.where(kinds.contains))
        WearReport(
          kind: k,
          currentTarget: presAll.where((x) => x.kind == k.name && x.supersededAt == null).firstOrNull?.hoursPerDay,
          days: wearSeries(
            sessions.where((s) => s.kind == k.name).map((s) => WearSpan(start: s.startAt, end: s.endAt)),
            from: start,
            to: endDay.isAfter(n) ? n : endDay,
            now: n,
            targetFor: (d) => WearRepository.targetForDay(presAll, k, d),
          ),
        ),
    ];

    final logs = await routine.hygieneLogs(start, end);
    final counts = <String, int>{};
    for (final l in logs) {
      counts[RoutineKind.byName(l.type).label] = (counts[RoutineKind.byName(l.type).label] ?? 0) + 1;
    }
    final items = (await routine.items()).map(toSpec).toList();
    final comps = await routine.completions(dayKey(start), dayKey(endDay));
    final byDay = <String, Map<String, String>>{};
    for (final c in comps) {
      byDay.putIfAbsent(c.dayKey, () => {})[c.taskKey] = c.status;
    }
    final pauses = await gamification.pauses();
    var scheduled = 0, complete = 0;
    for (var d = start; d.isBefore(end) && !d.isAfter(n); d = DateTime(d.year, d.month, d.day + 1)) {
      final s = hygieneDayStatus(
          day: d, routine: items, completionStatusByKey: byDay[dayKey(d)] ?? const {}, paused: GamificationRepository.isPaused(pauses, d));
      if (s.name == 'complete') complete++;
      if (s.name == 'complete' || s.name == 'incomplete') scheduled++;
    }

    final appts = (await appointments.between(start, end))
      ..sort((a, b) => a.startAt.compareTo(b.startAt));
    final instr = (await instructions.current()).where((i) => i.createdAt.isBefore(end)).toList();
    final disc = await discomfort.range(start, end);
    final inc = await wear.incidents(start, end);

    // Adesão geral e trocas de elásticos (mesmo motor do painel).
    final adherenceSvc = AdherenceService(wear: wear, routine: routine, gamification: gamification, now: now);
    final lastDay = endDay.isAfter(n) ? startOfLocalDay(n) : endDay;
    final adh = lastDay.isBefore(start) ? const <DayAdherence>[] : await adherenceSvc.range(start, lastDay);
    final changesList = await wear.replacements(start, end);
    const originLabels = {'button': 'botão', 'notification': 'notificação', 'routine': 'rotina', 'manual': 'registro manual'};
    final elasticPres = WearRepository.prescriptionForDay(presAll, WearKind.elastics, lastDay);
    String? elasticSummary;
    if (elasticPres != null) {
      final plan = elasticPlanFor(elasticPres);
      elasticSummary = [
        [elasticPres.elasticClass, elasticPres.elasticSize, elasticPres.elasticForce].whereType<String>().join(' '),
        if (elasticPres.positioning != null) 'posicionamento: ${elasticPres.positioning}',
        if (plan != null) '${plan.scheduledPerDay} troca(s)/dia (${plan.protocol.label.toLowerCase()})',
        PrescriptionSource.label(elasticPres.source),
      ].where((x) => x.trim().isNotEmpty).join(' - ');
    }

    final selectedPhotos = <(String, DateTime, dynamic)>[];
    if (sections.contains(ReportSection.photos)) {
      final inPeriod = (await photos.all()).where((x) => !x.takenAt.isBefore(start.toUtc()) && x.takenAt.isBefore(end.toUtc()));
      final latestByAngle = <String, dynamic>{};
      for (final ph in inPeriod) {
        latestByAngle[ph.angle] = ph;
      }
      for (final ph in latestByAngle.values) {
        selectedPhotos.add((photoAngles[ph.angle]!, ph.takenAt.toLocal(), await photos.bytes(ph)));
      }
    }

    return ReportData(
      generatedAt: n,
      from: start,
      to: endDay,
      sections: sections,
      patientName: p?.displayName,
      ageRange: switch (p?.ageRange) { 'child' => 'Até 12 anos', 'teen' => '13 a 17 anos', 'adult' => '18 anos ou mais', _ => null },
      orthodontist: p?.orthodontistName,
      clinic: p?.clinicName,
      devices: devices,
      currentStage: JourneyRepository.currentStage(stages)?.name,
      treatmentStart: p?.treatmentStart?.toLocal(),
      wear: wearReports,
      hygieneCounts: counts,
      hygieneDaysComplete: complete,
      hygieneDaysScheduled: scheduled,
      elasticReplacements: (await wear.replacements(start, end)).length,
      appointments: [
        for (final a in appts) (a.startAt.toLocal(), appointmentTypes[a.type] ?? a.type, appointmentStatusLabels[a.status] ?? a.status),
      ],
      instructionsTotal: instr.length,
      instructionsRead: instr.where((i) => i.readAt != null).length,
      discomfort: [
        for (final d in disc)
          (
            d.at.toLocal(),
            d.intensity,
            [
              if (d.regions.isNotEmpty) d.regions.split(',').map((r) => mouthRegions[r] ?? r).join(', '),
              if (d.symptoms.isNotEmpty) d.symptoms.split(',').map((s) => symptomLabels[s] ?? urgentSymptomLabels[s] ?? s).join(', '),
            ].join(' - ')
          ),
      ],
      incidents: [for (final i in inc) (i.at.toLocal(), WearKind.byName(i.deviceKind).label, incidentLabel(i.kind))],
      photos: [for (final x in selectedPhotos) (x.$1, x.$2, x.$3)],
      notes: notes,
      adherenceDays: [
        for (final d in adh) (d.day, d.summary.measured ? d.result.overall : null, d.result.hasGoals),
      ],
      elasticChanges: [for (final c in changesList) (c.at.toLocal(), originLabels[c.origin] ?? c.origin)],
      elasticDaily: [
        for (final d in adh)
          if (d.elastic.scheduledChanges > 0 || d.elastic.changes > 0) (d.day, d.elastic.changes, d.elastic.scheduledChanges),
      ],
      elasticPrescription: elasticSummary,
      justifiedChanges: inc.where((i) => i.kind == justifiedChangeKind).length,
    );
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
