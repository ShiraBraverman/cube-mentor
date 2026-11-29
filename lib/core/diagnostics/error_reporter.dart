import 'dart:collection';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Crash and error guardrails without a crash-reporting SDK.
///
/// CubeMentor ships no Crashlytics (no extra data collection, see the
/// Data Safety notes in `android/README.md`): native crashes and ANRs reach
/// Google Play Console's Android Vitals (with the native symbols bundled in
/// the release AAB), and uncaught Dart errors are caught here, logged to
/// logcat and kept in a small in-memory ring so they never take the app
/// down silently.

/// One caught error.
@immutable
class ReportedError {
  const ReportedError(this.error, this.stack, this.context, this.time);

  final Object error;
  final StackTrace? stack;
  final String context;
  final DateTime time;

  @override
  String toString() => '[$context] $error';
}

/// How many recent errors are kept in memory.
const int kErrorLogSize = 20;

final Queue<ReportedError> _recent = Queue<ReportedError>();

/// The most recent caught errors, oldest first.
List<ReportedError> get recentErrors => List.unmodifiable(_recent);

@visibleForTesting
void clearRecentErrors() => _recent.clear();

/// Logs [error] (to logcat in release builds too) and keeps it in
/// [recentErrors]. Never throws.
void reportError(Object error, StackTrace? stack, {required String context}) {
  try {
    _recent.addLast(ReportedError(error, stack, context, DateTime.now()));
    while (_recent.length > kErrorLogSize) {
      _recent.removeFirst();
    }
    debugPrint('CubeMentor error [$context]: $error');
    if (stack != null) debugPrintStack(stackTrace: stack, maxFrames: 12);
  } catch (_) {
    // Reporting must never become the crash.
  }
}

/// Installs the global handlers: framework errors (build, layout, paint,
/// gestures), errors that escape to the platform dispatcher (async gaps,
/// platform channels, isolates' results) and, in release builds, a quiet
/// fallback instead of the red/grey error box.
void installErrorHandlers() {
  final previous = FlutterError.onError;
  FlutterError.onError = (details) {
    reportError(
      details.exception,
      details.stack,
      context: 'flutter: ${details.context?.toDescription() ?? 'framework'}',
    );
    // Keeps the debug console output (and test failures) as before.
    if (previous != null) {
      previous(details);
    } else {
      FlutterError.presentError(details);
    }
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    reportError(error, stack, context: 'platform dispatcher');
    // Handled: the engine must not treat it as fatal.
    return true;
  };

  if (kReleaseMode) {
    ErrorWidget.builder = (_) => const _QuietErrorBox();
  }
}

/// What a widget that failed to build shows in release builds: an empty,
/// transparent box with a small neutral icon (no text to localize).
class _QuietErrorBox extends StatelessWidget {
  const _QuietErrorBox();

  @override
  Widget build(BuildContext context) => const Directionality(
    // The failed subtree may sit above the app's Directionality.
    textDirection: TextDirection.ltr,
    child: Center(
      child: Icon(
        Icons.error_outline_rounded,
        size: 20,
        color: Color(0x66FFFFFF),
      ),
    ),
  );
}
