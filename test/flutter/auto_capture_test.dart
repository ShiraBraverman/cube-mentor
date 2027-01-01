import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/cube/facelets.dart';
import 'package:cube_mentor/core/feedback/feedback_service.dart';
import 'package:cube_mentor/core/l10n/generated/app_localizations.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/vision/color_science.dart';
import 'package:cube_mentor/core/vision/scan_analyzer.dart';
import 'package:cube_mentor/features/scanner/camera/auto_capture.dart';
import 'package:cube_mentor/features/scanner/camera/camera_scan_view.dart';
import 'package:cube_mentor/features/scanner/camera/face_quad.dart';
import 'package:cube_mentor/features/scanner/camera/frame_sampler.dart';
import 'package:cube_mentor/features/scanner/model/face_arrangement.dart';
import 'package:cube_mentor/features/scanner/model/scan_session.dart';
import 'package:cube_mentor/features/scanner/scanner_screen.dart';
import 'package:cube_mentor/core/settings/locale_controller.dart';
import 'package:cube_mentor/features/scanner/widgets/mini_cube.dart';
import 'package:cube_mentor/features/scanner/widgets/scan_layout.dart';
import 'package:cube_mentor/features/scanner/widgets/capture_flash.dart';
import 'package:cube_mentor/features/scanner/widgets/same_face_warning.dart';
import 'package:cube_mentor/features/scanner/widgets/scan_hud.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'fake_cube_solver.dart';
import 'fake_scan_analyzer.dart';
import 'scanner_test.dart' show scrambledFacelets;
import 'test_app.dart';

const Size kPicture = Size(480, 640);
const Rgb kDesk = (r: 96, g: 88, b: 80);

/// A camera picture of one cube face: [colors] drawn over [grid]
/// (normalized), moved by [shift] cells, scaled and rotated (radians)
/// around its center. [gap] is the width of the dark line between two
/// stickers and [line] its color. [tilt] turns the face away from the
/// camera (radians) and [backdrop] paints what is behind it.
CameraFrame picture(
  int n,
  List<Rgb> colors,
  Rect grid, {
  Offset shift = Offset.zero,
  double scale = 1,
  double angle = 0,
  double gap = 0.1,
  Rgb line = (r: 22, g: 22, b: 24),
  double noise = 4,
  int seed = 1,
  Rgb? logo,
  double tilt = 0,
  Rgb Function(int x, int y)? backdrop,
}) {
  final w = kPicture.width.toInt(), h = kPicture.height.toInt();
  final bytes = Uint8List(w * h * 4);
  final rng = math.Random(seed);
  final center = Offset(grid.center.dx * w, grid.center.dy * h);
  final cell = grid.width * w / n;
  final cosA = math.cos(-angle), sinA = math.sin(-angle);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      final d = Offset(x + 0.5, y + 0.5) - center - shift * cell;
      var a = (d.dx * cosA - d.dy * sinA) / (cell * scale);
      var b = (d.dx * sinA + d.dy * cosA) / (cell * scale);
      if (tilt != 0) {
        // Seen from five face widths away.
        final far = 5.0 * n, s = math.sin(tilt), c = math.cos(tilt);
        a = far * a / (far * c - a * s);
        b = b * (far + a * s) / far;
      }
      final u = a + n / 2, v = b + n / 2;
      var c = backdrop?.call(x, y) ?? kDesk;
      if (u >= 0 && v >= 0 && u < n && v < n) {
        final fu = u - u.floor(), fv = v - v.floor();
        final edge = math.min(math.min(fu, 1 - fu), math.min(fv, 1 - fv));
        c = edge < gap / 2 ? line : colors[v.floor() * n + u.floor()];
        if (logo != null &&
            (u - n / 2).abs() < 0.25 &&
            (v - n / 2).abs() < 0.16) {
          c = logo;
        }
      }
      int px(int value) =>
          (value + (rng.nextDouble() - 0.5) * 2 * noise).round().clamp(0, 255);
      final i = (y * w + x) * 4;
      bytes[i] = px(c.b);
      bytes[i + 1] = px(c.g);
      bytes[i + 2] = px(c.r);
      bytes[i + 3] = 255;
    }
  }
  return CameraFrame(
    width: w,
    height: h,
    format: FrameFormat.bgra8888,
    planes: [FramePlane(bytes: bytes, rowStride: w * 4, pixelStride: 4)],
  );
}

const _grid = Rect.fromLTWH(0.14, 0.23, 0.72, 0.54);

bool fits(int n, CameraFrame frame) {
  final cells = sampleGrid(frame, n, _grid, sensorOrientation: 0);
  return assessFaceFit(frame, n, _grid, cells, sensorOrientation: 0).fits(n);
}

/// Realistic (not fully saturated) sticker colors under room light.
const Map<StickerColor, Rgb> kSeen = {
  StickerColor.white: (r: 205, g: 208, b: 210),
  StickerColor.yellow: (r: 214, g: 190, b: 40),
  StickerColor.green: (r: 30, g: 140, b: 75),
  StickerColor.blue: (r: 25, g: 70, b: 150),
  StickerColor.red: (r: 165, g: 30, b: 45),
  StickerColor.orange: (r: 220, g: 105, b: 30),
};

List<Rgb> mixedFace(int n, int seed) {
  final rng = math.Random(seed);
  return [
    for (var i = 0; i < n * n; i++) kSeen.values.elementAt(rng.nextInt(6)),
  ];
}

/// One face of a scrambled cube as the camera sees it.
List<Rgb> seenFace(String facelets, int size, int face) => [
  for (var i = face * size * size; i < (face + 1) * size * size; i++)
    kSeen[stickerColorOf(facelets[i])]!,
];

List<Rgb> plain(int n, Rgb color) => List.filled(n * n, color);

/// Classifies the colors of [kSeen] by the nearest one.
class _SeenAnalyzer extends FakeScanAnalyzer {
  @override
  ScanAnalysis classify(int size, List<Rgb> stickers) {
    String nearest(Rgb c) => stickerLetter(
      kSeen.entries
          .reduce(
            (a, b) =>
                labDistance(labOf(a.value), labOf(c)) <
                    labDistance(labOf(b.value), labOf(c))
                ? a
                : b,
          )
          .key,
    );
    final facelets = stickers.map(nearest).join();
    return ScanAnalysis(
      issue: validate(size, facelets).issue,
      facelets: facelets,
      confidence: List.filled(facelets.length, 0.9),
    );
  }
}

class RecordingPlayer implements SoundPlayer {
  final List<FeedbackCue> played = [];

  @override
  void play(FeedbackCue cue) => played.add(cue);

  @override
  void dispose() {}
}

void main() {
  group('face fit', () {
    test('every cube size fits, a little off the grid or tilted too', () {
      for (var n = 2; n <= 6; n++) {
        for (var seed = 0; seed < 3; seed++) {
          final colors = mixedFace(n, seed);
          expect(fits(n, picture(n, colors, _grid)), isTrue, reason: '$n');
          expect(
            fits(
              n,
              picture(
                n,
                colors,
                _grid,
                shift: const Offset(0.12, -0.1),
                angle: 0.03,
                scale: 1.02,
              ),
            ),
            isTrue,
            reason: '$n shifted',
          );
        }
      }
    });

    test('a face of one color fits, also with thin stickerless gaps', () {
      for (final MapEntry(key: name, value: c) in kSeen.entries) {
        expect(
          fits(3, picture(3, plain(3, c), _grid)),
          isTrue,
          reason: '$name',
        );
        final groove = (
          r: (c.r * 0.55).round(),
          g: (c.g * 0.55).round(),
          b: (c.b * 0.55).round(),
        );
        for (final n in [2, 3, 4, 5, 6]) {
          expect(
            fits(n, picture(n, plain(n, c), _grid, gap: 0.05, line: groove)),
            isTrue,
            reason: '$name stickerless $n',
          );
        }
      }
    });

    test('a logo on the white center does not get in the way', () {
      final colors = mixedFace(3, 5)..[4] = kSeen[StickerColor.white]!;
      const blue = (r: 40, g: 60, b: 160);
      expect(fits(3, picture(3, colors, _grid, logo: blue)), isTrue);
    });

    test('a wall, a cube off the grid, too small or turning is refused', () {
      for (final c in [
        kDesk,
        kSeen[StickerColor.white]!,
        (r: 200, g: 60, b: 50),
      ]) {
        expect(
          fits(3, picture(3, plain(3, c), _grid, gap: 0, noise: 12)),
          isFalse,
          reason: 'plain wall $c',
        );
      }
      for (var n = 2; n <= 6; n++) {
        final colors = mixedFace(n, 9);
        expect(
          fits(n, picture(n, colors, _grid, shift: const Offset(0.5, 0))),
          isFalse,
          reason: '$n between cells',
        );
        expect(
          fits(n, picture(n, colors, _grid, scale: 0.6)),
          isFalse,
          reason: '$n too small',
        );
        expect(
          fits(n, picture(n, colors, _grid, angle: math.pi / 4)),
          isFalse,
          reason: '$n turned',
        );
      }
    });
  });

  group('detector', () {
    late AutoCaptureDetector detector;
    late int frame;
    setUp(() {
      detector = AutoCaptureDetector();
      frame = 0;
    });

    AutoCaptureReading feed(
      List<Rgb> cells, {
      bool fits = true,
      bool light = true,
      bool paused = false,
      Iterable<List<Rgb>> known = const [],
    }) => detector.add(
      cells: cells,
      fits: fits,
      goodLight: light,
      now: const Duration(milliseconds: 110) * frame++,
      known: known,
      paused: paused,
    );

    /// Frames until a capture, or null within 30 frames.
    int? framesToCapture(AutoCaptureReading Function() next) {
      for (var i = 1; i <= 30; i++) {
        if (next().phase == AutoCapturePhase.captured) return i;
      }
      return null;
    }

    test('captures after a short steady hold, with rising progress', () {
      final face = mixedFace(3, 1);
      var last = -1.0;
      AutoCaptureReading reading;
      do {
        reading = feed(face);
        expect(reading.progress, greaterThanOrEqualTo(last));
        last = reading.progress;
      } while (reading.phase == AutoCapturePhase.holding);
      expect(reading.phase, AutoCapturePhase.captured);
      expect(reading.colors, face);
      expect(frame, inInclusiveRange(6, 10));
    });

    test('moving, bad light and an empty grid never capture', () {
      final a = mixedFace(3, 1), b = mixedFace(3, 2);
      expect(framesToCapture(() => feed(frame.isEven ? a : b)), isNull);
      expect(framesToCapture(() => feed(a, light: false)), isNull);
      expect(framesToCapture(() => feed(a, fits: false)), isNull);
      expect(framesToCapture(() => feed(a, paused: true)), isNull);
    });

    test('one bad frame is forgiven, two start the hold over', () {
      final face = mixedFace(3, 1);
      for (var i = 0; i < 4; i++) {
        feed(face);
      }
      expect(feed(face, fits: false).progress, greaterThan(0));
      expect(framesToCapture(() => feed(face)), lessThanOrEqualTo(4));
      feed(face);
      feed(face, fits: false);
      expect(feed(face, fits: false).phase, AutoCapturePhase.searching);
    });

    test('the face just captured is not taken again until it moved', () {
      final first = mixedFace(3, 1), second = mixedFace(3, 2);
      detector.nextFace(captured: first);
      expect(detector.moved, isFalse);
      expect(feed(first).phase, AutoCapturePhase.sameFace);
      // One reflection does not make it a new face.
      final glint = [...first]..[0] = (r: 240, g: 240, b: 240);
      expect(framesToCapture(() => feed(glint)), isNull);
      // Moved away and back: still the same face.
      feed(first, fits: false);
      feed(first, fits: false);
      expect(detector.moved, isTrue);
      expect(framesToCapture(() => feed(first, known: [first])), isNull);
      expect(framesToCapture(() => feed(second, known: [first])), isNotNull);
    });
  });

  test('detector: a jump in place starts the hold over', () {
    final detector = AutoCaptureDetector();
    final face = mixedFace(3, 1);
    AutoCaptureReading at(int frame, double x) => detector.add(
      cells: face,
      fits: true,
      goodLight: true,
      now: const Duration(milliseconds: 110) * frame,
      place: FaceQuad.rect(Rect.fromLTWH(x, 0.2, 0.5, 0.4)),
    );
    for (var i = 0; i < 6; i++) {
      at(i, 0.2 + 0.01 * i);
    }
    // A shaky hand is fine, a jump is not.
    expect(at(6, 0.27).progress, greaterThan(0.8));
    expect(at(7, 0.4).progress, 0);
    expect(at(8, 0.4).phase, AutoCapturePhase.holding);
  });

  test('detector: a scanned face is known when shown turned', () {
    final face = [for (final c in mixedFace(3, 1)) labOf(c)];
    var turned = face;
    for (var t = 0; t < 4; t++) {
      expect(AutoCaptureDetector.sameFaceTurned(turned, face), isTrue);
      turned = [
        for (final i in const [6, 3, 0, 7, 4, 1, 8, 5, 2]) turned[i],
      ];
    }
    final other = [for (final c in mixedFace(3, 2)) labOf(c)];
    expect(AutoCaptureDetector.sameFaceTurned(other, face), isFalse);
  });

  group('hands-free scan', () {
    late StreamController<({CameraFrame frame, Duration at})> camera;
    late RecordingPlayer sounds;
    late ProviderContainer scope;
    late Duration at;
    setUp(() {
      camera = StreamController.broadcast(sync: true);
      sounds = RecordingPlayer();
      at = Duration.zero;
    });
    tearDown(() => camera.close());

    Future<void> open(
      WidgetTester tester,
      int size, {
      String locale = 'en',
    }) async {
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            scanAnalyzerProvider.overrideWithValue(_SeenAnalyzer()),
            cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
            soundPlayerProvider.overrideWithValue(sounds),
          ],
          child: testApp(
            ScannerScreen(
              size: size,
              cameraOverride: true,
              feed: ScanFeed(frames: camera.stream, preview: kPicture),
            ),
            locale: Locale(locale),
          ),
        ),
      );
      await tester.pump();
      scope = ProviderScope.containerOf(
        tester.element(find.byType(ScannerScreen)),
      );
    }

    ScanSession session(int size) => scope.read(scanSessionProvider(size));

    /// The picture pixels under the grid on screen.
    Rect gridNow(WidgetTester tester) => previewGridRect(
      viewport: tester.getSize(find.byType(ScannerScreen)),
      grid: tester.getRect(find.byType(ScanGridOverlay)),
      preview: kPicture,
    );

    Future<void> show(
      WidgetTester tester,
      CameraFrame Function() frame, {
      required int frames,
      bool Function()? until,
    }) async {
      final picture = frame();
      for (var i = 0; i < frames; i++) {
        if (until?.call() ?? false) return;
        at += const Duration(milliseconds: 110);
        camera.add((frame: picture, at: at));
        await tester.pump(const Duration(milliseconds: 110));
      }
    }

    for (final (size, locale) in [
      (2, 'en'),
      (2, 'ur'),
      (3, 'en'),
      (3, 'he'),
      (4, 'en'),
      (4, 'ar'),
      (5, 'en'),
      (6, 'en'),
      (6, 'he'),
    ]) {
      testWidgets('all six faces of a $size×$size, no tap ($locale)', (
        tester,
      ) async {
        await open(tester, size, locale: locale);
        final l10n = lookupAppLocalizations(Locale(locale));
        final truth = scrambledFacelets(size, 6);
        for (var k = 0; k < 6; k++) {
          final face = kScanOrder[k];
          expect(session(size).face, face);
          final colors = seenFace(truth, size, face);
          final grid = gridNow(tester);
          await show(
            tester,
            () => picture(size, colors, grid, shift: const Offset(0.06, 0.05)),
            frames: 60,
            until: () => session(size).samples.length > k,
          );
          expect(session(size).samples.length, k + 1, reason: 'face $k');
          expect(sounds.played, List.filled(k + 1, FeedbackCue.capture));
          if (k == 5) break;
          await tester.pump();
          // A check mark on the picture, which stays in view and live.
          expect(find.byType(CaptureFlash), findsOneWidget);
          expect(find.text(l10n.scanCaptured), findsOneWidget);
          expect(find.byType(ScanGridOverlay), findsOneWidget);
          // The bar on top moved on: count, check marks, next turn.
          expect(find.text('${k + 1}/6'), findsOneWidget);
          expect(
            find.descendant(
              of: find.byType(ScanHud),
              matching: find.byIcon(Icons.check_rounded),
            ),
            findsNWidgets(k + 1),
          );
          expect(
            find.byKey(ValueKey(k == 4 ? 'scan-turn-flip' : 'scan-turn-0')),
            findsOneWidget,
          );
          expect(
            find.byKey(const ValueKey('scan-turn-1')),
            k == 3 ? findsOneWidget : findsNothing,
          );
          final guide = tester.widget<MiniCube>(find.byType(MiniCube));
          expect(guide.loop, isTrue);
          expect(
            guide.stickers.where((c) => c != null).length,
            (k + 1) * size * size,
          );
          // Holding the same face in view: no second capture, and the
          // warning does not come up while the turn is being read.
          final same = gridNow(tester);
          await show(tester, () => picture(size, colors, same), frames: 15);
          expect(session(size).samples.length, k + 1);
          expect(find.byType(CaptureFlash), findsNothing);
          expect(find.byKey(const ValueKey('scan-same-face')), findsNothing);
          await show(tester, () => picture(size, colors, same), frames: 12);
          expect(session(size).samples.length, k + 1);
          expect(find.byKey(const ValueKey('scan-same-face')), findsOneWidget);
          // The cube turns: nothing in the grid for a moment.
          await show(
            tester,
            () => picture(size, colors, same, angle: math.pi / 4),
            frames: 4,
          );
          expect(tester.takeException(), isNull);
        }
        expect(session(size).phase, ScanPhase.review);
        // The last check mark is seen before the colors open.
        await tester.pump();
        expect(find.text('6/6'), findsOneWidget);
        expect(find.byType(CaptureFlash), findsOneWidget);
        expect(find.byType(CameraScanView), findsOneWidget);
        await tester.pump(const Duration(milliseconds: 800));
        await tester.pump();
        expect(find.byType(CameraScanView), findsNothing);
        final saved = session(size);
        for (final face in kScanOrder) {
          final want = seenFace(truth, size, face);
          for (var i = 0; i < want.length; i++) {
            final got = saved.samples[face]![i];
            expect((got.r - want[i].r).abs(), lessThan(8));
            expect((got.g - want[i].g).abs(), lessThan(8));
            expect((got.b - want[i].b).abs(), lessThan(8));
          }
        }
        await tester.pump(const Duration(seconds: 2));
      });
    }

    testWidgets('a face away from the grid is outlined and captured', (
      tester,
    ) async {
      await open(tester, 3);
      final colors = seenFace(scrambledFacelets(3, 6), 3, kFaceF);
      final grid = gridNow(tester);
      CameraFrame view() => picture(
        3,
        colors,
        grid,
        shift: const Offset(-0.35, 0.5),
        scale: 0.75,
        angle: 0.25,
        tilt: 0.2,
      );
      await show(tester, view, frames: 4);
      expect(session(3).samples, isEmpty);
      final outline = find.byKey(const ValueKey('scan-found-face'));
      expect(outline, findsOneWidget);
      expect(find.byKey(const ValueKey('scan-hold-still')), findsOneWidget);
      // The outline sits on the cube, not on the grid.
      final overlay = tester.widget<FoundFaceOverlay>(outline);
      final want = Offset(
        grid.center.dx - 0.35 * grid.width / 3,
        grid.center.dy + 0.5 * grid.height / 3,
      );
      expect((overlay.face.center - want).distance, lessThan(0.02));
      expect(overlay.hold, greaterThan(0));
      expect(
        tester.widget<ScanGridOverlay>(find.byType(ScanGridOverlay)).faded,
        isTrue,
      );
      await show(
        tester,
        view,
        frames: 20,
        until: () => session(3).samples.isNotEmpty,
      );
      expect(sounds.played, [FeedbackCue.capture]);
      await tester.pump();
      // The check mark is on the cube, not on the grid.
      final flash = tester.widget<CaptureFlash>(find.byType(CaptureFlash));
      expect((flash.face.center - want).distance, lessThan(0.02));
      final got = session(3).samples[kFaceF]!;
      for (var i = 0; i < 9; i++) {
        expect(labDistance(labOf(got[i]), labOf(colors[i])), lessThan(8));
      }
      await tester.pump(const Duration(seconds: 2));
    });

    testWidgets('a face passing through the picture is not captured', (
      tester,
    ) async {
      await open(tester, 3);
      final colors = seenFace(scrambledFacelets(3, 6), 3, kFaceF);
      final grid = gridNow(tester);
      for (var k = 0; k < 16; k++) {
        // Back and forth, a sixth of the picture per step.
        final x = (k % 4 - 1.5).abs() - 0.5;
        await show(
          tester,
          () => picture(
            3,
            colors,
            grid,
            scale: 0.8,
            shift: Offset(k.isEven ? 0.6 : -0.6, 0.4 * x),
          ),
          frames: 1,
        );
        expect(find.byKey(const ValueKey('scan-found-face')), findsOneWidget);
      }
      expect(session(3).samples, isEmpty);
    });

    testWidgets('the shutter takes the outlined face', (tester) async {
      await open(tester, 3);
      final colors = seenFace(scrambledFacelets(3, 6), 3, kFaceF);
      final grid = gridNow(tester);
      await show(
        tester,
        () => picture(
          3,
          colors,
          grid,
          scale: 0.7,
          shift: const Offset(0.4, -0.5),
        ),
        frames: 3,
      );
      expect(session(3).samples, isEmpty);
      await tester.tap(find.byKey(const ValueKey('scan-capture')));
      await tester.pump();
      final got = session(3).samples[kFaceF]!;
      for (var i = 0; i < 9; i++) {
        expect(labDistance(labOf(got[i]), labOf(colors[i])), lessThan(8));
      }
      await tester.pump(const Duration(seconds: 2));
    });

    for (var size = 2; size <= 6; size++) {
      testWidgets(
        'hands free, loosely held, wrong order, turned: $size×$size',
        (tester) async {
          await open(tester, size);
          final truth = scrambledFacelets(size, 6);
          // Turned right instead of left, and the top held sideways.
          final shown = const FaceArrangement(
            [0, 4, 2, 3, 1, 5],
            [3, 0, 0, 0, 0, 0],
          ).apply(size, truth.split('')).join();
          final rng = math.Random(3);
          for (var k = 0; k < 6; k++) {
            final colors = seenFace(shown, size, kScanOrder[k]);
            final grid = gridNow(tester);
            await show(
              tester,
              () => picture(
                size,
                colors,
                grid,
                scale: 0.7 + 0.2 * rng.nextDouble(),
                // Up to a sixth of the face off, whole on the screen.
                shift:
                    Offset(rng.nextDouble() - 0.5, rng.nextDouble() - 0.5) *
                    (size / 3),
                angle: 0.5 * rng.nextDouble() - 0.25,
                seed: k,
              ),
              frames: 60,
              until: () => session(size).samples.length > k,
            );
            expect(session(size).samples.length, k + 1, reason: 'face $k');
            await tester.pump();
          }
          expect(session(size).phase, ScanPhase.review);
          final saved = session(size);
          expect(saved.isValid, isTrue);
          // The faces are where they belong, without asking the user.
          for (final face in kScanOrder) {
            final want = seenFace(truth, size, face);
            for (var i = 0; i < size * size; i++) {
              expect(
                labDistance(labOf(saved.samples[face]![i]), labOf(want[i])),
                lessThan(8),
              );
            }
          }
          await tester.pump(const Duration(seconds: 2));
        },
      );
    }

    for (var size = 2; size <= 6; size++) {
      testWidgets('a solved $size×$size scans hands free', (tester) async {
        await open(tester, size);
        final solved = CubeState.solved(size).toFacelets();
        for (var k = 0; k < 6; k++) {
          final colors = seenFace(solved, size, kScanOrder[k]);
          final grid = gridNow(tester);
          await show(
            tester,
            () => picture(size, colors, grid, scale: 0.9, seed: k),
            frames: 40,
            until: () => session(size).samples.length > k,
          );
          expect(session(size).samples.length, k + 1, reason: 'face $k');
          await tester.pump();
        }
        expect(session(size).phase, ScanPhase.review);
        expect(session(size).isValid, isTrue);
        await tester.pump(const Duration(seconds: 2));
      });
    }

    testWidgets('the turn arrow points the physical way in RTL too', (
      tester,
    ) async {
      for (final locale in ['en', 'ar']) {
        await open(tester, 3, locale: locale);
        final controller = scope.read(scanSessionProvider(3).notifier)
          ..restart();
        await tester.pump();
        controller.capture(seenFace(scrambledFacelets(3, 6), 3, kFaceF));
        await tester.pump();
        final icon = find.descendant(
          of: find.byKey(const ValueKey('scan-turn-0')),
          matching: find.byIcon(Icons.arrow_back_rounded),
        );
        expect(icon, findsOneWidget);
        expect(Directionality.of(tester.element(icon)), TextDirection.ltr);
        await tester.pumpWidget(const SizedBox());
      }
    });

    testWidgets('the next face is taken right after the turn', (tester) async {
      await open(tester, 3);
      final truth = scrambledFacelets(3, 6);
      final front = seenFace(truth, 3, kFaceF);
      final right = seenFace(truth, 3, kFaceR);
      final grid = gridNow(tester);
      await show(
        tester,
        () => picture(3, front, grid),
        frames: 20,
        until: () => session(3).samples.isNotEmpty,
      );
      // Nothing to wait for or to tap away: two frames of turning, then the
      // next face is held and taken within about a second.
      await show(
        tester,
        () => picture(3, front, grid, angle: math.pi / 4),
        frames: 2,
      );
      await show(tester, () => picture(3, right, grid), frames: 3);
      // Seen: it is painted onto the guide, which stops turning.
      final guide = tester.widget<MiniCube>(find.byType(MiniCube));
      expect(guide.loop, isFalse);
      expect(guide.stickers.skip(9 * kFaceR).take(9), everyElement(isNotNull));
      await show(tester, () => picture(3, right, grid), frames: 7);
      expect(session(3).samples.length, 2);
      await tester.pump(const Duration(seconds: 2));
    });

    testWidgets('the bar fits a small phone in every language', (tester) async {
      tester.view.physicalSize = const Size(720, 1280);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      final truth = scrambledFacelets(3, 6);
      ScanSession turned(int from, int to) => ScanSession(
        size: 3,
        phase: ScanPhase.capture,
        face: to,
        turnFrom: from,
        samples: {
          for (final face in kScanOrder.take(kScanOrder.indexOf(to)))
            face: seenFace(truth, 3, face),
        },
      );
      for (final language in kAppLanguages) {
        final grids = <Rect>{};
        // One turn, two turns and the flip.
        for (final session in [
          turned(kFaceF, kFaceR),
          turned(kFaceL, kFaceU),
          turned(kFaceU, kFaceD),
        ]) {
          await tester.pumpWidget(
            testApp(
              Scaffold(
                body: ScanLayout(
                  background: const SizedBox(),
                  header: ScanHud(
                    session: session,
                    showBack: true,
                    torch: const IconButton(
                      onPressed: null,
                      icon: Icon(Icons.flashlight_on_rounded),
                    ),
                    onFaceTap: (_) {},
                  ),
                  footer: ScanCaptureFooter(
                    session: session,
                    shutter: const SizedBox.square(dimension: 84),
                    onManual: () {},
                  ),
                  grid: const ScanGridOverlay(n: 3, colors: null, hold: 0.5),
                  tip: const ScanStatusPill(status: ScanStatus.holdStill),
                ),
              ),
              locale: language.locale,
            ),
          );
          await tester.pump(const Duration(milliseconds: 300));
          expect(tester.takeException(), isNull, reason: language.tag);
          final hud = tester.getRect(find.byType(ScanHud));
          // Less than a quarter of the screen, and a full-size grid.
          expect(hud.height, lessThan(160), reason: language.tag);
          final grid = tester.getRect(find.byType(ScanGridOverlay));
          expect(grid.width, closeTo(0.72 * 360, 1), reason: language.tag);
          expect(grid.top, greaterThanOrEqualTo(hud.bottom));
          grids.add(grid);
          for (final face in kScanOrder) {
            final badge = tester.getRect(
              find.byKey(ValueKey('scan-badge-$face')),
            );
            expect(hud.contains(badge.topLeft), isTrue);
            expect(badge.width, greaterThan(16), reason: language.tag);
          }
          // Readable words beside the arrow, whatever the script.
          for (final turn in scanTurnPrompts(session.turnFrom, session.face)) {
            final words = turnPromptOf(
              lookupAppLocalizations(language.locale),
              turn,
            ).$2;
            final text = find.descendant(
              of: find.byType(ScanHud),
              matching: find.text(words),
            );
            final shrunk =
                tester.getRect(text).height / tester.getSize(text).height;
            // The test font is about twice as wide as the real ones.
            expect(shrunk, greaterThan(0.4), reason: '${language.tag} $words');
          }
        }
        // The picture under the bar does not jump from face to face.
        expect(grids, hasLength(1), reason: language.tag);
      }
    });

    testWidgets('a scanned face gets the warning, a new one clears it', (
      tester,
    ) async {
      await open(tester, 3);
      final truth = scrambledFacelets(3, 6);
      final front = seenFace(truth, 3, kFaceF);
      final right = seenFace(truth, 3, kFaceR);
      final grid = gridNow(tester);
      final pill = find.byKey(const ValueKey('scan-same-face'));
      final frame = find.byKey(const ValueKey('scan-same-face-frame'));
      await show(
        tester,
        () => picture(3, front, grid),
        frames: 20,
        until: () => session(3).samples.isNotEmpty,
      );
      // Away from the grid, so the frame has to follow the cube.
      CameraFrame again() =>
          picture(3, front, grid, scale: 0.8, shift: const Offset(0.3, 0.4));
      await show(tester, again, frames: 24);
      final before = tester.getRect(find.byType(ScanGridOverlay));
      await show(tester, again, frames: 6);
      expect(pill, findsOneWidget);
      expect(frame, findsOneWidget);
      // Nothing moved for it, and no modal came up.
      expect(tester.getRect(find.byType(ScanGridOverlay)), before);
      expect(find.byType(ModalBarrier).hitTestable(), findsNothing);
      final face = tester.widget<SameFaceFrame>(frame).face;
      final want = Offset(
        grid.center.dx + 0.3 * grid.width / 3,
        grid.center.dy + 0.4 * grid.height / 3,
      );
      expect((face.center - want).distance, lessThan(0.02));
      // One blurred frame (nothing recognized) does not make it blink.
      final blurred = picture(3, List.filled(9, kDesk), grid, line: kDesk);
      await show(tester, () => blurred, frames: 1);
      expect(pill, findsOneWidget);
      await show(tester, again, frames: 1);
      expect(pill, findsOneWidget);
      // The next face: gone with its first frame, no fade, and captured.
      await show(tester, () => picture(3, right, grid), frames: 1);
      expect(pill, findsNothing);
      expect(frame, findsNothing);
      await show(
        tester,
        () => picture(3, right, grid),
        frames: 12,
        until: () => session(3).samples.length == 2,
      );
      expect(session(3).samples.length, 2);
      await tester.pump(const Duration(seconds: 2));
    });

    testWidgets('the scanned-face warning fits small phones everywhere', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final session = ScanSession(
        size: 3,
        phase: ScanPhase.capture,
        face: kFaceR,
        turnFrom: kFaceF,
        samples: {kFaceF: seenFace(scrambledFacelets(3, 6), 3, kFaceF)},
      );
      for (final screen in const [Size(360, 640), Size(360, 780)]) {
        tester.view.physicalSize = screen;
        for (final language in kAppLanguages) {
          Rect? grid;
          for (final warn in [false, true]) {
            await tester.pumpWidget(
              testApp(
                Scaffold(
                  // The banner.
                  bottomNavigationBar: const SizedBox(height: 60),
                  body: ScanLayout(
                    background: const SizedBox(),
                    header: ScanHud(
                      session: session,
                      showBack: true,
                      torch: const IconButton(
                        onPressed: null,
                        icon: Icon(Icons.flashlight_on_rounded),
                      ),
                      onFaceTap: (_) {},
                    ),
                    footer: ScanCaptureFooter(
                      session: session,
                      shutter: const SizedBox.square(dimension: 64),
                      onManual: () {},
                    ),
                    grid: const ScanGridOverlay(n: 3, colors: null),
                    tip: const ScanPreviewBadge(),
                    warning: warn ? const SameFaceWarning() : null,
                  ),
                ),
                locale: language.locale,
              ),
            );
            await tester.pump(const Duration(milliseconds: 300));
            final why = '${language.tag} $screen';
            expect(tester.takeException(), isNull, reason: why);
            final now = tester.getRect(find.byType(ScanGridOverlay));
            expect(grid ?? now, now, reason: why);
            grid = now;
          }
          final why = '${language.tag} $screen';
          final pill = tester.getRect(find.byType(SameFaceWarning));
          final hud = tester.getRect(find.byType(ScanHud));
          final footer = tester.getRect(find.byType(ScanCaptureFooter));
          expect(pill.top, greaterThan(hud.bottom), reason: why);
          expect(pill.bottom, lessThan(footer.top), reason: why);
          expect(pill.left, greaterThanOrEqualTo(12), reason: why);
          expect(pill.right, lessThanOrEqualTo(348), reason: why);
          expect(pill.center.dx, closeTo(180, 0.5), reason: why);
          // At most the top row of stickers is under it.
          expect(pill.bottom, lessThan(grid!.top + grid.height / 3));
          // The whole text, in letters twice as wide as the real ones.
          final text = tester.renderObject<RenderParagraph>(
            find.descendant(
              of: find.byType(SameFaceWarning),
              matching: find.byWidgetPredicate(
                (w) =>
                    w is RichText &&
                    w.text.toPlainText() ==
                        lookupAppLocalizations(language.locale).scanSameFace,
              ),
            ),
          );
          expect(text.didExceedMaxLines, isFalse, reason: why);
        }
      }
    });

    testWidgets('the shutter still works, but not twice in a row', (
      tester,
    ) async {
      await open(tester, 3);
      final colors = seenFace(scrambledFacelets(3, 6), 3, kFaceF);
      final grid = gridNow(tester);
      // A lamp reflected on the center: never captured by itself.
      await show(
        tester,
        () => picture(3, colors, grid, logo: (r: 255, g: 255, b: 255)),
        frames: 25,
      );
      expect(session(3).samples, isEmpty);
      final shutter = find.byKey(const ValueKey('scan-capture'));
      await tester.tap(shutter);
      await tester.pump();
      expect(session(3).samples.length, 1);
      expect(sounds.played, [FeedbackCue.capture]);
      expect(find.byType(CaptureFlash), findsOneWidget);
      await show(tester, () => picture(3, colors, grid), frames: 2);
      await tester.tap(shutter);
      await tester.pump();
      expect(session(3).samples.length, 1);
      // The shutter is back after a moment.
      // The header is shorter now, so the grid has moved a little.
      final lined = gridNow(tester);
      await show(tester, () => picture(3, colors, lined), frames: 28);
      expect(session(3).samples.length, 1);
      expect(find.byKey(const ValueKey('scan-same-face')), findsOneWidget);
      await tester.tap(shutter);
      await tester.pump();
      expect(session(3).samples.length, 2);
      await tester.pump(const Duration(seconds: 2));
    });

    testWidgets('a rescan waits for the right face', (tester) async {
      await open(tester, 3);
      final truth = scrambledFacelets(3, 6);
      final controller = scope.read(scanSessionProvider(3).notifier);
      for (final face in kScanOrder) {
        controller.capture(seenFace(truth, 3, face));
      }
      controller.rescanFace(kFaceB);
      await tester.pump();
      expect(find.byKey(const ValueKey('scan-turn-0')), findsNothing);
      final grid = gridNow(tester);
      // The front is in view: known already, so it is not taken for B.
      final front = seenFace(truth, 3, kFaceF);
      await show(tester, () => picture(3, front, grid), frames: 20);
      expect(session(3).phase, ScanPhase.capture);
      expect(find.byKey(const ValueKey('scan-same-face')), findsOneWidget);
      final back = seenFace(truth, 3, kFaceB);
      await show(
        tester,
        () => picture(3, back, grid),
        frames: 20,
        until: () => session(3).phase == ScanPhase.review,
      );
      expect(session(3).phase, ScanPhase.review);
      await tester.pump(const Duration(seconds: 2));
    });
  });
}
