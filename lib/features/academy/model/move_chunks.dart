import 'package:flutter/foundation.dart';

import 'algorithms.dart';

/// What a short group of moves inside a demonstration does, so the lesson
/// can name it in plain words ("Right trigger") instead of letters.
enum ChunkKind {
  /// Only the top layer turns: lining a piece up or moving it away.
  topTurn,

  /// The whole cube turns in the hands.
  cubeTurn,

  /// R U R' U': up, left, down, right.
  rightTrigger,

  /// L' U' L U: up, right, down, left.
  leftTrigger,

  /// R' D' R D: twists a yellow corner.
  downTrigger,

  /// A side up, the top turns, the side back down (R U' R', F' U F...).
  tuckIn,

  /// One outer face turned twice (F2, R2...).
  halfTurn,

  // Named algorithms, played as one group.
  yellowCross,
  sune,
  edgeSwap,
  cornerCycle,
  edgeRight,
  edgeLeft,
  tPerm,
  uPerm,
  yPerm,
  centerCycle,
  centerBar,
  edgePair,
  edgeLast,

  /// R U R' F R' F' R: flips one edge in place (big-cube pairing).
  edgeFlip,

  /// Fixes one flipped edge (OLL parity, also the 5x5 edge parity).
  ollParity,

  /// Swaps two last-layer edges (PLL parity).
  pllParity,

  /// Any other single move (notation lessons, slices...).
  move,
}

/// One group of moves of a beat: moves [start] (inclusive) to [end]
/// (exclusive), counted inside the beat. Repeated groups of the same kind
/// in a row ("Right trigger ×3") carry their [repeat] number (from 1) out
/// of [repeats].
@immutable
class MoveChunk {
  const MoveChunk({
    required this.kind,
    required this.start,
    required this.end,
    this.repeat = 1,
    this.repeats = 1,
  });

  final ChunkKind kind;
  final int start;
  final int end;
  final int repeat;
  final int repeats;

  int get length => end - start;
  bool contains(int index) => index >= start && index < end;
  bool get isFirst => repeat == 1;
  bool get isLast => repeat == repeats;

  /// Whether the group is a named algorithm or trigger worth a title.
  bool get named =>
      kind != ChunkKind.move &&
      kind != ChunkKind.halfTurn &&
      kind != ChunkKind.topTurn &&
      kind != ChunkKind.cubeTurn;

  @override
  bool operator ==(Object other) =>
      other is MoveChunk &&
      other.kind == kind &&
      other.start == start &&
      other.end == end &&
      other.repeat == repeat &&
      other.repeats == repeats;

  @override
  int get hashCode => Object.hash(kind, start, end, repeat, repeats);
}

List<String> _tokens(String moves) =>
    moves.trim().isEmpty ? const [] : moves.trim().split(RegExp(r'\s+'));

/// Whole algorithms recognized as one group, longest first.
final List<(ChunkKind, List<String>)> _named = [
  for (final alg in [
    kSixPureParity,
    kFiveParity,
    kSixInnerWingParity,
    kBigOllParity,
    kSixOllParity,
  ])
    (ChunkKind.ollParity, _tokens(alg)),
  for (final alg in [kBigPllParity, kSixPllParity])
    (ChunkKind.pllParity, _tokens(alg)),
  (ChunkKind.yPerm, _tokens(kYPerm)),
  (ChunkKind.tPerm, _tokens(kTPerm)),
  (ChunkKind.uPerm, _tokens(kUPerm)),
  (ChunkKind.edgePair, _tokens(kEdgePair)),
  (ChunkKind.edgePair, _tokens(kSixEdgePair)),
  (ChunkKind.edgeFlip, _tokens(kEdgeFlip)),
  (ChunkKind.centerCycle, _tokens(kCenterCycle)),
  (ChunkKind.centerCycle, _tokens(kSixCenterCycle)),
  (ChunkKind.edgeSwap, _tokens(kEdgeSwap)),
  (ChunkKind.cornerCycle, _tokens(kCornerCycle)),
  (ChunkKind.sune, _tokens(kSune)),
  (ChunkKind.edgeLast, _tokens(kEdgeLast)),
  (ChunkKind.edgeLast, _tokens(kSixEdgeLast)),
  (ChunkKind.yellowCross, _tokens(kYellowCross)),
  (ChunkKind.rightTrigger, _tokens(kRightTrigger)),
  (ChunkKind.leftTrigger, _tokens(kLeftTrigger)),
  (ChunkKind.downTrigger, _tokens(kDownTrigger)),
];

/// The two halves of the middle-layer algorithms: the first takes the
/// slot out of the way, the second brings it back down with the edge.
final List<(ChunkKind, List<String>, List<String>)> _middle = [
  (ChunkKind.edgeRight, _tokens("U R U' R'"), _tokens("U' F' U F")),
  (ChunkKind.edgeRight, _tokens("R U' R'"), _tokens("U' F' U F")),
  (ChunkKind.edgeLeft, _tokens("U' L' U L"), _tokens("U F U' F'")),
  (ChunkKind.edgeLeft, _tokens("L' U L"), _tokens("U F U' F'")),
];

bool _at(List<String> tokens, int i, List<String> pattern) {
  if (i + pattern.length > tokens.length) return false;
  for (var k = 0; k < pattern.length; k++) {
    if (tokens[i + k] != pattern[k]) return false;
  }
  return true;
}

bool _isTop(String t) => t == 'U' || t == "U'" || t == 'U2';
bool _isRotation(String t) => RegExp(r"^[xyz]['2]?$").hasMatch(t);
bool _isOuter(String t) => RegExp(r"^[RLFBD]['2]?$").hasMatch(t);

/// An inner slice or wide turn of a big cube ("2R", "2-3Rw'", "3R").
bool _isInner(String t) => RegExp(r"^\d").hasMatch(t);

String _base(String t) => t.replaceAll(RegExp(r"['2]$"), '');
String _inverse(String t) => t.endsWith("'")
    ? t.substring(0, t.length - 1)
    : (t.endsWith('2') ? t : "$t'");

/// Splits the moves of a beat (notation, separated by spaces) into the
/// groups a learner thinks in: line-ups, triggers and whole algorithms.
List<MoveChunk> chunkMoves(String moves) {
  final tokens = _tokens(moves);
  final raw = <(ChunkKind, int, int)>[];
  var i = 0;
  while (i < tokens.length) {
    (ChunkKind, int)? found;
    for (final (kind, first, second) in _middle) {
      if (_at(tokens, i, first) && _at(tokens, i + first.length, second)) {
        // Two groups: the first half, then the second.
        raw.add((kind, i, i + first.length));
        found = (kind, i + first.length + second.length);
        raw.add((kind, i + first.length, found.$2));
        break;
      }
    }
    if (found != null) {
      i = found.$2;
      continue;
    }
    for (final (kind, pattern) in _named) {
      if (_at(tokens, i, pattern)) {
        found = (kind, i + pattern.length);
        break;
      }
    }
    if (found != null) {
      raw.add((found.$1, i, found.$2));
      i = found.$2;
      continue;
    }
    final t = tokens[i];
    if (_isTop(t)) {
      var j = i + 1;
      while (j < tokens.length && _isTop(tokens[j])) {
        j++;
      }
      raw.add((ChunkKind.topTurn, i, j));
      i = j;
      continue;
    }
    if (_isRotation(t)) {
      raw.add((ChunkKind.cubeTurn, i, i + 1));
      i++;
      continue;
    }
    // A side, the top, the same side back: tuck in or lift out (outer
    // faces), or slide a center bar (inner slices).
    if (i + 2 < tokens.length &&
        (_isOuter(t) || _isInner(t)) &&
        !t.endsWith('2') &&
        _isTop(tokens[i + 1]) &&
        tokens[i + 2] == _inverse(t)) {
      raw.add((_isInner(t) ? ChunkKind.centerBar : ChunkKind.tuckIn, i, i + 3));
      i += 3;
      continue;
    }
    if (_isOuter(t) && t.endsWith('2') && _base(t) != 'D') {
      raw.add((ChunkKind.halfTurn, i, i + 1));
      i++;
      continue;
    }
    raw.add((ChunkKind.move, i, i + 1));
    i++;
  }

  // Number repeated groups of the same named kind in a row.
  final chunks = <MoveChunk>[];
  var k = 0;
  while (k < raw.length) {
    final kind = raw[k].$1;
    var run = k + 1;
    final repeatable = kind != ChunkKind.move && kind != ChunkKind.topTurn;
    if (repeatable) {
      while (run < raw.length && raw[run].$1 == kind) {
        run++;
      }
    }
    final count = run - k;
    for (var r = 0; r < count; r++) {
      final (_, start, end) = raw[k + r];
      chunks.add(
        MoveChunk(
          kind: kind,
          start: start,
          end: end,
          repeat: r + 1,
          repeats: count,
        ),
      );
    }
    k = run;
  }
  return chunks;
}

/// The group holding move [index] of the beat (counted inside it), or the
/// last one once every move is played.
MoveChunk? chunkAt(List<MoveChunk> chunks, int index) {
  if (chunks.isEmpty) return null;
  for (final chunk in chunks) {
    if (chunk.contains(index)) return chunk;
  }
  return index < 0 ? chunks.first : chunks.last;
}

/// The hand triggers a chant keeps whole as one beat.
final List<List<String>> _beatTriggers = [
  _tokens(kRightTrigger),
  _tokens(kLeftTrigger),
  _tokens(kDownTrigger),
];

/// Splits an algorithm into the short beats a learner chants while
/// turning ("Up → Left → Down → Right · ..."): a hand trigger is one beat,
/// a whole-cube turn stands alone, other moves are grouped by up to four,
/// and a lone move is joined to the beat before it (unless that beat is a
/// trigger or a cube turn). Returns the index where each beat starts.
List<int> rhythmBeats(List<String> tokens) {
  const maxBeat = 4;
  final starts = <int>[];
  // Moves in the open beat; 0 = none open, a trigger or cube turn closed it.
  var open = 0;
  // Whether the last closed beat may take a lone move.
  var mergeable = false;
  var i = 0;
  while (i < tokens.length) {
    final trigger = _beatTriggers.firstWhere(
      (t) => _at(tokens, i, t),
      orElse: () => const [],
    );
    if (trigger.isNotEmpty || _isRotation(tokens[i])) {
      starts.add(i);
      i += trigger.isNotEmpty ? trigger.length : 1;
      open = 0;
      mergeable = false;
      continue;
    }
    if (open == 0 || open == maxBeat) {
      mergeable = open == maxBeat;
      starts.add(i);
      open = 0;
    }
    open++;
    i++;
    // A lone move closed by a trigger, a cube turn or the end joins the
    // beat before it.
    final closes =
        i == tokens.length ||
        _isRotation(tokens[i]) ||
        _beatTriggers.any((t) => _at(tokens, i, t));
    if (open == 1 && closes && mergeable && starts.length > 1) {
      starts.removeLast();
      open = 0;
      mergeable = false;
    }
  }
  return starts;
}
