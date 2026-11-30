import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';

/// One beat of the [SolveCountdown].
const Duration kCountdownBeat = Duration(milliseconds: 650);

/// The short "magic" beat before a Fast Solve starts turning: a big
/// "3", "2", "1" popping in over the cube with "Solved in X moves!" under
/// it. Calls [onDone] after the last beat.
class SolveCountdown extends StatefulWidget {
  const SolveCountdown({super.key, required this.moves, required this.onDone});

  /// Moves of the solution about to play.
  final int moves;
  final VoidCallback onDone;

  @override
  State<SolveCountdown> createState() => _SolveCountdownState();
}

class _SolveCountdownState extends State<SolveCountdown>
    with SingleTickerProviderStateMixin {
  static const int _beats = 3;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: kCountdownBeat * _beats,
  );

  @override
  void initState() {
    super.initState();
    _controller.forward().whenComplete(() {
      if (mounted) widget.onDone();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final progress = _controller.value * _beats;
        final beat = progress.floor().clamp(0, _beats - 1);
        final local = progress - beat;
        // Each number pops in big, settles, and fades as the next comes.
        final pop = Curves.elasticOut.transform((local * 2).clamp(0.0, 1.0));
        final fade = local < 0.75 ? 1.0 : 1 - (local - 0.75) / 0.25;
        final overall = _controller.value > 0.94
            ? 1 - (_controller.value - 0.94) / 0.06
            : (_controller.value * 12).clamp(0.0, 1.0);
        return Opacity(
          opacity: overall.clamp(0.0, 1.0),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  AppColors.backgroundBottom.withValues(alpha: 0.55),
                  AppColors.backgroundBottom.withValues(alpha: 0),
                ],
              ),
            ),
            child: Center(
              child: Column(
                key: const ValueKey('solve-countdown'),
                mainAxisSize: MainAxisSize.min,
                children: [
                  Opacity(
                    opacity: fade.clamp(0.0, 1.0),
                    child: Transform.scale(
                      scale: 0.4 + 0.6 * pop,
                      child: Text(
                        '${_beats - beat}',
                        key: const ValueKey('solve-countdown-number'),
                        textDirection: TextDirection.ltr,
                        style: textTheme.displayLarge?.copyWith(
                          fontSize: 96,
                          fontWeight: FontWeight.w900,
                          color: AppColors.gold,
                          shadows: [
                            Shadow(
                              color: AppColors.gold.withValues(alpha: 0.6),
                              blurRadius: 28,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      l10n.fastSolveMoves(widget.moves),
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
