import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

import 'auto_capture.dart';
import 'face_quad.dart';
import 'frame_sampler.dart';

/// A cube face found somewhere in the picture.
typedef FoundFace = ({FaceQuad quad, List<CellSample> cells});

/// Smallest face, as a share of the picture's shorter side: about half the
/// on-screen grid, since a phone screen crops the sides of the picture.
/// Small stickers also need [_minCellPixels].
const double kMinFaceShare = 0.25;
const double _minCellPixels = 16;

/// Most a face may be turned in the picture (radians, about 30 degrees):
/// close to 45 it could be read a quarter turn off.
const double kMaxFaceAngle = 0.52;

/// Share of all sticker borders, the outline of the face included, that
/// must be visible to trust a face found away from the grid.
const double kMinFreeBorders = 0.85;

/// Steps between neighboring pixels of the small picture that separate two
/// areas (luma and chroma, 0..255).
const int _lumaStep = 10;
const int _chromaStep = 9;

/// Finds an `n x n` cube face anywhere in the picture, a little turned or
/// tilted too, without the alignment grid.
///
/// Works on a small copy of the frame: even patches of roughly square shape
/// are taken for stickers, patches at equal steps for a lattice, and the
/// `n x n` part of the lattice with a border around every cell for the
/// face. That part is then checked on the full picture. [visible] is the
/// part of the picture on screen (normalized); a face outside it is not
/// taken. Glossy or same-colored stickers without a gap may not be found:
/// those faces are captured through the grid.
FoundFace? findFace(
  CameraFrame frame,
  int n, {
  required int sensorOrientation,
  Rect visible = const Rect.fromLTWH(0, 0, 1, 1),
}) {
  final map = _PatchMap(frame, n, sensorOrientation);
  final patches = map.patches();
  if (patches.length < 2) return null;
  final candidates = _lattices(map, patches, n);
  for (final lattice in candidates) {
    final quad = _bestWindow(map, lattice, n);
    if (quad == null || !quad.corners.every(visible.contains)) continue;
    final cells = sampleFace(
      frame,
      n,
      quad,
      sensorOrientation: sensorOrientation,
    );
    final fit = assessFace(
      frame,
      n,
      quad,
      cells,
      sensorOrientation: sensorOrientation,
      outline: true,
    );
    if (fit.fits(n) && fit.borders >= kMinFreeBorders) {
      return (quad: quad, cells: cells);
    }
  }
  return null;
}

/// An even patch: center and side in small upright pixels.
typedef _Patch = ({double x, double y, double side});

/// Small picture split into even patches.
class _PatchMap {
  _PatchMap(this.frame, this.n, this.rotation)
    : step = math.max(
        1,
        math.min(frame.width, frame.height) ~/ (n >= 5 ? 240 : 160),
      ) {
    w = frame.width ~/ step;
    h = frame.height ~/ step;
    final turned = rotation % 180 != 0;
    upW = (turned ? h : w).toDouble();
    upH = (turned ? w : h).toDouble();
  }

  final CameraFrame frame;
  final int n;
  final int rotation;
  final int step;
  late final int w;
  late final int h;

  /// Upright size of the small picture.
  late final double upW;
  late final double upH;

  /// Patch number of every pixel; -1 on borders and rough areas.
  late final Int32List label;

  List<_Patch> patches() {
    final size = w * h;
    final luma = Uint8List(size), cb = Uint8List(size), cr = Uint8List(size);
    frame.shrink(step, w, h, luma, cb, cr);

    // 0 = inside a patch, 1 = beside a step in color.
    final edge = Uint8List(size);
    bool differs(int i, int j) =>
        (luma[i] - luma[j]).abs() > _lumaStep ||
        (cb[i] - cb[j]).abs() > _chromaStep ||
        (cr[i] - cr[j]).abs() > _chromaStep;
    for (var y = 0; y < h; y++) {
      for (var x = 0, i = y * w; x < w; x++, i++) {
        if (x + 1 < w && differs(i, i + 1)) edge[i] = edge[i + 1] = 1;
        if (y + 1 < h && differs(i, i + w)) edge[i] = edge[i + w] = 1;
      }
    }

    final labels = Int32List(size)..fillRange(0, size, -1);
    final short = math.min(w, h);
    final minSide = kMinFaceShare * short / n * 0.6;
    final maxSide = short / n * 1.05;
    final queue = Int32List(size);
    final found = <_Patch>[];
    var next = 0;
    for (var start = 0; start < size; start++) {
      if (edge[start] != 0 || labels[start] >= 0) continue;
      final id = next++;
      var head = 0, tail = 0;
      queue[tail++] = start;
      labels[start] = id;
      var sx = 0, sy = 0, sxx = 0, syy = 0, sxy = 0;
      while (head < tail) {
        final i = queue[head++];
        final y = i ~/ w, x = i - y * w;
        sx += x;
        sy += y;
        sxx += x * x;
        syy += y * y;
        sxy += x * y;
        if (x > 0 && edge[i - 1] == 0 && labels[i - 1] < 0) {
          labels[queue[tail++] = i - 1] = id;
        }
        if (x + 1 < w && edge[i + 1] == 0 && labels[i + 1] < 0) {
          labels[queue[tail++] = i + 1] = id;
        }
        if (y > 0 && edge[i - w] == 0 && labels[i - w] < 0) {
          labels[queue[tail++] = i - w] = id;
        }
        if (y + 1 < h && edge[i + w] == 0 && labels[i + w] < 0) {
          labels[queue[tail++] = i + w] = id;
        }
      }
      // The border took about a pixel on each side.
      final area = tail.toDouble();
      final side = math.sqrt(area) + 2;
      if (area < 6 || side < minSide || side > maxSide) continue;
      final mx = sx / area, my = sy / area;
      final vx = sxx / area - mx * mx, vy = syy / area - my * my;
      final vxy = sxy / area - mx * my;
      final mean = (vx + vy) / 2;
      final spread = math.sqrt((vx - vy) * (vx - vy) / 4 + vxy * vxy);
      // A square's variance is side^2 / 12 along every direction.
      final low = mean - spread, high = mean + spread;
      if (low <= 0 || high > 2.6 * low) continue;
      final compact = area / (12 * math.sqrt(low * high));
      if (compact < 0.72 || compact > 1.25) continue;
      final up = _toUpright((mx + 0.5) / w, (my + 0.5) / h);
      found.add((x: up.dx * upW, y: up.dy * upH, side: side));
    }
    label = labels;
    return found;
  }

  Offset _toUpright(double x, double y) => switch (rotation % 360) {
    90 => Offset(1 - y, x),
    180 => Offset(1 - x, 1 - y),
    270 => Offset(y, 1 - x),
    _ => Offset(x, y),
  };

  /// Patch number at a small upright point, -1 outside the picture.
  int labelAt(double x, double y) {
    final s = displayToSensor(Offset(x / upW, y / upH), rotation);
    final sx = (s.dx * w).floor(), sy = (s.dy * h).floor();
    if (sx < 0 || sy < 0 || sx >= w || sy >= h) return -1;
    return label[sy * w + sx];
  }
}

/// Patches at whole steps of two directions: the patch at (i, j) sits at
/// `(ox, oy) + i * (ax, ay) + j * (bx, by)`.
class _Lattice {
  _Lattice(this.ox, this.oy, this.ax, this.ay, this.bx, this.by);

  double ox, oy, ax, ay, bx, by;
  List<({int patch, int i, int j})> members = const [];

  double get det => ax * by - ay * bx;
}

/// The likeliest sticker lattices, most patches first.
List<_Lattice> _lattices(_PatchMap map, List<_Patch> patches, int n) {
  final all = <_Lattice>[];
  final paired = <int>{};
  final count = patches.length;
  // Hundreds of patches are a busy background; the largest ones matter.
  final used = count <= 90
      ? patches
      : ([...patches]..sort((a, b) => b.side.compareTo(a.side))).sublist(0, 90);
  for (var p = 0; p < used.length; p++) {
    for (var q = 0; q < used.length; q++) {
      if (p == q || paired.contains(p * 100 + q)) continue;
      final a = used[p], b = used[q];
      final dx = b.x - a.x, dy = b.y - a.y;
      // Neighbors to the right only; the way down follows from it.
      if (dx <= 0 || dy.abs() > dx * 0.65) continue;
      final side = (a.side + b.side) / 2;
      final distance = math.sqrt(dx * dx + dy * dy);
      if (distance < 0.85 * side || distance > 1.5 * side) continue;
      if (math.max(a.side, b.side) > 1.4 * math.min(a.side, b.side)) continue;
      final lattice = _Lattice(a.x, a.y, dx, dy, -dy, dx);
      // Grows from the pair outward, correcting for tilt on the way.
      for (final reach in [1, n, n]) {
        _collect(lattice, used, side, reach);
        _refit(lattice, used);
      }
      if (lattice.members.length < math.max(2, n)) continue;
      for (final m in lattice.members) {
        for (final o in lattice.members) {
          if (o.j == m.j && o.i == m.i + 1) {
            paired.add(m.patch * 100 + o.patch);
          }
        }
      }
      all.add(lattice);
    }
  }
  all.sort((a, b) => b.members.length.compareTo(a.members.length));
  return all.take(3).toList();
}

void _collect(_Lattice l, List<_Patch> patches, double side, int reach) {
  final det = l.det;
  final best = <(int, int), ({int patch, double off})>{};
  for (var k = 0; k < patches.length; k++) {
    final p = patches[k];
    if (p.side > 1.4 * side || side > 1.4 * p.side) continue;
    final dx = p.x - l.ox, dy = p.y - l.oy;
    final u = (dx * l.by - dy * l.bx) / det;
    final v = (l.ax * dy - l.ay * dx) / det;
    final i = u.round(), j = v.round();
    if (i.abs() > reach || j.abs() > reach) continue;
    final off = math.max((u - i).abs(), (v - j).abs());
    if (off > 0.2) continue;
    final other = best[(i, j)];
    if (other == null || off < other.off) best[(i, j)] = (patch: k, off: off);
  }
  l.members = [
    for (final e in best.entries)
      (patch: e.value.patch, i: e.key.$1, j: e.key.$2),
  ];
}

/// Least squares fit of the lattice to its patches.
void _refit(_Lattice l, List<_Patch> patches) {
  final m = l.members.length;
  if (m < 2) return;
  var mi = 0.0, mj = 0.0, mx = 0.0, my = 0.0;
  for (final e in l.members) {
    mi += e.i;
    mj += e.j;
    mx += patches[e.patch].x;
    my += patches[e.patch].y;
  }
  mi /= m;
  mj /= m;
  mx /= m;
  my /= m;
  var ii = 0.0, jj = 0.0, ij = 0.0, ix = 0.0, iy = 0.0, jx = 0.0, jy = 0.0;
  for (final e in l.members) {
    final i = e.i - mi, j = e.j - mj;
    final x = patches[e.patch].x - mx, y = patches[e.patch].y - my;
    ii += i * i;
    jj += j * j;
    ij += i * j;
    ix += i * x;
    iy += i * y;
    jx += j * x;
    jy += j * y;
  }
  final det = ii * jj - ij * ij;
  if (det > 0.2) {
    l
      ..ax = (ix * jj - jx * ij) / det
      ..ay = (iy * jj - jy * ij) / det
      ..bx = (jx * ii - ix * ij) / det
      ..by = (jy * ii - iy * ij) / det;
  } else {
    // All in one line: assume square cells.
    final ax = (ix + jy) / (ii + jj), ay = (iy - jx) / (ii + jj);
    l
      ..ax = ax
      ..ay = ay
      ..bx = -ay
      ..by = ax;
  }
  l
    ..ox = mx - mi * l.ax - mj * l.bx
    ..oy = my - mi * l.ay - mj * l.by;
}

/// The `n x n` part of [l] that has borders around its cells and its
/// outline, or null when it does not look like a face.
FaceQuad? _bestWindow(_PatchMap map, _Lattice l, int n) {
  final a = math.sqrt(l.ax * l.ax + l.ay * l.ay);
  final b = math.sqrt(l.bx * l.bx + l.by * l.by);
  final short = math.min(map.upW, map.upH);
  if (a * n < kMinFaceShare * short ||
      math.min(a, b) * map.step < _minCellPixels) {
    return null;
  }
  if (a > 1.45 * b || b > 1.45 * a) return null;
  if (math.atan2(l.ay, l.ax).abs() > kMaxFaceAngle ||
      math.atan2(-l.bx, l.by).abs() > kMaxFaceAngle ||
      (l.ax * l.bx + l.ay * l.by).abs() > 0.35 * a * b) {
    return null;
  }

  int labelAt(double i, double j) =>
      map.labelAt(l.ox + i * l.ax + j * l.bx, l.oy + i * l.ay + j * l.by);

  // A border between two cells: some pixel on the way is in no patch.
  final steps = math.max(8, (math.max(a, b) * 1.5).ceil());
  final borders = <(int, int, bool), bool>{};
  bool border(int i, int j, {required bool down}) =>
      borders[(i, j, down)] ??= () {
        for (var k = 1; k < steps; k++) {
          final t = k / steps;
          if (labelAt(down ? i + 0.0 : i + t, down ? j + t : j + 0.0) < 0) {
            return true;
          }
        }
        return false;
      }();

  var minI = 1 << 20, maxI = -minI, minJ = minI, maxJ = -minI;
  final cells = <(int, int)>{};
  for (final m in l.members) {
    cells.add((m.i, m.j));
    minI = math.min(minI, m.i);
    maxI = math.max(maxI, m.i);
    minJ = math.min(minJ, m.j);
    maxJ = math.max(maxJ, m.j);
  }
  var bestScore = double.negativeInfinity;
  (int, int)? best;
  for (
    var i0 = math.min(minI, maxI - n + 1);
    i0 <= math.max(minI, maxI - n + 1);
    i0++
  ) {
    for (
      var j0 = math.min(minJ, maxJ - n + 1);
      j0 <= math.max(minJ, maxJ - n + 1);
      j0++
    ) {
      var inside = 0, seen = 0;
      for (var j = j0; j < j0 + n; j++) {
        for (var i = i0; i < i0 + n; i++) {
          if (cells.contains((i, j))) inside++;
          if (border(i, j, down: false)) seen++;
          if (border(i, j, down: true)) seen++;
          if (i == i0 && border(i - 1, j, down: false)) seen++;
          if (j == j0 && border(i, j - 1, down: true)) seen++;
        }
      }
      // Stickers in line beside the face: a bigger cube, or tiles.
      if (cells.length - inside >= math.max(2, n - 1)) continue;
      final score = 2.0 * inside + seen;
      if (score > bestScore) {
        bestScore = score;
        best = (i0, j0);
      }
    }
  }
  if (best == null) return null;
  final (i0, j0) = best;
  Offset normal(double x, double y) => Offset(x / map.upW, y / map.upH);
  return FaceQuad(
    normal(
      l.ox + (i0 - 0.5) * l.ax + (j0 - 0.5) * l.bx,
      l.oy + (i0 - 0.5) * l.ay + (j0 - 0.5) * l.by,
    ),
    normal(l.ax * n, l.ay * n),
    normal(l.bx * n, l.by * n),
  );
}
