// Algorithms taught in the Academy, in notation. Shared by the lesson
// catalogue (demonstrations) and the move-chunk analysis, which recognizes
// them inside a demonstration and names them in plain words.

/// Right-hand trigger: up, left, down, right.
const String kRightTrigger = "R U R' U'";

/// Left-hand trigger: up, right, down, left.
const String kLeftTrigger = "L' U' L U";

/// Down trigger used to twist the yellow corners.
const String kDownTrigger = "R' D' R D";

/// Middle-layer edge to the right / to the left.
const String kMiddleRight = "U R U' R' U' F' U F";
const String kMiddleLeft = "U' L' U L U F U' F'";

/// Yellow-cross maker.
const String kYellowCross = "F R U R' U' F'";
const String kSune = "R U R' U R U2 R'";

/// Sune and a final top turn: swaps the front and left top edges.
const String kEdgeSwap = "$kSune U";

/// Cycles three top corners around the front-right one.
const String kCornerCycle = "U R U' L' U R' U' L";
const String kTPerm = "R U R' U' R' F R2 U' R' U' R U R' F'";
const String kUPerm = "R U' R U R U R U' R' U' R2";

/// Diagonal corner swap (Y-perm).
const String kYPerm = "F R U' R' U' R U R' F' R U R' U' R' F R F'";

/// Big cubes.
const String kCenterCycle = "2R U' 2L' U 2R' U' 2L U";
const String kSixCenterCycle = "3R U' 3L' U 3R' U' 3L U";
const String kEdgePair = "Uw' R U R' F R' F' R Uw";
const String kSixEdgePair = "3Uw' R U R' F R' F' R 3Uw";

/// Flips the front-right edge in place (sets up a flipped wing before the
/// edge pairing).
const String kEdgeFlip = "R U R' F R' F' R";
const String kEdgeLast = "Dw R F' U R' F Dw'";
const String kSixEdgeLast = "3Dw R F' U R' F 3Dw'";
const String kBigOllParity =
    "Rw U2 x Rw U2 Rw U2 Rw' U2 Lw U2 Rw' U2 Rw U2 Rw' U2 Rw'";
const String kBigPllParity = "2R2 U2 2R2 Uw2 2R2 2U2";

/// Edge parity with inner slices only (also the 4x4 OLL parity without
/// whole-cube turns).
const String kFiveParity = "2R2 B2 U2 2L U2 2R' U2 2R U2 F2 2R F2 2L' B2 2R2";
const String kSixOllParity =
    "3Rw U2 x 3Rw U2 3Rw U2 3Rw' U2 3Lw U2 3Rw' U2 3Rw U2 3Rw' U2 3Rw'";
const String kSixPllParity = "2-3Rw2 U2 2-3Rw2 3Uw2 2-3Rw2 2-3Uw2";

/// Inner-wing parity: only the two inner wings of the front top edge are
/// flipped (the outer wings are fine), so only the third slice turns.
const String kSixInnerWingParity =
    "3R2 B2 U2 3L U2 3R' U2 3R U2 F2 3R F2 3L' B2 3R2";

/// OLL parity without whole-cube turns (inner slices only).
const String kSixPureParity =
    "2-3Rw2 B2 U2 2-3Lw U2 2-3Rw' U2 2-3Rw U2 F2 2-3Rw F2 2-3Lw' B2 2-3Rw2";
