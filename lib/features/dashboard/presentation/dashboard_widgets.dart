import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../gamification/presentation/celebration.dart';
import '../../hygiene/data/routine_repository.dart';
import '../domain/missions.dart';

/// Reconstrói a cada segundo (cronômetros baseados em timestamp).
class TickerBuilder extends StatefulWidget {
  const TickerBuilder({super.key, required this.builder, this.period = const Duration(seconds: 1)});
  final WidgetBuilder builder;
  final Duration period;
  @override
  State<TickerBuilder> createState() => _TickerBuilderState();
}

class _TickerBuilderState extends State<TickerBuilder> {
  late final Timer _t = Timer.periodic(widget.period, (_) => setState(() {}));
  @override
  void dispose() {
    _t.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}

IconData missionIcon(Mission m) {
  if (m.routineKind != null) {
    return switch (m.routineKind!) {
      RoutineKind.brushing => Icons.brush_rounded,
      RoutineKind.floss => Icons.linear_scale_rounded,
      RoutineKind.interdental => Icons.cleaning_services_rounded,
      RoutineKind.deviceCleaning => Icons.water_drop_rounded,
      RoutineKind.elasticChange => Icons.all_inclusive_rounded,
      RoutineKind.bedtime => Icons.bedtime_rounded,
      RoutineKind.photo => Icons.photo_camera_rounded,
    };
  }
  return switch (m.type) {
    MissionType.wear => Icons.timer_rounded,
    MissionType.appointment => Icons.event_rounded,
    MissionType.instruction => Icons.assignment_rounded,
    MissionType.routine => Icons.check_rounded,
  };
}

/// Executa a ação principal de uma missão.
Future<void> runMission(BuildContext context, WidgetRef ref, Mission m) async {
  final engine = ref.read(routineEngineProvider);
  final now = ref.read(clockProvider)();
  switch (m.type) {
    case MissionType.routine:
      if (m.isResolved) return;
      if (m.routineKind == RoutineKind.photo) {
        context.push('/photos');
        return;
      }
      if (m.routineKind == RoutineKind.bedtime) {
        context.push('/bedtime');
        return;
      }
      final item = (await ref.read(routineRepositoryProvider).items()).where((i) => i.id == m.refId).firstOrNull;
      if (item == null) return;
      final o = await engine.completeRoutineItem(toSpec(item), now);
      if (context.mounted) await celebrate(context, ref, o);
    case MissionType.wear:
      context.push('/wear/${m.wearKind!.name}');
    case MissionType.appointment:
      context.push('/appointment/${m.refId}');
    case MissionType.instruction:
      context.push('/instructions');
  }
}

Future<void> missionMenu(BuildContext context, WidgetRef ref, Mission m) async {
  if (m.type != MissionType.routine) return runMission(context, ref, m);
  final engine = ref.read(routineEngineProvider);
  final now = ref.read(clockProvider)();
  final choice = await showModalBottomSheet<String>(
    context: context,
    builder: (c) => SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ListTile(title: Text(m.title), subtitle: Text(m.origin.label)),
        if (!m.isResolved)
          ListTile(leading: const Icon(Icons.check_circle_rounded), title: const Text('Concluir'), onTap: () => Navigator.pop(c, 'done')),
        if (!m.isResolved)
          ListTile(
              leading: const Icon(Icons.edit_note_rounded),
              title: const Text('Justificar (sem punição)'),
              subtitle: const Text('Ex.: estava viajando, orientação do ortodontista'),
              onTap: () => Navigator.pop(c, 'justify')),
        if (m.isResolved)
          ListTile(leading: const Icon(Icons.undo_rounded), title: const Text('Corrigir registro (desfazer)'), onTap: () => Navigator.pop(c, 'undo')),
        if (m.routineKind == RoutineKind.brushing && !m.isResolved)
          ListTile(leading: const Icon(Icons.timer_rounded), title: const Text('Usar cronômetro de escovação'), onTap: () => Navigator.pop(c, 'timer')),
      ]),
    ),
  );
  if (!context.mounted) return;
  switch (choice) {
    case 'done':
      await runMission(context, ref, m);
    case 'undo':
      await engine.undo(m.key, now);
    case 'timer':
      context.push('/hygiene/timer?item=${m.refId}');
    case 'justify':
      final ctrl = TextEditingController();
      final reason = await showDialog<String>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('Justificar'),
          content: TextField(controller: ctrl, maxLength: 200, decoration: const InputDecoration(labelText: 'Motivo')),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancelar')),
            FilledButton(onPressed: () => Navigator.pop(c, ctrl.text.trim()), child: const Text('Salvar')),
          ],
        ),
      );
      if (reason != null && reason.isNotEmpty) {
        final o = await engine.justify(m.key, now, reason);
        if (context.mounted) await celebrate(context, ref, o);
      }
  }
}

class MissionTile extends ConsumerWidget {
  const MissionTile({super.key, required this.mission});
  final Mission mission;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final m = mission;
    final color = switch (m.status) {
      MissionStatus.done => OrthoColors.emerald,
      MissionStatus.justified => OrthoColors.blue,
      MissionStatus.overdue => OrthoColors.gold,
      MissionStatus.pending => t.colorScheme.outline,
    };
    return Semantics(
      button: true,
      label: '${m.title}. ${m.isResolved ? 'Concluída' : 'Pendente'}',
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => m.type == MissionType.routine ? missionMenu(context, ref, m) : runMission(context, ref, m),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          child: Row(children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: m.isResolved ? color : color.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(m.status == MissionStatus.done ? Icons.check_rounded : missionIcon(m),
                  color: m.isResolved ? Colors.white : color, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(m.title,
                    style: t.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      decoration: m.status == MissionStatus.done ? TextDecoration.lineThrough : null,
                    )),
                Text(
                  m.status == MissionStatus.justified ? 'Justificada' : m.description,
                  style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant),
                ),
                if (m.progress != null && !m.isResolved) ...[
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(value: m.progress!.clamp(0, 1), minHeight: 5),
                  ),
                ],
              ]),
            ),
            if (m.xp > 0) Text('+${m.xp} XP', style: t.textTheme.labelSmall?.copyWith(color: t.colorScheme.primary)),
          ]),
        ),
      ),
    );
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
