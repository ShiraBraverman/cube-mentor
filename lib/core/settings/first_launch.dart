import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'clock.dart';
import 'preferences.dart';

/// How long a fresh install stays completely ad-free (no interstitials, no
/// entry ads in the Academy or the Pattern Library).
const Duration kAdFreeFirstDay = Duration(hours: 24);

/// When the app was first launched on this device (`firstLaunchTimestamp`).
///
/// Recorded the first time it is read (at startup from `main()`), then kept
/// for good in shared preferences.
class FirstLaunch extends Notifier<DateTime> {
  static const key = 'firstLaunchTimestamp';

  @override
  DateTime build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final stored = prefs.getInt(key);
    if (stored != null) return DateTime.fromMillisecondsSinceEpoch(stored);
    final now = ref.read(clockProvider)();
    // Fire and forget: the value is already in memory.
    prefs.setInt(key, now.millisecondsSinceEpoch);
    return now;
  }

  /// Whether the app is still inside its ad-free first [kAdFreeFirstDay].
  bool get inGracePeriod =>
      ref.read(clockProvider)().isBefore(state.add(kAdFreeFirstDay));
}

final firstLaunchProvider = NotifierProvider<FirstLaunch, DateTime>(
  FirstLaunch.new,
);
