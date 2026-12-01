import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_move.dart';
import '../../../core/cube/cube_state.dart';
import '../../../core/theme/sticker_palette.dart';
import '../../solver_3d/render/cube_painter.dart';
import '../model/lesson.dart';
import '../model/lesson_catalog.dart';
import '../model/lesson_goal.dart';

/// How a lesson's stage looks once it is done: the cube solved up to that
/// step and never further (the next step is visibly still to do), held so
/// the new pieces face the viewer.
@immutable
class StageCubeData {
  const StageCubeData({
    required this.cube,
    required this.muted,
    required this.faded,
  });

  /// The pieces the step brings home are drawn brightly, those solved by
  /// earlier steps softened ([faded]) and the rest gray ([muted]). Lessons
  /// about the whole cube show it all in color.
  factory StageCubeData.of(Lesson lesson) => _cache.putIfAbsent(lesson.id, () {
    final goal = lessonGoal(lesson.id);
    // Last-layer steps are shown with yellow on top, the others with
    // white on top, so the new pieces always face the viewer.
    final lastLayer =
        goal.target.contains(PieceGroup.yellowEdges) ||
        goal.target.contains(PieceGroup.yellowCorners);
    // The stage reached and nothing more (see [kStageSetups]).
    final setup = kStageSetups[lesson.id] ?? (lastLayer ? 'z2' : '');
    var cube = CubeState.solved(lesson.size);
    if (setup.isNotEmpty) {
      cube = cube.applyAll(MoveNotation.parseSequence(setup, lesson.size));
    }
    final (:focus, :muted) = goalPieces(lesson.id, cube);
    final faded = <int>{
      for (final c in cube.cubies)
        if (c.stickers.isNotEmpty &&
            !focus.contains(c.id) &&
            !muted.contains(c.id) &&
            goal.target.isNotEmpty)
          c.id,
    };
    return StageCubeData(
      cube: cube,
      muted: muted,
      faded: Set.unmodifiable(faded),
    );
  });

  static final Map<String, StageCubeData> _cache = {};

  final CubeState cube;
  final Set<int> muted;
  final Set<int> faded;
}

/// A small still 3D cube illustrating what a lesson builds: the stage
/// solved up to this step, its new pieces bright and the rest dimmed.
class StageCube extends StatelessWidget {
  const StageCube({super.key, required this.lesson, this.dimension = 64});

  final Lesson lesson;
  final double dimension;

  static final CubeOrientation _view = CubeOrientation.fromYawPitch(
    yaw: -0.62,
    pitch: 0.55,
  );

  @override
  Widget build(BuildContext context) {
    final data = StageCubeData.of(lesson);
    return RepaintBoundary(
      child: SizedBox.square(
        key: ValueKey('stage-cube-${lesson.id}'),
        dimension: dimension,
        child: CustomPaint(
          painter: CubePainter(
            palette: StickerPalette.of(context),
            frame: CubeFrame(
              cube: data.cube,
              orbit: _view,
              muted: data.muted,
              faded: data.faded,
            ),
          ),
        ),
      ),
    );
  }
}
