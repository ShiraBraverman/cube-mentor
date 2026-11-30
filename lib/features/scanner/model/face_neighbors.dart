import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/cube/cube_state.dart';
import 'scan_session.dart';

/// A side of a face as it is drawn on the cube net (and in the enlarged
/// face editor): the face seen from outside, in the facelet layout (sides
/// with U up, U with B up, D with F up).
enum FaceSide { top, bottom, left, right }

/// The line of stickers of a neighbouring face that touches one side of a
/// face, in drawing order: left to right along the top and bottom sides,
/// top to bottom along the left and right sides.
typedef NeighborEdge = ({int face, List<int> stickers});

/// The neighbour of [face] across its [side] on an [n]x[n] cube, with the
/// facelet indices (`face * n^2 + row * n + col`) of its touching line,
/// ordered so that entry `i` touches the face's sticker `i` along that
/// side. Derived from the standard cube net shared by the scanner, the
/// review net, the native solvers and the 3D cube (checked against the
/// cube model by the face-neighbour test).
NeighborEdge neighborEdge(int face, FaceSide side, int n) {
  final m = n - 1;
  NeighborEdge line(int other, (int, int) Function(int i) cell) => (
    face: other,
    stickers: [
      for (var i = 0; i < n; i++) other * n * n + cell(i).$1 * n + cell(i).$2,
    ],
  );
  return switch ((face, side)) {
    (kFaceU, FaceSide.top) => line(kFaceB, (i) => (0, m - i)),
    (kFaceU, FaceSide.bottom) => line(kFaceF, (i) => (0, i)),
    (kFaceU, FaceSide.left) => line(kFaceL, (i) => (0, i)),
    (kFaceU, FaceSide.right) => line(kFaceR, (i) => (0, m - i)),
    (kFaceR, FaceSide.top) => line(kFaceU, (i) => (m - i, m)),
    (kFaceR, FaceSide.bottom) => line(kFaceD, (i) => (i, m)),
    (kFaceR, FaceSide.left) => line(kFaceF, (i) => (i, m)),
    (kFaceR, FaceSide.right) => line(kFaceB, (i) => (i, 0)),
    (kFaceF, FaceSide.top) => line(kFaceU, (i) => (m, i)),
    (kFaceF, FaceSide.bottom) => line(kFaceD, (i) => (0, i)),
    (kFaceF, FaceSide.left) => line(kFaceL, (i) => (i, m)),
    (kFaceF, FaceSide.right) => line(kFaceR, (i) => (i, 0)),
    (kFaceD, FaceSide.top) => line(kFaceF, (i) => (m, i)),
    (kFaceD, FaceSide.bottom) => line(kFaceB, (i) => (m, m - i)),
    (kFaceD, FaceSide.left) => line(kFaceL, (i) => (m, m - i)),
    (kFaceD, FaceSide.right) => line(kFaceR, (i) => (m, i)),
    (kFaceL, FaceSide.top) => line(kFaceU, (i) => (i, 0)),
    (kFaceL, FaceSide.bottom) => line(kFaceD, (i) => (m - i, 0)),
    (kFaceL, FaceSide.left) => line(kFaceB, (i) => (i, m)),
    (kFaceL, FaceSide.right) => line(kFaceF, (i) => (i, 0)),
    (kFaceB, FaceSide.top) => line(kFaceU, (i) => (0, m - i)),
    (kFaceB, FaceSide.bottom) => line(kFaceD, (i) => (m, m - i)),
    (kFaceB, FaceSide.left) => line(kFaceR, (i) => (i, m)),
    (kFaceB, FaceSide.right) => line(kFaceL, (i) => (i, 0)),
    _ => throw ArgumentError.value(face, 'face'),
  };
}

/// Facelet indices of [face]'s own stickers along its [side], in the same
/// order as [neighborEdge].
List<int> faceEdge(int face, FaceSide side, int n) {
  final m = n - 1;
  final base = face * n * n;
  return [
    for (var i = 0; i < n; i++)
      base +
          switch (side) {
            FaceSide.top => i,
            FaceSide.bottom => m * n + i,
            FaceSide.left => i * n,
            FaceSide.right => i * n + m,
          },
  ];
}

/// The color picked on the review's always-visible palette: a tap on a
/// sticker paints it with this color; null means a tap cycles to the next
/// color instead.
class ScanBrush extends Notifier<StickerColor?> {
  @override
  StickerColor? build() => null;

  /// Picks [color], or drops it when it was already picked.
  void toggle(StickerColor color) => state = state == color ? null : color;
}

final scanBrushProvider = NotifierProvider<ScanBrush, StickerColor?>(
  ScanBrush.new,
);
