import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/feedback/feedback_service.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/secrets/cube_secrets.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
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
import '../secrets/cube_secrets_screen.dart';
import '../train/train_screen.dart';
import 'cube_carousel.dart';
import 'home_controller.dart';

/// The one big button of the home screen: Scan & Solve, the full width under
/// the cube, with the picked size on it. On the first launch a hand taps it
/// ([CoachHand]).
class HomeScanButton extends ConsumerWidget {
  const HomeScanButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final size = ref.watch(selectedCubeSizeProvider);
    final sizeLabel = l10n.cubeSizeLabel(size);
    final radius = BorderRadius.circular(AppRadius.lg);
    void dismissCoach() => ref.read(homeCoachSeenProvider.notifier).markSeen();
    return Semantics(
      button: true,
      label: '${l10n.modeScanSolve}, $sizeLabel, ${l10n.onboardingScanBody}',
      excludeSemantics: true,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: const LinearGradient(
                colors: [AppColors.accentSecondary, AppColors.accent],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentSecondary.withValues(alpha: 0.35),
                  blurRadius: 20,
                  spreadRadius: -4,
                ),
              ],
            ),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                key: const ValueKey('home-scan-solve'),
                borderRadius: radius,
                onTap: () {
                  playFeedback(context, FeedbackCue.tap);
                  dismissCoach();
                  openScanSolve(context, size);
                },
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    AppSpace.sm,
                    AppSpace.xs,
                    AppSpace.sm,
                    AppSpace.xs,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.onAccent.withValues(alpha: 0.82),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const AnimatedScannerCubeIcon(),
                      ),
                      const SizedBox(width: AppSpace.sm),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                l10n.modeScanSolve,
                                maxLines: 1,
                                style: textTheme.titleLarge?.copyWith(
                                  color: AppColors.onAccent,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            Text(
                              l10n.onboardingScanBody,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall?.copyWith(
                                color: AppColors.onAccent,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpace.xs),
                      Container(
                        key: const ValueKey('home-scan-size'),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.onAccent.withValues(alpha: 0.82),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Text(
                          sizeLabel,
                          textDirection: TextDirection.ltr,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (!ref.watch(homeCoachSeenProvider))
            // Beside the words, over the size: never hides what to tap.
            PositionedDirectional(
              end: 0,
              top: -8,
              bottom: -28,
              child: IgnorePointer(
                child: Center(child: CoachHand(onDone: dismissCoach)),
              ),
            ),
        ],
      ),
    );
  }
}

/// The other experiences as a compact 2x2 grid of glass cards: Academy, Cool
/// Patterns, Timer & Daily Challenge and Cube Secrets, all the same size and
/// quieter than [HomeScanButton]. The lesson count, the daily streak and the
/// discovered secrets stand under the titles; the other cards are a title and
/// a picture.
class HomeActionGrid extends ConsumerWidget {
  const HomeActionGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final size = ref.watch(selectedCubeSizeProvider);
    final academy = ref.watch(academyProgressProvider);
    final streak = ref.watch(dailyProvider.select((d) => d.streak));
    final secrets = ref.watch(cubeSecretsProvider.select((s) => s.unlocked));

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
          const SizedBox(width: AppSpace.xs),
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
              key: const ValueKey('home-academy'),
              icon: const AnimatedAcademyCubeIcon(),
              title: l10n.homeAcademy,
              subtitle: l10n.homeAcademyCount(
                academy.completedCount,
                kLessons.length,
              ),
              subtitleKey: const ValueKey('home-academy-progress'),
              // "0 / 30" reads left to right in every language.
              subtitleDirection: TextDirection.ltr,
              semanticSubtitle: l10n.homeAcademyProgress(
                academy.completedCount,
                kLessons.length,
              ),
              accent: AppColors.gold,
              onTap: () => open(AcademyScreen(initialSize: size)),
            ),
            HomeActionCard(
              key: const ValueKey('home-patterns'),
              icon: const AnimatedPatternCubeIcon(),
              title: l10n.homePatterns,
              accent: AppColors.accentSecondary,
              onTap: () => open(PatternsScreen(initialSize: size)),
            ),
          ),
          const SizedBox(height: AppSpace.xs),
          row(
            HomeActionCard(
              key: const ValueKey('home-practice'),
              icon: const AnimatedTimerCubeIcon(),
              title: l10n.homePractice,
              subtitle: streak > 0 ? l10n.homeDailyStreak(streak) : null,
              subtitleKey: const ValueKey('home-daily-streak'),
              // The streak reads "<flame> 4 days"; the flame is a painted
              // glyph so it renders the same on every device.
              subtitleGlyph: streak > 0 ? Glyph.flame : null,
              accent: AppColors.danger,
              onTap: () => open(TrainScreen(size: size)),
            ),
            HomeActionCard(
              key: const ValueKey('home-cube-secrets'),
              icon: const GameGlyph(Glyph.bulb, size: 28),
              title: l10n.cubeSecretsTitle,
              // How many so far, never out of how many.
              subtitle: l10n.cubeSecretsDiscovered(secrets),
              subtitleKey: const ValueKey('home-cube-secrets-count'),
              accent: AppColors.gold,
              onTap: () => open(const CubeSecretsScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

/// One secondary home action: animated mini-cube icon on an accent tile and,
/// beside it, a short title (up to three lines) with an optional status line.
class HomeActionCard extends StatelessWidget {
  const HomeActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.accent,
    required this.onTap,
    this.subtitle,
    this.subtitleKey,
    this.subtitleGlyph,
    this.subtitleDirection,
    this.semanticSubtitle,
  });

  final Widget icon;
  final String title;

  /// A short description or status line under the title.
  final String? subtitle;
  final Key? subtitleKey;

  /// Small painted emblem before [subtitle], e.g. the streak flame.
  final Glyph? subtitleGlyph;

  /// Reading direction of [subtitle]; the app's own by default.
  final TextDirection? subtitleDirection;

  /// Spoken in place of [subtitle] by screen readers.
  final String? semanticSubtitle;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final language = Localizations.localeOf(context).languageCode;
    final tall = AppTheme.minLineHeightFor(language) != null;
    return Semantics(
      button: true,
      label: [title, ?(semanticSubtitle ?? subtitle)].join(', '),
      excludeSemantics: true,
      child: GlassCard(
        onTap: onTap,
        accent: accent,
        padding: const EdgeInsets.all(AppSpace.xs),
        child: Row(
          children: [
            CubeIconTile(accent: accent, size: 40, child: icon),
            const SizedBox(width: AppSpace.xs),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    // Long words ("Tages-Challenge") need the third one.
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      // Tall scripts keep the line height they need.
                      height: tall ? null : 1.2,
                    ),
                  ),
                  if (subtitle case final line?)
                    Row(
                      children: [
                        if (subtitleGlyph case final glyph?) ...[
                          GameGlyph(glyph, size: 14, color: accent),
                          const SizedBox(width: 2),
                        ],
                        Flexible(
                          child: Text(
                            line,
                            key: subtitleKey,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textDirection: subtitleDirection,
                            style: textTheme.labelSmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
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
