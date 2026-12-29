import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'ad_config.dart';
import 'ad_service.dart';

/// A bottom adaptive banner slot.
///
/// Takes no space at all without an ad, so offline users, users without ad
/// consent, `DISABLE_ADS` builds and desktop builds never see an empty box
/// (test builds can ask for one: `SHOW_BANNER_PLACEHOLDER`).
/// Once loaded it takes exactly the banner's height (at most
/// `AdConfig.maxBannerHeight`), always below the content it is placed
/// under, never on top of it.
///
/// The slot does not add bottom system insets: wrap it in a `SafeArea`, or
/// use [DockedBanner].
class AppBannerAd extends ConsumerStatefulWidget {
  const AppBannerAd({super.key, this.gap = 0, this.reserve = false});

  /// Empty space above the banner that takes no touches, there only
  /// together with the banner.
  final double gap;

  /// Holds the room while the ad loads, so the buttons above do not move
  /// (and the ad does not slide under a finger) when it arrives. Without a
  /// fill the room is given back.
  final bool reserve;

  @override
  ConsumerState<AppBannerAd> createState() => _AppBannerAdState();
}

/// The banner docked at the bottom of a screen (`bottomNavigationBar`):
/// under all controls with a [gap] in between, above the system navigation.
class DockedBanner extends StatelessWidget {
  const DockedBanner({super.key, this.gap = 16});

  /// Distance kept to the content above, on top of that content's own
  /// bottom padding. Together they are at least 16 dp on every screen.
  final double gap;

  @override
  Widget build(BuildContext context) =>
      SafeArea(top: false, child: AppBannerAd(gap: gap, reserve: true));
}

class _AppBannerAdState extends ConsumerState<AppBannerAd> {
  BannerSlot? _slot;
  int? _requestedWidth;
  bool _loading = false;

  /// The first request is over (with or without an ad).
  bool _answered = false;

  @override
  void dispose() {
    _slot?.dispose();
    super.dispose();
  }

  Future<void> _load(int width) async {
    if (_loading || width == _requestedWidth) return;
    _loading = true;
    _requestedWidth = width;
    BannerSlot? slot;
    try {
      slot = await ref.read(adServiceProvider).loadBanner(width);
    } catch (_) {
      slot = null;
    }
    _loading = false;
    if (!mounted) {
      slot?.dispose();
      return;
    }
    setState(() {
      _slot?.dispose();
      _slot = slot;
      _answered = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (ref.watch(bannerPlaceholderProvider)) {
      return _BannerFrame(
        gap: widget.gap,
        height: AdConfig.anchoredBannerHeight(MediaQuery.sizeOf(context)),
        child: const _BannerPlaceholder(
          key: ValueKey('app-banner-placeholder'),
        ),
      );
    }
    if (ref.watch(adsTestingBypassProvider)) return const SizedBox.shrink();
    final canRequestAds = ref.watch(adsProvider.select((c) => c.canRequestAds));
    if (!canRequestAds) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth.truncate()
            : MediaQuery.sizeOf(context).width.truncate();
        if (width != _requestedWidth) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _load(width);
          });
        }
        final slot = _slot;
        final waiting = slot == null && widget.reserve && !_answered;
        if (slot == null && !waiting) {
          return const SizedBox(width: double.infinity);
        }
        return _BannerFrame(
          key: const ValueKey('app-banner-frame'),
          gap: widget.gap,
          height: slot?.height ?? AdConfig.maxBannerHeight,
          child: SizedBox.expand(
            key: ValueKey(waiting ? 'app-banner-room' : 'app-banner-ad'),
            child: slot == null ? null : Center(child: slot.build()),
          ),
        );
      },
    );
  }
}

/// The banner's box under a [gap] that takes no touches.
class _BannerFrame extends StatelessWidget {
  const _BannerFrame({
    super.key,
    required this.gap,
    required this.height,
    required this.child,
  });

  final double gap;
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (gap > 0)
        SizedBox(
          key: const ValueKey('app-banner-gap'),
          width: double.infinity,
          height: gap,
          // A line tells the app and the ad apart.
          child: const Align(
            alignment: Alignment.bottomCenter,
            child: Divider(height: 1, color: AppColors.glassBorder),
          ),
        ),
      SizedBox(width: double.infinity, height: height, child: child),
    ],
  );
}

/// Stands in for a banner in test builds. The label is for testers and is
/// never part of a release, so it is not translated.
class _BannerPlaceholder extends StatelessWidget {
  const _BannerPlaceholder({super.key});

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Center(
        child: Text(
          'Ad Banner Placeholder',
          textDirection: TextDirection.ltr,
          textScaler: TextScaler.noScaling,
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: AppColors.textTertiary),
        ),
      ),
    ),
  );
}
