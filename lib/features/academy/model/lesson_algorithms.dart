import 'package:flutter/foundation.dart';

import 'algorithms.dart';
import 'lesson.dart';
import 'move_chunks.dart';

/// Groups of moves worth a card of their own in a lesson's explanation:
/// the triggers and whole algorithms (not single turns or line-ups).
const Set<ChunkKind> kAlgorithmKinds = {
  ChunkKind.rightTrigger,
  ChunkKind.leftTrigger,
  ChunkKind.downTrigger,
  ChunkKind.yellowCross,
  ChunkKind.sune,
  ChunkKind.edgeSwap,
  ChunkKind.cornerCycle,
  ChunkKind.edgeRight,
  ChunkKind.edgeLeft,
  ChunkKind.tPerm,
  ChunkKind.uPerm,
  ChunkKind.yPerm,
  ChunkKind.centerCycle,
  ChunkKind.centerBar,
  ChunkKind.edgePair,
  ChunkKind.edgeLast,
  ChunkKind.edgeFlip,
  ChunkKind.ollParity,
  ChunkKind.pllParity,
};

/// One named algorithm a lesson uses: its kind (which gives its catchy
/// name) and its moves in notation.
@immutable
class LessonAlgorithm {
  const LessonAlgorithm(this.kind, this.moves);

  final ChunkKind kind;
  final String moves;

  @override
  bool operator ==(Object other) =>
      other is LessonAlgorithm && other.kind == kind && other.moves == moves;

  @override
  int get hashCode => Object.hash(kind, moves);
}

/// The named algorithms of [lesson], in the order they first appear in its
/// examples and practice rounds, each once. The middle-layer moves are
/// found as two halves and shown whole.
List<LessonAlgorithm> lessonAlgorithms(Lesson lesson) =>
    _cache.putIfAbsent(lesson.id, () {
      final sources = [
        for (final step in lesson.steps)
          for (final segment in step.segments) segment.moves,
        for (final walk in lesson.practice)
          for (final segment in walk.segments) segment.moves,
      ];
      final seen = <ChunkKind>{};
      final found = <LessonAlgorithm>[];
      for (final moves in sources) {
        final tokens = moves.trim().isEmpty
            ? const <String>[]
            : moves.trim().split(RegExp(r'\s+'));
        for (final chunk in chunkMoves(moves)) {
          if (!kAlgorithmKinds.contains(chunk.kind)) continue;
          if (!seen.add(chunk.kind)) continue;
          found.add(
            LessonAlgorithm(chunk.kind, switch (chunk.kind) {
              ChunkKind.edgeRight => kMiddleRight,
              ChunkKind.edgeLeft => kMiddleLeft,
              _ => tokens.sublist(chunk.start, chunk.end).join(' '),
            }),
          );
        }
      }
      return List.unmodifiable(found);
    });

final Map<String, List<LessonAlgorithm>> _cache = {};
