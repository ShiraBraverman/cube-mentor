import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../features/daily/daily_controller.dart';
import '../diagnostics/error_reporter.dart';
import '../l10n/generated/app_localizations.dart';
import '../settings/clock.dart';
import '../settings/locale_controller.dart';
import '../settings/preferences.dart';

/// The text of a scheduled reminder, in the user's language.
@immutable
class ReminderText {
  const ReminderText({
    required this.channelName,
    required this.title,
    required this.body,
  });

  /// Name of the Android notification channel (shown in system settings).
  final String channelName;
  final String title;
  final String body;
}

/// Schedules local notifications. [LocalReminderScheduler] uses
/// `flutter_local_notifications`; [NoReminderScheduler] (desktop, tests)
/// does nothing.
abstract interface class ReminderScheduler {
  /// Whether this platform can show reminders at all.
  bool get supported;

  /// Asks for the notification permission (Android 13+ runtime prompt).
  /// Returns whether notifications may be shown.
  Future<bool> requestPermission();

  /// Replaces every pending reminder with one per entry of [times].
  Future<void> schedule(List<DateTime> times, ReminderText text);

  /// Cancels every pending reminder.
  Future<void> cancelAll();
}

class NoReminderScheduler implements ReminderScheduler {
  const NoReminderScheduler();

  @override
  bool get supported => false;

  @override
  Future<bool> requestPermission() async => false;

  @override
  Future<void> schedule(List<DateTime> times, ReminderText text) async {}

  @override
  Future<void> cancelAll() async {}
}

/// Android local notifications. Reminders are one-shot, inexact alarms
/// (no exact-alarm permission needed) scheduled by absolute instant, so
/// time zones and daylight saving need no zone database.
class LocalReminderScheduler implements ReminderScheduler {
  LocalReminderScheduler([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  Future<void>? _initializing;

  static const _channelId = 'daily_reminder';

  /// Notification ids of the scheduled days.
  static const _firstId = 7100;

  Future<void> _init() => _initializing ??= _plugin
      .initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('ic_stat_reminder'),
        ),
      )
      .then((_) {});

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  @override
  bool get supported => true;

  @override
  Future<bool> requestPermission() async {
    await _init();
    final android = _android;
    if (android == null) return false;
    // Null below Android 13, where no runtime permission exists.
    final granted = await android.requestNotificationsPermission();
    if (granted != null) return granted;
    return await android.areNotificationsEnabled() ?? false;
  }

  @override
  Future<void> schedule(List<DateTime> times, ReminderText text) async {
    await _init();
    await cancelAll();
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        text.channelName,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        category: AndroidNotificationCategory.reminder,
      ),
    );
    for (var i = 0; i < times.length; i++) {
      await _plugin.zonedSchedule(
        id: _firstId + i,
        scheduledDate: tz.TZDateTime.from(times[i], tz.UTC),
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: text.title,
        body: text.body,
      );
    }
  }

  @override
  Future<void> cancelAll() async {
    await _init();
    for (var i = 0; i < kReminderDaysAhead; i++) {
      await _plugin.cancel(id: _firstId + i);
    }
  }
}

/// The reminder backend; `main()` swaps in [LocalReminderScheduler] on
/// Android.
final reminderSchedulerProvider = Provider<ReminderScheduler>(
  (ref) => const NoReminderScheduler(),
);

/// Reminders are scheduled this many days ahead (and refreshed whenever
/// the app opens), so a few days away from the app still get a nudge.
const int kReminderDaysAhead = 7;

/// Default reminder time: 18:00 local time.
const int kDefaultReminderHour = 18;
const int kDefaultReminderMinute = 0;

/// The next [count] local reminder times at [hour]:[minute] after [now],
/// skipping any that fall on a challenge day ([challengeDay], UTC) that is
/// already solved ([solvedDay]).
List<DateTime> upcomingReminderTimes({
  required DateTime now,
  required int hour,
  required int minute,
  DateTime? solvedDay,
  int count = kReminderDaysAhead,
}) {
  final local = now.toLocal();
  final times = <DateTime>[];
  for (var day = 0; times.length < count && day <= count + 1; day++) {
    final at = DateTime(local.year, local.month, local.day + day, hour, minute);
    if (!at.isAfter(local)) continue;
    if (solvedDay != null && challengeDay(at) == solvedDay) continue;
    times.add(at);
  }
  return times;
}

/// The reminder setting.
@immutable
class DailyReminder {
  const DailyReminder({
    this.enabled = false,
    this.hour = kDefaultReminderHour,
    this.minute = kDefaultReminderMinute,
    this.promptDismissed = false,
  });

  final bool enabled;
  final int hour;
  final int minute;

  /// The user answered the offer on the Daily Challenge completion page.
  final bool promptDismissed;

  DailyReminder copyWith({
    bool? enabled,
    int? hour,
    int? minute,
    bool? promptDismissed,
  }) => DailyReminder(
    enabled: enabled ?? this.enabled,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    promptDismissed: promptDismissed ?? this.promptDismissed,
  );
}

/// Opt-in daily reminder for the Daily Challenge (off by default). Keeps
/// the scheduled notifications in step with the setting, the language and
/// today's completion.
class DailyReminderController extends Notifier<DailyReminder> {
  static const _enabledKey = 'reminder.enabled';
  static const _hourKey = 'reminder.hour';
  static const _minuteKey = 'reminder.minute';
  static const _promptKey = 'reminder.promptDismissed';

  @override
  DailyReminder build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    // Solving today's challenge drops today's reminder; a new language
    // rewrites the pending ones.
    ref.listen(
      dailyProvider.select((d) => (d.doneToday, d.date)),
      (_, _) => sync(),
    );
    ref.listen(localeProvider, (_, _) => sync());
    return DailyReminder(
      enabled: prefs.getBool(_enabledKey) ?? false,
      hour: prefs.getInt(_hourKey) ?? kDefaultReminderHour,
      minute: prefs.getInt(_minuteKey) ?? kDefaultReminderMinute,
      promptDismissed: prefs.getBool(_promptKey) ?? false,
    );
  }

  /// Whether this platform can show reminders at all.
  bool get supported => ref.read(reminderSchedulerProvider).supported;

  /// Turns the reminder on, asking for the notification permission first.
  /// Returns false (and stays off) when the permission was refused.
  Future<bool> enable() async {
    final scheduler = ref.read(reminderSchedulerProvider);
    bool granted;
    try {
      granted = await scheduler.requestPermission();
    } catch (error, stack) {
      reportError(error, stack, context: 'reminder permission');
      granted = false;
    }
    if (!ref.mounted) return false;
    await _dismissPrompt();
    if (!granted) return false;
    state = state.copyWith(enabled: true);
    await ref.read(sharedPreferencesProvider).setBool(_enabledKey, true);
    await sync();
    return true;
  }

  /// Turns the reminder off and cancels what is scheduled.
  Future<void> disable() async {
    state = state.copyWith(enabled: false);
    await ref.read(sharedPreferencesProvider).setBool(_enabledKey, false);
    await sync();
  }

  /// Moves the reminder to [hour]:[minute] local time.
  Future<void> setTime(int hour, int minute) async {
    state = state.copyWith(hour: hour, minute: minute);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setInt(_hourKey, hour);
    await prefs.setInt(_minuteKey, minute);
    await sync();
  }

  /// "Not now" on the completion page offer: it does not come back.
  Future<void> dismissPrompt() => _dismissPrompt();

  Future<void> _dismissPrompt() async {
    if (state.promptDismissed) return;
    state = state.copyWith(promptDismissed: true);
    await ref.read(sharedPreferencesProvider).setBool(_promptKey, true);
  }

  /// Reschedules (or cancels) the pending reminders. Called at startup,
  /// after a Daily Challenge, on language changes and on every change
  /// here. Never throws: a failed schedule just means no reminder.
  Future<void> sync() async {
    final scheduler = ref.read(reminderSchedulerProvider);
    if (!scheduler.supported) return;
    try {
      if (!state.enabled) {
        await scheduler.cancelAll();
        return;
      }
      final daily = ref.read(dailyProvider);
      final times = upcomingReminderTimes(
        now: ref.read(clockProvider)(),
        hour: state.hour,
        minute: state.minute,
        solvedDay: daily.doneToday ? daily.date : null,
      );
      final l10n = lookupAppLocalizations(ref.read(localeProvider));
      await scheduler.schedule(
        times,
        ReminderText(
          channelName: l10n.reminderChannelName,
          title: l10n.reminderNotificationTitle,
          body: l10n.reminderNotificationBody,
        ),
      );
    } catch (error, stack) {
      reportError(error, stack, context: 'reminder schedule');
    }
  }
}

final dailyReminderProvider =
    NotifierProvider<DailyReminderController, DailyReminder>(
      DailyReminderController.new,
    );
