import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/feedback/feedback_service.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/settings/preferences.dart';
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
/// Only one large cube shows at rest. A swipe slides it toward the screen
/// edge, shrinking a little and fading out completely as it gets there,
/// while the next cube grows and fades in from the other edge. A pulsing
/// "Play in 3D" button sits under it, the cube gives a little wiggle every
/// few seconds, and a one-time coach mark shows a hand tapping it.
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

  /// The periodic wiggle of the centered cube (-1 to 1), showing that it
  /// can be played with.
  final ValueNotifier<double> _nudge = ValueNotifier(0);

  /// Seconds since the last touch; the wiggle plays at the end of every
  /// [_nudgePeriod].
  double _idle = 0;
  static const double _nudgePeriod = 5;
  static const double _nudgeLength = 0.8;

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
    _nudge.dispose();
    super.dispose();
  }

  /// Turntable spin while idle; finger flings coast and fade out.
  void _onTick(Duration elapsed) {
    final dt = ((elapsed - _lastTick).inMicroseconds / 1e6).clamp(0.0, 0.05);
    _lastTick = elapsed;
    _tickNudge(dt);
    if (_mode == _DragMode.orbit) return;
    _orbit.value = _orbit.value.rotatedOnScreen(
      _spinSpeed * dt + _inertia.dx * dt,
      _inertia.dy * dt,
    );
    _inertia *= math.pow(0.04, dt).toDouble();
    if (_inertia.distance < 0.01) _inertia = Offset.zero;
  }

  void _tickNudge(double dt) {
    final busy = _mode != _DragMode.undecided || _targetPage != null;
    _idle = busy ? 0 : _idle + dt;
    final phase = _idle % _nudgePeriod;
    final start = _nudgePeriod - _nudgeLength;
    if (phase < start) {
      if (_nudge.value != 0) _nudge.value = 0;
      return;
    }
    final x = (phase - start) / _nudgeLength;
    _nudge.value = math.sin(x * 3 * math.pi) * (1 - x);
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
  /// A tap on the cube: a playful wobble and spin with a click and a light
  /// haptic, then the 3D Playground opens.
  bool _tapPending = false;

  void _onCubeTap() {
    if (_tapPending) return;
    _tapPending = true;
    ref.read(feedbackProvider).turn();
    // Play the wiggle right now and kick the turntable into a quick spin.
    _idle = _nudgePeriod - _nudgeLength;
    _inertia += const Offset(9, 0);
    Future<void>.delayed(_tapDelay, () {
      _tapPending = false;
      if (mounted) _openPlayground();
    });
  }

  /// How long the tap's wobble plays before the Playground opens.
  static const Duration _tapDelay = Duration(milliseconds: 320);

  void _openPlayground() {
    _dismissCoach();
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

  void _dismissCoach() => ref.read(homeCoachSeenProvider.notifier).markSeen();

  void _onDragStart(DragStartDetails details) {
    _dismissCoach();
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
                            r.onTap = _onCubeTap;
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
                    // The pages run past the page gutters to the screen
                    // edges; only the button lane under them stays free.
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          left: -AppSpace.gutter,
                          right: -AppSpace.gutter,
                          top: 0,
                          bottom: _kPlayLane,
                          child: PageView.builder(
                            controller: _pages,
                            // Every drag goes through the recognizer above.
                            physics: const NeverScrollableScrollPhysics(),
                            onPageChanged: _onPageChanged,
                            itemBuilder: (context, page) {
                              final size = carouselSize(page % kCarouselItems);
                              return AnimatedBuilder(
                                animation: Listenable.merge([_pages, _nudge]),
                                builder: (context, child) {
                                  final offset = _offsetOf(page);
                                  final nudge = offset.abs() < 0.01
                                      ? _nudge.value
                                      : 0.0;
                                  return _FadeItem(
                                    offset: offset,
                                    child: Transform.rotate(
                                      angle: nudge * 0.07,
                                      child: Transform.scale(
                                        scale: 1 + 0.05 * nudge.abs(),
                                        child: child,
                                      ),
                                    ),
                                  );
                                },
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
              PositionedDirectional(
                // Below the chevrons, so the button may use the full width.
                start: 0,
                end: 0,
                bottom: 0,
                child: Center(child: _PlayButton(onTap: _openPlayground)),
              ),
              if (!ref.watch(homeCoachSeenProvider))
                Positioned.fill(
                  top: AppSpace.xl,
                  bottom: _kPlayLane,
                  child: IgnorePointer(
                    child: Center(child: _CoachHand(onDone: _dismissCoach)),
                  ),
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

/// One cube per page: only the centered cube shows at rest.
const double kCarouselViewportFraction = 1.0;

/// Share of the page width the cube may take.
const double kCarouselCubeWidth = 0.7;

/// Page offset at which a sliding cube has fully faded out: about where
/// its center crosses the screen edge.
const double kCarouselFadeOut = 0.6;

/// Smallest scale of a cube sliding out (or in) at the screen edge.
const double kCarouselEdgeScale = 0.78;

/// Opacity of the carousel cube at [offset] pages from the center: 1 in
/// the middle, 0 from [kCarouselFadeOut] on.
double carouselOpacity(double offset) =>
    1 - Curves.easeIn.transform((offset.abs() / kCarouselFadeOut).clamp(0, 1));

/// A cube on the carousel, shaped by its distance from the center: full
/// size and opacity in the middle; while it slides toward a screen edge it
/// shrinks a little and fades out completely right as it reaches the edge
/// (the incoming one does the reverse from the other edge).
class _FadeItem extends StatelessWidget {
  const _FadeItem({required this.offset, required this.child});

  /// Signed distance from the center in pages.
  final double offset;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = (offset.abs() / kCarouselFadeOut).clamp(0.0, 1.0);
    final opacity = carouselOpacity(offset);
    final scale = 1 - (1 - kCarouselEdgeScale) * Curves.easeOut.transform(t);
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: FractionallySizedBox(
          widthFactor: kCarouselCubeWidth,
          child: child,
        ),
      ),
    );
  }
}

/// Height kept free under the cube for the "Play in 3D" button.
const double _kPlayLane = 48;

/// The prominent "Play in 3D" button under the cube, gently breathing so
/// it reads as the way in.
class _PlayButton extends StatefulWidget {
  const _PlayButton({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_PlayButton> createState() => _PlayButtonState();
}

class _PlayButtonState extends State<_PlayButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final style = Theme.of(context).textTheme.titleSmall
        ?.copyWith(color: AppColors.onAccent, fontWeight: FontWeight.w800);
    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_pulse.value);
        return Transform.scale(
          scale: 1 + 0.045 * t,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentSecondary.withValues(
                    alpha: 0.25 + 0.3 * t,
                  ),
                  blurRadius: 10 + 10 * t,
                  spreadRadius: -2,
                ),
              ],
            ),
            child: child,
          ),
        );
      },
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          key: const ValueKey('carousel-play'),
          borderRadius: BorderRadius.circular(AppRadius.pill),
          onTap: widget.onTap,
          child: Ink(
            // A full 48 dp touch target.
            height: 48,
            padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 18, 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              gradient: const LinearGradient(
                colors: [AppColors.accentSecondary, AppColors.accent],
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.play_arrow_rounded,
                  size: 24,
                  color: AppColors.onAccent,
                ),
                const SizedBox(width: AppSpace.xxs),
                Flexible(
                  child: Text(
                    l10n.homePlay3d,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: style,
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

/// Whether the one-time "tap the cube" coach mark was already shown.
class HomeCoachSeen extends Notifier<bool> {
  static const key = 'home.coachTapSeen';

  @override
  bool build() => ref.watch(sharedPreferencesProvider).getBool(key) ?? false;

  Future<void> markSeen() async {
    if (state) return;
    state = true;
    await ref.read(sharedPreferencesProvider).setBool(key, true);
  }
}

final homeCoachSeenProvider = NotifierProvider<HomeCoachSeen, bool>(
  HomeCoachSeen.new,
);

/// The first-launch coach mark: a hand tapping the cube with a ripple, a
/// few times, then gone for good ([homeCoachSeenProvider]).
class _CoachHand extends StatefulWidget {
  const _CoachHand({required this.onDone});

  final VoidCallback onDone;

  @override
  State<_CoachHand> createState() => _CoachHandState();
}

class _CoachHandState extends State<_CoachHand>
    with SingleTickerProviderStateMixin {
  /// Number of taps shown, 1.4 s each.
  static const int _taps = 4;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400 * _taps),
  );

  @override
  void initState() {
    super.initState();
    _controller.forward().whenComplete(() {
      if (mounted) widget.onDone();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.homeTapToPlay,
      child: AnimatedBuilder(
        key: const ValueKey('home-coach-hand'),
        animation: _controller,
        builder: (context, _) {
          final total = _controller.value;
          // Fades in at the start and out at the end.
          final visible = (math.min(total, 1 - total) * 12).clamp(0.0, 1.0);
          final cycle = (total * _taps) % 1;
          // Presses down, then lifts, once per cycle.
          final press = math.sin(cycle * math.pi).clamp(0.0, 1.0);
          return Opacity(
            opacity: visible,
            child: SizedBox(
              width: 96,
              height: 96,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 20 + 60 * cycle,
                    height: 20 + 60 * cycle,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.textPrimary.withValues(
                          alpha: 0.7 * (1 - cycle),
                        ),
                        width: 2,
                      ),
                    ),
                  ),
                  Transform.translate(
                    offset: Offset(14, 22 - 8 * press),
                    child: Transform.scale(
                      scale: 1 - 0.12 * press,
                      child: const Icon(
                        Icons.touch_app_rounded,
                        size: 44,
                        color: AppColors.textPrimary,
                        shadows: [
                          Shadow(color: Colors.black54, blurRadius: 10),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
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
              // Small dots, each inside a 48 x 48 dp touch target.
              child: SizedBox(
                width: _kDotTarget,
                height: _kDotTarget,
                child: Center(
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
          ),
      ],
    );
  }
}

/// Touch target of each size dot under the carousel.
const double _kDotTarget = 48;

/// Short name of a cube size's level ("Classic", "Master"...).
String cubeLevelName(AppLocalizations l10n, int size) => switch (size) {
  2 => l10n.cubeLevel2,
  3 => l10n.cubeLevel3,
  4 => l10n.cubeLevel4,
  5 => l10n.cubeLevel5,
  _ => l10n.cubeLevel6,
};
