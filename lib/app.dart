import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/app_delegates.dart';
import 'core/l10n/generated/app_localizations.dart';
import 'core/settings/app_settings.dart';
import 'core/settings/locale_controller.dart';
import 'core/settings/onboarding.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/sticker_palette.dart';
import 'features/home/onboarding_screen.dart';
import 'features/home/root_shell.dart';
import 'features/secrets/secret_reveal_sheet.dart';

/// The app's root navigator: the "Secret Unlocked!" sheet opens on it after
/// any ad, whichever screen is on top.
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

/// Largest system font scale the app follows (Android's "Largest" font).
const double kMaxTextScale = 1.3;

/// Root widget. Locale changes rebuild [MaterialApp], which flips text
/// direction automatically (Hebrew, Arabic and Urdu -> RTL).
class CubeMentorApp extends ConsumerWidget {
  const CubeMentorApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    // Extra line height for tall scripts (Arabic, Hebrew, Bengali, Hindi,
    // Vietnamese, Thai, Lao and, most of all, Urdu and Burmese).
    final theme = AppTheme.dark(languageCode: locale.languageCode);
    final colorScheme = ref.watch(cubeColorSchemeProvider);
    // The three-page intro on first launch only; then the home screen.
    final onboarded = ref.watch(onboardingSeenProvider);
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      navigatorKey: rootNavigatorKey,
      debugShowCheckedModeBanner: false,
      theme: theme,
      darkTheme: theme,
      themeMode: ThemeMode.dark,
      locale: locale,
      supportedLocales: kSupportedLocales,
      localizationsDelegates: kAppLocalizationsDelegates,
      // Every route, sheet and dialog paints stickers in the user's scheme;
      // a new cube secret revealed by an ad pops up over any screen.
      // The system font size is honored up to [kMaxTextScale], the size
      // every screen is verified at in all languages; larger settings stop
      // there instead of breaking the cube and lesson layouts.
      builder: (context, child) => MediaQuery.withClampedTextScaling(
        maxScaleFactor: kMaxTextScale,
        child: StickerPalette(
          scheme: colorScheme,
          child: SecretRevealHost(
            navigatorKey: rootNavigatorKey,
            child: child!,
          ),
        ),
      ),
      home: onboarded ? const RootShell() : const OnboardingScreen(),
    );
  }
}
