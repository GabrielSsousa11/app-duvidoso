import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../domain/achievements.dart';

/// Ícones constantes (necessário para o tree-shaking de fontes no release).
IconData achievementIcon(String id) => switch (id) {
      'primeiros_passos' => Icons.flag_rounded,
      'sorriso_em_chamas' => Icons.local_fire_department_rounded,
      'mestre_elasticos' => Icons.all_inclusive_rounded,
      'elasticos_30' => Icons.military_tech_rounded,
      'disciplina_ouro' => Icons.workspace_premium_rounded,
      'guardiao_noturno' => Icons.nightlight_round,
      'mestre_contencao' => Icons.shield_rounded,
      'pontualidade' => Icons.event_available_rounded,
      'sorriso_organizado' => Icons.fact_check_rounded,
      'minha_evolucao' => Icons.photo_camera_rounded,
      'guardiao_sorriso' => Icons.verified_rounded,
      'sorriso_diamante' => Icons.diamond_rounded,
      'lenda_ortodontica' => Icons.auto_awesome_rounded,
      _ => Icons.emoji_events_rounded,
    };

Color rarityColor(Rarity r) => switch (r) {
      Rarity.common => OrthoColors.emerald,
      Rarity.rare => OrthoColors.blue,
      Rarity.epic => OrthoColors.purple,
      Rarity.legendary => OrthoColors.gold,
    };

class MedalBadge extends StatelessWidget {
  const MedalBadge({super.key, required this.def, required this.unlocked, this.size = 64});
  final AchievementDef def;
  final bool unlocked;
  final double size;
  @override
  Widget build(BuildContext context) {
    final c = rarityColor(def.rarity);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: unlocked
            ? LinearGradient(colors: [c.withValues(alpha: .85), c], begin: Alignment.topLeft, end: Alignment.bottomRight)
            : null,
        color: unlocked ? null : Theme.of(context).colorScheme.surfaceContainerHighest,
        boxShadow: unlocked ? [BoxShadow(color: c.withValues(alpha: .35), blurRadius: 12, offset: const Offset(0, 4))] : null,
        border: Border.all(color: unlocked ? Colors.white : Colors.transparent, width: 3),
      ),
      child: Icon(unlocked ? achievementIcon(def.id) : Icons.lock_outline_rounded,
          color: unlocked ? Colors.white : Theme.of(context).colorScheme.outline, size: size * .45),
    );
  }
}
