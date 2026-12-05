import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/adherence_service.dart';
import '../domain/adherence_engine.dart';
import 'adherence_charts.dart';
import 'adherence_widgets.dart';

/// Estatísticas de adesão: hoje, médias de 7 e 30 dias, sequências, gráficos
/// e calendário. Dias sem dados são sinalizados e ficam fora das médias.
class AdherenceHistoryScreen extends ConsumerStatefulWidget {
  const AdherenceHistoryScreen({super.key});
  @override
  ConsumerState<AdherenceHistoryScreen> createState() => _AdherenceHistoryScreenState();
}

class _AdherenceHistoryScreenState extends ConsumerState<AdherenceHistoryScreen> {
  int _period = 30;
  AdherenceCategory? _category;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final ninety = ref.watch(adherenceRangeProvider(90));
    final xp = ref.watch(totalXpProvider).value ?? 0;
    final medals = (ref.watch(achievementsProvider).value ?? const []).length;
    return Scaffold(
      appBar: AppBar(title: const Text('Estatísticas de adesão')),
      body: AsyncView<List<DayAdherence>>(
        value: ninety,
        loading: const SkeletonList(),
        data: (all) {
          final today = all.last;
          List<DayAdherence> last(int n) => all.sublist(all.length - n);
          final s7 = AdherenceSummary.of(last(7).map((d) => d.summary).toList());
          final s30 = AdherenceSummary.of(last(30).map((d) => d.summary).toList());
          final period = last(_period);
          final sp = AdherenceSummary.of(period.map((d) => d.summary).toList());
          final s90 = AdherenceSummary.of(all.map((d) => d.summary).toList());
          final cats = {
            for (final d in all)
              for (final c in d.result.categories)
                if (c.counts) c.category,
          }.toList()..sort((a, b) => a.index.compareTo(b.index));
          String pct(double? v) => v == null ? '—' : '${v.round()}%';
          Widget tile(String label, String value, {String? hint}) => SizedBox(
            width: 150,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(value, style: t.textTheme.headlineSmall),
                    Text(label, style: t.textTheme.labelMedium),
                    if (hint != null)
                      Text(hint, style: t.textTheme.labelSmall?.copyWith(color: t.colorScheme.onSurfaceVariant)),
                  ],
                ),
              ),
            ),
          );
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              Center(
                child: CircularAdherenceIndicator(percent: today.result.displayPercent, label: 'Hoje'),
              ),
              const SizedBox(height: 8),
              Text(
                today.result.hasGoals ? today.result.band!.message : noGoalsMessage,
                textAlign: TextAlign.center,
                style: t.textTheme.titleSmall,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  tile('Média 7 dias', pct(s7.average), hint: '${s7.daysWithoutData} dia(s) sem registro'),
                  tile('Média 30 dias', pct(s30.average), hint: '${s30.daysWithoutData} dia(s) sem registro'),
                  tile('Dias com meta (30)', '${s30.goalDays}'),
                  tile('Dias incompletos (30)', '${s30.incompleteDays}'),
                  tile('Sequência atual', '${s90.currentStreak} dia(s)'),
                  tile('Melhor sequência (90)', '${s90.bestStreak} dia(s)'),
                  tile('XP total', '$xp'),
                  tile('Medalhas', '$medals'),
                ],
              ),
              const SizedBox(height: 16),
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 7, label: Text('7 dias')),
                  ButtonSegment(value: 30, label: Text('30 dias')),
                  ButtonSegment(value: 90, label: Text('90 dias')),
                ],
                selected: {_period},
                onSelectionChanged: (s) => setState(() => _period = s.first),
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('Geral'),
                      selected: _category == null,
                      onSelected: (_) => setState(() => _category = null),
                    ),
                    for (final c in cats) ...[
                      const SizedBox(width: 6),
                      ChoiceChip(
                        avatar: Icon(categoryIcon(c), size: 16),
                        label: Text(c.label),
                        selected: _category == c,
                        onSelected: (_) => setState(() => _category = c),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SectionCard(
                title: 'Evolução da adesão',
                icon: Icons.show_chart_rounded,
                trailing: Text(
                  'Média ${pct(_category == null ? sp.average : _avg(period, _category!))}',
                  style: t.textTheme.labelLarge,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AdherenceLineChart(days: period, category: _category),
                    const SizedBox(height: 8),
                    Text(
                      'Lacunas na linha = dias sem registro ou sem meta (não contam como 0%).',
                      style: t.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (_category != null && _category != AdherenceCategory.hygiene) ...[
                const SizedBox(height: 16),
                SectionCard(
                  title: 'Horas registradas × prescritas',
                  icon: Icons.bar_chart_rounded,
                  child: HoursBarChart(days: period, category: _category!),
                ),
              ],
              const SizedBox(height: 16),
              SectionCard(
                title: 'Calendário',
                icon: Icons.calendar_month_rounded,
                child: AdherenceCalendar(days: period.length > 35 ? last(35) : period, category: _category),
              ),
              const SizedBox(height: 12),
              Text(
                'Cálculo: por categoria, horas (ou registros) ÷ meta × 100, limitado a 100%. Geral: média das metas ativas '
                'do dia, com pesos iguais. Metas pausadas, suspensas, concluídas ou sem cadastro não reduzem o percentual. '
                'Dados autorrelatados.',
                style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant),
              ),
            ],
          );
        },
      ),
    );
  }

  double? _avg(List<DayAdherence> days, AdherenceCategory c) {
    final v = days.map((d) => measuredPercent(d, c)).whereType<double>().toList();
    return v.isEmpty ? null : v.reduce((a, b) => a + b) / v.length;
  }
}
