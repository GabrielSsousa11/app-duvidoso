import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../domain/mascot_catalog.dart';

/// Ortho: um dente simpático com bráquetes. Desenho vetorial original.
class OrthoMascot extends StatefulWidget {
  const OrthoMascot({
    super.key,
    this.size = 120,
    this.mood = MascotMood.happy,
    this.outfit = 'outfit_none',
    this.accessory = 'acc_none',
    this.scene,
    this.animate = true,
  });
  final double size;
  final MascotMood mood;
  final String outfit;
  final String accessory;
  final String? scene;
  final bool animate;

  @override
  State<OrthoMascot> createState() => _OrthoMascotState();
}

class _OrthoMascotState extends State<OrthoMascot> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 3));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.of(context).disableAnimations;
    if (widget.animate && !reduce) {
      if (!_c.isAnimating) _c.repeat();
    } else {
      _c.stop();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Mascote Ortho',
      child: SizedBox.square(
        dimension: widget.size,
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, _) => CustomPaint(
            painter: _MascotPainter(
              t: _c.value,
              mood: widget.mood,
              outfit: widget.outfit,
              accessory: widget.accessory,
              scene: widget.scene,
            ),
          ),
        ),
      ),
    );
  }
}

class _MascotPainter extends CustomPainter {
  _MascotPainter({required this.t, required this.mood, required this.outfit, required this.accessory, this.scene});
  final double t;
  final MascotMood mood;
  final String outfit;
  final String accessory;
  final String? scene;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    if (scene != null) _paintScene(canvas, size);
    final bob = math.sin(t * math.pi * 2) * h * 0.02;
    canvas.save();
    canvas.translate(0, bob);

    // Sombra
    canvas.drawOval(Rect.fromCenter(center: Offset(w * .5, h * .93 - bob), width: w * .5, height: h * .06),
        Paint()..color = Colors.black.withValues(alpha: 0.12));

    if (outfit == 'outfit_cape') {
      final cape = Path()
        ..moveTo(w * .28, h * .42)
        ..quadraticBezierTo(w * .12, h * .78, w * .2, h * .9)
        ..lineTo(w * .8, h * .9)
        ..quadraticBezierTo(w * .88, h * .78, w * .72, h * .42)
        ..close();
      canvas.drawPath(cape, Paint()..color = OrthoColors.purple);
    }

    // Corpo do dente (coroa + duas raízes)
    final body = Path()
      ..moveTo(w * .22, h * .3)
      ..cubicTo(w * .2, h * .1, w * .42, h * .08, w * .5, h * .16)
      ..cubicTo(w * .58, h * .08, w * .8, h * .1, w * .78, h * .3)
      ..cubicTo(w * .77, h * .5, w * .74, h * .6, w * .7, h * .82)
      ..cubicTo(w * .68, h * .9, w * .6, h * .9, w * .58, h * .8)
      ..lineTo(w * .55, h * .66)
      ..cubicTo(w * .53, h * .6, w * .47, h * .6, w * .45, h * .66)
      ..lineTo(w * .42, h * .8)
      ..cubicTo(w * .4, h * .9, w * .32, h * .9, w * .3, h * .82)
      ..cubicTo(w * .26, h * .6, w * .23, h * .5, w * .22, h * .3)
      ..close();
    canvas.drawPath(body, Paint()..color = Colors.white);
    canvas.drawPath(
        body,
        Paint()
          ..color = const Color(0xFFB9D9CC)
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .018);
    // Brilho
    canvas.drawOval(Rect.fromLTWH(w * .3, h * .17, w * .1, h * .06), Paint()..color = OrthoColors.emeraldSoft);

    if (outfit == 'outfit_coat') {
      final coat = Path()
        ..moveTo(w * .25, h * .5)
        ..lineTo(w * .75, h * .5)
        ..lineTo(w * .72, h * .68)
        ..lineTo(w * .28, h * .68)
        ..close();
      canvas.drawPath(coat, Paint()..color = const Color(0xFFEAF2FF));
      canvas.drawLine(Offset(w * .5, h * .5), Offset(w * .5, h * .68), Paint()..color = OrthoColors.blue..strokeWidth = w * .012);
    }
    if (outfit == 'outfit_scarf') {
      final scarf = RRect.fromRectAndRadius(Rect.fromLTWH(w * .24, h * .5, w * .52, h * .07), Radius.circular(w * .03));
      canvas.drawRRect(scarf, Paint()..color = OrthoColors.emerald);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(w * .6, h * .54, w * .07, h * .16), Radius.circular(w * .02)),
          Paint()..color = OrthoColors.emeraldDark);
    }

    // Olhos
    final eyeY = h * .32;
    final ink = Paint()..color = OrthoColors.ink;
    final blink = (t > .48 && t < .52) || mood == MascotMood.sleepy;
    for (final x in [w * .4, w * .6]) {
      if (blink || mood == MascotMood.calm) {
        canvas.drawArc(Rect.fromCenter(center: Offset(x, eyeY), width: w * .07, height: h * .04), math.pi, -math.pi, false,
            Paint()..color = OrthoColors.ink..style = PaintingStyle.stroke..strokeWidth = w * .015..strokeCap = StrokeCap.round);
      } else {
        canvas.drawOval(Rect.fromCenter(center: Offset(x, eyeY), width: w * .06, height: h * .075), ink);
        canvas.drawCircle(Offset(x + w * .012, eyeY - h * .015), w * .011, Paint()..color = Colors.white);
      }
    }
    // Bochechas
    for (final x in [w * .33, w * .67]) {
      canvas.drawOval(Rect.fromCenter(center: Offset(x, h * .4), width: w * .07, height: h * .035),
          Paint()..color = const Color(0xFFFFB4B4).withValues(alpha: .7));
    }
    // Boca
    final mouth = Paint()
      ..color = OrthoColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * .016
      ..strokeCap = StrokeCap.round;
    final mouthRect = Rect.fromCenter(center: Offset(w * .5, h * .41), width: w * .16, height: h * .09);
    if (mood == MascotMood.cheering || mood == MascotMood.proud) {
      final open = Path()
        ..addArc(mouthRect, 0, math.pi)
        ..close();
      canvas.drawPath(open, Paint()..color = OrthoColors.ink);
      canvas.drawArc(mouthRect.deflate(w * .025).shift(Offset(0, h * .015)), 0.3, math.pi - 0.6, false,
          Paint()..color = const Color(0xFFFF8A8A));
    } else {
      canvas.drawArc(mouthRect, 0.2, math.pi - 0.4, false, mouth);
    }
    // Bráquetes
    final wire = Paint()
      ..color = const Color(0xFF9AA9B3)
      ..strokeWidth = w * .01;
    canvas.drawLine(Offset(w * .3, h * .475), Offset(w * .7, h * .475), wire);
    for (final x in [w * .34, w * .44, w * .56, w * .66]) {
      canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(x, h * .475), width: w * .045, height: h * .035), Radius.circular(w * .008)),
          Paint()..color = const Color(0xFFC7D2D9));
    }

    // Braços
    final arm = Paint()
      ..color = const Color(0xFFB9D9CC)
      ..strokeWidth = w * .03
      ..strokeCap = StrokeCap.round;
    final raise = mood == MascotMood.cheering ? -h * .18 : 0.0;
    final wave = mood == MascotMood.cheering ? math.sin(t * math.pi * 4) * w * .02 : 0.0;
    canvas.drawLine(Offset(w * .23, h * .45), Offset(w * .13 + wave, h * .55 + raise), arm);
    canvas.drawLine(Offset(w * .77, h * .45), Offset(w * .87 - wave, h * .55 + raise), arm);

    _paintAccessory(canvas, size);
    canvas.restore();
  }

  void _paintAccessory(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    switch (accessory) {
      case 'acc_cap':
        canvas.drawArc(Rect.fromLTWH(w * .27, h * .05, w * .46, h * .22), math.pi, math.pi, true, Paint()..color = OrthoColors.blue);
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(w * .5, h * .14, w * .28, h * .035), Radius.circular(w * .02)),
            Paint()..color = const Color(0xFF3B82F6));
      case 'acc_glasses':
        final p = Paint()
          ..color = OrthoColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .014;
        canvas.drawCircle(Offset(w * .4, h * .32), w * .065, p);
        canvas.drawCircle(Offset(w * .6, h * .32), w * .065, p);
        canvas.drawLine(Offset(w * .465, h * .32), Offset(w * .535, h * .32), p);
      case 'acc_crown':
        final crown = Path()
          ..moveTo(w * .34, h * .14)
          ..lineTo(w * .36, h * .02)
          ..lineTo(w * .43, h * .09)
          ..lineTo(w * .5, h * 0)
          ..lineTo(w * .57, h * .09)
          ..lineTo(w * .64, h * .02)
          ..lineTo(w * .66, h * .14)
          ..close();
        canvas.drawPath(crown, Paint()..color = OrthoColors.gold);
      case 'acc_flame':
        final f = Path()
          ..moveTo(w * .5, h * .0)
          ..quadraticBezierTo(w * .62, h * .08, w * .56, h * .15)
          ..quadraticBezierTo(w * .5, h * .19, w * .44, h * .15)
          ..quadraticBezierTo(w * .4, h * .08, w * .5, h * .0);
        canvas.drawPath(f, Paint()..color = OrthoColors.flame);
      case 'acc_star':
        _star(canvas, Offset(w * .78, h * .1), w * .07, OrthoColors.gold);
      case 'acc_diamond':
        final d = Path()
          ..moveTo(w * .5, h * .0)
          ..lineTo(w * .57, h * .07)
          ..lineTo(w * .5, h * .15)
          ..lineTo(w * .43, h * .07)
          ..close();
        canvas.drawPath(d, Paint()..color = const Color(0xFF7DD3FC));
    }
  }

  void _star(Canvas c, Offset center, double r, Color color) {
    final p = Path();
    for (var i = 0; i < 10; i++) {
      final rr = i.isEven ? r : r * .45;
      final a = -math.pi / 2 + i * math.pi / 5;
      final o = center + Offset(math.cos(a) * rr, math.sin(a) * rr);
      i == 0 ? p.moveTo(o.dx, o.dy) : p.lineTo(o.dx, o.dy);
    }
    c.drawPath(p..close(), Paint()..color = color);
  }

  void _paintScene(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rr = RRect.fromRectAndRadius(rect, Radius.circular(size.width * .18));
    final colors = switch (scene) {
      'scene_sky' => [const Color(0xFFFFD6A5), const Color(0xFFFFADAD)],
      'scene_night' => [const Color(0xFF1E293B), const Color(0xFF4C1D95)],
      'scene_space' => [const Color(0xFF0B1026), const Color(0xFF312E81)],
      _ => [OrthoColors.emeraldSoft, const Color(0xFFBFE8D6)],
    };
    canvas.drawRRect(rr, Paint()..shader = LinearGradient(colors: colors, begin: Alignment.topCenter, end: Alignment.bottomCenter).createShader(rect));
    if (scene == 'scene_night' || scene == 'scene_space') {
      final rnd = math.Random(7);
      for (var i = 0; i < 18; i++) {
        canvas.drawCircle(Offset(rnd.nextDouble() * size.width, rnd.nextDouble() * size.height * .6), rnd.nextDouble() * 1.6 + .4,
            Paint()..color = Colors.white.withValues(alpha: .4 + .4 * math.sin((t + i / 18) * math.pi * 2).abs()));
      }
    }
  }

  @override
  bool shouldRepaint(_MascotPainter o) =>
      o.t != t || o.mood != mood || o.outfit != outfit || o.accessory != accessory || o.scene != scene;
}
