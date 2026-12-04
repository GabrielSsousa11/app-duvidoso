import 'package:material_ui/material_ui.dart';

import '../domain/safety_rules.dart';

/// Representação visual da boca para seleção de regiões (arcadas superior e
/// inferior divididas em direita/frontal/esquerda + tecidos moles).
class MouthMap extends StatelessWidget {
  const MouthMap({super.key, required this.selected, required this.onToggle});
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    Widget arch(List<String> keys, bool upper) => Row(children: [
          for (var i = 0; i < keys.length; i++)
            Expanded(
              flex: i == 1 ? 3 : 2,
              child: Semantics(
                button: true,
                selected: selected.contains(keys[i]),
                label: mouthRegions[keys[i]],
                child: GestureDetector(
                  onTap: () => onToggle(keys[i]),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 64,
                    margin: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: selected.contains(keys[i]) ? t.colorScheme.error.withValues(alpha: .75) : t.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(upper ? 40 : 8),
                        bottom: Radius.circular(upper ? 8 : 40),
                      ),
                      border: Border.all(color: t.colorScheme.outlineVariant),
                    ),
                    alignment: Alignment.center,
                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      for (var k = 0; k < (i == 1 ? 4 : 3); k++)
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          width: 10,
                          height: 22,
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                        ),
                    ]),
                  ),
                ),
              ),
            ),
        ]);
    return Column(children: [
      Text('Lado direito ← → Lado esquerdo (como no espelho invertido)', style: t.textTheme.labelSmall),
      const SizedBox(height: 4),
      arch(const ['upper_right', 'upper_front', 'upper_left'], true),
      const SizedBox(height: 6),
      arch(const ['lower_right', 'lower_front', 'lower_left'], false),
      const SizedBox(height: 8),
      Wrap(spacing: 6, children: [
        for (final k in const ['tongue', 'cheeks', 'lips', 'gums'])
          FilterChip(label: Text(mouthRegions[k]!), selected: selected.contains(k), onSelected: (_) => onToggle(k)),
      ]),
    ]);
  }
}
