# ads

Google AdMob (banner + rewarded video + frequency-capped interstitial) and Google UMP consent.

**Ad-free builds:** `--dart-define=DISABLE_ADS=true` (`BuildFlags.disableAds`,
read through `adsTestingBypassProvider`). With it there are no banners,
no interstitials and no consent form, and every rewarded lock (daily
hints) opens on tap. The default is `false` (ads on), so a normal release
build always has ads; ad tests override the provider either way.

**Banner placeholder:** `--dart-define=SHOW_BANNER_PLACEHOLDER=true` together
with `DISABLE_ADS=true` (`bannerPlaceholderProvider`) shows an empty box labeled
"Ad Banner Placeholder" in every banner slot, as high as an anchored adaptive
banner (`AdConfig.anchoredBannerHeight`, 56 dp on a 360 dp phone), so spacing
can be checked on a phone without ad requests. Off by default and ignored while
ads are on.

| File | Role |
| --- | --- |
| `ad_config.dart` | All ad IDs (production Android IDs in release builds, Google **test** ad units in debug builds; iOS still test IDs) and the one pacing rule `adDueAt`: 2 grace events, then 2 free / 1 interstitial, from the first launch. |
| `ad_service.dart` | `AdService` interface, `NoAdService` (desktop/tests), `adServiceProvider`, and `adsProvider` (consent state: can request ads, privacy options required). |
| `admob_service.dart` | `AdMobService`: UMP consent flow, SDK start (G-rated ad content only), inline adaptive banners (max 60 dp), rewarded and interstitial ad preloading. Swapped in by `main()` on Android/iOS only. |
| `app_banner_ad.dart` | `AppBannerAd` slot (zero height without an ad) and `DockedBanner`, the slot as a `bottomNavigationBar`: a touch-free gap above the ad, and room held while it loads so no button moves. Used under the 3D solver, the scanner while capturing, the Speed Timer (also while timing), the Academy, lessons, the Pattern Library and the pattern preview; the home screen uses the plain slot. |
| `free_entries.dart` | `FreeEntries` (`freeEntriesProvider`) + `passFreeEntry`: the silent shared Academy / Pattern Library counter (`adDueAt` pacing). The ad entry plays one interstitial with a short toast, then shows its "Secret Unlocked!" sheet before the item opens. Every entry counts (no warm-up or re-open exemptions). Never blocks. |
| `reward_gate.dart` | `AdMobRewardGate` (`rewardGateProvider`): daily hints for the day. No ad available = free pass for the session. |
| `interstitial_pacer.dart` | `InterstitialPacer`: counts finished solver solutions (2x2/3x3 with `adDueAt`; every 4x4-6x6 solve earns one) and plays the earned interstitial only when the user leaves a finished solve. Lesson free-practice solves never count. |
| `../secrets/cube_secrets.dart` | `CubeSecrets` (`cubeSecretsProvider`): every interstitial that was shown and every rewarded video watched to the end reveals the next of 100 ranked cube fun facts (`unlockedFactsCount` in shared preferences). The pacer, `passFreeEntry` and the reward gate call `recordAdFinished()`; `SecretRevealHost` (app root) then shows the "Secret Unlocked!" sheet. The album (`lib/features/secrets/`) also offers a voluntary rewarded video for the next secret. Facts live in `tool/cube_secrets_facts.py` (EN + HE) and `tool/cube_secrets/<tag>.txt` (the other 27 locales); `python tool/gen_cube_secrets.py` writes them to the ARB files. |
| `reward_prompt.dart` | `unlockWithFeedback` (loading dialog + snack bars around the gate). |

Tests never touch the SDK: `adServiceProvider` defaults to `NoAdService`,
and `test/flutter/fake_ad_service.dart` provides a scriptable fake.
