import 'dart:math' as math;
import 'dart:ui';

import '../../../core/vision/color_science.dart';
import 'face_quad.dart';
import 'frame_sampler.dart';

/// How well a cube face fills the scan grid in one frame.
class FaceFit {
  const FaceFit({
    required this.mixedCells,
    required this.seams,
    this.borders = 0,
  });

  /// Grid cells whose middle is not one even color: the grid line crosses
  /// a sticker border there (cube off the grid, too small, tilted or
  /// moving), or the sticker carries a logo.
  final int mixedCells;

  /// Share (0..1) of neighboring cell pairs with a visible border between
  /// them: a dark gap or a change of color. A wall or a table has none.
  final double seams;

  /// Like [seams], with the outline of the face counted in (0 unless asked
  /// for). A grid one row off the cube has no outline on that side.
  final double borders;

  /// One logo (usually on the white center) must not block a capture; big
  /// cubes have small stickers and get a little more slack.
  static int allowedMixed(int n) => n == 2 ? 0 : math.max(1, n * n ~/ 9);

  bool fits(int n) => mixedCells <= allowedMixed(n) && seams >= kMinSeams;
}

/// Share of cell pairs that must show a border.
const double kMinSeams = 0.6;

/// Distance (lighting tolerant, CIELAB) from a cell's mean color past which
/// a pixel does not belong to the sticker, and how many may be off.
const double kMixedPixelDistance = 16;
const double kMixedPixelShare = 0.16;

/// A gap between two stickers is at least this much darker (L*) than both,
/// unless the two stickers differ by [kSeamColorStep].
const double kSeamDip = 7;
const double kSeamColorStep = 14;

/// Below this L* a colorless cell is black plastic or shadow, not a white
/// sticker.
const double kMinNeutralL = 38;
const double kMinStickerChroma = 14;

/// Checks that an `n x n` face sits squarely in [grid] (normalized preview
/// rect, see [sampleGrid]); [cells] are that frame's samples.
FaceFit assessFaceFit(
  CameraFrame frame,
  int n,
  Rect grid,
  List<CellSample> cells, {
  required int sensorOrientation,
}) => assessFace(
  frame,
  n,
  FaceQuad.rect(grid),
  cells,
  sensorOrientation: sensorOrientation,
);

/// [assessFaceFit] for a face anywhere in the picture; with [outline] the
/// border all around the face is looked at too.
FaceFit assessFace(
  CameraFrame frame,
  int n,
  FaceQuad face,
  List<CellSample> cells, {
  required int sensorOrientation,
  bool outline = false,
}) {
  // Pixel at (col, row) in cell units from the face's top left corner.
  Rgb at(double col, double row) {
    final s = displayToSensor(face.at(col / n, row / n), sensorOrientation);
    return frame.pixel(
      (s.dx * frame.width).floor().clamp(0, frame.width - 1),
      (s.dy * frame.height).floor().clamp(0, frame.height - 1),
    );
  }

  final means = [for (final c in cells) labOf(c.color)];
  const lattice = 5;
  var mixed = 0;
  for (var row = 0; row < n; row++) {
    for (var col = 0; col < n; col++) {
      final mean = means[row * n + col];
      final chroma = math.sqrt(mean.a * mean.a + mean.b * mean.b);
      if (chroma < kMinStickerChroma && mean.l < kMinNeutralL) {
        mixed++;
        continue;
      }
      var off = 0;
      for (var i = 0; i < lattice; i++) {
        for (var j = 0; j < lattice; j++) {
          final p = at(
            col + 0.25 + 0.5 * (j + 0.5) / lattice,
            row + 0.25 + 0.5 * (i + 0.5) / lattice,
          );
          if (isSpecular(p)) continue;
          if (labDistance(labOf(p), mean) > kMixedPixelDistance) off++;
        }
      }
      if (off > kMixedPixelShare * lattice * lattice) mixed++;
    }
  }

  // Walks from one cell center to the next, averaging three pixels along
  // the border so sensor noise does not look like a gap.
  bool seam(int row, int col, {required bool down}) {
    final from = means[row * n + col];
    final to = means[down ? (row + 1) * n + col : row * n + col + 1];
    if (labDistance(from, to) > kSeamColorStep) return true;
    final limit = math.min(from.l, to.l) - kSeamDip;
    const steps = 28;
    for (var k = 4; k < steps - 3; k++) {
      final t = k / steps;
      var l = 0.0;
      for (final side in const [-0.12, 0.0, 0.12]) {
        l += labOf(
          down
              ? at(col + 0.5 + side, row + 0.5 + t)
              : at(col + 0.5 + t, row + 0.5 + side),
        ).l;
      }
      if (l / 3 < limit) return true;
    }
    return false;
  }

  var seams = 0;
  var pairs = 0;
  for (var row = 0; row < n; row++) {
    for (var col = 0; col < n; col++) {
      if (col + 1 < n) {
        pairs++;
        if (seam(row, col, down: false)) seams++;
      }
      if (row + 1 < n) {
        pairs++;
        if (seam(row, col, down: true)) seams++;
      }
    }
  }
  if (!outline) return FaceFit(mixedCells: mixed, seams: seams / pairs);

  // Out of the face from an outer cell's center: a dark rim, or another
  // color that stays.
  bool rim(int row, int col, int dRow, int dCol) {
    final from = means[row * n + col];
    for (var k = 6; k <= 18; k++) {
      final t = k / 20;
      var l = 0.0, a = 0.0, b = 0.0;
      for (final side in const [-0.12, 0.0, 0.12]) {
        final lab = labOf(
          at(
            col + 0.5 + t * dCol + side * dRow,
            row + 0.5 + t * dRow + side * dCol,
          ),
        );
        l += lab.l / 3;
        a += lab.a / 3;
        b += lab.b / 3;
      }
      if (l < from.l - kSeamDip) return true;
      if (labDistance((l: l, a: a, b: b), from) > kSeamColorStep) return true;
    }
    return false;
  }

  var rims = 0;
  for (var i = 0; i < n; i++) {
    if (rim(0, i, -1, 0)) rims++;
    if (rim(n - 1, i, 1, 0)) rims++;
    if (rim(i, 0, 0, -1)) rims++;
    if (rim(i, n - 1, 0, 1)) rims++;
  }
  return FaceFit(
    mixedCells: mixed,
    seams: seams / pairs,
    borders: (seams + rims) / (pairs + 4 * n),
  );
}

enum AutoCapturePhase {
  /// No cube face squarely in the grid yet.
  searching,

  /// The face in the grid was captured already.
  sameFace,

  /// A new face is in the grid: hold still.
  holding,

  /// Held still long enough: capture [AutoCaptureReading.colors] now.
  captured,
}

class AutoCaptureReading {
  const AutoCaptureReading(this.phase, {this.progress = 0, this.colors});

  static const searching = AutoCaptureReading(AutoCapturePhase.searching);

  final AutoCapturePhase phase;

  /// How much of the hold is done (0..1).
  final double progress;

  /// The face averaged over the hold, once captured.
  final List<Rgb>? colors;
}

/// Decides when a face is captured without a tap: it has to be found (in
/// the grid or anywhere in the picture), in good light, held still with
/// steady colors, for [hold]. After a capture nothing
/// is taken until the cube has moved, and a face that looks like one
/// scanned before is never taken again.
class AutoCaptureDetector {
  AutoCaptureDetector({
    this.hold = const Duration(milliseconds: 700),
    this.minFrames = 5,
  });

  final Duration hold;
  final int minFrames;

  /// Largest change of any cell's color during the hold.
  static const double maxDrift = 7;

  /// Cells further apart than this have different colors. Generous: a face
  /// taken by hand a little off the grid has darker cells (sticker borders
  /// in the average), and must still be known when it is lined up. The two
  /// closest sticker colors, red and orange, are about 35 apart.
  static const double differentCell = 22;

  /// Bad frames forgiven in a row during a hold (a focus or exposure blip).
  static const int graceFrames = 1;

  /// Farthest a face may move between two frames (share of the picture)
  /// and still count as held still.
  static const double maxMove = 0.05;

  FaceQuad? _place;
  List<Lab>? _anchor;
  List<List<int>> _sum = const [];
  int _frames = 0;
  int _missed = 0;
  Duration _since = Duration.zero;

  /// The face captured last, until the cube is seen moving away from it.
  List<Lab>? _leaving;
  int _awayFrames = 0;

  /// The cube moved since the last capture (always true before the first).
  bool get moved => _leaving == null;

  /// Starts over for the next face. [captured] is the face just taken (by
  /// the detector or by hand); null when any face may be in view.
  void nextFace({List<Rgb>? captured}) {
    _drop();
    _leaving = captured?.map(labOf).toList();
    _awayFrames = 0;
    _place = null;
  }

  void _drop() {
    _anchor = null;
    _frames = 0;
    _missed = 0;
  }

  /// Whether two faces look the same. One odd cell in nine is put down to
  /// a reflection.
  static bool sameFace(List<Lab> a, List<Lab> b) {
    if (a.length != b.length) return false;
    var different = 0;
    for (var i = 0; i < a.length; i++) {
      if (labDistance(a[i], b[i]) > differentCell) different++;
    }
    return different <= a.length ~/ 9;
  }

  /// Whether [seen] is the scanned face [known], maybe shown turned by a
  /// quarter or more. On a 2x2 two real faces are too often alike that way.
  static bool sameFaceTurned(List<Lab> seen, List<Lab> known) {
    if (sameFace(seen, known)) return true;
    if (seen.length < 9 || seen.length != known.length) return false;
    final n = math.sqrt(seen.length).round();
    var turned = known;
    for (var t = 0; t < 3; t++) {
      final from = turned;
      turned = [
        for (var row = 0; row < n; row++)
          for (var col = 0; col < n; col++) from[(n - 1 - col) * n + row],
      ];
      if (sameFace(seen, turned)) return true;
    }
    return false;
  }

  /// Feeds one frame at time [now]. [known] are the faces already scanned
  /// (without the one being scanned now); with [paused] nothing is held or
  /// captured, only movement and the face in view are tracked. [place] is
  /// where the face is in the picture.
  AutoCaptureReading add({
    required List<Rgb> cells,
    required bool fits,
    required bool goodLight,
    required Duration now,
    Iterable<List<Rgb>> known = const [],
    bool paused = false,
    FaceQuad? place,
  }) {
    final before = _place;
    if (fits) _place = place;
    final jumped =
        fits &&
        place != null &&
        before != null &&
        place.distanceTo(before) > maxMove;
    final labs = [for (final c in cells) labOf(c)];
    final leaving = _leaving;
    if (leaving != null) {
      _awayFrames = fits && sameFace(labs, leaving) ? 0 : _awayFrames + 1;
      if (_awayFrames >= 2) _leaving = null;
    }

    if (!fits || !goodLight) return _miss(now);
    final seenBefore =
        (_leaving != null && _awayFrames == 0) ||
        known.any(
          (face) => sameFaceTurned(labs, [for (final c in face) labOf(c)]),
        );
    if (seenBefore) {
      _drop();
      return const AutoCaptureReading(AutoCapturePhase.sameFace);
    }
    // Another face already, but the hold waits for a second look at it.
    if (paused || _leaving != null) {
      _drop();
      return const AutoCaptureReading(AutoCapturePhase.holding);
    }

    final anchor = _anchor;
    if (anchor == null || anchor.length != labs.length || jumped) {
      return _begin(labs, cells, now);
    }
    for (var i = 0; i < labs.length; i++) {
      if (labDistance(labs[i], anchor[i]) > maxDrift) {
        // Still moving: the hold starts over from this view.
        return _begin(labs, cells, now);
      }
    }
    _missed = 0;
    _frames++;
    for (var i = 0; i < cells.length; i++) {
      _sum[i][0] += cells[i].r;
      _sum[i][1] += cells[i].g;
      _sum[i][2] += cells[i].b;
    }
    final held = now - _since;
    if (held >= hold && _frames >= minFrames) {
      final frames = _frames;
      final colors = [
        for (final s in _sum)
          (
            r: (s[0] / frames).round(),
            g: (s[1] / frames).round(),
            b: (s[2] / frames).round(),
          ),
      ];
      _drop();
      return AutoCaptureReading(
        AutoCapturePhase.captured,
        progress: 1,
        colors: List.unmodifiable(colors),
      );
    }
    return AutoCaptureReading(
      AutoCapturePhase.holding,
      progress: _progress(now),
    );
  }

  double _progress(Duration now) => math
      .min(
        (now - _since).inMilliseconds / hold.inMilliseconds,
        _frames / minFrames,
      )
      .clamp(0.0, 1.0);

  AutoCaptureReading _miss(Duration now) {
    if (_anchor != null && ++_missed <= graceFrames) {
      return AutoCaptureReading(
        AutoCapturePhase.holding,
        progress: _progress(now),
      );
    }
    _drop();
    return AutoCaptureReading.searching;
  }

  AutoCaptureReading _begin(List<Lab> labs, List<Rgb> cells, Duration now) {
    _anchor = labs;
    _since = now;
    _frames = 1;
    _missed = 0;
    _sum = [
      for (final c in cells) [c.r, c.g, c.b],
    ];
    return const AutoCaptureReading(AutoCapturePhase.holding);
  }
}
