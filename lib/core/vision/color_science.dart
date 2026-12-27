import 'dart:math' as math;

import '../cube/cube_state.dart';

/// An 8-bit sRGB color sample.
typedef Rgb = ({int r, int g, int b});

/// CIELAB color (D65).
typedef Lab = ({double l, double a, double b});

/// Reference sRGB colors of a typical stickered cube (kept in sync with
/// `src/cpp/vision/color.cpp`).
const Map<StickerColor, Rgb> kReferenceStickerRgb = {
  StickerColor.white: (r: 245, g: 245, b: 245),
  StickerColor.yellow: (r: 255, g: 213, b: 0),
  StickerColor.green: (r: 0, g: 155, b: 72),
  StickerColor.blue: (r: 0, g: 70, b: 173),
  StickerColor.red: (r: 183, g: 18, b: 52),
  StickerColor.orange: (r: 255, g: 88, b: 0),
};

/// sRGB component to linear light, tabulated: the scanner converts
/// thousands of pixels per second.
final List<double> _linear = [
  for (var value = 0; value < 256; value++)
    value / 255.0 <= 0.04045
        ? value / 255.0 / 12.92
        : math.pow((value / 255.0 + 0.055) / 1.055, 2.4) as double,
];

double _toLinear(int value) => _linear[value];

double _labF(double t) => t > 216 / 24389
    ? math.pow(t, 1 / 3) as double
    : (24389 / 27 * t + 16) / 116;

/// sRGB to CIELAB (same formulas as the native scanner).
Lab labOf(Rgb rgb) {
  final r = _toLinear(rgb.r);
  final g = _toLinear(rgb.g);
  final b = _toLinear(rgb.b);
  final x = 0.4124564 * r + 0.3575761 * g + 0.1804375 * b;
  final y = 0.2126729 * r + 0.7151522 * g + 0.0721750 * b;
  final z = 0.0193339 * r + 0.1191920 * g + 0.9503041 * b;
  final fx = _labF(x / 0.95047);
  final fy = _labF(y);
  final fz = _labF(z / 1.08883);
  return (l: 116 * fy - 16, a: 500 * (fx - fy), b: 200 * (fy - fz));
}

final Map<StickerColor, Lab> _referenceLab = {
  for (final entry in kReferenceStickerRgb.entries)
    entry.key: labOf(entry.value),
};

/// Lighting-tolerant distance: lightness counts less than chromaticity.
double _distance2(Lab x, Lab y) {
  final dl = 0.45 * (x.l - y.l);
  final da = x.a - y.a;
  final db = x.b - y.b;
  return dl * dl + da * da + db * db;
}

/// Lighting-tolerant distance between two colors (see [_distance2]).
double labDistance(Lab x, Lab y) => math.sqrt(_distance2(x, y));

/// Closest standard sticker color to a single sample. Only used for the live
/// camera preview: the real classification clusters all faces together in
/// the native scanner.
StickerColor nearestStickerColor(Rgb rgb) {
  final lab = labOf(rgb);
  var best = StickerColor.white;
  var bestDistance = double.infinity;
  for (final entry in _referenceLab.entries) {
    final d = _distance2(lab, entry.value);
    if (d < bestDistance) {
      bestDistance = d;
      best = entry.key;
    }
  }
  return best;
}

/// Per-channel gains (linear light) that turn the light's white neutral: a
/// von Kries correction for the live preview dots only. The final colors
/// are classified relative to each other in the native scanner.
typedef WhiteBalance = ({double r, double g, double b});

const WhiteBalance kNeutralBalance = (r: 1.0, g: 1.0, b: 1.0);

/// Largest gain applied to one channel (a strongly tinted light).
const double kMaxBalanceGain = 3.0;

double _toSrgb(double linear) {
  final c = linear.clamp(0.0, 1.0);
  return c <= 0.0031308 ? 12.92 * c : 1.055 * math.pow(c, 1 / 2.4) - 0.055;
}

/// Estimates the light's white from [samples]: the brightest sample that is
/// close enough to neutral to be a white sticker under tinted light (every
/// linear channel at least a quarter of the strongest; yellow, orange and
/// red stickers have almost no blue). Null when no sample qualifies.
WhiteBalance? estimateWhiteBalance(Iterable<Rgb> samples) {
  ({double r, double g, double b})? best;
  var bestSum = 0.0;
  for (final s in samples) {
    final r = _toLinear(s.r), g = _toLinear(s.g), b = _toLinear(s.b);
    final hi = math.max(r, math.max(g, b));
    final lo = math.min(r, math.min(g, b));
    if (hi < 0.2 || lo < 0.25 * hi) continue;
    final sum = r + g + b;
    if (sum > bestSum) {
      bestSum = sum;
      best = (r: r, g: g, b: b);
    }
  }
  if (best == null) return null;
  final hi = math.max(best.r, math.max(best.g, best.b));
  double gain(double v) => (hi / v).clamp(1.0, kMaxBalanceGain);
  return (r: gain(best.r), g: gain(best.g), b: gain(best.b));
}

/// Blends two balances (exponential smoothing across frames).
WhiteBalance blendWhiteBalance(WhiteBalance from, WhiteBalance to, double t) =>
    (
      r: from.r + (to.r - from.r) * t,
      g: from.g + (to.g - from.g) * t,
      b: from.b + (to.b - from.b) * t,
    );

/// [rgb] corrected by [balance].
Rgb applyWhiteBalance(Rgb rgb, WhiteBalance balance) {
  int channel(int value, double gain) =>
      (_toSrgb(_toLinear(value) * gain) * 255).round().clamp(0, 255);
  return (
    r: channel(rgb.r, balance.r),
    g: channel(rgb.g, balance.g),
    b: channel(rgb.b, balance.b),
  );
}
