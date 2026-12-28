import 'dart:math';

import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/cube/facelets.dart';
import 'package:cube_mentor/features/scanner/model/face_arrangement.dart';
import 'package:cube_mentor/features/scanner/model/scan_turns.dart';
import 'package:flutter_test/flutter_test.dart';

import 'scanner_test.dart' show scrambledFacelets;

List<StickerColor> stickersOf(String facelets) => [
  for (final c in facelets.split('')) stickerColorOf(c)!,
];

String lettersOf(List<StickerColor> stickers) =>
    stickers.map(stickerLetter).join();

/// What the scanner gets when slot `s` is shown face `order[s]`, turned
/// clockwise by `turns[s]` quarter turns.
List<StickerColor> misscan(
  int n,
  List<StickerColor> cube,
  List<int> order,
  List<int> turns,
) => FaceArrangement(order, turns).apply(n, cube);

/// The same cube looked at from any side: the smallest of its 24 looks.
String sameCube(int n, List<StickerColor> stickers) {
  final cube = cubeFromFacelets(n, lettersOf(stickers));
  final looks = <String>[];
  for (final a in kScanFaceFrames.values) {
    for (final b in kScanFaceFrames.values) {
      final x = a.normal, y = b.normal;
      if (x.x * y.x + x.y * y.y + x.z * y.z != 0) continue;
      final z = (
        x: x.y * y.z - x.z * y.y,
        y: x.z * y.x - x.x * y.z,
        z: x.x * y.y - x.y * y.x,
      );
      IVec3 map(IVec3 v) => (
        v.$1 * x.x + v.$2 * y.x + v.$3 * z.x,
        v.$1 * x.y + v.$2 * y.y + v.$3 * z.y,
        v.$1 * x.z + v.$2 * y.z + v.$3 * z.z,
      );
      final at = <(IVec3, IVec3), StickerColor>{
        for (final c in cube.cubies)
          for (final s in c.stickers.entries)
            (map(c.position), map(s.key)): s.value,
      };
      looks.add(
        [
          for (var f = 0; f < 6; f++)
            for (var i = 0; i < n * n; i++)
              stickerLetter(at[(_position(n, f, i), kFaceletFaceOrder[f])]!),
        ].join(),
      );
    }
  }
  expect(looks, hasLength(24));
  return (looks..sort()).first;
}

IVec3 _position(int n, int face, int i) {
  final f = kScanFaceFrames[face]!;
  final m = n - 1, r = 2 * (i % n) - m, u = m - 2 * (i ~/ n);
  return (
    f.normal.x * m + f.right.x * r + f.up.x * u,
    f.normal.y * m + f.right.y * r + f.up.y * u,
    f.normal.z * m + f.right.z * r + f.up.z * u,
  );
}

/// Inner stickers of big cubes move freely: swapping two of them always
/// gives another real cube.
bool _inner(int n, int i) {
  final row = i % (n * n) ~/ n, col = i % n;
  return n > 3 && row > 0 && col > 0 && row < n - 1 && col < n - 1;
}

void main() {
  for (var n = 2; n <= 6; n++) {
    group('${n}x$n', () {
      test('a cube scanned the right way is left alone', () {
        for (var seed = 0; seed < 200; seed++) {
          final cube = stickersOf(scrambledFacelets(n, seed));
          expect(arrangeFaces(n, cube)!.isAsScanned, isTrue, reason: '$seed');
        }
      });

      test('any order and any turned faces are put back together', () {
        var other = 0;
        final trials = n < 4 ? 200 : 60;
        for (var seed = 0; seed < trials; seed++) {
          final rng = Random(seed);
          final cube = stickersOf(scrambledFacelets(n, seed));
          final scan = misscan(n, cube, [0, 1, 2, 3, 4, 5]..shuffle(rng), [
            for (var s = 0; s < 6; s++) rng.nextInt(4),
          ]);
          final found = arrangeFaces(n, scan);
          expect(found, isNotNull, reason: '$seed');
          final fixed = found!.apply(n, scan);
          // Always a real cube, and the user's own one unless the same six
          // pictures also make up another cube.
          expect(arrangeFaces(n, fixed)!.isAsScanned, isTrue);
          if (sameCube(n, fixed) != sameCube(n, cube)) {
            expect(n == 2 || !found.unique, isTrue, reason: '$seed');
            other++;
          }
        }
        // ignore: avoid_print
        print('${n}x$n: $other of $trials fit together in another way');
        expect(other, lessThanOrEqualTo(n == 2 ? trials ~/ 10 : 0));
      });

      test('two faces swapped or one face turned come back exactly', () {
        var exact = 0, trials = 0;
        for (var seed = 0; seed < 40; seed++) {
          final rng = Random(seed);
          final cube = stickersOf(scrambledFacelets(n, seed));
          for (final (order, turns) in [
            ([0, 4, 2, 3, 1, 5], [0, 0, 0, 0, 0, 0]),
            ([3, 1, 2, 0, 4, 5], [0, 0, 0, 0, 0, 0]),
            (
              [0, 1, 2, 3, 4, 5],
              [for (var s = 0, k = rng.nextInt(6); s < 6; s++) s == k ? 1 : 0],
            ),
            ([0, 1, 2, 3, 4, 5], [2, 0, 0, 3, 0, 0]),
          ]) {
            final scan = misscan(n, cube, order, turns);
            trials++;
            if (lettersOf(arrangeFaces(n, scan)!.apply(n, scan)) ==
                lettersOf(cube)) {
              exact++;
            }
          }
        }
        // ignore: avoid_print
        print('${n}x$n: $exact of $trials common mistakes undone exactly');
        expect(exact / trials, greaterThan(n == 2 ? 0.9 : 0.999));
      });

      test('a misread color is reported, not papered over', () {
        var hidden = 0;
        for (var seed = 0; seed < 100; seed++) {
          final rng = Random(seed);
          final cube = stickersOf(scrambledFacelets(n, seed));
          expect(
            arrangeFaces(
              n,
              [...cube]..[0] = StickerColor.values[(cube[0].index + 1) % 6],
            ),
            isNull,
          );
          // Two stickers of different colors swapped: the counts still add
          // up, the pieces do not.
          int a, b;
          do {
            a = rng.nextInt(cube.length);
            b = rng.nextInt(cube.length);
          } while (cube[a] == cube[b] || _inner(n, a) || _inner(n, b));
          final wrong = [...cube]
            ..[a] = cube[b]
            ..[b] = cube[a];
          // As scanned it can be another real cube (two wings trading a
          // color); what must not happen is moving faces to hide it.
          if (arrangeFaces(n, wrong)?.isAsScanned == false) hidden++;
        }
        // ignore: avoid_print
        print('${n}x$n: $hidden of 100 double misreads hidden by moving faces');
        expect(hidden, lessThanOrEqualTo(n == 2 ? 10 : 0));
      });

      test('is fast', () {
        final times = <int>[];
        for (var seed = 0; seed < 60; seed++) {
          final rng = Random(seed);
          final cube = stickersOf(scrambledFacelets(n, seed));
          final scan = misscan(n, cube, [0, 1, 2, 3, 4, 5]..shuffle(rng), [
            for (var s = 0; s < 6; s++) rng.nextInt(4),
          ]);
          // Every third one misread: all color layouts are tried.
          if (seed % 3 == 0) {
            final a = scan.indexWhere((c) => c != scan[0]);
            final first = scan[0];
            scan[0] = scan[a];
            scan[a] = first;
          }
          final clock = Stopwatch()..start();
          arrangeFaces(n, scan);
          times.add(clock.elapsedMicroseconds);
        }
        times.sort();
        // ignore: avoid_print
        print('${n}x$n: median ${times[30]} us, worst ${times.last} us');
        // Roomy, for a busy build machine.
        expect(times[30], lessThan(50000));
      });

      test('solved and patterned cubes, scanned in any order', () {
        for (var seed = 0; seed < 20; seed++) {
          final rng = Random(seed);
          var cube = CubeState.solved(n);
          final moves = CubeState.randomScramble(n, random: rng);
          // Half turns only make very symmetric faces.
          for (final move in moves.take(seed % 4)) {
            cube = cube.applyAll([move, move]);
          }
          final truth = stickersOf(cube.toFacelets());
          final scan = misscan(n, truth, [0, 1, 2, 3, 4, 5]..shuffle(rng), [
            for (var s = 0; s < 6; s++) rng.nextInt(4),
          ]);
          expect(arrangeFaces(n, scan), isNotNull);
        }
      });
    });
  }

  test('a Japanese-layout cube scanned as Western is recovered too', () {
    StickerColor swap(StickerColor c) => switch (c) {
      StickerColor.blue => StickerColor.yellow,
      StickerColor.yellow => StickerColor.blue,
      _ => c,
    };
    for (final n in [3, 4, 5]) {
      final cube = [
        for (final c in stickersOf(scrambledFacelets(n, 7))) swap(c),
      ];
      expect(arrangeFaces(n, cube)!.isAsScanned, isTrue);
      final scan = misscan(n, cube, [2, 0, 1, 3, 5, 4], [1, 0, 2, 0, 3, 0]);
      final fixed = arrangeFaces(n, scan)!.apply(n, scan);
      expect(sameCube(n, fixed), sameCube(n, cube));
    }
  });
}
