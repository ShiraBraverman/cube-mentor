import 'package:cube_mentor/core/settings/app_settings.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/solver/solve_step.dart';
import 'package:cube_mentor/core/vision/scan_analyzer.dart';
import 'package:cube_mentor/features/academy/lesson_screen.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/scanner/model/scan_session.dart';
import 'package:cube_mentor/features/scanner/scanner_screen.dart';
import 'package:cube_mentor/features/solver_3d/model/cube_session.dart';
import 'package:cube_mentor/features/solver_3d/solver_3d_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_cube_solver.dart';
import 'fake_scan_analyzer.dart';
import 'scanner_test.dart' show faceSamples, scrambledFacelets;
import 'test_app.dart';

Future<void> _advance(WidgetTester tester, [int frames = 12]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void _phone(WidgetTester tester, {double height = 780}) {
  tester.view.physicalSize = Size(360 * 3, height * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

const _onePlan = SolvePlan(
  method: 'test',
  steps: [
    SolveStep(
      cubeState: '',
      phaseName: 'kociembaPhase2',
      moveNotation: 'R',
      explanationKey: 'kociembaPhase2Explain',
    ),
  ],
);

/// A camera scan of a valid 3x3, solved with Fast Solve; returns the
/// scanner's container once the solver is on screen past "hold your cube".
Future<ProviderContainer> _fastSolveFromScan(WidgetTester tester) async {
  _phone(tester);
  SharedPreferences.setMockInitialValues({'onboarding_done': true});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        scanAnalyzerProvider.overrideWithValue(FakeScanAnalyzer()),
        cubeSolverProvider.overrideWithValue(FakeCubeSolver(plan: _onePlan)),
      ],
      child: testApp(const ScannerScreen(size: 3, cameraOverride: false)),
    ),
  );
  await tester.pump();
  final container = ProviderScope.containerOf(
    tester.element(find.byType(ScannerScreen)),
  );
  final truth = scrambledFacelets(3, 8);
  final scan = container.read(scanSessionProvider(3).notifier)..restart();
  for (var i = 0; i < 6; i++) {
    scan.capture(
      faceSamples(truth, 3, container.read(scanSessionProvider(3)).face),
    );
  }
  await tester.pump();
  final solve = find.byKey(const ValueKey('scan-solve'));
  await tester.ensureVisible(solve);
  await tester.tap(solve);
  await _advance(tester, 20);
  expect(find.byType(Solver3DScreen), findsOneWidget);
  await tester.tap(find.byKey(const ValueKey('hold-cube-ready')));
  await _advance(tester, 20);
  return container;
}

void main() {
  group('calmer default animation speed', () {
    test('a Fast Solve quarter turn takes 340-400 ms by default', () {
      final turn = CubeSession.baseQuarterTurn * (1 / kDefaultAnimationSpeed);
      expect(kDefaultAnimationSpeed, inInclusiveRange(0.55, 0.65));
      expect(turn.inMilliseconds, inInclusiveRange(340, 400));
    });

    Future<double> stored(Map<String, Object> values) async {
      SharedPreferences.setMockInitialValues(values);
      final prefs = await SharedPreferences.getInstance();
      final container = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(container.dispose);
      return container.read(appSettingsProvider).animationSpeed;
    }

    test(
      'older versions keep a chosen pace; their default calms down',
      () async {
        expect(await stored({}), kDefaultAnimationSpeed);
        // The old untouched default moves to the calmer pace.
        expect(
          await stored({'settings_animation_speed': 1.0}),
          kDefaultAnimationSpeed,
        );
        // A chosen 2x (160 ms per turn) stays 160 ms on the new 220 ms base.
        expect(
          await stored({'settings_animation_speed': 2.0}),
          closeTo(2.0 * 220 / 320, 1e-9),
        );
        expect(
          await stored({
            'settings_animation_speed': 2.0,
            'settings_animation_speed_v2': 1.5,
          }),
          1.5,
        );
      },
    );
  });

  group('Fast Solve', () {
    testWidgets('"Something went wrong?" offers a rescan back to the camera', (
      tester,
    ) async {
      final container = await _fastSolveFromScan(tester);
      final rescue = find.byKey(const ValueKey('solve-rescue'));
      expect(rescue, findsOneWidget);
      expect(find.text('Something went wrong?'), findsOneWidget);

      // "Keep going" leaves the solve as it was.
      await tester.tap(rescue);
      await _advance(tester, 8);
      expect(find.byKey(const ValueKey('solve-rescan-dialog')), findsOneWidget);
      expect(
        find.text(
          "Started and something got mixed up? Rescan now and you'll get an "
          'even shorter solve!',
        ),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('solve-rescan-keep')));
      await _advance(tester, 8);
      expect(find.byType(Solver3DScreen), findsOneWidget);

      // "Rescan now": straight back to the camera scanner.
      await tester.tap(rescue);
      await _advance(tester, 8);
      await tester.tap(find.byKey(const ValueKey('solve-rescan-now')));
      await _advance(tester, 20);
      expect(find.byType(Solver3DScreen), findsNothing);
      expect(container.read(scanSessionProvider(3)).phase, ScanPhase.capture);
      expect(container.read(scanSessionProvider(3)).samples, isEmpty);
    });

    testWidgets('the last move lands: "Solved in X moves!"', (tester) async {
      await _fastSolveFromScan(tester);
      await tester.tap(find.byKey(const ValueKey('playback-next')));
      await _advance(tester, 4);
      // A short "3, 2, 1" beat with the move count before the first turn.
      expect(find.byKey(const ValueKey('solve-countdown')), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      // Then the move, a 360 degree victory spin and the celebration.
      await _advance(tester, 100);
      expect(find.byKey(const ValueKey('solve-countdown')), findsNothing);
      expect(find.byKey(const ValueKey('solved-celebration')), findsOneWidget);
      expect(find.byKey(const ValueKey('sticker-burst')), findsWidgets);
      expect(find.text('Solved in 1 move!'), findsOneWidget);
      // No rescue once the solve is done.
      expect(find.byKey(const ValueKey('solve-rescue')), findsNothing);
      await tester.tap(find.byKey(const ValueKey('solved-celebration-ok')));
      await _advance(tester, 8);
      expect(find.byKey(const ValueKey('solved-celebration')), findsNothing);
    });
  });

  testWidgets('the lesson cube keeps one large height on every page', (
    tester,
  ) async {
    _phone(tester);
    SharedPreferences.setMockInitialValues({'onboarding_done': true});
    final prefs = await SharedPreferences.getInstance();
    for (final id in ['cross', 'bigParity']) {
      await tester.pumpWidget(
        ProviderScope(
          key: ValueKey(id),
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
          child: testApp(
            LessonScreen(lesson: kLessons.firstWhere((l) => l.id == id)),
          ),
        ),
      );
      await _advance(tester, 4);
      final start = find.byKey(const ValueKey('intro-start'));
      await tester.ensureVisible(start);
      await tester.tap(start);
      await _advance(tester, 8);

      final heights = <double>{};
      final viewport = find.byKey(const ValueKey('lesson-cube-viewport'));
      // Concept, example and practice pages with texts of every length,
      // and on every move: the coaching panels have fixed heights.
      for (final stage in [null, 1, 2]) {
        if (stage != null) {
          await tester.tap(find.byKey(ValueKey('lesson-stage-$stage')));
          await _advance(tester, 8);
        }
        for (var move = 0; move < 3; move++) {
          heights.add(tester.getSize(viewport).height);
          // A finished part asks "Does your real cube match?": yes.
          final yes = find.byKey(const ValueKey('match-check-yes'));
          await tester.tap(
            yes.evaluate().isNotEmpty
                ? yes
                : find.byKey(const ValueKey('lesson-next')),
          );
          await _advance(tester, 12);
        }
      }
      expect(heights, hasLength(1), reason: id);
      // A generous share of a 360 x 780 phone.
      expect(heights.single, greaterThanOrEqualTo(250), reason: id);
      expect(tester.takeException(), isNull, reason: id);
    }
  });
}
