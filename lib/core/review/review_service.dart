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

/// A genuine moment of success that may lead to a review request.
enum ReviewMoment {
  /// A solver solution was played to the end on the 3D cube.
  solve,

  /// An Academy lesson was finished.
  lesson,

  /// Today's Daily Challenge was solved.
  daily,

  /// A Pattern Library pattern was played to the end.
  pattern,
}

/// What to ask after a success.
enum ReviewAsk {
  /// Nothing this time.
  none,

  /// The first "How do you like CubeMentor?" star rating.
  rate,

  /// A polite follow-up after an earlier low rating: has it improved?
  followUp,
}

/// When the rating prompt may show.
abstract final class ReviewPolicy {
  /// Never on the first or second launch.
  static const int minLaunches = 3;

  /// Never on the first success: the second one at the earliest.
  static const int minSuccesses = 2;

  /// At most one prompt per this period.
  static const Duration cooldown = Duration(days: 30);

  /// At most this many first prompts per app version.
  static const int maxAttemptsPerVersion = 2;

  /// Ratings from this many stars up are happy ones: they go on to the
  /// store's review dialog and are never asked again.
  static const int happyStars = 4;

  /// After a low rating, the follow-up waits this long...
  static const Duration followUpAfter = Duration(days: 14);

  /// ...and for this many new successes since that rating.
  static const int followUpSuccesses = 3;
}

/// Counts launches and successes, keeps the user's own star rating, and
/// decides when to ask (rate limited by [ReviewPolicy]). Only success hooks
/// call [recordSuccess], so nothing is ever asked after a scan or solve
/// error.
///
/// Rating history: a happy rating (4-5 stars) ends the prompts for good
/// and opens the store's review dialog; a low one (1-3 stars) may get one
/// polite follow-up after later successful solves, so the user can raise
/// it once things improved.
class ReviewController {
  ReviewController(this.ref);

  final Ref ref;

  static const _launchesKey = 'review.launches';
  static const _successesKey = 'review.successes';
  static const _lastAttemptKey = 'review.lastAttemptMs';
  static const _versionKey = 'review.version';
  static const _versionAttemptsKey = 'review.versionAttempts';
  static const _ratingKey = 'review.rating';
  static const _ratedAtKey = 'review.ratedAtMs';
  static const _sinceRatingKey = 'review.successesSinceRating';

  /// One prompt at a time; a second success meanwhile is just counted.
  bool _asking = false;

  /// Counts one app launch (called once from `main()`).
  Future<void> recordLaunch() async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setInt(_launchesKey, (prefs.getInt(_launchesKey) ?? 0) + 1);
  }

  /// The user's last star rating (1-5), or null when never rated.
  int? get rating => ref.read(sharedPreferencesProvider).getInt(_ratingKey);

  /// Counts a success and says whether to show the rating prompt now.
  /// A prompt counts as an attempt right away (cooldown, per-version cap).
  Future<ReviewAsk> recordSuccess(ReviewMoment moment) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final successes = (prefs.getInt(_successesKey) ?? 0) + 1;
    await prefs.setInt(_successesKey, successes);
    final rated = rating;
    if (rated != null) {
      await prefs.setInt(
        _sinceRatingKey,
        (prefs.getInt(_sinceRatingKey) ?? 0) + 1,
      );
    }
    if (_asking) return ReviewAsk.none;
    final ask = _eligible(successes, rated);
    if (ask == ReviewAsk.none) return ReviewAsk.none;

    _asking = true;
    try {
      // No store on this device (desktop): nowhere to send a rating.
      if (!await ref.read(reviewPrompterProvider).isAvailable()) {
        return ReviewAsk.none;
      }
      await _bookAttempt(firstAsk: ask == ReviewAsk.rate);
      return ask;
    } catch (error, stack) {
      reportError(error, stack, context: 'in-app review ($moment)');
      return ReviewAsk.none;
    } finally {
      _asking = false;
    }
  }

  /// Saves the user's [stars] (1-5). A happy rating opens the store's
  /// review dialog; returns whether it was requested.
  Future<bool> submitRating(int stars) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final value = stars.clamp(1, 5);
    await prefs.setInt(_ratingKey, value);
    await prefs.setInt(
      _ratedAtKey,
      ref.read(clockProvider)().millisecondsSinceEpoch,
    );
    await prefs.setInt(_sinceRatingKey, 0);
    if (value < ReviewPolicy.happyStars) return false;
    try {
      await ref.read(reviewPrompterProvider).requestReview();
      return true;
    } catch (error, stack) {
      // Play Store missing, outdated or offline: the rating is kept anyway.
      reportError(error, stack, context: 'in-app review (store)');
      return false;
    }
  }

  ReviewAsk _eligible(int successes, int? rated) {
    final prefs = ref.read(sharedPreferencesProvider);
    // A happy rating is never asked again.
    if (rated != null && rated >= ReviewPolicy.happyStars) {
      return ReviewAsk.none;
    }
    if ((prefs.getInt(_launchesKey) ?? 0) < ReviewPolicy.minLaunches) {
      return ReviewAsk.none;
    }
    final now = ref.read(clockProvider)();
    final last = prefs.getInt(_lastAttemptKey);
    if (last != null &&
        now.difference(DateTime.fromMillisecondsSinceEpoch(last)) <
            ReviewPolicy.cooldown) {
      return ReviewAsk.none;
    }
    if (rated != null) {
      final ratedAt = prefs.getInt(_ratedAtKey);
      final waited =
          ratedAt == null ||
          now.difference(DateTime.fromMillisecondsSinceEpoch(ratedAt)) >=
              ReviewPolicy.followUpAfter;
      final solvedSince =
          (prefs.getInt(_sinceRatingKey) ?? 0) >=
          ReviewPolicy.followUpSuccesses;
      return waited && solvedSince ? ReviewAsk.followUp : ReviewAsk.none;
    }
    if (successes < ReviewPolicy.minSuccesses) return ReviewAsk.none;
    return _versionAttempts() < ReviewPolicy.maxAttemptsPerVersion
        ? ReviewAsk.rate
        : ReviewAsk.none;
  }

  int _versionAttempts() {
    final prefs = ref.read(sharedPreferencesProvider);
    if (prefs.getString(_versionKey) != ref.read(appVersionProvider)) {
      return 0;
    }
    return prefs.getInt(_versionAttemptsKey) ?? 0;
  }

  Future<void> _bookAttempt({required bool firstAsk}) async {
    final prefs = ref.read(sharedPreferencesProvider);
    if (firstAsk) {
      final attempts = _versionAttempts() + 1;
      await prefs.setString(_versionKey, ref.read(appVersionProvider));
      await prefs.setInt(_versionAttemptsKey, attempts);
    }
    await prefs.setInt(
      _lastAttemptKey,
      ref.read(clockProvider)().millisecondsSinceEpoch,
    );
  }
}

final reviewProvider = Provider<ReviewController>(ReviewController.new);
