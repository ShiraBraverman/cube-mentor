import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/ui_kit.dart';
import '../solver_3d/interaction/eager_pan.dart';
import '../solver_3d/render/cube_painter.dart';
import '../solver_3d/solver_3d_screen.dart';
import '../solver_3d/widgets/cube_preview.dart';
import 'home_controller.dart';

/// Number of carousel items: one per cube size.
const int kCarouselItems = 5;

/// Cube size of carousel [item].
int carouselSize(int item) => kCubeSizes[item];

/// The home hero: an endless carousel `2x2 -> ... -> 6x6 -> 2x2` on a
/// slowly turning glowing stage.
///
/// One gesture layer covers the whole hero, so a drag works wherever the
/// finger lands, on the cube or beside it. A drag that starts sideways slides
/// the carousel (following the finger, settling on the nearest cube); one
/// that starts up, down or diagonally orbits the cube freely in 360 degrees
/// for the rest of that touch. A tap opens the 3D Playground on the shown
/// size. Chevrons and the dots below switch with one tap.
///
/// The cubes ride a wheel that runs out to both screen edges: the
/// neighbours of the centered cube peek in from the sides, shrinking,
/// turning away and fading into soft translucency (never a hard clip).
class CubeCarousel extends ConsumerStatefulWidget {
  const CubeCarousel({super.key, this.height = 280});

  final double height;

  @override
  ConsumerState<CubeCarousel> createState() => _CubeCarouselState();
}

enum _DragMode { undecided, page, orbit }

class _CubeCarouselState extends ConsumerState<CubeCarousel>
    with SingleTickerProviderStateMixin {
  /// Far from zero so the user can swipe back "forever".
  static const int _base = kCarouselItems * 1000;

  /// Idle turntable spin (rad/s) and finger orbit sensitivity (rad/px).
  static const double _spinSpeed = 0.35;
  static const double _orbitPerPixel = 0.012;

  late final PageController _pages;
  late int _page;
  late final Ticker _ticker;
  final ValueNotifier<CubeOrientation> _orbit = ValueNotifier(
    CubeOrientation.initial,
  );
  Duration _lastTick = Duration.zero;
  Offset _inertia = Offset.zero;

  _DragMode _mode = _DragMode.undecided;
  Offset _dragTotal = Offset.zero;
  int _dragStartPage = 0;

  /// Page an animation is heading to; pages passed on the way are not
  /// selected.
  int? _targetPage;

  int get _item => _page % kCarouselItems;

  @override
  void initState() {
    super.initState();
    final size = ref.read(selectedCubeSizeProvider);
    _page = _base + kCubeSizes.indexOf(size);
    _pages = PageController(
      initialPage: _page,
      viewportFraction: kCarouselViewportFraction,
    );
    _ticker = createTicker(_onTick)..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _pages.dispose();
    _orbit.dispose();
    super.dispose();
  }

  /// Turntable spin while idle; finger flings coast and fade out.
  void _onTick(Duration elapsed) {
    final dt = ((elapsed - _lastTick).inMicroseconds / 1e6).clamp(0.0, 0.05);
    _lastTick = elapsed;
    if (_mode == _DragMode.orbit) return;
    _orbit.value = _orbit.value.rotatedOnScreen(
      _spinSpeed * dt + _inertia.dx * dt,
      _inertia.dy * dt,
    );
    _inertia *= math.pow(0.04, dt).toDouble();
    if (_inertia.distance < 0.01) _inertia = Offset.zero;
  }

  void _onPageChanged(int page) {
    setState(() => _page = page);
    final target = _targetPage;
    if (target != null) {
      if (page != target) return;
      _targetPage = null;
    }
    ref.read(selectedCubeSizeProvider.notifier).select(carouselSize(_item));
  }

  /// Animates to the nearest page showing [item], in either direction.
  void _goToItem(int item) {
    final current = _pages.hasClients
        ? (_pages.page ?? _page.toDouble()).round()
        : _page;
    var delta = (item - current % kCarouselItems) % kCarouselItems;
    if (delta > kCarouselItems ~/ 2) delta -= kCarouselItems;
    if (delta == 0) return;
    _animateTo(current + delta);
  }

  /// A dot tap: the size is selected at once (the carousel follows).
  void _selectItem(int item) =>
      ref.read(selectedCubeSizeProvider.notifier).select(carouselSize(item));

  /// A tap on the hero opens the free 3D Playground on the selected size
  /// (the cube shown, or the one the carousel is sliding to).
  void _openPlayground() {
    final size = ref.read(selectedCubeSizeProvider);
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => Solver3DScreen(size: size)));
  }

  void _animateTo(int page) {
    if (!_pages.hasClients) return;
    _targetPage = page;
    _pages.animateToPage(
      page,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void _step(int by) {
    final current = _pages.hasClients
        ? (_pages.page ?? _page.toDouble()).round()
        : _page;
    _animateTo(current + by);
  }

  /// Signed distance of [page] from the centered position, in pages
  /// (positive: further along the reading direction).
  double _offsetOf(int page) {
    final position = _pages.hasClients && _pages.position.hasContentDimensions
        ? (_pages.page ?? _page.toDouble())
        : _page.toDouble();
    return page - position;
  }

  // ---- One gesture layer: slide pages, orbit the cube or tap to play ----

  /// Sideways finger travel in "page" direction: positive moves toward the
  /// next cube (leftward in LTR, rightward in RTL).
  double _forward(double dx) =>
      Directionality.of(context) == TextDirection.rtl ? dx : -dx;

  void _onDragStart(DragStartDetails details) {
    _targetPage = null;
    _mode = _DragMode.undecided;
    _dragTotal = Offset.zero;
    _inertia = Offset.zero;
    _dragStartPage = (_pages.page ?? _page.toDouble()).round();
  }

  void _onDragUpdate(DragUpdateDetails details) {
    _dragTotal += details.delta;
    if (_mode == _DragMode.undecided) {
      if (_dragTotal.distance < 4) return;
      _mode = _dragTotal.dx.abs() > _dragTotal.dy.abs() * 1.2
          ? _DragMode.page
          : _DragMode.orbit;
      // Apply the travel that decided the mode too.
      _apply(_dragTotal);
      return;
    }
    _apply(details.delta);
  }

  void _apply(Offset delta) {
    switch (_mode) {
      case _DragMode.page:
        if (!_pages.hasClients) return;
        final position = _pages.position;
        position.jumpTo(position.pixels + _forward(delta.dx));
      case _DragMode.orbit:
        _orbit.value = _orbit.value.rotatedOnScreen(
          delta.dx * _orbitPerPixel,
          delta.dy * _orbitPerPixel,
        );
      case _DragMode.undecided:
        break;
    }
  }

  void _onDragEnd(DragEndDetails details) {
    final velocity = details.velocity.pixelsPerSecond;
    switch (_mode) {
      case _DragMode.page:
        final page = _pages.page ?? _page.toDouble();
        final forward = _forward(velocity.dx);
        var target = page.round();
        if (forward > 300) target = page.ceil();
        if (forward < -300) target = page.floor();
        // A swipe moves one cube at most.
        target = target.clamp(_dragStartPage - 1, _dragStartPage + 1);
        _animateTo(target);
      case _DragMode.orbit:
        _inertia = velocity * _orbitPerPixel * 0.6;
      case _DragMode.undecided:
        break;
    }
    _mode = _DragMode.undecided;
  }

  void _onDragCancel() {
    if (_mode == _DragMode.page) _animateTo((_pages.page ?? 0).round());
    _mode = _DragMode.undecided;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Selecting a size elsewhere (the dots) brings its cube into view.
    ref.listen(selectedCubeSizeProvider, (_, size) {
      if (carouselSize(_item) != size) _goToItem(kCubeSizes.indexOf(size));
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: widget.height,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              const Positioned.fill(child: RotatingCubeStage()),
              Positioned.fill(
                top: AppSpace.xl,
                child: Semantics(
                  button: true,
                  label:
                      '${l10n.modePlayground}, '
                      '${l10n.cubeSizeLabel(carouselSize(_item))}',
                  onTap: _openPlayground,
                  child: RawGestureDetector(
                    key: const ValueKey('cube-carousel'),
                    behavior: HitTestBehavior.opaque,
                    gestures: {
                      // A touch that does not travel is a tap; the eager pan
                      // wins as soon as the finger moves.
                      TapGestureRecognizer:
                          GestureRecognizerFactoryWithHandlers<
                            TapGestureRecognizer
                          >(TapGestureRecognizer.new, (r) {
                            r.onTap = _openPlayground;
                          }),
                      EagerPanGestureRecognizer:
                          GestureRecognizerFactoryWithHandlers<
                            EagerPanGestureRecognizer
                          >(EagerPanGestureRecognizer.new, (r) {
                            r
                              ..onStart = _onDragStart
                              ..onUpdate = _onDragUpdate
                              ..onEnd = _onDragEnd
                              ..onCancel = _onDragCancel;
                          }),
                    },
                    // The wheel bleeds past the page gutters to the screen
                    // edges; only the hint lane under it stays free.
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          left: -AppSpace.gutter,
                          right: -AppSpace.gutter,
                          top: 0,
                          bottom: _kHintLane,
                          child: PageView.builder(
                            controller: _pages,
                            // Every drag goes through the recognizer above.
                            physics: const NeverScrollableScrollPhysics(),
                            onPageChanged: _onPageChanged,
                            itemBuilder: (context, page) {
                              final size = carouselSize(page % kCarouselItems);
                              return AnimatedBuilder(
                                animation: _pages,
                                builder: (context, child) => _WheelItem(
                                  offset: _offsetOf(page),
                                  rtl:
                                      Directionality.of(context) ==
                                      TextDirection.rtl,
                                  child: child!,
                                ),
                                child: CubePreview(
                                  key: ValueKey('carousel-cube-$size'),
                                  size: size,
                                  orbit: _orbit,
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
              const PositionedDirectional(
                // Below the chevrons, so the hint may use the full width.
                start: 0,
                end: 0,
                bottom: AppSpace.xxs,
                // Taps on the hint fall through to the hero's tap.
                child: IgnorePointer(child: Center(child: _PlayHint())),
              ),
              PositionedDirectional(
                top: 0,
                start: 0,
                end: 0,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: _Title(
                    key: ValueKey('hero-title-$_item'),
                    item: _item,
                  ),
                ),
              ),
              PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                child: Center(
                  child: _Chevron(
                    key: const ValueKey('carousel-prev'),
                    icon: Icons.chevron_left_rounded,
                    tooltip: l10n.carouselPrevious,
                    onTap: () => _step(-1),
                  ),
                ),
              ),
              PositionedDirectional(
                end: 0,
                top: 0,
                bottom: 0,
                child: Center(
                  child: _Chevron(
                    key: const ValueKey('carousel-next'),
                    icon: Icons.chevron_right_rounded,
                    tooltip: l10n.carouselNext,
                    onTap: () => _step(1),
                  ),
                ),
              ),
            ],
          ),
        ),
        _Dots(active: _item, onSelect: _selectItem),
      ],
    );
  }
}

/// Diameter of the carousel chevrons.
const double _kChevronSize = 48;

/// Share of the screen width one cube takes on the wheel: the neighbours
/// show on both sides out to the screen edges.
const double kCarouselViewportFraction = 0.5;

/// How much wider than its slot a cube may draw (the centered cube stays
/// as large as before the wheel).
const double kCarouselCubeOverflow = 1.35;

/// How far (in slots) a neighbour leans in toward the center.
const double kCarouselNeighborPull = 0.28;

/// Opacity of a neighbouring cube once it reaches the screen edge.
const double kCarouselEdgeOpacity = 0.3;

/// A cube on the wheel, shaped by its distance from the center: full size
/// and opacity in the middle, then smaller, turned away and fading toward
/// [kCarouselEdgeOpacity] at the screen edge.
class _WheelItem extends StatelessWidget {
  const _WheelItem({
    required this.offset,
    required this.rtl,
    required this.child,
  });

  /// Signed distance from the center in pages.
  final double offset;
  final bool rtl;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final distance = offset.abs().clamp(0.0, 1.5);
    final t = Curves.easeOutCubic.transform(distance.clamp(0.0, 1.0));
    final opacity = 1 - (1 - kCarouselEdgeOpacity) * t;
    final scale = 1 - 0.3 * t;
    // On screen, positive is to the right.
    final screen = (rtl ? -offset : offset).clamp(-1.5, 1.5);
    final turn = screen.clamp(-1.0, 1.0) * -0.5;
    return LayoutBuilder(
      builder: (context, constraints) {
        final slot = constraints.maxWidth;
        return Opacity(
          opacity: opacity.clamp(0.0, 1.0),
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              // Neighbours lean in from the screen edges, so a good part of
              // them shows before the edge fades them out.
              ..translateByDouble(
                -screen * slot * kCarouselNeighborPull,
                0,
                0,
                1,
              )
              ..setEntry(3, 2, 0.0012)
              ..rotateY(turn)
              ..scaleByDouble(scale, scale, 1, 1),
            // The cube may be wider than its slot: the centered one stays
            // large while its neighbours still peek in on both sides.
            child: OverflowBox(
              maxWidth: slot * kCarouselCubeOverflow,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

/// Height kept free under the cubes for the "tap to play" hint.
const double _kHintLane = 30;

/// Subtle affordance under the cube: tapping the cube opens the 3D
/// Playground.
class _PlayHint extends StatelessWidget {
  const _PlayHint();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final style = Theme.of(context).textTheme.labelMedium
        ?.copyWith(color: AppColors.textSecondary, fontWeight: FontWeight.w600);
    return Container(
      key: const ValueKey('carousel-play-hint'),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        color: AppColors.glassFill,
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.touch_app_rounded,
            size: 16,
            color: AppColors.accentSecondary,
          ),
          const SizedBox(width: AppSpace.xxs),
          Flexible(
            child: Text(
              l10n.homeTapToPlay,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
        ],
      ),
    );
  }
}

/// "3×3  Classic" above the cube.
class _Title extends StatelessWidget {
  const _Title({super.key, required this.item});

  final int item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final size = carouselSize(item);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          l10n.cubeSizeLabel(size),
          key: const ValueKey('hero-size'),
          textDirection: TextDirection.ltr,
          style: textTheme.headlineLarge,
        ),
        const SizedBox(width: AppSpace.sm),
        Flexible(
          child: Text(
            cubeLevelName(l10n, size),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _Chevron extends StatelessWidget {
  const _Chevron({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Container(
            width: _kChevronSize,
            height: _kChevronSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.glassFill,
              border: Border.all(color: AppColors.glassBorder),
            ),
            // Chevron icons mirror themselves in right-to-left locales.
            child: Icon(icon, color: AppColors.textPrimary),
          ),
        ),
      ),
    );
  }
}

/// One dot per cube size; the current one stretches into a pill.
class _Dots extends StatelessWidget {
  const _Dots({required this.active, required this.onSelect});

  final int active;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var item = 0; item < kCarouselItems; item++)
          Semantics(
            button: true,
            selected: item == active,
            label:
                '${l10n.cubeSizeLabel(carouselSize(item))} '
                '${cubeLevelName(l10n, carouselSize(item))}',
            child: InkWell(
              key: ValueKey('size-${carouselSize(item)}'),
              borderRadius: BorderRadius.circular(12),
              onTap: () => onSelect(item),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  width: item == active ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: item == active
                        ? AppColors.accent
                        : AppColors.glassBorder,
                    boxShadow: item == active
                        ? [
                            BoxShadow(
                              color: AppColors.accent.withValues(alpha: 0.5),
                              blurRadius: 8,
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Short name of a cube size's level ("Classic", "Master"...).
String cubeLevelName(AppLocalizations l10n, int size) => switch (size) {
  2 => l10n.cubeLevel2,
  3 => l10n.cubeLevel3,
  4 => l10n.cubeLevel4,
  5 => l10n.cubeLevel5,
  _ => l10n.cubeLevel6,
};
