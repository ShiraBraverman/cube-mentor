import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_state.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/move_words.dart';
import '../../../core/solver/solve_step.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/glass.dart';
import '../../../core/theme/sticker_palette.dart';
import '../../../core/theme/ui_kit.dart';
import '../../../shared/widgets/game_glyphs.dart';
import '../../../shared/widgets/sticker_burst.dart';
import '../../../shared/widgets/cube_icons/cube_icons.dart';
import '../../academy/widgets/hold_prompt.dart';
import 'cube_preview.dart';

/// Asks how to solve the playground cube, like the post-scan review: Fast
/// Solve (the primary, highlighted choice) or the guided 3-crown solve.
/// Returns null when dismissed.
Future<SolveMethod?> showSolveChoiceSheet(BuildContext context) =>
    showModalBottomSheet<SolveMethod>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const SolveChoiceSheet(),
    );

/// Content of [showSolveChoiceSheet].
class SolveChoiceSheet extends StatelessWidget {
  const SolveChoiceSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final navigator = Navigator.of(context);
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.85,
          maxWidth: 560,
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 12),
          child: GlassCard(
            key: const ValueKey('solve-choice-sheet'),
            blur: 28,
            borderRadius: AppRadius.lg,
            padding: const EdgeInsetsDirectional.all(AppSpace.gutter),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.solveChoiceTitle, style: textTheme.titleLarge),
                  const SizedBox(height: AppSpace.md),
                  _MethodTile(
                    key: const ValueKey('solve-choice-fast'),
                    primary: true,
                    icon: Icons.bolt_rounded,
                    title: l10n.solveFast,
                    description: l10n.solveChoiceFastDesc,
                    onTap: () => navigator.pop(SolveMethod.fast),
                  ),
                  const SizedBox(height: AppSpace.sm),
                  _MethodTile(
                    key: const ValueKey('solve-choice-guided'),
                    icon: Icons.auto_awesome_motion_rounded,
                    title: l10n.solveLearn,
                    description: l10n.solveChoiceGuidedDesc,
                    onTap: () => navigator.pop(SolveMethod.layerByLayer),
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

class _MethodTile extends StatelessWidget {
  const _MethodTile({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
    this.primary = false,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accent = primary ? AppColors.accent : AppColors.accentSecondary;
    return GlassCard(
      onTap: onTap,
      selected: primary,
      accent: accent,
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.md,
        AppSpace.md,
        AppSpace.sm,
        AppSpace.md,
      ),
      child: Row(
        children: [
          AccentIcon(icon: icon, color: accent, glow: primary),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(description, style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: AppSpace.xs),
          // Mirrors automatically in RTL (matchTextDirection).
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.textTertiary,
          ),
        ],
      ),
    );
  }
}

/// What the user picked on the [GuidedSolvedDialog].
enum GuidedSolvedAction { solveAgain, home }

/// Celebration at the end of a guided (step-by-step) solve: "Solved!",
/// then Solve again (the same cube from its first step) or Back to Home.
class GuidedSolvedDialog extends StatelessWidget {
  const GuidedSolvedDialog({super.key, this.moves});

  /// Moves the solve took ("Solved in 42 moves!"); null says "Solved!".
  final int? moves;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final navigator = Navigator.of(context);
    return Dialog(
      key: const ValueKey('guided-solved'),
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpace.gutter,
        vertical: AppSpace.lg,
      ),
      child: GlassCard(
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
              // Cube-sticker confetti bursts out of the badge.
              const Center(
                child: StickerBurst(
                  spread: 2.2,
                  child: CubeIconTile(
                    accent: AppColors.gold,
                    size: 84,
                    glow: true,
                    child: AnimatedSolveCubeIcon(),
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.md),
              Text(
                moves == null
                    ? l10n.guidedSolvedTitle
                    : l10n.solvedInMoves(moves!),
                key: const ValueKey('guided-solved-title'),
                textAlign: TextAlign.center,
                style: textTheme.headlineMedium?.copyWith(
                  color: AppColors.gold,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpace.xs),
              Text(
                l10n.guidedSolvedBody,
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpace.lg),
              FilledButton.icon(
                key: const ValueKey('guided-solved-again'),
                onPressed: () => navigator.pop(GuidedSolvedAction.solveAgain),
                icon: const Icon(Icons.replay_rounded),
                label: Text(l10n.solveAgain, textAlign: TextAlign.center),
              ),
              const SizedBox(height: AppSpace.xs),
              OutlinedButton.icon(
                key: const ValueKey('guided-solved-home'),
                onPressed: () => navigator.pop(GuidedSolvedAction.home),
                icon: const Icon(Icons.home_rounded),
                label: Text(l10n.backToHome, textAlign: TextAlign.center),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Celebration at the end of a Fast Solve ("Solved in 23 moves!") or of a
/// pattern ("Pattern done in 15 moves!"), before the rating prompt.
class SolvedCelebrationDialog extends StatelessWidget {
  const SolvedCelebrationDialog({
    super.key,
    required this.moves,
    this.pattern = false,
  });

  final int moves;

  /// A Pattern Library pattern was made (not a cube solved).
  final bool pattern;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Dialog(
      key: const ValueKey('solved-celebration'),
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpace.gutter,
        vertical: AppSpace.lg,
      ),
      child: GlassCard(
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
              // Cube-sticker confetti bursts out of the badge, for a solve
              // and a finished pattern alike.
              const Center(
                child: StickerBurst(
                  key: ValueKey('solved-celebration-confetti'),
                  spread: 2.2,
                  child: CubeIconTile(
                    accent: AppColors.gold,
                    size: 84,
                    glow: true,
                    child: AnimatedSolveCubeIcon(),
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.md),
              Text(
                pattern
                    ? l10n.patternDoneInMoves(moves)
                    : l10n.solvedInMoves(moves),
                key: const ValueKey('solved-celebration-title'),
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.gold,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpace.xs),
              Text(
                pattern ? l10n.patternDoneBody : l10n.solvedCelebrationBody,
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpace.lg),
              FilledButton.icon(
                key: const ValueKey('solved-celebration-ok'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                onPressed: () => Navigator.of(context).pop(),
                icon: const GameGlyph(
                  Glyph.burst,
                  size: 22,
                  color: AppColors.onAccent,
                ),
                label: Text(
                  l10n.celebrationContinue,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Something went wrong?" during a Fast Solve: a friendly nudge to rescan
/// the cube, which also gives a shorter solve from where it is now.
/// Resolves to true when the user chose to rescan.
class RescanPromptDialog extends StatelessWidget {
  const RescanPromptDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final navigator = Navigator.of(context);
    return Dialog(
      key: const ValueKey('solve-rescan-dialog'),
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpace.gutter,
        vertical: AppSpace.lg,
      ),
      child: GlassCard(
        blur: 28,
        selected: true,
        borderRadius: AppRadius.lg,
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpace.gutter,
          AppSpace.lg,
          AppSpace.gutter,
          AppSpace.sm,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(
                child: AccentIcon(
                  icon: Icons.photo_camera_rounded,
                  color: AppColors.accent,
                  size: 52,
                ),
              ),
              const SizedBox(height: AppSpace.md),
              Text(
                l10n.solveSomethingWrong,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpace.xs),
              Text(
                l10n.solveRescanBody,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpace.lg),
              FilledButton.icon(
                key: const ValueKey('solve-rescan-now'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                onPressed: () => navigator.pop(true),
                icon: const Icon(Icons.photo_camera_rounded),
                label: Text(l10n.solveRescanNow, textAlign: TextAlign.center),
              ),
              TextButton(
                key: const ValueKey('solve-rescan-keep'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.textSecondary,
                ),
                onPressed: () => navigator.pop(false),
                child: Text(l10n.solveKeepGoing, textAlign: TextAlign.center),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Hold your cube like this", shown once a scanned (or hand-entered) cube
/// opens in the solver and before Move 1: which color goes on top and which
/// faces the user. After a camera scan the bottom face was the last one
/// shown to the camera, so [flipBack] adds an animated cue for tipping the
/// cube back to the scanning front.
///
/// [top] and [front] are the logical center colors (odd cubes); even cubes
/// have no fixed centers, so the prompt names the scanned faces instead.
/// The whole-cube turn that brings white down and yellow up on a 3x3,
/// exactly like the first move of the guided (beginner's method) solver;
/// null when white is already down.
String? yellowUpRotation(CubeState cube) {
  const faces = [
    kNormalUp,
    kNormalRight,
    kNormalFront,
    kNormalDown,
    kNormalLeft,
    kNormalBack,
  ];
  const rotations = ['x2', 'z', "x'", '', "z'", 'x'];
  final n = cube.size;
  if (n.isEven) return null;
  for (final (i, normal) in faces.indexed) {
    if (cube.faceColors(normal)[n * n ~/ 2] == StickerColor.white) {
      return rotations[i].isEmpty ? null : rotations[i];
    }
  }
  return null;
}

class HoldCubeDialog extends StatelessWidget {
  const HoldCubeDialog({
    super.key,
    this.top,
    this.front,
    this.bottom,
    this.flipBack = false,
    this.flipYellowFrom,
    this.cube,
  });

  /// The scanned cube in the hold to reach, drawn in 3D so it can be matched
  /// with the real one at a glance; without it the two center colors show.
  final CubeState? cube;

  /// Set when the cube must first be flipped yellow-up (the one orientation
  /// rule of the guided solve and the Academy): the color on top now.
  final StickerColor? flipYellowFrom;

  final StickerColor? top;
  final StickerColor? front;

  /// Center color of the bottom face, shown first by the flip cue.
  final StickerColor? bottom;
  final bool flipBack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = StickerPalette.schemeOf(context);
    final top = this.top;
    final front = this.front;
    final named = top != null && front != null;
    final flipYellow = flipYellowFrom != null;
    return Dialog(
      key: const ValueKey('hold-cube'),
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpace.gutter,
        vertical: AppSpace.lg,
      ),
      child: GlassCard(
        blur: 28,
        selected: true,
        accent: AppColors.accentSecondary,
        borderRadius: AppRadius.lg,
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpace.gutter,
          AppSpace.lg,
          AppSpace.gutter,
          AppSpace.md,
        ),
        // The text scrolls on a short screen or with a large font; the
        // Ready button stays pinned in view below it.
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      flipYellow ? l10n.holdFlipYellowTitle : l10n.holdTitle,
                      key: const ValueKey('hold-cube-title'),
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: AppSpace.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (flipYellow)
                          FlipBackCue(
                            key: const ValueKey('hold-cube-flip-yellow'),
                            from: flipYellowFrom,
                            to: StickerColor.yellow,
                          )
                        else if (flipBack)
                          FlipBackCue(from: bottom, to: front),
                        if ((flipBack || flipYellow) && (named || cube != null))
                          const SizedBox(width: AppSpace.lg),
                        if (cube case final cube?)
                          SizedBox.square(
                            key: const ValueKey('hold-cube-picture'),
                            dimension: 116,
                            child: CubePreview(size: cube.size, cube: cube),
                          )
                        else if (named)
                          SizedBox(
                            width: 48,
                            height: 56,
                            child: FittedBox(
                              child: HoldSwatch(top: top, front: front),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpace.md),
                    // What to do first, in bold; the how-to is the small print.
                    Text(
                      named
                          ? holdPrompt(l10n, top, front, scheme: scheme)
                          : l10n.holdPromptScanned,
                      key: const ValueKey('hold-cube-prompt'),
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (flipYellow) ...[
                      const SizedBox(height: AppSpace.xs),
                      Text(
                        l10n.holdFlipYellowBody,
                        key: const ValueKey('hold-cube-flip-yellow-body'),
                        textAlign: TextAlign.center,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ] else if (flipBack) ...[
                      const SizedBox(height: AppSpace.xs),
                      Text(
                        l10n.holdFlipBack,
                        key: const ValueKey('hold-cube-flip'),
                        textAlign: TextAlign.center,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpace.lg),
            FilledButton.icon(
              key: const ValueKey('hold-cube-ready'),
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.check_rounded),
              label: Text(l10n.holdReady, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}

/// Looping cue for the return flip after a scan: a face in the bottom
/// color tips away while the front color tips back in from the top, the
/// way the cube turns in the hand.
class FlipBackCue extends StatefulWidget {
  const FlipBackCue({super.key, this.from, this.to, this.size = 56});

  final StickerColor? from;
  final StickerColor? to;
  final double size;

  @override
  State<FlipBackCue> createState() => _FlipBackCueState();
}

class _FlipBackCueState extends State<FlipBackCue>
    with SingleTickerProviderStateMixin {
  /// The flip plays a few times, then rests on the front face.
  static const int _plays = 3;
  int _played = 0;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..addStatusListener(_onStatus);

  void _onStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    if (++_played < _plays) _controller.forward(from: 0);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (_played == 0 && !_controller.isAnimating) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = StickerPalette.of(context);
    final size = widget.size;
    final from = widget.from == null
        ? AppColors.glassFillStrong
        : palette[widget.from]!;
    final to = widget.to == null ? AppColors.accent : palette[widget.to]!;
    Widget face(Color color) => Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size * 0.18),
        border: Border.all(color: AppColors.cubeBody, width: 3),
      ),
    );
    return SizedBox(
      key: const ValueKey('hold-cube-flip-cue'),
      width: size * 1.5,
      height: size * 1.4,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          // Rest on the bottom face, flip, then rest on the front face.
          final t = Curves.easeInOutCubic.transform(
            ((_controller.value - 0.15) / 0.5).clamp(0.0, 1.0),
          );
          final leaving = t < 0.5;
          // The face tips away downward, the next one comes in from above.
          final angle = leaving ? t * math.pi : (t - 1) * math.pi;
          return Stack(
            alignment: Alignment.center,
            children: [
              Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.003)
                  ..rotateX(angle),
                child: face(leaving ? from : to),
              ),
              // Physical motion: never mirrored.
              const Positioned(
                top: 0,
                right: 0,
                child: Icon(
                  Icons.rotate_left_rounded,
                  color: AppColors.accentSecondary,
                  size: 24,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
