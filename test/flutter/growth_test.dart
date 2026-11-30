import 'package:cube_mentor/app.dart';
import 'package:cube_mentor/core/ads/ad_service.dart';
import 'package:cube_mentor/core/ads/reward_gate.dart';
import 'package:cube_mentor/core/ads/reward_prompt.dart';
import 'package:cube_mentor/core/diagnostics/error_reporter.dart';
import 'package:cube_mentor/core/notifications/daily_reminder.dart';
import 'package:cube_mentor/core/review/review_service.dart';
import 'package:cube_mentor/core/settings/clock.dart';
import 'package:cube_mentor/core/settings/locale_controller.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/theme/app_colors.dart';
import 'package:cube_mentor/core/vision/scan_analyzer.dart';
import 'package:cube_mentor/features/daily/daily_controller.dart';
import 'package:cube_mentor/features/daily/daily_screen.dart';
import 'package:cube_mentor/features/home/privacy_policy_screen.dart';
import 'package:cube_mentor/features/home/settings_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_ad_service.dart';
import 'fake_cube_solver.dart';
import 'fake_reminder_scheduler.dart';
import 'fake_scan_analyzer.dart';
import 'test_app.dart';

/// In-memory [ReviewPrompter].
class FakeReviewPrompter implements ReviewPrompter {
  FakeReviewPrompter({this.available = true, this.fails = false});

  bool available;
  bool fails;
  int requests = 0;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<void> requestReview() async {
    if (fails) throw StateError('Play Store missing');
    requests++;
  }
}

/// An ad SDK that throws instead of showing a video.
class ThrowingAdService extends FakeAdService {
  ThrowingAdService() : super(rewardedReady: false);

  @override
  Future<RewardOutcome> showRewarded() async => throw StateError('sdk');
}

Future<SharedPreferences> _prefs([Map<String, Object> values = const {}]) {
  SharedPreferences.setMockInitialValues({'onboarding_done': true, ...values});
  return SharedPreferences.getInstance();
}

void main() {
  group('upcomingReminderTimes', () {
    test('the next seven evenings, today included before 18:00', () {
      final times = upcomingReminderTimes(
        now: DateTime(2026, 11, 16, 9),
        hour: 18,
        minute: 0,
      );
      expect(times, hasLength(kReminderDaysAhead));
      expect(times.first, DateTime(2026, 11, 16, 18));
      expect(times.last, DateTime(2026, 11, 22, 18));
    });

    test('starts tomorrow once today\'s time has passed', () {
      final times = upcomingReminderTimes(
        now: DateTime(2026, 11, 16, 19),
        hour: 18,
        minute: 0,
      );
      expect(times.first, DateTime(2026, 11, 17, 18));
      expect(times, hasLength(kReminderDaysAhead));
    });

    test('skips the reminder of an already solved challenge day', () {
      final now = DateTime(2026, 11, 16, 9);
      final solved = challengeDay(DateTime(2026, 11, 16, 18));
      final times = upcomingReminderTimes(
        now: now,
        hour: 18,
        minute: 0,
        solvedDay: solved,
      );
      expect(times.where((t) => challengeDay(t) == solved), isEmpty);
      expect(times, hasLength(kReminderDaysAhead));
    });
  });

  group('DailyReminderController', () {
    Future<(ProviderContainer, FakeReminderScheduler)> make({
      bool grant = true,
      Map<String, Object> prefs = const {},
    }) async {
      final scheduler = FakeReminderScheduler(grant: grant);
      final container = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(await _prefs(prefs)),
          reminderSchedulerProvider.overrideWithValue(scheduler),
          clockProvider.overrideWithValue(() => DateTime(2026, 11, 16, 9)),
        ],
      );
      addTearDown(container.dispose);
      return (container, scheduler);
    }

    test('is off by default and schedules nothing', () async {
      final (container, scheduler) = await make();
      expect(container.read(dailyReminderProvider).enabled, isFalse);
      await container.read(dailyReminderProvider.notifier).sync();
      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.permissionRequests, 0);
    });

    test(
      'enabling asks for permission, then schedules localized text',
      () async {
        final (container, scheduler) = await make();
        final on = await container
            .read(dailyReminderProvider.notifier)
            .enable();
        expect(on, isTrue);
        expect(scheduler.permissionRequests, 1);
        expect(scheduler.scheduled, hasLength(kReminderDaysAhead));
        expect(scheduler.scheduled.first.hour, kDefaultReminderHour);
        expect(scheduler.text!.title, 'Your daily challenge is waiting');
        final prefs = container.read(sharedPreferencesProvider);
        expect(prefs.getBool('reminder.enabled'), isTrue);
      },
    );

    test('a refused permission keeps it off', () async {
      final (container, scheduler) = await make(grant: false);
      final on = await container.read(dailyReminderProvider.notifier).enable();
      expect(on, isFalse);
      expect(container.read(dailyReminderProvider).enabled, isFalse);
      expect(scheduler.scheduled, isEmpty);
    });

    test('disabling cancels; a new time reschedules', () async {
      final (container, scheduler) = await make();
      final reminder = container.read(dailyReminderProvider.notifier);
      await reminder.enable();
      await reminder.setTime(7, 30);
      expect(scheduler.scheduled.first, DateTime(2026, 11, 17, 7, 30));
      await reminder.disable();
      expect(scheduler.scheduled, isEmpty);
    });

    test('solving today drops today\'s reminder', () async {
      final (container, scheduler) = await make(
        prefs: {'reminder.enabled': true},
      );
      container.read(dailyReminderProvider);
      await container.read(dailyReminderProvider.notifier).sync();
      expect(scheduler.scheduled.first, DateTime(2026, 11, 16, 18));
      await container.read(dailyProvider.notifier).complete(millis: 42000);
      await pumpEventQueue();
      expect(scheduler.scheduled.first, DateTime(2026, 11, 17, 18));
    });

    test('a language change rewrites the pending text', () async {
      final (container, scheduler) = await make(
        prefs: {'reminder.enabled': true},
      );
      container.read(dailyReminderProvider);
      await container
          .read(localeProvider.notifier)
          .setLocale(const Locale('he'));
      await pumpEventQueue();
      expect(scheduler.text!.title, 'האתגר היומי מחכה לכם');
    });
  });

  group('ReviewController', () {
    Future<(ReviewController, FakeReviewPrompter, SharedPreferences)> make({
      int launches = 3,
      bool available = true,
      bool fails = false,
      DateTime? now,
      String version = '1.0.0+1',
      Map<String, Object> extra = const {},
    }) async {
      final prompter = FakeReviewPrompter(available: available, fails: fails);
      final prefs = await _prefs({'review.launches': launches, ...extra});
      final container = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          reviewPrompterProvider.overrideWithValue(prompter),
          appVersionProvider.overrideWithValue(version),
          clockProvider.overrideWithValue(
            () => now ?? DateTime(2026, 11, 16, 9),
          ),
        ],
      );
      addTearDown(container.dispose);
      return (container.read(reviewProvider), prompter, prefs);
    }

    test('never on the first or second launch', () async {
      final (review, prompter, _) = await make(launches: 2);
      expect(await review.recordSuccess(ReviewMoment.solve), ReviewAsk.none);
      expect(await review.recordSuccess(ReviewMoment.solve), ReviewAsk.none);
      expect(prompter.requests, 0);
    });

    test('never on the first success; asks on the second', () async {
      final (review, prompter, _) = await make();
      expect(await review.recordSuccess(ReviewMoment.lesson), ReviewAsk.none);
      expect(await review.recordSuccess(ReviewMoment.solve), ReviewAsk.rate);
      // Only a happy rating goes on to the store.
      expect(prompter.requests, 0);
    });

    test('waits 30 days between prompts', () async {
      final (review, prompter, _) = await make(
        extra: {
          'review.successes': 5,
          'review.lastAttemptMs': DateTime(2026, 11, 1).millisecondsSinceEpoch,
          'review.version': '1.0.0+1',
          'review.versionAttempts': 1,
        },
      );
      expect(await review.recordSuccess(ReviewMoment.daily), ReviewAsk.none);
      expect(prompter.requests, 0);
    });

    test('at most two prompts per version; a new version resets', () async {
      final old = DateTime(2026, 1, 1).millisecondsSinceEpoch;
      final capped = {
        'review.successes': 5,
        'review.lastAttemptMs': old,
        'review.version': '1.0.0+1',
        'review.versionAttempts': 2,
      };
      final (review, _, _) = await make(extra: capped);
      expect(await review.recordSuccess(ReviewMoment.solve), ReviewAsk.none);

      final (next, _, prefs) = await make(version: '1.1.0+2', extra: capped);
      expect(await next.recordSuccess(ReviewMoment.solve), ReviewAsk.rate);
      expect(prefs.getString('review.version'), '1.1.0+2');
      expect(prefs.getInt('review.versionAttempts'), 1);
    });

    test(
      'a happy rating opens the store once and is never asked again',
      () async {
        final (review, prompter, prefs) = await make(
          extra: {'review.successes': 3},
        );
        expect(await review.recordSuccess(ReviewMoment.solve), ReviewAsk.rate);
        expect(await review.submitRating(5), isTrue);
        expect(prompter.requests, 1);
        expect(prefs.getInt('review.rating'), 5);
        // Even long after, with many more solves and a new version.
        final (later, laterPrompter, _) = await make(
          now: DateTime(2028, 1, 1),
          version: '2.0.0+9',
          extra: {
            'review.successes': 40,
            'review.rating': 4,
            'review.ratedAtMs': DateTime(2026, 1, 1).millisecondsSinceEpoch,
            'review.successesSinceRating': 30,
          },
        );
        for (var i = 0; i < 5; i++) {
          expect(await later.recordSuccess(ReviewMoment.solve), ReviewAsk.none);
        }
        expect(laterPrompter.requests, 0);
      },
    );

    test('a low rating stays in the app and gets one polite follow-up '
        'after later solves', () async {
      final (review, prompter, prefs) = await make(
        extra: {'review.successes': 3},
      );
      expect(await review.recordSuccess(ReviewMoment.solve), ReviewAsk.rate);
      expect(await review.submitRating(2), isFalse);
      expect(prompter.requests, 0);
      expect(prefs.getInt('review.rating'), 2);

      // Too soon: within the cooldown and without new solves.
      expect(await review.recordSuccess(ReviewMoment.solve), ReviewAsk.none);

      final ratedAt = DateTime(2026, 9, 1).millisecondsSinceEpoch;
      final (later, laterPrompter, laterPrefs) = await make(
        extra: {
          'review.successes': 10,
          'review.rating': 3,
          'review.ratedAtMs': ratedAt,
          'review.lastAttemptMs': ratedAt,
          'review.successesSinceRating': 2,
        },
      );
      expect(await later.recordSuccess(ReviewMoment.solve), ReviewAsk.followUp);
      // Raised to five stars: on to the store, then never again.
      expect(await later.submitRating(5), isTrue);
      expect(laterPrompter.requests, 1);
      expect(laterPrefs.getInt('review.rating'), 5);
      expect(await later.recordSuccess(ReviewMoment.solve), ReviewAsk.none);
    });

    test('falls back quietly when unavailable or failing', () async {
      final (review, prompter, prefs) = await make(
        available: false,
        extra: {'review.successes': 3},
      );
      expect(await review.recordSuccess(ReviewMoment.solve), ReviewAsk.none);
      expect(prefs.getInt('review.lastAttemptMs'), isNull);

      clearRecentErrors();
      final (failing, _, failingPrefs) = await make(
        fails: true,
        extra: {'review.successes': 3},
      );
      expect(await failing.recordSuccess(ReviewMoment.solve), ReviewAsk.rate);
      // The prompt counts as an attempt, so it does not retry right away.
      expect(failingPrefs.getInt('review.lastAttemptMs'), isNotNull);
      expect(await failing.submitRating(5), isFalse);
      // The rating is kept even when the store is missing.
      expect(failingPrefs.getInt('review.rating'), 5);
      expect(recentErrors.single.context, contains('in-app review'));
      expect(prompter.requests, 0);
    });
  });

  test('reportError keeps a bounded ring of recent errors', () {
    clearRecentErrors();
    for (var i = 0; i < kErrorLogSize + 5; i++) {
      reportError(StateError('e$i'), null, context: 'test');
    }
    expect(recentErrors, hasLength(kErrorLogSize));
    expect(
      recentErrors.last.error.toString(),
      contains('e${kErrorLogSize + 4}'),
    );
  });

  testWidgets('an ad SDK error gives the free pass with a snack bar', (
    tester,
  ) async {
    final prefs = await _prefs();
    late WidgetRef widgetRef;
    late BuildContext buildContext;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          ...adsOnOverrides(ThrowingAdService()),
        ],
        child: testApp(
          Scaffold(
            body: Consumer(
              builder: (context, ref, _) {
                widgetRef = ref;
                buildContext = context;
                return const SizedBox.expand();
              },
            ),
          ),
        ),
      ),
    );
    final granted = unlockWithFeedback(
      buildContext,
      widgetRef,
      RewardFeature.pattern,
      item: patternItem(3, 'cross'),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(await granted, isTrue);
    await tester.pump();
    expect(find.byKey(const ValueKey('reward-free-pass')), findsOneWidget);
    expect(
      find.text('No video available right now — unlocked for free this time.'),
      findsOneWidget,
    );
  });

  group('layouts', () {
    Future<FakeReminderScheduler> pumpHome(
      WidgetTester tester, {
      required Size size,
      Locale locale = const Locale('en'),
      List<Override> overrides = const [],
    }) async {
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      final scheduler = FakeReminderScheduler();
      final prefs = await _prefs();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            cubeSolverProvider.overrideWithValue(FakeCubeSolver()),
            scanAnalyzerProvider.overrideWithValue(FakeScanAnalyzer()),
            clockProvider.overrideWithValue(() => DateTime(2026, 11, 16, 8)),
            reminderSchedulerProvider.overrideWithValue(scheduler),
            ...adsOnOverrides(),
            ...overrides,
          ],
          child: const CubeMentorApp(),
        ),
      );
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      final container = ProviderScope.containerOf(
        tester.element(find.byKey(const ValueKey('root-shell'))),
      );
      await container.read(localeProvider.notifier).setLocale(locale);
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      return scheduler;
    }

    Future<void> openSettings(WidgetTester tester) async {
      await tester.tap(find.byKey(const ValueKey('settings-button')));
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.byType(SettingsSheet), findsOneWidget);
    }

    for (final (name, locale) in [
      ('EN', const Locale('en')),
      ('HE (RTL)', const Locale('he')),
    ]) {
      testWidgets('settings reminder toggle on a 360x780 phone, $name', (
        tester,
      ) async {
        final scheduler = await pumpHome(
          tester,
          size: const Size(360, 780),
          locale: locale,
        );
        await openSettings(tester);
        final row = find.byKey(const ValueKey('settings-reminder'));
        await tester.ensureVisible(row);
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull);
        await tester.tap(
          find.byKey(const ValueKey('settings-reminder-switch')),
        );
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 50));
        }
        expect(scheduler.permissionRequests, 1);
        expect(scheduler.scheduled, isNotEmpty);
        expect(
          find.byKey(const ValueKey('settings-reminder-time')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('reminder-enabled')), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('a refused permission explains how to allow it', (
      tester,
    ) async {
      final scheduler = await pumpHome(tester, size: const Size(360, 780));
      scheduler.grant = false;
      await openSettings(tester);
      final toggle = find.byKey(const ValueKey('settings-reminder-switch'));
      await tester.ensureVisible(toggle);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(toggle);
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.byKey(const ValueKey('reminder-denied')), findsOneWidget);
      expect(tester.widget<Switch>(toggle).value, isFalse);
    });

    testWidgets('home and settings stay within the max width on a tablet', (
      tester,
    ) async {
      await pumpHome(tester, size: const Size(800, 1280));
      expect(tester.takeException(), isNull);
      // The home content is centered and capped, not stretched.
      final frame = find.byType(ConstrainedBox).evaluate().where((e) {
        final box = e.widget as ConstrainedBox;
        return box.constraints.maxWidth == AppSpace.maxWidth;
      });
      expect(frame, isNotEmpty);
      for (final element in frame) {
        expect(
          tester.getSize(find.byWidget(element.widget)).width,
          lessThanOrEqualTo(AppSpace.maxWidth),
        );
      }
      await openSettings(tester);
      expect(tester.takeException(), isNull);
      expect(
        tester.getSize(find.byKey(const ValueKey('settings-sheet'))).width,
        lessThanOrEqualTo(800),
      );
    });
  });

  for (final locale in const [Locale('en'), Locale('he')]) {
    testWidgets(
      'privacy policy lists reminders and crash reports (${locale.languageCode})',
      (tester) async {
        tester.view.physicalSize = const Size(720, 1560);
        tester.view.devicePixelRatio = 2;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          testApp(const PrivacyPolicyScreen(), locale: locale),
        );
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.byIcon(Icons.bug_report_outlined),
          200,
        );
        expect(
          find.byIcon(Icons.notifications_active_outlined),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('the Daily completion page offers the reminder once', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(720, 1560);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final scheduler = FakeReminderScheduler();
    final prefs = await _prefs();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          reminderSchedulerProvider.overrideWithValue(scheduler),
          clockProvider.overrideWithValue(() => DateTime(2026, 11, 16, 9)),
        ],
        child: testApp(
          const DailyCompleteScreen(
            millis: 42000,
            streak: 3,
            bestStreak: 3,
            bestMillis: 42000,
            newBest: false,
          ),
        ),
      ),
    );
    await tester.pump();
    final offer = find.byKey(const ValueKey('daily-reminder-offer'));
    expect(offer, findsOneWidget);
    final accept = find.byKey(const ValueKey('daily-reminder-offer-accept'));
    await tester.ensureVisible(accept);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(accept);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(scheduler.scheduled, isNotEmpty);
    expect(offer, findsNothing);
    expect(prefs.getBool('reminder.promptDismissed'), isTrue);
    expect(tester.takeException(), isNull);
  });
}
