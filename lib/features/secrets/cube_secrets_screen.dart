import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/ad_config.dart';
import '../../core/ads/ad_service.dart';
import '../../core/diagnostics/error_reporter.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/secrets/cube_secrets.dart';
import '../../core/secrets/secret_texts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/ui_kit.dart';
import '../../shared/widgets/game_glyphs.dart';
import 'secret_reveal_sheet.dart';

/// The Cube Secrets album: a note on how secrets are revealed, the mystery
/// card for the next secret (with a voluntary "watch a video" button) and
/// every secret revealed so far, newest first. It never says how many
/// secrets exist: no "3 / 100", no rows of locked slots.
class CubeSecretsScreen extends ConsumerWidget {
  const CubeSecretsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final secrets = ref.watch(cubeSecretsProvider);
    return GlassBackground(
      child: Scaffold(
        key: const ValueKey('cube-secrets-album'),
        appBar: AppBar(title: Text(l10n.cubeSecretsTitle)),
        body: SafeArea(
          top: false,
          child: PageFrame(
            child: ListView(
              padding: kPagePadding,
              children: [
                const _ExplainerBanner(),
                const SizedBox(height: AppSpace.md),
                if (secrets.allFound)
                  const _AllFoundCard()
                else
                  _MysteryCard(number: secrets.next),
                // The secrets found so far, celebrated with their count.
                if (secrets.unlocked > 0)
                  SectionHeader(
                    key: const ValueKey('secrets-discovered-header'),
                    title: l10n.cubeSecretsDiscoveredTitle,
                    trailing: AppPill(
                      label: l10n.cubeSecretsDiscovered(secrets.unlocked),
                      color: AppColors.gold,
                    ),
                    top: AppSpace.lg,
                  ),
                for (var n = secrets.unlocked; n >= 1; n--) ...[
                  const SizedBox(height: AppSpace.sm),
                  _SecretCard(key: ValueKey('secret-card-$n'), number: n),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "Every video you watch to the end reveals..." with a sparkle.
class _ExplainerBanner extends StatelessWidget {
  const _ExplainerBanner();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GlassCard(
      key: const ValueKey('secret-explainer'),
      selected: true,
      accent: AppColors.accentSecondary,
      padding: const EdgeInsetsDirectional.all(AppSpace.md),
      child: Row(
        children: [
          const AccentIcon(
            glyph: Glyph.sparkle,
            color: AppColors.accentSecondary,
            size: 44,
          ),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Friends compare albums: a reason to keep discovering.
                Text(
                  l10n.cubeSecretsCompare,
                  key: const ValueKey('secret-compare'),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpace.xxs),
                Text(
                  l10n.cubeSecretsExplainer,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The next, still hidden secret and the button that reveals it now.
class _MysteryCard extends ConsumerStatefulWidget {
  const _MysteryCard({required this.number});

  final int number;

  @override
  ConsumerState<_MysteryCard> createState() => _MysteryCardState();
}

class _MysteryCardState extends ConsumerState<_MysteryCard> {
  bool _busy = false;

  Future<void> _watch() async {
    setState(() => _busy = true);
    try {
      await watchVideoForNextSecret(context, ref);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      key: const ValueKey('secret-mystery'),
      selected: true,
      accent: AppColors.gold,
      borderRadius: AppRadius.lg,
      padding: const EdgeInsetsDirectional.all(AppSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const AccentIcon(
                glyph: Glyph.mystery,
                color: AppColors.gold,
                size: 52,
                glow: true,
              ),
              const SizedBox(width: AppSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.cubeSecretsNextTitle(widget.number),
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.gold,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.cubeSecretsNextBody,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.md),
          FilledButton.icon(
            key: const ValueKey('secret-watch'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.onAccent,
            ),
            onPressed: _busy ? null : _watch,
            icon: const Icon(Icons.ondemand_video_rounded),
            label: Text(
              l10n.cubeSecretsWatch(widget.number),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

/// Shown in place of the mystery card once nothing is left to reveal.
class _AllFoundCard extends StatelessWidget {
  const _AllFoundCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      key: const ValueKey('secret-all-found'),
      selected: true,
      accent: AppColors.gold,
      padding: const EdgeInsetsDirectional.all(AppSpace.md),
      child: Row(
        children: [
          const AccentIcon(glyph: Glyph.trophy, color: AppColors.gold),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Text(
              AppLocalizations.of(context).cubeSecretsAllFound,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// One revealed secret: its number and the fact.
class _SecretCard extends StatelessWidget {
  const _SecretCard({super.key, required this.number});

  final int number;

  /// Cycles the cube's sticker accents so the album reads like a colorful
  /// collection.
  static const _accents = [
    AppColors.gold,
    AppColors.accent,
    AppColors.accentSecondary,
    AppColors.accentWarm,
    AppColors.danger,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final accent = _accents[(number - 1) % _accents.length];
    return GlassCard(
      padding: const EdgeInsetsDirectional.all(AppSpace.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AccentIcon(glyph: Glyph.bulb, color: accent, size: 40),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.cubeSecretsNumber(number),
                  style: textTheme.labelLarge?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpace.xxs),
                Text(
                  cubeSecretText(l10n, number),
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The album's voluntary unlock: plays one rewarded video and, once it was
/// watched to the end, reveals the next secret (its sheet then shows via
/// [SecretRevealHost], like after any other ad). Where the
/// platform has no ads at all (desktop, ad-free testing) the secret is
/// revealed straight away.
Future<void> watchVideoForNextSecret(
  BuildContext context,
  WidgetRef ref,
) async {
  final secrets = ref.read(cubeSecretsProvider.notifier);
  if (ref.read(cubeSecretsProvider).allFound) return;
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.maybeOf(context);
  final navigator = Navigator.of(context);
  final ads = ref.read(adServiceProvider);

  if (ref.read(adsTestingBypassProvider) || !ads.supported) {
    await secrets.recordAdFinished();
    return;
  }

  var dialogShown = false;
  if (!ads.rewardedReady) {
    dialogShown = true;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: AlertDialog(
          key: const ValueKey('secret-loading'),
          content: Row(
            children: [
              const SizedBox.square(
                dimension: 28,
                child: CircularProgressIndicator(strokeWidth: 3),
              ),
              const SizedBox(width: 16),
              Expanded(child: Text(l10n.adLoading)),
            ],
          ),
        ),
      ),
    );
  }

  RewardOutcome outcome;
  try {
    outcome = await ads.showRewarded();
  } catch (error, stack) {
    reportError(error, stack, context: 'secret rewarded ad');
    outcome = RewardOutcome.unavailable;
  }
  if (dialogShown && navigator.mounted) navigator.pop();

  switch (outcome) {
    case RewardOutcome.earned:
    case RewardOutcome.unsupported:
      await secrets.recordAdFinished();
    case RewardOutcome.dismissed:
      messenger?.showSnackBar(
        SnackBar(
          key: const ValueKey('secret-not-earned'),
          content: Text(l10n.adRewardNotEarned),
        ),
      );
    case RewardOutcome.unavailable:
      messenger?.showSnackBar(
        SnackBar(
          key: const ValueKey('secret-no-video'),
          content: Text(l10n.cubeSecretsNoVideo),
        ),
      );
  }
}
