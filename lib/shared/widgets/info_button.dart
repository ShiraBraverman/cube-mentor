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

/// A "?" on its own line (at the end side) that reveals [text], a longer
/// how-to, right under it: the screen stays clean, the help one tap away.
class InfoHint extends StatefulWidget {
  const InfoHint({
    super.key,
    required this.text,
    this.color = AppColors.accent,
  });

  final String text;
  final Color color;

  @override
  State<InfoHint> createState() => _InfoHintState();
}

class _InfoHintState extends State<InfoHint> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: InfoToggleButton(
            key: const ValueKey('info-hint-toggle'),
            open: _open,
            color: widget.color,
            onTap: () => setState(() => _open = !_open),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 180),
          alignment: Alignment.topCenter,
          child: _open
              ? Text(
                  widget.text,
                  key: const ValueKey('info-hint-text'),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.textSecondary),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
