import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../core/notifications/reminder_planner.dart';
import '../../../core/settings/settings_repository.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../calendar/data/appointment_repository.dart';
import '../../gamification/data/routine_engine.dart';
import '../../gamification/domain/achievements.dart';
import '../../gamification/domain/levels.dart';
import '../../gamification/presentation/achievement_visuals.dart';
import '../../gamification/presentation/celebration.dart';
import '../../mascot/domain/mascot_catalog.dart';
import '../../mascot/presentation/mascot_painter.dart';
import '../../profile/presentation/avatar.dart';
import '../../treatment_journey/data/journey_repository.dart';
import '../../wear/domain/wear_calculator.dart';
import '../../security/widgets/protect_smile_card.dart';
import '../../adherence/presentation/adherence_widgets.dart';
import '../../elastics/presentation/elastic_widgets.dart';
import '../domain/missions.dart';
import 'dashboard_widgets.dart';

final _stagesProvider = StreamProvider((ref) => ref.watch(journeyRepositoryProvider).watchStages());

/// Sugestão de ajuste de lembrete com base no padrão real do paciente.
class ReminderSuggestion {
  const ReminderSuggestion(this.item, this.suggestedMinutes);
  final RoutineItem item;
  final int suggestedMinutes;
}

final reminderSuggestionProvider = FutureProvider<ReminderSuggestion?>((ref) async {
  final items = ref.watch(routineItemsProvider).value ?? const [];
  final prefs = ref.watch(appSettingsProvider).value;
  final now = ref.watch(clockProvider)();
  final from = DateTime(now.year, now.month, now.day - 14);
  final comps = await ref.watch(routineRepositoryProvider).completions(dayKey(from), dayKey(now));
  for (final i in items) {
    // Nunca sugerir mudança em itens de origem profissional/prescrita.
    if (i.origin != 'personal' || i.minutesOfDay == null || !i.remind) continue;
    if (prefs?.raw.containsKey('${SettingKeys.dismissedSuggestionPrefix}${i.id}:${i.minutesOfDay}') ?? false) continue;
    final times = comps.where((c) => c.taskKey == 'routine:${i.id}' && c.status == 'done').map((c) => c.completedAt).toList();
    final s = suggestReminderShift(times, i.minutesOfDay!);
    if (s != null) return ReminderSuggestion(i, s);
  }
  return null;
});

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshot = ref.watch(todaySnapshotProvider);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            await ref.read(routineEngineProvider).catchUp();
            ref.invalidate(todaySnapshotProvider);
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            children: [
              const _Header(),
              const SizedBox(height: 12),
              const _ModuleQuickNav(),
              const SizedBox(height: 12),
              const ProtectSmileCard(),
              const DailyAdherenceCard(),
              const SizedBox(height: 16),
              const ElasticReplacementCard(bottomSpacing: 16),
              const WeeklyElasticChallengeCard(bottomSpacing: 16),
              const _TreatmentHero(),
              const SizedBox(height: 16),
              const _SuggestionCard(),
              AsyncView<DaySnapshot>(
                value: snapshot,
                loading: const Column(children: [Skeleton(height: 220, radius: 22)]),
                data: (s) => _MissionsCard(snapshot: s),
              ),
              const SizedBox(height: 16),
              const _WearCard(),
              const _InstructionsBanner(),
              const SizedBox(height: 16),
              const _QuickActions(),
              const SizedBox(height: 16),
              const _WeekCard(),
              const SizedBox(height: 16),
              const _RecentMedals(),
              const SizedBox(height: 16),
              const _MascotTip(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _quickLog(context, ref),
        icon: const Icon(Icons.add_task_rounded),
        label: const Text('Registro rápido'),
      ),
    );
  }

  static Future<void> _quickLog(BuildContext context, WidgetRef ref) async {
    final snap = await ref.read(todaySnapshotProvider.future);
    final modules = ref.read(wearModulesProvider);
    final open = ref.read(openSessionsProvider).value ?? const [];
    if (!context.mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (c) => SafeArea(
        child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), children: [
          Text('Registro rápido', style: Theme.of(c).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final m in snap.missions.where((m) => m.type == MissionType.routine && !m.isResolved))
            ListTile(
              leading: Icon(missionIcon(m)),
              title: Text(m.title),
              trailing: const Icon(Icons.check_circle_outline),
              onTap: () {
                Navigator.pop(c);
                runMission(context, ref, m);
              },
            ),
          for (final k in modules)
            ListTile(
              leading: Icon(open.any((s) => s.kind == k.name) ? Icons.stop_circle_rounded : Icons.play_circle_rounded),
              title: Text(open.any((s) => s.kind == k.name) ? 'Parar ${k.label.toLowerCase()}' : 'Iniciar ${k.label.toLowerCase()}'),
              onTap: () async {
                Navigator.pop(c);
                final repo = ref.read(wearRepositoryProvider);
                if (open.any((s) => s.kind == k.name)) {
                  await repo.stop(k);
                  final o = await ref.read(routineEngineProvider).checkDay(ref.read(clockProvider)());
                  if (context.mounted) await celebrate(context, ref, o);
                } else {
                  await repo.start(k);
                }
              },
            ),
          if (modules.contains(WearKind.elastics))
            ListTile(
              leading: const Icon(Icons.all_inclusive_rounded),
              title: const Text('Troquei os elásticos'),
              onTap: () async {
                Navigator.pop(c);
                await registerElasticChange(context, ref);
              },
            ),
          ListTile(
            leading: const Icon(Icons.healing_rounded),
            title: const Text('Registrar desconforto'),
            onTap: () {
              Navigator.pop(c);
              context.push('/discomfort/new');
            },
          ),
        ]),
      ),
    );
  }
}

/// Cabeçalho inteligente: marca, saudação, sequência, notificações e perfil.
class _Header extends ConsumerWidget {
  const _Header();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final l = AppLocalizations.of(context);
    final profile = ref.watch(profileProvider).value;
    final level = ref.watch(levelProvider);
    final streak = ref.watch(hygieneStreakProvider).value;
    final unread = ref.watch(unreadInboxProvider).value ?? 0;
    final now = ref.watch(clockProvider)();
    final name = profile?.displayName ?? '';
    final greeting = now.hour < 12
        ? l.greetingMorning(name)
        : now.hour < 18
            ? l.greetingAfternoon(name)
            : l.greetingEvening(name);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        const OrthoLogo(size: 34),
        const SizedBox(width: 8),
        Expanded(
          child: Text('ORTHO LIFE',
              overflow: TextOverflow.ellipsis,
              style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1.2, color: t.colorScheme.primary)),
        ),
        Tooltip(
          message: 'Consistência e conquistas',
          child: InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: () => context.push('/adherence'),
            child: FlameBadge(days: streak?.current ?? 0, milestoneIndex: streak?.milestoneIndex ?? -1, size: 42),
          ),
        ),
        IconButton(
          tooltip: unread == 0 ? 'Notificações' : 'Notificações: $unread não lida(s)',
          onPressed: () => context.push('/notifications'),
          icon: Badge(
            isLabelVisible: unread > 0,
            label: Text(unread > 99 ? '99+' : '$unread'),
            child: const Icon(Icons.notifications_rounded),
          ),
        ),
        Semantics(
          button: true,
          label: 'Abrir perfil',
          child: GestureDetector(onTap: () => context.go('/profile'), child: ProfileAvatar(profile: profile, size: 40)),
        ),
      ]),
      const SizedBox(height: 10),
      Text(greeting, style: t.textTheme.titleLarge, overflow: TextOverflow.ellipsis, maxLines: 2),
      const SizedBox(height: 4),
      InkWell(
        onTap: () => context.go('/achievements'),
        child: Row(children: [
          Flexible(child: InfoPill(label: 'Nível ${level.level} · ${levelTitle(level.level)}', icon: Icons.bolt_rounded)),
        ]),
      ),
    ]);
  }
}

/// Logotipo vetorial (sem imagem externa).
class OrthoLogo extends StatelessWidget {
  const OrthoLogo({super.key, this.size = 36});
  final double size;
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(size * .3),
          gradient: const LinearGradient(
            colors: [OrthoColors.turquoise, OrthoColors.ocean],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Icon(Icons.sentiment_very_satisfied_rounded, color: Colors.white, size: size * .66),
      );
}

/// Acesso rápido aos módulos (rolagem horizontal, sem estouro em telas pequenas).
class _ModuleQuickNav extends StatelessWidget {
  const _ModuleQuickNav();
  static const _items = <(IconData, String, String, Color)>[
    (Icons.dashboard_rounded, 'Painel', '/adherence', OrthoColors.turquoise),
    (Icons.all_inclusive_rounded, 'Elásticos', '/elastics', OrthoColors.elasticOrange),
    (Icons.clean_hands_rounded, 'Higiene', '/hygiene', OrthoColors.turquoise),
    (Icons.shield_moon_rounded, 'Contenção', '/wear/retainer', OrthoColors.violet),
    (Icons.nightlight_round, 'Aparelho móvel', '/wear/removable', OrthoColors.ocean),
    (Icons.layers_rounded, 'Alinhadores', '/wear/aligner', OrthoColors.success),
    (Icons.event_rounded, 'Consultas', '/calendar', OrthoColors.ocean),
    (Icons.photo_library_rounded, 'Evolução', '/evolution', OrthoColors.violet),
    (Icons.emoji_events_rounded, 'Conquistas', '/achievements', OrthoColors.gold),
    (Icons.description_rounded, 'Relatórios', '/reports', OrthoColors.textMuted),
  ];

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    // Row dentro de rolagem horizontal: a altura acompanha o tamanho da fonte.
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (final (icon, label, route, color) in _items)
          SizedBox(
            width: 80,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => route == '/evolution' || route == '/achievements' ? context.go(route) : context.push(route),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
                child: Column(children: [
                  CircleAvatar(radius: 22, backgroundColor: color.withValues(alpha: .14), child: Icon(icon, color: color)),
                  const SizedBox(height: 4),
                  Text(label, maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: t.textTheme.labelSmall),
                ]),
              ),
            ),
          ),
      ]),
    );
  }
}

class _TreatmentHero extends ConsumerWidget {
  const _TreatmentHero();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final profile = ref.watch(profileProvider).value;
    final next = ref.watch(nextAppointmentProvider).value;
    final stages = ref.watch(_stagesProvider).value ?? const [];
    final stage = JourneyRepository.currentStage(stages);
    final now = ref.watch(clockProvider)();
    final days = profile?.treatmentStart == null ? null : startOfLocalDay(now).difference(startOfLocalDay(profile!.treatmentStart!)).inDays;
    final level = ref.watch(levelProvider);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          colors: [t.colorScheme.primary, Color.lerp(t.colorScheme.primary, OrthoColors.emeraldDark, .6)!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: DefaultTextStyle(
        style: t.textTheme.bodyMedium!.copyWith(color: Colors.white),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(days == null ? 'Seu tratamento' : '$days dias de tratamento',
                    style: t.textTheme.headlineSmall?.copyWith(color: Colors.white)),
                const SizedBox(height: 4),
                InkWell(
                  onTap: () => context.push('/journey'),
                  child: Text(stage == null ? 'Defina sua etapa atual na Jornada ›' : 'Etapa: ${stage.name} ›',
                      style: const TextStyle(color: Colors.white70)),
                ),
              ]),
            ),
            ProgressRing(
              value: level.progress,
              size: 64,
              stroke: 7,
              color: OrthoColors.gold,
              semanticsLabel: 'Progresso para o próximo nível',
              center: Text('${level.level}', style: t.textTheme.titleLarge?.copyWith(color: Colors.white)),
            ),
          ]),
          const SizedBox(height: 14),
          InkWell(
            onTap: () => next == null ? context.push('/appointment/new') : context.push('/appointment/${next.id}'),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: .16), borderRadius: BorderRadius.circular(16)),
              child: Row(children: [
                const Icon(Icons.event_rounded, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    next == null
                        ? 'Nenhuma consulta registrada · adicionar'
                        : 'Próxima: ${appointmentTypes[next.type]} · ${DateFormat("EEE, dd/MM 'às' HH:mm", 'pt_BR').format(next.startAt.toLocal())}',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.white),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

class _MissionsCard extends StatelessWidget {
  const _MissionsCard({required this.snapshot});
  final DaySnapshot snapshot;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final ms = snapshot.missions;
    final done = ms.where((m) => m.isResolved).length;
    return SectionCard(
      title: 'Missões de hoje',
      icon: Icons.flag_rounded,
      trailing: ms.isEmpty ? null : Text('$done/${ms.length}', style: t.textTheme.labelLarge),
      child: ms.isEmpty
          ? EmptyState(
              icon: Icons.checklist_rounded,
              title: 'Nenhuma missão hoje',
              message: 'Configure sua rotina de higiene e as orientações do seu ortodontista para gerar missões.',
              action: OutlinedButton(onPressed: () => context.push('/routine'), child: const Text('Configurar rotina')),
            )
          : Column(children: [
              if (snapshot.dailyComplete)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: t.colorScheme.primaryContainer, borderRadius: BorderRadius.circular(14)),
                  child: Row(children: [
                    Icon(Icons.celebration_rounded, color: t.colorScheme.onPrimaryContainer),
                    const SizedBox(width: 8),
                    Expanded(child: Text('Rotina do dia concluída! +50 XP', style: TextStyle(color: t.colorScheme.onPrimaryContainer, fontWeight: FontWeight.w700))),
                  ]),
                ),
              for (final m in ms) MissionTile(mission: m),
            ]),
    );
  }
}

class _WearCard extends ConsumerWidget {
  const _WearCard();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modules = ref.watch(wearModulesProvider);
    if (modules.isEmpty) return const SizedBox.shrink();
    final open = ref.watch(openSessionsProvider).value ?? const [];
    final snap = ref.watch(todaySnapshotProvider).value;
    final t = Theme.of(context);
    return SectionCard(
      title: 'Uso de dispositivos hoje',
      icon: Icons.timer_rounded,
      child: TickerBuilder(
        period: const Duration(seconds: 30),
        builder: (context) => Column(children: [
          for (final k in modules)
            Builder(builder: (context) {
              final running = open.any((s) => s.kind == k.name);
              final d = snap?.wear[k];
              final pct = d?.adherencePercent;
              return ListTile(
                contentPadding: EdgeInsets.zero,
                onTap: () => context.push('/wear/${k.name}'),
                leading: ProgressRing(
                  value: (pct ?? 0) / 100,
                  size: 44,
                  stroke: 5,
                  center: Icon(running ? Icons.play_arrow_rounded : Icons.pause_rounded, size: 18, color: t.colorScheme.primary),
                ),
                title: Text(k.label),
                subtitle: Text([
                  formatDurationShort(d?.worn ?? Duration.zero),
                  if (d?.targetHours != null) 'de ${d!.targetHours!.toStringAsFixed(d.targetHours! % 1 == 0 ? 0 : 1)} h prescritas',
                  if (running) 'em uso',
                ].join(' · ')),
                trailing: IconButton.filledTonal(
                  tooltip: running ? 'Parar' : 'Iniciar',
                  icon: Icon(running ? Icons.stop_rounded : Icons.play_arrow_rounded),
                  onPressed: () async {
                    haptic(ref);
                    final repo = ref.read(wearRepositoryProvider);
                    if (running) {
                      await repo.stop(k);
                      final o = await ref.read(routineEngineProvider).checkDay(ref.read(clockProvider)());
                      if (context.mounted) await celebrate(context, ref, o);
                    } else {
                      await repo.start(k);
                    }
                  },
                ),
              );
            }),
        ]),
      ),
    );
  }
}

class _InstructionsBanner extends ConsumerWidget {
  const _InstructionsBanner();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final n = ref.watch(unreadInstructionsProvider).value ?? 0;
    if (n == 0) return const SizedBox.shrink();
    final t = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Material(
        color: OrthoColors.purple.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(20),
        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          onTap: () => context.push('/instructions'),
          leading: const Icon(Icons.mark_email_unread_rounded, color: OrthoColors.purple),
          title: Text(n == 1 ? '1 orientação pós-consulta pendente' : '$n orientações pós-consulta pendentes',
              style: t.textTheme.titleSmall),
          subtitle: const Text('Toque para ler e confirmar'),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();
  @override
  Widget build(BuildContext context) {
    Widget action(IconData i, String label, String route, Color c) => Expanded(
          child: Card(
            child: InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () => context.push(route),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Column(children: [
                  CircleAvatar(backgroundColor: c.withValues(alpha: .15), child: Icon(i, color: c)),
                  const SizedBox(height: 6),
                  Text(label, style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center),
                ]),
              ),
            ),
          ),
        );
    return Row(children: [
      action(Icons.healing_rounded, 'Desconforto', '/discomfort/new', OrthoColors.danger),
      const SizedBox(width: 8),
      action(Icons.photo_camera_rounded, 'Fotografia', '/photos', OrthoColors.blue),
      const SizedBox(width: 8),
      action(Icons.brush_rounded, 'Escovar', '/hygiene/timer', OrthoColors.emerald),
      const SizedBox(width: 8),
      action(Icons.forum_rounded, 'Assistente', '/assistant', OrthoColors.purple),
    ]);
  }
}

class _SuggestionCard extends ConsumerWidget {
  const _SuggestionCard();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(reminderSuggestionProvider).value;
    if (s == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: SectionCard(
        title: 'Sugestão de lembrete',
        icon: Icons.lightbulb_rounded,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Você costuma concluir "${s.item.title}" por volta de ${formatMinutesOfDay(s.suggestedMinutes + 10)}, '
              'mas o lembrete está às ${formatMinutesOfDay(s.item.minutesOfDay!)}. Deseja ajustar para ${formatMinutesOfDay(s.suggestedMinutes)}?'),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(
              onPressed: () => ref
                  .read(settingsRepositoryProvider)
                  .set('${SettingKeys.dismissedSuggestionPrefix}${s.item.id}:${s.item.minutesOfDay}', '1'),
              child: const Text('Manter'),
            ),
            FilledButton(
              onPressed: () async {
                await ref
                    .read(routineRepositoryProvider)
                    .updateItem(s.item.id, RoutineItemsCompanion(minutesOfDay: Value(s.suggestedMinutes)));
                if (context.mounted) showSnack(context, 'Lembrete ajustado.');
              },
              child: const Text('Ajustar'),
            ),
          ]),
        ]),
      ),
    );
  }
}

class _WeekCard extends ConsumerWidget {
  const _WeekCard();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final week = ref.watch(weekSummaryProvider);
    return SectionCard(
      title: 'Resumo da semana',
      icon: Icons.insights_rounded,
      trailing: TextButton(onPressed: () => context.push('/reports'), child: const Text('Relatórios')),
      child: AsyncView<List<DaySnapshot>>(
        value: week,
        loading: const Skeleton(height: 90),
        data: (days) {
          final completeDays = days.where((d) => d.dailyComplete).length;
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              for (final d in days)
                Expanded(
                  child: Builder(builder: (_) {
                    final rel = d.missions.where((m) => m.countsForDailyRoutine).toList();
                    final v = rel.isEmpty ? 0.0 : rel.where((m) => m.isResolved).length / rel.length;
                    return Column(children: [
                      Container(
                        height: 60,
                        alignment: Alignment.bottomCenter,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 500),
                          width: 18,
                          height: 6 + 54 * v,
                          decoration: BoxDecoration(
                            color: d.dailyComplete ? t.colorScheme.primary : t.colorScheme.primary.withValues(alpha: .35),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(DateFormat('EEEEE', 'pt_BR').format(d.day).toUpperCase(), style: t.textTheme.labelSmall),
                    ]);
                  }),
                ),
            ]),
            const SizedBox(height: 10),
            Text('$completeDays de 7 dias com a rotina completa', style: t.textTheme.bodySmall),
          ]);
        },
      ),
    );
  }
}

class _RecentMedals extends ConsumerWidget {
  const _RecentMedals();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(achievementsProvider).value ?? const [];
    if (list.isEmpty) return const SizedBox.shrink();
    return SectionCard(
      title: 'Medalhas recentes',
      icon: Icons.military_tech_rounded,
      onTap: () => context.go('/achievements'),
      child: SizedBox(
        height: 92,
        child: ListView(scrollDirection: Axis.horizontal, children: [
          for (final a in list.take(6))
            if (achievementById(a.achievementId) case final def?)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: SizedBox(
                  width: 72,
                  child: Column(children: [
                    MedalBadge(def: def, unlocked: true, size: 56),
                    const SizedBox(height: 4),
                    Text(def.title, maxLines: 2, textAlign: TextAlign.center, style: Theme.of(context).textTheme.labelSmall),
                  ]),
                ),
              ),
        ]),
      ),
    );
  }
}

class _MascotTip extends ConsumerWidget {
  const _MascotTip();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appSettingsProvider).value ?? const AppPrefs({});
    if (!prefs.mascotEnabled) return const SizedBox.shrink();
    final now = ref.watch(clockProvider)();
    final msg = mascotMessages[now.difference(DateTime(2026)).inDays % mascotMessages.length];
    final snap = ref.watch(todaySnapshotProvider).value;
    final mood = (snap?.dailyComplete ?? false) ? MascotMood.proud : (now.hour >= 21 ? MascotMood.sleepy : MascotMood.happy);
    return SectionCard(
      onTap: () => context.push('/mascot'),
      child: Row(children: [
        OrthoMascot(size: 72, mood: mood, outfit: prefs.mascotOutfit, accessory: prefs.mascotAccessory),
        const SizedBox(width: 12),
        Expanded(child: Text(msg, style: Theme.of(context).textTheme.bodyMedium)),
      ]),
    );
  }
}
