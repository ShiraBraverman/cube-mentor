// Renders every key CubeMentor screen to a PNG in docs/screens/ for the
// UX screen map (docs/board/index.html).
//
// Skipped in normal test runs. Regenerate the screenshots with:
//
//   flutter test test/screenshots/ux_screen_map_test.dart --update-goldens
//
// Other languages (e.g. for localized store screenshots) render into another
// folder, leaving the board's English shots alone:
//
//   flutter test test/screenshots/ux_screen_map_test.dart --update-goldens //       --dart-define=SHOT_LOCALE=he --dart-define=SHOT_OUT=store_assets/he/raw
//
// Screens are rendered at 360 x 780 dp (a Galaxy A16-class phone) at 2x,
// with the bundled Roboto + Material Icons fonts so text is readable, and
// with fakes for the native solver, ads, scrambler and clock so every shot
// is deterministic. The camera preview has no plugin in tests, so the
// scanner's capture shot draws a simulated cube under the real grid overlay.
import 'package:cube_mentor/core/ads/app_banner_ad.dart';
import 'package:cube_mentor/core/secrets/cube_secrets.dart';
import 'package:cube_mentor/features/secrets/cube_secrets_screen.dart';
import 'package:cube_mentor/features/secrets/secret_reveal_sheet.dart';
import 'package:cube_mentor/core/cube/cube_move.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/l10n/generated/app_localizations.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/solver/solve_step.dart';
import 'package:cube_mentor/features/academy/academy_screen.dart';
import 'package:cube_mentor/features/academy/lesson_screen.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/daily/daily_screen.dart';
import 'package:cube_mentor/core/theme/glass.dart';
import 'package:cube_mentor/features/home/onboarding_screen.dart';
import 'package:cube_mentor/features/home/privacy_policy_screen.dart';
import 'package:cube_mentor/features/home/root_shell.dart';
import 'package:cube_mentor/features/patterns/patterns.dart';
import 'package:cube_mentor/features/patterns/patterns_screen.dart';
import 'package:cube_mentor/features/scanner/camera/camera_scan_view.dart';
import 'package:cube_mentor/features/scanner/model/scan_session.dart';
import 'package:cube_mentor/features/scanner/scanner_screen.dart';
import 'package:cube_mentor/features/scanner/widgets/scan_hud.dart';
import 'package:cube_mentor/features/scanner/widgets/scan_layout.dart';
import 'package:cube_mentor/features/solver_3d/model/cube_session.dart';
import 'package:cube_mentor/features/solver_3d/model/guide_script.dart';
import 'package:cube_mentor/features/solver_3d/solver_3d_screen.dart';
import 'package:cube_mentor/features/timer/timer_screen.dart';
import 'package:cube_mentor/features/train/train_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../flutter/auto_capture_test.dart' show seenFace;
import '../flutter/scanner_test.dart' show faceSamples, scrambledFacelets;
import 'shot_harness.dart';

/// Output folder, relative to the package root (the test's working
/// directory).
const _out = String.fromEnvironment('SHOT_OUT', defaultValue: 'docs/screens');

/// App language of the shots (a language code, or e.g. pt_BR / zh_TW).
const _localeTag = String.fromEnvironment('SHOT_LOCALE', defaultValue: 'en');

late SharedPreferences _prefs;

/// Pumps [screen] in a fresh app on a 360 x 780 dp phone.
Future<void> _show(
  WidgetTester tester,
  Widget screen, {
  CubeSolver? solver,
  bool root = false,
}) => showScreen(
  tester,
  screen,
  prefs: _prefs,
  locale: shotLocale(_localeTag),
  solver: solver,
  root: root,
);

/// Writes the app at 2x (720 x 1560 px) so text stays crisp when the
/// board shows a screen full size.
Future<void> _snap(WidgetTester tester, String name) =>
    snap(tester, '$_out/$name.png', 2);

const _advance = advance;
const _tap = tapKey;
const _longPress = longPressKey;

/// Leaves a lesson's intro (every lesson is open).
Future<void> _startLesson(WidgetTester tester, [int frames = 12]) =>
    _tap(tester, 'intro-start', frames);

void main() {
  // Only when asked to write screenshots (--update-goldens).
  final skip = !autoUpdateGoldenFiles;

  setUpAll(() async {
    if (!skip) await loadShotFonts();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'app_locale': _localeTag,
      // A running streak looks like real use.
      'daily_streak': 6,
      'daily_last_day': '2026-11-23',
      'daily_best_streak': 11,
      // A few cube secrets revealed by ads so far.
      CubeSecrets.key: 3,
    });
    _prefs = await SharedPreferences.getInstance();
  });

  void shot(String name, Future<void> Function(WidgetTester) body) =>
      testWidgets(name, (tester) async {
        await body(tester);
        await _snap(tester, name);
      }, skip: skip);

  // Home and its two sheets.
  shot('01_home', (t) => _show(t, const RootShell(), root: true));
  shot('02_scan_solve_sheet', (t) async {
    await _show(t, const RootShell(), root: true);
    await _tap(t, 'home-scan-solve');
  });
  shot('03_settings', (t) async {
    await _show(t, const RootShell(), root: true);
    await _tap(t, 'settings-button');
  });
  shot('04_language', (t) async {
    await _show(t, const RootShell(), root: true);
    await _tap(t, 'language-button');
  });

  // Scan & Solve.
  shot('05_scanner_camera', (t) => _show(t, const SimulatedCameraScan()));
  // A cube held away from the grid: it is outlined where it is, and the
  // outline fills while it is held still.
  shot(
    '51_scan_hold_still',
    (t) => _show(t, const SimulatedCameraScan(hold: 0.7, loose: true)),
  );
  // Between faces the picture stays: a check mark right after a capture,
  // then the bar on top shows the turn to the next face (the last side of
  // the cube to its top is the only two-step turn).
  Future<void> scanned(WidgetTester t, int faces, Widget screen) async {
    await _show(t, screen);
    final scope = ProviderScope.containerOf(
      t.element(find.byType(SimulatedCameraScan)),
    );
    final scan = scope.read(scanSessionProvider(3).notifier);
    for (var i = 0; i < faces; i++) {
      final face = scope.read(scanSessionProvider(3)).face;
      scan.capture(
        faces == 1
            ? SimulatedCameraScan.colors
            : seenFace(scrambledFacelets(3, 6), 3, face),
      );
    }
    await t.pump();
    await t.pump();
  }

  shot('52_scan_captured', (t) async {
    await scanned(t, 1, const SimulatedCameraScan(captured: true, loose: true));
    await t.pump(const Duration(milliseconds: 350));
  });
  shot('53_scan_next_turn', (t) async {
    await scanned(t, 4, const SimulatedCameraScan());
    // In the middle of the first of the two turns.
    await t.pump(const Duration(milliseconds: 1100));
  });
  // The face just taken is shown again: an amber pill and frame.
  shot('54_scan_same_face', (t) async {
    await scanned(t, 1, const SimulatedCameraScan(sameFace: true, loose: true));
    await t.pump(const Duration(milliseconds: 700));
  });
  // Without a camera the scanner opens straight on manual entry.
  shot(
    '06_scanner_manual',
    (t) => _show(t, const ScannerScreen(size: 3, cameraOverride: false)),
  );
  shot('07_scanner_review', (t) async {
    await _show(t, const ScannerScreen(size: 3, cameraOverride: false));
    final scope = ProviderScope.containerOf(
      t.element(find.byType(ScannerScreen)),
    );
    final scan = scope.read(scanSessionProvider(3).notifier)..restart();
    final truth = scrambledFacelets(3, 6);
    for (var i = 0; i < 6; i++) {
      scan.capture(
        faceSamples(truth, 3, scope.read(scanSessionProvider(3)).face),
      );
    }
    await _advance(t, 30);
  });
  // A 4x4 scan whose colors do not add up: rescan just the flagged face,
  // fix by hand, or (quietly) start over / report the scan.
  Future<void> badBigScan(WidgetTester t) async {
    await _show(t, const ScannerScreen(size: 4, cameraOverride: false));
    final scope = ProviderScope.containerOf(
      t.element(find.byType(ScannerScreen)),
    );
    final scan = scope.read(scanSessionProvider(4).notifier)..restart();
    final truth = scrambledFacelets(4, 6);
    for (var i = 0; i < 6; i++) {
      scan.capture(
        faceSamples(
          truth,
          4,
          // The last capture repeats the front face: one bad face.
          i < 5 ? scope.read(scanSessionProvider(4)).face : kFaceF,
        ),
      );
    }
    await _advance(t, 30);
  }

  shot('33_scanner_review_issue', badBigScan);
  // Any size: a long-pressed face of the net opens enlarged, framed by
  // the touching edges of its four neighbours.
  shot('34_scanner_face_editor', (t) async {
    await badBigScan(t);
    await _longPress(t, 'scan-face-$kFaceF', 30);
  });
  shot('39_scanner_face_editor_3x3', (t) async {
    await _show(t, const ScannerScreen(size: 3, cameraOverride: false));
    final scope = ProviderScope.containerOf(
      t.element(find.byType(ScannerScreen)),
    );
    final scan = scope.read(scanSessionProvider(3).notifier)..restart();
    final truth = scrambledFacelets(3, 6);
    for (var i = 0; i < 6; i++) {
      scan.capture(
        faceSamples(truth, 3, scope.read(scanSessionProvider(3)).face),
      );
    }
    await _advance(t, 30);
    await _longPress(t, 'scan-face-$kFaceF', 30);
    // The editor's own palette (a clean scan's review has none).
    await _tap(t, 'scan-palette-green', 8);
  });
  final scrambled = CubeState.solved(3)
      .applyAll(MoveNotation.parseSequence("R2 U F' L D2 B R' U2 F", 3));
  shot('08_solver_goal', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: scrambled,
        autoSolve: SolveMethod.layerByLayer,
      ),
    );
    await _advance(t, 20);
  });
  shot('09_solver_step_x2', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: scrambled,
        autoSolve: SolveMethod.layerByLayer,
      ),
    );
    await _advance(t, 20);
    if (find.byKey(const ValueKey('intro-start')).evaluate().isNotEmpty) {
      await _tap(t, 'intro-start', 20);
    }
  });
  // Right after a camera scan, before Move 1: how to hold the cube.
  shot('35_solver_hold', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: scrambled,
        autoSolve: SolveMethod.fast,
        scanSource: ScanSource.camera,
      ),
      solver: FastOrGuidedSolver(),
    );
    await _advance(t, 40);
  });
  // A guided solve after a scan with white not at the bottom: the one
  // animated "Flip yellow to the top" card (the Academy's orientation).
  shot('47_flip_yellow', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: scrambled,
        autoSolve: SolveMethod.layerByLayer,
        scanSource: ScanSource.camera,
      ),
      solver: FastOrGuidedSolver(),
    );
    await _advance(t, 40);
  });
  // The post-scan primary button: the clean Fast Solve card.
  shot('23_solver_fast', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: scrambled,
        autoSolve: SolveMethod.fast,
      ),
      solver: FastOrGuidedSolver(),
    );
    await _advance(t, 20);
  });
  // Mid Fast Solve: "Something went wrong?" offers a rescan.
  shot('40_solver_rescan', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: scrambled,
        autoSolve: SolveMethod.fast,
      ),
      solver: FastOrGuidedSolver(),
    );
    await _advance(t, 20);
    // The first turn waits for the "3, 2, 1" beat.
    await _tap(t, 'playback-next', 60);
    await _tap(t, 'solve-rescue', 16);
  });
  // The first Next of a Fast Solve: a short "3, 2, 1" beat with
  // "Solved in X moves!" before the cube starts turning.
  shot('43_solve_countdown', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: scrambled,
        autoSolve: SolveMethod.fast,
      ),
      solver: FastOrGuidedSolver(),
    );
    await _advance(t, 20);
    await _tap(t, 'playback-next', 5);
  });
  // The last Fast Solve move lands: "Solved in X moves!".
  shot('41_solved_celebration', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: scrambled,
        autoSolve: SolveMethod.fast,
      ),
      solver: FastOrGuidedSolver(),
    );
    await _advance(t, 20);
    final scope = ProviderScope.containerOf(
      t.element(find.byType(Solver3DScreen)),
    );
    final controller = scope.read(cubeSessionProvider(3).notifier);
    for (var i = 0; i < 40; i++) {
      if (scope.read(cubeSessionProvider(3)).isComplete) break;
      controller.stepForward();
      await _advance(t, 16);
    }
    // The 360 degree victory spin, then the dialog and its confetti.
    await _advance(t, 40);
  });
  shot('10_playground', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: CubeState.solved(3)
            .applyAll(MoveNotation.parseSequence("R U R' U'", 3)),
      ),
    );
  });

  // Academy.
  shot('11_academy', (t) => _show(t, const AcademyScreen(initialSize: 3)));
  // The 3x3 lesson cards: big step numbers and stage pictures.
  shot('44_academy_lessons', (t) async {
    await _show(t, const AcademyScreen(initialSize: 3));
    await t.scrollUntilVisible(
      find.byKey(const ValueKey('lesson-cross')),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    // The first layer's header at the top, its steps below it.
    await Scrollable.ensureVisible(
      t.element(find.byKey(const ValueKey('academy-crown-1'))),
    );
    await _advance(t, 6);
  });
  final lesson = kLessons.firstWhere((l) => l.id == 'cross');
  shot('12_lesson_goal', (t) => _show(t, LessonScreen(lesson: lesson)));
  shot('13_lesson_part', (t) async {
    await _show(t, LessonScreen(lesson: lesson));
    await _startLesson(t);
    await _tap(t, 'lesson-next', 20);
  });
  // The goal card scrolled to the lesson's named algorithms: a looping 3D
  // preview, the catchy name and the moves in plain words with arrows.
  shot('48_lesson_algorithms', (t) async {
    await _show(
      t,
      LessonScreen(lesson: kLessons.firstWhere((l) => l.id == 'yellowCross')),
    );
    await t.scrollUntilVisible(
      find.byKey(const ValueKey('algorithm-yellowCross')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await _advance(t, 20);
  });
  // An algorithm card's hands-on practice, two moves in.
  shot('49_algorithm_practice', (t) async {
    await _show(
      t,
      LessonScreen(lesson: kLessons.firstWhere((l) => l.id == 'yellowCross')),
    );
    final button = find.byKey(const ValueKey('algorithm-practice-yellowCross'));
    await t.scrollUntilVisible(
      button,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await _tap(t, 'algorithm-practice-yellowCross', 20);
    await _tap(t, 'algorithm-practice-next', 14);
    await _tap(t, 'algorithm-practice-next', 14);
    await _advance(t, 20);
  });
  // The cheer after the last move of example 1.
  shot('50_lesson_example_done', (t) async {
    await _show(
      t,
      LessonScreen(lesson: kLessons.firstWhere((l) => l.id == 'yellowCross')),
    );
    await _startLesson(t);
    await _tap(t, 'lesson-stage-1', 20);
    for (var i = 0; i < 40; i++) {
      if (find
          .byKey(const ValueKey('lesson-round-done'))
          .evaluate()
          .isNotEmpty) {
        break;
      }
      await _tap(t, 'lesson-next', 14);
    }
    await _advance(t, 12);
  });
  shot('14_lesson_complete', (t) async {
    await _show(t, LessonScreen(lesson: lesson));
    await _startLesson(t);
    for (var i = 0; i < 80; i++) {
      if (find.byKey(const ValueKey('lesson-complete')).evaluate().isNotEmpty) {
        break;
      }
      await _tap(t, 'lesson-next', 14);
    }
    await _advance(t, 20);
  });
  // Stage 1 of the white cross: the four white edges lit, the rest gray.
  shot('38_lesson_concept', (t) async {
    await _show(t, LessonScreen(lesson: lesson));
    await _startLesson(t, 20);
  });
  // The intro's folded "How it works" details, opened.
  shot('37_lesson_goal_details', (t) async {
    await _show(t, LessonScreen(lesson: lesson));
    await _tap(t, 'intro-details-toggle', 12);
  });
  // 4x4 parity, stage 2: the move boxes at move 5 of the OLL parity.
  shot('36_lesson_parity_moves', (t) async {
    await _show(
      t,
      LessonScreen(lesson: kLessons.firstWhere((l) => l.id == 'bigParity')),
    );
    await _startLesson(t);
    await _tap(t, 'lesson-stage-1', 20);
    for (var i = 0; i < 4; i++) {
      await _tap(t, 'lesson-next', 14);
    }
    await _advance(t, 20);
  });
  // 6x6 parity, stage 1: all 4 wings flipped vs only the 2 inner wings.
  shot('32_lesson_six_wing_rule', (t) async {
    await _show(
      t,
      LessonScreen(lesson: kLessons.firstWhere((l) => l.id == 'sixParity')),
    );
    await _startLesson(t, 20);
  });
  // Stage 3: "Practice 1 of 3" on a fully colored, well-scrambled cube.
  shot('25_lesson_walkthrough', (t) async {
    await _show(t, LessonScreen(lesson: lesson));
    await _startLesson(t);
    await _tap(t, 'lesson-stage-2', 20);
    await _tap(t, 'lesson-next', 14);
    await _advance(t, 20);
  });

  // Patterns.
  shot('16_patterns', (t) => _show(t, const PatternsScreen(initialSize: 3)));
  shot('17_pattern_player', (t) async {
    final pattern = kPatterns.firstWhere((p) => p.id == 'checkerboard');
    await _show(
      t,
      Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context);
          return Solver3DScreen(
            size: 3,
            title: l10n.patternTitle(patternName(l10n, pattern.id), 3),
            guide: GuideScript(
              start: CubeState.solved(3),
              moves: pattern.movesFor(3),
              phase: 'pattern',
              explanation: 'patternStep',
            ),
          );
        },
      ),
    );
    await _tap(t, 'playback-next', 20);
  });
  // Every pattern opens its large 3D preview with its play button.
  shot('18_pattern_preview', (t) async {
    await _show(t, const PatternsScreen(initialSize: 4));
    await _tap(t, 'pattern-kilt', 20);
  });

  // Timer & Daily Challenge.
  shot('19_train_hub', (t) => _show(t, const TrainScreen()));
  Future<void> withHistory() async {
    final times = [13420, 15880, 12910, 14230, 16050, 13770, 12480];
    await _prefs.setString(
      'timer_history_3',
      '[${[for (var i = 0; i < times.length; i++) '{"ms":${times[i]},"s":"R U F2","at":${1763900000000 + i * 60000},"p":0}'].join(',')}]',
    );
    await _prefs.setBool('timer_inspection', true);
  }

  // The hub opens on the daily challenge; scrolled to its two steps.
  shot('22_daily', (t) async {
    await _show(t, const TrainScreen());
    await t.drag(find.byType(Scrollable).last, const Offset(0, -420));
    await _advance(t, 12);
  });
  shot('20_timer', (t) async {
    await withHistory();
    await _show(t, const TimerScreen(size: 3));
  });
  shot('21_timer_inspection', (t) async {
    await withHistory();
    await _show(t, const TimerScreen(size: 3));
    await t.tap(find.byKey(const ValueKey('timer-pad')));
    await t.pump(const Duration(milliseconds: 1200));
  });
  // Finishing today's challenge: the completion summary.
  shot(
    '31_daily_complete',
    (t) => _show(
      t,
      const DailyCompleteScreen(
        millis: 48370,
        streak: 7,
        bestStreak: 11,
        bestMillis: 48370,
        newBest: true,
      ),
    ),
  );

  // First launch and Settings extras.
  shot('26_onboarding', (t) => _show(t, const OnboardingScreen(), root: true));
  shot(
    '26b_onboarding_learn',
    (t) => _show(t, const OnboardingScreen(initialPage: 2), root: true),
  );
  shot('27_privacy', (t) => _show(t, const PrivacyPolicyScreen()));

  // The Cube Secrets album and the sheet every finished ad pops up.
  shot('45_cube_secrets', (t) => _show(t, const CubeSecretsScreen()));
  shot('46_secret_unlocked', (t) async {
    await _show(t, const CubeSecretsScreen());
    showSecretRevealSheet(t.element(find.byType(CubeSecretsScreen)), 1);
    await _advance(t, 24);
  });

  // The Playground's Solve: Fast or Guided, then the end of a guided solve.
  shot('28_solve_choice', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: CubeState.solved(3)
            .applyAll(MoveNotation.parseSequence("R U R' U'", 3)),
      ),
    );
    await _tap(t, 'solve', 16);
  });
  shot('29_guided_solved', (t) async {
    // No sub-step goal sheets on the way to the end.
    await _prefs.setBool('substep_intro_auto', false);
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        // The inverse of the fake guided plan (R2 U' F2 R): it ends solved.
        initialCube: CubeState.solved(3)
            .applyAll(MoveNotation.parseSequence("R' F2 U R2", 3)),
        autoSolve: SolveMethod.layerByLayer,
      ),
    );
    await _advance(t, 20);
    final scope = ProviderScope.containerOf(
      t.element(find.byType(Solver3DScreen)),
    );
    final controller = scope.read(cubeSessionProvider(3).notifier);
    for (var i = 0; i < 8; i++) {
      if (scope.read(cubeSessionProvider(3)).isComplete) break;
      controller.stepForward();
      await _advance(t, 16);
    }
    await _advance(t, 24);
  });
  // Camera denied: Try again or enter the colors by hand.
  shot('30_camera_problem', (t) => _show(t, const _SimulatedCameraProblem()));
}

/// The scanner's recovery state when camera access was denied, inside the
/// real capture overlays.
class _SimulatedCameraProblem extends ConsumerWidget {
  const _SimulatedCameraProblem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(scanSessionProvider(3));
    return Scaffold(
      bottomNavigationBar: const DockedBanner(),
      backgroundColor: Colors.black,
      body: ScanLayout(
        background: const GlassBackground(child: SizedBox.expand()),
        header: ScanHud(
          session: session,
          showBack: true,
          torch: null,
          onFaceTap: (_) {},
        ),
        footer: ScanCaptureFooter(
          session: session,
          shutter: null,
          onManual: () {},
        ),
        fillCenter: true,
        grid: CameraProblemView(
          problem: CameraProblem.denied,
          onManual: () {},
          onRetry: () {},
        ),
      ),
    );
  }
}
