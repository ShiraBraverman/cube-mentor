import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_move.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/glass.dart';
import '../../solver_3d/widgets/cube_viewport.dart';
import 'fit_text.dart';
import 'lesson_coach.dart';

/// Total height of the coach under the lesson cube: the same on every move
/// and page, so the cube never jumps. Short phones give some of it to the
/// cube, down to [kCoachMinHeight] (the green box scrolls).
const double kCoachHeight = 212;
const double kCoachMinHeight = 136;

/// The lesson coach under the cube, always open (nothing hides behind a
/// "?"): the catchy name of the algorithm on screen with a "2 of 4"
/// counter for repeated triggers, its moves as boxes joined by arrows with
/// the current one lit in green, and the green box saying why these moves
/// are played and which piece they bring home, as a checklist of
/// sub-steps that tick green as they are completed.
class LessonCoach extends StatelessWidget {
  const LessonCoach({
    super.key,
    required this.title,
    required this.moves,
    required this.active,
    required this.size,
    required this.items,
    this.repeat,
    this.captionLeading,
    this.height = kCoachHeight,
  });

  final double height;

  /// Name of the group of moves on screen.
  final String title;
  final List<CubeMove> moves;

  /// Index of the move on screen inside [moves].
  final int active;
  final int size;

  /// Why the moves are played, one line per sub-step.
  final List<CoachItem> items;

  /// Replaces the checklist (e.g. a half-turn hint).
  final Widget? captionLeading;

  /// (n, of) for a repeated trigger: "2 of 4".
  final (int, int)? repeat;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const accent = AppColors.accentSecondary;
    // Short: the frame gives way before the text does.
    final snug = height < 180;
    return SizedBox(
      key: const ValueKey('lesson-coach'),
      height: height,
      child: GlassCard(
        padding: snug
            ? const EdgeInsetsDirectional.fromSTEB(10, 4, 10, 6)
            : const EdgeInsetsDirectional.fromSTEB(10, 6, 10, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 26,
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
                ],
              ),
            ),
            SizedBox(height: snug ? 2 : 4),
            SizedBox(
              height: snug ? 36 : 40,
              child: RhythmChips(moves: moves, active: active, size: size),
            ),
            SizedBox(height: snug ? 4 : 6),
            Expanded(
              child: CoachChecklist(
                items: items,
                leading: captionLeading,
                dense: isBigCube(size),
              ),
            ),
          ],
        ),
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        color: color.withValues(alpha: 0.2),
        border: Border.all(color: color),
      ),
      child: Text(
        l10n.coachRepeatOf(n, of),
        style: Theme.of(context).textTheme.labelLarge
            ?.copyWith(color: color, fontWeight: FontWeight.w900),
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
