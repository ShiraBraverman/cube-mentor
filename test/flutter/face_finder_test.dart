import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/vision/color_science.dart';
import 'package:cube_mentor/features/scanner/camera/face_finder.dart';
import 'package:cube_mentor/features/scanner/camera/frame_sampler.dart';
import 'package:flutter_test/flutter_test.dart';

import 'auto_capture_test.dart' show kDesk, kSeen, mixedFace, picture;

const _grid = Rect.fromLTWH(0.14, 0.23, 0.72, 0.54);

/// The face was found and every cell has the color of its own sticker.
bool _reads(FoundFace? found, List<Rgb> colors) {
  if (found == null || found.cells.length != colors.length) return false;
  for (var i = 0; i < colors.length; i++) {
    if (labDistance(labOf(found.cells[i].color), labOf(colors[i])) > 8) {
      return false;
    }
  }
  return true;
}

/// [upright] as an Android camera delivers it: YUV 4:2:0, with the sensor
/// turned by [rotation] against the screen.
CameraFrame sensorYuv(CameraFrame upright, int rotation, {bool nv21 = false}) {
  final turned = rotation % 180 != 0;
  final w = turned ? upright.height : upright.width;
  final h = turned ? upright.width : upright.height;
  final luma = Uint8List(w * h);
  final u = Uint8List(w * h ~/ 4), v = Uint8List(w * h ~/ 4);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      final sx = (x + 0.5) / w, sy = (y + 0.5) / h;
      final p = switch (rotation) {
        90 => Offset(1 - sy, sx),
        180 => Offset(1 - sx, 1 - sy),
        270 => Offset(sy, 1 - sx),
        _ => Offset(sx, sy),
      };
      final c = upright.pixel(
        (p.dx * upright.width).floor(),
        (p.dy * upright.height).floor(),
      );
      final l = 0.299 * c.r + 0.587 * c.g + 0.114 * c.b;
      luma[y * w + x] = l.round();
      if (x.isEven && y.isEven) {
        final i = (y ~/ 2) * (w ~/ 2) + x ~/ 2;
        u[i] = (128 + (c.b - l) / 1.772).round().clamp(0, 255);
        v[i] = (128 + (c.r - l) / 1.402).round().clamp(0, 255);
      }
    }
  }
  return CameraFrame(
    width: w,
    height: h,
    format: nv21 ? FrameFormat.nv21 : FrameFormat.yuv420,
    planes: [
      FramePlane(bytes: luma, rowStride: w),
      if (nv21)
        FramePlane(
          bytes: Uint8List.fromList([
            for (var i = 0; i < u.length; i++) ...[v[i], u[i]],
          ]),
          rowStride: w,
          pixelStride: 2,
        )
      else ...[
        FramePlane(bytes: u, rowStride: w ~/ 2),
        FramePlane(bytes: v, rowStride: w ~/ 2),
      ],
    ],
  );
}

/// [frame] as a phone camera sees it in a room: soft edges, light falling
/// off to one side and [level] of the full brightness.
CameraFrame roomLight(CameraFrame frame, {double level = 1, int blur = 2}) {
  final w = frame.width, h = frame.height;
  var from = Float64List.fromList([
    for (final b in frame.planes[0].bytes) b.toDouble(),
  ]);
  for (var round = 0; round < blur; round++) {
    final to = Float64List.fromList(from);
    for (var y = 1; y < h - 1; y++) {
      for (var i = (y * w + 1) * 4; i < (y * w + w - 1) * 4; i++) {
        to[i] =
            (2 * from[i] +
                from[i - 4] +
                from[i + 4] +
                from[i - 4 * w] +
                from[i + 4 * w]) /
            6;
      }
    }
    from = to;
  }
  return CameraFrame(
    width: w,
    height: h,
    format: frame.format,
    planes: [
      FramePlane(
        bytes: Uint8List.fromList([
          for (var i = 0; i < from.length; i++)
            (from[i] * level * (1 - 0.35 * (i ~/ 4 % w) / w)).round().clamp(
              0,
              255,
            ),
        ]),
        rowStride: w * 4,
      ),
    ],
  );
}

FoundFace? find(int n, CameraFrame frame, {int rotation = 0}) =>
    findFace(frame, n, sensorOrientation: rotation);

void main() {
  /// Runs [views] (each named) on several faces of every size; at least
  /// [share] of all pictures must be read, and none read wrong.
  void expectFound(
    String name,
    CameraFrame Function(int n, List<Rgb> colors, int seed) view, {
    double share = 0.95,
    List<int> sizes = const [2, 3, 4, 5, 6],
  }) {
    test(name, () {
      for (final n in sizes) {
        var read = 0;
        const faces = 6;
        for (var seed = 0; seed < faces; seed++) {
          final colors = mixedFace(n, seed + 100);
          final found = find(n, view(n, colors, seed));
          if (found == null) continue;
          expect(_reads(found, colors), isTrue, reason: '$name $n #$seed');
          read++;
        }
        // ignore: avoid_print
        print('$name, ${n}x$n: $read of $faces');
        expect(read / faces, greaterThanOrEqualTo(share), reason: '$n');
      }
    });
  }

  group('found', () {
    expectFound('in the grid', (n, c, s) => picture(n, c, _grid, seed: s));
    expectFound(
      'up and to the left',
      (n, c, s) => picture(
        n,
        c,
        _grid,
        scale: 0.8,
        shift: Offset(-0.22 * n, -0.3 * n),
        seed: s,
      ),
    );
    expectFound(
      'down and to the right',
      (n, c, s) => picture(
        n,
        c,
        _grid,
        scale: 0.75,
        shift: Offset(0.24 * n, 0.28 * n),
        seed: s,
      ),
    );
    expectFound(
      'a lot smaller than the grid',
      (n, c, s) => picture(n, c, _grid, scale: 0.6, seed: s),
    );
    // On a phone the grid is about half as wide as the camera picture.
    expectFound(
      'half as large as the grid on a phone',
      (n, c, s) => picture(
        n,
        c,
        _grid,
        scale: 0.38,
        shift: Offset(0.1 * n, 0.1 * n),
        seed: s,
      ),
      sizes: [2, 3, 4],
    );
    expectFound(
      'larger than the grid',
      (n, c, s) => picture(n, c, _grid, scale: 1.2, seed: s),
    );
    for (final angle in [-0.35, -0.2, 0.1, 0.4]) {
      expectFound(
        'turned by ${(angle * 180 / math.pi).round()} degrees',
        (n, c, s) => picture(n, c, _grid, angle: angle, scale: 0.85, seed: s),
      );
    }
    for (final tilt in [-0.4, 0.3]) {
      expectFound(
        'tilted away by ${(tilt * 180 / math.pi).round()} degrees',
        (n, c, s) => picture(n, c, _grid, tilt: tilt, scale: 0.9, seed: s),
      );
    }
    expectFound(
      'small, off center, turned and tilted at once',
      (n, c, s) => picture(
        n,
        c,
        _grid,
        scale: 0.75,
        shift: Offset(0.14 * n, -0.2 * n),
        angle: 0.2,
        tilt: 0.25,
        seed: s,
      ),
    );
    expectFound(
      'stickerless, with narrow gaps',
      (n, c, s) => picture(
        n,
        c,
        _grid,
        gap: 0.06,
        line: (r: 40, g: 40, b: 42),
        scale: 0.9,
        shift: Offset(0.08 * n, 0.1 * n),
        seed: s,
      ),
      sizes: [2, 3, 4],
      share: 0.8,
    );
    expectFound(
      'in front of a busy background',
      (n, c, s) => picture(
        n,
        c,
        _grid,
        scale: 0.8,
        shift: Offset(-0.1 * n, 0.15 * n),
        backdrop: (x, y) => (x ~/ 37 + y ~/ 23).isEven
            ? (r: 150, g: 120, b: 90)
            : (r: 70 + x % 60, g: 90, b: 110),
        seed: s,
      ),
    );

    test('in Android camera frames, however the sensor is turned', () {
      for (final rotation in [0, 90, 180, 270]) {
        for (final n in [2, 3, 5]) {
          final colors = mixedFace(n, 40 + n);
          final upright = picture(
            n,
            colors,
            _grid,
            scale: 0.8,
            shift: Offset(0.12 * n, -0.2 * n),
            angle: 0.15,
          );
          final frame = sensorYuv(upright, rotation, nv21: rotation == 90);
          expect(
            _reads(find(n, frame, rotation: rotation), colors),
            isTrue,
            reason: '$n at $rotation',
          );
        }
      }
    });

    test('a face of a single color', () {
      for (final MapEntry(key: name, value: c) in kSeen.entries) {
        final colors = List.filled(9, c);
        final frame = picture(
          3,
          colors,
          _grid,
          scale: 0.8,
          shift: const Offset(0.4, 0.5),
        );
        expect(_reads(find(3, frame), colors), isTrue, reason: '$name');
      }
    });

    test('with a logo on the white center', () {
      final colors = mixedFace(3, 5)..[4] = kSeen[StickerColor.white]!;
      final frame = picture(
        3,
        colors,
        _grid,
        scale: 0.85,
        shift: const Offset(-0.3, 0.3),
        logo: (r: 40, g: 60, b: 160),
      );
      expect(find(3, frame), isNotNull);
    });
  });

  test('found in soft, uneven and dim pictures', () {
    for (final (name, level, blur) in [
      ('soft and uneven', 1.0, 3),
      ('dim', 0.55, 2),
    ]) {
      for (var n = 2; n <= 6; n++) {
        var read = 0;
        for (var seed = 0; seed < 4; seed++) {
          final colors = mixedFace(n, seed + 60);
          final frame = roomLight(
            picture(
              n,
              colors,
              _grid,
              scale: 0.85,
              shift: Offset(0.1 * n, -0.1 * n),
              angle: 0.12,
              seed: seed,
            ),
            level: level,
            blur: blur,
          );
          final found = find(n, frame);
          if (found == null) continue;
          read++;
          // Right place: the face's own center.
          expect(
            (found.quad.center - const Offset(0.572, 0.446)).distance,
            lessThan(0.02),
          );
        }
        // ignore: avoid_print
        print('$name, ${n}x$n: $read of 4');
        // In the dim picture the far side has a third of the light: some
        // frames are missed and the next one, or the grid, has to do.
        expect(
          read,
          greaterThanOrEqualTo(level < 1 ? 1 : 3),
          reason: '$name $n',
        );
      }
    }
  });

  group('not taken', () {
    test('an empty desk, a wall or a busy background', () {
      final rng = math.Random(4);
      for (final backdrop in <Rgb Function(int, int)>[
        (_, _) => kDesk,
        (_, _) => kSeen[StickerColor.white]!,
        (x, y) => (x ~/ 37 + y ~/ 23).isEven ? kDesk : kSeen.values.first,
        (_, _) =>
            (r: rng.nextInt(256), g: rng.nextInt(256), b: rng.nextInt(256)),
        // Tiles from edge to edge.
        (x, y) => x % 60 < 6 || y % 60 < 6
            ? (r: 40, g: 40, b: 40)
            : (r: 200, g: 190, b: 180),
      ]) {
        for (final n in [2, 3, 4]) {
          final frame = picture(
            n,
            mixedFace(n, 1),
            _grid,
            scale: 0.0001,
            backdrop: backdrop,
          );
          expect(find(n, frame), isNull, reason: '$n');
        }
      }
    });

    test('a cube partly out of the picture or turned by 45 degrees', () {
      for (var n = 2; n <= 6; n++) {
        for (var seed = 0; seed < 4; seed++) {
          final colors = mixedFace(n, seed);
          expect(
            find(n, picture(n, colors, _grid, shift: Offset(0.45 * n, 0))),
            isNull,
            reason: '$n cut off',
          );
          expect(
            find(n, picture(n, colors, _grid, angle: math.pi / 4)),
            isNull,
            reason: '$n turned',
          );
        }
      }
    });

    test('a face half behind the screen edge', () {
      final frame = picture(
        3,
        mixedFace(3, 2),
        _grid,
        scale: 0.7,
        shift: const Offset(0, -0.9),
      );
      expect(find(3, frame), isNotNull);
      expect(
        findFace(
          frame,
          3,
          sensorOrientation: 0,
          visible: const Rect.fromLTRB(0, 0.3, 1, 1),
        ),
        isNull,
      );
    });

    test('a cube of another size', () {
      for (final (real, asked) in [(4, 3), (5, 3), (6, 4), (3, 2), (2, 3)]) {
        final colors = mixedFace(real, 8);
        expect(
          find(asked, picture(real, colors, _grid)),
          isNull,
          reason: '$real as $asked',
        );
      }
    });
  });

  test('is fast enough for every camera frame', () {
    for (var n = 2; n <= 6; n++) {
      final frames = [
        for (var s = 0; s < 4; s++)
          sensorYuv(
            picture(
              n,
              mixedFace(n, s),
              _grid,
              scale: 0.8,
              shift: Offset(0.1 * n, 0.1 * n),
              seed: s,
            ),
            90,
          ),
      ];
      final times = <int>[];
      for (var k = 0; k < 60; k++) {
        final clock = Stopwatch()..start();
        find(n, frames[k % 4], rotation: 90);
        times.add(clock.elapsedMicroseconds);
      }
      times.sort();
      // ignore: avoid_print
      print('${n}x$n: median ${times[30]} us, 90% ${times[54]} us');
      // Frames come every 110 ms.
      expect(times[30], lessThan(40000));
    }
  });
}
