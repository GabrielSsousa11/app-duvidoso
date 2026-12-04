import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';
import '../../mascot/domain/mascot_catalog.dart';
import '../../mascot/presentation/mascot_painter.dart';
import '../domain/achievements.dart';
import '../domain/levels.dart';
import '../domain/xp_rules.dart';
import 'achievement_visuals.dart';

final _stats = FutureProvider((ref) {
  ref.watch(achievementsProvider);
  ref.watch(totalXpProvider);
  return ref.watch(routineEngineProvider).stats();
});
final _recentXp = StreamProvider((ref) => ref.watch(gamificationRepositoryProvider).watchRecent());

class AchievementsScreen extends ConsumerWidget {
  const AchievementsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final level = ref.watch(levelProvider);
    final unlocked = {for (final a in ref.watch(achievementsProvider).value ?? const []) a.achievementId: a.unlockedAt};
    final stats = ref.watch(_stats).value;
    final prefs = ref.watch(appSettingsProvider).value ?? const AppPrefs({});
    final next = nextTitleMilestone(level.level);
    final streak = ref.watch(hygieneStreakProvider).value;
    return Scaffold(
      appBar: AppBar(title: const Text('Conquistas')),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
        SectionCard(
          child: Row(children: [
            if (prefs.mascotEnabled)
              GestureDetector(
                onTap: () => context.push('/mascot'),
                child: OrthoMascot(size: 96, mood: MascotMood.proud, outfit: prefs.mascotOutfit, accessory: prefs.mascotAccessory, scene: prefs.mascotScene),
              )
            else
              ProgressRing(value: level.progress, size: 80, center: Text('${level.level}', style: t.textTheme.headlineSmall)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Nível ${level.level}', style: t.textTheme.headlineSmall),
                Text(levelTitle(level.level), style: t.textTheme.titleSmall?.copyWith(color: t.colorScheme.primary)),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(value: level.progress, minHeight: 10, color: OrthoColors.gold),
                ),
                const SizedBox(height: 4),
                Text('${level.xpIntoLevel}/${level.xpForNext} XP para o nível ${level.level + 1} · total ${level.totalXp} XP',
                    style: t.textTheme.bodySmall),
                if (next != null) Text('Próximo título: ${next.value} (nível ${next.key})', style: t.textTheme.bodySmall),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 8),
        Text('Os níveis representam sua dedicação à rotina, não a evolução clínica do tratamento.',
            style: t.textTheme.labelSmall, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _StatTile(icon: Icons.local_fire_department_rounded, value: '${streak?.current ?? 0}', label: 'dias de sequência', color: OrthoColors.flame)),
          const SizedBox(width: 8),
          Expanded(child: _StatTile(icon: Icons.task_alt_rounded, value: '${stats?.dailyRoutineDays ?? 0}', label: 'rotinas completas', color: OrthoColors.emerald)),
          const SizedBox(width: 8),
          Expanded(child: _StatTile(icon: Icons.military_tech_rounded, value: '${unlocked.length}/${achievementCatalog.length}', label: 'medalhas', color: OrthoColors.purple)),
        ]),
        const SizedBox(height: 16),
        for (final r in Rarity.values) ...[
          Text('Medalhas ${r.label.toLowerCase()}s', style: t.textTheme.titleMedium?.copyWith(color: rarityColor(r))),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: .72,
            children: [
              for (final a in achievementCatalog.where((a) => a.rarity == r))
                InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _detail(context, a, unlocked[a.id], stats),
                  child: Column(children: [
                    MedalBadge(def: a, unlocked: unlocked.containsKey(a.id), size: 64),
                    const SizedBox(height: 6),
                    Text(a.title, textAlign: TextAlign.center, maxLines: 2, style: t.textTheme.labelMedium),
                    if (!unlocked.containsKey(a.id) && stats != null)
                      Text('${a.progress(stats).clamp(0, a.target)}/${a.target}', style: t.textTheme.labelSmall),
                  ]),
                ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        SectionCard(
          title: 'Como ganhar XP',
          icon: Icons.bolt_rounded,
          child: Column(children: [
            for (final a in XpActivity.values)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(children: [Expanded(child: Text(a.label)), Text('${a.amount} XP', style: t.textTheme.labelLarge)]),
              ),
            const SizedBox(height: 6),
            Text('Exceder metas clínicas não gera pontos extras. Registrar desconforto nunca gera nem retira pontos.',
                style: t.textTheme.bodySmall),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Histórico de XP',
          icon: Icons.receipt_long_rounded,
          child: Column(children: [
            for (final x in ref.watch(_recentXp).value ?? const [])
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(x.reason),
                subtitle: Text(DateFormat('dd/MM HH:mm').format(x.at.toLocal())),
                trailing: Text('+${x.amount}', style: t.textTheme.labelLarge?.copyWith(color: t.colorScheme.primary)),
              ),
          ]),
        ),
      ]),
    );
  }

  void _detail(BuildContext context, AchievementDef a, DateTime? at, AchievementStats? stats) => showModalBottomSheet<void>(
        context: context,
        builder: (c) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              MedalBadge(def: a, unlocked: at != null, size: 88),
              const SizedBox(height: 12),
              Text(a.title, style: Theme.of(c).textTheme.titleLarge),
              Text('Medalha ${a.rarity.label}', style: TextStyle(color: rarityColor(a.rarity), fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text(a.description, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              if (at != null)
                Text('Conquistada em ${DateFormat('dd/MM/yyyy').format(at.toLocal())}')
              else if (stats != null)
                Text('Progresso: ${a.progress(stats).clamp(0, a.target)}/${a.target}'),
            ]),
          ),
        ),
      );
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.icon, required this.value, required this.label, required this.color});
  final IconData icon;
  final String value;
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(children: [
            Icon(icon, color: color),
            Text(value, style: Theme.of(context).textTheme.titleLarge),
            Text(label, style: Theme.of(context).textTheme.labelSmall, textAlign: TextAlign.center),
          ]),
        ),
      );
}
