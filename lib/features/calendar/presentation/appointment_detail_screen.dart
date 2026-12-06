import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../gamification/presentation/celebration.dart';
import '../../instructions/presentation/instructions_screen.dart';
import '../data/appointment_repository.dart';
import '../domain/ics.dart';
import 'calendar_screen.dart';
import '../../security/services/sensitive_route_guard.dart';
import '../../../core/security/auth_guard.dart';

final _appt = StreamProvider.family<Appointment?, String>((ref, id) => ref.watch(appointmentRepositoryProvider).watchOne(id));
final _hist = StreamProvider.family<List<AppointmentHistoryEntry>, String>((ref, id) => ref.watch(appointmentRepositoryProvider).watchHistory(id));

class AppointmentDetailScreen extends ConsumerWidget {
  const AppointmentDetailScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final df = DateFormat("EEEE, dd/MM/yyyy 'às' HH:mm", 'pt_BR');
    return Scaffold(
      appBar: AppBar(title: const Text('Consulta'), actions: [
        IconButton(tooltip: 'Editar / reagendar', onPressed: () => context.push('/appointment/$id/edit'), icon: const Icon(Icons.edit)),
      ]),
      body: AsyncView<Appointment?>(
        value: ref.watch(_appt(id)),
        data: (a) {
          if (a == null) return const EmptyState(icon: Icons.event_busy, title: 'Consulta removida', message: '');
          final t = Theme.of(context);
          final history = ref.watch(_hist(id)).value ?? const [];
          final related = (ref.watch(instructionsProvider).value ?? const <Instruction>[])
              .where((i) => i.appointmentId == a.id || dayKey(i.createdAt) == dayKey(a.startAt))
              .toList();
          final isPast = a.startAt.isBefore(DateTime.now().toUtc());
          return ListView(padding: const EdgeInsets.all(16), children: [
            Text(appointmentTypes[a.type] ?? 'Consulta', style: t.textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(toBeginningOfSentenceCase(df.format(a.startAt.toLocal()))),
            const SizedBox(height: 8),
            Wrap(spacing: 6, children: [
              InfoPill(label: appointmentStatusLabels[a.status]!, color: appointmentColor(a.status)),
              InfoPill(label: a.confirmedByClinic ? 'Confirmada pela clínica' : 'Registro pessoal (não confirmado pela clínica)'),
            ]),
            const SizedBox(height: 16),
            SectionCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (a.professional != null) ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.person), title: Text(a.professional!)),
                if (a.clinic != null) ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.local_hospital), title: Text(a.clinic!)),
                if (a.address != null) ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.place), title: Text(a.address!)),
                if (a.notes != null) ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.notes), title: Text(a.notes!)),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.notifications_active_outlined),
                  title: Text(a.reminderOffsets.isEmpty
                      ? 'Sem lembretes'
                      : a.reminderOffsets.split(',').map((o) => reminderOffsetOptions[int.tryParse(o)] ?? '').join(', ')),
                ),
              ]),
            ),
            const SizedBox(height: 12),
            if (a.status == 'scheduled' && isPast)
              Row(children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () async {
                      final o = await ref.read(routineEngineProvider).onAppointmentAttended(a.id);
                      if (context.mounted) await celebrate(context, ref, o);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Compareci'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => ref.read(appointmentRepositoryProvider).setStatus(a.id, 'missed'),
                    child: const Text('Não compareci'),
                  ),
                ),
              ]),
            if (a.status == 'scheduled')
              TextButton.icon(
                onPressed: () async {
                  if (await confirmDialog(context, title: 'Cancelar consulta?', message: 'O registro ficará no histórico como cancelado.')) {
                    await ref.read(appointmentRepositoryProvider).setStatus(a.id, 'cancelled');
                  }
                },
                icon: const Icon(Icons.event_busy),
                label: const Text('Cancelar consulta'),
              ),
            OutlinedButton.icon(
              onPressed: () async {
                if (await confirmIdentity(context, reason: 'Confirme para exportar a consulta')) await _exportIcs(a);
              },
              icon: const Icon(Icons.ios_share),
              label: const Text('Exportar para calendário externo'),
            ),
            const SizedBox(height: 16),
            SectionCard(
              title: 'Orientações relacionadas',
              icon: Icons.assignment_rounded,
              trailing: TextButton(onPressed: () => context.push('/instructions/new'), child: const Text('Registrar')),
              child: related.isEmpty
                  ? const Text('Nenhuma orientação registrada para esta consulta.')
                  : Column(children: [
                      for (final i in related)
                        ListTile(contentPadding: EdgeInsets.zero, title: Text(i.title), onTap: () => context.push('/instructions/${i.id}')),
                    ]),
            ),
            if (history.isNotEmpty) ...[
              const SizedBox(height: 12),
              SectionCard(
                title: 'Histórico',
                icon: Icons.history,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  for (final h in history)
                    Text('• ${DateFormat('dd/MM HH:mm').format(h.at.toLocal())} — ${h.change}'
                        '${h.previousStartAt != null ? ' (antes: ${DateFormat('dd/MM HH:mm').format(h.previousStartAt!.toLocal())})' : ''}'),
                ]),
              ),
            ],
            const SizedBox(height: 12),
            TextButton.icon(
              style: TextButton.styleFrom(foregroundColor: t.colorScheme.error),
              onPressed: () async {
                if (await confirmDialog(context, title: 'Excluir registro?', message: 'O histórico desta consulta será apagado.', destructive: true) &&
                    context.mounted &&
                    await confirmIdentity(context, reason: 'Confirme para excluir a consulta')) {
                  await ref.read(appointmentRepositoryProvider).delete(a.id);
                  if (context.mounted) context.pop();
                }
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Excluir registro'),
            ),
          ]);
        },
      ),
    );
  }

  Future<void> _exportIcs(Appointment a) async {
    final ics = buildIcs(
      uid: a.id,
      start: a.startAt,
      durationMinutes: a.durationMinutes,
      summary: appointmentTypes[a.type] ?? 'Consulta ortodôntica',
      location: [a.clinic, a.address].whereType<String>().join(' — '),
      description: a.professional,
      alarmsMinutesBefore: a.reminderOffsets.split(',').map(int.tryParse).whereType<int>().toList(),
    );
    final dir = await getTemporaryDirectory();
    final f = File(p.join(dir.path, 'consulta.ics'));
    await f.writeAsBytes(utf8.encode(ics));
    await AuthGuard.external(() => SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'text/calendar')], subject: 'Consulta ortodôntica')));
  }
}
