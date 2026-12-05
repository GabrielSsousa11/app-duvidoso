import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../shared/widgets/widgets.dart';
import '../../gamification/presentation/celebration.dart';
import '../../wear/data/wear_repository.dart';
import '../data/instruction_repository.dart';
import 'instructions_screen.dart';
import '../../security/services/sensitive_route_guard.dart';

final _one = StreamProvider.family<Instruction?, String>((ref, id) => ref.watch(instructionRepositoryProvider).watchOne(id));
final _versions = StreamProvider.family<List<Instruction>, String>((ref, s) => ref.watch(instructionRepositoryProvider).watchVersions(s));

class InstructionDetailScreen extends ConsumerWidget {
  const InstructionDetailScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(_one(id));
    final df = DateFormat("dd/MM/yyyy 'às' HH:mm");
    return Scaffold(
      appBar: AppBar(title: const Text('Orientação'), actions: [
        PopupMenuButton<String>(
          onSelected: (v) async {
            final repo = ref.read(instructionRepositoryProvider);
            if (v == 'edit') {
              context.push('/instructions/new?revise=$id');
            } else if (v == 'delete') {
              if (await confirmDialog(context, title: 'Excluir orientação?', message: 'Esta ação não pode ser desfeita.', destructive: true) &&
                  context.mounted &&
                  await confirmIdentity(context, reason: 'Confirme para excluir a orientação')) {
                await repo.delete(id);
                if (context.mounted) context.pop();
              }
            } else {
              await repo.setStatus(id, v);
            }
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'following', child: Text('Marcar em acompanhamento')),
            PopupMenuItem(value: 'closed', child: Text('Encerrar')),
            PopupMenuItem(value: 'viewed', child: Text('Reabrir')),
            PopupMenuItem(value: 'edit', child: Text('Nova versão (editar)')),
            PopupMenuItem(value: 'delete', child: Text('Excluir')),
          ],
        ),
      ]),
      body: AsyncView<Instruction?>(
        value: value,
        data: (i) {
          if (i == null) return const EmptyState(icon: Icons.search_off, title: 'Não encontrada', message: 'A orientação pode ter sido removida.');
          final versions = ref.watch(_versions(i.seriesId)).value ?? const [];
          final t = Theme.of(context);
          return ListView(padding: const EdgeInsets.all(16), children: [
            Wrap(spacing: 6, runSpacing: 6, children: [
              InfoPill(label: statusLabel(i), color: statusColor(i)),
              InfoPill(label: instructionCategories[i.category]!),
              if (i.priority == 2) const InfoPill(label: 'Prioridade alta'),
            ]),
            const SizedBox(height: 12),
            Text(i.title, style: t.textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text('${PrescriptionSource.label(i.source)}${i.authorName != null ? ' · ${i.authorName}' : ''}', style: t.textTheme.bodySmall),
            Text('Versão ${i.version} · ${df.format(i.createdAt.toLocal())}', style: t.textTheme.bodySmall),
            const Divider(height: 28),
            SelectableText(i.body, style: t.textTheme.bodyLarge?.copyWith(height: 1.5)),
            const SizedBox(height: 16),
            if (i.startDate != null || i.endDate != null || i.frequency != null)
              SectionCard(
                title: 'Período e frequência',
                icon: Icons.date_range_rounded,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (i.startDate != null) Text('Início: ${DateFormat('dd/MM/yyyy').format(i.startDate!.toLocal())}'),
                  if (i.endDate != null) Text('Validade: ${DateFormat('dd/MM/yyyy').format(i.endDate!.toLocal())}'),
                  if (i.frequency != null) Text('Frequência: ${i.frequency}'),
                ]),
              ),
            const SizedBox(height: 16),
            if (i.readAt == null)
              FilledButton.icon(
                onPressed: () async {
                  final o = await ref.read(routineEngineProvider).onInstructionRead(i.id);
                  if (context.mounted) await celebrate(context, ref, o);
                },
                icon: const Icon(Icons.done_all_rounded),
                label: const Text('Li e entendi'),
              )
            else
              Text('Leitura confirmada em ${df.format(i.readAt!.toLocal())}', style: t.textTheme.bodySmall),
            if (versions.length > 1) ...[
              const SizedBox(height: 24),
              Text('Versões', style: t.textTheme.titleMedium),
              for (final v in versions)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('v${v.version} · ${v.title}'),
                  subtitle: Text('${df.format(v.createdAt.toLocal())}${v.authorName != null ? ' · ${v.authorName}' : ''}'),
                  trailing: v.id == i.id ? const Text('atual') : null,
                  onTap: v.id == i.id ? null : () => context.push('/instructions/${v.id}'),
                ),
            ],
            const SizedBox(height: 16),
            const ClinicalNotice(text: 'Em caso de dúvida sobre esta orientação, entre em contato com seu ortodontista.'),
          ]);
        },
      ),
    );
  }
}
