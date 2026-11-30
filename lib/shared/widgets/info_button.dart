import 'package:material_ui/material_ui.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';

/// A small round "?" that opens (and closes) the longer explanation behind
/// it, so screens stay short and game-like and the details are one tap
/// away. Lit while [open].
class InfoToggleButton extends StatelessWidget {
  const InfoToggleButton({
    super.key,
    required this.open,
    required this.onTap,
    this.color = AppColors.accent,
  });

  final bool open;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      button: true,
      expanded: open,
      label: l10n.infoMore,
      excludeSemantics: true,
      child: Tooltip(
        message: l10n.infoMore,
        child: InkResponse(
          onTap: onTap,
          radius: 24,
          child: SizedBox.square(
            dimension: 44,
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: open ? color : color.withValues(alpha: 0.14),
                  border: Border.all(color: color.withValues(alpha: 0.7)),
                ),
                child: Text(
                  '?',
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    color: open ? AppColors.onAccent : color,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    height: 1,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
