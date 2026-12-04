import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/appointment_repository.dart';

final appointmentsProvider = StreamProvider((ref) => ref.watch(appointmentRepositoryProvider).watchAll());

Color appointmentColor(String status) => switch (status) {
      'attended' => OrthoColors.emerald,
      'missed' => OrthoColors.gold,
      'cancelled' => Colors.grey,
      _ => OrthoColors.blue,
    };

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});
  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  DateTime _selected = startOfLocalDay(DateTime.now());

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final all = ref.watch(appointmentsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Calendário ortodôntico')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/appointment/new?day=${_selected.toIso8601String()}'),
        icon: const Icon(Icons.add),
        label: const Text('Consulta'),
      ),
      body: AsyncView<List<Appointment>>(
        value: all,
        data: (list) {
          final byDay = <String, List<Appointment>>{};
          for (final a in list) {
            byDay.putIfAbsent(dayKey(a.startAt), () => []).add(a);
          }
          final first = DateTime(_month.year, _month.month, 1);
          final days = DateTime(_month.year, _month.month + 1, 0).day;
          final selectedList = byDay[dayKey(_selected)] ?? const [];
          final upcoming = list.where((a) => a.status == 'scheduled' && a.startAt.isAfter(DateTime.now().toUtc())).toList();
          final past = list.where((a) => a.startAt.isBefore(DateTime.now().toUtc())).toList().reversed.toList();
          return ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 100), children: [
            SectionCard(
              child: Column(children: [
                Row(children: [
                  IconButton(
                      tooltip: 'Mês anterior',
                      onPressed: () => setState(() => _month = DateTime(_month.year, _month.month - 1)),
                      icon: const Icon(Icons.chevron_left)),
                  Expanded(
                      child: Center(
                          child: Text(toBeginningOfSentenceCase(DateFormat('MMMM yyyy', 'pt_BR').format(_month)),
                              style: t.textTheme.titleMedium))),
                  IconButton(
                      tooltip: 'Próximo mês',
                      onPressed: () => setState(() => _month = DateTime(_month.year, _month.month + 1)),
                      icon: const Icon(Icons.chevron_right)),
                ]),
                Row(children: [
                  for (final d in ['S', 'T', 'Q', 'Q', 'S', 'S', 'D']) Expanded(child: Center(child: Text(d, style: t.textTheme.labelSmall))),
                ]),
                GridView.count(
                  crossAxisCount: 7,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    for (var i = 0; i < first.weekday - 1; i++) const SizedBox.shrink(),
                    for (var d = 1; d <= days; d++)
                      Builder(builder: (_) {
                        final date = DateTime(_month.year, _month.month, d);
                        final items = byDay[dayKey(date)] ?? const [];
                        final sel = dayKey(date) == dayKey(_selected);
                        final today = dayKey(date) == dayKey(DateTime.now());
                        return InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => setState(() => _selected = date),
                          child: Container(
                            margin: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: sel ? t.colorScheme.primary : null,
                              borderRadius: BorderRadius.circular(12),
                              border: today && !sel ? Border.all(color: t.colorScheme.primary) : null,
                            ),
                            child: FittedBox(fit: BoxFit.scaleDown, child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                              Text('$d', style: TextStyle(color: sel ? t.colorScheme.onPrimary : null, fontWeight: FontWeight.w600)),
                              if (items.isNotEmpty)
                                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                  for (final a in items.take(3))
                                    Container(
                                      margin: const EdgeInsets.all(1),
                                      width: 5,
                                      height: 5,
                                      decoration: BoxDecoration(
                                          color: sel ? t.colorScheme.onPrimary : appointmentColor(a.status), shape: BoxShape.circle),
                                    ),
                                ]),
                            ])),
                          ),
                        );
                      }),
                  ],
                ),
              ]),
            ),
            const SizedBox(height: 12),
            Text(DateFormat("EEEE, dd 'de' MMMM", 'pt_BR').format(_selected), style: t.textTheme.titleMedium),
            const SizedBox(height: 6),
            if (selectedList.isEmpty) const Text('Nenhuma consulta neste dia.'),
            for (final a in selectedList) AppointmentTile(a: a),
            const SizedBox(height: 16),
            Text('Próximas', style: t.textTheme.titleMedium),
            if (upcoming.isEmpty) const Text('Nenhuma consulta futura registrada.'),
            for (final a in upcoming) AppointmentTile(a: a),
            if (past.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Histórico', style: t.textTheme.titleMedium),
              for (final a in past.take(20)) AppointmentTile(a: a),
            ],
          ]);
        },
      ),
    );
  }
}

class AppointmentTile extends StatelessWidget {
  const AppointmentTile({super.key, required this.a});
  final Appointment a;
  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(top: 8),
        child: ListTile(
          onTap: () => context.push('/appointment/${a.id}'),
          leading: CircleAvatar(
            backgroundColor: appointmentColor(a.status).withValues(alpha: .15),
            child: Icon(Icons.event_rounded, color: appointmentColor(a.status)),
          ),
          title: Text(appointmentTypes[a.type] ?? 'Consulta'),
          subtitle: Text('${DateFormat("dd/MM/yyyy 'às' HH:mm").format(a.startAt.toLocal())} · ${appointmentStatusLabels[a.status]}'),
          trailing: const Icon(Icons.chevron_right),
        ),
      );
}
