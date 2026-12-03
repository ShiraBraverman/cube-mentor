import 'package:cube_mentor/core/cube/cube_move.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/cube/facelets.dart';
import 'package:cube_mentor/features/academy/model/lesson.dart';
import 'package:cube_mentor/features/academy/model/lesson_algorithms.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/academy/model/lesson_goal.dart';
import 'package:cube_mentor/features/academy/model/move_chunks.dart';
import 'package:flutter_test/flutter_test.dart';

/// Center color of [normal] on an odd [cube].
StickerColor _center(CubeState cube, IVec3 normal) =>
    cube.faceColors(normal)[cube.size * cube.size ~/ 2];

/// The cube right before each named algorithm of [lesson] is first played
/// in its examples and practice rounds (the moment its card stands for).
Map<ChunkKind, CubeState> _firstUses(Lesson lesson) {
  final size = lesson.size;
  final sources = [
    for (final step in lesson.examples)
      (start: step.startCube(size), segments: step.segments),
    for (final walk in lesson.practice)
      (start: walk.startCube(size), segments: walk.segments),
  ];
  final found = <ChunkKind, CubeState>{};
  for (final source in sources) {
    final demo = [
      for (final segment in source.segments)
        if (segment.moves.trim().isNotEmpty)
          ...MoveNotation.parseSequence(segment.moves, size),
    ];
    var offset = 0;
    for (final segment in source.segments) {
      final tokens = segment.moves.trim().isEmpty
          ? 0
          : segment.moves.trim().split(RegExp(r'\s+')).length;
      for (final chunk in chunkMoves(segment.moves)) {
        if (!kAlgorithmKinds.contains(chunk.kind)) continue;
        found.putIfAbsent(
          chunk.kind,
          () => source.start.applyAll(demo.take(offset + chunk.start)),
        );
      }
      offset += tokens;
    }
  }
  return found;
}

void main() {
  test('the Academy has 30 lessons', () {
    expect(kLessons, hasLength(30));
  });

  group('every lesson shows its own stage in the right hold', () {
    for (final lesson in kLessons) {
      final size = lesson.size;
      test('${lesson.id}: examples start in the hold the pill names', () {
        if (size.isEven) return;
        for (final step in lesson.examples) {
          final start = step.startCube(size);
          expect(
            (_center(start, kNormalUp), _center(start, kNormalFront)),
            (step.top, step.front),
            reason: '${lesson.id}/${step.id}',
          );
        }
      });

      test('${lesson.id}: the goal preview is held as the first example', () {
        final first = lesson.examples.firstOrNull;
        if (first == null || size.isEven) return;
        final data = GoalPreviewData.of(lesson);
        expect(_center(data.goal, kNormalUp), first.top, reason: lesson.id);
        expect(
          _center(data.goal, kNormalFront),
          first.front,
          reason: lesson.id,
        );
      });

      test('${lesson.id}: algorithm cards play in the lesson hold', () {
        final uses = _firstUses(lesson);
        final algorithms = lessonAlgorithms(lesson);
        expect(
          algorithms.map((a) => a.kind).toSet(),
          uses.keys.toSet(),
          reason: lesson.id,
        );
        for (final algorithm in algorithms) {
          final preview = algorithmPreview(lesson.id, algorithm, size);
          final moves = MoveNotation.parseSequence(algorithm.moves, size);
          // The loop ends exactly on the hold's solved cube.
          expect(
            preview.start.applyAll(moves).toFacelets(),
            preview.goal.toFacelets(),
            reason: '${lesson.id}/${algorithm.kind.name}',
          );
          expect(preview.goal.isSolved, isTrue);
          // Held exactly as where the lesson first plays it.
          final (top, front) = algorithmHold(algorithm, size);
          expect(_faceOf(preview.goal, kNormalUp), top);
          expect(_faceOf(preview.goal, kNormalFront), front);
          if (size.isOdd) {
            final real = uses[algorithm.kind]!;
            expect(
              (top, front),
              (_center(real, kNormalUp), _center(real, kNormalFront)),
              reason: '${lesson.id}/${algorithm.kind.name}',
            );
          }
          // Last-layer lessons always hold yellow on top.
          if (lesson.crown == 3 ||
              {'oll', 'pll', 'twoOll', 'twoPbl'}.contains(lesson.id)) {
            expect(
              top,
              StickerColor.yellow,
              reason: '${lesson.id}/${algorithm.kind.name}',
            );
          }
        }
      });
    }
  });

  test('3.1 yellow cross: the algorithm builds the yellow cross', () {
    final lesson = kLessons.firstWhere((l) => l.id == 'yellowCross');
    final algorithm = lessonAlgorithms(lesson)
        .firstWhere((a) => a.kind == ChunkKind.yellowCross);
    final preview = algorithmPreview(lesson.id, algorithm, 3);
    // Yellow on top, the first two layers solved, the white face down.
    expect(_center(preview.start, kNormalUp), StickerColor.yellow);
    expect(_center(preview.start, kNormalDown), StickerColor.white);
    expect(preview.start.faceColors(kNormalDown).toSet(), {StickerColor.white});
    // The top shows a partial yellow cross that the moves complete.
    final topEdges = [1, 3, 5, 7];
    final before = preview.start.faceColors(kNormalUp);
    final after = preview.goal.faceColors(kNormalUp);
    expect(
      topEdges.where((i) => before[i] == StickerColor.yellow).length,
      lessThan(4),
    );
    expect(topEdges.every((i) => after[i] == StickerColor.yellow), isTrue);
    // Only the yellow cross matters: the yellow corners are grayed.
    final goal = goalPieces(lesson.id, preview.goal);
    expect(preview.muted, goal.muted);
    expect(preview.muted, isNotEmpty);
  });
}

/// The color of a whole face of a solved (re-oriented) cube.
StickerColor _faceOf(CubeState cube, IVec3 normal) {
  final colors = cube.faceColors(normal).toSet();
  expect(colors, hasLength(1));
  return colors.single;
}
