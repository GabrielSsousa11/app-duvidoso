import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/wear_repository.dart';
import '../domain/wear_calculator.dart';

final _history = StreamProvider.family<List<Prescription>, WearKind>((ref, k) => ref.watch(wearRepositoryProvider).watchHistory(k));

/// Registro de orientação prescrita. Cada alteração gera nova versão com
/// origem e autor; versões anteriores permanecem no histórico.
class PrescriptionFormScreen extends ConsumerStatefulWidget {
  const PrescriptionFormScreen({super.key, required this.kind});
  final WearKind kind;
  @override
  ConsumerState<PrescriptionFormScreen> createState() => _PrescriptionFormScreenState();
}

class _PrescriptionFormScreenState extends ConsumerState<PrescriptionFormScreen> {
  final _hours = TextEditingController();
  final _change = TextEditingController();
  final _schedule = TextEditingController();
  final _notes = TextEditingController();
  final _author = TextEditingController();
  String? _period;
  DateTime? _review;
  bool _byProfessional = false;
  bool _loaded = false;

  @override
  void dispose() {
    for (final c in [_hours, _change, _schedule, _notes, _author]) {
      c.dispose();
    }
    super.dispose();
  }

  String _fmt(double? v) => v == null ? '' : (v % 1 == 0 ? v.toInt().toString() : v.toString().replaceAll('.', ','));
  double? _parse(String s) => s.trim().isEmpty ? null : double.tryParse(s.trim().replaceAll(',', '.'));

  Future<void> _save() async {
    try {
      await ref.read(wearRepositoryProvider).savePrescription(
            kind: widget.kind,
            hoursPerDay: _parse(_hours.text),
            changeEveryHours: widget.kind == WearKind.elastics ? _parse(_change.text) : null,
            wearPeriod: _period,
            scheduleNote: _schedule.text.trim().isEmpty ? null : _schedule.text.trim(),
            reviewDate: _review,
            notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
            startDate: DateTime.now(),
            source: _byProfessional ? PrescriptionSource.professionalInPerson : PrescriptionSource.patientEntered,
            authorName: _author.text.trim().isEmpty ? null : _author.text.trim(),
          );
      if (mounted) {
        showSnack(context, 'Orientação salva (nova versão).');
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) showSnack(context, e is ArgumentError ? '${e.message}' : (e is StateError ? e.message : 'Não foi possível salvar.'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final history = ref.watch(_history(widget.kind)).value ?? const [];
    if (!_loaded && history.isNotEmpty) {
      final p = history.first;
      _hours.text = _fmt(p.hoursPerDay);
      _change.text = _fmt(p.changeEveryHours);
      _schedule.text = p.scheduleNote ?? '';
      _notes.text = p.notes ?? '';
      _period = p.wearPeriod;
      _review = p.reviewDate?.toLocal();
      _loaded = true;
    }
    final df = DateFormat('dd/MM/yyyy HH:mm');
    return Scaffold(
      appBar: AppBar(title: Text('Orientação · ${widget.kind.label}')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const ClinicalNotice(text: 'Transcreva exatamente a orientação do seu ortodontista. Deixe em branco o que não foi orientado.'),
        const SizedBox(height: 16),
        TextField(
          controller: _hours,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Horas de uso por dia', suffixText: 'h'),
        ),
        if (widget.kind == WearKind.elastics) ...[
          const SizedBox(height: 12),
          TextField(
            controller: _change,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Frequência de troca (a cada)', suffixText: 'h'),
          ),
        ],
        const SizedBox(height: 12),
        DropdownButtonFormField<String?>(
          isExpanded: true,
          initialValue: _period,
          decoration: const InputDecoration(labelText: 'Período de uso'),
          items: const [
            DropdownMenuItem(value: null, child: Text('Não informado')),
            DropdownMenuItem(value: 'day', child: Text('Diurno')),
            DropdownMenuItem(value: 'night', child: Text('Noturno')),
            DropdownMenuItem(value: 'full', child: Text('Integral')),
          ],
          onChanged: (v) => setState(() => _period = v),
        ),
        const SizedBox(height: 12),
        TextField(controller: _schedule, decoration: const InputDecoration(labelText: 'Horários prescritos (texto livre)')),
        const SizedBox(height: 12),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Data de revisão'),
          trailing: Text(_review == null ? 'Não definida' : DateFormat('dd/MM/yyyy').format(_review!)),
          onTap: () async {
            final now = DateTime.now();
            final d = await showDatePicker(context: context, firstDate: now, lastDate: DateTime(now.year + 3), initialDate: _review ?? now);
            if (d != null) setState(() => _review = d);
          },
        ),
        TextField(controller: _notes, maxLines: 3, decoration: const InputDecoration(labelText: 'Observações do ortodontista')),
        const SizedBox(height: 12),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _byProfessional,
          onChanged: (v) => setState(() => _byProfessional = v),
          title: const Text('Registro feito pelo ortodontista no consultório'),
          subtitle: const Text('Identificação declarada, não verificada eletronicamente.'),
        ),
        TextField(controller: _author, decoration: const InputDecoration(labelText: 'Nome do responsável pelo registro (opcional)')),
        const SizedBox(height: 20),
        FilledButton(onPressed: _save, child: const Text('Salvar nova versão')),
        if (history.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text('Histórico de versões', style: Theme.of(context).textTheme.titleMedium),
          for (final p in history)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('v${p.version} · ${p.hoursPerDay == null ? 'sem meta' : '${_fmt(p.hoursPerDay)} h/dia'}'
                  '${p.changeEveryHours == null ? '' : ' · troca ${_fmt(p.changeEveryHours)} h'}'),
              subtitle: Text('${df.format(p.createdAt.toLocal())} · ${PrescriptionSource.label(p.source)}'
                  '${p.authorName != null ? ' · ${p.authorName}' : ''}${p.supersededAt == null ? ' · vigente' : ''}'),
            ),
        ],
      ]),
    );
  }
}
