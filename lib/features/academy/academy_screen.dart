import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/free_entries.dart';
import '../../core/l10n/crown_words.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/ui_kit.dart';
import '../../shared/widgets/cube_icons/cube_icons.dart';
import '../../shared/widgets/game_glyphs.dart';
import '../../shared/widgets/info_button.dart';
import '../solver_3d/widgets/crown_tracker.dart';
import 'lesson_screen.dart';
import 'model/academy_progress.dart';
import 'model/lesson.dart';
import 'model/lesson_catalog.dart';
import 'widgets/stage_cube.dart';

/// Opens [lesson], fully: no padlocks and no unlock prompts. The entry goes
/// through the shared silent free-entry cycle ([passFreeEntry]), which may
/// play a short interstitial first.
Future<void> openLesson(
  BuildContext context,
  WidgetRef ref,
  Lesson lesson, {
  bool replace = false,
}) async {
  if (!context.mounted) return;
  await passFreeEntry(context, ref);
  if (!context.mounted) return;
  final route = MaterialPageRoute<void>(
    builder: (_) => LessonScreen(lesson: lesson),
  );
  final navigator = Navigator.of(context);
  if (replace) {
    await navigator.pushReplacement(route);
  } else {
    await navigator.push(route);
  }
}

/// Lessons grouped by track, with overall progress and crowns earned.
///
/// Opens filtered to [initialSize] (the size selected on the home screen);
/// the size chips switch to another size or back to every lesson.
class AcademyScreen extends ConsumerStatefulWidget {
  const AcademyScreen({super.key, this.initialSize});

  /// Cube size whose lessons are shown first; null shows every lesson.
  final int? initialSize;

  @override
  ConsumerState<AcademyScreen> createState() => _AcademyScreenState();
}

class _AcademyScreenState extends ConsumerState<AcademyScreen> {
  /// Sizes that have lessons, smallest first.
  static final List<int> _sizes = {
    for (final lesson in kLessons) lesson.size,
  }.toList()..sort();

  late int? _size = _sizes.contains(widget.initialSize)
      ? widget.initialSize
      : null;

  /// The "what is a layer" explanation is open (behind the "?").
  bool _layerInfo = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final progress = ref.watch(academyProgressProvider);
    final nextId = progress.nextLesson?.id;
    final lessons = [
      for (final lesson in kLessons)
        if (_size == null || lesson.size == _size) lesson,
    ];

    return GlassBackground(
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.academyTitle)),
        body: SafeArea(
          top: false,
          child: PageFrame(
            child: ListView(
              padding: kPagePadding,
              children: [
                const ContinueLearningCard(),
                const SizedBox(height: AppSpace.md),
                _ProgressHero(progress: progress),
                const SizedBox(height: AppSpace.md),
                Wrap(
                  key: const ValueKey('academy-sizes'),
                  spacing: AppSpace.xs,
                  runSpacing: AppSpace.xs,
                  children: [
                    ChoiceChip(
                      key: const ValueKey('academy-size-all'),
                      label: Text(l10n.academyAllSizes),
                      selected: _size == null,
                      onSelected: (_) => setState(() => _size = null),
                    ),
                    // Each size with its own count: "3×3 • 2 / 8 completed".
                    for (final size in _sizes)
                      ChoiceChip(
                        key: ValueKey('academy-size-$size'),
                        label: Text(
                          l10n.academySizeProgress(
                            l10n.cubeSizeLabel(size),
                            progress.completedOfSize(size),
                            lessonsOfSize(size),
                          ),
                        ),
                        selected: _size == size,
                        onSelected: (_) => setState(() => _size = size),
                      ),
                  ],
                ),
                for (final track in LessonTrack.values)
                  if (lessons.any((l) => l.track == track)) ...[
                    SectionHeader(
                      title: trackTitle(l10n, track),
                      // Where layers are first met: what a layer is, one
                      // tap away behind the "?".
                      trailing: track == LessonTrack.beginner
                          ? InfoToggleButton(
                              key: const ValueKey('academy-crown-info'),
                              open: _layerInfo,
                              color: AppColors.gold,
                              onTap: () =>
                                  setState(() => _layerInfo = !_layerInfo),
                            )
                          : null,
                    ),
                    if (track == LessonTrack.beginner && _layerInfo)
                      Padding(
                        key: const ValueKey('academy-crown-explain'),
                        padding: const EdgeInsetsDirectional.only(
                          bottom: AppSpace.sm,
                        ),
                        child: Text(
                          l10n.crownExplain,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.textSecondary),
                        ),
                      ),
                    for (final lesson in lessons.where(
                      (l) => l.track == track,
                    )) ...[
                      // A header opens each crown of the beginner's method.
                      if (lesson.crown > 0 && lesson.subStep == 1)
                        _CrownSectionHeader(crown: lesson.crown),
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          bottom: AppSpace.sm,
                        ),
                        child: _LessonTile(
                          lesson: lesson,
                          number: lessonStepNumber(lesson),
                          showSize: _size == null,
                          done: progress.isDone(lesson.id),
                          next: lesson.id == nextId,
                        ),
                      ),
                    ],
                  ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "Continue learning" hero: the next lesson and overall progress, one tap
/// away at the top of the Academy.
class ContinueLearningCard extends ConsumerWidget {
  const ContinueLearningCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final progress = ref.watch(academyProgressProvider);
    final next = progress.nextLesson;
    final done = progress.completedCount;
    final total = kLessons.length;
    return GlassCard(
      key: const ValueKey('continue-learning'),
      selected: true,
      accent: AppColors.gold,
      borderRadius: AppRadius.lg,
      padding: const EdgeInsetsDirectional.all(AppSpace.lg - 4),
      onTap: next == null ? null : () => openLesson(context, ref, next),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CubeIconTile(
                accent: AppColors.gold,
                glow: true,
                child: AnimatedAcademyCubeIcon(),
              ),
              const SizedBox(width: AppSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      done == 0 ? l10n.startLearning : l10n.continueLearning,
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.gold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      next == null
                          ? l10n.academyAllDone
                          : lessonTitle(l10n, next.id),
                      style: textTheme.titleLarge,
                    ),
                  ],
                ),
              ),
              if (next != null) ...[
                const SizedBox(width: AppSpace.xs),
                const Icon(
                  Icons.play_circle_fill_rounded,
                  color: AppColors.gold,
                  size: 40,
                ),
              ],
            ],
          ),
          if (next != null) ...[
            const SizedBox(height: AppSpace.sm),
            Text(
              l10n.lessonOf(lessonIndex(next.id) + 1, total),
              style: textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

/// The first crown whose beginner lessons are not all done (1-3), or one
/// past the last once every crown is earned.
int _activeCrown(AcademyProgress progress) {
  for (var crown = 1; crown <= kCrowns; crown++) {
    final lessons = kLessons.where((l) => l.crown == crown);
    if (lessons.isEmpty || !lessons.every((l) => progress.isDone(l.id))) {
      return crown;
    }
  }
  return kCrowns + 1;
}

class _ProgressHero extends StatelessWidget {
  const _ProgressHero({required this.progress});

  final AcademyProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final done = progress.completedCount;
    final total = kLessons.length;
    return GlassCard(
      key: const ValueKey('academy-progress'),
      selected: true,
      accent: AppColors.gold,
      borderRadius: AppRadius.lg,
      padding: const EdgeInsetsDirectional.all(AppSpace.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AccentIcon(
                glyph: Glyph.trophy,
                color: AppColors.gold,
                size: 56,
                glow: true,
              ),
              const SizedBox(width: AppSpace.md),
              Expanded(
                child: Text(
                  l10n.academyProgress(done, total),
                  style: textTheme.titleLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.lg),
          GlowProgressBar(value: done / total, color: AppColors.gold),
          const SizedBox(height: AppSpace.md),
          CrownTracker(active: _activeCrown(progress)),
        ],
      ),
    );
  }
}

/// One lesson: a big step number, a short title and a little cube showing
/// the stage the lesson builds. No descriptions: the picture says it.
class _LessonTile extends ConsumerWidget {
  const _LessonTile({
    required this.lesson,
    required this.number,
    required this.showSize,
    required this.done,
    required this.next,
  });

  final Lesson lesson;

  /// Step number in its track; 0 for the warm-up lesson.
  final int number;

  /// Every size is listed: each tile names its cube size.
  final bool showSize;
  final bool done;

  /// The lesson to continue with: lit so the path forward is obvious.
  final bool next;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final accent = done
        ? AppColors.accentSecondary
        : (next ? AppColors.accent : AppColors.textSecondary);
    return GlassCard(
      key: ValueKey('lesson-${lesson.id}'),
      selected: next,
      onTap: () => openLesson(context, ref, lesson),
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.sm,
        AppSpace.sm,
        AppSpace.sm,
        AppSpace.sm,
      ),
      child: Row(
        children: [
          _StepNumber(number: number, done: done, accent: accent),
          const SizedBox(width: AppSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lessonName(l10n, lesson.id),
                  key: ValueKey('lesson-title-${lesson.id}'),
                  style: textTheme.titleMedium,
                ),
                if (showSize || lesson.advanced) ...[
                  const SizedBox(height: AppSpace.xxs),
                  Wrap(
                    spacing: AppSpace.xs,
                    runSpacing: AppSpace.xxs,
                    children: [
                      if (showSize)
                        AppPill(
                          label: l10n.cubeSizeLabel(lesson.size),
                          icon: Icons.view_in_ar_rounded,
                        ),
                      if (lesson.advanced)
                        AppPill(
                          label: l10n.lessonAdvanced,
                          color: AppColors.accentWarm,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpace.xs),
          // The stage the lesson builds, with a play badge on the lesson
          // to continue with.
          Stack(
            clipBehavior: Clip.none,
            children: [
              StageCube(lesson: lesson, dimension: 80),
              if (next)
                const PositionedDirectional(
                  bottom: -2,
                  end: -2,
                  child: Icon(
                    Icons.play_circle_fill_rounded,
                    color: AppColors.accent,
                    size: 26,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A big step number in a ring (a cap for the warm-up lesson); a finished
/// lesson keeps its number and gets a small check badge.
class _StepNumber extends StatelessWidget {
  const _StepNumber({
    required this.number,
    required this.done,
    required this.accent,
  });

  final int number;
  final bool done;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.withValues(alpha: 0.14),
                border: Border.all(
                  color: accent.withValues(alpha: 0.8),
                  width: 2,
                ),
              ),
              child: number == 0
                  ? Icon(Icons.school_rounded, color: accent, size: 26)
                  : Text(
                      '$number',
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        color: accent,
                        fontSize: 28,
                        height: 1,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
            ),
          ),
          if (done)
            PositionedDirectional(
              top: -2,
              end: -2,
              child: Container(
                key: const ValueKey('lesson-done-badge'),
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.accentSecondary,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: AppColors.onAccent,
                  size: 14,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The crown badges, the crown's name and its goal above its lessons.
class _CrownSectionHeader extends StatelessWidget {
  const _CrownSectionHeader({required this.crown});

  final int crown;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      key: ValueKey('academy-crown-$crown'),
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.xxs,
        AppSpace.xs,
        AppSpace.xxs,
        AppSpace.sm,
      ),
      child: Row(
        children: [
          CrownTracker(active: crown),
          const SizedBox(width: AppSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  crownName(l10n, crown),
                  style: textTheme.titleSmall?.copyWith(color: AppColors.gold),
                ),
                Text(crownGoal(l10n, crown), style: textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
