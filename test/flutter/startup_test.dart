// The platform interface comes with shared_preferences.
// ignore_for_file: depend_on_referenced_packages

import 'dart:async';

import 'package:cube_mentor/core/diagnostics/error_reporter.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:shared_preferences_platform_interface/types.dart';

/// A store whose reads run [read] (a missing plugin, a dead channel...).
class _BrokenStore extends SharedPreferencesStorePlatform {
  _BrokenStore(this.read);

  final Future<Map<String, Object>> Function() read;
  int reads = 0;

  @override
  Future<Map<String, Object>> getAll() {
    reads++;
    return read();
  }

  @override
  Future<Map<String, Object>> getAllWithParameters(
    GetAllParameters parameters,
  ) => getAll();

  @override
  Future<bool> clear() async => false;

  @override
  Future<bool> remove(String key) async => false;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async =>
      false;
}

/// Nothing before runApp() may throw or hang (a permanent black screen).
void main() {
  _BrokenStore install(Future<Map<String, Object>> Function() read) {
    SharedPreferences.resetStatic();
    clearRecentErrors();
    final store = _BrokenStore(read);
    SharedPreferencesStorePlatform.instance = store;
    return store;
  }

  testWidgets('stored preferences load normally', (tester) async {
    install(() async => {'flutter.locale': 'he'});
    final prefs = await loadPreferences();
    expect(prefs.getString('locale'), 'he');
    expect(recentErrors, isEmpty);
  });

  testWidgets('a first failure is retried', (tester) async {
    late final _BrokenStore store;
    store = install(() async {
      if (store.reads == 1) throw PlatformException(code: 'channel-error');
      return {'flutter.locale': 'he'};
    });
    final prefs = await loadPreferences();
    expect(prefs.getString('locale'), 'he');
    expect(recentErrors, hasLength(1));
  });

  testWidgets('missing native plugins fall back to memory', (tester) async {
    install(() async => throw PlatformException(code: 'channel-error'));
    final prefs = await loadPreferences();
    expect(prefs.getKeys(), isEmpty);
    expect(await prefs.setInt('n', 1), isTrue);
    expect(prefs.getInt('n'), 1);
    expect(recentErrors, hasLength(2));
  });

  testWidgets('a read that never completes falls back too', (tester) async {
    install(() => Completer<Map<String, Object>>().future);
    SharedPreferences? prefs;
    unawaited(loadPreferences().then((value) => prefs = value));
    await tester.pump(kPreferencesTimeout);
    await tester.pump(kPreferencesTimeout);
    await tester.pump();
    expect(prefs?.getKeys(), isEmpty);
  });
}
