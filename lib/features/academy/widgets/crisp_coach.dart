import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_move.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/move_words.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/glass.dart';
import '../../../shared/widgets/info_button.dart';
import '../../solver_3d/widgets/move_instruction.dart';
import 'fit_text.dart';
import 'lesson_coach.dart';

/// Total height of the coach under the lesson cube, in both of its looks.
const double kCoachHeight = kPhasePanelHeight + 6 + kCaptionHeight;

/// The lesson coach under the cube. By default it is one crisp line per
/// turn: a big direction arrow and an ultra-short phrase ("Right side —
/// Up"), with a "2 of 4" counter and a chant of the moves for repeated
/// triggers. The notation chips and the longer "why" sit behind the "?"
/// ([details]). Both looks have the same height, so the cube never jumps.
class LessonCoach extends StatelessWidget {
  const LessonCoach({
    super.key,
    required this.details,
    required this.onToggleDetails,
    required this.title,
    required this.moves,
    required this.active,
    required this.size,
    required this.caption,
    this.current,
    this.bonus = false,
    this.repeat,
    this.chant = const [],
    this.chantActive = -1,
    this.captionLeading,
  });

  /// The "?" details are open: notation chips and the longer caption.
  final bool details;
  final VoidCallback onToggleDetails;

  /// Name of the group of moves on screen.
  final String title;
  final List<CubeMove> moves;
  final int active;
  final int size;

  /// The move on screen; null once the demonstration is over.
  final CubeMove? current;
  final bool bonus;

  /// The longer explanation (details only).
  final String caption;

  /// Replaces [caption] (e.g. a half-turn hint).
  final Widget? captionLeading;

  /// (n, of) for a repeated trigger: "2 of 4".
  final (int, int)? repeat;

  /// The moves of a trigger, chanted as their direction words.
  final List<CubeMove> chant;

  /// Index inside [chant] of the move on screen.
  final int chantActive;

  @override
  Widget build(BuildContext context) {
    final accent = bonus ? AppColors.gold : AppColors.accentSecondary;
    final toggle = InfoToggleButton(
      key: const ValueKey('lesson-coach-info'),
      open: details,
      color: accent,
      onTap: onToggleDetails,
    );
    if (details) {
      return SizedBox(
        height: kCoachHeight,
        child: Column(
          children: [
            LessonPhasePanel(
              title: title,
              moves: moves,
              active: active,
              size: size,
              bonus: bonus,
              current: current,
              trailing: SizedBox(
                width: 28,
                height: 22,
                child: OverflowBox(
                  maxWidth: 44,
                  maxHeight: 44,
                  child: toggle,
                ),
              ),
            ),
            const SizedBox(height: 6),
            MicroCaption(text: caption, bonus: bonus, leading: captionLeading),
          ],
        ),
      );
    }
    final textTheme = Theme.of(context).textTheme;
    final move = current;
    return SizedBox(
      key: const ValueKey('lesson-coach-crisp'),
      height: kCoachHeight,
      child: GlassCard(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 2, 2, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 44,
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
                  if (repeat case (final n, final of))
                    _RepeatPill(n: n, of: of, color: accent),
                  toggle,
                ],
              ),
            ),
            Expanded(
              child: move == null
                  ? Center(
                      child: FitText(
                        AppLocalizations.of(context).lessonDemoDone,
                        key: const ValueKey('lesson-move-words'),
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.accentSecondary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    )
                  : _CrispMove(move: move, size: size),
            ),
            if (chant.isNotEmpty)
              SizedBox(
                height: 26,
                child: _Chant(
                  moves: chant,
                  active: chantActive,
                  size: size,
                  color: accent,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// One big arrow and the move in a few words.
class _CrispMove extends StatelessWidget {
  const _CrispMove({required this.move, required this.size});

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
          MoveArrowBadge(instruction: instruction, size: 68),
          const SizedBox(width: 14),
          Expanded(
            child: FitText(
              instruction.text(l10n),
              key: const ValueKey('lesson-move-text'),
              maxLines: 2,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
    );
  }
}

/// "2 of 4": which repetition of a trigger is playing.
class _RepeatPill extends StatelessWidget {
  const _RepeatPill({required this.n, required this.of, required this.color});

  final int n;
  final int of;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      key: const ValueKey('lesson-repeat'),
      margin: const EdgeInsetsDirectional.only(start: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        color: color.withValues(alpha: 0.2),
        border: Border.all(color: color),
      ),
      child: Text(
        l10n.coachRepeatOf(n, of),
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: color,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

/// The trigger as a chant of direction words ("Up · Left · Down ·
/// Right"), the word on screen lit, always in playing order.
class _Chant extends StatelessWidget {
  const _Chant({
    required this.moves,
    required this.active,
    required this.size,
    required this.color,
  });

  final List<CubeMove> moves;
  final int active;
  final int size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final words = [
      for (final move in moves)
        switch (moveInstruction(l10n, move, size).arrow) {
          MoveArrow.up => l10n.dirUp,
          MoveArrow.down => l10n.dirDown,
          MoveArrow.left => l10n.dirLeft,
          MoveArrow.right => l10n.dirRight,
          _ => move.notation,
        },
    ];
    return Directionality(
      // The chant follows the playing order, like the notation.
      textDirection: TextDirection.ltr,
      child: Row(
        key: const ValueKey('lesson-chant'),
        children: [
          Icon(Icons.music_note_rounded, size: 16, color: color),
          const SizedBox(width: 4),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text.rich(
                TextSpan(
                  children: [
                    for (final (i, word) in words.indexed) ...[
                      if (i > 0)
                        const TextSpan(
                          text: '  ·  ',
                          style: TextStyle(color: AppColors.textTertiary),
                        ),
                      TextSpan(
                        text: word,
                        style: TextStyle(
                          color: i == active
                              ? color
                              : (i < active
                                    ? AppColors.textTertiary
                                    : AppColors.textSecondary),
                          fontWeight: i == active
                              ? FontWeight.w900
                              : FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The big, gently bouncing reassurance over the cube while a corner
/// twist leaves the bottom layer scrambled for a moment.
class MessyBottomBanner extends StatefulWidget {
  const MessyBottomBanner({super.key});

  @override
  State<MessyBottomBanner> createState() => _MessyBottomBannerState();
}

class _MessyBottomBannerState extends State<MessyBottomBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ScaleTransition(
      scale: Tween(
        begin: 0.96,
        end: 1.04,
      ).animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut)),
      child: Container(
        key: const ValueKey('lesson-messy-bottom'),
        padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 14, 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.md),
          color: AppColors.surface.withValues(alpha: 0.92),
          border: Border.all(color: AppColors.gold, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.gold.withValues(alpha: 0.35),
              blurRadius: 16,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.sentiment_satisfied_alt_rounded,
              color: AppColors.gold,
              size: 26,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                l10n.coachMessyBottom,
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
