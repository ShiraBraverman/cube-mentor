# vision

Color pipeline of the scanner (Milestone 3), exposed through
`cm_scan_classify` / `cm_scan_validate` in `ffi_bridge.h`.

- `color.*`: sRGB <-> CIELAB (D65) and a lighting-tolerant distance that
  weights lightness less than chroma.
- `kmeans.*`: global K-Means (K = 6) over every sticker of all six faces,
  k-means++ restarts (seeded at the centers on odd cubes), then a balanced
  Hungarian assignment (exactly n^2 stickers per color) and per-sticker
  confidence.
- `scanner.*`: per-face illumination correction (von Kries gains estimated
  from the clusters, re-clustered until stable), cluster naming, JSON.
- `validator.*`: color counts, distinct centers, scheme inference (centers on
  odd cubes; corners, then dominant face colors on even cubes), impossible or
  duplicate pieces, twist / flip / parity, with the exact stickers to fix.
  4x4 and up also check the inner centers (`badInnerCenters` when only their
  color counts are off) and every edge wing (ordered color pair by
  handedness, which no layer turn changes) and midge (`badEdges`).

Tests: `test/cpp/test_vision.cpp` (warm, 2700K tungsten, cool, dim, bright
and mixed per-face lighting, stickerless and off-brand schemes, glossy glare
residue, validator edge cases including mirrored wings and misread inner
centers on 4x4-6x6).
