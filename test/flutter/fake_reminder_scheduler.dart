import 'package:cube_mentor/core/notifications/daily_reminder.dart';

/// In-memory [ReminderScheduler].
class FakeReminderScheduler implements ReminderScheduler {
  FakeReminderScheduler({this.grant = true});

  bool grant;
  int permissionRequests = 0;
  List<DateTime> scheduled = const [];
  ReminderText? text;

  @override
  bool get supported => true;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return grant;
  }

  @override
  Future<void> schedule(List<DateTime> times, ReminderText text) async {
    scheduled = times;
    this.text = text;
  }

  @override
  Future<void> cancelAll() async => scheduled = const [];
}
