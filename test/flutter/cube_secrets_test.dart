import 'package:cube_mentor/core/ads/ad_config.dart';
import 'package:cube_mentor/core/ads/ad_service.dart';
import 'package:cube_mentor/core/ads/free_entries.dart';
import 'package:cube_mentor/core/ads/interstitial_pacer.dart';
import 'package:cube_mentor/core/ads/reward_gate.dart';
import 'package:cube_mentor/core/l10n/generated/app_localizations.dart';
import 'package:cube_mentor/core/secrets/cube_secrets.dart';
import 'package:cube_mentor/core/secrets/secret_texts.dart';
import 'package:cube_mentor/core/settings/clock.dart';
import 'package:cube_mentor/core/settings/locale_controller.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/features/home/home_screen.dart';
import 'package:cube_mentor/features/secrets/cube_secrets_screen.dart';
import 'package:cube_mentor/features/secrets/secret_reveal_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_ad_service.dart';
import 'test_app.dart';

final _en = lookupAppLocalizations(const Locale('en'));
final _he = lookupAppLocalizations(const Locale('he'));

Future<SharedPreferences> _prefs([Map<String, Object> values = const {}]) {
  SharedPreferences.setMockInitialValues({'onboarding_done': true, ...values});
  return SharedPreferences.getInstance();
}

ProviderContainer _container(SharedPreferences prefs, AdService ads) {
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      adServiceProvider.overrideWithValue(ads),
      adsTestingBypassProvider.overrideWithValue(false),
      clockProvider.overrideWithValue(() => DateTime(2026, 11, 20, 8)),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

/// A 360 x 780 dp phone.
void _phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

Future<void> _advance(WidgetTester tester, [int frames = 12]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// [home] in a themed app with the root [SecretRevealHost], like the real
/// app. Returns the provider container.
Future<ProviderContainer> _pump(
  WidgetTester tester,
  Widget home,
  SharedPreferences prefs, {
  AdService ads = const NoAdService(),
  bool adsBypass = false,
  Locale locale = const Locale('en'),
}) async {
  _phone(tester);
  final navigatorKey = GlobalKey<NavigatorState>();
  final app = testApp(home, locale: locale) as MaterialApp;
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        adServiceProvider.overrideWithValue(ads),
        adsTestingBypassProvider.overrideWithValue(adsBypass),
        clockProvider.overrideWithValue(() => DateTime(2026, 11, 20, 8)),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        theme: app.theme,
        locale: app.locale,
        supportedLocales: app.supportedLocales,
        localizationsDelegates: app.localizationsDelegates,
        builder: (context, child) =>
            SecretRevealHost(navigatorKey: navigatorKey, child: child!),
        home: home,
      ),
    ),
  );
  await _advance(tester, 4);
  return ProviderScope.containerOf(tester.element(find.byWidget(home)));
}

void main() {
  group('UNLOCK_ALL_SECRETS build flag', () {
    test('is off unless it is passed', () async {
      final passed =
          const String.fromEnvironment('UNLOCK_ALL_SECRETS') == 'true';
      final container = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(await _prefs({})),
        ],
      );
      addTearDown(container.dispose);
      expect(container.read(unlockAllSecretsProvider), passed);
      expect(
        container.read(cubeSecretsProvider).unlocked,
        passed ? kCubeSecretCount : 0,
      );
    });

    test('reveals every secret and never touches stored progress', () async {
      final prefs = await _prefs({CubeSecrets.key: 3});
      final container = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          unlockAllSecretsProvider.overrideWithValue(true),
        ],
      );
      addTearDown(container.dispose);
      final state = container.read(cubeSecretsProvider);
      expect(state.unlocked, 100);
      expect(state.allFound, isTrue);
      expect(state.pendingReveal, isNull);
      final secrets = container.read(cubeSecretsProvider.notifier);
      expect(await secrets.recordAdFinished(), isNull);
      expect(prefs.getInt(CubeSecrets.key), 3);
    });
  });

  group('the 100 ranked secrets', () {
    test('there are exactly 100, all different', () {
      expect(kCubeSecretCount, 100);
      final english = <String>{};
      for (var n = 1; n <= kCubeSecretCount; n++) {
        final en = cubeSecretText(_en, n);
        expect(en.trim(), isNotEmpty, reason: '#$n');
        // The app's trademark rule.
        expect(en, isNot(contains("Rubik's")), reason: '#$n');
        english.add(en);
      }
      expect(english, hasLength(kCubeSecretCount), reason: 'duplicates');
      expect(() => cubeSecretText(_en, 0), throwsRangeError);
      expect(() => cubeSecretText(_en, 101), throwsRangeError);
    });

    for (final language in kAppLanguages.where((l) => l.tag != 'en')) {
      test('every secret is translated in ${language.tag}', () {
        final l10n = lookupAppLocalizations(language.locale);
        final texts = <String>{};
        for (var n = 1; n <= kCubeSecretCount; n++) {
          final text = cubeSecretText(l10n, n);
          expect(text.trim(), isNotEmpty, reason: '#$n');
          expect(
            text,
            isNot(cubeSecretText(_en, n)),
            reason: '#$n still carries the English text',
          );
          expect(text, isNot(contains("Rubik's")), reason: '#$n');
          expect(text, isNot(contains('[[')), reason: '#$n raw markup');
          texts.add(text);
        }
        expect(texts, hasLength(kCubeSecretCount), reason: 'duplicates');
      });
    }

    test('#1 is the 43-quintillion hook', () {
      expect(cubeSecretText(_en, 1), contains('43,252,003,274,489,856,000'));
      expect(cubeSecretText(_en, 2), contains('20 moves'));
    });

    test('no secret uses a standard emoji', () {
      final emoji = RegExp(
        r'[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}\u{2B00}-\u{2BFF}\u{FE0F}]',
        unicode: true,
      );
      for (final language in kAppLanguages) {
        final l10n = lookupAppLocalizations(language.locale);
        for (var n = 1; n <= kCubeSecretCount; n++) {
          expect(
            emoji.hasMatch(cubeSecretText(l10n, n)),
            isFalse,
            reason: '${language.tag} #$n',
          );
        }
      }
    });
  });

  group('sequential unlocks', () {
    test('each finished ad reveals the next secret: #1, #2, #3', () async {
      final prefs = await _prefs();
      final container = _container(prefs, FakeAdService());
      final secrets = container.read(cubeSecretsProvider.notifier);
      expect(container.read(cubeSecretsProvider).unlocked, 0);

      for (var n = 1; n <= 3; n++) {
        expect(await secrets.recordAdFinished(), n);
        final state = container.read(cubeSecretsProvider);
        expect(state.unlocked, n);
        expect(state.pendingReveal, n);
        expect(state.next, n + 1);
        expect(prefs.getInt(CubeSecrets.key), n);
      }
      secrets.clearReveal(3);
      expect(container.read(cubeSecretsProvider).pendingReveal, isNull);
    });

    test('the count persists in shared preferences across restarts', () async {
      final prefs = await _prefs();
      final first = _container(prefs, FakeAdService());
      await first.read(cubeSecretsProvider.notifier).recordAdFinished();
      await first.read(cubeSecretsProvider.notifier).recordAdFinished();
      expect(prefs.getInt('unlockedFactsCount'), 2);

      final restarted = _container(prefs, FakeAdService());
      final state = restarted.read(cubeSecretsProvider);
      expect(state.unlocked, 2);
      // A restart never replays an old sheet.
      expect(state.pendingReveal, isNull);
    });

    test('stops at the last secret', () async {
      final prefs = await _prefs({CubeSecrets.key: kCubeSecretCount - 1});
      final container = _container(prefs, FakeAdService());
      final secrets = container.read(cubeSecretsProvider.notifier);
      expect(await secrets.recordAdFinished(), kCubeSecretCount);
      expect(container.read(cubeSecretsProvider).allFound, isTrue);
      expect(await secrets.recordAdFinished(), isNull);
      expect(prefs.getInt(CubeSecrets.key), kCubeSecretCount);
    });

    test('a corrupt stored count is clamped', () async {
      final prefs = await _prefs({CubeSecrets.key: 999});
      final container = _container(prefs, FakeAdService());
      expect(container.read(cubeSecretsProvider).unlocked, kCubeSecretCount);
    });
  });

  group('every ad type reveals a secret', () {
    test('an interstitial after quick solves', () async {
      final prefs = await _prefs({InterstitialPacer.pendingKey: true});
      final ads = FakeAdService();
      final container = _container(prefs, ads);
      expect(
        await container.read(interstitialPacerProvider.notifier).maybeShow(),
        isTrue,
      );
      expect(container.read(cubeSecretsProvider).unlocked, 1);
    });

    test('no interstitial ready: no secret', () async {
      final prefs = await _prefs({InterstitialPacer.pendingKey: true});
      final ads = FakeAdService()..interstitialReady = false;
      final container = _container(prefs, ads);
      await container.read(interstitialPacerProvider.notifier).maybeShow();
      expect(container.read(cubeSecretsProvider).unlocked, 0);
    });

    testWidgets('the Academy / Pattern Library entry interstitial', (
      tester,
    ) async {
      final prefs = await _prefs({FreeEntries.key: 4});
      final ads = FakeAdService();
      final container = await _pump(
        tester,
        Scaffold(
          body: Consumer(
            builder: (context, ref, _) => TextButton(
              key: const ValueKey('enter'),
              onPressed: () => passFreeEntry(context, ref),
              child: const Text('Enter'),
            ),
          ),
        ),
        prefs,
        ads: ads,
      );
      await tester.tap(find.byKey(const ValueKey('enter')));
      await _advance(tester, 20);
      expect(ads.interstitialsShown, 1);
      expect(container.read(cubeSecretsProvider).unlocked, 1);
      expect(find.text('Secret Unlocked! (#1)'), findsOneWidget);
    });

    test('a rewarded video watched to the end', () async {
      final prefs = await _prefs();
      final container = _container(prefs, FakeAdService());
      final gate = container.read(rewardGateProvider.notifier);
      expect(await gate.unlock(RewardFeature.dailyHint), UnlockResult.rewarded);
      expect(container.read(cubeSecretsProvider).unlocked, 1);
    });

    test('a rewarded video closed early or missing: no secret', () async {
      final prefs = await _prefs();
      for (final outcome in [
        RewardOutcome.dismissed,
        RewardOutcome.unavailable,
      ]) {
        final container = _container(prefs, FakeAdService(outcome: outcome));
        await container
            .read(rewardGateProvider.notifier)
            .unlock(RewardFeature.dailyHint);
        expect(container.read(cubeSecretsProvider).unlocked, 0);
      }
    });
  });

  group('Secret Unlocked sheet', () {
    testWidgets('pops up after each ad with the next fact', (tester) async {
      final prefs = await _prefs();
      final container = await _pump(tester, const HomeScreen(), prefs);

      await container.read(cubeSecretsProvider.notifier).recordAdFinished();
      await _advance(tester, 20);
      expect(find.byKey(const ValueKey('secret-reveal-sheet')), findsOneWidget);
      expect(find.text('Secret Unlocked! (#1)'), findsOneWidget);
      expect(find.text(cubeSecretText(_en, 1)), findsOneWidget);
      expect(container.read(cubeSecretsProvider).pendingReveal, isNull);

      await tester.tap(find.byKey(const ValueKey('secret-awesome')));
      await _advance(tester, 12);
      expect(find.byKey(const ValueKey('secret-reveal-sheet')), findsNothing);

      // The second ad reveals #2.
      await container.read(cubeSecretsProvider.notifier).recordAdFinished();
      await _advance(tester, 20);
      expect(find.text('Secret Unlocked! (#2)'), findsOneWidget);
      expect(find.text(cubeSecretText(_en, 2)), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('closes with the system back button or a tap outside', (
      tester,
    ) async {
      final prefs = await _prefs();
      final container = await _pump(tester, const HomeScreen(), prefs);
      final secrets = container.read(cubeSecretsProvider.notifier);

      await secrets.recordAdFinished();
      await _advance(tester, 20);
      expect(find.byKey(const ValueKey('secret-reveal-sheet')), findsOneWidget);
      await tester.binding.handlePopRoute();
      await _advance(tester, 12);
      expect(find.byKey(const ValueKey('secret-reveal-sheet')), findsNothing);

      await secrets.recordAdFinished();
      await _advance(tester, 20);
      expect(find.byKey(const ValueKey('secret-reveal-sheet')), findsOneWidget);
      await tester.tapAt(const Offset(180, 20));
      await _advance(tester, 12);
      expect(find.byKey(const ValueKey('secret-reveal-sheet')), findsNothing);
    });

    testWidgets('Hebrew title, fact and button', (tester) async {
      final prefs = await _prefs();
      final container = await _pump(
        tester,
        const HomeScreen(),
        prefs,
        locale: const Locale('he'),
      );
      await container.read(cubeSecretsProvider.notifier).recordAdFinished();
      await _advance(tester, 20);
      expect(find.text('נחשף סוד חדש! (#1)'), findsOneWidget);
      expect(find.text('מגניב!'), findsOneWidget);
      expect(find.text(cubeSecretText(_he, 1)), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('album', () {
    testWidgets('shows #N to #1 and one mystery card, never the total', (
      tester,
    ) async {
      final prefs = await _prefs({CubeSecrets.key: 3});
      await _pump(tester, const CubeSecretsScreen(), prefs);

      expect(find.byKey(const ValueKey('secret-explainer')), findsOneWidget);
      expect(find.byKey(const ValueKey('secret-mystery')), findsOneWidget);
      expect(find.text('Next secret: #4'), findsOneWidget);
      expect(find.text('Watch a video to reveal Secret #4'), findsOneWidget);
      for (var n = 1; n <= 3; n++) {
        await tester.scrollUntilVisible(
          find.byKey(ValueKey('secret-card-$n')),
          200,
        );
        expect(find.text('Secret #$n'), findsOneWidget);
        expect(find.text(cubeSecretText(_en, n)), findsOneWidget);
      }
      expect(find.byKey(const ValueKey('secret-card-4')), findsNothing);
      // Nothing hints at how many secrets exist.
      for (final hint in ['/ 100', '/100', 'of 100', '97', '#100']) {
        expect(find.textContaining(hint), findsNothing, reason: hint);
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('a fresh album: just the note and the mystery #1', (
      tester,
    ) async {
      final prefs = await _prefs();
      await _pump(tester, const CubeSecretsScreen(), prefs);
      expect(find.text('Next secret: #1'), findsOneWidget);
      expect(find.byKey(const ValueKey('secret-card-1')), findsNothing);
    });

    testWidgets('watching a video reveals the next secret right away', (
      tester,
    ) async {
      final prefs = await _prefs({CubeSecrets.key: 2});
      final ads = FakeAdService();
      final container = await _pump(
        tester,
        const CubeSecretsScreen(),
        prefs,
        ads: ads,
      );

      await tester.tap(find.byKey(const ValueKey('secret-watch')));
      await _advance(tester, 20);
      expect(ads.rewardedShown, 1);
      expect(container.read(cubeSecretsProvider).unlocked, 3);
      expect(prefs.getInt(CubeSecrets.key), 3);
      expect(find.text('Secret Unlocked! (#3)'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('secret-awesome')));
      await _advance(tester, 12);
      expect(find.text('Next secret: #4'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('secret-card-3')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.byKey(const ValueKey('secret-card-3')), findsOneWidget);
    });

    testWidgets('closing the video early reveals nothing', (tester) async {
      final prefs = await _prefs({CubeSecrets.key: 2});
      final ads = FakeAdService(outcome: RewardOutcome.dismissed);
      final container = await _pump(
        tester,
        const CubeSecretsScreen(),
        prefs,
        ads: ads,
      );
      await tester.tap(find.byKey(const ValueKey('secret-watch')));
      await _advance(tester, 20);
      expect(container.read(cubeSecretsProvider).unlocked, 2);
      expect(find.byKey(const ValueKey('secret-not-earned')), findsOneWidget);
      expect(find.byKey(const ValueKey('secret-reveal-sheet')), findsNothing);
    });

    testWidgets('no video available: a friendly note, nothing revealed', (
      tester,
    ) async {
      final prefs = await _prefs();
      final ads = FakeAdService(outcome: RewardOutcome.unavailable)
        ..rewardedReady = false;
      final container = await _pump(
        tester,
        const CubeSecretsScreen(),
        prefs,
        ads: ads,
      );
      await tester.tap(find.byKey(const ValueKey('secret-watch')));
      await _advance(tester, 20);
      expect(container.read(cubeSecretsProvider).unlocked, 0);
      expect(find.byKey(const ValueKey('secret-loading')), findsNothing);
      expect(find.byKey(const ValueKey('secret-no-video')), findsOneWidget);
    });

    testWidgets('no ads on this platform: revealed straight away', (
      tester,
    ) async {
      final prefs = await _prefs();
      final container = await _pump(tester, const CubeSecretsScreen(), prefs);
      await tester.tap(find.byKey(const ValueKey('secret-watch')));
      await _advance(tester, 20);
      expect(container.read(cubeSecretsProvider).unlocked, 1);
      expect(find.text('Secret Unlocked! (#1)'), findsOneWidget);
    });

    testWidgets('every secret found: no mystery card, no button', (
      tester,
    ) async {
      final prefs = await _prefs({CubeSecrets.key: kCubeSecretCount});
      await _pump(tester, const CubeSecretsScreen(), prefs);
      expect(find.byKey(const ValueKey('secret-all-found')), findsOneWidget);
      expect(find.byKey(const ValueKey('secret-mystery')), findsNothing);
      expect(find.byKey(const ValueKey('secret-watch')), findsNothing);
    });
  });

  group('home chip', () {
    testWidgets('shows the discovered count and opens the album', (
      tester,
    ) async {
      final prefs = await _prefs({CubeSecrets.key: 3});
      await _pump(tester, const HomeScreen(), prefs);
      final chip = find.byKey(const ValueKey('home-cube-secrets'));
      expect(chip, findsOneWidget);
      expect(find.text('Cube Secrets'), findsOneWidget);
      expect(find.text('3 discovered'), findsOneWidget);
      expect(find.textContaining('100'), findsNothing);

      await tester.tap(chip);
      await _advance(tester, 16);
      expect(find.byKey(const ValueKey('cube-secrets-album')), findsOneWidget);
    });
  });

  // The longest secret of every language fits the reveal sheet.
  for (final language in kAppLanguages) {
    testWidgets('longest secret fits in ${language.tag}', (tester) async {
      final l10n = lookupAppLocalizations(language.locale);
      var longest = 1;
      for (var n = 2; n <= kCubeSecretCount; n++) {
        if (cubeSecretText(l10n, n).length >
            cubeSecretText(l10n, longest).length) {
          longest = n;
        }
      }
      final prefs = await _prefs({CubeSecrets.key: longest});
      await _pump(
        tester,
        Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            child: SecretRevealSheet(number: longest),
          ),
        ),
        prefs,
        locale: language.locale,
      );
      expect(find.text(cubeSecretText(l10n, longest)), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  // English and Hebrew (RTL) on a 360 x 780 dp phone: home, album with a
  // few long facts, and the reveal sheet.
  for (final locale in const [Locale('en'), Locale('he')]) {
    testWidgets('360x780 layout in ${locale.languageCode}', (tester) async {
      final prefs = await _prefs({CubeSecrets.key: 6});
      await _pump(tester, const HomeScreen(), prefs, locale: locale);
      expect(tester.takeException(), isNull);
      expect(
        Directionality.of(
          tester.element(find.byKey(const ValueKey('home-cube-secrets'))),
        ),
        locale.languageCode == 'he' ? TextDirection.rtl : TextDirection.ltr,
      );

      await _pump(tester, const CubeSecretsScreen(), prefs, locale: locale);
      for (var i = 0; i < 6; i++) {
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -400));
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(tester.takeException(), isNull);

      await _pump(
        tester,
        const Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            child: SecretRevealSheet(number: 1),
          ),
        ),
        prefs,
        locale: locale,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
