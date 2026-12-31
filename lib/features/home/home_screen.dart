import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/ui_kit.dart';
import 'cube_carousel.dart';
import 'home_actions.dart';
import 'language_sheet.dart';
import 'settings_sheet.dart';

/// The home screen, read from top to bottom like the way to a solved cube:
/// pick the size (labeled tiles over the endless cube carousel; a tap on the
/// cube opens the 3D Playground), then the one big Scan & Solve button.
/// Academy, Cool Patterns, Timer & Daily Challenge and Cube Secrets are
/// smaller, quieter cards under it.
/// Everything fits above the fold; very short screens scroll as a fallback.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return GlassBackground(
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: PageFrame(
            child: LayoutBuilder(
              builder: (context, constraints) {
                const padding = EdgeInsetsDirectional.fromSTEB(
                  AppSpace.gutter,
                  AppSpace.md,
                  AppSpace.gutter,
                  // The docked banner keeps its own gap below.
                  AppSpace.xs,
                );
                final top = [
                  const HomeHeader(),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: AppSpace.xs),
                    child: Text(
                      l10n.chooseCubeSize,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const CubeSizePicker(),
                  const SizedBox(height: AppSpace.xs),
                ];
                const actions = [
                  SizedBox(height: AppSpace.xs),
                  HomeScanButton(),
                  SizedBox(height: AppSpace.sm),
                  HomeActionGrid(),
                ];
                // Very short screens (landscape, split screen) scroll, and
                // so does a phone with a large system font, whose taller
                // cards would squeeze the cube.
                final textScale =
                    MediaQuery.textScalerOf(context).scale(16) / 16;
                // Burmese and Urdu stand much taller than other scripts.
                final language = Localizations.localeOf(context).languageCode;
                final tall = language == 'my' || language == 'ur' ? 70 : 0;
                if (constraints.maxHeight <
                    (_kMinFoldHeight + tall) * textScale.clamp(1.0, 2.0)) {
                  return SingleChildScrollView(
                    padding: padding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ...top,
                        const CubeCarousel(height: _kMinHeroHeight),
                        ...actions,
                      ],
                    ),
                  );
                }
                // Otherwise the hero takes whatever the header and the
                // action cards leave: no scrolling. It sits on the cards, so
                // any spare height goes above the cube, never between the
                // cube and Scan & Solve.
                return Padding(
                  padding: padding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ...top,
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, hero) => Align(
                            alignment: Alignment.bottomCenter,
                            // Never overflows: a hero shorter than the
                            // smallest carousel shrinks it a little.
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.bottomCenter,
                              child: SizedBox(
                                width: hero.maxWidth,
                                child: CubeCarousel(
                                  height: hero.maxHeight.clamp(120.0, 440.0),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      ...actions,
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Below this height the home screen scrolls instead of fitting the fold.
const double _kMinFoldHeight = 510;

/// Smallest comfortable hero (cube and stage) height.
const double _kMinHeroHeight = 200;

/// App title with the language and settings buttons.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            l10n.appTitle,
            style: Theme.of(context).textTheme.headlineMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: AppSpace.xs),
        const LanguageButton(),
        const SizedBox(width: AppSpace.xs),
        const SettingsButton(),
      ],
    );
  }
}
