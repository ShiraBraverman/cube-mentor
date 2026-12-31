import 'dart:async';

import 'package:cube_mentor/core/ads/ad_config.dart';
import 'package:cube_mentor/core/ads/app_banner_ad.dart';
import 'package:cube_mentor/core/config/build_flags.dart';
import 'package:cube_mentor/core/cube/cube_move.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/scramble/scrambler.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/core/settings/clock.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/solver/solve_step.dart';
import 'package:cube_mentor/core/vision/scan_analyzer.dart';
import 'package:cube_mentor/features/academy/academy_screen.dart';
import 'package:cube_mentor/features/academy/lesson_screen.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/home/root_shell.dart';
import 'package:cube_mentor/features/patterns/pattern_preview_screen.dart';
import 'package:cube_mentor/features/patterns/patterns.dart';
import 'package:cube_mentor/features/patterns/patterns_screen.dart';
import 'package:cube_mentor/features/scanner/camera/camera_scan_view.dart';
import 'package:cube_mentor/features/scanner/camera/frame_sampler.dart';
import 'package:cube_mentor/features/scanner/model/scan_session.dart';
import 'package:cube_mentor/features/scanner/scanner_screen.dart';
import 'package:cube_mentor/features/solver_3d/solver_3d_screen.dart';
import 'package:cube_mentor/features/solver_3d/widgets/cube_viewport.dart';
import 'package:cube_mentor/features/timer/model/timer_controller.dart';
import 'package:cube_mentor/features/timer/timer_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screenshots/shot_harness.dart' show guidedSolver;
import 'auto_capture_test.dart' show kPicture, seenFace;
import 'fake_ad_service.dart';
import 'fake_cube_solver.dart';
import 'fake_scan_analyzer.dart';
import 'fake_scrambler.dart';
import 'scanner_test.dart' show scrambledFacelets;
import 'test_app.dart';

/// The docked banners on 360 dp wide phones, short and tall, left to right
/// and right to left, with the tallest ad the layout allows.
void main() {
  final banner = find.byKey(const ValueKey('app-banner-ad'));

  Future<void> settle(WidgetTester tester, [int frames = 8]) async {
    for (var i = 0; i < frames; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<ProviderContainer> open(
    WidgetTester tester,
    Widget screen, {
    required double height,
    String locale = 'en',
    bool adsOff = false,
    bool placeholder = false,
    CubeSolver? solver,
    DateTime Function()? clock,
    FakeAdService? ads,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    tester.view.physicalSize = Size(720, 2 * height);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          scramblerProvider.overrideWithValue(FakeScrambler()),
          scanAnalyzerProvider.overrideWithValue(FakeScanAnalyzer()),
          cubeSolverProvider.overrideWithValue(
            solver ??
                FakeCubeSolver(
                  plan: SolvePlan(
                    method: 'kociemba',
                    steps: [
                      for (final move in ['R', 'U', "R'", "U'"])
                        SolveStep(
                          cubeState: '',
                          phaseName: 'kociemba',
                          moveNotation: move,
                          explanationKey: 'kociemba',
                        ),
                    ],
                  ),
                ),
          ),
          if (clock != null) clockProvider.overrideWithValue(clock),
          // DISABLE_ADS builds keep the bypass on, whatever the consent.
          ...adsOnOverrides(
            ads ?? FakeAdService(bannerHeight: AdConfig.maxBannerHeight),
          ).where((_) => !adsOff),
          if (adsOff) adsTestingBypassProvider.overrideWithValue(true),
          if (placeholder) bannerPlaceholderProvider.overrideWithValue(true),
        ],
        child: testApp(screen, locale: Locale(locale)),
      ),
    );
    await settle(tester);
    return ProviderScope.containerOf(tester.element(find.byWidget(screen)));
  }

  /// The banner is whole, at the very bottom, and at least [gap] under
  /// every one of [above].
  void expectDocked(
    WidgetTester tester,
    List<Finder> above, {
    double gap = 16,
    String? reason,
  }) {
    expect(tester.takeException(), isNull, reason: reason);
    final ad = tester.getRect(banner);
    final screen = tester.getRect(find.byType(MaterialApp));
    expect(ad.bottom, screen.bottom, reason: reason);
    expect(ad.width, screen.width, reason: reason);
    expect(ad.height, AdConfig.maxBannerHeight, reason: reason);
    for (final finder in above) {
      expect(finder, findsWidgets, reason: reason);
      for (final element in finder.evaluate()) {
        final box = element.renderObject! as RenderBox;
        final bottom = (box.localToGlobal(Offset.zero) & box.size).bottom;
        expect(
          ad.top - bottom,
          greaterThanOrEqualTo(gap),
          reason: '$reason $finder',
        );
      }
    }
  }

  Finder key(String name) => find.byKey(ValueKey(name));
  final solving = CubeState.solved(3)
      .applyAll(MoveNotation.parseSequence("U R U' R'", 3));

  for (final (height, locale) in [
    (640.0, 'en'),
    (640.0, 'he'),
    (780.0, 'en'),
    (780.0, 'ar'),
  ]) {
    final name = '360x${height.round()} $locale';

    testWidgets('home: size, cube, Scan & Solve above the banner ($name)', (
      tester,
    ) async {
      await open(tester, const RootShell(), height: height, locale: locale);
      // The whole screen fits: nothing hides under the ad.
      expectDocked(tester, [
        key('home-scan-solve'),
        key('home-academy'),
        key('home-patterns'),
        key('home-practice'),
        key('home-cube-secrets'),
      ], reason: name);
      final scan = tester.getSize(key('home-scan-solve'));
      expect(scan.width, 320, reason: name);
      expect(scan.height, greaterThan(64), reason: name);
      for (var size = 2; size <= 6; size++) {
        final tile = tester.getSize(key('size-$size'));
        expect(tile.shortestSide, greaterThanOrEqualTo(48), reason: name);
      }
      for (final id in ['academy', 'patterns', 'practice', 'cube-secrets']) {
        expect(
          tester.getSize(key('home-$id')).height,
          greaterThanOrEqualTo(48),
          reason: '$name $id',
        );
      }
    });

    testWidgets('scanner: under the camera and the shutter ($name)', (
      tester,
    ) async {
      final camera =
          StreamController<({CameraFrame frame, Duration at})>.broadcast(
            sync: true,
          );
      addTearDown(camera.close);
      final scope = await open(
        tester,
        ScannerScreen(
          size: 3,
          cameraOverride: true,
          feed: ScanFeed(frames: camera.stream, preview: kPicture),
        ),
        height: height,
        locale: locale,
      );
      final truth = scrambledFacelets(3, 6);
      for (var k = 0; k < 6; k++) {
        final grid = tester.getRect(find.byType(ScanGridOverlay));
        final step = '$name face $k';
        expectDocked(tester, [
          key('scan-capture'),
          key('scan-manual'),
          find.byType(CameraScanView),
        ], reason: step);
        // Clear of the shutter by 24 dp, and a full, uncovered grid.
        expect(
          tester.getRect(banner).top -
              tester.getRect(key('scan-capture')).bottom,
          greaterThanOrEqualTo(24),
          reason: step,
        );
        expect(
          grid.width,
          greaterThanOrEqualTo(height < 700 ? 245 : 259),
          reason: step,
        );
        // The footer is a strip under the picture, never over it.
        expect(
          tester.getSize(find.byType(ScanCaptureFooter)).height,
          lessThan(110),
          reason: step,
        );
        expect(
          grid.bottom,
          lessThan(tester.getRect(find.byType(ScanCaptureFooter)).top),
          reason: step,
        );
        scope
            .read(scanSessionProvider(3).notifier)
            .capture(seenFace(truth, 3, kScanOrder[k]));
        await settle(tester, 2);
      }
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
    });

    testWidgets('solver: under Prev and Next at every step ($name)', (
      tester,
    ) async {
      await open(
        tester,
        Solver3DScreen(
          size: 3,
          initialCube: solving,
          autoSolve: SolveMethod.fast,
        ),
        height: height,
        locale: locale,
      );
      await settle(tester, 60);
      for (var step = 0; step < 4; step++) {
        expectDocked(tester, [
          key('playback-prev'),
          key('playback-next'),
          key('guide-exit'),
          find.byType(CubeViewport),
        ], reason: '$name step $step');
        final cube = tester.getSize(find.byType(CubeViewport));
        // A fast solve keeps the cube at its full size.
        expect(cube.shortestSide, height < 700 ? greaterThan(320) : 360);
        await tester.tap(key('playback-next'));
        await settle(tester, 80);
      }
      // Solved: the card's buttons too.
      expectDocked(tester, [find.byType(CubeViewport)], reason: '$name solved');
    });

    testWidgets('timer: there while idle, timing and done ($name)', (
      tester,
    ) async {
      var now = DateTime(2026, 11, 16, 9);
      final ads = FakeAdService(bannerHeight: AdConfig.maxBannerHeight);
      final scope = await open(
        tester,
        const TimerScreen(size: 3),
        height: height,
        locale: locale,
        clock: () => now,
        ads: ads,
      );
      final pad = key('timer-pad');
      TimerPhase phase() => scope.read(timerProvider(3)).phase;
      expectDocked(tester, [pad], gap: 24, reason: '$name idle');
      final at = tester.getRect(banner);
      final start = await tester.startGesture(tester.getCenter(pad));
      await tester.pump();
      now = now.add(const Duration(seconds: 1));
      await tester.pump();
      await start.up();
      await tester.pump();
      expect(phase(), TimerPhase.running);
      expectDocked(tester, [pad], gap: 24, reason: '$name running');
      // It did not move, and a near miss under the pad hits nothing.
      expect(tester.getRect(banner), at);
      await tester.tapAt(at.topCenter - const Offset(0, 8));
      await tester.pump();
      expect(phase(), TimerPhase.running);
      now = now.add(const Duration(seconds: 12));
      await tester.tap(pad);
      await settle(tester);
      expect(phase(), TimerPhase.idle);
      expectDocked(tester, [pad], gap: 24, reason: '$name result');
      expect(tester.getSize(pad).height, greaterThan(90), reason: name);
      expect(ads.bannersLoaded, 1);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('academy, lesson, library and preview ($name)', (tester) async {
      await open(tester, const AcademyScreen(), height: height, locale: locale);
      expectDocked(tester, [key('academy-list')], reason: '$name academy');
      await open(
        tester,
        const PatternsScreen(),
        height: height,
        locale: locale,
      );
      expectDocked(tester, [key('patterns-pages')], reason: '$name library');
      await open(
        tester,
        PatternPreviewScreen(size: 3, pattern: patternsFor(3).first, index: 0),
        height: height,
        locale: locale,
      );
      expectDocked(tester, [key('pattern-play')], reason: '$name preview');
      for (final id in ['cross', 'twistCorners']) {
        final sizes = <Size>{};
        await open(
          tester,
          LessonScreen(lesson: kLessons.firstWhere((l) => l.id == id)),
          height: height,
          locale: locale,
        );
        for (var stage = 0; stage < 4; stage++) {
          await tester.tap(key('lesson-stage-$stage'));
          await settle(tester, 20);
          final next = key('lesson-next');
          expectDocked(tester, [
            if (next.evaluate().isNotEmpty) next,
          ], reason: '$name $id stage $stage');
          final cube = key('lesson-cube-viewport');
          if (cube.evaluate().isNotEmpty) {
            sizes.add(tester.getSize(cube));
          }
        }
        // A cube worth looking at, the same size on every page.
        expect(sizes, hasLength(1), reason: '$name $id');
        expect(
          sizes.single.height,
          greaterThanOrEqualTo(height < 700 ? 180 : 235),
          reason: '$name $id',
        );
      }
    });
  }

  test('an anchored adaptive banner by screen size', () {
    double at(double w, double h) => AdConfig.anchoredBannerHeight(Size(w, h));
    expect(at(320, 640), 50);
    expect(at(360, 640), 56);
    expect(at(360, 780), 56);
    // Never more than the app asks for, nor less than a standard banner.
    expect(at(411, 890), 60);
    expect(at(800, 1280), 60);
    expect(at(640, 320), 50);
  });

  testWidgets('SHOW_BANNER_PLACEHOLDER: a labeled box, no ad', (tester) async {
    final box = key('app-banner-placeholder');
    for (final locale in ['en', 'he']) {
      for (final screen in [
        const RootShell(),
        const ScannerScreen(size: 3, cameraOverride: false),
        Solver3DScreen(size: 3, initialCube: solving),
        const TimerScreen(size: 3),
        const AcademyScreen(),
        LessonScreen(lesson: kLessons.first),
        const PatternsScreen(),
        PatternPreviewScreen(size: 3, pattern: patternsFor(3).first, index: 0),
      ]) {
        final scope = await open(
          tester,
          screen,
          height: 640,
          locale: locale,
          adsOff: true,
          placeholder: true,
        );
        if (screen is ScannerScreen) {
          scope.read(scanSessionProvider(3).notifier).restart();
          await settle(tester);
        }
        expect(tester.getSize(box), const Size(360, 56), reason: '$screen');
        expect(tester.getRect(box).bottom, 640);
        expect(find.text('Ad Banner Placeholder'), findsOneWidget);
        expect(key('app-banner-gap'), findsOneWidget);
        expect(banner, findsNothing);
        expect(tester.takeException(), isNull, reason: '$screen');
      }
    }
  });

  test('the placeholder never shows while ads are on', () {
    final scope = ProviderContainer(
      overrides: [adsTestingBypassProvider.overrideWithValue(false)],
    );
    addTearDown(scope.dispose);
    expect(scope.read(bannerPlaceholderProvider), isFalse);
    // Production defaults.
    if (!const bool.hasEnvironment('DISABLE_ADS')) {
      expect(BuildFlags.disableAds, isFalse);
      expect(BuildFlags.showBannerPlaceholder, isFalse);
      expect(BuildFlags.unlockAllSecrets, isFalse);
    }
  });

  testWidgets('guided solves keep a large cube on every size', (tester) async {
    for (final (height, least) in [(640.0, 215.0), (780.0, 320.0)]) {
      for (var size = 2; size <= 6; size++) {
        for (final locale in ['en', 'he']) {
          await open(
            tester,
            Solver3DScreen(
              size: size,
              initialCube: CubeState.solved(size)
                  .applyAll(MoveNotation.parseSequence("U R U' R'", size)),
              autoSolve: SolveMethod.layerByLayer,
            ),
            height: height,
            locale: locale,
            solver: guidedSolver,
          );
          await settle(tester, 60);
          final name = '$size at $height $locale';
          final cube = tester.getSize(find.byType(CubeViewport).first);
          expect(cube.shortestSide, greaterThan(least), reason: name);
          expect(
            tester.getRect(banner).top -
                tester.getRect(key('guide-dock')).bottom,
            greaterThanOrEqualTo(16),
            reason: name,
          );
          await tester.pump(const Duration(seconds: 3));
        }
      }
    }
  });

  testWidgets('DISABLE_ADS: every slot is 0 dp high', (tester) async {
    for (final locale in ['en', 'he']) {
      for (final screen in [
        const RootShell(),
        const ScannerScreen(size: 3, cameraOverride: false),
        Solver3DScreen(size: 3, initialCube: solving),
        const TimerScreen(size: 3),
        const AcademyScreen(),
        LessonScreen(lesson: kLessons.first),
        const PatternsScreen(),
        PatternPreviewScreen(size: 3, pattern: patternsFor(3).first, index: 0),
      ]) {
        final scope = await open(
          tester,
          screen,
          height: 640,
          locale: locale,
          adsOff: true,
        );
        if (screen is ScannerScreen) {
          scope.read(scanSessionProvider(3).notifier).restart();
          await settle(tester);
        }
        expect(find.byType(DockedBanner), findsOneWidget, reason: '$screen');
        expect(tester.getSize(find.byType(DockedBanner)).height, 0);
        expect(banner, findsNothing);
        expect(key('app-banner-room'), findsNothing);
        expect(key('app-banner-gap'), findsNothing);
        expect(tester.takeException(), isNull, reason: '$screen');
      }
    }
  });
}
