import '../../../core/cube/color_scheme.dart';
import '../../../core/cube/cube_state.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/move_words.dart';
import 'move_chunks.dart';
import 'walkthrough.dart';

/// The color-specific sentence of [beat] ("Turn the top so the
/// white-green-orange corner sits right above its slot..."), with the
/// colors the user's cube shows ([scheme]). Empty when the beat has no cue.
String cueText(
  AppLocalizations l10n,
  WalkBeat beat, {
  CubeColorScheme scheme = CubeColorScheme.western,
}) {
  String color(StickerColor c) => colorName(l10n, c, scheme: scheme);
  String colors(List<StickerColor> list) =>
      list.map(color).join(l10n.pieceColorSeparator);
  final piece = colors(beat.piece);
  final sides = beat.sides;
  final a = sides.isEmpty ? '' : color(sides.first);
  final b = sides.length < 2 ? '' : color(sides[1]);
  final front = color(beat.front);
  final face = beat.face == null ? front : color(beat.face!);
  final pieceColor = beat.piece.isEmpty ? '' : color(beat.piece.first);
  return switch (beat.cue) {
    null => '',
    WalkCue.faceTurn => l10n.cueFaceTurn(face),
    WalkCue.trigger => l10n.cueTrigger(front),
    WalkCue.triggerBack => l10n.cueTriggerBack,
    WalkCue.sliceInner => l10n.cueSliceInner(face),
    WalkCue.sliceWide => l10n.cueSliceWide(face),
    WalkCue.turnCube => l10n.cueTurnCube(
      color(beat.nextTop),
      color(beat.nextFront),
    ),
    WalkCue.turnTop => l10n.cueTurnTop,
    WalkCue.alignTop => l10n.cueAlignTop,
    WalkCue.crossTop => l10n.cueCrossTop(piece, a),
    WalkCue.crossTopSide => l10n.cueCrossTopSide(piece, a),
    WalkCue.crossMiddle => l10n.cueCrossMiddle(piece, a),
    WalkCue.crossFlipped => l10n.cueCrossFlipped(piece, a),
    WalkCue.crossBottom => l10n.cueCrossBottom(piece, a),
    WalkCue.crossWrongSlot => l10n.cueCrossWrongSlot(piece, a),
    WalkCue.cornerTop => l10n.cueCornerTop(piece, a, b),
    WalkCue.cornerTwisted => l10n.cueCornerTwisted(piece),
    WalkCue.middleRight => l10n.cueMiddleRight(piece, a, b),
    WalkCue.middleLeft => l10n.cueMiddleLeft(piece, a, b),
    WalkCue.middleFlipped => l10n.cueMiddleFlipped(piece, a, b),
    WalkCue.middleWrongSlot => l10n.cueMiddleWrongSlot(piece, a, b),
    WalkCue.yellowLine => l10n.cueYellowLine(front),
    WalkCue.yellowL => l10n.cueYellowL(front),
    WalkCue.yellowDot => l10n.cueYellowDot(front),
    WalkCue.edgesMatch => l10n.cueEdgesMatch(piece, a),
    WalkCue.edgesSwap => l10n.cueEdgesSwap(front),
    WalkCue.edgesOpposite => l10n.cueEdgesOpposite(front),
    WalkCue.cornersCycle => l10n.cueCornersCycle(
      colors(beat.frontRight),
      front,
    ),
    WalkCue.cornersNone => l10n.cueCornersNone(front),
    WalkCue.twistCorner => l10n.cueTwistCorner(colors(beat.frontRight)),
    WalkCue.twistFour => l10n.cueTwistFour(colors(beat.frontRight)),
    WalkCue.twistNext => l10n.cueTwistNext,
    WalkCue.f2lPair => l10n.cueF2lPair(piece, colors(beat.edge), a, b),
    WalkCue.f2lStuck => l10n.cueF2lStuck(piece),
    WalkCue.ollSune => l10n.cueOllSune(front),
    WalkCue.ollSuneAgain => l10n.cueOllSuneAgain(front),
    WalkCue.ollNoneUp => l10n.cueOllNoneUp(front),
    WalkCue.ollTwoUp => l10n.cueOllTwoUp(front),
    WalkCue.pllCorners => l10n.cuePllCorners(front),
    WalkCue.pllEdges => l10n.cuePllEdges(colors(beat.backEdge)),
    WalkCue.pllEdgesAgain => l10n.cuePllEdgesAgain,
    WalkCue.pllNoEdge => l10n.cuePllNoEdge,
    WalkCue.twoSwapAdjacent => l10n.cueTwoSwapAdjacent(front),
    WalkCue.twoSwapDiagonal => l10n.cueTwoSwapDiagonal(front),
    WalkCue.centerCycle => l10n.cueCenterCycle(pieceColor),
    WalkCue.centerBar => l10n.cueCenterBar(pieceColor),
    WalkCue.edgePair => l10n.cueEdgePair(piece),
    WalkCue.edgeLast => l10n.cueEdgeLast(piece),
    WalkCue.edgeFlipped => l10n.cueEdgeFlipped(piece),
    WalkCue.parityOll => l10n.cueParityOll(front),
    WalkCue.parityPll => l10n.cueParityPll,
    WalkCue.parityCorners => l10n.cueParityCorners,
    WalkCue.parityFive => l10n.cueParityFive(front),
    WalkCue.parityInnerWing => l10n.cueParityInnerWing(front),
  };
}

/// Plain, catchy name of a group of moves ("Right Hook · 2 of 3"); empty
/// for a lone move, which the move boxes already show.
String chunkTitle(AppLocalizations l10n, MoveChunk chunk) {
  final name = switch (chunk.kind) {
    ChunkKind.topTurn => l10n.chunkTopTurn,
    ChunkKind.cubeTurn => l10n.chunkCubeTurn,
    ChunkKind.rightTrigger => l10n.chunkRightTrigger,
    ChunkKind.leftTrigger => l10n.chunkLeftTrigger,
    ChunkKind.downTrigger => l10n.chunkDownTrigger,
    ChunkKind.tuckIn => l10n.chunkTuckIn,
    ChunkKind.halfTurn => l10n.chunkHalfTurn,
    ChunkKind.yellowCross => l10n.chunkYellowCross,
    ChunkKind.sune => l10n.chunkSune,
    ChunkKind.edgeSwap => l10n.chunkEdgeSwap,
    ChunkKind.cornerCycle => l10n.chunkCornerCycle,
    ChunkKind.edgeRight => l10n.chunkEdgeRight,
    ChunkKind.edgeLeft => l10n.chunkEdgeLeft,
    ChunkKind.tPerm => l10n.chunkTPerm,
    ChunkKind.uPerm => l10n.chunkUPerm,
    ChunkKind.yPerm => l10n.chunkYPerm,
    ChunkKind.centerCycle => l10n.chunkCenterCycle,
    ChunkKind.centerBar => l10n.chunkCenterBar,
    ChunkKind.edgePair => l10n.chunkEdgePair,
    ChunkKind.edgeLast => l10n.chunkEdgeLast,
    ChunkKind.edgeFlip => l10n.chunkEdgeFlip,
    ChunkKind.ollParity => l10n.chunkParity,
    ChunkKind.pllParity => l10n.chunkPllParity,
    ChunkKind.move => '',
  };
  if (name.isEmpty || chunk.repeats < 2) return name;
  return l10n.chunkRepeat(name, chunk.repeat, chunk.repeats);
}

/// One or two short lines on why the group of moves on screen is played
/// right now ("Line up the white-orange edge above the orange center"),
/// with the colors the user's cube shows. Falls back to the stretch's
/// callout ([cueText]) where no finer reason applies.
String chunkCaption(
  AppLocalizations l10n,
  WalkBeat beat,
  MoveChunk chunk,
  List<MoveChunk> chunks, {
  CubeColorScheme scheme = CubeColorScheme.western,
}) {
  String color(StickerColor c) => colorName(l10n, c, scheme: scheme);
  String colors(List<StickerColor> list) =>
      list.map(color).join(l10n.pieceColorSeparator);
  final piece = colors(beat.piece);
  final sides = beat.sides;
  final a = sides.isEmpty ? '' : color(sides.first);
  final b = sides.length < 2 ? '' : color(sides[1]);
  final kind = chunk.kind;
  final index = chunks.indexOf(chunk);
  final first = index <= 0;
  final last = index == chunks.length - 1;
  final cue = cueText(l10n, beat, scheme: scheme);
  final hasPiece = beat.piece.isNotEmpty;

  if (kind == ChunkKind.cubeTurn && beat.cue != WalkCue.turnCube) {
    return l10n.capCubeTurn;
  }
  switch (beat.cue) {
    case WalkCue.crossTop ||
            WalkCue.crossMiddle ||
            WalkCue.crossFlipped ||
            WalkCue.crossWrongSlot
        when hasPiece:
      return switch (kind) {
        ChunkKind.topTurn => l10n.capCrossLineUp(piece, a),
        ChunkKind.halfTurn when last => l10n.capCrossDrop(a),
        ChunkKind.halfTurn => l10n.capCrossLift(piece),
        ChunkKind.tuckIn => l10n.capCrossOutOfMiddle(piece),
        ChunkKind.move => l10n.capCrossPopFlipped(piece),
        _ => cue,
      };
    case WalkCue.crossTopSide when hasPiece:
      // Line up, then right side down, front, right side back up.
      final turn = chunks
          .take(index + 1)
          .where((c) => c.kind == ChunkKind.move)
          .length;
      return switch ((kind, turn)) {
        (ChunkKind.topTurn, _) => l10n.capCrossSideLineUp(piece),
        (ChunkKind.move, 1) => l10n.capCrossSideDown(a),
        (ChunkKind.move, 2) => l10n.capCrossSideIn,
        (ChunkKind.move, 3) => l10n.capCrossSideRestore,
        _ => cue,
      };
    case WalkCue.cornerTop || WalkCue.cornerTwisted when hasPiece:
      return switch (kind) {
        ChunkKind.topTurn => l10n.capCornerLineUp(piece, a, b),
        ChunkKind.tuckIn => l10n.capCornerTuck,
        ChunkKind.rightTrigger when chunk.isLast => l10n.capCornerLast(piece),
        ChunkKind.rightTrigger
            when chunk.isFirst && beat.cue == WalkCue.cornerTwisted =>
          l10n.capCornerPop(piece),
        ChunkKind.rightTrigger => l10n.capCornerRepeat,
        _ => cue,
      };
    case WalkCue.middleRight ||
            WalkCue.middleLeft ||
            WalkCue.middleFlipped ||
            WalkCue.middleWrongSlot
        when hasPiece:
      // A stuck edge: the first insertion only pushes it out to the top.
      final popping =
          (beat.cue == WalkCue.middleFlipped ||
              beat.cue == WalkCue.middleWrongSlot) &&
          chunks.skip(index).any((c) => c.kind == ChunkKind.topTurn);
      return switch (kind) {
        ChunkKind.topTurn when popping || !first => l10n.capMiddleAgain(piece),
        ChunkKind.topTurn => l10n.capMiddleLineUp(piece, a),
        ChunkKind.edgeRight || ChunkKind.edgeLeft
            when popping && beat.cue == WalkCue.middleWrongSlot =>
          l10n.capMiddlePopWrong(piece),
        ChunkKind.edgeRight ||
        ChunkKind.edgeLeft when popping => l10n.capMiddlePopOut(piece),
        ChunkKind.edgeRight ||
        ChunkKind.edgeLeft when chunk.isFirst => l10n.capMiddleHalf1(piece),
        ChunkKind.edgeRight || ChunkKind.edgeLeft => l10n.capMiddleHalf2(a, b),
        _ => cue,
      };
    case WalkCue.yellowDot || WalkCue.yellowL || WalkCue.yellowLine:
      return switch ((kind, beat.cue)) {
        (ChunkKind.topTurn, WalkCue.yellowL) => l10n.capYellowAimL,
        (ChunkKind.topTurn, _) => l10n.capYellowAimLine,
        (_, WalkCue.yellowDot) => l10n.capYellowDot,
        (_, WalkCue.yellowL) => l10n.capYellowL,
        _ => l10n.capYellowLine,
      };
    case WalkCue.edgesMatch when hasPiece:
      return l10n.capEdgesTwoMatch(piece, a);
    case WalkCue.edgesSwap:
      return kind == ChunkKind.topTurn ? l10n.capTopTurn : l10n.capEdgesSwap;
    case WalkCue.edgesOpposite:
      return l10n.capEdgesOpposite;
    case WalkCue.cornersCycle when beat.frontRight.isNotEmpty:
      return l10n.capCornersHome(colors(beat.frontRight));
    case WalkCue.cornersNone:
      return l10n.capCornersNone;
    case WalkCue.twistCorner || WalkCue.twistFour:
      if (chunk.isFirst) return l10n.capTwist(colors(beat.frontRight));
      if (chunk.isLast) return l10n.capTwistDone;
      return l10n.capTwistKeepGoing;
    default:
      break;
  }
  if (kind == ChunkKind.topTurn &&
      cue.isEmpty &&
      beat.cue != WalkCue.faceTurn) {
    return l10n.capTopTurn;
  }
  return cue.isEmpty ? l10n.capTopTurn : cue;
}

/// One sentence on what a named algorithm of lesson [lessonId] does on the
/// cube ("Inserts the top-front edge into the right middle-layer slot"),
/// shown under its name on the lesson's algorithm cards; empty for groups
/// that are not named algorithms.
String algorithmPurpose(
  AppLocalizations l10n,
  String lessonId,
  int size,
  ChunkKind kind,
) => switch (kind) {
  ChunkKind.rightTrigger when lessonId == 'basics' =>
    l10n.algoPurposeRightTriggerIntro,
  ChunkKind.rightTrigger => l10n.algoPurposeRightTrigger,
  ChunkKind.leftTrigger => l10n.algoPurposeLeftTrigger,
  ChunkKind.downTrigger => l10n.algoPurposeDownTrigger,
  ChunkKind.edgeRight => l10n.algoPurposeEdgeRight,
  ChunkKind.edgeLeft => l10n.algoPurposeEdgeLeft,
  ChunkKind.yellowCross => l10n.algoPurposeYellowCross,
  ChunkKind.sune => l10n.algoPurposeSune,
  ChunkKind.edgeSwap => l10n.algoPurposeEdgeSwap,
  ChunkKind.cornerCycle => l10n.algoPurposeCornerCycle,
  ChunkKind.tPerm when size == 2 => l10n.algoPurposeTPermTwo,
  ChunkKind.tPerm => l10n.algoPurposeTPerm,
  ChunkKind.yPerm when size == 2 => l10n.algoPurposeYPermTwo,
  ChunkKind.yPerm => l10n.algoPurposeYPerm,
  ChunkKind.uPerm => l10n.algoPurposeUPerm,
  ChunkKind.centerBar => l10n.algoPurposeCenterBar,
  ChunkKind.centerCycle => l10n.algoPurposeCenterCycle,
  ChunkKind.edgePair => l10n.algoPurposeEdgePair,
  ChunkKind.edgeLast => l10n.algoPurposeEdgeLast,
  ChunkKind.edgeFlip => l10n.algoPurposeEdgeFlip,
  ChunkKind.ollParity when size == 5 => l10n.algoPurposeFiveParity,
  ChunkKind.ollParity => l10n.algoPurposeOllParity,
  ChunkKind.pllParity => l10n.algoPurposePllParity,
  ChunkKind.topTurn ||
  ChunkKind.cubeTurn ||
  ChunkKind.tuckIn ||
  ChunkKind.halfTurn ||
  ChunkKind.move => '',
};
