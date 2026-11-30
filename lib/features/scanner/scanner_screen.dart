import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/reward_prompt.dart';
import '../../core/cube/cube_state.dart';
import '../../core/feedback/feedback_service.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/move_words.dart';
import '../../core/settings/app_settings.dart';
import '../../core/solver/cube_solver.dart';
import '../../core/solver/solve_step.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/sticker_palette.dart';
import '../../core/theme/ui_kit.dart';
import '../../core/vision/color_science.dart';
import '../../core/vision/scan_analyzer.dart';
import '../solver_3d/solver_3d_screen.dart';
import 'camera/camera_scan_view.dart';
import 'model/face_neighbors.dart';
import 'model/scan_report.dart';
import 'model/scan_session.dart';
import 'model/scan_turns.dart';
import 'widgets/cube_net.dart';
import 'widgets/mini_cube.dart';
import 'widgets/scan_layout.dart';

/// Scan & Solve: capture the six faces with the camera (or enter them by
/// hand), fix any flagged sticker on the net, then solve in the 3D viewport.
class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({
    super.key,
    required this.size,
    this.cameraOverride,
    this.embedded = false,
    this.startManual = false,
  });

  final int size;

  /// Opens straight on manual color entry (the "Enter colors by hand"
  /// choice on the home screen's Scan & Solve sheet).
  final bool startManual;

  /// Hosted in the Scan tab of the root shell (no back button).
  final bool embedded;

  /// Forces camera support on or off (tests); by default phones only.
  final bool? cameraOverride;

  bool get cameraSupported => cameraOverride ?? CameraScanView.supported;

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  CameraProblem? _problem;

  /// The flashlight as the user last set it: the camera is closed during
  /// the review, and a face rescan turns the light back on. It goes off
  /// with the scanner.
  bool _torchOn = false;

  int get size => widget.size;

  @override
  void initState() {
    super.initState();
    // The alignment grid maps to the sensor assuming an upright phone.
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    if (!widget.cameraSupported || widget.startManual) {
      Future.microtask(() {
        if (mounted) _controller.startManual();
      });
    }
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations(const []);
    super.dispose();
  }

  ScanSessionController get _controller =>
      ref.read(scanSessionProvider(size).notifier);

  Future<void> _open(CubeState cube, SolveMethod? method) async {
    // 4x4-6x6: the first solve is free, then a rewarded video unlocks 24 h.
    if (method != null && !await ensureBigCubeSolve(context, ref, size)) {
      return;
    }
    if (!mounted) return;
    final manual = ref.read(scanSessionProvider(size)).manual;
    // Pushed on top of the review (the camera is already off there): Back
    // from the solver returns to the scanned net, so one wrong sticker can
    // be fixed without scanning the whole cube again.
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Solver3DScreen(
          size: size,
          initialCube: cube,
          autoSolve: method,
          scanSource: manual ? ScanSource.manual : ScanSource.camera,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(scanSessionProvider(size));
    if (session.phase == ScanPhase.capture) {
      // Full bleed: the camera fills the screen under compact overlays.
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: _captureBody(l10n, session),
        ),
      );
    }
    return GlassBackground(
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.scanTitle(size)),
          actions: [
            if (!session.manual)
              IconButton(
                key: const ValueKey('scan-manual'),
                tooltip: l10n.scanManualInput,
                icon: const Icon(Icons.edit_rounded),
                onPressed: _controller.startManual,
              )
            else if (widget.cameraSupported)
              IconButton(
                key: const ValueKey('scan-use-camera'),
                tooltip: l10n.scanUseCamera,
                icon: const Icon(Icons.photo_camera_rounded),
                onPressed: () {
                  setState(() => _problem = null);
                  _controller.restart();
                },
              ),
            const SizedBox(width: 4),
          ],
        ),
        body: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpace.gutter,
              AppSpace.xxs,
              AppSpace.gutter,
              AppSpace.md,
            ),
            child: _ReviewBody(
              session: session,
              controller: _controller,
              onOpen: _open,
            ),
          ),
        ),
      ),
    );
  }

  Widget _captureBody(AppLocalizations l10n, ScanSession session) {
    final rescanning = session.isCaptured && session.stickers.isNotEmpty;
    void rescan(int face) {
      if (face != session.face && session.samples.containsKey(face)) {
        _controller.rescanFace(face);
      }
    }

    Widget header(Widget? torch) => ScanCaptureHeader(
      session: session,
      showBack: !widget.embedded && Navigator.of(context).canPop(),
      torch: torch,
      onFaceTap: rescan,
    );

    Widget footer(Widget? shutter) => ScanCaptureFooter(
      session: session,
      shutter: shutter,
      onPillTap: rescan,
      onManual: _controller.startManual,
      onCancelRescan: rescanning ? _controller.cancelRescan : null,
    );

    if (_problem != null || !widget.cameraSupported) {
      return ScanLayout(
        background: const GlassBackground(child: SizedBox.expand()),
        header: header(null),
        footer: footer(null),
        fillCenter: true,
        grid: CameraProblemView(
          problem: _problem ?? CameraProblem.missing,
          onManual: _controller.startManual,
          // A missing camera cannot come back; a denied or failed one can.
          onRetry: _problem == null || _problem == CameraProblem.missing
              ? null
              : () => setState(() => _problem = null),
        ),
      );
    }
    // No per-face key: one camera session runs through all six faces, so
    // there is no black frame between them and the flashlight stays on.
    return CameraScanView(
      size: size,
      face: session.face,
      initialTorch: _torchOn,
      onTorchChanged: (on) => _torchOn = on,
      onCapture: (cells) {
        // A soft shutter tick for each captured face.
        ref.read(feedbackProvider).step();
        _controller.capture(cells);
      },
      onUnavailable: (problem) => setState(() => _problem = problem),
      headerBuilder: (_, torch) => header(torch),
      footerBuilder: (_, shutter) => footer(shutter),
    );
  }
}

/// Top overlay while capturing: back, which face and the flashlight on one
/// compact row, then the turn guide (mini cube + what to do) under it.
class ScanCaptureHeader extends StatelessWidget {
  const ScanCaptureHeader({
    super.key,
    required this.session,
    required this.showBack,
    required this.torch,
    required this.onFaceTap,
  });

  final ScanSession session;
  final bool showBack;
  final Widget? torch;
  final ValueChanged<int> onFaceTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final turnFrom = session.turnFrom;
    final turns = turnFrom == null
        ? const <({ScanTurn turn, int face})>[]
        : scanTurns(turnFrom, session.face);
    // Tall scripts (Burmese) and long hints: the guide text scrolls inside
    // a capped height so the grid keeps the middle of the screen.
    final guideMax = math.max(64.0, MediaQuery.sizeOf(context).height * 0.2);
    // The guide's colors get the same white balance as the live dots.
    final balance =
        estimateWhiteBalance(session.samples.values.expand((s) => s)) ??
        kNeutralBalance;
    // Top to bottom is two tips the same way: one "flip" prompt.
    final flip =
        turns.length == 2 &&
        turns[0].turn == turns[1].turn &&
        (turns[0].turn == ScanTurn.tipTop ||
            turns[0].turn == ScanTurn.tipBottom);
    return ScanOverlayBar(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(4, 2, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                if (showBack)
                  const BackButton(color: Colors.white)
                else
                  const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.scanFaceProgress(session.captureStep, 6),
                        key: const ValueKey('scan-step'),
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        faceName(l10n, session.face),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                ?torch,
              ],
            ),
            const SizedBox(height: 4),
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: guideMax),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 64,
                    height: 64,
                    child: MiniCube(
                      key: const ValueKey('scan-minicube'),
                      size: session.size,
                      face: session.face,
                      turnFrom: turnFrom,
                      semanticLabel: l10n.scanGuideLabel,
                      stickers: [
                        for (var face = 0; face < 6; face++)
                          ...switch (session.samples[face]) {
                            final samples? => previewColors(
                              samples,
                              balance: balance,
                            ),
                            null => List<StickerColor?>.filled(
                              session.perFace,
                              null,
                            ),
                          },
                      ],
                      onFaceTap: onFaceTap,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SingleChildScrollView(
                      key: const ValueKey('scan-guide-text'),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Turning to the next face: just the bold
                          // arrow prompts, nothing else to read.
                          if (flip)
                            const _TurnPrompt(
                              key: ValueKey('scan-turn-flip'),
                              turn: null,
                            )
                          else if (turns.isNotEmpty)
                            for (var i = 0; i < turns.length; i++)
                              _TurnPrompt(
                                key: ValueKey('scan-turn-$i'),
                                turn: turns[i].turn,
                                number: turns.length > 1 ? i + 1 : null,
                              )
                          else ...[
                            Text(
                              faceHint(l10n, session.face),
                              style: textTheme.bodySmall?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              session.samples.isEmpty
                                  ? l10n.scanAlignHint
                                  : l10n.scanTapToRescan,
                              style: textTheme.labelSmall?.copyWith(
                                color: Colors.white70,
                              ),
                            ),
                            // Always-on capture advice; live glare and dim
                            // warnings appear under the grid as well.
                            Row(
                              key: const ValueKey('scan-light-hint'),
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Padding(
                                  padding: EdgeInsetsDirectional.only(
                                    top: 1,
                                    end: 4,
                                  ),
                                  child: Icon(
                                    Icons.wb_sunny_outlined,
                                    size: 12,
                                    color: AppColors.accentWarm,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    l10n.scanLightingHint,
                                    style: textTheme.labelSmall?.copyWith(
                                      color: Colors.white70,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bottom overlay while capturing: the captured-faces strip, then manual
/// entry beside the shutter.
class ScanCaptureFooter extends StatelessWidget {
  const ScanCaptureFooter({
    super.key,
    required this.session,
    required this.shutter,
    required this.onPillTap,
    required this.onManual,
    this.onCancelRescan,
  });

  final ScanSession session;

  /// Null when there is no camera (the manual button is the way on).
  final Widget? shutter;
  final ValueChanged<int> onPillTap;
  final VoidCallback onManual;
  final VoidCallback? onCancelRescan;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final small = Theme.of(context).textTheme.labelSmall
        ?.copyWith(color: Colors.white);
    final cancel = onCancelRescan;
    return ScanOverlayBar(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _FacePills(
              current: session.face,
              scanned: session.samples.keys.toSet(),
              onTap: onPillTap,
              trailing: cancel == null
                  ? null
                  : TextButton(
                      key: const ValueKey('scan-cancel-rescan'),
                      onPressed: cancel,
                      child: Text(l10n.scanCancelRescan, style: small),
                    ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      key: const ValueKey('scan-manual'),
                      onPressed: onManual,
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        visualDensity: VisualDensity.compact,
                      ),
                      icon: const Icon(Icons.edit_rounded, size: 16),
                      label: Text(
                        l10n.scanManualInput,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: small,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ?shutter,
                const SizedBox(width: 8),
                // Balances the manual button so the shutter stays centered.
                const Expanded(child: SizedBox.shrink()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// How to turn the physical cube to the next face: a bold arrow and two
/// words ("Turn left"). A null [turn] is the 180° flip from top to bottom.
class _TurnPrompt extends StatelessWidget {
  const _TurnPrompt({super.key, required this.turn, this.number});

  final ScanTurn? turn;

  /// Position in a multi-step turn (1, 2), shown before the arrow.
  final int? number;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (IconData icon, String text) = switch (turn) {
      ScanTurn.left => (Icons.arrow_back_rounded, l10n.scanTurnLeftShort),
      ScanTurn.right => (Icons.arrow_forward_rounded, l10n.scanTurnRightShort),
      ScanTurn.tipTop => (Icons.arrow_downward_rounded, l10n.scanTurnDownShort),
      ScanTurn.tipBottom => (Icons.arrow_upward_rounded, l10n.scanTurnUpShort),
      null => (Icons.swap_vert_rounded, l10n.scanFlipCube),
    };
    final style = Theme.of(context).textTheme.titleMedium?.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w800,
      shadows: const [Shadow(color: Colors.black, blurRadius: 4)],
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          if (number != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 6),
              child: Text(
                '$number',
                style: style?.copyWith(color: AppColors.gold),
              ),
            ),
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: AppColors.gold,
              borderRadius: BorderRadius.circular(8),
            ),
            // Left and right are physical directions: never mirrored.
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Icon(icon, size: 22, color: AppColors.onAccent),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }
}

/// One pill per face in scan order: scanned ones can be tapped to rescan.
/// The strip scrolls by itself to keep the current face in view (the top
/// and bottom pills sit past the edge of a narrow phone).
class _FacePills extends StatefulWidget {
  const _FacePills({
    required this.current,
    required this.scanned,
    required this.onTap,
    this.trailing,
  });

  final int current;
  final Set<int> scanned;
  final ValueChanged<int> onTap;
  final Widget? trailing;

  @override
  State<_FacePills> createState() => _FacePillsState();
}

class _FacePillsState extends State<_FacePills> {
  final Map<int, GlobalKey> _keys = {
    for (final face in kScanOrder) face: GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    _reveal(animate: false);
  }

  @override
  void didUpdateWidget(_FacePills oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.current != widget.current) _reveal(animate: true);
  }

  void _reveal({required bool animate}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final pill = _keys[widget.current]?.currentContext;
      if (!mounted || pill == null) return;
      Scrollable.ensureVisible(
        pill,
        alignment: 0.5,
        duration: animate ? const Duration(milliseconds: 300) : Duration.zero,
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    // The pills scroll; the cancel button stays in reach at the end.
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            key: const ValueKey('scan-pills'),
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final face in kScanOrder) ...[
                  _pill(face, l10n, textTheme),
                  const SizedBox(width: 6),
                ],
              ],
            ),
          ),
        ),
        ?widget.trailing,
      ],
    );
  }

  Widget _pill(int face, AppLocalizations l10n, TextTheme textTheme) {
    final isCurrent = face == widget.current;
    final done = widget.scanned.contains(face);
    final onTap = widget.onTap;
    return Material(
      key: _keys[face],
      type: MaterialType.transparency,
      child: InkWell(
        key: ValueKey('scan-pill-$face'),
        borderRadius: BorderRadius.circular(16),
        onTap: done && !isCurrent ? () => onTap(face) : null,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: isCurrent
                ? AppColors.accent.withValues(alpha: 0.3)
                : Colors.black.withValues(alpha: 0.35),
            border: Border.all(
              color: isCurrent ? AppColors.accent : AppColors.glassBorder,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                done
                    ? Icons.check_circle_rounded
                    : (isCurrent
                          ? Icons.photo_camera_rounded
                          : Icons.radio_button_unchecked_rounded),
                size: 12,
                color: done
                    ? AppColors.accentSecondary
                    : AppColors.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                faceName(l10n, face),
                style: textTheme.labelSmall?.copyWith(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Recovery state when the camera cannot be used: what went wrong, then
/// "Try again" (when the camera may come back) and "Enter colors by hand".
class CameraProblemView extends StatelessWidget {
  const CameraProblemView({
    super.key,
    required this.problem,
    required this.onManual,
    this.onRetry,
  });

  final CameraProblem problem;
  final VoidCallback onManual;

  /// Starts the camera again; null hides the button.
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Scrolls when the space left under the scan guide is short (small
    // phones, long translations).
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AccentIcon(
                  icon: Icons.no_photography_rounded,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: AppSpace.sm),
                Text(switch (problem) {
                  CameraProblem.denied => l10n.scanCameraDenied,
                  CameraProblem.failed => l10n.scanCameraFailed,
                  CameraProblem.missing => l10n.scanCameraMissing,
                }, textAlign: TextAlign.center),
                const SizedBox(height: AppSpace.md),
                if (onRetry case final retry?) ...[
                  FilledButton.icon(
                    key: const ValueKey('scan-camera-retry'),
                    onPressed: retry,
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(l10n.scanTryAgain),
                  ),
                  const SizedBox(height: AppSpace.xs),
                  OutlinedButton.icon(
                    key: const ValueKey('scan-camera-manual'),
                    onPressed: onManual,
                    icon: const Icon(Icons.edit_rounded),
                    label: Text(l10n.scanManualInput),
                  ),
                ] else
                  FilledButton.icon(
                    key: const ValueKey('scan-camera-manual'),
                    onPressed: onManual,
                    icon: const Icon(Icons.edit_rounded),
                    label: Text(l10n.scanManualInput),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReviewBody extends ConsumerWidget {
  const _ReviewBody({
    required this.session,
    required this.controller,
    required this.onOpen,
  });

  final ScanSession session;
  final ScanSessionController controller;
  final void Function(CubeState cube, SolveMethod? method) onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final size = session.size;
    final solver = ref.watch(cubeSolverProvider);
    final cube = session.cube;
    final canFast = solver.supports(size, SolveMethod.fast);
    final canLearn = solver.supports(size, SolveMethod.layerByLayer);
    final scanned = !session.manual && session.isCaptured;
    final broken = scanned && !session.isValid;
    final problem = broken ? problemFace(session) : null;
    final brush = ref.watch(scanBrushProvider);

    // Every size alike: a tap paints the sticker with the picked color (or
    // cycles it when none is picked); a long press on a face opens it
    // enlarged with its neighbours around it.
    void paint(int index) => brush == null
        ? controller.cycleSticker(index)
        : controller.setSticker(index, brush);

    // The status, net and rescan choices scroll on short phones (and in
    // long translations); the solve buttons stay pinned underneath.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            key: const ValueKey('scan-review-scroll'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _StatusCard(
                  session: session,
                  // A camera scan that does not add up: rescan just the face with
                  // the flagged stickers, or fix the colors by hand. Starting over
                  // is the quiet last resort and asks first.
                  problemFace: problem,
                  onRescanFace: problem == null
                      ? null
                      : () => controller.rescanFace(problem),
                  onManual: broken ? controller.editManually : null,
                  onStartOver: broken
                      ? () => confirmStartOver(context, controller.restart)
                      : null,
                  onReport: broken
                      ? () => reportScan(context, ref, session)
                      : null,
                ),
                const SizedBox(height: 12),
                Center(
                  child: CubeNet(
                    size: size,
                    stickers: session.stickers,
                    invalid: session.invalid,
                    uncertain: session.uncertain,
                    currentFace: problem,
                    stickerKeyPrefix: 'scan-sticker',
                    faceKeyPrefix: 'scan-face',
                    onStickerTap: paint,
                    onFaceLongPress: (face) =>
                        showFaceEditor(context, size: size, face: face),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.scanPaintHint,
                  key: const ValueKey('scan-edit-hint'),
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                if (scanned) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.scanRescanFace,
                          style: textTheme.labelLarge,
                        ),
                      ),
                      // Valid scans can be reported too: colors that add up can
                      // still be the wrong ones.
                      if (!broken)
                        TextButton.icon(
                          key: const ValueKey('scan-report'),
                          onPressed: () => reportScan(context, ref, session),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.textSecondary,
                            visualDensity: VisualDensity.compact,
                          ),
                          icon: const Icon(Icons.bug_report_outlined, size: 16),
                          label: Text(
                            l10n.scanReportInaccurate,
                            style: textTheme.labelSmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final face in kScanOrder)
                        ActionChip(
                          key: ValueKey('scan-rescan-$face'),
                          avatar: const Icon(
                            Icons.photo_camera_rounded,
                            size: 16,
                          ),
                          label: Text(faceName(l10n, face)),
                          side: face == problem
                              ? const BorderSide(
                                  color: AppColors.accent,
                                  width: 2,
                                )
                              : null,
                          onPressed: () => controller.rescanFace(face),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        // The six colors stay open under the net: pick one, then tap.
        const ScanPaletteBar(),
        const SizedBox(height: 10),
        // Fast Solve is the primary action; the guided, stage-by-stage
        // solve is the quieter outlined choice under it.
        FilledButton.icon(
          key: const ValueKey('scan-solve'),
          onPressed: cube == null
              ? null
              : () => onOpen(
                  cube,
                  canFast
                      ? SolveMethod.fast
                      : (canLearn ? SolveMethod.layerByLayer : null),
                ),
          icon: Icon(
            canFast
                ? Icons.bolt_rounded
                : (canLearn
                      ? Icons.auto_awesome_motion_rounded
                      : Icons.view_in_ar),
          ),
          label: Text(
            canFast
                ? l10n.solveFast
                : (canLearn ? l10n.solveLearn : l10n.scanOpen3d),
            textAlign: TextAlign.center,
          ),
        ),
        if (canLearn && canFast) ...[
          const SizedBox(height: AppSpace.xs),
          OutlinedButton.icon(
            key: const ValueKey('scan-learn'),
            onPressed: cube == null
                ? null
                : () => onOpen(cube, SolveMethod.layerByLayer),
            icon: const Icon(Icons.auto_awesome_motion_rounded, size: 18),
            label: Text(l10n.solveLearn, textAlign: TextAlign.center),
          ),
        ],
      ],
    );
  }
}

/// The face to rescan after a failed check: the one holding the most
/// flagged stickers (then the most uncertain ones). Null when nothing
/// points at a face.
int? problemFace(ScanSession session) {
  int? pick(Iterable<int> stickers) {
    if (stickers.isEmpty) return null;
    final counts = <int, int>{};
    for (final i in stickers) {
      final face = i ~/ session.perFace;
      counts[face] = (counts[face] ?? 0) + 1;
    }
    // Ties go to the face scanned last: it is in the user's hands.
    var best = -1;
    var bestCount = 0;
    for (final face in kScanOrder.reversed) {
      final count = counts[face] ?? 0;
      if (count > bestCount) {
        best = face;
        bestCount = count;
      }
    }
    return best < 0 ? null : best;
  }

  return pick(session.invalid) ?? pick(session.uncertain);
}

/// Asks before throwing away all six scanned faces.
Future<void> confirmStartOver(
  BuildContext context,
  VoidCallback restart,
) async {
  final l10n = AppLocalizations.of(context);
  final material = MaterialLocalizations.of(context);
  final yes = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      key: const ValueKey('scan-restart-dialog'),
      title: Text(l10n.scanStartOverTitle),
      content: Text(l10n.scanStartOverBody),
      actions: [
        TextButton(
          key: const ValueKey('scan-restart-cancel'),
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(material.cancelButtonLabel),
        ),
        FilledButton(
          key: const ValueKey('scan-restart-confirm'),
          style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.scanRestart),
        ),
      ],
    ),
  );
  if (yes ?? false) restart();
}

/// Saves the scan (raw samples + results) on the device for debugging and
/// offers to copy it.
Future<void> reportScan(
  BuildContext context,
  WidgetRef ref,
  ScanSession session,
) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final report = ScanReport(
    session: session,
    colorScheme: ref.read(cubeColorSchemeProvider),
    createdAt: DateTime.now(),
  );
  try {
    await ref.read(scanReportStoreProvider).save(report);
  } on Object {
    messenger.showSnackBar(SnackBar(content: Text(l10n.scanReportFailed)));
    return;
  }
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        key: const ValueKey('scan-report-saved'),
        content: Text(l10n.scanReportSaved),
        action: SnackBarAction(
          key: const ValueKey('scan-report-copy'),
          label: l10n.scanReportCopy,
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: report.encode()));
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.scanReportCopied)),
            );
          },
        ),
      ),
    );
}

/// Opens one face of the net enlarged on its own page, over the review:
/// Back (or Done) returns to the whole net, never further.
Future<void> showFaceEditor(
  BuildContext context, {
  required int size,
  required int face,
}) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (_) => FaceEditorScreen(size: size, face: face),
  ),
);

/// Enlarged single-face editor for every size (2x2-6x6): the face in the
/// middle, the touching edge of each of its four neighbours around it
/// (with the neighbour's name), so it is always clear which way the face is
/// turned, and the six-color palette at the bottom. A tap paints a sticker
/// with the picked color (or cycles it when none is picked).
class FaceEditorScreen extends ConsumerWidget {
  const FaceEditorScreen({super.key, required this.size, required this.face});

  final int size;
  final int face;

  /// Smallest sticker side: a comfortable touch target that still fits a
  /// 6x6 face and its neighbour strips on a 360 dp phone.
  static const double minSticker = 44;

  /// Thickness of a neighbour strip and of its name band.
  static const double strip = 12;
  static const double label = 18;
  static const double gap = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final session = ref.watch(scanSessionProvider(size));
    final controller = ref.read(scanSessionProvider(size).notifier);
    final brush = ref.watch(scanBrushProvider);
    final palette = StickerPalette.of(context);
    final n = size;
    final start = face * n * n;
    final stickers = session.stickers;
    // The face map is drawn left to right; its labels keep the app's own
    // reading direction.
    final textDirection = Directionality.of(context);

    Color colorAt(int index) {
      final color = index < stickers.length ? stickers[index] : null;
      return color == null ? AppColors.glassFill : palette[color]!;
    }

    Widget neighbor(FaceSide side, double cell) {
      final edge = neighborEdge(face, side, n);
      final horizontal = side == FaceSide.top || side == FaceSide.bottom;
      final cells = [
        for (final index in edge.stickers)
          Container(
            width: horizontal ? cell : strip,
            height: horizontal ? strip : cell,
            padding: const EdgeInsets.all(1.5),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colorAt(index),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
      ];
      final name = Text(
        faceName(l10n, edge.face),
        textDirection: textDirection,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: textTheme.labelSmall?.copyWith(color: AppColors.textSecondary),
      );
      final line = horizontal
          ? Row(mainAxisSize: MainAxisSize.min, children: cells)
          : Column(mainAxisSize: MainAxisSize.min, children: cells);
      final band = horizontal
          ? SizedBox(
              width: cell * n,
              height: label,
              child: Center(child: name),
            )
          : SizedBox(
              width: label,
              height: cell * n,
              child: Center(
                child: RotatedBox(
                  quarterTurns: side == FaceSide.left ? 3 : 1,
                  child: name,
                ),
              ),
            );
      final parts = switch (side) {
        FaceSide.top || FaceSide.left => [band, line],
        FaceSide.bottom || FaceSide.right => [line, band],
      };
      return Semantics(
        label: faceName(l10n, edge.face),
        child: KeyedSubtree(
          key: ValueKey('scan-neighbor-${side.name}'),
          child: horizontal
              ? Column(mainAxisSize: MainAxisSize.min, children: parts)
              : Row(mainAxisSize: MainAxisSize.min, children: parts),
        ),
      );
    }

    return GlassBackground(
      child: Scaffold(
        appBar: AppBar(title: Text(faceName(l10n, face))),
        body: SafeArea(
          top: false,
          child: Padding(
            key: const ValueKey('scan-face-editor'),
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpace.sm,
              AppSpace.xxs,
              AppSpace.sm,
              AppSpace.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.scanFaceEditorHint,
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpace.xs),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // The face plus a strip and a name band on each side.
                      const frame = 2 * (strip + label + gap) + 8;
                      final side = math.min(
                        constraints.maxWidth - frame,
                        constraints.maxHeight - frame,
                      );
                      final cell = math.max(minSticker, side / n);
                      // A spatial map: never mirrored in right-to-left
                      // locales. Very small screens scroll instead of
                      // shrinking the stickers.
                      return SingleChildScrollView(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minWidth: constraints.maxWidth,
                              minHeight: constraints.maxHeight,
                            ),
                            child: Center(
                              child: Directionality(
                                textDirection: TextDirection.ltr,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    neighbor(FaceSide.top, cell),
                                    const SizedBox(height: gap),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        neighbor(FaceSide.left, cell),
                                        const SizedBox(width: gap),
                                        Container(
                                          padding: const EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            color: AppColors.cubeBody,
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            border: Border.all(
                                              color: AppColors.accent,
                                              width: 2,
                                            ),
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              for (var row = 0; row < n; row++)
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    for (
                                                      var col = 0;
                                                      col < n;
                                                      col++
                                                    )
                                                      _ZoomSticker(
                                                        key: ValueKey(
                                                          'scan-zoom-sticker-${start + row * n + col}',
                                                        ),
                                                        side: cell,
                                                        color: colorAt(
                                                          start + row * n + col,
                                                        ),
                                                        invalid: session.invalid
                                                            .contains(
                                                              start +
                                                                  row * n +
                                                                  col,
                                                            ),
                                                        uncertain: session
                                                            .uncertain
                                                            .contains(
                                                              start +
                                                                  row * n +
                                                                  col,
                                                            ),
                                                        onTap: () {
                                                          final index =
                                                              start +
                                                              row * n +
                                                              col;
                                                          if (brush == null) {
                                                            controller
                                                                .cycleSticker(
                                                                  index,
                                                                );
                                                          } else {
                                                            controller
                                                                .setSticker(
                                                                  index,
                                                                  brush,
                                                                );
                                                          }
                                                        },
                                                      ),
                                                  ],
                                                ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: gap),
                                        neighbor(FaceSide.right, cell),
                                      ],
                                    ),
                                    const SizedBox(height: gap),
                                    neighbor(FaceSide.bottom, cell),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppSpace.xs),
                const ScanPaletteBar(),
                const SizedBox(height: AppSpace.sm),
                FilledButton(
                  key: const ValueKey('scan-face-editor-done'),
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.scanFaceEditorDone),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The six sticker colors, always open on the review and in the face
/// editor: tap one to paint stickers with it, tap it again to go back to
/// cycling colors.
class ScanPaletteBar extends ConsumerWidget {
  const ScanPaletteBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final palette = StickerPalette.of(context);
    final scheme = StickerPalette.schemeOf(context);
    final brush = ref.watch(scanBrushProvider);
    return GlassCard(
      key: const ValueKey('scan-palette-bar'),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      child: Row(
        children: [
          for (final color in StickerColor.values)
            Expanded(
              child: Semantics(
                button: true,
                selected: brush == color,
                label: colorName(l10n, color, scheme: scheme),
                excludeSemantics: true,
                child: InkWell(
                  key: ValueKey('scan-palette-${color.name}'),
                  customBorder: const CircleBorder(),
                  onTap: () =>
                      ref.read(scanBrushProvider.notifier).toggle(color),
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: brush == color ? 44 : 36,
                      height: brush == color ? 44 : 36,
                      decoration: BoxDecoration(
                        color: palette[color],
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: brush == color
                              ? AppColors.accent
                              : Colors.white54,
                          width: brush == color ? 3.5 : 2,
                        ),
                        boxShadow: brush == color
                            ? [
                                BoxShadow(
                                  color: AppColors.accent.withValues(
                                    alpha: 0.55,
                                  ),
                                  blurRadius: 10,
                                ),
                              ]
                            : null,
                      ),
                      child: brush == color
                          ? Icon(
                              Icons.brush_rounded,
                              size: 18,
                              color:
                                  color == StickerColor.white ||
                                      color == StickerColor.yellow
                                  ? Colors.black87
                                  : Colors.white,
                            )
                          : null,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ZoomSticker extends StatelessWidget {
  const _ZoomSticker({
    super.key,
    required this.side,
    required this.color,
    required this.invalid,
    required this.uncertain,
    required this.onTap,
  });

  final double side;
  final Color color;
  final bool invalid;
  final bool uncertain;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final flagged = invalid || uncertain;
    final ring = invalid ? 4.0 : 2.0;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox.square(
        dimension: side,
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: Container(
            decoration: flagged
                ? BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(10),
                  )
                : null,
            padding: flagged ? const EdgeInsets.all(2) : null,
            child: Stack(
              fit: StackFit.expand,
              clipBehavior: Clip.none,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(8),
                    border: flagged
                        ? Border.all(color: Colors.white, width: ring)
                        : null,
                  ),
                ),
                if (flagged)
                  PositionedDirectional(
                    top: -4,
                    end: -4,
                    child: StickerFlagBadge(size: 16, invalid: invalid),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.session,
    this.problemFace,
    this.onRescanFace,
    this.onManual,
    this.onStartOver,
    this.onReport,
  });

  final ScanSession session;

  /// Face holding the flagged stickers, named on the rescan button.
  final int? problemFace;

  /// Recovery actions for an invalid camera scan; null hides them.
  final VoidCallback? onRescanFace;
  final VoidCallback? onManual;
  final VoidCallback? onStartOver;
  final VoidCallback? onReport;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final analysis = session.analysis;
    final valid = session.isValid;
    final invalid = session.invalid.length;
    final uncertain = session.uncertain.length;
    // A camera scan that does not add up gets a warm, encouraging title
    // (no blame, no jargon); hand entry keeps the plain check.
    final friendly = !valid && onStartOver != null;
    final title = valid
        ? l10n.scanAllGood
        : (friendly
              ? l10n.scanFriendlyRetry
              : (invalid > 0
                    ? l10n.scanStickersWrong(invalid)
                    : l10n.scanCheckCube));
    final detail = valid
        ? (uncertain > 0 ? l10n.scanUncertain(uncertain) : null)
        : issueText(l10n, analysis?.issue ?? ScanIssue.unavailable, session);
    final color = valid
        ? AppColors.accentSecondary
        : (friendly ? AppColors.accentWarm : AppColors.danger);
    final rescan = onRescanFace;
    final manual = onManual;
    final quiet = TextButton.styleFrom(
      foregroundColor: AppColors.textSecondary,
      visualDensity: VisualDensity.compact,
      textStyle: textTheme.labelSmall,
    );
    return GlassCard(
      key: const ValueKey('scan-status'),
      padding: const EdgeInsets.all(AppSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(
                valid
                    ? Icons.check_circle_rounded
                    : (friendly
                          ? Icons.sentiment_satisfied_alt_rounded
                          : Icons.error_rounded),
                color: color,
                size: 30,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                    ),
                    if (detail != null) ...[
                      const SizedBox(height: 2),
                      Text(detail, style: textTheme.bodySmall),
                    ],
                  ],
                ),
              ),
            ],
          ),
          // Stacked full width so long translations stay on one or two
          // lines: back to the scanner first (prominent), then the single
          // face rescan and fixing by hand.
          if (onStartOver case final startOver?) ...[
            const SizedBox(height: AppSpace.sm),
            FilledButton.icon(
              key: const ValueKey('scan-status-restart'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: startOver,
              icon: const Icon(Icons.photo_camera_rounded),
              label: Text(l10n.scanScanAgain, textAlign: TextAlign.center),
            ),
          ],
          if (rescan != null) ...[
            const SizedBox(height: AppSpace.xs),
            OutlinedButton.icon(
              key: const ValueKey('scan-status-rescan-face'),
              onPressed: rescan,
              icon: const Icon(Icons.photo_camera_rounded, size: 18),
              // The action, then which face it is (also framed on the net
              // below).
              label: Text.rich(
                TextSpan(
                  text: l10n.scanRescanThisFace,
                  children: [
                    if (problemFace case final face?)
                      TextSpan(
                        text: ' · ${faceName(l10n, face)}',
                        style: const TextStyle(fontWeight: FontWeight.w400),
                      ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
          if (manual != null) ...[
            const SizedBox(height: AppSpace.xs),
            OutlinedButton.icon(
              key: const ValueKey('scan-status-manual'),
              onPressed: manual,
              icon: const Icon(Icons.edit_rounded, size: 18),
              label: Text(l10n.scanEditManually, textAlign: TextAlign.center),
            ),
          ],
          if (onReport != null)
            Wrap(
              alignment: WrapAlignment.end,
              children: [
                if (onReport case final report?)
                  TextButton.icon(
                    key: const ValueKey('scan-report'),
                    onPressed: report,
                    style: quiet,
                    icon: const Icon(Icons.bug_report_outlined, size: 16),
                    label: Text(l10n.scanReportInaccurate),
                  ),
              ],
            ),
        ],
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

String issueText(AppLocalizations l10n, ScanIssue issue, ScanSession session) =>
    switch (issue) {
      ScanIssue.none => '',
      ScanIssue.badColors ||
      ScanIssue.badLength => l10n.scanIssueColors(session.perFace),
      ScanIssue.badCenters => l10n.scanIssueCenters,
      ScanIssue.badPieces => l10n.scanIssuePieces,
      ScanIssue.twist => l10n.scanIssueTwist,
      ScanIssue.flip => l10n.scanIssueFlip,
      ScanIssue.parity => l10n.scanIssueParity,
      ScanIssue.badInnerCenters => l10n.scanIssueInnerCenters,
      ScanIssue.badEdges => l10n.scanIssueEdges,
      ScanIssue.unavailable => l10n.scanIssueUnavailable,
    };
