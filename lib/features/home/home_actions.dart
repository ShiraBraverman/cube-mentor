import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/ui_kit.dart';
import '../../shared/widgets/cube_icons/cube_icons.dart';
import '../../shared/widgets/game_glyphs.dart';
import '../academy/academy_screen.dart';
import '../academy/model/academy_progress.dart';
import '../academy/model/lesson_catalog.dart';
import '../daily/daily_controller.dart';
import '../patterns/patterns_screen.dart';
import '../scanner/camera/camera_scan_view.dart';
import '../scanner/scanner_screen.dart';
import '../train/train_screen.dart';
import 'home_controller.dart';

/// The four core experiences as a balanced 2x2 grid of glass cards, each
/// opening on the cube size selected in the carousel above (which already
/// shows that size, so the cards carry no size badge). Each card has a short
/// line under its title; the Academy card shows its lesson count and the
/// Timer & Daily Challenge card the daily streak with a fixed 3x3 badge
/// (the daily challenge is always a 3x3).
class HomeActionGrid extends ConsumerWidget {
  const HomeActionGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final size = ref.watch(selectedCubeSizeProvider);
    final academy = ref.watch(academyProgressProvider);
    final streak = ref.watch(dailyProvider.select((d) => d.streak));

    void open(Widget screen) =>
        Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => screen));

    // Equal flex rows inside one IntrinsicHeight: both rows take the
    // height of the tallest card, so all four cards are the same size
    // whatever the length of the titles in the current language.
    Widget row(Widget a, Widget b) => Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: a),
          const SizedBox(width: AppSpace.sm),
          Expanded(child: b),
        ],
      ),
    );

    return IntrinsicHeight(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          row(
            HomeActionCard(
              key: const ValueKey('home-scan-solve'),
              icon: const AnimatedScannerCubeIcon(),
              title: l10n.modeScanSolve,
              subtitle: l10n.homeScanSolveDesc,
              accent: AppColors.accent,
              // The hero action: accent border, tint and glow draw the eye.
              primary: true,
              onTap: () => openScanSolve(context, size),
            ),
            HomeActionCard(
              key: const ValueKey('home-academy'),
              icon: const AnimatedAcademyCubeIcon(),
              title: l10n.homeAcademy,
              subtitle: l10n.homeAcademyDesc,
              badge: l10n.homeAcademyCount(
                academy.completedCount,
                kLessons.length,
              ),
              badgeKey: const ValueKey('home-academy-progress'),
              semanticBadge: l10n.homeAcademyProgress(
                academy.completedCount,
                kLessons.length,
              ),
              accent: AppColors.gold,
              onTap: () => open(AcademyScreen(initialSize: size)),
            ),
          ),
          const SizedBox(height: AppSpace.sm),
          row(
            HomeActionCard(
              key: const ValueKey('home-patterns'),
              icon: const AnimatedPatternCubeIcon(),
              title: l10n.homePatterns,
              subtitle: l10n.homePatternsDesc,
              accent: AppColors.accentSecondary,
              onTap: () => open(PatternsScreen(initialSize: size)),
            ),
            HomeActionCard(
              key: const ValueKey('home-practice'),
              icon: const AnimatedTimerCubeIcon(),
              title: l10n.homePractice,
              subtitle: streak > 0
                  ? l10n.homeDailyStreak(streak)
                  : l10n.homeDailyAwaits,
              subtitleKey: const ValueKey('home-daily-streak'),
              subtitleColor: AppColors.danger,
              // The streak reads "<flame> 4 days"; the flame is a painted
              // glyph so it renders the same on every device.
              subtitleGlyph: streak > 0 ? Glyph.flame : null,
              badge: l10n.cubeSizeLabel(kDailySize),
              accent: AppColors.danger,
              onTap: () => open(TrainScreen(size: size)),
            ),
          ),
        ],
      ),
    );
  }
}

/// One home action: animated mini-cube icon on an accent tile, an optional
/// badge beside it, a short title (up to two lines) and a short line under
/// it.
class HomeActionCard extends StatelessWidget {
  const HomeActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.accent,
    required this.onTap,
    this.subtitle,
    this.subtitleKey,
    this.subtitleColor,
    this.subtitleGlyph,
    this.badge,
    this.badgeKey,
    this.semanticBadge,
    this.primary = false,
  });

  final Widget icon;
  final String title;

  /// A short description or status line under the title.
  final String? subtitle;
  final Key? subtitleKey;

  /// Color of [subtitle]; secondary text by default.
  final Color? subtitleColor;

  /// Small painted emblem before [subtitle], e.g. the streak flame.
  final Glyph? subtitleGlyph;

  /// A small pill beside the icon, e.g. "3×3" or the lesson count.
  final String? badge;
  final Key? badgeKey;

  /// Spoken in place of [badge] by screen readers.
  final String? semanticBadge;
  final Color accent;

  /// Null disables the card (dimmed).
  final VoidCallback? onTap;

  /// Highlights the card as the screen's main action.
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: [title, ?subtitle, ?(semanticBadge ?? badge)].join(', '),
      excludeSemantics: true,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: onTap == null ? 0.45 : 1,
        child: GlassCard(
          onTap: onTap,
          selected: primary,
          accent: accent,
          borderRadius: AppRadius.lg,
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpace.sm,
            AppSpace.sm,
            AppSpace.sm,
            AppSpace.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CubeIconTile(
                    accent: accent,
                    size: 44,
                    glow: true,
                    child: icon,
                  ),
                  if (badge case final label?) ...[
                    const SizedBox(width: AppSpace.xs),
                    Flexible(
                      child: _SizeBadge(
                        key: badgeKey,
                        label: label,
                        color: accent,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSpace.xs),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (subtitle case final line?) ...[
                const SizedBox(height: 2),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (subtitleGlyph case final glyph?) ...[
                      GameGlyph(
                        glyph,
                        size: 16,
                        color: subtitleColor ?? AppColors.textSecondary,
                      ),
                      const SizedBox(width: 2),
                    ],
                    Flexible(
                      child: Text(
                        line,
                        key: subtitleKey,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall?.copyWith(
                          color: subtitleColor ?? AppColors.textSecondary,
                          fontWeight: subtitleColor == null
                              ? FontWeight.w500
                              : FontWeight.w700,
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
    );
  }
}

/// Small pill with a size or a count. Unlike `AppPill` it has no layout
/// builder, so the grid rows can size the cards to the taller one.
class _SizeBadge extends StatelessWidget {
  const _SizeBadge({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        color: color.withValues(alpha: 0.14),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        // Digits and the times sign read left to right in every language.
        textDirection: TextDirection.ltr,
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: color, fontWeight: FontWeight.w800),
      ),
    );
  }
}

/// Scan & Solve from the home screen: straight into the camera scanner
/// (manual color entry is one tap away inside it). Only a device without a
/// usable camera gets the [showScanSolveSheet] picker instead.
void openScanSolve(BuildContext context, int size) {
  if (CameraScanView.supported) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => ScannerScreen(size: size)));
  } else {
    showScanSolveSheet(context, size);
  }
}

/// Asks how to start solving a [size] cube: scan the real one with the
/// camera or enter its colors by hand. (The 3D cube opens from a tap on
/// the home carousel.)
Future<void> showScanSolveSheet(BuildContext context, int size) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ScanSolveSheet(size: size),
    );

/// Content of [showScanSolveSheet]: two big choices for the [size] cube.
class ScanSolveSheet extends StatelessWidget {
  const ScanSolveSheet({super.key, required this.size});

  final int size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final navigator = Navigator.of(context);

    void go(Widget screen) {
      // Close the sheet, then open the screen from the home route.
      navigator
        ..pop()
        ..push(MaterialPageRoute<void>(builder: (_) => screen));
    }

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.85,
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 12),
          child: GlassCard(
            key: const ValueKey('scan-solve-sheet'),
            blur: 28,
            borderRadius: AppRadius.lg,
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpace.gutter,
              AppSpace.gutter,
              AppSpace.gutter,
              AppSpace.gutter,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.modeScanSolve,
                          style: textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(width: AppSpace.xs),
                      AppPill(
                        label: l10n.cubeSizeLabel(size),
                        color: AppColors.accent,
                        icon: Icons.view_in_ar_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpace.xxs),
                  Text(
                    l10n.scanChoiceSubtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpace.md),
                  _ChoiceTile(
                    key: const ValueKey('scan-choice-camera'),
                    icon: const AnimatedScannerCubeIcon(),
                    accent: AppColors.accent,
                    title: l10n.scanChoiceCamera,
                    description: l10n.scanChoiceCameraDesc,
                    onTap: () => go(ScannerScreen(size: size)),
                  ),
                  const SizedBox(height: AppSpace.sm),
                  _ChoiceTile(
                    key: const ValueKey('scan-choice-manual'),
                    icon: const Icon(
                      Icons.edit_rounded,
                      color: AppColors.gold,
                      size: 26,
                    ),
                    accent: AppColors.gold,
                    title: l10n.scanChoiceManual,
                    description: l10n.scanChoiceManualDesc,
                    onTap: () =>
                        go(ScannerScreen(size: size, startManual: true)),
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

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    super.key,
    required this.icon,
    required this.accent,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final Widget icon;
  final Color accent;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.md,
        AppSpace.md,
        AppSpace.sm,
        AppSpace.md,
      ),
      child: Row(
        children: [
          CubeIconTile(accent: accent, size: 52, glow: true, child: icon),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // One line in every language: long titles shrink a little
                // instead of wrapping.
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(title, maxLines: 1, style: textTheme.titleMedium),
                ),
                const SizedBox(height: 2),
                Text(description, style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: AppSpace.xs),
          // Mirrors automatically in RTL (matchTextDirection).
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.textTertiary,
          ),
        ],
      ),
    );
  }
}
