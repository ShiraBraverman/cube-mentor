import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/celebration/celebration.dart';
import '../../../core/cube/cube_move.dart';
import '../../../core/feedback/feedback_service.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/ui_kit.dart';
import '../../../shared/widgets/game_glyphs.dart';
import '../../solver_3d/model/cube_session.dart';
import '../../solver_3d/widgets/cube_viewport.dart';
import '../../solver_3d/widgets/double_turn_badge.dart';
import '../model/cue_text.dart';
import '../model/lesson_algorithms.dart';
import '../model/move_chunks.dart';
import 'hold_prompt.dart';
import 'lesson_coach.dart';

/// Opens the hands-on mini practice of [algorithm] (from lesson
/// [lessonId]) on a live 3D cube: the cube is held as the lesson plays it
/// and starts on the case the algorithm fixes; Next (or a swipe of the
/// layer under the arrow) makes each move, and the last one is cheered.
Future<void> showAlgorithmPractice(
  BuildContext context, {
  required String lessonId,
  required LessonAlgorithm algorithm,
  required int size,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => AlgorithmPracticeSheet(
      lessonId: lessonId,
      algorithm: algorithm,
      size: size,
    ),
  );
}

/// The mini practice of one algorithm (see [showAlgorithmPractice]).
class AlgorithmPracticeSheet extends ConsumerStatefulWidget {
  const AlgorithmPracticeSheet({
    super.key,
    required this.lessonId,
    required this.algorithm,
    required this.size,
  });

  final String lessonId;
  final LessonAlgorithm algorithm;
  final int size;

  @override
  ConsumerState<AlgorithmPracticeSheet> createState() =>
      _AlgorithmPracticeSheetState();
}

class _AlgorithmPracticeSheetState
    extends ConsumerState<AlgorithmPracticeSheet> {
  late final List<CubeMove> _moves = MoveNotation.parseSequence(
    widget.algorithm.moves,
    widget.size,
  );

  /// Bumped each time the last move lands: the celebration card.
  int _cheers = 0;

  CubeSessionController get _controller =>
      ref.read(cubeSessionProvider(widget.size).notifier);

  @override
  void initState() {
    super.initState();
    // Providers cannot change while the tree builds: load right after.
    Future.microtask(() {
      if (mounted) _restart();
    });
  }

  void _restart() {
    final preview = algorithmPreview(
      widget.lessonId,
      widget.algorithm,
      widget.size,
    );
    _controller.loadGuide(
      preview.start,
      _moves,
      phase: 'algorithmPractice',
      explanation: widget.algorithm.kind.name,
    );
    setState(() => _cheers = 0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final size = widget.size;
    final session = ref.watch(cubeSessionProvider(size));
    final preview = algorithmPreview(widget.lessonId, widget.algorithm, size);
    final (top, front) = algorithmHold(widget.algorithm, size);
    final name = chunkTitle(
      l10n,
      MoveChunk(kind: widget.algorithm.kind, start: 0, end: _moves.length),
    );
    // Loaded once the first frame is past; until then nothing is guided.
    final loaded =
        session.hasPlayback && session.playback.length == _moves.length;
    final complete = loaded && session.isComplete && session.isIdle;
    final busy = session.isHandTurning || session.isPreviewing;

    ref.listen(
      cubeSessionProvider(size)
          .select((s) => (s.epoch, s.isComplete && s.isIdle)),
      (previous, next) {
        if (previous == null || previous.$1 != next.$1) return;
        if (!previous.$2 && next.$2) {
          ref.read(feedbackProvider).success();
          setState(() => _cheers++);
        }
      },
    );

    final screen = MediaQuery.sizeOf(context);
    // The cube's preferred height; Flexible below shrinks it further when
    // the header, chips, hint and buttons would not fit otherwise.
    final cubeHeight = (screen.height * 0.34).clamp(180.0, 300.0);
    // The modal route keeps only the top inset: keep the card (and its
    // Previous / Next row) above the system navigation bar ourselves.
    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Container(
          key: const ValueKey('algorithm-practice'),
          margin: const EdgeInsets.all(AppSpace.xs),
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpace.md,
            AppSpace.xs,
            AppSpace.xs,
            AppSpace.sm,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: AppColors.backgroundTop.withValues(alpha: 0.97),
            border: Border.all(color: AppColors.glassBorder),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.fitness_center_rounded,
                    size: 20,
                    color: AppColors.accentSecondary,
                  ),
                  const SizedBox(width: AppSpace.xs),
                  Expanded(
                    child: Text(
                      name,
                      key: const ValueKey('algorithm-practice-name'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.accentSecondary,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  IconButton(
                    key: const ValueKey('algorithm-practice-close'),
                    tooltip: MaterialLocalizations.of(context)
                        .closeButtonTooltip,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  end: AppSpace.xs,
                  bottom: AppSpace.xxs,
                ),
                child: Text(
                  algorithmPurpose(
                    l10n,
                    widget.lessonId,
                    size,
                    widget.algorithm.kind,
                  ),
                  key: const ValueKey('algorithm-practice-purpose'),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpace.xs),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: HoldPill(
                    key: const ValueKey('algorithm-practice-hold'),
                    top: top,
                    front: front,
                    onTap: () {
                      ref.read(feedbackProvider).tap();
                      _controller.resetView();
                    },
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.xs),
              Flexible(
                child: SizedBox(
                  height: cubeHeight,
                  child: Stack(
                    children: [
                      const Positioned.fill(child: CubeStage(intensity: 0.7)),
                      Positioned.fill(
                        child: CubeViewport(size: size, muted: preview.muted),
                      ),
                      PositionedDirectional(
                        top: AppSpace.xs,
                        start: 0,
                        end: 0,
                        child: Center(child: DoubleTurnBadge(size: size)),
                      ),
                      if (_cheers > 0)
                        Positioned.fill(
                          child: IgnorePointer(
                            child: Align(
                              alignment: const Alignment(0, -0.2),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpace.xs,
                                ),
                                child: CelebrationCard(
                                  key: ValueKey(
                                    'algorithm-practice-done-$_cheers',
                                  ),
                                  compact: true,
                                  solid: true,
                                  message: name,
                                  glyph: Glyph.burst,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.xs),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpace.xs),
                child: SizedBox(
                  height: 40,
                  child: RhythmChips(
                    moves: _moves,
                    active: loaded ? session.playbackIndex : 0,
                    size: size,
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.xs),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpace.xs),
                child: Text(
                  complete ? l10n.celebrateAnon : l10n.guideSwipeHint,
                  key: const ValueKey('algorithm-practice-hint'),
                  style: textTheme.bodyMedium?.copyWith(
                    color: complete
                        ? AppColors.accentSecondary
                        : AppColors.textSecondary,
                    fontWeight: complete ? FontWeight.w800 : FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.sm),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpace.xs),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const ValueKey('algorithm-practice-prev'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 48),
                          foregroundColor: AppColors.textPrimary,
                        ),
                        onPressed: loaded && !busy && session.canStepBack
                            ? () {
                                ref.read(feedbackProvider).step();
                                _controller.stepBack();
                              }
                            : null,
                        icon: const Icon(Icons.arrow_back_rounded, size: 18),
                        label: _label(l10n.lessonPrevious),
                      ),
                    ),
                    const SizedBox(width: AppSpace.sm),
                    Expanded(
                      child: complete
                          ? FilledButton.icon(
                              key: const ValueKey('algorithm-practice-again'),
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(0, 48),
                              ),
                              onPressed: () {
                                ref.read(feedbackProvider).tap();
                                _restart();
                              },
                              icon: const Icon(Icons.replay_rounded, size: 18),
                              label: _label(l10n.algorithmPracticeAgain),
                            )
                          : FilledButton.icon(
                              key: const ValueKey('algorithm-practice-next'),
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(0, 48),
                              ),
                              onPressed:
                                  loaded && !busy && session.canStepForward
                                  ? () {
                                      ref.read(feedbackProvider).step();
                                      _controller.stepForward();
                                    }
                                  : null,
                              // Points the reading way, like the lesson's Next.
                              icon: Transform.flip(
                                flipX:
                                    Directionality.of(context) ==
                                    TextDirection.rtl,
                                child: const Icon(
                                  Icons.skip_next_rounded,
                                  size: 18,
                                ),
                              ),
                              label: _label(l10n.lessonNext),
                            ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _label(String text) =>
      FittedBox(fit: BoxFit.scaleDown, child: Text(text, maxLines: 1));
}
