import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';
import '../domain/safety_rules.dart';
import '../../security/services/sensitive_route_guard.dart';
import '../../../core/security/auth_guard.dart';

final _logs = StreamProvider((ref) {
  final now = ref.watch(clockProvider)();
  return ref.watch(discomfortRepositoryProvider).watchRange(DateTime(now.year, now.month, now.day - 90), now.add(const Duration(days: 1)));
});

String describeLog(DiscomfortLog l) {
  String labels(String csv, Map<String, String> m) =>
      csv.isEmpty ? '' : csv.split(',').map((k) => m[k] ?? urgentSymptomLabels[k] ?? k).join(', ');
  return [
    'Registro de desconforto (autorrelatado) — ORTHO LIFE',
    'Data: ${DateFormat('dd/MM/yyyy HH:mm').format(l.at.toLocal())}',
    'Intensidade: ${l.intensity}/10',
    if (l.regions.isNotEmpty) 'Região: ${labels(l.regions, mouthRegions)}',
    if (l.symptoms.isNotEmpty) 'Sintomas: ${labels(l.symptoms, symptomLabels)}',
    if (l.notes != null) 'Observações: ${l.notes}',
  ].join('\n');
}

class DiscomfortScreen extends ConsumerWidget {
  const DiscomfortScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logs = ref.watch(_logs);
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Diário de desconforto')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/discomfort/new'),
        icon: const Icon(Icons.add),
        label: const Text('Registrar'),
      ),
      body: AsyncView<List<DiscomfortLog>>(
        value: logs,
        data: (list) => ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 100), children: [
          if (list.isEmpty)
            const EmptyState(
                icon: Icons.healing_rounded,
                title: 'Nenhum registro',
                message: 'Registre desconfortos para acompanhar a frequência e compartilhar com seu ortodontista.')
          else ...[
            SectionCard(
              title: 'Intensidade (90 dias)',
              icon: Icons.show_chart_rounded,
              child: SizedBox(
                height: 170,
                child: LineChart(LineChartData(
                  minY: 0,
                  maxY: 10,
                  gridData: const FlGridData(drawVerticalLine: false, horizontalInterval: 5),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(),
                    rightTitles: const AxisTitles(),
                    bottomTitles: const AxisTitles(),
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, interval: 5, reservedSize: 24,
                        getTitlesWidget: (v, _) => Text('${v.toInt()}', style: t.textTheme.labelSmall))),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      preventCurveOverShooting: true,
                      color: OrthoColors.danger,
                      barWidth: 3,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(show: true, color: OrthoColors.danger.withValues(alpha: .1)),
                      spots: [
                        for (final l in list.reversed)
                          FlSpot(l.at.millisecondsSinceEpoch / 8.64e7, l.intensity.toDouble()),
                      ],
                    ),
                  ],
                )),
              ),
            ),
            const SizedBox(height: 12),
            _Frequency(list: list),
            const SizedBox(height: 12),
            for (final l in list)
              Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Color.lerp(OrthoColors.emerald, OrthoColors.danger, l.intensity / 10)!.withValues(alpha: .2),
                    child: Text('${l.intensity}', style: const TextStyle(fontWeight: FontWeight.w800)),
                  ),
                  title: Text(DateFormat("dd/MM/yyyy 'às' HH:mm").format(l.at.toLocal())),
                  subtitle: Text(describeLog(l).split('\n').skip(3).join(' · '), maxLines: 2, overflow: TextOverflow.ellipsis),
                  trailing: PopupMenuButton<String>(
                    onSelected: (v) async {
                      if (!await confirmIdentity(context,
                          reason: v == 'share' ? 'Confirme para compartilhar o registro' : 'Confirme para excluir o registro')) {
                        return;
                      }
                      if (!context.mounted) return;
                      if (v == 'share') {
                        await AuthGuard.external(() => SharePlus.instance.share(ShareParams(text: describeLog(l), subject: 'Registro de desconforto')));
                      } else if (await confirmDialog(context, title: 'Excluir registro?', message: 'Esta ação não pode ser desfeita.', destructive: true)) {
                        final atts = await ref.read(discomfortRepositoryProvider).attachments(l.id);
                        for (final a in atts) {
                          await ref.read(secureFileStoreProvider).delete(a.filePath);
                        }
                        await ref.read(discomfortRepositoryProvider).delete(l.id);
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'share', child: Text('Compartilhar com o ortodontista')),
                      PopupMenuItem(value: 'delete', child: Text('Excluir')),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: 8),
          const ClinicalNotice(text: 'Em caso de dificuldade para respirar ou engolir, sangramento intenso ou inchaço importante, procure atendimento de urgência.'),
        ]),
      ),
    );
  }
}

class _Frequency extends StatelessWidget {
  const _Frequency({required this.list});
  final List<DiscomfortLog> list;
  @override
  Widget build(BuildContext context) {
    final counts = <String, int>{};
    for (final l in list) {
      for (final s in l.symptoms.split(',').where((s) => s.isNotEmpty)) {
        counts[s] = (counts[s] ?? 0) + 1;
      }
    }
    final sorted = counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final avg = list.isEmpty ? 0 : list.map((l) => l.intensity).reduce((a, b) => a + b) / list.length;
    return SectionCard(
      title: 'Frequência',
      icon: Icons.pie_chart_outline_rounded,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('${list.length} registros · intensidade média ${avg.toStringAsFixed(1)}'),
        const SizedBox(height: 8),
        for (final e in sorted.take(5))
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(children: [
              SizedBox(width: 150, child: Text(symptomLabels[e.key] ?? urgentSymptomLabels[e.key] ?? e.key)),
              Expanded(child: LinearProgressIndicator(value: e.value / list.length, minHeight: 8, borderRadius: BorderRadius.circular(4))),
              const SizedBox(width: 8),
              Text('${e.value}'),
            ]),
          ),
      ]),
    );
  }
}
