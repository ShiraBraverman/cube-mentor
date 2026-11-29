import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/reward_prompt.dart';
import '../../core/cube/cube_state.dart';
import '../../core/feedback/feedback_service.dart';
import '../../core/l10n/generated/app_localizations.dart';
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

  /// Hosted in the Scan tab of the root shell: the solver opens on top
  /// instead of replacing this screen, and the scan restarts on return.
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
    final route = MaterialPageRoute<void>(
      builder: (_) =>
          Solver3DScreen(size: size, initialCube: cube, autoSolve: method),
    );
    if (!widget.embedded) {
      await Navigator.of(context).pushReplacement(route);
      return;
    }
    // The camera is already off in review, where the solver is opened.
    await Navigator.of(context).push(route);
    if (!mounted) return;
    if (widget.cameraSupported) {
      _controller.restart();
    } else {
      _controller.startManual();
    }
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
    // 4x4-6x6 stickers are too small to tap on the net: a tap on a face
    // opens it enlarged instead.
    final zoom = size >= 4;

    Future<void> palette(int index) async {
      final color = await showModalBottomSheet<StickerColor>(
        context: context,
        builder: (_) => const _PaletteSheet(),
      );
      if (color != null) controller.setSticker(index, color);
    }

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
                    onStickerTap: zoom ? null : controller.cycleSticker,
                    onStickerLongPress: zoom ? null : palette,
                    onFaceTap: zoom
                        ? (face) =>
                              showFaceEditor(context, size: size, face: face)
                        : null,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  zoom ? l10n.scanZoomHint : l10n.scanEditHint,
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
        const SizedBox(height: 14),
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

/// Opens one face of the net enlarged, every sticker a comfortable touch
/// target (4x4-6x6, where the net's stickers are about 13-17 dp).
Future<void> showFaceEditor(
  BuildContext context, {
  required int size,
  required int face,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  backgroundColor: Colors.transparent,
  builder: (_) => FaceEditorSheet(size: size, face: face),
);

/// Enlarged single-face editor: tap a sticker for the next color,
/// long-press for the palette; flagged stickers keep their markers.
class FaceEditorSheet extends ConsumerWidget {
  const FaceEditorSheet({super.key, required this.size, required this.face});

  final int size;
  final int face;

  /// Smallest sticker side: Material's minimum touch target.
  static const double minSticker = 48;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(scanSessionProvider(size));
    final controller = ref.read(scanSessionProvider(size).notifier);
    final palette = StickerPalette.of(context);
    final n = size;
    final start = face * n * n;
    final invalid = session.invalid;
    final uncertain = session.uncertain;
    // A glass card like the app's other sheets.
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.9,
          maxWidth: 560,
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 12),
          child: GlassCard(
            blur: 28,
            borderRadius: AppRadius.lg,
            padding: const EdgeInsetsDirectional.all(AppSpace.md),
            child: SingleChildScrollView(
              key: const ValueKey('scan-face-editor'),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    faceName(l10n, face),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.scanEditHint,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: AppSpace.sm),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final side = math.min(
                        // The 4 dp frame on each side comes out of the width.
                        constraints.maxWidth - 8,
                        // Keep the face and the buttons on screen in landscape.
                        math.max(
                          n * minSticker,
                          0.6 * MediaQuery.sizeOf(context).height,
                        ),
                      );
                      final cell = math.max(minSticker, side / n);
                      // Never below 48 dp: phones narrower than 340 dp
                      // scroll the 6x6 face sideways instead.
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minWidth: constraints.maxWidth,
                          ),
                          child: Center(
                            // A spatial map: never mirrored in right-to-left locales.
                            child: Directionality(
                              textDirection: TextDirection.ltr,
                              child: Container(
                                width: cell * n + 8,
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: AppColors.cubeBody,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    for (var row = 0; row < n; row++)
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          for (var col = 0; col < n; col++)
                                            _ZoomSticker(
                                              key: ValueKey(
                                                'scan-zoom-sticker-${start + row * n + col}',
                                              ),
                                              side: cell,
                                              color:
                                                  palette[session
                                                      .stickers[start +
                                                      row * n +
                                                      col]]!,
                                              invalid: invalid.contains(
                                                start + row * n + col,
                                              ),
                                              uncertain: uncertain.contains(
                                                start + row * n + col,
                                              ),
                                              onTap: () =>
                                                  controller.cycleSticker(
                                                    start + row * n + col,
                                                  ),
                                              onLongPress: () async {
                                                final index =
                                                    start + row * n + col;
                                                final color =
                                                    await showModalBottomSheet<
                                                      StickerColor
                                                    >(
                                                      context: context,
                                                      builder: (_) =>
                                                          const _PaletteSheet(),
                                                    );
                                                if (color != null) {
                                                  controller.setSticker(
                                                    index,
                                                    color,
                                                  );
                                                }
                                              },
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
                    },
                  ),
                  const SizedBox(height: AppSpace.md),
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
    required this.onLongPress,
  });

  final double side;
  final Color color;
  final bool invalid;
  final bool uncertain;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final flagged = invalid || uncertain;
    final ring = invalid ? 4.0 : 2.0;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      onLongPress: onLongPress,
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
    final title = valid
        ? l10n.scanAllGood
        : (invalid > 0 ? l10n.scanStickersWrong(invalid) : l10n.scanCheckCube);
    final detail = valid
        ? (uncertain > 0 ? l10n.scanUncertain(uncertain) : null)
        : issueText(l10n, analysis?.issue ?? ScanIssue.unavailable, session);
    final color = valid ? AppColors.accentSecondary : AppColors.danger;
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
                valid ? Icons.check_circle_rounded : Icons.error_rounded,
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
          // lines: the face rescan first, fixing by hand under it.
          if (rescan != null) ...[
            const SizedBox(height: AppSpace.sm),
            FilledButton.icon(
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
            if (rescan == null)
              FilledButton.icon(
                key: const ValueKey('scan-status-manual'),
                onPressed: manual,
                icon: const Icon(Icons.edit_rounded, size: 18),
                label: Text(l10n.scanEditManually, textAlign: TextAlign.center),
              )
            else
              OutlinedButton.icon(
                key: const ValueKey('scan-status-manual'),
                onPressed: manual,
                icon: const Icon(Icons.edit_rounded, size: 18),
                label: Text(l10n.scanEditManually, textAlign: TextAlign.center),
              ),
          ],
          if (onStartOver != null || onReport != null)
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              children: [
                if (onStartOver case final startOver?)
                  TextButton.icon(
                    key: const ValueKey('scan-status-restart'),
                    onPressed: startOver,
                    style: quiet,
                    icon: const Icon(Icons.restart_alt_rounded, size: 16),
                    label: Text(l10n.scanRestart),
                  ),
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

class _PaletteSheet extends StatelessWidget {
  const _PaletteSheet();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.scanPaletteTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                for (final color in StickerColor.values)
                  InkWell(
                    key: ValueKey('scan-palette-${color.name}'),
                    customBorder: const CircleBorder(),
                    onTap: () => Navigator.of(context).pop(color),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: StickerPalette.of(context)[color],
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white54, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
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
