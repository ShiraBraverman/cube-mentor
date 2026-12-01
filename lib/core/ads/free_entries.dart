import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../diagnostics/error_reporter.dart';
import '../l10n/generated/app_localizations.dart';
import '../secrets/cube_secrets.dart';
import '../settings/clock.dart';
import '../settings/preferences.dart';
import '../theme/app_colors.dart';
import 'ad_config.dart';
import 'ad_service.dart';
import '../../features/secrets/secret_reveal_sheet.dart';

/// How long re-opening the same lesson or pattern stays free: going back
/// to check something is not a new entry.
const Duration kFreeReopenWindow = Duration(minutes: 10);

/// The one shared, silent entry counter of the Academy and the Pattern
/// Library (`freeEntriesCount`: entries counted so far).
///
/// Nothing about it is ever shown: no counter, no padlock, no dialog.
/// Every counted entry follows the standard pacing from the very first
/// launch ([AdConfig.adDueAt]: 2 grace entries, then 2 free / 1 ad): the
/// ad entry plays an interstitial (with a short non-blocking toast) and
/// opens the item. With no ad ready it just opens: nobody is blocked.
///
/// Not counted: items the caller marks exempt (the "Meet the cube" warm-up)
/// and the same item opened again within [kFreeReopenWindow].
class FreeEntries extends Notifier<int> {
  static const key = 'freeEntriesCount';

  /// When each item was last counted (this session only).
  final Map<String, DateTime> _recent = {};

  @override
  int build() => ref.watch(sharedPreferencesProvider).getInt(key) ?? 0;

  /// Whether this platform runs the cycle at all (no ads on desktop, and
  /// none while ad-free testing is on).
  bool get _active =>
      !ref.read(adsTestingBypassProvider) &&
      ref.read(adServiceProvider).supported;

  /// Counts one entry into [item] (a lesson or pattern id). Returns true
  /// when this entry is the one that should play the interstitial.
  Future<bool> take({String? item}) async {
    if (!_active) return false;
    final now = ref.read(clockProvider)();
    if (item != null) {
      final last = _recent[item];
      if (last != null && now.difference(last) < kFreeReopenWindow) {
        return false;
      }
      _recent[item] = now;
    }
    final count = state + 1;
    state = count;
    await ref.read(sharedPreferencesProvider).setInt(key, count);
    return AdConfig.adDueAt(count);
  }
}

final freeEntriesProvider = NotifierProvider<FreeEntries, int>(FreeEntries.new);

/// Runs one Academy / Pattern Library entry into [item] through
/// [FreeEntries] before the item opens: free entries pass straight
/// through; the ad entry shows a short toast and the interstitial, then
/// the "Secret Unlocked!" sheet it earned, and only then continues (the
/// sheet never stacks over the item). [exempt] entries are never counted.
/// Never blocks: a missing or failing ad just opens the item.
Future<void> passFreeEntry(
  BuildContext context,
  WidgetRef ref, {
  String? item,
  bool exempt = false,
}) async {
  if (exempt) return;
  final entries = ref.read(freeEntriesProvider.notifier);
  if (!await entries.take(item: item)) return;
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
            child: Text(l10n.freeEntriesUnlocking(AdConfig.freeEventsPerAd)),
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
  if (!context.mounted) return;
  await showPendingSecret(context, ref);
}
