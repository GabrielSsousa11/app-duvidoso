import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../treatment/domain/device_type.dart';
import 'avatar.dart';

class ProfileEditScreen extends ConsumerStatefulWidget {
  const ProfileEditScreen({super.key});
  @override
  ConsumerState<ProfileEditScreen> createState() => _State();
}

class _State extends ConsumerState<ProfileEditScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _ortho = TextEditingController();
  final _clinic = TextEditingController();
  String _icon = 'smile';
  int _color = avatarColors.first;
  int _wake = 420, _sleep = 1380;
  String _age = 'adult';
  Set<DeviceType> _devices = {};
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(profileRepositoryProvider);
    final p = await repo.getProfile();
    final d = await repo.activeDevices();
    if (!mounted) return;
    setState(() {
      if (p != null) {
        _name.text = p.displayName;
        _ortho.text = p.orthodontistName ?? '';
        _clinic.text = p.clinicName ?? '';
        _icon = p.avatarIcon;
        _color = p.avatarColor;
        _wake = p.wakeMinutes;
        _sleep = p.sleepMinutes;
        _age = p.ageRange;
      }
      _devices = d.map((e) => DeviceType.byName(e.type)).toSet();
      _loaded = true;
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _ortho.dispose();
    _clinic.dispose();
    super.dispose();
  }

  Future<void> _pick(bool wake) async {
    final m = wake ? _wake : _sleep;
    final t = await showTimePicker(context: context, initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60));
    if (t != null) setState(() => wake ? _wake = t.hour * 60 + t.minute : _sleep = t.hour * 60 + t.minute);
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    if (_devices.isEmpty) {
      showSnack(context, 'Selecione ao menos um dispositivo.');
      return;
    }
    String? opt(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();
    final repo = ref.read(profileRepositoryProvider);
    await repo.saveProfile(PatientProfilesCompanion(
      displayName: Value(_name.text.trim()),
      ageRange: Value(_age),
      orthodontistName: Value(opt(_ortho)),
      clinicName: Value(opt(_clinic)),
      avatarIcon: Value(_icon),
      avatarColor: Value(_color),
      wakeMinutes: Value(_wake),
      sleepMinutes: Value(_sleep),
    ));
    await repo.setDevices(_devices);
    if (mounted) {
      showSnack(context, 'Perfil atualizado.');
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final preview = PatientProfile(
      id: '',
      displayName: _name.text.isEmpty ? '?' : _name.text,
      ageRange: _age,
      wakeMinutes: _wake,
      sleepMinutes: _sleep,
      avatarIcon: _icon,
      avatarColor: _color,
      guardianConsent: false,
      createdAt: DateTime(2000),
      updatedAt: DateTime(2000),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Editar perfil'), actions: [TextButton(onPressed: _save, child: const Text('Salvar'))]),
      body: Form(
        key: _form,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          Center(child: ProfileAvatar(profile: preview, size: 88)),
          const SizedBox(height: 12),
          Wrap(alignment: WrapAlignment.center, spacing: 4, children: [
            for (final e in avatarIcons.entries)
              IconButton(
                tooltip: e.key,
                isSelected: _icon == e.key,
                icon: Icon(e.value),
                onPressed: () => setState(() => _icon = e.key),
              ),
          ]),
          Wrap(alignment: WrapAlignment.center, spacing: 10, children: [
            for (final c in avatarColors)
              InkWell(
                customBorder: const CircleBorder(),
                onTap: () => setState(() => _color = c),
                child: CircleAvatar(
                    radius: 16, backgroundColor: Color(c), child: _color == c ? const Icon(Icons.check, size: 16, color: Colors.white) : null),
              ),
          ]),
          const SizedBox(height: 16),
          TextFormField(
            controller: _name,
            maxLength: 60,
            decoration: const InputDecoration(labelText: 'Como quer ser chamado(a)'),
            onChanged: (_) => setState(() {}),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Informe um nome' : null,
          ),
          DropdownButtonFormField<String>(
            isExpanded: true,
            initialValue: _age,
            decoration: const InputDecoration(labelText: 'Faixa etária'),
            items: const [
              DropdownMenuItem(value: 'child', child: Text('Criança (até 12)')),
              DropdownMenuItem(value: 'teen', child: Text('Adolescente (13–17)')),
              DropdownMenuItem(value: 'adult', child: Text('Adulto (18+)')),
            ],
            onChanged: (v) => setState(() => _age = v ?? _age),
          ),
          const SizedBox(height: 8),
          TextFormField(controller: _ortho, maxLength: 80, decoration: const InputDecoration(labelText: 'Ortodontista (opcional)')),
          TextFormField(controller: _clinic, maxLength: 80, decoration: const InputDecoration(labelText: 'Clínica (opcional)')),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: () => _pick(true), child: Text('Acordo às ${formatMinutesOfDay(_wake)}'))),
            const SizedBox(width: 12),
            Expanded(child: OutlinedButton(onPressed: () => _pick(false), child: Text('Durmo às ${formatMinutesOfDay(_sleep)}'))),
          ]),
          const SizedBox(height: 16),
          Text('Dispositivos em uso', style: Theme.of(context).textTheme.titleSmall),
          Wrap(spacing: 6, runSpacing: 6, children: [
            for (final d in DeviceType.values)
              FilterChip(
                label: Text(d.label),
                selected: _devices.contains(d),
                onSelected: (v) => setState(() => v ? _devices.add(d) : _devices.remove(d)),
              ),
          ]),
          const SizedBox(height: 24),
          FilledButton(onPressed: _save, child: const Text('Salvar')),
        ]),
      ),
    );
  }
}
