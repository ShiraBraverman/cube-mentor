import 'package:material_ui/material_ui.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/game_glyphs.dart';
import '../daily/daily_screen.dart';
import '../timer/timer_screen.dart';

/// The Timer & Daily Challenge hub opened from the home screen. It opens
/// straight on today's Daily Challenge (the streak), with a segmented
/// switch under the title to flip to the Speed Timer (on the cube [size]
/// selected at home) and back.
class TrainScreen extends StatefulWidget {
  const TrainScreen({super.key, this.size = 3, this.startOnTimer = false});

  /// Cube size the speed timer opens on.
  final int size;

  /// Opens on the Speed Timer instead of the Daily Challenge.
  final bool startOnTimer;

  @override
  State<TrainScreen> createState() => _TrainScreenState();
}

class _TrainScreenState extends State<TrainScreen> {
  late bool _timer = widget.startOnTimer;

  @override
  Widget build(BuildContext context) {
    final switcher = TrainSwitch(
      timer: _timer,
      onChanged: (timer) => setState(() => _timer = timer),
    );
    return _timer
        ? TimerScreen(
            key: const ValueKey('train-timer-page'),
            size: widget.size,
            switcher: switcher,
          )
        : DailyScreen(
            key: const ValueKey('train-daily-page'),
            switcher: switcher,
          );
  }
}

/// The Daily Challenge / Speed Timer switch in the hub's app bar.
class TrainSwitch extends StatelessWidget implements PreferredSizeWidget {
  const TrainSwitch({super.key, required this.timer, required this.onChanged});

  /// Whether the Speed Timer is the shown page.
  final bool timer;
  final ValueChanged<bool> onChanged;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    Widget label(String text) =>
        Text(text, maxLines: 1, overflow: TextOverflow.ellipsis);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.gutter,
        0,
        AppSpace.gutter,
        AppSpace.xs,
      ),
      child: SizedBox(
        width: double.infinity,
        child: SegmentedButton<bool>(
          key: const ValueKey('train-switch'),
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: false,
              icon: const GameGlyph(
                Glyph.flame,
                size: 18,
                color: AppColors.accentWarm,
              ),
              label: label(l10n.modeDaily),
              tooltip: l10n.modeDaily,
            ),
            ButtonSegment(
              value: true,
              icon: const Icon(Icons.timer_outlined, size: 18),
              label: label(l10n.modeTimer),
              tooltip: l10n.modeTimer,
            ),
          ],
          selected: {timer},
          onSelectionChanged: (selection) => onChanged(selection.first),
        ),
      ),
    );
  }
}
