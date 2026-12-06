import 'dart:typed_data';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/report_pdf.dart';
import '../data/report_service.dart';
import '../domain/report_data.dart';
import '../../security/services/sensitive_route_guard.dart';
import '../../../core/security/auth_guard.dart';

final reportServiceProvider = Provider((ref) => ReportService(
      profile: ref.watch(profileRepositoryProvider),
      routine: ref.watch(routineRepositoryProvider),
      wear: ref.watch(wearRepositoryProvider),
      appointments: ref.watch(appointmentRepositoryProvider),
      instructions: ref.watch(instructionRepositoryProvider),
      discomfort: ref.watch(discomfortRepositoryProvider),
      photos: ref.watch(photoRepositoryProvider),
      journey: ref.watch(journeyRepositoryProvider),
      gamification: ref.watch(gamificationRepositoryProvider),
      now: ref.watch(clockProvider),
    ));

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});
  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  String _period = '30';
  DateTimeRange? _custom;
  final Set<ReportSection> _sections = ReportSection.values.where((s) => s != ReportSection.photos).toSet();
  final _notes = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  Future<DateTimeRange> _range() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    switch (_period) {
      case 'custom':
        return _custom ?? DateTimeRange(start: today.subtract(const Duration(days: 29)), end: today);
      case 'start':
        final p = await ref.read(profileRepositoryProvider).getProfile();
        final s = p?.treatmentStart?.toLocal() ?? p?.createdAt.toLocal() ?? today;
        return DateTimeRange(start: DateTime(s.year, s.month, s.day), end: today);
      default:
        return DateTimeRange(start: DateTime(today.year, today.month, today.day - int.parse(_period) + 1), end: today);
    }
  }

  Future<void> _generate() async {
    setState(() => _busy = true);
    try {
      final range = await _range();
      final data = await ref.read(reportServiceProvider).build(from: range.start, to: range.end, sections: _sections, notes: _notes.text);
      final bytes = await buildReportPdf(data);
      final db = ref.read(databaseProvider);
      final id = newId();
      await db.into(db.reports).insert(ReportsCompanion.insert(
          id: id,
          createdAt: DateTime.now().toUtc(),
          periodStart: range.start.toUtc(),
          periodEnd: range.end.toUtc(),
          sections: _sections.map((s) => s.name).join(',')));
      if (!mounted) return;
      await Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (c) => Scaffold(
          appBar: AppBar(title: const Text('Pré-visualização')),
          body: PdfPreview(
            build: (_) async => bytes,
            canChangeOrientation: false,
            canChangePageFormat: false,
            canDebug: false,
            allowPrinting: false,
            allowSharing: false,
            pdfFileName: 'relatorio_ortholife.pdf',
            actions: [
              PdfPreviewAction(icon: const Icon(Icons.share), onPressed: (ctx, build, fmt) => _share(id, bytes, 'native_share')),
              PdfPreviewAction(
                icon: const Icon(Icons.print_outlined),
                onPressed: (ctx, build, fmt) async {
                  if (!await confirmIdentity(ctx, reason: 'Confirme para imprimir o relatório')) return;
                  await AuthGuard.external(() => Printing.layoutPdf(onLayout: (_) async => Uint8List.fromList(bytes), name: 'relatorio_ortholife.pdf'));
                },
              ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _share(id, bytes, 'native_share'),
                    icon: const Icon(Icons.share),
                    label: const Text('WhatsApp, e-mail ou outro'),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Compartilhamento sempre iniciado pelo usuário. O arquivo temporário é
  /// removido em seguida.
  Future<void> _share(String reportId, List<int> bytes, String channel) async {
    if (!mounted || !await confirmIdentity(context, reason: 'Confirme para compartilhar o relatório')) return;
    final dir = await getTemporaryDirectory();
    final f = File(p.join(dir.path, 'relatorio_ortholife_${DateFormat('yyyyMMdd').format(DateTime.now())}.pdf'));
    await f.writeAsBytes(bytes, flush: true);
    final res = await AuthGuard.external(() => SharePlus.instance.share(ShareParams(
      files: [XFile(f.path, mimeType: 'application/pdf')],
      subject: 'Relatório de acompanhamento ortodôntico',
      text: 'Relatório gerado pelo ORTHO LIFE (dados autorrelatados).',
    )));
    if (res.status == ShareResultStatus.success) {
      final db = ref.read(databaseProvider);
      await db.into(db.reportShares).insert(ReportSharesCompanion.insert(
          id: newId(), reportId: reportId, channel: res.raw.isEmpty ? channel : res.raw, at: DateTime.now().toUtc()));
      await db.update(db.reports).write(const ReportsCompanion(filePath: Value(null)));
    }
    Future<void>.delayed(const Duration(minutes: 2), () async {
      if (await f.exists()) await f.delete();
    });
  }

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('dd/MM/yyyy');
    return Scaffold(
      appBar: AppBar(title: const Text('Relatórios')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        SectionCard(
          title: 'Período',
          icon: Icons.date_range_rounded,
          child: Wrap(spacing: 6, runSpacing: 6, children: [
            for (final e in const {'7': '7 dias', '15': '15 dias', '30': '30 dias', '90': '90 dias', 'start': 'Desde o início', 'custom': 'Personalizado'}.entries)
              ChoiceChip(
                label: Text(e.key == 'custom' && _custom != null ? '${df.format(_custom!.start)} – ${df.format(_custom!.end)}' : e.value),
                selected: _period == e.key,
                onSelected: (_) async {
                  if (e.key == 'custom') {
                    final now = DateTime.now();
                    final r = await showDateRangePicker(context: context, firstDate: DateTime(now.year - 5), lastDate: now);
                    if (r == null) return;
                    _custom = r;
                  }
                  setState(() => _period = e.key);
                },
              ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Informações incluídas',
          icon: Icons.checklist_rtl_rounded,
          child: Column(children: [
            for (final s in ReportSection.values)
              CheckboxListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                value: _sections.contains(s),
                onChanged: (v) => setState(() => v! ? _sections.add(s) : _sections.remove(s)),
                title: Text(s.label),
                subtitle: s == ReportSection.photos ? const Text('Última foto de cada ângulo no período') : null,
              ),
          ]),
        ),
        if (_sections.contains(ReportSection.notes)) ...[
          const SizedBox(height: 12),
          TextField(controller: _notes, maxLines: 4, maxLength: 2000, decoration: const InputDecoration(labelText: 'Observações para o ortodontista')),
        ],
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _busy || _sections.isEmpty ? null : _generate,
          icon: _busy ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.picture_as_pdf),
          label: const Text('Gerar PDF'),
        ),
        const SizedBox(height: 12),
        const ClinicalNotice(
            text: 'O relatório é gerado no aparelho e só é enviado quando você toca em compartilhar. Dados autorrelatados; ausência de registro não indica descumprimento.'),
      ]),
    );
  }
}
