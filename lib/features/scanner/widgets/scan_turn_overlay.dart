import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_state.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../model/scan_session.dart';
import '../model/scan_turns.dart';
import 'mini_cube.dart';

/// What one turn prompt says: the arrow and two words ("Turn left"). A null
/// [turn] is the 180° flip from top to bottom.
(IconData, String) turnPromptOf(AppLocalizations l10n, ScanTurn? turn) =>
    switch (turn) {
      ScanTurn.left => (Icons.arrow_back_rounded, l10n.scanTurnLeftShort),
      ScanTurn.right => (Icons.arrow_forward_rounded, l10n.scanTurnRightShort),
      ScanTurn.tipTop => (Icons.arrow_downward_rounded, l10n.scanTurnDownShort),
      ScanTurn.tipBottom => (Icons.arrow_upward_rounded, l10n.scanTurnUpShort),
      null => (Icons.swap_vert_rounded, l10n.scanFlipCube),
    };

/// The prompts that lead from [from] to [to], in order. Top to bottom is two
/// tips the same way: one "flip" prompt (null).
List<ScanTurn?> scanTurnPrompts(int? from, int to) {
  if (from == null) return const [];
  final turns = [for (final step in scanTurns(from, to)) step.turn];
  final flip =
      turns.length == 2 &&
      turns[0] == turns[1] &&
      (turns[0] == ScanTurn.tipTop || turns[0] == ScanTurn.tipBottom);
  return flip ? const [null] : turns;
}

/// Right after a face was captured: "Captured!", then how to turn the cube
/// to the next face, as large as the screen allows. A cube that makes the
/// turn over and over, a big moving arrow and two words, nothing to read.
class ScanTurnOverlay extends StatefulWidget {
  const ScanTurnOverlay({
    super.key,
    required this.session,
    required this.stickers,
  });

  final ScanSession session;

  /// Facelet-order colors scanned so far (null = not scanned).
  final List<StickerColor?> stickers;

  @override
  State<ScanTurnOverlay> createState() => _ScanTurnOverlayState();
}

class _ScanTurnOverlayState extends State<ScanTurnOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _nudge = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  Timer? _replay;
  int _round = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _nudge
        ..stop()
        ..value = 0;
    } else if (!_nudge.isAnimating) {
      _nudge.repeat(reverse: true);
    }
  }

  @override
  void initState() {
    super.initState();
    final session = widget.session;
    final from = session.turnFrom;
    final turns = from == null ? 0 : scanTurns(from, session.face).length;
    // The cube shows the turn again until the user makes it.
    _replay = Timer.periodic(
      MiniCube.holdBeforeTurn +
          MiniCube.quarterTurn * turns +
          const Duration(milliseconds: 900),
      (_) => setState(() => _round++),
    );
  }

  @override
  void dispose() {
    _replay?.cancel();
    _nudge.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final session = widget.session;
    final prompts = scanTurnPrompts(session.turnFrom, session.face);
    final words = [for (final turn in prompts) turnPromptOf(l10n, turn).$2];
    return Semantics(
      liveRegion: true,
      container: true,
      label: '${l10n.scanCaptured} ${words.join(', ')}',
      child: ExcludeSemantics(
        child: ColoredBox(
          color: AppColors.backgroundBottom,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        size: 32,
                        color: AppColors.accentSecondary,
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          l10n.scanCaptured,
                          key: const ValueKey('scan-captured'),
                          style: textTheme.headlineSmall?.copyWith(
                            color: AppColors.accentSecondary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (final face in kScanOrder)
                        Container(
                          width: 26,
                          height: 7,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: session.samples.containsKey(face)
                                ? AppColors.accentSecondary
                                : Colors.white24,
                          ),
                        ),
                    ],
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Center(
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: MiniCube(
                            key: ValueKey('scan-turn-cube-$_round'),
                            size: session.size,
                            face: session.face,
                            turnFrom: session.turnFrom,
                            stickers: widget.stickers,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Both steps of a two-step turn start at the same edge.
                  IntrinsicWidth(
                    child: Column(
                      children: [
                        for (var i = 0; i < prompts.length; i++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _BigTurn(
                              key: ValueKey('scan-big-turn-$i'),
                              turn: prompts[i],
                              number: prompts.length > 1 ? i + 1 : null,
                              nudge: _nudge,
                            ),
                          ),
                      ],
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

/// One big gold arrow that keeps moving the way the cube has to turn, with
/// its two words.
class _BigTurn extends StatelessWidget {
  const _BigTurn({
    super.key,
    required this.turn,
    required this.nudge,
    this.number,
  });

  final ScanTurn? turn;

  /// Position in a two-step turn; the arrows get smaller to fit both.
  final int? number;
  final Animation<double> nudge;

  @override
  Widget build(BuildContext context) {
    final (icon, text) = turnPromptOf(AppLocalizations.of(context), turn);
    final side = number == null ? 96.0 : 68.0;
    // Physical directions: never mirrored in RTL.
    final way = switch (turn) {
      ScanTurn.left => const Offset(-1, 0),
      ScanTurn.right => const Offset(1, 0),
      ScanTurn.tipTop => const Offset(0, 1),
      ScanTurn.tipBottom => const Offset(0, -1),
      null => const Offset(0, 1),
    };
    final style = Theme.of(context).textTheme.headlineMedium?.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w900,
      fontSize: number == null ? 34 : 27,
    );
    return Row(
      children: [
        if (number != null) ...[
          Text('$number', style: style?.copyWith(color: AppColors.gold)),
          const SizedBox(width: 12),
        ],
        Container(
          width: side,
          height: side,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(side * 0.26),
          ),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: AnimatedBuilder(
              animation: nudge,
              builder: (_, child) => Transform.translate(
                offset:
                    way *
                    (Curves.easeInOut.transform(nudge.value) - 0.5) *
                    (side * 0.16),
                child: child,
              ),
              child: Icon(icon, size: side * 0.8, color: AppColors.onAccent),
            ),
          ),
        ),
        const SizedBox(width: 18),
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 240),
              child: Text(text, style: style),
            ),
          ),
        ),
      ],
    );
  }
}
