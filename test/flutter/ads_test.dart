import 'dart:async';
import 'dart:io';

import 'package:cube_mentor/app.dart';
import 'package:cube_mentor/core/ads/ad_config.dart';
import 'package:cube_mentor/core/ads/ad_service.dart';
import 'package:cube_mentor/core/ads/app_banner_ad.dart';
import 'package:cube_mentor/core/ads/free_entries.dart';
import 'package:cube_mentor/core/ads/interstitial_pacer.dart';
import 'package:cube_mentor/core/ads/reward_gate.dart';
import 'package:cube_mentor/features/solver_3d/solver_3d_screen.dart';
import 'package:cube_mentor/core/solver/solve_step.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/cube/cube_move.dart';
import 'package:cube_mentor/core/settings/clock.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/theme/app_theme.dart';
import 'package:cube_mentor/core/vision/scan_analyzer.dart';
import 'package:cube_mentor/features/academy/academy_screen.dart';
import 'package:cube_mentor/features/academy/lesson_screen.dart';
import 'package:cube_mentor/features/home/settings_sheet.dart';
import 'package:cube_mentor/features/scanner/camera/frame_sampler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_ad_service.dart';
import 'fake_cube_solver.dart';
import 'fake_scan_analyzer.dart';
import 'test_app.dart';

Future<SharedPreferences> _prefs([Map<String, Object> values = const {}]) {
  SharedPreferences.setMockInitialValues({'onboarding_done': true, ...values});
  return SharedPreferences.getInstance();
}

Future<void> _advance(WidgetTester tester, [int frames = 10]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void _phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.75;
  addTearDown(tester.view.reset);
}

ProviderContainer _container(
  SharedPreferences prefs,
  AdService ads, {
  DateTime Function()? clock,
}) {
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      adServiceProvider.overrideWithValue(ads),
      adsTestingBypassProvider.overrideWithValue(false),
      if (clock != null) clockProvider.overrideWithValue(clock),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

/// The whole app with [ads], after the startup consent flow.
Future<ProviderContainer> _pumpApp(
  WidgetTester tester,
  SharedPreferences prefs,
  FakeAdService ads, {
  List<Override> overrides = const [],
}) async {
  _phone(tester);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
        scanAnalyzerProvider.overrideWithValue(FakeScanAnalyzer()),
        clockProvider.overrideWithValue(() => DateTime(2026, 11, 20, 8)),
        adServiceProvider.overrideWithValue(ads),
        adsTestingBypassProvider.overrideWithValue(false),
        ...overrides,
      ],
      child: const CubeMentorApp(),
    ),
  );
  final container = ProviderScope.containerOf(
    tester.element(find.byKey(const ValueKey('root-shell'))),
  );
  await container.read(adsProvider.notifier).start();
  await _advance(tester, 4);
  return container;
}

void main() {
  group('AdConfig', () {
    test('debug builds request Google sample ad units only', () {
      const sample = 'ca-app-pub-3940256099942544';
      expect(AdConfig.useTestAdUnits, isTrue);
      for (final id in [
        AdConfig.iosAppId,
        AdConfig.bannerUnitId,
        AdConfig.rewardedUnitId,
        AdConfig.interstitialUnitId,
      ]) {
        expect(id, startsWith(sample));
      }
      expect(AdConfig.maxBannerHeight, inInclusiveRange(50, 60));
    });

    test('Android production IDs belong to the CubeMentor publisher', () {
      const publisher = 'ca-app-pub-7616557370268924';
      expect(AdConfig.androidAppId, startsWith('$publisher~'));
      for (final id in [
        AdConfig.androidBannerProduction,
        AdConfig.androidInterstitialProduction,
        AdConfig.androidRewardedProduction,
      ]) {
        expect(id, startsWith('$publisher/'));
      }
      final manifest = File('android/app/src/main/AndroidManifest.xml')
          .readAsStringSync();
      expect(manifest, contains(AdConfig.androidAppId));
    });

    test('the default ad service never touches the network', () async {
      final ads = ProviderContainer().read(adServiceProvider);
      expect(ads, isA<NoAdService>());
      expect(ads.supported, isFalse);
      expect(await ads.loadBanner(360), isNull);
      expect(await ads.showRewarded(), RewardOutcome.unsupported);
      expect(await ads.showInterstitial(), isFalse);
    });
  });

  group('ad-free testing switch', () {
    ProviderContainer bypassed(SharedPreferences prefs, FakeAdService ads) {
      final c = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          adServiceProvider.overrideWithValue(ads),
          adsTestingBypassProvider.overrideWithValue(true),
        ],
      );
      addTearDown(c.dispose);
      return c;
    }

    test('is off (ads on) unless DISABLE_ADS is passed', () {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      expect(
        c.read(adsTestingBypassProvider),
        const String.fromEnvironment('DISABLE_ADS') == 'true',
      );
    });

    test('opens every rewarded lock without a video', () async {
      final ads = FakeAdService();
      final c = bypassed(await _prefs(), ads);
      final gate = c.read(rewardGateProvider.notifier);
      for (final feature in RewardFeature.values) {
        expect(gate.isUnlocked(feature), isTrue);
        expect(await gate.unlock(feature), UnlockResult.alreadyUnlocked);
      }
      expect(ads.rewardedShown, 0);
    });

    test('skips interstitials and the consent flow', () async {
      final ads = FakeAdService();
      final c = bypassed(await _prefs(), ads);
      final pacer = c.read(interstitialPacerProvider.notifier);
      for (var i = 0; i < 10; i++) {
        await pacer.recordSolve(3);
      }
      await pacer.recordSolve(5);
      expect(await pacer.maybeShow(), isFalse);
      expect(ads.interstitialsShown, 0);
      await c.read(adsProvider.notifier).start();
      expect(ads.initializeCalls, 0);
    });

    testWidgets('hides the banner', (tester) async {
      final ads = FakeAdService();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            adServiceProvider.overrideWithValue(ads),
            adsProvider.overrideWith(
              () => PresetAdsController(const AdConsent(canRequestAds: true)),
            ),
            adsTestingBypassProvider.overrideWithValue(true),
          ],
          child: testApp(const Scaffold(body: AppBannerAd())),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const ValueKey('fake-banner')), findsNothing);
      expect(ads.bannersLoaded, 0);
    });
  });

  group('pacing rule', () {
    test('2 grace, then 2 free / 1 ad: the 5th, 8th, 11th... event', () {
      expect(
        [for (var n = 1; n <= 14; n++) AdConfig.adDueAt(n)],
        [
          false, false, // grace
          false, false, true, // 2 free, 1 ad
          false, false, true,
          false, false, true,
          false, false, true,
        ],
      );
    });
  });

  group('AdMobRewardGate', () {
    test('closing the video early keeps hints locked', () async {
      final prefs = await _prefs();
      final ads = FakeAdService(outcome: RewardOutcome.dismissed);
      final gate = _container(prefs, ads).read(rewardGateProvider.notifier);
      final result = await gate.unlock(RewardFeature.dailyHint);
      expect(result, UnlockResult.declined);
      expect(result.granted, isFalse);
      expect(gate.isUnlocked(RewardFeature.dailyHint), false);
    });

    test('no ad available (offline) unlocks for this session only', () async {
      final prefs = await _prefs();
      final ads = FakeAdService(outcome: RewardOutcome.unavailable);
      final gate = _container(prefs, ads).read(rewardGateProvider.notifier);
      final result = await gate.unlock(RewardFeature.dailyHint);
      expect(result, UnlockResult.freePass);
      expect(result.granted, isTrue);
      expect(gate.isUnlocked(RewardFeature.dailyHint), true);
      // Not persisted: the next launch offers the ad again.
      final next = _container(prefs, ads).read(rewardGateProvider.notifier);
      expect(next.isUnlocked(RewardFeature.dailyHint), false);
    });

    test('platforms without ads have everything unlocked', () async {
      final prefs = await _prefs();
      final gate = _container(
        prefs,
        const NoAdService(),
      ).read(rewardGateProvider.notifier);
      for (final feature in RewardFeature.values) {
        expect(gate.isUnlocked(feature), isTrue);
      }
    });

    test('hints unlock for the day', () async {
      final prefs = await _prefs();
      final ads = FakeAdService();
      var now = DateTime(2026, 11, 20, 9);
      final c = _container(prefs, ads, clock: () => now);
      final gate = c.read(rewardGateProvider.notifier);

      expect(await gate.unlock(RewardFeature.dailyHint), UnlockResult.rewarded);
      expect(gate.isUnlocked(RewardFeature.dailyHint), isTrue);
      now = DateTime(2026, 11, 21, 8);
      expect(gate.isUnlocked(RewardFeature.dailyHint), isFalse);
    });
  });

  group('solve interstitials', () {
    test('from the first launch: 2 grace solves, then 2 free / 1 ad', () async {
      final prefs = await _prefs();
      final ads = FakeAdService();
      final pacer = _container(
        prefs,
        ads,
      ).read(interstitialPacerProvider.notifier);
      final shown = <bool>[];
      for (var solve = 1; solve <= 8; solve++) {
        await pacer.recordSolve(3);
        shown.add(await pacer.maybeShow());
      }
      expect(shown, [false, false, false, false, true, false, false, true]);
      expect(ads.interstitialsShown, 2);
    });

    test('no ad ready: the earned ad waits for the next exit', () async {
      final prefs = await _prefs();
      final ads = FakeAdService();
      final c = _container(prefs, ads);
      final pacer = c.read(interstitialPacerProvider.notifier);
      for (var solve = 1; solve <= 5; solve++) {
        await pacer.recordSolve(2);
      }
      ads.interstitialReady = false;
      expect(await pacer.maybeShow(), isFalse);
      // Kept across a restart too.
      final again = _container(
        prefs,
        ads,
      ).read(interstitialPacerProvider.notifier);
      ads.interstitialReady = true;
      expect(await again.maybeShow(), isTrue);
      expect(await again.maybeShow(), isFalse);
    });

    test('every finished 4x4-6x6 solve earns a direct interstitial', () async {
      final prefs = await _prefs();
      final ads = FakeAdService();
      final pacer = _container(
        prefs,
        ads,
      ).read(interstitialPacerProvider.notifier);
      for (final size in [4, 5, 6]) {
        await pacer.recordSolve(size);
        expect(await pacer.maybeShow(), isTrue);
      }
      expect(ads.interstitialsShown, 3);
    });
  });

  group('free entries (Academy & Patterns)', () {
    test('from the first launch: 2 grace, then 2 free / 1 ad', () async {
      final prefs = await _prefs();
      final c = _container(prefs, FakeAdService());
      final entries = c.read(freeEntriesProvider.notifier);
      final ads = <bool>[
        for (var i = 0; i < 8; i++) await entries.take(item: 'lesson:$i'),
      ];
      expect(ads, [false, false, false, false, true, false, false, true]);
      // Survives a restart.
      expect(prefs.getInt(FreeEntries.key), 8);
      expect(_container(prefs, FakeAdService()).read(freeEntriesProvider), 8);
    });

    test(
      'every entry counts, re-opening the same item right away too',
      () async {
        final prefs = await _prefs();
        final c = _container(prefs, FakeAdService());
        final entries = c.read(freeEntriesProvider.notifier);
        for (var i = 0; i < 3; i++) {
          await entries.take(item: 'lesson:cross');
        }
        expect(c.read(freeEntriesProvider), 3);
      },
    );

    test('desktop (no ads) never counts', () async {
      final prefs = await _prefs();
      final c = _container(prefs, const NoAdService());
      final entries = c.read(freeEntriesProvider.notifier);
      for (var i = 0; i < 6; i++) {
        expect(await entries.take(), isFalse);
      }
      expect(prefs.getInt(FreeEntries.key), isNull);
    });
  });

  group('consent', () {
    test('startup runs the consent flow once', () async {
      final prefs = await _prefs();
      final ads = FakeAdService(
        consent: const AdConsent(
          canRequestAds: true,
          privacyOptionsRequired: true,
        ),
      );
      final c = _container(prefs, ads);
      await Future.wait([
        c.read(adsProvider.notifier).start(),
        c.read(adsProvider.notifier).start(),
      ]);
      expect(ads.initializeCalls, 1);
      expect(c.read(adsProvider).canRequestAds, isTrue);
      expect(c.read(adsProvider).privacyOptionsRequired, isTrue);
    });

    Future<FakeAdService> pumpSettings(
      WidgetTester tester, {
      required bool required,
      bool fails = false,
    }) async {
      _phone(tester);
      final ads = FakeAdService(
        consent: AdConsent(
          canRequestAds: true,
          privacyOptionsRequired: required,
        ),
        privacyFails: fails,
      );
      final container = _container(await _prefs(), ads);
      await container.read(adsProvider.notifier).start();
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: testApp(const Scaffold(body: SettingsSheet())),
        ),
      );
      await _advance(tester, 2);
      return ads;
    }

    testWidgets('Settings hides Privacy & ads where it is not required', (
      tester,
    ) async {
      await pumpSettings(tester, required: false);
      expect(find.byKey(const ValueKey('settings-privacy')), findsNothing);
    });

    testWidgets('Settings reopens the privacy options form', (tester) async {
      final ads = await pumpSettings(tester, required: true);
      final row = find.byKey(const ValueKey('settings-privacy'));
      await tester.ensureVisible(row);
      expect(find.text('Privacy & ads'), findsOneWidget);
      await tester.tap(row);
      await _advance(tester, 2);
      expect(ads.privacyCalls, 1);
      expect(find.byKey(const ValueKey('privacy-options-error')), findsNothing);
    });

    testWidgets('a failing privacy form shows a message', (tester) async {
      final ads = await pumpSettings(tester, required: true, fails: true);
      final row = find.byKey(const ValueKey('settings-privacy'));
      await tester.ensureVisible(row);
      await tester.tap(row);
      await _advance(tester, 4);
      expect(ads.privacyCalls, 1);
      expect(
        find.byKey(const ValueKey('privacy-options-error')),
        findsOneWidget,
      );
    });
  });

  group('banner', () {
    testWidgets('shows below the home cards, never over them', (tester) async {
      final ads = FakeAdService();
      await _pumpApp(tester, await _prefs(), ads);
      final banner = find.byKey(const ValueKey('fake-banner'));
      expect(banner, findsOneWidget);
      final slot = tester.getRect(banner);
      expect(slot.height, 50);
      final card = tester.getRect(find.byKey(const ValueKey('home-practice')));
      expect(card.bottom, lessThanOrEqualTo(slot.top));
      expect(ads.bannersLoaded, 1);
    });

    testWidgets('no fill (offline) leaves no empty box', (tester) async {
      final ads = FakeAdService(bannerHeight: null);
      await _pumpApp(tester, await _prefs(), ads);
      expect(find.byKey(const ValueKey('app-banner-ad')), findsNothing);
      expect(find.byKey(const ValueKey('fake-banner')), findsNothing);
    });

    testWidgets('no banner without ad consent', (tester) async {
      final ads = FakeAdService(consent: const AdConsent());
      await _pumpApp(tester, await _prefs(), ads);
      expect(ads.bannersLoaded, 0);
      expect(find.byKey(const ValueKey('fake-banner')), findsNothing);
    });

    testWidgets('a docked banner holds its room while it loads', (
      tester,
    ) async {
      final ads = _SlowBannerService();
      await tester.pumpWidget(
        ProviderScope(
          overrides: adsOnOverrides(ads),
          child: testApp(
            const Scaffold(
              body: SizedBox.expand(key: ValueKey('page')),
              bottomNavigationBar: DockedBanner(),
            ),
          ),
        ),
      );
      await _advance(tester, 2);
      double page() =>
          tester.getSize(find.byKey(const ValueKey('page'))).height;
      final screen = tester.getSize(find.byType(MaterialApp)).height;
      expect(page(), screen - 16 - AdConfig.maxBannerHeight);

      // The ad arrives: the page never gets shorter.
      final slot = FakeBannerSlot(AdConfig.maxBannerHeight);
      ads.answer.complete(slot);
      await _advance(tester, 2);
      expect(find.byKey(const ValueKey('fake-banner')), findsOneWidget);
      expect(page(), screen - 16 - AdConfig.maxBannerHeight);

      await tester.pumpWidget(const SizedBox());
      expect(slot.disposed, isTrue);
    });

    testWidgets('a docked banner without a fill gives its room back', (
      tester,
    ) async {
      final ads = _SlowBannerService();
      await tester.pumpWidget(
        ProviderScope(
          overrides: adsOnOverrides(ads),
          child: testApp(
            const Scaffold(
              body: SizedBox.expand(key: ValueKey('page')),
              bottomNavigationBar: DockedBanner(),
            ),
          ),
        ),
      );
      await _advance(tester, 2);
      ads.answer.complete(null);
      await _advance(tester, 2);
      expect(
        tester.getSize(find.byKey(const ValueKey('page'))).height,
        tester.getSize(find.byType(MaterialApp)).height,
      );
    });
  });

  group('Academy free entries', () {
    Future<FakeAdService> pumpAcademy(
      WidgetTester tester,
      FakeAdService ads, {
      Map<String, Object> prefs = const {},
    }) async {
      _phone(tester);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(await _prefs(prefs)),
            cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
            ...adsOnOverrides(ads),
          ],
          child: testApp(const AcademyScreen()),
        ),
      );
      await _advance(tester, 2);
      return ads;
    }

    Future<void> reveal(WidgetTester tester, Finder target) async {
      // The lesson list is lazy: scroll until the row is built.
      await tester.scrollUntilVisible(
        target,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pump();
    }

    /// Opens a lesson and comes back to the list.
    Future<void> openAndBack(WidgetTester tester, String id) async {
      final tile = find.byKey(ValueKey('lesson-$id'));
      await reveal(tester, tile);
      await tester.tap(tile);
      await _advance(tester, 8);
      expect(find.byType(LessonScreen), findsOneWidget);
      await tester.pageBack();
      await _advance(tester, 16);
    }

    testWidgets('no padlocks, counters or offers; every lesson plays', (
      tester,
    ) async {
      final ads = await pumpAcademy(tester, FakeAdService());
      final tile = find.byKey(const ValueKey('lesson-oll'));
      await reveal(tester, tile);
      expect(find.byIcon(Icons.lock_rounded), findsNothing);
      expect(find.byIcon(Icons.lock_open_rounded), findsNothing);
      await tester.tap(tile);
      await _advance(tester, 8);
      final start = find.byKey(const ValueKey('intro-start'));
      await tester.ensureVisible(start);
      await tester.tap(start);
      await _advance(tester, 8);
      expect(find.byKey(const ValueKey('lesson-part')), findsOneWidget);
      expect(ads.rewardedShown, 0);
      expect(ads.interstitialsShown, 0);
    });

    testWidgets('the 5th entry plays an interstitial with a toast, then its '
        'secret, then the lesson', (tester) async {
      final ads = await pumpAcademy(tester, FakeAdService());
      for (final id in ['cross', 'corners', 'middle', 'f2l']) {
        await openAndBack(tester, id);
      }
      expect(ads.interstitialsShown, 0);
      final tile = find.byKey(const ValueKey('lesson-oll'));
      await reveal(tester, tile);
      await tester.tap(tile);
      await _advance(tester, 4);
      expect(ads.interstitialsShown, 1);
      expect(
        find.text('Unlocking 2 more free lessons & patterns…'),
        findsWidgets,
      );
      await _advance(tester, 8);
      // The "Secret Unlocked!" sheet comes first, never over the lesson.
      expect(find.byKey(const ValueKey('secret-reveal-sheet')), findsOneWidget);
      expect(find.byType(LessonScreen), findsNothing);
      await tester.tap(find.byKey(const ValueKey('secret-awesome')));
      await _advance(tester, 12);
      expect(find.byType(LessonScreen), findsOneWidget);
      expect(find.byKey(const ValueKey('secret-reveal-sheet')), findsNothing);
      await tester.pageBack();
      await _advance(tester, 16);
      // The next two are free again.
      await openAndBack(tester, 'pll');
      expect(ads.interstitialsShown, 1);
    });

    testWidgets('"Meet the cube" and re-opened lessons count too', (
      tester,
    ) async {
      final ads = await pumpAcademy(
        tester,
        FakeAdService(),
        prefs: {FreeEntries.key: 4},
      );
      final container = ProviderScope.containerOf(
        tester.element(find.byType(AcademyScreen)),
      );
      // The warm-up is the 5th counted entry: the ad, its secret, then
      // the lesson.
      final basics = find.byKey(const ValueKey('lesson-basics'));
      await reveal(tester, basics);
      await tester.tap(basics);
      await _advance(tester, 12);
      expect(ads.interstitialsShown, 1);
      await tester.tap(find.byKey(const ValueKey('secret-awesome')));
      await _advance(tester, 12);
      expect(find.byType(LessonScreen), findsOneWidget);
      await tester.pageBack();
      await _advance(tester, 16);
      expect(container.read(freeEntriesProvider), 5);
      // Re-opening it right away counts as a new (free) entry.
      await openAndBack(tester, 'basics');
      await openAndBack(tester, 'basics');
      expect(container.read(freeEntriesProvider), 7);
      expect(ads.interstitialsShown, 1);
    });

    testWidgets('no ad ready: the lesson still opens right away', (
      tester,
    ) async {
      final ads = FakeAdService()..interstitialReady = false;
      await pumpAcademy(tester, ads, prefs: {FreeEntries.key: 4});
      await openAndBack(tester, 'oll');
      expect(ads.interstitialsShown, 0);
    });
  });

  group('big-cube solves', () {
    testWidgets('never gated; leaving a finished 4x4 solve plays an '
        'interstitial', (tester) async {
      _phone(tester);
      final ads = FakeAdService();
      final solver = FakeCubeSolver(
        bigCubes: true,
        plan: const SolvePlan(
          method: 'reduction',
          steps: [
            SolveStep(
              cubeState: '',
              phaseName: 'centers',
              moveNotation: 'R',
              explanationKey: 'centers',
            ),
          ],
        ),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(await _prefs()),
            cubeSolverProvider.overrideWithValue(solver),
            ...adsOnOverrides(ads),
          ],
          child: testApp(
            Solver3DScreen(
              size: 4,
              initialCube: CubeState.solved(4)
                  .applyAll(MoveNotation.parseSequence("R U R' U'", 4)),
            ),
          ),
        ),
      );
      await _advance(tester, 4);

      await tester.tap(find.byKey(const ValueKey('solve')));
      await _advance(tester, 8);
      expect(solver.calls, hasLength(1));
      // No unlock sheet, no rewarded video: solving is never gated.
      expect(find.byKey(const ValueKey('reward-unlock-sheet')), findsNothing);
      expect(ads.rewardedShown, 0);
      // Play the solution to the end: nothing plays during the solve.
      await tester.tap(find.byKey(const ValueKey('playback-next')));
      await _advance(tester, 20);
      expect(ads.interstitialsShown, 0);
      // Leaving it ("Solve again" on the Solved! card) plays the
      // interstitial, then its secret, before the next solve.
      expect(find.byKey(const ValueKey('guided-solved')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('guided-solved-again')));
      await _advance(tester, 8);
      expect(ads.interstitialsShown, 1);
      expect(find.byKey(const ValueKey('secret-reveal-sheet')), findsOneWidget);
      expect(solver.calls, hasLength(1));
      await tester.tap(find.byKey(const ValueKey('secret-awesome')));
      await _advance(tester, 12);
      expect(solver.calls, hasLength(2));
    });
  });

  group('Android 16 readiness', () {
    test('scan sampling follows the device rotation on large screens', () {
      // Phones: portrait, the sensor's own rotation.
      expect(sensorToDisplayRotation(90, DeviceOrientation.portraitUp), 90);
      // Tablets in landscape need a quarter turn less (or more).
      expect(sensorToDisplayRotation(90, DeviceOrientation.landscapeLeft), 0);
      expect(
        sensorToDisplayRotation(90, DeviceOrientation.landscapeRight),
        180,
      );
      expect(sensorToDisplayRotation(270, DeviceOrientation.portraitDown), 90);
    });

    test('tall scripts get roomier line heights', () {
      for (final code in AppTheme.tallScriptLanguages) {
        final theme = AppTheme.dark(languageCode: code).textTheme;
        for (final style in [
          theme.headlineLarge,
          theme.titleLarge,
          theme.titleMedium,
          theme.bodySmall,
          theme.labelMedium,
        ]) {
          expect(
            style!.height,
            greaterThanOrEqualTo(AppTheme.tallScriptMinHeight),
            reason: code,
          );
          expect(style.leadingDistribution, TextLeadingDistribution.even);
        }
      }
      // Latin keeps its tighter headline rhythm.
      expect(
        AppTheme.dark(languageCode: 'en').textTheme.headlineLarge!.height,
        1.15,
      );
    });
  });
}

/// Answers the banner request when told to.
class _SlowBannerService extends FakeAdService {
  final Completer<BannerSlot?> answer = Completer();

  @override
  Future<BannerSlot?> loadBanner(int width) => answer.future;
}
