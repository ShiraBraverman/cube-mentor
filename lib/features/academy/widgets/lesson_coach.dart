import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_move.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/move_words.dart';
import '../../../core/theme/app_colors.dart';
import '../../solver_3d/widgets/move_instruction.dart';
import '../model/move_chunks.dart';

/// Where a sub-step of an explanation stands.
enum CoachItemState { done, current, upcoming }

/// One line of the explanation checklist: why a group of moves is played,
/// and whether it is done (green check), playing now or still to come.
@immutable
class CoachItem {
  const CoachItem(this.text, this.state);

  final String text;
  final CoachItemState state;

  @override
  bool operator ==(Object other) =>
      other is CoachItem && other.text == text && other.state == state;

  @override
  int get hashCode => Object.hash(text, state);
}

/// The plain direction word of [move] ("Up", "Left"), empty for a turn
/// without one (whole-cube turns, some slices).
String moveWord(AppLocalizations l10n, CubeMove move, int size) =>
    switch (moveInstruction(l10n, move, size).arrow) {
      MoveArrow.up => l10n.dirUp,
      MoveArrow.down => l10n.dirDown,
      MoveArrow.left => l10n.dirLeft,
      MoveArrow.right => l10n.dirRight,
      _ => '',
    };

/// The arrow between two steps of a sequence in reading order: `→` left
/// to right, `←` in right-to-left languages.
String sequenceArrow(BuildContext context) =>
    Directionality.of(context) == TextDirection.rtl ? '←' : '→';

/// The beats of [moves] (see [rhythmBeats]): the index where each starts.
List<int> moveBeats(List<CubeMove> moves) =>
    rhythmBeats([for (final move in moves) move.notation]);

/// The cue word of one move in a chant: its direction ("Up", "Left"),
/// "Clockwise" / "Counter-clockwise" for face-on turns, the notation for
/// moves without a direction word, and the double-turn mark on half turns
/// ("Up ×2").
String moveCue(AppLocalizations l10n, CubeMove move, int size) {
  final instruction = moveInstruction(l10n, move, size);
  final word = switch (moveWord(l10n, move, size)) {
    '' => switch (instruction.arrow) {
      MoveArrow.clockwise => l10n.dirClockwise,
      MoveArrow.counterClockwise => l10n.dirCounter,
      _ => move.notation,
    },
    final word => word,
  };
  final wholeCube = move.fromLayer == 0 && move.toLayer == size - 1;
  return instruction.half && !wholeCube ? '$word $kDoubleTurnMark' : word;
}

/// The moves of an algorithm as a rhythmic chant: plain words joined by
/// reading-order arrows inside a beat, beats joined by a dot ("Up → Left →
/// Down → Right · Up → Left ×2 → Down"); see [moveCue].
String sequenceWords(
  BuildContext context,
  AppLocalizations l10n,
  List<CubeMove> moves,
  int size,
) {
  final arrow = sequenceArrow(context);
  final beats = moveBeats(moves).toSet();
  final out = StringBuffer();
  for (final (i, move) in moves.indexed) {
    if (i > 0) out.write(beats.contains(i) ? '  ·  ' : ' $arrow ');
    out.write(moveCue(l10n, move, size));
  }
  return out.toString();
}

/// An algorithm as a rhythmic chant that wraps line by line: each beat
/// ([moveBeats]) a run of cues joined by reading-order arrows, each cue a
/// direction arrow and word ("Up", "Left ×2") over its notation, beats
/// apart with a dot. Lines break between beats where they can, so each
/// line reads as one breath of the chant.
class RhythmFlow extends StatelessWidget {
  const RhythmFlow({
    super.key,
    required this.moves,
    required this.size,
    this.accent = AppColors.accentSecondary,
    this.alignment = WrapAlignment.start,
  });

  final List<CubeMove> moves;
  final int size;
  final Color accent;

  /// How each line sits in the width (start, or centered).
  final WrapAlignment alignment;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final starts = moveBeats(moves);
    final beats = [
      for (final (b, start) in starts.indexed)
        moves.sublist(
          start,
          b + 1 < starts.length ? starts[b + 1] : moves.length,
        ),
    ];
    Widget arrow() => Icon(
      // Reading order: the arrow points to the next move.
      rtl ? Icons.west_rounded : Icons.east_rounded,
      size: 12,
      color: accent.withValues(alpha: 0.8),
    );
    final dot = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Container(
        width: 5,
        height: 5,
        decoration: BoxDecoration(shape: BoxShape.circle, color: accent),
      ),
    );
    return Semantics(
      label: sequenceWords(context, l10n, moves, size),
      excludeSemantics: true,
      child: Wrap(
        key: const ValueKey('rhythm-flow'),
        alignment: alignment,
        spacing: 2,
        runSpacing: 6,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final (b, beat) in beats.indexed)
            Wrap(
              alignment: alignment,
              spacing: 3,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                // Each arrow travels with the cue it leads to, so a line
                // never ends on an arrow.
                for (final (k, move) in beat.indexed)
                  k == 0
                      ? _cue(l10n, textTheme, move)
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            arrow(),
                            const SizedBox(width: 3),
                            _cue(l10n, textTheme, move),
                          ],
                        ),
                if (b < beats.length - 1) dot,
              ],
            ),
        ],
      ),
    );
  }

  Widget _cue(AppLocalizations l10n, TextTheme textTheme, CubeMove move) {
    final instruction = moveInstruction(l10n, move, size);
    final wholeCube = move.fromLayer == 0 && move.toLayer == size - 1;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 120),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: accent.withValues(alpha: 0.1),
          border: Border.all(color: accent.withValues(alpha: 0.3)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // A physical direction: the glyph never mirrors in RTL.
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Icon(
                      wholeCube
                          ? Icons.threesixty_rounded
                          : MoveArrowBadge.iconOf(instruction.arrow),
                      size: 13,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 2),
                  Text(
                    moveCue(l10n, move, size),
                    maxLines: 1,
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              move.notation,
              maxLines: 1,
              textDirection: TextDirection.ltr,
              style: textTheme.labelSmall?.copyWith(
                color: AppColors.textTertiary,
                fontSize: 10,
                height: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The moves of an algorithm as boxes joined by arrows in reading order:
/// each box an arrow and a plain word ("Up", "Left") over the notation
/// letter. Done moves are dimmed, the one on screen is lit in green. Long
/// algorithms show a window that follows the current move.
class RhythmChips extends StatelessWidget {
  const RhythmChips({
    super.key,
    required this.moves,
    required this.active,
    required this.size,
    this.accent = AppColors.accentSecondary,
  });

  final List<CubeMove> moves;

  /// Index of the move on screen; [moves.length] once all are played.
  final int active;
  final int size;
  final Color accent;

  static const double _chipWidth = 50;
  static const double _arrowWidth = 14;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final beats = moveBeats(moves).toSet();
    return LayoutBuilder(
      builder: (context, constraints) {
        final fits =
            ((constraints.maxWidth + _arrowWidth) / (_chipWidth + _arrowWidth))
                .floor()
                .clamp(1, 99);
        var first = 0;
        if (moves.length > fits) {
          first = (active - 1).clamp(0, moves.length - fits);
        }
        final shown = moves.skip(first).take(fits).toList();
        return Row(
          key: const ValueKey('lesson-rhythm'),
          children: [
            for (final (k, move) in shown.indexed) ...[
              if (k > 0)
                SizedBox(
                  width: _arrowWidth,
                  child: beats.contains(first + k)
                      // A new beat of the chant: a dot instead of an arrow.
                      ? Center(
                          key: const ValueKey('lesson-rhythm-beat'),
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: first + k <= active
                                  ? accent
                                  : AppColors.textTertiary,
                            ),
                          ),
                        )
                      : Icon(
                          // Reading order: the arrow points to the next move.
                          rtl ? Icons.west_rounded : Icons.east_rounded,
                          key: const ValueKey('lesson-rhythm-arrow'),
                          size: 13,
                          color: first + k <= active
                              ? accent
                              : AppColors.textTertiary,
                        ),
                ),
              _chip(l10n, textTheme, move, first + k),
            ],
          ],
        );
      },
    );
  }

  Widget _chip(
    AppLocalizations l10n,
    TextTheme textTheme,
    CubeMove move,
    int index,
  ) {
    final instruction = moveInstruction(l10n, move, size);
    final lit = index == active;
    final done = index < active;
    final ink = lit
        ? AppColors.onAccent
        : (done ? AppColors.textTertiary : AppColors.textPrimary);
    final word = moveWord(l10n, move, size);
    final wholeCube = move.fromLayer == 0 && move.toLayer == size - 1;
    return AnimatedContainer(
      key: lit ? const ValueKey('lesson-rhythm-active') : null,
      duration: const Duration(milliseconds: 160),
      width: _chipWidth,
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: lit ? accent : accent.withValues(alpha: done ? 0.05 : 0.12),
        border: Border.all(
          color: accent.withValues(alpha: lit ? 1 : (done ? 0.15 : 0.35)),
          width: lit ? 2 : 1,
        ),
        boxShadow: lit
            ? [BoxShadow(color: accent.withValues(alpha: 0.45), blurRadius: 10)]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 16,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // A physical direction: the glyph never mirrors in RTL.
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Icon(
                      wholeCube
                          ? Icons.threesixty_rounded
                          : MoveArrowBadge.iconOf(instruction.arrow),
                      size: 14,
                      color: ink,
                    ),
                  ),
                  if (word.isNotEmpty && !wholeCube) ...[
                    const SizedBox(width: 2),
                    Text(
                      instruction.half ? '$word $kDoubleTurnMark' : word,
                      maxLines: 1,
                      style: textTheme.labelSmall?.copyWith(
                        color: ink,
                        fontWeight: FontWeight.w800,
                        height: 1,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          SizedBox(
            height: 13,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                move.notation,
                maxLines: 1,
                textDirection: TextDirection.ltr,
                style: textTheme.labelSmall?.copyWith(
                  color: ink.withValues(alpha: lit ? 0.9 : 0.7),
                  fontSize: 10,
                  height: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The green explanation box under the move boxes: why the moves on screen
/// are played and which piece they bring home. Several sub-steps are a
/// checklist, one bulleted line each, with a green check once done; a
/// single one is one plain sentence.
///
/// The text is large and never shrinks: the box scrolls instead. The
/// learner can scroll it freely, and whenever the current sub-step changes
/// it smoothly scrolls that line into view.
class CoachChecklist extends StatefulWidget {
  const CoachChecklist({
    super.key,
    required this.items,
    this.leading,
    this.dense = false,
  });

  final List<CoachItem> items;

  /// Replaces the checklist (e.g. a hint while a half turn is made by hand).
  final Widget? leading;

  /// Slightly smaller text (big cubes, the solver dock).
  final bool dense;

  /// How long the box takes to bring the current line into view.
  static const Duration scrollDuration = Duration(milliseconds: 320);

  @override
  State<CoachChecklist> createState() => _CoachChecklistState();
}

class _CoachChecklistState extends State<CoachChecklist> {
  static const Color _green = AppColors.accentSecondary;

  final ScrollController _scroll = ScrollController();
  final Map<int, GlobalKey> _lineKeys = {};

  /// The line last scrolled into view, and the list it belonged to.
  int _focused = -1;
  int _listHash = 0;

  int get _focus {
    final items = widget.items;
    final current = items.indexWhere((i) => i.state == CoachItemState.current);
    return current < 0 ? items.length - 1 : current;
  }

  /// The texts of the list (not their states): a new list starts on top.
  int get _hash => Object.hashAll(widget.items.map((i) => i.text));

  @override
  void initState() {
    super.initState();
    _listHash = _hash;
    _scheduleFocus(animate: false);
  }

  @override
  void didUpdateWidget(CoachChecklist old) {
    super.didUpdateWidget(old);
    final hash = _hash;
    if (hash != _listHash) {
      _listHash = hash;
      _focused = -1;
      // A new list starts on top (after this frame: never mid-build).
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scroll.hasClients) _scroll.jumpTo(0);
      });
    }
    _scheduleFocus(animate: true);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Brings the current line into view after this frame, smoothly unless
  /// the box just appeared.
  void _scheduleFocus({required bool animate}) {
    final focus = _focus;
    if (focus == _focused || widget.leading != null) return;
    _focused = focus;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final line = _lineKeys[focus]?.currentContext;
      if (line == null) return;
      // The line before stays peeking in above the current one.
      Scrollable.ensureVisible(
        line,
        alignment: focus == 0 ? 0 : 0.2,
        duration: animate ? CoachChecklist.scrollDuration : Duration.zero,
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final base = widget.dense ? textTheme.bodyMedium : textTheme.bodyLarge;
    final style = base?.copyWith(
      color: AppColors.textPrimary,
      fontWeight: FontWeight.w600,
      fontSize: widget.dense ? 14.5 : 16.5,
      height: 1.3,
    );
    final items = widget.items;
    final Widget content;
    if (widget.leading case final leading?) {
      content = Align(
        alignment: AlignmentDirectional.centerStart,
        child: leading,
      );
    } else {
      final single = items.length == 1;
      // Its own scrolling stays inside: the app bar must not read it as
      // the page scrolling under it.
      content = NotificationListener<ScrollMetricsNotification>(
        onNotification: (_) => true,
        child: NotificationListener<ScrollNotification>(
          onNotification: (_) => true,
          child: Scrollbar(
            controller: _scroll,
            thumbVisibility: !single,
            child: SingleChildScrollView(
              key: const ValueKey('coach-scroll'),
              controller: _scroll,
              padding: const EdgeInsetsDirectional.only(end: 6),
              child: single
                  ? Text(
                      items.single.text,
                      key: const ValueKey('lesson-caption'),
                      style: style,
                    )
                  : Column(
                      key: const ValueKey('coach-checklist'),
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final (i, item) in items.indexed)
                          KeyedSubtree(
                            key: _lineKeys.putIfAbsent(i, GlobalKey.new),
                            child: _line(item, style),
                          ),
                      ],
                    ),
            ),
          ),
        ),
      );
    }
    return Container(
      key: const ValueKey('lesson-cue'),
      width: double.infinity,
      padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 4, 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        color: _green.withValues(alpha: 0.12),
        border: BorderDirectional(start: BorderSide(color: _green, width: 3)),
      ),
      child: content,
    );
  }

  Widget _line(CoachItem item, TextStyle? style) {
    final (icon, color) = switch (item.state) {
      CoachItemState.done => (Icons.check_circle_rounded, _green),
      CoachItemState.current => (Icons.play_circle_fill_rounded, _green),
      CoachItemState.upcoming => (
        Icons.radio_button_unchecked_rounded,
        AppColors.textTertiary,
      ),
    };
    final key = switch (item.state) {
      CoachItemState.done => const ValueKey('coach-item-done'),
      CoachItemState.current => const ValueKey('coach-item-current'),
      CoachItemState.upcoming => const ValueKey('coach-item-upcoming'),
    };
    final current = item.state == CoachItemState.current;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(vertical: 1.5),
      padding: const EdgeInsetsDirectional.fromSTEB(4, 3, 4, 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: current ? _green.withValues(alpha: 0.14) : Colors.transparent,
      ),
      child: Row(
        key: key,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 2),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              item.text,
              style: style?.copyWith(
                color: current
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                fontWeight: current ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
