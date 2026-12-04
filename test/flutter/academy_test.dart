import 'package:cube_mentor/app.dart';
import 'package:cube_mentor/core/cube/cube_move.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/cube/facelets.dart';
import 'package:cube_mentor/core/l10n/crown_words.dart';
import 'package:cube_mentor/core/l10n/generated/app_localizations.dart';
import 'package:cube_mentor/core/l10n/move_words.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/theme/ui_kit.dart';
import 'package:cube_mentor/features/academy/lesson_screen.dart';
import 'package:cube_mentor/features/academy/model/academy_progress.dart';
import 'package:cube_mentor/features/academy/model/lesson.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/solver_3d/model/cube_session.dart';
import 'package:flutter/foundation.dart' show mapEquals;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_cube_solver.dart';

final _en = lookupAppLocalizations(const Locale('en'));
final _he = lookupAppLocalizations(const Locale('he'));

Future<void> _advance(WidgetTester tester, [int frames = 12]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  group('lesson catalogue', () {
    test('every demonstration parses and ends on a solved cube', () {
      expect(kLessons, hasLength(30));
      final ids = <String>{};
      for (final lesson in kLessons) {
        expect(ids.add(lesson.id), isTrue, reason: 'duplicate ${lesson.id}');
        expect(lesson.steps, isNotEmpty);
        for (final step in lesson.steps) {
          final start = step.startCube(lesson.size);
          final end = start.applyAll(step.demoMoves(lesson.size));
          // Setups only re-orient the cube, so the end is always solved,
          // except for the 6x6 wing rule, which pictures a case to compare.
          if (step.id != 'sixWingRule') {
            expect(end.isSolved, isTrue, reason: step.id);
          }
          // Notation drills (R R' ...) start and end solved; every other
          // demonstration starts from a position it fixes.
          final drill = const {
            'basicsFaces',
            'bigSlices',
            'bigSlicesInner',
            'fiveSlices',
            'fiveSlicesInner',
            'sixSlices',
            'sixSlicesInner',
          }.contains(step.id);
          if (step.demo.isNotEmpty && !drill) {
            expect(start.isSolved, isFalse, reason: step.id);
          }
        }
      }
    });

    test('the beginner track is the 3-layer, 7-sub-step syllabus', () {
      final beginner = [
        for (final lesson in kLessons)
          if (lesson.crown > 0) (lesson.crown, lesson.subStep),
      ];
      // One lesson per sub-step, in the solver's order.
      expect(beginner, [for (final s in kLblSubSteps) (s.crown, s.subStep)]);
      expect(
        kLessons.where((l) => l.track == LessonTrack.beginner).map((l) => l.id),
        [
          'basics',
          'cross',
          'corners',
          'middle',
          'yellowCross',
          'yellowEdges',
          'yellowCorners',
          'twistCorners',
        ],
      );
      expect(
        lessonTitle(_en, 'yellowCorners'),
        '3.3 Position the yellow corners',
      );
      expect(
        lessonTitle(_he, 'twistCorners'),
        '3.4 סיבוב הפינות לצבעים הנכונים',
      );
      expect(lessonTitle(_he, 'corners'), '1.2 פינות השכבה הראשונה');
      expect(lessonTitle(_he, 'middle'), '2.1 השלמת השכבה האמצעית');
      expect(lessonTitle(_he, 'yellowEdges'), '3.2 התאמת קצוות הצלב הצהוב');
      expect(crownName(_he, 1), 'השכבה הראשונה');
      expect(crownName(_he, 2), 'השכבה השנייה');
      expect(crownName(_he, 3), 'השכבה השלישית');
      expect(
        lessonDescription(_en, 'middle'),
        'Insert the 4 middle-layer edges without disturbing the first layer.',
      );
    });

    test('covers every track, with advanced lessons marked', () {
      for (final track in LessonTrack.values) {
        expect(kLessons.where((l) => l.track == track), isNotEmpty);
      }
      expect(
        kLessons.where((l) => l.advanced).map((l) => l.id),
        containsAll(['f2l', 'oll', 'pll', 'twoPbl', 'bigParity']),
      );
      expect(kLessons.firstWhere((l) => l.id == 'bigParity').size, 4);
      expect(kLessons.firstWhere((l) => l.id == 'twoOll').size, 2);
    });

    test('every lesson and step is translated in English and Hebrew', () {
      for (final l10n in [_en, _he]) {
        for (final lesson in kLessons) {
          expect(lessonTitle(l10n, lesson.id), isNot(lesson.id));
          expect(lessonDescription(l10n, lesson.id), isNot(lesson.id));
          for (final step in lesson.steps) {
            expect(lessonStepTitle(l10n, step.id), isNot(step.id));
            expect(lessonStepBody(l10n, step.id), isNot(step.id));
          }
        }
        for (final track in LessonTrack.values) {
          expect(trackTitle(l10n, track), isNotEmpty);
        }
      }
    });

    test('every example has its own one-line case title', () {
      // Learners tell the cases of a lesson apart at a glance: no two
      // examples of one lesson share a name, in any language, and each
      // name is a short title, not a paragraph.
      for (final locale in AppLocalizations.supportedLocales) {
        final l10n = lookupAppLocalizations(locale);
        for (final lesson in kLessons) {
          final titles = [
            for (final step in lesson.examples) lessonStepTitle(l10n, step.id),
          ];
          expect(
            titles.toSet(),
            hasLength(titles.length),
            reason: '${lesson.id} ($locale): $titles',
          );
          for (final title in titles) {
            expect(title.length, lessThanOrEqualTo(48), reason: title);
            expect(title, isNot(matches(RegExp(r'[.!?。]\s*\S'))));
          }
        }
      }
      // Every lesson shows its cases, at most seven of them.
      for (final lesson in kLessons) {
        expect(lesson.examples, isNotEmpty, reason: lesson.id);
        expect(lesson.examples.length, lessThanOrEqualTo(7));
      }
      expect(
        kLessons
            .firstWhere((l) => l.id == 'oll')
            .examples
            .map((s) => lessonStepTitle(_en, s.id)),
        [
          'Case: line',
          'Case: L-shape',
          'Case: dot',
          'One yellow corner up',
          'One corner up, mirrored',
          'No yellow corner up',
          'Two yellow corners up',
        ],
      );
    });

    test('5x5 and 6x6 have full tracks, in solving order', () {
      List<String> track(LessonTrack t) => [
        for (final l in kLessons)
          if (l.track == t) l.id,
      ];
      expect(track(LessonTrack.fiveByFive), [
        'fiveIntro',
        'fiveCenters',
        'fiveEdges',
        'fiveSolve',
        'fiveParity',
      ]);
      expect(track(LessonTrack.sixBySix), [
        'sixIntro',
        'sixCenters',
        'sixEdges',
        'sixSolve',
        'sixParity',
      ]);
      for (final lesson in kLessons.where((l) => l.size >= 5)) {
        expect(lesson.size, lesson.id.startsWith('five') ? 5 : 6);
        // Plain words in the lessons: no notation letters in the texts.
        for (final step in lesson.steps) {
          expect(
            lessonStepBody(_en, step.id),
            isNot(matches(RegExp(r"\b[RLUDFB]w?['2]?\b"))),
            reason: step.id,
          );
        }
      }
    });

    test('the big-cube demos do what the lessons say', () {
      // A pure center 3-cycle: at most three stickers change (two of the
      // three may share a color), and only center stickers.
      final cycle = MoveNotation.parseSequence("2R U' 2L' U 2R' U' 2L U", 4);
      final after = CubeState.solved(4).applyAll(cycle).toFacelets();
      final before = CubeState.solved(4).toFacelets();
      final moved = [
        for (var i = 0; i < before.length; i++)
          if (before[i] != after[i]) i,
      ];
      expect(moved.length, inInclusiveRange(2, 3));
      for (final i in moved) {
        final row = (i % 16) ~/ 4;
        final col = i % 4;
        expect(row > 0 && row < 3 && col > 0 && col < 3, isTrue);
      }
      // OLL parity flips the top-front dedge and touches nothing below the
      // top layer (centers and the first three layers stay solved).
      final oll = kLessons
          .firstWhere((l) => l.id == 'bigParity')
          .steps
          .first
          .demoMoves(4);
      final flipped = CubeState.solved(4).applyAll(oll).toFacelets();
      final solved = CubeState.solved(4).toFacelets();
      for (var i = 0; i < solved.length; i++) {
        if (solved[i] == flipped[i]) continue;
        final face = i ~/ 16;
        final row = (i % 16) ~/ 4;
        final topLayer = face == 0 || (face != 3 && row == 0);
        expect(topLayer, isTrue, reason: 'sticker $i');
      }
      // The two front wings of the top layer now show green on top.
      expect(flipped.substring(13, 15), 'GG');
    });
  });

  group('plain-language moves', () {
    String say(String token, [int size = 3]) =>
        describeMove(_en, MoveNotation.parse(token, size), size);

    test('face turns say which way the front stickers go', () {
      expect(say('R'), 'Turn the right face up');
      expect(say("R'"), 'Turn the right face down');
      expect(say('L'), 'Turn the left face down');
      expect(say('U'), 'Turn the top face to the left');
      expect(say("D'"), 'Turn the bottom face to the left');
      expect(say('F'), 'Turn the front face clockwise');
      expect(say('B'), 'Turn the back face clockwise, as seen from the back');
      expect(say('F2'), 'Turn the front face half a turn (twice)');
    });

    test('slices, wide turns, blocks and rotations', () {
      expect(say('M'), 'Turn the middle layer down');
      expect(say('2R', 4), 'Turn layer 2 from the right face up');
      expect(say('3Rw', 6), 'Turn the right face (3 layers deep) up');
      expect(say("2-3Lw'", 6), 'Turn layers 2–3 from the left face up');
      expect(say('x'), 'Tilt the whole cube: the front goes up to the top');
      expect(say("y'"), 'Spin the whole cube: the front goes to the right');
      expect(
        say('z2'),
        'Roll the whole cube upside down: the top goes to the bottom',
      );
      expect(
        describeMove(_he, MoveNotation.parse('R', 3), 3),
        'סובבו את הפאה הימנית למעלה',
      );
    });

    test('hold prompts name the centers', () {
      expect(
        holdPrompt(_en, StickerColor.yellow, StickerColor.green),
        'Hold the cube with the yellow center on top and the green center '
        'facing you.',
      );
    });
  });

  group('progress', () {
    test('completing lessons moves the continue hook forward', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final c = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(c.dispose);
      expect(c.read(academyProgressProvider).nextLesson!.id, 'basics');
      await c.read(academyProgressProvider.notifier).complete('basics');
      expect(c.read(academyProgressProvider).nextLesson!.id, 'cross');
      // Opening a later lesson continues from there.
      await c.read(academyProgressProvider.notifier).open('oll');
      expect(c.read(academyProgressProvider).nextLesson!.id, 'oll');
      expect(prefs.getStringList('academy_completed'), ['basics']);

      final again = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(again.dispose);
      expect(again.read(academyProgressProvider).completedCount, 1);
      expect(again.read(academyProgressProvider).lastLesson, 'oll');
    });
  });

  testWidgets('academy tab → first lesson → lesson with 3D demo → done', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'onboarding_done': true});
    final prefs = await SharedPreferences.getInstance();
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
        ],
        child: const CubeMentorApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byKey(const ValueKey('home-academy')));
    await _advance(tester, 4);
    // No hero card: a slim progress line, then the lessons themselves.
    expect(find.byKey(const ValueKey('continue-learning')), findsNothing);
    expect(find.text('0 of 30 lessons completed'), findsOneWidget);
    expect(find.byKey(const ValueKey('lesson-basics')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('lesson-basics')));
    await _advance(tester);

    // The lesson opens on its goal card: live preview, goal and how-to.
    expect(find.byKey(const ValueKey('lesson-intro')), findsOneWidget);
    expect(find.byKey(const ValueKey('intro-preview')), findsOneWidget);
    // A learning objective, unlike the solver's "What's the goal?".
    expect(find.text('Your Goal'), findsOneWidget);
    expect(find.text("What's the goal?"), findsNothing);
    expect(find.textContaining('Learn to read the cube'), findsOneWidget);
    // Hold / how / why are folded behind one toggle, closed at first.
    expect(find.textContaining('Centers never move'), findsNothing);
    expect(find.byKey(const ValueKey('intro-why')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('intro-details-toggle')));
    await _advance(tester);
    expect(find.textContaining('Centers never move'), findsOneWidget);
    expect(find.byKey(const ValueKey('intro-why')), findsOneWidget);
    expect(find.text('Part 1 of 3'), findsNothing);
    // Four stage pills, joined by arrows, with no stage numbers.
    expect(find.byKey(const ValueKey('lesson-stages')), findsOneWidget);
    for (var i = 1; i < 4; i++) {
      expect(find.byKey(ValueKey('lesson-stage-arrow-$i')), findsOneWidget);
    }
    for (final n in ['1', '2', '3', '4']) {
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('lesson-stages')),
          matching: find.text(n),
        ),
        findsNothing,
      );
    }
    expect(find.text('Concept'), findsOneWidget);
    expect(find.text('Examples'), findsOneWidget);
    expect(find.text('Practice'), findsOneWidget);
    expect(find.text('You did it!'), findsOneWidget);
    expect(find.byType(GlowProgressBar), findsNothing);
    await tester.tap(find.byKey(const ValueKey('intro-start')));
    await _advance(tester);
    expect(find.byKey(const ValueKey('lesson-intro')), findsNothing);

    // Stage 1 goes on with the explanations, with no page counter.
    expect(find.text('Part 1 of 1'), findsNothing);
    expect(find.text('Three kinds of pieces'), findsOneWidget);
    // The fixed hold anchor above the cube.
    expect(find.text('Top: white · Front: green'), findsOneWidget);
    // The first pill reopens the goal card.
    await tester.tap(find.byKey(const ValueKey('lesson-stage-0')));
    await _advance(tester);
    expect(find.byKey(const ValueKey('lesson-intro')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('intro-start')));
    await _advance(tester);

    // Stage 2: example 1 demonstrates R R' U U' F F' with plain-language
    // subtitles and a color-specific callout.
    await tester.tap(find.byKey(const ValueKey('lesson-next')));
    await _advance(tester, 4);
    expect(find.text('Example 1 of 2'), findsOneWidget);
    expect(find.text('Six face letters'), findsOneWidget);
    // Always open: the moves as arrowed boxes with the current one lit,
    // and the green box saying why with the real colors. No middle move
    // sentence and no "?" to open.
    expect(find.byKey(const ValueKey('lesson-coach')), findsOneWidget);
    expect(find.text('Right column of the front face — Up'), findsNothing);
    expect(find.byKey(const ValueKey('lesson-coach-info')), findsNothing);
    expect(find.byKey(const ValueKey('lesson-rhythm')), findsOneWidget);
    expect(find.textContaining('Turn the red face'), findsOneWidget);
    List<String?> active() => tester
        .widgetList<Text>(
          find.descendant(
            of: find.byKey(const ValueKey('lesson-rhythm-active')),
            matching: find.byType(Text),
          ),
        )
        .map((t) => t.data)
        .toList();
    expect(active(), ['Up', 'R']);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold).last),
    );
    expect(container.read(cubeSessionProvider(3)).playback, hasLength(6));

    // No auto-play in lessons: the learner steps one move at a time.
    expect(find.byKey(const ValueKey('lesson-show')), findsNothing);
    expect(find.byTooltip('Play'), findsNothing);
    CubeSession session() => container.read(cubeSessionProvider(3));
    await tester.tap(find.byKey(const ValueKey('lesson-next')));
    await _advance(tester, 12);
    expect(session().playbackIndex, 1, reason: 'Next plays the next move');
    expect(active(), ['Down', "R'"]);
    expect(session().isPlaying, isFalse, reason: 'one move, then it waits');
    await tester.tap(find.byKey(const ValueKey('lesson-prev')));
    await _advance(tester, 12);
    expect(session().playbackIndex, 0);
    expect(session().cube.isSolved, isTrue);
    for (var i = 0; i < 6; i++) {
      await tester.tap(find.byKey(const ValueKey('lesson-next')));
      await _advance(tester, 12);
    }
    expect(session().isComplete, isTrue);

    // The demo is done: Next opens the second example straight away, with
    // no "Does your real cube match?" check.
    await tester.tap(find.byKey(const ValueKey('lesson-next')));
    await _advance(tester, 8);
    expect(find.text('Does your real cube match?'), findsNothing);
    expect(find.text('Example 2 of 2'), findsOneWidget);
    // Previous at its first move goes back to the previous example.
    await tester.tap(find.byKey(const ValueKey('lesson-prev')));
    await _advance(tester, 4);
    expect(find.text('Example 1 of 2'), findsOneWidget);

    // Stage 3 by its pill: always three practice rounds.
    await tester.tap(find.byKey(const ValueKey('lesson-stage-2')));
    await _advance(tester, 4);
    expect(find.text('Practice 1 of 3'), findsOneWidget);
    // Straight to the coaching, no meta note about the scramble.
    expect(find.byKey(const ValueKey('lesson-coach')), findsOneWidget);
    expect(find.textContaining('only the earlier steps'), findsNothing);
    expect(find.textContaining('Turn the red face'), findsOneWidget);
    expect(session().playback, hasLength(4));
    expect(session().cube.isSolved, isFalse);
    await tester.tap(find.byKey(const ValueKey('lesson-next')));
    await _advance(tester, 12);
    expect(find.textContaining('Turn the white face'), findsOneWidget);
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byKey(const ValueKey('lesson-next')));
      await _advance(tester, 12);
    }
    // The whole cube stays scrambled (real colors): the round just ends.
    expect(session().isComplete, isTrue);
    await tester.tap(find.byKey(const ValueKey('lesson-next')));
    await _advance(tester, 8);
    expect(find.text('Practice 2 of 3'), findsOneWidget);
    // The rest of the rounds, move by move, to the finish screen.
    var sawLast = false;
    for (var i = 0; i < 80; i++) {
      if (find.text('Lesson complete!').evaluate().isNotEmpty) break;
      sawLast |= find.text('Practice 3 of 3').evaluate().isNotEmpty;
      expect(find.text('Bonus case'), findsNothing);
      await tester.tap(find.byKey(const ValueKey('lesson-next')));
      await _advance(tester, 12);
    }
    expect(sawLast, isTrue);

    // Stage 4: complete, with the next lesson or free practice.
    expect(find.text('Lesson complete!'), findsOneWidget);
    expect(prefs.getStringList('academy_completed'), ['basics']);
    // A real-cube challenge and a replay button.
    expect(find.byKey(const ValueKey('lesson-challenge')), findsOneWidget);
    expect(
      find.textContaining('try each move from this lesson 5 times'),
      findsOneWidget,
    );
    // Five tap-to-tick stars track the real-cube tries, per lesson.
    expect(find.text('Tick a star after each real solve: 0/5'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey('challenge-star-3')));
    await tester.tap(find.byKey(const ValueKey('challenge-star-3')));
    await _advance(tester, 4);
    expect(find.text('Tick a star after each real solve: 3/5'), findsOneWidget);
    expect(prefs.getInt('challengeStars.basics'), 3);
    await tester.tap(find.byKey(const ValueKey('challenge-star-5')));
    await _advance(tester, 4);
    expect(find.text('All 5 done! You’re a real cuber!'), findsOneWidget);
    expect(find.byKey(const ValueKey('lesson-replay')), findsOneWidget);
    expect(find.byKey(const ValueKey('lesson-next-lesson')), findsOneWidget);
    expect(find.text('Go straight on to 1.1 White cross.'), findsOneWidget);
    // No separate free-practice card: the challenge card scans a real cube
    // or opens a scrambled 3D cube.
    expect(find.byKey(const ValueKey('lesson-free-practice')), findsNothing);
    expect(find.byKey(const ValueKey('challenge-scan')), findsOneWidget);
    await tester.ensureVisible(
      find.byKey(const ValueKey('challenge-on-screen')),
    );
    await tester.tap(find.byKey(const ValueKey('challenge-on-screen')));
    await _advance(tester, 8);
    expect(find.byKey(const ValueKey('practice-banner')), findsOneWidget);
    expect(
      find.text(
        'Practice freely: solve the cube from the start up through Meet '
        'the cube!',
      ),
      findsOneWidget,
    );
    expect(session().cube.isSolved, isFalse);
    Navigator.of(tester.element(find.byKey(const ValueKey('practice-banner'))))
        .pop();
    await _advance(tester, 20);
    expect(find.text('Lesson complete!'), findsOneWidget);

    await tester.ensureVisible(
      find.byKey(const ValueKey('lesson-back-academy')),
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('lesson-back-academy')));
    await _advance(tester);
    // The next lesson is lit with a play badge; finished ones get a check.
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('lesson-basics')),
        matching: find.byKey(const ValueKey('lesson-done-badge')),
      ),
      findsOneWidget,
    );
    expect(find.text('1 of 30 lessons completed'), findsOneWidget);
    // Every size chip counts its own lessons: the size over "1 / 12",
    // spelled out in full in its tooltip.
    expect(_tip('3×3 • 1 / 12 completed'), findsOneWidget);
    expect(_tip('2×2 • 0 / 3 completed'), findsOneWidget);
    expect(find.text('1 / 12'), findsOneWidget);

    // Home shows the overall count on the Academy card.
    Navigator.of(tester.element(find.byKey(const ValueKey('academy-progress'))))
        .pop();
    await _advance(tester);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('home-academy-progress')),
        matching: find.text('1 / 30'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('corner twists: a "1 of 2" counter, a chant, a messy-bottom '
      'reassurance and a burst when the top turns yellow', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: LessonScreen(
            lesson: kLessons.firstWhere((l) => l.id == 'twistCorners'),
          ),
        ),
      ),
    );
    await _advance(tester, 4);
    await tester.tap(find.byKey(const ValueKey('lesson-stage-1')));
    await _advance(tester, 4);
    // R' D' R D, twice: the counter and the chant, nothing messy yet.
    expect(find.text('1 of 2'), findsOneWidget);
    expect(find.byKey(const ValueKey('lesson-repeat')), findsOneWidget);
    expect(find.byKey(const ValueKey('lesson-rhythm')), findsOneWidget);
    expect(find.text('Corner Twister'), findsWidgets);
    expect(find.byKey(const ValueKey('lesson-messy-bottom')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('lesson-next')));
    await _advance(tester, 12);
    expect(
      find.text('Bottom looks messy — keep going, it fixes itself!'),
      findsOneWidget,
    );
    var burst = false;
    for (var i = 0; i < 30 && !burst; i++) {
      await tester.tap(find.byKey(const ValueKey('lesson-next')));
      for (var f = 0; f < 12 && !burst; f++) {
        await tester.pump(const Duration(milliseconds: 50));
        burst = find.text('Yellow face done!').evaluate().isNotEmpty;
      }
    }
    expect(burst, isTrue);
    await _advance(tester, 40);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the stage pills jump straight to the lesson complete stage', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: LessonScreen(
            lesson: kLessons.firstWhere((l) => l.id == 'corners'),
          ),
        ),
      ),
    );
    await _advance(tester, 4);
    await tester.tap(find.byKey(const ValueKey('lesson-stage-1')));
    await _advance(tester, 4);
    // The first move's micro-caption names the exact piece and centers,
    // under a plain name for the moves on screen.
    expect(find.textContaining('white-green-orange corner'), findsOneWidget);
    expect(find.textContaining('between green and orange'), findsOneWidget);
    expect(find.text('Turn the top'), findsOneWidget);
    // Next plays the line-up; the tuck-in gets its own name and reason.
    await tester.tap(find.byKey(const ValueKey('lesson-next')));
    await _advance(tester, 12);
    expect(find.text('Tuck-in'), findsOneWidget);
    expect(find.textContaining('White ends up on the bottom'), findsWidgets);
    await tester.tap(find.byKey(const ValueKey('lesson-stage-3')));
    await _advance(tester, 4);
    expect(find.text('Lesson complete!'), findsOneWidget);
    expect(prefs.getStringList('academy_completed'), ['corners']);
    expect(find.textContaining('Go straight on to 2.1'), findsOneWidget);
  });

  testWidgets('dots jump back and forth between examples in one tap', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    final lesson = kLessons.firstWhere((l) => l.id == 'oll');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: LessonScreen(lesson: lesson),
        ),
      ),
    );
    await _advance(tester, 4);
    await tester.tap(find.byKey(const ValueKey('lesson-stage-1')));
    await _advance(tester, 4);
    final count = lesson.examples.length;
    expect(find.text('Example 1 of $count'), findsOneWidget);
    expect(find.text('Case: line'), findsOneWidget);
    for (var i = 0; i < count; i++) {
      expect(find.byKey(ValueKey('lesson-dot-$i')), findsOneWidget);
    }
    // Mid-demonstration, a dot still jumps straight to another case...
    await tester.tap(find.byKey(const ValueKey('lesson-next')));
    await _advance(tester, 12);
    await tester.tap(find.byKey(ValueKey('lesson-dot-${count - 1}')));
    await _advance(tester, 4);
    expect(find.text('Example $count of $count'), findsOneWidget);
    expect(find.text('Two yellow corners up'), findsOneWidget);
    // ...and back.
    await tester.tap(find.byKey(const ValueKey('lesson-dot-1')));
    await _advance(tester, 4);
    expect(find.text('Example 2 of $count'), findsOneWidget);
    expect(find.text('Case: L-shape'), findsOneWidget);
    // Practice rounds get their own dots.
    await tester.tap(find.byKey(const ValueKey('lesson-stage-2')));
    await _advance(tester, 4);
    expect(find.text('Practice 1 of 3'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('lesson-dot-2')));
    await _advance(tester, 4);
    expect(find.text('Practice 3 of 3'), findsOneWidget);
    expect(find.byKey(const ValueKey('lesson-dot-3')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  test('6x6 inner-wing parity starts with two flipped inner wings on UF', () {
    final lesson = kLessons.firstWhere((l) => l.id == 'sixParity');
    // The full-edge OLL and PLL parity demos are still there.
    expect(lesson.examples.map((s) => s.id), [
      'sixOllParity',
      'sixInnerWingParity',
      'sixPllParity',
      'parityCorners',
    ]);
    const max = 5;
    final solved = CubeState.solved(6);
    Set<IVec3> wrongWings(CubeState cube) {
      final home = {for (final c in solved.cubies) c.position: c.stickers};
      return {
        for (final c in cube.cubies)
          if (c.stickers.isNotEmpty && !mapEquals(c.stickers, home[c.position]))
            c.position,
      };
    }

    final example = lesson.examples[1];
    final start = example.startCube(6);
    expect(wrongWings(start), {(-1, max, max), (1, max, max)});
    // Both inner wings show green on top and white in front: flipped.
    for (final c in start.cubies.where(
      (c) => wrongWings(start).contains(c.position),
    )) {
      expect(c.stickers[kNormalUp], StickerColor.green);
      expect(c.stickers[kNormalFront], StickerColor.white);
    }
    expect(start.applyAll(example.demoMoves(6)).isSolved, isTrue);
    // The rule page pictures the very same case.
    final rule = lesson.concepts.single;
    expect(rule.id, 'sixWingRule');
    expect(rule.startCube(6).toFacelets(), start.toFacelets());
  });

  testWidgets(
    '6x6 parity: the four-or-two wing rule, then the inner-wing demo',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 2.75;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: LessonScreen(
              lesson: kLessons.firstWhere((l) => l.id == 'sixParity'),
            ),
          ),
        ),
      );
      await _advance(tester, 4);
      await tester.tap(find.byKey(const ValueKey('intro-start')));
      await _advance(tester);
      expect(find.text('Four wings or two?'), findsOneWidget);
      expect(find.byKey(const ValueKey('wing-parity-rule')), findsOneWidget);
      expect(find.text('All 4 wings flipped'), findsOneWidget);
      expect(find.text('3-layer OLL parity (3Rw)'), findsOneWidget);
      expect(find.text('Only the 2 inner wings flipped'), findsOneWidget);
      expect(find.text('Inner-wing parity (3R)'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('lesson-stage-1')));
      await _advance(tester, 4);
      expect(find.text('Example 1 of 4'), findsOneWidget);
      // Skip through the 3Rw OLL parity demo to the inner-wing example.
      for (var i = 0; i < 40; i++) {
        if (find.text('Example 2 of 4').evaluate().isNotEmpty) break;
        await tester.tap(find.byKey(const ValueKey('lesson-next')));
        await _advance(tester, 12);
      }
      expect(find.text('Example 2 of 4'), findsOneWidget);
      expect(find.text('Two inner wings flipped'), findsOneWidget);
      expect(
        find.textContaining('Inner-wing parity: only the 2'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('the Academy lists every track in Hebrew, right to left', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'app_locale': 'he',
      'onboarding_done': true,
    });
    final prefs = await SharedPreferences.getInstance();
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const CubeMentorApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byKey(const ValueKey('home-academy')));
    await _advance(tester);
    // The page title (the home card reads "האקדמיה").
    expect(find.text('אקדמיה'), findsOneWidget);
    expect(find.text('0 מתוך 30 שיעורים הושלמו'), findsOneWidget);
    expect(find.text('3×3 למתחילים: שכבה אחרי שכבה'), findsOneWidget);
    // Below the hero cards: scroll to the first crown's lessons.
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('lesson-cross')),
      200,
      scrollable: _academyList,
    );
    // A small step badge (1..7 for the beginner's method), the lesson's
    // short name and a picture of the stage it builds.
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('lesson-cross')),
        matching: find.text('1'),
      ),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('stage-cube-cross')), findsOneWidget);
    expect(find.text('צלב לבן מותאם למרכזים'), findsWidgets);
    // What a layer is hides behind the "?".
    expect(find.byKey(const ValueKey('academy-crown-explain')), findsNothing);
    final info = find.byKey(const ValueKey('academy-crown-info'));
    await tester.ensureVisible(info);
    await tester.tap(info);
    await tester.pump();
    expect(find.byKey(const ValueKey('academy-crown-explain')), findsOneWidget);
    await tester.tap(info);
    await tester.pump();
    expect(find.byKey(const ValueKey('academy-crown-1')), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('אקדמיה').first)),
      TextDirection.rtl,
    );
    // Opened on the 3x3 lessons; show every size.
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('academy-size-all')),
      -200,
      scrollable: _academyList,
    );
    await tester.ensureVisible(find.byKey(const ValueKey('academy-size-all')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('academy-size-all')));
    await _advance(tester, 4);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('lesson-bigParity')),
      300,
      scrollable: _academyList,
    );
    expect(find.text('מתקדם'), findsWidgets);
  });
}

/// The Academy's vertical lesson list (the size chips scroll on their own).
final Finder _academyList = find
    .descendant(
      of: find.byKey(const ValueKey('academy-list')),
      matching: find.byType(Scrollable),
    )
    .first;

/// The tooltip spelling out [message] in full.
Finder _tip(String message) =>
    find.byWidgetPredicate((w) => w is Tooltip && w.message == message);
