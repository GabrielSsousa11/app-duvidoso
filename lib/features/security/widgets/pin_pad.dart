import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Indicadores de preenchimento do PIN com animação de "tremor" no erro.
class PinDots extends StatefulWidget {
  const PinDots({super.key, required this.length, required this.filled, this.errorTick = 0});
  final int length;
  final int filled;

  /// Incrementar para disparar a animação de erro.
  final int errorTick;
  @override
  State<PinDots> createState() => _PinDotsState();
}

class _PinDotsState extends State<PinDots> with SingleTickerProviderStateMixin {
  late final _shake = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));

  @override
  void didUpdateWidget(PinDots old) {
    super.didUpdateWidget(old);
    if (widget.errorTick != old.errorTick && !MediaQuery.of(context).disableAnimations) _shake.forward(from: 0);
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Semantics(
      label: '${widget.filled} de ${widget.length} dígitos digitados',
      liveRegion: true,
      child: AnimatedBuilder(
        animation: _shake,
        builder: (context, child) =>
            Transform.translate(offset: Offset(math.sin(_shake.value * math.pi * 6) * 10 * (1 - _shake.value), 0), child: child),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < widget.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                curve: Curves.easeOutBack,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                width: i < widget.filled ? 16 : 14,
                height: i < widget.filled ? 16 : 14,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i < widget.filled ? c.primary : Colors.transparent,
                  border: Border.all(color: i < widget.filled ? c.primary : c.outline, width: 2),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Teclado numérico acessível (botões grandes, rótulos para leitor de tela).
class PinPad extends StatelessWidget {
  const PinPad({super.key, required this.onDigit, required this.onBackspace, this.leading, this.enabled = true, this.haptics = true});
  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;

  /// Botão opcional no canto inferior esquerdo (ex.: biometria).
  final Widget? leading;
  final bool enabled;
  final bool haptics;

  void _tap(VoidCallback f) {
    if (!enabled) return;
    if (haptics) HapticFeedback.selectionClick();
    f();
  }

  @override
  Widget build(BuildContext context) {
    Widget key(String d) => _PadButton(label: d, semantics: 'Número $d', onTap: enabled ? () => _tap(() => onDigit(d)) : null);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final row in const [
            ['1', '2', '3'],
            ['4', '5', '6'],
            ['7', '8', '9'],
          ])
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [for (final d in row) key(d)]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(width: 76, height: 76, child: Center(child: leading)),
              key('0'),
              SizedBox(
                width: 76,
                height: 76,
                child: IconButton(
                  tooltip: 'Apagar',
                  onPressed: enabled ? () => _tap(onBackspace) : null,
                  icon: const Icon(Icons.backspace_outlined),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PadButton extends StatelessWidget {
  const _PadButton({required this.label, required this.semantics, required this.onTap});
  final String label;
  final String semantics;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Semantics(
        button: true,
        label: semantics,
        excludeSemantics: true,
        child: Material(
          color: t.colorScheme.surfaceContainerHighest.withValues(alpha: .55),
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox(
              width: 64,
              height: 64,
              child: Center(
                child: FittedBox(
                  child: Text(label, style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
