import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../shared/widgets/widgets.dart';
import '../../wear/data/wear_repository.dart';
import '../data/instruction_repository.dart';

final _templates = StreamProvider((ref) => ref.watch(instructionRepositoryProvider).watchTemplates());

class InstructionFormScreen extends ConsumerStatefulWidget {
  const InstructionFormScreen({super.key, this.reviseId});
  final String? reviseId;
  @override
  ConsumerState<InstructionFormScreen> createState() => _InstructionFormScreenState();
}

class _InstructionFormScreenState extends ConsumerState<InstructionFormScreen> {
  final _title = TextEditingController();
  final _body = TextEditingController();
  final _frequency = TextEditingController();
  final _author = TextEditingController();
  String _category = 'maintenance';
  int _priority = 1;
  DateTime? _start;
  DateTime? _end;
  bool _byProfessional = false;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    if (widget.reviseId != null) _load();
  }

  Future<void> _load() async {
    final i = await ref.read(instructionRepositoryProvider).watchOne(widget.reviseId!).first;
    if (i == null || !mounted) return;
    setState(() {
      _title.text = i.title;
      _body.text = i.body;
      _category = i.category;
      _priority = i.priority;
      _loaded = true;
    });
  }

  @override
  void dispose() {
    for (final c in [_title, _body, _frequency, _author]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final repo = ref.read(instructionRepositoryProvider);
    final source = _byProfessional ? PrescriptionSource.professionalInPerson : PrescriptionSource.patientEntered;
    final author = _author.text.trim().isEmpty ? null : _author.text.trim();
    try {
      if (widget.reviseId != null) {
        await repo.revise(widget.reviseId!,
            title: _title.text, body: _body.text, category: _category, priority: _priority, authorName: author, source: source);
      } else {
        await repo.add(
          title: _title.text,
          body: _body.text,
          category: _category,
          priority: _priority,
          startDate: _start,
          endDate: _end,
          frequency: _frequency.text.trim().isEmpty ? null : _frequency.text.trim(),
          source: source,
          authorName: author,
        );
      }
      if (mounted) Navigator.pop(context);
    } on ArgumentError catch (e) {
      if (mounted) showSnack(context, '${e.message}');
    }
  }

  Future<void> _pickDate(bool start) async {
    final now = DateTime.now();
    final d = await showDatePicker(context: context, firstDate: DateTime(now.year - 1), lastDate: DateTime(now.year + 3), initialDate: now);
    if (d != null) setState(() => start ? _start = d : _end = d);
  }

  @override
  Widget build(BuildContext context) {
    final templates = ref.watch(_templates).value ?? const <InstructionTemplate>[];
    final df = DateFormat('dd/MM/yyyy');
    return Scaffold(
      appBar: AppBar(title: Text(widget.reviseId == null ? 'Nova orientação' : 'Nova versão')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        if (widget.reviseId != null && !_loaded) const LinearProgressIndicator(),
        if (templates.isNotEmpty && widget.reviseId == null) ...[
          Text('Modelos salvos', style: Theme.of(context).textTheme.titleSmall),
          Wrap(spacing: 6, children: [
            for (final t in templates)
              InputChip(
                label: Text(t.title),
                onPressed: () => setState(() {
                  _title.text = t.title;
                  _body.text = t.body;
                  _category = t.category;
                }),
                onDeleted: () => ref.read(instructionRepositoryProvider).deleteTemplate(t.id),
              ),
          ]),
          const SizedBox(height: 12),
        ],
        DropdownButtonFormField<String>(
          isExpanded: true,
          initialValue: _category,
          decoration: const InputDecoration(labelText: 'Categoria'),
          items: [for (final e in instructionCategories.entries) DropdownMenuItem(value: e.key, child: Text(e.value))],
          onChanged: (v) => setState(() => _category = v!),
        ),
        const SizedBox(height: 12),
        TextField(controller: _title, maxLength: 120, decoration: const InputDecoration(labelText: 'Título')),
        TextField(
          controller: _body,
          maxLines: 8,
          maxLength: 10000,
          decoration: const InputDecoration(labelText: 'Orientação', alignLabelWithHint: true, helperText: 'Use linhas com "•" para listas.'),
        ),
        const SizedBox(height: 8),
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 0, label: Text('Baixa')),
            ButtonSegment(value: 1, label: Text('Normal')),
            ButtonSegment(value: 2, label: Text('Alta')),
          ],
          selected: {_priority},
          onSelectionChanged: (s) => setState(() => _priority = s.first),
        ),
        if (widget.reviseId == null) ...[
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Início'),
            trailing: Text(_start == null ? 'Opcional' : df.format(_start!)),
            onTap: () => _pickDate(true),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Validade'),
            trailing: Text(_end == null ? 'Opcional' : df.format(_end!)),
            onTap: () => _pickDate(false),
          ),
          TextField(controller: _frequency, decoration: const InputDecoration(labelText: 'Frequência (ex.: diariamente após as refeições)')),
        ],
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _byProfessional,
          onChanged: (v) => setState(() => _byProfessional = v),
          title: const Text('Registrado pelo ortodontista no consultório'),
          subtitle: const Text('Identificação declarada, não verificada eletronicamente.'),
        ),
        TextField(controller: _author, decoration: const InputDecoration(labelText: 'Autor (opcional)')),
        const SizedBox(height: 20),
        FilledButton(onPressed: _save, child: const Text('Salvar')),
        TextButton(
          onPressed: () async {
            try {
              await ref.read(instructionRepositoryProvider).saveTemplate(_title.text, _body.text, _category);
              if (context.mounted) showSnack(context, 'Modelo salvo para reutilização.');
            } on ArgumentError catch (e) {
              if (context.mounted) showSnack(context, '${e.message}');
            }
          },
          child: const Text('Salvar como modelo reutilizável'),
        ),
      ]),
    );
  }
}
