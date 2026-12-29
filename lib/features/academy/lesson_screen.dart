import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/app_banner_ad.dart';
import '../../core/celebration/celebration.dart';
import '../../core/cube/color_scheme.dart';
import '../../core/cube/cube_move.dart';
import '../../core/cube/cube_state.dart';
import '../../core/feedback/feedback_service.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/settings/preferences.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/screen_room.dart';
import '../../core/theme/sticker_palette.dart';
import '../../core/theme/ui_kit.dart';
import '../../shared/widgets/game_glyphs.dart';
import '../../shared/widgets/sticker_burst.dart';
import '../solver_3d/model/cube_session.dart';
import '../solver_3d/solver_3d_screen.dart';
import '../solver_3d/widgets/cube_viewport.dart';
import '../solver_3d/widgets/double_turn_badge.dart';
import '../scanner/scanner_screen.dart';
import '../solver_3d/widgets/solve_banner.dart';
import 'academy_screen.dart';
import 'model/academy_progress.dart';
import 'model/cue_text.dart';
import 'model/lesson.dart';
import 'model/lesson_catalog.dart';
import 'model/lesson_goal.dart';
import 'model/move_chunks.dart';
import 'model/walkthrough.dart';
import 'widgets/glossary_note.dart';
import 'widgets/hold_prompt.dart';
import 'widgets/crisp_coach.dart';
import 'widgets/lesson_coach.dart';
import 'widgets/fit_text.dart';
import 'widgets/lesson_intro.dart';
import 'widgets/wing_parity_rule.dart';

/// The four stages of every lesson, shown as pills at the top.
enum LessonStage {
  /// The goal card and the explanations without a demonstration.
  concept,

  /// Guided examples with color-specific callouts.
  examples,

  /// Three practice rounds of the whole step on a well-scrambled cube,
  /// every sticker in its real color.
  practice,

  /// Lesson complete: the next lesson or free practice.
  next,
}

/// One screen of a lesson. Lessons are a flat list of pages grouped into
/// the four [LessonStage]s; Previous / Next walk through them (and through
/// the moves of each demonstration), the stage pills jump between stages.
@immutable
class _Page {
  const _Page(
    this.stage, {
    this.step,
    this.walk,
    this.index = 0,
    this.count = 0,
  });

  final LessonStage stage;

  /// A concept or example part.
  final LessonStep? step;

  /// A stage-3 walkthrough.
  final Walkthrough? walk;

  /// Position among the pages of the same kind.
  final int index;
  final int count;

  bool get isIntro => stage == LessonStage.concept && step == null;
  bool get isDone => stage == LessonStage.next;
  bool get hasDemo => walk != null || (step?.isExample ?? false);
}

List<_Page> _pagesOf(Lesson lesson) {
  final concepts = lesson.concepts;
  final examples = lesson.examples;
  final walks = lesson.rounds;
  return [
    const _Page(LessonStage.concept),
    for (final (i, step) in concepts.indexed)
      _Page(LessonStage.concept, step: step, index: i, count: concepts.length),
    for (final (i, step) in examples.indexed)
      _Page(LessonStage.examples, step: step, index: i, count: examples.length),
    for (final (i, walk) in walks.indexed)
      _Page(LessonStage.practice, walk: walk, index: i, count: walks.length),
    const _Page(LessonStage.next),
  ];
}

/// Plays one lesson in four stages: the concept (goal card and
/// explanations), guided examples, realistic walkthroughs of the whole
/// step, and the choice between the next lesson and free practice.
///
/// Every demonstration runs on the live 3D cube one move at a time (no
/// auto-play, so learners never rush), with arrows for each move, a
/// color-specific callout for each stretch and a `×2` pill on half turns.
class LessonScreen extends ConsumerStatefulWidget {
  const LessonScreen({super.key, required this.lesson});

  final Lesson lesson;

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  late final List<_Page> _pages = _pagesOf(widget.lesson);

  /// Pieces grayed out on concept pages, so the ones the lesson is about
  /// (e.g. the four white edges of the daisy) stand out.
  late final Set<int> _conceptMuted = goalPieces(
    widget.lesson.id,
    CubeState.solved(widget.lesson.size),
  ).muted;

  /// Every visible piece, so a stretch can soften all but its targets.
  late final Set<int> _surface = {
    for (final c in CubeState.solved(widget.lesson.size).cubies)
      if (c.stickers.isNotEmpty) c.id,
  };
  final Map<int, List<WalkBeat>> _beats = {};
  final Map<String, List<MoveChunk>> _chunks = {};
  int _page = 0;

  Lesson get _lesson => widget.lesson;
  _Page get _current => _pages[_page];

  @override
  void initState() {
    super.initState();
    // Providers cannot change while the tree builds: load right after.
    Future.microtask(() {
      if (!mounted) return;
      ref.read(academyProgressProvider.notifier).open(_lesson.id);
    });
  }

  /// The analyzed stretches of page [index]'s demonstration.
  List<WalkBeat> _beatsOf(int index) => _beats.putIfAbsent(index, () {
    final page = _pages[index];
    final target = lessonGoal(_lesson.id).target;
    final walk = page.walk;
    if (walk != null) {
      return analyzeBeats(
        size: _lesson.size,
        setup: walk.setup,
        segments: walk.segments,
        target: target,
      );
    }
    final step = page.step;
    if (step == null || !step.isExample) return const [];
    return analyzeBeats(
      size: _lesson.size,
      setup: step.setup,
      segments: step.segments,
      target: target,
    );
  });

  void _load(_Page page) {
    final size = _lesson.size;
    final controller = ref.read(cubeSessionProvider(size).notifier);
    final walk = page.walk;
    final step = page.step;
    if (walk != null) {
      controller.loadGuide(
        walk.startCube(size),
        walk.demoMoves(size),
        phase: _lesson.id,
        explanation: 'walkthrough${page.index + 1}',
      );
    } else if (step != null) {
      final moves = step.demoMoves(size);
      if (moves.isEmpty) {
        controller.load(step.startCube(size));
      } else {
        controller.loadGuide(
          step.startCube(size),
          moves,
          phase: _lesson.id,
          explanation: step.id,
        );
      }
    }
  }

  void _goTo(int index) {
    if (index == _page) return;
    setState(() {
      _page = index;
      // A cheer belongs to the page it was earned on.
      _roundBursts = 0;
    });
    final page = _pages[index];
    _load(page);
    if (page.isDone) _complete();
  }

  /// Jumps to example (or practice round) [index] of [stage].
  void _jumpWithin(LessonStage stage, int index) {
    ref.read(feedbackProvider).step();
    _goTo(_pages.indexWhere((p) => p.stage == stage && p.index == index));
  }

  /// Jumps to the first page of [stage].
  void _openStage(LessonStage stage) {
    ref.read(feedbackProvider).step();
    _goTo(_pages.indexWhere((p) => p.stage == stage));
  }

  Future<void> _complete() async {
    ref.read(feedbackProvider).success();
    await ref.read(academyProgressProvider.notifier).complete(_lesson.id);
  }

  /// [action] preceded by the soft step-complete tick.
  VoidCallback _ticked(VoidCallback action) => () {
    ref.read(feedbackProvider).step();
    action();
  };

  /// Previous move of this page's demo, else the previous page.
  VoidCallback? _previous(CubeSession session) {
    if (session.isHandTurning || session.isPreviewing) return null;
    if (_current.hasDemo && session.hasPlayback && session.canStepBack) {
      return _ticked(
        ref.read(cubeSessionProvider(_lesson.size).notifier).stepBack,
      );
    }
    return _page > 0 ? _ticked(() => _goTo(_page - 1)) : null;
  }

  /// Next move of this page's demo, else the next page.
  VoidCallback? _next(CubeSession session) {
    if (session.isHandTurning || session.isPreviewing) return null;
    if (_current.hasDemo && session.hasPlayback && session.canStepForward) {
      return _ticked(
        ref.read(cubeSessionProvider(_lesson.size).notifier).stepForward,
      );
    }
    if (_page + 1 >= _pages.length) return null;
    return _ticked(() => _goTo(_page + 1));
  }

  /// "Example 2 of 4" or "Practice 1 of 3"; the explanation has no counter.
  String? _pageLabel(AppLocalizations l10n, _Page page) => switch (page.stage) {
    LessonStage.examples => l10n.lessonExampleOf(page.index + 1, page.count),
    LessonStage.practice => l10n.lessonPracticeOf(page.index + 1, page.count),
    _ => null,
  };

  /// The groups of moves of [beat].
  List<MoveChunk> _chunksOf(WalkBeat beat) =>
      _chunks.putIfAbsent(beat.moves, () => chunkMoves(beat.moves));

  /// The concept callout over the cube (e.g. daisy and petal) was closed;
  /// a small button brings it back.
  bool _wordClosed = false;

  /// Bumped when the top turns all yellow during a demonstration: the
  /// celebratory sticker burst over the cube.
  int _yellowBursts = 0;

  /// Bumped when an example or practice round is stepped through to its
  /// last move: a celebration card with confetti over the cube.
  int _roundBursts = 0;

  /// Pages already celebrated in this run of the lesson (once each).
  final Set<int> _celebrated = {};

  /// The cheer of the last finished example or practice round.
  String _roundMessage(AppLocalizations l10n) {
    final page = _current;
    return page.stage == LessonStage.practice
        ? l10n.lessonPracticeDone(page.index + 1)
        : l10n.lessonExampleDone(page.index + 1);
  }

  /// Lessons whose job is the all-yellow top: finishing it bursts.
  static const _yellowFaceLessons = {'twistCorners', 'twoOll', 'oll'};

  /// Triggers whose repetitions get a counter and a chant.
  static const _triggers = {
    ChunkKind.rightTrigger,
    ChunkKind.leftTrigger,
    ChunkKind.downTrigger,
  };

  /// The chunk on screen of [beat], and the move inside it.
  (MoveChunk?, int) _chunkOnScreen(CubeSession session, WalkBeat? beat) {
    if (beat == null) return (null, 0);
    final playing = session.hasPlayback && session.currentStep != null;
    final index = session.currentStepIndex;
    final local = playing ? index - beat.start : beat.end - beat.start;
    final chunk = chunkAt(_chunksOf(beat), playing ? local : local - 1);
    return (chunk, chunk == null ? local : local - chunk.start);
  }

  /// A corner twist is under way: the bottom layer looks scrambled until
  /// the last repetition lands.
  bool _messyBottom(CubeSession session, WalkBeat? beat) {
    final (chunk, inside) = _chunkOnScreen(session, beat);
    if (chunk == null || chunk.kind != ChunkKind.downTrigger) return false;
    if (!session.hasPlayback || session.currentStep == null) return false;
    // Before the very first move nothing is messy yet.
    return chunk.repeat > 1 || inside > 0;
  }

  /// The always-open coach: the catchy name of the algorithm on screen,
  /// its moves as arrowed boxes (the current one lit) and the green "why"
  /// box, a checklist of the beat's sub-steps that tick as they are done.
  Widget _coach(
    AppLocalizations l10n,
    CubeSession session,
    WalkBeat? beat,
    CubeColorScheme scheme,
    double height,
  ) {
    final size = _lesson.size;
    final playing = session.hasPlayback && session.currentStep != null;
    final index = session.currentStepIndex;
    final chunks = beat == null ? const <MoveChunk>[] : _chunksOf(beat);
    // Inside the beat: the move on screen, or one past the last.
    final local = beat == null
        ? 0
        : (playing ? index - beat.start : beat.end - beat.start);
    final chunk = chunkAt(chunks, playing ? local : local - 1);
    final beatMoves = beat == null
        ? const <CubeMove>[]
        : MoveNotation.parseSequence(beat.moves, size);
    final moves = chunk == null
        ? beatMoves
        : beatMoves.sublist(chunk.start, chunk.end);
    final active = chunk == null ? local : local - chunk.start;
    final trigger = chunk != null && _triggers.contains(chunk.kind);
    final repeat = chunk != null && trigger && chunk.repeats > 1
        ? (chunk.repeat, chunk.repeats)
        : null;
    // Lone moves (notation, slices) are counted instead of named; a
    // repeated trigger shows its count in the pill, not in the name.
    final total = beat == null ? 0 : beat.end - beat.start;
    final fallback = l10n.lessonMoveOf(local.clamp(0, total - 1) + 1, total);
    final named = chunk == null
        ? ''
        : chunkTitle(
            l10n,
            repeat == null
                ? chunk
                : MoveChunk(kind: chunk.kind, start: 0, end: chunk.length),
          );
    final hint = session.stepHint;
    return LessonCoach(
      title: named.isEmpty ? fallback : named,
      moves: moves,
      active: active,
      size: size,
      items: _checklist(l10n, beat, chunks, local, scheme),
      captionLeading: hint == null ? null : StepHintText(hint: hint),
      repeat: repeat,
      height: height,
    );
  }

  /// Why the moves of [beat] are played, one line per group of moves
  /// (repetitions of a trigger share one line), each done, current or still
  /// to come at move [local] of the beat.
  List<CoachItem> _checklist(
    AppLocalizations l10n,
    WalkBeat? beat,
    List<MoveChunk> chunks,
    int local,
    CubeColorScheme scheme,
  ) {
    if (beat == null) {
      return [CoachItem(l10n.lessonLookAround, CoachItemState.current)];
    }
    if (chunks.isEmpty) {
      return [
        CoachItem(cueText(l10n, beat, scheme: scheme), CoachItemState.current),
      ];
    }
    final items = <CoachItem>[];
    var i = 0;
    while (i < chunks.length) {
      var j = i;
      if (_triggers.contains(chunks[i].kind)) {
        while (j + 1 < chunks.length &&
            chunks[j + 1].kind == chunks[i].kind &&
            chunks[j + 1].repeat == chunks[j].repeat + 1) {
          j++;
        }
      }
      final start = chunks[i].start;
      final end = chunks[j].end;
      final state = local >= end
          ? CoachItemState.done
          : (local >= start ? CoachItemState.current : CoachItemState.upcoming);
      // The repetition on screen tells its own reason ("once more", "last
      // one"); a finished group keeps its last.
      var pick = chunks[j];
      for (var k = i; k <= j; k++) {
        if (chunks[k].contains(local)) pick = chunks[k];
      }
      final text = chunkCaption(l10n, beat, pick, chunks, scheme: scheme);
      if (items.isNotEmpty && items.last.text == text) {
        final last = items.removeLast();
        final states = {last.state, state};
        items.add(
          CoachItem(
            text,
            states.contains(CoachItemState.current)
                ? CoachItemState.current
                : (states.length == 1 ? state : CoachItemState.upcoming),
          ),
        );
      } else {
        items.add(CoachItem(text, state));
      }
      i = j + 1;
    }
    return items;
  }

  /// The name of what is on screen: the concept or case, or the lesson
  /// itself in a walkthrough.
  String _caseTitle(AppLocalizations l10n, _Page page) => page.step != null
      ? lessonStepTitle(l10n, page.step!.id)
      : lessonName(l10n, _lesson.id);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final size = _lesson.size;
    final screen = ScreenRoom.of(context);
    final session = ref.watch(cubeSessionProvider(size));
    final page = _current;
    final beats = _beatsOf(_page);
    final beat = _beatAt(beats, session);

    // The top turned all yellow during a demonstration (not on a page
    // load): a celebratory burst over the cube.
    ref.listen(
      cubeSessionProvider(size).select((s) => (s.epoch, _yellowTop(s.cube))),
      (previous, next) {
        if (previous == null || previous.$1 != next.$1) return;
        if (!_yellowFaceLessons.contains(_lesson.id)) return;
        // The last move of a demonstration gets the round's own cheer.
        if (ref.read(cubeSessionProvider(size)).isComplete) return;
        if (!previous.$2 && next.$2 && _current.hasDemo) {
          setState(() => _yellowBursts++);
        }
      },
    );

    // An example or practice round was stepped through to its last move:
    // a cheerful card and confetti before moving on to the next one.
    ref.listen(
      cubeSessionProvider(size)
          .select((s) => (s.epoch, s.isComplete && s.isIdle)),
      (previous, next) {
        if (previous == null || previous.$1 != next.$1) return;
        if (previous.$2 || !next.$2) return;
        final stage = _current.stage;
        if (stage != LessonStage.examples && stage != LessonStage.practice) {
          return;
        }
        if (!_celebrated.add(_page)) return;
        ref.read(feedbackProvider).success();
        setState(() => _roundBursts++);
      },
    );

    final Widget body;
    if (page.isIntro) {
      body = LessonIntroCard(
        lesson: _lesson,
        objective: true,
        onStart: _ticked(() => _goTo(1)),
      );
    } else if (page.isDone) {
      body = _NextStage(
        lesson: _lesson,
        onReplay: _ticked(() {
          _celebrated.clear();
          _goTo(0);
        }),
      );
    } else {
      final scheme = StickerPalette.schemeOf(context);
      // How to hold the cube: as the current stretch starts (walkthroughs
      // turn the whole cube between slots), else as the part says.
      final top = beat?.top ?? page.step?.top ?? StickerColor.white;
      final front = beat?.front ?? page.step?.front ?? StickerColor.green;
      // Two fixed rows: the hold anchor and where we are, then the name of
      // the case (or concept) on screen.
      final label = _pageLabel(l10n, page);
      Widget caseTitle(int lines) => FitText(
        _caseTitle(l10n, page),
        key: const ValueKey('lesson-case-title'),
        maxLines: lines,
        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
      );
      final dots = label == null || page.count < 2
          ? null
          : _PageDots(
              index: page.index,
              count: page.count,
              labelOf: (i) => page.stage == LessonStage.practice
                  ? l10n.lessonPracticeOf(i + 1, page.count)
                  : l10n.lessonExampleOf(i + 1, page.count),
              onSelect: session.isHandTurning || session.isPreviewing
                  ? null
                  : (i) => _jumpWithin(page.stage, i),
            );
      Widget header({required bool tight}) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 34,
            child: Row(
              children: [
                Flexible(
                  flex: 3,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: HoldPill(
                      key: const ValueKey('lesson-hold'),
                      top: top,
                      front: front,
                      // Turns the camera back to this exact hold.
                      onTap: () {
                        ref.read(feedbackProvider).tap();
                        ref
                            .read(cubeSessionProvider(size).notifier)
                            .resetView();
                      },
                    ),
                  ),
                ),
                const SizedBox(width: AppSpace.xs),
                if (label != null)
                  Flexible(
                    flex: 2,
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          key: const ValueKey('lesson-part'),
                          maxLines: 1,
                          style: textTheme.labelLarge?.copyWith(
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          // The name of the case, then one dot per example (or practice
          // round): tap any to jump straight there. The dots keep their
          // room on every page so the cube never changes size; short
          // phones show both on one line.
          if (tight)
            SizedBox(
              height: _kTightTitleHeight,
              child: Row(
                children: [
                  Expanded(child: caseTitle(2)),
                  if (dots != null) ...[
                    const SizedBox(width: AppSpace.xs),
                    SizedBox(
                      width: math.min(32.0 * page.count, 184),
                      child: dots,
                    ),
                  ],
                ],
              ),
            )
          else ...[
            SizedBox(height: 24, child: caseTitle(1)),
            SizedBox(height: _kPageDotsHeight, child: dots),
          ],
        ],
      );
      // Explanation and examples: pieces that do not matter yet are gray,
      // and while a stretch plays the pieces it brings home are the only
      // ones in full color. Practice shows the whole cube in its real
      // colors, nothing dimmed, like the cube in the learner's hands.
      final practice = page.stage == LessonStage.practice;
      final muted = practice ? const <int>{} : _conceptMuted;
      final targets = beat?.targets ?? const <int>{};
      final faded = !practice && page.hasDemo && targets.isNotEmpty
          ? _surface.difference(targets).difference(muted)
          : const <int>{};
      final viewport = Stack(
        key: const ValueKey('lesson-cube-viewport'),
        children: [
          const Positioned.fill(child: CubeStage(intensity: 0.7)),
          Positioned.fill(
            child: CubeViewport(size: size, muted: muted, faded: faded),
          ),
          PositionedDirectional(
            top: AppSpace.xs,
            start: 0,
            end: 0,
            child: Center(child: DoubleTurnBadge(size: size)),
          ),
          // Cubing words appear where the cube shows them: the daisy's
          // petal is on top in the first white-cross example. The callout
          // closes with its x; a small button brings it back.
          if (page.step?.id == 'crossTop' && !_wordClosed)
            // Bottom-anchored, never taller than the cube's box: with a
            // large system font the words scroll and the x stays in reach.
            Positioned.fill(
              top: AppSpace.xxs,
              bottom: AppSpace.xxs,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  key: const ValueKey('lesson-new-word'),
                  padding: const EdgeInsetsDirectional.fromSTEB(8, 2, 0, 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    color: AppColors.surface.withValues(alpha: 0.85),
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.6),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: GlossaryNote(
                            lessonId: _lesson.id,
                            compact: true,
                          ),
                        ),
                      ),
                      IconButton(
                        key: const ValueKey('lesson-new-word-close'),
                        tooltip: MaterialLocalizations.of(context)
                            .closeButtonTooltip,
                        iconSize: 18,
                        onPressed: () => setState(() => _wordClosed = true),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else if (page.step?.id == 'crossTop')
            PositionedDirectional(
              bottom: AppSpace.xxs,
              start: 0,
              child: IconButton.filledTonal(
                key: const ValueKey('lesson-new-word-open'),
                tooltip: l10n.lessonShowWord,
                onPressed: () => setState(() => _wordClosed = false),
                icon: const Icon(
                  Icons.local_florist_rounded,
                  color: AppColors.gold,
                ),
              ),
            ),
          // Corner twists scramble the bottom for a while: reassure.
          if (page.hasDemo && _messyBottom(session, beat))
            const PositionedDirectional(
              bottom: AppSpace.xs,
              start: AppSpace.xs,
              end: AppSpace.xs,
              child: IgnorePointer(child: Center(child: MessyBottomBanner())),
            ),
          if (_yellowBursts > 0)
            Positioned.fill(
              child: IgnorePointer(
                child: _YellowDoneBurst(key: ValueKey(_yellowBursts)),
              ),
            ),
          if (_roundBursts > 0)
            Positioned.fill(
              child: IgnorePointer(
                child: _RoundDoneBurst(
                  key: ValueKey('round-done-$_roundBursts'),
                  message: _roundMessage(l10n),
                ),
              ),
            ),
        ],
      );
      final nav = _LessonNav(
        onPrevious: _previous(session),
        onNext: _next(session),
        stepsMove:
            page.hasDemo && session.hasPlayback && session.canStepForward,
        last: _pages[_page + 1].isDone,
      );
      // The cube takes all the room the fixed-height panels under it leave,
      // the same on every page and every move. On a short phone (or under a
      // banner) the panels step back first.
      body = LayoutBuilder(
        builder: (context, constraints) {
          // Hold row, navigation and the gaps between; then the title and
          // the dots, on one line where a short text box is not enough.
          final rows = 34 + 4 + _navHeight(screen) + 12 + AppSpace.xs;
          final free = constraints.maxHeight - rows;
          final tight =
              free - 24 - _kPageDotsHeight - kCoachMinHeight <
              _kLessonCubeHeight;
          final titles = tight ? _kTightTitleHeight : 24 + _kPageDotsHeight;
          final coach = (free - titles - _kLessonCubeHeight).clamp(
            kCoachMinHeight,
            kCoachHeight,
          );
          return Column(
            children: [
              header(tight: tight),
              const SizedBox(height: 6),
              Expanded(child: viewport),
              const SizedBox(height: 6),
              if (page.hasDemo)
                _coach(l10n, session, beat, scheme, coach)
              else
                SizedBox(
                  height: coach,
                  child: _Explanation(lesson: _lesson, page: page),
                ),
              const SizedBox(height: AppSpace.xs),
              nav,
            ],
          );
        },
      );
    }

    return GlassBackground(
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: screen.toolbar,
          title: Text(lessonTitle(l10n, _lesson.id)),
        ),
        bottomNavigationBar: const DockedBanner(gap: 8),
        body: SafeArea(
          top: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  AppSpace.md,
                  AppSpace.xxs,
                  AppSpace.md,
                  // With the banner's own gap: 16 dp or more.
                  screen.isSnug ? AppSpace.xs : AppSpace.md,
                ),
                child: Column(
                  children: [
                    LessonStageBar(active: page.stage, onSelect: _openStage),
                    SizedBox(
                      height: screen == ScreenRoom.tight
                          ? AppSpace.xxs
                          : AppSpace.xs,
                    ),
                    Expanded(child: body),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The beat on screen: the one holding the next move, or the last one
/// once the demonstration is done.
WalkBeat? _beatAt(List<WalkBeat> beats, CubeSession session) {
  if (beats.isEmpty) return null;
  final index = session.currentStepIndex;
  for (final beat in beats) {
    if (beat.contains(index)) return beat;
  }
  return beats.last;
}

/// The four stage pills joined by arrows that point the reading way (`→`,
/// mirrored to `←` in right-to-left languages). The active one is lit,
/// earlier ones carry a check, and any of them can be tapped to jump there.
class LessonStageBar extends StatelessWidget {
  const LessonStageBar({
    super.key,
    required this.active,
    required this.onSelect,
  });

  final LessonStage active;
  final ValueChanged<LessonStage> onSelect;

  static String nameOf(AppLocalizations l10n, LessonStage stage) =>
      switch (stage) {
        LessonStage.concept => l10n.lessonStageConcept,
        LessonStage.examples => l10n.lessonStageExamples,
        LessonStage.practice => l10n.lessonStagePractice,
        LessonStage.next => l10n.lessonStageNext,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    const stages = LessonStage.values;
    final tight = ScreenRoom.of(context) == ScreenRoom.tight;
    return IntrinsicHeight(
      child: Row(
        key: const ValueKey('lesson-stages'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final stage in stages) ...[
            if (stage.index > 0)
              // Follows the text direction: it points to the next stage.
              Icon(
                Icons.arrow_forward_rounded,
                key: ValueKey('lesson-stage-arrow-${stage.index}'),
                size: 16,
                color: stage.index <= active.index
                    ? AppColors.accentSecondary
                    : AppColors.textTertiary,
              ),
            Expanded(
              child: () {
                final selected = stage == active;
                final done = stage.index < active.index;
                final color = selected
                    ? AppColors.accent
                    : (done
                          ? AppColors.accentSecondary
                          : AppColors.textTertiary);
                final name = nameOf(l10n, stage);
                return Semantics(
                  button: true,
                  selected: selected,
                  label: l10n.lessonStageOf(
                    stage.index + 1,
                    stages.length,
                    name,
                  ),
                  excludeSemantics: true,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      key: ValueKey('lesson-stage-${stage.index}'),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      onTap: () => onSelect(stage),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        constraints: BoxConstraints(minHeight: tight ? 40 : 48),
                        padding: EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: tight ? 3 : 6,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          color: selected
                              ? color.withValues(alpha: 0.22)
                              : color.withValues(alpha: 0.08),
                          border: Border.all(
                            color: color.withValues(
                              alpha: selected ? 0.9 : 0.35,
                            ),
                            width: selected ? 1.5 : 1,
                          ),
                        ),
                        // The name alone (no stage number): one line in
                        // every language, long names shrink a little.
                        alignment: Alignment.center,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (done) ...[
                                const Icon(
                                  Icons.check_rounded,
                                  size: 14,
                                  color: AppColors.accentSecondary,
                                ),
                                const SizedBox(width: 2),
                              ],
                              Text(
                                name,
                                key: ValueKey(
                                  'lesson-stage-name-${stage.index}',
                                ),
                                maxLines: 1,
                                softWrap: false,
                                textAlign: TextAlign.center,
                                style: textTheme.labelMedium?.copyWith(
                                  color: selected
                                      ? AppColors.textPrimary
                                      : AppColors.textSecondary,
                                  fontWeight: selected
                                      ? FontWeight.w800
                                      : FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }(),
            ),
          ],
        ],
      ),
    );
  }
}

/// The lesson cube gets at least this much height where the panels around
/// it can make room.
const double _kLessonCubeHeight = 240;

/// Height of the example / practice-round dots under the case title: a
/// full 48 dp touch target around each small dot.
const double _kPageDotsHeight = 48;

/// The case title and the dots on one line, on phones short of room.
const double _kTightTitleHeight = 40;

/// Previous / Next.
double _navHeight(ScreenRoom room) => room == ScreenRoom.tight ? 44 : 48;

/// Width of each dot's touch target, when the row has room for it.
const double _kPageDotWidth = 48;

/// One dot per example (or practice round) of the stage on screen: the
/// current one is a lit pill, the ones already seen are tinted, and any
/// of them can be tapped to jump there (forward or back) without stepping
/// through the moves in between. Follows the reading direction.
class _PageDots extends StatelessWidget {
  const _PageDots({
    required this.index,
    required this.count,
    required this.labelOf,
    required this.onSelect,
  });

  final int index;
  final int count;

  /// "Example 3 of 7" for the screen reader.
  final String Function(int index) labelOf;

  /// Null while the cube is busy (a hand turn or a preview).
  final ValueChanged<int>? onSelect;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => _row(
      constraints.hasBoundedWidth
          ? (constraints.maxWidth / count).clamp(24.0, _kPageDotWidth)
          : _kPageDotWidth,
    ),
  );

  Widget _row(double dotWidth) {
    return Row(
      key: const ValueKey('lesson-dots'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          Semantics(
            button: true,
            selected: i == index,
            label: labelOf(i),
            excludeSemantics: true,
            child: InkWell(
              key: ValueKey('lesson-dot-$i'),
              customBorder: const StadiumBorder(),
              onTap: onSelect == null || i == index ? null : () => onSelect!(i),
              child: SizedBox(
                width: dotWidth,
                height: _kPageDotsHeight,
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: i == index ? 22 : 9,
                    height: 9,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: i == index
                          ? AppColors.accent
                          : (i < index
                                ? AppColors.accentSecondary.withValues(
                                    alpha: 0.7,
                                  )
                                : AppColors.textTertiary.withValues(
                                    alpha: 0.55,
                                  )),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// The lesson's single Previous / Next row.
class _LessonNav extends StatelessWidget {
  const _LessonNav({
    required this.onPrevious,
    required this.onNext,
    required this.stepsMove,
    required this.last,
  });

  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  /// Next plays a demo move (rather than opening the next page).
  final bool stepsMove;

  /// The next page is the lesson's last stage.
  final bool last;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final finish = last && !stepsMove;
    final height = _navHeight(ScreenRoom.of(context));
    final rtl = Directionality.of(context) == TextDirection.rtl;
    Widget label(String text) =>
        FittedBox(fit: BoxFit.scaleDown, child: Text(text, maxLines: 1));
    // The step-forward glyph does not mirror on its own: flip it in RTL so
    // it points the reading way, like the arrows.
    final nextIcon = finish
        ? const Icon(Icons.check_rounded, size: 18)
        : (stepsMove
              ? Transform.flip(
                  key: const ValueKey('lesson-next-step-icon'),
                  flipX: rtl,
                  child: const Icon(Icons.skip_next_rounded, size: 18),
                )
              : const Icon(Icons.arrow_forward_rounded, size: 18));
    return Row(
      children: [
        // Secondary: outlined, so Next stays the one primary action.
        Expanded(
          child: OutlinedButton.icon(
            key: const ValueKey('lesson-prev'),
            style: OutlinedButton.styleFrom(
              minimumSize: Size(0, height),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: AppColors.textPrimary,
              side: BorderSide(
                color: onPrevious == null
                    ? AppColors.glassBorder
                    : AppColors.accent.withValues(alpha: 0.6),
              ),
            ),
            onPressed: onPrevious,
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: label(l10n.lessonPrevious),
          ),
        ),
        const SizedBox(width: AppSpace.sm),
        Expanded(
          child: FilledButton.icon(
            key: const ValueKey('lesson-next'),
            style: FilledButton.styleFrom(
              minimumSize: Size(0, height),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onNext,
            icon: nextIcon,
            label: label(finish ? l10n.lessonFinish : l10n.lessonNext),
          ),
        ),
      ],
    );
  }
}

/// A concept part's title and explanation, scrolling inside its fixed
/// box (a scrollbar and a soft fade show there is more).
class _Explanation extends StatefulWidget {
  const _Explanation({required this.lesson, required this.page});

  final Lesson lesson;
  final _Page page;

  @override
  State<_Explanation> createState() => _ExplanationState();
}

class _ExplanationState extends State<_Explanation> {
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final compact = isBigCube(widget.lesson.size);
    final step = widget.page.step;
    if (step == null) return const SizedBox.shrink();
    return GlassCard(
      key: const ValueKey('lesson-explanation'),
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 4, 0),
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (rect) => LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [Colors.white, Colors.white, Colors.transparent],
          stops: [0, 1 - 14 / rect.height.clamp(28, double.infinity), 1],
        ).createShader(rect),
        child: Scrollbar(
          controller: _scroll,
          thumbVisibility: true,
          child: SingleChildScrollView(
            controller: _scroll,
            padding: const EdgeInsetsDirectional.only(end: 8, bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  lessonStepBody(l10n, step.id),
                  style: compact ? textTheme.bodySmall : textTheme.bodyMedium,
                ),
                if (step.id == 'sixWingRule') ...[
                  const SizedBox(height: 8),
                  const WingParityRule(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Lessons about pieces and notation: their challenge is to practice the
/// moves, not to solve up to a stage.
const Set<String> _moveLessons = {
  'basics',
  'bigIntro',
  'fiveIntro',
  'sixIntro',
};

/// Stage 4: the lesson is complete. A real-cube challenge for this stage
/// (with buttons to scan a real cube or practice on a scrambled 3D cube),
/// then the next lesson or a replay.
class _NextStage extends ConsumerWidget {
  const _NextStage({required this.lesson, required this.onReplay});

  final Lesson lesson;

  /// Plays the lesson again from its goal card.
  final VoidCallback onReplay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final index = lessonIndex(lesson.id);
    final next = index + 1 < kLessons.length ? kLessons[index + 1] : null;
    return SingleChildScrollView(
      key: const ValueKey('lesson-complete'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CelebrationCard(message: l10n.lessonComplete, glyph: Glyph.trophy),
          const SizedBox(height: 8),
          Text(
            lessonTitle(l10n, lesson.id),
            textAlign: TextAlign.center,
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpace.md),
          _ChallengeCard(
            lesson: lesson,
            text: _moveLessons.contains(lesson.id)
                ? l10n.lessonChallengeIntro
                : l10n.lessonChallenge(lessonName(l10n, lesson.id)),
          ),
          const SizedBox(height: AppSpace.md),
          if (next != null) ...[
            _ChoiceCard(
              key: const ValueKey('lesson-next-lesson'),
              icon: Icons.arrow_forward_rounded,
              accent: AppColors.accent,
              title: l10n.lessonNextLesson,
              description: l10n.lessonContinueDesc(lessonTitle(l10n, next.id)),
              onTap: () => openLesson(context, ref, next, replace: true),
            ),
            const SizedBox(height: AppSpace.sm),
          ],
          OutlinedButton.icon(
            key: const ValueKey('lesson-replay'),
            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48)),
            onPressed: onReplay,
            icon: const Icon(Icons.replay_rounded, size: 20),
            label: Text(l10n.lessonReplay),
          ),
          const SizedBox(height: AppSpace.xs),
          TextButton(
            key: const ValueKey('lesson-back-academy'),
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.lessonBackToAcademy),
          ),
        ],
      ),
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({
    super.key,
    required this.icon,
    required this.accent,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      onTap: onTap,
      selected: true,
      accent: accent,
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.md,
        AppSpace.md,
        AppSpace.sm,
        AppSpace.md,
      ),
      child: Row(
        children: [
          AccentIcon(icon: icon, color: accent, size: 48, glow: true),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.titleMedium),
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

/// How many real-cube challenge stars a lesson has: tick one per solve.
const int kChallengeStars = 5;

/// The real-cube challenge of a finished lesson: five stars to tick, one
/// per real-cube try, kept on the device per lesson, and one encouraging,
/// action-oriented sentence. All five ticked: a burst and a cheer.
class _ChallengeCard extends ConsumerStatefulWidget {
  const _ChallengeCard({required this.lesson, required this.text});

  final Lesson lesson;
  final String text;

  @override
  ConsumerState<_ChallengeCard> createState() => _ChallengeCardState();
}

class _ChallengeCardState extends ConsumerState<_ChallengeCard> {
  String get _key => 'challengeStars.${widget.lesson.id}';

  late int _stars = (ref.read(sharedPreferencesProvider).getInt(_key) ?? 0)
      .clamp(0, kChallengeStars);

  /// Bumped when the fifth star is ticked: the sticker burst.
  int _bursts = 0;

  Future<void> _tap(int star) async {
    // Tapping the last ticked star unticks it (a mis-tap is easy to undo).
    final next = star == _stars ? star - 1 : star;
    final feedback = ref.read(feedbackProvider);
    if (next == kChallengeStars && _stars < kChallengeStars) {
      feedback.success();
      _bursts++;
    } else {
      feedback.tap();
    }
    setState(() => _stars = next);
    await ref.read(sharedPreferencesProvider).setInt(_key, next);
  }

  /// Scan a real cube of the lesson's size and solve it.
  void _scan() {
    ref.read(feedbackProvider).tap();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ScannerScreen(size: widget.lesson.size),
      ),
    );
  }

  /// A scrambled 3D cube at this stage (earlier steps solved, this one to
  /// do), to solve on screen up through the lesson's step.
  void _onScreen() {
    final l10n = AppLocalizations.of(context);
    final lesson = widget.lesson;
    final size = lesson.size;
    final rounds = lesson.rounds;
    ref.read(feedbackProvider).tap();
    final cube = rounds.isEmpty
        ? CubeState.solved(size).applyAll(CubeState.randomScramble(size))
        : rounds[math.Random().nextInt(rounds.length)].startCube(size);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Solver3DScreen(
          size: size,
          initialCube: cube,
          title: l10n.lessonFreePractice,
          practiceBanner: l10n.freePracticeBanner(lessonTitle(l10n, lesson.id)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final done = _stars >= kChallengeStars;
    final card = GlassCard(
      key: const ValueKey('lesson-challenge'),
      selected: true,
      accent: AppColors.gold,
      padding: const EdgeInsetsDirectional.all(AppSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withValues(alpha: 0.18),
                  border: Border.all(
                    color: AppColors.gold.withValues(alpha: 0.8),
                  ),
                ),
                child: const Text(
                  '×5',
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    color: AppColors.gold,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: AppSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.lessonChallengeTitle,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.gold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.text,
                      key: const ValueKey('lesson-challenge-text'),
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.sm),
          // Stars fill from the reading start, like progress everywhere.
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 1; i <= kChallengeStars; i++)
                Semantics(
                  button: true,
                  checked: i <= _stars,
                  label: l10n.challengeStarLabel(i, kChallengeStars),
                  excludeSemantics: true,
                  child: InkResponse(
                    key: ValueKey('challenge-star-$i'),
                    radius: 26,
                    onTap: () => _tap(i),
                    child: SizedBox.square(
                      dimension: 48,
                      child: AnimatedScale(
                        scale: i <= _stars ? 1.15 : 1,
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.elasticOut,
                        child: Icon(
                          i <= _stars
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          size: 36,
                          color: AppColors.gold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Text(
            done
                ? l10n.challengeAllDone
                : l10n.challengeProgress(_stars, kChallengeStars),
            key: const ValueKey('challenge-progress'),
            textAlign: TextAlign.center,
            style: textTheme.labelLarge?.copyWith(
              color: done ? AppColors.gold : AppColors.textSecondary,
              fontWeight: done ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpace.sm),
          // Where to take the challenge: a real cube scanned with the
          // camera, or a scrambled 3D cube at this stage.
          FilledButton.icon(
            key: const ValueKey('challenge-scan'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.onAccent,
            ),
            onPressed: _scan,
            icon: const Icon(Icons.photo_camera_rounded, size: 20),
            label: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(l10n.lessonChallengeScan, maxLines: 1),
            ),
          ),
          const SizedBox(height: AppSpace.xs),
          OutlinedButton.icon(
            key: const ValueKey('challenge-on-screen'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              foregroundColor: AppColors.textPrimary,
              side: BorderSide(color: AppColors.gold.withValues(alpha: 0.7)),
            ),
            onPressed: _onScreen,
            icon: const Icon(Icons.view_in_ar_rounded, size: 20),
            label: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(l10n.lessonChallengeOnScreen, maxLines: 1),
            ),
          ),
        ],
      ),
    );
    if (_bursts == 0) return card;
    return StickerBurst(key: ValueKey('challenge-burst-$_bursts'), child: card);
  }
}

/// Whether the top face of [cube] is all yellow.
bool _yellowTop(CubeState cube) =>
    cube.faceColors(kNormalUp).every((c) => c == StickerColor.yellow);

/// "Yellow face done!": a sticker burst and a cheer over the cube.
class _YellowDoneBurst extends StatefulWidget {
  const _YellowDoneBurst({super.key});

  @override
  State<_YellowDoneBurst> createState() => _YellowDoneBurstState();
}

class _YellowDoneBurstState extends State<_YellowDoneBurst> {
  bool _visible = true;
  Timer? _hide;

  @override
  void initState() {
    super.initState();
    _hide = Timer(kStickerBurstDuration, () {
      if (mounted) setState(() => _visible = false);
    });
  }

  @override
  void dispose() {
    _hide?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (!_visible) return const SizedBox.shrink();
    return StickerBurst(
      child: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.6, end: 1),
          duration: const Duration(milliseconds: 480),
          curve: Curves.elasticOut,
          builder: (context, scale, child) =>
              Transform.scale(scale: scale, child: child),
          child: Container(
            key: const ValueKey('lesson-yellow-done'),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              color: AppColors.gold,
              boxShadow: [
                BoxShadow(
                  color: AppColors.gold.withValues(alpha: 0.5),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Text(
              l10n.coachYellowDone,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.onAccent,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// How long the "Example 2 done!" card stays over the cube.
const Duration kRoundDoneDuration = Duration(milliseconds: 2600);

/// "Example 2 done — great job!": the app's celebration card (gold badge,
/// cheer and sticker confetti) popping in over the cube once an example or
/// practice round is stepped through, then fading away by itself.
class _RoundDoneBurst extends StatefulWidget {
  const _RoundDoneBurst({super.key, required this.message});

  final String message;

  @override
  State<_RoundDoneBurst> createState() => _RoundDoneBurstState();
}

class _RoundDoneBurstState extends State<_RoundDoneBurst> {
  bool _visible = true;
  Timer? _hide;

  @override
  void initState() {
    super.initState();
    _hide = Timer(kRoundDoneDuration, () {
      if (mounted) setState(() => _visible = false);
    });
  }

  @override
  void dispose() {
    _hide?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: const Duration(milliseconds: 260),
      child: Align(
        alignment: const Alignment(0, -0.35),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: CelebrationCard(
              key: const ValueKey('lesson-round-done'),
              compact: true,
              solid: true,
              message: widget.message,
              glyph: Glyph.burst,
            ),
          ),
        ),
      ),
    );
  }
}
