import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../diagnostics/error_reporter.dart';

/// Provides the [SharedPreferences] instance. Overridden in `main()` (and in
/// tests) after the async initialization completes.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider not overridden'),
);

/// How long one attempt to read the stored preferences may take at startup.
const Duration kPreferencesTimeout = Duration(seconds: 3);

/// The stored preferences, for `main()`. Never throws or hangs, because the
/// app cannot draw its first frame before this completes: a failed read is
/// retried once, then the app runs on empty in-memory preferences (settings
/// and progress of that session are not saved; the stored ones are kept).
Future<SharedPreferences> loadPreferences() async {
  for (var attempt = 1; attempt <= 2; attempt++) {
    try {
      return await SharedPreferences.getInstance().timeout(kPreferencesTimeout);
    } catch (error, stack) {
      reportError(error, stack, context: 'shared preferences #$attempt');
    }
  }
  // The package's only public way to swap in its in-memory store.
  // ignore: invalid_use_of_visible_for_testing_member
  SharedPreferences.setMockInitialValues({});
  return SharedPreferences.getInstance();
}
