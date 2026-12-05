import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';
import '../../security/services/sensitive_route_guard.dart';

final _stagesProvider = StreamProvider((ref) => ref.watch(journeyRepositoryProvider).watchStages());

/// Linha do tempo da jornada. Não há porcentagem de conclusão clínica:
/// apenas marcos registrados e estimativas informadas pelo profissional.
class JourneyScreen extends ConsumerStatefulWidget {
  const JourneyScreen({super.key});
  @override
  ConsumerState<JourneyScreen> createState() => _JourneyScreenState();
}

class _JourneyScreenState extends ConsumerState<JourneyScreen> {
  bool _reorder = false;

  @override
  Widget build(BuildContext context) {
    final stages = ref.watch(_stagesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Jornada ortodôntica'), actions: [
        IconButton(
          tooltip: _reorder ? 'Concluir ordenação' : 'Reordenar',
          onPressed: () => setState(() => _reorder = !_reorder),
          icon: Icon(_reorder ? Icons.check : Icons.swap_vert),
        ),
      ]),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Nova etapa',
        onPressed: () async {
          final name = await _askName(context, '');
          if (name != null) await ref.read(journeyRepositoryProvider).add(name);
        },
        child: const Icon(Icons.add),
      ),
      body: AsyncView<List<TreatmentStage>>(
        value: stages,
        data: (list) {
          if (list.isEmpty) {
            return EmptyState(
              icon: Icons.route_rounded,
              title: 'Sem etapas',
              message: 'Use o modelo ilustrativo e personalize com seu ortodontista.',
              action: FilledButton(onPressed: () => ref.read(journeyRepositoryProvider).seedTemplateIfEmpty(), child: const Text('Usar modelo')),
            );
          }
          if (_reorder) {
            return ReorderableListView(
              padding: const EdgeInsets.all(16),
              onReorderItem: (a, b) {
                final ids = list.map((s) => s.id).toList();
                final moved = ids.removeAt(a);
                ids.insert(b, moved);
                ref.read(journeyRepositoryProvider).reorder(ids);
              },
              children: [
                for (final s in list) ListTile(key: ValueKey(s.id), leading: const Icon(Icons.drag_handle), title: Text(s.name)),
              ],
            );
          }
          return ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 100), children: [
            const ClinicalNotice(
                text: 'Etapas ilustrativas e personalizáveis. O app não calcula progresso clínico; estimativas só aparecem quando informadas pelo profissional.'),
            const SizedBox(height: 16),
            for (var i = 0; i < list.length; i++) _StageTile(stage: list[i], isLast: i == list.length - 1),
          ]);
        },
      ),
    );
  }
}

Future<String?> _askName(BuildContext context, String initial, {String title = 'Nome da etapa'}) async {
  final c = TextEditingController(text: initial);
  final r = await showDialog<String>(
    context: context,
    builder: (d) => AlertDialog(
      title: Text(title),
      content: TextField(controller: c, autofocus: true, maxLength: 80),
      actions: [
        TextButton(onPressed: () => Navigator.pop(d), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(d, c.text.trim()), child: const Text('Salvar')),
      ],
    ),
  );
  return (r == null || r.isEmpty) ? null : r;
}

class _StageTile extends ConsumerWidget {
  const _StageTile({required this.stage, required this.isLast});
  final TreatmentStage stage;
  final bool isLast;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final s = stage;
    final done = s.completedAt != null;
    final active = s.startedAt != null && !done;
    final color = done ? OrthoColors.emerald : (active ? OrthoColors.gold : t.colorScheme.outlineVariant);
    final df = DateFormat('dd/MM/yyyy');
    final repo = ref.read(journeyRepositoryProvider);
    return IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SizedBox(
          width: 36,
          child: Column(children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)),
              child: Icon(done ? Icons.check : (s.isMilestone ? Icons.star : Icons.circle), size: 14, color: Colors.white),
            ),
            if (!isLast) Expanded(child: Container(width: 3, color: color.withValues(alpha: .5))),
          ]),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(s.name, style: t.textTheme.titleMedium)),
                    PopupMenuButton<String>(
                      onSelected: (v) async {
                        switch (v) {
                          case 'start':
                            await repo.start(s.id);
                          case 'complete':
                            await repo.complete(s.id);
                          case 'reopen':
                            await repo.reopen(s.id);
                          case 'rename':
                            final n = await _askName(context, s.name);
                            if (n != null) await repo.update(s.id, TreatmentStagesCompanion(name: Value(n)));
                          case 'note':
                            final n = await _askName(context, s.notes ?? '', title: 'Observações');
                            await repo.update(s.id, TreatmentStagesCompanion(notes: Value(n)));
                          case 'estimate':
                            final n = await _askName(context, s.estimate ?? '', title: 'Estimativa informada pelo profissional');
                            await repo.update(s.id, TreatmentStagesCompanion(estimate: Value(n)));
                          case 'milestone':
                            await repo.update(s.id, TreatmentStagesCompanion(isMilestone: Value(!s.isMilestone)));
                          case 'delete':
                            if (await confirmDialog(context, title: 'Remover etapa?', message: s.name, destructive: true) &&
                                context.mounted &&
                                await confirmIdentity(context, reason: 'Confirme para remover a etapa')) {
                              await repo.delete(s.id);
                            }
                        }
                      },
                      itemBuilder: (_) => [
                        if (s.startedAt == null) const PopupMenuItem(value: 'start', child: Text('Registrar início')),
                        if (!done) const PopupMenuItem(value: 'complete', child: Text('Registrar conclusão')),
                        if (done) const PopupMenuItem(value: 'reopen', child: Text('Reabrir')),
                        const PopupMenuItem(value: 'rename', child: Text('Renomear')),
                        const PopupMenuItem(value: 'note', child: Text('Observações')),
                        const PopupMenuItem(value: 'estimate', child: Text('Estimativa do profissional')),
                        PopupMenuItem(value: 'milestone', child: Text(s.isMilestone ? 'Desmarcar marco' : 'Definir como marco')),
                        const PopupMenuItem(value: 'delete', child: Text('Remover')),
                      ],
                    ),
                  ]),
                  if (s.startedAt != null) Text('Início: ${df.format(s.startedAt!.toLocal())}', style: t.textTheme.bodySmall),
                  if (done) Text('Conclusão: ${df.format(s.completedAt!.toLocal())}', style: t.textTheme.bodySmall),
                  if (active) const Padding(padding: EdgeInsets.only(top: 6), child: InfoPill(label: 'Etapa atual')),
                  if (s.estimate != null) Text('Estimativa (profissional): ${s.estimate}', style: t.textTheme.bodySmall),
                  if (s.notes != null) Padding(padding: const EdgeInsets.only(top: 6), child: Text(s.notes!)),
                ]),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
