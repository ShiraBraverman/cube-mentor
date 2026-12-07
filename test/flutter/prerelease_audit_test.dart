import 'package:cube_mentor/app.dart';
import 'package:cube_mentor/core/cube/cube_move.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/l10n/generated/app_localizations.dart';
import 'package:cube_mentor/core/scramble/scrambler.dart';
import 'package:cube_mentor/core/settings/clock.dart';
import 'package:cube_mentor/core/settings/locale_controller.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/solver/solve_step.dart';
import 'package:cube_mentor/core/vision/scan_analyzer.dart';
import 'package:cube_mentor/features/academy/academy_screen.dart';
import 'package:cube_mentor/features/academy/lesson_screen.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/academy/widgets/glossary_note.dart';
import 'package:cube_mentor/features/home/home_screen.dart';
import 'package:cube_mentor/features/home/settings_sheet.dart';
import 'package:cube_mentor/features/patterns/patterns_screen.dart';
import 'package:cube_mentor/features/scanner/model/scan_session.dart';
import 'package:cube_mentor/features/scanner/scanner_screen.dart';
import 'package:cube_mentor/features/scanner/camera/frame_sampler.dart';
import 'package:cube_mentor/features/scanner/widgets/lighting_tip.dart';
import 'package:cube_mentor/features/solver_3d/model/cube_session.dart';
import 'package:cube_mentor/features/solver_3d/solver_3d_screen.dart';
import 'package:cube_mentor/features/solver_3d/widgets/solve_dialogs.dart';
import 'package:cube_mentor/features/daily/daily_screen.dart';
import 'package:cube_mentor/features/timer/timer_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_ad_service.dart';
import 'fake_cube_solver.dart';
import 'fake_scan_analyzer.dart';
import 'fake_scrambler.dart';
import 'scanner_test.dart' show faceSamples, scrambledFacelets;
import 'test_app.dart';

/// Pre-release accessibility checks: every control is at least 48 x 48 dp
/// (Android's tap-target guideline, for small and less precise fingers) on
/// a compact 360 x 780 dp phone, and lessons explain their cubing jargon.
Future<void> _advance(WidgetTester tester, [int frames = 10]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<SharedPreferences> _compactPhone(WidgetTester tester) async {
  tester.view.physicalSize = const Size(360 * 3, 780 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  return SharedPreferences.getInstance();
}

Future<void> _show(
  WidgetTester tester,
  SharedPreferences prefs,
  Widget screen, {
  Locale locale = const Locale('en'),
}) async {
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        scramblerProvider.overrideWithValue(FakeScrambler()),
        cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 16, 8)),
        scanAnalyzerProvider.overrideWithValue(FakeScanAnalyzer()),
        ...adsOnOverrides(),
      ],
      child: testApp(screen, locale: locale),
    ),
  );
  await _advance(tester, 6);
}

Future<void> _meetsTapTargets(WidgetTester tester, String reason) async {
  final handle = tester.ensureSemantics();
  await expectLater(
    tester,
    meetsGuideline(androidTapTargetGuideline),
    reason: reason,
  );
  handle.dispose();
}

void main() {
  group('48 dp tap targets on a 360 x 780 phone', () {
    final screens = <String, Widget>{
      'home': const HomeScreen(),
      'academy': const AcademyScreen(),
      'patterns': const PatternsScreen(),
      'timer': const TimerScreen(size: 3),
      'settings': const Scaffold(body: SettingsSheet()),
    };
    for (final MapEntry(key: name, value: screen) in screens.entries) {
      testWidgets(name, (tester) async {
        final prefs = await _compactPhone(tester);
        await _show(tester, prefs, screen);
        await _meetsTapTargets(tester, name);
      });
    }

    testWidgets('a lesson: goal card, explanation and the new-word card', (
      tester,
    ) async {
      final prefs = await _compactPhone(tester);
      await _show(
        tester,
        prefs,
        LessonScreen(lesson: kLessons.firstWhere((l) => l.id == 'cross')),
      );
      await _meetsTapTargets(tester, 'lesson goal card');
      await tester.tap(find.byKey(const ValueKey('intro-start')));
      await _advance(tester, 6);
      await _meetsTapTargets(tester, 'lesson explanation');
      await tester.tap(find.byKey(const ValueKey('lesson-next')));
      await _advance(tester, 8);
      expect(find.byKey(const ValueKey('lesson-new-word')), findsOneWidget);
      await _meetsTapTargets(tester, 'new-word card');
      // The example dots: a 48 dp touch target each.
      final dot = tester.getSize(find.byKey(const ValueKey('lesson-dot-1')));
      expect(dot.width, greaterThanOrEqualTo(48));
      expect(dot.height, greaterThanOrEqualTo(48));
    });

    testWidgets('the guided solver and the scanner review', (tester) async {
      final prefs = await _compactPhone(tester);
      await _show(
        tester,
        prefs,
        Solver3DScreen(
          size: 3,
          initialCube: CubeState.solved(3)
              .applyAll(MoveNotation.parseSequence('R U', 3)),
        ),
      );
      await ProviderScope.containerOf(
        tester.element(find.byType(Solver3DScreen)),
      ).read(cubeSessionProvider(3).notifier).solve(SolveMethod.layerByLayer);
      await _advance(tester, 8);
      if (find.byKey(const ValueKey('intro-start')).evaluate().isNotEmpty) {
        await tester.ensureVisible(find.byKey(const ValueKey('intro-start')));
        await tester.tap(find.byKey(const ValueKey('intro-start')));
        await _advance(tester, 8);
      }
      await _meetsTapTargets(tester, 'guided solver');

      await _show(
        tester,
        prefs,
        const ScannerScreen(size: 3, cameraOverride: false),
      );
      final scan = ProviderScope.containerOf(
        tester.element(find.byType(ScannerScreen)),
      ).read(scanSessionProvider(3).notifier)..restart();
      final truth = scrambledFacelets(3, 6);
      for (var i = 0; i < 6; i++) {
        scan.capture(faceSamples(truth, 3, kFaceF));
      }
      await _advance(tester, 20);
      await _meetsTapTargets(tester, 'scanner review');

      await _show(
        tester,
        prefs,
        Scaffold(
          body: Center(
            child: SizedBox(
              width: 328,
              child: LightingTip(hint: LightingHint.tooDark, onTorch: () {}),
            ),
          ),
        ),
      );
      await _meetsTapTargets(tester, 'lighting tip torch');
    });
  });

  test(
    'lessons that name algorithms or parity explain them in plain words',
    () {
      final l10n = lookupAppLocalizations(const Locale('en'));
      for (final id in [
        'cfopIntro',
        'f2l',
        'oll',
        'pll',
        'twoOll',
        'twoPbl',
        'bigSolve',
        'bigParity',
        'fiveParity',
        'sixParity',
      ]) {
        expect(lessonGlossary(l10n, id), isNotEmpty, reason: id);
      }
      expect(lessonGlossary(l10n, 'twoOll').single.text, contains('Sune'));
    },
  );

  // A large system font (the 1.3x the app honors at most) on a small
  // 360 x 740 dp phone, in every language: no overflow, and the key
  // buttons stay on screen.
  group('large system font (1.3x)', () {
    for (final language in kAppLanguages) {
      testWidgets('main screens lay out in ${language.tag}', (tester) async {
        tester.view.physicalSize = const Size(1080, 2220);
        tester.view.devicePixelRatio = 3;
        tester.platformDispatcher.textScaleFactorTestValue = kMaxTextScale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        SharedPreferences.setMockInitialValues({'app_locale': language.tag});
        final prefs = await SharedPreferences.getInstance();
        Future<void> show(Widget screen) async {
          await _show(tester, prefs, screen, locale: language.locale);
          expect(tester.takeException(), isNull, reason: '$screen');
        }

        await show(const HomeScreen());
        expect(
          tester.getRect(find.byKey(const ValueKey('carousel-play'))).bottom,
          lessThanOrEqualTo(740),
        );
        await show(const AcademyScreen());
        await show(const PatternsScreen());
        await show(const TimerScreen(size: 3));
        await show(const DailyScreen());
        await show(const Scaffold(body: SettingsSheet()));
        for (final id in ['cross', 'twoPbl', 'pll', 'bigParity']) {
          await show(
            LessonScreen(lesson: kLessons.firstWhere((l) => l.id == id)),
          );
          await tester.ensureVisible(find.byKey(const ValueKey('intro-start')));
          await tester.tap(find.byKey(const ValueKey('intro-start')));
          await _advance(tester, 6);
          expect(tester.takeException(), isNull, reason: 'lesson $id');
        }
        // The first white-cross example's new-word card: its x in reach.
        await show(
          LessonScreen(lesson: kLessons.firstWhere((l) => l.id == 'cross')),
        );
        await tester.tap(find.byKey(const ValueKey('intro-start')));
        await _advance(tester, 6);
        await tester.tap(find.byKey(const ValueKey('lesson-next')));
        await _advance(tester, 8);
        await tester.tap(find.byKey(const ValueKey('lesson-new-word-close')));
        await _advance(tester, 4);
        expect(find.byKey(const ValueKey('lesson-new-word')), findsNothing);
        // After a scan: Ready stays on screen however long the text.
        await show(
          const Scaffold(
            body: HoldCubeDialog(
              top: StickerColor.white,
              front: StickerColor.green,
              bottom: StickerColor.yellow,
              flipBack: true,
            ),
          ),
        );
        expect(
          tester.getRect(find.byKey(const ValueKey('hold-cube-ready'))).bottom,
          lessThanOrEqualTo(740),
        );
        await show(
          Solver3DScreen(
            size: 3,
            initialCube: CubeState.solved(3)
                .applyAll(MoveNotation.parseSequence('R U', 3)),
          ),
        );
        await ProviderScope.containerOf(
          tester.element(find.byType(Solver3DScreen)),
        ).read(cubeSessionProvider(3).notifier).solve(SolveMethod.layerByLayer);
        await _advance(tester, 8);
        expect(tester.takeException(), isNull, reason: 'guided solver');
      });
    }

    testWidgets('a larger system font stops at 1.3x', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      SharedPreferences.setMockInitialValues({'onboarding_done': true});
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            scramblerProvider.overrideWithValue(FakeScrambler()),
            cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
            scanAnalyzerProvider.overrideWithValue(FakeScanAnalyzer()),
          ],
          child: const CubeMentorApp(),
        ),
      );
      await _advance(tester, 4);
      final context = tester.element(find.byType(Scaffold).first);
      expect(MediaQuery.textScalerOf(context).scale(10), closeTo(13, 0.01));
    });
  });
}
