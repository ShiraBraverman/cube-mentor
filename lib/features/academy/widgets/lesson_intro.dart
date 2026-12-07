import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_move.dart';
import '../../../core/cube/cube_state.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/settings/intro_preference.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/glass.dart';
import '../../../core/theme/sticker_palette.dart';
import '../../../shared/widgets/game_glyphs.dart';
import '../../../shared/widgets/info_button.dart';
import '../../solver_3d/interaction/eager_pan.dart';
import '../../solver_3d/render/cube_painter.dart';
import '../model/cue_text.dart';
import '../model/lesson.dart';
import '../model/lesson_algorithms.dart';
import '../model/move_chunks.dart';
import 'algorithm_practice.dart';
import 'glossary_note.dart';
import 'lesson_coach.dart';
import '../model/lesson_catalog.dart';
import '../model/lesson_goal.dart';

/// What the goal preview shows.
enum GoalView {
  /// Loops start -> moves -> goal.
  morph,
  start,
  goal,
}

/// A gently swaying mini cube showing a lesson's goal: target pieces glow,
/// earlier ones are dimmed and the rest are gray. In [GoalView.morph] it
/// keeps replaying the way from the start state to the goal at a teaching
/// pace ([pace]). A finger anywhere on it turns it freely in 360 degrees.
class GoalPreview extends StatefulWidget {
  const GoalPreview({
    super.key,
    required this.data,
    this.view = GoalView.morph,
    this.showPhase = true,
  });

  final GoalPreviewData data;
  final GoalView view;

  /// Shows the "Start" / "Goal" pill in the corner.
  final bool showPhase;

  /// Playback speed of the demonstration against a brisk demo: about half
  /// speed, so every turn can be followed.
  static const double pace = 0.45;

  @override
  State<GoalPreview> createState() => _GoalPreviewState();
}

class _GoalPreviewState extends State<GoalPreview>
    with TickerProviderStateMixin {
  static const _holdStart = 1.4;
  static const _holdGoal = 2.2;
  static const _orbitPerPixel = 0.012;

  /// Orientation the finger set; the sway plays around it.
  CubeOrientation _orbit = CubeOrientation.initial;

  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 16),
  )..repeat();
  late final AnimationController _morph = AnimationController(vsync: this);
  late List<CubeState> _states;
  late double _moveSeconds;

  @override
  void initState() {
    super.initState();
    _prepare();
  }

  @override
  void didUpdateWidget(GoalPreview old) {
    super.didUpdateWidget(old);
    if (old.data != widget.data) _prepare();
    if (old.view != widget.view) _syncMorph();
  }

  void _prepare() {
    final moves = widget.data.moves;
    _states = [widget.data.start];
    for (final move in moves) {
      _states.add(_states.last.apply(move));
    }
    // Long algorithms play a little faster so a loop stays watchable, all
    // at the slowed teaching pace.
    _moveSeconds = moves.isEmpty
        ? 0
        : (3.6 / moves.length).clamp(0.18, 0.45) / GoalPreview.pace;
    final total = _holdStart + moves.length * _moveSeconds + _holdGoal;
    _morph.duration = Duration(milliseconds: (total * 1000).round());
    _syncMorph();
  }

  void _syncMorph() {
    if (widget.view == GoalView.morph && widget.data.morphs) {
      _morph.repeat();
    } else {
      _morph.stop();
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    _morph.dispose();
    super.dispose();
  }

  /// Cube and turn at the current point of the loop.
  (CubeState, LayerTurn?, bool) _frameNow() {
    final data = widget.data;
    if (widget.view == GoalView.start) return (data.start, null, false);
    if (widget.view == GoalView.goal || !data.morphs) {
      return (data.goal, null, true);
    }
    final seconds =
        _morph.value * _morph.duration!.inMilliseconds / 1000 - _holdStart;
    if (seconds < 0) return (data.start, null, false);
    final index = (seconds / _moveSeconds).floor();
    if (index >= data.moves.length) return (data.goal, null, true);
    final progress = Curves.easeInOut.transform(
      (seconds / _moveSeconds - index).clamp(0.0, 1.0),
    );
    return (
      _states[index],
      LayerTurn.ofMove(data.moves[index], progress),
      false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return RawGestureDetector(
      key: const ValueKey('intro-orbit'),
      behavior: HitTestBehavior.opaque,
      gestures: {
        EagerPanGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<EagerPanGestureRecognizer>(
              EagerPanGestureRecognizer.new,
              (r) => r.onUpdate = (d) => setState(() {
                _orbit = _orbit.rotatedOnScreen(
                  d.delta.dx * _orbitPerPixel,
                  d.delta.dy * _orbitPerPixel,
                );
              }),
            ),
      },
      child: _paint(l10n),
    );
  }

  Widget _paint(AppLocalizations l10n) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([_spin, _morph]),
        builder: (context, _) {
          final (cube, turn, atGoal) = _frameNow();
          return Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: CubePainter(
                    palette: StickerPalette.of(context),
                    frame: CubeFrame(
                      cube: cube,
                      orbit: _orbit.rotatedOnScreen(
                        0.5 * _wave(_spin.value),
                        0,
                      ),
                      turn: turn,
                      muted: widget.data.muted,
                    ),
                  ),
                ),
              ),
              if (widget.data.morphs && widget.showPhase)
                PositionedDirectional(
                  top: 0,
                  start: 0,
                  child: _PhasePill(
                    key: const ValueKey('intro-phase'),
                    label: atGoal ? l10n.introStateGoal : l10n.introStateStart,
                    goal: atGoal,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  /// Gentle back-and-forth sway in [-1, 1], so the front stays readable.
  static double _wave(double t) {
    final x = (t * 4) % 4;
    return x < 2 ? x - 1 : 3 - x;
  }
}

class _PhasePill extends StatelessWidget {
  const _PhasePill({super.key, required this.label, required this.goal});

  final String label;
  final bool goal;

  @override
  Widget build(BuildContext context) {
    final color = goal ? AppColors.accentSecondary : AppColors.textSecondary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color.withValues(alpha: 0.16),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: color, fontWeight: FontWeight.w700),
      ),
    );
  }
}

/// "Before -> after" intro of a lesson (or of a guided solving sub-step):
/// the goal on a live mini cube, one sentence on what to reach and a button
/// to start step by step. How to hold the cube, how it is done and why it
/// works fold away behind one toggle (closed by default), so beginners see
/// just the goal first.
class LessonIntroCard extends StatefulWidget {
  const LessonIntroCard({
    super.key,
    required this.lesson,
    required this.onStart,
    this.previewHeight = 200,
    this.objective = false,
  });

  final Lesson lesson;
  final VoidCallback onStart;
  final double previewHeight;

  /// Inside an Academy lesson: the goal reads as a gold "Your Goal" with a
  /// target (what you will do), unlike the solver's "What's the
  /// goal?" card for the step being solved.
  final bool objective;

  @override
  State<LessonIntroCard> createState() => _LessonIntroCardState();
}

class _LessonIntroCardState extends State<LessonIntroCard> {
  late GoalPreviewData _data = GoalPreviewData.of(widget.lesson);
  late List<LessonAlgorithm> _algorithms = lessonAlgorithms(widget.lesson);
  GoalView _view = GoalView.morph;

  /// The hold / how / why details are open.
  bool _details = false;

  @override
  void didUpdateWidget(LessonIntroCard old) {
    super.didUpdateWidget(old);
    if (old.lesson.id != widget.lesson.id) {
      _data = GoalPreviewData.of(widget.lesson);
      _algorithms = lessonAlgorithms(widget.lesson);
      _view = GoalView.morph;
      _details = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final id = widget.lesson.id;
    final bullets = introHowText(
      l10n,
      id,
    ).split('\n').where((line) => line.trim().isNotEmpty).toList();

    // The text scrolls; the start button stays pinned below it.
    return Column(
      key: const ValueKey('lesson-intro'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                GlassCard(
                  padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 10),
                  child: Column(
                    children: [
                      SizedBox(
                        height: widget.previewHeight,
                        child: GoalPreview(
                          key: const ValueKey('intro-preview'),
                          data: _data,
                          view: _view,
                        ),
                      ),
                      if (_data.morphs) ...[
                        const SizedBox(height: 8),
                        SegmentedButton<GoalView>(
                          key: const ValueKey('intro-view'),
                          showSelectedIcon: false,
                          segments: [
                            ButtonSegment(
                              value: GoalView.morph,
                              icon: Tooltip(
                                message: l10n.introPlayMorph,
                                child: const Icon(
                                  Icons.autorenew_rounded,
                                  size: 18,
                                ),
                              ),
                            ),
                            ButtonSegment(
                              value: GoalView.start,
                              label: Text(l10n.introStateStart),
                            ),
                            ButtonSegment(
                              value: GoalView.goal,
                              label: Text(l10n.introStateGoal),
                            ),
                          ],
                          selected: {_view},
                          onSelectionChanged: (s) =>
                              setState(() => _view = s.first),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                GlassCard(
                  key: ValueKey(
                    widget.objective ? 'intro-objective' : 'intro-goal-card',
                  ),
                  selected: widget.objective,
                  accent: widget.objective ? AppColors.gold : AppColors.accent,
                  padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // "Your Goal" with a target, and a "?" that opens the
                      // hold / how / why details.
                      Row(
                        children: [
                          Expanded(
                            child: _Heading(
                              glyph: widget.objective ? Glyph.target : null,
                              icon: Icons.flag_rounded,
                              text: widget.objective
                                  ? l10n.lessonObjectiveHeading
                                  : l10n.introGoalHeading,
                              color: widget.objective ? AppColors.gold : null,
                            ),
                          ),
                          InfoToggleButton(
                            key: const ValueKey('intro-details-toggle'),
                            open: _details,
                            color: widget.objective
                                ? AppColors.gold
                                : AppColors.accent,
                            onTap: () => setState(() => _details = !_details),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        introGoalText(l10n, id),
                        key: const ValueKey('intro-goal'),
                        style: textTheme.bodyLarge,
                      ),
                      // Cubing names the lesson uses (Sune, T-perm,
                      // parity...), each explained in plain words up front.
                      if (id != 'cross')
                        GlossaryNote(lessonId: id, compact: true),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment.topCenter,
                        child: !_details
                            ? const SizedBox(width: double.infinity)
                            : Column(
                                key: const ValueKey('intro-details'),
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 6),
                                  _Heading(
                                    icon: Icons.pan_tool_alt_rounded,
                                    text: l10n.introHoldHeading,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    introHoldText(l10n, id),
                                    key: const ValueKey('intro-hold'),
                                    style: textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 14),
                                  _Heading(
                                    icon: Icons.lightbulb_rounded,
                                    text: l10n.introHowHeading,
                                  ),
                                  const SizedBox(height: 4),
                                  for (final line in bullets)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsetsDirectional.only(
                                              top: 7,
                                              end: 8,
                                            ),
                                            child: Icon(
                                              Icons.circle,
                                              size: 6,
                                              color: AppColors.accentSecondary,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              line,
                                              style: textTheme.bodyMedium,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  const SizedBox(height: 14),
                                  _Heading(
                                    icon: Icons.psychology_alt_rounded,
                                    text: l10n.introWhyHeading,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    introWhyText(l10n, id),
                                    key: const ValueKey('intro-why'),
                                    style: textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                      ),
                    ],
                  ),
                ),
                // Inside a lesson: every algorithm it uses, by its catchy
                // name, its moves as arrowed words and a looping 3D cube.
                if (widget.objective && _algorithms.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  _Heading(
                    icon: Icons.auto_awesome_rounded,
                    text: l10n.introAlgorithmsHeading,
                    color: AppColors.accentSecondary,
                  ),
                  const SizedBox(height: 6),
                  for (final (i, algorithm) in _algorithms.indexed) ...[
                    if (i > 0) const SizedBox(height: 8),
                    AlgorithmCard(
                      lessonId: widget.lesson.id,
                      algorithm: algorithm,
                      size: widget.lesson.size,
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          key: const ValueKey('intro-start'),
          style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
          onPressed: widget.onStart,
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(l10n.introStart, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({
    required this.icon,
    required this.text,
    this.color,
    this.glyph,
  });

  final IconData icon;

  /// A painted emblem drawn in place of [icon].
  final Glyph? glyph;
  final String text;

  /// Defaults to the accent.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (glyph case final g?)
          GameGlyph(g, size: 22, color: color ?? AppColors.accent)
        else
          Icon(icon, size: 18, color: color ?? AppColors.accent),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: color ?? AppColors.accent,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

/// Opens the intro of the lesson teaching a guided solver sub-step as a
/// bottom sheet; the returned future completes when it is dismissed.
Future<void> showSubStepIntro(
  BuildContext context, {
  required int crown,
  required int subStep,
}) {
  final lesson = lessonForSubStep(crown, subStep);
  if (lesson == null) return Future.value();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      final l10n = AppLocalizations.of(context);
      return SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.9,
            maxWidth: 560,
          ),
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: AppColors.backgroundTop.withValues(alpha: 0.96),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  lessonTitle(l10n, lesson.id),
                  key: const ValueKey('substep-intro-title'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Flexible(
                  child: LessonIntroCard(
                    lesson: lesson,
                    previewHeight: 160,
                    onStart: () => Navigator.of(context).pop(),
                  ),
                ),
                const _AutoShowSwitch(),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// "Don't show automatically again": stops the solver from opening the goal
/// sheet at each new sub-step. The flag button still reopens it.
class _AutoShowSwitch extends ConsumerWidget {
  const _AutoShowSwitch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final auto = ref.watch(subStepIntroAutoProvider);
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 4),
      child: Material(
        type: MaterialType.transparency,
        child: SwitchListTile(
          key: const ValueKey('intro-dont-show'),
          dense: true,
          contentPadding: const EdgeInsetsDirectional.only(start: 4),
          value: !auto,
          onChanged: (off) =>
              ref.read(subStepIntroAutoProvider.notifier).set(!off),
          title: Text(
            l10n.introDontShowAgain,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: AppColors.textSecondary),
          ),
        ),
      ),
    );
  }
}

/// One named algorithm of a lesson: a small cube looping it (held the way
/// the lesson plays it, from the case it fixes to that stage solved), its
/// catchy name, one sentence on what it does on the cube, its moves as a
/// rhythmic chant (direction words over their notation, see [RhythmFlow])
/// and a "Practice algorithm" button opening a hands-on mini practice on a live 3D cube.
class AlgorithmCard extends StatelessWidget {
  const AlgorithmCard({
    super.key,
    required this.lessonId,
    required this.algorithm,
    required this.size,
  });

  final String lessonId;
  final LessonAlgorithm algorithm;
  final int size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final moves = MoveNotation.parseSequence(algorithm.moves, size);
    final name = chunkTitle(
      l10n,
      MoveChunk(kind: algorithm.kind, start: 0, end: moves.length),
    );
    return GlassCard(
      key: ValueKey('algorithm-${algorithm.kind.name}'),
      selected: true,
      accent: AppColors.accentSecondary,
      padding: const EdgeInsetsDirectional.fromSTEB(6, 6, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SizedBox.square(
                dimension: 92,
                child: GoalPreview(
                  key: ValueKey('algorithm-preview-${algorithm.kind.name}'),
                  data: algorithmPreview(lessonId, algorithm, size),
                  showPhase: false,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      name,
                      key: const ValueKey('algorithm-name'),
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.accentSecondary,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      algorithmPurpose(l10n, lessonId, size, algorithm.kind),
                      key: const ValueKey('algorithm-purpose'),
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // The moves as a chant: direction words over their notation.
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 6),
            child: RhythmFlow(
              key: const ValueKey('algorithm-rhythm'),
              moves: moves,
              size: size,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 6),
            child: FilledButton.tonalIcon(
              key: ValueKey('algorithm-practice-${algorithm.kind.name}'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                backgroundColor: AppColors.accentSecondary.withValues(
                  alpha: 0.18,
                ),
                foregroundColor: AppColors.accentSecondary,
                side: BorderSide(
                  color: AppColors.accentSecondary.withValues(alpha: 0.6),
                ),
              ),
              onPressed: () => showAlgorithmPractice(
                context,
                lessonId: lessonId,
                algorithm: algorithm,
                size: size,
              ),
              icon: const Icon(Icons.fitness_center_rounded, size: 18),
              label: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  l10n.algorithmPractice,
                  maxLines: 1,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
