import '../../../core/utils/time_utils.dart';

/// Como a troca dos elásticos foi orientada. "Três trocas por dia" não
/// significa necessariamente uma troca a cada 8 horas: cada protocolo é
/// tratado separadamente.
enum ChangeProtocol {
  /// Intervalo fixo após a última troca registrada (ex.: a cada 8 h).
  interval('Intervalo entre trocas'),

  /// Horários específicos (ex.: 07:00, 13:00, 21:00).
  times('Horários específicos'),

  /// Momentos da rotina (ex.: após café, almoço e jantar), com horário de referência.
  moments('Momentos da rotina'),

  /// Apenas a quantidade de trocas no dia, sem horário definido.
  free('Quantidade por dia');

  const ChangeProtocol(this.label);
  final String label;

  static ChangeProtocol? tryParse(String? n) {
    for (final p in values) {
      if (p.name == n) return p;
    }
    return null;
  }
}

/// Um horário de troca (rótulo + minutos desde a meia-noite local).
class ChangeSlot {
  const ChangeSlot(this.minutes, {this.label});
  final int minutes;
  final String? label;

  @override
  bool operator ==(Object other) => other is ChangeSlot && other.minutes == minutes && other.label == label;
  @override
  int get hashCode => Object.hash(minutes, label);

  /// Formato persistido: "rótulo@minutos;rótulo@minutos" (rótulo opcional).
  static List<ChangeSlot> decode(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const [];
    final out = <ChangeSlot>[];
    for (final part in raw.split(';')) {
      final p = part.trim();
      if (p.isEmpty) continue;
      final at = p.lastIndexOf('@');
      final label = at > 0 ? p.substring(0, at).trim() : null;
      final m = int.tryParse(at >= 0 ? p.substring(at + 1) : p);
      if (m == null || m < 0 || m >= 24 * 60) continue;
      out.add(ChangeSlot(m, label: (label?.isEmpty ?? true) ? null : label));
    }
    out.sort((a, b) => a.minutes.compareTo(b.minutes));
    return out;
  }

  static String? encode(List<ChangeSlot> slots) {
    if (slots.isEmpty) return null;
    final s = [...slots]..sort((a, b) => a.minutes.compareTo(b.minutes));
    return s.map((e) => '${(e.label ?? '').replaceAll(RegExp('[;@]'), ' ')}@${e.minutes}').join(';');
  }
}

/// Configuração de troca extraída da prescrição vigente.
class ElasticChangePlan {
  const ElasticChangePlan({
    required this.protocol,
    this.intervalHours,
    this.slots = const [],
    this.changesPerDay,
    this.wearHoursPerDay,
    this.paused = false,
  });

  final ChangeProtocol protocol;
  final double? intervalHours;
  final List<ChangeSlot> slots;
  final int? changesPerDay;
  final double? wearHoursPerDay;
  final bool paused;

  /// Quantidade de trocas programadas para um dia (0 = sem programação).
  int get scheduledPerDay => switch (protocol) {
    ChangeProtocol.times || ChangeProtocol.moments => slots.length,
    ChangeProtocol.free => changesPerDay ?? 0,
    ChangeProtocol.interval => _intervalCount(),
  };

  int _intervalCount() {
    if (changesPerDay != null && changesPerDay! > 0) return changesPerDay!;
    final h = intervalHours;
    if (h == null || h <= 0) return 0;
    final window = (wearHoursPerDay != null && wearHoursPerDay! > 0) ? wearHoursPerDay! : 24.0;
    return (window / h).floor().clamp(1, 12);
  }

  /// Monta o plano a partir dos campos persistidos. Prescrições antigas (sem
  /// protocolo) com frequência em horas continuam funcionando como intervalo.
  static ElasticChangePlan? from({
    String? protocol,
    double? changeEveryHours,
    String? slots,
    int? changesPerDay,
    double? hoursPerDay,
    String status = 'active',
  }) {
    var p = ChangeProtocol.tryParse(protocol);
    if (p == null && changeEveryHours != null && changeEveryHours > 0) p = ChangeProtocol.interval;
    if (p == null && changesPerDay != null && changesPerDay > 0) p = ChangeProtocol.free;
    if (p == null) return null;
    final plan = ElasticChangePlan(
      protocol: p,
      intervalHours: changeEveryHours,
      slots: ChangeSlot.decode(slots),
      changesPerDay: changesPerDay,
      wearHoursPerDay: hoursPerDay,
      paused: status == 'paused' || status == 'suspended',
    );
    return plan.scheduledPerDay > 0 ? plan : null;
  }
}

/// Estados do cartão "Troca dos Elásticos".
enum ElasticCardState {
  /// Nenhuma rotina de troca cadastrada (neutro, sem alarmes).
  noRoutine,

  /// Troca pausada/suspensa por orientação.
  paused,

  /// Em dia; próxima troca ainda distante.
  upToDate,

  /// Próxima troca chegando (contagem regressiva).
  approaching,

  /// Hora da troca.
  due,

  /// Troca pendente (passou do horário + tolerância).
  overdue,

  /// Todas as trocas programadas de hoje registradas.
  allDone,
}

class ElasticScheduleStatus {
  const ElasticScheduleStatus({
    required this.state,
    required this.scheduledToday,
    required this.doneToday,
    this.nextChange,
    this.lastChange,
    this.countdown,
    this.nextSlotLabel,
  });

  final ElasticCardState state;
  final int scheduledToday;
  final int doneToday;
  final DateTime? nextChange;
  final DateTime? lastChange;

  /// Tempo até a próxima troca (negativo quando atrasada).
  final Duration? countdown;
  final String? nextSlotLabel;

  int get remainingToday => (scheduledToday - doneToday).clamp(0, scheduledToday);
}

/// Calcula a próxima troca e o estado do cartão a partir de timestamps
/// persistidos — nunca de um Timer. Assim o resultado é o mesmo após fechar o
/// app, reiniciar o aparelho ou ficar sem internet.
abstract final class ElasticScheduleEngine {
  /// Antecedência para o estado "chegando".
  static const approachWindow = Duration(minutes: 60);

  /// Tolerância após o horário antes de considerar "pendente".
  static const dueGrace = Duration(minutes: 60);

  /// [acknowledged]: horários em que o paciente justificou uma troca pendente.
  /// A justificativa resolve o alerta daquele horário, mas não conta como troca.
  static ElasticScheduleStatus evaluate({
    required ElasticChangePlan? plan,
    required List<DateTime> changes,
    required DateTime now,
    List<DateTime> acknowledged = const [],
  }) {
    final sorted = [...changes]..sort();
    final window = localDayInterval(now);
    bool inToday(DateTime c) => !c.isBefore(window.start) && c.isBefore(window.end);
    final today = sorted.where(inToday).toList();
    final acksToday = acknowledged.where(inToday).length;
    final last = sorted.where((c) => !c.isAfter(now)).lastOrNull;
    final acks = [...acknowledged.where((a) => !a.isAfter(now))]..sort();
    final reference = [?last, ?acks.lastOrNull].fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a);
    if (plan == null) {
      return ElasticScheduleStatus(
        state: ElasticCardState.noRoutine,
        scheduledToday: 0,
        doneToday: today.length,
        lastChange: last,
      );
    }
    final scheduled = plan.scheduledPerDay;
    if (plan.paused) {
      return ElasticScheduleStatus(
        state: ElasticCardState.paused,
        scheduledToday: 0,
        doneToday: today.length,
        lastChange: last,
      );
    }

    DateTime? next;
    String? label;
    switch (plan.protocol) {
      case ChangeProtocol.times:
      case ChangeProtocol.moments:
        // Cada troca (ou justificativa) registrada hoje cumpre o próximo horário em ordem.
        final handled = today.length + acksToday;
        if (handled < plan.slots.length) {
          final s = plan.slots[handled];
          next = _at(now, s.minutes);
          label = s.label;
        } else if (plan.slots.isNotEmpty) {
          final s = plan.slots.first;
          final t = now.toLocal();
          next = _at(DateTime(t.year, t.month, t.day + 1), s.minutes);
          label = s.label;
        }
      case ChangeProtocol.interval:
        final h = plan.intervalHours;
        if (reference != null && h != null && h > 0) {
          next = reference.add(Duration(minutes: (h * 60).round()));
        }
      case ChangeProtocol.free:
        next = null;
    }

    final allDone = scheduled > 0 && today.length >= scheduled;
    ElasticCardState state;
    if (allDone) {
      state = ElasticCardState.allDone;
    } else if (next == null) {
      // Sem horário de referência (primeira troca ou quantidade livre).
      state = ElasticCardState.upToDate;
    } else {
      final diff = next.difference(now);
      if (diff > approachWindow) {
        state = ElasticCardState.upToDate;
      } else if (diff > Duration.zero) {
        state = ElasticCardState.approaching;
      } else if (-diff <= dueGrace) {
        state = ElasticCardState.due;
      } else {
        state = ElasticCardState.overdue;
      }
    }
    return ElasticScheduleStatus(
      state: state,
      scheduledToday: scheduled,
      doneToday: today.length,
      nextChange: next,
      lastChange: last,
      countdown: next?.difference(now),
      nextSlotLabel: label,
    );
  }

  /// Próximos horários de troca ainda não cumpridos (para lembretes locais).
  static List<({DateTime at, String? label})> upcoming({
    required ElasticChangePlan? plan,
    required List<DateTime> changes,
    required DateTime now,
    int days = 2,
    List<DateTime> acknowledged = const [],
  }) {
    if (plan == null || plan.paused) return const [];
    final out = <({DateTime at, String? label})>[];
    switch (plan.protocol) {
      case ChangeProtocol.times:
      case ChangeProtocol.moments:
        final t = now.toLocal();
        for (var d = 0; d < days; d++) {
          final day = DateTime(t.year, t.month, t.day + d);
          final w = localDayInterval(day);
          final done = [...changes, ...acknowledged].where((c) => !c.isBefore(w.start) && c.isBefore(w.end)).length;
          for (var i = done; i < plan.slots.length; i++) {
            final at = _at(day, plan.slots[i].minutes);
            if (at.isAfter(now)) out.add((at: at, label: plan.slots[i].label));
          }
        }
      case ChangeProtocol.interval:
        final s = evaluate(plan: plan, changes: changes, now: now, acknowledged: acknowledged);
        if (s.nextChange != null && s.nextChange!.isAfter(now)) out.add((at: s.nextChange!, label: null));
      case ChangeProtocol.free:
        break;
    }
    return out;
  }

  static DateTime _at(DateTime day, int minutes) {
    final d = day.toLocal();
    return DateTime(d.year, d.month, d.day, minutes ~/ 60, minutes % 60);
  }
}
