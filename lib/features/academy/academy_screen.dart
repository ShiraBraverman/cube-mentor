import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/app_banner_ad.dart';
import '../../core/ads/free_entries.dart';
import '../../core/l10n/crown_words.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/ui_kit.dart';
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
/// play a short interstitial (and its secret sheet) first. Every entry
/// counts, the "Meet the cube" warm-up and re-openings included.
Future<void> openLesson(
  BuildContext context,
  WidgetRef ref,
  Lesson lesson, {
  bool replace = false,
}) async {
  if (!context.mounted) return;
  await passFreeEntry(context, ref, item: 'lesson:${lesson.id}');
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
        bottomNavigationBar: const DockedBanner(),
        body: SafeArea(
          top: false,
          child: PageFrame(
            child: ListView(
              key: const ValueKey('academy-list'),
              padding: kPagePadding,
              children: [
                _ProgressPill(progress: progress),
                const SizedBox(height: AppSpace.sm),
                // One compact row of equal two-line chips (size over its
                // progress) that fits a 360 dp phone edge to edge, like the
                // Pattern Library, so the lessons start right below it.
                Row(
                  key: const ValueKey('academy-sizes'),
                  children: [
                    Expanded(
                      flex: 5,
                      child: _SizeFilterChip(
                        chipKey: const ValueKey('academy-size-all'),
                        title: l10n.academyAllSizes,
                        done: progress.completedCount,
                        total: kLessons.length,
                        semantics: l10n.academyProgress(
                          progress.completedCount,
                          kLessons.length,
                        ),
                        selected: _size == null,
                        onSelected: () => setState(() => _size = null),
                      ),
                    ),
                    // Each size with its own count: "3×3" over "2 / 8".
                    for (final size in _sizes) ...[
                      const SizedBox(width: AppSpace.xxs),
                      Expanded(
                        flex: 4,
                        child: _SizeFilterChip(
                          chipKey: ValueKey('academy-size-$size'),
                          title: l10n.cubeSizeLabel(size),
                          done: progress.completedOfSize(size),
                          total: lessonsOfSize(size),
                          semantics: l10n.academySizeProgress(
                            l10n.cubeSizeLabel(size),
                            progress.completedOfSize(size),
                            lessonsOfSize(size),
                          ),
                          selected: _size == size,
                          onSelected: () => setState(() => _size = size),
                        ),
                      ),
                    ],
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
                        _CrownSectionHeader(
                          crown: lesson.crown,
                          done: {
                            for (var c = 1; c <= 3; c++)
                              if (kLessons
                                  .where((l) => l.crown == c)
                                  .every((l) => progress.isDone(l.id)))
                                c,
                          },
                        ),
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

/// A size filter chip in two lines: the size (or "All sizes") in bold over
/// its completed count, with a check once every lesson of it is done. The
/// full "3×3 • 2 / 8 completed" is spelled out for screen readers.
class _SizeFilterChip extends StatelessWidget {
  const _SizeFilterChip({
    required this.chipKey,
    required this.title,
    required this.done,
    required this.total,
    required this.semantics,
    required this.selected,
    required this.onSelected,
  });

  /// Key of the chip itself (tests read its selected state).
  final Key chipKey;
  final String title;
  final int done;
  final int total;
  final String semantics;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = selected ? AppColors.textPrimary : AppColors.textSecondary;
    final complete = total > 0 && done >= total;
    return Tooltip(
      message: semantics,
      excludeFromSemantics: true,
      child: Semantics(
        label: semantics,
        excludeSemantics: true,
        selected: selected,
        button: true,
        child: ChoiceChip(
          key: chipKey,
          showCheckmark: false,
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.symmetric(vertical: 2),
          labelPadding: const EdgeInsets.symmetric(horizontal: 5),
          selected: selected,
          onSelected: (_) => onSelected(),
          label: SizedBox(
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    style: textTheme.labelLarge?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        complete
                            ? Icons.check_circle_rounded
                            : Icons.school_rounded,
                        size: 11,
                        color: complete ? AppColors.accentSecondary : color,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '$done / $total',
                        textDirection: TextDirection.ltr,
                        style: textTheme.labelSmall?.copyWith(
                          color: color,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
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

/// A slim line on top: "3 of 30 lessons completed" and a thin bar, so
/// the lessons start right below it.
class _ProgressPill extends StatelessWidget {
  const _ProgressPill({required this.progress});

  final AcademyProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final done = progress.completedCount;
    final total = kLessons.length;
    return GlassCard(
      key: const ValueKey('academy-progress'),
      accent: AppColors.gold,
      borderRadius: AppRadius.lg,
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.sm,
        AppSpace.xs,
        AppSpace.md,
        AppSpace.xs,
      ),
      child: Row(
        children: [
          const GameGlyph(Glyph.trophy, size: 22, color: AppColors.gold),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: Text(
              l10n.academyProgress(done, total),
              // One line in most languages; German, Spanish, Turkish and
              // Burmese need a second one on a 360 dp phone.
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
          const SizedBox(width: AppSpace.sm),
          SizedBox(
            width: 64,
            child: GlowProgressBar(
              value: done / total,
              color: AppColors.gold,
              height: 6,
            ),
          ),
        ],
      ),
    );
  }
}

/// One lesson: the little cube showing the stage it builds on the leading
/// side (left in LTR, right in RTL) with a small step badge on its corner,
/// then the short title. No descriptions: the picture says it.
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
      padding: const EdgeInsetsDirectional.all(AppSpace.sm),
      child: Row(
        children: [
          // The stage the lesson builds, its step badge on the top corner,
          // a check once done and a play badge on the lesson to continue.
          SizedBox.square(
            key: ValueKey('lesson-cube-${lesson.id}'),
            dimension: 72,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: StageCube(lesson: lesson, dimension: 72),
                ),
                PositionedDirectional(
                  top: -4,
                  start: -4,
                  child: _StepBadge(number: number, accent: accent),
                ),
                if (done)
                  const PositionedDirectional(
                    top: -4,
                    end: -4,
                    child: _DoneBadge(),
                  ),
                if (next)
                  const PositionedDirectional(
                    bottom: -4,
                    end: -4,
                    child: Icon(
                      Icons.play_circle_fill_rounded,
                      color: AppColors.accent,
                      size: 24,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpace.md),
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
        ],
      ),
    );
  }
}

/// The small step number on the cube's corner (a cap for the warm-up).
class _StepBadge extends StatelessWidget {
  const _StepBadge({required this.number, required this.accent});

  final int number;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('lesson-step-badge'),
      width: 22,
      height: 22,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface,
        border: Border.all(color: accent, width: 1.5),
      ),
      child: number == 0
          ? Icon(Icons.school_rounded, color: accent, size: 13)
          : Text(
              '$number',
              textDirection: TextDirection.ltr,
              style: TextStyle(
                color: accent,
                fontSize: 12,
                height: 1,
                fontWeight: FontWeight.w900,
              ),
            ),
    );
  }
}

/// A small check on a finished lesson.
class _DoneBadge extends StatelessWidget {
  const _DoneBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}

/// The crown badges, the crown's name and its goal above its lessons.
class _CrownSectionHeader extends StatelessWidget {
  const _CrownSectionHeader({required this.crown, required this.done});

  final int crown;

  /// Layers whose lessons are all completed.
  final Set<int> done;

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
          CrownTracker(active: crown, done: done),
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
