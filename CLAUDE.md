# Project: CubeMentor (2x2 to 6x6 Cube Solver & Interactive Academy)

## 1. Product Vision & Scope
An offline-first, high-performance mobile application (Android-first via Flutter) that scans physical twisty puzzles (2x2, 3x3, 4x4, 5x5, 6x6) via the device camera, solves them rapidly, and provides an interactive 3D visual guide and step-by-step beginner/advanced academy.
- **No Accounts:** 100% offline execution for core features (scan, solve, academy, timer, daily challenge). Zero user registration/login, zero subscriptions, no backend. The Daily Challenge is personal: one date-seeded scramble per day (rolls over at 00:00 UTC), a streak and the user's best time of the day, all stored on the device (no leaderboard, no nicknames on a server).
- **Localization (i18n):** 28 languages (29 locales) in a single app binary using `flutter_localizations` / `intl`, with **English (`en`) as the default and fallback**: English, Hebrew (RTL), Spanish, Portuguese (`pt_BR` Brazil + `pt` Portugal), Indonesian, Hindi, Filipino (`fil`), Arabic (RTL), French, German, Russian, Japanese, Korean, Simplified Chinese (`zh`), Traditional Chinese (`zh_TW`), Vietnamese (`vi`), Burmese (`my`), Polish (`pl`), Turkish (`tr`), Bengali (`bn`), Malay (`ms`), Thai (`th`), Lao (`lo`), Ukrainian (`uk`), Belarusian (`be`), Uzbek (`uz`, Latin script), Urdu (`ur`, RTL) and Tatar (`tt`; Flutter has no Material strings for Tatar, so `lib/core/l10n/app_delegates.dart` falls back to English Material/Cupertino strings). Users pick a language from the searchable Language sheet on the Home header (native names; LTR/RTL switches automatically); the choice is persisted, and first launch follows the device language when it is supported (Chinese devices in TW/HK/MO or with the Hant script get `zh_TW`). Tall scripts get extra line height via `AppTheme.minLineHeightFor` (Burmese and Urdu the most, then Thai and Lao).
- **Home, first launch (the 10-second test):** the screen reads top to bottom as pick size -> scan: five labeled size tiles (`CubeSizePicker`), the cube carousel, then one bright full-width Scan & Solve button (`HomeScanButton`, the only gradient button, with the picked size and the one-time coach hand). Everything else (Play in 3D pill, Academy, Patterns, Timer & Daily, Cube Secrets cards) stays smaller and quieter, and it all fits a 360 x 640 dp phone above the banner (Burmese and Urdu scroll). In a solve, Next is the one filled button.
- **Cube color scheme:** Settings toggles Western (white opposite yellow, default) or Japanese (white opposite blue, yellow opposite green). The model, solvers and lessons always use logical Western-layout colors; `CubeColorScheme` maps them to what the physical cube shows via `StickerPalette` (3D cube, pattern previews, hold swatches, color names) and maps scanned colors back to logical ones before validation.
- **Monetization:** Google AdMob (`google_mobile_ads`), G-rated ad content only (`maxAdContentRating: MaxAdContentRating.g`), and no ad-free first day: the pacing below starts at the first launch.
  - Bottom adaptive Banner ad, always docked under the content (`DockedBanner` as `bottomNavigationBar`; never over the 3D canvas or the camera picture): Home, 3D solver, scanner capture, Speed Timer (idle, running and result), Academy, lessons, Pattern Library and pattern preview. It keeps at least 16 dp to the controls above (24 dp under the shutter and the timer pad) with a gap that takes no touches, holds its room while the ad loads so nothing moves under a finger, and is 0 dp high without an ad or with `DISABLE_ADS`. The cube (or camera picture) comes first: on shorter screens toolbars, paddings, text boxes and buttons shrink instead (`ScreenRoom` in `lib/core/theme/screen_room.dart`; minimum cube sizes in `test/flutter/docked_banner_test.dart`).
  - One pacing rule (`AdConfig.adDueAt`): 2 grace events, then 2 free / 1 direct interstitial (the 5th, 8th, 11th... event). Every event counts (no cube-state hashing, re-scans and re-solves included).
  - Academy & Pattern Library (silent, no padlocks, counters, badges or dialogs anywhere): one shared `freeEntriesCount` counter covers lesson and pattern entries; an ad entry plays one Interstitial (with a short non-blocking "Unlocking 2 more free lessons & patterns…" toast) and opens the item. Every entry counts, with no exemptions (the "Meet the cube" warm-up, re-opened and immediately re-entered items included). No ad ready = it just opens.
  - Interstitials after solver solutions, only when the user leaves a finished solve (Exit, back, Solve again): 2x2/3x3 solves follow the pacing rule; every finished 4x4-6x6 solve earns one interstitial. Scanning and solving are never gated, and the Solve button of a lesson's free practice never counts.
  - Rewarded Video ads (official Google Test Ad Unit IDs during development) only for daily hints and the voluntary Cube Secrets video.
  - Cube Secrets album: every interstitial shown and every rewarded video watched to the end reveals the next of 100 ranked fun facts (#1 most mind-blowing; `unlockedFactsCount` in `SharedPreferences`) in a "Secret Unlocked!" sheet, which is shown and closed before the lesson, pattern or next solve opens (never stacked over another card). The album (Home card) shows only the discovered facts plus one mystery "next secret" card, never the total, and offers a voluntary rewarded video for the next one. Facts are translated in all 29 locales: EN + HE in `tool/cube_secrets_facts.py`, the other 27 in `tool/cube_secrets/<tag>.txt`; change a fact in every one of them, then run `python tool/gen_cube_secrets.py` and `flutter gen-l10n` (never edit `cubeSecret1`...`cubeSecret100` in the ARB files). The album's UI strings are edited directly in the ARB files.
  - Reviews: Google Play's native `in_app_review` dialog is requested once, right after the first finished post-scan solve or Pattern walkthrough, and never again once it was asked (permanent `review.prompted` flag), with no star pre-screening of our own; feedback has its own button in Settings. No nickname or other personal data is asked for.
- **Test builds:** `python tool/build_beta_apk.py` builds the side-by-side "CubeMentor Beta" APK (`.beta` application ID) with `--dart-define` flags `BETA_APP` (Gradle), `DISABLE_ADS`, `SHOW_BANNER_PLACEHOLDER` (an empty box labeled "Ad Banner Placeholder" at the anchored adaptive banner's height; ignored while ads are on) and `UNLOCK_ALL_SECRETS` (`lib/core/config/build_flags.dart`). Every flag defaults to production behavior (ads on, secrets locked, normal ID and name); never change a default to make a test build. Never build an APK or AAB with `--no-pub`: it leaves out the native plugin registrant and the app opens to a black screen (Gradle stops such release builds); in a git worktree set `FLUTTER_WINDOWS=false` instead.
- **Future AI Coach Readiness:** Every pedagogical `SolveStep` struct must carry structured metadata (`cubeState`, `phaseName`, `moveNotation`, `explanationKey`, `highlightedCubies`) so an optional LLM-based "Personal AI Coach" module (`lib/features/ai_coach/`) can be plugged in later without refactoring the core solver.

---

## 2. Tech Stack & Architecture
- **Frontend & UI:** Flutter (Stable, Impeller rendering engine) + Dart.
- **State Management:** Riverpod (`flutter_riverpod`) for clean, reactive state separation.
- **3D Rendering Engine:** Hardware-accelerated 3D cube rendering (`thermion` / Google Filament PBR or high-FPS custom 3D scene) supporting:
  - Dynamic $N \times N \times N$ cube generation ($N \in \{2, 3, 4, 5, 6\}$).
  - Smooth 60fps slice/layer rotation animations (including wide moves like `Rw`, `Uw`, and inner slice moves).
  - Touch gestures to orbit/rotate the cube + step-by-step playback controls (Play/Pause, Next, Prev, Speed slider, X-ray/transparency toggle).
  - Visual highlighting of active pieces for pedagogical steps.
- **Native Core Engine (C++ via Dart FFI):**
  - Compiled via CMake / Android NDK (`src/cpp/`) and invoked via `dart:ffi`.
  - **Solvers:**
    - `2x2`: Optimal BFS/IDA* solver (< 1ms).
    - `3x3 Fast`: Kociemba Two-Phase Algorithm (< 5ms).
    - `3x3 Academy`: Pedagogical Layer-by-Layer (LBL) / CFOP state machine returning structured `SolveStep` objects. The LBL method follows the classic **3 layers / 7 sub-steps** (1.1 white cross, 1.2 first-layer corners, 2.1 middle-layer edges, 3.1 yellow cross, 3.2 align yellow cross edges, 3.3 position yellow corners, 3.4 orient yellow corners); every step carries `crown` (the layer number; the field keeps its historical name) and `subStep`, it is the default guided method (Fast/Kociemba is a toggle), and the Academy beginner track has one lesson per sub-step. The Academy has **30 lessons** (2x2, 3x3 beginner, CFOP, 4x4, 5x5, 6x6), whose examples cover every real-cube case of each step; the count appears in `store_assets/listing_data.py`, `store_assets/generate_play_assets.py` (screenshot 4), `docs/index.html` and `docs/llms.txt`, so update them together.
    - `4x4, 5x5, 6x6`: Reduction Method engine (Centers -> Edge Pairing -> 3x3 reduction -> OLL/PLL Parity resolution).
  - **Computer Vision Pipeline (OpenCV C++):**
    - Real-time camera frame processing (`camera` plugin buffer) with a dynamic $N \times N$ screen overlay grid.
    - Convert sampled grid patches to **CIELAB** color space to decouple luminance from chromaticity.
    - Run **K-Means Clustering (K=6)** across all 6 scanned faces (54 to 216 stickers) using the fixed center pieces (or relative clustering for even cubes) to achieve lighting-invariant color classification.
    - **Auto-Scan** (`lib/features/scanner/camera/auto_capture.dart`, pure Dart, tested with drawn frames in `test/flutter/auto_capture_test.dart`): a face is captured by itself after ~0.7 s of good fit (even cells, visible sticker borders), good light and steady colors; faces scanned before are never taken again. The grid is only a guide: `face_finder.dart` finds the face anywhere on screen (from about half the grid's size, turned up to 30°, slightly tilted; `test/flutter/face_finder_test.dart`) and `FoundFaceOverlay` outlines it; faces it cannot make out (glossy, no visible gaps, dim) still fit through the fixed grid. The scan never stops for a prompt: each capture plays the `capture` cue and flashes a green frame with a check mark on the face (`CaptureFlash`), and the compact top bar (`ScanHud`: `n/6`, six check badges, a mini-cube that fills in with the scanned colors and loops the next turn, gold arrow + two words) moves on while the camera stays live. A face that is already scanned and stays in view gets an amber pill on the top edge of the grid and a pulsing amber frame (`SameFaceWarning`, `SameFaceFrame`), which move nothing and vanish with the first frame of a new face. The bar keeps one height between turns, and its arrows are physical (never mirrored in RTL). The shutter stays as a fallback.
    - **Face order recovery** (`lib/features/scanner/model/face_arrangement.dart`, pure Dart): faces scanned in the wrong order or turned are put where they belong without a word, by backtracking over face places and quarter turns until every corner and edge exists once and the cube is solvable. Colors entered by hand are never moved; when nothing fits (a misread color) the usual fix / rescan review shows.
    - Cube state validator + manual tap-to-fix color override in UI.
- **Local Storage:** `shared_preferences` or `hive` for saving language preference, completed tutorial modules, and unlocked rewarded states.

---

## 3. Directory Structure
```text
├── lib/
│   ├── main.dart
│   ├── core/
│   │   ├── ffi/              # Dart FFI bindings to C++ native library
│   │   ├── l10n/             # ARB files: app_en.arb (template) + 28 translations
│   │   ├── theme/            # Dark glassmorphic theme, colors, typography
│   │   └── ads/              # AdMob service wrapper (Banner & Rewarded)
│   ├── features/
│   │   ├── home/             # Cube size selector (2x2 - 6x6) & mode selection
│   │   ├── scanner/          # Camera overlay, real-time color preview, manual edit
│   │   ├── solver_3d/        # 3D cube viewport, move animator, playback controls
│   │   ├── academy/          # Interactive step-by-step lessons & drills
│   │   └── ai_coach/         # Placeholder/interface for future AI Coach integration
├── src/
│   └── cpp/
│       ├── CMakeLists.txt
│       ├── solver/           # 2x2, Kociemba 3x3, LBL pedagogical, 4x4-6x6 Reduction
│       ├── vision/           # CIELAB conversion, K-Means clustering, state validator
│       └── ffi_bridge.cpp    # extern "C" API exposed to Dart
└── test/
    ├── cpp/                  # C++ unit tests for solvers and state validation
    └── flutter/              # Dart widget & solver integration tests
```

---

## 4. Coding & Workflow Rules for Claude Code
1. **Language Policy:** All source code, variable/function names, commit messages, and **all inline code comments MUST be written strictly in English**. Never write Hebrew comments inside code files.
2. **Low-Resource Development Environment:**
   - Do **NOT** launch an Android Emulator (heavy RAM usage).
   - Verify changes using lightweight CLI checks: `flutter analyze`, `flutter test`, and C++ unit tests via CMake/CTest.
   - Target physical Android devices via USB (`flutter run`) or Windows desktop (`flutter run -d windows`) when testing UI.
3. **Incremental Milestones (Do NOT build everything at once):**
   - **Milestone 1:** Project skeleton, dark glassmorphic theme, EN/HE localization (with RTL support), home screen (cube selector 2x2–6x6), and interactive $N \times N \times N$ 3D cube renderer with smooth move animations.
   - **Milestone 2:** C++ FFI bridge + 2x2 & 3x3 solvers (Kociemba + LBL pedagogical engine) + full unit test coverage.
   - **Milestone 3:** Camera scanner UI with $N \times N$ grid overlay, CIELAB + K-Means color classifier, state validator, and tap-to-correct UI.
   - **Milestone 4:** 4x4, 5x5, and 6x6 Reduction solver in C++ + Academy lessons module.
   - **Milestone 5:** AdMob integration (Banner + Rewarded Video) and release build (`flutter build appbundle`).
4. **Algorithmic Integrity:** Implement proven group-theory tables/pruning for Kociemba and standard Reduction phases for big cubes, verified against automated scramble-and-solve tests (1,000+ random scrambles per cube size).
5. **Context Hygiene:** Keep modules decoupled and concise. Propose `/compact` after completing each milestone or major feature.
6. **Localization Rule (all languages, every feature):** Any user-visible string added or changed in any milestone (Big Cubes 4x4-6x6, Academy lessons, Speed Timer, Daily Challenge, Pattern Library, AdMob/Milestone 5 and later) MUST:
   - be added as a key to `app_en.arb` (with `@key` placeholder metadata) **and** to every other ARB file in the same change: `he`, `es`, `pt`, `pt_BR`, `id`, `hi`, `fil`, `ar`, `fr`, `de`, `ru`, `pl`, `tr`, `ja`, `ko`, `zh`, `zh_TW`, `vi`, `my`, `bn`, `tt`, `ms`, `th`, `lo`, `uk`, `be`, `uz`, `ur`, with natural native-quality translations (correct cubing terminology; each language's ICU plural categories, e.g. `one/few/many` in Russian, Ukrainian, Belarusian and Polish and `two/few/many` in Arabic);
   - never be hard-coded in Dart; cube notation inside RTL strings (`he`, `ar`, `ur`) is wrapped in U+2066 ... U+2069 so it reads left to right;
   - pass `flutter gen-l10n` with no untranslated messages, the ARB parity smoke test `test/flutter/arb_files_test.dart`, and the per-locale layout test `test/flutter/l10n_test.dart` (no overflow on a 360 dp phone in any language). New screens are added to that test.
7. **UX Board Sync Rule (every UI change):** Whenever any UI screen, button, navigation flow, or visual feature is added or modified, you MUST re-capture the affected screenshots into `docs/screens/` (via golden/widget test rendering or connected `adb` device) and update the nodes/arrows in `docs/board/index.html` before committing & pushing to `main`, so the live GitHub Pages presentation board (https://shirabraverman.github.io/cube-mentor/board/) always reflects the exact current state of the app. The site root (`docs/index.html`) is the public product landing page (with `docs/llms.txt` and `docs/privacy.html`); the old `docs/ux_screen_map.html` only redirects to `board/`.
   - Run `python tool/update_ux_board.py`: it renders every screen from the real widgets with `test/screenshots/ux_screen_map_test.dart` (720 x 1560 PNGs), optimizes them, and validates `docs/` (missing/unused screenshots, arrows to unknown screens, root-absolute paths that break under `/cube-mentor/`, landing page structured data and local links, `llms.txt`). In a git worktree run the capture with `flutter test --no-pub test/screenshots/ux_screen_map_test.dart --update-goldens`, then `python tool/update_ux_board.py --check`.
   - A new screen gets a `shot(...)` in that test, an `S(...)` node and its `E(...)` arrows (trigger label + hotspot on the source screenshot) in the board; removed screens are deleted from all three.
   - Pushing `docs/**` to `main` deploys the landing page and the board via `.github/workflows/deploy_ux_board.yml`, which runs `python3 tool/update_ux_board.py --check` first.
