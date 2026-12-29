/// Compile-time switches for test builds, set with `--dart-define`.
///
/// Every flag defaults to the normal production behavior, so a plain
/// `flutter build` never changes. `tool/build_beta_apk.py` passes them for
/// the side-by-side "CubeMentor Beta" APK. A third define, `BETA_APP`, is
/// read only by `android/app/build.gradle.kts` (application ID and name).
abstract final class BuildFlags {
  /// `--dart-define=DISABLE_ADS=true`: no ads at all. The AdMob SDK is never
  /// started from Dart (no consent form, no ad requests), no banner takes any
  /// space, no interstitial plays, and every rewarded lock (daily hints, the
  /// Cube Secrets video) opens on tap without a video or dialog.
  static const bool disableAds = bool.fromEnvironment('DISABLE_ADS');

  /// `--dart-define=SHOW_BANNER_PLACEHOLDER=true`: a plain labeled box where
  /// each banner would be, at its height, to check the layout on a phone
  /// without real ads. Only together with [disableAds]; otherwise ignored.
  static const bool showBannerPlaceholder = bool.fromEnvironment(
    'SHOW_BANNER_PLACEHOLDER',
  );

  /// `--dart-define=UNLOCK_ALL_SECRETS=true`: the Cube Secrets album starts
  /// with every secret revealed. The stored progress is never changed.
  static const bool unlockAllSecrets = bool.fromEnvironment(
    'UNLOCK_ALL_SECRETS',
  );
}
