import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/feedback/feedback_service.dart';
import '../../core/theme/sticker_palette.dart';

/// How long one [StickerBurst] flies.
const Duration kStickerBurstDuration = Duration(milliseconds: 1700);

/// Cube-sticker confetti: on first build, a burst of little 3D-looking
/// sticker squares (in the user's [StickerPalette] colors) shoots up out of
/// the middle of [child], tumbles and falls away, with a strong haptic
/// kick. Pure [CustomPainter], no packages; it never takes touches.
class StickerBurst extends StatefulWidget {
  const StickerBurst({
    super.key,
    required this.child,
    this.pieces = 42,
    this.haptic = true,
    this.spread = 1,
  });

  final Widget child;

  /// Number of stickers in the burst.
  final int pieces;

  /// Whether the burst kicks the device ([FeedbackService.celebrate]).
  final bool haptic;

  /// Scales how far the stickers fly (1 = about the child's size).
  final double spread;

  @override
  State<StickerBurst> createState() => _StickerBurstState();
}

class _StickerBurstState extends State<StickerBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: kStickerBurstDuration,
  )..forward();

  /// Same seed every time: the burst looks the same in screenshots.
  late final List<StickerPiece> _pieces = StickerPiece.spray(widget.pieces);

  @override
  void initState() {
    super.initState();
    if (widget.haptic) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        try {
          ProviderScope.containerOf(
            context,
            listen: false,
          ).read(feedbackProvider).celebrate();
        } catch (_) {
          // No provider scope (isolated widget tests): no haptics.
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = StickerPalette.of(context).values.toList();
    return Stack(
      clipBehavior: Clip.none,
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: CustomPaint(
                key: const ValueKey('sticker-burst'),
                painter: StickerBurstPainter(
                  progress: _controller,
                  pieces: _pieces,
                  colors: colors,
                  spread: widget.spread,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// One flying sticker of a [StickerBurst]: launch direction, speed, spin and color slot.
class StickerPiece {
  const StickerPiece(this.angle, this.speed, this.spin, this.size, this.color);

  final double angle;
  final double speed;
  final double spin;
  final double size;
  final int color;

  static List<StickerPiece> spray(int count) {
    final random = math.Random(7);
    return [
      for (var i = 0; i < count; i++)
        StickerPiece(
          // Mostly upward, fanned out to both sides.
          -math.pi / 2 + (random.nextDouble() - 0.5) * math.pi * 1.5,
          0.55 + random.nextDouble() * 0.7,
          (random.nextDouble() - 0.5) * 14,
          7 + random.nextDouble() * 6,
          i,
        ),
    ];
  }
}

/// Paints the stickers of a [StickerBurst] at [progress] (0 to 1).
class StickerBurstPainter extends CustomPainter {
  StickerBurstPainter({
    required this.progress,
    required this.pieces,
    required this.colors,
    this.spread = 1,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final List<StickerPiece> pieces;
  final List<Color> colors;
  final double spread;

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value;
    if (t <= 0 || t >= 1 || colors.isEmpty) return;
    final origin = size.center(Offset.zero);
    final reach = math.max(size.width, size.height) * 0.75 * spread;
    final fade = t < 0.7 ? 1.0 : 1 - (t - 0.7) / 0.3;
    for (final piece in pieces) {
      // Ballistic flight: fast out, then gravity pulls it down.
      final out = Curves.easeOutCubic.transform(t) * piece.speed * reach;
      final drop = t * t * reach * 0.9;
      final position =
          origin +
          Offset(math.cos(piece.angle), math.sin(piece.angle)) * out +
          Offset(0, drop);
      final side = piece.size * (1 - 0.35 * t);
      final color = colors[piece.color % colors.length];
      // A 3D tumble: the square flattens as it turns over.
      final flip = math.cos(t * piece.spin);
      canvas
        ..save()
        ..translate(position.dx, position.dy)
        ..rotate(t * piece.spin * 0.6)
        ..scale(1, 0.25 + 0.75 * flip.abs());
      final rect = Rect.fromCenter(
        center: Offset.zero,
        width: side,
        height: side,
      );
      final rrect = RRect.fromRectAndRadius(rect, Radius.circular(side * 0.2));
      canvas
        // Black cube plastic around the sticker.
        ..drawRRect(
          rrect.inflate(side * 0.12),
          Paint()..color = const Color(0xFF111318).withValues(alpha: fade),
        )
        ..drawRRect(
          rrect,
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(
                  color,
                  Colors.white,
                  flip > 0 ? 0.35 : 0.1,
                )!.withValues(alpha: fade),
                Color.lerp(color, Colors.black, 0.25)!.withValues(alpha: fade),
              ],
            ).createShader(rect),
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(StickerBurstPainter old) =>
      old.colors != colors || old.spread != spread;
}
