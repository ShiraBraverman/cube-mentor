import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/app_banner_ad.dart';
import '../../core/celebration/celebration.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/feedback/feedback_service.dart';
import '../../core/settings/clock.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/screen_room.dart';
import '../../core/theme/ui_kit.dart';
import '../../shared/widgets/game_glyphs.dart';
import '../../shared/widgets/info_button.dart';
import '../home/home_controller.dart';
import 'model/solve_record.dart';
import 'model/timer_controller.dart';
import 'model/timer_stats.dart';

/// Speed timer: hold-to-start pad, optional inspection, penalties and
/// ao5 / ao12 / ao100 / best statistics per cube size. Free play shows a
/// fresh WCA-style scramble above the pad (the refresh icon draws another
/// one); the daily challenge passes a fixed [scramble] instead. While the
/// inspection counts down and while the clock runs, everything but the pad
/// and the docked banner is hidden.
class TimerScreen extends ConsumerStatefulWidget {
  const TimerScreen({
    super.key,
    required this.size,
    this.scramble,
    this.onSolved,
    this.switcher,
  });

  /// The Daily Challenge / Speed Timer switch under the title when hosted
  /// in the Timer & Daily Challenge hub.
  final PreferredSizeWidget? switcher;

  final int size;

  /// A fixed scramble (daily challenge); hides the size picker.
  final String? scramble;

  /// Called after every finished (recorded) solve.
  final ValueChanged<SolveRecord>? onSolved;

  @override
  ConsumerState<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends ConsumerState<TimerScreen>
    with SingleTickerProviderStateMixin {
  late int _size = widget.size;
  late final Ticker _ticker = createTicker((_) {
    // Runs out the 15-second inspection (then the clock starts with +2).
    ref.read(timerProvider(_size).notifier).tick(_now());
    _inspectionCue();
    setState(() {});
  });

  /// The WCA inspection calls already given this countdown: 0 none, 1 the
  /// 8-second one, 2 the 12-second one.
  int _calls = 0;

  int _now() => ref.read(clockProvider)().millisecondsSinceEpoch;

  @override
  void initState() {
    super.initState();
    final scramble = widget.scramble;
    Future.microtask(() {
      if (!mounted) return;
      if (scramble != null) {
        ref.read(timerProvider(_size).notifier).useScramble(scramble);
      } else {
        _ensureScramble();
      }
    });
  }

  /// Free play: makes sure the selected size has a scramble to show.
  void _ensureScramble() {
    final state = ref.read(timerProvider(_size));
    if (state.scramble == null && !state.fixedScramble) {
      ref.read(timerProvider(_size).notifier).newScramble();
    }
  }

  void _selectSize(int size) {
    setState(() => _size = size);
    Future.microtask(() {
      if (mounted) _ensureScramble();
    });
  }

  /// Gives the judge-style "8 seconds" and "12 seconds" inspection calls
  /// as a gentle tick and a firmer double tap.
  void _inspectionCue() {
    final state = ref.read(timerProvider(_size));
    final inspecting =
        state.phase == TimerPhase.inspecting ||
        (state.phase == TimerPhase.holding && state.holdFromInspection);
    if (!inspecting) {
      _calls = 0;
      return;
    }
    final level = inspectionWarningLevel(_now() - state.inspectionStartedAt);
    if (level <= _calls) return;
    _calls = level;
    final feedback = ref.read(feedbackProvider);
    if (level == 1) {
      feedback.step();
    } else {
      feedback.wrong();
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  void _syncTicker(TimerPhase phase) {
    final animate = phase != TimerPhase.idle;
    if (animate && !_ticker.isActive) {
      _ticker.start();
    } else if (!animate && _ticker.isActive) {
      _ticker.stop();
    }
  }

  void _press() {
    final notifier = ref.read(timerProvider(_size).notifier);
    final before = ref.read(timerProvider(_size)).phase;
    notifier.press(_now());
    if (before == TimerPhase.running) {
      // Stopping the clock: a firm tick (a new PB chimes once recorded).
      final feedback = ref.read(feedbackProvider);
      if (ref.read(timerProvider(_size)).newBest) {
        feedback.success();
        showCelebration(
          context,
          message: AppLocalizations.of(context).timerNewPb,
          glyph: Glyph.trophy,
          accent: AppColors.gold,
        );
      } else {
        feedback.step();
      }
    }
  }

  void _release() {
    final notifier = ref.read(timerProvider(_size).notifier);
    final before = ref.read(timerProvider(_size)).phase;
    notifier.release(_now());
    if (before == TimerPhase.holding &&
        ref.read(timerProvider(_size)).phase == TimerPhase.running) {
      ref.read(feedbackProvider).turn();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final state = ref.watch(timerProvider(_size));
    final notifier = ref.read(timerProvider(_size).notifier);
    // Focus mode: only the pad while inspecting and while timing.
    final busy =
        state.phase == TimerPhase.running ||
        state.phase == TimerPhase.inspecting ||
        (state.phase == TimerPhase.holding && state.holdFromInspection);
    _syncTicker(state.phase);

    ref.listen(timerProvider(_size).select((s) => s.history.length), (
      previous,
      next,
    ) {
      final last = ref.read(timerProvider(_size)).last;
      if (previous != null && next == previous + 1 && last != null) {
        widget.onSolved?.call(last);
      }
    });

    return GlassBackground(
      child: Scaffold(
        appBar: busy
            ? null
            : AppBar(
                toolbarHeight: ScreenRoom.of(context).toolbar,
                title: Text(
                  widget.switcher == null ? l10n.timerTitle : l10n.homePractice,
                ),
                bottom: widget.switcher,
                actions: [
                  IconButton(
                    key: const ValueKey('timer-inspection'),
                    tooltip: l10n.timerInspectionToggle,
                    isSelected: state.inspection,
                    icon: const InspectionBadge(active: false),
                    selectedIcon: const InspectionBadge(active: true),
                    onPressed: notifier.toggleInspection,
                  ),
                  IconButton(
                    key: const ValueKey('timer-history'),
                    tooltip: l10n.timerHistory,
                    icon: const Icon(Icons.history_rounded),
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      backgroundColor: Colors.transparent,
                      isScrollControlled: true,
                      builder: (_) => _HistorySheet(size: _size),
                    ),
                  ),
                  const SizedBox(width: 4),
                ],
              ),
        // Always there, also while timing: it never appears or moves under
        // a finger, and a strip that takes no touches keeps it off the pad.
        bottomNavigationBar: const DockedBanner(),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpace.gutter,
                  AppSpace.xxs,
                  AppSpace.gutter,
                  AppSpace.md,
                ),
                child: Column(
                  children: [
                    if (!busy && widget.scramble == null)
                      _SizePicker(selected: _size, onSelect: _selectSize),
                    // The scramble to solve: a fresh one in free play (with
                    // a refresh icon), the fixed one in the daily challenge.
                    if (!busy) ...[
                      const SizedBox(height: AppSpace.sm),
                      _ScrambleCard(
                        state: state,
                        onRefresh: widget.scramble == null
                            ? () {
                                ref.read(feedbackProvider).tap();
                                notifier.newScramble();
                              }
                            : null,
                      ),
                    ],
                    Expanded(
                      child: Listener(
                        key: const ValueKey('timer-pad'),
                        behavior: HitTestBehavior.opaque,
                        onPointerDown: (_) => _press(),
                        onPointerUp: (_) => _release(),
                        child: _TimeDisplay(
                          state: state,
                          now: _now(),
                          ready: notifier.isReady(_now()),
                        ),
                      ),
                    ),
                    if (!busy) ...[
                      // Cubing jargon (ao5, PB, +2, DNF) waits until the
                      // first timed solve is done.
                      if (state.history.isNotEmpty) ...[
                        _StatsRow(history: state.history),
                        const SizedBox(height: AppSpace.sm),
                      ],
                      if (state.last != null)
                        _LastSolveActions(size: _size, state: state),
                    ],
                    if (state.phase == TimerPhase.running)
                      Text(
                        l10n.timerTapToStop,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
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

class _SizePicker extends StatelessWidget {
  const _SizePicker({required this.selected, required this.onSelect});

  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Always one line, so the time below keeps its room.
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: Row(
        children: [
          for (final size in kCubeSizes) ...[
            if (size != kCubeSizes.first) const SizedBox(width: 6),
            Expanded(
              child: ChoiceChip(
                key: ValueKey('timer-size-$size'),
                label: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(l10n.cubeSizeLabel(size)),
                  ),
                ),
                padding: const EdgeInsets.symmetric(vertical: 8),
                labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                selected: size == selected,
                onSelected: (_) => onSelect(size),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ScrambleCard extends StatelessWidget {
  const _ScrambleCard({required this.state, this.onRefresh});

  final TimerState state;

  /// Free play: draws another scramble.
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scramble = state.scramble;
    final gap = ScreenRoom.of(context).isSnug ? AppSpace.sm : AppSpace.md;
    return GlassCard(
      padding: EdgeInsetsDirectional.fromSTEB(
        AppSpace.md + 2,
        gap,
        AppSpace.xs,
        gap,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.timerScrambleHint, style: textTheme.bodySmall),
                const SizedBox(height: AppSpace.xs),
                Text(
                  scramble ?? l10n.timerLoadingScramble,
                  key: const ValueKey('timer-scramble'),
                  // Notation always reads left to right.
                  textDirection: TextDirection.ltr,
                  // Big-cube scrambles are long: a smaller font keeps the
                  // pad roomy.
                  style:
                      (state.size >= 4
                              ? textTheme.bodyMedium
                              : textTheme.titleMedium)
                          ?.copyWith(
                            fontFeatures: const [FontFeature.tabularFigures()],
                            letterSpacing: 0.5,
                            height: 1.5,
                          ),
                ),
              ],
            ),
          ),
          if (onRefresh case final refresh?)
            IconButton(
              key: const ValueKey('timer-new-scramble'),
              tooltip: l10n.timerNewScramble,
              onPressed: scramble == null ? null : refresh,
              icon: const Icon(Icons.refresh_rounded),
            ),
        ],
      ),
    );
  }
}

class _TimeDisplay extends StatelessWidget {
  const _TimeDisplay({
    required this.state,
    required this.now,
    required this.ready,
  });

  final TimerState state;
  final int now;
  final bool ready;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    String time;
    String hint;
    String? note;
    var color = AppColors.textPrimary;
    const seconds = kInspectionMillis ~/ 1000;
    final secondsLeft =
        ((kInspectionMillis - (now - state.inspectionStartedAt)) / 1000)
            .ceil()
            .clamp(0, seconds);
    final plus2 =
        state.phase == TimerPhase.running &&
        state.inspectionPenalty(state.startedAt) == Penalty.plus2;
    switch (state.phase) {
      case TimerPhase.running:
        time = formatTime(now - state.startedAt);
        hint = '';
        if (plus2) note = l10n.timerInspectPlus2(seconds);
      case TimerPhase.inspecting:
        time = '$secondsLeft';
        // WCA calls: calm, amber from 8 seconds, red from 12 seconds.
        color = switch (inspectionWarningLevel(
          now - state.inspectionStartedAt,
        )) {
          0 => AppColors.textPrimary,
          1 => AppColors.gold,
          _ => AppColors.danger,
        };
        hint = l10n.timerInspectTapReady;
      case TimerPhase.holding when state.holdFromInspection:
        time = _countdown(now - state.inspectionStartedAt);
        color = AppColors.accentSecondary;
        hint = l10n.timerReleaseToStart;
      case TimerPhase.holding when state.inspection:
        // Lifting the finger starts the countdown.
        time = '$seconds';
        color = AppColors.accentWarm;
        hint = l10n.timerInspectIntro(seconds);
      case TimerPhase.holding:
        time = formatTime(0);
        color = ready ? AppColors.accentSecondary : AppColors.danger;
        hint = ready ? l10n.timerReleaseToStart : l10n.timerHoldToStart;
      case TimerPhase.idle:
        final last = state.last;
        time = last == null ? formatTime(0) : formatSolve(last);
        hint = state.inspection
            ? l10n.timerInspectIntro(seconds)
            : l10n.timerHoldToStart;
    }
    final column = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (state.phase == TimerPhase.idle && state.newBest)
          AppPill(
            key: const ValueKey('timer-new-pb'),
            label: l10n.timerNewPb,
            color: AppColors.gold,
            glyph: Glyph.trophy,
          ),
        // The inspection ran out: the clock started on its own with +2.
        if (plus2)
          AppPill(
            key: const ValueKey('timer-inspection-plus2'),
            label: l10n.timerPlus2,
            color: AppColors.accentWarm,
            icon: Icons.timer_outlined,
          ),
        const SizedBox(height: AppSpace.xs),
        FittedBox(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 160),
            style: textTheme.displayLarge!.copyWith(
              fontSize: 96,
              color: color,
              fontFeatures: const [FontFeature.tabularFigures()],
              shadows: [
                Shadow(
                  color:
                      (color == AppColors.textPrimary
                              ? AppColors.accent
                              : color)
                          .withValues(alpha: 0.45),
                  blurRadius: 32,
                ),
              ],
            ),
            child: Text(
              time,
              key: const ValueKey('timer-display'),
              textDirection: TextDirection.ltr,
            ),
          ),
        ),
        const SizedBox(height: AppSpace.sm),
        if (hint.isNotEmpty)
          Text(
            hint,
            key: const ValueKey('timer-hint'),
            textAlign: TextAlign.center,
            style: textTheme.bodyLarge?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        if (note != null)
          Text(
            note,
            key: const ValueKey('timer-plus2-note'),
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.accentWarm),
          ),
      ],
    );
    // On short screens (long hints, small phones) the whole block shrinks
    // to fit the pad instead of overflowing.
    return LayoutBuilder(
      builder: (context, constraints) => Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(width: constraints.maxWidth, child: column),
        ),
      ),
    );
  }

  static String _countdown(int used) {
    if (used > kInspectionDnfMillis) return 'DNF';
    if (used > kInspectionMillis) return '+2';
    return '${((kInspectionMillis - used) / 1000).ceil()}';
  }
}

/// The stats in one clean row (Best, ao5, ao12, ao100, Solves). What the
/// cubing words mean (single, averages, +2, DNF) waits behind the "?".
class _StatsRow extends StatefulWidget {
  const _StatsRow({required this.history});

  final List<SolveRecord> history;

  @override
  State<_StatsRow> createState() => _StatsRowState();
}

class _StatsRowState extends State<_StatsRow> {
  bool _info = false;

  /// What the cubing words mean, in a bottom sheet over the timer.
  Future<void> _showLegend(BuildContext context) async {
    setState(() => _info = true);
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        final textTheme = Theme.of(context).textTheme;
        // One "term: meaning" line of the legend; terms read left to right.
        Widget term(String word, String meaning) => Padding(
          padding: const EdgeInsetsDirectional.only(top: AppSpace.xxs),
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '\u2066$word\u2069  ',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                TextSpan(text: meaning),
              ],
            ),
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        );
        return SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              key: const ValueKey('timer-stats-legend'),
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpace.lg,
                0,
                AppSpace.lg,
                AppSpace.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  term(l10n.timerPb, l10n.timerPbSub),
                  term('ao5', l10n.timerAvgOf(5)),
                  term('ao12', l10n.timerAvgOf(12)),
                  term('ao100', l10n.timerAvgOf(100)),
                  term(l10n.timerPlus2, l10n.timerPlus2Caption),
                  term(l10n.timerDnf, l10n.timerDnfCaption),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: AppSpace.sm),
                    child: Text(
                      l10n.timerAvgNote,
                      key: const ValueKey('timer-avg-note'),
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    if (mounted) setState(() => _info = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final history = widget.history;
    final best = bestSingle(history);
    final textTheme = Theme.of(context).textTheme;
    Widget stat(String key, String label, String value) => Expanded(
      child: Column(
        children: [
          FittedBox(
            child: Text(
              label,
              maxLines: 1,
              style: textTheme.labelSmall?.copyWith(
                color: key == 'pb' ? AppColors.gold : AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: AppSpace.xxs),
          FittedBox(
            child: Text(
              value,
              key: ValueKey('timer-stat-$key'),
              textDirection: TextDirection.ltr,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
    return GlassCard(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.xs,
        AppSpace.xs,
        0,
        AppSpace.xs,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              stat('pb', l10n.timerPb, best == null ? '–' : formatTime(best)),
              stat('ao5', 'ao5', formatAverage(averageOf(history, 5))),
              stat('ao12', 'ao12', formatAverage(averageOf(history, 12))),
              stat('ao100', 'ao100', formatAverage(averageOf(history, 100))),
              stat('count', l10n.timerSolves, '${history.length}'),
              InfoToggleButton(
                key: const ValueKey('timer-stats-info'),
                open: _info,
                color: AppColors.gold,
                onTap: () => _showLegend(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LastSolveActions extends ConsumerWidget {
  const _LastSolveActions({required this.size, required this.state});

  final int size;
  final TimerState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(timerProvider(size).notifier);
    final index = state.history.length - 1;
    final penalty = state.history[index].penalty;
    Penalty toggle(Penalty p) => penalty == p ? Penalty.none : p;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: AppSpace.xs,
      runSpacing: AppSpace.xs,
      children: [
        FilterChip(
          key: const ValueKey('timer-plus2'),
          label: Text(l10n.timerPlus2),
          tooltip: l10n.timerPlus2Caption,
          selected: penalty == Penalty.plus2,
          onSelected: (_) => notifier.setPenalty(index, toggle(Penalty.plus2)),
        ),
        FilterChip(
          key: const ValueKey('timer-dnf'),
          label: Text(l10n.timerDnf),
          tooltip: l10n.timerDnfCaption,
          selected: penalty == Penalty.dnf,
          onSelected: (_) => notifier.setPenalty(index, toggle(Penalty.dnf)),
        ),
        ActionChip(
          key: const ValueKey('timer-delete'),
          avatar: const Icon(Icons.delete_outline_rounded, size: 18),
          label: Text(l10n.timerDelete),
          tooltip: l10n.timerDeleteCaption,
          onPressed: () => notifier.delete(index),
        ),
      ],
    );
  }
}

/// The inspection toggle: a stopwatch with "15" (seconds), lit when on.
class InspectionBadge extends StatelessWidget {
  const InspectionBadge({super.key, required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.accentSecondary : AppColors.textSecondary;
    return Container(
      key: ValueKey(active ? 'inspection-badge-on' : 'inspection-badge-off'),
      padding: const EdgeInsetsDirectional.fromSTEB(4, 2, 6, 2),
      decoration: BoxDecoration(
        color: active ? color.withValues(alpha: 0.18) : null,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: color.withValues(alpha: 0.8), width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        textDirection: TextDirection.ltr,
        children: [
          Icon(Icons.timer_outlined, size: 16, color: color),
          const SizedBox(width: 2),
          Text(
            '${kInspectionMillis ~/ 1000}',
            textDirection: TextDirection.ltr,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: color,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _HistorySheet extends ConsumerWidget {
  const _HistorySheet({required this.size});

  final int size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final state = ref.watch(timerProvider(size));
    final notifier = ref.read(timerProvider(size).notifier);
    final history = state.history;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 12),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.7,
          ),
          child: GlassCard(
            blur: 28,
            borderRadius: AppRadius.lg,
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpace.gutter,
              AppSpace.gutter,
              AppSpace.xs,
              AppSpace.sm,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${l10n.timerHistory} · ${l10n.cubeSizeLabel(size)}',
                        style: textTheme.titleLarge,
                      ),
                    ),
                    if (history.isNotEmpty)
                      TextButton(
                        key: const ValueKey('timer-clear'),
                        onPressed: notifier.clearHistory,
                        child: Text(l10n.timerClearHistory),
                      ),
                  ],
                ),
                if (history.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(l10n.timerNoSolves),
                  )
                else
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: history.length,
                      itemBuilder: (context, i) {
                        final index = history.length - 1 - i;
                        final solve = history[index];
                        final date = MaterialLocalizations.of(context)
                            .formatShortDate(solve.at);
                        return ListTile(
                          dense: true,
                          leading: Text('${index + 1}.'),
                          title: Text(
                            formatSolve(solve),
                            textDirection: TextDirection.ltr,
                            textAlign: TextAlign.start,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: solve.scramble.isEmpty
                              ? null
                              : Text(
                                  solve.scramble,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textDirection: TextDirection.ltr,
                                ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(date, style: textTheme.bodySmall),
                              IconButton(
                                tooltip: l10n.timerDelete,
                                icon: const Icon(Icons.close_rounded, size: 18),
                                onPressed: () => notifier.delete(index),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
