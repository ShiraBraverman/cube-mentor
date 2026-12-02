import 'package:cube_mentor/app.dart';
import 'package:cube_mentor/core/settings/clock.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/theme/ui_kit.dart';
import 'package:cube_mentor/features/home/cube_carousel.dart';
import 'package:cube_mentor/features/home/home_controller.dart';
import 'package:cube_mentor/features/solver_3d/solver_3d_screen.dart';
import 'package:cube_mentor/shared/widgets/game_glyphs.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_cube_solver.dart';

Future<ProviderContainer> _pumpHome(
  WidgetTester tester, {
  String? locale,
  Map<String, Object> values = const {},
}) async {
  SharedPreferences.setMockInitialValues({
    'app_locale': ?locale,
    'onboarding_done': true,
    ...values,
  });
  final prefs = await SharedPreferences.getInstance();
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.75;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 16, 8)),
      ],
      child: const CubeMentorApp(),
    ),
  );
  await _advance(tester, 2);
  return ProviderScope.containerOf(
    tester.element(find.byKey(const ValueKey('cube-carousel'))),
  );
}

/// The carousel and stage animate forever: pump fixed frames.
Future<void> _advance(WidgetTester tester, [int frames = 10]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

String _heroSize(WidgetTester tester) =>
    tester.widget<Text>(find.byKey(const ValueKey('hero-size'))).data!;

void main() {
  testWidgets('the chevrons loop 2x2 -> ... -> 6x6 -> 2x2 both ways', (
    tester,
  ) async {
    final container = await _pumpHome(tester);
    int selected() => container.read(selectedCubeSizeProvider);
    expect(_heroSize(tester), '3×3');

    final next = find.byKey(const ValueKey('carousel-next'));
    final prev = find.byKey(const ValueKey('carousel-prev'));
    for (final size in [4, 5, 6]) {
      await tester.tap(next);
      await _advance(tester);
      expect(_heroSize(tester), '$size×$size');
      expect(selected(), size);
    }
    // No "coming soon" cube: 6x6 wraps straight to 2x2.
    expect(find.byKey(const ValueKey('size-soon')), findsNothing);
    await tester.tap(next);
    await _advance(tester);
    expect(_heroSize(tester), '2×2');
    expect(selected(), 2);

    // Backwards across the seam too.
    await tester.tap(prev);
    await _advance(tester);
    expect(_heroSize(tester), '6×6');
    expect(selected(), 6);
  });

  testWidgets('the chosen size survives a cold restart', (tester) async {
    final container = await _pumpHome(tester);
    await tester.tap(find.byKey(const ValueKey('size-5')));
    await _advance(tester);
    expect(container.read(selectedCubeSizeProvider), 5);
    final prefs = container.read(sharedPreferencesProvider);
    expect(prefs.getInt('home_cube_size'), 5);

    // A fresh app on the same storage opens on the 5x5.
    await tester.pumpWidget(const SizedBox());
    await _pumpHome(tester, values: {'home_cube_size': 5});
    expect(_heroSize(tester), '5×5');
    // A broken stored value falls back to the 3x3.
    await tester.pumpWidget(const SizedBox());
    await _pumpHome(tester, values: {'home_cube_size': 9});
    expect(_heroSize(tester), '3×3');
  });

  testWidgets('a tap on the cube opens the 3D Playground on that size', (
    tester,
  ) async {
    await _pumpHome(tester);
    expect(find.byKey(const ValueKey('carousel-play')), findsOneWidget);
    expect(find.text('Play in 3D'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('size-4')));
    await _advance(tester);
    await tester.tap(find.byKey(const ValueKey('cube-carousel')));
    await _advance(tester, 12);
    final screen = tester.widget<Solver3DScreen>(find.byType(Solver3DScreen));
    expect(screen.size, 4);
  });

  testWidgets('the "Play in 3D" button opens the 3D Playground too', (
    tester,
  ) async {
    await _pumpHome(tester);
    await tester.tap(find.byKey(const ValueKey('carousel-play')));
    await _advance(tester, 12);
    expect(tester.widget<Solver3DScreen>(find.byType(Solver3DScreen)).size, 3);
  });

  testWidgets('a one-time coach mark shows a hand tapping the cube', (
    tester,
  ) async {
    final container = await _pumpHome(tester, values: const {});
    expect(find.byKey(const ValueKey('home-coach-hand')), findsOneWidget);
    // Any touch on the cube dismisses it for good.
    await tester.tap(find.byKey(const ValueKey('size-4')));
    await tester.drag(
      find.byKey(const ValueKey('cube-carousel')),
      const Offset(0, 40),
    );
    await _advance(tester);
    expect(find.byKey(const ValueKey('home-coach-hand')), findsNothing);
    expect(container.read(homeCoachSeenProvider), isTrue);
  });

  testWidgets('one cube at rest; a swipe fades it out at the edge', (
    tester,
  ) async {
    await _pumpHome(tester);
    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    final pages = tester.getRect(find.byType(PageView));
    // Edge to edge, past the page gutters.
    expect(pages.left, lessThanOrEqualTo(0.5));
    expect(pages.right, greaterThanOrEqualTo(screen.width - 0.5));
    final view = tester.widget<PageView>(find.byType(PageView));
    expect(view.controller!.viewportFraction, 1.0);

    double opacityOf(int size) => tester
        .widget<Opacity>(
          find
              .ancestor(
                of: find.byKey(ValueKey('carousel-cube-$size')),
                matching: find.byType(Opacity),
              )
              .first,
        )
        .opacity;
    // Only the centered 3x3 is on screen, solid; no neighbours peek in.
    expect(opacityOf(3), closeTo(1, 0.01));
    for (final size in [2, 4]) {
      expect(find.byKey(ValueKey('carousel-cube-$size')), findsNothing);
    }
    // Mid-swipe the outgoing cube fades as it slides, the incoming one
    // fades in from the other edge.
    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(PageView)),
    );
    for (var i = 0; i < 6; i++) {
      await gesture.moveBy(const Offset(-20, 0));
      await tester.pump();
    }
    expect(opacityOf(3), inExclusiveRange(0, 1));
    expect(opacityOf(4), inInclusiveRange(0, 0.2));
    await gesture.up();
    await _advance(tester);

    // Fully transparent by the time its center reaches the screen edge.
    expect(carouselOpacity(0), 1);
    expect(carouselOpacity(0.3), inExclusiveRange(0, 1));
    expect(carouselOpacity(kCarouselFadeOut), 0);
    expect(carouselOpacity(-1), 0);
  });

  testWidgets('the daily card shows the streak', (tester) async {
    await _pumpHome(
      tester,
      values: {'daily_last_day': '2026-11-15', 'daily_streak': 4},
    );
    final card = find.byKey(const ValueKey('home-practice'));
    expect(
      find.descendant(of: card, matching: find.text('4 days')),
      findsOneWidget,
    );
    // The flame is a painted glyph, never an emoji.
    expect(
      find.descendant(
        of: card,
        matching: find.byWidgetPredicate(
          (w) => w is GameGlyph && w.glyph == Glyph.flame,
        ),
      ),
      findsOneWidget,
    );
    // The daily challenge is always a 3x3.
    expect(
      find.descendant(of: card, matching: find.text('3×3')),
      findsOneWidget,
    );
  });

  testWidgets('a sideways swipe anywhere on the hero switches cubes', (
    tester,
  ) async {
    final container = await _pumpHome(tester);
    final hero = find.byKey(const ValueKey('cube-carousel'));
    // Swipe left from beside the cube: next cube.
    await tester.dragFrom(
      tester.getTopLeft(hero) + const Offset(30, 40),
      const Offset(-220, 0),
    );
    await _advance(tester);
    expect(_heroSize(tester), '4×4');
    expect(container.read(selectedCubeSizeProvider), 4);

    // A quick flick back from the cube's center: previous cube.
    await tester.flingFrom(tester.getCenter(hero), const Offset(120, 0), 1200);
    await _advance(tester);
    expect(_heroSize(tester), '3×3');

    // A short, slow nudge springs back to the same cube.
    await tester.dragFrom(tester.getCenter(hero), const Offset(-40, 0));
    await _advance(tester);
    expect(_heroSize(tester), '3×3');
  });

  testWidgets('dragging up, down or diagonally orbits instead of scrolling', (
    tester,
  ) async {
    await _pumpHome(tester);
    final hero = find.byKey(const ValueKey('cube-carousel'));
    final scroll = tester.state<ScrollableState>(find.byType(Scrollable).first);
    final before = scroll.position.pixels;

    final gesture = await tester.startGesture(tester.getCenter(hero));
    for (var i = 0; i < 10; i++) {
      await gesture.moveBy(const Offset(14, -20));
      await tester.pump(const Duration(milliseconds: 16));
    }
    // Once orbiting, sideways travel keeps turning the cube.
    for (var i = 0; i < 10; i++) {
      await gesture.moveBy(const Offset(-30, 0));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await _advance(tester);

    expect(_heroSize(tester), '3×3', reason: 'no page change');
    expect(scroll.position.pixels, before, reason: 'the page did not scroll');
    expect(tester.takeException(), isNull);
  });

  testWidgets('the glowing ring under the cube keeps turning', (tester) async {
    await _pumpHome(tester);
    double rotation() => tester
        .widget<CubeStage>(find.byKey(const ValueKey('cube-stage')))
        .rotation;
    final first = rotation();
    await _advance(tester, 20);
    final second = rotation();
    expect(second, isNot(first));
    await _advance(tester, 20);
    expect(rotation(), isNot(second));
  });

  testWidgets('in Hebrew the loop runs right to left', (tester) async {
    final container = await _pumpHome(tester, locale: 'he');
    final hero = find.byKey(const ValueKey('cube-carousel'));
    // In RTL the next cube comes in from the left: swipe right.
    await tester.dragFrom(tester.getCenter(hero), const Offset(220, 0));
    await _advance(tester);
    expect(container.read(selectedCubeSizeProvider), 4);

    expect(find.byIcon(Icons.local_fire_department_rounded), findsNothing);
    expect(find.text('האתגר של היום מחכה'), findsOneWidget);
    expect(find.text('טיימר ואתגר יומי'), findsOneWidget);
  });
}
