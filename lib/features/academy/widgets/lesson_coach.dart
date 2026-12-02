import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_move.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/move_words.dart';
import '../../../core/theme/app_colors.dart';
import '../../solver_3d/widgets/move_instruction.dart';
import 'fit_text.dart';

/// Where a sub-step of an explanation stands.
enum CoachItemState { done, current, upcoming }

/// One line of the explanation checklist: why a group of moves is played,
/// and whether it is done (green check), playing now or still to come.
@immutable
class CoachItem {
  const CoachItem(this.text, this.state);

  final String text;
  final CoachItemState state;

  @override
  bool operator ==(Object other) =>
      other is CoachItem && other.text == text && other.state == state;

  @override
  int get hashCode => Object.hash(text, state);
}

/// The plain direction word of [move] ("Up", "Left"), empty for a turn
/// without one (whole-cube turns, some slices).
String moveWord(AppLocalizations l10n, CubeMove move, int size) =>
    switch (moveInstruction(l10n, move, size).arrow) {
      MoveArrow.up => l10n.dirUp,
      MoveArrow.down => l10n.dirDown,
      MoveArrow.left => l10n.dirLeft,
      MoveArrow.right => l10n.dirRight,
      _ => '',
    };

/// The arrow between two steps of a sequence in reading order: `→` left
/// to right, `←` in right-to-left languages.
String sequenceArrow(BuildContext context) =>
    Directionality.of(context) == TextDirection.rtl ? '←' : '→';

/// The moves of an algorithm as plain words joined by reading-order arrows
/// ("Up → Left → Down → Right"); face-on turns say "Clockwise" or
/// "Counter-clockwise", other moves without a direction word keep their
/// notation.
String sequenceWords(
  BuildContext context,
  AppLocalizations l10n,
  List<CubeMove> moves,
  int size,
) {
  final arrow = sequenceArrow(context);
  return [
    for (final move in moves)
      switch (moveWord(l10n, move, size)) {
        '' => switch (moveInstruction(l10n, move, size).arrow) {
          MoveArrow.clockwise => l10n.dirClockwise,
          MoveArrow.counterClockwise => l10n.dirCounter,
          _ => move.notation,
        },
        final word => word,
      },
  ].join(' $arrow ');
}

/// The moves of an algorithm as boxes joined by arrows in reading order:
/// each box an arrow and a plain word ("Up", "Left") over the notation
/// letter. Done moves are dimmed, the one on screen is lit in green. Long
/// algorithms show a window that follows the current move.
class RhythmChips extends StatelessWidget {
  const RhythmChips({
    super.key,
    required this.moves,
    required this.active,
    required this.size,
    this.accent = AppColors.accentSecondary,
  });

  final List<CubeMove> moves;

  /// Index of the move on screen; [moves.length] once all are played.
  final int active;
  final int size;
  final Color accent;

  static const double _chipWidth = 50;
  static const double _arrowWidth = 14;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return LayoutBuilder(
      builder: (context, constraints) {
        final fits =
            ((constraints.maxWidth + _arrowWidth) / (_chipWidth + _arrowWidth))
                .floor()
                .clamp(1, 99);
        var first = 0;
        if (moves.length > fits) {
          first = (active - 1).clamp(0, moves.length - fits);
        }
        final shown = moves.skip(first).take(fits).toList();
        return Row(
          key: const ValueKey('lesson-rhythm'),
          children: [
            for (final (k, move) in shown.indexed) ...[
              if (k > 0)
                SizedBox(
                  width: _arrowWidth,
                  child: Icon(
                    // Reading order: the arrow points to the next move.
                    rtl ? Icons.west_rounded : Icons.east_rounded,
                    key: const ValueKey('lesson-rhythm-arrow'),
                    size: 13,
                    color: first + k <= active
                        ? accent
                        : AppColors.textTertiary,
                  ),
                ),
              _chip(l10n, textTheme, move, first + k),
            ],
          ],
        );
      },
    );
  }

  Widget _chip(
    AppLocalizations l10n,
    TextTheme textTheme,
    CubeMove move,
    int index,
  ) {
    final instruction = moveInstruction(l10n, move, size);
    final lit = index == active;
    final done = index < active;
    final ink = lit
        ? AppColors.onAccent
        : (done ? AppColors.textTertiary : AppColors.textPrimary);
    final word = moveWord(l10n, move, size);
    final wholeCube = move.fromLayer == 0 && move.toLayer == size - 1;
    return AnimatedContainer(
      key: lit ? const ValueKey('lesson-rhythm-active') : null,
      duration: const Duration(milliseconds: 160),
      width: _chipWidth,
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: lit ? accent : accent.withValues(alpha: done ? 0.05 : 0.12),
        border: Border.all(
          color: accent.withValues(alpha: lit ? 1 : (done ? 0.15 : 0.35)),
          width: lit ? 2 : 1,
        ),
        boxShadow: lit
            ? [BoxShadow(color: accent.withValues(alpha: 0.45), blurRadius: 10)]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 16,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // A physical direction: the glyph never mirrors in RTL.
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Icon(
                      wholeCube
                          ? Icons.threesixty_rounded
                          : MoveArrowBadge.iconOf(instruction.arrow),
                      size: 14,
                      color: ink,
                    ),
                  ),
                  if (word.isNotEmpty && !wholeCube) ...[
                    const SizedBox(width: 2),
                    Text(
                      word,
                      maxLines: 1,
                      style: textTheme.labelSmall?.copyWith(
                        color: ink,
                        fontWeight: FontWeight.w800,
                        height: 1,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          SizedBox(
            height: 13,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                move.notation,
                maxLines: 1,
                textDirection: TextDirection.ltr,
                style: textTheme.labelSmall?.copyWith(
                  color: ink.withValues(alpha: lit ? 0.9 : 0.7),
                  fontSize: 10,
                  height: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The green explanation box under the move boxes: why the moves on screen
/// are played and which piece they bring home. Several sub-steps are a
/// checklist, one bulleted line each, with a green check once done; a
/// single one is one plain sentence. Long checklists show a window of
/// [maxVisible] lines around the current one.
class CoachChecklist extends StatelessWidget {
  const CoachChecklist({
    super.key,
    required this.items,
    this.leading,
    this.maxVisible = 3,
    this.dense = false,
  });

  final List<CoachItem> items;

  /// Replaces the checklist (e.g. a hint while a half turn is made by hand).
  final Widget? leading;
  final int maxVisible;

  /// Smaller text (big cubes, the solver dock).
  final bool dense;

  static const Color _green = AppColors.accentSecondary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final style = (dense ? textTheme.bodySmall : textTheme.bodyMedium)
        ?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w600);
    final current = items.indexWhere((i) => i.state == CoachItemState.current);
    final focus = current < 0 ? items.length - 1 : current;
    var first = 0;
    if (items.length > maxVisible) {
      first = (focus - 1).clamp(0, items.length - maxVisible);
    }
    final shown = items.skip(first).take(maxVisible).toList();
    final Widget content;
    if (leading case final leading?) {
      content = Align(
        alignment: AlignmentDirectional.centerStart,
        child: leading,
      );
    } else if (shown.length == 1) {
      content = Align(
        alignment: AlignmentDirectional.centerStart,
        child: FitText(
          shown.single.text,
          key: const ValueKey('lesson-caption'),
          maxLines: 3,
          minFontSize: 10,
          style: style,
        ),
      );
    } else {
      content = Column(
        key: const ValueKey('coach-checklist'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final item in shown) Flexible(child: _line(item, style)),
        ],
      );
    }
    return Container(
      key: const ValueKey('lesson-cue'),
      width: double.infinity,
      padding: const EdgeInsetsDirectional.fromSTEB(10, 5, 8, 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        color: _green.withValues(alpha: 0.12),
        border: BorderDirectional(start: BorderSide(color: _green, width: 3)),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        child: KeyedSubtree(
          key: ValueKey(Object.hashAll([...shown, leading?.key])),
          child: content,
        ),
      ),
    );
  }

  Widget _line(CoachItem item, TextStyle? style) {
    final (icon, color) = switch (item.state) {
      CoachItemState.done => (Icons.check_circle_rounded, _green),
      CoachItemState.current => (Icons.play_circle_fill_rounded, _green),
      CoachItemState.upcoming => (
        Icons.radio_button_unchecked_rounded,
        AppColors.textTertiary,
      ),
    };
    final key = switch (item.state) {
      CoachItemState.done => const ValueKey('coach-item-done'),
      CoachItemState.current => const ValueKey('coach-item-current'),
      CoachItemState.upcoming => const ValueKey('coach-item-upcoming'),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        key: key,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Expanded(
            child: FitText(
              item.text,
              maxLines: 2,
              minFontSize: 9,
              style: style?.copyWith(
                color: item.state == CoachItemState.upcoming
                    ? AppColors.textSecondary
                    : (item.state == CoachItemState.done
                          ? AppColors.textSecondary
                          : AppColors.textPrimary),
                fontWeight: item.state == CoachItemState.current
                    ? FontWeight.w800
                    : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
