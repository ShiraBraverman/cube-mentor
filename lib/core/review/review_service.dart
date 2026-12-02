import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_review/in_app_review.dart';

import '../diagnostics/error_reporter.dart';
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

/// The installed app version ("1.0.0+1"), for diagnostics. Overridden in
/// `main()` from the package info.
final appVersionProvider = Provider<String>((ref) => 'dev');

/// A success that may lead to a review request.
enum ReviewMoment {
  /// A solver solution was played to the end on the 3D cube.
  solve,

  /// A Pattern Library walkthrough was stepped through to the end.
  pattern,

  /// Today's Daily Challenge was solved.
  daily,
}

/// Asks Google Play for its native review dialog
/// ([ReviewPrompter.requestReview]) directly after a success (a finished
/// solve or pattern walkthrough), with no screening question of our own
/// before it (Play's policy), and only once: the first request sets a
/// permanent flag ([promptedKey]) so the user is never asked again, whether
/// or not they rated (Play never says). Play applies its own quota on top
/// and decides whether the dialog really appears. Only success hooks call
/// [recordSuccess], so nothing is ever asked after a scan or solve error.
/// Feedback has its own button in Settings.
class ReviewController {
  ReviewController(this.ref);

  final Ref ref;

  static const _successesKey = 'review.successes';

  /// Set once the review dialog was requested: never ask again.
  static const promptedKey = 'review.prompted';

  /// One request at a time; a second success meanwhile is just counted.
  bool _asking = false;

  /// Whether the user was already asked (and so is never asked again).
  bool get alreadyPrompted =>
      ref.read(sharedPreferencesProvider).getBool(promptedKey) ?? false;

  /// Counts a success and, unless the user was already asked, requests the
  /// store's review dialog. Returns whether it was requested.
  Future<bool> recordSuccess(ReviewMoment moment) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final successes = (prefs.getInt(_successesKey) ?? 0) + 1;
    await prefs.setInt(_successesKey, successes);
    if (_asking || alreadyPrompted) return false;

    _asking = true;
    try {
      final prompter = ref.read(reviewPrompterProvider);
      // No store on this device (desktop): nothing to ask, try next time.
      if (!await prompter.isAvailable()) return false;
      // Flagged before the request: a failing store is not retried either.
      await prefs.setBool(promptedKey, true);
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
}

final reviewProvider = Provider<ReviewController>(ReviewController.new);
