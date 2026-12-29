import 'package:flutter/widgets.dart';

/// How much height a screen has. The cube (or the camera picture) comes
/// first: where there is less room, toolbars, paddings, text boxes and
/// buttons give way instead, so a docked banner never costs the cube its
/// size.
enum ScreenRoom {
  /// Tall phones and tablets: the normal sizes.
  roomy(64),

  /// Most phones (about 780 dp): slightly tighter around the cube.
  snug(56),

  /// Small phones (640 dp): everything secondary at its smallest.
  tight(48);

  const ScreenRoom(this.toolbar);

  /// App bar height.
  final double toolbar;

  /// Anything but [roomy].
  bool get isSnug => this != roomy;

  static ScreenRoom of(BuildContext context) =>
      switch (MediaQuery.sizeOf(context).height) {
        < 700 => tight,
        < 820 => snug,
        _ => roomy,
      };
}
