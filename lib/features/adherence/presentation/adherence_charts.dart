import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/time_utils.dart';
import '../data/adherence_service.dart';
import '../domain/adherence_engine.dart';
import 'adherence_widgets.dart';

CategoryResult? categoryIn(DayAdherence d, AdherenceCategory c) {
  for (final r in d.result.categories) {
    if (r.category == c) return r;
  }
  return null;
}

/// Percentual do dia (geral ou de uma categoria). `null` = sem meta ou sem registro.
double? measuredPercent(DayAdherence d, AdherenceCategory? c) {
  if (c == null) return d.summary.measured ? d.result.overall : null;
  final r = categoryIn(d, c);
  if (r == null || !r.counts || !r.input.hasRecords) return null;
  return r.percent;
}

/// Barras de horas registradas por dia, com a meta ao fundo.
class HoursBarChart extends StatelessWidget {
  const HoursBarChart({super.key, required this.days, required this.category, this.height = 180});
  final List<DayAdherence> days;
  final AdherenceCategory category;
  final double height;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final color = categoryColor(category);
    final step = days.length > 14 ? 5 : (days.length > 7 ? 2 : 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: height,
          child: BarChart(
            BarChartData(
              maxY: 24,
              minY: 0,
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: 6,
                getDrawingHorizontalLine: (_) =>
                    FlLine(color: t.colorScheme.outlineVariant.withValues(alpha: .4), strokeWidth: 1),
              ),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: const AxisTitles(),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 28,
                    interval: 6,
                    getTitlesWidget: (v, _) => Text('${v.toInt()}h', style: t.textTheme.labelSmall),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (v, _) => v.toInt() % step == 0 && v.toInt() < days.length
                        ? Text(DateFormat('dd').format(days[v.toInt()].day), style: t.textTheme.labelSmall)
                        : const SizedBox.shrink(),
                  ),
                ),
              ),
              barTouchData: BarTouchData(
                touchTooltipData: BarTouchTooltipData(
                  getTooltipItem: (g, _, rod, _) {
                    final r = categoryIn(days[g.x], category);
                    final txt = r == null || !r.input.hasRecords
                        ? 'sem registro'
                        : '${fmtHours(r.input.registered)}${r.input.goal != null && r.counts ? ' de ${fmtHours(r.input.goal!)}' : ''}';
                    return BarTooltipItem(
                      '${DateFormat('dd/MM').format(days[g.x].day)}\n$txt',
                      const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                    );
                  },
                ),
              ),
              barGroups: [
                for (var i = 0; i < days.length; i++)
                  () {
                    final r = categoryIn(days[i], category);
                    final reg = (r?.input.registered ?? 0).clamp(0, 24).toDouble();
                    final goal = (r != null && r.counts) ? r.input.goal : null;
                    final met = r != null && r.counts && (r.percent ?? 0) >= 100;
                    return BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: reg,
                          width: days.length > 14 ? 6 : 12,
                          borderRadius: BorderRadius.circular(6),
                          color: met ? OrthoColors.success : color,
                          backDrawRodData: goal == null
                              ? null
                              : BackgroundBarChartRodData(
                                  show: true,
                                  toY: goal.clamp(0, 24).toDouble(),
                                  color: t.colorScheme.outlineVariant.withValues(alpha: .35),
                                ),
                        ),
                      ],
                    );
                  }(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Verde = meta registrada. Fundo cinza = meta do dia. Dias sem barra = sem registro (não indica descumprimento confirmado).',
          style: t.textTheme.bodySmall,
        ),
      ],
    );
  }
}

/// Linha da adesão (%). Dias sem dados ficam como lacunas, não como 0%.
class AdherenceLineChart extends StatelessWidget {
  const AdherenceLineChart({super.key, required this.days, this.category, this.height = 180});
  final List<DayAdherence> days;
  final AdherenceCategory? category;
  final double height;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final spots = [
      for (var i = 0; i < days.length; i++)
        if (measuredPercent(days[i], category) case final p?) FlSpot(i.toDouble(), p) else FlSpot.nullSpot,
    ];
    if (spots.every((s) => s == FlSpot.nullSpot)) {
      return SizedBox(
        height: 80,
        child: Center(child: Text('Sem registros no período.', style: t.textTheme.bodyMedium)),
      );
    }
    final step = days.length > 14 ? 5 : (days.length > 7 ? 2 : 1);
    return SizedBox(
      height: height,
      child: LineChart(
        LineChartData(
          minY: 0,
          maxY: 100,
          minX: 0,
          maxX: (days.length - 1).toDouble().clamp(1, double.infinity),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 25,
            getDrawingHorizontalLine: (_) =>
                FlLine(color: t.colorScheme.outlineVariant.withValues(alpha: .4), strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 34,
                interval: 25,
                getTitlesWidget: (v, _) => Text('${v.toInt()}%', style: t.textTheme.labelSmall),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (v, _) => v.toInt() % step == 0 && v.toInt() < days.length && v == v.roundToDouble()
                    ? Text(DateFormat('dd').format(days[v.toInt()].day), style: t.textTheme.labelSmall)
                    : const SizedBox.shrink(),
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: false,
              color: t.colorScheme.primary,
              barWidth: 3,
              dotData: const FlDotData(show: true),
              belowBarData: BarAreaData(show: true, color: t.colorScheme.primary.withValues(alpha: .08)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Calendário de adesão (semanas em linhas, segunda a domingo).
class AdherenceCalendar extends StatelessWidget {
  const AdherenceCalendar({super.key, required this.days, this.category});
  final List<DayAdherence> days;
  final AdherenceCategory? category;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    if (days.isEmpty) return const SizedBox.shrink();
    final byKey = {for (final d in days) dayKey(d.day): d};
    final first = startOfLocalDay(days.first.day);
    final monday = DateTime(first.year, first.month, first.day - (first.weekday - 1));
    final last = startOfLocalDay(days.last.day);
    final weeks = <List<DateTime>>[];
    var d = monday;
    while (!d.isAfter(last)) {
      weeks.add([for (var i = 0; i < 7; i++) DateTime(d.year, d.month, d.day + i)]);
      d = DateTime(d.year, d.month, d.day + 7);
    }
    const header = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];
    Widget cell(DateTime day) {
      final a = byKey[dayKey(day)];
      Color bg;
      String sem;
      if (a == null) {
        bg = Colors.transparent;
        sem = 'fora do período';
      } else {
        final hasGoal = category == null ? a.result.hasGoals : (categoryIn(a, category!)?.counts ?? false);
        final p = measuredPercent(a, category);
        if (!hasGoal) {
          bg = t.colorScheme.surfaceContainerHighest.withValues(alpha: .4);
          sem = 'sem meta';
        } else if (p == null) {
          bg = t.colorScheme.outlineVariant.withValues(alpha: .35);
          sem = 'sem registro';
        } else {
          bg = bandColor(AdherenceBand.of(p.round() >= 100 && p < 100 ? 99 : p.round()));
          sem = '${p.round()}%';
        }
      }
      return Semantics(
        label: '${DateFormat('dd/MM').format(day)}: $sem',
        child: Container(
          margin: const EdgeInsets.all(2),
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
          child: Text(
            '${day.day}',
            style: t.textTheme.labelSmall?.copyWith(color: a == null ? t.disabledColor : t.colorScheme.onSurface),
          ),
        ),
      );
    }

    return Column(
      children: [
        Row(
          children: [
            for (final h in header)
              Expanded(
                child: Center(child: Text(h, style: t.textTheme.labelSmall)),
              ),
          ],
        ),
        const SizedBox(height: 4),
        for (final w in weeks) Row(children: [for (final day in w) Expanded(child: cell(day))]),
        const SizedBox(height: 8),
        Wrap(
          spacing: 10,
          runSpacing: 4,
          children: [
            _legend(context, OrthoColors.bandCoral, '0–39%'),
            _legend(context, OrthoColors.bandYellow, '40–69%'),
            _legend(context, OrthoColors.bandOrange, '70–89%'),
            _legend(context, OrthoColors.bandGreen, '90–99%'),
            _legend(context, OrthoColors.bandEmerald, '100%'),
            _legend(context, t.colorScheme.outlineVariant.withValues(alpha: .35), 'Sem registro'),
          ],
        ),
      ],
    );
  }

  Widget _legend(BuildContext context, Color c, String label) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(3)),
      ),
      const SizedBox(width: 4),
      Text(label, style: Theme.of(context).textTheme.labelSmall),
    ],
  );
}
