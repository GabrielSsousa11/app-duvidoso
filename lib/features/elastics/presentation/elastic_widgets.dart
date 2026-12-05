import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';
import '../../adherence/presentation/adherence_widgets.dart';
import '../../dashboard/presentation/dashboard_widgets.dart';
import '../../gamification/data/routine_engine.dart';
import '../../gamification/domain/xp_rules.dart';
import '../../gamification/presentation/celebration.dart';
import '../../wear/data/wear_repository.dart';
import '../../wear/domain/wear_calculator.dart';
import '../domain/challenge_engine.dart';
import '../domain/elastic_schedule_engine.dart';

String hhmm(DateTime t) => DateFormat('HH:mm').format(t.toLocal());

/// "às 13:00", "amanhã às 07:00" ou "dd/MM às HH:mm".
String whenLabel(DateTime at, DateTime now) {
  final a = at.toLocal(), n = now.toLocal();
  final d = DateTime(a.year, a.month, a.day).difference(DateTime(n.year, n.month, n.day)).inDays;
  if (d == 0) return 'às ${hhmm(a)}';
  if (d == 1) return 'amanhã às ${hhmm(a)}';
  if (d == -1) return 'ontem às ${hhmm(a)}';
  return '${DateFormat('dd/MM').format(a)} às ${hhmm(a)}';
}

String countdownText(Duration d) {
  final neg = d.isNegative;
  final a = d.abs();
  final h = a.inHours, m = a.inMinutes % 60, s = a.inSeconds % 60;
  final core = h > 0
      ? '${h}h ${m.toString().padLeft(2, '0')}min'
      : '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  return neg ? 'há $core' : core;
}

/// Descrição dos elásticos a partir da prescrição (só o que foi informado).
String elasticTitle(Prescription? p) {
  if (p == null) return 'Elásticos';
  final detail = [p.elasticSize, p.elasticForce].whereType<String>().where((s) => s.trim().isNotEmpty).join(' ');
  final cls = p.elasticClass?.trim();
  final base = (cls == null || cls.isEmpty) ? 'Elásticos' : 'Elásticos $cls';
  return detail.isEmpty ? base : '$base ($detail)';
}

String protocolLabel(Prescription? p, ElasticChangePlan? plan) {
  if (plan == null) return 'Não informada';
  final n = plan.scheduledPerDay;
  return switch (plan.protocol) {
    ChangeProtocol.interval => 'A cada ${fmtNumber(plan.intervalHours ?? 0)} h (até $n/dia)',
    ChangeProtocol.times => '$n trocas/dia · ${plan.slots.map((s) => _fmtMin(s.minutes)).join(', ')}',
    ChangeProtocol.moments => '$n trocas/dia · ${plan.slots.map((s) => s.label ?? _fmtMin(s.minutes)).join(', ')}',
    ChangeProtocol.free => '$n trocas/dia',
  };
}

String _fmtMin(int m) => '${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';

/// Selo com a origem da orientação. Registros do paciente nunca aparecem
/// como prescrição profissional verificada.
class ElasticPrescriptionBadge extends StatelessWidget {
  const ElasticPrescriptionBadge({super.key, required this.source});
  final String source;
  @override
  Widget build(BuildContext context) {
    final verified = source == PrescriptionSource.professionalRemote;
    final inPerson = source == PrescriptionSource.professionalInPerson;
    final color = verified ? OrthoColors.success : (inPerson ? OrthoColors.ocean : OrthoColors.textMuted);
    final label = verified ? 'Profissional verificado' : (inPerson ? 'Registro no consultório' : 'Informado por você');
    return Tooltip(
      message: PrescriptionSource.label(source),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: color.withValues(alpha: .12), borderRadius: BorderRadius.circular(20)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              verified ? Icons.verified_rounded : (inPerson ? Icons.medical_services_rounded : Icons.edit_note_rounded),
              size: 14,
              color: color,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Contagem regressiva visual. Só exibe: a fonte da verdade é o horário
/// persistido da próxima troca, recalculado a cada segundo.
class ElasticCountdownWidget extends StatelessWidget {
  const ElasticCountdownWidget({super.key, required this.countdown, this.color});
  final Duration countdown;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Semantics(
      label: countdown.isNegative ? 'Troca atrasada' : 'Tempo até a próxima troca',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer_outlined, size: 18, color: color ?? t.colorScheme.onSurface),
          const SizedBox(width: 6),
          Text(
            countdownText(countdown),
            style: t.textTheme.titleMedium?.copyWith(
              color: color,
              fontFeatures: const [FontFeature.tabularFigures()],
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _StateStyle {
  const _StateStyle(this.color, this.icon, this.message);
  final Color color;
  final IconData icon;
  final String message;
}

_StateStyle _style(ElasticCardState s) => switch (s) {
  ElasticCardState.noRoutine => const _StateStyle(
    OrthoColors.textMuted,
    Icons.info_outline_rounded,
    'Nenhuma rotina de troca cadastrada.',
  ),
  ElasticCardState.paused => const _StateStyle(
    OrthoColors.textMuted,
    Icons.pause_circle_outline_rounded,
    'Troca pausada conforme a orientação registrada.',
  ),
  ElasticCardState.upToDate => const _StateStyle(
    OrthoColors.success,
    Icons.check_circle_rounded,
    'Seus elásticos estão em dia!',
  ),
  ElasticCardState.approaching => const _StateStyle(
    OrthoColors.bandYellow,
    Icons.hourglass_bottom_rounded,
    'Sua próxima troca está chegando.',
  ),
  ElasticCardState.due => const _StateStyle(
    OrthoColors.elasticOrange,
    Icons.notifications_active_rounded,
    'Hora da Troca!',
  ),
  ElasticCardState.overdue => const _StateStyle(
    OrthoColors.bandCoral,
    Icons.error_outline_rounded,
    'Você possui uma troca pendente.',
  ),
  ElasticCardState.allDone => const _StateStyle(
    OrthoColors.success,
    Icons.task_alt_rounded,
    'Você registrou todas as trocas programadas para hoje.',
  ),
};

/// Registra a troca com proteção contra toques repetidos, confirmação e "Desfazer".
Future<EngineOutcome?> registerElasticChange(BuildContext context, WidgetRef ref) async {
  haptic(ref);
  final engine = ref.read(routineEngineProvider);
  final o = await engine.logElasticChange();
  if (!context.mounted) return o;
  if (o.duplicate) {
    // Toque repetido: ignorado. O aviso anterior (com "Desfazer") continua visível.
    return o;
  }
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: Text(o.xpGained > 0 ? 'Troca registrada · +${o.xpGained} XP' : 'Troca registrada'),
      duration: const Duration(seconds: 6),
      action: SnackBarAction(
        label: 'Desfazer',
        onPressed: () async {
          await engine.undoElasticChange(o.replacementId!);
          messenger.showSnackBar(const SnackBar(content: Text('Registro desfeito.')));
        },
      ),
    ),
  );
  if (o.newAchievements.isNotEmpty || o.levelUpTo != null) {
    await celebrate(context, ref, o);
  }
  return o;
}

Future<void> justifyPendingChange(BuildContext context, WidgetRef ref) async {
  const reasons = [
    'Esqueci de trocar no horário',
    'Elástico arrebentou ou acabou',
    'Orientação do ortodontista',
    'Estava comendo / higienizando',
    'Outro motivo',
  ];
  final r = await showModalBottomSheet<String>(
    context: context,
    builder: (c) => SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          const ListTile(
            title: Text('Justificar troca pendente'),
            subtitle: Text('A justificativa resolve o alerta, sem XP.'),
          ),
          for (final x in reasons) ListTile(title: Text(x), onTap: () => Navigator.pop(c, x)),
        ],
      ),
    ),
  );
  if (r == null) return;
  await ref.read(routineEngineProvider).justifyElasticChange(r);
  if (context.mounted) showSnack(context, 'Justificativa registrada.');
}

/// Cartão "Troca dos Elásticos" (painel).
class ElasticReplacementCard extends ConsumerStatefulWidget {
  const ElasticReplacementCard({super.key, this.showWhenEmpty = false, this.bottomSpacing = 0});

  /// No painel, o cartão só aparece se houver prescrição ou módulo de elásticos.
  final bool showWhenEmpty;

  /// Espaço abaixo do cartão (só quando ele é exibido).
  final double bottomSpacing;
  @override
  ConsumerState<ElasticReplacementCard> createState() => _ElasticReplacementCardState();
}

class _ElasticReplacementCardState extends ConsumerState<ElasticReplacementCard> {
  bool _busy = false;
  bool _confirmed = false;

  Future<void> _register() async {
    if (_busy) return; // impede duplo clique enquanto grava
    setState(() => _busy = true);
    try {
      final o = await registerElasticChange(context, ref);
      if (mounted && o != null && !o.duplicate) {
        setState(() => _confirmed = true);
        Future.delayed(const Duration(milliseconds: 1600), () {
          if (mounted) setState(() => _confirmed = false);
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final inputs = ref.watch(elasticInputsProvider);
    final modules = ref.watch(wearModulesProvider);
    final value = inputs.value;
    if (value == null) {
      return inputs.hasError ? const SizedBox.shrink() : const Skeleton(height: 200, radius: 22);
    }
    if (!widget.showWhenEmpty && value.prescription == null && !modules.contains(WearKind.elastics)) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.only(bottom: widget.bottomSpacing),
      child: TickerBuilder(
        builder: (context) {
          final now = ref.read(clockProvider)();
          return _content(context, value, value.evaluate(now), now);
        },
      ),
    );
  }

  Widget _content(BuildContext context, ElasticInputs inputs, ElasticScheduleStatus s, DateTime now) {
    final t = Theme.of(context);
    final p = inputs.prescription;
    final st = _style(s.state);
    final noRoutine = s.state == ElasticCardState.noRoutine;
    final xpEligible = s.scheduledToday > 0 && s.doneToday < s.scheduledToday;
    Widget info(String label, String value) => Container(
      constraints: const BoxConstraints(minWidth: 130),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: t.colorScheme.surfaceContainerHighest.withValues(alpha: .45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: t.textTheme.labelSmall?.copyWith(color: t.colorScheme.onSurfaceVariant)),
          Text(value, style: t.textTheme.labelLarge),
        ],
      ),
    );

    return Card(
      child: InkWell(
        onTap: () => context.push('/elastics'),
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: OrthoColors.elasticOrange.withValues(alpha: .15),
                    child: const Icon(Icons.local_fire_department_rounded, color: OrthoColors.elasticOrange),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Troca dos Elásticos', style: t.textTheme.titleMedium),
                        if (p != null)
                          Text(elasticTitle(p), style: t.textTheme.bodySmall, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  if (p != null) Flexible(child: ElasticPrescriptionBadge(source: p.source)),
                ],
              ),
              const SizedBox(height: 12),
              if (p != null && !noRoutine) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (p.elasticType != null) info('Tipo', p.elasticType!),
                    if (p.positioning != null) info('Posicionamento', p.positioning!),
                    if (p.hoursPerDay != null) info('Uso prescrito', '${fmtNumber(p.hoursPerDay!)} h/dia'),
                    info('Frequência', protocolLabel(p, inputs.plan)),
                    info('Última troca', s.lastChange == null ? 'Sem registro' : whenLabel(s.lastChange!, now)),
                    info('Trocas hoje', '${s.doneToday} de ${s.scheduledToday}'),
                    if (s.nextChange != null) info('Próxima troca', whenLabel(s.nextChange!, now)),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: st.color.withValues(alpha: .13),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: st.color.withValues(alpha: .45)),
                ),
                child: Row(
                  children: [
                    Icon(st.icon, color: st.color),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(st.message, style: t.textTheme.titleSmall),
                          if (s.state == ElasticCardState.upToDate && s.nextChange != null)
                            Text('Próxima troca ${whenLabel(s.nextChange!, now)}', style: t.textTheme.bodySmall),
                          if (s.state == ElasticCardState.upToDate &&
                              s.nextChange == null &&
                              inputs.plan?.protocol == ChangeProtocol.interval)
                            Text('Registre a primeira troca para iniciar a contagem.', style: t.textTheme.bodySmall),
                          if (noRoutine)
                            Text(
                              'Sem orientação registrada, nenhum alerta de troca é emitido.',
                              style: t.textTheme.bodySmall,
                            ),
                        ],
                      ),
                    ),
                    if (s.countdown != null &&
                        (s.state == ElasticCardState.approaching ||
                            s.state == ElasticCardState.due ||
                            s.state == ElasticCardState.overdue))
                      ElasticCountdownWidget(
                        countdown: s.countdown!,
                        color: s.state == ElasticCardState.approaching ? null : st.color,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              if (noRoutine)
                OutlinedButton.icon(
                  onPressed: () => context.push('/prescription/elastics'),
                  icon: const Icon(Icons.edit_calendar_rounded),
                  label: const Text('Cadastrar orientação de troca'),
                )
              else if (s.state != ElasticCardState.paused) ...[
                AnimatedScale(
                  scale: s.state == ElasticCardState.due ? 1.03 : 1,
                  duration: const Duration(milliseconds: 300),
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: _confirmed ? OrthoColors.success : OrthoColors.elasticOrange,
                      foregroundColor: Colors.white,
                      minimumSize: Size.fromHeight(s.state == ElasticCardState.due ? 58 : 52),
                    ),
                    onPressed: _busy ? null : _register,
                    icon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: _busy
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : Icon(
                              _confirmed ? Icons.check_circle_rounded : Icons.autorenew_rounded,
                              key: ValueKey(_confirmed),
                            ),
                    ),
                    label: Text(
                      _confirmed
                          ? 'Troca registrada!'
                          : xpEligible
                          ? 'Troquei os Elásticos Agora (+${XpActivity.elasticChange.amount} XP)'
                          : 'Registrar troca extra',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                if (s.state == ElasticCardState.overdue) ...[
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => justifyPendingChange(context, ref),
                    icon: const Icon(Icons.edit_note_rounded),
                    label: const Text('Justificar troca pendente'),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

Color challengeColor(ChallengeDayState s) => switch (s) {
  ChallengeDayState.met => OrthoColors.success,
  ChallengeDayState.today => OrthoColors.elasticOrange,
  ChallengeDayState.future => OrthoColors.textMuted,
  ChallengeDayState.noPrescription => OrthoColors.textMuted,
  ChallengeDayState.insufficient => OrthoColors.ocean,
  ChallengeDayState.paused => OrthoColors.violet,
};

IconData challengeIcon(ChallengeDayState s) => switch (s) {
  ChallengeDayState.met => Icons.check_rounded,
  ChallengeDayState.today => Icons.local_fire_department_rounded,
  ChallengeDayState.future => Icons.circle_outlined,
  ChallengeDayState.noPrescription => Icons.remove_rounded,
  ChallengeDayState.insufficient => Icons.info_outline_rounded,
  ChallengeDayState.paused => Icons.pause_rounded,
};

/// Cartão "Desafio 7 Dias de Elásticos".
class WeeklyElasticChallengeCard extends ConsumerWidget {
  const WeeklyElasticChallengeCard({super.key, this.bottomSpacing = 0});
  final double bottomSpacing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final week = ref.watch(elasticWeekProvider).value;
    if (week == null ||
        week.days.every((d) => d.state == ChallengeDayState.noPrescription || d.state == ChallengeDayState.future)) {
      return const SizedBox.shrink();
    }
    const letters = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];
    const names = ['Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado', 'Domingo'];
    return Padding(
      padding: EdgeInsets.only(bottom: bottomSpacing),
      child: SectionCard(
        title: 'Desafio 7 Dias de Elásticos',
        icon: Icons.emoji_events_rounded,
        onTap: () => context.push('/elastics'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                for (final (i, d) in week.days.indexed)
                  Expanded(
                    child: Semantics(
                      label: '${names[i]}: ${d.state.label}',
                      child: Column(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 400),
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: d.state == ChallengeDayState.met
                                  ? challengeColor(d.state)
                                  : challengeColor(d.state).withValues(alpha: .13),
                              border: d.state == ChallengeDayState.today
                                  ? Border.all(color: OrthoColors.elasticOrange, width: 2)
                                  : null,
                            ),
                            child: Icon(
                              challengeIcon(d.state),
                              size: 18,
                              color: d.state == ChallengeDayState.met ? Colors.white : challengeColor(d.state),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(letters[i], style: t.textTheme.labelSmall),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            if (week.completed)
              TweenAnimationBuilder<double>(
                tween: Tween(begin: .6, end: 1),
                duration: const Duration(milliseconds: 700),
                curve: Curves.elasticOut,
                builder: (context, v, child) => Transform.scale(scale: v, child: child),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: OrthoColors.gold.withValues(alpha: .18),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.military_tech_rounded, color: OrthoColors.gold, size: 30),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Mestre dos Elásticos! Desafio concluído (+${XpActivity.elasticChallenge7.amount} XP).',
                          style: t.textTheme.titleSmall,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              Text(
                'Cumpra as horas e as trocas registradas por 7 dias (seg. a dom.) para ganhar a medalha '
                '"Mestre dos Elásticos" e +${XpActivity.elasticChallenge7.amount} XP.',
                style: t.textTheme.bodySmall,
              ),
            const SizedBox(height: 6),
            Text(
              'Registros autorrelatados pelo paciente.',
              style: t.textTheme.labelSmall?.copyWith(color: t.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
