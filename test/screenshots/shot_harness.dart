// Shared helpers for the screenshot tests: fonts, fakes, pumping a screen
// in a fresh app and writing it to a PNG.
//
// Used by ux_screen_map_test.dart (docs/screens/, the UX board) and
// store_screens_test.dart (localized Play Store phone screens).
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:cube_mentor/core/ads/ad_service.dart';
import 'package:cube_mentor/core/ads/app_banner_ad.dart';
import 'package:cube_mentor/core/cube/cube_state.dart';
import 'package:cube_mentor/core/l10n/generated/app_localizations.dart';
import 'package:cube_mentor/core/notifications/daily_reminder.dart';
import 'package:cube_mentor/core/scramble/scrambler.dart';
import 'package:cube_mentor/core/settings/clock.dart';
import 'package:cube_mentor/core/settings/preferences.dart';
import 'package:cube_mentor/core/solver/cube_solver.dart';
import 'package:cube_mentor/core/solver/solve_step.dart';
import 'package:cube_mentor/core/vision/color_science.dart';
import 'package:cube_mentor/core/vision/scan_analyzer.dart';
import 'package:cube_mentor/features/scanner/camera/camera_scan_view.dart';
import 'package:cube_mentor/features/scanner/camera/face_quad.dart';
import 'package:cube_mentor/features/scanner/model/scan_session.dart';
import 'package:cube_mentor/features/scanner/scanner_screen.dart';
import 'package:cube_mentor/features/scanner/widgets/scan_layout.dart';
import 'package:cube_mentor/features/scanner/widgets/capture_flash.dart';
import 'package:cube_mentor/features/scanner/widgets/same_face_warning.dart';
import 'package:cube_mentor/features/scanner/widgets/scan_hud.dart';
import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../flutter/fake_ad_service.dart';
import '../flutter/fake_cube_solver.dart';
import '../flutter/fake_reminder_scheduler.dart';
import '../flutter/fake_scan_analyzer.dart';
import '../flutter/fake_scrambler.dart';
import '../flutter/test_app.dart' show testApp;

const shotKey = ValueKey('ux-shot');

/// A locale tag such as `he`, `pt_BR` or `zh_TW` as a [Locale].
Locale shotLocale(String tag) {
  final parts = tag.split('_');
  return Locale(parts.first, parts.length > 1 ? parts[1] : null);
}

String get _windowsFonts =>
    '${Platform.environment['WINDIR'] ?? r'C:\Windows'}/Fonts';

/// Loads [files] (from the Windows font folder) as one [family]; files that
/// are missing are skipped. Collections (.ttc) load their first face.
Future<void> _loadWindowsFamily(String family, List<String> files) async {
  final loader = FontLoader(family);
  var any = false;
  for (final file in files) {
    final font = File('$_windowsFonts/$file');
    if (font.existsSync()) {
      loader.addFont(
        Future.value(ByteData.sublistView(font.readAsBytesSync())),
      );
      any = true;
    }
  }
  if (any) await loader.load();
}

/// Bundled Roboto + Material Icons from the Flutter SDK, and Windows script
/// fonts (when present) as fallbacks so every app language renders without
/// tofu: Segoe UI (Hebrew, Arabic, Urdu, Cyrillic, Vietnamese), Nirmala
/// UI (Devanagari, Bengali), Leelawadee UI (Thai, Lao), Yu Gothic, Malgun Gothic, Microsoft YaHei /
/// JhengHei (Japanese, Korean, Chinese), Myanmar Text and Arial Unicode.
Future<void> loadShotFonts() async {
  final root =
      Platform.environment['FLUTTER_ROOT'] ??
      File(Platform.resolvedExecutable).parent.parent.parent.parent.parent.path;
  final fonts = '$root/bin/cache/artifacts/material_fonts';
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final f in files) {
      // Newer SDKs ship capitalized names (Roboto-Thin.ttf); match the file
      // case-insensitively so case-sensitive file systems find it too.
      var file = File('$fonts/$f');
      if (!file.existsSync()) {
        file = Directory(fonts).listSync().whereType<File>().firstWhere(
          (e) => e.uri.pathSegments.last.toLowerCase() == f.toLowerCase(),
          orElse: () => file,
        );
      }
      final bytes = file.readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }

  await load('Roboto', [
    'roboto-thin.ttf',
    'roboto-light.ttf',
    'roboto-regular.ttf',
    'roboto-medium.ttf',
    'roboto-bold.ttf',
    'roboto-black.ttf',
  ]);
  await load('MaterialIcons', ['materialicons-regular.otf']);
  // Hebrew (and Arabic) in all weights: Segoe UI.
  await _loadWindowsFamily('FallbackHebrew', [
    'segoeuil.ttf',
    'segoeui.ttf',
    'seguisb.ttf',
    'segoeuib.ttf',
    'seguibl.ttf',
  ]);
  await _loadWindowsFamily('FallbackUnicode', ['ARIALUNI.TTF']);
  await _loadWindowsFamily('FallbackMyanmar', ['mmrtext.ttf', 'mmrtextb.ttf']);
  await _loadWindowsFamily('FallbackIndic', ['Nirmala.ttc', 'NirmalaB.ttf']);
  await _loadWindowsFamily('FallbackThaiLao', [
    'LeelUIsl.ttf',
    'LeelawUI.ttf',
    'LeelaUIb.ttf',
  ]);
  await _loadWindowsFamily('FallbackJa', ['YuGothR.ttc', 'YuGothB.ttc']);
  await _loadWindowsFamily('FallbackKo', ['malgun.ttf', 'malgunbd.ttf']);
  await _loadWindowsFamily('FallbackZhHans', ['msyh.ttc', 'msyhbd.ttc']);
  await _loadWindowsFamily('FallbackZhHant', ['msjh.ttc', 'msjhbd.ttc']);
}

/// Fallback font families for [locale], most specific first: the CJK face
/// of the language (Han characters differ between Japanese, Simplified and
/// Traditional Chinese) or the Indic face, then the general fallbacks.
List<String> shotFallbackFonts(Locale locale) => [
  'FallbackHebrew',
  ...switch ((locale.languageCode, locale.countryCode)) {
    ('ja', _) => ['FallbackJa'],
    ('ko', _) => ['FallbackKo'],
    ('zh', 'TW') => ['FallbackZhHant'],
    ('zh', _) => ['FallbackZhHans'],
    ('hi' || 'bn', _) => ['FallbackIndic'],
    ('th' || 'lo', _) => ['FallbackThaiLao'],
    _ => const <String>[],
  },
  'FallbackUnicode',
  'FallbackMyanmar',
];

/// A banner placeholder that reads as an ad slot in the screenshots.
class ShotAdService extends FakeAdService {
  ShotAdService({this.banner = true});

  /// Without it the screen has no banner slot at all (store screenshots).
  final bool banner;

  @override
  Future<BannerSlot?> loadBanner(int width) async =>
      banner ? _ShotBanner() : null;
}

class _ShotBanner implements BannerSlot {
  @override
  double get height => 50;

  @override
  Widget build() => Container(
    color: const Color(0xFF151A26),
    alignment: Alignment.center,
    child: const Text(
      'AdMob adaptive banner',
      style: TextStyle(color: Color(0xFF6B7489), fontSize: 12),
    ),
  );

  @override
  void dispose() {}
}

/// A guided (3 crowns) plan: a daisy petal (a double turn), lining it up
/// and dropping it onto the white center.
final guidedSolver = FakeCubeSolver(
  plan: const SolvePlan(
    method: 'lbl',
    steps: [
      SolveStep(
        cubeState: '',
        phaseName: 'lblCross',
        moveNotation: 'R2',
        explanationKey: 'lblDaisyPetal',
        pieceColors: 'WR',
        crown: 1,
        subStep: 1,
      ),
      SolveStep(
        cubeState: '',
        phaseName: 'lblCross',
        moveNotation: "U'",
        explanationKey: 'lblDaisyAlign',
        pieceColors: 'WB',
        crown: 1,
        subStep: 1,
      ),
      SolveStep(
        cubeState: '',
        phaseName: 'lblCross',
        moveNotation: 'F2',
        explanationKey: 'lblDaisyDrop',
        pieceColors: 'WB',
        crown: 1,
        subStep: 1,
      ),
      SolveStep(
        cubeState: '',
        phaseName: 'lblCorners',
        moveNotation: 'R',
        explanationKey: 'lblCornerInsert',
        pieceColors: 'WRB',
        crown: 1,
        subStep: 2,
      ),
    ],
  ),
);

/// A Fast (Kociemba) 3x3 solution of [moves] (17 by default, opening on a
/// half turn, so a shot shows the live "Move 1 / 17" counter and the ×2
/// label on the 3D arrow). Guided requests still get the 3 crowns plan.
class FastOrGuidedSolver extends FakeCubeSolver {
  FastOrGuidedSolver({this.moves = _defaultMoves})
    : super(plan: guidedSolver.plan);

  static const _defaultMoves = [
    'R2',
    "U'",
    'F',
    'L2',
    'D',
    "B'",
    'R',
    'U2',
    "F'",
    'D2',
    'L',
    "U'",
    'R2',
    'F2',
    'U',
    'B2',
    "D'",
  ];

  final List<String> moves;

  @override
  Future<SolvePlan> solve(CubeState cube, SolveMethod method) async {
    if (method != SolveMethod.fast) return super.solve(cube, method);
    calls.add(method);
    return SolvePlan(
      method: 'kociemba',
      steps: [
        for (final move in moves)
          SolveStep(
            cubeState: '',
            phaseName: 'kociembaPhase2',
            moveNotation: move,
            explanationKey: 'kociembaPhase2Explain',
          ),
      ],
    );
  }
}

Future<void> advance(WidgetTester tester, [int frames = 12]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Pumps [screen] in a fresh app on a phone of [size] dp at [pixelRatio].
Future<void> showScreen(
  WidgetTester tester,
  Widget screen, {
  required SharedPreferences prefs,
  required Locale locale,
  CubeSolver? solver,
  bool root = false,
  bool banner = true,
  Size size = const Size(360, 780),
  double pixelRatio = 2,
}) async {
  tester.view.physicalSize = size * pixelRatio;
  tester.view.devicePixelRatio = pixelRatio;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    RepaintBoundary(
      key: shotKey,
      child: ProviderScope(
        key: UniqueKey(),
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          scramblerProvider.overrideWithValue(FakeScrambler()),
          cubeSolverProvider.overrideWithValue(solver ?? guidedSolver),
          clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 24, 9)),
          scanAnalyzerProvider.overrideWithValue(FakeScanAnalyzer()),
          // Android: the opt-in daily reminder row is in Settings.
          reminderSchedulerProvider.overrideWithValue(FakeReminderScheduler()),
          ...adsOnOverrides(ShotAdService(banner: banner)),
        ],
        child: _app(screen, locale: locale, root: root),
      ),
    ),
  );
  await advance(tester, 16);
}

/// [testApp] with script fallbacks for every app language. Unless [root],
/// [home] is pushed over a blank first route, as every screen but the home
/// screen is in the app, so its back arrow shows.
Widget _app(Widget home, {required Locale locale, bool root = false}) {
  final app = testApp(home, locale: locale) as MaterialApp;
  final theme = app.theme!;
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: _withFallbackFonts(theme, shotFallbackFonts(locale)),
    locale: app.locale,
    supportedLocales: app.supportedLocales,
    localizationsDelegates: app.localizationsDelegates,
    initialRoute: '/screen',
    onGenerateRoute: (_) => MaterialPageRoute<void>(builder: (_) => home),
    onGenerateInitialRoutes: (_) => [
      if (!root) MaterialPageRoute<void>(builder: (_) => const Scaffold()),
      MaterialPageRoute<void>(builder: (_) => home),
    ],
  );
}

/// [theme] with the script fallback fonts on every text style, including
/// the ones the app theme copied from its text theme into sub-themes (app
/// bar, chips, buttons, dialogs...), so non-Latin text never shows tofu.
ThemeData _withFallbackFonts(ThemeData theme, List<String> fallback) {
  TextStyle? f(TextStyle? s) => s?.apply(fontFamilyFallback: fallback);
  ButtonStyle? b(ButtonStyle? style) {
    final text = style?.textStyle;
    if (style == null || text == null) return style;
    return style.copyWith(
      textStyle: WidgetStateProperty.resolveWith((s) => f(text.resolve(s))),
    );
  }

  return theme.copyWith(
    textTheme: theme.textTheme.apply(fontFamilyFallback: fallback),
    primaryTextTheme: theme.primaryTextTheme.apply(
      fontFamilyFallback: fallback,
    ),
    appBarTheme: theme.appBarTheme.copyWith(
      titleTextStyle: f(theme.appBarTheme.titleTextStyle),
      toolbarTextStyle: f(theme.appBarTheme.toolbarTextStyle),
    ),
    chipTheme: theme.chipTheme.copyWith(
      labelStyle: f(theme.chipTheme.labelStyle),
      secondaryLabelStyle: f(theme.chipTheme.secondaryLabelStyle),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: b(theme.filledButtonTheme.style),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: b(theme.elevatedButtonTheme.style),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: b(theme.outlinedButtonTheme.style),
    ),
    textButtonTheme: TextButtonThemeData(style: b(theme.textButtonTheme.style)),
    dialogTheme: theme.dialogTheme.copyWith(
      titleTextStyle: f(theme.dialogTheme.titleTextStyle),
      contentTextStyle: f(theme.dialogTheme.contentTextStyle),
    ),
    snackBarTheme: theme.snackBarTheme.copyWith(
      contentTextStyle: f(theme.snackBarTheme.contentTextStyle),
    ),
    tooltipTheme: theme.tooltipTheme.copyWith(
      textStyle: f(theme.tooltipTheme.textStyle),
    ),
    inputDecorationTheme: theme.inputDecorationTheme.copyWith(
      hintStyle: f(theme.inputDecorationTheme.hintStyle),
      labelStyle: f(theme.inputDecorationTheme.labelStyle),
    ),
  );
}

/// Writes the app to [path] at [pixelRatio] (the view's own ratio keeps
/// every pixel crisp).
Future<void> snap(WidgetTester tester, String path, double pixelRatio) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byKey(shotKey),
  );
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: pixelRatio);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    File(path)
      ..createSync(recursive: true)
      ..writeAsBytesSync(png!.buffer.asUint8List());
  });
}

Future<void> tapKey(WidgetTester tester, String key, [int frames = 12]) async {
  final finder = find.byKey(ValueKey(key));
  await tester.ensureVisible(finder.first);
  await tester.pump();
  await tester.tap(finder.first);
  await advance(tester, frames);
}

Future<void> longPressKey(
  WidgetTester tester,
  String key, [
  int frames = 12,
]) async {
  final finder = find.byKey(ValueKey(key));
  await tester.ensureVisible(finder.first);
  await tester.pump();
  await tester.longPress(finder.first);
  await advance(tester, frames);
}

/// A real camera photo for [SimulatedCameraScan]: [image] with the scan
/// grid of the recording it came from at [grid] (image pixels), so the
/// photo is placed with its cube exactly under the app's grid.
class CameraPhoto {
  const CameraPhoto(this.image, this.grid);

  final ui.Image image;
  final Rect grid;
}

/// The full-screen capture layout (the real [ScanLayout] and
/// [ScanGridOverlay]) over a drawn cube, standing in for the camera; with a
/// [photo], over that real camera frame instead (its own grid and color
/// dots already in the picture, so the app's grid is left out).
class SimulatedCameraScan extends ConsumerStatefulWidget {
  const SimulatedCameraScan({
    super.key,
    this.photo,
    this.hold = 0,
    this.captured = false,
    this.loose = false,
    this.sameFace = false,
  });

  final CameraPhoto? photo;

  /// The face in view was scanned before: the amber warning.
  final bool sameFace;

  static const _face = 'GRWBGYOWG';

  /// The colors of the simulated face.
  static final List<Rgb> colors = [
    for (final c in _face.split(''))
      switch (c) {
        'W' => (r: 236, g: 238, b: 240),
        'Y' => (r: 250, g: 214, b: 40),
        'R' => (r: 205, g: 30, b: 45),
        'O' => (r: 255, g: 120, b: 20),
        'B' => (r: 20, g: 80, b: 200),
        _ => (r: 30, g: 170, b: 80),
      },
  ];

  /// The cube is held away from the grid, a little turned: it is outlined
  /// where it is.
  final bool loose;

  /// How far the automatic capture is (0 = no face held yet).
  final double hold;

  /// The moment after a capture: the check mark on the cube.
  final bool captured;

  @override
  ConsumerState<SimulatedCameraScan> createState() =>
      _SimulatedCameraScanState();
}

class _SimulatedCameraScanState extends ConsumerState<SimulatedCameraScan> {
  Rect? _grid;

  /// The picture's size: the screen without the banner.
  Size _viewport = Size.zero;

  static const _looseAngle = 0.2;

  /// Where the loosely held cube is, on the screen.
  Rect? get _cube {
    final g = _grid;
    if (g == null || !widget.loose) return g;
    return Rect.fromCenter(
      center: g.center + Offset(-0.1 * g.width, 0.1 * g.height),
      width: 0.76 * g.width,
      height: 0.76 * g.height,
    );
  }

  /// The cube on the screen as a found face.
  FaceQuad _quad(Rect cube, Size size) {
    final angle = widget.loose ? _looseAngle : 0.0;
    Offset turned(double x, double y) => Offset(
      x * math.cos(angle) - y * math.sin(angle),
      x * math.sin(angle) + y * math.cos(angle),
    );
    Offset normal(Offset p) => Offset(p.dx / size.width, p.dy / size.height);
    return FaceQuad(
      normal(cube.center + turned(-cube.width / 2, -cube.height / 2)),
      normal(turned(cube.width, 0)),
      normal(turned(0, cube.height)),
    );
  }

  Widget _outline(Rect cube, Size size) => FoundFaceOverlay(
    n: 3,
    face: _quad(cube, size),
    preview: size,
    colors: _colors,
    hold: widget.hold,
  );

  List<Rgb> get _colors => SimulatedCameraScan.colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(scanSessionProvider(3));
    final photo = widget.photo;
    return Scaffold(
      bottomNavigationBar: const DockedBanner(),
      backgroundColor: Colors.black,
      body: ScanLayout(
        background: CustomPaint(
          painter: photo == null
              ? _CameraPainter(
                  _cube,
                  _colors,
                  widget.loose ? _looseAngle : -0.025,
                )
              : _PhotoPainter(_grid, photo),
          child: widget.loose && !widget.sameFace && _cube != null
              ? _outline(_cube!, _viewport)
              : null,
        ),
        header: ScanHud(
          session: session,
          showBack: true,
          torch: IconButton(
            onPressed: () {},
            tooltip: l10n.scanTorch,
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.12),
            ),
            icon: const Icon(Icons.flashlight_on_rounded, size: 20),
          ),
          onFaceTap: (_) {},
        ),
        footer: ScanCaptureFooter(
          session: session,
          shutter: FloatingActionButton(
            onPressed: () {},
            shape: const CircleBorder(
              side: BorderSide(color: Colors.white, width: 3),
            ),
            child: const Icon(Icons.camera_rounded, size: 30),
          ),
          onManual: () {},
        ),
        grid: photo == null
            ? ScanGridOverlay(
                n: 3,
                colors: widget.loose ? null : _colors,
                hold: widget.loose ? 0 : widget.hold,
                faded: widget.loose,
              )
            : const SizedBox.expand(),
        flash: widget.captured && _cube != null && session.samples.isNotEmpty
            ? CaptureFlash(
                key: ValueKey(session.face),
                face: _quad(_cube!, _viewport),
                preview: _viewport,
              )
            : widget.sameFace && _cube != null
            ? SameFaceFrame(face: _quad(_cube!, _viewport), preview: _viewport)
            : null,
        warning: widget.sameFace ? const SameFaceWarning() : null,
        tip: widget.captured
            ? const ScanStatusPill(status: ScanStatus.captured)
            : widget.hold > 0
            ? const ScanStatusPill(status: ScanStatus.holdStill)
            : const ScanPreviewBadge(),
        onGridRect: (grid, viewport) {
          if (grid != _grid) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              setState(() {
                _grid = grid;
                _viewport = viewport;
              });
            });
          }
        },
      ),
    );
  }
}

/// A camera photo scaled and moved so its grid lands on the app's grid.
class _PhotoPainter extends CustomPainter {
  _PhotoPainter(this.grid, this.photo);

  final Rect? grid;
  final CameraPhoto photo;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.black);
    final g = grid;
    if (g == null) return;
    final scale = g.width / photo.grid.width;
    final image = photo.image;
    final dst = Rect.fromLTWH(
      g.left - photo.grid.left * scale,
      g.top - photo.grid.top * scale,
      image.width * scale,
      image.height * scale,
    );
    canvas.drawImageRect(
      image,
      Offset.zero & Size(image.width.toDouble(), image.height.toDouble()),
      dst,
      Paint()..filterQuality = FilterQuality.high,
    );
  }

  @override
  bool shouldRepaint(_PhotoPainter old) => old.grid != grid;
}

class _CameraPainter extends CustomPainter {
  _CameraPainter(this.grid, this.colors, this.angle);

  final Rect? grid;
  final List<Rgb> colors;
  final double angle;

  @override
  void paint(Canvas canvas, Size size) {
    // A dim desk under warm room light.
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0, -0.1),
          radius: 0.9,
          colors: [Color(0xFF4A4038), Color(0xFF1C1814), Color(0xFF0B0A09)],
        ).createShader(Offset.zero & size),
    );
    final g = grid;
    if (g == null) return;
    // The cube body, slightly larger than the grid and a touch rotated.
    canvas.save();
    canvas.translate(g.center.dx, g.center.dy);
    canvas.rotate(angle);
    canvas.translate(-g.center.dx, -g.center.dy);
    final body = g.inflate(10);
    canvas.drawShadow(
      Path()
        ..addRRect(RRect.fromRectAndRadius(body, const Radius.circular(18))),
      Colors.black,
      18,
      false,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(body, const Radius.circular(18)),
      Paint()..color = const Color(0xFF111111),
    );
    final cell = g.width / 3;
    for (var i = 0; i < 9; i++) {
      final c = colors[i];
      final r = Rect.fromLTWH(
        g.left + (i % 3) * cell,
        g.top + (i ~/ 3) * cell,
        cell,
        cell,
      ).deflate(5);
      final base = Color.fromARGB(255, c.r, c.g, c.b);
      canvas.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(8)),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(base, Colors.white, 0.18)!,
              Color.lerp(base, Colors.black, 0.22)!,
            ],
          ).createShader(r),
      );
    }
    canvas.restore();
    // Soft vignette.
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = RadialGradient(
          radius: math.sqrt2 * 0.75,
          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.55)],
        ).createShader(Offset.zero & size),
    );
  }

  @override
  bool shouldRepaint(_CameraPainter old) => old.grid != grid;
}
