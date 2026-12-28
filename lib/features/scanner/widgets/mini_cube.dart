import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:vector_math/vector_math_64.dart'
    show Matrix3, Quaternion, Vector3;

import '../../../core/cube/cube_state.dart';
import '../../../core/theme/app_colors.dart';
import '../model/scan_turns.dart';

/// Compact 3D scan guide: the faces scanned so far in their colors, the
/// face to scan now framed in white (in the live colors the camera sees
/// before the shutter is tapped, else tinted blue), and faces still to
/// come hidden (bare plastic), so only what matters shows. When [face]
/// changes it turns slowly, a quarter turn at a time under a bold arrow,
/// the way the physical cube has to be turned, and comes to rest at an
/// angle that shows both the face just scanned and the one to scan now.
/// Tapping a visible face calls [onFaceTap].
class MiniCube extends StatefulWidget {
  const MiniCube({
    super.key,
    required this.size,
    required this.stickers,
    required this.face,
    this.turnFrom,
    this.loop = false,
    this.onFaceTap,
    this.semanticLabel,
  });

  final int size;

  /// Facelet-order colors (URFDLB, `6 * size * size`); null = not scanned.
  final List<StickerColor?> stickers;

  /// Face to show in front.
  final int face;

  /// Face the user is turning from; the guide animates that turn. Without
  /// it, the cube simply shows [face].
  final int? turnFrom;

  /// Makes the turn over and over. Once this goes false (the next face is
  /// in view) the cube settles at the end of the turn and stays there until
  /// the next one.
  final bool loop;

  final ValueChanged<int>? onFaceTap;
  final String? semanticLabel;

  /// Time for one quarter turn: slow, so the way to turn is easy to follow.
  static const Duration quarterTurn = Duration(milliseconds: 1300);

  /// The old view is held this long before the turn starts.
  static const Duration holdBeforeTurn = Duration(milliseconds: 450);

  /// Rest between two rounds of a [loop].
  static const Duration restAfterTurn = Duration(milliseconds: 1300);

  /// How far into the last quarter turn the guide comes to rest: short of
  /// facing the new face, so the face just scanned stays in view beside it.
  static const double restFraction = 0.68;

  /// Where the guide comes to rest showing [face] after turning from
  /// [from] (straight on when there is no turn).
  static Quaternion restingOrientation(int? from, int face) {
    final path = from == null
        ? const <({ScanTurn turn, int face})>[]
        : scanTurns(from, face);
    if (path.isEmpty) return scanFaceOrientation(face);
    final before = path.length == 1 ? from! : path[path.length - 2].face;
    return _MiniCubeState._slerp(
      scanFaceOrientation(before),
      scanFaceOrientation(path.last.face),
      restFraction,
    );
  }

  @override
  State<MiniCube> createState() => _MiniCubeState();
}

class _MiniCubeState extends State<MiniCube>
    with SingleTickerProviderStateMixin {
  late final AnimationController _turn = AnimationController(vsync: this);

  /// Orientations visited (first = start) and the turn into each one.
  List<Quaternion> _keys = [];
  List<ScanTurn> _turns = [];

  /// The cube came to rest for this turn (see [MiniCube.loop]).
  bool _settled = false;
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still = MediaQuery.disableAnimationsOf(context);
    if (_keys.isEmpty || still != _still) {
      _still = still;
      _plan();
    }
  }

  @override
  void didUpdateWidget(MiniCube oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.face != widget.face ||
        oldWidget.turnFrom != widget.turnFrom) {
      _plan();
    } else if (oldWidget.loop && !widget.loop) {
      _settle();
    }
  }

  void _plan() {
    final from = widget.turnFrom;
    final path = from == null
        ? const <({ScanTurn turn, int face})>[]
        : scanTurns(from, widget.face);
    _keys = [
      scanFaceOrientation(path.isEmpty ? widget.face : from!),
      for (final step in path) scanFaceOrientation(step.face),
    ];
    _turns = [for (final step in path) step.turn];
    _turn.stop();
    if (_turns.isEmpty) {
      _turn.value = 0;
      return;
    }
    // Hold the old view a moment so the turn is easy to follow.
    _turn.duration =
        MiniCube.holdBeforeTurn +
        MiniCube.quarterTurn * _turns.length +
        MiniCube.restAfterTurn;
    _settled = !widget.loop;
    if (_still) {
      // Animations off: the end of the turn, with its arrow.
      _turn.value = _end;
    } else if (widget.loop) {
      _turn
        ..value = 0
        ..repeat();
    } else {
      _turn.value = 0;
      _turn.animateTo(_end);
    }
  }

  /// Where in the animation the last quarter turn is done.
  double get _end =>
      1 -
      MiniCube.restAfterTurn.inMilliseconds / _turn.duration!.inMilliseconds;

  void _settle() {
    if (_settled || _turns.isEmpty) return;
    _settled = true;
    if (_still || _turn.value >= _end) {
      _turn.stop();
    } else {
      _turn.animateTo(_end, duration: const Duration(milliseconds: 250));
    }
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  ({Quaternion orientation, ScanTurn? turn, double arrow}) _at(double t) {
    if (_turns.isEmpty) {
      return (orientation: _keys.first, turn: null, arrow: 0);
    }
    final played =
        t * _turn.duration!.inMilliseconds -
        MiniCube.holdBeforeTurn.inMilliseconds;
    final progress = (played / MiniCube.quarterTurn.inMilliseconds).clamp(
      0.0,
      _turns.length.toDouble(),
    );
    final index = math.min(progress.floor(), _turns.length - 1);
    var local = Curves.easeInOutCubic.transform(progress - index);
    // The last quarter turn stops short: both faces stay in view.
    if (index == _turns.length - 1) local *= MiniCube.restFraction;
    return (
      orientation: _slerp(_keys[index], _keys[index + 1], local),
      turn: _turns[index],
      arrow: 1,
    );
  }

  static Quaternion _slerp(Quaternion a, Quaternion b, double t) {
    var dot = a.x * b.x + a.y * b.y + a.z * b.z + a.w * b.w;
    var target = b;
    if (dot < 0) {
      dot = -dot;
      // Same rotation, other hemisphere.
      target = Quaternion(-b.x, -b.y, -b.z, -b.w);
    }
    final theta = math.acos(dot.clamp(-1.0, 1.0));
    if (theta < 1e-4) return a;
    final s = math.sin(theta);
    final wa = math.sin((1 - t) * theta) / s;
    final wb = math.sin(t * theta) / s;
    return Quaternion(
      a.x * wa + target.x * wb,
      a.y * wa + target.y * wb,
      a.z * wa + target.z * wb,
      a.w * wa + target.w * wb,
    )..normalize();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.semanticLabel,
      child: AnimatedBuilder(
        animation: _turn,
        builder: (context, _) {
          final state = _at(_turn.value);
          final scene = MiniCubeScene(
            size: widget.size,
            stickers: widget.stickers,
            orientation: state.orientation,
            highlight: widget.face,
            previous: widget.turnFrom,
          );
          return LayoutBuilder(
            builder: (context, constraints) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: widget.onFaceTap == null
                  ? null
                  : (details) {
                      final face = scene.faceAt(
                        details.localPosition,
                        constraints.biggest,
                      );
                      if (face != null) widget.onFaceTap!(face);
                    },
              child: CustomPaint(
                size: Size.infinite,
                painter: _MiniCubePainter(scene, state.turn),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// One visible face of the mini-cube, projected to the widget.
class MiniCubeFace {
  const MiniCubeFace(this.face, this.outline, this.stickers, this.depth);

  final int face;
  final List<Offset> outline;
  final List<({List<Offset> quad, StickerColor? color})> stickers;
  final double depth;
}

/// Projection of the mini-cube for one orientation (shared by painting and
/// hit testing).
class MiniCubeScene {
  MiniCubeScene({
    required this.size,
    required this.stickers,
    required this.orientation,
    required this.highlight,
    this.previous,
  });

  final int size;
  final List<StickerColor?> stickers;
  final Quaternion orientation;
  final int highlight;

  /// The face scanned just before [highlight], kept in view.
  final int? previous;

  /// Whether [face] is shown with stickers: scanned faces, the one to scan
  /// now and the one just scanned. Faces still to come stay bare.
  bool shows(int face) {
    if (face == highlight || face == previous) return true;
    final n2 = size * size;
    for (var i = face * n2; i < (face + 1) * n2; i++) {
      if (stickers[i] != null) return true;
    }
    return false;
  }

  /// A fixed three-quarter view: a little from the right and from above,
  /// so the front face reads clearly and two neighbours show.
  static final Matrix3 _tilt =
      Matrix3.rotationX(0.42) * Matrix3.rotationY(-0.5) as Matrix3;

  /// Cube half-size in widget units, relative to the shorter side.
  static double scale(Size s) => math.min(s.width, s.height) * 0.26;

  List<MiniCubeFace> project(Size widget) {
    final view = _tilt * orientation.asRotationMatrix() as Matrix3;
    final center = Offset(widget.width / 2, widget.height / 2);
    final k = scale(widget);
    Offset toScreen(Vector3 p) {
      final v = view.transformed(p);
      return center + Offset(v.x, -v.y) * k;
    }

    Vector3 vec(({int x, int y, int z}) v) =>
        Vector3(v.x.toDouble(), v.y.toDouble(), v.z.toDouble());

    final n = size;
    final faces = <MiniCubeFace>[];
    for (var face = 0; face < 6; face++) {
      final frame = kScanFaceFrames[face]!;
      final normal = vec(frame.normal);
      final depth = view.transformed(normal).z;
      if (depth <= 0.02) continue;
      final up = vec(frame.up);
      final right = vec(frame.right);
      Vector3 point(double u, double v) =>
          normal + right * (2 * u - 1) + up * (1 - 2 * v);
      final cells = <({List<Offset> quad, StickerColor? color})>[];
      for (var row = 0; row < n; row++) {
        for (var col = 0; col < n; col++) {
          final u0 = col / n, u1 = (col + 1) / n;
          final v0 = row / n, v1 = (row + 1) / n;
          cells.add((
            quad: [
              toScreen(point(u0, v0)),
              toScreen(point(u1, v0)),
              toScreen(point(u1, v1)),
              toScreen(point(u0, v1)),
            ],
            color: stickers[face * n * n + row * n + col],
          ));
        }
      }
      faces.add(
        MiniCubeFace(
          face,
          [
            toScreen(point(0, 0)),
            toScreen(point(1, 0)),
            toScreen(point(1, 1)),
            toScreen(point(0, 1)),
          ],
          cells,
          depth,
        ),
      );
    }
    faces.sort((a, b) => a.depth.compareTo(b.depth));
    return faces;
  }

  /// The visible face under [point], nearest to the viewer first.
  int? faceAt(Offset point, Size widget) {
    for (final face in project(widget).reversed) {
      if (_polygon(face.outline).contains(point)) return face.face;
    }
    return null;
  }

  static Path _polygon(List<Offset> pts) => Path()..addPolygon(pts, true);
}

class _MiniCubePainter extends CustomPainter {
  _MiniCubePainter(this.scene, this.turn);

  final MiniCubeScene scene;
  final ScanTurn? turn;

  /// Faces not scanned yet: a light slate that reads on the camera image.
  static const Color _blank = Color(0xFF8C95AE);

  /// The face to scan now, while it has no colors yet.
  static const Color _target = Color(0xFF9DB1FF);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final fill = Paint()..isAntiAlias = true;
    final stroke = Paint()
      ..isAntiAlias = true
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final face in scene.project(size)) {
      // Faces turned away are darker, like the main viewport.
      final shade = 0.6 + 0.4 * face.depth.clamp(0.0, 1.0);
      final target = face.face == scene.highlight;
      fill.color = AppColors.cubeBody;
      canvas.drawPath(MiniCubeScene._polygon(face.outline), fill);
      // Faces still to come are bare plastic: hidden until their turn.
      if (!scene.shows(face.face)) continue;
      for (final cell in face.stickers) {
        final quad = _inset(cell.quad, 0.82);
        final color = cell.color;
        fill.color = _shade(
          color != null
              ? AppColors.stickers[color]!
              : (target ? _target : _blank),
          shade,
        );
        canvas.drawPath(MiniCubeScene._polygon(quad), fill);
      }
      if (target && face.depth > 0.6) {
        // A dark halo, then a bright white frame: the face to scan stands
        // out against any background and any sticker colors.
        final outline = MiniCubeScene._polygon(face.outline);
        stroke
          ..color = Colors.black.withValues(alpha: 0.8)
          ..strokeWidth = 5;
        canvas.drawPath(outline, stroke);
        stroke
          ..color = Colors.white
          ..strokeWidth = 2.6;
        canvas.drawPath(outline, stroke);
      }
    }
    final turn = this.turn;
    if (turn != null) _paintArrow(canvas, size, turn);
  }

  /// A curved arrow next to the cube showing which way to turn it.
  void _paintArrow(Canvas canvas, Size size, ScanTurn turn) {
    final c = Offset(size.width / 2, size.height / 2);
    final k = MiniCubeScene.scale(size);
    final (Offset start, Offset control, Offset end) = switch (turn) {
      ScanTurn.left => (
        c + Offset(1.15 * k, 1.45 * k),
        c + Offset(0, 2.05 * k),
        c + Offset(-1.15 * k, 1.45 * k),
      ),
      ScanTurn.right => (
        c + Offset(-1.15 * k, 1.45 * k),
        c + Offset(0, 2.05 * k),
        c + Offset(1.15 * k, 1.45 * k),
      ),
      ScanTurn.tipTop => (
        c + Offset(1.55 * k, -1.1 * k),
        c + Offset(2.1 * k, 0),
        c + Offset(1.55 * k, 1.1 * k),
      ),
      ScanTurn.tipBottom => (
        c + Offset(1.55 * k, 1.1 * k),
        c + Offset(2.1 * k, 0),
        c + Offset(1.55 * k, -1.1 * k),
      ),
    };
    // Bold and unmistakable: a thick gold stroke with a big head.
    final width = math.max(4.5, k * 0.26);
    final paint = Paint()
      ..isAntiAlias = true
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final direction = end - control;
    final unit = direction / direction.distance;
    final head = k * 0.72;
    Offset rotate(Offset v, double a) => Offset(
      v.dx * math.cos(a) - v.dy * math.sin(a),
      v.dx * math.sin(a) + v.dy * math.cos(a),
    );
    final curve = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);
    final tip = Path()
      ..moveTo(
        (end - rotate(unit, 0.5) * head).dx,
        (end - rotate(unit, 0.5) * head).dy,
      )
      ..lineTo(end.dx, end.dy)
      ..lineTo(
        (end - rotate(unit, -0.5) * head).dx,
        (end - rotate(unit, -0.5) * head).dy,
      );
    // A dark outline under the bright arrow keeps it readable over any
    // camera image.
    paint
      ..color = Colors.black.withValues(alpha: 0.85)
      ..strokeWidth = width + 4;
    canvas
      ..drawPath(curve, paint)
      ..drawPath(tip, paint);
    paint
      ..color = AppColors.gold
      ..strokeWidth = width;
    canvas
      ..drawPath(curve, paint)
      ..drawPath(tip, paint);
  }

  static List<Offset> _inset(List<Offset> quad, double factor) {
    final center = (quad[0] + quad[1] + quad[2] + quad[3]) / 4;
    return [for (final q in quad) center + (q - center) * factor];
  }

  static Color _shade(Color color, double shade) => Color.from(
    alpha: color.a,
    red: color.r * shade,
    green: color.g * shade,
    blue: color.b * shade,
  );

  @override
  bool shouldRepaint(_MiniCubePainter old) =>
      old.scene.orientation != scene.orientation ||
      old.scene.stickers != scene.stickers ||
      old.scene.highlight != scene.highlight ||
      old.scene.previous != scene.previous ||
      old.turn != turn;
}
