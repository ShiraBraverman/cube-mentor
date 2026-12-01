import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/celebration/celebration.dart';
import '../../core/cube/color_scheme.dart';
import '../../core/cube/cube_move.dart';
import '../../core/cube/cube_state.dart';
import '../../core/feedback/feedback_service.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/settings/preferences.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/sticker_palette.dart';
import '../../core/theme/ui_kit.dart';
import '../../shared/widgets/game_glyphs.dart';
import '../../shared/widgets/sticker_burst.dart';
import '../solver_3d/model/cube_session.dart';
import '../solver_3d/solver_3d_screen.dart';
import '../solver_3d/widgets/cube_viewport.dart';
import '../solver_3d/widgets/double_turn_badge.dart';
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
import 'widgets/fit_text.dart';
import 'widgets/lesson_intro.dart';
import 'widgets/wing_parity_rule.dart';

/// The four stages of every lesson, shown as pills at the top.
enum LessonStage {
  /// The goal card and the explanations without a demonstration.
  concept,

  /// Guided examples with color-specific callouts.
  examples,

  /// Realistic walkthroughs of the whole step, with bonus cases.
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
  final walks = lesson.practice;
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
    setState(() => _page = index);
    final page = _pages[index];
    _load(page);
    if (page.isDone) _complete();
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

  /// Next move of this page's demo, else the next page. A finished example
  /// or walkthrough first asks whether the real cube matches.
  VoidCallback? _next(CubeSession session) {
    if (session.isHandTurning || session.isPreviewing) return null;
    if (_current.hasDemo && session.hasPlayback && session.canStepForward) {
      return _ticked(
        ref.read(cubeSessionProvider(_lesson.size).notifier).stepForward,
      );
    }
    if (_page + 1 >= _pages.length) return null;
    if (_current.hasDemo && session.hasPlayback) return _checkpoint;
    return _ticked(() => _goTo(_page + 1));
  }

  String _pageLabel(AppLocalizations l10n, _Page page) => switch (page.stage) {
    LessonStage.examples => l10n.lessonExampleOf(page.index + 1, page.count),
    LessonStage.practice => l10n.lessonWalkthroughOf(
      page.index + 1,
      page.count,
    ),
    _ => l10n.lessonPartOf(page.index + 1, page.count),
  };

  /// The groups of moves of [beat].
  List<MoveChunk> _chunksOf(WalkBeat beat) =>
      _chunks.putIfAbsent(beat.moves, () => chunkMoves(beat.moves));

  /// The coach's "?" details (notation chips, longer caption) are open.
  bool _details = false;

  /// Bumped when the top turns all yellow during a demonstration: the
  /// celebratory sticker burst over the cube.
  int _yellowBursts = 0;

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

  /// "Does your real cube match?" after a demonstration, before the next
  /// page: Yes moves on, Show me again replays this page.
  Future<void> _checkpoint() async {
    final again = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const _MatchCheckSheet(),
    );
    if (!mounted) return;
    if (again == true) {
      ref.read(feedbackProvider).step();
      _load(_current);
    } else if (again == false) {
      ref.read(feedbackProvider).success();
      _goTo(_page + 1);
    }
  }

  /// The phase panel (what is happening now, as a rhythm of moves) and the
  /// micro-caption (why), both of fixed height.
  Widget _coach(
    AppLocalizations l10n,
    CubeSession session,
    WalkBeat? beat,
    CubeColorScheme scheme,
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
    // Lone moves (notation, slices) are counted instead of named.
    final total = beat == null ? 0 : beat.end - beat.start;
    final fallback = l10n.lessonMoveOf(local.clamp(0, total - 1) + 1, total);
    final named = chunk == null ? '' : chunkTitle(l10n, chunk);
    final caption = beat == null
        ? l10n.lessonLookAround
        : (chunk == null
              ? cueText(l10n, beat, scheme: scheme)
              : chunkCaption(l10n, beat, chunk, chunks, scheme: scheme));
    final hint = session.stepHint;
    final trigger = chunk != null && _triggers.contains(chunk.kind);
    final repeat = chunk != null && trigger && chunk.repeats > 1
        ? (chunk.repeat, chunk.repeats)
        : null;
    return LessonCoach(
      details: _details,
      onToggleDetails: () => setState(() => _details = !_details),
      title: named.isEmpty ? fallback : named,
      moves: moves,
      active: active,
      size: size,
      bonus: beat?.bonus ?? false,
      current: playing
          ? (session.guideMove ?? session.playback[index])
          : null,
      caption: caption,
      captionLeading: hint == null ? null : StepHintText(hint: hint),
      repeat: repeat,
      chant: trigger ? moves : const [],
      chantActive: active,
    );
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
    final session = ref.watch(cubeSessionProvider(size));
    final page = _current;
    final beats = _beatsOf(_page);
    final beat = _beatAt(beats, session);

    // The top turned all yellow during a demonstration (not on a page
    // load): a celebratory burst over the cube.
    ref.listen(
      cubeSessionProvider(size).select(
        (s) => (s.epoch, _yellowTop(s.cube)),
      ),
      (previous, next) {
        if (previous == null || previous.$1 != next.$1) return;
        if (!_yellowFaceLessons.contains(_lesson.id)) return;
        if (!previous.$2 && next.$2 && _current.hasDemo) {
          setState(() => _yellowBursts++);
        }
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
      body = _NextStage(lesson: _lesson, onReplay: _ticked(() => _goTo(0)));
    } else {
      final scheme = StickerPalette.schemeOf(context);
      // How to hold the cube: as the current stretch starts (walkthroughs
      // turn the whole cube between slots), else as the part says.
      final top = beat?.top ?? page.step?.top ?? StickerColor.white;
      final front = beat?.front ?? page.step?.front ?? StickerColor.green;
      // Two fixed rows: the hold anchor and where we are, then the name of
      // the case (or concept) on screen.
      final header = Column(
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
                    ),
                  ),
                ),
                const SizedBox(width: AppSpace.xs),
                Flexible(
                  flex: 2,
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _pageLabel(l10n, page),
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
          SizedBox(
            height: 24,
            child: FitText(
              _caseTitle(l10n, page),
              key: const ValueKey('lesson-case-title'),
              maxLines: 1,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      );
      // Pieces that do not matter yet are gray on every page; while a
      // stretch plays, the pieces it brings home are the only ones in
      // full color.
      final muted = _conceptMuted;
      final targets = beat?.targets ?? const <int>{};
      final faded = page.hasDemo && targets.isNotEmpty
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
          // petal is on top in the first white-cross example.
          if (page.step?.id == 'crossTop')
            PositionedDirectional(
              bottom: AppSpace.xxs,
              start: 0,
              end: 0,
              child: IgnorePointer(
                child: Container(
                  key: const ValueKey('lesson-new-word'),
                  padding: const EdgeInsetsDirectional.fromSTEB(8, 2, 10, 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    color: AppColors.surface.withValues(alpha: 0.85),
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.6),
                    ),
                  ),
                  child: GlossaryNote(lessonId: _lesson.id, compact: true),
                ),
              ),
            ),
          // Corner twists scramble the bottom for a while: reassure.
          if (page.hasDemo && _messyBottom(session, beat))
            const PositionedDirectional(
              bottom: AppSpace.xs,
              start: AppSpace.xs,
              end: AppSpace.xs,
              child: IgnorePointer(
                child: Center(child: MessyBottomBanner()),
              ),
            ),
          if (_yellowBursts > 0)
            Positioned.fill(
              child: IgnorePointer(
                child: _YellowDoneBurst(key: ValueKey(_yellowBursts)),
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
      // the same on every page and every move.
      body = Column(
        children: [
          header,
          const SizedBox(height: 6),
          Expanded(child: viewport),
          const SizedBox(height: 6),
          if (page.hasDemo)
            _coach(l10n, session, beat, scheme)
          else
            SizedBox(
              height: kCoachHeight,
              child: _Explanation(lesson: _lesson, page: page),
            ),
          const SizedBox(height: AppSpace.xs),
          nav,
        ],
      );
    }

    return GlassBackground(
      child: Scaffold(
        appBar: AppBar(title: Text(lessonTitle(l10n, _lesson.id))),
        body: SafeArea(
          top: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpace.md,
                  AppSpace.xxs,
                  AppSpace.md,
                  AppSpace.md,
                ),
                child: Column(
                  children: [
                    LessonStageBar(active: page.stage, onSelect: _openStage),
                    const SizedBox(height: AppSpace.xs),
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

/// The four stage pills; the active one is lit, earlier ones are checked,
/// and any of them can be tapped to jump there.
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
    return IntrinsicHeight(
      child: Row(
        key: const ValueKey('lesson-stages'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final stage in stages) ...[
            if (stage.index > 0) const SizedBox(width: 6),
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
                        constraints: const BoxConstraints(minHeight: 44),
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          6,
                          6,
                          6,
                          6,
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
                        // Number above the name: the full pill width is
                        // left for the word, so it never breaks mid-word
                        // on a 360 dp phone.
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 18,
                              height: 18,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: selected || done
                                    ? color
                                    : color.withValues(alpha: 0.2),
                              ),
                              child: done
                                  ? const Icon(
                                      Icons.check_rounded,
                                      size: 13,
                                      color: AppColors.onAccent,
                                    )
                                  : Text(
                                      '${stage.index + 1}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        height: 1,
                                        fontWeight: FontWeight.w800,
                                        color: selected
                                            ? AppColors.onAccent
                                            : AppColors.textSecondary,
                                      ),
                                    ),
                            ),
                            const SizedBox(height: 3),
                            // One line in every language ("You did it!"
                            // must not break in two): long names shrink a
                            // little instead.
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                name,
                                key: ValueKey(
                                  'lesson-stage-name-${stage.index}',
                                ),
                                maxLines: 1,
                                softWrap: false,
                                textAlign: TextAlign.center,
                                style: textTheme.labelSmall?.copyWith(
                                  color: selected
                                      ? AppColors.textPrimary
                                      : AppColors.textSecondary,
                                  fontWeight: selected
                                      ? FontWeight.w800
                                      : FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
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
              minimumSize: const Size(0, 48),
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
            style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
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

/// Stage 4: the lesson is complete. A real-cube challenge for this stage,
/// then the next lesson, a replay or free practice on a scrambled cube.
class _NextStage extends ConsumerWidget {
  const _NextStage({required this.lesson, required this.onReplay});

  final Lesson lesson;

  /// Plays the lesson again from its goal card.
  final VoidCallback onReplay;

  void _freePractice(BuildContext context, AppLocalizations l10n) {
    final size = lesson.size;
    final scrambled = CubeState.solved(size)
        .applyAll(CubeState.randomScramble(size));
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Solver3DScreen(
          size: size,
          initialCube: scrambled,
          title: l10n.lessonFreePractice,
          practiceBanner: l10n.freePracticeBanner(lessonTitle(l10n, lesson.id)),
        ),
      ),
    );
  }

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
            lessonId: lesson.id,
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
          _ChoiceCard(
            key: const ValueKey('lesson-free-practice'),
            icon: Icons.view_in_ar_rounded,
            accent: AppColors.accentSecondary,
            title: l10n.lessonFreePractice,
            description: l10n.lessonFreePracticeDesc,
            onTap: () => _freePractice(context, l10n),
          ),
          const SizedBox(height: AppSpace.sm),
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
  const _ChallengeCard({required this.lessonId, required this.text});

  final String lessonId;
  final String text;

  @override
  ConsumerState<_ChallengeCard> createState() => _ChallengeCardState();
}

class _ChallengeCardState extends ConsumerState<_ChallengeCard> {
  String get _key => 'challengeStars.${widget.lessonId}';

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

/// "Does your real cube match?" with Yes! and Show me again. Resolves to
/// false for Yes (move on), true for Show me again, null when dismissed.
class _MatchCheckSheet extends StatelessWidget {
  const _MatchCheckSheet();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 12),
        child: GlassCard(
          key: const ValueKey('match-check'),
          blur: 28,
          selected: true,
          accent: AppColors.accentSecondary,
          borderRadius: AppRadius.lg,
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpace.gutter,
            AppSpace.lg,
            AppSpace.gutter,
            AppSpace.sm,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(
                child: AccentIcon(
                  icon: Icons.view_in_ar_rounded,
                  color: AppColors.accentSecondary,
                  size: 52,
                  glow: true,
                ),
              ),
              const SizedBox(height: AppSpace.md),
              Text(
                l10n.matchCheckTitle,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpace.lg),
              FilledButton.icon(
                key: const ValueKey('match-check-yes'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: AppColors.accentSecondary,
                  foregroundColor: AppColors.onAccent,
                ),
                onPressed: () => Navigator.of(context).pop(false),
                icon: const Icon(Icons.check_rounded),
                label: Text(l10n.matchCheckYes),
              ),
              const SizedBox(height: AppSpace.xxs),
              TextButton.icon(
                key: const ValueKey('match-check-again'),
                style: TextButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  foregroundColor: AppColors.textPrimary,
                ),
                onPressed: () => Navigator.of(context).pop(true),
                icon: const Icon(Icons.replay_rounded),
                label: Text(l10n.matchCheckAgain),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
