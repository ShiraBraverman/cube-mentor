import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../core/theme/ui_kit.dart';
import '../secrets/cube_secrets_chip.dart';
import 'cube_carousel.dart';
import 'home_actions.dart';
import 'language_sheet.dart';
import 'settings_sheet.dart';

/// The home screen: the endless cube carousel as the hero size selector
/// (a tap on the cube opens the 3D Playground) with the Cube Secrets chip
/// in its top corner, and, right below it, four
/// action cards (Scan & Solve, Academy, Cool Patterns, Timer & Daily
/// Challenge) opening on the selected size.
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
                  AppSpace.md,
                );
                final top = [
                  const HomeHeader(),
                  SectionHeader(title: l10n.chooseCubeSize, top: AppSpace.sm),
                ];
                const actions = [
                  SizedBox(height: AppSpace.xs),
                  HomeActionGrid(),
                ];
                // Very short screens (landscape, split screen) scroll, and
                // so does a phone with a large system font, whose taller
                // cards would squeeze the cube.
                final textScale =
                    MediaQuery.textScalerOf(context).scale(16) / 16;
                if (constraints.maxHeight <
                    _kMinFoldHeight * textScale.clamp(1.0, 2.0)) {
                  return SingleChildScrollView(
                    padding: padding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ...top,
                        const Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: CubeSecretsChip(),
                        ),
                        const CubeCarousel(height: _kMinHeroHeight),
                        ...actions,
                      ],
                    ),
                  );
                }
                // Otherwise the hero takes whatever the header and the
                // action cards leave: no scrolling. It sits on the cards, so
                // any spare height goes above the cube, never between the
                // dots and the cards.
                return Padding(
                  padding: padding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ...top,
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, hero) => Stack(
                            children: [
                              Align(
                                alignment: Alignment.bottomCenter,
                                // Never overflows: a hero shorter than the
                                // smallest carousel shrinks it a little.
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.bottomCenter,
                                  child: SizedBox(
                                    width: hero.maxWidth,
                                    child: CubeCarousel(
                                      height:
                                          (hero.maxHeight - _kCarouselChrome)
                                              .clamp(100.0, 440.0),
                                    ),
                                  ),
                                ),
                              ),
                              // The Cube Secrets album entry floats in the
                              // hero's top corner: it costs the fold no height.
                              const PositionedDirectional(
                                top: 0,
                                end: 0,
                                child: CubeSecretsChip(),
                              ),
                            ],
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
const double _kMinFoldHeight = 600;

/// Smallest comfortable hero (cube and stage) height.
const double _kMinHeroHeight = 200;

/// Height the carousel adds below its hero: the dots row (48 dp touch
/// targets).
const double _kCarouselChrome = 48;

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
