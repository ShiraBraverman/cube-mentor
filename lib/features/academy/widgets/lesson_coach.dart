import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_move.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/move_words.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/glass.dart';
import '../../../core/theme/ui_kit.dart';
import '../../solver_3d/widgets/move_instruction.dart';
import 'fit_text.dart';

/// Fixed heights of the coaching panels under the lesson cube: they never
/// grow or shrink between moves, so the cube keeps one size.
const double kPhasePanelHeight = 124;
const double kCaptionHeight = 70;

/// What the demonstration is doing right now: the plain name of the group
/// of moves on screen ("Right trigger · 2 of 3"), its moves as a rhythm of
/// arrows and words (Up · Left · Down · Right) with the current one lit,
/// and the current move in words.
class LessonPhasePanel extends StatelessWidget {
  const LessonPhasePanel({
    super.key,
    required this.title,
    required this.moves,
    required this.active,
    required this.size,
    this.current,
    this.bonus = false,
    this.doneText,
    this.trailing,
  });

  /// After the title (e.g. the "?" that closes the details).
  final Widget? trailing;

  /// Name of the group of moves on screen.
  final String title;

  /// The group's moves.
  final List<CubeMove> moves;

  /// Index of the move on screen inside [moves]; [moves.length] once all
  /// are played.
  final int active;

  /// Cube size.
  final int size;

  /// The move on screen (or what is left of it after a half hand turn);
  /// null once the demonstration is over.
  final CubeMove? current;

  /// The stretch is a rarer "bonus" case.
  final bool bonus;

  /// Shown instead of the move once the demonstration is over.
  final String? doneText;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final accent = bonus ? AppColors.gold : AppColors.accentSecondary;
    final move = current;
    return SizedBox(
      key: const ValueKey('lesson-phase'),
      height: kPhasePanelHeight,
      child: GlassCard(
        padding: const EdgeInsetsDirectional.fromSTEB(10, 8, 10, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 22,
              child: Row(
                children: [
                  Expanded(
                    child: FitText(
                      title,
                      key: const ValueKey('lesson-phase-title'),
                      maxLines: 1,
                      style: textTheme.titleSmall?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  if (bonus)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 6),
                      child: FittedBox(
                        child: AppPill(
                          key: const ValueKey('lesson-bonus'),
                          label: l10n.lessonBonusCase,
                          icon: Icons.auto_awesome_rounded,
                          color: AppColors.gold,
                          filled: true,
                        ),
                      ),
                    ),
                  ?trailing,
                ],
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 38,
              child: RhythmChips(
                moves: moves,
                active: active,
                size: size,
                accent: accent,
              ),
            ),
            const SizedBox(height: 6),
            Expanded(
              child: move == null
                  ? Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FitText(
                        doneText ?? l10n.lessonDemoDone,
                        key: const ValueKey('lesson-move-words'),
                        maxLines: 2,
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.accentSecondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  : _MoveRow(move: move, size: size),
            ),
          ],
        ),
      ),
    );
  }
}

/// Arrow badge and "Right side — Up", shrunk to fit one fixed row.
class _MoveRow extends StatelessWidget {
  const _MoveRow({required this.move, required this.size});

  final CubeMove move;
  final int size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final instruction = moveInstruction(l10n, move, size);
    return Semantics(
      label: instruction.text(l10n),
      excludeSemantics: true,
      child: Row(
        key: ValueKey('lesson-move-${move.notation}'),
        children: [
          MoveArrowBadge(instruction: instruction, size: 34),
          const SizedBox(width: 10),
          Expanded(
            child: FitText(
              instruction.text(l10n),
              key: const ValueKey('lesson-move-text'),
              maxLines: 2,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The moves of a group as small chips, read left to right like notation:
/// an arrow and a plain word ("Up", "Left") over the notation letter. Done
/// moves are dimmed, the one on screen is lit. Long algorithms show a
/// window that follows the current move.
class RhythmChips extends StatelessWidget {
  const RhythmChips({
    super.key,
    required this.moves,
    required this.active,
    required this.size,
    required this.accent,
  });

  final List<CubeMove> moves;
  final int active;
  final int size;
  final Color accent;

  static const double _chipWidth = 54;
  static const double _gap = 4;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final fits = ((constraints.maxWidth + _gap) / (_chipWidth + _gap))
            .floor()
            .clamp(1, 99);
        var first = 0;
        if (moves.length > fits) {
          first = (active - 1).clamp(0, moves.length - fits);
        }
        final shown = moves.skip(first).take(fits).toList();
        return Directionality(
          // Moves are played in notation order: always left to right.
          textDirection: TextDirection.ltr,
          child: Row(
            key: const ValueKey('lesson-rhythm'),
            children: [
              for (final (k, move) in shown.indexed) ...[
                if (k > 0) const SizedBox(width: _gap),
                _chip(context, l10n, textTheme, move, first + k),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _chip(
    BuildContext context,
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
    final word = switch (instruction.arrow) {
      MoveArrow.up => l10n.dirUp,
      MoveArrow.down => l10n.dirDown,
      MoveArrow.left => l10n.dirLeft,
      MoveArrow.right => l10n.dirRight,
      _ => '',
    };
    final wholeCube = move.fromLayer == 0 && move.toLayer == size - 1;
    return AnimatedContainer(
      key: lit ? const ValueKey('lesson-rhythm-active') : null,
      duration: const Duration(milliseconds: 160),
      width: _chipWidth,
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: lit ? accent : accent.withValues(alpha: done ? 0.05 : 0.12),
        border: Border.all(
          color: accent.withValues(alpha: lit ? 1 : (done ? 0.15 : 0.35)),
        ),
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
                  Icon(
                    wholeCube
                        ? Icons.threesixty_rounded
                        : MoveArrowBadge.iconOf(instruction.arrow),
                    size: 14,
                    color: ink,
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

/// One or two short lines on why the moves on screen are played now, in a
/// box of fixed height; long translations shrink instead of being cut off.
class MicroCaption extends StatelessWidget {
  const MicroCaption({
    super.key,
    required this.text,
    this.bonus = false,
    this.leading,
  });

  final String text;
  final bool bonus;

  /// Replaces the text (e.g. a hint while a half turn is made by hand).
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final accent = bonus ? AppColors.gold : AppColors.accentSecondary;
    return Container(
      key: const ValueKey('lesson-cue'),
      height: kCaptionHeight,
      width: double.infinity,
      padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 10, 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        color: accent.withValues(alpha: 0.1),
        border: BorderDirectional(start: BorderSide(color: accent, width: 3)),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        child: Align(
          key: ValueKey(text),
          alignment: AlignmentDirectional.centerStart,
          child:
              leading ??
              FitText(
                text,
                key: const ValueKey('lesson-caption'),
                maxLines: 3,
                minFontSize: 10,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
        ),
      ),
    );
  }
}
