import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/cube/cube_state.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/screen_room.dart';
import '../../../core/vision/color_science.dart';
import '../widgets/capture_flash.dart';
import '../widgets/lighting_tip.dart';
import '../widgets/same_face_warning.dart';
import '../widgets/scan_layout.dart';
import 'auto_capture.dart';
import 'face_finder.dart';
import 'face_quad.dart';
import 'frame_sampler.dart';

/// Live camera preview with an `n x n` alignment grid. Every grid cell shows
/// the color it currently sees, smoothed over a few frames and white
/// balanced for the preview. The grid is only a guide: a face anywhere in
/// the picture is found (see [findFace]), outlined and, held still,
/// captured by itself (see [AutoCaptureDetector]). A face the finder cannot
/// make out (glossy, no gaps) is still taken through the grid, and the
/// shutter takes whatever is outlined, or else what the grid frames. Either
/// way [onCapture] receives the raw averaged colors (row-major) and a check
/// mark flashes on the face, while the picture stays live: the next face is
/// looked for right away.
///
/// One instance stays mounted for all six faces: the camera keeps running
/// (no black frame between faces) and the flashlight stays as the user set
/// it. A new [face] only clears the smoothed colors of the previous one.
class CameraScanView extends StatefulWidget {
  const CameraScanView({
    super.key,
    required this.size,
    required this.onCapture,
    required this.onUnavailable,
    required this.headerBuilder,
    required this.footerBuilder,
    this.face,
    this.known = const [],
    this.paused = false,
    this.initialTorch = false,
    this.onTorchChanged,
    this.feed,
  });

  final int size;

  /// Face being captured; a change resets the smoothed preview colors.
  final int? face;

  /// Raw samples of the other faces scanned so far: never captured again.
  final List<List<Rgb>> known;

  /// Nothing more to capture (all six faces are in); the picture stays.
  final bool paused;

  /// Frames to scan instead of the device camera (tests).
  final ScanFeed? feed;

  /// Turns the flashlight on as soon as the camera starts (it was on when
  /// the scanner last showed the camera, e.g. before a rescan).
  final bool initialTorch;

  /// The user switched the flashlight on or off.
  final ValueChanged<bool>? onTorchChanged;
  final ValueChanged<List<Rgb>> onCapture;

  /// Called with a message key when no usable camera exists.
  final ValueChanged<CameraProblem> onUnavailable;

  /// The top overlay; gets the flashlight toggle (null without a torch)
  /// and the colors of the new face in view (row-major) while it is held
  /// for its capture, null otherwise.
  final Widget Function(BuildContext context, Widget? torch, List<Rgb>? live)
  headerBuilder;

  /// The bottom overlay; gets the shutter button to place.
  final Widget Function(BuildContext context, Widget shutter) footerBuilder;

  /// The camera plugin's image stream is available on phones only.
  static bool get supported => Platform.isAndroid || Platform.isIOS;

  @override
  State<CameraScanView> createState() => _CameraScanViewState();
}

enum CameraProblem { missing, denied, failed }

/// Camera frames from somewhere else than the camera plugin, each with its
/// time, and the (upright) picture size they belong to.
class ScanFeed {
  const ScanFeed({required this.frames, required this.preview});

  final Stream<({CameraFrame frame, Duration at})> frames;
  final Size preview;
}

/// After a capture the shutter ignores taps this long, so a tap meant for
/// a face that was just captured by itself does not take it twice.
const Duration kShutterPause = Duration(milliseconds: 1200);

/// A scanned face still in view is only pointed out after this long: right
/// after its capture, while the user reads how to turn the cube, or when it
/// passes by during a turn, that would be noise.
const Duration kSameFaceAfterCapture = Duration(milliseconds: 2500);
const Duration kSameFaceDelay = Duration(milliseconds: 500);

class _CameraScanViewState extends State<CameraScanView>
    with WidgetsBindingObserver {
  CameraController? _controller;
  int _sensorOrientation = 90;
  bool _busy = false;
  DateTime _lastFrame = DateTime.fromMillisecondsSinceEpoch(0);

  /// Exponential moving average of each cell's color (r, g, b).
  List<List<double>>? _smoothed;
  final LightingMonitor _monitor = LightingMonitor();
  LightingHint _lighting = LightingHint.ok;

  /// Cells currently washed out by glare, outlined on the grid.
  Set<int> _glare = const {};

  bool _torch = false;
  bool _hasTorch = true;

  /// White balance of the live preview dots, estimated from white stickers
  /// and kept across faces (the room light stays the same between them).
  WhiteBalance _balance = kNeutralBalance;

  /// Where [ScanLayout] put the grid on screen, and the full screen size:
  /// frames are sampled exactly under it. Written during layout only.
  Rect? _screenGrid;
  Size? _viewport;

  final AutoCaptureDetector _auto = AutoCaptureDetector();
  AutoCaptureReading _reading = AutoCaptureReading.searching;

  /// The face found in the last frame, outlined on the picture, and the
  /// size of that picture. Null while only the grid is read.
  FaceQuad? _found;
  Size? _picture;
  final Stopwatch _clock = Stopwatch()..start();
  StreamSubscription<({CameraFrame frame, Duration at})>? _feed;

  /// Where the last frame's grid is in the picture.
  Rect? _pictureGrid;

  /// Since when a scanned face is in view (frame time), and whether that is
  /// worth telling the user yet.
  Duration? _sameSince;
  bool _tellSame = false;

  /// Frames in a row without any face while the warning is up.
  int _sameMissed = 0;

  /// The check mark on the face just captured; a new key for every capture.
  ({FaceQuad face, Size preview, Key key})? _flash;

  Timer? _shutterPause;

  static const _frameInterval = Duration(milliseconds: 110);
  static const _smoothing = 0.45;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final feed = widget.feed;
    if (feed == null) {
      _start();
    } else {
      _feed = feed.frames.listen((f) {
        if (mounted) _process(f.frame, feed.preview, 0, f.at);
      });
    }
  }

  @override
  void didUpdateWidget(CameraScanView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.size != widget.size || oldWidget.face != widget.face) {
      final taken = _justCaptured;
      _justCaptured = null;
      _smoothed = null;
      _auto.nextFace(captured: taken);
      _reading = AutoCaptureReading.searching;
      _found = null;
      _sameSince = null;
      _tellSame = false;
    }
  }

  /// The colors just handed to [CameraScanView.onCapture], until the
  /// parent moves on to the next face.
  List<Rgb>? _justCaptured;

  void _capture(List<Rgb> colors) {
    _shutterPause?.cancel();
    _shutterPause = Timer(kShutterPause, () {
      if (mounted) setState(() => _shutterPause = null);
    });
    _justCaptured = colors;
    final grid = _pictureGrid;
    final picture = _picture;
    final face = _found ?? (grid == null ? null : FaceQuad.rect(grid));
    if (face != null && picture != null) {
      setState(() => _flash = (face: face, preview: picture, key: UniqueKey()));
    }
    widget.onCapture(colors);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _feed?.cancel();
    _shutterPause?.cancel();
    _stop();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      _stop();
    } else if (state == AppLifecycleState.resumed &&
        _controller == null &&
        widget.feed == null) {
      _start();
    }
  }

  Future<void> _start() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        widget.onUnavailable(CameraProblem.missing);
        return;
      }
      final camera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      final controller = CameraController(
        camera,
        ResolutionPreset.medium,
        enableAudio: false,
        imageFormatGroup: Platform.isIOS
            ? ImageFormatGroup.bgra8888
            : ImageFormatGroup.yuv420,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      _sensorOrientation = camera.sensorOrientation;
      await controller.startImageStream(_onFrame);
      var torch = false;
      if (widget.initialTorch) {
        try {
          await controller.setFlashMode(FlashMode.torch);
          torch = true;
        } on CameraException {
          _hasTorch = false;
        }
      }
      if (!mounted) return;
      setState(() {
        _controller = controller;
        _torch = torch;
      });
    } on CameraException catch (error) {
      if (!mounted) return;
      widget.onUnavailable(
        error.code.contains('Denied') || error.code.contains('denied')
            ? CameraProblem.denied
            : CameraProblem.failed,
      );
    }
  }

  Future<void> _toggleTorch() async {
    final controller = _controller;
    if (controller == null) return;
    final on = !_torch;
    try {
      await controller.setFlashMode(on ? FlashMode.torch : FlashMode.off);
      if (mounted) setState(() => _torch = on);
      widget.onTorchChanged?.call(on);
    } on CameraException {
      // No flash unit (front cameras, some tablets): hide the button.
      if (mounted) setState(() => _hasTorch = false);
    }
  }

  void _stop() {
    final controller = _controller;
    _controller = null;
    _torch = false;
    if (controller == null) return;
    if (controller.value.isStreamingImages) {
      controller.stopImageStream().catchError((_) {});
    }
    controller.dispose();
  }

  void _onFrame(CameraImage image) {
    final now = DateTime.now();
    if (_busy || now.difference(_lastFrame) < _frameInterval || !mounted) {
      return;
    }
    _busy = true;
    _lastFrame = now;
    try {
      final frame = _toFrame(image);
      if (frame == null) return;
      final value = _controller?.value;
      final upright = _uprightPreview();
      if (value == null || upright == null) return;
      _process(frame, upright, _rotation(value), _clock.elapsed);
    } finally {
      _busy = false;
    }
  }

  void _process(CameraFrame frame, Size upright, int rotation, Duration at) {
    final screenGrid = _screenGrid;
    final viewport = _viewport;
    // The preview covers the whole screen: sample what the on-screen
    // grid actually frames (the centered default before first layout).
    final grid = screenGrid == null || viewport == null || viewport.isEmpty
        ? gridRect(upright)
        : previewGridRect(
            viewport: viewport,
            grid: screenGrid,
            preview: upright,
          );
    final (:quad, :cells, :fits) = _locate(
      frame,
      grid: grid,
      visible: viewport == null || viewport.isEmpty
          ? const Rect.fromLTWH(0, 0, 1, 1)
          : previewGridRect(
              viewport: viewport,
              grid: Offset.zero & viewport,
              preview: upright,
            ),
      rotation: rotation,
    );
    // From the grid to a face elsewhere (or back): other stickers.
    final smoothed = (quad == null) == (_found == null) ? _smoothed : null;
    final next = [
      for (var i = 0; i < cells.length; i++)
        () {
          final c = cells[i].color;
          final sample = [c.r.toDouble(), c.g.toDouble(), c.b.toDouble()];
          if (smoothed == null || smoothed.length != cells.length) {
            return sample;
          }
          return [
            for (var k = 0; k < 3; k++)
              smoothed[i][k] + _smoothing * (sample[k] - smoothed[i][k]),
          ];
        }(),
    ];
    final lighting = _monitor.add(assessLighting(cells));
    final estimate = estimateWhiteBalance([
      for (final c in cells)
        if (c.glare < kGlareCellShare) c.color,
    ]);
    final reading = _auto.add(
      cells: [for (final c in cells) c.color],
      fits: fits,
      place: quad ?? FaceQuad.rect(grid),
      // This frame's own light: the smoothed hint lags behind.
      goodLight: assessLighting(cells) == LightingHint.ok,
      now: at,
      known: widget.known,
      paused: widget.paused,
    );
    if (reading.phase == AutoCapturePhase.sameFace) {
      _sameMissed = 0;
      final since = _sameSince ??= at;
      _tellSame =
          at - since >= (_auto.moved ? kSameFaceDelay : kSameFaceAfterCapture);
    } else if (!_tellSame ||
        reading.phase != AutoCapturePhase.searching ||
        ++_sameMissed > AutoCaptureDetector.graceFrames) {
      // Gone with the first frame of another face. A single blurred frame
      // of the same one does not make the warning blink.
      _sameSince = null;
      _tellSame = false;
    }
    _pictureGrid = grid;
    setState(() {
      _reading = reading;
      _found = quad;
      _picture = upright;
      if (estimate != null) {
        _balance = blendWhiteBalance(_balance, estimate, 0.3);
      }
      _smoothed = next;
      _lighting = lighting;
      _glare = lighting == LightingHint.glare ? glareCells(cells) : const {};
    });
    final colors = reading.colors;
    if (colors != null) _capture(colors);
  }

  /// Looks for the face: anywhere in the [visible] picture first, then
  /// where it was a moment ago, and last right under the [grid] (`quad` is
  /// null then).
  ({FaceQuad? quad, List<CellSample> cells, bool fits}) _locate(
    CameraFrame frame, {
    required Rect grid,
    required Rect visible,
    required int rotation,
  }) {
    final n = widget.size;
    final found = findFace(
      frame,
      n,
      sensorOrientation: rotation,
      visible: visible,
    );
    if (found != null) {
      return (quad: found.quad, cells: found.cells, fits: true);
    }
    ({List<CellSample> cells, FaceFit fit}) look(
      FaceQuad quad, {
      bool outline = false,
    }) {
      final cells = sampleFace(frame, n, quad, sensorOrientation: rotation);
      return (
        cells: cells,
        fit: assessFace(
          frame,
          n,
          quad,
          cells,
          sensorOrientation: rotation,
          outline: outline,
        ),
      );
    }

    final last = _found;
    if (last != null) {
      final (:cells, :fit) = look(last, outline: true);
      if (fit.fits(n) && fit.borders >= kMinFreeBorders) {
        return (quad: last, cells: cells, fits: true);
      }
    }
    final (:cells, :fit) = look(FaceQuad.rect(grid));
    return (quad: null, cells: cells, fits: fit.fits(n));
  }

  // Portrait on phones; tablets and foldables may run in landscape.
  int _rotation(CameraValue value) =>
      sensorToDisplayRotation(_sensorOrientation, value.deviceOrientation);

  /// The preview size as shown on screen (a quarter turn swaps the
  /// sensor's width and height).
  Size? _uprightPreview() {
    final value = _controller?.value;
    final preview = value?.previewSize;
    if (value == null || preview == null) return null;
    return _rotation(value) % 180 == 0
        ? preview
        : Size(preview.height, preview.width);
  }

  CameraFrame? _toFrame(CameraImage image) {
    final planes = [
      for (final p in image.planes)
        FramePlane(
          bytes: p.bytes,
          rowStride: p.bytesPerRow,
          pixelStride: p.bytesPerPixel ?? 1,
        ),
    ];
    final format = switch (image.format.group) {
      ImageFormatGroup.bgra8888 => FrameFormat.bgra8888,
      ImageFormatGroup.nv21 => FrameFormat.nv21,
      ImageFormatGroup.yuv420 when planes.length >= 3 => FrameFormat.yuv420,
      ImageFormatGroup.yuv420 when planes.length == 2 => FrameFormat.nv21,
      _ => null,
    };
    if (format == null) return null;
    return CameraFrame(
      width: image.width,
      height: image.height,
      format: format,
      planes: planes,
    );
  }

  /// The camera [picture] with the found face outlined on it.
  Widget? _withOutline(
    FaceQuad? face,
    double hold,
    List<Rgb>? colors,
    Widget? picture,
  ) {
    final size = _picture;
    return Stack(
      fit: StackFit.expand,
      children: [
        ?picture,
        if (face != null && size != null)
          FoundFaceOverlay(
            key: const ValueKey('scan-found-face'),
            n: widget.size,
            face: face,
            preview: size,
            colors: colors,
            glare: _glare,
            balance: _balance,
            hold: hold,
          ),
      ],
    );
  }

  List<Rgb>? get _currentColors => _smoothed
      ?.map((c) => (r: c[0].round(), g: c[1].round(), b: c[2].round()))
      .toList();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = _controller;
    final colors = _currentColors;
    final upright = _uprightPreview();
    final ready =
        controller != null && controller.value.isInitialized && upright != null;
    final holding =
        _reading.phase == AutoCapturePhase.holding && !widget.paused;
    final held = holding ? _reading.progress : 0.0;
    // A face that is done already is not locked onto.
    final scanned =
        widget.paused || _reading.phase == AutoCapturePhase.sameFace;
    final outlined = scanned ? null : _found;
    final flash = _flash;
    final warn = _tellSame && !widget.paused && flash == null;
    final pictureGrid = _pictureGrid;
    final picture = _picture;
    final warnFace =
        _found ?? (pictureGrid == null ? null : FaceQuad.rect(pictureGrid));
    final torch = ready && _hasTorch
        ? IconButton(
            key: const ValueKey('scan-torch-toggle'),
            tooltip: l10n.scanTorch,
            onPressed: _toggleTorch,
            style: IconButton.styleFrom(
              backgroundColor: _torch
                  ? AppColors.accentWarm.withValues(alpha: 0.35)
                  : Colors.white.withValues(alpha: 0.12),
            ),
            icon: Icon(
              _torch
                  ? Icons.flashlight_off_rounded
                  : Icons.flashlight_on_rounded,
              size: 20,
            ),
          )
        : null;
    // A big, prominent shutter: easy to hit while holding the cube.
    // Smaller on short phones, where the grid needs the room.
    final short = ScreenRoom.of(context) == ScreenRoom.tight;
    final shutter = SizedBox.square(
      dimension: short ? 64 : 84,
      child: FloatingActionButton.large(
        key: const ValueKey('scan-capture'),
        tooltip: l10n.scanCapture,
        elevation: 8,
        shape: const CircleBorder(
          side: BorderSide(color: Colors.white, width: 5),
        ),
        onPressed: colors == null || _shutterPause != null || widget.paused
            ? null
            : () => _capture(List.unmodifiable(colors)),
        child: Icon(Icons.camera_rounded, size: short ? 36 : 46),
      ),
    );
    return ScanLayout(
      background: ColoredBox(
        color: Colors.black,
        child: _withOutline(
          outlined,
          held,
          colors,
          ready
              // Full bleed: the preview covers the screen, cropping the
              // overflow; sampling maps the grid through the same crop.
              ? FittedBox(
                  fit: BoxFit.cover,
                  clipBehavior: Clip.hardEdge,
                  child: SizedBox.fromSize(
                    size: upright,
                    child: CameraPreview(controller),
                  ),
                )
              : widget.feed != null
              ? null
              : const Center(child: CircularProgressIndicator()),
        ),
      ),
      header: widget.headerBuilder(context, torch, holding ? colors : null),
      footer: widget.footerBuilder(context, shutter),
      grid: ScanGridOverlay(
        n: widget.size,
        // The dots belong to the face that was found, wherever it is.
        colors: _found == null ? colors : null,
        glare: _found == null ? _glare : const {},
        balance: _balance,
        hold: outlined == null ? held : 0,
        faded: outlined != null || warn,
      ),
      // Under the grid, never over it, and it never blocks a capture. In
      // good light the slot says the dots are only a preview.
      tip: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: flash != null
            ? const ScanStatusPill(
                key: ValueKey('scan-captured'),
                status: ScanStatus.captured,
              )
            : _lighting == LightingHint.ok
            ? switch (_reading.phase) {
                AutoCapturePhase.holding ||
                AutoCapturePhase.captured => const ScanStatusPill(
                  key: ValueKey('scan-hold-still'),
                  status: ScanStatus.holdStill,
                ),
                AutoCapturePhase.sameFace || AutoCapturePhase.searching =>
                  const ScanPreviewBadge(key: ValueKey('scan-preview-badge')),
              }
            : LightingTip(
                key: ValueKey(_lighting),
                hint: _lighting,
                torchOn: _torch,
                onTorch: _hasTorch ? _toggleTorch : null,
              ),
      ),
      onGridRect: (grid, viewport) {
        _screenGrid = grid;
        _viewport = viewport;
      },
      flash: flash != null
          ? CaptureFlash(
              key: flash.key,
              face: flash.face,
              preview: flash.preview,
              onDone: () => setState(() => _flash = null),
            )
          : warn && warnFace != null && picture != null
          ? SameFaceFrame(
              key: const ValueKey('scan-same-face-frame'),
              face: warnFace,
              preview: picture,
            )
          : null,
      warning: warn
          ? const SameFaceWarning(key: ValueKey('scan-same-face'))
          : null,
    );
  }
}

/// The alignment grid drawn over the preview, with each cell's live color.
/// Cell `row * n + col` is always drawn at physical column `col` counted
/// from the left, in every locale: it sits over the camera pixels it
/// samples, so an RTL layout must never mirror it.
class ScanGridOverlay extends StatelessWidget {
  const ScanGridOverlay({
    super.key,
    required this.n,
    required this.colors,
    this.glare = const {},
    this.balance = kNeutralBalance,
    this.hold = 0,
    this.faded = false,
  });

  final int n;
  final List<Rgb>? colors;

  /// Cells to outline as washed out by glare.
  final Set<int> glare;

  /// White balance applied to the preview dots.
  final WhiteBalance balance;

  /// How much of the hold before an automatic capture is done (0..1): the
  /// grid turns green and thick as it fills.
  final double hold;

  /// Steps back while a face is outlined somewhere in the picture.
  final bool faded;

  @override
  Widget build(BuildContext context) {
    // ScanLayout hands this a square exactly the size of the grid.
    return AnimatedOpacity(
      opacity: faded ? 0.25 : 1,
      duration: const Duration(milliseconds: 180),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          children: [
            for (var row = 0; row < n; row++)
              Expanded(
                child: Row(
                  children: [
                    for (var col = 0; col < n; col++)
                      Expanded(
                        child: _Cell(
                          key: ValueKey('scan-cell-${row * n + col}'),
                          color: colors?[row * n + col],
                          glare: glare.contains(row * n + col),
                          balance: balance,
                          hold: hold,
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The face found in the camera picture: a bright frame around it, thin
/// lines between its stickers and a dot with the color seen on each. Fills
/// the same box as the cover-fitted [preview] and follows the face smoothly
/// from frame to frame.
class FoundFaceOverlay extends StatelessWidget {
  const FoundFaceOverlay({
    super.key,
    required this.n,
    required this.face,
    required this.preview,
    this.colors,
    this.glare = const {},
    this.balance = kNeutralBalance,
    this.hold = 0,
  });

  final int n;
  final FaceQuad face;

  /// Size of the upright picture [face] was found in.
  final Size preview;
  final List<Rgb>? colors;
  final Set<int> glare;
  final WhiteBalance balance;

  /// How much of the hold before the capture is done (0..1).
  final double hold;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: TweenAnimationBuilder<FaceQuad>(
      tween: FaceQuadTween(face),
      duration: const Duration(milliseconds: 110),
      builder: (_, at, _) => CustomPaint(
        painter: _FoundFacePainter(
          n: n,
          face: at,
          preview: preview,
          dots: [
            for (final c in colors ?? const <Rgb>[])
              AppColors.stickers[nearestStickerColor(
                applyWhiteBalance(c, balance),
              )]!,
          ],
          glare: glare,
          hold: hold,
        ),
      ),
    ),
  );
}

class _FoundFacePainter extends CustomPainter {
  const _FoundFacePainter({
    required this.n,
    required this.face,
    required this.preview,
    required this.dots,
    required this.glare,
    required this.hold,
  });

  final int n;
  final FaceQuad face;
  final Size preview;
  final List<Color> dots;
  final Set<int> glare;
  final double hold;

  @override
  void paint(Canvas canvas, Size size) {
    final shown = coverRect(size, preview);
    Offset at(double u, double v) {
      final p = face.at(u, v);
      return shown.topLeft + Offset(p.dx * shown.width, p.dy * shown.height);
    }

    const color = AppColors.accentSecondary;
    final frame = Path()
      ..addPolygon([at(0, 0), at(1, 0), at(1, 1), at(0, 1)], true);
    canvas.drawPath(
      frame,
      Paint()..color = color.withValues(alpha: 0.08 + 0.14 * hold),
    );
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = color.withValues(alpha: 0.55);
    for (var i = 1; i < n; i++) {
      canvas
        ..drawLine(at(i / n, 0), at(i / n, 1), line)
        ..drawLine(at(0, i / n), at(1, i / n), line);
    }
    // A dark edge keeps the frame visible on green and white stickers.
    for (final (extra, paint) in [(3.0, Colors.black54), (0.0, color)]) {
      canvas.drawPath(
        frame,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = 4 + 3 * hold + extra
          ..color = paint,
      );
    }
    final cell = (at(1 / n, 0) - at(0, 0)).distance;
    final radius = (cell * 0.17).clamp(4.0, 9.0);
    for (var i = 0; i < dots.length; i++) {
      final center = at((i % n + 0.5) / n, (i ~/ n + 0.5) / n);
      canvas
        ..drawCircle(
          center,
          radius + 1.5,
          Paint()
            ..color = glare.contains(i) ? AppColors.accentWarm : Colors.white,
        )
        ..drawCircle(center, radius, Paint()..color = dots[i]);
    }
  }

  @override
  bool shouldRepaint(_FoundFacePainter old) =>
      old.face != face ||
      old.hold != hold ||
      old.n != n ||
      old.preview != preview ||
      !setEquals(old.glare, glare) ||
      !listEquals(old.dots, dots);
}

class _Cell extends StatelessWidget {
  const _Cell({
    super.key,
    required this.color,
    this.glare = false,
    this.balance = kNeutralBalance,
    this.hold = 0,
  });

  final Rgb? color;
  final bool glare;
  final WhiteBalance balance;
  final double hold;

  @override
  Widget build(BuildContext context) {
    final sample = color;
    final guess = sample == null
        ? null
        : AppColors.stickers[nearestStickerColor(
            applyWhiteBalance(sample, balance),
          )];
    return Container(
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: glare
              ? AppColors.accentWarm
              : Color.lerp(
                  Colors.white.withValues(alpha: 0.85),
                  AppColors.accentSecondary,
                  // Green is clearly on from the first held frame.
                  hold == 0 ? 0 : 0.5 + 0.5 * hold,
                )!,
          width: glare ? 3 : 2 + 2 * hold,
        ),
      ),
      // The dot sits at the geometric center of the cell: exactly where
      // the sampler reads the sticker, on every size up to 6x6.
      alignment: Alignment.center,
      child: guess == null
          ? null
          : LayoutBuilder(
              builder: (context, constraints) {
                final side = (constraints.biggest.shortestSide * 0.34).clamp(
                  8.0,
                  18.0,
                );
                return Container(
                  key: const ValueKey('scan-cell-dot'),
                  width: side,
                  height: side,
                  decoration: BoxDecoration(
                    color: guess,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                    boxShadow: const [
                      BoxShadow(color: Colors.black54, blurRadius: 2),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

/// Small pill under the grid in good light: the dots are a quick guess,
/// the real colors are worked out from all six faces together.
class ScanPreviewBadge extends StatelessWidget {
  const ScanPreviewBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return IgnorePointer(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.visibility_rounded,
              size: 12,
              color: Colors.white70,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                l10n.scanPreviewBadge,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: Colors.white70, height: 1.2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum ScanStatus { captured, holdStill }

/// Short, bold word under the grid while a face is being captured by
/// itself.
class ScanStatusPill extends StatelessWidget {
  const ScanStatusPill({super.key, required this.status});

  final ScanStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (Color color, IconData icon, String text) = switch (status) {
      ScanStatus.captured => (
        AppColors.accentSecondary,
        Icons.check_circle_rounded,
        l10n.scanCaptured,
      ),
      ScanStatus.holdStill => (
        AppColors.accentSecondary,
        Icons.center_focus_strong_rounded,
        l10n.scanHoldStill,
      ),
    };
    return IgnorePointer(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.72),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                text,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Mid-capture sticker color guess for one face (used by the scan guide),
/// white balanced like the live dots.
List<StickerColor> previewColors(
  List<Rgb> samples, {
  WhiteBalance balance = kNeutralBalance,
}) => [
  for (final s in samples) nearestStickerColor(applyWhiteBalance(s, balance)),
];
