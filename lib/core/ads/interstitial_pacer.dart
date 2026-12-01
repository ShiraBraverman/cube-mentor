import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../secrets/cube_secrets.dart';
import '../settings/preferences.dart';
import 'ad_config.dart';
import 'ad_service.dart';

/// Where the solve interstitials stand.
@immutable
class PacerState {
  const PacerState({this.solves = 0, this.adPending = false});

  /// Finished 2x2 / 3x3 solver solutions counted so far (every solve
  /// counts, re-scans and re-solves included).
  final int solves;

  /// A finished solve earned an interstitial that has not played yet: it
  /// plays when the user leaves that solve.
  final bool adPending;

  @override
  bool operator ==(Object other) =>
      other is PacerState &&
      other.solves == solves &&
      other.adPending == adPending;

  @override
  int get hashCode => Object.hash(solves, adPending);
}

/// The interstitial pacing of finished solves.
///
/// Scanning and solving are never gated: a finished solve is only counted
/// ([recordSolve]), and when the user leaves it (Exit, back, Solve again)
/// [maybeShow] plays the interstitial it earned.
/// * 2x2 / 3x3: every finished solve counts, from the first launch: 2
///   grace solves, then 2 free / 1 ad ([AdConfig.adDueAt]).
/// * 4x4-6x6: every finished solve earns a direct interstitial.
///
/// When no ad is ready the pending ad is kept, so the next exit tries
/// again. Both values survive restarts.
class InterstitialPacer extends Notifier<PacerState> {
  static const solvesKey = 'ads.quickSolveCount';
  static const pendingKey = 'ads.solveAdPending';

  @override
  PacerState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return PacerState(
      solves: prefs.getInt(solvesKey) ?? 0,
      adPending: prefs.getBool(pendingKey) ?? false,
    );
  }

  Future<void> _save(PacerState next) async {
    state = next;
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setInt(solvesKey, next.solves);
    await prefs.setBool(pendingKey, next.adPending);
  }

  /// Counts one finished solve of an [size] x [size] cube.
  Future<void> recordSolve(int size) async {
    if (size > 3) {
      await _save(PacerState(solves: state.solves, adPending: true));
      return;
    }
    final solves = state.solves + 1;
    await _save(
      PacerState(
        solves: solves,
        adPending: state.adPending || AdConfig.adDueAt(solves),
      ),
    );
  }

  /// Plays the interstitial a finished solve earned, if any. Returns
  /// whether one was shown.
  Future<bool> maybeShow() async {
    if (!state.adPending) return false;
    if (ref.read(adsTestingBypassProvider)) return false;
    final ads = ref.read(adServiceProvider);
    if (!ads.supported) return false;
    final shown = await ads.showInterstitial();
    if (!ref.mounted || !shown) return false;
    await _save(PacerState(solves: state.solves));
    // Every finished ad also reveals the next cube secret.
    await ref.read(cubeSecretsProvider.notifier).recordAdFinished();
    return true;
  }
}

final interstitialPacerProvider =
    NotifierProvider<InterstitialPacer, PacerState>(InterstitialPacer.new);
