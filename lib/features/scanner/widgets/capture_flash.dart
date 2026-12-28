import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../camera/face_quad.dart';
import '../camera/frame_sampler.dart';

/// "Got it": a green frame and a check mark on the face just captured,
/// gone after a moment. Drawn over the live picture, which stays in view;
/// touches pass through.
class CaptureFlash extends StatefulWidget {
  const CaptureFlash({
    super.key,
    required this.face,
    required this.preview,
    this.onDone,
  });

  /// Where the face was captured, in the upright [preview] picture.
  final FaceQuad face;
  final Size preview;
  final VoidCallback? onDone;

  static const Duration duration = Duration(milliseconds: 700);

  @override
  State<CaptureFlash> createState() => _CaptureFlashState();
}

class _CaptureFlashState extends State<CaptureFlash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _time = AnimationController(
    vsync: this,
    duration: CaptureFlash.duration,
    // Feedback, not decoration: it lasts as long with animations off.
    animationBehavior: AnimationBehavior.preserve,
  );

  @override
  void initState() {
    super.initState();
    _time.forward().whenComplete(() {
      if (mounted) widget.onDone?.call();
    });
  }

  @override
  void dispose() {
    _time.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(
      size: Size.infinite,
      painter: _FlashPainter(
        face: widget.face,
        preview: widget.preview,
        time: _time,
        still: MediaQuery.disableAnimationsOf(context),
      ),
    ),
  );
}

class _FlashPainter extends CustomPainter {
  _FlashPainter({
    required this.face,
    required this.preview,
    required this.time,
    required this.still,
  }) : super(repaint: time);

  final FaceQuad face;
  final Size preview;
  final Animation<double> time;
  final bool still;

  @override
  void paint(Canvas canvas, Size size) {
    final t = time.value;
    final shown = coverRect(size, preview);
    Offset at(double u, double v) {
      final p = face.at(u, v);
      return shown.topLeft + Offset(p.dx * shown.width, p.dy * shown.height);
    }

    // On at once, held, then faded out.
    final alpha = still ? 1.0 : ((1 - t) / 0.35).clamp(0.0, 1.0);
    final pop = still
        ? 1.0
        : 0.6 + 0.4 * Curves.easeOutBack.transform((t / 0.3).clamp(0.0, 1.0));
    final green = AppColors.accentSecondary.withValues(alpha: alpha);
    final dark = Colors.black.withValues(alpha: 0.55 * alpha);
    final frame = Path()
      ..addPolygon([at(0, 0), at(1, 0), at(1, 1), at(0, 1)], true);
    canvas.drawPath(
      frame,
      Paint()..color = AppColors.accentSecondary.withValues(alpha: 0.2 * alpha),
    );
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    for (final (width, color) in [(12.0, dark), (8.0, green)]) {
      canvas.drawPath(
        frame,
        stroke
          ..strokeWidth = width
          ..color = color,
      );
    }
    final side = math.min(
      (at(1, 0) - at(0, 0)).distance,
      (at(0, 1) - at(0, 0)).distance,
    );
    final center = at(0.5, 0.5);
    final r = side * 0.2 * pop;
    canvas
      ..drawCircle(center, r + 3, Paint()..color = dark)
      ..drawCircle(center, r, Paint()..color = green)
      ..drawPath(
        Path()
          ..moveTo(center.dx - 0.45 * r, center.dy + 0.03 * r)
          ..lineTo(center.dx - 0.12 * r, center.dy + 0.36 * r)
          ..lineTo(center.dx + 0.48 * r, center.dy - 0.32 * r),
        stroke
          ..strokeWidth = r * 0.22
          ..color = AppColors.onAccent.withValues(alpha: alpha),
      );
  }

  @override
  bool shouldRepaint(_FlashPainter old) =>
      old.face != face || old.preview != preview || old.still != still;
}
