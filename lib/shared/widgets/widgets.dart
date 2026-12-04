import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/theme/app_theme.dart';

/// Cartão de seção com título opcional e ação.
class SectionCard extends StatelessWidget {
  const SectionCard({super.key, this.title, this.trailing, required this.child, this.padding, this.onTap, this.icon});
  final String? title;
  final Widget? trailing;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: padding ?? const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title != null) ...[
                Row(children: [
                  if (icon != null) ...[Icon(icon, size: 20, color: t.colorScheme.primary), const SizedBox(width: 8)],
                  Expanded(child: Text(title!, style: t.textTheme.titleMedium)),
                  ?trailing,
                ]),
                const SizedBox(height: 12),
              ],
              child,
            ],
          ),
        ),
      ),
    );
  }
}

/// Indicador circular de progresso animado.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.value,
    this.size = 96,
    this.stroke = 10,
    this.color,
    this.center,
    this.semanticsLabel,
  });
  final double value;
  final double size;
  final double stroke;
  final Color? color;
  final Widget? center;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.primary;
    final reduce = MediaQuery.of(context).disableAnimations;
    return Semantics(
      label: semanticsLabel,
      value: '${(value.clamp(0, 1) * 100).round()}%',
      child: SizedBox(
        width: size,
        height: size,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: value.clamp(0, 1)),
          duration: reduce ? Duration.zero : const Duration(milliseconds: 900),
          curve: Curves.easeOutCubic,
          builder: (context, v, _) => CustomPaint(
            painter: _RingPainter(v, c, c.withValues(alpha: 0.14), stroke),
            child: Padding(
              padding: EdgeInsets.all(stroke + 6),
              // Com fonte ampliada o conteúdo encolhe em vez de estourar o anel.
              child: Center(child: center == null ? null : FittedBox(fit: BoxFit.scaleDown, child: center)),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.v, this.color, this.track, this.stroke);
  final double v;
  final Color color;
  final Color track;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final r = rect.deflate(stroke / 2);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(r, 0, math.pi * 2, false, p..color = track);
    if (v > 0) canvas.drawArc(r, -math.pi / 2, math.pi * 2 * v, false, p..color = color);
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.v != v || old.color != color;
}

/// Estado vazio personalizado.
class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, required this.message, this.action});
  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: t.colorScheme.primaryContainer, shape: BoxShape.circle),
          child: Icon(icon, size: 40, color: t.colorScheme.onPrimaryContainer),
        ),
        const SizedBox(height: 16),
        Text(title, style: t.textTheme.titleMedium, textAlign: TextAlign.center),
        const SizedBox(height: 6),
        Text(message, style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant), textAlign: TextAlign.center),
        if (action != null) ...[const SizedBox(height: 16), action!],
      ]),
    );
  }
}

/// Skeleton loading com brilho suave (desligado com redução de animações).
class Skeleton extends StatefulWidget {
  const Skeleton({super.key, this.height = 16, this.width, this.radius = 12});
  final double height;
  final double? width;
  final double radius;
  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.onSurface;
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) => Container(
        height: widget.height,
        width: widget.width,
        decoration: BoxDecoration(
          color: base.withValues(alpha: 0.06 + 0.06 * _c.value),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
      ),
    );
  }
}

class SkeletonList extends StatelessWidget {
  const SkeletonList({super.key, this.count = 4});
  final int count;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          for (var i = 0; i < count; i++) ...[const Skeleton(height: 72, radius: 20), const SizedBox(height: 12)],
        ]),
      );
}

/// Renderiza AsyncValue com skeleton e mensagem de erro amigável.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({super.key, required this.value, required this.data, this.loading});
  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final Widget? loading;

  @override
  Widget build(BuildContext context) => value.when(
        data: data,
        loading: () => loading ?? const SkeletonList(),
        error: (e, _) => EmptyState(
          icon: Icons.error_outline,
          title: 'Não foi possível carregar',
          message: 'Tente novamente. Seus dados continuam salvos no aparelho.',
        ),
      );
}

/// Chip de informação (rótulo pequeno colorido).
class InfoPill extends StatelessWidget {
  const InfoPill({super.key, required this.label, this.icon, this.color});
  final String label;
  final IconData? icon;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: c.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[Icon(icon, size: 14, color: c), const SizedBox(width: 4)],
        Flexible(
          child: Text(label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: c, fontWeight: FontWeight.w700),
              overflow: TextOverflow.ellipsis),
        ),
      ]),
    );
  }
}

/// Aviso clínico padrão (o app não substitui o profissional).
class ClinicalNotice extends StatelessWidget {
  const ClinicalNotice({super.key, this.text});
  final String? text;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: t.colorScheme.secondaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.info_outline, size: 18, color: t.colorScheme.onSecondaryContainer),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text ??
                'O ORTHO LIFE organiza sua rotina e não substitui o acompanhamento do seu ortodontista. '
                    'Siga sempre as orientações profissionais.',
            style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSecondaryContainer),
          ),
        ),
      ]),
    );
  }
}

/// Feedback tátil configurável.
void haptic(WidgetRef ref, {bool strong = false}) {
  final enabled = ref.read(appSettingsProvider).value?.haptics ?? true;
  if (!enabled) return;
  strong ? HapticFeedback.mediumImpact() : HapticFeedback.selectionClick();
}

/// Ícone da chama do foguinho, cresce com os marcos.
class FlameBadge extends StatelessWidget {
  const FlameBadge({super.key, required this.days, required this.milestoneIndex, this.size = 44});
  final int days;
  final int milestoneIndex;
  final double size;
  @override
  Widget build(BuildContext context) {
    final scale = 0.8 + (milestoneIndex + 1) * 0.06;
    final color = Color.lerp(OrthoColors.gold, OrthoColors.flame, ((milestoneIndex + 1) / 8).clamp(0, 1))!;
    return Semantics(
      label: 'Sequência de higiene: $days dias',
      child: Stack(alignment: Alignment.center, children: [
        Icon(Icons.local_fire_department_rounded, size: size * scale, color: days > 0 ? color : Colors.grey.shade400),
        Positioned(
          bottom: size * 0.08,
          child: Text('$days',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: size * 0.26,
                shadows: const [Shadow(blurRadius: 3, color: Colors.black38)],
              )),
        ),
      ]),
    );
  }
}

Future<bool> confirmDialog(BuildContext context,
    {required String title, required String message, String confirm = 'Confirmar', bool destructive = false}) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
        FilledButton(
          style: destructive ? FilledButton.styleFrom(backgroundColor: Theme.of(c).colorScheme.error) : null,
          onPressed: () => Navigator.pop(c, true),
          child: Text(confirm),
        ),
      ],
    ),
  );
  return r ?? false;
}

void showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
