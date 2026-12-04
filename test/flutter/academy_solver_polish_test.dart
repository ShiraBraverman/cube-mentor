import 'package:cube_mentor/core/cube/cube_move.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/features/academy/academy_screen.dart';
import 'package:cube_mentor/features/academy/lesson_screen.dart';
import 'package:cube_mentor/features/academy/model/lesson_catalog.dart';
import 'package:cube_mentor/features/academy/widgets/lesson_coach.dart';
import 'package:cube_mentor/features/solver_3d/model/cube_session.dart';
import 'package:cube_mentor/features/solver_3d/solver_3d_screen.dart';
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

Future<void> _phone(WidgetTester tester) async {
  tester.view.physicalSize = const Size(360 * 3, 780 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  Locale locale = const Locale('en'),
}) async {
  await _phone(tester);
  SharedPreferences.setMockInitialValues({'onboarding_done': true});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: testApp(screen, locale: locale),
    ),
  );
  await _advance(tester, 4);
}

ProviderContainer _scope(WidgetTester tester, Type type) =>
    ProviderScope.containerOf(tester.element(find.byType(type)));

void main() {
  for (final locale in const [Locale('en'), Locale('he')]) {
    final code = locale.languageCode;

    testWidgets('lesson hold pill re-centers the cube ($code)', (tester) async {
      final lesson = kLessons.firstWhere((l) => l.id == 'yellowCross');
      await _pump(tester, LessonScreen(lesson: lesson), locale: locale);
      await tester.tap(find.byKey(const ValueKey('lesson-stage-1')));
      await _advance(tester, 4);
      expect(find.byKey(const ValueKey('hold-pill-recenter')), findsOneWidget);
      final container = _scope(tester, LessonScreen);
      final before = container.read(cubeSessionProvider(3)).viewResets;
      await tester.tap(find.byKey(const ValueKey('hold-pill-tap')));
      await _advance(tester, 4);
      expect(container.read(cubeSessionProvider(3)).viewResets, before + 1);
      expect(tester.takeException(), isNull);
    });

    testWidgets('every example ends with a celebration ($code)', (
      tester,
    ) async {
      final lesson = kLessons.firstWhere((l) => l.id == 'yellowCross');
      await _pump(tester, LessonScreen(lesson: lesson), locale: locale);
      await tester.tap(find.byKey(const ValueKey('lesson-stage-1')));
      await _advance(tester, 4);
      final container = _scope(tester, LessonScreen);
      var guard = 0;
      while (!container.read(cubeSessionProvider(3)).isComplete &&
          guard++ < 80) {
        expect(find.byKey(const ValueKey('lesson-round-done')), findsNothing);
        await tester.tap(find.byKey(const ValueKey('lesson-next')));
        await _advance(tester, 12);
      }
      expect(find.byKey(const ValueKey('lesson-round-done')), findsOneWidget);
      expect(find.byKey(const ValueKey('celebration-message')), findsOneWidget);
      // Next moves on to example 2; the card stays with example 1.
      await tester.tap(find.byKey(const ValueKey('lesson-next')));
      await _advance(tester, 8);
      expect(find.byKey(const ValueKey('lesson-round-done')), findsNothing);
      await _advance(tester, 60);
      expect(tester.takeException(), isNull);
    });

    testWidgets('algorithm cards open a hands-on practice ($code)', (
      tester,
    ) async {
      final lesson = kLessons.firstWhere((l) => l.id == 'yellowCross');
      await _pump(tester, LessonScreen(lesson: lesson), locale: locale);
      final button = find.byKey(
        const ValueKey('algorithm-practice-yellowCross'),
      );
      await tester.ensureVisible(button);
      await _advance(tester, 2);
      await tester.tap(button);
      await _advance(tester, 12);
      expect(find.byKey(const ValueKey('algorithm-practice')), findsOneWidget);
      expect(tester.takeException(), isNull, reason: 'sheet');
      final container = _scope(tester, LessonScreen);
      final start = container.read(cubeSessionProvider(3)).cube;
      // Held yellow on top, the white face down: the last layer's stage.
      expect(start.faceColors(kNormalUp)[4], StickerColor.yellow);
      expect(start.faceColors(kNormalDown).toSet(), {StickerColor.white});
      for (var i = 0; i < 6; i++) {
        await tester.tap(find.byKey(const ValueKey('algorithm-practice-next')));
        await _advance(tester, 14);
      }
      final done = container.read(cubeSessionProvider(3));
      expect(done.isComplete, isTrue);
      final top = done.cube.faceColors(kNormalUp);
      expect([1, 3, 5, 7].every((i) => top[i] == StickerColor.yellow), isTrue);
      expect(
        find.byKey(const ValueKey('algorithm-practice-again')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('celebration-card')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('algorithm-practice-again')));
      await _advance(tester, 8);
      expect(container.read(cubeSessionProvider(3)).playbackIndex, 0);
      await tester.tap(find.byKey(const ValueKey('algorithm-practice-close')));
      await _advance(tester, 12);
      expect(find.byKey(const ValueKey('algorithm-practice')), findsNothing);
      await _advance(tester, 40);
      expect(tester.takeException(), isNull);
    });

    testWidgets('algorithm practice buttons clear the navigation bar ($code)', (
      tester,
    ) async {
      final lesson = kLessons.firstWhere((l) => l.id == 'yellowCross');
      // A 360 x 780 phone with a 48 dp system navigation bar and status bar.
      tester.view.padding = const FakeViewPadding(top: 24 * 3, bottom: 48 * 3);
      tester.view.viewPadding = const FakeViewPadding(
        top: 24 * 3,
        bottom: 48 * 3,
      );
      await _pump(tester, LessonScreen(lesson: lesson), locale: locale);
      final button = find.byKey(
        const ValueKey('algorithm-practice-yellowCross'),
      );
      await tester.ensureVisible(button);
      await _advance(tester, 2);
      await tester.tap(button);
      await _advance(tester, 20);
      const navBarTop = 780.0 - 48;
      for (final key in const [
        'algorithm-practice-prev',
        'algorithm-practice-next',
      ]) {
        final rect = tester.getRect(find.byKey(ValueKey(key)));
        expect(rect.height, greaterThanOrEqualTo(48), reason: key);
        final gap = navBarTop - rect.bottom;
        expect(gap, inInclusiveRange(16, 24), reason: '$key gap $gap');
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('Academy size chips fit edge to edge on two lines ($code)', (
      tester,
    ) async {
      await _pump(tester, const AcademyScreen(), locale: locale);
      final row = tester.getRect(find.byKey(const ValueKey('academy-sizes')));
      expect(row.left, greaterThanOrEqualTo(0));
      expect(row.right, lessThanOrEqualTo(360));
      for (final key in [
        'academy-size-all',
        for (final s in [2, 3, 4, 5, 6]) 'academy-size-$s',
      ]) {
        final chip = tester.getRect(find.byKey(ValueKey(key)));
        expect(chip.left, greaterThanOrEqualTo(row.left - 0.5), reason: key);
        expect(chip.right, lessThanOrEqualTo(row.right + 0.5), reason: key);
        expect(chip.top, closeTo(row.top, 6), reason: key);
      }
      expect(find.text('0 / 30'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('solver hold pill names the hold and re-centers ($code)', (
      tester,
    ) async {
      await _pump(
        tester,
        Solver3DScreen(
          size: 3,
          initialCube: CubeState.solved(3)
              .applyAll(MoveNotation.parseSequence("R U x", 3)),
        ),
        locale: locale,
      );
      expect(find.byKey(const ValueKey('solver-hold-pill')), findsOneWidget);
      expect(find.byKey(const ValueKey('reset-view')), findsNothing);
      final container = _scope(tester, Solver3DScreen);
      await tester.tap(find.byKey(const ValueKey('hold-pill-tap')));
      await _advance(tester, 4);
      expect(container.read(cubeSessionProvider(3)).viewResets, 1);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the checklist scrolls the current line into view', (
    tester,
  ) async {
    await _phone(tester);
    List<CoachItem> items(int current) => [
      for (var i = 0; i < 9; i++)
        CoachItem(
          // The test font draws every glyph a full em wide: short lines.
          'Step $i',
          i < current
              ? CoachItemState.done
              : (i == current
                    ? CoachItemState.current
                    : CoachItemState.upcoming),
        ),
    ];
    Widget box(int current) => testApp(
      Scaffold(
        body: Center(
          child: SizedBox(
            key: const ValueKey('box'),
            width: 320,
            height: 110,
            child: CoachChecklist(items: items(current)),
          ),
        ),
      ),
    );
    await tester.pumpWidget(box(0));
    await tester.pumpAndSettle();
    final boxRect = tester.getRect(find.byKey(const ValueKey('box')));
    for (final current in [3, 6, 8, 2]) {
      await tester.pumpWidget(box(current));
      await tester.pumpAndSettle();
      final line = tester.getRect(
        find.byKey(const ValueKey('coach-item-current')),
      );
      expect(line.top, greaterThanOrEqualTo(boxRect.top - 1));
      expect(line.bottom, lessThanOrEqualTo(boxRect.bottom + 1));
    }
    // The learner can still scroll it by hand.
    await tester.drag(
      find.byKey(const ValueKey('coach-scroll')),
      const Offset(0, -60),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
