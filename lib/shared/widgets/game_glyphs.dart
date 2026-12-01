import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

/// The app's own vector emblems, painted with [CustomPainter] so they look
/// the same crisp way on every Android version (no Unicode emoji, whose
/// look depends on the device's emoji font).
enum Glyph {
  /// Two-tone flame: the daily streak.
  flame,

  /// Cup with handles on a stand: records, progress, wins.
  trophy,

  /// Rings with an arrow in the bull's-eye: a lesson's goal.
  target,

  /// A star burst ringed with cube stickers: celebrations.
  burst,

  /// A glowing light bulb: a cube secret (fun fact).
  bulb,

  /// One big four-point twinkle with two small ones: something revealed.
  sparkle,

  /// A face-down card with a question mark: the next, still hidden secret.
  mystery,
}

/// One [Glyph] in a [size] x [size] box, drawn in [color].
class GameGlyph extends StatelessWidget {
  const GameGlyph(
    this.glyph, {
    super.key,
    this.size = 24,
    this.color = AppColors.gold,
    this.semanticLabel,
  });

  final Glyph glyph;
  final double size;
  final Color color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final paint = SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: GlyphPainter(glyph, color)),
    );
    if (semanticLabel == null) return ExcludeSemantics(child: paint);
    return Semantics(label: semanticLabel, image: true, child: paint);
  }
}

/// Paints a [Glyph] on a 24 x 24 grid scaled to the canvas.
class GlyphPainter extends CustomPainter {
  const GlyphPainter(this.glyph, this.color);

  final Glyph glyph;
  final Color color;

  /// Bright cube-sticker colors for the burst.
  static const List<Color> _stickers = [
    Color(0xFFFFD500),
    Color(0xFF009B48),
    Color(0xFFB71234),
    Color(0xFF0046AD),
    Color(0xFFFF5800),
    Color(0xFFFFFFFF),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height) / 24;
    canvas
      ..save()
      ..translate((size.width - 24 * s) / 2, (size.height - 24 * s) / 2)
      ..scale(s);
    switch (glyph) {
      case Glyph.flame:
        _flame(canvas);
      case Glyph.trophy:
        _trophy(canvas);
      case Glyph.target:
        _target(canvas);
      case Glyph.burst:
        _burst(canvas);
      case Glyph.bulb:
        _bulb(canvas);
      case Glyph.sparkle:
        _sparkle(canvas);
      case Glyph.mystery:
        _mystery(canvas);
    }
    canvas.restore();
  }

  Color get _light => Color.lerp(color, Colors.white, 0.6)!;

  void _flame(Canvas canvas) {
    final outer = Path()
      ..moveTo(12, 1.5)
      ..cubicTo(13.2, 6, 18.5, 8.5, 18.5, 14.2)
      ..cubicTo(18.5, 18.6, 15.6, 22.5, 12, 22.5)
      ..cubicTo(8.4, 22.5, 5.5, 18.6, 5.5, 14.6)
      ..cubicTo(5.5, 11.4, 7.2, 9.3, 8.8, 7.8)
      ..cubicTo(8.9, 10.4, 9.9, 12, 11.1, 12.6)
      ..cubicTo(10.3, 9.1, 10.9, 4.8, 12, 1.5)
      ..close();
    canvas.drawPath(
      outer,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [color, Color.lerp(color, AppColors.gold, 0.55)!],
        ).createShader(const Rect.fromLTWH(5, 1, 14, 22)),
    );
    final inner = Path()
      ..moveTo(12, 12.6)
      ..cubicTo(13.3, 14.3, 15.3, 15.5, 15.3, 18)
      ..cubicTo(15.3, 20, 13.8, 21.4, 12, 21.4)
      ..cubicTo(10.2, 21.4, 8.7, 20, 8.7, 18.1)
      ..cubicTo(8.7, 16.5, 9.8, 15.3, 10.7, 14.5)
      ..cubicTo(10.9, 15.6, 11.5, 16.3, 12.1, 16.5)
      ..cubicTo(11.7, 15.2, 11.6, 13.8, 12, 12.6)
      ..close();
    canvas.drawPath(inner, Paint()..color = _light);
  }

  void _trophy(Canvas canvas) {
    final fill = Paint()..color = color;
    final handles = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawPath(
        Path()
          ..moveTo(6.4, 5)
          ..lineTo(3.4, 5)
          ..lineTo(3.4, 7)
          ..cubicTo(3.4, 9.4, 5, 10.8, 7, 11),
        handles,
      )
      ..drawPath(
        Path()
          ..moveTo(17.6, 5)
          ..lineTo(20.6, 5)
          ..lineTo(20.6, 7)
          ..cubicTo(20.6, 9.4, 19, 10.8, 17, 11),
        handles,
      )
      ..drawPath(
        Path()
          ..moveTo(5.8, 2.5)
          ..lineTo(18.2, 2.5)
          ..lineTo(18.2, 8)
          ..cubicTo(18.2, 12, 15.6, 14.4, 12, 14.4)
          ..cubicTo(8.4, 14.4, 5.8, 12, 5.8, 8)
          ..close(),
        fill,
      )
      ..drawRect(const Rect.fromLTRB(10.8, 14, 13.2, 17.6), fill)
      ..drawRRect(
        RRect.fromLTRBR(7, 17.4, 17, 21.5, const Radius.circular(1.4)),
        fill,
      )
      // A shine stripe and a small star on the cup.
      ..drawRRect(
        RRect.fromLTRBR(8, 4, 9.4, 9.5, const Radius.circular(0.7)),
        Paint()..color = _light.withValues(alpha: 0.8),
      )
      ..drawPath(
        _star(const Offset(13.2, 7.6), 2.6, 1.1),
        Paint()..color = _light,
      );
  }

  void _target(Canvas canvas) {
    final ring = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    const c = Offset(11, 13);
    canvas
      ..drawCircle(c, 9, ring)
      ..drawCircle(c, 5.3, ring)
      ..drawCircle(c, 2, Paint()..color = color);
    // The arrow, landed in the bull's-eye.
    final shaft = Paint()
      ..color = _light
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(c, const Offset(20, 4), shaft);
    final fletch = Paint()..color = _light;
    canvas.drawPath(
      Path()
        ..moveTo(18.2, 2.2)
        ..lineTo(22.6, 1.4)
        ..lineTo(21.8, 5.8)
        ..lineTo(19.6, 5.4)
        ..lineTo(18.6, 4.4)
        ..close(),
      fletch,
    );
  }

  void _burst(Canvas canvas) {
    const c = Offset(12, 12);
    canvas.drawPath(_star(c, 6.4, 2.6, points: 5), Paint()..color = color);
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4 + math.pi / 8;
      final r = i.isEven ? 9.6 : 8.4;
      final p = c + Offset(math.cos(a), math.sin(a)) * r;
      canvas
        ..save()
        ..translate(p.dx, p.dy)
        ..rotate(a + 0.6)
        ..drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: 2.8, height: 2.8),
            const Radius.circular(0.6),
          ),
          Paint()..color = _stickers[i % _stickers.length],
        )
        ..restore();
    }
  }

  void _bulb(Canvas canvas) {
    // Rays around the glass.
    final ray = Paint()
      ..color = _light
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    const c = Offset(12, 9.5);
    for (final a in const [-150.0, -115.0, -90.0, -65.0, -30.0]) {
      final r = a * math.pi / 180;
      final d = Offset(math.cos(r), math.sin(r));
      canvas.drawLine(c + d * 8.2, c + d * 10.2, ray);
    }
    // The glass: a circle narrowing into the neck.
    final glass = Path()
      ..moveTo(9, 16.2)
      ..cubicTo(9, 14.2, 6.2, 12.8, 6.2, 9.6)
      ..cubicTo(6.2, 6.4, 8.8, 3.8, 12, 3.8)
      ..cubicTo(15.2, 3.8, 17.8, 6.4, 17.8, 9.6)
      ..cubicTo(17.8, 12.8, 15, 14.2, 15, 16.2)
      ..close();
    canvas
      ..drawPath(
        glass,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.3, -0.4),
            colors: [_light, color],
          ).createShader(const Rect.fromLTWH(6, 3.8, 12, 12.4)),
      )
      // Filament.
      ..drawPath(
        Path()
          ..moveTo(10.2, 13.6)
          ..lineTo(10.9, 10.4)
          ..lineTo(12, 12)
          ..lineTo(13.1, 10.4)
          ..lineTo(13.8, 13.6),
        Paint()
          ..color = Colors.white.withValues(alpha: 0.85)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.9
          ..strokeJoin = StrokeJoin.round,
      )
      // Shine.
      ..drawCircle(
        const Offset(9.6, 7.4),
        1.2,
        Paint()..color = Colors.white.withValues(alpha: 0.7),
      );
    // Screw base: two threads and a tip.
    final base = Paint()..color = Color.lerp(color, Colors.white, 0.25)!;
    canvas
      ..drawRRect(
        RRect.fromLTRBR(9, 16.8, 15, 18.4, const Radius.circular(0.8)),
        base,
      )
      ..drawRRect(
        RRect.fromLTRBR(9.4, 18.9, 14.6, 20.4, const Radius.circular(0.8)),
        base,
      )
      ..drawRRect(
        RRect.fromLTRBR(10.6, 20.8, 13.4, 22.2, const Radius.circular(1)),
        base,
      );
  }

  void _sparkle(Canvas canvas) {
    Path twinkle(Offset c, double r) {
      final w = r * 0.28;
      return Path()
        ..moveTo(c.dx, c.dy - r)
        ..quadraticBezierTo(c.dx + w * 0.4, c.dy - w * 0.4, c.dx + r, c.dy)
        ..quadraticBezierTo(c.dx + w * 0.4, c.dy + w * 0.4, c.dx, c.dy + r)
        ..quadraticBezierTo(c.dx - w * 0.4, c.dy + w * 0.4, c.dx - r, c.dy)
        ..quadraticBezierTo(c.dx - w * 0.4, c.dy - w * 0.4, c.dx, c.dy - r)
        ..close();
    }

    canvas
      ..drawPath(
        twinkle(const Offset(10.5, 13), 9),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_light, color],
          ).createShader(const Rect.fromLTWH(1.5, 4, 18, 18)),
      )
      ..drawPath(twinkle(const Offset(19, 5), 3.6), Paint()..color = _light)
      ..drawPath(
        twinkle(const Offset(20, 17.5), 2.4),
        Paint()..color = _stickers[1],
      );
  }

  void _mystery(Canvas canvas) {
    final card = RRect.fromLTRBR(4, 2, 20, 22, const Radius.circular(3.2));
    canvas
      ..drawRRect(card, Paint()..color = color.withValues(alpha: 0.22))
      ..drawRRect(
        card,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6,
      );
    // The question mark: a hook, a short stem and a dot.
    final mark = Paint()
      ..color = _light
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(
        Path()
          ..moveTo(8.9, 9.2)
          ..cubicTo(8.9, 6.9, 10.3, 5.8, 12, 5.8)
          ..cubicTo(13.8, 5.8, 15.1, 7, 15.1, 8.7)
          ..cubicTo(15.1, 10.6, 12, 11.2, 12, 13.8),
        mark,
      )
      ..drawCircle(const Offset(12, 17.6), 1.5, Paint()..color = _light);
  }

  static Path _star(Offset c, double outer, double inner, {int points = 5}) {
    final path = Path();
    for (var i = 0; i < points * 2; i++) {
      final r = i.isEven ? outer : inner;
      final a = -math.pi / 2 + i * math.pi / points;
      final p = c + Offset(math.cos(a), math.sin(a)) * r;
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    return path..close();
  }

  @override
  bool shouldRepaint(GlyphPainter old) =>
      old.glyph != glyph || old.color != color;
}
