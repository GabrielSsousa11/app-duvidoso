import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../core/utils/time_utils.dart';
import '../../elastics/domain/elastic_schedule_engine.dart';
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
  final _type = TextEditingController();
  final _class = TextEditingController();
  final _size = TextEditingController();
  final _force = TextEditingController();
  final _positioning = TextEditingController();
  final _perDay = TextEditingController();
  ChangeProtocol? _protocol;
  List<ChangeSlot> _slots = [];
  String _status = 'active';
  DateTime? _end;
  String? _period;
  DateTime? _review;
  bool _byProfessional = false;
  bool _loaded = false;

  @override
  void dispose() {
    for (final c in [_hours, _change, _schedule, _notes, _author, _type, _class, _size, _force, _positioning, _perDay]) {
      c.dispose();
    }
    super.dispose();
  }

  String _fmt(double? v) => v == null ? '' : (v % 1 == 0 ? v.toInt().toString() : v.toString().replaceAll('.', ','));
  double? _parse(String s) => s.trim().isEmpty ? null : double.tryParse(s.trim().replaceAll(',', '.'));

  String? _txt(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    final elastics = widget.kind == WearKind.elastics;
    if (elastics && (_protocol == ChangeProtocol.times || _protocol == ChangeProtocol.moments) && _slots.isEmpty) {
      showSnack(context, 'Adicione ao menos um horário de troca.');
      return;
    }
    final perDay = int.tryParse(_perDay.text.trim());
    try {
      await ref.read(wearRepositoryProvider).savePrescription(
            kind: widget.kind,
            hoursPerDay: _parse(_hours.text),
            changeEveryHours: elastics && (_protocol == null || _protocol == ChangeProtocol.interval) ? _parse(_change.text) : null,
            elastic: elastics
                ? ElasticDetails(
                    type: _txt(_type),
                    elasticClass: _txt(_class),
                    size: _txt(_size),
                    force: _txt(_force),
                    positioning: _txt(_positioning),
                    protocol: _protocol?.name,
                    slots: (_protocol == ChangeProtocol.times || _protocol == ChangeProtocol.moments) ? ChangeSlot.encode(_slots) : null,
                    changesPerDay: (_protocol == ChangeProtocol.free || _protocol == ChangeProtocol.interval) ? perDay : null,
                  )
                : null,
            status: _status,
            endDate: _end,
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

  Future<void> _addSlot() async {
    String? label;
    if (_protocol == ChangeProtocol.moments) {
      const moments = ['Ao acordar', 'Após o café da manhã', 'Após o almoço', 'Após o jantar', 'Antes de dormir'];
      label = await showModalBottomSheet<String>(
        context: context,
        builder: (c) => SafeArea(
          child: ListView(shrinkWrap: true, children: [
            const ListTile(title: Text('Momento da rotina')),
            for (final m in moments) ListTile(title: Text(m), onTap: () => Navigator.pop(c, m)),
          ]),
        ),
      );
      if (label == null || !mounted) return;
    }
    final t = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 8, minute: 0),
      helpText: label == null ? 'Horário da troca' : 'Horário de referência: $label',
    );
    if (t == null) return;
    final m = t.hour * 60 + t.minute;
    if (_slots.any((s) => s.minutes == m)) {
      if (mounted) showSnack(context, 'Esse horário já está na lista.');
      return;
    }
    setState(() => _slots = [..._slots, ChangeSlot(m, label: label)]..sort((a, b) => a.minutes.compareTo(b.minutes)));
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
      _type.text = p.elasticType ?? '';
      _class.text = p.elasticClass ?? '';
      _size.text = p.elasticSize ?? '';
      _force.text = p.elasticForce ?? '';
      _positioning.text = p.positioning ?? '';
      _perDay.text = p.changesPerDay?.toString() ?? '';
      _protocol = ChangeProtocol.tryParse(p.changeProtocol) ??
          (p.changeEveryHours != null ? ChangeProtocol.interval : null);
      _slots = ChangeSlot.decode(p.changeSlots);
      _status = p.status;
      _end = p.endDate?.toLocal();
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
        if (history.isNotEmpty && history.first.source == PrescriptionSource.professionalRemote && history.first.supersededAt == null) ...[
          const SizedBox(height: 12),
          const ClinicalNotice(
              text: 'A orientação vigente foi enviada pelo ortodontista vinculado e só pode ser alterada por ele.'),
        ],
        if (widget.kind == WearKind.elastics) ...[
          const SizedBox(height: 16),
          Text('Elásticos', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          TextField(controller: _type, decoration: const InputDecoration(labelText: 'Tipo (ex.: intermaxilar)')),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: TextField(controller: _class, decoration: const InputDecoration(labelText: 'Classe'))),
            const SizedBox(width: 8),
            Expanded(child: TextField(controller: _size, decoration: const InputDecoration(labelText: 'Tamanho'))),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: TextField(controller: _force, decoration: const InputDecoration(labelText: 'Força'))),
            const SizedBox(width: 8),
            Expanded(child: TextField(controller: _positioning, decoration: const InputDecoration(labelText: 'Posicionamento'))),
          ]),
          const SizedBox(height: 16),
          Text('Troca dos elásticos', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          DropdownButtonFormField<ChangeProtocol?>(
            isExpanded: true,
            initialValue: _protocol,
            decoration: const InputDecoration(labelText: 'Como a troca foi orientada'),
            items: [
              const DropdownMenuItem(value: null, child: Text('Não informado')),
              for (final p in ChangeProtocol.values) DropdownMenuItem(value: p, child: Text(p.label)),
            ],
            onChanged: (v) => setState(() => _protocol = v),
          ),
          if (_protocol == ChangeProtocol.interval) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _change,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Trocar a cada', suffixText: 'h'),
            ),
          ],
          if (_protocol == ChangeProtocol.interval || _protocol == ChangeProtocol.free) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _perDay,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Trocas por dia',
                helperText: _protocol == ChangeProtocol.interval ? 'Opcional. Em branco: calculado pelo intervalo.' : null,
              ),
            ),
          ],
          if (_protocol == ChangeProtocol.times || _protocol == ChangeProtocol.moments) ...[
            const SizedBox(height: 8),
            for (final (i, sl) in _slots.indexed)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.schedule_rounded),
                title: Text(sl.label == null
                    ? formatMinutesOfDay(sl.minutes)
                    : '${sl.label} · ${formatMinutesOfDay(sl.minutes)}'),
                trailing: IconButton(
                  tooltip: 'Remover horário',
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => setState(() => _slots = [..._slots]..removeAt(i)),
                ),
              ),
            OutlinedButton.icon(
              onPressed: _slots.length >= 12 ? null : _addSlot,
              icon: const Icon(Icons.add_alarm_rounded),
              label: Text(_protocol == ChangeProtocol.moments ? 'Adicionar momento' : 'Adicionar horário'),
            ),
          ],
        ],
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          isExpanded: true,
          initialValue: _status,
          decoration: const InputDecoration(labelText: 'Situação'),
          items: const [
            DropdownMenuItem(value: 'active', child: Text('Ativa')),
            DropdownMenuItem(value: 'paused', child: Text('Pausada por orientação')),
            DropdownMenuItem(value: 'suspended', child: Text('Suspensa')),
            DropdownMenuItem(value: 'completed', child: Text('Concluída')),
          ],
          onChanged: (v) => setState(() => _status = v ?? 'active'),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Data de término'),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(_end == null ? 'Não definida' : DateFormat('dd/MM/yyyy').format(_end!)),
            if (_end != null)
              IconButton(
                tooltip: 'Remover data de término',
                icon: const Icon(Icons.close_rounded),
                onPressed: () => setState(() => _end = null),
              ),
          ]),
          onTap: () async {
            final now = DateTime.now();
            final d = await showDatePicker(context: context, firstDate: now, lastDate: DateTime(now.year + 5), initialDate: _end ?? now);
            if (d != null) setState(() => _end = d);
          },
        ),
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
                  '${p.changeEveryHours == null ? '' : ' · troca ${_fmt(p.changeEveryHours)} h'}'
                  '${p.changeSlots == null ? '' : ' · ${ChangeSlot.decode(p.changeSlots).length} horário(s)'}'
                  '${p.status == 'active' ? '' : ' · ${p.status == 'paused' ? 'pausada' : p.status == 'suspended' ? 'suspensa' : 'concluída'}'}'),
              subtitle: Text('${df.format(p.createdAt.toLocal())} · ${PrescriptionSource.label(p.source)}'
                  '${p.authorName != null ? ' · ${p.authorName}' : ''}${p.supersededAt == null ? ' · vigente' : ''}'),
            ),
        ],
      ]),
    );
  }
}
