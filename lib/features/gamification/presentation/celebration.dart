import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../shared/widgets/widgets.dart';
import '../../mascot/domain/mascot_catalog.dart';
import '../../mascot/presentation/mascot_painter.dart';
import '../data/routine_engine.dart';
import '../domain/achievements.dart';
import '../domain/levels.dart';
import 'achievement_visuals.dart';

/// Feedback após uma ação: XP ganho, novo nível e medalhas desbloqueadas.
Future<void> celebrate(BuildContext context, WidgetRef ref, EngineOutcome o) async {
  if (!context.mounted) return;
  if (o.xpGained > 0 && o.newAchievements.isEmpty && o.levelUpTo == null) {
    haptic(ref);
    showSnack(context, '+${o.xpGained} XP · Muito bem!');
    return;
  }
  if (o.newAchievements.isEmpty && o.levelUpTo == null) return;
  if (ref.read(appSettingsProvider).value?.haptics ?? true) HapticFeedback.heavyImpact();
  await showDialog<void>(
    context: context,
    builder: (_) => _CelebrationDialog(outcome: o),
  );
}

class _CelebrationDialog extends ConsumerWidget {
  const _CelebrationDialog({required this.outcome});
  final EngineOutcome outcome;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final prefs = ref.watch(appSettingsProvider).value;
    final medals = outcome.newAchievements.map(achievementById).whereType<AchievementDef>().toList();
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Stack(children: [
        const Positioned.fill(child: IgnorePointer(child: _Confetti())),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            if (prefs?.mascotEnabled ?? true)
              OrthoMascot(size: 110, mood: MascotMood.cheering, outfit: prefs?.mascotOutfit ?? 'outfit_none', accessory: prefs?.mascotAccessory ?? 'acc_none'),
            if (outcome.levelUpTo != null) ...[
              Text('Nível ${outcome.levelUpTo}!', style: t.textTheme.headlineMedium),
              Text(levelTitle(outcome.levelUpTo!), style: t.textTheme.titleMedium?.copyWith(color: t.colorScheme.primary)),
              const SizedBox(height: 12),
            ],
            for (final m in medals) ...[
              MedalBadge(def: m, unlocked: true, size: 72),
              const SizedBox(height: 8),
              Text(m.title, style: t.textTheme.titleLarge),
              Text('Medalha ${m.rarity.label}', style: t.textTheme.labelMedium?.copyWith(color: rarityColor(m.rarity))),
              const SizedBox(height: 4),
              Text(m.description, textAlign: TextAlign.center, style: t.textTheme.bodyMedium),
              const SizedBox(height: 12),
            ],
            if (outcome.xpGained > 0) InfoPill(label: '+${outcome.xpGained} XP', icon: Icons.bolt_rounded),
            const SizedBox(height: 16),
            FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Continuar')),
          ]),
        ),
      ]),
    );
  }
}

class _Confetti extends StatefulWidget {
  const _Confetti();
  @override
  State<_Confetti> createState() => _ConfettiState();
}

class _ConfettiState extends State<_Confetti> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400));
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!MediaQuery.of(context).disableAnimations && !_c.isAnimating) _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      AnimatedBuilder(animation: _c, builder: (_, _) => CustomPaint(painter: _ConfettiPainter(_c.value)));
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.t);
  final double t;
  static const colors = [Color(0xFF289775), Color(0xFFF4B942), Color(0xFF8B5CF6), Color(0xFF60A5FA)];
  @override
  void paint(Canvas canvas, Size size) {
    if (t == 0 || t == 1) return;
    final rnd = math.Random(3);
    for (var i = 0; i < 40; i++) {
      final x = rnd.nextDouble() * size.width + math.sin(t * 6 + i) * 10;
      final y = -20 + (size.height + 40) * ((t * (0.6 + rnd.nextDouble() * .6)) % 1);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(t * 8 + i);
      canvas.drawRect(const Rect.fromLTWH(-3, -5, 6, 10), Paint()..color = colors[i % 4].withValues(alpha: 1 - t));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter o) => o.t != t;
}
