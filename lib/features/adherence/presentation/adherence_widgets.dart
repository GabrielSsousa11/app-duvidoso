import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/adherence_service.dart';
import '../domain/adherence_engine.dart';

Color bandColor(AdherenceBand? b, {Color? fallback}) => switch (b) {
  AdherenceBand.starting => OrthoColors.bandCoral,
  AdherenceBand.building => OrthoColors.bandYellow,
  AdherenceBand.close => OrthoColors.bandOrange,
  AdherenceBand.almost => OrthoColors.bandGreen,
  AdherenceBand.complete => OrthoColors.bandEmerald,
  null => fallback ?? OrthoColors.textMuted,
};

Color categoryColor(AdherenceCategory c) => switch (c) {
  AdherenceCategory.elastics => OrthoColors.elasticOrange,
  AdherenceCategory.hygiene => OrthoColors.turquoise,
  AdherenceCategory.retainer => OrthoColors.violet,
  AdherenceCategory.removable => OrthoColors.ocean,
  AdherenceCategory.aligner => OrthoColors.success,
};

IconData categoryIcon(AdherenceCategory c) => switch (c) {
  AdherenceCategory.elastics => Icons.all_inclusive_rounded,
  AdherenceCategory.hygiene => Icons.clean_hands_rounded,
  AdherenceCategory.retainer => Icons.shield_moon_rounded,
  AdherenceCategory.removable => Icons.nightlight_round,
  AdherenceCategory.aligner => Icons.layers_rounded,
};

String fmtHours(double h) {
  final totalMin = (h * 60).round();
  final hh = totalMin ~/ 60, mm = totalMin % 60;
  if (mm == 0) return '${hh}h';
  if (hh == 0) return '${mm}min';
  return '${hh}h${mm.toString().padLeft(2, '0')}';
}

String fmtNumber(double v) => v % 1 == 0 ? v.toInt().toString() : v.toStringAsFixed(1).replaceAll('.', ',');

/// Indicador circular grosso e animado com o percentual no centro.
class CircularAdherenceIndicator extends StatelessWidget {
  const CircularAdherenceIndicator({
    super.key,
    required this.percent,
    this.size = 148,
    this.stroke = 14,
    this.label = 'Meta Diária',
  });

  /// `null` = sem metas (exibe "—", nunca 0% ou 100% automáticos).
  final int? percent;
  final double size;
  final double stroke;
  final String label;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final color = bandColor(percent == null ? null : AdherenceBand.of(percent!));
    final value = (percent ?? 0) / 100;
    return Semantics(
      label: percent == null ? 'Sem metas cadastradas para hoje' : 'Adesão de hoje: $percent por cento',
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value),
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _ThickRingPainter(
              value: v,
              color: color,
              track: t.colorScheme.outlineVariant.withValues(alpha: .35),
              stroke: stroke,
            ),
            child: Center(
              child: FittedBox(
                child: Padding(
                  padding: EdgeInsets.all(stroke + 6),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        percent == null ? '—' : '${(v * 100).round()}%',
                        style: t.textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: t.colorScheme.onSurface,
                        ),
                      ),
                      Text(label, style: t.textTheme.labelMedium?.copyWith(color: t.colorScheme.onSurfaceVariant)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ThickRingPainter extends CustomPainter {
  _ThickRingPainter({required this.value, required this.color, required this.track, required this.stroke});
  final double value;
  final Color color;
  final Color track;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final r = rect.deflate(stroke / 2);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = track;
    canvas.drawArc(r, 0, math.pi * 2, false, base);
    if (value <= 0) return;
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas.drawArc(r, -math.pi / 2, math.pi * 2 * value.clamp(0, 1), false, p);
  }

  @override
  bool shouldRepaint(_ThickRingPainter o) => o.value != value || o.color != color || o.track != track;
}

/// Linha de uma categoria (ex.: "Elásticos 18h/22h · 4h restantes").
class AdherenceCategoryTile extends StatelessWidget {
  const AdherenceCategoryTile({super.key, required this.result});
  final CategoryResult result;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = result.category;
    final i = result.input;
    final color = categoryColor(c);
    final active = result.counts;
    String value;
    String? detail;
    if (!active) {
      value = i.state.label;
    } else if (c == AdherenceCategory.hygiene) {
      value = '${fmtNumber(i.registered)} de ${fmtNumber(i.goal!)} registros';
      detail = result.remaining == 0 ? 'Concluído' : '${fmtNumber(result.remaining)} restante(s)';
    } else {
      value = '${fmtHours(i.registered)}/${fmtHours(i.goal!)}';
      detail = result.remaining == 0 ? 'Meta registrada' : '${fmtHours(result.remaining)} restantes';
    }
    if (active && !i.hasRecords) detail = 'Sem registro ainda';
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => context.push(c.route),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: color.withValues(alpha: active ? .15 : .07),
              child: Icon(categoryIcon(c), size: 18, color: active ? color : t.disabledColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(c.label, style: t.textTheme.titleSmall, overflow: TextOverflow.ellipsis),
                      ),
                      Flexible(
                        child: Text(
                          value,
                          textAlign: TextAlign.end,
                          overflow: TextOverflow.ellipsis,
                          style: t.textTheme.labelLarge?.copyWith(
                            color: active ? t.colorScheme.onSurface : t.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (active) ...[
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: (result.percent ?? 0) / 100,
                        minHeight: 7,
                        color: color,
                        backgroundColor: color.withValues(alpha: .14),
                      ),
                    ),
                  ],
                  if (detail != null) ...[
                    const SizedBox(height: 4),
                    Text(detail, style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant)),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.chevron_right_rounded, color: t.colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

/// Cartão "Adesão de Hoje" — apenas dados reais registrados.
class DailyAdherenceCard extends ConsumerWidget {
  const DailyAdherenceCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final value = ref.watch(todayAdherenceProvider);
    return SectionCard(
      title: 'Adesão de Hoje',
      icon: Icons.shield_rounded,
      trailing: IconButton(
        tooltip: 'Estatísticas de adesão',
        visualDensity: VisualDensity.compact,
        onPressed: () => context.push('/adherence'),
        icon: const Icon(Icons.insights_rounded),
      ),
      child: AsyncView<DayAdherence>(
        value: value,
        loading: const Skeleton(height: 180),
        data: (d) {
          final r = d.result;
          final shown = r.categories.where((c) => c.input.state != GoalState.notApplicable).toList();
          if (!r.hasGoals) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: CircularAdherenceIndicator(percent: null, size: 120, stroke: 12)),
                const SizedBox(height: 12),
                Text(noGoalsMessage, textAlign: TextAlign.center, style: t.textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(
                  'A adesão aparece quando houver orientações ou rotinas registradas para hoje.',
                  textAlign: TextAlign.center,
                  style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: () => context.push('/prescription/elastics'),
                      child: const Text('Orientação de elásticos'),
                    ),
                    OutlinedButton(onPressed: () => context.push('/routine'), child: const Text('Rotina de higiene')),
                  ],
                ),
                for (final c in shown) AdherenceCategoryTile(result: c),
              ],
            );
          }
          final band = r.band;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LayoutBuilder(
                builder: (context, box) {
                  final ring = CircularAdherenceIndicator(
                    percent: r.displayPercent,
                    size: box.maxWidth < 340 ? 124 : 148,
                  );
                  final msg = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(band!.message, style: t.textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(
                        r.hasAnyRecord
                            ? 'Calculada com os registros de hoje e as metas ativas.'
                            : 'Nenhum registro ainda hoje — isso não significa que você deixou de cumprir.',
                        style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  );
                  if (box.maxWidth < 300) {
                    return Column(children: [ring, const SizedBox(height: 12), msg]);
                  }
                  return Row(
                    children: [
                      ring,
                      const SizedBox(width: 16),
                      Expanded(child: msg),
                    ],
                  );
                },
              ),
              const SizedBox(height: 12),
              for (final c in shown) AdherenceCategoryTile(result: c),
            ],
          );
        },
      ),
    );
  }
}
