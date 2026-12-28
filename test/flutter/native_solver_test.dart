// Integration tests of the Dart FFI layer against the real C++ core.
//
// They need the native library built by the C++ test project:
//   cmake -S test/cpp -B build/cpp && cmake --build build/cpp --config Release
// and are skipped (with a message) when it is missing.
import 'dart:async';
import 'dart:math';

import 'package:cube_mentor/core/cube/cube_move.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/cube/facelets.dart';
import 'package:cube_mentor/core/ffi/cubementor_bindings.dart';
import 'package:cube_mentor/core/ffi/native_cube_solver.dart';
import 'package:cube_mentor/core/solver/solve_stages.dart';
import 'package:cube_mentor/core/solver/solve_step.dart';
import 'package:cube_mentor/core/vision/color_science.dart';
import 'package:cube_mentor/core/vision/scan_analyzer.dart';
import 'package:cube_mentor/features/scanner/model/face_arrangement.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  CubeMentorBindings? bindings;
  String? missing;
  try {
    bindings = CubeMentorBindings.instance;
  } on ArgumentError catch (error) {
    missing = 'native library not built: $error';
  }

  SolvePlan solve(CubeState cube, SolveMethod method) => SolvePlan.fromJson(
    bindings!.solveJson(cube.size, method.code, cube.toFacelets()),
  );

  /// Replays [plan] in Dart, checking every step's recorded state against the
  /// Dart model so both geometries are proven identical.
  void expectSolves(CubeState start, SolvePlan plan) {
    var cube = start;
    for (final step in plan.steps) {
      expect(step.cubeState, cube.toFacelets(), reason: step.moveNotation);
      for (final position in step.highlightedCubies) {
        expect(cube.cubieIdAt(position), isNotNull);
      }
      cube = cube.apply(MoveNotation.parse(step.moveNotation, cube.size));
    }
    expect(cube.isSolved, isTrue);
  }

  CubeState scrambled(int size, Random random) =>
      CubeState.solved(size)
          .applyAll(CubeState.randomScramble(size, random: random));

  test('reports its version', () {
    expect(bindings!.version, '1.3.0');
    expect(bindings.prepare(3), isTrue);
    expect(bindings.prepare(4), isTrue);
    expect(bindings.prepare(7), isFalse);
  }, skip: missing);

  test('2x2 optimal solutions from Dart scrambles', () {
    final random = Random(3);
    for (var i = 0; i < 50; i++) {
      final cube = scrambled(2, random);
      final plan = solve(cube, SolveMethod.fast);
      expect(plan.method, 'optimal2x2');
      expect(plan.steps.length, lessThanOrEqualTo(11));
      expectSolves(cube, plan);
    }
  }, skip: missing);

  test('2x2 guided solutions run in three stages', () {
    final random = Random(22);
    for (var i = 0; i < 30; i++) {
      final cube = scrambled(2, random);
      final plan = solve(cube, SolveMethod.layerByLayer);
      expect(plan.method, 'guided2x2');
      expectSolves(cube, plan);
      final stages = StagePlan.of(plan.steps, 2);
      var last = 0;
      for (var k = 0; k < plan.steps.length; k++) {
        final stage = stages.stageAt(k)!;
        expect(stage.total, 3);
        expect(stage.number, greaterThanOrEqualTo(last));
        last = stage.number;
      }
    }
  }, skip: missing);

  test('3x3 Kociemba solutions from Dart scrambles', () {
    final random = Random(4);
    for (var i = 0; i < 50; i++) {
      final cube = scrambled(3, random);
      final plan = solve(cube, SolveMethod.fast);
      expect(plan.method, 'kociemba');
      expect(plan.steps.length, lessThanOrEqualTo(20));
      expect(plan.steps.first.phaseName, 'kociembaPhase1');
      expectSolves(cube, plan);
    }
  }, skip: missing);

  test('3x3 layer-by-layer solutions carry full metadata', () {
    final random = Random(5);
    for (var i = 0; i < 50; i++) {
      final cube = scrambled(3, random);
      final plan = solve(cube, SolveMethod.layerByLayer);
      expect(plan.method, 'lbl');
      expectSolves(cube, plan);
      final phases = plan.steps.map((s) => s.phaseName).toSet();
      expect(phases, containsAll(['lblCross', 'lblCorners', 'lblMiddle']));
      // White starts on top in the app's color scheme, so the solution
      // begins by turning the cube over.
      expect(plan.steps.first.moveNotation, 'x2');
      // Every step carries its crown and sub-step, in syllabus order.
      var last = (0, 0);
      for (final step in plan.steps) {
        final stage = (step.crown, step.subStep);
        expect(step.hasCrown, isTrue, reason: step.phaseName);
        expect(
          stage.$1 > last.$1 || (stage.$1 == last.$1 && stage.$2 >= last.$2),
          isTrue,
        );
        last = stage;
      }
      expect(plan.steps.first.subStepLabel, '1.1');
      expect(plan.steps.last.crown, 3);
      final cross = plan.steps.firstWhere(
        (s) =>
            s.phaseName == 'lblCross' &&
            s.explanationKey.startsWith('lblDaisy'),
      );
      expect(cross.pieceColors, startsWith('W'));
      expect(cross.highlightedCubies, hasLength(1));
      // Round-trips through the AI Coach JSON shape.
      expect(SolveStep.fromJson(cross.toJson()).toJson(), cross.toJson());
    }
  }, skip: missing);

  test('handles rotated cubes and slice moves', () {
    final cube = CubeState.solved(3)
        .applyAll(MoveNotation.parseSequence("M E S x y' R U2 F' z", 3));
    expectSolves(cube, solve(cube, SolveMethod.fast));
    expectSolves(cube, solve(cube, SolveMethod.layerByLayer));
    final two = CubeState.solved(2)
        .applyAll(MoveNotation.parseSequence("x R U' y F2 z' R", 2));
    expectSolves(two, solve(two, SolveMethod.fast));
  }, skip: missing);

  test('solved cubes give empty plans and bad input is rejected', () {
    expect(solve(CubeState.solved(3), SolveMethod.fast).steps, isEmpty);
    expect(solve(CubeState.solved(2), SolveMethod.fast).steps, isEmpty);
    expect(
      () => SolvePlan.fromJson(bindings!.solveJson(3, 1, 'WWW')),
      throwsA(isA<SolveException>().having((e) => e.code, 'code', 'badLength')),
    );
    // Two swapped stickers of one edge: a flipped edge.
    final f = CubeState.solved(3).toFacelets().split('');
    final upBack = f[1];
    f[1] = f[46];
    f[46] = upBack;
    expect(
      () => SolvePlan.fromJson(bindings!.solveJson(3, 1, f.join())),
      throwsA(isA<SolveException>().having((e) => e.code, 'code', 'flip')),
    );
  }, skip: missing);

  test('NativeCubeSolver solves on a background isolate', () async {
    final solver = NativeCubeSolver();
    await solver.prepare(3);
    final cube = scrambled(3, Random(6));
    final plan = await solver.solve(cube, SolveMethod.layerByLayer);
    expectSolves(cube, plan);
    expect(
      () => solver.solve(CubeState.solved(7), SolveMethod.fast),
      throwsA(isA<SolveException>()),
    );
  }, skip: missing);

  test(
    '3x3 Fast benchmark: 50 scrambles, <= 20 moves, < 2 s, UI free',
    () async {
      final solver = NativeCubeSolver();
      await solver.prepare(3);
      // Random-state scrambles (the app's generator), then deep random-move
      // scrambles from the Dart model.
      final cubes = [
        for (var seed = 1; seed <= 40; seed++)
          CubeState.solved(3).applyAll(
            MoveNotation.parseSequence(bindings!.scramble(3, 7000 + seed), 3),
          ),
        for (var i = 0; i < 10; i++) scrambled(3, Random(900 + i)),
      ];
      // The calling isolate stands in for the UI: its timer must keep firing
      // while the searches run on a background isolate.
      var ticks = 0;
      var longestGap = 0;
      final clock = Stopwatch()..start();
      var lastTick = 0;
      final ui = Timer.periodic(const Duration(milliseconds: 4), (_) {
        ticks++;
        longestGap = max(longestGap, clock.elapsedMilliseconds - lastTick);
        lastTick = clock.elapsedMilliseconds;
      });
      final total = Stopwatch()..start();
      var moves = 0;
      var longest = 0;
      var slowest = 0;
      for (final cube in cubes) {
        final watch = Stopwatch()..start();
        final plan = await solver.solve(cube, SolveMethod.fast);
        final ms = watch.elapsedMilliseconds;
        expectSolves(cube, plan);
        expect(plan.steps.length, lessThanOrEqualTo(20));
        expect(ms, lessThan(2000));
        moves += plan.steps.length;
        longest = max(longest, plan.steps.length);
        slowest = max(slowest, ms);
      }
      total.stop();
      ui.cancel();
      final elapsed = total.elapsedMilliseconds;
      // The event loop never stalled for anything like a solve (OS timer
      // resolution is ~16 ms on Windows).
      expect(ticks, greaterThan(0));
      expect(longestGap, lessThan(100));
      // ignore: avoid_print
      print(
        '3x3 Fast via isolate (${cubes.length}): '
        'avg ${(moves / cubes.length).toStringAsFixed(2)} moves, '
        'max $longest moves, '
        'avg ${(elapsed / cubes.length).toStringAsFixed(1)} ms, '
        'max $slowest ms, longest UI stall $longestGap ms',
      );
    },
    skip: missing,
  );

  test('3x3 Fast: 6- and 10-move scrambles get <= 6 / <= 10 moves', () async {
    final solver = NativeCubeSolver();
    await solver.prepare(3);
    final random = Random(610);
    const faces = ['U', 'D', 'R', 'L', 'F', 'B'];
    const turns = ['', "'", '2'];
    for (final length in [6, 10]) {
      for (var i = 0; i < 10; i++) {
        // Random face turns, never the same face twice in a row.
        final moves = <String>[];
        while (moves.length < length) {
          final face = faces[random.nextInt(6)];
          if (moves.isNotEmpty && moves.last.startsWith(face)) continue;
          moves.add(face + turns[random.nextInt(3)]);
        }
        final cube = CubeState.solved(3)
            .applyAll(MoveNotation.parseSequence(moves.join(' '), 3));
        final watch = Stopwatch()..start();
        final plan = await solver.solve(cube, SolveMethod.fast);
        expect(watch.elapsedMilliseconds, lessThan(400));
        expect(plan.steps.length, lessThanOrEqualTo(length), reason: '$moves');
        expectSolves(cube, plan);
      }
    }
  }, skip: missing);

  test('4x4-6x6 reduction solutions replay in Dart with metadata', () {
    final random = Random(44);
    for (final size in [4, 5, 6]) {
      for (final method in SolveMethod.values) {
        final cube = scrambled(size, random);
        final plan = solve(cube, method);
        expect(
          plan.method,
          method == SolveMethod.fast ? 'reduction' : 'reductionLbl',
        );
        expectSolves(cube, plan);
        final phases = plan.steps.map((s) => s.phaseName).toSet();
        expect(phases, containsAll(['reductionCenters', 'reductionEdges']));
        for (final step in plan.steps) {
          expect(step.explanationKey, isNotEmpty);
        }
        // Every step falls in a stage and stages only move forward:
        // centers, edges, (parity), then the 3x3 stage or the 3 crowns.
        final stages = StagePlan.of(plan.steps, size);
        expect(stages.isEmpty, isFalse);
        final guided = method == SolveMethod.layerByLayer;
        final total = (size.isEven ? 3 : 2) + (guided ? 3 : 1);
        var last = 0;
        for (var i = 0; i < plan.steps.length; i++) {
          final stage = stages.stageAt(i)!;
          expect(stage.total, total);
          expect(stage.number, greaterThanOrEqualTo(last));
          last = stage.number;
        }
        expect(last, total, reason: 'ends in the last stage');
      }
    }
  }, skip: missing);

  test('NativeCubeSolver solves a 4x4 on a background isolate', () async {
    final solver = NativeCubeSolver();
    expect(solver.supports(6, SolveMethod.layerByLayer), isTrue);
    // Big cubes are guided only in the app: no fast mode is offered.
    expect(solver.supports(4, SolveMethod.fast), isFalse);
    await solver.prepare(4);
    final cube = scrambled(4, Random(8));
    final plan = await solver.solve(cube, SolveMethod.layerByLayer);
    expect(plan.method, 'reductionLbl');
    expectSolves(cube, plan);
    await expectLater(
      solver.solve(cube, SolveMethod.fast),
      throwsA(isA<SolveException>()),
    );
  }, skip: missing);

  test('scrambles are seeded and valid for every size', () {
    for (final size in [2, 3, 4, 5, 6]) {
      final a = bindings!.scramble(size, 20261116);
      expect(a, bindings.scramble(size, 20261116));
      expect(a, isNot(bindings.scramble(size, 20261117)));
      final cube = CubeState.solved(size)
          .applyAll(MoveNotation.parseSequence(a, size));
      expect(cube.isSolved, isFalse);
      if (size <= 3) expectSolves(cube, solve(cube, SolveMethod.fast));
    }
    expect(bindings!.scramble(9, 1), isEmpty);
  }, skip: missing);

  test('scan pipeline: classifies warm-lit stickers and flags bad ones', () {
    final analyzer = NativeScanAnalyzer();
    final random = Random(12);
    for (final size in [2, 3, 4, 5, 6]) {
      final facelets = scrambled(size, random).toFacelets();
      // Warm light: blue channel down, a little noise.
      final samples = [
        for (final letter in facelets.split(''))
          () {
            final c = kReferenceStickerRgb[stickerColorOf(letter)!]!;
            int jitter(int v) => (v + random.nextInt(9) - 4).clamp(0, 255);
            return (
              r: jitter(c.r),
              g: jitter((c.g * 0.9).round()),
              b: jitter((c.b * 0.7).round()),
            );
          }(),
      ];
      final analysis = analyzer.classify(size, samples);
      expect(analysis.isValid, isTrue, reason: '${size}x$size');
      expect(analysis.facelets, facelets);
      expect(analysis.confidence, hasLength(facelets.length));

      // Faces shown in the wrong order and turned: rejected as they are,
      // accepted once put back together.
      final mixed = const FaceArrangement(
        [4, 0, 2, 5, 1, 3],
        [1, 0, 2, 0, 3, 0],
      ).apply(size, samples);
      final rejected = analyzer.classify(size, mixed);
      expect(rejected.isValid, isFalse, reason: '${size}x$size');
      final stickers = [
        for (final c in rejected.facelets!.split('')) stickerColorOf(c)!,
      ];
      final arranged = arrangeFaces(
        size,
        stickers,
      )!.apply(size, stickers).map(stickerLetter).join();
      expect(analyzer.validate(size, arranged).isValid, isTrue);
      final fixed = cubeFromFacelets(size, arranged);
      expectSolves(fixed, solve(fixed, SolveMethod.fast));

      // One sticker changed by hand: the validator points at it.
      final broken = facelets.replaceRange(
        size * size,
        size * size + 1,
        facelets[size * size] == 'W' ? 'Y' : 'W',
      );
      final confidence = List<double>.filled(facelets.length, 0.9)
        ..[size * size] = 0.05;
      final check = analyzer.validate(size, broken, confidence: confidence);
      expect(check.issue, ScanIssue.badColors);
      expect(check.invalid.first, size * size);
    }
  }, skip: missing);
}
