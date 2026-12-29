import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/app_banner_ad.dart';
import '../../core/cube/cube_state.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/screen_room.dart';
import '../../core/theme/ui_kit.dart';
import '../academy/widgets/lesson_coach.dart';
import '../solver_3d/model/guide_script.dart';
import '../solver_3d/render/cube_geometry.dart';
import '../solver_3d/solver_3d_screen.dart';
import '../solver_3d/widgets/cube_preview.dart';
import 'patterns.dart';

/// Opens the step-by-step guide of [pattern] on a [size] cube.
void openPatternGuide(BuildContext context, CubePattern pattern, int size) {
  final l10n = AppLocalizations.of(context);
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => Solver3DScreen(
        size: size,
        title: l10n.patternTitle(patternName(l10n, pattern.id), size),
        guide: GuideScript(
          start: CubeState.solved(size),
          moves: pattern.movesFor(size),
          phase: 'pattern',
          explanation: 'patternStep',
        ),
      ),
    ),
  );
}

/// The large 3D preview of one pattern, open to everyone: drag to turn the
/// finished pattern and look at every side. The step-by-step guide button
/// sits below, always open.
class PatternPreviewScreen extends ConsumerStatefulWidget {
  const PatternPreviewScreen({
    super.key,
    required this.pattern,
    required this.size,
    required this.index,
  });

  final CubePattern pattern;
  final int size;

  /// Position of the pattern on its size page.
  final int index;

  @override
  ConsumerState<PatternPreviewScreen> createState() =>
      _PatternPreviewScreenState();
}

class _PatternPreviewScreenState extends ConsumerState<PatternPreviewScreen> {
  static const double _orbitPerPixel = 0.012;

  final ValueNotifier<CubeOrientation> _orbit = ValueNotifier(
    CubeOrientation.initial,
  );

  @override
  void dispose() {
    _orbit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final pattern = widget.pattern;
    final subtitle = patternSubtitle(l10n, pattern.id);
    final moves = pattern.movesFor(widget.size).length;

    final room = ScreenRoom.of(context);
    final tight = room == ScreenRoom.tight;

    return GlassBackground(
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: room.toolbar,
          title: Text(
            l10n.patternTitle(patternName(l10n, pattern.id), widget.size),
          ),
        ),
        bottomNavigationBar: const DockedBanner(gap: 8),
        body: SafeArea(
          top: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  AppSpace.gutter,
                  tight ? 0 : AppSpace.xs,
                  AppSpace.gutter,
                  // With the banner's own gap: 16 dp or more.
                  tight ? AppSpace.xs : AppSpace.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: GestureDetector(
                        key: const ValueKey('pattern-preview-cube'),
                        behavior: HitTestBehavior.opaque,
                        onPanUpdate: (details) =>
                            _orbit.value = _orbit.value.rotatedOnScreen(
                              details.delta.dx * _orbitPerPixel,
                              details.delta.dy * _orbitPerPixel,
                            ),
                        child: Stack(
                          children: [
                            const Positioned.fill(
                              child: CubeStage(intensity: 0.8),
                            ),
                            Positioned.fill(
                              child: CubePreview(
                                key: ValueKey('pattern-preview-${pattern.id}'),
                                size: widget.size,
                                cube: pattern.stateFor(widget.size),
                                orbit: _orbit,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      l10n.patternPreviewHint,
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpace.sm),
                    if (subtitle != null)
                      Text(
                        subtitle,
                        textAlign: TextAlign.center,
                        style: textTheme.labelLarge?.copyWith(
                          color: AppColors.gold,
                        ),
                      ),
                    Text(
                      l10n.solveSummary(moves),
                      key: const ValueKey('pattern-preview-summary'),
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpace.xs),
                    // The moves as a chant (direction words over their
                    // notation); long patterns scroll inside a short box.
                    ConstrainedBox(
                      constraints: BoxConstraints(maxHeight: tight ? 64 : 96),
                      child: SingleChildScrollView(
                        key: const ValueKey('pattern-preview-rhythm'),
                        child: RhythmFlow(
                          moves: pattern.movesFor(widget.size),
                          size: widget.size,
                          accent: AppColors.gold,
                          alignment: WrapAlignment.center,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpace.sm),
                    FilledButton.icon(
                      key: const ValueKey('pattern-play'),
                      style: FilledButton.styleFrom(
                        minimumSize: Size.fromHeight(tight ? 48 : 52),
                      ),
                      onPressed: () =>
                          openPatternGuide(context, pattern, widget.size),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text(
                        l10n.patternPlaySteps,
                        textAlign: TextAlign.center,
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
