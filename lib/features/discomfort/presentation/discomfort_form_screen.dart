import 'dart:isolate';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/security/secure_file_store.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/widgets.dart';
import '../domain/safety_rules.dart';
import 'mouth_map.dart';
import '../../../core/security/auth_guard.dart';

class DiscomfortFormScreen extends ConsumerStatefulWidget {
  const DiscomfortFormScreen({super.key});
  @override
  ConsumerState<DiscomfortFormScreen> createState() => _DiscomfortFormScreenState();
}

class _DiscomfortFormScreenState extends ConsumerState<DiscomfortFormScreen> {
  int _intensity = 3;
  DateTime _at = DateTime.now();
  final Set<String> _regions = {};
  final Set<String> _symptoms = {};
  final _notes = TextEditingController();
  final List<String> _photoPaths = [];
  bool _saving = false;
  bool _saved = false;
  late final _files = ref.read(secureFileStoreProvider);

  @override
  void dispose() {
    // Anexos gravados mas nunca salvos não ficam órfãos no aparelho.
    if (!_saved) {
      for (final p in _photoPaths) {
        _files.delete(p);
      }
    }
    _notes.dispose();
    super.dispose();
  }

  Future<void> _addPhoto(ImageSource source) async {
    try {
      final x = await AuthGuard.external(() => ImagePicker().pickImage(source: source, maxWidth: 2400));
      if (x == null) return;
      final bytes = await x.readAsBytes();
      await deleteTempFile(x.path); // cópia em texto claro do cache
      if (!looksLikeSupportedImage(bytes)) {
        if (mounted) showSnack(context, 'Arquivo não suportado.');
        return;
      }
      final clean = await Isolate.run(() => sanitizeImage(bytes));
      final path = await _files.writeBytes(clean, folder: 'discomfort', ext: 'jpg');
      if (!mounted) {
        await _files.delete(path);
        return;
      }
      setState(() => _photoPaths.add(path));
    } on FormatException catch (e) {
      if (mounted) showSnack(context, e.message);
    } on Object {
      if (mounted) showSnack(context, 'Não foi possível anexar a foto.');
    }
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref.read(discomfortRepositoryProvider).add(
            at: _at,
            intensity: _intensity,
            regions: _regions,
            symptoms: _symptoms,
            notes: _notes.text,
            attachmentPaths: _photoPaths,
          );
    } on Object {
      if (mounted) {
        setState(() => _saving = false);
        showSnack(context, 'Não foi possível salvar o registro. Tente novamente.');
      }
      return;
    }
    _saved = true;
    if (!mounted) return;
    final g = evaluateSafety(_symptoms, _intensity);
    if (g.level != SafetyLevel.none) {
      await showDialog<void>(
        context: context,
        builder: (c) => AlertDialog(
          icon: Icon(g.level == SafetyLevel.urgent ? Icons.emergency_rounded : Icons.call_rounded,
              color: g.level == SafetyLevel.urgent ? OrthoColors.danger : OrthoColors.gold, size: 40),
          title: Text(g.title),
          content: Text(g.message),
          actions: [FilledButton(onPressed: () => Navigator.pop(c), child: const Text('Entendi'))],
        ),
      );
    } else {
      showSnack(context, 'Registro salvo. Você pode compartilhá-lo com seu ortodontista.');
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final urgentNow = _symptoms.any(urgentSymptomLabels.containsKey);
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar desconforto')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        if (urgentNow)
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(color: OrthoColors.danger.withValues(alpha: .12), borderRadius: BorderRadius.circular(14)),
            child: const Text('Sinais de alerta selecionados: procure atendimento de urgência imediatamente (SAMU 192).',
                style: TextStyle(fontWeight: FontWeight.w700, color: OrthoColors.danger)),
          ),
        SectionCard(
          title: 'Intensidade: $_intensity/10',
          icon: Icons.speed_rounded,
          child: Slider(
            value: _intensity.toDouble(),
            min: 0,
            max: 10,
            divisions: 10,
            label: '$_intensity',
            semanticFormatterCallback: (v) => 'Intensidade ${v.round()} de 10',
            onChanged: (v) => setState(() => _intensity = v.round()),
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Região afetada',
          icon: Icons.touch_app_rounded,
          child: MouthMap(
            selected: _regions,
            onToggle: (k) => setState(() => _regions.contains(k) ? _regions.remove(k) : _regions.add(k)),
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'O que você está sentindo?',
          icon: Icons.checklist_rounded,
          child: Wrap(spacing: 6, runSpacing: 6, children: [
            for (final e in symptomLabels.entries)
              FilterChip(
                label: Text(e.value),
                selected: _symptoms.contains(e.key),
                onSelected: (v) => setState(() => v ? _symptoms.add(e.key) : _symptoms.remove(e.key)),
              ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Sinais de alerta',
          icon: Icons.warning_amber_rounded,
          child: Wrap(spacing: 6, runSpacing: 6, children: [
            for (final e in urgentSymptomLabels.entries)
              FilterChip(
                selectedColor: OrthoColors.danger.withValues(alpha: .25),
                label: Text(e.value),
                selected: _symptoms.contains(e.key),
                onSelected: (v) => setState(() => v ? _symptoms.add(e.key) : _symptoms.remove(e.key)),
              ),
          ]),
        ),
        const SizedBox(height: 12),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.schedule),
          title: const Text('Data e horário'),
          trailing: Text(DateFormat('dd/MM HH:mm').format(_at)),
          onTap: () async {
            final d = await showDatePicker(context: context, firstDate: DateTime(2020), lastDate: DateTime.now(), initialDate: _at);
            if (d == null || !context.mounted) return;
            final tm = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_at));
            if (tm != null) setState(() => _at = DateTime(d.year, d.month, d.day, tm.hour, tm.minute));
          },
        ),
        TextField(controller: _notes, maxLines: 3, maxLength: 2000, decoration: const InputDecoration(labelText: 'Observações')),
        Row(children: [
          Text('Fotografias opcionais (${_photoPaths.length})', style: t.textTheme.bodyMedium),
          const Spacer(),
          IconButton(tooltip: 'Câmera', onPressed: () => _addPhoto(ImageSource.camera), icon: const Icon(Icons.photo_camera)),
          IconButton(tooltip: 'Galeria', onPressed: () => _addPhoto(ImageSource.gallery), icon: const Icon(Icons.photo_library)),
        ]),
        const SizedBox(height: 12),
        FilledButton(onPressed: _saving ? null : _save, child: const Text('Salvar registro')),
        const SizedBox(height: 12),
        const ClinicalNotice(
            text: 'O diário é um registro pessoal: o app não diagnostica nem indica medicamentos. Compartilhe com seu ortodontista quando necessário.'),
      ]),
    );
  }
}
