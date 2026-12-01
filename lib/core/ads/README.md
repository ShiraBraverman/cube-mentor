# ads

Google AdMob (banner + rewarded video + frequency-capped interstitial) and Google UMP consent.

**Ad-free testing switch:** `kDisableAdsForTesting` in `ad_config.dart` (read
through `adsTestingBypassProvider`). While it is `true` there are no banners,
no interstitials and no consent form, and every rewarded lock (4x4-6x6
solving, daily hints) opens on tap. It is `false` (ads on)
for release builds; ad tests override the provider either way.

| File | Role |
| --- | --- |
| `ad_config.dart` | All ad IDs (production Android IDs in release builds, Google **test** ad units in debug builds; iOS still test IDs) and ad limits (24 h per big-cube rewarded unlock, one interstitial per 3 quick solves). |
| `ad_service.dart` | `AdService` interface, `NoAdService` (desktop/tests), `adServiceProvider`, and `adsProvider` (consent state: can request ads, privacy options required). |
| `admob_service.dart` | `AdMobService`: UMP consent flow, SDK start, inline adaptive banners (max 60 dp), rewarded and interstitial ad preloading. Swapped in by `main()` on Android/iOS only. |
| `app_banner_ad.dart` | `AppBannerAd` slot: zero height until an ad loads, `visible: false` hides it instantly while keeping the ad. Used under the home screen, under the 3D solver, and on the Speed Timer (idle only). |
| `free_entries.dart` | `FreeEntries` (`freeEntriesProvider`) + `passFreeEntry`: the silent shared Academy / Pattern Library cycle. Free during the first 24 h after install (`firstLaunchProvider`); then 4 free entries, the 5th plays one interstitial with a short toast, refills and opens. Never blocks. |
| `reward_gate.dart` | `AdMobRewardGate` (`rewardGateProvider`): 4x4-6x6 solving (first solve free, then 24 h per ad) and daily hints for the day. No ad available = free pass for the session. |
| `interstitial_pacer.dart` | `InterstitialPacer`: counts finished 2x2/3x3 solver solutions and shows an interstitial at most once every 3, only when the user leaves a finished solve, never during the ad-free first day. |
| `../secrets/cube_secrets.dart` | `CubeSecrets` (`cubeSecretsProvider`): every interstitial that was shown and every rewarded video watched to the end reveals the next of 100 ranked cube fun facts (`unlockedFactsCount` in shared preferences). The pacer, `passFreeEntry` and the reward gate call `recordAdFinished()`; `SecretRevealHost` (app root) then shows the "Secret Unlocked!" sheet. The album (`lib/features/secrets/`) also offers a voluntary rewarded video for the next secret. Facts live in `tool/cube_secrets_facts.py` (EN + HE); `python tool/gen_cube_secrets.py` writes them to the ARB files. |
| `reward_prompt.dart` | `unlockWithFeedback` (loading dialog + snack bars around the gate), `RewardUnlockSheet` (Watch Video / Not Now), `LockBadge`, and `ensureBigCubeSolve`. |

Tests never touch the SDK: `adServiceProvider` defaults to `NoAdService`,
and `test/flutter/fake_ad_service.dart` provides a scriptable fake.
