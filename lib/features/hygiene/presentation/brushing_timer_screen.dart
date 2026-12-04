import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/utils/time_utils.dart';
import '../../../shared/widgets/widgets.dart';
import '../../dashboard/domain/missions.dart';
import '../../gamification/presentation/celebration.dart';
import '../data/routine_repository.dart';

/// Cronômetro de escovação guiado por quadrantes. A duração-alvo é uma
/// referência configurável pelo paciente, não uma prescrição.
class BrushingTimerScreen extends ConsumerStatefulWidget {
  const BrushingTimerScreen({super.key, this.routineItemId});
  final String? routineItemId;
  @override
  ConsumerState<BrushingTimerScreen> createState() => _BrushingTimerScreenState();
}

class _BrushingTimerScreenState extends ConsumerState<BrushingTimerScreen> {
  static const _quadrants = ['Superior direito', 'Superior esquerdo', 'Inferior esquerdo', 'Inferior direito'];
  int _targetSeconds = 120;
  DateTime? _startedAt;
  Duration _accumulated = Duration.zero;
  Timer? _timer;
  int _lastQuadrant = 0;

  Duration get _elapsed => _accumulated + (_startedAt == null ? Duration.zero : DateTime.now().difference(_startedAt!));
  bool get _running => _startedAt != null;

  void _toggle() {
    haptic(ref);
    setState(() {
      if (_running) {
        _accumulated = _elapsed;
        _startedAt = null;
        _timer?.cancel();
      } else {
        _startedAt = DateTime.now();
        _timer = Timer.periodic(const Duration(milliseconds: 250), (_) => _tick());
      }
    });
  }

  void _tick() {
    final q = (_elapsed.inSeconds * 4 ~/ _targetSeconds).clamp(0, 3);
    if (q != _lastQuadrant) {
      _lastQuadrant = q;
      if (ref.read(appSettingsProvider).value?.haptics ?? true) HapticFeedback.mediumImpact();
    }
    setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _finish() async {
    _timer?.cancel();
    final secs = _elapsed.inSeconds;
    if (secs < 10) {
      Navigator.pop(context);
      return;
    }
    final engine = ref.read(routineEngineProvider);
    final repo = ref.read(routineRepositoryProvider);
    final now = ref.read(clockProvider)();
    final items = (await repo.items()).map(toSpec).toList();
    final comps = {for (final c in await repo.completions(dayKey(now), dayKey(now))) c.taskKey};
    // Item escolhido ou a próxima escovação pendente do dia.
    final candidates = items.where((i) => i.kind == RoutineKind.brushing && i.scheduledOn(now) && !comps.contains(i.taskKey)).toList()
      ..sort((a, b) => ((a.minutesOfDay ?? 0) - (now.hour * 60 + now.minute)).abs()
          .compareTo(((b.minutesOfDay ?? 0) - (now.hour * 60 + now.minute)).abs()));
    final item = items.where((i) => i.id == widget.routineItemId).firstOrNull ?? candidates.firstOrNull;
    if (item != null) {
      final o = await engine.completeRoutineItem(item, now, durationSeconds: secs, method: 'timer');
      if (mounted) await celebrate(context, ref, o);
    } else {
      await repo.logHygiene(type: RoutineKind.brushing, at: now, durationSeconds: secs, method: 'timer');
      if (mounted) showSnack(context, 'Escovação registrada no histórico.');
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final e = _elapsed;
    final progress = e.inMilliseconds / (_targetSeconds * 1000);
    final q = (e.inSeconds * 4 ~/ _targetSeconds).clamp(0, 3);
    final done = e.inSeconds >= _targetSeconds;
    return Scaffold(
      appBar: AppBar(title: const Text('Cronômetro de escovação')),
      body: SafeArea(
        child: LayoutBuilder(
          // Rola em telas pequenas/fonte ampliada; centraliza quando há espaço.
          builder: (context, box) => SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight - 48),
              child: IntrinsicHeight(
                child: Column(children: [
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 120, label: Text('2 min')),
                ButtonSegment(value: 180, label: Text('3 min')),
              ],
              selected: {_targetSeconds},
              onSelectionChanged: _running ? null : (s) => setState(() => _targetSeconds = s.first),
            ),
            const Spacer(),
            ProgressRing(
              value: progress.clamp(0, 1),
              size: 240,
              stroke: 16,
              semanticsLabel: 'Tempo de escovação',
              center: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(formatClock(e).substring(3), style: t.textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w800)),
                Text(done ? 'Tempo de referência atingido' : _quadrants[q], style: t.textTheme.titleMedium),
              ]),
            ),
            const SizedBox(height: 24),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (var i = 0; i < 4; i++)
                Container(
                  margin: const EdgeInsets.all(4),
                  width: 48,
                  height: 10,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: i < q || done ? t.colorScheme.primary : (i == q ? t.colorScheme.primary.withValues(alpha: .5) : t.colorScheme.outlineVariant),
                  ),
                ),
            ]),
            const Spacer(),
            Row(children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _toggle,
                  icon: Icon(_running ? Icons.pause_rounded : Icons.play_arrow_rounded),
                  label: Text(_running ? 'Pausar' : (e == Duration.zero ? 'Iniciar' : 'Retomar')),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: e.inSeconds > 0 ? _finish : null,
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('Concluir'),
                ),
              ),
            ]),
            const SizedBox(height: 12),
            const ClinicalNotice(text: 'Escove com suavidade, conforme a técnica orientada pelo seu dentista ou ortodontista.'),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
