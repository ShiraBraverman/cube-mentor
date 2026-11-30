import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../cube/color_scheme.dart';
import 'preferences.dart';

/// Slowest and fastest cube animation speed (multiplier of the base turn).
const double kMinAnimationSpeed = 0.25;
const double kMaxAnimationSpeed = 3;

/// Speed a fresh install starts with: a calm, easy-to-follow pace (a Fast
/// Solve quarter turn takes about 370 ms); the slider speeds it up.
const double kDefaultAnimationSpeed = 0.6;

/// App-wide preferences edited in the Settings sheet.
@immutable
class AppSettings {
  const AppSettings({
    this.soundHaptics = true,
    this.animationSpeed = kDefaultAnimationSpeed,
    this.colorScheme = CubeColorScheme.western,
  });

  /// Clicks and vibrations on cube turns and the timer.
  final bool soundHaptics;

  /// Speed every new 3D cube starts with; the solver's keypad slider and
  /// the Settings sheet both change (and save) it.
  final double animationSpeed;

  /// Color layout of the user's physical cube: drives sticker colors on
  /// screen, color names and how scanned colors are read.
  final CubeColorScheme colorScheme;

  AppSettings copyWith({
    bool? soundHaptics,
    double? animationSpeed,
    CubeColorScheme? colorScheme,
  }) => AppSettings(
    soundHaptics: soundHaptics ?? this.soundHaptics,
    animationSpeed: animationSpeed ?? this.animationSpeed,
    colorScheme: colorScheme ?? this.colorScheme,
  );
}

class AppSettingsController extends Notifier<AppSettings> {
  static const _hapticsKey = 'settings_sound_haptics';

  /// The speed slider (since the calmer default pace).
  static const _speedKey = 'settings_animation_speed_v2';

  /// The slider of older versions, measured against a 320 ms base turn
  /// (now 220 ms); converted once so a chosen pace stays the same.
  static const _legacySpeedKey = 'settings_animation_speed';
  static const double _legacyScale = 220 / 320;
  static const _colorSchemeKey = 'settings_color_scheme';

  SharedPreferences? _prefs;

  @override
  AppSettings build() {
    try {
      _prefs = ref.watch(sharedPreferencesProvider);
    } catch (_) {
      // Isolated model tests run without stored preferences: use defaults.
      _prefs = null;
      return const AppSettings();
    }
    final prefs = _prefs!;
    return AppSettings(
      soundHaptics: prefs.getBool(_hapticsKey) ?? true,
      animationSpeed: _storedSpeed(prefs),
      colorScheme: CubeColorScheme.fromName(prefs.getString(_colorSchemeKey)),
    );
  }

  /// The saved slider speed; an older version's choice keeps its pace,
  /// while its untouched default moves to the calmer [kDefaultAnimationSpeed].
  static double _storedSpeed(SharedPreferences prefs) {
    final saved = prefs.getDouble(_speedKey);
    if (saved != null) {
      return saved.clamp(kMinAnimationSpeed, kMaxAnimationSpeed);
    }
    final legacy = prefs.getDouble(_legacySpeedKey);
    if (legacy == null || legacy == 1.0) return kDefaultAnimationSpeed;
    return (legacy * _legacyScale).clamp(
      kMinAnimationSpeed,
      kMaxAnimationSpeed,
    );
  }

  Future<void> setSoundHaptics(bool on) async {
    state = state.copyWith(soundHaptics: on);
    await _prefs?.setBool(_hapticsKey, on);
  }

  Future<void> setAnimationSpeed(double speed) async {
    final value = speed.clamp(kMinAnimationSpeed, kMaxAnimationSpeed);
    state = state.copyWith(animationSpeed: value);
    await _prefs?.setDouble(_speedKey, value);
  }

  Future<void> setColorScheme(CubeColorScheme scheme) async {
    state = state.copyWith(colorScheme: scheme);
    await _prefs?.setString(_colorSchemeKey, scheme.name);
  }
}

/// The user's cube color scheme (Western unless changed in Settings).
final cubeColorSchemeProvider = Provider<CubeColorScheme>(
  (ref) => ref.watch(appSettingsProvider.select((s) => s.colorScheme)),
);

final appSettingsProvider =
    NotifierProvider<AppSettingsController, AppSettings>(
      AppSettingsController.new,
    );
