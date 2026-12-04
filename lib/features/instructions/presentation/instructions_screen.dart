import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/instruction_repository.dart';

final instructionsProvider = StreamProvider((ref) => ref.watch(instructionRepositoryProvider).watchCurrent());

Color statusColor(Instruction i) => i.readAt == null
    ? OrthoColors.purple
    : switch (i.status) {
        'following' => OrthoColors.blue,
        'closed' => Colors.grey,
        _ => OrthoColors.emerald,
      };

String statusLabel(Instruction i) =>
    i.readAt == null ? (i.status == 'new' ? 'Nova orientação · aguardando leitura' : 'Aguardando leitura') : instructionStatusLabels[i.status]!;

class InstructionsScreen extends ConsumerStatefulWidget {
  const InstructionsScreen({super.key});
  @override
  ConsumerState<InstructionsScreen> createState() => _InstructionsScreenState();
}

class _InstructionsScreenState extends ConsumerState<InstructionsScreen> {
  String _filter = 'active';
  @override
  Widget build(BuildContext context) {
    final list = ref.watch(instructionsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Orientações pós-consulta')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/instructions/new'),
        icon: const Icon(Icons.add),
        label: const Text('Registrar'),
      ),
      body: AsyncView<List<Instruction>>(
        value: list,
        data: (all) {
          final shown = all.where((i) => _filter == 'active' ? i.status != 'closed' : i.status == 'closed').toList();
          return ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 100), children: [
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'active', label: Text('Ativas')),
                ButtonSegment(value: 'closed', label: Text('Anteriores')),
              ],
              selected: {_filter},
              onSelectionChanged: (s) => setState(() => _filter = s.first),
            ),
            const SizedBox(height: 12),
            if (shown.isEmpty)
              const EmptyState(
                icon: Icons.assignment_outlined,
                title: 'Nenhuma orientação aqui',
                message: 'Após cada consulta, registre as orientações recebidas — ou peça ao seu ortodontista para registrá-las no consultório.',
              ),
            for (final i in shown)
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  onTap: () => context.push('/instructions/${i.id}'),
                  leading: CircleAvatar(
                    backgroundColor: statusColor(i).withValues(alpha: .15),
                    child: Icon(i.readAt == null ? Icons.mark_email_unread_rounded : Icons.drafts_rounded, color: statusColor(i)),
                  ),
                  title: Text(i.title, style: Theme.of(context).textTheme.titleMedium),
                  subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const SizedBox(height: 4),
                    Text('${instructionCategories[i.category]} · ${DateFormat('dd/MM/yyyy').format(i.createdAt.toLocal())}'),
                    const SizedBox(height: 6),
                    Wrap(spacing: 6, runSpacing: 4, children: [
                      InfoPill(label: statusLabel(i), color: statusColor(i)),
                      if (i.priority == 2) const InfoPill(label: 'Prioridade alta', color: OrthoColors.danger),
                      if (i.version > 1) InfoPill(label: 'v${i.version}'),
                    ]),
                  ]),
                ),
              ),
          ]);
        },
      ),
    );
  }
}
