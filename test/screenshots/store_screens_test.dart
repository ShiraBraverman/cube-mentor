// Renders the 8 phone screens of the Google Play screenshots in every app
// language, from the real widgets, for the store package generator
// (promo_studio/store_assets/generate_store_package.py).
//
// Skipped in normal test runs. Render languages (comma separated, or all)
// into <folder>/<locale>/01_scan.png ... 08_daily.png with:
//
//   flutter test test/screenshots/store_screens_test.dart --update-goldens
//       --dart-define=SHOT_LOCALE=de,ja --dart-define=SHOT_OUT=<folder>
//       [--dart-define=SHOT_CAMERA_PHOTO=<png>
//        --dart-define=SHOT_CAMERA_GRID=<left>,<top>,<side>]
//
// Screens are 360 x 698.7 dp at 3x: 1080 x 2096 px, the app area of the
// phone the store's screen recordings come from, so rendered and recorded
// screens frame the same way. No ad banner (the recordings have none). The
// scan screen draws the localized capture overlays over a real camera frame
// (SHOT_CAMERA_PHOTO: a frame of the recording with its texts removed, its
// scan grid at SHOT_CAMERA_GRID in image pixels), else over a drawn cube.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:cube_mentor/core/cube/cube_move.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/l10n/generated/app_localizations.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/solver/solve_step.dart';
import 'package:cube_mentor/features/academy/academy_screen.dart';
import 'package:cube_mentor/features/academy/lesson_screen.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/daily/daily_screen.dart';
import 'package:cube_mentor/features/patterns/patterns_screen.dart';
import 'package:cube_mentor/features/scanner/model/scan_session.dart';
import 'package:cube_mentor/features/solver_3d/solver_3d_screen.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../flutter/fake_cube_solver.dart';
import '../flutter/scanner_test.dart' show faceSamples, scrambledFacelets;
import 'shot_harness.dart';

const _out = String.fromEnvironment(
  'SHOT_OUT',
  defaultValue: 'build/store_screens',
);
const _localeTags = String.fromEnvironment('SHOT_LOCALE', defaultValue: 'en');
const _photoPath = String.fromEnvironment('SHOT_CAMERA_PHOTO');
const _photoGrid = String.fromEnvironment('SHOT_CAMERA_GRID');

/// The recording phone's app area: 1080 x 2096 px at 3x.
const _size = Size(360, 2096 / 3);
const _ratio = 3.0;

late SharedPreferences _prefs;

/// The language of the shot being rendered.
var _tag = 'en';

/// Every app language, as tags (en, pt_BR, zh_TW...).
List<String> get _allTags => [
  for (final l in AppLocalizations.supportedLocales) l.toString(),
];

Future<void> _show(WidgetTester tester, Widget screen, {CubeSolver? solver}) =>
    showScreen(
      tester,
      screen,
      prefs: _prefs,
      locale: shotLocale(_tag),
      solver: solver,
      banner: false,
      size: _size,
      pixelRatio: _ratio,
    );

/// A fast 3x3 solution of 19 moves (the recording's "Move 1 / 19"),
/// opening on the left column turned down.
const _fastMoves = [
  'L',
  'U2',
  "R'",
  'F',
  'D2',
  "B'",
  'U',
  'R2',
  "L'",
  'F2',
  'D',
  "U'",
  'B2',
  'R',
  'U2',
  "F'",
  'L2',
  'D',
  "R'",
];

/// A guided 6x6 solve, building the center blocks: slice turns that bring
/// several center pieces home at once (the reduction solver's first stage).
final _sixSolver = FakeCubeSolver(
  bigCubes: true,
  plan: SolvePlan(
    method: 'reduction',
    steps: [
      for (final move in [
        '3Rw2',
        'U',
        '3Rw2',
        "Fw'",
        '3Uw',
        'R2',
        "3Lw'",
        "U'",
        '3Lw',
        'D2',
        "2Rw'",
        'F',
        '2Rw',
        "U'",
        "3Fw",
        'R',
      ])
        SolveStep(
          cubeState: '',
          phaseName: 'reductionCenters',
          moveNotation: move,
          explanationKey: 'reductionCenterBlock',
        ),
    ],
  ),
);

/// The camera frame for the scan shot, when given.
Future<CameraPhoto?> _loadPhoto(WidgetTester tester) async {
  if (_photoPath.isEmpty || _photoGrid.isEmpty) return null;
  final g = _photoGrid.split(',').map(double.parse).toList();
  final image = await tester.runAsync(() async {
    final codec = await ui.instantiateImageCodec(
      File(_photoPath).readAsBytesSync(),
    );
    return (await codec.getNextFrame()).image;
  });
  return CameraPhoto(image!, Rect.fromLTWH(g[0], g[1], g[2], g[2]));
}

void main() {
  // Only when asked to write screenshots (--update-goldens).
  final skip = !autoUpdateGoldenFiles;

  setUpAll(() async {
    if (!skip) await loadShotFonts();
  });

  Future<void> prepare(String tag) async {
    _tag = tag;
    SharedPreferences.setMockInitialValues({
      'app_locale': tag,
      // A running streak and two finished lessons look like real use.
      'daily_streak': 6,
      'daily_last_day': '2026-11-23',
      'daily_best_streak': 11,
      'academy_completed': ['basics', 'cross'],
    });
    _prefs = await SharedPreferences.getInstance();
  }

  final tags = _localeTags == 'all' ? _allTags : _localeTags.split(',');
  void shot(String name, Future<void> Function(WidgetTester) body) {
    for (final tag in tags) {
      testWidgets('$tag $name', (tester) async {
        await prepare(tag);
        await body(tester);
        await snap(tester, '$_out/$tag/$name.png', _ratio);
        // Overflows already fail the test; text cut short by an ellipsis or
        // a line limit is listed for the generator to report.
        for (final p in tester.allRenderObjects.whereType<RenderParagraph>()) {
          if (p.didExceedMaxLines && p.attached) {
            // ignore: avoid_print
            print('TRUNCATED $tag $name: ${p.text.toPlainText()}');
          }
        }
      }, skip: skip);
    }
  }

  final scrambled = CubeState.solved(3)
      .applyAll(MoveNotation.parseSequence("R2 U F' L D2 B R' U2 F", 3));

  // 1. Scanning face 2 of 6 (the right face) with the camera.
  shot('01_scan', (t) async {
    final photo = await _loadPhoto(t);
    await _show(t, SimulatedCameraScan(photo: photo));
    final scope = ProviderScope.containerOf(
      t.element(find.byType(SimulatedCameraScan)),
    );
    final scan = scope.read(scanSessionProvider(3).notifier)..restart();
    scan.capture(
      faceSamples(
        scrambledFacelets(3, 6),
        3,
        scope.read(scanSessionProvider(3)).face,
      ),
    );
    await advance(t, 30);
  });

  // 2. Fast solve after a scan: "Move 1 / 19" with the 3D arrow.
  shot('02_fast_solve', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 3,
        initialCube: scrambled,
        autoSolve: SolveMethod.fast,
        scanSource: ScanSource.camera,
      ),
      solver: FastOrGuidedSolver(moves: _fastMoves),
    );
    await advance(t, 40);
    if (find.byKey(const ValueKey('hold-cube-ready')).evaluate().isNotEmpty) {
      await tapKey(t, 'hold-cube-ready', 30);
    }
    await advance(t, 20);
  });

  // 3. The Academy: 2 of 30 lessons, the beginner 3x3 track.
  shot('03_academy', (t) => _show(t, const AcademyScreen(initialSize: 3)));

  // 4. An algorithm practiced move by move with its rhythm chips.
  shot('04_rhythm', (t) async {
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
    await tapKey(t, 'algorithm-practice-yellowCross', 20);
    await tapKey(t, 'algorithm-practice-next', 14);
    await tapKey(t, 'algorithm-practice-next', 14);
    await advance(t, 20);
  });

  // 5. A lesson's goal in plain words: the goal, how to hold the cube, how
  // and why it works.
  shot('05_plain_words', (t) async {
    await _show(
      t,
      LessonScreen(lesson: kLessons.firstWhere((l) => l.id == 'yellowEdges')),
    );
    await tapKey(t, 'intro-details-toggle', 12);
    // The goal card's title row just under the stage tabs.
    await Scrollable.ensureVisible(
      t.element(find.byKey(const ValueKey('intro-goal'))),
      alignment: 0.09,
    );
    await advance(t, 12);
  });

  // 6. A guided 6x6 solve building the centers.
  shot('06_big_solver', (t) async {
    await _show(
      t,
      Solver3DScreen(
        size: 6,
        initialCube: CubeState.solved(6).applyAll(
          MoveNotation.parseSequence(
            "3Rw U2 Fw' 2Lw D 3Uw2 R' 3Fw L2 Uw' B 2Rw2 D' F2 3Lw' U",
            6,
          ),
        ),
        autoSolve: SolveMethod.layerByLayer,
        scanSource: ScanSource.manual,
      ),
      solver: _sixSolver,
    );
    await advance(t, 40);
    for (final key in ['hold-cube-ready', 'intro-start']) {
      if (find.byKey(ValueKey(key)).evaluate().isNotEmpty) {
        await tapKey(t, key, 30);
      }
    }
    await advance(t, 20);
  });

  // 7. The pattern library on the 5x5.
  shot('07_patterns', (t) => _show(t, const PatternsScreen(initialSize: 5)));

  // 8. Today's challenge done: time, streak and personal best.
  shot(
    '08_daily',
    (t) => _show(
      t,
      const DailyCompleteScreen(
        millis: 15920,
        streak: 7,
        bestStreak: 11,
        bestMillis: 15920,
        newBest: true,
      ),
    ),
  );

  test('every requested language is an app language', () {
    expect(_allTags, containsAll(tags));
  });
}
