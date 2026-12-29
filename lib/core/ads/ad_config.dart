import 'dart:math' as math;
import 'dart:ui' show Size;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/build_flags.dart';

/// Whether ads are bypassed (the `DISABLE_ADS` build flag, off by default);
/// tests override it. The pacing bookkeeping and UI stay in place, so the
/// flag only switches the ad flows on or off.
final adsTestingBypassProvider = Provider<bool>((ref) => BuildFlags.disableAds);

/// Whether ad-free builds show an empty labeled box where the banners go
/// (the `SHOW_BANNER_PLACEHOLDER` build flag, off by default). It never
/// shows while ads are on.
final bannerPlaceholderProvider = Provider<bool>(
  (ref) =>
      BuildFlags.showBannerPlaceholder && ref.watch(adsTestingBypassProvider),
);

/// AdMob identifiers in one place.
///
/// Android uses the production CubeMentor AdMob app and ad units. Debug
/// builds (`flutter run`, `flutter test`) request Google's official
/// **sample / test** ad units instead
/// (https://developers.google.com/admob/android/test-ads), so development
/// never generates invalid traffic on the real ad units. iOS is not
/// released yet and keeps Google's sample IDs.
///
/// The app IDs themselves live in the platform manifests:
/// `android/app/src/main/AndroidManifest.xml`
/// (`com.google.android.gms.ads.APPLICATION_ID`) and `ios/Runner/Info.plist`
/// (`GADApplicationIdentifier`).
abstract final class AdConfig {
  /// Production AdMob app ID for Android (also in AndroidManifest.xml).
  static const String androidAppId = 'ca-app-pub-7616557370268924~2327279738';

  /// Google's sample AdMob app ID for iOS.
  // TODO(ios-release): replace with the production iOS app ID (and in
  // Info.plist).
  static const String iosAppId = 'ca-app-pub-3940256099942544~1458002511';

  /// Production Android ad units.
  static const String androidBannerProduction =
      'ca-app-pub-7616557370268924/6701639013';
  static const String androidInterstitialProduction =
      'ca-app-pub-7616557370268924/7929805255';
  static const String androidRewardedProduction =
      'ca-app-pub-7616557370268924/1705956496';

  /// Whether ad requests use Google's sample ad units (debug builds).
  static const bool useTestAdUnits = kDebugMode;

  static const String _androidBanner = useTestAdUnits
      ? 'ca-app-pub-3940256099942544/9214589741'
      : androidBannerProduction;
  static const String _androidRewarded = useTestAdUnits
      ? 'ca-app-pub-3940256099942544/5224354917'
      : androidRewardedProduction;
  static const String _androidInterstitial = useTestAdUnits
      ? 'ca-app-pub-3940256099942544/1033173712'
      : androidInterstitialProduction;

  // TODO(ios-release): production iOS ad units.
  static const String _iosBanner = 'ca-app-pub-3940256099942544/2435281174';
  static const String _iosRewarded = 'ca-app-pub-3940256099942544/1712485313';
  static const String _iosInterstitial =
      'ca-app-pub-3940256099942544/4411468910';

  /// Whether the Google Mobile Ads SDK runs on this platform (Android and
  /// iOS only; desktop and web builds show no ads).
  static bool get isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// The adaptive banner ad unit for this platform.
  static String get bannerUnitId =>
      defaultTargetPlatform == TargetPlatform.iOS ? _iosBanner : _androidBanner;

  /// The rewarded video ad unit for this platform.
  static String get rewardedUnitId =>
      defaultTargetPlatform == TargetPlatform.iOS
      ? _iosRewarded
      : _androidRewarded;

  /// The interstitial ad unit for this platform.
  static String get interstitialUnitId =>
      defaultTargetPlatform == TargetPlatform.iOS
      ? _iosInterstitial
      : _androidInterstitial;

  /// Tallest banner the layout reserves room for (dp).
  static const double maxBannerHeight = 60;

  /// Height of an anchored adaptive banner on a [screen] (dp), by Google's
  /// sizing rules (50 to 90 dp, at most 15% of the screen height), within
  /// the [maxBannerHeight] this app asks for: 56 dp on a 360 dp phone.
  static double anchoredBannerHeight(Size screen) {
    final width = screen.width;
    final height = switch (width) {
      > 655 => width / 728 * 90,
      > 632 => 81.0,
      > 526 => width / 468 * 60,
      > 432 => 68.0,
      _ => width / 320 * 50,
    };
    return math
        .max(math.min(height, math.min(90, screen.height * 0.15)), 50)
        .roundToDouble()
        .clamp(50, maxBannerHeight);
  }

  /// How long a gated feature waits for a rewarded ad to load before it
  /// falls back to unlocking for free.
  static const Duration rewardedLoadTimeout = Duration(seconds: 6);

  /// Counted events (Academy / Pattern Library entries, or finished 2x2 /
  /// 3x3 solves; each kind has its own count) that never play an ad: a
  /// fresh install starts with these, from the very first launch (there is
  /// no ad-free first day).
  static const int graceEvents = 2;

  /// Free events between two ads once the grace events are used: the
  /// cycle is [freeEventsPerAd] free events, then one direct interstitial.
  static const int freeEventsPerAd = 2;

  /// Whether the [count]-th counted event (1-based) is the one that plays
  /// the interstitial: 2 grace, then 2 free / 1 ad, so the 5th, 8th, 11th
  /// ... event.
  static bool adDueAt(int count) =>
      count > graceEvents && (count - graceEvents) % (freeEventsPerAd + 1) == 0;
}
