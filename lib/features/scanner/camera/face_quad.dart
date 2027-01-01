import 'dart:math' as math;

import 'package:flutter/animation.dart';
import 'package:flutter/foundation.dart';

/// Where a cube face is in the picture, in normalized (0..1) coordinates of
/// the upright preview: a parallelogram, which is all a slightly tilted or
/// turned face needs.
@immutable
class FaceQuad {
  const FaceQuad(this.origin, this.across, this.down);

  FaceQuad.rect(Rect rect)
    : origin = rect.topLeft,
      across = Offset(rect.width, 0),
      down = Offset(0, rect.height);

  /// Top left corner, and the top and left sides from there.
  final Offset origin;
  final Offset across;
  final Offset down;

  /// The point [u] across and [v] down the face (0..1 on the face).
  Offset at(double u, double v) => origin + across * u + down * v;

  Offset get center => at(0.5, 0.5);

  /// Clockwise from the top left.
  List<Offset> get corners => [at(0, 0), at(1, 0), at(1, 1), at(0, 1)];

  /// Largest distance any corner moved from [other].
  double distanceTo(FaceQuad other) {
    final a = corners, b = other.corners;
    var far = 0.0;
    for (var i = 0; i < 4; i++) {
      far = math.max(far, (a[i] - b[i]).distance);
    }
    return far;
  }

  static FaceQuad lerp(FaceQuad a, FaceQuad b, double t) => FaceQuad(
    Offset.lerp(a.origin, b.origin, t)!,
    Offset.lerp(a.across, b.across, t)!,
    Offset.lerp(a.down, b.down, t)!,
  );

  @override
  bool operator ==(Object other) =>
      other is FaceQuad &&
      other.origin == origin &&
      other.across == across &&
      other.down == down;

  @override
  int get hashCode => Object.hash(origin, across, down);
}

/// Moves an outline smoothly to [end], starting right on it.
class FaceQuadTween extends Tween<FaceQuad> {
  FaceQuadTween(FaceQuad end) : super(end: end);

  @override
  FaceQuad lerp(double t) => FaceQuad.lerp(begin ?? end!, end!, t);
}
