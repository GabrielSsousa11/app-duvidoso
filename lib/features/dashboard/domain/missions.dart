import '../../../core/utils/time_utils.dart';
import '../../gamification/domain/streak.dart';
import '../../gamification/domain/xp_rules.dart';
import '../../wear/domain/wear_calculator.dart';

/// Tipos de item de rotina configuráveis.
enum RoutineKind {
  brushing('Escovação', XpActivity.scheduledBrushing, hygiene: true),
  floss('Fio dental', XpActivity.scheduledFloss, hygiene: true),
  interdental('Escova interdental', XpActivity.interdental, hygiene: true),
  deviceCleaning('Higienização do aparelho', XpActivity.deviceCleaning, hygiene: true),
  elasticChange('Troca dos elásticos', XpActivity.elasticChange),
  bedtime('Rotina noturna', null),
  photo('Fotografia de acompanhamento', XpActivity.scheduledPhoto);

  const RoutineKind(this.label, this.xp, {this.hygiene = false});
  final String label;
  final XpActivity? xp;
  final bool hygiene;

  static RoutineKind byName(String n) => RoutineKind.values.firstWhere((e) => e.name == n);
}

/// Origem de uma tarefa: rotina pessoal do paciente ou orientação profissional.
enum TaskOrigin {
  personal('Rotina pessoal'),
  prescription('Orientação do ortodontista (informada pelo paciente)'),
  professional('Registrada pelo ortodontista');

  const TaskOrigin(this.label);
  final String label;
  static TaskOrigin byName(String n) =>
      TaskOrigin.values.firstWhere((e) => e.name == n, orElse: () => TaskOrigin.personal);
}

class RoutineItemSpec {
  const RoutineItemSpec({
    required this.id,
    required this.kind,
    required this.title,
    this.minutesOfDay,
    this.daysMask = everyDayMask,
    this.enabled = true,
    this.origin = TaskOrigin.personal,
  });
  final String id;
  final RoutineKind kind;
  final String title;
  final int? minutesOfDay;
  final int daysMask;
  final bool enabled;
  final TaskOrigin origin;

  bool scheduledOn(DateTime day) => enabled && (daysMask & weekdayBit(day)) != 0;
  String get taskKey => 'routine:$id';
}

class WearGoalSpec {
  const WearGoalSpec({required this.kind, required this.targetHours, required this.worn, this.running = false});
  final WearKind kind;
  final double targetHours;
  final Duration worn;
  final bool running;
}

enum MissionStatus { done, justified, pending, overdue }

enum MissionType { routine, wear, appointment, instruction }

class Mission {
  const Mission({
    required this.key,
    required this.type,
    required this.title,
    required this.description,
    required this.status,
    required this.xp,
    required this.origin,
    this.minutesOfDay,
    this.progress,
    this.routineKind,
    this.wearKind,
    this.refId,
  });
  final String key;
  final MissionType type;
  final String title;
  final String description;
  final MissionStatus status;
  final int xp;
  final TaskOrigin origin;
  final int? minutesOfDay;
  final double? progress;
  final RoutineKind? routineKind;
  final WearKind? wearKind;
  final String? refId;

  bool get isResolved => status == MissionStatus.done || status == MissionStatus.justified;

  /// Conta para "rotina diária concluída".
  bool get countsForDailyRoutine => type == MissionType.routine || type == MissionType.wear;
}

class AppointmentToday {
  const AppointmentToday({required this.id, required this.at, required this.title, required this.attended});
  final String id;
  final DateTime at;
  final String title;
  final bool attended;
}

/// Gera as missões do dia exclusivamente a partir da rotina configurada e das
/// orientações registradas. Nenhuma meta clínica é inventada: metas de uso só
/// existem se houver horas prescritas registradas.
List<Mission> buildMissions({
  required DateTime day,
  required DateTime now,
  required List<RoutineItemSpec> routine,
  required Map<String, String> completionStatusByKey,
  List<WearGoalSpec> wearGoals = const [],
  List<AppointmentToday> appointments = const [],
  int unreadInstructions = 0,
}) {
  final isToday = dayKey(day) == dayKey(now);
  final isPast = startOfLocalDay(day).isBefore(startOfLocalDay(now));
  final nowMin = now.toLocal().hour * 60 + now.toLocal().minute;
  final out = <Mission>[];

  for (final r in routine.where((r) => r.scheduledOn(day))) {
    final st = completionStatusByKey[r.taskKey];
    MissionStatus status;
    if (st == 'done') {
      status = MissionStatus.done;
    } else if (st == 'justified') {
      status = MissionStatus.justified;
    } else if (isPast ||
        (isToday && r.minutesOfDay != null && nowMin > r.minutesOfDay! + 120)) {
      status = MissionStatus.overdue;
    } else {
      status = MissionStatus.pending;
    }
    out.add(Mission(
      key: r.taskKey,
      type: MissionType.routine,
      title: r.title,
      description: r.minutesOfDay != null
          ? '${r.kind.label} · ${formatMinutesOfDay(r.minutesOfDay!)}'
          : r.kind.label,
      status: status,
      xp: r.kind.xp?.amount ?? 0,
      origin: r.origin,
      minutesOfDay: r.minutesOfDay,
      routineKind: r.kind,
      refId: r.id,
    ));
  }

  for (final g in wearGoals) {
    final pct = adherence(g.worn, g.targetHours) ?? 0;
    final met = pct >= 100;
    out.add(Mission(
      key: 'wear:${g.kind.name}',
      type: MissionType.wear,
      title: '${g.kind.label}: ${_fmtHours(g.targetHours)} prescritas',
      description: '${formatDurationShort(g.worn)} registradas${g.running ? ' · em uso' : ''}',
      status: met ? MissionStatus.done : (isPast ? MissionStatus.overdue : MissionStatus.pending),
      xp: 50,
      origin: TaskOrigin.prescription,
      progress: pct / 100,
      wearKind: g.kind,
    ));
  }

  for (final a in appointments) {
    out.add(Mission(
      key: 'appointment:${a.id}',
      type: MissionType.appointment,
      title: 'Comparecer: ${a.title}',
      description: 'Às ${formatMinutesOfDay(a.at.toLocal().hour * 60 + a.at.toLocal().minute)}',
      status: a.attended ? MissionStatus.done : MissionStatus.pending,
      xp: XpActivity.appointmentAttended.amount,
      origin: TaskOrigin.personal,
      refId: a.id,
    ));
  }

  if (unreadInstructions > 0) {
    out.add(Mission(
      key: 'instructions',
      type: MissionType.instruction,
      title: 'Ler orientações pós-consulta',
      description: unreadInstructions == 1
          ? '1 orientação aguardando leitura'
          : '$unreadInstructions orientações aguardando leitura',
      status: MissionStatus.pending,
      xp: XpActivity.instructionRead.amount,
      origin: TaskOrigin.professional,
    ));
  }

  out.sort((a, b) {
    final ar = a.isResolved ? 1 : 0, br = b.isResolved ? 1 : 0;
    if (ar != br) return ar - br;
    return (a.minutesOfDay ?? 24 * 60).compareTo(b.minutesOfDay ?? 24 * 60);
  });
  return out;
}

/// A rotina diária está concluída quando todas as missões de rotina e de metas
/// de uso estão resolvidas (e existe pelo menos uma).
bool isDailyRoutineComplete(List<Mission> missions) {
  final relevant = missions.where((m) => m.countsForDailyRoutine).toList();
  return relevant.isNotEmpty && relevant.every((m) => m.isResolved);
}

/// Status de higiene do dia para o foguinho.
DayStatus hygieneDayStatus({
  required DateTime day,
  required List<RoutineItemSpec> routine,
  required Map<String, String> completionStatusByKey,
  required bool paused,
}) {
  if (paused) return DayStatus.paused;
  final items = routine.where((r) => r.kind.hygiene && r.scheduledOn(day)).toList();
  if (items.isEmpty) return DayStatus.noRoutine;
  final ok = items.every((r) {
    final s = completionStatusByKey[r.taskKey];
    return s == 'done' || s == 'justified';
  });
  return ok ? DayStatus.complete : DayStatus.incomplete;
}

String _fmtHours(double h) =>
    h == h.roundToDouble() ? '${h.toInt()} h' : '${h.toStringAsFixed(1).replaceAll('.', ',')} h';
