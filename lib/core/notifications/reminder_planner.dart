import '../utils/time_utils.dart';

/// Categorias configuráveis individualmente.
enum ReminderCategory {
  brushing('Escovação'),
  floss('Fio dental'),
  hygiene('Higienização de dispositivos'),
  elastics('Troca de elásticos'),
  bedtime('Rotina noturna / aparelho antes de dormir'),
  appointments('Consultas e manutenções'),
  photos('Fotografias de acompanhamento'),
  instructions('Novas orientações');

  const ReminderCategory(this.label);
  final String label;
}

/// Lembrete calculado. [daily] repete no horário [minutesOfDay] nos dias de
/// [daysMask]; caso contrário dispara uma vez em [at].
class PlannedReminder {
  const PlannedReminder({
    required this.key,
    required this.category,
    required this.title,
    required this.body,
    this.minutesOfDay,
    this.daysMask = everyDayMask,
    this.at,
    this.payload,
    this.actions = const [],
  });
  final String key;
  final ReminderCategory category;
  final String title;
  final String body;
  final int? minutesOfDay;
  final int daysMask;
  final DateTime? at;
  final String? payload;
  final List<String> actions; // 'done' | 'snooze' | 'start_wear'

  bool get daily => minutesOfDay != null;

  /// ID estável (FNV‑1a 31 bits) — reagendar nunca duplica notificações.
  int get id => stableId(key);
}

int stableId(String key) {
  var h = 0x811c9dc5;
  for (final c in key.codeUnits) {
    h ^= c;
    h = (h * 0x01000193) & 0xFFFFFFFF;
  }
  return h & 0x7FFFFFFF;
}

class ReminderRoutineInput {
  const ReminderRoutineInput(
      {required this.id, required this.kind, required this.title, this.minutesOfDay, this.daysMask = everyDayMask, this.remind = true, this.enabled = true});
  final String id;
  final String kind; // RoutineKind.name
  final String title;
  final int? minutesOfDay;
  final int daysMask;
  final bool remind;
  final bool enabled;
}

class ReminderAppointmentInput {
  const ReminderAppointmentInput({required this.id, required this.startAt, required this.label, required this.offsetsMinutes});
  final String id;
  final DateTime startAt;
  final String label;
  final List<int> offsetsMinutes;
}

class ReminderPrefs {
  const ReminderPrefs({
    this.enabled = true,
    this.quietStart,
    this.quietEnd,
    this.disabledCategories = const {},
    this.photoEveryDays = 0,
  });
  final bool enabled;
  final int? quietStart;
  final int? quietEnd;
  final Set<ReminderCategory> disabledCategories;
  final int photoEveryDays;

  bool inQuietHours(int minutes) {
    if (quietStart == null || quietEnd == null || quietStart == quietEnd) return false;
    final s = quietStart!, e = quietEnd!;
    return s < e ? (minutes >= s && minutes < e) : (minutes >= s || minutes < e);
  }
}

ReminderCategory _categoryFor(String kind) => switch (kind) {
      'brushing' => ReminderCategory.brushing,
      'floss' => ReminderCategory.floss,
      'interdental' || 'deviceCleaning' => ReminderCategory.hygiene,
      'elasticChange' => ReminderCategory.elastics,
      'bedtime' => ReminderCategory.bedtime,
      'photo' => ReminderCategory.photos,
      _ => ReminderCategory.hygiene,
    };

/// Calcula todos os lembretes locais. Função pura: os horários vêm da rotina
/// e das prescrições registradas — nunca são alterados automaticamente.
///
/// Horário silencioso: lembretes diários dentro da janela são suprimidos;
/// lembretes únicos (consultas, trocas) são adiados para o fim da janela.
List<PlannedReminder> planReminders({
  required DateTime now,
  required ReminderPrefs prefs,
  List<ReminderRoutineInput> routine = const [],
  List<ReminderAppointmentInput> appointments = const [],
  DateTime? lastElasticChange,
  double? elasticChangeEveryHours,
  List<DateTime>? elasticUpcoming,
  DateTime? lastPhoto,
}) {
  if (!prefs.enabled) return const [];
  final out = <PlannedReminder>[];
  bool allowed(ReminderCategory c) => !prefs.disabledCategories.contains(c);

  DateTime? deferQuiet(DateTime at) {
    final l = at.toLocal();
    final m = l.hour * 60 + l.minute;
    if (!prefs.inQuietHours(m)) return at;
    final end = prefs.quietEnd!;
    var d = DateTime(l.year, l.month, l.day, end ~/ 60, end % 60);
    if (!d.isAfter(l)) d = DateTime(l.year, l.month, l.day + 1, end ~/ 60, end % 60);
    return d;
  }

  for (final r in routine) {
    if (!r.enabled || !r.remind || r.minutesOfDay == null) continue;
    final cat = _categoryFor(r.kind);
    if (!allowed(cat) || prefs.inQuietHours(r.minutesOfDay!)) continue;
    out.add(PlannedReminder(
      key: 'routine:${r.id}',
      category: cat,
      title: r.title,
      body: r.kind == 'bedtime'
          ? 'Hora da sua rotina noturna, conforme a orientação registrada.'
          : 'Toque para registrar quando concluir.',
      minutesOfDay: r.minutesOfDay,
      daysMask: r.daysMask,
      payload: 'routine:${r.id}',
      actions: r.kind == 'bedtime' ? const ['done', 'start_wear', 'snooze'] : const ['done', 'snooze'],
    ));
  }

  if (allowed(ReminderCategory.appointments)) {
    for (final a in appointments) {
      for (final off in a.offsetsMinutes) {
        final at = deferQuiet(a.startAt.subtract(Duration(minutes: off)));
        if (at == null || !at.isAfter(now) || !at.isBefore(a.startAt)) continue;
        final when = off >= 1440 ? '${off ~/ 1440} dia(s)' : '${off ~/ 60} hora(s)';
        out.add(PlannedReminder(
          key: 'appointment:${a.id}:$off',
          category: ReminderCategory.appointments,
          title: 'Consulta em $when',
          body: '${a.label} — ${_fmtDateTime(a.startAt)}',
          at: at,
          payload: 'appointment:${a.id}',
        ));
      }
    }
  }

  if (allowed(ReminderCategory.elastics) && elasticUpcoming != null) {
    // Próximas trocas calculadas pelo ElasticScheduleEngine (horários,
    // momentos ou intervalo). Uma notificação por horário, sem duplicatas.
    final seen = <String>{};
    for (final (i, at) in elasticUpcoming.take(6).indexed) {
      final d = deferQuiet(at);
      if (d == null || !d.isAfter(now)) continue;
      final key = 'elastic_change:${d.toUtc().millisecondsSinceEpoch ~/ 60000}';
      if (!seen.add(key)) continue;
      out.add(PlannedReminder(
        key: i == 0 ? 'elastic_change:next' : key,
        category: ReminderCategory.elastics,
        title: 'Troca de elásticos',
        body: 'Está no horário da troca conforme a orientação registrada.',
        at: d,
        payload: 'elastic_change',
        actions: const ['done', 'snooze'],
      ));
    }
  } else if (allowed(ReminderCategory.elastics) &&
      lastElasticChange != null &&
      elasticChangeEveryHours != null &&
      elasticChangeEveryHours > 0) {
    final next = deferQuiet(lastElasticChange.add(Duration(minutes: (elasticChangeEveryHours * 60).round())));
    if (next != null && next.isAfter(now)) {
      out.add(PlannedReminder(
        key: 'elastic_change:next',
        category: ReminderCategory.elastics,
        title: 'Troca de elásticos',
        body: 'Está no horário da troca conforme a frequência registrada.',
        at: next,
        payload: 'elastic_change',
        actions: const ['done', 'snooze'],
      ));
    }
  }

  if (allowed(ReminderCategory.photos) && prefs.photoEveryDays > 0) {
    final base = lastPhoto ?? now;
    var at = DateTime(base.year, base.month, base.day + prefs.photoEveryDays, 10);
    if (!at.isAfter(now)) {
      // Atrasado: próximo 10h (hoje, se ainda não passou).
      at = DateTime(now.year, now.month, now.day, 10);
      if (!at.isAfter(now)) at = DateTime(now.year, now.month, now.day + 1, 10);
    }
    final d = deferQuiet(at);
    if (d != null) {
      out.add(PlannedReminder(
        key: 'photo:next',
        category: ReminderCategory.photos,
        title: 'Fotografia de acompanhamento',
        body: 'Que tal registrar suas fotos de evolução hoje?',
        at: d,
        payload: 'photo',
      ));
    }
  }
  return out;
}

/// Versão discreta (padrão): o texto da notificação não revela detalhes do
/// tratamento, nem na tela de bloqueio nem na central de notificações.
PlannedReminder discreet(PlannedReminder r) {
  final body = switch (r.category) {
    ReminderCategory.bedtime => 'Está na hora da sua rotina noturna.',
    ReminderCategory.instructions => 'Você recebeu uma nova orientação.',
    ReminderCategory.appointments => 'Você tem um compromisso agendado no ORTHO LIFE.',
    _ => 'Você possui uma tarefa pendente no ORTHO LIFE.',
  };
  return PlannedReminder(
    key: r.key,
    category: r.category,
    title: 'ORTHO LIFE',
    body: body,
    minutesOfDay: r.minutesOfDay,
    daysMask: r.daysMask,
    at: r.at,
    payload: r.payload,
    actions: r.actions,
  );
}

String _fmtDateTime(DateTime t) {
  final l = t.toLocal();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(l.day)}/${two(l.month)} às ${two(l.hour)}:${two(l.minute)}';
}

/// Inteligência local baseada em regras: se o paciente costuma concluir um
/// item pessoal em horário diferente do lembrete, sugere novo horário (que só
/// é aplicado mediante confirmação). Retorna minutos sugeridos ou `null`.
int? suggestReminderShift(List<DateTime> completionTimes, int reminderMinutes,
    {int minSamples = 5, int thresholdMinutes = 45}) {
  if (completionTimes.length < minSamples) return null;
  final mins = completionTimes.map((t) => t.toLocal().hour * 60 + t.toLocal().minute).toList()..sort();
  final median = mins[mins.length ~/ 2];
  if ((median - reminderMinutes).abs() < thresholdMinutes) return null;
  // Lembrar um pouco antes do horário habitual, arredondado a 5 min.
  final suggested = ((median - 10) / 5).round() * 5;
  return suggested.clamp(0, 24 * 60 - 5);
}
