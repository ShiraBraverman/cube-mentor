import 'dart:convert';
import 'dart:typed_data';

import 'package:cube_mentor/core/cube/color_scheme.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/l10n/generated/app_localizations.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/vision/color_science.dart';
import 'package:cube_mentor/core/vision/scan_analyzer.dart';
import 'package:cube_mentor/features/scanner/camera/camera_scan_view.dart';
import 'package:cube_mentor/features/scanner/camera/frame_sampler.dart';
import 'package:cube_mentor/features/scanner/model/face_neighbors.dart';
import 'package:cube_mentor/features/scanner/model/scan_report.dart';
import 'package:cube_mentor/features/scanner/model/scan_session.dart';
import 'package:cube_mentor/features/scanner/scanner_screen.dart';
import 'package:cube_mentor/features/scanner/widgets/scan_hud.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'fake_cube_solver.dart';
import 'fake_scan_analyzer.dart';
import 'scanner_test.dart' show faceSamples, scrambledFacelets;
import 'test_app.dart';

/// Keeps reports in memory instead of the app's support directory.
class MemoryReportStore implements ScanReportStore {
  final List<ScanReport> saved = [];

  @override
  Future<String> save(ScanReport report) async {
    saved.add(report);
    return 'memory://${saved.length}';
  }
}

/// Lets sheets, dialogs and scrolls finish (the net pulses forever, so
/// pumpAndSettle would never return).
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Scrolls [key] into view (the review scrolls on short phones), taps it.
Future<void> tapKey(WidgetTester tester, String key) async {
  final target = find.byKey(ValueKey(key));
  await tester.ensureVisible(target);
  await tester.pump();
  await tester.tap(target);
}

void main() {
  group('glare and white balance', () {
    CameraFrame frame(List<Rgb> pixels, int w, int h) {
      final bytes = Uint8List(w * h * 4);
      for (var i = 0; i < w * h; i++) {
        bytes
          ..[4 * i] = pixels[i].b
          ..[4 * i + 1] = pixels[i].g
          ..[4 * i + 2] = pixels[i].r
          ..[4 * i + 3] = 255;
      }
      return CameraFrame(
        width: w,
        height: h,
        format: FrameFormat.bgra8888,
        planes: [FramePlane(bytes: bytes, rowStride: w * 4)],
      );
    }

    test('specular pixels are left out of the sticker average', () {
      const red = (r: 183, g: 18, b: 52);
      const glare = (r: 255, g: 255, b: 255);
      // Left half of the frame is a highlight, right half the red sticker.
      const w = 40, h = 40;
      final pixels = [
        for (var y = 0; y < h; y++)
          for (var x = 0; x < w; x++) x < w / 2 ? glare : red,
      ];
      final cell = sampleGrid(
        frame(pixels, w, h),
        1,
        const Rect.fromLTWH(0, 0, 1, 1),
        sensorOrientation: 0,
      ).single;
      expect(cell.glare, greaterThan(0.3));
      // Still red, not washed out into pink.
      expect(cell.color, red);
      expect(nearestStickerColor(cell.color), StickerColor.red);
    });

    test('a cell made only of glare falls back to every pixel', () {
      const w = 8, h = 8;
      final cell = sampleGrid(
        frame(List.filled(w * h, (r: 255, g: 255, b: 255)), w, h),
        1,
        const Rect.fromLTWH(0, 0, 1, 1),
        sensorOrientation: 0,
      ).single;
      expect(cell.glare, 1.0);
      expect(cell.color, (r: 255, g: 255, b: 255));
    });

    test('warm indoor light: the preview balances back to the real colors', () {
      // A 2700K-ish bulb: linear-light gains per channel.
      const bulb = (r: 1.0, g: 0.66, b: 0.34);
      final shot = {
        for (final e in kReferenceStickerRgb.entries)
          e.key: applyWhiteBalance(e.value, bulb),
      };
      final balance = estimateWhiteBalance(shot.values)!;
      expect(balance.b, greaterThan(balance.r));
      for (final entry in shot.entries) {
        expect(
          nearestStickerColor(applyWhiteBalance(entry.value, balance)),
          entry.key,
          reason: entry.key.name,
        );
      }
      expect(
        previewColors(shot.values.toList(), balance: balance),
        shot.keys.toList(),
      );
    });

    test('no white sticker in view: no balance guess', () {
      expect(
        estimateWhiteBalance([
          kReferenceStickerRgb[StickerColor.red]!,
          kReferenceStickerRgb[StickerColor.yellow]!,
          kReferenceStickerRgb[StickerColor.orange]!,
        ]),
        isNull,
      );
    });
  });

  group('review helpers', () {
    test('the problem face holds the most flagged stickers', () {
      ScanSession session(
        List<int> invalid, [
        List<int> uncertain = const [],
      ]) => ScanSession(
        size: 3,
        phase: ScanPhase.review,
        face: kFaceF,
        analysis: ScanAnalysis(
          issue: ScanIssue.badColors,
          invalid: invalid,
          uncertain: uncertain,
        ),
      );
      // Two on R (9..17), one on U.
      expect(problemFace(session([10, 12, 3])), kFaceR);
      // Without flagged stickers, the uncertain ones decide.
      expect(problemFace(session(const [], [47])), kFaceB);
      expect(problemFace(session(const [])), isNull);
    });

    test('a scan report keeps the raw samples and what was made of them', () {
      final container = ProviderContainer(
        overrides: [scanAnalyzerProvider.overrideWithValue(FakeScanAnalyzer())],
      );
      addTearDown(container.dispose);
      final sub = container.listen(scanSessionProvider(2), (_, _) {});
      addTearDown(sub.close);
      final ctrl = container.read(scanSessionProvider(2).notifier);
      final truth = scrambledFacelets(2, 3);
      for (var i = 0; i < 6; i++) {
        ctrl.capture(
          faceSamples(truth, 2, container.read(scanSessionProvider(2)).face),
        );
      }
      final report = ScanReport(
        session: container.read(scanSessionProvider(2)),
        colorScheme: CubeColorScheme.japanese,
        createdAt: DateTime.utc(2026, 11, 29, 10),
      );
      final json = jsonDecode(report.encode()) as Map<String, dynamic>;
      expect(json['size'], 2);
      expect(json['colorScheme'], 'japanese');
      expect(json['createdAt'], '2026-11-29T10:00:00.000Z');
      final samples = json['samples'] as Map<String, dynamic>;
      expect(samples.keys.toSet(), {'U', 'R', 'F', 'D', 'L', 'B'});
      expect((samples['F'] as List).length, 4);
      expect(json['facelets'], truth);
      expect(json['issue'], 'none');
    });
  });

  group('scanner review screen', () {
    Future<ProviderContainer> pumpReview(
      WidgetTester tester, {
      required int size,
      required String truth,
      MemoryReportStore? store,
      bool sameFace = false,
    }) async {
      tester.view.physicalSize = const Size(360 * 3, 780 * 3);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            scanAnalyzerProvider.overrideWithValue(FakeScanAnalyzer()),
            cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
            scanReportStoreProvider.overrideWithValue(
              store ?? MemoryReportStore(),
            ),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ScannerScreen(size: size, cameraOverride: false),
          ),
        ),
      );
      await tester.pump();
      final container = ProviderScope.containerOf(
        tester.element(find.byType(ScannerScreen)),
      );
      final ctrl = container.read(scanSessionProvider(size).notifier)
        ..restart();
      for (var i = 0; i < 6; i++) {
        final face = container.read(scanSessionProvider(size)).face;
        ctrl.capture(faceSamples(truth, size, sameFace ? kFaceF : face));
      }
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      return container;
    }

    testWidgets('a bad sticker: rescan only its face, start over asks first', (
      tester,
    ) async {
      final truth = scrambledFacelets(3, 12);
      final container = await pumpReview(tester, size: 3, truth: truth);
      final ctrl = container.read(scanSessionProvider(3).notifier);
      // One wrong sticker on R breaks the color counts.
      ctrl.setSticker(
        10,
        truth[10] == 'W' ? StickerColor.yellow : StickerColor.white,
      );
      await tester.pump();
      expect(container.read(scanSessionProvider(3)).isValid, isFalse);
      final problem = problemFace(container.read(scanSessionProvider(3)));
      expect(problem, isNotNull);

      expect(
        find.byKey(const ValueKey('scan-status-rescan-face')),
        findsOneWidget,
      );
      // The rescan button names the face.
      final l10n = lookupAppLocalizations(const Locale('en'));
      expect(find.textContaining(faceName(l10n, problem!)), findsWidgets);
      // A warm, encouraging title instead of a cold error.
      expect(
        find.text("Didn't come out right? No worries, try scanning again"),
        findsOneWidget,
      );
      expect(find.text('Scan again'), findsOneWidget);

      // Start over: cancel keeps every scanned face.
      await tapKey(tester, 'scan-status-restart');
      await settle(tester);
      expect(find.byKey(const ValueKey('scan-restart-dialog')), findsOneWidget);
      await tapKey(tester, 'scan-restart-cancel');
      await settle(tester);
      expect(container.read(scanSessionProvider(3)).samples, hasLength(6));
      expect(container.read(scanSessionProvider(3)).phase, ScanPhase.review);

      // The main action rescans only the problem face.
      await tapKey(tester, 'scan-status-rescan-face');
      await tester.pump();
      final session = container.read(scanSessionProvider(3));
      expect(session.phase, ScanPhase.capture);
      expect(session.face, problem);
      expect(session.samples, hasLength(6));
      expect(tester.takeException(), isNull);
    });

    testWidgets('confirming start over wipes the scan', (tester) async {
      final container = await pumpReview(
        tester,
        size: 2,
        truth: scrambledFacelets(2, 13),
        sameFace: true,
      );
      expect(container.read(scanSessionProvider(2)).isValid, isFalse);
      await tapKey(tester, 'scan-status-restart');
      await settle(tester);
      await tapKey(tester, 'scan-restart-confirm');
      await settle(tester);
      final session = container.read(scanSessionProvider(2));
      expect(session.phase, ScanPhase.capture);
      expect(session.samples, isEmpty);
    });

    testWidgets('every size: a long-pressed face opens enlarged with its '
        'neighbours, and Back returns to the net', (tester) async {
      for (final size in [2, 3, 4, 5, 6]) {
        final truth = scrambledFacelets(size, 14);
        final container = await pumpReview(tester, size: size, truth: truth);
        expect(find.byKey(const ValueKey('scan-palette-bar')), findsOneWidget);
        // Net stickers are tap targets on every size.
        expect(find.byKey(const ValueKey('scan-sticker-0')), findsOneWidget);
        final face = find.byKey(const ValueKey('scan-face-$kFaceR'));
        await tester.ensureVisible(face);
        await tester.pump();
        await tester.longPress(face);
        await settle(tester);
        expect(find.byKey(const ValueKey('scan-face-editor')), findsOneWidget);
        // The four neighbouring faces frame it, named.
        final l10n = lookupAppLocalizations(const Locale('en'));
        for (final side in FaceSide.values) {
          final strip = find.byKey(ValueKey('scan-neighbor-${side.name}'));
          expect(strip, findsOneWidget, reason: '$size $side');
          final neighbour = neighborEdge(kFaceR, side, size).face;
          expect(
            find.descendant(
              of: strip,
              matching: find.text(faceName(l10n, neighbour)),
            ),
            findsOneWidget,
          );
        }
        // R's neighbours: U above, D below, F to the left, B to the right.
        Offset centerOf(String key) =>
            tester.getCenter(find.byKey(ValueKey(key)));
        final first = kFaceR * size * size;
        final middle = tester.getCenter(
          find.byKey(ValueKey('scan-zoom-sticker-$first')),
        );
        expect(centerOf('scan-neighbor-top').dy, lessThan(middle.dy));
        expect(centerOf('scan-neighbor-bottom').dy, greaterThan(middle.dy));
        expect(centerOf('scan-neighbor-left').dx, lessThan(middle.dx));
        expect(centerOf('scan-neighbor-right').dx, greaterThan(middle.dx));
        // Comfortable touch targets, even on the 6x6.
        for (final i in [first, first + size * size - 1]) {
          final box = tester.getSize(
            find.byKey(ValueKey('scan-zoom-sticker-$i')),
          );
          expect(box.width, greaterThanOrEqualTo(44), reason: '$size: $i');
          expect(box.height, greaterThanOrEqualTo(44), reason: '$size: $i');
        }
        // No color picked: a tap cycles; with one picked, a tap paints.
        final before = container
            .read(scanSessionProvider(size))
            .stickers[first];
        await tester.tap(find.byKey(ValueKey('scan-zoom-sticker-$first')));
        await tester.pump();
        expect(
          container.read(scanSessionProvider(size)).stickers[first],
          isNot(before),
        );
        await tester.tap(find.byKey(const ValueKey('scan-palette-orange')));
        await tester.pump();
        await tester.tap(find.byKey(ValueKey('scan-zoom-sticker-$first')));
        await tester.pump();
        expect(
          container.read(scanSessionProvider(size)).stickers[first],
          StickerColor.orange,
        );
        // Back returns to the whole net (never further).
        await tester.pageBack();
        await settle(tester);
        expect(find.byKey(const ValueKey('scan-face-editor')), findsNothing);
        expect(
          find.byKey(const ValueKey('scan-review-scroll')),
          findsOneWidget,
        );
        // Done does the same.
        await tester.longPress(face);
        await settle(tester);
        await tapKey(tester, 'scan-face-editor-done');
        await settle(tester);
        expect(
          find.byKey(const ValueKey('scan-review-scroll')),
          findsOneWidget,
        );
        container.read(scanBrushProvider.notifier).toggle(StickerColor.orange);
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('report inaccurate scan saves the samples on the device', (
      tester,
    ) async {
      final store = MemoryReportStore();
      await pumpReview(
        tester,
        size: 3,
        truth: scrambledFacelets(3, 15),
        store: store,
        sameFace: true,
      );
      await tapKey(tester, 'scan-report');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(store.saved, hasLength(1));
      expect(store.saved.single.session.samples, hasLength(6));
      expect(find.byKey(const ValueKey('scan-report-saved')), findsOneWidget);
      expect(find.byKey(const ValueKey('scan-report-copy')), findsOneWidget);
    });
  });

  group('capture strip', () {
    testWidgets('the face strip scrolls to the top and bottom faces', (
      tester,
    ) async {
      for (final dir in [TextDirection.ltr, TextDirection.rtl]) {
        tester.view.physicalSize = const Size(360 * 3, 780 * 3);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          ProviderScope(
            key: UniqueKey(),
            overrides: [
              scanAnalyzerProvider.overrideWithValue(FakeScanAnalyzer()),
              cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
            ],
            child: testApp(
              const ScannerScreen(size: 3, cameraOverride: false),
              locale: dir == TextDirection.rtl
                  ? const Locale('he')
                  : const Locale('en'),
            ),
          ),
        );
        await tester.pump();
        final container = ProviderScope.containerOf(
          tester.element(find.byType(ScannerScreen)),
        );
        final ctrl = container.read(scanSessionProvider(3).notifier)..restart();
        await tester.pump();
        final truth = scrambledFacelets(3, 16);
        final strip = tester.getRect(find.byKey(const ValueKey('scan-pills')));
        for (final face in [kFaceF, kFaceR, kFaceB, kFaceL, kFaceU]) {
          ctrl.capture(faceSamples(truth, 3, face));
          await settle(tester);
          final current = container.read(scanSessionProvider(3)).face;
          final pill = tester.getRect(
            find.byKey(ValueKey('scan-pill-$current')),
          );
          expect(
            pill.left >= strip.left - 0.5 && pill.right <= strip.right + 0.5,
            isTrue,
            reason: '$dir: face $current at $pill, strip $strip',
          );
        }
        expect(tester.takeException(), isNull);
      }
    });
  });
}
