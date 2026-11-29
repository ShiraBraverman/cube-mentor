import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';

/// One cubing word explained in plain language, with a picture-like icon.
typedef GlossaryEntry = ({IconData icon, String text});

/// Plain-language explanations of the jargon lesson [id] uses, shown as
/// small subtitles for beginners and kids; empty when it needs none.
List<GlossaryEntry> lessonGlossary(AppLocalizations l10n, String id) =>
    switch (id) {
      'cross' => [
        (icon: Icons.local_florist_rounded, text: l10n.glossaryDaisy),
        (icon: Icons.spa_rounded, text: l10n.glossaryPetal),
      ],
      _ => const [],
    };

/// The plain-language glossary of lesson [lessonId] as small icon rows;
/// nothing when the lesson uses no jargon.
class GlossaryNote extends StatelessWidget {
  const GlossaryNote({super.key, required this.lessonId, this.compact = false});

  final String lessonId;

  /// Smaller text (big-cube lesson cards).
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final entries = lessonGlossary(AppLocalizations.of(context), lessonId);
    if (entries.isEmpty) return const SizedBox.shrink();
    final textTheme = Theme.of(context).textTheme;
    final style = (compact ? textTheme.bodySmall : textTheme.bodyMedium)
        ?.copyWith(color: AppColors.textSecondary);
    return Column(
      key: const ValueKey('lesson-glossary'),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final entry in entries)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 1, end: 8),
                  child: Icon(entry.icon, size: 18, color: AppColors.gold),
                ),
                Expanded(child: Text(entry.text, style: style)),
              ],
            ),
          ),
      ],
    );
  }
}
