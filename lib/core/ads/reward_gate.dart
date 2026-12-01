import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../diagnostics/error_reporter.dart';
import '../secrets/cube_secrets.dart';
import '../settings/clock.dart';
import '../settings/preferences.dart';
import 'ad_config.dart';
import 'ad_service.dart';

/// Features gated behind a rewarded video ad.
enum RewardFeature {
  /// The 4x4 to 6x6 solvers: the first solve is free, then one ad unlocks
  /// them for [AdConfig.itemUnlockDuration].
  bigCubeSolver,

  /// Hints for the daily challenge (unlocked for the rest of the day).
  dailyHint,
}

/// How an unlock request ended.
enum UnlockResult {
  /// It was already unlocked; no ad was shown.
  alreadyUnlocked,

  /// The user watched a rewarded ad.
  rewarded,

  /// No ad could be shown (offline, no fill): unlocked for free for this
  /// session so nobody is ever stuck behind a missing ad.
  freePass,

  /// The user closed the ad before earning the reward.
  declined;

  /// Whether the feature may be used now.
  bool get granted => this != declined;
}

/// Decides whether a gated feature may be used and runs the unlock flow.
abstract interface class RewardGate {
  /// Whether [feature] (optionally a specific item such as a lesson id) is
  /// unlocked right now.
  bool isUnlocked(RewardFeature feature, {String? item});

  /// Asks to unlock [feature], showing a rewarded ad when needed.
  Future<UnlockResult> unlock(RewardFeature feature, {String? item});
}

/// Unlock bookkeeping; widgets watch it to refresh lock badges.
@immutable
class RewardUnlocks {
  const RewardUnlocks({
    this.bigCubeUntil,
    this.bigCubeFreeUsed = false,
    this.hintDay,
    this.sessionPasses = const {},
  });

  /// When the 4x4-6x6 solver unlock expires.
  final DateTime? bigCubeUntil;

  /// The one free 4x4-6x6 solve has been used.
  final bool bigCubeFreeUsed;

  /// The day (yyyy-mm-dd) daily hints are unlocked for.
  final String? hintDay;

  /// Free passes granted when no ad was available, for this session only.
  final Set<String> sessionPasses;

  RewardUnlocks copyWith({
    DateTime? bigCubeUntil,
    bool? bigCubeFreeUsed,
    String? hintDay,
    Set<String>? sessionPasses,
  }) => RewardUnlocks(
    bigCubeUntil: bigCubeUntil ?? this.bigCubeUntil,
    bigCubeFreeUsed: bigCubeFreeUsed ?? this.bigCubeFreeUsed,
    hintDay: hintDay ?? this.hintDay,
    sessionPasses: sessionPasses ?? this.sessionPasses,
  );
}

/// [RewardGate] backed by AdMob rewarded video ads (through
/// [adServiceProvider]). Unlocks persist in shared preferences with their
/// expiry; where the platform has no ads (desktop) everything is open.
class AdMobRewardGate extends Notifier<RewardUnlocks> implements RewardGate {
  static const _bigCubeKey = 'reward.bigCubeUntil';
  static const _bigCubeFreeKey = 'reward.bigCubeFreeUsed';
  static const _hintDayKey = 'reward.hintDay';

  @override
  RewardUnlocks build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final until = prefs.getInt(_bigCubeKey);
    return RewardUnlocks(
      bigCubeUntil: until == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(until),
      bigCubeFreeUsed: prefs.getBool(_bigCubeFreeKey) ?? false,
      hintDay: prefs.getString(_hintDayKey),
    );
  }

  DateTime get _now => ref.read(clockProvider)();

  static String _day(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  static String _key(RewardFeature feature, String? item) =>
      '${feature.name}:${item ?? ''}';

  /// When the timed unlock of [feature] / [item] expires; null for
  /// features that are not timed or were never unlocked.
  DateTime? _until(RewardFeature feature, String? item) => switch (feature) {
    RewardFeature.bigCubeSolver => state.bigCubeUntil,
    RewardFeature.dailyHint => null,
  };

  @override
  bool isUnlocked(RewardFeature feature, {String? item}) {
    if (ref.read(adsTestingBypassProvider)) return true;
    if (!ref.read(adServiceProvider).supported) return true;
    if (state.sessionPasses.contains(_key(feature, item))) return true;
    if (feature == RewardFeature.dailyHint) {
      return state.hintDay == _day(_now);
    }
    final until = _until(feature, item);
    return until != null && _now.isBefore(until);
  }

  /// Time left on the timed unlock of [feature] / [item]; null when none is
  /// running (never watched, expired, a free pass, or no ads here).
  Duration? timeLeft(RewardFeature feature, {String? item}) {
    if (ref.read(adsTestingBypassProvider)) return null;
    if (!ref.read(adServiceProvider).supported) return null;
    final until = _until(feature, item);
    if (until == null) return null;
    final left = until.difference(_now);
    return left > Duration.zero ? left : null;
  }

  /// Uses the one free 4x4-6x6 solve. Returns false when it was already
  /// used (the solve then needs the rewarded unlock).
  Future<bool> takeFreeBigCubeSolve() async {
    if (state.bigCubeFreeUsed) return false;
    state = state.copyWith(bigCubeFreeUsed: true);
    await ref.read(sharedPreferencesProvider).setBool(_bigCubeFreeKey, true);
    return true;
  }

  @override
  Future<UnlockResult> unlock(RewardFeature feature, {String? item}) async {
    if (isUnlocked(feature, item: item)) return UnlockResult.alreadyUnlocked;
    RewardOutcome outcome;
    try {
      outcome = await ref.read(adServiceProvider).showRewarded();
    } catch (error, stack) {
      // An ad SDK failure counts as "no ad": the user gets the free pass
      // (and its snack bar) instead of a stuck or silent button.
      reportError(error, stack, context: 'rewarded ad');
      outcome = RewardOutcome.unavailable;
    }
    if (!ref.mounted) return UnlockResult.declined;
    switch (outcome) {
      case RewardOutcome.earned:
        await _grant(feature, item);
        // Every finished ad also reveals the next cube secret.
        if (ref.mounted) {
          await ref.read(cubeSecretsProvider.notifier).recordAdFinished();
        }
        return UnlockResult.rewarded;
      case RewardOutcome.dismissed:
        return UnlockResult.declined;
      case RewardOutcome.unavailable:
      case RewardOutcome.unsupported:
        state = state.copyWith(
          sessionPasses: {...state.sessionPasses, _key(feature, item)},
        );
        return outcome == RewardOutcome.unsupported
            ? UnlockResult.alreadyUnlocked
            : UnlockResult.freePass;
    }
  }

  Future<void> _grant(RewardFeature feature, String? item) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final until = _now.add(AdConfig.itemUnlockDuration);
    switch (feature) {
      case RewardFeature.bigCubeSolver:
        state = state.copyWith(bigCubeUntil: until);
        await prefs.setInt(_bigCubeKey, until.millisecondsSinceEpoch);
      case RewardFeature.dailyHint:
        final day = _day(_now);
        state = state.copyWith(hintDay: day);
        await prefs.setString(_hintDayKey, day);
    }
  }
}

/// The reward gate. Read `rewardGateProvider.notifier` to check or unlock;
/// watch `rewardGateProvider` to rebuild when something gets unlocked.
final rewardGateProvider = NotifierProvider<AdMobRewardGate, RewardUnlocks>(
  AdMobRewardGate.new,
);
