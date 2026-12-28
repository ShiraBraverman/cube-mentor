<h1 align="center">CubeMentor</h1>

<p align="center">
  <b>Scan it. Solve it. Learn it.</b><br>
  A camera cube scanner, step-by-step 3D solver and interactive academy for 2×2 to 6×6 puzzle cubes.
</p>

<p align="center">
  <a href="https://play.google.com/store/apps/details?id=com.cubementor.cube_mentor"><img alt="Get it on Google Play" src="https://img.shields.io/badge/Google_Play-Get_it-34A853?logo=googleplay&logoColor=white"></a>
  <a href="https://shirabraverman.github.io/cube-mentor/"><img alt="Website" src="https://img.shields.io/badge/website-cubementor-6E8BFF"></a>
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-Dart_3-02569B?logo=flutter&logoColor=white">
  <img alt="C++17" src="https://img.shields.io/badge/C%2B%2B-17-00599C?logo=cplusplus&logoColor=white">
  <img alt="Platform" src="https://img.shields.io/badge/platform-Android-3DDC84?logo=android&logoColor=white">
  <img alt="Languages" src="https://img.shields.io/badge/i18n-21_languages-FFD15C">
  <a href="LICENSE"><img alt="License: all rights reserved" src="https://img.shields.io/badge/license-all_rights_reserved-lightgrey"></a>
</p>

<p align="center">
  <img src="docs/img/shot-solve.webp" width="200" alt="3D solver with an arrow on the layer to turn and a move counter">
  <img src="docs/img/shot-scan.webp" width="200" alt="Camera scanner with the 3×3 grid">
  <img src="docs/img/shot-academy.webp" width="200" alt="Academy lesson list with a stage cube per lesson">
  <img src="docs/img/shot-solved.webp" width="200" alt="Solved in 17 moves">
</p>

CubeMentor points the phone camera at a scrambled cube, reads its colors on the device, solves it with a native C++ engine and guides the user through every turn on a custom-rendered 3D cube. A 30-lesson academy then teaches them to solve it on their own. Everything runs offline, with no account and no backend, in 28 languages.

## Highlights

| | |
| --- | --- |
| **Computer vision** | Real-time N×N grid overlay on the camera stream; stickers sampled into **CIELAB**, per-face illumination correction, **global K-Means (K = 6)** across all 54 to 216 stickers with a balanced Hungarian assignment, then a cube-state validator (twist, flip, parity, impossible pieces) that points at the exact stickers to fix. |
| **Solvers (C++17 via Dart FFI)** | 2×2: optimal, from a full BFS distance table (3.67M states). 3×3: **Kociemba two-phase** (three orientations searched in parallel) and a pedagogical **layer-by-layer state machine** that emits structured `SolveStep`s (3 layers / 7 sub-steps). 4×4 to 6×6: **reduction method** with a searched commutator library for centers and wings, edge parity, OLL / PLL parity, then the 3×3 stage. |
| **3D engine** | A dependency-free NxNxN renderer on Flutter's `CustomPainter`: per-sticker projection, painter's-algorithm sorting, smooth 60 fps layer and wide / slice turn animation, orbit gestures, swipe-to-turn, X-ray mode, piece highlighting and on-cube move arrows. |
| **Academy** | 29 interactive lessons (beginner 3×3, CFOP, 2×2, 4×4 to 6×6) with a live 3D goal per lesson, color-specific coaching read from the cube, realistic walkthroughs and per-lesson stage pictures that never preview the next step (verified by tests). |
| **Product** | Speedcube timer (WCA inspection, +2 / DNF, ao5 / ao12 / ao100), date-seeded daily challenge with streaks, 3D pattern library, Western / Japanese color schemes, AdMob (banner, paced interstitials, optional rewarded videos; G-rated ad content only). |
| **i18n** | 29 locales (28 languages) from ARB files, including RTL Hebrew, Arabic and Urdu, ICU plurals and script-aware line heights; a parity test keeps every key in every language, and a layout test renders every screen in every language on a 360 dp phone. |

## Architecture

```mermaid
flowchart LR
  subgraph Flutter["Flutter app (Dart, Riverpod)"]
    UI["Features<br/>home · scanner · solver_3d · academy<br/>patterns · timer · daily · secrets"]
    R3D["3D renderer<br/>CustomPainter"]
    L10N["l10n<br/>29 ARB locales"]
    ADS["Ads<br/>AdMob wrapper"]
  end
  FFI["Dart FFI bindings<br/>lib/core/ffi"]
  subgraph Native["Native core (C++17, CMake / NDK)"]
    VIS["vision<br/>CIELAB · K-Means · validator"]
    SOL["solvers<br/>2×2 BFS · Kociemba · LBL · reduction"]
  end
  CAM["Camera frames"] --> UI
  UI --> FFI --> VIS
  FFI --> SOL
  SOL -- "SolveStep JSON" --> UI
  UI --> R3D
```

```text
lib/
  core/        cube model, FFI bindings, l10n, theme, ads, settings, secrets
  features/    home, scanner, solver_3d, academy, patterns, timer, daily, secrets, ai_coach (interface)
  shared/      painted glyphs, cube icons, "?" info toggles
src/cpp/
  core/        facelet geometry, notation, cubie model
  solver/      solver_2x2, kociemba, lbl, reduction, scramble, solver (dispatch + JSON)
  vision/      color (CIELAB), kmeans, scanner, validator
  ffi_bridge.* extern "C" API
test/
  flutter/     ~400 Dart unit, widget and golden-layout tests
  cpp/         C++ solver and vision tests (CTest)
  screenshots/ renders every screen for the UX board and the store art
docs/          landing page, llms.txt, privacy policy, UX screen map (board/)
store_assets/  Play listing text (single source), icon, feature graphic, screenshot framing
```

Every pedagogical `SolveStep` carries `cubeState`, `phaseName`, `moveNotation`, `explanationKey` and `highlightedCubies`, so an LLM-based coach can plug into `lib/features/ai_coach/` without touching the solvers.

## Quality

- **Automated tests:** about 400 Dart tests (model, solvers through FFI, widgets, every lesson move by move, localization parity and 360 dp layout in all 29 locales) and C++ CTest suites for the cube core, all solvers (1,000 random scrambles each for the 2×2, Kociemba and layer-by-layer solvers, 1,200 across 4×4 to 6×6, with timing budgets) and the vision pipeline.
- **Static analysis:** `flutter analyze` with zero issues.
- **Living UX board:** `python tool/update_ux_board.py` renders every screen from the real widgets and validates the published board ([screen map](https://shirabraverman.github.io/cube-mentor/board/)).
- **CI:** GitHub Actions builds the release APK / AAB and deploys the website and board to GitHub Pages.

## Build and run

Requirements: Flutter (stable), Android SDK + NDK, CMake 3.18+ and a C++17 compiler.

```bash
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter run                      # USB-connected Android device
flutter run -d windows           # Windows desktop
flutter build appbundle          # release bundle
python tool/build_beta_apk.py    # "CubeMentor Beta" test APK, installs next to the Play version
```

Native tests:

```bash
cmake -S test/cpp -B build/cpp
cmake --build build/cpp --config Release
ctest --test-dir build/cpp -C Release --output-on-failure
```

Store listing and website assets:

```bash
python store_assets/build_listing.py         # checks and renders the Play listing (29 locales)
python store_assets/generate_play_assets.py  # icon, feature graphic, framed screenshots
python tool/update_ux_board.py               # re-renders and checks the UX board
python tool/build_site_images.py             # landing page images
```

## Privacy

No accounts, no servers. Camera frames are analyzed on the device and never uploaded; progress stays on the device. Ads are served by Google AdMob with a consent flow where required. See the [privacy policy](https://shirabraverman.github.io/cube-mentor/privacy.html).

## License

Copyright (c) 2025-2026 Shira Braverman. **All rights reserved.** The source is public to read and review only; copying, modifying, redistributing or re-publishing it is not permitted. See [LICENSE](LICENSE).
