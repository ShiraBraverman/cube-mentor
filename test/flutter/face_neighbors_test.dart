import 'dart:math';

import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/cube/facelets.dart';
import 'package:cube_mentor/features/scanner/model/face_neighbors.dart';
import 'package:cube_mentor/features/scanner/model/scan_session.dart';
import 'package:flutter_test/flutter_test.dart';

/// Opposite colors in the Western layout the model always uses.
const Map<StickerColor, StickerColor> _opposite = {
  StickerColor.white: StickerColor.yellow,
  StickerColor.yellow: StickerColor.white,
  StickerColor.green: StickerColor.blue,
  StickerColor.blue: StickerColor.green,
  StickerColor.red: StickerColor.orange,
  StickerColor.orange: StickerColor.red,
};

/// Two stickers of the same piece: different and never opposite colors.
bool _samePiece(StickerColor a, StickerColor b) => a != b && _opposite[a] != b;

void main() {
  // Orientation audit: the strips around the enlarged face must show the
  // stickers that really touch it on the cube. Every sticker along a face
  // side and the strip sticker beside it belong to one piece, so on any
  // scrambled cube they never share a color nor show opposite colors; a
  // swapped or mirrored strip breaks that on almost every scramble.
  for (final n in [2, 3, 4, 5, 6]) {
    test('${n}x$n neighbor strips touch the face in the cube model', () {
      final rng = Random(n * 7919);
      for (var trial = 0; trial < 40; trial++) {
        final cube = CubeState.solved(n)
            .applyAll(CubeState.randomScramble(n, random: rng));
        final stickers = [
          for (final c in cube.toFacelets().split('')) stickerColorOf(c)!,
        ];
        for (var face = 0; face < 6; face++) {
          for (final side in FaceSide.values) {
            final edge = neighborEdge(face, side, n);
            final own = faceEdge(face, side, n);
            expect(edge.face, isNot(face));
            expect(edge.stickers, hasLength(n));
            for (var i = 0; i < n; i++) {
              expect(
                _samePiece(stickers[own[i]], stickers[edge.stickers[i]]),
                isTrue,
                reason: 'n=$n face=$face side=$side i=$i trial=$trial',
              );
            }
          }
        }
      }
    });
  }

  test('a face and its four neighbours cover five different faces', () {
    for (var face = 0; face < 6; face++) {
      final faces = {
        face,
        for (final side in FaceSide.values) neighborEdge(face, side, 3).face,
      };
      expect(faces, hasLength(5));
    }
    // The front face sits in the middle of the net: U above, D below.
    expect(neighborEdge(kFaceF, FaceSide.top, 3).face, kFaceU);
    expect(neighborEdge(kFaceF, FaceSide.bottom, 3).face, kFaceD);
    expect(neighborEdge(kFaceF, FaceSide.left, 3).face, kFaceL);
    expect(neighborEdge(kFaceF, FaceSide.right, 3).face, kFaceR);
  });
}
