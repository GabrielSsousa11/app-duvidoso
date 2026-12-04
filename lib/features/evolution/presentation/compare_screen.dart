import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/photo_repository.dart';
import 'photos_screen.dart';

class CompareScreen extends ConsumerStatefulWidget {
  const CompareScreen({super.key});
  @override
  ConsumerState<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends ConsumerState<CompareScreen> {
  String _angle = 'front';
  ProgressPhoto? _before;
  ProgressPhoto? _after;
  bool _slider = true;
  double _split = .5;

  @override
  Widget build(BuildContext context) {
    final all = (ref.watch(photosProvider).value ?? const <ProgressPhoto>[]).where((p) => p.angle == _angle).toList()
      ..sort((a, b) => a.takenAt.compareTo(b.takenAt));
    final before = _before != null && all.contains(_before) ? _before : (all.isEmpty ? null : all.first);
    final after = _after != null && all.contains(_after) ? _after : (all.isEmpty ? null : all.last);
    final df = DateFormat('dd/MM/yyyy');
    return Scaffold(
      appBar: AppBar(title: const Text('Comparar'), actions: [
        IconButton(
          tooltip: _slider ? 'Lado a lado' : 'Comparador deslizante',
          onPressed: () => setState(() => _slider = !_slider),
          icon: Icon(_slider ? Icons.view_column_rounded : Icons.compare_rounded),
        ),
      ]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Wrap(spacing: 6, children: [
          for (final e in photoAngles.entries)
            ChoiceChip(label: Text(e.value), selected: _angle == e.key, onSelected: (_) => setState(() {
                  _angle = e.key;
                  _before = _after = null;
                })),
        ]),
        const SizedBox(height: 12),
        if (all.length < 2)
          const EmptyState(icon: Icons.compare_outlined, title: 'Fotos insuficientes', message: 'São necessárias ao menos duas fotos do mesmo ângulo.')
        else ...[
          Row(children: [
            Expanded(child: _picker('Antes', all, before!, (p) => setState(() => _before = p))),
            const SizedBox(width: 8),
            Expanded(child: _picker('Depois', all, after!, (p) => setState(() => _after = p))),
          ]),
          const SizedBox(height: 12),
          AspectRatio(
            aspectRatio: 3 / 4,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: _slider
                  ? LayoutBuilder(builder: (context, c) {
                      return GestureDetector(
                        onHorizontalDragUpdate: (d) => setState(() => _split = (d.localPosition.dx / c.maxWidth).clamp(0, 1)),
                        child: Stack(fit: StackFit.expand, children: [
                          EncryptedPhoto(photo: after),
                          ClipRect(clipper: _LeftClip(_split), child: EncryptedPhoto(photo: before)),
                          Positioned(
                            left: c.maxWidth * _split - 2,
                            top: 0,
                            bottom: 0,
                            child: Container(width: 4, color: Colors.white),
                          ),
                          Positioned(
                            left: c.maxWidth * _split - 18,
                            top: c.maxHeight / 2 - 18,
                            child: const CircleAvatar(radius: 18, backgroundColor: Colors.white, child: Icon(Icons.drag_indicator, size: 18)),
                          ),
                        ]),
                      );
                    })
                  : Row(children: [
                      Expanded(child: EncryptedPhoto(photo: before)),
                      const SizedBox(width: 4),
                      Expanded(child: EncryptedPhoto(photo: after)),
                    ]),
            ),
          ),
          const SizedBox(height: 8),
          Text('${df.format(before.takenAt.toLocal())}  →  ${df.format(after.takenAt.toLocal())}', textAlign: TextAlign.center),
          const SizedBox(height: 12),
          const ClinicalNotice(text: 'Diferenças de luz, ângulo e distância influenciam as imagens. A avaliação clínica é feita pelo seu ortodontista.'),
        ],
      ]),
    );
  }

  Widget _picker(String label, List<ProgressPhoto> all, ProgressPhoto value, ValueChanged<ProgressPhoto> onChanged) =>
      DropdownButtonFormField<ProgressPhoto>(
        isExpanded: true,
        initialValue: value,
        decoration: InputDecoration(labelText: label),
        items: [for (final p in all) DropdownMenuItem(value: p, child: Text(DateFormat('dd/MM/yyyy HH:mm').format(p.takenAt.toLocal())))],
        onChanged: (p) => onChanged(p!),
      );
}

class _LeftClip extends CustomClipper<Rect> {
  _LeftClip(this.f);
  final double f;
  @override
  Rect getClip(Size size) => Rect.fromLTWH(0, 0, size.width * f, size.height);
  @override
  bool shouldReclip(_LeftClip o) => o.f != f;
}
