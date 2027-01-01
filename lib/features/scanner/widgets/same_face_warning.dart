import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../camera/face_quad.dart';
import '../camera/frame_sampler.dart';

/// "This face is already scanned": a solid amber pill floating over the
/// live picture, on the top edge of the scan grid (placed by `ScanLayout`,
/// which never moves anything for it). It pops in, and goes without a
/// fade: the moment another face is in view it is not true anymore.
class SameFaceWarning extends StatelessWidget {
  const SameFaceWarning({super.key});

  static const Color color = AppColors.accentWarm;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pill = Container(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 16, 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        // A dark edge and shadow set it off from orange and white stickers.
        border: Border.all(color: AppColors.onAccent, width: 2),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.warning_rounded,
            size: 24,
            color: AppColors.onAccent,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              l10n.scanSameFace,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.onAccent,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
    return IgnorePointer(
      child: Semantics(
        liveRegion: true,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.8, end: 1),
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 180),
          curve: Curves.easeOutBack,
          builder: (_, scale, child) =>
              Transform.scale(scale: scale, child: child),
          child: pill,
        ),
      ),
    );
  }
}

/// The amber frame around a face that is already scanned, softly pulsing
/// (steady with animations off) and following the face. Only the frame is
/// drawn, so the picture inside stays clear. Touches pass through.
class SameFaceFrame extends StatefulWidget {
  const SameFaceFrame({super.key, required this.face, required this.preview});

  /// Where the face is, in the upright [preview] picture.
  final FaceQuad face;
  final Size preview;

  @override
  State<SameFaceFrame> createState() => _SameFaceFrameState();
}

class _SameFaceFrameState extends State<SameFaceFrame>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
    value: 1,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse.value = 1;
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: TweenAnimationBuilder<FaceQuad>(
      tween: FaceQuadTween(widget.face),
      duration: const Duration(milliseconds: 110),
      builder: (_, face, _) => CustomPaint(
        size: Size.infinite,
        painter: _FramePainter(
          face: face,
          preview: widget.preview,
          pulse: _pulse,
        ),
      ),
    ),
  );
}

class _FramePainter extends CustomPainter {
  _FramePainter({
    required this.face,
    required this.preview,
    required this.pulse,
  }) : super(repaint: pulse);

  final FaceQuad face;
  final Size preview;
  final Animation<double> pulse;

  @override
  void paint(Canvas canvas, Size size) {
    final shown = coverRect(size, preview);
    final frame = Path()
      ..addPolygon([
        for (final p in face.corners)
          shown.topLeft + Offset(p.dx * shown.width, p.dy * shown.height),
      ], true);
    final t = Curves.easeInOut.transform(pulse.value);
    final width = 4 + 2 * t;
    final alpha = 0.55 + 0.45 * t;
    for (final (extra, color) in [
      (3.0, Colors.black.withValues(alpha: 0.5 * alpha)),
      (0.0, SameFaceWarning.color.withValues(alpha: alpha)),
    ]) {
      canvas.drawPath(
        frame,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = width + extra
          ..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_FramePainter old) =>
      old.face != face || old.preview != preview;
}
