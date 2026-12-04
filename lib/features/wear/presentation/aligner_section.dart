import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../shared/widgets/widgets.dart';

final _cycles = StreamProvider((ref) => ref.watch(wearRepositoryProvider).watchAlignerCycles());

/// Placas de alinhadores: o app nunca avança a placa sozinho.
class AlignerSection extends ConsumerWidget {
  const AlignerSection({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(_cycles).value ?? const <AlignerCycle>[];
    final current = list.where((c) => c.confirmedChangeAt == null).firstOrNull;
    final df = DateFormat('dd/MM/yyyy');
    final t = Theme.of(context);
    return SectionCard(
      title: 'Placas de alinhadores',
      icon: Icons.layers_rounded,
      trailing: Flexible(
        child: TextButton(
          onPressed: () => _register(context, ref, current),
          child: Text(current == null ? 'Registrar placa' : 'Troquei de placa', textAlign: TextAlign.center),
        ),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (current == null)
          const Text('Registre a placa atual informada pelo seu ortodontista.')
        else ...[
          Text('Placa ${current.number}${current.total != null ? ' de ${current.total}' : ''}', style: t.textTheme.titleLarge),
          if (current.total != null) ...[
            const SizedBox(height: 6),
            LinearProgressIndicator(value: current.number / current.total!, minHeight: 8, borderRadius: BorderRadius.circular(6)),
            const SizedBox(height: 4),
            Text('Contagem de placas informada — não representa progresso clínico.', style: t.textTheme.labelSmall),
          ],
          Text('Início: ${df.format(current.startDate.toLocal())}'),
          if (current.plannedChangeDate != null) Text('Próxima troca prescrita: ${df.format(current.plannedChangeDate!.toLocal())}'),
        ],
        if (list.length > 1) ...[
          const Divider(height: 20),
          Text('Histórico', style: t.textTheme.titleSmall),
          for (final c in list.where((c) => c.confirmedChangeAt != null).take(6))
            Text('Placa ${c.number}: ${df.format(c.startDate.toLocal())} → ${df.format(c.confirmedChangeAt!.toLocal())}'),
        ],
        const SizedBox(height: 8),
        const ClinicalNotice(text: 'Troque de placa somente conforme orientação do seu ortodontista. O app não avança etapas automaticamente.'),
      ]),
    );
  }

  Future<void> _register(BuildContext context, WidgetRef ref, AlignerCycle? current) async {
    final number = TextEditingController(text: current == null ? '1' : '${current.number + 1}');
    final total = TextEditingController(text: current?.total?.toString() ?? '');
    final days = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(current == null ? 'Placa atual' : 'Confirmar troca de placa'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: number, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Número da placa')),
          const SizedBox(height: 8),
          TextField(controller: total, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Total de placas (se informado)')),
          const SizedBox(height: 8),
          TextField(controller: days, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Trocar em quantos dias (prescrito)')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Confirmar')),
        ],
      ),
    );
    if (ok != true) return;
    final n = int.tryParse(number.text);
    final tot = int.tryParse(total.text);
    final d = int.tryParse(days.text);
    final now = DateTime.now();
    try {
      await ref.read(wearRepositoryProvider).startAlignerCycle(
            number: n ?? 0,
            total: tot,
            startDate: now,
            plannedChangeDate: d == null ? null : DateTime(now.year, now.month, now.day + d),
          );
    } on ArgumentError catch (e) {
      if (context.mounted) showSnack(context, '${e.message}');
    }
  }
}
