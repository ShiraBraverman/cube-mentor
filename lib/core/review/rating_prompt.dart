import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/glass.dart';
import 'review_service.dart';

/// Counts a success and, when [ReviewController] says so, asks for the
/// user's star rating: the first "How do you like it?" or, after an earlier
/// low rating, the polite "Has it improved?" follow-up. A happy rating goes
/// on to the store's review dialog; a low one just says thanks.
Future<void> maybeAskForRating(
  BuildContext context,
  WidgetRef ref,
  ReviewMoment moment,
) async {
  final review = ref.read(reviewProvider);
  final ask = await review.recordSuccess(moment);
  if (ask == ReviewAsk.none || !context.mounted) return;
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.maybeOf(context);
  final stars = await showDialog<int>(
    context: context,
    builder: (_) => RatingDialog(followUp: ask == ReviewAsk.followUp),
  );
  if (stars == null) return;
  await review.submitRating(stars);
  if (stars < ReviewPolicy.happyStars) {
    messenger?.showSnackBar(
      SnackBar(
        key: const ValueKey('rating-thanks'),
        content: Text(l10n.rateThanksLow),
      ),
    );
  }
}

/// One to five stars, then Send or Not now. Resolves to the stars sent, or
/// null when dismissed.
class RatingDialog extends StatefulWidget {
  const RatingDialog({super.key, this.followUp = false});

  /// The follow-up after an earlier low rating ("Has it improved?").
  final bool followUp;

  @override
  State<RatingDialog> createState() => _RatingDialogState();
}

class _RatingDialogState extends State<RatingDialog> {
  int _stars = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Dialog(
      key: const ValueKey('rating-dialog'),
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpace.gutter,
        vertical: AppSpace.lg,
      ),
      child: GlassCard(
        blur: 28,
        selected: true,
        accent: AppColors.gold,
        borderRadius: AppRadius.lg,
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpace.gutter,
          AppSpace.lg,
          AppSpace.gutter,
          AppSpace.sm,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.followUp ? l10n.rateFollowUpTitle : l10n.rateTitle,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpace.xs),
              Text(
                widget.followUp ? l10n.rateFollowUpBody : l10n.rateBody,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpace.md),
              // Stars fill from the reading start, like everywhere else.
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 1; i <= 5; i++)
                    IconButton(
                      key: ValueKey('rating-star-$i'),
                      tooltip: l10n.rateStars(i),
                      iconSize: 36,
                      visualDensity: VisualDensity.compact,
                      onPressed: () => setState(() => _stars = i),
                      icon: Icon(
                        i <= _stars
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        color: AppColors.gold,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpace.md),
              FilledButton(
                key: const ValueKey('rating-send'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                onPressed: _stars == 0
                    ? null
                    : () => Navigator.of(context).pop(_stars),
                child: Text(l10n.rateSend, textAlign: TextAlign.center),
              ),
              TextButton(
                key: const ValueKey('rating-not-now'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.textSecondary,
                ),
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.patternsNotNow),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
