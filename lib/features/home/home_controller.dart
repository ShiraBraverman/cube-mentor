import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/preferences.dart';

/// Cube sizes supported by the app.
const List<int> kCubeSizes = [2, 3, 4, 5, 6];

/// The cube size currently selected on the home screen. Persisted, so a
/// cold start reopens on the last chosen size (3x3 the first time).
class SelectedCubeSize extends Notifier<int> {
  static const key = 'home_cube_size';
  static const _fallback = 3;

  @override
  int build() {
    final stored = ref.read(sharedPreferencesProvider).getInt(key);
    return kCubeSizes.contains(stored) ? stored! : _fallback;
  }

  void select(int size) {
    assert(kCubeSizes.contains(size));
    if (size == state) return;
    state = size;
    ref.read(sharedPreferencesProvider).setInt(key, size);
  }
}

final selectedCubeSizeProvider = NotifierProvider<SelectedCubeSize, int>(
  SelectedCubeSize.new,
);
