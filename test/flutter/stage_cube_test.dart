// Sticker audit of every Academy card picture: each lesson's cube shows
// only what is solved up to and including that lesson, never the next step.
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/features/academy/model/lesson.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/academy/model/lesson_goal.dart';
import 'package:cube_mentor/features/academy/widgets/stage_cube.dart';
import 'package:flutter_test/flutter_test.dart';

const _sides = [kNormalFront, kNormalRight, kNormalBack, kNormalLeft];

/// Color of the center of the face with [normal] (a center piece on even
/// cubes from 4x4 up, whose centers are solved in every stage).
StickerColor _center(CubeState cube, IVec3 normal) {
  final n = cube.size;
  return cube.faceColors(normal)[(n ~/ 2) * n + n ~/ 2];
}

/// Every sticker of [cubie] matches the center of its face.
bool _home(CubeState cube, Cubie cubie) =>
    cubie.stickers.entries.every((e) => e.value == _center(cube, e.key));

Iterable<Cubie> _group(CubeState cube, PieceGroup group) => cube.cubies.where(
  (c) => c.stickers.isNotEmpty && pieceGroupOf(c.id, cube.size) == group,
);

Lesson _lesson(String id) => kLessons.firstWhere((l) => l.id == id);

CubeState _stage(String id) => StageCubeData.of(_lesson(id)).cube;

void main() {
  test('there are 30 lessons, each with a stage picture', () {
    expect(kLessons, hasLength(30));
    for (final lesson in kLessons) {
      expect(StageCubeData.of(lesson).cube.size, lesson.size);
    }
  });

  test('pieces solved by earlier steps stay solved in every picture', () {
    for (final lesson in kLessons.where((l) => l.size > 2)) {
      final goal = lessonGoal(lesson.id);
      final cube = _stage(lesson.id);
      for (final group in goal.done) {
        for (final cubie in _group(cube, group)) {
          expect(
            _home(cube, cubie),
            isTrue,
            reason: '${lesson.id}: $group piece ${cubie.id}',
          );
        }
      }
      // Lessons that finish their pieces show them finished.
      if (!kStageSetups.containsKey(lesson.id)) {
        for (final group in goal.target) {
          for (final cubie in _group(cube, group)) {
            expect(_home(cube, cubie), isTrue, reason: '${lesson.id} $group');
          }
        }
      }
    }
  });

  test('3x3 yellow cross: yellow on top, side colors not matched yet', () {
    final cube = _stage('yellowCross');
    final edges = _group(cube, PieceGroup.yellowEdges).toList();
    expect(edges, hasLength(4));
    for (final edge in edges) {
      expect(edge.stickers[kNormalUp], StickerColor.yellow);
      final side = edge.stickers.entries.firstWhere((e) => e.key != kNormalUp);
      expect(
        side.value,
        isNot(_center(cube, side.key)),
        reason: 'edge alignment is the next lesson',
      );
    }
  });

  test('3x3 yellow corners: in their places but not all twisted right', () {
    final cube = _stage('yellowCorners');
    final corners = _group(cube, PieceGroup.yellowCorners).toList();
    expect(corners, hasLength(4));
    var twisted = 0;
    for (final corner in corners) {
      expect(corner.stickers.values.toSet(), {
        for (final normal in corner.stickers.keys) _center(cube, normal),
      }, reason: 'positioned');
      if (corner.stickers[kNormalUp] != StickerColor.yellow) twisted++;
    }
    expect(twisted, greaterThanOrEqualTo(2), reason: 'twisting is next');
    // The cross edges from the step before stay matched.
    for (final edge in _group(cube, PieceGroup.yellowEdges)) {
      expect(_home(cube, edge), isTrue);
    }
  });

  test('3x3 OLL: a yellow top whose sides are still mixed', () {
    final cube = _stage('oll');
    expect(cube.faceColors(kNormalUp).toSet(), {StickerColor.yellow});
    for (final normal in _sides) {
      final topRow = cube.faceColors(normal).take(3);
      expect(
        topRow.every((c) => c == _center(cube, normal)),
        isFalse,
        reason: 'PLL is the next lesson',
      );
    }
  });

  test('2x2 yellow face: solid yellow top, top-layer sides unmatched', () {
    final cube = _stage('twoOll');
    expect(cube.faceColors(kNormalUp).toSet(), {StickerColor.yellow});
    for (final normal in _sides) {
      final face = cube.faceColors(normal);
      // Row 0 is the top layer, row 1 the solved first layer.
      expect(
        face[0] == face[2] && face[1] == face[3],
        isFalse,
        reason: 'permuting the top layer is the next lesson',
      );
    }
    // The white layer below stays solved.
    expect(cube.faceColors(kNormalDown).toSet(), {StickerColor.white});
  });

  test('big-cube edge pairing: paired edges not placed yet', () {
    for (final id in const ['bigEdges', 'fiveEdges', 'sixEdges']) {
      final cube = _stage(id);
      final edges = [
        for (final group in const [
          PieceGroup.whiteEdges,
          PieceGroup.middleEdges,
          PieceGroup.yellowEdges,
        ])
          ..._group(cube, group),
      ];
      // Wings on one edge line share their colors face by face.
      final lines = <String, Map<IVec3, StickerColor>>{};
      for (final edge in edges) {
        final key = edge.stickers.keys.toList()
          ..sort((a, b) => '$a'.compareTo('$b'));
        final p = edge.position;
        final line = [
          for (final normal in key)
            for (var axis = 0; axis < 3; axis++)
              if (componentOf(normal, axis) != 0)
                '$axis:${componentOf(p, axis)}',
        ].join(',');
        final seen = lines.putIfAbsent(line, () => edge.stickers);
        for (final entry in edge.stickers.entries) {
          expect(seen[entry.key], entry.value, reason: '$id line $line');
        }
      }
      expect(lines, hasLength(12), reason: id);
      expect(edges.every((e) => _home(cube, e)), isFalse, reason: id);
      // Centers stay solved.
      for (final center in _group(cube, PieceGroup.centers)) {
        expect(_home(cube, center), isTrue, reason: id);
      }
    }
  });

  test('cross and first-layer lessons do not preview the next step', () {
    // Their next-step pieces are gray, whatever state they are in.
    for (final id in const ['cross', 'corners', 'middle', 'yellowEdges']) {
      final data = StageCubeData.of(_lesson(id));
      expect(data.muted, isNotEmpty, reason: id);
    }
  });
}
