import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/utils/time_utils.dart';
import '../domain/report_data.dart';

const _emerald = PdfColor.fromInt(0xFF289775);
const _emeraldDark = PdfColor.fromInt(0xFF145D47);
const _soft = PdfColor.fromInt(0xFFE7F5EF);
const _ink = PdfColor.fromInt(0xFF172B36);
const _blue = PdfColor.fromInt(0xFF60A5FA);
const _grey = PdfColor.fromInt(0xFF8A9AA5);

/// As fontes-padrão do PDF cobrem Latin-1; normaliza símbolos fora dele.
String _s(String v) => v
    .replaceAll('→', '-')
    .replaceAll('•', '-')
    .replaceAll('—', '-')
    .replaceAll('–', '-')
    .replaceAll('“', '"')
    .replaceAll('”', '"')
    .replaceAll('’', "'")
    .replaceAll(RegExp(r'[^\x00-\xFF]'), '');

String _h(double v) => v % 1 == 0 ? v.toInt().toString() : v.toStringAsFixed(1).replaceAll('.', ',');

Future<Uint8List> buildReportPdf(ReportData r) async {
  final doc = pw.Document(title: 'Relatório ORTHO LIFE', author: 'ORTHO LIFE', creator: 'ORTHO LIFE');
  final df = DateFormat('dd/MM/yyyy');
  final dtf = DateFormat('dd/MM/yyyy HH:mm');
  bool has(ReportSection s) => r.sections.contains(s);

  pw.Widget title(String t) => pw.Padding(
        padding: const pw.EdgeInsets.only(top: 14, bottom: 6),
        child: pw.Text(_s(t), style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold, color: _emeraldDark)),
      );
  pw.Widget line(String t) => pw.Padding(padding: const pw.EdgeInsets.only(bottom: 2), child: pw.Text(_s(t), style: const pw.TextStyle(fontSize: 10)));
  pw.Widget kv(String k, String v) => pw.Row(children: [
        pw.SizedBox(width: 150, child: pw.Text(_s(k), style: const pw.TextStyle(fontSize: 10, color: _grey))),
        pw.Expanded(child: pw.Text(_s(v), style: const pw.TextStyle(fontSize: 10))),
      ]);

  pw.Widget bars(WearReport w) {
    final maxH = [24.0, ...w.days.map((d) => d.worn.inMinutes / 60)].reduce((a, b) => a > b ? a : b);
    final shown = w.days.length > 31 ? w.days.sublist(w.days.length - 31) : w.days;
    return pw.Container(
      height: 80,
      child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
        for (final d in shown)
          pw.Expanded(
            child: pw.Padding(
              padding: const pw.EdgeInsets.symmetric(horizontal: 1),
              child: pw.Container(
                height: d.worn == Duration.zero ? 1.5 : 78 * (d.worn.inMinutes / 60) / maxH,
                color: d.worn == Duration.zero ? _grey : (d.goalMet ? _emerald : _blue),
              ),
            ),
          ),
      ]),
    );
  }

  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.fromLTRB(36, 36, 36, 40),
    header: (c) => c.pageNumber == 1
        ? pw.SizedBox()
        : pw.Text('ORTHO LIFE - Relatório de acompanhamento', style: const pw.TextStyle(fontSize: 8, color: _grey)),
    footer: (c) => pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
      pw.Text(_s('Dados autorrelatados pelo paciente. Não constitui laudo nem diagnóstico.'), style: const pw.TextStyle(fontSize: 7, color: _grey)),
      pw.Text('${c.pageNumber}/${c.pagesCount}', style: const pw.TextStyle(fontSize: 8, color: _grey)),
    ]),
    build: (c) => [
      pw.Container(
        padding: const pw.EdgeInsets.all(16),
        decoration: const pw.BoxDecoration(color: _emerald, borderRadius: pw.BorderRadius.all(pw.Radius.circular(12))),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Text('ORTHO LIFE', style: pw.TextStyle(color: PdfColors.white, fontSize: 20, fontWeight: pw.FontWeight.bold)),
          pw.Text(_s('Relatório de acompanhamento ortodôntico'), style: const pw.TextStyle(color: PdfColors.white, fontSize: 12)),
          pw.SizedBox(height: 6),
          pw.Text(_s('Período: ${df.format(r.from)} a ${df.format(r.to)} - gerado em ${dtf.format(r.generatedAt)}'),
              style: const pw.TextStyle(color: PdfColors.white, fontSize: 9)),
        ]),
      ),
      if (has(ReportSection.identification)) ...[
        title('Identificação'),
        if (r.patientName != null) kv('Paciente', r.patientName!),
        if (r.ageRange != null) kv('Faixa etária', r.ageRange!),
        if (r.orthodontist != null) kv('Ortodontista', r.orthodontist!),
        if (r.clinic != null) kv('Clínica', r.clinic!),
      ],
      if (has(ReportSection.treatment)) ...[
        title('Tratamento'),
        kv('Dispositivos', r.devices.isEmpty ? 'Não informado' : r.devices.join(', ')),
        if (r.treatmentStart != null) kv('Início do tratamento', df.format(r.treatmentStart!)),
        kv('Etapa atual (registrada)', r.currentStage ?? 'Não registrada'),
      ],
      if (has(ReportSection.adherence)) ...[
        title('Adesão geral'),
        if (r.adherenceDays.every((d) => !d.$3)) line('Nenhuma meta ativa registrada no período.')
        else ...[
          kv('Adesão média (dias medidos)', r.adherenceAverage == null ? 'Sem registros' : '${r.adherenceAverage!.round()}%'),
          kv('Dias com todas as metas registradas', '${r.adherenceGoalDays}'),
          kv('Dias com registro abaixo da meta', '${r.adherenceIncompleteDays}'),
          kv('Dias sem registro', '${r.adherenceNoDataDays} (não entram na média)'),
          pw.SizedBox(height: 4),
          pw.Text(_s('Médias semanais'), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10, color: _ink)),
          for (final w in r.weeklyAdherence) kv(w.$1, w.$2 == null ? 'sem registro' : '${w.$2!.round()}%'),
          if (r.monthlyAdherence.length > 1) ...[
            pw.SizedBox(height: 4),
            pw.Text(_s('Médias mensais'), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10, color: _ink)),
            for (final m in r.monthlyAdherence) kv(m.$1, m.$2 == null ? 'sem registro' : '${m.$2!.round()}%'),
          ],
          pw.SizedBox(height: 2),
          pw.Text(_s('Cálculo: média das metas ativas de cada dia (horas ou registros ÷ meta, limitado a 100%). '
              'Metas pausadas, suspensas ou não cadastradas não entram no cálculo.'), style: const pw.TextStyle(fontSize: 7, color: _grey)),
        ],
      ],
      if (has(ReportSection.wear)) ...[
        title('Adesão aos dispositivos'),
        if (r.wear.isEmpty) line('Sem registros de uso no período.'),
        for (final w in r.wear) ...[
          pw.SizedBox(height: 4),
          pw.Text(_s(w.kind.label), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11, color: _ink)),
          kv('Horas prescritas (vigente)', w.currentTarget == null ? 'Não registradas' : '${_h(w.currentTarget!)} h/dia'),
          kv('Horas registradas no período', formatDurationShort(w.total)),
          kv('Adesão média (dias com meta)', w.averageAdherence == null ? 'Sem meta registrada' : '${w.averageAdherence!.round()}%'),
          kv('Dias com meta cumprida', '${w.daysGoalMet} de ${w.days.length}'),
          kv('Dias com registro abaixo da meta', '${w.daysBelowGoal}'),
          kv('Dias sem registro', '${w.daysWithoutRecord} (ausência de registro não indica descumprimento)'),
          if (has(ReportSection.charts)) ...[pw.SizedBox(height: 6), bars(w), pw.SizedBox(height: 2),
            pw.Text(_s('Verde: meta cumprida - Azul: registrado abaixo da meta/sem meta - Cinza: sem registro'), style: const pw.TextStyle(fontSize: 7, color: _grey))],
        ],
      ],
      if (has(ReportSection.hygiene)) ...[
        title('Higiene'),
        kv('Dias com rotina de higiene completa', '${r.hygieneDaysComplete} de ${r.hygieneDaysScheduled} dias programados'),
        for (final e in r.hygieneCounts.entries) kv(e.key, '${e.value} registro(s)'),
      ],
      if (has(ReportSection.replacements)) ...[
        title('Trocas de elásticos'),
        if (r.elasticPrescription != null) kv('Orientação vigente', r.elasticPrescription!),
        kv('Trocas registradas', '${r.elasticReplacements}'),
        if (r.elasticDaily.any((d) => d.$3 > 0))
          kv('Dias com todas as trocas programadas',
              '${r.elasticDaily.where((d) => d.$3 > 0 && d.$2 >= d.$3).length} de ${r.elasticDaily.where((d) => d.$3 > 0).length}'),
        if (r.justifiedChanges > 0) kv('Trocas pendentes justificadas', '${r.justifiedChanges}'),
        if (r.elasticDaily.isNotEmpty) ...[
          pw.SizedBox(height: 4),
          pw.Text(_s('Registradas x programadas por dia'), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10, color: _ink)),
          pw.Wrap(spacing: 10, runSpacing: 2, children: [
            for (final d in r.elasticDaily.length > 62 ? r.elasticDaily.sublist(r.elasticDaily.length - 62) : r.elasticDaily)
              pw.Text(_s('${DateFormat('dd/MM').format(d.$1)}: ${d.$2}${d.$3 > 0 ? '/${d.$3}' : ''}'), style: const pw.TextStyle(fontSize: 8)),
          ]),
        ],
        if (r.elasticChanges.isNotEmpty) ...[
          pw.SizedBox(height: 4),
          pw.Text(_s('Histórico de trocas${r.elasticChanges.length > 60 ? ' (últimas 60)' : ''}'),
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10, color: _ink)),
          pw.Wrap(spacing: 10, runSpacing: 2, children: [
            for (final c in r.elasticChanges.length > 60 ? r.elasticChanges.sublist(r.elasticChanges.length - 60) : r.elasticChanges)
              pw.Text(_s('${dtf.format(c.$1)} (${c.$2})'), style: const pw.TextStyle(fontSize: 8)),
          ]),
        ],
      ],
      if (has(ReportSection.appointments)) ...[
        title('Consultas'),
        if (r.appointments.isEmpty) line('Nenhuma consulta no período.'),
        for (final a in r.appointments) line('${dtf.format(a.$1)} - ${a.$2} - ${a.$3}'),
      ],
      if (has(ReportSection.instructions)) ...[
        title('Orientações pós-consulta'),
        kv('Leitura confirmada', '${r.instructionsRead} de ${r.instructionsTotal}'),
      ],
      if (has(ReportSection.discomfort)) ...[
        title('Desconforto (autorrelatado)'),
        if (r.discomfort.isEmpty) line('Nenhum registro no período.'),
        for (final d in r.discomfort) line('${dtf.format(d.$1)} - intensidade ${d.$2}/10${d.$3.isEmpty ? '' : ' - ${d.$3}'}'),
      ],
      if (has(ReportSection.incidents)) ...[
        title('Ocorrências'),
        if (r.incidents.isEmpty) line('Nenhuma ocorrência no período.'),
        for (final i in r.incidents) line('${dtf.format(i.$1)} - ${i.$2}: ${i.$3}'),
      ],
      if (has(ReportSection.photos) && r.photos.isNotEmpty) ...[
        title('Fotografias selecionadas'),
        pw.Wrap(spacing: 8, runSpacing: 8, children: [
          for (final ph in r.photos)
            pw.Column(children: [
              pw.Container(width: 120, height: 150, child: pw.Image(pw.MemoryImage(ph.$3), fit: pw.BoxFit.cover)),
              pw.Text(_s('${ph.$1} - ${df.format(ph.$2)}'), style: const pw.TextStyle(fontSize: 8)),
            ]),
        ]),
      ],
      if (has(ReportSection.notes) && (r.notes?.trim().isNotEmpty ?? false)) ...[
        title('Observações do paciente'),
        pw.Container(
          padding: const pw.EdgeInsets.all(10),
          decoration: const pw.BoxDecoration(color: _soft, borderRadius: pw.BorderRadius.all(pw.Radius.circular(8))),
          child: pw.Text(_s(r.notes!), style: const pw.TextStyle(fontSize: 10)),
        ),
      ],
      pw.SizedBox(height: 16),
      pw.Text(
        _s('Informações registradas pelo próprio paciente no aplicativo ORTHO LIFE para apoio ao acompanhamento. '
            'Não substituem a avaliação clínica do ortodontista.'),
        style: const pw.TextStyle(fontSize: 8, color: _grey),
      ),
    ],
  ));
  return doc.save();
}
