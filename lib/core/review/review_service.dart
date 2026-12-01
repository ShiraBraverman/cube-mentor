import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_review/in_app_review.dart';

import '../diagnostics/error_reporter.dart';
import '../settings/clock.dart';
import '../settings/preferences.dart';

/// The store's native review dialog. [PlayReviewPrompter] asks Google Play;
/// [NoReviewPrompter] (desktop, tests) never shows anything.
abstract interface class ReviewPrompter {
  /// Whether the dialog can be requested on this device right now.
  Future<bool> isAvailable();

  /// Asks the store to show its review dialog. The store decides whether
  /// it really appears (it has its own quota) and never says.
  Future<void> requestReview();
}

class NoReviewPrompter implements ReviewPrompter {
  const NoReviewPrompter();

  @override
  Future<bool> isAvailable() async => false;

  @override
  Future<void> requestReview() async {}
}

/// Google Play In-App Review (`in_app_review`).
class PlayReviewPrompter implements ReviewPrompter {
  PlayReviewPrompter([InAppReview? review])
    : _review = review ?? InAppReview.instance;

  final InAppReview _review;

  @override
  Future<bool> isAvailable() => _review.isAvailable();

  @override
  Future<void> requestReview() => _review.requestReview();
}

/// The review dialog backend; `main()` swaps in [PlayReviewPrompter] on
/// Android.
final reviewPrompterProvider = Provider<ReviewPrompter>(
  (ref) => const NoReviewPrompter(),
);

/// The installed app version ("1.0.0+1"); attempts are capped per version.
/// Overridden in `main()` from the package info.
final appVersionProvider = Provider<String>((ref) => 'dev');

/// A successful solve that may lead to a review request.
enum ReviewMoment {
  /// A solver solution was played to the end on the 3D cube.
  solve,

  /// Today's Daily Challenge was solved.
  daily,
}

/// When the store's review dialog may be requested.
abstract final class ReviewPolicy {
  /// Never on the first solve: the second one at the earliest.
  static const int minSuccesses = 2;

  /// At most one request per this period.
  static const Duration cooldown = Duration(days: 30);

  /// At most this many requests per app version.
  static const int maxAttemptsPerVersion = 2;
}

/// Counts successful solves and asks Google Play for its native review
/// dialog directly ([ReviewPrompter.requestReview]), with no screening
/// question of our own before it (Play's policy): from the second solve,
/// at most once per [ReviewPolicy.cooldown] and
/// [ReviewPolicy.maxAttemptsPerVersion] times per version. Play applies
/// its own quota on top and decides whether the dialog really appears.
/// Only success hooks call [recordSuccess], so nothing is ever asked after
/// a scan or solve error. Feedback has its own button in Settings.
class ReviewController {
  ReviewController(this.ref);

  final Ref ref;

  static const _successesKey = 'review.successes';
  static const _lastAttemptKey = 'review.lastAttemptMs';
  static const _versionKey = 'review.version';
  static const _versionAttemptsKey = 'review.versionAttempts';

  /// One request at a time; a second success meanwhile is just counted.
  bool _asking = false;

  /// Counts a successful solve and, when due, requests the store's review
  /// dialog. Returns whether it was requested.
  Future<bool> recordSuccess(ReviewMoment moment) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final successes = (prefs.getInt(_successesKey) ?? 0) + 1;
    await prefs.setInt(_successesKey, successes);
    if (_asking || !_eligible(successes)) return false;

    _asking = true;
    try {
      final prompter = ref.read(reviewPrompterProvider);
      // No store on this device (desktop): nothing to ask.
      if (!await prompter.isAvailable()) return false;
      await _bookAttempt();
      await prompter.requestReview();
      return true;
    } catch (error, stack) {
      // Play Store missing, outdated or offline: just skip it.
      reportError(error, stack, context: 'in-app review ($moment)');
      return false;
    } finally {
      _asking = false;
    }
  }

  bool _eligible(int successes) {
    if (successes < ReviewPolicy.minSuccesses) return false;
    final prefs = ref.read(sharedPreferencesProvider);
    final last = prefs.getInt(_lastAttemptKey);
    if (last != null &&
        ref
                .read(clockProvider)()
                .difference(DateTime.fromMillisecondsSinceEpoch(last)) <
            ReviewPolicy.cooldown) {
      return false;
    }
    return _versionAttempts() < ReviewPolicy.maxAttemptsPerVersion;
  }

  int _versionAttempts() {
    final prefs = ref.read(sharedPreferencesProvider);
    if (prefs.getString(_versionKey) != ref.read(appVersionProvider)) {
      return 0;
    }
    return prefs.getInt(_versionAttemptsKey) ?? 0;
  }

  Future<void> _bookAttempt() async {
    final prefs = ref.read(sharedPreferencesProvider);
    // Counted before the version is stamped (a new version starts at 0).
    final attempts = _versionAttempts() + 1;
    await prefs.setString(_versionKey, ref.read(appVersionProvider));
    await prefs.setInt(_versionAttemptsKey, attempts);
    await prefs.setInt(
      _lastAttemptKey,
      ref.read(clockProvider)().millisecondsSinceEpoch,
    );
  }
}

final reviewProvider = Provider<ReviewController>(ReviewController.new);
