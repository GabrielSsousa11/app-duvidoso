import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/appointment_repository.dart';

class AppointmentFormScreen extends ConsumerStatefulWidget {
  const AppointmentFormScreen({super.key, this.id, this.initialDay});
  final String? id;
  final DateTime? initialDay;
  @override
  ConsumerState<AppointmentFormScreen> createState() => _AppointmentFormScreenState();
}

class _AppointmentFormScreenState extends ConsumerState<AppointmentFormScreen> {
  String _type = 'maintenance';
  late DateTime _start;
  int _duration = 30;
  final _professional = TextEditingController();
  final _clinic = TextEditingController();
  final _address = TextEditingController();
  final _notes = TextEditingController();
  Set<int> _offsets = {1440, 120};

  @override
  void initState() {
    super.initState();
    final d = widget.initialDay ?? DateTime.now().add(const Duration(days: 1));
    _start = DateTime(d.year, d.month, d.day, 14);
    if (widget.id != null) {
      _load();
    } else {
      _prefill();
    }
  }

  Future<void> _prefill() async {
    final p = await ref.read(profileRepositoryProvider).getProfile();
    if (!mounted || p == null) return;
    setState(() {
      _professional.text = p.orthodontistName ?? '';
      _clinic.text = p.clinicName ?? '';
    });
  }

  Future<void> _load() async {
    final a = await ref.read(appointmentRepositoryProvider).watchOne(widget.id!).first;
    if (a == null || !mounted) return;
    setState(() {
      _type = a.type;
      _start = a.startAt.toLocal();
      _duration = a.durationMinutes;
      _professional.text = a.professional ?? '';
      _clinic.text = a.clinic ?? '';
      _address.text = a.address ?? '';
      _notes.text = a.notes ?? '';
      _offsets = a.reminderOffsets.split(',').map(int.tryParse).whereType<int>().toSet();
    });
  }

  @override
  void dispose() {
    for (final c in [_professional, _clinic, _address, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _t(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    await ref.read(appointmentRepositoryProvider).save(
          id: widget.id,
          type: _type,
          startAt: _start,
          durationMinutes: _duration,
          professional: _t(_professional),
          clinic: _t(_clinic),
          address: _t(_address),
          notes: _t(_notes),
          reminderOffsets: _offsets.toList(),
        );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.id == null ? 'Nova consulta' : 'Editar / reagendar')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const ClinicalNotice(text: 'Este é um registro pessoal. A consulta só é confirmada pela clínica quando sincronizada pelo portal profissional.'),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          isExpanded: true,
          initialValue: _type,
          decoration: const InputDecoration(labelText: 'Tipo'),
          items: [for (final e in appointmentTypes.entries) DropdownMenuItem(value: e.key, child: Text(e.value))],
          onChanged: (v) => setState(() => _type = v!),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event),
          title: const Text('Data e horário'),
          trailing: Text(DateFormat("dd/MM/yyyy HH:mm").format(_start)),
          onTap: () async {
            final now = DateTime.now();
            final d = await showDatePicker(context: context, firstDate: DateTime(now.year - 2), lastDate: DateTime(now.year + 3), initialDate: _start);
            if (d == null || !context.mounted) return;
            final tm = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_start));
            if (tm != null) setState(() => _start = DateTime(d.year, d.month, d.day, tm.hour, tm.minute));
          },
        ),
        DropdownButtonFormField<int>(
          isExpanded: true,
          initialValue: _duration,
          decoration: const InputDecoration(labelText: 'Duração estimada'),
          items: [for (final m in [15, 30, 45, 60, 90]) DropdownMenuItem(value: m, child: Text('$m min'))],
          onChanged: (v) => setState(() => _duration = v!),
        ),
        const SizedBox(height: 12),
        TextField(controller: _professional, decoration: const InputDecoration(labelText: 'Profissional')),
        const SizedBox(height: 12),
        TextField(controller: _clinic, decoration: const InputDecoration(labelText: 'Clínica')),
        const SizedBox(height: 12),
        TextField(controller: _address, decoration: const InputDecoration(labelText: 'Endereço')),
        const SizedBox(height: 12),
        TextField(controller: _notes, maxLines: 3, decoration: const InputDecoration(labelText: 'Observações')),
        const SizedBox(height: 16),
        Text('Lembretes', style: Theme.of(context).textTheme.titleSmall),
        Wrap(spacing: 6, children: [
          for (final e in reminderOffsetOptions.entries)
            FilterChip(
              label: Text(e.value),
              selected: _offsets.contains(e.key),
              onSelected: (v) => setState(() => v ? _offsets.add(e.key) : _offsets.remove(e.key)),
            ),
        ]),
        const SizedBox(height: 24),
        FilledButton(onPressed: _save, child: const Text('Salvar')),
      ]),
    );
  }
}
