import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../diagnostics/error_reporter.dart';
import '../l10n/generated/app_localizations.dart';
import '../secrets/cube_secrets.dart';
import '../settings/first_launch.dart';
import '../settings/preferences.dart';
import '../theme/app_colors.dart';
import 'ad_config.dart';
import 'ad_service.dart';

/// Free Academy lesson / Pattern Library entries between two interstitials.
const int kFreeEntriesPerCycle = 4;

/// The one shared, silent entry counter of the Academy and the Pattern
/// Library (`freeEntriesRemaining`).
///
/// Nothing about it is ever shown: no counter, no padlock, no dialog.
/// * During the first [kAdFreeFirstDay] after install every lesson and
///   pattern opens with no ad and the counter is not touched.
/// * After that, each entry takes one of [kFreeEntriesPerCycle] free
///   entries. The entry after the last free one plays an interstitial
///   (with a short non-blocking toast), refills the counter and opens the
///   item. With no ad ready it just refills and opens: nobody is blocked.
class FreeEntries extends Notifier<int> {
  static const key = 'freeEntriesRemaining';

  @override
  int build() =>
      ref.watch(sharedPreferencesProvider).getInt(key) ?? kFreeEntriesPerCycle;

  /// Whether this platform runs the cycle at all (no ads on desktop, and
  /// none while ad-free testing is on).
  bool get _active =>
      !ref.read(adsTestingBypassProvider) &&
      ref.read(adServiceProvider).supported &&
      !ref.read(firstLaunchProvider.notifier).inGracePeriod;

  /// Whether the next entry plays the interstitial.
  bool get adDue => _active && state <= 0;

  Future<void> _set(int value) async {
    state = value;
    await ref.read(sharedPreferencesProvider).setInt(key, value);
  }

  /// Counts one entry. Returns true when this entry is the one that should
  /// play the interstitial (the counter is refilled either way).
  Future<bool> take() async {
    if (!_active) return false;
    if (state <= 0) {
      await _set(kFreeEntriesPerCycle);
      return true;
    }
    await _set(state - 1);
    return false;
  }
}

final freeEntriesProvider = NotifierProvider<FreeEntries, int>(FreeEntries.new);

/// Runs one Academy / Pattern Library entry through [FreeEntries] before
/// the item opens: free entries pass straight through; the ad entry shows a
/// short toast and the interstitial, then continues. Never blocks: a
/// missing or failing ad just opens the item.
Future<void> passFreeEntry(BuildContext context, WidgetRef ref) async {
  final entries = ref.read(freeEntriesProvider.notifier);
  if (!await entries.take()) return;
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);
  ScaffoldMessenger.maybeOf(context)?.showSnackBar(
    SnackBar(
      key: const ValueKey('free-entries-toast'),
      duration: const Duration(seconds: 2),
      content: Row(
        children: [
          const SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              color: AppColors.accentSecondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(l10n.freeEntriesUnlocking(kFreeEntriesPerCycle)),
          ),
        ],
      ),
    ),
  );
  try {
    final shown = await ref.read(adServiceProvider).showInterstitial();
    // Every finished ad also reveals the next cube secret.
    if (shown) await ref.read(cubeSecretsProvider.notifier).recordAdFinished();
  } catch (error, stack) {
    reportError(error, stack, context: 'entry interstitial');
  }
}
