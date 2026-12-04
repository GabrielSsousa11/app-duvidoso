import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../dashboard/domain/missions.dart';
import '../../gamification/presentation/celebration.dart';
import '../../hygiene/data/routine_repository.dart';
import '../domain/wear_calculator.dart';

/// Rotina noturna guiada: higiene → higienização do aparelho → colocar o
/// aparelho → confirmar início (inicia o cronômetro).
class BedtimeScreen extends ConsumerStatefulWidget {
  const BedtimeScreen({super.key});
  @override
  ConsumerState<BedtimeScreen> createState() => _BedtimeScreenState();
}

class _BedtimeScreenState extends ConsumerState<BedtimeScreen> {
  final Set<int> _done = {};

  @override
  Widget build(BuildContext context) {
    final modules = ref.watch(wearModulesProvider);
    final kind = modules.contains(WearKind.removable)
        ? WearKind.removable
        : (modules.contains(WearKind.retainer) ? WearKind.retainer : (modules.contains(WearKind.aligner) ? WearKind.aligner : null));
    final steps = <(IconData, String)>[
      (Icons.brush_rounded, 'Higienizar os dentes'),
      (Icons.water_drop_rounded, 'Higienizar o aparelho'),
      (Icons.nights_stay_rounded, 'Colocar o aparelho conforme orientação'),
      (Icons.play_circle_rounded, 'Confirmar início da utilização'),
    ];
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Rotina noturna')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text('Siga a sequência antes de dormir', style: t.textTheme.titleLarge),
        const SizedBox(height: 12),
        for (var i = 0; i < steps.length; i++)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: CheckboxListTile(
              value: _done.contains(i),
              onChanged: (i > 0 && !_done.contains(i - 1)) ? null : (v) => setState(() => v! ? _done.add(i) : _done.remove(i)),
              secondary: Icon(steps[i].$1),
              title: Text(steps[i].$2),
            ),
          ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: _done.length == steps.length ? () => _confirm(kind) : null,
          icon: const Icon(Icons.bedtime_rounded),
          label: Text(kind == null ? 'Concluir rotina' : 'Concluir e iniciar ${kind.label.toLowerCase()}'),
        ),
        const SizedBox(height: 16),
        const ClinicalNotice(text: 'A sequência é um guia de organização. Use o aparelho exatamente como orientado pelo seu ortodontista.'),
      ]),
    );
  }

  Future<void> _confirm(WearKind? kind) async {
    final engine = ref.read(routineEngineProvider);
    final now = ref.read(clockProvider)();
    if (kind != null) await ref.read(wearRepositoryProvider).start(kind);
    final items = (await ref.read(routineRepositoryProvider).items()).map(toSpec).where((r) => r.scheduledOn(now)).toList();
    final comps = {for (final c in await ref.read(routineRepositoryProvider).completions(dayKey(now), dayKey(now))) c.taskKey};
    var outcome = await engine.checkDay(now);
    for (final r in items.where((r) => r.kind == RoutineKind.bedtime && !comps.contains(r.taskKey))) {
      outcome = outcome.merge(await engine.completeRoutineItem(r, now));
    }
    if (!mounted) return;
    await celebrate(context, ref, outcome);
    if (mounted) kind == null ? context.pop() : context.pushReplacement('/wear/${kind.name}');
  }
}
