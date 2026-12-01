import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/reward_gate.dart';
import '../../core/ads/reward_prompt.dart';
import '../../core/cube/cube_move.dart';
import '../../core/cube/cube_state.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/move_words.dart';
import '../../core/notifications/reminder_ui.dart';
import '../../core/review/review_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/ui_kit.dart';
import '../../shared/widgets/game_glyphs.dart';
import '../../shared/widgets/cube_icons/cube_icons.dart';
import '../solver_3d/model/guide_script.dart';
import '../solver_3d/solver_3d_screen.dart';
import '../solver_3d/widgets/move_instruction.dart';
import '../timer/model/solve_record.dart';
import '../timer/model/timer_stats.dart';
import '../timer/timer_screen.dart';
import 'daily_controller.dart';

/// Today's challenge on one screen: a stats card (streak, personal best,
/// recent days), then two clear steps. Step 1 scrambles a real cube (3D
/// scramble guide, or the moves written out, folded by default); Step 2
/// solves it (timed on the real cube, or on the 3D cube). The hint sits
/// below.
class DailyScreen extends ConsumerStatefulWidget {
  const DailyScreen({super.key, this.switcher});

  /// The Daily Challenge / Speed Timer switch under the title when hosted
  /// in the Timer & Daily Challenge hub.
  final PreferredSizeWidget? switcher;

  @override
  ConsumerState<DailyScreen> createState() => _DailyScreenState();
}

class _DailyScreenState extends ConsumerState<DailyScreen> {
  bool _showMoves = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) ref.read(dailyProvider.notifier).loadScramble();
    });
  }

  /// Opens a page for today's challenge; [replace] swaps it for the page
  /// on top (the scramble guide's "now solve it").
  void _open(WidgetBuilder builder, {bool replace = false}) {
    final route = MaterialPageRoute<void>(builder: builder);
    final navigator = Navigator.of(context);
    if (replace) {
      navigator.pushReplacement(route);
    } else {
      navigator.push(route);
    }
  }

  void _openScrambleGuide(List<CubeMove> scramble) {
    final l10n = AppLocalizations.of(context);
    _open(
      (_) => Solver3DScreen(
        size: kDailySize,
        title: l10n.dailyScrambleGuideTitle,
        guide: GuideScript(
          start: CubeState.solved(kDailySize),
          moves: scramble,
          phase: 'dailyScramble',
          explanation: 'dailyScrambleStep',
        ),
        guideDoneAction: _SolveNextButtons(
          onTimer: () => _openTimer(replace: true),
          onVirtual: () => _openVirtual(replace: true),
        ),
      ),
    );
  }

  void _openTimer({bool replace = false}) {
    final state = ref.read(dailyProvider);
    if (state.scramble == null) return;
    _open(
      (_) => TimerScreen(
        size: kDailySize,
        scramble: state.scramble,
        onSolved: _reportTimerSolve,
      ),
      replace: replace,
    );
  }

  /// A timed solve of today's scramble finished: records it, then opens
  /// the completion summary over the timer (after every solve, not only
  /// the first one of the day).
  Future<void> _reportTimerSolve(SolveRecord solve) async {
    final previousBest = ref.read(dailyProvider).bestMillis;
    final millis = solve.result;
    await ref.read(dailyProvider.notifier).complete(millis: millis);
    if (!mounted) return;
    _openComplete(
      millis: millis,
      newBest: previousBest != null && millis != null && millis < previousBest,
    );
  }

  void _openVirtual({bool replace = false}) {
    final l10n = AppLocalizations.of(context);
    final cube = ref.read(dailyProvider).cube;
    if (cube == null) return;
    _open(
      (_) => Solver3DScreen(
        size: kDailySize,
        initialCube: cube,
        title: l10n.dailyTitle,
        challenge: true,
        onTimedSolve: _reportVirtualSolve,
      ),
      replace: replace,
    );
  }

  /// A 3D solve finished in [millis]: records it, then opens the
  /// completion summary.
  Future<void> _reportVirtualSolve(int millis) async {
    final previousBest = ref.read(dailyProvider).bestMillis;
    await ref.read(dailyProvider.notifier).complete(millis: millis);
    if (!mounted) return;
    _openComplete(
      millis: millis,
      newBest: previousBest != null && millis < previousBest,
    );
  }

  /// Today's challenge is done: the completion summary opens over whatever
  /// page finished it (timer or 3D cube); its Back returns to this page.
  void _openComplete({required int? millis, required bool newBest}) {
    // A solved challenge is a genuine success (the prompt is rate limited).
    unawaited(ref.read(reviewProvider).recordSuccess(ReviewMoment.daily));
    final daily = ModalRoute.of(context);
    final state = ref.read(dailyProvider);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DailyCompleteScreen(
          millis: millis,
          streak: state.streak,
          bestStreak: state.bestStreak,
          bestMillis: state.bestMillis,
          newBest: newBest,
          onBack: daily == null
              ? null
              : (context) =>
                    Navigator.of(context).popUntil((route) => route == daily),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final state = ref.watch(dailyProvider);
    final controller = ref.read(dailyProvider.notifier);
    final cube = state.cube;
    final hint = state.hint;
    final scramble = state.scramble == null
        ? null
        : MoveNotation.parseSequence(state.scramble!, kDailySize);

    return GlassBackground(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.switcher == null ? l10n.dailyTitle : l10n.homePractice,
          ),
          bottom: widget.switcher,
          // The streak stays in view while the page scrolls.
          actions: [_PinnedStreak(streak: state.streak)],
        ),
        body: SafeArea(
          top: false,
          child: PageFrame(
            child: ListView(
              padding: kPagePadding,
              children: [
                _StatsCard(state: state),
                const SizedBox(height: AppSpace.md),
                // Step 1: scramble a real (solved) cube into today's
                // challenge.
                _StepCard(
                  key: const ValueKey('daily-step1'),
                  icon: const AnimatedScrambleCubeIcon(),
                  title: l10n.dailyStep1Title,
                  children: [
                    FilledButton.tonalIcon(
                      key: const ValueKey('daily-scramble-guide'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        backgroundColor: AppColors.accentSecondary.withValues(
                          alpha: 0.22,
                        ),
                        foregroundColor: AppColors.textPrimary,
                      ),
                      onPressed: scramble == null
                          ? null
                          : () => _openScrambleGuide(scramble),
                      icon: _ButtonCube(
                        enabled: scramble != null,
                        icon: AnimatedScrambleCubeIcon.new,
                      ),
                      label: Text(l10n.dailyScrambleGuide),
                    ),
                    const SizedBox(height: AppSpace.xxs),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton.icon(
                        key: const ValueKey('daily-moves-toggle'),
                        onPressed: () =>
                            setState(() => _showMoves = !_showMoves),
                        icon: Icon(
                          _showMoves
                              ? Icons.expand_less_rounded
                              : Icons.expand_more_rounded,
                        ),
                        label: Text(
                          _showMoves
                              ? l10n.dailyHideMoves
                              : l10n.dailyShowMoves,
                        ),
                      ),
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: !_showMoves
                          ? const SizedBox(width: double.infinity)
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.timerScrambleHint,
                                  style: textTheme.bodySmall,
                                ),
                                const SizedBox(height: AppSpace.sm),
                                if (scramble == null)
                                  Text(
                                    l10n.timerLoadingScramble,
                                    key: const ValueKey('daily-scramble'),
                                  )
                                else
                                  _ScrambleSteps(
                                    key: const ValueKey('daily-scramble'),
                                    moves: scramble,
                                  ),
                              ],
                            ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpace.md),
                // Step 2: solve it, timed on the real cube or on the 3D one.
                _StepCard(
                  key: const ValueKey('daily-step2'),
                  icon: const AnimatedSolveCubeIcon(),
                  title: l10n.dailyStep2Title,
                  children: [
                    FilledButton.icon(
                      key: const ValueKey('daily-timer'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: state.scramble == null ? null : _openTimer,
                      icon: _ButtonCube(
                        enabled: state.scramble != null,
                        icon: AnimatedTimerCubeIcon.new,
                      ),
                      label: Text(l10n.dailyTimeIt),
                    ),
                    const SizedBox(height: AppSpace.sm),
                    FilledButton.tonalIcon(
                      key: const ValueKey('daily-virtual'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        backgroundColor: AppColors.glassFillStrong,
                        foregroundColor: AppColors.textPrimary,
                      ),
                      onPressed: cube == null ? null : _openVirtual,
                      icon: _ButtonCube(
                        enabled: cube != null,
                        icon: AnimatedSolveCubeIcon.new,
                      ),
                      label: Text(l10n.dailySolveVirtual),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpace.md),
                OutlinedButton.icon(
                  key: const ValueKey('daily-hint'),
                  onPressed: cube == null || hint != null
                      ? null
                      : () async {
                          // A rewarded ad unlocks today's hints.
                          if (await unlockWithFeedback(
                            context,
                            ref,
                            RewardFeature.dailyHint,
                          )) {
                            await controller.requestHint();
                          }
                        },
                  icon: _ButtonCube(
                    enabled: cube != null && hint == null,
                    icon: AnimatedHintCubeIcon.new,
                  ),
                  label: Text(l10n.dailyHint),
                ),
                if (hint != null || state.hintFailed) ...[
                  const SizedBox(height: AppSpace.md),
                  GlassCard(
                    selected: hint != null,
                    accent: AppColors.gold,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (hint == null)
                          const Icon(
                            Icons.info_outline_rounded,
                            color: AppColors.textSecondary,
                          )
                        else
                          const AnimatedHintCubeIcon(size: 28),
                        const SizedBox(width: AppSpace.sm),
                        Expanded(
                          child: Text(
                            hint == null
                                ? l10n.dailyHintFailed
                                // Plain words, no notation letters.
                                : l10n.dailyHintText(
                                    hint
                                        .map(
                                          (m) => moveInstruction(
                                            l10n,
                                            MoveNotation.parse(m, kDailySize),
                                            kDailySize,
                                          ).text(l10n),
                                        )
                                        .join(' · '),
                                  ),
                            key: const ValueKey('daily-hint-text'),
                            style: textTheme.bodyLarge,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Streak, best streak, personal best time, today's status, a milestone
/// cheer every fifth day and the recent solved days.
class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.state});

  final DailyState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final material = MaterialLocalizations.of(context);
    final date = material.formatMediumDate(state.date);
    final lit = state.streak > 0;
    final recent = state.log.reversed.take(7).toList();
    return GlassCard(
      selected: lit,
      accent: AppColors.accentWarm,
      borderRadius: AppRadius.lg,
      padding: const EdgeInsetsDirectional.all(AppSpace.md + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CubeIconTile(
                accent: lit ? AppColors.accentWarm : AppColors.textTertiary,
                size: 56,
                glow: lit,
                child: AnimatedStreakStepIcon(animate: lit),
              ),
              const SizedBox(width: AppSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.dailyFor(date), style: textTheme.bodySmall),
                    const SizedBox(height: 2),
                    Text(
                      l10n.streakDays(state.streak),
                      key: const ValueKey('daily-streak'),
                      style: textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.dailyBestStreak(state.bestStreak),
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (isStreakMilestone(state.streak)) ...[
            const SizedBox(height: AppSpace.sm),
            AppPill(
              key: const ValueKey('daily-milestone'),
              label: l10n.dailyMilestone(state.streak),
              color: AppColors.gold,
              glyph: Glyph.burst,
            ),
          ],
          const SizedBox(height: AppSpace.sm),
          Wrap(
            spacing: AppSpace.md,
            runSpacing: 2,
            children: [
              if (state.bestMillis != null)
                Text(
                  l10n.dailyPersonalBest(formatTime(state.bestMillis)),
                  key: const ValueKey('daily-personal-best'),
                  style: textTheme.titleSmall?.copyWith(color: AppColors.gold),
                ),
              // The user's best time on today's challenge.
              if (state.todayMillis != null)
                Text(
                  l10n.dailyYourTime(formatTime(state.todayMillis)),
                  key: const ValueKey('daily-best-time'),
                  style: textTheme.titleSmall,
                ),
            ],
          ),
          const SizedBox(height: AppSpace.xs),
          Row(
            children: [
              Icon(
                state.doneToday
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                size: 20,
                color: state.doneToday
                    ? AppColors.accentSecondary
                    : AppColors.textTertiary,
              ),
              const SizedBox(width: AppSpace.xs),
              Expanded(
                child: Text(
                  state.doneToday ? l10n.dailyDone : l10n.dailyNotDone,
                  key: const ValueKey('daily-status'),
                  style: textTheme.bodyMedium?.copyWith(
                    color: state.doneToday
                        ? AppColors.accentSecondary
                        : AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          if (recent.isNotEmpty) ...[
            const SizedBox(height: AppSpace.sm),
            Text(
              l10n.dailyRecentDays,
              style: textTheme.labelMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpace.xxs),
            Wrap(
              key: const ValueKey('daily-log'),
              spacing: AppSpace.xs,
              runSpacing: AppSpace.xs,
              children: [
                for (final entry in recent)
                  _LogChip(
                    date: material.formatShortMonthDay(entry.date),
                    time: entry.millis == null
                        ? null
                        : formatTime(entry.millis),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// One solved day: its date and best time (a check when untimed).
class _LogChip extends StatelessWidget {
  const _LogChip({required this.date, required this.time});

  final String date;
  final String? time;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.glassFill,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            date,
            style: textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          if (time == null)
            const Icon(
              Icons.check_rounded,
              size: 16,
              color: AppColors.accentSecondary,
            )
          else
            Text(
              time!,
              textDirection: TextDirection.ltr,
              style: textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w800,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
        ],
      ),
    );
  }
}

/// A numbered step of the challenge: icon, title and its actions.
class _StepCard extends StatelessWidget {
  const _StepCard({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
  });

  /// Animated mini-cube icon of the step.
  final Widget icon;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsetsDirectional.all(AppSpace.md + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CubeIconTile(size: 44, child: icon),
              const SizedBox(width: AppSpace.sm),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.sm),
          ...children,
        ],
      ),
    );
  }
}

/// Under the finished scramble guide: go solve it, timed on the real cube
/// or on the 3D cube.
class _SolveNextButtons extends StatelessWidget {
  const _SolveNextButtons({required this.onTimer, required this.onVirtual});

  final VoidCallback onTimer;
  final VoidCallback onVirtual;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    Widget label(String text) => Text(
      text,
      maxLines: 2,
      textAlign: TextAlign.center,
      overflow: TextOverflow.ellipsis,
    );
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            key: const ValueKey('scrambled-timer'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.xs),
            ),
            onPressed: onTimer,
            icon: const AnimatedTimerCubeIcon(size: 22),
            label: label(l10n.dailyTimeIt),
          ),
        ),
        const SizedBox(width: AppSpace.xs),
        Expanded(
          child: FilledButton.tonalIcon(
            key: const ValueKey('scrambled-virtual'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.xs),
            ),
            onPressed: onVirtual,
            icon: const AnimatedSolveCubeIcon(size: 22),
            label: label(l10n.dailySolveVirtual),
          ),
        ),
      ],
    );
  }
}

/// The completion summary of today's challenge: the solve time, the
/// personal best, the updated streak (and best streak), a milestone every
/// fifth day, and Back to the challenge page.
class DailyCompleteScreen extends StatelessWidget {
  const DailyCompleteScreen({
    super.key,
    required this.millis,
    required this.streak,
    required this.bestStreak,
    required this.bestMillis,
    required this.newBest,
    this.onBack,
  });

  /// Today's solve time; null when it was not timed.
  final int? millis;
  final int streak;
  final int bestStreak;

  /// Personal best over all days.
  final int? bestMillis;
  final bool newBest;

  /// Returns to the challenge page; by default just closes this page.
  final void Function(BuildContext context)? onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    void back() {
      final custom = onBack;
      if (custom != null) {
        custom(context);
      } else {
        Navigator.of(context).maybePop();
      }
    }

    final time = millis;
    final best = bestMillis;
    return PopScope(
      canPop: onBack == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) back();
      },
      child: GlassBackground(
        child: Scaffold(
          key: const ValueKey('daily-congrats'),
          appBar: AppBar(
            title: Text(l10n.dailyTitle),
            leading: BackButton(
              key: const ValueKey('daily-complete-back-arrow'),
              onPressed: back,
            ),
          ),
          body: SafeArea(
            top: false,
            child: PageFrame(
              child: ListView(
                padding: kPagePadding,
                children: [
                  const SizedBox(height: AppSpace.sm),
                  const Center(
                    child: AccentIcon(
                      glyph: Glyph.trophy,
                      color: AppColors.gold,
                      size: 84,
                      glow: true,
                    ),
                  ),
                  const SizedBox(height: AppSpace.md),
                  Text(
                    l10n.dailyCongratsTitle,
                    textAlign: TextAlign.center,
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (time != null) ...[
                    const SizedBox(height: AppSpace.xs),
                    Text(
                      l10n.dailyCongratsBody(formatTime(time)),
                      key: const ValueKey('daily-congrats-time'),
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge,
                    ),
                  ],
                  if (newBest) ...[
                    const SizedBox(height: AppSpace.sm),
                    Center(
                      child: AppPill(
                        key: const ValueKey('daily-congrats-pb'),
                        label: l10n.timerNewPb,
                        color: AppColors.gold,
                        glyph: Glyph.trophy,
                      ),
                    ),
                  ],
                  if (isStreakMilestone(streak)) ...[
                    const SizedBox(height: AppSpace.sm),
                    Text(
                      l10n.dailyMilestone(streak),
                      key: const ValueKey('daily-congrats-milestone'),
                      textAlign: TextAlign.center,
                      style: textTheme.titleSmall?.copyWith(
                        color: AppColors.gold,
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpace.lg),
                  // The summary: today's time and the streak up front,
                  // the records below them.
                  GlassCard(
                    key: const ValueKey('daily-complete-stats'),
                    selected: true,
                    accent: AppColors.accentWarm,
                    borderRadius: AppRadius.lg,
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _StatTile(
                                key: const ValueKey('daily-complete-time'),
                                icon: Icons.timer_rounded,
                                color: AppColors.accent,
                                label: l10n.dailyStatTime,
                                value: time == null ? '–' : formatTime(time),
                                hero: true,
                              ),
                            ),
                            Expanded(
                              child: _StatTile(
                                key: const ValueKey('daily-complete-streak'),
                                glyph: Glyph.flame,
                                color: AppColors.accentWarm,
                                label: l10n.dailyStatStreak,
                                value: l10n.streakDays(streak),
                                hero: true,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: AppSpace.lg),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _StatTile(
                                glyph: Glyph.trophy,
                                color: AppColors.gold,
                                label: l10n.dailyStatBest,
                                value: best == null ? '–' : formatTime(best),
                              ),
                            ),
                            Expanded(
                              child: _StatTile(
                                icon: Icons.military_tech_rounded,
                                color: AppColors.accentSecondary,
                                label: l10n.dailyStatBestStreak,
                                value: l10n.streakDays(bestStreak),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // One-time offer of a reminder for tomorrow (opt-in).
                  const DailyReminderOffer(),
                  const SizedBox(height: AppSpace.lg),
                  FilledButton.icon(
                    key: const ValueKey('daily-congrats-done'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                    ),
                    onPressed: back,
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: Text(
                      l10n.dailyCongratsDone,
                      textAlign: TextAlign.center,
                    ),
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

class _StatTile extends StatelessWidget {
  const _StatTile({
    super.key,
    this.icon,
    this.glyph,
    required this.color,
    required this.label,
    required this.value,
    this.hero = false,
  });

  final IconData? icon;

  /// A painted emblem (flame, trophy) in place of [icon].
  final Glyph? glyph;
  final Color color;
  final String label;
  final String value;

  /// A headline stat (today's time, the streak): bigger icon and value.
  final bool hero;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        if (glyph case final g?)
          GameGlyph(g, color: color, size: hero ? 38 : 26)
        else
          Icon(icon, color: color, size: hero ? 36 : 24),
        const SizedBox(height: AppSpace.xxs),
        Text(
          value,
          textAlign: TextAlign.center,
          style: (hero ? textTheme.headlineSmall : textTheme.titleMedium)
              ?.copyWith(color: color, fontWeight: FontWeight.w800),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

/// Today's scramble as numbered steps: an arrow and plain words each.
class _ScrambleSteps extends StatelessWidget {
  const _ScrambleSteps({super.key, required this.moves});

  final List<CubeMove> moves;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        for (final (i, move) in moves.indexed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: MoveInstructionTile(
              key: ValueKey('daily-step-$i'),
              move: move,
              size: kDailySize,
              badgeSize: 34,
              dense: true,
              leading: SizedBox(
                width: 28,
                child: Text(
                  '${i + 1}',
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// A mini-cube icon sized for a full-width button; it rests (and dims)
/// while the button is disabled.
class _ButtonCube extends StatelessWidget {
  const _ButtonCube({required this.enabled, required this.icon});

  final bool enabled;
  final AnimatedCubeIcon Function({
    Key? key,
    double size,
    bool animate,
    String? semanticLabel,
  })
  icon;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: enabled ? 1 : 0.4,
    child: icon(size: 26, animate: enabled),
  );
}


/// The streak flame pinned in the app bar: the day count in a warm pill,
/// lit while a streak is alive.
class _PinnedStreak extends StatelessWidget {
  const _PinnedStreak({required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lit = streak > 0;
    final color = lit ? AppColors.accentWarm : AppColors.textTertiary;
    return Semantics(
      label: l10n.streakDays(streak),
      excludeSemantics: true,
      child: Container(
        key: const ValueKey('daily-streak-pinned'),
        margin: const EdgeInsetsDirectional.only(end: AppSpace.sm),
        padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 12, 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          color: color.withValues(alpha: lit ? 0.2 : 0.08),
          border: Border.all(color: color.withValues(alpha: 0.7)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.local_fire_department_rounded, size: 20, color: color),
            const SizedBox(width: 4),
            Text(
              '$streak',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: lit ? AppColors.textPrimary : AppColors.textSecondary,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
