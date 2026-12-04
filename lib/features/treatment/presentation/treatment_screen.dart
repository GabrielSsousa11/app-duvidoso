import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';
import '../../wear/domain/wear_calculator.dart';

IconData wearIcon(WearKind k) => switch (k) {
      WearKind.elastics => Icons.all_inclusive_rounded,
      WearKind.retainer => Icons.shield_moon_rounded,
      WearKind.removable => Icons.nights_stay_rounded,
      WearKind.aligner => Icons.layers_rounded,
    };

class TreatmentScreen extends ConsumerWidget {
  const TreatmentScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modules = ref.watch(wearModulesProvider);
    final devices = ref.watch(devicesProvider).value ?? const [];
    final unread = ref.watch(unreadInstructionsProvider).value ?? 0;
    Widget tile(IconData icon, String title, String subtitle, String route, Color color, {String? badge}) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              onTap: () => context.push(route),
              leading: CircleAvatar(backgroundColor: color.withValues(alpha: .14), child: Icon(icon, color: color)),
              title: Text(title, style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(subtitle),
              trailing: badge == null ? const Icon(Icons.chevron_right) : Badge(label: Text(badge), child: const Icon(Icons.chevron_right)),
            ),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('Tratamento')),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
        if (devices.isNotEmpty) ...[
          Wrap(spacing: 6, runSpacing: 6, children: [for (final d in devices) InfoPill(label: d.label)]),
          const SizedBox(height: 16),
        ],
        tile(Icons.assignment_rounded, 'Orientações pós-consulta', 'Central de orientações do seu ortodontista', '/instructions',
            OrthoColors.purple, badge: unread > 0 ? '$unread' : null),
        tile(Icons.brush_rounded, 'Higiene bucal', 'Escovação, fio dental, calendário e foguinho', '/hygiene', OrthoColors.emerald),
        for (final k in modules)
          tile(wearIcon(k), k.label, 'Cronômetro, metas prescritas e histórico', '/wear/${k.name}', OrthoColors.blue),
        if (modules.contains(WearKind.removable) || modules.contains(WearKind.retainer))
          tile(Icons.bedtime_rounded, 'Rotina noturna', 'Sequência antes de dormir', '/bedtime', OrthoColors.emeraldDark),
        tile(Icons.calendar_month_rounded, 'Calendário e consultas', 'Manutenções, retornos e lembretes', '/calendar', OrthoColors.gold),
        tile(Icons.route_rounded, 'Jornada ortodôntica', 'Etapas e marcos do tratamento', '/journey', OrthoColors.emerald),
        tile(Icons.tune_rounded, 'Minha rotina', 'Editar itens, horários e lembretes', '/routine', OrthoColors.ink),
        if (modules.isEmpty)
          const ClinicalNotice(
              text: 'Nenhum módulo de uso cronometrado para os dispositivos cadastrados. Altere seus dispositivos no Perfil se necessário.'),
      ]),
    );
  }
}
