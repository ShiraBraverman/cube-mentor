import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';
import '../../shared/widgets/game_glyphs.dart';
import '../../shared/widgets/sticker_burst.dart';
import '../theme/app_colors.dart';

/// Rich celebration card: a glowing gold-to-accent gradient, a trophy-style
/// badge, a cheering headline and what they achieved below.
/// Pops in with a short bounce and a [StickerBurst] of cube-sticker
/// confetti. Used inline (solve dock, lesson end) and as
/// the floating toast of [showCelebration].
class CelebrationCard extends ConsumerWidget {
  const CelebrationCard({
    super.key,
    required this.message,
    this.glyph = Glyph.burst,
    this.accent = AppColors.accentSecondary,
    this.compact = false,
    this.trailing,
    this.footer,
    this.solid = false,
  });

  /// An opaque base under the glowing gradient, for a card floating over
  /// the 3D cube (the cube must not show through it).
  final bool solid;

  /// What was achieved, e.g. "Cube solved!".
  final String message;

  /// The custom-painted emblem on the gold badge.
  final Glyph glyph;
  final Color accent;

  /// Tighter padding and type for docks under the 3D cube.
  final bool compact;

  /// Optional widget after the text (e.g. a crown tracker).
  final Widget? trailing;

  /// Optional widget under the message (e.g. the move-count badge).
  final Widget? footer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final radius = BorderRadius.circular(AppRadius.md);
    final badge = compact ? 40.0 : 52.0;
    return StickerBurst(
      spread: compact ? 0.7 : 1,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.85, end: 1),
        duration: const Duration(milliseconds: 420),
        curve: Curves.elasticOut,
        builder: (context, scale, child) =>
            Transform.scale(scale: scale, child: child),
        child: Container(
          key: const ValueKey('celebration-card'),
          padding: EdgeInsetsDirectional.fromSTEB(
            compact ? AppSpace.sm : AppSpace.md,
            compact ? AppSpace.sm : AppSpace.md,
            compact ? AppSpace.sm : AppSpace.md,
            compact ? AppSpace.sm : AppSpace.md,
          ),
          decoration: BoxDecoration(
            borderRadius: radius,
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [
                for (final color in [
                  AppColors.gold.withValues(alpha: 0.30),
                  accent.withValues(alpha: 0.20),
                  AppColors.accent.withValues(alpha: 0.16),
                ])
                  // Over the cube: the same tint on an opaque surface.
                  solid ? Color.alphaBlend(color, AppColors.surface) : color,
              ],
            ),
            border: Border.all(color: AppColors.gold.withValues(alpha: 0.65)),
            boxShadow: [
              BoxShadow(
                color: AppColors.gold.withValues(alpha: 0.30),
                blurRadius: 28,
                spreadRadius: -6,
              ),
              BoxShadow(
                color: accent.withValues(alpha: 0.22),
                blurRadius: 40,
                spreadRadius: -10,
                offset: const Offset(0, 10),
              ),
            ],
            // The paint's alpha also scales the gradient: opaque when solid.
            color: solid
                ? AppColors.surface
                : AppColors.surface.withValues(alpha: 0.92),
          ),
          child: Row(
            children: [
              Container(
                width: badge,
                height: badge,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.gold, AppColors.accentWarm],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gold.withValues(alpha: 0.55),
                      blurRadius: 18,
                    ),
                  ],
                ),
                child: Center(
                  child: GameGlyph(
                    glyph,
                    color: AppColors.onAccent,
                    size: badge * 0.62,
                  ),
                ),
              ),
              SizedBox(width: compact ? AppSpace.sm : AppSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.celebrateAnon,
                      key: const ValueKey('celebration-title'),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style:
                          (compact
                                  ? textTheme.titleMedium
                                  : textTheme.titleLarge)
                              ?.copyWith(
                                color: AppColors.gold,
                                fontWeight: FontWeight.w800,
                              ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      message,
                      key: const ValueKey('celebration-message'),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style:
                          (compact ? textTheme.bodyMedium : textTheme.bodyLarge)
                              ?.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                    if (footer != null) ...[
                      const SizedBox(height: AppSpace.xxs),
                      footer!,
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: AppSpace.xs),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// How long the floating celebration stays on screen (including its slide
/// in and out).
const Duration kCelebrationDuration = Duration(milliseconds: 3800);

OverlayEntry? _currentCelebration;

/// Floats a [CelebrationCard] in from the top of the app (over every
/// route, so it survives a page closing right after the achievement) and
/// slides it away after [kCelebrationDuration]. Tap to dismiss early. A new
/// celebration replaces the previous one.
void showCelebration(
  BuildContext context, {
  required String message,
  Glyph glyph = Glyph.burst,
  Color accent = AppColors.accentSecondary,
}) {
  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;
  final previous = _currentCelebration;
  if (previous != null && previous.mounted) previous.remove();
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _CelebrationToast(
      message: message,
      glyph: glyph,
      accent: accent,
      onDone: () {
        if (_currentCelebration == entry) _currentCelebration = null;
        if (entry.mounted) entry.remove();
      },
    ),
  );
  _currentCelebration = entry;
  overlay.insert(entry);
}

class _CelebrationToast extends StatefulWidget {
  const _CelebrationToast({
    required this.message,
    required this.glyph,
    required this.accent,
    required this.onDone,
  });

  final String message;
  final Glyph glyph;
  final Color accent;
  final VoidCallback onDone;

  @override
  State<_CelebrationToast> createState() => _CelebrationToastState();
}

class _CelebrationToastState extends State<_CelebrationToast>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: kCelebrationDuration,
  );

  // Slide in (10%), stay, slide out (12%).
  late final Animation<double> _shown = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween(
        begin: 0.0,
        end: 1.0,
      ).chain(CurveTween(curve: Curves.easeOutBack)),
      weight: 10,
    ),
    TweenSequenceItem(tween: ConstantTween(1.0), weight: 78),
    TweenSequenceItem(
      tween: Tween(
        begin: 1.0,
        end: 0.0,
      ).chain(CurveTween(curve: Curves.easeInCubic)),
      weight: 12,
    ),
  ]).animate(_controller);

  @override
  void initState() {
    super.initState();
    _controller.forward().whenCompleteOrCancel(() {
      if (mounted) widget.onDone();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _dismiss() {
    // Jump to the slide-out part.
    if (_controller.value < 0.88) {
      _controller.value = 0.88;
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.sm,
            AppSpace.xs,
            AppSpace.sm,
            0,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: AnimatedBuilder(
                animation: _shown,
                builder: (context, child) {
                  final t = _shown.value;
                  return Opacity(
                    opacity: t.clamp(0.0, 1.0),
                    child: Transform.translate(
                      offset: Offset(0, (1 - t) * -90),
                      child: child,
                    ),
                  );
                },
                child: Material(
                  type: MaterialType.transparency,
                  child: GestureDetector(
                    key: const ValueKey('celebration-toast'),
                    onTap: _dismiss,
                    child: CelebrationCard(
                      message: widget.message,
                      glyph: widget.glyph,
                      accent: widget.accent,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
