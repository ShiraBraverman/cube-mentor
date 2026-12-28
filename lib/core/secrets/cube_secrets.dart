import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/build_flags.dart';
import '../settings/preferences.dart';
import 'secret_texts.dart';

/// Whether the album starts complete (the `UNLOCK_ALL_SECRETS` build flag,
/// off by default); tests override it.
final unlockAllSecretsProvider = Provider<bool>(
  (ref) => BuildFlags.unlockAllSecrets,
);

/// Progress through the Cube Secrets album.
@immutable
class CubeSecretsState {
  const CubeSecretsState({required this.unlocked, this.pendingReveal});

  /// How many secrets are revealed: #1 through #[unlocked].
  final int unlocked;

  /// A secret that was just revealed by an ad and still waits for its
  /// "Secret Unlocked!" sheet; null when there is nothing to show.
  final int? pendingReveal;

  /// Every secret is revealed: no mystery card, no more unlocks.
  bool get allFound => unlocked >= kCubeSecretCount;

  /// The number of the next hidden secret.
  int get next => unlocked + 1;

  CubeSecretsState withReveal(int? pending) =>
      CubeSecretsState(unlocked: unlocked, pendingReveal: pending);

  @override
  bool operator ==(Object other) =>
      other is CubeSecretsState &&
      other.unlocked == unlocked &&
      other.pendingReveal == pendingReveal;

  @override
  int get hashCode => Object.hash(unlocked, pendingReveal);
}

/// The Cube Secrets album: every interstitial or rewarded ad that finished
/// playing reveals the next ranked fun fact (#1 on the first ad, #2 on the
/// second, and so on). The count (`unlockedFactsCount`) survives restarts;
/// the pending reveal is for this session only.
class CubeSecrets extends Notifier<CubeSecretsState> {
  static const key = 'unlockedFactsCount';

  @override
  CubeSecretsState build() {
    if (ref.watch(unlockAllSecretsProvider)) {
      return const CubeSecretsState(unlocked: kCubeSecretCount);
    }
    final stored = ref.watch(sharedPreferencesProvider).getInt(key) ?? 0;
    return CubeSecretsState(unlocked: stored.clamp(0, kCubeSecretCount));
  }

  /// Records one finished ad: reveals the next secret and queues its sheet.
  /// Returns the revealed number, or null once every secret is revealed.
  Future<int?> recordAdFinished() async {
    if (state.allFound) return null;
    final number = state.unlocked + 1;
    state = CubeSecretsState(unlocked: number, pendingReveal: number);
    await ref.read(sharedPreferencesProvider).setInt(key, number);
    return number;
  }

  /// Marks the pending sheet for [number] as shown.
  void clearReveal(int number) {
    if (state.pendingReveal == number) state = state.withReveal(null);
  }
}

final cubeSecretsProvider = NotifierProvider<CubeSecrets, CubeSecretsState>(
  CubeSecrets.new,
);
