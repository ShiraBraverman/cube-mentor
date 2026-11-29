import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/glass.dart';
import '../theme/ui_kit.dart';
import 'daily_reminder.dart';

/// "6:00 PM" / "18:00": the reminder time in the device's clock format.
String formatReminderTime(BuildContext context, DailyReminder reminder) =>
    MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay(hour: reminder.hour, minute: reminder.minute),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );

/// Turns the reminder on (asking for the notification permission) and
/// confirms it, or explains how to allow notifications when refused.
Future<bool> enableReminderWithFeedback(
  BuildContext context,
  WidgetRef ref,
) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.maybeOf(context);
  final on = await ref.read(dailyReminderProvider.notifier).enable();
  if (!context.mounted) return on;
  messenger?.showSnackBar(
    on
        ? SnackBar(
            key: const ValueKey('reminder-enabled'),
            content: Text(
              l10n.reminderEnabled(
                formatReminderTime(context, ref.read(dailyReminderProvider)),
              ),
            ),
          )
        : SnackBar(
            key: const ValueKey('reminder-denied'),
            content: Text(l10n.reminderPermissionDenied),
          ),
  );
  return on;
}

/// Opens the time picker and moves the reminder to the chosen time.
Future<void> pickReminderTime(BuildContext context, WidgetRef ref) async {
  final reminder = ref.read(dailyReminderProvider);
  final picked = await showTimePicker(
    context: context,
    initialTime: TimeOfDay(hour: reminder.hour, minute: reminder.minute),
  );
  if (picked == null) return;
  await ref
      .read(dailyReminderProvider.notifier)
      .setTime(picked.hour, picked.minute);
}

/// A subtle, one-time offer on the Daily Challenge completion page: a
/// reminder for tomorrow's challenge. Hidden once answered, while the
/// reminder is on, and where reminders are not supported.
class DailyReminderOffer extends ConsumerWidget {
  const DailyReminderOffer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminder = ref.watch(dailyReminderProvider);
    final controller = ref.read(dailyReminderProvider.notifier);
    if (!controller.supported || reminder.enabled || reminder.promptDismissed) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpace.md),
      child: GlassCard(
        key: const ValueKey('daily-reminder-offer'),
        borderRadius: AppRadius.md,
        padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AccentIcon(
                  icon: Icons.notifications_active_outlined,
                  color: AppColors.accentWarm,
                  size: 36,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.dailyReminderOffer(
                      formatReminderTime(context, reminder),
                    ),
                    style: textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: AppSpace.xs,
              children: [
                TextButton(
                  key: const ValueKey('daily-reminder-offer-later'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.textSecondary,
                  ),
                  onPressed: controller.dismissPrompt,
                  child: Text(l10n.patternsNotNow),
                ),
                TextButton(
                  key: const ValueKey('daily-reminder-offer-accept'),
                  onPressed: () => enableReminderWithFeedback(context, ref),
                  child: Text(l10n.dailyReminderOfferAction),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
