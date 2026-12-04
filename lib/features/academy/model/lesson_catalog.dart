// Lesson catalogue (texts live in the ARB files so every lesson is fully
// localized). The beginner track follows the 3-layer / 7-sub-step
// syllabus, one lesson per sub-step, matching the guided solver.
//
// Every lesson has four stages: the concept (goal card and explanations),
// guided examples with color-specific callouts, realistic walkthroughs of
// the whole step (with bonus cases) and the choice of what comes next.
import '../../../core/cube/cube_state.dart';
import '../../../core/l10n/crown_words.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import 'algorithms.dart';
import 'lesson.dart';
import 'walkthrough.dart';

// Algorithms shared by several lessons (see `algorithms.dart`).
const _sexy = kRightTrigger;
const _sexy3 = "$_sexy $_sexy $_sexy";
const _sexy5 = "$_sexy3 $_sexy $_sexy";
const _middleRight = kMiddleRight;
const _middleLeft = kMiddleLeft;
const _yellowCross = kYellowCross;
const _sune = kSune;
const _edgeSwap = kEdgeSwap;
const _cornerCycle = kCornerCycle;
const _twist2 = "$kDownTrigger $kDownTrigger";
const _twist4 = "$_twist2 $_twist2";
const _tPerm = kTPerm;
const _uPerm = kUPerm;
const _diagonalSwap = kYPerm;
const _centerCycle = kCenterCycle;
const _edgePair = kEdgePair;
const _edgeLast = kEdgeLast;
const _edgeFlip = kEdgeFlip;

// Scrambles of everything a step has not reached yet. Each keeps the
// earlier steps solved: the cross (conjugated top turns), the first layer
// (middle-layer inserts), the first two layers (last-layer algorithms),
// the yellow cross (edge-preserving algorithms) or the centers (outer
// turns).
const _keepCross1 = "R U R' F' U2 F L U' L' B U2 B' R' U' R";
const _keepCross2 = "L U L' B U' B' R U2 R' F' U F";
const _keepFirstLayer =
    "U R U' R' U' F' U F U2 L' U L U F U' F' U' B U' B' U' R' U R";
const _keepTwoLayers =
    "$_sune U2 R U R' U' R' F R2 U' R' U' R U R' F' U $_yellowCross U'";
const _keepYellowCross = "$_sune U2 $_tPerm U R U2 R' U' R U' R' U";
const _keepYellowEdges = "$_cornerCycle $_twist2 U $_twist4 U'";
const _keepOll = "$_tPerm U2 $_uPerm";
const _keepCenters = "R U F' L2 D B' R2 U' F2 L' D2 B";

/// How each lesson's card picture leaves the cube: solved up to and
/// including the lesson and never further, so the next step is visibly not
/// done yet (the yellow cross with its side colors off their centers, the
/// yellow corners in place but twisted, a yellow top whose sides are still
/// mixed, edge pairs that are paired but not placed). Lessons not listed
/// show their stage solved, with yellow on top for last-layer steps.
const Map<String, String> kStageSetups = {
  'yellowCross': "z2 $_keepYellowCross U",
  'yellowCorners': "z2 $_twist2 U $_twist4 U'",
  'oll': "z2 $_keepOll",
  'twoOll': "z2 $_tPerm U",
  'bigEdges': _keepCenters,
  'fiveEdges': _keepCenters,
  'sixEdges': _keepCenters,
};

const _y = WalkCue.turnCube;

const _yellow = StickerColor.yellow;
const _white = StickerColor.white;
const _green = StickerColor.green;

/// The first layer's corners, one slot after another (a `y` turn brings
/// the next slot to the front right).
const List<WalkSegment> _cornerSlots = [
  WalkSegment("U R U' R'", WalkCue.cornerTop),
  WalkSegment('y', _y),
  WalkSegment("U2 $_sexy", WalkCue.cornerTop),
  WalkSegment('y', _y),
  WalkSegment(_sexy3, WalkCue.cornerTop),
  WalkSegment('y', _y),
  WalkSegment("U' $_sexy", WalkCue.cornerTop),
];

/// The same with a corner twisted in its own slot (bonus case).
const List<WalkSegment> _cornerSlotsTwisted = [
  WalkSegment("U' $_sexy", WalkCue.cornerTop),
  WalkSegment('y', _y),
  WalkSegment("$_sexy $_sexy", WalkCue.cornerTwisted, bonus: true),
  WalkSegment('y', _y),
  WalkSegment("U2 $_sexy3", WalkCue.cornerTop),
  WalkSegment('y', _y),
  WalkSegment("U R U' R'", WalkCue.cornerTop),
];

LessonStep _example(
  String id,
  String demo,
  WalkCue cue, {
  String setup = "z2",
  bool extra = false,
}) => LessonStep(
  id,
  setup: setup,
  demo: demo,
  top: setup.startsWith("z2") ? _yellow : _white,
  front: _green,
  cue: cue,
  extra: extra,
);

/// An example played in several called-out stretches, one real-cube case
/// from start to finish (e.g. dot, then L, then line).
LessonStep _case(
  String id,
  List<WalkSegment> parts, {
  String setup = "z2",
  bool extra = true,
}) => LessonStep(
  id,
  setup: setup,
  top: setup.startsWith("z2") ? _yellow : _white,
  front: _green,
  cue: parts.first.cue,
  extra: extra,
  parts: parts,
);

/// Orienting the last corners with Sune alone: with none or two yellow
/// corners up, the hold before the first Sune decides (yellow facing left,
/// or facing you, at the front left).
const List<LessonStep> _suneHoldCases = [
  LessonStep(
    'ollNoneUp',
    setup: 'z2',
    top: _yellow,
    front: _green,
    cue: WalkCue.ollNoneUp,
    extra: true,
    parts: [
      WalkSegment(_sune, WalkCue.ollNoneUp),
      WalkSegment(_sune, WalkCue.ollSune),
    ],
  ),
  LessonStep(
    'ollTwoUp',
    setup: 'z2',
    top: _yellow,
    front: _green,
    cue: WalkCue.ollTwoUp,
    extra: true,
    parts: [
      WalkSegment(_sune, WalkCue.ollTwoUp),
      WalkSegment(_sune, WalkCue.ollSune),
      WalkSegment("U2 $_sune", WalkCue.ollSuneAgain),
    ],
  ),
];

/// The 3x3 two-look OLL corner cases: two Sunes in a row, then the holds
/// for none or two corners up.
const List<LessonStep> _suneCases = [
  LessonStep(
    'twoSuneTwice',
    setup: 'z2',
    top: _yellow,
    front: _green,
    cue: WalkCue.ollSune,
    extra: true,
    parts: [
      WalkSegment(_sune, WalkCue.ollSune),
      WalkSegment("U2 $_sune", WalkCue.ollSuneAgain),
    ],
  ),
  ..._suneHoldCases,
];

/// PLL parity that shows up as two swapped corners and nothing else: the
/// parity swap with them at the front, then a quarter top turn and the
/// T-perm finish it like a 3x3.
LessonStep _parityCorners(String parity) => _case('parityCorners', [
  WalkSegment(parity, WalkCue.parityCorners),
  const WalkSegment("U'", WalkCue.turnTop),
  const WalkSegment(_tPerm, WalkCue.pllCorners),
  const WalkSegment('U', WalkCue.alignTop),
], setup: '');

/// Every lesson, in teaching order.
final List<Lesson> kLessons = List.unmodifiable([
  Lesson(
    id: 'basics',
    track: LessonTrack.beginner,
    size: 3,
    steps: [
      const LessonStep('basicsPieces', top: _white, front: _green),
      _example('basicsFaces', "R R' U U' F F'", WalkCue.faceTurn, setup: ''),
      _example('basicsPrime', "R' U2", WalkCue.faceTurn, setup: ''),
    ],
    practice: const [
      Walkthrough(
        segments: [
          WalkSegment('R', WalkCue.faceTurn),
          WalkSegment('U', WalkCue.faceTurn),
          WalkSegment('F', WalkCue.faceTurn),
          WalkSegment("L'", WalkCue.faceTurn),
        ],
      ),
      Walkthrough(
        segments: [
          WalkSegment(_sexy, WalkCue.trigger),
          WalkSegment(_sexy, WalkCue.trigger),
          WalkSegment(_sexy, WalkCue.trigger),
          WalkSegment(_sexy, WalkCue.trigger),
          WalkSegment(_sexy, WalkCue.trigger),
          WalkSegment(_sexy, WalkCue.triggerBack, bonus: true),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'cross',
    track: LessonTrack.beginner,
    size: 3,
    crown: 1,
    subStep: 1,
    steps: [
      const LessonStep('crossGoal', setup: "z2", top: _yellow, front: _green),
      _example('crossTop', "U F2", WalkCue.crossTop),
      // White facing sideways on top: a double turn would put it in
      // flipped, so it goes in from the side (right down, front, right up).
      _example('crossTopSide', "U' R' F R", WalkCue.crossTopSide, extra: true),
      _example('crossMiddle', "R U R' F2", WalkCue.crossMiddle),
      // Lifting the stray edge also drops the red one home; the callout
      // names the edge that lands last, the one this case is about.
      _example(
        'crossWrongSlot',
        "R2 U F2",
        WalkCue.crossWrongSlot,
        extra: true,
      ),
      _example(
        'crossFlipped',
        "F' R U R' F2",
        WalkCue.crossFlipped,
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        setup: "z2 $_keepCross1",
        segments: [
          WalkSegment("U F2", WalkCue.crossTop),
          WalkSegment("F U' F' R2", WalkCue.crossMiddle),
          WalkSegment("L2", WalkCue.crossTop),
          WalkSegment("U' B2", WalkCue.crossTop),
        ],
      ),
      Walkthrough(
        setup: "z2 $_keepCross2",
        segments: [
          WalkSegment("R U R' U2 B2", WalkCue.crossMiddle),
          WalkSegment("U2 R2", WalkCue.crossTop),
          WalkSegment("U L2", WalkCue.crossTop),
          WalkSegment("F' R U R' F2", WalkCue.crossFlipped, bonus: true),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'corners',
    track: LessonTrack.beginner,
    size: 3,
    crown: 1,
    subStep: 2,
    steps: [
      _example('cornersInsert', "U R U' R'", WalkCue.cornerTop),
      _example('cornersRight', _sexy, WalkCue.cornerTop, extra: true),
      _example('cornersRepeat', _sexy3, WalkCue.cornerTop),
      _example('cornersFacing', "U2 $_sexy5", WalkCue.cornerTop, extra: true),
      _example(
        'cornersStuck',
        "$_sexy $_sexy",
        WalkCue.cornerTwisted,
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        setup: "z2 $_keepFirstLayer $_keepTwoLayers y'",
        segments: _cornerSlots,
      ),
      Walkthrough(
        setup: "z2 $_keepTwoLayers $_keepFirstLayer y'",
        segments: _cornerSlotsTwisted,
      ),
    ],
  ),
  Lesson(
    id: 'middle',
    track: LessonTrack.beginner,
    size: 3,
    crown: 2,
    subStep: 1,
    steps: [
      _example('middleRight', _middleRight, WalkCue.middleRight),
      _example('middleLeft', _middleLeft, WalkCue.middleLeft),
      _example(
        'middleStuck',
        "L' U L U F U' F' U L' U L U F U' F'",
        WalkCue.middleFlipped,
        extra: true,
      ),
      // An edge in another edge's slot: a yellow top edge pushes it out
      // and it goes in where it belongs, then the edge left on top fills
      // the slot it came from.
      _case('middleWrongSlot', const [
        WalkSegment(
          "U R U' R' U' F' U F U L' U L U F U' F'",
          WalkCue.middleWrongSlot,
        ),
        WalkSegment(_middleRight, WalkCue.middleRight),
      ]),
    ],
    practice: const [
      Walkthrough(
        setup: "z2 $_keepTwoLayers y2",
        segments: [
          WalkSegment(_middleRight, WalkCue.middleRight),
          WalkSegment("L' U L U F U' F'", WalkCue.middleLeft),
          WalkSegment('y2', _y),
          WalkSegment("U' R U' R' U' F' U F", WalkCue.middleRight),
          WalkSegment(_middleLeft, WalkCue.middleLeft),
        ],
      ),
      Walkthrough(
        setup: "z2 $_keepTwoLayers U y2",
        segments: [
          WalkSegment("R U' R' U' F' U F", WalkCue.middleRight),
          WalkSegment(
            "L' U L U F U' F' U L' U L U F U' F'",
            WalkCue.middleFlipped,
            bonus: true,
          ),
          WalkSegment('y2', _y),
          WalkSegment(_middleRight, WalkCue.middleRight),
          WalkSegment("L' U L U F U' F'", WalkCue.middleLeft),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'yellowCross',
    track: LessonTrack.beginner,
    size: 3,
    crown: 3,
    subStep: 1,
    steps: [
      _example('yellowLine', _yellowCross, WalkCue.yellowLine),
      _case('yellowL', const [
        WalkSegment("U $_yellowCross", WalkCue.yellowL),
        WalkSegment(_yellowCross, WalkCue.yellowLine),
      ]),
      _case('yellowDot', const [
        WalkSegment(_yellowCross, WalkCue.yellowDot),
        WalkSegment("U2 $_yellowCross", WalkCue.yellowL),
        WalkSegment(_yellowCross, WalkCue.yellowLine),
      ]),
    ],
    practice: const [
      Walkthrough(
        setup: "z2 $_keepYellowCross",
        segments: [
          WalkSegment("U $_yellowCross", WalkCue.yellowL),
          WalkSegment(_yellowCross, WalkCue.yellowLine),
        ],
      ),
      Walkthrough(
        setup: "z2 $_keepYellowCross U",
        segments: [
          WalkSegment(_yellowCross, WalkCue.yellowDot, bonus: true),
          WalkSegment("U2 $_yellowCross", WalkCue.yellowL),
          WalkSegment(_yellowCross, WalkCue.yellowLine),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'yellowEdges',
    track: LessonTrack.beginner,
    size: 3,
    crown: 3,
    subStep: 2,
    steps: [
      _case('edgesAdjacent', const [
        WalkSegment("U'", WalkCue.edgesMatch),
        WalkSegment(_edgeSwap, WalkCue.edgesSwap),
      ], extra: false),
      _case('edgesOpposite', const [
        WalkSegment(_edgeSwap, WalkCue.edgesOpposite),
        WalkSegment('U2', WalkCue.edgesMatch),
        WalkSegment(_edgeSwap, WalkCue.edgesSwap),
      ]),
    ],
    practice: const [
      Walkthrough(
        setup: "z2 $_keepYellowEdges",
        segments: [
          WalkSegment("U'", WalkCue.edgesMatch),
          WalkSegment(_edgeSwap, WalkCue.edgesSwap),
        ],
      ),
      Walkthrough(
        setup: "z2 $_keepYellowEdges",
        segments: [
          WalkSegment(_edgeSwap, WalkCue.edgesOpposite, bonus: true),
          WalkSegment('U2', WalkCue.edgesMatch),
          WalkSegment(_edgeSwap, WalkCue.edgesSwap),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'yellowCorners',
    track: LessonTrack.beginner,
    size: 3,
    crown: 3,
    subStep: 3,
    steps: [
      _example('placeCorners', _cornerCycle, WalkCue.cornersCycle),
      _case('cornersTwice', const [
        WalkSegment(_cornerCycle, WalkCue.cornersCycle),
        WalkSegment(_cornerCycle, WalkCue.cornersCycle),
      ]),
      _case('cornersNoneHome', const [
        WalkSegment(_cornerCycle, WalkCue.cornersNone),
        WalkSegment('y', _y),
        WalkSegment(_cornerCycle, WalkCue.cornersCycle),
      ], setup: "z2 y"),
    ],
    practice: const [
      Walkthrough(
        setup: "z2 $_twist2 U $_twist4 U'",
        segments: [
          WalkSegment(_cornerCycle, WalkCue.cornersCycle),
          WalkSegment(_cornerCycle, WalkCue.cornersCycle),
        ],
      ),
      Walkthrough(
        setup: "z2 $_twist2 U2 $_twist4 U2 y",
        segments: [
          WalkSegment(_cornerCycle, WalkCue.cornersNone, bonus: true),
          WalkSegment('y', _y),
          WalkSegment(_cornerCycle, WalkCue.cornersCycle),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'twistCorners',
    track: LessonTrack.beginner,
    size: 3,
    crown: 3,
    subStep: 4,
    steps: [
      _case('twistCorners', const [
        WalkSegment(_twist2, WalkCue.twistCorner),
        WalkSegment('U', WalkCue.twistNext),
        WalkSegment(_twist4, WalkCue.twistFour),
        WalkSegment("U'", WalkCue.alignTop),
      ], extra: false),
      _case('twistMore', const [
        WalkSegment(_twist4, WalkCue.twistFour),
        WalkSegment('U2', WalkCue.twistNext),
        WalkSegment(_twist2, WalkCue.twistCorner),
        WalkSegment('U2', WalkCue.alignTop),
      ]),
      _case('twistThree', const [
        WalkSegment(_twist2, WalkCue.twistCorner),
        WalkSegment('U', WalkCue.twistNext),
        WalkSegment(_twist2, WalkCue.twistCorner),
        WalkSegment('U', WalkCue.twistNext),
        WalkSegment(_twist2, WalkCue.twistCorner),
        WalkSegment('U2', WalkCue.alignTop),
      ]),
      _case('twistAll', const [
        WalkSegment(_twist2, WalkCue.twistCorner),
        WalkSegment('U', WalkCue.twistNext),
        WalkSegment(_twist2, WalkCue.twistCorner),
        WalkSegment('U', WalkCue.twistNext),
        WalkSegment(_twist4, WalkCue.twistFour),
        WalkSegment('U', WalkCue.twistNext),
        WalkSegment(_twist4, WalkCue.twistFour),
        WalkSegment('U', WalkCue.alignTop),
      ]),
    ],
    practice: const [
      Walkthrough(
        setup: "z2",
        segments: [
          WalkSegment(_twist2, WalkCue.twistCorner),
          WalkSegment('U', WalkCue.twistNext),
          WalkSegment(_twist2, WalkCue.twistCorner),
          WalkSegment('U', WalkCue.twistNext),
          WalkSegment(_twist2, WalkCue.twistCorner),
          WalkSegment('U2', WalkCue.alignTop),
        ],
      ),
      Walkthrough(
        setup: "z2",
        segments: [
          WalkSegment(_twist4, WalkCue.twistFour, bonus: true),
          WalkSegment('U2', WalkCue.twistNext),
          WalkSegment(_twist2, WalkCue.twistCorner),
          WalkSegment('U2', WalkCue.alignTop),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'cfopIntro',
    track: LessonTrack.cfop,
    size: 3,
    steps: [
      const LessonStep(
        'cfopOverview',
        setup: "z2",
        top: _yellow,
        front: _green,
      ),
      // Simplest first: the two-move cross, then the three-move one.
      _example('cfopCrossTwo', "L2 D'", WalkCue.crossBottom, extra: true),
      _example('cfopCross', "R2 D F2", WalkCue.crossBottom),
    ],
    practice: const [
      Walkthrough(
        setup: "z2 $_keepCross2",
        segments: [
          WalkSegment("R2 D", WalkCue.crossBottom),
          WalkSegment("U F2", WalkCue.crossTop),
        ],
      ),
      Walkthrough(
        setup: "z2 $_keepCross1",
        segments: [
          WalkSegment("L2 D'", WalkCue.crossBottom),
          WalkSegment("U' B2", WalkCue.crossTop),
          WalkSegment("F' R U R' F2", WalkCue.crossFlipped, bonus: true),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'f2l',
    track: LessonTrack.cfop,
    size: 3,
    advanced: true,
    steps: [
      _example('f2lRight', "U R U' R'", WalkCue.f2lPair),
      _example('f2lLeft', "y' U' L' U L y", WalkCue.f2lPair),
      // White facing up: split the pair with a double top turn first.
      _example('f2lWhiteUp', "R U2 R' U' R U R'", WalkCue.f2lPair, extra: true),
      // Corner and edge apart on top: join them, then insert.
      _example(
        'f2lSplit',
        "U' R U R' U2 R U' R'",
        WalkCue.f2lPair,
        extra: true,
      ),
      // A piece stuck in a slot comes out to the top first.
      _example('f2lStuck', "R U' R' U R U' R'", WalkCue.f2lStuck, extra: true),
    ],
    practice: const [
      Walkthrough(
        setup: "z2 $_keepTwoLayers y'",
        segments: [
          WalkSegment("U R U' R'", WalkCue.f2lPair),
          WalkSegment('y', _y),
          WalkSegment("U' F' U F", WalkCue.f2lPair),
          WalkSegment('y', _y),
          WalkSegment("R U R'", WalkCue.f2lPair),
          WalkSegment('y', _y),
          WalkSegment("U R U' R'", WalkCue.f2lPair),
        ],
      ),
      Walkthrough(
        setup: "z2 $_keepTwoLayers y'",
        segments: [
          WalkSegment("R U' R' U R U' R'", WalkCue.f2lStuck, bonus: true),
          WalkSegment('y', _y),
          WalkSegment("U' R U R'", WalkCue.f2lPair),
          WalkSegment('y', _y),
          WalkSegment("F' U' F", WalkCue.f2lPair),
          WalkSegment('y', _y),
          WalkSegment("U R U' R'", WalkCue.f2lPair),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'oll',
    track: LessonTrack.cfop,
    size: 3,
    advanced: true,
    steps: [
      _example('yellowLine', _yellowCross, WalkCue.yellowLine),
      _case('yellowL', const [
        WalkSegment("U $_yellowCross", WalkCue.yellowL),
        WalkSegment(_yellowCross, WalkCue.yellowLine),
      ]),
      _case('yellowDot', const [
        WalkSegment(_yellowCross, WalkCue.yellowDot),
        WalkSegment("U2 $_yellowCross", WalkCue.yellowL),
        WalkSegment(_yellowCross, WalkCue.yellowLine),
      ]),
      _example('ollSune', _sune, WalkCue.ollSune),
      ..._suneCases,
    ],
    practice: const [
      Walkthrough(
        setup: "z2 $_keepOll",
        segments: [
          WalkSegment("U $_yellowCross", WalkCue.yellowLine),
          WalkSegment("U $_sune", WalkCue.ollSune),
        ],
      ),
      Walkthrough(
        setup: "z2 $_keepOll U",
        segments: [
          WalkSegment("U2 $_yellowCross", WalkCue.yellowL),
          WalkSegment(_yellowCross, WalkCue.yellowLine),
          WalkSegment(_sune, WalkCue.ollSune),
          WalkSegment("U2 $_sune", WalkCue.ollSuneAgain, bonus: true),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'pll',
    track: LessonTrack.cfop,
    size: 3,
    advanced: true,
    steps: [
      _example('pllT', _tPerm, WalkCue.pllCorners),
      // No headlights anywhere: two diagonal corners swap.
      _example(
        'pllDiagonal',
        _diagonalSwap,
        WalkCue.twoSwapDiagonal,
        extra: true,
      ),
      _example('pllU', _uPerm, WalkCue.pllEdges),
      // The edges went round the wrong way: once more.
      _case('pllUTwice', const [
        WalkSegment(_uPerm, WalkCue.pllEdges),
        WalkSegment(_uPerm, WalkCue.pllEdgesAgain),
      ]),
      // No edge matches (opposite or neighbor swaps): any side first.
      _case('pllNoEdge', const [
        WalkSegment(_uPerm, WalkCue.pllNoEdge),
        WalkSegment('U', WalkCue.turnTop),
        WalkSegment(_uPerm, WalkCue.pllEdges),
        WalkSegment("U'", WalkCue.alignTop),
      ]),
    ],
    practice: const [
      Walkthrough(
        setup: "z2",
        segments: [
          WalkSegment('U', WalkCue.turnTop),
          WalkSegment(_tPerm, WalkCue.pllCorners),
          WalkSegment('U2', WalkCue.turnTop),
          WalkSegment(_uPerm, WalkCue.pllEdges),
          WalkSegment('U', WalkCue.alignTop),
        ],
      ),
      Walkthrough(
        setup: "z2",
        segments: [
          WalkSegment(_uPerm, WalkCue.pllNoEdge, bonus: true),
          WalkSegment('U', WalkCue.turnTop),
          WalkSegment(_uPerm, WalkCue.pllEdges),
          WalkSegment("U'", WalkCue.alignTop),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'twoFirst',
    track: LessonTrack.twoByTwo,
    size: 2,
    steps: [
      const LessonStep('twoIntro', top: _white, front: _green),
      _example('cornersInsert', "U R U' R'", WalkCue.cornerTop),
      _example('cornersRight', _sexy, WalkCue.cornerTop, extra: true),
      _example('cornersRepeat', _sexy3, WalkCue.cornerTop, extra: true),
      _example('cornersFacing', "U2 $_sexy5", WalkCue.cornerTop, extra: true),
    ],
    practice: const [
      Walkthrough(setup: "z2 $_sune U $_tPerm y'", segments: _cornerSlots),
      Walkthrough(
        setup: "z2 $_sune $_yellowCross y'",
        segments: _cornerSlotsTwisted,
      ),
    ],
  ),
  Lesson(
    id: 'twoOll',
    track: LessonTrack.twoByTwo,
    size: 2,
    steps: [
      // The in-between step: the white side is done, so turn the cube
      // over (yellow up) and count the yellow stickers before any Sune.
      const LessonStep('twoFlip', setup: 'z2', top: _yellow, front: _green),
      _example('ollSune', _sune, WalkCue.ollSune),
      _case('twoSuneTwice', const [
        WalkSegment(_sune, WalkCue.ollSune),
        WalkSegment("U2 $_sune", WalkCue.ollSuneAgain),
      ]),
      ..._suneHoldCases,
    ],
    practice: const [
      Walkthrough(
        setup: "z2 $_tPerm",
        segments: [WalkSegment("U $_sune", WalkCue.ollSune)],
      ),
      Walkthrough(
        setup: "z2 $_tPerm",
        segments: [
          WalkSegment(_sune, WalkCue.ollSune),
          WalkSegment("U2 $_sune", WalkCue.ollSuneAgain, bonus: true),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'twoPbl',
    track: LessonTrack.twoByTwo,
    size: 2,
    advanced: true,
    steps: [
      _example('twoAdjacent', _tPerm, WalkCue.twoSwapAdjacent),
      _example('twoDiagonal', _diagonalSwap, WalkCue.twoSwapDiagonal),
    ],
    practice: const [
      Walkthrough(
        setup: "z2",
        segments: [
          WalkSegment('U', WalkCue.turnTop),
          WalkSegment(_tPerm, WalkCue.twoSwapAdjacent),
          WalkSegment('U', WalkCue.alignTop),
        ],
      ),
      Walkthrough(
        setup: "z2",
        segments: [
          WalkSegment(_diagonalSwap, WalkCue.twoSwapDiagonal, bonus: true),
          WalkSegment('U2', WalkCue.alignTop),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'bigIntro',
    track: LessonTrack.bigCubes,
    size: 4,
    steps: [
      const LessonStep('bigPieces', top: _white, front: _green),
      _example('bigSlices', "Rw Rw' 2R 2R'", WalkCue.sliceWide, setup: ''),
      _example(
        'bigSlicesInner',
        "2R 2R' 2U 2U'",
        WalkCue.sliceInner,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        segments: [
          WalkSegment('2R', WalkCue.sliceInner),
          WalkSegment('Uw', WalkCue.sliceWide),
          WalkSegment("2R'", WalkCue.sliceInner),
          WalkSegment("Uw'", WalkCue.sliceWide),
        ],
      ),
      Walkthrough(
        segments: [
          WalkSegment('Rw', WalkCue.sliceWide),
          WalkSegment('U', WalkCue.faceTurn),
          WalkSegment("Rw'", WalkCue.sliceWide),
          WalkSegment("2F'", WalkCue.sliceInner),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'bigCenters',
    track: LessonTrack.bigCubes,
    size: 4,
    advanced: true,
    steps: [
      // First center, then the opposite one: bars slid in with a slice.
      _example('bigCenterBar', "2R U 2R'", WalkCue.centerBar, setup: ''),
      _example('bigCenterCycle', _centerCycle, WalkCue.centerCycle, setup: ''),
      _example(
        'lastTwoCenters',
        "2R U2 2R'",
        WalkCue.centerBar,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        setup: "$_keepCenters y",
        segments: [
          WalkSegment(_centerCycle, WalkCue.centerCycle),
          WalkSegment('y', _y),
          WalkSegment(_centerCycle, WalkCue.centerCycle),
        ],
      ),
      Walkthrough(
        setup: _keepCenters,
        segments: [
          WalkSegment("2R U2 2R'", WalkCue.centerBar, bonus: true),
          WalkSegment(_centerCycle, WalkCue.centerCycle),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'bigEdges',
    track: LessonTrack.bigCubes,
    size: 4,
    advanced: true,
    steps: [
      _example('bigEdgePair', _edgePair, WalkCue.edgePair, setup: ''),
      _example(
        'bigEdgeLast',
        _edgeLast,
        WalkCue.edgeLast,
        setup: '',
        extra: true,
      ),
      _example(
        'edgeFlipped',
        "$_edgeFlip $_edgePair",
        WalkCue.edgeFlipped,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        setup: "$_keepCenters y",
        segments: [
          WalkSegment(_edgePair, WalkCue.edgePair),
          WalkSegment('y', _y),
          WalkSegment(_edgePair, WalkCue.edgePair),
        ],
      ),
      Walkthrough(
        setup: _keepCenters,
        segments: [
          WalkSegment(_edgePair, WalkCue.edgePair),
          WalkSegment(_edgeLast, WalkCue.edgeLast, bonus: true),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'bigSolve',
    track: LessonTrack.bigCubes,
    size: 4,
    advanced: true,
    steps: [
      _example('bigAsThree', "U R U' R'", WalkCue.cornerTop, setup: ''),
      _example('bigWhiteUp', _sexy3, WalkCue.cornerTop, setup: '', extra: true),
    ],
    practice: const [
      Walkthrough(setup: "z2 $_keepFirstLayer y'", segments: _cornerSlots),
      Walkthrough(
        setup: "z2 $_keepFirstLayer y'",
        segments: _cornerSlotsTwisted,
      ),
    ],
  ),
  Lesson(
    id: 'bigParity',
    track: LessonTrack.bigCubes,
    size: 4,
    advanced: true,
    steps: [
      _example('bigOllParity', _bigOllParity, WalkCue.parityOll, setup: ''),
      _example('bigPllParity', _bigPllParity, WalkCue.parityPll, setup: ''),
      _parityCorners(_bigPllParity),
    ],
    practice: const [
      Walkthrough(
        setup: _keepCenters,
        segments: [WalkSegment(_fiveParity, WalkCue.parityOll)],
      ),
      Walkthrough(
        setup: "$_keepCenters U2",
        segments: [WalkSegment(_bigPllParity, WalkCue.parityPll, bonus: true)],
      ),
    ],
  ),
  Lesson(
    id: 'fiveIntro',
    track: LessonTrack.fiveByFive,
    size: 5,
    steps: [
      const LessonStep('fivePieces', top: _white, front: _green),
      _example(
        'fiveSlices',
        "Rw Rw' 2R 2R' 3R 3R'",
        WalkCue.sliceWide,
        setup: '',
      ),
      _example(
        'fiveSlicesInner',
        "3R 3R' 3U 3U'",
        WalkCue.sliceInner,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        segments: [
          WalkSegment('2R', WalkCue.sliceInner),
          WalkSegment('3U', WalkCue.sliceInner),
          WalkSegment("2R'", WalkCue.sliceInner),
          WalkSegment("3U'", WalkCue.sliceInner),
        ],
      ),
      Walkthrough(
        segments: [
          WalkSegment('Rw', WalkCue.sliceWide),
          WalkSegment('U', WalkCue.faceTurn),
          WalkSegment("Rw'", WalkCue.sliceWide),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'fiveCenters',
    track: LessonTrack.fiveByFive,
    size: 5,
    advanced: true,
    steps: [
      _example('fiveCenterBar', "2R U 2R'", WalkCue.centerBar, setup: ''),
      _example('fiveCenterSwap', _centerCycle, WalkCue.centerCycle, setup: ''),
      _example(
        'lastTwoCenters',
        "2R U2 2R'",
        WalkCue.centerBar,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        setup: _keepCenters,
        segments: [
          WalkSegment("2R U 2R'", WalkCue.centerBar),
          WalkSegment(_centerCycle, WalkCue.centerCycle),
        ],
      ),
      Walkthrough(
        setup: _keepCenters,
        segments: [
          WalkSegment(_centerCycle, WalkCue.centerCycle),
          WalkSegment("2R U2 2R'", WalkCue.centerBar, bonus: true),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'fiveEdges',
    track: LessonTrack.fiveByFive,
    size: 5,
    advanced: true,
    steps: [
      _example('fiveEdgePair', _edgePair, WalkCue.edgePair, setup: ''),
      _example('fiveEdgeLast', _edgeLast, WalkCue.edgeLast, setup: ''),
      _example(
        'edgeFlipped',
        "$_edgeFlip $_edgePair",
        WalkCue.edgeFlipped,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        setup: "$_keepCenters y",
        segments: [
          WalkSegment(_edgePair, WalkCue.edgePair),
          WalkSegment('y', _y),
          WalkSegment(_edgePair, WalkCue.edgePair),
        ],
      ),
      Walkthrough(
        setup: _keepCenters,
        segments: [
          WalkSegment(_edgePair, WalkCue.edgePair),
          WalkSegment(_edgeLast, WalkCue.edgeLast, bonus: true),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'fiveSolve',
    track: LessonTrack.fiveByFive,
    size: 5,
    advanced: true,
    steps: [
      _example('fiveAsThree', "U R U' R'", WalkCue.cornerTop, setup: ''),
      _example(
        'fiveWhiteUp',
        _sexy3,
        WalkCue.cornerTop,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(setup: "z2 $_keepFirstLayer y'", segments: _cornerSlots),
      Walkthrough(
        setup: "z2 $_keepFirstLayer y'",
        segments: _cornerSlotsTwisted,
      ),
    ],
  ),
  Lesson(
    id: 'fiveParity',
    track: LessonTrack.fiveByFive,
    size: 5,
    advanced: true,
    steps: [
      _example('fiveEdgeParity', _fiveParity, WalkCue.parityFive, setup: ''),
      _example(
        'fiveEdgeParityBack',
        "U2 $_fiveParity U2",
        WalkCue.parityFive,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        setup: _keepCenters,
        segments: [WalkSegment(_fiveParity, WalkCue.parityFive)],
      ),
      Walkthrough(
        setup: "$_keepCenters U2",
        segments: [WalkSegment(_fiveParity, WalkCue.parityFive, bonus: true)],
      ),
    ],
  ),
  Lesson(
    id: 'sixIntro',
    track: LessonTrack.sixBySix,
    size: 6,
    steps: [
      const LessonStep('sixPieces', top: _white, front: _green),
      _example(
        'sixSlices',
        "3Rw 3Rw' 2R 2R' 3R 3R'",
        WalkCue.sliceWide,
        setup: '',
      ),
      _example(
        'sixSlicesInner',
        "3R 3R' 2U 2U'",
        WalkCue.sliceInner,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        segments: [
          WalkSegment('3R', WalkCue.sliceInner),
          WalkSegment('2U', WalkCue.sliceInner),
          WalkSegment("3R'", WalkCue.sliceInner),
          WalkSegment("2U'", WalkCue.sliceInner),
        ],
      ),
      Walkthrough(
        segments: [
          WalkSegment('3Rw', WalkCue.sliceWide),
          WalkSegment('U', WalkCue.faceTurn),
          WalkSegment("3Rw'", WalkCue.sliceWide),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'sixCenters',
    track: LessonTrack.sixBySix,
    size: 6,
    advanced: true,
    steps: [
      _example('sixCenterBar', "2-3Rw U 2-3Rw'", WalkCue.centerBar, setup: ''),
      _example(
        'sixCenterSwap',
        _sixCenterCycle,
        WalkCue.centerCycle,
        setup: '',
      ),
      _example(
        'lastTwoCenters',
        "3R U2 3R'",
        WalkCue.centerBar,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        setup: _keepCenters,
        segments: [
          WalkSegment("2-3Rw U 2-3Rw'", WalkCue.centerBar),
          WalkSegment(_sixCenterCycle, WalkCue.centerCycle),
        ],
      ),
      Walkthrough(
        setup: _keepCenters,
        segments: [
          WalkSegment(_sixCenterCycle, WalkCue.centerCycle),
          WalkSegment("3R U2 3R'", WalkCue.centerBar, bonus: true),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'sixEdges',
    track: LessonTrack.sixBySix,
    size: 6,
    advanced: true,
    steps: [
      _example('sixEdgePair', _sixEdgePair, WalkCue.edgePair, setup: ''),
      _example('sixEdgeLast', _sixEdgeLast, WalkCue.edgeLast, setup: ''),
      _example(
        'edgeFlipped',
        "$_edgeFlip $_sixEdgePair",
        WalkCue.edgeFlipped,
        setup: '',
        extra: true,
      ),
    ],
    practice: const [
      Walkthrough(
        setup: "$_keepCenters y",
        segments: [
          WalkSegment(_sixEdgePair, WalkCue.edgePair),
          WalkSegment('y', _y),
          WalkSegment(_sixEdgePair, WalkCue.edgePair),
        ],
      ),
      Walkthrough(
        setup: _keepCenters,
        segments: [
          WalkSegment(_sixEdgePair, WalkCue.edgePair),
          WalkSegment(_sixEdgeLast, WalkCue.edgeLast, bonus: true),
        ],
      ),
    ],
  ),
  Lesson(
    id: 'sixSolve',
    track: LessonTrack.sixBySix,
    size: 6,
    advanced: true,
    steps: [
      _example('sixAsThree', "U R U' R'", WalkCue.cornerTop, setup: ''),
      _example('sixWhiteUp', _sexy3, WalkCue.cornerTop, setup: '', extra: true),
    ],
    practice: const [
      Walkthrough(setup: "z2 $_keepFirstLayer y'", segments: _cornerSlots),
      Walkthrough(
        setup: "z2 $_keepFirstLayer y'",
        segments: _cornerSlotsTwisted,
      ),
    ],
  ),
  Lesson(
    id: 'sixParity',
    track: LessonTrack.sixBySix,
    size: 6,
    advanced: true,
    steps: [
      // Four wings or two: which parity fix the flipped edge needs. The
      // cube shows the inner-wing case (see `WingParityRule`).
      const LessonStep(
        'sixWingRule',
        setup: _sixInnerWingParityInverse,
        top: _white,
        front: _green,
      ),
      _example('sixOllParity', _sixOllParity, WalkCue.parityOll, setup: ''),
      _example(
        'sixInnerWingParity',
        _sixInnerWingParity,
        WalkCue.parityInnerWing,
        setup: '',
      ),
      _example('sixPllParity', _sixPllParity, WalkCue.parityPll, setup: ''),
      _parityCorners(_sixPllParity),
    ],
    practice: const [
      Walkthrough(
        setup: _keepCenters,
        segments: [WalkSegment(_sixPureParity, WalkCue.parityOll)],
      ),
      Walkthrough(
        setup: "$_keepCenters U2",
        segments: [WalkSegment(_sixPllParity, WalkCue.parityPll, bonus: true)],
      ),
    ],
  ),
]);

const _bigOllParity = kBigOllParity;
const _bigPllParity = kBigPllParity;
const _fiveParity = kFiveParity;
const _sixCenterCycle = kSixCenterCycle;
const _sixEdgePair = kSixEdgePair;
const _sixEdgeLast = kSixEdgeLast;
const _sixOllParity = kSixOllParity;
const _sixPllParity = kSixPllParity;
const _sixInnerWingParity = kSixInnerWingParity;

/// [_sixInnerWingParity] undone: a solved cube with the two inner wings of
/// the front top edge flipped.
const _sixInnerWingParityInverse =
    "3R2 B2 3L F2 3R' F2 U2 3R' U2 3R U2 3L' U2 B2 3R2";

const _sixPureParity = kSixPureParity;

Lesson? _lessonById(String id) {
  for (final lesson in kLessons) {
    if (lesson.id == id) return lesson;
  }
  return null;
}

/// The big step number of [lesson] in its track (1, 2, 3...): the 3x3
/// beginner's method counts its 7 sub-steps, other tracks every lesson.
/// Zero for the beginner warm-up ("Meet the cube"), which has no step.
int lessonStepNumber(Lesson lesson) {
  if (lesson.track == LessonTrack.beginner && lesson.crown == 0) return 0;
  final peers = [
    for (final l in kLessons)
      if (l.track == lesson.track &&
          (lesson.track != LessonTrack.beginner || l.crown > 0))
        l,
  ];
  return peers.indexOf(lesson) + 1;
}

/// The beginner lesson teaching sub-step [crown].[subStep], if any.
Lesson? lessonForSubStep(int crown, int subStep) {
  for (final lesson in kLessons) {
    if (lesson.crown == crown && lesson.subStep == subStep) return lesson;
  }
  return null;
}

/// One plain sentence on what the cube looks like after a lesson.
String introGoalText(AppLocalizations l10n, String id) => switch (id) {
  'basics' => l10n.introGoalBasics,
  'cross' => l10n.introGoalCross,
  'corners' => l10n.introGoalCorners,
  'middle' => l10n.introGoalMiddle,
  'yellowCross' => l10n.introGoalYellowCross,
  'yellowEdges' => l10n.introGoalYellowEdges,
  'yellowCorners' => l10n.introGoalYellowCorners,
  'twistCorners' => l10n.introGoalTwistCorners,
  'cfopIntro' => l10n.introGoalCfopIntro,
  'f2l' => l10n.introGoalF2l,
  'oll' => l10n.introGoalOll,
  'pll' => l10n.introGoalPll,
  'twoFirst' => l10n.introGoalTwoFirst,
  'twoOll' => l10n.introGoalTwoOll,
  'twoPbl' => l10n.introGoalTwoPbl,
  'bigIntro' => l10n.introGoalBigIntro,
  'bigCenters' => l10n.introGoalBigCenters,
  'bigEdges' => l10n.introGoalBigEdges,
  'bigSolve' => l10n.introGoalBigSolve,
  'bigParity' => l10n.introGoalBigParity,
  'fiveIntro' => l10n.introGoalFiveIntro,
  'fiveCenters' => l10n.introGoalFiveCenters,
  'fiveEdges' => l10n.introGoalFiveEdges,
  'fiveSolve' => l10n.introGoalFiveSolve,
  'fiveParity' => l10n.introGoalFiveParity,
  'sixIntro' => l10n.introGoalSixIntro,
  'sixCenters' => l10n.introGoalSixCenters,
  'sixEdges' => l10n.introGoalSixEdges,
  'sixSolve' => l10n.introGoalSixSolve,
  'sixParity' => l10n.introGoalSixParity,
  _ => '',
};

/// Two or three short lines (one per bullet) on how a lesson gets there.
String introHowText(AppLocalizations l10n, String id) => switch (id) {
  'basics' => l10n.introHowBasics,
  'cross' => l10n.introHowCross,
  'corners' => l10n.introHowCorners,
  'middle' => l10n.introHowMiddle,
  'yellowCross' => l10n.introHowYellowCross,
  'yellowEdges' => l10n.introHowYellowEdges,
  'yellowCorners' => l10n.introHowYellowCorners,
  'twistCorners' => l10n.introHowTwistCorners,
  'cfopIntro' => l10n.introHowCfopIntro,
  'f2l' => l10n.introHowF2l,
  'oll' => l10n.introHowOll,
  'pll' => l10n.introHowPll,
  'twoFirst' => l10n.introHowTwoFirst,
  'twoOll' => l10n.introHowTwoOll,
  'twoPbl' => l10n.introHowTwoPbl,
  'bigIntro' => l10n.introHowBigIntro,
  'bigCenters' => l10n.introHowBigCenters,
  'bigEdges' => l10n.introHowBigEdges,
  'bigSolve' => l10n.introHowBigSolve,
  'bigParity' => l10n.introHowBigParity,
  'fiveIntro' => l10n.introHowFiveIntro,
  'fiveCenters' => l10n.introHowFiveCenters,
  'fiveEdges' => l10n.introHowFiveEdges,
  'fiveSolve' => l10n.introHowFiveSolve,
  'fiveParity' => l10n.introHowFiveParity,
  'sixIntro' => l10n.introHowSixIntro,
  'sixCenters' => l10n.introHowSixCenters,
  'sixEdges' => l10n.introHowSixEdges,
  'sixSolve' => l10n.introHowSixSolve,
  'sixParity' => l10n.introHowSixParity,
  _ => '',
};

/// How to hold the cube for a lesson, in one or two sentences.
String introHoldText(AppLocalizations l10n, String id) => switch (id) {
  'basics' => l10n.introHoldBasics,
  'cross' => l10n.introHoldCross,
  'corners' => l10n.introHoldCorners,
  'middle' => l10n.introHoldMiddle,
  'yellowCross' => l10n.introHoldYellowCross,
  'yellowEdges' => l10n.introHoldYellowEdges,
  'yellowCorners' => l10n.introHoldYellowCorners,
  'twistCorners' => l10n.introHoldTwistCorners,
  'cfopIntro' => l10n.introHoldCfopIntro,
  'f2l' => l10n.introHoldF2l,
  'oll' => l10n.introHoldOll,
  'pll' => l10n.introHoldPll,
  'twoFirst' => l10n.introHoldTwoFirst,
  'twoOll' => l10n.introHoldTwoOll,
  'twoPbl' => l10n.introHoldTwoPbl,
  'bigIntro' => l10n.introHoldBigIntro,
  'bigCenters' => l10n.introHoldBigCenters,
  'bigEdges' => l10n.introHoldBigEdges,
  'bigSolve' => l10n.introHoldBigSolve,
  'bigParity' => l10n.introHoldBigParity,
  'fiveIntro' => l10n.introHoldFiveIntro,
  'fiveCenters' => l10n.introHoldFiveCenters,
  'fiveEdges' => l10n.introHoldFiveEdges,
  'fiveSolve' => l10n.introHoldFiveSolve,
  'fiveParity' => l10n.introHoldFiveParity,
  'sixIntro' => l10n.introHoldSixIntro,
  'sixCenters' => l10n.introHoldSixCenters,
  'sixEdges' => l10n.introHoldSixEdges,
  'sixSolve' => l10n.introHoldSixSolve,
  'sixParity' => l10n.introHoldSixParity,
  _ => '',
};

/// Why a lesson's method works, in one or two sentences.
String introWhyText(AppLocalizations l10n, String id) => switch (id) {
  'basics' => l10n.introWhyBasics,
  'cross' => l10n.introWhyCross,
  'corners' => l10n.introWhyCorners,
  'middle' => l10n.introWhyMiddle,
  'yellowCross' => l10n.introWhyYellowCross,
  'yellowEdges' => l10n.introWhyYellowEdges,
  'yellowCorners' => l10n.introWhyYellowCorners,
  'twistCorners' => l10n.introWhyTwistCorners,
  'cfopIntro' => l10n.introWhyCfopIntro,
  'f2l' => l10n.introWhyF2l,
  'oll' => l10n.introWhyOll,
  'pll' => l10n.introWhyPll,
  'twoFirst' => l10n.introWhyTwoFirst,
  'twoOll' => l10n.introWhyTwoOll,
  'twoPbl' => l10n.introWhyTwoPbl,
  'bigIntro' => l10n.introWhyBigIntro,
  'bigCenters' => l10n.introWhyBigCenters,
  'bigEdges' => l10n.introWhyBigEdges,
  'bigSolve' => l10n.introWhyBigSolve,
  'bigParity' => l10n.introWhyBigParity,
  'fiveIntro' => l10n.introWhyFiveIntro,
  'fiveCenters' => l10n.introWhyFiveCenters,
  'fiveEdges' => l10n.introWhyFiveEdges,
  'fiveSolve' => l10n.introWhyFiveSolve,
  'fiveParity' => l10n.introWhyFiveParity,
  'sixIntro' => l10n.introWhySixIntro,
  'sixCenters' => l10n.introWhySixCenters,
  'sixEdges' => l10n.introWhySixEdges,
  'sixSolve' => l10n.introWhySixSolve,
  'sixParity' => l10n.introWhySixParity,
  _ => '',
};

/// Localized title of a lesson. Beginner's-method lessons are named after
/// their sub-step, exactly as the guided solver shows it ("3.3 ...").
String lessonTitle(AppLocalizations l10n, String id) {
  final lesson = _lessonById(id);
  if (lesson != null && lesson.crown > 0) {
    return '${lesson.subStepLabel} '
        '${subStepTitle(l10n, lesson.crown, lesson.subStep)}';
  }
  return _lessonTitle(l10n, id);
}

/// A lesson's name without its sub-step number ("White cross"), for
/// places that show the number on its own.
String lessonName(AppLocalizations l10n, String id) {
  final lesson = _lessonById(id);
  if (lesson != null && lesson.crown > 0) {
    return subStepTitle(l10n, lesson.crown, lesson.subStep);
  }
  return _lessonTitle(l10n, id);
}

String _lessonTitle(AppLocalizations l10n, String id) => switch (id) {
  'basics' => l10n.lessonBasics,
  'cfopIntro' => l10n.lessonCfopIntro,
  'f2l' => l10n.lessonF2l,
  'oll' => l10n.lessonOll,
  'pll' => l10n.lessonPll,
  'twoFirst' => l10n.lessonTwoFirst,
  'twoOll' => l10n.lessonTwoOll,
  'twoPbl' => l10n.lessonTwoPbl,
  'bigIntro' => l10n.lessonBigIntro,
  'bigCenters' => l10n.lessonBigCenters,
  'bigEdges' => l10n.lessonBigEdges,
  'bigSolve' => l10n.lessonBigSolve,
  'bigParity' => l10n.lessonBigParity,
  'fiveIntro' => l10n.lessonFiveIntro,
  'fiveCenters' => l10n.lessonFiveCenters,
  'fiveEdges' => l10n.lessonFiveEdges,
  'fiveSolve' => l10n.lessonFiveSolve,
  'fiveParity' => l10n.lessonFiveParity,
  'sixIntro' => l10n.lessonSixIntro,
  'sixCenters' => l10n.lessonSixCenters,
  'sixEdges' => l10n.lessonSixEdges,
  'sixSolve' => l10n.lessonSixSolve,
  'sixParity' => l10n.lessonSixParity,
  _ => id,
};

/// Localized one-line summary of a lesson (a sub-step's goal for the
/// beginner's method).
String lessonDescription(AppLocalizations l10n, String id) {
  final lesson = _lessonById(id);
  if (lesson != null && lesson.crown > 0) {
    return subStepGoal(l10n, lesson.crown, lesson.subStep);
  }
  return _lessonDescription(l10n, id);
}

String _lessonDescription(AppLocalizations l10n, String id) => switch (id) {
  'basics' => l10n.lessonBasicsDesc,
  'cfopIntro' => l10n.lessonCfopIntroDesc,
  'f2l' => l10n.lessonF2lDesc,
  'oll' => l10n.lessonOllDesc,
  'pll' => l10n.lessonPllDesc,
  'twoFirst' => l10n.lessonTwoFirstDesc,
  'twoOll' => l10n.lessonTwoOllDesc,
  'twoPbl' => l10n.lessonTwoPblDesc,
  'bigIntro' => l10n.lessonBigIntroDesc,
  'bigCenters' => l10n.lessonBigCentersDesc,
  'bigEdges' => l10n.lessonBigEdgesDesc,
  'bigSolve' => l10n.lessonBigSolveDesc,
  'bigParity' => l10n.lessonBigParityDesc,
  'fiveIntro' => l10n.lessonFiveIntroDesc,
  'fiveCenters' => l10n.lessonFiveCentersDesc,
  'fiveEdges' => l10n.lessonFiveEdgesDesc,
  'fiveSolve' => l10n.lessonFiveSolveDesc,
  'fiveParity' => l10n.lessonFiveParityDesc,
  'sixIntro' => l10n.lessonSixIntroDesc,
  'sixCenters' => l10n.lessonSixCentersDesc,
  'sixEdges' => l10n.lessonSixEdgesDesc,
  'sixSolve' => l10n.lessonSixSolveDesc,
  'sixParity' => l10n.lessonSixParityDesc,
  _ => id,
};

/// Localized title of a lesson step.
String lessonStepTitle(AppLocalizations l10n, String id) => switch (id) {
  'basicsPieces' => l10n.stepBasicsPieces,
  'basicsFaces' => l10n.stepBasicsFaces,
  'basicsPrime' => l10n.stepBasicsPrime,
  'crossGoal' => l10n.stepCrossGoal,
  'crossTop' => l10n.stepCrossTop,
  'crossTopSide' => l10n.stepCrossTopSide,
  'crossMiddle' => l10n.stepCrossMiddle,
  'cornersInsert' => l10n.stepCornersInsert,
  'cornersRepeat' => l10n.stepCornersRepeat,
  'middleRight' => l10n.stepMiddleRight,
  'middleLeft' => l10n.stepMiddleLeft,
  'yellowCross' => l10n.stepYellowCross,
  'yellowEdges' => l10n.stepYellowEdges,
  'placeCorners' => l10n.stepPlaceCorners,
  'twistCorners' => l10n.stepTwistCorners,
  'cfopOverview' => l10n.stepCfopOverview,
  'cfopCross' => l10n.stepCfopCross,
  'cfopCrossTwo' => l10n.stepCfopCrossTwo,
  'f2lRight' => l10n.stepF2lRight,
  'f2lLeft' => l10n.stepF2lLeft,
  'ollSune' => l10n.stepOllSune,
  'pllT' => l10n.stepPllT,
  'pllU' => l10n.stepPllU,
  'twoIntro' => l10n.stepTwoIntro,
  'twoFlip' => l10n.stepTwoFlip,
  'twoAdjacent' => l10n.stepTwoAdjacent,
  'twoDiagonal' => l10n.stepTwoDiagonal,
  'bigPieces' => l10n.stepBigPieces,
  'bigSlices' => l10n.stepBigSlices,
  'bigSlicesInner' ||
  'fiveSlicesInner' ||
  'sixSlicesInner' => l10n.stepSlicesInner,
  'bigCenterCycle' => l10n.stepBigCenterCycle,
  'bigEdgePair' => l10n.stepBigEdgePair,
  'bigEdgeLast' => l10n.stepFiveEdgeLast,
  'bigAsThree' => l10n.stepBigAsThree,
  'bigWhiteUp' || 'fiveWhiteUp' || 'sixWhiteUp' => l10n.stepCornersRepeat,
  'bigOllParity' => l10n.stepBigOllParity,
  'bigPllParity' => l10n.stepBigPllParity,
  'fivePieces' => l10n.stepFivePieces,
  'fiveSlices' => l10n.stepFiveSlices,
  'fiveCenterBar' => l10n.stepFiveCenterBar,
  'fiveCenterSwap' => l10n.stepFiveCenterSwap,
  'fiveEdgePair' => l10n.stepFiveEdgePair,
  'fiveEdgeLast' => l10n.stepFiveEdgeLast,
  'fiveAsThree' => l10n.stepFiveAsThree,
  'fiveEdgeParity' => l10n.stepFiveEdgeParity,
  'fiveEdgeParityBack' => l10n.stepFiveEdgeParityBack,
  'sixPieces' => l10n.stepSixPieces,
  'sixSlices' => l10n.stepSixSlices,
  'sixCenterBar' => l10n.stepSixCenterBar,
  'sixCenterSwap' => l10n.stepSixCenterSwap,
  'sixEdgePair' => l10n.stepSixEdgePair,
  'sixEdgeLast' => l10n.stepSixEdgeLast,
  'sixAsThree' => l10n.stepSixAsThree,
  'sixWingRule' => l10n.stepSixWingRule,
  'sixOllParity' => l10n.stepSixOllParity,
  'sixInnerWingParity' => l10n.stepSixInnerWingParity,
  'sixPllParity' => l10n.stepSixPllParity,
  'crossWrongSlot' => l10n.stepCrossWrongSlot,
  'crossFlipped' => l10n.stepCrossFlipped,
  'cornersFacing' => l10n.stepCornersFacing,
  'cornersStuck' => l10n.stepCornersStuck,
  'middleStuck' => l10n.stepMiddleStuck,
  'yellowLine' => l10n.stepYellowLine,
  'yellowL' => l10n.stepYellowL,
  'yellowDot' => l10n.stepYellowDot,
  'edgesAdjacent' => l10n.stepEdgesAdjacent,
  'edgesOpposite' => l10n.stepEdgesOpposite,
  'cornersTwice' => l10n.stepCornersTwice,
  'cornersNoneHome' => l10n.stepCornersNoneHome,
  'twistMore' => l10n.stepTwistMore,
  'twoSuneTwice' => l10n.stepTwoSuneTwice,
  'cornersRight' => l10n.stepCornersRight,
  'middleWrongSlot' => l10n.stepMiddleWrongSlot,
  'twistThree' => l10n.stepTwistThree,
  'twistAll' => l10n.stepTwistAll,
  'f2lWhiteUp' => l10n.stepF2lWhiteUp,
  'f2lSplit' => l10n.stepF2lSplit,
  'f2lStuck' => l10n.stepF2lStuck,
  'ollNoneUp' => l10n.stepOllNoneUp,
  'ollTwoUp' => l10n.stepOllTwoUp,
  'pllDiagonal' => l10n.stepPllDiagonal,
  'pllUTwice' => l10n.stepPllUTwice,
  'pllNoEdge' => l10n.stepPllNoEdge,
  'bigCenterBar' => l10n.stepBigCenterBar,
  'lastTwoCenters' => l10n.stepLastTwoCenters,
  'edgeFlipped' => l10n.stepEdgeFlipped,
  'parityCorners' => l10n.stepParityCorners,
  _ => id,
};

/// Localized explanation of a lesson step.
String lessonStepBody(AppLocalizations l10n, String id) => switch (id) {
  'basicsPieces' => l10n.stepBasicsPiecesBody,
  'basicsFaces' => l10n.stepBasicsFacesBody,
  'basicsPrime' => l10n.stepBasicsPrimeBody,
  'crossGoal' => l10n.stepCrossGoalBody,
  'crossTop' => l10n.stepCrossTopBody,
  'crossTopSide' => l10n.stepCrossTopSideBody,
  'crossMiddle' => l10n.stepCrossMiddleBody,
  'cornersInsert' => l10n.stepCornersInsertBody,
  'cornersRepeat' => l10n.stepCornersRepeatBody,
  'middleRight' => l10n.stepMiddleRightBody,
  'middleLeft' => l10n.stepMiddleLeftBody,
  'yellowCross' => l10n.stepYellowCrossBody,
  'yellowEdges' => l10n.stepYellowEdgesBody,
  'placeCorners' => l10n.stepPlaceCornersBody,
  'twistCorners' => l10n.stepTwistCornersBody,
  'cfopOverview' => l10n.stepCfopOverviewBody,
  'cfopCross' || 'cfopCrossTwo' => l10n.stepCfopCrossBody,
  'f2lRight' => l10n.stepF2lRightBody,
  'f2lLeft' => l10n.stepF2lLeftBody,
  'ollSune' => l10n.stepOllSuneBody,
  'pllT' => l10n.stepPllTBody,
  'pllU' => l10n.stepPllUBody,
  'twoIntro' => l10n.stepTwoIntroBody,
  'twoFlip' => l10n.stepTwoFlipBody,
  'twoAdjacent' => l10n.stepTwoAdjacentBody,
  'twoDiagonal' => l10n.stepTwoDiagonalBody,
  'bigPieces' => l10n.stepBigPiecesBody,
  'bigSlices' || 'bigSlicesInner' => l10n.stepBigSlicesBody,
  'bigCenterCycle' => l10n.stepBigCenterCycleBody,
  'bigEdgePair' || 'bigEdgeLast' => l10n.stepBigEdgePairBody,
  'bigAsThree' || 'bigWhiteUp' => l10n.stepBigAsThreeBody,
  'bigOllParity' => l10n.stepBigOllParityBody,
  'bigPllParity' => l10n.stepBigPllParityBody,
  'fivePieces' => l10n.stepFivePiecesBody,
  'fiveSlices' || 'fiveSlicesInner' => l10n.stepFiveSlicesBody,
  'fiveCenterBar' => l10n.stepFiveCenterBarBody,
  'fiveCenterSwap' => l10n.stepFiveCenterSwapBody,
  'fiveEdgePair' => l10n.stepFiveEdgePairBody,
  'fiveEdgeLast' => l10n.stepFiveEdgeLastBody,
  'fiveAsThree' || 'fiveWhiteUp' => l10n.stepFiveAsThreeBody,
  'fiveEdgeParity' || 'fiveEdgeParityBack' => l10n.stepFiveEdgeParityBody,
  'sixPieces' => l10n.stepSixPiecesBody,
  'sixSlices' || 'sixSlicesInner' => l10n.stepSixSlicesBody,
  'sixCenterBar' => l10n.stepSixCenterBarBody,
  'sixCenterSwap' => l10n.stepSixCenterSwapBody,
  'sixEdgePair' => l10n.stepSixEdgePairBody,
  'sixEdgeLast' => l10n.stepSixEdgeLastBody,
  'sixAsThree' || 'sixWhiteUp' => l10n.stepSixAsThreeBody,
  'sixWingRule' => l10n.stepSixWingRuleBody,
  'sixOllParity' => l10n.stepSixOllParityBody,
  'sixInnerWingParity' => l10n.stepSixInnerWingParityBody,
  'sixPllParity' => l10n.stepSixPllParityBody,
  'crossWrongSlot' => l10n.stepCrossMiddleBody,
  'crossFlipped' => l10n.stepCrossMiddleBody,
  'cornersFacing' => l10n.stepCornersRepeatBody,
  'cornersStuck' => l10n.stepCornersRepeatBody,
  'middleStuck' => l10n.stepMiddleLeftBody,
  'yellowLine' => l10n.stepYellowCrossBody,
  'yellowL' => l10n.stepYellowCrossBody,
  'yellowDot' => l10n.stepYellowCrossBody,
  'edgesAdjacent' => l10n.stepYellowEdgesBody,
  'edgesOpposite' => l10n.stepYellowEdgesBody,
  'cornersTwice' => l10n.stepPlaceCornersBody,
  'cornersNoneHome' => l10n.stepPlaceCornersBody,
  'twistMore' => l10n.stepTwistCornersBody,
  'twoSuneTwice' => l10n.stepOllSuneBody,
  'cornersRight' => l10n.stepCornersRepeatBody,
  'middleWrongSlot' => l10n.stepMiddleWrongSlotBody,
  'twistThree' => l10n.stepTwistCornersBody,
  'twistAll' => l10n.stepTwistCornersBody,
  'f2lWhiteUp' => l10n.stepF2lWhiteUpBody,
  'f2lSplit' => l10n.stepF2lSplitBody,
  'f2lStuck' => l10n.stepF2lStuckBody,
  'ollNoneUp' => l10n.stepOllNoneUpBody,
  'ollTwoUp' => l10n.stepOllTwoUpBody,
  'pllDiagonal' => l10n.stepPllDiagonalBody,
  'pllUTwice' => l10n.stepPllUBody,
  'pllNoEdge' => l10n.stepPllUBody,
  'bigCenterBar' => l10n.stepBigCenterBarBody,
  'lastTwoCenters' => l10n.stepLastTwoCentersBody,
  'edgeFlipped' => l10n.stepEdgeFlippedBody,
  'parityCorners' => l10n.stepParityCornersBody,
  _ => id,
};

/// Localized name of a track.
String trackTitle(AppLocalizations l10n, LessonTrack track) => switch (track) {
  LessonTrack.beginner => l10n.trackBeginner,
  LessonTrack.cfop => l10n.trackCfop,
  LessonTrack.twoByTwo => l10n.trackTwoByTwo,
  LessonTrack.bigCubes => l10n.trackBigCubes,
  LessonTrack.fiveByFive => l10n.trackFiveByFive,
  LessonTrack.sixBySix => l10n.trackSixBySix,
};

/// Steps whose explanation already opens with how to hold the cube, so the
/// lesson card does not repeat the hold sentence right above it.
const Set<String> kStepsSayingHold = {'crossGoal'};
