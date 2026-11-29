import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/cube/color_scheme.dart';
import '../../../core/cube/facelets.dart';
import 'scan_session.dart';

/// Opt-in "Report inaccurate scan": everything needed to replay a bad scan
/// offline (the raw 6 x n^2 sampled colors plus what the classifier and the
/// validator made of them). Stays on the device; the user can copy it.
@immutable
class ScanReport {
  const ScanReport({
    required this.session,
    required this.colorScheme,
    required this.createdAt,
  });

  final ScanSession session;
  final CubeColorScheme colorScheme;
  final DateTime createdAt;

  Map<String, Object?> toJson() {
    final s = session;
    final analysis = s.analysis;
    return {
      'format': 'cubementor-scan-report',
      'version': 1,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'size': s.size,
      'colorScheme': colorScheme.name,
      // Faces in facelet order (URFDLB), each row-major as seen on screen.
      'faceOrder': 'URFDLB',
      'scanOrder': [for (final f in kScanOrder) 'URFDLB'[f]],
      'samples': {
        for (var f = 0; f < 6; f++)
          if (s.samples[f] case final face?)
            'URFDLB'[f]: [
              for (final c in face) [c.r, c.g, c.b],
            ],
      },
      'facelets': s.stickers.map(stickerLetter).join(),
      'classified': analysis?.facelets,
      'issue': analysis?.issue.name,
      'invalid': analysis?.invalid ?? const <int>[],
      'uncertain': analysis?.uncertain ?? const <int>[],
      'confidence': s.confidence,
      'edited': s.edited.toList()..sort(),
    };
  }

  String encode() => const JsonEncoder.withIndent(' ').convert(toJson());
}

/// Where scan reports go.
abstract interface class ScanReportStore {
  /// Saves [report] and returns where it went (a file path).
  Future<String> save(ScanReport report);
}

/// JSON files under the app's private support directory
/// (`scan_reports/`), keeping the newest [keep].
class FileScanReportStore implements ScanReportStore {
  FileScanReportStore({this.keep = 20});

  final int keep;

  @override
  Future<String> save(ScanReport report) async {
    final base = await getApplicationSupportDirectory();
    final dir = Directory('${base.path}${Platform.pathSeparator}scan_reports');
    await dir.create(recursive: true);
    final stamp = report.createdAt
        .toUtc()
        .toIso8601String()
        .replaceAll(RegExp('[^0-9]'), '')
        .substring(0, 14);
    final file = File(
      '${dir.path}${Platform.pathSeparator}'
      'scan_${report.session.size}x${report.session.size}_$stamp.json',
    );
    await file.writeAsString(report.encode());
    final old = (await dir.list().where((e) => e is File).cast<File>().toList())
      ..sort((a, b) => b.path.compareTo(a.path));
    for (final stale in old.skip(keep)) {
      await stale.delete();
    }
    return file.path;
  }
}

final scanReportStoreProvider = Provider<ScanReportStore>(
  (ref) => FileScanReportStore(),
);
