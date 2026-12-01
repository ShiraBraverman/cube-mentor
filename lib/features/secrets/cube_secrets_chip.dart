import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/secrets/cube_secrets.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/glass.dart';
import '../../shared/widgets/game_glyphs.dart';
import 'cube_secrets_screen.dart';

/// The home screen's entry to the Cube Secrets album: a compact glass chip
/// with the painted bulb, "Cube Secrets" and how many were discovered so
/// far (never out of how many).
class CubeSecretsChip extends ConsumerWidget {
  const CubeSecretsChip({super.key});

  /// Widest the chip gets, so the section title beside it keeps its room.
  static const double maxWidth = 168;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final unlocked = ref.watch(cubeSecretsProvider.select((s) => s.unlocked));
    final title = l10n.cubeSecretsTitle;
    final count = l10n.cubeSecretsDiscovered(unlocked);
    return Semantics(
      button: true,
      label: '$title, $count',
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxWidth),
        child: GlassCard(
          key: const ValueKey('home-cube-secrets'),
          selected: true,
          accent: AppColors.gold,
          borderRadius: AppRadius.pill,
          blur: 12,
          padding: const EdgeInsetsDirectional.fromSTEB(6, 4, 14, 4),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const CubeSecretsScreen()),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const GameGlyph(Glyph.bulb, size: 28),
              const SizedBox(width: 6),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.gold,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      count,
                      key: const ValueKey('home-cube-secrets-count'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
