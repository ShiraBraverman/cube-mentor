import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/secrets/cube_secrets.dart';
import '../../core/secrets/secret_texts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/ui_kit.dart';
import '../../shared/widgets/game_glyphs.dart';
import '../../shared/widgets/sticker_burst.dart';

/// Shows the "Secret Unlocked! (#N)" sheet for secret [number]. Closes on
/// "Awesome!", a tap outside or the system back button.
Future<void> showSecretRevealSheet(BuildContext context, int number) =>
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => SecretRevealSheet(number: number),
    );

/// Shows the "Secret Unlocked!" sheet an ad just earned right here, and
/// waits until it closes, so whatever opens next (a lesson, a pattern, a
/// solution) never has the sheet stacked over it. Does nothing when no
/// reveal is pending. [SecretRevealHost] skips a reveal shown this way.
Future<void> showPendingSecret(BuildContext context, WidgetRef ref) async {
  final number = ref.read(cubeSecretsProvider).pendingReveal;
  if (number == null || !context.mounted) return;
  ref.read(cubeSecretsProvider.notifier).clearReveal(number);
  await showSecretRevealSheet(context, number);
}

/// Content of [showSecretRevealSheet]: a sparkling bulb badge, the title
/// with the secret's number, the fact itself and one "Awesome!" button.
class SecretRevealSheet extends StatelessWidget {
  const SecretRevealSheet({super.key, required this.number});

  final int number;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 12),
        child: StickerBurst(
          child: GlassCard(
            key: const ValueKey('secret-reveal-sheet'),
            blur: 28,
            selected: true,
            accent: AppColors.gold,
            borderRadius: AppRadius.lg,
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpace.gutter,
              AppSpace.lg,
              AppSpace.gutter,
              AppSpace.md,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: SecretBadge(size: 72)),
                  const SizedBox(height: AppSpace.md),
                  Text(
                    l10n.cubeSecretsUnlocked(number),
                    key: const ValueKey('secret-reveal-title'),
                    textAlign: TextAlign.center,
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.gold,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpace.xxs),
                  Text(
                    l10n.cubeSecretsThanks,
                    key: const ValueKey('secret-reveal-thanks'),
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.accentSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpace.sm),
                  Text(
                    cubeSecretText(l10n, number),
                    key: const ValueKey('secret-reveal-fact'),
                    textAlign: TextAlign.center,
                    style: textTheme.bodyLarge?.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpace.lg),
                  FilledButton(
                    key: const ValueKey('secret-awesome'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      backgroundColor: AppColors.gold,
                      foregroundColor: AppColors.onAccent,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.cubeSecretsAwesome),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The painted secret emblem: a glowing bulb with a twinkle at its corner.
class SecretBadge extends StatelessWidget {
  const SecretBadge({super.key, this.size = 52, this.color = AppColors.gold});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AccentIcon(glyph: Glyph.bulb, color: color, size: size, glow: true),
          PositionedDirectional(
            top: -size * 0.14,
            end: -size * 0.14,
            child: GameGlyph(
              Glyph.sparkle,
              size: size * 0.42,
              color: AppColors.accentSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Shows the "Secret Unlocked!" sheet whenever an ad reveals a new secret,
/// over whatever screen is on top of [navigatorKey]. Sits around the app's
/// navigator (in `MaterialApp.builder`).
class SecretRevealHost extends ConsumerStatefulWidget {
  const SecretRevealHost({
    super.key,
    required this.navigatorKey,
    required this.child,
  });

  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;

  /// Lets the screen the ad returned to (or a route pushed right after it)
  /// settle before the sheet slides up.
  static const revealDelay = Duration(milliseconds: 450);

  @override
  ConsumerState<SecretRevealHost> createState() => _SecretRevealHostState();
}

class _SecretRevealHostState extends ConsumerState<SecretRevealHost> {
  bool _showing = false;

  Future<void> _reveal() async {
    if (_showing) return;
    _showing = true;
    try {
      await Future<void>.delayed(SecretRevealHost.revealDelay);
      // Show every queued reveal in turn (two ads in a row, rare).
      while (mounted) {
        final number = ref.read(cubeSecretsProvider).pendingReveal;
        final navigator = widget.navigatorKey.currentState;
        if (number == null || navigator == null || !navigator.mounted) break;
        ref.read(cubeSecretsProvider.notifier).clearReveal(number);
        await showSecretRevealSheet(navigator.context, number);
      }
    } finally {
      _showing = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(cubeSecretsProvider.select((s) => s.pendingReveal), (_, next) {
      if (next != null) _reveal();
    });
    return widget.child;
  }
}
