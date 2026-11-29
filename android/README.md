# Android release notes

## Platform targets

| Setting | Value | Where |
| --- | --- | --- |
| `compileSdk` | 37 (required by `flutter_local_notifications` / `androidx.core` 1.19) | `app/build.gradle.kts` |
| `targetSdk` | 36 (Android 16) | `app/build.gradle.kts` |
| `minSdk` | 24 (required by `google_mobile_ads`) | `app/build.gradle.kts` |
| NDK | r28 (`28.2.13676358`) | `app/build.gradle.kts` |
| 16 KB memory pages | `ANDROID_SUPPORT_FLEXIBLE_PAGE_SIZES=ON` plus `-Wl,-z,max-page-size=16384` and `-Wl,-z,common-page-size=16384` on `libcubementor.so` | `app/build.gradle.kts`, `../src/cpp/CMakeLists.txt` |
| Edge-to-edge | Enforced by Android 15+ at `targetSdk` 35+; every screen pads its content with `SafeArea` | `lib/features/**` |
| Predictive back | Only `PopScope` is used (no `WillPopScope`) | `lib/**` |

To check 16 KB alignment of a release build:

```sh
flutter build appbundle --release
unzip -o build/app/outputs/bundle/release/app-release.aab 'base/lib/*' -d /tmp/aab
for so in /tmp/aab/base/lib/arm64-v8a/*.so; do
  llvm-objdump -p "$so" | grep -m1 LOAD   # align must be 2**14 or more
done
```

## Crash reporting: Android Vitals, no Crashlytics

CubeMentor ships **no crash-reporting SDK** (no Firebase Crashlytics, no
Sentry). Crashes are covered by Google Play Console **Android Vitals**:

- **Native crashes and ANRs** (the C++ solver/vision library, plugins and
  the Flutter engine) are reported by Android itself for users who opted in
  to share usage & diagnostics with Google.
- The release build type sets `ndk { debugSymbolLevel = "FULL" }`, so the
  AAB carries native debug symbols and Play Console symbolicates native
  stack traces (`libcubementor.so` included). Nothing to upload by hand.
- R8 is on (`isMinifyEnabled`); AGP bundles `mapping.txt` into the AAB, so
  Java/Kotlin stack traces are deobfuscated automatically.
- **Dart errors** never reach Vitals as crashes: `installErrorHandlers()`
  (`lib/core/diagnostics/error_reporter.dart`) catches framework errors
  (`FlutterError.onError`) and uncaught async errors
  (`PlatformDispatcher.instance.onError`), logs them to logcat and keeps the
  last 20 in memory. In release builds a failed widget shows a quiet icon
  instead of the error box. FFI calls (`NativeCubeSolver`,
  `NativeScrambler`, `NativeScanAnalyzer`) turn any failure crossing the
  native boundary into their regular "unavailable" result.
- Optional: keep Dart symbols for local symbolication of logged stack
  traces with
  `flutter build appbundle --obfuscate --split-debug-info=build/symbols`
  and archive `build/symbols/` with the release (do not ship it).

### Data Safety impact

Because there is no crash SDK, the app itself collects **no** crash logs or
diagnostics: do **not** declare "Crash logs" or "Diagnostics" for the app in
the Play Console Data Safety form on their account. Android Vitals data is
collected by Google Play / Android under Google's own policy, not by the
app. The Data Safety form still declares what the **Google Mobile Ads SDK**
collects (device or other IDs, approximate location, app interactions,
diagnostics for ads), as before.

The opt-in daily reminder (`flutter_local_notifications`) is scheduled on
the device only and sends nothing, so it adds nothing to the form. It does
add the `POST_NOTIFICATIONS` (asked at runtime on Android 13+, only when the
user turns the reminder on) and `RECEIVE_BOOT_COMPLETED` permissions; it
uses inexact alarms, so no exact-alarm permission or declaration is needed.

The in-app review (`in_app_review`) uses the Google Play In-App Review API;
the rating goes to Google Play, never to the app.

The privacy policy (in the app under Settings, and `docs/privacy.html` on
GitHub Pages) describes all of the above.
