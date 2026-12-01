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

/// The lesson's fixed orientation anchor: the top/front swatch and
/// "Top: yellow · Front: green", always in the same place above the cube,
/// so the learner never loses track of how to hold it.
class HoldPill extends StatelessWidget {
  const HoldPill({super.key, required this.top, required this.front});

  final StickerColor top;
  final StickerColor front;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = StickerPalette.schemeOf(context);
    final label = l10n.holdPill(
      colorName(l10n, top, scheme: scheme),
      colorName(l10n, front, scheme: scheme),
    );
    return Tooltip(
      message: holdPrompt(l10n, top, front, scheme: scheme),
      child: Semantics(
        label: holdPrompt(l10n, top, front, scheme: scheme),
        excludeSemantics: true,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsetsDirectional.fromSTEB(6, 2, 10, 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            color: AppColors.glassFill,
            border: Border.all(color: AppColors.glassBorder),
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
            ],
          ),
        ),
      ),
    );
  }
}
