import 'package:cube_mentor/core/settings/locale_controller.dart';
import 'package:cube_mentor/core/l10n/generated/app_localizations.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/features/academy/lesson_screen.dart';
import 'package:cube_mentor/features/academy/model/lesson.dart';
import 'package:cube_mentor/features/academy/model/cue_text.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/academy/model/lesson_goal.dart';
import 'package:cube_mentor/features/academy/model/move_chunks.dart';
import 'package:cube_mentor/features/academy/model/walkthrough.dart';
import 'package:cube_mentor/features/academy/widgets/stage_cube.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_app.dart';

Future<void> _advance(WidgetTester tester, [int frames = 12]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Every analyzed demonstration of [lesson]: examples, then walkthroughs.
List<List<WalkBeat>> _beatsOf(Lesson lesson) {
  final target = lessonGoal(lesson.id).target;
  return [
    for (final step in lesson.examples)
      analyzeBeats(
        size: lesson.size,
        setup: step.setup,
        segments: step.segments,
        target: target,
      ),
    for (final walk in lesson.practice)
      analyzeBeats(
        size: lesson.size,
        setup: walk.setup,
        segments: walk.segments,
        target: target,
      ),
  ];
}

List<MoveChunk> _kinds(String moves) => chunkMoves(moves);

void main() {
  group('move chunks', () {
    test('name triggers, line-ups and whole algorithms', () {
      expect(_kinds("R U R' U' R U R' U'").map((c) => c.kind), [
        ChunkKind.rightTrigger,
        ChunkKind.rightTrigger,
      ]);
      final twice = _kinds("R U R' U' R U R' U'");
      expect([twice[0].repeat, twice[0].repeats], [1, 2]);
      expect([twice[1].repeat, twice[1].repeats], [2, 2]);
      expect(_kinds("U R U' R'").map((c) => c.kind), [
        ChunkKind.topTurn,
        ChunkKind.tuckIn,
      ]);
      expect(_kinds("U F2").map((c) => c.kind), [
        ChunkKind.topTurn,
        ChunkKind.halfTurn,
      ]);
      // The yellow-cross maker is one group, not a trigger inside it.
      expect(_kinds("U F R U R' U' F'").map((c) => c.kind), [
        ChunkKind.topTurn,
        ChunkKind.yellowCross,
      ]);
      // The middle-layer insert is told in two halves.
      expect(_kinds("U R U' R' U' F' U F").map((c) => c.kind), [
        ChunkKind.edgeRight,
        ChunkKind.edgeRight,
      ]);
      expect(_kinds("R' D' R D R' D' R D").map((c) => c.kind), [
        ChunkKind.downTrigger,
        ChunkKind.downTrigger,
      ]);
      expect(_kinds("2R U2 2R'").single.kind, ChunkKind.centerBar);
      expect(_kinds('y').single.kind, ChunkKind.cubeTurn);
    });

    test('cover every move of every demonstration, in order', () {
      for (final lesson in kLessons) {
        for (final beats in _beatsOf(lesson)) {
          for (final beat in beats) {
            final chunks = chunkMoves(beat.moves);
            final count = beat.end - beat.start;
            var next = 0;
            for (final chunk in chunks) {
              expect(chunk.start, next, reason: '${lesson.id} ${beat.moves}');
              next = chunk.end;
            }
            expect(next, count, reason: '${lesson.id} ${beat.moves}');
          }
        }
      }
    });

    test('every group has a caption in every language', () async {
      for (final locale in kSupportedLocales) {
        final l10n = await AppLocalizations.delegate.load(locale);
        for (final lesson in kLessons) {
          for (final beats in _beatsOf(lesson)) {
            for (final beat in beats) {
              final chunks = chunkMoves(beat.moves);
              for (final chunk in chunks) {
                final why =
                    '$locale ${lesson.id} [${beat.moves}] ${chunk.kind}';
                final caption = chunkCaption(l10n, beat, chunk, chunks);
                expect(caption.trim(), isNotEmpty, reason: why);
                // Every color placeholder was filled in.
                expect(caption.contains('{'), isFalse, reason: why);
              }
            }
          }
        }
      }
    });

    test('captions say why, color by color', () async {
      final l10n = await AppLocalizations.delegate.load(const Locale('en'));
      final cross = kLessons.firstWhere((l) => l.id == 'cross');
      final beat = analyzeBeats(
        size: 3,
        setup: 'z2',
        segments: const [WalkSegment('U F2', WalkCue.crossTop)],
        target: lessonGoal(cross.id).target,
      ).single;
      final chunks = chunkMoves(beat.moves);
      expect(
        chunkCaption(l10n, beat, chunks[0], chunks),
        'Turn only the top until the white-green edge sits right above the '
        'green center.',
      );
      expect(
        chunkCaption(l10n, beat, chunks[1], chunks),
        startsWith('Turn the green side twice'),
      );
      // The yellow cross: dot, then L, then line, as one flow.
      final dot = kLessons
          .firstWhere((l) => l.id == 'yellowCross')
          .examples
          .firstWhere((s) => s.id == 'yellowDot');
      final dotBeats = analyzeBeats(
        size: 3,
        setup: dot.setup,
        segments: dot.segments,
      );
      expect(
        [
          for (final b in dotBeats)
            chunkCaption(
              l10n,
              b,
              chunkMoves(b.moves).last,
              chunkMoves(b.moves),
            ),
        ],
        [l10n.capYellowDot, l10n.capYellowL, l10n.capYellowLine],
      );
    });
  });

  group('lesson list', () {
    test('big step numbers follow each track', () {
      int numberOf(String id) =>
          lessonStepNumber(kLessons.firstWhere((l) => l.id == id));
      expect(numberOf('basics'), 0);
      expect(
        [
          for (final id in [
            'cross',
            'corners',
            'middle',
            'yellowCross',
            'yellowEdges',
            'yellowCorners',
            'twistCorners',
          ])
            numberOf(id),
        ],
        [1, 2, 3, 4, 5, 6, 7],
      );
      expect(
        [
          for (final id in ['twoFirst', 'twoOll', 'twoPbl']) numberOf(id),
        ],
        [1, 2, 3],
      );
      expect(numberOf('bigIntro'), 1);
      expect(numberOf('bigParity'), 4);
    });

    test('stage pictures light the new pieces and dim the rest', () {
      for (final lesson in kLessons) {
        final data = StageCubeData.of(lesson);
        final goal = lessonGoal(lesson.id);
        if (goal.target.isEmpty) {
          expect(data.muted, isEmpty, reason: lesson.id);
          expect(data.faded, isEmpty, reason: lesson.id);
        } else {
          final (:focus, muted: _) = goalPieces(lesson.id, data.cube);
          expect(focus, isNotEmpty, reason: lesson.id);
          expect(focus.intersection(data.faded), isEmpty, reason: lesson.id);
          expect(focus.intersection(data.muted), isEmpty, reason: lesson.id);
        }
      }
    });
  });

  group('every case, move by move, at 360 x 780', () {
    for (final locale in const [Locale('en'), Locale('he')]) {
      for (final id in const [
        'twoFirst',
        'twoOll',
        'twoPbl',
        'cross',
        'corners',
        'middle',
        'yellowCross',
        'yellowEdges',
        'yellowCorners',
        'twistCorners',
        'bigCenters',
        'bigEdges',
        'bigParity',
      ]) {
        testWidgets('$id in ${locale.languageCode}', (tester) async {
          tester.view.physicalSize = const Size(360 * 3, 780 * 3);
          tester.view.devicePixelRatio = 3;
          addTearDown(tester.view.reset);
          SharedPreferences.setMockInitialValues({'onboarding_done': true});
          final prefs = await SharedPreferences.getInstance();
          final lesson = kLessons.firstWhere((l) => l.id == id);
          await tester.pumpWidget(
            ProviderScope(
              overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
              child: testApp(LessonScreen(lesson: lesson), locale: locale),
            ),
          );
          await _advance(tester, 4);
          await tester.tap(find.byKey(const ValueKey('lesson-stage-1')));
          await _advance(tester, 4);
          // The notation chips and the caption, behind the coach's "?".
          await tester.tap(find.byKey(const ValueKey('lesson-coach-info')));
          await _advance(tester, 4);
          // Every move of every example, then the finish screen.
          var guard = 0;
          while (find
                  .byKey(const ValueKey('lesson-complete'))
                  .evaluate()
                  .isEmpty &&
              guard++ < 400) {
            // Each finished example asks whether the real cube matches.
            final yes = find.byKey(const ValueKey('match-check-yes'));
            if (yes.evaluate().isNotEmpty) {
              // Let the sheet finish sliding in (or out) first.
              await tester.pump(const Duration(milliseconds: 400));
              if (yes.evaluate().isNotEmpty) {
                await tester.tap(yes);
                await tester.pump(const Duration(milliseconds: 800));
              }
              continue;
            }
            expect(find.byKey(const ValueKey('lesson-hold')), findsOneWidget);
            expect(find.byKey(const ValueKey('lesson-cue')), findsOneWidget);
            if (find.byKey(const ValueKey('lesson-phase')).evaluate().isEmpty) {
              // A concept page between stages.
              expect(tester.takeException(), isNull);
            }
            await tester.tap(find.byKey(const ValueKey('lesson-next')));
            await tester.pump(const Duration(milliseconds: 400));
            expect(tester.takeException(), isNull, reason: '$id move $guard');
            // Practice is reached through Next; the test only walks the
            // examples, then jumps to the end.
            if (find
                .text(lookupAppLocalizations(locale).lessonWalkthroughOf(1, 2))
                .evaluate()
                .isNotEmpty) {
              await tester.tap(find.byKey(const ValueKey('lesson-stage-3')));
              await _advance(tester, 4);
            }
          }
          expect(find.byKey(const ValueKey('lesson-complete')), findsOneWidget);
          expect(
            find.byKey(const ValueKey('lesson-challenge')),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull, reason: '$id complete');
        });
      }
    }
  });
}
