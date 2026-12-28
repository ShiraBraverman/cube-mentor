import 'package:flutter/foundation.dart';

import '../../../core/cube/cube_state.dart';
import 'scan_turns.dart';

/// Where every scanned face really belongs on the cube: face slot `s`
/// (facelet order URFDLB) holds the picture scanned for slot `source[s]`,
/// turned clockwise by `turns[s]` quarter turns.
@immutable
class FaceArrangement {
  const FaceArrangement(this.source, this.turns, {this.unique = true});

  final List<int> source;
  final List<int> turns;

  /// No other cube can be put together from the same six pictures.
  final bool unique;

  /// The faces were scanned in the right order, all the right way up.
  bool get isAsScanned {
    for (var s = 0; s < 6; s++) {
      if (source[s] != s || turns[s] != 0) return false;
    }
    return true;
  }

  /// Puts per-sticker [values] (facelet order, as scanned) in place.
  List<T> apply<T>(int n, List<T> values) {
    final area = n * n;
    final turned = _turnedCells(n);
    return [
      for (var s = 0; s < 6; s++)
        for (var i = 0; i < area; i++)
          values[source[s] * area + turned[turns[s]][i]],
    ];
  }
}

/// Finds how the six scanned faces fit together when they were scanned in
/// the wrong order or some of them turned: every corner and edge piece has
/// to exist, exactly once, and the cube has to be solvable. Works for 2x2
/// to 6x6 (odd cubes are also held together by their centers).
///
/// [stickers] are the logical colors in facelet order, as scanned. The
/// arrangement closest to the scan wins, so a cube that is fine as scanned
/// is never touched. Null when no arrangement gives a real cube (a color
/// was misread).
FaceArrangement? arrangeFaces(int n, List<StickerColor> stickers) {
  final area = n * n;
  if (n < 2 || stickers.length != 6 * area) return null;
  final colors = Uint8List(6 * area);
  final counts = List.filled(6, 0);
  for (var i = 0; i < colors.length; i++) {
    colors[i] = _homeFace(stickers[i]);
    counts[colors[i]]++;
  }
  if (counts.any((c) => c != area)) return null;

  final geometry = _Geometry.of(n);
  final standard = _Search(geometry, colors);
  if (standard.fitsAsScanned()) return _asScanned;

  // Cubes with another color layout. Two are common; the rest are only
  // tried on cubes with enough edges to rule out a chance match.
  final others = [
    for (final names in n == 2 ? [_swappedYellowBlue] : _otherLayouts)
      _Search(geometry, Uint8List.fromList([for (final c in colors) names[c]])),
  ];
  // On a 2x2 a cube that adds up as scanned beats any other guess.
  if (n == 2 && others.any((s) => s.fitsAsScanned())) return _asScanned;
  final found = standard.closest();
  if (found != null) return found;
  if (n > 2 && others.any((s) => s.fitsAsScanned())) return _asScanned;
  for (final search in others) {
    final match = search.closest();
    if (match != null) return match;
  }
  return null;
}

const _asScanned = FaceArrangement([0, 1, 2, 3, 4, 5], [0, 0, 0, 0, 0, 0]);

/// Face (URFDLB) a color belongs to in the Western layout. Opposite colors
/// are 3 apart.
int _homeFace(StickerColor color) => switch (color) {
  StickerColor.white => 0,
  StickerColor.red => 1,
  StickerColor.green => 2,
  StickerColor.yellow => 3,
  StickerColor.orange => 4,
  StickerColor.blue => 5,
};

/// A Japanese-layout cube scanned with the Western setting (or the other
/// way around).
const _swappedYellowBlue = [0, 1, 2, 5, 4, 3];

/// One renaming of the colors for each of the 29 other color layouts.
final List<List<int>> _otherLayouts = () {
  final layouts = <List<int>>[];
  void permute(List<int> done) {
    if (done.length == 6) {
      // Of the 24 renamings that only turn the whole cube, keep the first.
      for (final turn in _cubeTurns) {
        final turned = [for (final c in done) turn.slot[c]];
        for (var i = 0; i < 6; i++) {
          if (turned[i] < done[i]) return;
          if (turned[i] > done[i]) break;
        }
      }
      layouts.add(done);
      return;
    }
    for (var c = 0; c < 6; c++) {
      if (!done.contains(c)) permute([...done, c]);
    }
  }

  permute(const []);
  // The first one, 0 1 2 3 4 5, is the Western layout itself.
  return layouts.sublist(1);
}();

ScanVec _cross(ScanVec a, ScanVec b) => (
  x: a.y * b.z - a.z * b.y,
  y: a.z * b.x - a.x * b.z,
  z: a.x * b.y - a.y * b.x,
);

int _dot(ScanVec a, ScanVec b) => a.x * b.x + a.y * b.y + a.z * b.z;

/// One of the 24 ways to turn the whole cube: the face in slot `s` moves to
/// `slot[s]` and its picture turns by `turns[s]` clockwise quarter turns.
typedef _CubeTurn = ({List<int> slot, List<int> turns});

final List<_CubeTurn> _cubeTurns = () {
  final frames = [for (var f = 0; f < 6; f++) kScanFaceFrames[f]!];
  final result = <_CubeTurn>[];
  // Image of the cube's x, y and z axes: any right-handed frame.
  for (final a in frames) {
    for (final b in frames) {
      if (_dot(a.normal, b.normal) != 0) continue;
      final x = a.normal, y = b.normal;
      final z = _cross(x, y);
      ScanVec map(ScanVec v) => (
        x: v.x * x.x + v.y * y.x + v.z * z.x,
        y: v.x * x.y + v.y * y.y + v.z * z.y,
        z: v.x * x.z + v.y * y.z + v.z * z.z,
      );
      final slot = <int>[], turns = <int>[];
      for (final f in frames) {
        final to = frames.indexWhere((g) => g.normal == map(f.normal));
        final up = map(f.up);
        final vertical = _dot(up, frames[to].up);
        slot.add(to);
        turns.add(
          vertical != 0 ? 1 - vertical : 2 - _dot(up, frames[to].right),
        );
      }
      result.add((slot: slot, turns: turns));
    }
  }
  return result;
}();

/// `[t][i]`: which cell of a face shows at cell `i` after `t` clockwise
/// quarter turns.
List<List<int>> _turnedCells(int n) => [
  for (var t = 0; t < 4; t++)
    [
      for (var i = 0; i < n * n; i++)
        () {
          var row = i ~/ n, col = i % n;
          for (var k = 0; k < t; k++) {
            (row, col) = (n - 1 - col, row);
          }
          return row * n + col;
        }(),
    ],
];

/// Two stickers of one edge piece. Off-center pieces ([ring] >= 0, the
/// distance from the cube's corner) are listed in a fixed handedness, which
/// no turn of the cube changes; middle ones start with the U/D sticker, or
/// the F/B one.
typedef _Edge = ({int a, int b, int ring});

/// Slots are filled in this order; a piece is checked once all its faces
/// are there.
const _fillOrder = [0, 2, 1, 4, 5, 3];

class _Geometry {
  _Geometry(this.n) : turned = _turnedCells(n) {
    final m = n - 1;
    final pieces = <ScanVec, List<int>>{};
    for (var face = 0; face < 6; face++) {
      final f = kScanFaceFrames[face]!;
      for (var i = 0; i < n * n; i++) {
        final r = 2 * (i % n) - m, u = m - 2 * (i ~/ n);
        final p = (
          x: f.normal.x * m + f.right.x * r + f.up.x * u,
          y: f.normal.y * m + f.right.y * r + f.up.y * u,
          z: f.normal.z * m + f.right.z * r + f.up.z * u,
        );
        (pieces[p] ??= []).add(face * n * n + i);
      }
    }
    ScanVec normal(int facelet) => kScanFaceFrames[facelet ~/ (n * n)]!.normal;
    int depth(List<int> piece) => piece
        .map((i) => _fillOrder.indexOf(i ~/ (n * n)))
        .reduce((a, b) => a > b ? a : b);
    for (final MapEntry(key: p, value: piece) in pieces.entries) {
      if (piece.length == 3) {
        // Clockwise, starting with the U/D sticker.
        piece.sort((a, b) => _dotY(normal(b)).compareTo(_dotY(normal(a))));
        final hand = _dot(
          _cross(normal(piece[0]), normal(piece[1])),
          normal(piece[2]),
        );
        corners[depth(piece)].add(
          hand < 0 ? piece : [piece[0], piece[2], piece[1]],
        );
      } else if (piece.length == 2) {
        final hand = _dot(_cross(normal(piece[0]), normal(piece[1])), p);
        // Faces in the order U D, F B, R L.
        int axis(int i) => const [0, 2, 1][(i ~/ (n * n)) % 3];
        final swap = hand == 0 ? axis(piece[0]) > axis(piece[1]) : hand < 0;
        final along = [
          p.x.abs(),
          p.y.abs(),
          p.z.abs(),
        ].reduce((a, b) => a < b ? a : b);
        edges[depth(piece)].add((
          a: piece[swap ? 1 : 0],
          b: piece[swap ? 0 : 1],
          ring: hand == 0 ? -1 : (m - along) ~/ 2 - 1,
        ));
      }
    }
    var id = 0;
    for (final corner in corners.expand((c) => c)) {
      final [a, b, c] = [for (final i in corner) i ~/ (n * n)];
      cornerId[36 * a + 6 * b + c] = 3 * id;
      cornerId[36 * c + 6 * a + b] = 3 * id + 1;
      cornerId[36 * b + 6 * c + a] = 3 * id + 2;
      id++;
    }
  }

  static int _dotY(ScanVec v) => v.y.abs();

  static final Map<int, _Geometry> _cache = {};
  static _Geometry of(int n) => _cache[n] ??= _Geometry(n);

  final int n;
  final List<List<int>> turned;

  /// Pieces completed at each step of [_fillOrder].
  final List<List<List<int>>> corners = [for (var d = 0; d < 6; d++) []];
  final List<List<_Edge>> edges = [for (var d = 0; d < 6; d++) []];

  /// `36a + 6b + c` for corner colors in clockwise order from the U/D
  /// sticker: 3 x piece number + twist, or -1 for a corner that does not
  /// exist.
  final Int32List cornerId = Int32List(216)..fillRange(0, 216, -1);
}

/// Pieces seen so far, as bit sets.
typedef _Seen = ({int corners, int wings, int middles, int twist});

const _Seen _none = (corners: 0, wings: 0, middles: 0, twist: 0);

class _Search {
  _Search(this.g, this.colors)
    : area = g.n * g.n,
      cube = Uint8List(colors.length) {
    // Turned copies of every picture, without repeats (a face of one color
    // looks the same all four ways).
    for (var f = 0; f < 6; f++) {
      final looks = <Uint8List>[];
      final turns = <int>[];
      for (var t = 0; t < 4; t++) {
        final look = Uint8List.fromList([
          for (final i in g.turned[t]) colors[f * area + i],
        ]);
        if (looks.any((l) => listEquals(l, look))) continue;
        looks.add(look);
        turns.add(t);
      }
      _looks.add(looks);
      _turns.add(turns);
    }
  }

  /// More than this many ways to fit means a very symmetric cube.
  static const _maxFound = 64;

  final _Geometry g;
  final Uint8List colors;
  final int area;

  /// The cube being put together.
  final Uint8List cube;

  final List<List<Uint8List>> _looks = [];
  final List<List<int>> _turns = [];
  final List<int> _source = List.filled(6, -1);
  final List<int> _turn = List.filled(6, 0);
  final List<FaceArrangement> _found = [];

  bool get _odd => g.n.isOdd;
  int _center(int slot) => cube[slot * area + area ~/ 2];

  bool fitsAsScanned() {
    cube.setAll(0, colors);
    var seen = _none;
    for (var depth = 0; depth < 6; depth++) {
      final next = _check(depth, seen);
      if (next == null) return false;
      seen = next;
    }
    return _solvable(seen);
  }

  /// The arrangement that changes the scan the least, or null.
  FaceArrangement? closest() {
    // The first picture stays put: the rest is the same cube, turned.
    _source[0] = 0;
    cube.setAll(0, _looks[0][0]);
    final seen = _check(0, _none);
    if (seen == null) return null;
    _fill(1, seen);
    if (_found.isEmpty) return null;

    FaceArrangement? best;
    var bestCost = 1 << 30;
    final cubes = <String>{};
    for (final found in _found) {
      String? name;
      for (final turn in _cubeTurns) {
        final source = List.filled(6, 0), turns = List.filled(6, 0);
        for (var s = 0; s < 6; s++) {
          source[turn.slot[s]] = found.source[s];
          turns[turn.slot[s]] = (found.turns[s] + turn.turns[s]) % 4;
        }
        final way = FaceArrangement(source, turns);
        final cost = _cost(way);
        if (cost < bestCost) {
          bestCost = cost;
          best = way;
        }
        if (_found.length > 1) {
          final look = String.fromCharCodes(way.apply(g.n, colors));
          if (name == null || look.compareTo(name) < 0) name = look;
        }
      }
      cubes.add(name ?? '');
    }
    return FaceArrangement(
      List.unmodifiable(best!.source),
      List.unmodifiable(best.turns),
      unique: cubes.length == 1,
    );
  }

  /// Faces scanned out of place plus faces scanned turned.
  int _cost(FaceArrangement way) {
    var cost = 0;
    for (var s = 0; s < 6; s++) {
      final f = way.source[s];
      if (f != s) cost += 4;
      if (way.turns[s] != 0) {
        final looks = _turns[f].length;
        // A face that looks the same turned was not scanned wrong.
        cost += way.turns[s] % looks != 0 ? 4 : 1;
      }
    }
    return cost;
  }

  void _fill(int depth, _Seen seen) {
    if (depth == 6) {
      if (_solvable(seen)) {
        _found.add(FaceArrangement([..._source], [..._turn]));
      }
      return;
    }
    final slot = _fillOrder[depth];
    final tried = <Uint8List>[];
    for (var f = 1; f < 6; f++) {
      if (_source.contains(f)) continue;
      for (var k = 0; k < _looks[f].length; k++) {
        final look = _looks[f][k];
        if (tried.any((t) => listEquals(t, look))) continue;
        tried.add(look);
        cube.setAll(slot * area, look);
        final next = _check(depth, seen);
        if (next == null) continue;
        _source[slot] = f;
        _turn[slot] = _turns[f][k];
        _fill(depth + 1, next);
        _source[slot] = -1;
        if (_found.length >= _maxFound) return;
      }
    }
  }

  /// Checks the pieces completed by filling the slot at [depth]: each must
  /// exist and be new. Null when one does not.
  _Seen? _check(int depth, _Seen seen) {
    var (:corners, :wings, :middles, :twist) = seen;
    if (_odd) {
      final slot = _fillOrder[depth];
      final opposite = (slot + 3) % 6;
      if (_fillOrder.indexOf(opposite) < depth &&
          _center(opposite) != (_center(slot) + 3) % 6) {
        return null;
      }
    }
    for (final c in g.corners[depth]) {
      if (_odd) {
        // The centers around a corner follow the color layout too.
        final centers =
            36 * _center(c[0] ~/ area) +
            6 * _center(c[1] ~/ area) +
            _center(c[2] ~/ area);
        if (g.cornerId[centers] < 0) return null;
      }
      final id = g.cornerId[36 * cube[c[0]] + 6 * cube[c[1]] + cube[c[2]]];
      if (id < 0) return null;
      final bit = 1 << (id ~/ 3);
      if (corners & bit != 0) return null;
      corners |= bit;
      twist += id % 3;
    }
    for (final e in g.edges[depth]) {
      final a = cube[e.a], b = cube[e.b];
      if (a % 3 == b % 3) return null;
      if (e.ring < 0) {
        final bit = 1 << (a < b ? 6 * a + b : 6 * b + a);
        if (middles & bit != 0) return null;
        middles |= bit;
      } else {
        // Both hands of a color pair exist, once per ring: 24 per ring.
        final pair = 4 * a + (b % 3 > a % 3 ? b % 3 - 1 : b % 3) + 2 * (b ~/ 3);
        final bit = 1 << (24 * e.ring + pair);
        if (wings & bit != 0) return null;
        wings |= bit;
      }
    }
    return (corners: corners, wings: wings, middles: middles, twist: twist);
  }

  /// The laws of a real cube, once every piece is there: no single twisted
  /// corner and, with middle edges, no single flipped edge or swap.
  bool _solvable(_Seen seen) {
    if (seen.twist % 3 != 0) return false;
    if (!_odd) return true;
    // Slot where each color's center is.
    final home = List.filled(6, 0);
    for (var s = 0; s < 6; s++) {
      home[_center(s)] = s;
    }
    final cornerAt = <int>[], cornerIs = <int>[];
    for (final c in g.corners.expand((c) => c)) {
      int id(int Function(int i) face) =>
          g.cornerId[36 * face(c[0]) + 6 * face(c[1]) + face(c[2])] ~/ 3;
      cornerAt.add(id((i) => i ~/ area));
      cornerIs.add(id((i) => home[cube[i]]));
    }
    final edgeAt = <int>[], edgeIs = <int>[];
    var flips = 0;
    for (final e in g.edges.expand((e) => e)) {
      if (e.ring >= 0) continue;
      int id(int a, int b) => a < b ? 6 * a + b : 6 * b + a;
      final a = home[cube[e.a]], b = home[cube[e.b]];
      edgeAt.add(id(e.a ~/ area, e.b ~/ area));
      edgeIs.add(id(a, b));
      // Right way: the U/D color first, or the F/B color without one.
      const axis = [0, 2, 1];
      if (axis[a % 3] > axis[b % 3]) flips++;
    }
    return flips.isEven &&
        _oddSwaps(cornerAt, cornerIs) == _oddSwaps(edgeAt, edgeIs);
  }

  /// Whether going from [at] to [now] takes an odd number of swaps.
  static bool _oddSwaps(List<int> at, List<int> now) {
    final to = [for (final id in now) at.indexOf(id)];
    var odd = false;
    for (var i = 0; i < to.length; i++) {
      for (var j = i + 1; j < to.length; j++) {
        if (to[i] > to[j]) odd = !odd;
      }
    }
    return odd;
  }
}
