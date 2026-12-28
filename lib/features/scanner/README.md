# scanner

Scan & Solve (Milestone 3, scan guide and lighting tips added later, then
the Batch 2 scanner overhaul).

- `model/scan_session.dart`: state machine (capture F R B L U D, rescan any
  face, classify all six together, tap-to-fix review, manual entry). Tracks
  the face just captured (`turnFrom`) so the guide knows which way to turn.
- `model/face_arrangement.dart`: puts faces scanned in the wrong order or
  turned where they belong (`arrangeFaces`): backtracking over the places and
  quarter turns of the six pictures, checking centers, corners, edges, wing
  handedness, twist, flip and parity. The arrangement closest to the scan
  wins. From 3x3 up it is the user's own cube; on a 2x2 the same six faces
  sometimes make up a second real cube (about 2 in 100 fully shuffled scans).
- `model/scan_turns.dart`: how each face is held while scanned, and the
  shortest list of whole-cube quarter turns (left, right, tip top/bottom
  toward you) from one face to another.
- `model/scan_report.dart`: opt-in "Report inaccurate scan": the raw
  6 x n^2 sampled colors plus the classifier / validator results as JSON in
  the app's support directory (`scan_reports/`, newest 20 kept), copyable
  from the snackbar.
- `camera/`: full-screen camera preview (cover-fitted) with the NxN grid
  (`camera_scan_view.dart`). One camera session runs through all six faces
  (no per-face key), so there is no black frame between faces and the
  flashlight stays on; the screen remembers it for a rescan. Each cell shows
  a centered dot with its live color, white balanced from the brightest
  near-neutral sticker (`estimateWhiteBalance` in
  `lib/core/vision/color_science.dart`); a "Preview" badge under the grid
  says the final colors come from all six faces. `frame_sampler.dart`:
  frame sampling (specular glare pixels, high CIELAB L* with low C*, are
  left out of each sticker's average), the screen-grid to preview mapping
  (`coverRect`, `previewGridRect`) and lighting checks (glare share, dim
  mean L*, debounced by `LightingMonitor`).
- `camera/auto_capture.dart` decides when a face is captured by itself.
  `camera/face_finder.dart` finds it anywhere on screen: even patches on a
  small copy of the frame, a lattice through their centers (tilt included),
  the n x n part with a border around every cell, then a check on the full
  picture. Order of trust: found face, where it was a moment ago, the fixed
  grid. `FoundFaceOverlay` outlines a found face while the grid fades; the
  shutter takes the outlined face, or else what the grid frames.
- `widgets/scan_hud.dart`: the compact bar on top of the live picture:
  "2/6" with a check badge per face, the guide cube and the next turn as an
  arrow and two words. Same height for every turn, so the grid stays put.
- `widgets/capture_flash.dart`: green frame and check mark on the face just
  captured (0.7 s); the camera stays live and nothing is blocked.
- `widgets/mini_cube.dart`: 3D scan guide in the bar. Scanned faces in
  their colors, others bare, the face to scan framed in white; loops the
  next turn with a bold gold arrow until that face is in view; tap a
  scanned face to rescan it.
- `widgets/scan_layout.dart`: the full-screen capture frame: compact
  translucent header / footer overlays on the edges, the square grid
  (~72% of the width) centered between them, the tip slot under it.
- `widgets/lighting_tip.dart`: compact pill for glare / dim light, under
  the grid; the glare pill ignores touches and never blocks a capture.
- `widgets/cube_net.dart`: cross-shaped net for the review. Flagged
  stickers get a dark + white double ring and a "!" ("?" when uncertain)
  badge that reads on every sticker color; invalid ones pulse.
- `scanner_screen.dart`: the flow. After the sixth face the camera stays
  0.7 s so the last check mark is seen. Footer face pills auto-scroll to the current face. Review:
  "Rescan this face" for the face with the flagged stickers, "Start over"
  only after a confirmation, the enlarged face editor (4x4-6x6, stickers
  >= 48 dp) and the scan report; a valid cube opens in the 3D viewport and
  solves right away.

Classification and validation run in C++ (`src/cpp/vision/`) through
`lib/core/vision/scan_analyzer.dart`.
