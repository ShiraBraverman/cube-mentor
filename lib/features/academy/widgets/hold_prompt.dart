import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_state.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/move_words.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/sticker_palette.dart';

/// A tiny top/front color swatch showing how to hold the cube ("yellow on
/// top, green facing you") at a glance. The full sentence is `holdPrompt`.
class HoldSwatch extends StatelessWidget {
  const HoldSwatch({super.key, required this.top, required this.front});

  final StickerColor top;
  final StickerColor front;

  @override
  Widget build(BuildContext context) {
    final palette = StickerPalette.of(context);
    Widget swatch(StickerColor color, {required bool upper}) => Container(
      width: 22,
      height: upper ? 10 : 16,
      decoration: BoxDecoration(
        color: palette[color],
        borderRadius: BorderRadius.vertical(
          top: upper ? const Radius.circular(4) : Radius.zero,
          bottom: upper ? Radius.zero : const Radius.circular(4),
        ),
        border: Border.all(color: AppColors.cubeBody, width: 1.5),
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [swatch(top, upper: true), swatch(front, upper: false)],
    );
  }
}

/// The fixed orientation anchor: the top/front swatch and
/// "Top: yellow · Front: green", always in the same place above the cube,
/// so the learner never loses track of how to hold it.
///
/// With [onTap] it is a clearly tappable pill (accent border, raised fill,
/// ripple and a re-center icon): tapping it turns the 3D camera back to
/// exactly that hold.
class HoldPill extends StatelessWidget {
  const HoldPill({
    super.key,
    required this.top,
    required this.front,
    this.onTap,
  });

  final StickerColor top;
  final StickerColor front;

  /// Re-centers the 3D cube on this hold; null shows a plain label.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = StickerPalette.schemeOf(context);
    final label = l10n.holdPill(
      colorName(l10n, top, scheme: scheme),
      colorName(l10n, front, scheme: scheme),
    );
    final prompt = holdPrompt(l10n, top, front, scheme: scheme);
    final tappable = onTap != null;
    final radius = BorderRadius.circular(AppRadius.pill);
    final pill = AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      constraints: BoxConstraints(minHeight: tappable ? 34 : 0),
      padding: EdgeInsetsDirectional.fromSTEB(6, 2, tappable ? 6 : 10, 2),
      decoration: BoxDecoration(
        borderRadius: radius,
        color: tappable ? AppColors.surfaceRaised : AppColors.glassFill,
        border: Border.all(
          color: tappable
              ? AppColors.accent.withValues(alpha: 0.75)
              : AppColors.glassBorder,
          width: tappable ? 1.4 : 1,
        ),
        boxShadow: tappable
            ? [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.22),
                  blurRadius: 10,
                  spreadRadius: -2,
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          HoldSwatch(top: top, front: front),
          const SizedBox(width: 6),
          // Shrinks rather than wraps or clips in long languages.
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                label,
                key: const ValueKey('lesson-hold-label'),
                maxLines: 1,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          if (tappable) ...[
            const SizedBox(width: 6),
            Container(
              key: const ValueKey('hold-pill-recenter'),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withValues(alpha: 0.22),
              ),
              child: const Icon(
                Icons.my_location_rounded,
                size: 15,
                color: AppColors.accent,
              ),
            ),
          ],
        ],
      ),
    );
    return Tooltip(
      message: tappable ? '$prompt\n${l10n.holdPillHint}' : prompt,
      child: Semantics(
        label: prompt,
        hint: tappable ? l10n.holdPillHint : null,
        button: tappable,
        excludeSemantics: true,
        child: tappable
            ? Material(
                type: MaterialType.transparency,
                child: InkWell(
                  key: const ValueKey('hold-pill-tap'),
                  borderRadius: radius,
                  onTap: onTap,
                  child: pill,
                ),
              )
            : pill,
      ),
    );
  }
}
