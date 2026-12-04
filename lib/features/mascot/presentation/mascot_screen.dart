import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/settings/settings_repository.dart';
import '../../../shared/widgets/widgets.dart';
import '../domain/mascot_catalog.dart';
import 'mascot_painter.dart';

class MascotScreen extends ConsumerStatefulWidget {
  const MascotScreen({super.key});
  @override
  ConsumerState<MascotScreen> createState() => _MascotScreenState();
}

class _MascotScreenState extends ConsumerState<MascotScreen> {
  MascotMood _mood = MascotMood.happy;

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(appSettingsProvider).value;
    final inv = ref.watch(inventoryProvider).value ?? const <String>{};
    final settings = ref.read(settingsRepositoryProvider);
    if (prefs == null) return const Scaffold(body: SkeletonList());
    String keyFor(MascotSlot s) => switch (s) {
          MascotSlot.outfit => SettingKeys.mascotOutfit,
          MascotSlot.accessory => SettingKeys.mascotAccessory,
          MascotSlot.scene => SettingKeys.mascotScene,
        };
    String current(MascotSlot s) => switch (s) {
          MascotSlot.outfit => prefs.mascotOutfit,
          MascotSlot.accessory => prefs.mascotAccessory,
          MascotSlot.scene => prefs.mascotScene,
        };
    return Scaffold(
      appBar: AppBar(title: const Text('Ortho, seu mascote')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Center(
          child: OrthoMascot(size: 220, mood: _mood, outfit: prefs.mascotOutfit, accessory: prefs.mascotAccessory, scene: prefs.mascotScene),
        ),
        const SizedBox(height: 8),
        Wrap(alignment: WrapAlignment.center, spacing: 6, children: [
          for (final m in MascotMood.values)
            ChoiceChip(
              label: Text(switch (m) {
                MascotMood.happy => 'Feliz',
                MascotMood.cheering => 'Comemorando',
                MascotMood.proud => 'Orgulhoso',
                MascotMood.calm => 'Tranquilo',
                MascotMood.sleepy => 'Sonolento',
              }),
              selected: _mood == m,
              onSelected: (_) => setState(() => _mood = m),
            ),
        ]),
        SwitchListTile(
          value: prefs.mascotEnabled,
          onChanged: (v) => settings.setBool(SettingKeys.mascotEnabled, v),
          title: const Text('Exibir mascote no app'),
          subtitle: const Text('O Ortho nunca fica triste, doente ou sofre quando você esquece algo.'),
        ),
        for (final slot in MascotSlot.values) ...[
          const SizedBox(height: 8),
          Text(switch (slot) { MascotSlot.outfit => 'Roupas', MascotSlot.accessory => 'Acessórios', MascotSlot.scene => 'Cenários' },
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final item in mascotCatalog.where((i) => i.slot == slot))
              Builder(builder: (_) {
                final owned = inv.contains(item.id);
                return ChoiceChip(
                  avatar: owned ? null : const Icon(Icons.lock_outline, size: 16),
                  label: Text(item.name),
                  tooltip: owned ? null : item.unlockHint,
                  selected: current(slot) == item.id,
                  onSelected: owned
                      ? (_) => settings.set(keyFor(slot), item.id)
                      : (_) => showSnack(context, item.unlockHint),
                );
              }),
          ]),
        ],
        const SizedBox(height: 16),
        const ClinicalNotice(text: 'Itens são desbloqueados pela dedicação à rotina — nunca por compra.'),
      ]),
    );
  }
}
