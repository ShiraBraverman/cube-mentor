import 'package:flutter/foundation.dart';

import '../../../core/cube/cube_move.dart';
import '../../../core/cube/cube_state.dart';
import 'algorithms.dart';
import 'lesson.dart';
import 'lesson_goal.dart';
import 'move_chunks.dart';

/// Groups of moves worth a card of their own in a lesson's explanation:
/// the triggers and whole algorithms (not single turns or line-ups).
const Set<ChunkKind> kAlgorithmKinds = {
  ChunkKind.rightTrigger,
  ChunkKind.leftTrigger,
  ChunkKind.downTrigger,
  ChunkKind.yellowCross,
  ChunkKind.sune,
  ChunkKind.edgeSwap,
  ChunkKind.cornerCycle,
  ChunkKind.edgeRight,
  ChunkKind.edgeLeft,
  ChunkKind.tPerm,
  ChunkKind.uPerm,
  ChunkKind.yPerm,
  ChunkKind.centerCycle,
  ChunkKind.centerBar,
  ChunkKind.edgePair,
  ChunkKind.edgeLast,
  ChunkKind.edgeFlip,
  ChunkKind.ollParity,
  ChunkKind.pllParity,
};

/// One named algorithm a lesson uses: its kind (which gives its catchy
/// name), its moves in notation and the [hold] it is played in where the
/// lesson first uses it (whole-cube rotations from a solved cube, e.g.
/// `z2` for yellow on top), so its preview shows the lesson's own stage.
@immutable
class LessonAlgorithm {
  const LessonAlgorithm(this.kind, this.moves, {this.hold = ''});

  final ChunkKind kind;
  final String moves;

  /// Whole-cube rotations that turn a solved cube into the hold the lesson
  /// plays this algorithm in; empty for white on top, green in front.
  final String hold;

  @override
  bool operator ==(Object other) =>
      other is LessonAlgorithm &&
      other.kind == kind &&
      other.moves == moves &&
      other.hold == hold;

  @override
  int get hashCode => Object.hash(kind, moves, hold);
}

/// Whether [move] turns the whole cube (a rotation, not a layer turn).
bool _isRotation(CubeMove move, int size) =>
    move.fromLayer == 0 && move.toLayer == size - 1;

/// The whole-cube rotations that bring a solved cube into the hold of the
/// move at [offset] of a demonstration starting from `solved + setup +
/// inverse(demo)`: only rotations change how the cube is held.
String _holdAt(String setup, List<CubeMove> demo, int offset, int size) {
  final rotations = <CubeMove>[
    if (setup.trim().isNotEmpty)
      for (final move in MoveNotation.parseSequence(setup, size))
        if (_isRotation(move, size)) move,
    for (final move in demo.reversed)
      if (_isRotation(move, size)) move.inverse,
    for (final move in demo.take(offset))
      if (_isRotation(move, size)) move,
  ];
  return rotations.map((m) => m.notation).join(' ');
}

/// The named algorithms of [lesson], in the order they first appear in its
/// examples and practice rounds, each once. The middle-layer moves are
/// found as two halves and shown whole.
List<LessonAlgorithm> lessonAlgorithms(Lesson lesson) =>
    _cache.putIfAbsent(lesson.id, () {
      final size = lesson.size;
      final sources = [
        for (final step in lesson.steps)
          if (step.isExample) (setup: step.setup, segments: step.segments),
        for (final walk in lesson.practice)
          (setup: walk.setup, segments: walk.segments),
      ];
      final seen = <ChunkKind>{};
      final found = <LessonAlgorithm>[];
      for (final source in sources) {
        final demo = [
          for (final segment in source.segments)
            if (segment.moves.trim().isNotEmpty)
              ...MoveNotation.parseSequence(segment.moves, size),
        ];
        var offset = 0;
        for (final segment in source.segments) {
          final moves = segment.moves;
          final tokens = moves.trim().isEmpty
              ? const <String>[]
              : moves.trim().split(RegExp(r'\s+'));
          for (final chunk in chunkMoves(moves)) {
            if (!kAlgorithmKinds.contains(chunk.kind)) continue;
            if (!seen.add(chunk.kind)) continue;
            found.add(
              LessonAlgorithm(chunk.kind, switch (chunk.kind) {
                ChunkKind.edgeRight => kMiddleRight,
                ChunkKind.edgeLeft => kMiddleLeft,
                _ => tokens.sublist(chunk.start, chunk.end).join(' '),
              }, hold: _holdAt(source.setup, demo, offset + chunk.start, size)),
            );
          }
          offset += tokens.length;
        }
      }
      return List.unmodifiable(found);
    });

final Map<String, List<LessonAlgorithm>> _cache = {};

/// How an algorithm card shows [algorithm] of lesson [lessonId] on a
/// [size] cube: the cube held as the lesson plays it, starting on the case
/// the algorithm fixes and ending on that hold's solved cube, with the
/// pieces the lesson does not care about yet in gray (as in its goal).
GoalPreviewData algorithmPreview(
  String lessonId,
  LessonAlgorithm algorithm,
  int size,
) => _previews.putIfAbsent(
  '$lessonId:$size:${algorithm.moves}:${algorithm.hold}',
  () {
    final moves = MoveNotation.parseSequence(algorithm.moves, size);
    var goal = CubeState.solved(size);
    if (algorithm.hold.isNotEmpty) {
      goal = goal.applyAll(MoveNotation.parseSequence(algorithm.hold, size));
    }
    final (:focus, :muted) = goalPieces(lessonId, goal);
    return GoalPreviewData(
      start: goal.applyAll(moves.reversed.map((m) => m.inverse)),
      goal: goal,
      moves: List.unmodifiable(moves),
      focus: focus,
      muted: muted,
    );
  },
);

final Map<String, GoalPreviewData> _previews = {};

/// The top and front colors of [algorithm]'s hold: the colors to hold on
/// top and facing you while practicing it.
(StickerColor, StickerColor) algorithmHold(
  LessonAlgorithm algorithm,
  int size,
) {
  var cube = CubeState.solved(size);
  if (algorithm.hold.isNotEmpty) {
    cube = cube.applyAll(MoveNotation.parseSequence(algorithm.hold, size));
  }
  return (
    cube.faceColors(kNormalUp).first,
    cube.faceColors(kNormalFront).first,
  );
}
