import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ads/app_banner_ad.dart';
import '../../core/ads/free_entries.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/ui_kit.dart';
import '../../shared/widgets/info_button.dart';
import '../home/home_controller.dart';
import '../solver_3d/widgets/cube_preview.dart';
import 'pattern_preview_screen.dart';
import 'patterns.dart';

/// Gallery of classic patterns, one page per cube size: tap a size chip
/// (it says how many patterns the size has) or swipe sideways anywhere to
/// switch. Opening one plays it on the 3D cube step by step (follow along
/// on a real cube), and the Solve button brings it back to normal.
///
/// No padlocks: every pattern looks open. Tapping one opens its large 3D
/// preview ([PatternPreviewScreen]) right away.
class PatternsScreen extends ConsumerStatefulWidget {
  /// Opens on [initialSize]: the size selected on the home screen, or the
  /// 3x3 (the size most people own) by default.
  const PatternsScreen({super.key, this.initialSize = 3});

  final int initialSize;

  @override
  ConsumerState<PatternsScreen> createState() => _PatternsScreenState();
}

class _PatternsScreenState extends ConsumerState<PatternsScreen> {
  static const _pageDuration = Duration(milliseconds: 300);

  late int _page = max(0, kCubeSizes.indexOf(widget.initialSize));
  late final PageController _pages = PageController(initialPage: _page);

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  /// How the library works is open (behind the "?").
  bool _info = false;

  void _goTo(int page) {
    if (page < 0 || page >= kCubeSizes.length) return;
    setState(() => _page = page);
    _pages.animateToPage(
      page,
      duration: _pageDuration,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return GlassBackground(
      child: Scaffold(
        // How the library works hides behind the "?".
        appBar: AppBar(
          title: Text(l10n.patternsTitle),
          actions: [
            InfoToggleButton(
              key: const ValueKey('patterns-info'),
              open: _info,
              onTap: () => setState(() => _info = !_info),
            ),
            const SizedBox(width: AppSpace.xs),
          ],
        ),
        bottomNavigationBar: const DockedBanner(),
        body: SafeArea(
          top: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // The header swipes too, so a sideways swipe anywhere on
                  // the screen changes the size.
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onHorizontalDragEnd: (details) {
                      final v = details.primaryVelocity ?? 0;
                      if (v.abs() < 200) return;
                      // Swiping toward the reading start shows the next size.
                      final forward = rtl ? v > 0 : v < 0;
                      _goTo(_page + (forward ? 1 : -1));
                    },
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        AppSpace.gutter,
                        0,
                        AppSpace.gutter,
                        AppSpace.xs,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (_info) ...[
                            Text(
                              l10n.patternsHint,
                              key: const ValueKey('patterns-hint'),
                              style: textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: AppSpace.xs),
                          ],
                          // One compact row of five equal chips (size over
                          // pattern count) that fits a 360 dp phone, so the
                          // patterns start right below it.
                          Row(
                            key: const ValueKey('patterns-sizes'),
                            children: [
                              for (final (i, size) in kCubeSizes.indexed) ...[
                                if (i > 0) const SizedBox(width: AppSpace.xxs),
                                Expanded(
                                  child: _SizeChip(
                                    size: size,
                                    selected: i == _page,
                                    onSelected: () => _goTo(i),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      key: const ValueKey('patterns-pages'),
                      controller: _pages,
                      itemCount: kCubeSizes.length,
                      onPageChanged: (page) => setState(() => _page = page),
                      itemBuilder: (context, i) =>
                          _PatternGrid(size: kCubeSizes[i]),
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

/// A size chip: the size in bold over a small grid icon and its number of
/// patterns (spelled out in the tooltip and for screen readers).
class _SizeChip extends StatelessWidget {
  const _SizeChip({
    required this.size,
    required this.selected,
    required this.onSelected,
  });

  final int size;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final count = patternsFor(size).length;
    final color = selected ? AppColors.textPrimary : AppColors.textSecondary;
    return Tooltip(
      message: l10n.patternsSizeChip(l10n.cubeSizeLabel(size), count),
      excludeFromSemantics: true,
      child: Semantics(
        label: l10n.patternsSizeChip(l10n.cubeSizeLabel(size), count),
        excludeSemantics: true,
        selected: selected,
        button: true,
        child: ChoiceChip(
          key: ValueKey('patterns-size-$size'),
          showCheckmark: false,
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.symmetric(vertical: 2),
          labelPadding: EdgeInsets.zero,
          selected: selected,
          onSelected: (_) => onSelected(),
          label: SizedBox(
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.cubeSizeLabel(size),
                    style: textTheme.labelLarge?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.grid_view_rounded, size: 11, color: color),
                      const SizedBox(width: 3),
                      Text(
                        '$count',
                        key: ValueKey('patterns-size-$size-count'),
                        style: textTheme.labelSmall?.copyWith(color: color),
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
  }
}

/// The patterns of one cube size, most striking first.
class _PatternGrid extends ConsumerWidget {
  const _PatternGrid({required this.size});

  final int size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final patterns = patternsFor(size);
    return CustomScrollView(
      key: PageStorageKey('patterns-grid-$size'),
      slivers: [
        SliverPadding(
          padding: kPagePadding,
          sliver: SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              mainAxisSpacing: AppSpace.sm,
              crossAxisSpacing: AppSpace.sm,
              childAspectRatio: 0.82,
            ),
            itemCount: patterns.length,
            itemBuilder: (context, i) {
              return _PatternCard(pattern: patterns[i], size: size, index: i);
            },
          ),
        ),
      ],
    );
  }
}

class _PatternCard extends ConsumerWidget {
  const _PatternCard({
    required this.pattern,
    required this.size,
    required this.index,
  });

  final CubePattern pattern;
  final int size;

  /// Position on the size page.
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final moves = pattern.movesFor(size);
    final name = patternName(l10n, pattern.id);
    final subtitle = patternSubtitle(l10n, pattern.id);
    return GlassCard(
      key: ValueKey('pattern-${pattern.id}'),
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.sm,
        AppSpace.sm,
        AppSpace.sm,
        AppSpace.md,
      ),
      onTap: () async {
        // The shared silent free-entry cycle (may play an interstitial).
        await passFreeEntry(context, ref, item: 'pattern:${pattern.id}:$size');
        if (!context.mounted) return;
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => PatternPreviewScreen(
              pattern: pattern,
              size: size,
              index: index,
            ),
          ),
        );
      },
      child: Column(
        children: [
          Expanded(
            // Gently turning while browsing (still with reduced motion).
            child: CubePreview(
              size: size,
              cube: pattern.stateFor(size),
              spin: !MediaQuery.disableAnimationsOf(context),
            ),
          ),
          const SizedBox(height: AppSpace.xs),
          Text(
            name,
            style: textTheme.titleSmall,
            textAlign: TextAlign.center,
            // Long names ("Cubo dentro de cubo dentro de cubo") need a
            // third line on a 360 dp phone in some languages.
            maxLines: subtitle == null ? 3 : 1,
            overflow: TextOverflow.ellipsis,
          ),
          // Jargon names get a plain-language line (e.g. Superflip).
          if (subtitle != null)
            Text(
              subtitle,
              key: ValueKey('pattern-${pattern.id}-subtitle'),
              style: textTheme.labelSmall?.copyWith(color: AppColors.gold),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          Text(
            l10n.solveSummary(moves.length),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
