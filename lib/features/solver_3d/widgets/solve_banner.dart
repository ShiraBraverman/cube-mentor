import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/celebration/celebration.dart';
import '../../../core/cube/color_scheme.dart';
import '../../../core/cube/facelets.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/move_words.dart';
import '../../../core/solver/cube_solver.dart';
import '../../../core/solver/solve_stages.dart';
import '../../../core/solver/solve_step.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/glass.dart';
import '../../../core/theme/screen_room.dart';
import '../../../core/theme/sticker_palette.dart';
import '../../../shared/widgets/game_glyphs.dart';
import '../../academy/model/cue_text.dart';
import '../../academy/model/move_chunks.dart';
import '../../academy/widgets/lesson_coach.dart';
import '../model/cube_session.dart';
import '../../../core/l10n/crown_words.dart';
import '../../academy/widgets/lesson_intro.dart';
import 'crown_tracker.dart';
import 'cube_viewport.dart';
import 'move_instruction.dart';
import 'stage_header.dart';

/// Dock under the cube explaining the current solution step. It never
/// covers the cube and celebrates once the cube is solved.
///
/// Guided solves (and pattern or scramble guides) look like an Academy
/// practice round, always open: the stage and its progress, the catchy name
/// of the algorithm on screen, its moves as boxes joined by arrows with the
/// current one lit in green, and the green "why" box: a checklist of the
/// sub-steps for the piece being solved ("take the corner out", "line it
/// up", "tuck it in") that tick green as they are done. A Fast Solve stays
/// bare: the live move counter and the move to make.
class SolveBanner extends ConsumerStatefulWidget {
  const SolveBanner({
    super.key,
    required this.size,
    this.guideDoneAction,
    this.onSolveAgain,
    this.onHome,
  });

  final int size;

  /// "Solve again" and "Back to Home" on the "Solved!" card that ends a
  /// solver solution (Guided or Fast); hidden when null.
  final VoidCallback? onSolveAgain;
  final VoidCallback? onHome;

  /// What to do next once a guide (pattern or scramble) is played through,
  /// e.g. "now solve it" buttons after the daily scramble guide.
  final Widget? guideDoneAction;

  @override
  ConsumerState<SolveBanner> createState() => _SolveBannerState();
}

class _SolveBannerState extends ConsumerState<SolveBanner> {
  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(cubeSessionProvider(size));
    if (session.steps.isEmpty) return const SizedBox.shrink();
    final textTheme = Theme.of(context).textTheme;
    final step = session.currentStep;
    final index = session.currentStepIndex;
    final total = session.steps.length;
    final complete = step == null && index >= total;
    // Stages, never move counts: a 6x6 solution has hundreds of moves.
    final plan = StagePlan.forSteps(session.steps, size);
    final stage = plan.stageAt(index);
    final stageProgress = stage?.progressAt(index) ?? index / total;
    final secondary = textTheme.bodySmall?.copyWith(
      color: AppColors.textSecondary,
    );
    // Fast solutions (2x2, 3x3) are short: their move count is the point.
    final fast =
        session.solvedWith == SolveMethod.fast &&
        kFastSolveSizes.contains(size);
    // Big cubes and smaller phones: a tighter dock, so the cube gets the
    // room. The text scrolls, it never shrinks for this.
    final room = ScreenRoom.of(context);
    final compact = isBigCube(size) || room.isSnug;

    if (complete) {
      final guided = session.steps.any((s) => s.hasCrown);
      // The daily scramble guide ends on a scrambled cube: never "Solved!".
      final scrambleGuide = session.steps.first.phaseName == 'dailyScramble';
      final Widget summary;
      if (fast) {
        summary = FastMoveBadge(size: size, moves: session.playback.length);
      } else if (session.solvedWith == null && stage == null) {
        summary = Padding(
          padding: const EdgeInsets.only(top: 4),
          child: GuideCounterPill(
            phase: session.steps.first.phaseName,
            current: total,
            total: total,
          ),
        );
      } else {
        summary = Text(
          l10n.solveAllStagesDone,
          key: const ValueKey('solve-summary'),
          style: secondary,
        );
      }
      // A solver solution (Guided or Fast) ends in a personal celebration;
      // patterns and scramble guides just say they are done.
      if (session.solvedWith != null) {
        final onSolveAgain = widget.onSolveAgain;
        final onHome = widget.onHome;
        final hasActions = onSolveAgain != null || onHome != null;
        // Compact buttons: the dock sits under the cube on a small phone.
        final buttonStyle = ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(0, 48)),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: AppSpace.xs),
          ),
          textStyle: WidgetStatePropertyAll(
            textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        );
        Widget label(IconData icon, String text) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: 6),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(text, maxLines: 1),
              ),
            ),
          ],
        );
        return Column(
          key: const ValueKey('solve-complete'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CelebrationCard(
              compact: true,
              message: l10n.celebrateCubeSolved,
              glyph: Glyph.trophy,
              // All three crowns finished.
              trailing: guided ? const CrownTracker(active: kCrowns + 1) : null,
              footer: summary,
            ),
            if (hasActions) ...[
              const SizedBox(height: AppSpace.xs),
              Row(
                children: [
                  if (onSolveAgain != null)
                    Expanded(
                      child: FilledButton(
                        key: const ValueKey('solved-again'),
                        style: buttonStyle,
                        onPressed: session.isIdle ? onSolveAgain : null,
                        child: label(Icons.replay_rounded, l10n.solveAgain),
                      ),
                    ),
                  if (onSolveAgain != null && onHome != null)
                    const SizedBox(width: AppSpace.xs),
                  if (onHome != null)
                    Expanded(
                      child: OutlinedButton(
                        key: const ValueKey('solved-home'),
                        style: buttonStyle,
                        onPressed: onHome,
                        child: label(Icons.home_rounded, l10n.backToHome),
                      ),
                    ),
                ],
              ),
            ],
          ],
        );
      }
      return GlassCard(
        selected: true,
        accent: AppColors.accentSecondary,
        borderRadius: AppRadius.md,
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpace.md,
          AppSpace.sm,
          AppSpace.xxs,
          AppSpace.sm,
        ),
        child: Column(
          key: const ValueKey('solve-complete'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                if (scrambleGuide)
                  const Icon(
                    Icons.shuffle_on_rounded,
                    color: AppColors.accentSecondary,
                  )
                else
                  const GameGlyph(
                    Glyph.burst,
                    color: AppColors.accentSecondary,
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        scrambleGuide
                            ? l10n.dailyScrambledTitle
                            : l10n.solveComplete,
                        key: const ValueKey('guide-complete-title'),
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.accentSecondary,
                        ),
                      ),
                      summary,
                    ],
                  ),
                ),
              ],
            ),
            if (widget.guideDoneAction case final action?) ...[
              const SizedBox(height: AppSpace.xs),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpace.xs),
                child: action,
              ),
            ],
          ],
        ),
      );
    }
    if (step == null) return const SizedBox.shrink();

    final move = session.playback[index];
    final wholeCube = move.fromLayer == 0 && move.toLayer == size - 1;
    // Half made by hand: show what is left of the move.
    final shown = session.guideMove ?? move;

    if (fast) {
      // Fast Solve stays bare: the live "Move 3 / 17" counter, the move to
      // make and, mid double turn, the hand hint. No stage title,
      // explanation.
      return GlassCard(
        key: const ValueKey('solve-dock'),
        selected: true,
        accent: AppColors.accent,
        borderRadius: AppRadius.md,
        padding: EdgeInsetsDirectional.fromSTEB(
          AppSpace.sm,
          compact ? 2 : AppSpace.xs,
          AppSpace.xxs,
          compact ? 2 : AppSpace.xs,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(
                top: 2,
                bottom: AppSpace.xxs,
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FastMoveCounter(current: index + 1, total: total),
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: MoveInstructionTile(
                key: ValueKey('solve-move-$index-${shown.notation}'),
                move: shown,
                size: size,
                badgeSize: compact ? 38 : 46,
              ),
            ),
            if (session.stepHint case final hint?)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  top: AppSpace.xxs,
                  end: AppSpace.xs,
                ),
                child: StepHintText(hint: hint),
              ),
          ],
        ),
      );
    }

    // The group of moves on screen (one explanation, e.g. "tuck the corner
    // in") and the run of groups about the same piece.
    final steps = session.steps;
    final group = _span(steps, index, _sameGroup);
    final run = _span(steps, index, _samePiece);
    final groupMoves = [
      for (var i = group.start; i < group.end; i++)
        if (i < session.playback.length) session.playback[i],
    ];
    final notation = [
      for (var i = group.start; i < group.end; i++) steps[i].moveNotation,
    ].join(' ');
    final chunks = chunkMoves(notation);
    final named = chunks.length == 1 && chunks.single.named
        ? chunkTitle(l10n, chunks.single)
        : '';
    final scheme = StickerPalette.schemeOf(context);
    final items = <CoachItem>[];
    var g = run.start;
    while (g < run.end) {
      final span = _span(steps, g, _sameGroup);
      final end = span.end > run.end ? run.end : span.end;
      final text = solveExplanation(l10n, steps[g], scheme: scheme);
      final state = index >= end
          ? CoachItemState.done
          : (index >= g ? CoachItemState.current : CoachItemState.upcoming);
      if (text.isNotEmpty) {
        if (items.isNotEmpty && items.last.text == text) {
          final last = items.removeLast();
          items.add(
            CoachItem(
              text,
              last.state == CoachItemState.current ||
                      state == CoachItemState.current
                  ? CoachItemState.current
                  : state,
            ),
          );
        } else {
          items.add(CoachItem(text, state));
        }
      }
      g = end;
    }

    final heading = stage != null
        ? StageHeader(
            stage: stage,
            progress: stageProgress,
            // Big cubes: the crown's sub-step under the stage.
            subStepLabel: stage.kind == StageKind.crown
                ? step.subStepLabel
                : null,
            subStepName: stage.kind == StageKind.crown
                ? subStepTitle(l10n, step.crown, step.subStep)
                : null,
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Patterns, lessons, scramble guides: what it is and how
              // far, with an explicit "Step 10 / 30" counter.
              Row(
                children: [
                  Expanded(
                    child: Text(
                      solvePhaseTitle(l10n, step.phaseName),
                      key: const ValueKey('stage-title'),
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: AppSpace.xs),
                  GuideCounterPill(
                    phase: step.phaseName,
                    current: index + 1,
                    total: total,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              StageProgressBar(value: stageProgress),
            ],
          );

    // The active step glows.
    return GlassCard(
      key: const ValueKey('solve-dock'),
      selected: true,
      accent: AppColors.accent,
      borderRadius: AppRadius.md,
      padding: EdgeInsetsDirectional.fromSTEB(
        AppSpace.sm,
        compact ? 2 : AppSpace.xs,
        AppSpace.xs,
        compact ? 4 : AppSpace.xs,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: heading),
              if (step.hasCrown)
                IconButton(
                  key: const ValueKey('solve-intro-open'),
                  tooltip: l10n.introShowGoal,
                  style: room == ScreenRoom.tight
                      ? IconButton.styleFrom(
                          minimumSize: const Size(48, 40),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        )
                      : null,
                  onPressed: () => showSubStepIntro(
                    context,
                    crown: step.crown,
                    subStep: step.subStep,
                  ),
                  icon: const Icon(Icons.flag_circle_outlined, size: 20),
                ),
            ],
          ),
          SizedBox(height: compact ? 2 : AppSpace.xxs),
          if (named.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                named,
                key: const ValueKey('solve-algorithm-name'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleSmall?.copyWith(
                  color: AppColors.accentSecondary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          // The moves of this group, joined by arrows, the current one lit.
          Semantics(
            label: moveInstruction(l10n, shown, size).text(l10n),
            child: SizedBox(
              key: ValueKey('solve-move-$index-${shown.notation}'),
              height: compact ? 36 : 40,
              child: RhythmChips(
                moves: groupMoves,
                active: index - group.start,
                size: size,
              ),
            ),
          ),
          SizedBox(height: compact ? 4 : 6),
          ConstrainedBox(
            constraints: BoxConstraints(
              // The method was chosen after the scan (no switch here): the
              // room goes to the larger, scrolling checklist.
              minHeight: compact ? 48 : 60,
              maxHeight: switch (room) {
                ScreenRoom.tight => 56,
                _ => compact ? 84 : 112,
              },
            ),
            child: CoachChecklist(
              key: const ValueKey('solve-explanation'),
              items: items.isEmpty
                  ? [
                      CoachItem(
                        moveInstruction(l10n, shown, size).text(l10n),
                        CoachItemState.current,
                      ),
                    ]
                  : items,
              leading: session.stepHint == null
                  ? null
                  : StepHintText(hint: session.stepHint!),
              dense: isBigCube(size),
            ),
          ),
          // How to make a move, once, on the very first step.
          if (index == 0 && session.stepHint == null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                wholeCube ? l10n.guideRotateHint : l10n.guideSwipeHint,
                key: const ValueKey('solve-howto'),
                style: secondary,
              ),
            ),
        ],
      ),
    );
  }
}

/// Steps [index] belongs to with its neighbors that [same] groups with it.
({int start, int end}) _span(
  List<SolveStep> steps,
  int index,
  bool Function(SolveStep a, SolveStep b) same,
) {
  var start = index;
  while (start > 0 && same(steps[start - 1], steps[index])) {
    start--;
  }
  var end = index + 1;
  while (end < steps.length && same(steps[end], steps[index])) {
    end++;
  }
  return (start: start, end: end);
}

/// Moves told by one explanation (e.g. the moves tucking a corner in).
bool _sameGroup(SolveStep a, SolveStep b) =>
    a.explanationKey == b.explanationKey && _samePiece(a, b);

/// Moves about the same piece of the same stage.
bool _samePiece(SolveStep a, SolveStep b) =>
    a.phaseName == b.phaseName &&
    a.pieceColors == b.pieceColors &&
    a.crown == b.crown &&
    a.subStep == b.subStep;

/// "Step 10 / 30" (patterns, lessons) or "Move 3 / 15" (the daily scramble
/// guide): where a scripted guide stands, updated on every move.
class GuideCounterPill extends StatelessWidget {
  const GuideCounterPill({
    super.key,
    required this.phase,
    required this.current,
    required this.total,
  });

  final String phase;
  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = phase == 'dailyScramble'
        ? l10n.guideMoveCounter(current, total)
        : l10n.guideStepCounter(current, total);
    return Container(
      key: const ValueKey('guide-counter'),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.5)),
      ),
      child: Text(
        label,
        maxLines: 1,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w800,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}

/// Live position in a Fast solution, "Move 3 / 17", updated on every
/// move so the user always knows how far along the solution they are.
class FastMoveCounter extends StatelessWidget {
  const FastMoveCounter({
    super.key,
    required this.current,
    required this.total,
  });

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      key: const ValueKey('fast-move-count'),
      padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 12, 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        gradient: LinearGradient(
          colors: [
            AppColors.gold.withValues(alpha: 0.28),
            AppColors.accentWarm.withValues(alpha: 0.16),
          ],
        ),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.bolt_rounded, size: 18, color: AppColors.gold),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              l10n.fastMoveCounter(current, total),
              key: const ValueKey('fast-move-live'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.gold,
                fontWeight: FontWeight.w800,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Headline of a Fast solution as a ratio against the cube's move bound:
/// "17 / 20 moves" (3x3) or "9 / 11 moves" (2x2, always optimal), so it is
/// clear at a glance how short the solution is. Falls back to "Solved in N
/// moves!" in the rare case a solution runs past the bound.
class FastMoveBadge extends StatelessWidget {
  const FastMoveBadge({super.key, required this.size, required this.moves});

  final int size;
  final int moves;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final limit = kFastSolveMoveLimit[size];
    final withinLimit = limit != null && moves <= limit;
    final label = withinLimit
        ? l10n.fastSolveRatio(moves, limit)
        : l10n.fastSolveMoves(moves);
    final badge = Container(
      key: const ValueKey('fast-move-count'),
      padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 12, 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        gradient: LinearGradient(
          colors: [
            AppColors.gold.withValues(alpha: 0.28),
            AppColors.accentWarm.withValues(alpha: 0.16),
          ],
        ),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.6)),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withValues(alpha: 0.22),
            blurRadius: 14,
            spreadRadius: -4,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.bolt_rounded, size: 18, color: AppColors.gold),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              key: const ValueKey('fast-move-ratio'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.gold,
                fontWeight: FontWeight.w800,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
    if (!withinLimit) return badge;
    return Tooltip(message: l10n.fastSolveRatioTooltip(limit), child: badge);
  }
}

/// Mid-move encouragement once part of a double or wide turn was swiped.
class StepHintText extends StatelessWidget {
  const StepHintText({super.key, required this.hint});

  final StepHint hint;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      key: ValueKey('step-hint-${hint.name}'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsetsDirectional.only(top: 1, end: 4),
          child: Icon(
            Icons.thumb_up_alt_rounded,
            size: 14,
            color: AppColors.accentSecondary,
          ),
        ),
        Expanded(
          child: Text(
            switch (hint) {
              StepHint.halfway => l10n.halfTurnHalfway,
              StepHint.wideInner => l10n.wideTurnInner,
              StepHint.wideOuter => l10n.wideTurnOuter,
              StepHint.wideMore => l10n.wideTurnMore,
            },
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.accentSecondary,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// Localized title of a solver phase key.
String solvePhaseTitle(AppLocalizations l10n, String phase) => switch (phase) {
  'optimal2x2' => l10n.phaseOptimal2x2,
  'kociembaPhase1' => l10n.phaseKociemba1,
  'kociembaPhase2' => l10n.phaseKociemba2,
  'lblCross' => l10n.phaseLblCross,
  'lblCorners' => l10n.phaseLblCorners,
  'lblMiddle' => l10n.phaseLblMiddle,
  'lblYellowCross' => l10n.phaseLblYellowCross,
  'lblYellowEdges' => l10n.phaseLblYellowEdges,
  'lblYellowCorners' => l10n.phaseLblYellowCorners,
  'lblYellowCornersOrient' => l10n.phaseLblYellowCornersOrient,
  'reductionCenters' => l10n.phaseReductionCenters,
  'reductionEdges' => l10n.phaseReductionEdges,
  'reductionEdgeParity' => l10n.phaseReductionEdgeParity,
  'reductionOllParity' => l10n.phaseReductionOllParity,
  'reductionPllParity' => l10n.phaseReductionPllParity,
  'pattern' => l10n.phasePattern,
  'dailyScramble' => l10n.phaseDailyScramble,
  'twoFirstLayer' => l10n.stageTwoFirstLayer,
  'twoTopColor' => l10n.stageTwoTopColor,
  'twoFinish' => l10n.stageTwoFinish,
  _ => phase,
};

/// Localized explanation of a step's sub-goal.
String solveExplanation(
  AppLocalizations l10n,
  SolveStep step, {
  CubeColorScheme scheme = CubeColorScheme.western,
}) {
  final piece = pieceName(l10n, step.pieceColors, scheme: scheme);
  return switch (step.explanationKey) {
    'optimal2x2Explain' => l10n.explainOptimal2x2,
    'kociembaPhase1Explain' => l10n.explainKociemba1,
    'kociembaPhase2Explain' => l10n.explainKociemba2,
    'lblOrientExplain' => l10n.explainLblOrient,
    'lblCrossEdge' => l10n.explainLblCrossEdge(piece),
    'lblDaisyPetal' => l10n.explainLblDaisyPetal(piece),
    'lblDaisyAlign' => l10n.explainLblDaisyAlign(piece),
    'lblDaisyDrop' => l10n.explainLblDaisyDrop(piece),
    'lblCornerExtract' => l10n.explainLblCornerExtract(piece),
    'lblCornerAlign' => l10n.explainLblCornerAlign(piece),
    'lblCornerInsert' => l10n.explainLblCornerInsert(piece),
    'lblMiddleExtract' => l10n.explainLblMiddleExtract(piece),
    'lblMiddleAlign' => l10n.explainLblMiddleAlign(piece),
    'lblMiddleRight' => l10n.explainLblMiddleRight(piece),
    'lblMiddleLeft' => l10n.explainLblMiddleLeft(piece),
    'lblYellowCrossAlign' => l10n.explainLblYellowCrossAlign,
    'lblYellowCrossAlg' => l10n.explainLblYellowCrossAlg,
    'lblYellowEdgesAlign' => l10n.explainLblYellowEdgesAlign,
    'lblYellowEdgesAlg' => l10n.explainLblYellowEdgesAlg,
    'lblYellowCornersAlg' => l10n.explainLblYellowCornersAlg,
    'lblNextCorner' => l10n.explainLblNextCorner,
    'lblCornerTwist' => l10n.explainLblCornerTwist,
    'lblFinalAlign' => l10n.explainLblFinalAlign,
    'reductionCenterBlock' => l10n.explainReductionCenterBlock,
    'reductionCenterCycle' => l10n.explainReductionCenterCycle(piece),
    'reductionParityCenters' => l10n.explainReductionParityCenters,
    'reductionEdgeCycle' => l10n.explainReductionEdgeCycle(piece),
    'reductionEdgeParity' => l10n.explainReductionEdgeParity,
    'reductionOllParity' => l10n.explainReductionOllParity,
    'reductionPllParity' => l10n.explainReductionPllParity,
    'patternStep' => l10n.explainPatternStep,
    'dailyScrambleStep' => l10n.explainDailyScramble,
    'twoFirstLayerExplain' => l10n.explainTwoFirstLayer,
    'twoTopColorExplain' => l10n.explainTwoTopColor,
    'twoFinishExplain' => l10n.explainTwoFinish,
    _ => '',
  };
}

/// Localized piece name from logical color letters, e.g. "WR" ->
/// "white-red", named as the colors show under [scheme].
String pieceName(
  AppLocalizations l10n,
  String letters, {
  CubeColorScheme scheme = CubeColorScheme.western,
}) => [
  for (final letter in letters.split(''))
    switch (stickerColorOf(letter)) {
      final color? => colorName(l10n, color, scheme: scheme),
      null => letter,
    },
].join('-');

/// Localized message for a solver error key.
String solveErrorText(AppLocalizations l10n, String code, int size) =>
    switch (code) {
      'unsupported' => l10n.solveUnavailable(size),
      'unavailable' => l10n.solveEngineMissing,
      _ => l10n.solveFailed(code),
    };
