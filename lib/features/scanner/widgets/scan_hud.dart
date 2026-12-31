import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_state.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/screen_room.dart';
import '../../../core/vision/color_science.dart';
import '../camera/camera_scan_view.dart' show previewColors;
import '../model/scan_session.dart';
import '../model/scan_turns.dart';
import 'mini_cube.dart';
import 'scan_layout.dart';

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

/// Facelet-order color guesses of the faces scanned so far for the guide
/// cube (null = not scanned yet), white balanced like the live dots. The
/// face being scanned shows [live] when given.
List<StickerColor?> scannedStickers(ScanSession session, {List<Rgb>? live}) {
  final balance =
      estimateWhiteBalance(session.samples.values.expand((s) => s)) ??
      kNeutralBalance;
  return [
    for (var face = 0; face < 6; face++)
      ...switch (face == session.face && live != null
          ? live
          : session.samples[face]) {
        final samples? => previewColors(samples, balance: balance),
        null => List<StickerColor?>.filled(session.perFace, null),
      },
  ];
}

/// Side of the guide cube, and so the height of the guide row: the same for
/// every turn, so the camera picture and the grid stay where they are.
const double kScanGuideSide = 88;

/// [kScanGuideSide], smaller on short phones for a full-size grid.
double scanGuideSide(BuildContext context) =>
    ScreenRoom.of(context) == ScreenRoom.tight ? 76 : kScanGuideSide;

/// Compact bar on top of the live camera picture, always there while
/// scanning. First row: back, how many faces are done ("2/6" and a check
/// mark for each; tapping one scans that face again) and the flashlight. Second row: a cube that fills in with
/// the scanned colors and makes the next turn over and over, beside an
/// arrow and two words. It never covers the middle of the picture.
class ScanHud extends StatelessWidget {
  const ScanHud({
    super.key,
    required this.session,
    required this.showBack,
    required this.torch,
    required this.onFaceTap,
    this.live,
    this.done = false,
  });

  final ScanSession session;
  final bool showBack;
  final Widget? torch;
  final ValueChanged<int> onFaceTap;

  /// Colors of the face in view while it is held still for its capture:
  /// painted live onto the guide cube, which then stops turning.
  final List<Rgb>? live;

  /// The last face was just captured; the colors open in a moment.
  final bool done;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final side = scanGuideSide(context);
    final prompts = done
        ? const <ScanTurn?>[]
        : scanTurnPrompts(session.turnFrom, session.face);
    final words = [for (final turn in prompts) turnPromptOf(l10n, turn).$2];
    return ScanOverlayBar(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 8, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 48,
              child: Row(
                children: [
                  if (showBack)
                    const BackButton(color: Colors.white)
                  else
                    const SizedBox(width: 12),
                  Expanded(
                    child: _Progress(
                      session: session,
                      done: done,
                      onFaceTap: onFaceTap,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Keeps its place while the camera starts.
                  torch ?? const SizedBox(width: 48),
                ],
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(width: 8),
                SizedBox.square(
                  dimension: side,
                  child: MiniCube(
                    key: const ValueKey('scan-minicube'),
                    size: session.size,
                    face: session.face,
                    turnFrom: done ? null : session.turnFrom,
                    loop: live == null && !done,
                    semanticLabel: l10n.scanGuideLabel,
                    stickers: scannedStickers(
                      session,
                      live: done ? null : live,
                    ),
                    onFaceTap: onFaceTap,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: prompts.isNotEmpty || done
                      ? SizedBox(
                          height: side,
                          // Read aloud after every capture.
                          child: Semantics(
                            liveRegion: true,
                            container: true,
                            label: '${l10n.scanCaptured} ${words.join(', ')}',
                            child: ExcludeSemantics(
                              child: done
                                  ? const _AllDone()
                                  : _TurnCue(
                                      prompts: prompts,
                                      seen: live != null,
                                    ),
                            ),
                          ),
                        )
                      : _HoldHint(session: session),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// "2/6" and one round badge per face in scan order: a check mark when it is
/// scanned, a ring for the one to scan now. The badges share the full width
/// and height of the row, so a scanned one is easy to tap for a rescan.
class _Progress extends StatelessWidget {
  const _Progress({
    required this.session,
    required this.done,
    required this.onFaceTap,
  });

  final ScanSession session;
  final bool done;
  final ValueChanged<int> onFaceTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Semantics(
          container: true,
          label: l10n.scanFaceProgress(session.captureStep, 6),
          excludeSemantics: true,
          child: Text(
            '${session.samples.length}/6',
            key: const ValueKey('scan-step'),
            textDirection: TextDirection.ltr,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        const SizedBox(width: 4),
        for (final face in kScanOrder) _badge(l10n, face),
      ],
    );
  }

  Widget _badge(AppLocalizations l10n, int face) {
    final scanned = session.samples.containsKey(face);
    final current = !done && face == session.face;
    final onTap = scanned && !current && !done ? () => onFaceTap(face) : null;
    return Expanded(
      child: Semantics(
        button: onTap != null,
        label: onTap == null
            ? null
            : '${l10n.scanRescanThisFace} · ${faceName(l10n, face)}',
        onTap: onTap,
        excludeSemantics: true,
        child: GestureDetector(
          key: ValueKey('scan-pill-$face'),
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Center(
            child: _Badge(
              key: ValueKey('scan-badge-$face'),
              scanned: scanned,
              current: current,
            ),
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({super.key, required this.scanned, required this.current});

  final bool scanned;
  final bool current;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 220),
    width: 22,
    height: 22,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: scanned
          ? AppColors.accentSecondary
          : Colors.black.withValues(alpha: 0.35),
      border: Border.all(
        color: current
            ? Colors.white
            : (scanned ? AppColors.accentSecondary : Colors.white38),
        width: current ? 2.5 : 1.5,
      ),
    ),
    child: AnimatedScale(
      scale: scanned ? 1 : 0,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutBack,
      child: scanned
          ? const Icon(Icons.check_rounded, size: 16, color: AppColors.onAccent)
          : null,
    ),
  );
}

/// How to turn the physical cube to the next face: one line per turn, each a
/// bold arrow and two words. Steps back once the next face is [seen].
class _TurnCue extends StatelessWidget {
  const _TurnCue({required this.prompts, required this.seen});

  final List<ScanTurn?> prompts;
  final bool seen;

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: seen ? 0.45 : 1,
    duration: const Duration(milliseconds: 180),
    child: Column(
      children: [
        for (var i = 0; i < prompts.length; i++)
          Expanded(
            child: _TurnPrompt(
              key: ValueKey(
                prompts[i] == null ? 'scan-turn-flip' : 'scan-turn-$i',
              ),
              turn: prompts[i],
              number: prompts.length > 1 ? i + 1 : null,
            ),
          ),
      ],
    ),
  );
}

class _TurnPrompt extends StatelessWidget {
  const _TurnPrompt({super.key, required this.turn, this.number});

  final ScanTurn? turn;

  /// Position in a two-step turn (1, 2), shown before the arrow.
  final int? number;

  @override
  Widget build(BuildContext context) {
    final (icon, text) = turnPromptOf(AppLocalizations.of(context), turn);
    final number = this.number;
    final side = number == null ? 48.0 : 34.0;
    final style = Theme.of(context).textTheme.titleLarge?.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w800,
      fontSize: number == null ? 22 : 20,
      shadows: const [Shadow(color: Colors.black, blurRadius: 4)],
    );
    return Row(
      children: [
        if (number != null) ...[
          Text(
            '$number',
            textScaler: TextScaler.noScaling,
            style: style?.copyWith(color: AppColors.gold),
          ),
          const SizedBox(width: 8),
        ],
        Container(
          width: side,
          height: side,
          decoration: BoxDecoration(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(side * 0.26),
          ),
          // Left and right are physical directions: never mirrored.
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Icon(icon, size: side * 0.76, color: AppColors.onAccent),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          // A single turn has room for two lines; two turns get one each.
          child: LayoutBuilder(
            builder: (context, constraints) => FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: number == null
                      ? constraints.maxWidth
                      : double.infinity,
                ),
                child: Text(text, style: style),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// All six faces are in.
class _AllDone extends StatelessWidget {
  const _AllDone();

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: AlignmentDirectional.centerStart,
    child: Text(
      AppLocalizations.of(context).scanCaptured,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        color: AppColors.accentSecondary,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

/// Nothing to turn. The first face: one bold line, what to do (any side will
/// do, the scan sorts out the order; screen readers get the longer how-to).
/// A rescan: which face to show. Tall scripts and long hints scroll inside
/// a capped height, so the grid keeps the middle of the screen.
class _HoldHint extends StatelessWidget {
  const _HoldHint({required this.session});

  final ScanSession session;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final first = session.samples.isEmpty;
    final height = MediaQuery.sizeOf(context).height;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: math.max(
          scanGuideSide(context),
          height * (height < 700 ? 0.13 : 0.2),
        ),
      ),
      child: SingleChildScrollView(
        key: const ValueKey('scan-guide-text'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              first ? l10n.scanAlignHint : faceName(l10n, session.face),
              key: const ValueKey('scan-main-hint'),
              semanticsLabel: first
                  ? '${l10n.scanAlignHint}. ${l10n.scanHintFront}'
                  : null,
              style: (first ? textTheme.titleMedium : textTheme.titleSmall)
                  ?.copyWith(color: Colors.white, fontWeight: FontWeight.w800),
            ),
            if (!first) ...[
              const SizedBox(height: 2),
              Text(
                // "Any face toward you" is for the first scan only.
                session.face == kFaceF
                    ? l10n.scanTapToRescan
                    : faceHint(l10n, session.face),
                key: const ValueKey('scan-face-hint'),
                style: textTheme.labelSmall?.copyWith(color: Colors.white70),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

String faceName(AppLocalizations l10n, int face) => switch (face) {
  kFaceU => l10n.faceUp,
  kFaceR => l10n.faceRight,
  kFaceF => l10n.faceFront,
  kFaceD => l10n.faceDown,
  kFaceL => l10n.faceLeft,
  _ => l10n.faceBack,
};

String faceHint(AppLocalizations l10n, int face) => switch (face) {
  kFaceU => l10n.scanHintUp,
  kFaceR => l10n.scanHintRight,
  kFaceF => l10n.scanHintFront,
  kFaceD => l10n.scanHintDown,
  kFaceL => l10n.scanHintLeft,
  _ => l10n.scanHintBack,
};
