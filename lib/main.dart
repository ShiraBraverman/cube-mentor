import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/ads/ad_config.dart';
import 'core/ads/ad_service.dart';
import 'core/ads/admob_service.dart';
import 'core/diagnostics/error_reporter.dart';
import 'core/notifications/daily_reminder.dart';
import 'core/review/review_service.dart';
import 'core/settings/preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Uncaught framework and async errors are logged instead of silently
  // killing the app (native crashes go to Android Vitals).
  installErrorHandlers();
  // Nothing before runApp() may throw or hang: an error here would leave
  // the native launch window on screen forever (a stuck blank screen).
  final prefs = await _sharedPreferences();
  final android = !kIsWeb && Platform.isAndroid;
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      appVersionProvider.overrideWithValue(await _appVersion()),
      // Google Mobile Ads on Android and iOS; no ads on desktop, and the
      // SDK is never touched while promo mode (kDisableAdsForPromo) is on.
      if (AdConfig.isSupported && !kDisableAdsForPromo)
        adServiceProvider.overrideWithValue(AdMobService()),
      // Google Play In-App Review and local reminders on Android only.
      if (android) ...[
        reviewPrompterProvider.overrideWithValue(PlayReviewPrompter()),
        reminderSchedulerProvider.overrideWithValue(LocalReminderScheduler()),
      ],
    ],
  );
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const CubeMentorApp(),
    ),
  );
  // Ask for ad consent where required (UMP), then start the ads SDK. The
  // app is fully usable meanwhile; banners appear once ads are allowed.
  unawaited(container.read(adsProvider.notifier).start());
  // Refreshes the opt-in Daily Challenge reminders (a no-op when off).
  unawaited(container.read(dailyReminderProvider.notifier).sync());
}

/// The app's preferences; a failed first load (the platform channel not
/// ready yet) is retried once instead of aborting startup.
Future<SharedPreferences> _sharedPreferences() async {
  try {
    return await SharedPreferences.getInstance();
  } catch (error, stack) {
    reportError(error, stack, context: 'shared preferences');
    return SharedPreferences.getInstance();
  }
}

/// "1.0.0+1"; review requests are capped per version.
Future<String> _appVersion() async {
  try {
    final info = await PackageInfo.fromPlatform().timeout(
      const Duration(seconds: 3),
    );
    return '${info.version}+${info.buildNumber}';
  } catch (error, stack) {
    reportError(error, stack, context: 'package info');
    return 'unknown';
  }
}
