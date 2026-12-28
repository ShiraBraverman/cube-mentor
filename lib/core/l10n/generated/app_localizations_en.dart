// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Scan, solve and master every cube from 2×2 to 6×6.';

  @override
  String get chooseCubeSize => 'Choose your cube';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Beginner';

  @override
  String get cubeLevel3 => 'Classic';

  @override
  String get cubeLevel4 => 'Advanced';

  @override
  String get cubeLevel5 => 'Expert';

  @override
  String get cubeLevel6 => 'Master';

  @override
  String get carouselPrevious => 'Previous cube';

  @override
  String get carouselNext => 'Next cube';

  @override
  String get chooseMode => 'What do you want to do?';

  @override
  String get modePlayground => '3D Playground';

  @override
  String get modePlaygroundDesc =>
      'Turn layers, scramble and replay moves in 3D.';

  @override
  String get modeScanSolve => 'Scan & Solve';

  @override
  String get modeScanSolveDesc =>
      'Scan your cube with the camera and get a solution.';

  @override
  String get modeAcademy => 'Academy';

  @override
  String get modeAcademyDesc => 'Learn step by step with interactive lessons.';

  @override
  String get language => 'Language';

  @override
  String get languageSearch => 'Search languages';

  @override
  String get languageNoResults => 'No language matches your search.';

  @override
  String playgroundTitle(int size) {
    return '$size×$size Playground';
  }

  @override
  String get scramble => 'Scramble';

  @override
  String get reset => 'Reset';

  @override
  String get undo => 'Undo';

  @override
  String get speed => 'Speed';

  @override
  String get xray => 'X-ray: see through the cube';

  @override
  String get prime => 'Prime';

  @override
  String get wide => 'Wide';

  @override
  String layer(int index) {
    return 'Layer $index';
  }

  @override
  String get cubeRotations => 'Rotations';

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moves',
      one: '1 move',
      zero: 'No moves',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Solved';

  @override
  String get scrambled => 'Scrambled';

  @override
  String get orbitHint =>
      'Drag a row to turn it · Drag the background to orbit';

  @override
  String get notationPad => 'Move buttons';

  @override
  String get solve => 'Solve';

  @override
  String get solving => 'Solving…';

  @override
  String get solveFast => 'Fast solve';

  @override
  String get solveLearn => 'Learn step by step';

  @override
  String get solveModeGuided => 'Guided (3 layers)';

  @override
  String get solveModeFast => 'Fast (optimal)';

  @override
  String solveUnavailable(int size) {
    return 'The $size×$size solver arrives in a later update.';
  }

  @override
  String get solveAlreadySolved => 'The cube is already solved.';

  @override
  String solveFailed(String reason) {
    return 'This cube can\'t be solved ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'The solving engine isn\'t available on this device.';

  @override
  String get solveComplete => 'Solved! Great job.';

  @override
  String solveSummary(int count) {
    return '$count moves';
  }

  @override
  String get nextMove => 'Next move';

  @override
  String get previousMove => 'Previous move';

  @override
  String get halfTurnHalfway =>
      'Nice, halfway there! Turn it once more for a double turn (180°).';

  @override
  String get wideTurnInner =>
      'Great! Now swipe the inner adjacent layer to complete the wide turn.';

  @override
  String get wideTurnOuter =>
      'Great! Now swipe the outer layer next to it to complete the wide turn.';

  @override
  String get wideTurnMore =>
      'Great! Keep swiping the layers one at a time, following the arrow, to complete the wide turn.';

  @override
  String get guideSwipeHint =>
      'Swipe the layer under the arrow the way it points, or tap Next.';

  @override
  String get guideRotateHint =>
      'Turn the whole cube as the arrow shows: tap Next.';

  @override
  String get guideWrongMove =>
      'Not that turn, no harm done! Follow the highlighted arrow.';

  @override
  String get guideExit => 'Exit guide';

  @override
  String get colorWhite => 'white';

  @override
  String get colorYellow => 'yellow';

  @override
  String get colorGreen => 'green';

  @override
  String get colorBlue => 'blue';

  @override
  String get colorRed => 'red';

  @override
  String get colorOrange => 'orange';

  @override
  String get phaseOptimal2x2 => 'Optimal solution';

  @override
  String get phaseKociemba1 => 'Phase 1 · Orient the pieces';

  @override
  String get phaseKociemba2 => 'Phase 2 · Finish the cube';

  @override
  String get phaseLblCross => 'White cross';

  @override
  String get phaseLblCorners => 'First layer corners';

  @override
  String get phaseLblMiddle => 'Middle layer edges';

  @override
  String get phaseLblYellowCross => 'Yellow cross';

  @override
  String get phaseLblYellowEdges => 'Align the yellow cross edges';

  @override
  String get phaseLblYellowCorners => 'Position the yellow corners';

  @override
  String get phaseLblYellowCornersOrient => 'Orient the yellow corners';

  @override
  String get crownFirst => 'First layer';

  @override
  String get crownSecond => 'Second layer';

  @override
  String get crownThird => 'Third layer';

  @override
  String get crownFirstGoal => 'White face and first layer';

  @override
  String get crownSecondGoal => 'Middle layer';

  @override
  String get crownThirdGoal => 'Yellow face and last layer';

  @override
  String get subStepGoal11 =>
      'Form a white cross where every white edge also matches the center color beside it.';

  @override
  String get subStepGoal12 =>
      'Insert the 4 white corners into their matching slots to finish the white face and the whole first layer.';

  @override
  String get subStepGoal21 =>
      'Insert the 4 middle-layer edges without disturbing the first layer.';

  @override
  String get subStepGoal31 => 'Form a yellow cross on the last layer.';

  @override
  String get subStepGoal32 =>
      'Swap the yellow cross edges until each one matches its side center.';

  @override
  String get subStepGoal33 =>
      'Move the 4 yellow corners to their correct places, even if they are still twisted.';

  @override
  String get subStepGoal34 =>
      'Twist each yellow corner in place until every sticker matches and the cube is solved.';

  @override
  String get explainOptimal2x2 =>
      'The shortest possible solution, found by searching every 2×2 position.';

  @override
  String get explainKociemba1 =>
      'Orient every piece and gather the middle-layer edges into the middle layer.';

  @override
  String get explainKociemba2 =>
      'Finish with U, D and half turns only, which keep that orientation.';

  @override
  String get explainLblOrient =>
      'Turn the whole cube so the white center points down.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Bring the $piece edge down next to the white center, matching its side color.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Daisy: bring the $piece edge up around the yellow center, white facing up, as a petal.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Turn the top layer until the $piece petal sits right above the center of its side color.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Turn that face twice (180°) to drop the $piece edge onto the white center: one more arm of the white cross.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'The $piece corner is stuck in the wrong spot. Lift it to the top with R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Turn the top layer until the $piece corner sits above its slot.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Repeat R U R\' U\' until the $piece corner drops into place.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'The $piece edge is in the middle layer but wrong. Pop it out to the top.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Turn the top layer so the $piece edge\'s side color matches its center.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Insert the $piece edge to the right: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Insert the $piece edge to the left: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Turn the top layer to place the yellow shape for the next algorithm.';

  @override
  String get explainLblYellowCrossAlg =>
      'Build the yellow cross with F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Turn the top layer to line the yellow edges up with their centers.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Swap yellow edges with R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Cycle the yellow corners into their spots with U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Turn the top layer to bring the next unsolved yellow corner to the front-right.';

  @override
  String get explainLblCornerTwist =>
      'Repeat R\' D\' R D until yellow faces up. The bottom fixes itself at the end.';

  @override
  String get explainLblFinalAlign => 'Turn the top layer to finish the cube.';

  @override
  String scanTitle(int size) {
    return 'Scan $size×$size';
  }

  @override
  String get scanManualInput => 'Enter colors by hand';

  @override
  String get scanUseCamera => 'Scan with the camera';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Face $current of $total';
  }

  @override
  String get faceUp => 'Top face';

  @override
  String get faceRight => 'Right face';

  @override
  String get faceFront => 'Front face';

  @override
  String get faceDown => 'Bottom face';

  @override
  String get faceLeft => 'Left face';

  @override
  String get faceBack => 'Back face';

  @override
  String get scanHintFront =>
      'Hold the cube with any face toward you. That is your front: keep the same face on top while you scan.';

  @override
  String get scanHintRight =>
      'From the front, turn the whole cube left once so the right face looks at you.';

  @override
  String get scanHintBack => 'From the front, turn the whole cube left twice.';

  @override
  String get scanHintLeft => 'From the front, turn the whole cube right once.';

  @override
  String get scanHintUp =>
      'From the front, tip the top toward you so it faces the camera.';

  @override
  String get scanHintDown =>
      'From the front, tip the bottom toward you so it faces the camera.';

  @override
  String get scanAlignHint => 'Show one whole face, it captures by itself';

  @override
  String get scanCapture => 'Capture face';

  @override
  String get scanGlareTip =>
      'Glare detected: tilt the cube slightly, or hold your phone over it to block the overhead light.';

  @override
  String get scanDimTip =>
      'Too dim: move to brighter light or turn on the flashlight.';

  @override
  String get scanTorch => 'Flashlight';

  @override
  String get scanGuideLabel =>
      'Scan guide: scanned faces in color. Tap a scanned face to scan it again.';

  @override
  String get scanTapToRescan => 'Tap a scanned face to scan it again.';

  @override
  String get scanCameraMissing => 'No camera found on this device.';

  @override
  String get scanCameraDenied =>
      'Camera access was denied. You can still enter the colors by hand.';

  @override
  String get scanCameraFailed => 'The camera could not start.';

  @override
  String get scanAllGood => 'All stickers look right.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stickers look wrong',
      one: '1 sticker looks wrong',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Something doesn\'t add up';

  @override
  String scanIssueColors(int count) {
    return 'Each color must appear exactly $count times.';
  }

  @override
  String get scanIssueCenters => 'Two centers have the same color.';

  @override
  String get scanIssuePieces =>
      'Check the blinking stickers: their colors don’t fit together.';

  @override
  String get scanIssueTwist =>
      'Check the blinking stickers: one corner looks twisted.';

  @override
  String get scanIssueFlip =>
      'Check the blinking stickers: one edge looks flipped.';

  @override
  String get scanIssueParity =>
      'Check the blinking stickers: two pieces look swapped.';

  @override
  String get scanIssueUnavailable =>
      'Color checking isn\'t available on this device.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stickers were hard to read: give them a quick look.',
      one: '1 sticker was hard to read: give it a quick look.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Tap a sticker to change its color · Long-press for the palette';

  @override
  String get scanRescanFace => 'Rescan a face';

  @override
  String get scanCancelRescan => 'Back to the colors';

  @override
  String get scanPaletteTitle => 'Pick a color';

  @override
  String get scanOpen3d => 'Open in 3D';

  @override
  String get scanRestart => 'Start over';

  @override
  String get modeTimer => 'Speed timer';

  @override
  String get modeTimerDesc =>
      'Scrambles, inspection, averages and personal bests.';

  @override
  String get modeDaily => 'Daily challenge';

  @override
  String get modeDailyDesc =>
      'A new scramble every day. Keep your streak alive.';

  @override
  String get modePatterns => 'Pattern library';

  @override
  String get modePatternsDesc =>
      'Checkerboards, superflip and more, played in 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-day streak',
      one: '1-day streak',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Academy';

  @override
  String academyProgress(int done, int total) {
    return '$done of $total lessons completed';
  }

  @override
  String get lessonAdvanced => 'Advanced';

  @override
  String get lessonNext => 'Next';

  @override
  String get lessonPrevious => 'Previous';

  @override
  String get lessonFinish => 'Finish lesson';

  @override
  String get lessonComplete => 'Lesson complete!';

  @override
  String get lessonNextLesson => 'Next lesson';

  @override
  String get lessonBackToAcademy => 'Back to the Academy';

  @override
  String get lessonTryIt =>
      'Your turn: swipe the layer the arrow shows, or tap Next.';

  @override
  String get lessonLookAround =>
      'Drag the background to look at the cube from every side.';

  @override
  String holdPrompt(String top, String front) {
    return 'Hold the cube with the $top center on top and the $front center facing you.';
  }

  @override
  String get trackBeginner => 'Beginner 3×3: layer by layer';

  @override
  String get trackCfop => 'Intro to CFOP';

  @override
  String get trackTwoByTwo => '2×2 for beginners';

  @override
  String get trackBigCubes => 'Big cubes: reduction & parity';

  @override
  String moveSentence(String layer, String direction) {
    return 'Turn $layer $direction';
  }

  @override
  String get moveFaceR => 'the right face';

  @override
  String get moveFaceL => 'the left face';

  @override
  String get moveFaceU => 'the top face';

  @override
  String get moveFaceD => 'the bottom face';

  @override
  String get moveFaceF => 'the front face';

  @override
  String get moveFaceB => 'the back face';

  @override
  String moveLayerInner(int depth, String face) {
    return 'layer $depth from $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth layers deep)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'layers $near–$far from $face';
  }

  @override
  String get moveLayerMiddle => 'the middle layer';

  @override
  String get moveDirUp => 'up';

  @override
  String get moveDirDown => 'down';

  @override
  String get moveDirLeft => 'to the left';

  @override
  String get moveDirRight => 'to the right';

  @override
  String get moveDirClockwise => 'clockwise';

  @override
  String get moveDirCounter => 'counter-clockwise';

  @override
  String get moveDirBackClockwise => 'clockwise, as seen from the back';

  @override
  String get moveDirBackCounter => 'counter-clockwise, as seen from the back';

  @override
  String get moveDirHalf => 'half a turn (twice)';

  @override
  String get moveRotateX => 'Tilt the whole cube: the front goes up to the top';

  @override
  String get moveRotateXPrime =>
      'Tilt the whole cube: the front goes down to the bottom';

  @override
  String get moveRotateX2 =>
      'Flip the whole cube over: the front goes to the back';

  @override
  String get moveRotateY => 'Spin the whole cube: the front goes to the left';

  @override
  String get moveRotateYPrime =>
      'Spin the whole cube: the front goes to the right';

  @override
  String get moveRotateY2 =>
      'Spin the whole cube half a turn: the back comes to the front';

  @override
  String get moveRotateZ =>
      'Roll the whole cube clockwise: the top goes to the right';

  @override
  String get moveRotateZPrime =>
      'Roll the whole cube counter-clockwise: the top goes to the left';

  @override
  String get moveRotateZ2 =>
      'Roll the whole cube upside down: the top goes to the bottom';

  @override
  String get phaseReductionCenters => 'Centers';

  @override
  String get phaseReductionEdges => 'Pair the edges';

  @override
  String get phaseReductionEdgeParity => 'Edge parity';

  @override
  String get phaseReductionOllParity => 'OLL parity';

  @override
  String get phaseReductionPllParity => 'PLL parity';

  @override
  String get explainReductionCenterBlock =>
      'Slice turns that bring several center pieces home at once.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Bring a $piece center piece to its face with a 3-cycle that leaves finished centers alone.';
  }

  @override
  String get explainReductionParityCenters =>
      'Rebuild the centers that the parity slice turn moved.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Join the $piece edge pieces with a 3-cycle; the centers stay solved.';
  }

  @override
  String get explainReductionEdgeParity =>
      'The last edges can\'t be paired with 3-cycles alone (edge parity). One inner-slice turn fixes that.';

  @override
  String get explainReductionOllParity =>
      'OLL parity: one edge is flipped, which can\'t happen on a 3×3. This algorithm flips it back.';

  @override
  String get explainReductionPllParity =>
      'PLL parity: two edges are swapped, impossible on a 3×3. This algorithm swaps them back.';

  @override
  String get patternsTitle => 'Pattern library';

  @override
  String get patternsHint =>
      'Tap a pattern to watch it, then follow along on your own cube.';

  @override
  String get patternCheckerboard => 'Checkerboard';

  @override
  String get patternCubeInCube => 'Cube in a cube';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Dots';

  @override
  String get patternCross => 'Cross';

  @override
  String get patternPython => 'Python';

  @override
  String get phasePattern => 'Make the pattern';

  @override
  String get explainPatternStep =>
      'Follow each move on your own cube. Tap Solve to bring it back to normal.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Speed timer';

  @override
  String get timerHoldToStart => 'Hold, then release to start';

  @override
  String get timerReleaseToStart => 'Release to start';

  @override
  String get timerTapToStop => 'Tap anywhere to stop';

  @override
  String get timerInspectionToggle => '15 s inspection';

  @override
  String get timerLoadingScramble => 'Generating a scramble…';

  @override
  String get timerPb => 'Best';

  @override
  String get timerSolves => 'Solves';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Delete';

  @override
  String get timerHistory => 'History';

  @override
  String get timerNoSolves => 'No solves yet. Scramble your cube and go!';

  @override
  String get timerNewPb => 'New personal best!';

  @override
  String get timerClearHistory => 'Clear history';

  @override
  String get timerScrambleHint =>
      'Hold white on top and green in front, then scramble:';

  @override
  String get dailyTitle => 'Daily challenge';

  @override
  String dailyFor(String date) {
    return 'Challenge for $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Best streak: $count';
  }

  @override
  String get dailyDone => 'Done for today! Come back tomorrow.';

  @override
  String get dailyNotDone => 'Solve today\'s scramble to keep your streak.';

  @override
  String get dailySolveVirtual => 'Solve on the 3D cube';

  @override
  String get dailyTimeIt => 'Time it on your cube';

  @override
  String get dailyHint => 'Hint';

  @override
  String dailyHintText(String moves) {
    return 'Start with the white cross: $moves';
  }

  @override
  String get dailyHintFailed => 'No hint is available right now.';

  @override
  String get lessonBasics => 'Meet the cube';

  @override
  String get lessonBasicsDesc => 'Pieces, faces and move names.';

  @override
  String get stepBasicsPieces => 'Three kinds of pieces';

  @override
  String get stepBasicsPiecesBody =>
      'Centers never move and give each face its color. Edges have two colors, corners have three. Solving means moving every edge and corner next to the centers that match.';

  @override
  String get stepBasicsFaces => 'Six face letters';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F and B are the right, left, up, down, front and back faces. A letter alone means a clockwise quarter turn, as if you looked straight at that face.';

  @override
  String get stepBasicsPrime => 'Prime and double turns';

  @override
  String get stepBasicsPrimeBody =>
      'An apostrophe (R\') turns the other way, counter-clockwise. A 2 (U2) is a half turn: two quarter turns.';

  @override
  String get stepCrossGoal => 'The goal';

  @override
  String get stepCrossGoalBody =>
      'Hold yellow on top and green facing you. First gather the four white edges around the yellow center, white facing up, like flower petals. Then each one goes down to the white center, its side color matching the center beside it.';

  @override
  String get stepCrossTop => 'Edge on top';

  @override
  String get stepCrossTopBody =>
      'A white edge on top with white facing up is a daisy petal. Turn the top until its side color sits right above the center of the same color, then turn that face twice (180°) to drop it onto the white center.';

  @override
  String get stepCrossMiddle => 'Edge in the middle';

  @override
  String get stepCrossMiddleBody =>
      'An edge stuck in the middle layer goes up first: turn its side up, move the top out of the way and turn the side back, so placed pieces stay put. Now it\'s a petal on top: line it up and turn that face twice.';

  @override
  String get stepCornersInsert => 'Above its spot';

  @override
  String get stepCornersInsertBody =>
      'Turn the top until the white corner sits right above its slot, between the two centers that match its side colors. Here one top turn and R U\' R\' are enough: U brings the corner over its slot and R U\' R\' tucks it in, white facing down.';

  @override
  String get stepCornersRepeat => 'White facing up';

  @override
  String get stepCornersRepeatBody =>
      'Hold the slot at the front right and repeat R U R\' U\' until white faces down: once if white faces right, three times if it faces up, five times if it faces you. The top looks messy meanwhile; it sorts itself out.';

  @override
  String get stepMiddleRight => 'Edge to the right';

  @override
  String get stepMiddleRightBody =>
      'Find a top edge with no yellow on it. Turn the top until its front color matches the center facing you. If its top color matches the right center, send it right: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Edge to the left';

  @override
  String get stepMiddleLeftBody =>
      'If its top color matches the left center instead, use the mirror: U\' L\' U L U F U\' F\'. The white layer comes back whole every time.';

  @override
  String get stepYellowCross => 'One algorithm';

  @override
  String get stepYellowCrossBody =>
      'Look only at the yellow edges on top. Hold an L at the back left and a line from left to right, then do F R U R\' U\' F\'. A line needs it once, an L twice, a dot up to three times.';

  @override
  String get stepYellowEdges => 'Match the edges';

  @override
  String get stepYellowEdgesBody =>
      'Turn the top until two edges match their side centers. With one at the back and one on the right, R U R\' U R U2 R\' U swaps the front and left edges.';

  @override
  String get stepPlaceCorners => 'Cycle once';

  @override
  String get stepPlaceCornersBody =>
      'A corner is home when its colors match the three centers around it, even if it\'s twisted. Hold a home corner at the front right: U R U\' L\' U R\' U\' L moves the other three around. Repeat until all four are home.';

  @override
  String get stepTwistCorners => 'Two corners twisted';

  @override
  String get stepTwistCornersBody =>
      'With an unsolved corner at the front right, repeat R\' D\' R D in pairs until yellow is on top, then turn only the top to bring the next one. The bottom looks broken until the very last corner: keep going.';

  @override
  String get lessonCfopIntro => 'What is CFOP?';

  @override
  String get lessonCfopIntroDesc => 'Cross, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Four stages';

  @override
  String get stepCfopOverviewBody =>
      'Speedcubers solve the cross, then pair each first-layer corner with its middle edge (F2L), orient the last layer (OLL) and finally permute it (PLL).';

  @override
  String get stepCfopCross => 'Plan a three-move cross';

  @override
  String get stepCfopCrossTwo => 'Plan a two-move cross';

  @override
  String get stepCfopCrossBody =>
      'In CFOP the cross is planned during inspection and built on the bottom in about eight moves.';

  @override
  String get lessonF2l => 'F2L basics';

  @override
  String get lessonF2lDesc => 'Pair a corner with its edge.';

  @override
  String get stepF2lRight => 'Insert a pair';

  @override
  String get stepF2lRightBody =>
      'When a corner and its edge sit side by side on top, bring them above their slot and insert them together.';

  @override
  String get stepF2lLeft => 'Left-hand pair';

  @override
  String get stepF2lLeftBody =>
      'The same case on the other side is the mirror, U\' L\' U L. Rotating the cube (y) lets you use whichever hand is easier.';

  @override
  String get lessonOll => 'Two-look OLL';

  @override
  String get lessonOllDesc => 'Make the top yellow.';

  @override
  String get stepOllSune => 'One yellow corner up';

  @override
  String get stepOllSuneBody =>
      'With one yellow corner facing up at the front left, Sune (R U R\' U R U2 R\') orients the other three. Most other cases use Sune and its mirror.';

  @override
  String get lessonPll => 'Two-look PLL';

  @override
  String get lessonPllDesc => 'Finish the cube.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'The T-perm swaps two corners and two edges. Use it to place the corners: hold the two corners that must swap on the right.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'With the corners done, the U-perm cycles three edges. Keep the finished side at the back.';

  @override
  String get lessonTwoFirst => 'Build the white side';

  @override
  String get lessonTwoFirstDesc => 'Build one side with matching corners.';

  @override
  String get stepTwoIntro => 'Only corners';

  @override
  String get stepTwoIntroBody =>
      'A 2×2 is only eight corners: no edges, no centers. Build the white layer on the bottom so neighbouring side colors match, then finish on one route: Sune for a yellow top, then the T-perm or Y-perm.';

  @override
  String get lessonTwoOll => 'Make the top yellow';

  @override
  String get lessonTwoOllDesc =>
      'Turn it over, then one fun move until the top is all yellow.';

  @override
  String get lessonTwoPbl => 'Swap the last corners';

  @override
  String get lessonTwoPblDesc => 'One swap move finishes the whole cube.';

  @override
  String get stepTwoAdjacent => 'Adjacent swap';

  @override
  String get stepTwoAdjacentBody =>
      'Headlights are two matching top stickers on one side. Turn the top until the headlights are on the left, so the two corners to swap are on the right, then do the T-perm.';

  @override
  String get stepTwoDiagonal => 'Diagonal swap';

  @override
  String get stepTwoDiagonalBody =>
      'No headlights anywhere means two diagonal corners must swap: do the Y-perm from any side, then turn the top to line everything up.';

  @override
  String get lessonBigIntro => 'Big cube pieces';

  @override
  String get lessonBigIntroDesc => 'Centers, wings and slices.';

  @override
  String get stepBigPieces => 'No fixed centers';

  @override
  String get stepBigPiecesBody =>
      'On a 4×4 each face has four center pieces that move around, and every edge is two wings. No center is fixed, so check the color order on a corner: white opposite yellow, blue opposite green, red opposite orange.';

  @override
  String get stepBigSlices => 'Wide and inner turns';

  @override
  String get stepSlicesInner => 'Inner turns on two faces';

  @override
  String get stepBigSlicesBody =>
      'Rw turns the two right layers together. 2R turns only the second layer from the right. These turns move centers and wings.';

  @override
  String get lessonBigCenters => 'Centers';

  @override
  String get lessonBigCentersDesc => 'Group the center pieces.';

  @override
  String get stepBigCenterCycle => 'A center 3-cycle';

  @override
  String get stepBigCenterCycleBody =>
      'This commutator moves exactly three center pieces and leaves everything else alone, so finished centers stay finished. Use it when one stray piece won\'t join a bar.';

  @override
  String get lessonBigEdges => 'Pair the edges';

  @override
  String get lessonBigEdgesDesc => 'Join wings into full edges.';

  @override
  String get lessonBigSolve => 'Solve the 4×4 as a 3×3';

  @override
  String get lessonBigSolveDesc => 'Finish layer by layer, like a 3×3.';

  @override
  String get introGoalBigSolve =>
      'Solve the reduced 4×4 like a 3×3, layer by layer, with outer turns only.';

  @override
  String get introHowBigSolve =>
      'Only outer turns from now on, or paired edges split apart.\nWhite cross and corners, the middle layer, then the yellow layer.\nOne flipped edge or two swapped pieces at the end? That’s parity: the next lesson fixes it.';

  @override
  String get introHoldBigSolve =>
      'The first layer’s color on the bottom, exactly as on a 3×3; the corner to insert at the front right.';

  @override
  String get introWhyBigSolve =>
      'Inner turns would split centers and edges again; outer turns treat each block as one 3×3 piece.';

  @override
  String get stepBigAsThree => 'Now it is a 3×3';

  @override
  String get stepBigAsThreeBody =>
      'With centers and edges done, the 4×4 behaves like a big 3×3. Use only outer turns and go layer by layer: white cross and corners, the middle layer, then the yellow layer. A 4×4 has no fixed center piece: the 2×2 center blocks you built show each face’s color.';

  @override
  String get stepBigEdgePair => 'Pair and restore';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' lines up two matching wings, R U R\' F R\' F\' R swaps in an unpaired edge, and Uw brings the centers back. Always close a slice you opened.';

  @override
  String get lessonBigParity => 'Parity';

  @override
  String get lessonBigParityDesc => 'OLL and PLL parity on even cubes.';

  @override
  String get stepBigOllParity => 'OLL parity';

  @override
  String get stepBigOllParityBody =>
      'A single flipped edge can\'t happen on a 3×3: it\'s OLL parity, not a mistake. Keep it at the front of the top layer and play the long algorithm. It also swaps the left and right top edges and two corners; the last 3×3 steps fix those.';

  @override
  String get stepBigPllParity => 'PLL parity';

  @override
  String get stepBigPllParityBody =>
      'Two swapped edges at the very end, and no 3×3 algorithm fits? That\'s PLL parity. Hold them at the front and back of the top layer: 2R2 U2 2R2 Uw2 2R2 2U2 swaps them.';

  @override
  String get introGoalHeading => 'What\'s the goal?';

  @override
  String get introHowHeading => 'How do we do it?';

  @override
  String get introHoldHeading => 'How to hold it';

  @override
  String get introWhyHeading => 'Why it works';

  @override
  String get introStart => 'Got it, start step by step';

  @override
  String get introDontShowAgain => 'Don\'t show automatically again';

  @override
  String get introShowGoal => 'Show the goal';

  @override
  String get introStateStart => 'Start';

  @override
  String get introStateGoal => 'Goal';

  @override
  String get introPlayMorph => 'Play from start to goal';

  @override
  String get introGoalBasics =>
      'Learn to read the cube: its pieces, its six faces and how the move letters turn them.';

  @override
  String get introGoalCross =>
      'Make a white plus sign on the bottom where every white edge also matches the center color beside it.';

  @override
  String get introGoalCorners =>
      'Fill in the four white corners so the whole first layer is done: a white face with matching side colors.';

  @override
  String get introGoalMiddle =>
      'Place the four middle-layer edges so the first two layers are solved.';

  @override
  String get introGoalYellowCross =>
      'Make a yellow plus sign on top; the side colors don\'t need to match yet.';

  @override
  String get introGoalYellowEdges =>
      'Line up every yellow cross edge with the center color on its side.';

  @override
  String get introGoalYellowCorners =>
      'Move every yellow corner to its own spot, even if it is still twisted.';

  @override
  String get introGoalTwistCorners =>
      'Twist the yellow corners the right way so the whole cube is solved.';

  @override
  String get introGoalCfopIntro =>
      'See the speedcubing plan: cross, first two layers, then the last layer in two looks.';

  @override
  String get introGoalF2l =>
      'Insert each white corner together with its middle edge, finishing two layers at once.';

  @override
  String get introGoalOll =>
      'Make the whole top face yellow with one or two algorithms.';

  @override
  String get introGoalPll =>
      'Move the last-layer pieces to their spots to finish the cube.';

  @override
  String get introGoalTwoFirst => 'Build one complete white layer on the 2×2.';

  @override
  String get introGoalTwoOll => 'Make the top face of the 2×2 all yellow.';

  @override
  String get introGoalTwoPbl =>
      'Put the last corners home with one T-perm or Y-perm, then line up the top to solve the 2×2.';

  @override
  String get introGoalBigIntro =>
      'Meet the 4×4: centers, edge pairs and corners, and the moves that turn them.';

  @override
  String get introGoalBigCenters =>
      'Gather each face\'s center pieces into one solid block of color.';

  @override
  String get introGoalBigEdges =>
      'Pair up matching edge pieces so every edge looks like a single 3×3 edge.';

  @override
  String get introGoalBigParity =>
      'Fix the two 4×4 cases a 3×3 never has: one flipped edge (OLL parity) or two swapped edges (PLL parity).';

  @override
  String get introHowBasics =>
      'Centers never move, so they tell you each face\'s color.\nEach letter turns one face a quarter turn clockwise.\nAn apostrophe (\') turns it back; a 2 turns it twice.';

  @override
  String get introHoldBasics =>
      'Any way you like: the centers stay in place, so the colors always tell you which face is which.';

  @override
  String get introWhyBasics =>
      'Every algorithm is just these letters in a row, so reading them is the first skill.';

  @override
  String get introHowCross =>
      'Bring each white edge to the top, white facing up, around the yellow center, like flower petals.\nTurn the top until a petal\'s side color sits above its matching center.\nTurn that face twice to drop it down; repeat for all four.';

  @override
  String get introHoldCross =>
      'Yellow center on top, white center on the bottom, for the whole step. Turn the top layer, not the cube, to line up a petal.';

  @override
  String get introWhyCross =>
      'With white facing up on top, two turns of the front face land the edge on the white center, white facing down, already matching its side.';

  @override
  String get introHowCorners =>
      'Turn the top until a white corner sits above its empty slot, and hold that slot at the front right.\nRepeat R U R\' U\': once if white faces right, three times if it faces up, five if it faces you.\nDo the same for the other three corners.';

  @override
  String get introHoldCorners =>
      'White on the bottom, yellow on top. The corner sits at the front right, directly above its slot.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' lifts the slot and puts it back: each round twists the corner a little until white faces down, and the cross is never broken.';

  @override
  String get introHowMiddle =>
      'Find a top edge with no yellow on it and match its front color to the center below.\nIts top color says where it goes: right or left.\nSend it with the 8-move insert; the white layer comes back every time.';

  @override
  String get introHoldMiddle =>
      'White on the bottom, yellow on top. The edge sits on the front, its front color matching the center below it.';

  @override
  String get introWhyMiddle =>
      'The insert lifts the slot out of the way, slides the edge in and brings the white layer back. An edge with yellow belongs on top, never in the middle.';

  @override
  String get introHowYellowCross =>
      'Look only at the yellow edges on top: a dot, an L or a line.\nHold the L at the back left, the line from left to right, and do F R U R\' U\' F\'.\nA line needs it once, an L twice, a dot up to three times.';

  @override
  String get introHoldYellowCross =>
      'White on the bottom, yellow on top. An L at the back left, a line from left to right; a dot any way.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' flips two top edges up at a time without touching the first two layers.';

  @override
  String get introHowYellowEdges =>
      'Turn the top until two edges match their side centers.\nHold them at the back and on the right, then do R U R\' U R U2 R\' U.\nIf the matched edges are opposite, do it once from any side first.';

  @override
  String get introHoldYellowEdges =>
      'Yellow on top. One matched edge at the back and the other on the right.';

  @override
  String get introWhyYellowEdges =>
      'This algorithm only moves top pieces, so the first two layers always come back.';

  @override
  String get introHowYellowCorners =>
      'A corner is home when its colors match the three centers around it, even if twisted.\nKeep a home corner at the front right.\nU R U\' L\' U R\' U\' L cycles the other three; repeat until all four fit.';

  @override
  String get introHoldYellowCorners =>
      'Yellow on top. A corner that is already home at the front right; if none is, any corner.';

  @override
  String get introWhyYellowCorners =>
      'It moves three corners in a circle and leaves the one at the front right in place, so every repeat brings more corners home.';

  @override
  String get introHowTwistCorners =>
      'Hold an unsolved corner at the front right.\nRepeat R\' D\' R D in pairs until its yellow faces up.\nTurn only the top for the next one; the bottom comes back with the last corner.';

  @override
  String get introHoldTwistCorners =>
      'Yellow on top, the corner to twist at the front right. Between corners turn only the top, never the whole cube.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D twists the corner and scrambles the bottom, but the bottom returns once every corner is twisted. Stopping halfway leaves it broken.';

  @override
  String get introHowCfopIntro =>
      'Cross: four edges, planned during inspection.\nF2L: each corner goes in together with its edge.\nOLL makes the top yellow, then PLL moves the pieces home.';

  @override
  String get introHoldCfopIntro =>
      'Speedcubers build the cross on the bottom, so they can look ahead at the next pieces while they turn.';

  @override
  String get introWhyCfopIntro =>
      'Solving a corner and its edge together saves many moves, and recognizing cases replaces trial and error.';

  @override
  String get introHowF2l =>
      'Find a corner and its matching edge in the top layer.\nPair them up above their slot.\nDrop the pair in with three or four moves.';

  @override
  String get introHoldF2l =>
      'Cross on the bottom. The pair\'s slot at the front right, or the front left for the mirror.';

  @override
  String get introWhyF2l =>
      'A paired corner and edge drop in together, so two layers grow at once instead of one piece at a time.';

  @override
  String get introHowOll =>
      'First the yellow cross with F R U R\' U\' F\'.\nThen orient the corners, for example with Sune.\nRecognize the case by the yellow you see.';

  @override
  String get introHoldOll =>
      'Yellow on top. For Sune, the one corner with yellow facing up goes at the front left.';

  @override
  String get introWhyOll =>
      'Splitting the last layer into orient first, then permute keeps the number of algorithms small.';

  @override
  String get introHowPll =>
      'The top is already all yellow.\nThe T-perm swaps corners; the U-perm cycles three edges.\nRead the side colors to choose the algorithm.';

  @override
  String get introHoldPll =>
      'Yellow on top. T-perm: headlights on the left. U-perm: the finished side at the back.';

  @override
  String get introWhyPll =>
      'Once the top is all yellow, only the pieces\' places are wrong, and a few swaps finish the cube.';

  @override
  String get introHowTwoFirst =>
      'Pick a white corner as your anchor, white facing down.\nBring each next corner above its slot at the front right.\nRepeat R U R\' U\' until it drops in with matching side colors.';

  @override
  String get introHoldTwoFirst =>
      'White on the bottom. The empty slot at the front right, its corner right above it on the top layer.';

  @override
  String get introWhyTwoFirst =>
      'A 2×2 has no centers: the first corner you place sets the colors of its neighbours, so side colors matter, not only white.';

  @override
  String get introHowTwoOll =>
      'Count the corners with yellow facing up.\nWith one up, hold it at the front left and do Sune: R U R\' U R U2 R\'.\nCount again and repeat; three Sunes at most.';

  @override
  String get introHoldTwoOll =>
      'White on the bottom, yellow on top. The corner with yellow up at the front left before each Sune.';

  @override
  String get introWhyTwoOll =>
      'Sune twists the top corners without breaking the white layer; recounting each time tells you how to hold it next.';

  @override
  String get introHowTwoPbl =>
      'Look for headlights: two matching top stickers on one side.\nHeadlights on one side: hold them on the left and do the T-perm.\nNo headlights: do the Y-perm from any side, then line up the top.';

  @override
  String get introHoldTwoPbl =>
      'White on the bottom, yellow on top. T-perm: headlights on the left. Y-perm: any side facing you.';

  @override
  String get introWhyTwoPbl =>
      'With the top yellow, only the corners\' places are wrong: the T-perm swaps two neighbours, the Y-perm two diagonals.';

  @override
  String get introHowBigIntro =>
      'No center is fixed: four center pieces make up each face color.\nWide moves like Rw turn two layers at once.\nInner moves like 2R turn just one inner slice.';

  @override
  String get introHoldBigIntro =>
      'Any way you like at first: on a 4×4 no center is fixed, so you choose where each color goes.';

  @override
  String get introWhyBigIntro =>
      'Reduction groups centers and edge pieces so the big cube can be solved like a 3×3.';

  @override
  String get introHowBigCenters =>
      'Check the color order from a corner first.\nBuild two opposite centers, then the other four.\nInner slices move center pieces; always undo a slice you opened.';

  @override
  String get introHoldBigCenters =>
      'The face you are building in front, finished centers out of the way on the left and right.';

  @override
  String get introWhyBigCenters =>
      'A slice moves centers, and undoing it restores the finished ones, so only the piece you aimed for changes.';

  @override
  String get introHowBigEdges =>
      'Find the two wings with the same two colors.\nLine them up on the front and join them with Uw\'.\nSwap in an unpaired edge, then Uw brings the centers back.';

  @override
  String get introHoldBigEdges =>
      'The edge you are pairing in the front layers; finished edges parked in the top and bottom layers.';

  @override
  String get introWhyBigEdges =>
      'Uw\' moves the centers aside so two wings can meet; Uw puts the centers back, keeping your work.';

  @override
  String get introHowBigParity =>
      'Solve the 4×4 like a 3×3 until it gets stuck.\nOne flipped edge: the long OLL parity algorithm.\nTwo swapped edges: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'The last layer on top. OLL parity: the flipped edge at the front. PLL parity: the swapped edges at the front and back.';

  @override
  String get introWhyBigParity =>
      'Edge wings can end up in states a 3×3 can\'t reach; these algorithms turn inner layers to undo exactly that.';

  @override
  String get dirFaceR => 'Right side';

  @override
  String get dirFaceL => 'Left side';

  @override
  String get dirFaceU => 'Top row';

  @override
  String get dirFaceD => 'Bottom row';

  @override
  String get dirFaceF => 'Front face';

  @override
  String get dirFaceB => 'Back face';

  @override
  String get dirMiddle => 'Middle slice';

  @override
  String get dirWholeCube => 'Whole cube';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, layer $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, $depth layers deep';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, layers $near–$far';
  }

  @override
  String get dirUp => 'Up';

  @override
  String get dirDown => 'Down';

  @override
  String get dirLeft => 'Left';

  @override
  String get dirRight => 'Right';

  @override
  String get dirClockwise => 'Clockwise';

  @override
  String get dirCounter => 'Counter-clockwise';

  @override
  String get dirBackClockwise => 'Clockwise, seen from behind';

  @override
  String get dirBackCounter => 'Counter-clockwise, seen from behind';

  @override
  String get dirHalf => 'Double turn (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Scramble step by step';

  @override
  String get dailyScrambleGuide => '3D scramble guide';

  @override
  String get dailyShowMoves => 'Show text moves';

  @override
  String get dailyHideMoves => 'Hide text moves';

  @override
  String get dailyScrambleGuideTitle => 'Scramble guide';

  @override
  String get phaseDailyScramble => 'Scramble today\'s cube';

  @override
  String get explainDailyScramble =>
      'Start from a solved cube, white on top and green in front, and copy each turn on your real cube.';

  @override
  String get stageCenters => 'Build center blocks';

  @override
  String get stageEdges => 'Pair outer & inner edges';

  @override
  String get stageParity => 'Parity resolution';

  @override
  String get stageCrown1 => 'First layer (white)';

  @override
  String get stageCrown2 => 'Second layer';

  @override
  String get stageCrown3 => 'Third layer (yellow)';

  @override
  String get stageOrient => 'Orient the pieces';

  @override
  String get stageFinish => 'Finish the cube';

  @override
  String get stageAsThree => 'Solve as a 3×3';

  @override
  String get stageTwoByTwo => 'Solve the 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Stage $number of $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Every stage complete. Well done!';

  @override
  String get trackFiveByFive => '5×5 Professor\'s Cube';

  @override
  String get trackSixBySix => '6×6 cube';

  @override
  String get lessonFiveIntro => 'Meet the 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Fixed middles, center bars, middle edges and wings.';

  @override
  String get introGoalFiveIntro =>
      'Get to know the 5×5: fixed middles, center bars, middle edges and wings.';

  @override
  String get introHowFiveIntro =>
      'The very middle of each face never moves.\nEach edge is a middle piece with two wings.\nInner slices move pieces without touching the outside.';

  @override
  String get introHoldFiveIntro =>
      'Any way you like: on a 5×5 the very middle of each face never moves, so it shows that face\'s color.';

  @override
  String get introWhyFiveIntro =>
      'Fixed middles set the color scheme, so the centers can\'t be built in the wrong order.';

  @override
  String get lessonFiveCenters => '5×5 centers';

  @override
  String get lessonFiveCentersDesc => 'Build each center from bars of three.';

  @override
  String get introGoalFiveCenters =>
      'Build every face\'s 3×3 block of center pieces in one color.';

  @override
  String get introHowFiveCenters =>
      'Start from the fixed middle piece: it sets the color.\nBuild bars of three and slide them in with an inner slice.\nThe move that brings a bar in also restores the finished center.';

  @override
  String get introHoldFiveCenters =>
      'The center you are building in front or on top; finished centers on the bottom, left or right, out of the way.';

  @override
  String get introWhyFiveCenters =>
      'Slice in, turn the top, slice back: the slice that brings the bar in also restores the finished centers.';

  @override
  String get lessonFiveEdges => '5×5 edges';

  @override
  String get lessonFiveEdgesDesc => 'Join two wings to their middle edge.';

  @override
  String get introGoalFiveEdges =>
      'Join each middle edge with its two wings so all 12 edges look like single pieces.';

  @override
  String get introHowFiveEdges =>
      'Match each wing to its middle edge on the front.\nTurn the inner layer, swap in an unsolved edge, turn it back.\nFor the last edges, use slice, flip, slice.';

  @override
  String get introHoldFiveEdges =>
      'The edge you are building at the front; finished edges stored in the top and bottom layers.';

  @override
  String get introWhyFiveEdges =>
      'Opening and closing the inner slice joins wings while centers and stored edges come back.';

  @override
  String get lessonFiveSolve => 'Solve the 5×5 as a 3×3';

  @override
  String get lessonFiveSolveDesc => 'Finish layer by layer, like a 3×3.';

  @override
  String get introGoalFiveSolve =>
      'Solve the reduced 5×5 like a 3×3, layer by layer, with outer turns only.';

  @override
  String get introHowFiveSolve =>
      'Only outer turns from now on, or paired edges split apart.\nWhite cross and corners, the middle layer, then the yellow layer.\nThe fixed middles show each face\'s color.';

  @override
  String get introHoldFiveSolve =>
      'The first layer\'s color on the bottom, exactly as on a 3×3; the corner to insert at the front right.';

  @override
  String get introWhyFiveSolve =>
      'Inner turns would split centers and edges again; outer turns treat each block as one 3×3 piece.';

  @override
  String get lessonFiveParity => '5×5 edge parity';

  @override
  String get lessonFiveParityDesc => 'Fix the edge whose wings are swapped.';

  @override
  String get introGoalFiveParity =>
      'Fix the one edge whose two outer wings are swapped: the only parity a 5×5 has.';

  @override
  String get introHowFiveParity =>
      'It shows up as one last edge that looks flipped.\nPlay the long inner-slice fix once.\nThere is no PLL parity on a 5×5.';

  @override
  String get introHoldFiveParity =>
      'The last layer on top, the edge with swapped wings at the front of the top layer.';

  @override
  String get introWhyFiveParity =>
      'Only the two outer wings of one edge can swap on a 5×5, so a single algorithm covers it.';

  @override
  String get lessonSixIntro => 'Meet the 6×6';

  @override
  String get lessonSixIntroDesc =>
      'No fixed centers and four pieces in every edge.';

  @override
  String get introGoalSixIntro =>
      'Get to know the 6×6: sixteen center pieces per face and four pieces per edge.';

  @override
  String get introHowSixIntro =>
      'No center is fixed: you choose the colors as you build.\nEach edge has outer and inner wings.\nWide turns can move up to three layers.';

  @override
  String get introHoldSixIntro =>
      'Any way you like at first: like a 4×4, a 6×6 has no fixed center.';

  @override
  String get introWhySixIntro =>
      'If you can solve a 4×4 and a 5×5, the 6×6 is the same reduction with bigger blocks.';

  @override
  String get lessonSixCenters => '6×6 centers';

  @override
  String get lessonSixCentersDesc => 'Build 4×4 centers from bars of four.';

  @override
  String get introGoalSixCenters =>
      'Build every face\'s 4×4 center block in one solid color.';

  @override
  String get introHowSixCenters =>
      'Check the color order from a corner first: no center is fixed.\nBuild bars of four and slide them together.\nFor the last two centers, move single pieces with slice, top, undo.';

  @override
  String get introHoldSixCenters =>
      'The face you are building in front, finished centers on the left, right or bottom.';

  @override
  String get introWhySixCenters =>
      'Bars join with inner slices, and every slice is undone, so finished centers stay whole.';

  @override
  String get lessonSixEdges => '6×6 edges';

  @override
  String get lessonSixEdgesDesc => 'Gather the four pieces of every edge.';

  @override
  String get introGoalSixEdges =>
      'Gather the four pieces of each edge so the 6×6 has 12 clean edges.';

  @override
  String get introHowSixEdges =>
      'Line up the outer and inner wings of one edge on the front.\nThe deep wide layer brings an edge in and out.\nNever break a finished edge to free a piece.';

  @override
  String get introHoldSixEdges =>
      'The edge you are building at the front; finished edges parked in the top and bottom layers.';

  @override
  String get introWhySixEdges =>
      'The deep wide turn moves centers aside so wings can meet, then brings them back.';

  @override
  String get lessonSixSolve => 'Solve the 6×6 as a 3×3';

  @override
  String get lessonSixSolveDesc => 'Finish layer by layer, like a 3×3.';

  @override
  String get introGoalSixSolve =>
      'Solve the reduced 6×6 like a 3×3, layer by layer, with outer turns only.';

  @override
  String get introHowSixSolve =>
      'Only outer turns from now on: a slice would split a center or an edge.\nThe centers you built show each face\'s color.\nWhite cross and corners, the middle layer, then the yellow layer.';

  @override
  String get introHoldSixSolve =>
      'The first layer\'s color on the bottom, exactly as on a 3×3; the corner to insert at the front right.';

  @override
  String get introWhySixSolve =>
      'Outer turns move each 4×4 center and each edge as one piece, just like on a 3×3.';

  @override
  String get lessonSixParity => '6×6 parity';

  @override
  String get lessonSixParityDesc => 'One flipped edge or two swapped edges.';

  @override
  String get introGoalSixParity =>
      'Fix the two 6×6 cases a 3×3 never has: one flipped edge or two swapped edges.';

  @override
  String get introHowSixParity =>
      'Solve like a 3×3 until it gets stuck.\nOne flipped edge: the long parity fix with 3Rw.\nTwo swapped edges: the short fix of inner double turns.';

  @override
  String get introHoldSixParity =>
      'The last layer on top. The flipped edge at the front; for two swapped edges, the front and back.';

  @override
  String get introWhySixParity =>
      'Like a 4×4, a 6×6 can end with one flipped or two swapped edges; inner-layer algorithms fix them and leave the rest alone.';

  @override
  String get stepFivePieces => 'The pieces of a 5×5';

  @override
  String get stepFivePiecesBody =>
      'The very middle piece of each face never moves, so the color scheme can\'t come out wrong. Around it sit eight center pieces: corner centers and edge centers never swap types. Each edge is a middle piece with two wings.';

  @override
  String get stepFiveSlices => 'Three kinds of turns';

  @override
  String get stepFiveSlicesBody =>
      'Outer turns move one face. Wide turns move a face with the layer behind it. Inner slice turns move only a layer inside: that is how pieces change place without touching the outside.';

  @override
  String get stepFiveCenterBar => 'Center bars';

  @override
  String get stepFiveCenterBarBody =>
      'Build a row of three matching center pieces, slide it in with an inner slice, turn the top and slide back: the move that brings the bar in also restores the finished center. Three bars make a center.';

  @override
  String get stepFiveCenterSwap => 'Swap without breaking';

  @override
  String get stepFiveCenterSwapBody =>
      'To move a single center piece: turn an inner slice, turn the top, undo the slice, turn the top back. Finished centers are restored every time.';

  @override
  String get stepFiveEdgePair => 'Pair wings with a middle edge';

  @override
  String get stepFiveEdgePairBody =>
      'Line up a wing beside its matching middle edge on the front, turn the inner layer down, swap in an unsolved edge with a short trigger, then turn the inner layer back.';

  @override
  String get stepFiveEdgeLast => 'The last edges';

  @override
  String get stepFiveEdgeLastBody =>
      'With no free edge left to swap in, use slice, flip, slice: a wide turn, a short trigger and the wide turn back pair the last edges without breaking finished ones.';

  @override
  String get stepFiveAsThree => 'Now it is a 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'With centers and edges done, the 5×5 behaves like a big 3×3. Use only outer turns and go layer by layer: white cross and corners, the middle layer, then the yellow layer. A 5×5 has no PLL parity.';

  @override
  String get stepFiveEdgeParity => 'Swap the last edge\'s wings';

  @override
  String get stepFiveEdgeParityBack => 'Broken edge at the back';

  @override
  String get stepFiveEdgeParityBody =>
      'Sometimes the last edge has its two outer wings swapped, so it looks flipped: the 5×5\'s only parity. Hold it at the front of the top layer and play the inner-slice algorithm once; everything else returns to its place.';

  @override
  String get stepSixPieces => 'The pieces of a 6×6';

  @override
  String get stepSixPiecesBody =>
      'Like a 4×4, a 6×6 has no fixed center: sixteen center pieces make up each face color, so check the color order on a corner first. Each edge has four wings: two outer and two inner.';

  @override
  String get stepSixSlices => 'Turning deeper layers';

  @override
  String get stepSixSlicesBody =>
      'Wide turns can move two or three layers from a face. Inner slices on the second or third layer are the tools for centers and edges.';

  @override
  String get stepSixCenterBar => 'Bars of four';

  @override
  String get stepSixCenterBarBody =>
      'Build rows of four matching center pieces and slide them next to each other with inner slice turns, undoing each slice, until the face is one solid 4×4 block.';

  @override
  String get stepSixCenterSwap => 'Move one piece at a time';

  @override
  String get stepSixCenterSwapBody =>
      'Turn the third layer, turn the top, undo, turn back: one center piece moves while finished centers come back. Use it for the last two centers, when no bar fits.';

  @override
  String get stepSixEdgePair => 'Four pieces, one edge';

  @override
  String get stepSixEdgePairBody =>
      'Collect the four wings of an edge on the front with the deep wide layer, swap in an unsolved edge with a short trigger, then turn the wide layer back.';

  @override
  String get stepSixEdgeLast => 'The last edges';

  @override
  String get stepSixEdgeLastBody =>
      'Pair the final edges with a short trigger between a deep wide turn and its undo, so finished edges stay paired. Never break a finished edge to free a piece.';

  @override
  String get stepSixAsThree => 'Now it is a 3×3';

  @override
  String get stepSixAsThreeBody =>
      'With 4×4 centers and paired edges, solve the 6×6 like a 3×3, layer by layer, with outer turns only. One flipped or two swapped edges at the end is parity, not a mistake.';

  @override
  String get stepSixOllParity => 'One flipped edge';

  @override
  String get stepSixOllParityBody =>
      'A single edge that looks flipped in the last layer is parity. Hold it at the front of the top layer and play the long fix: it flips all four wings, also swaps the left and right top edges, and leaves the first two layers untouched.';

  @override
  String get stepSixPllParity => 'Two swapped edges';

  @override
  String get stepSixPllParityBody =>
      'If two edges look swapped at the very end, hold them at the front and back of the top layer and play the short fix of inner double turns: all four wings of both edges trade places.';

  @override
  String get stepSixWingRule => 'Four wings or two?';

  @override
  String get stepSixWingRuleBody =>
      'A 6×6 edge is made of 4 wings. Before fixing an edge that looks flipped, look closely: if all 4 wings are flipped, use the standard 3-layer OLL parity; if only the 2 inner wings are flipped, use inner-wing parity. The cube shows the inner-wing case.';

  @override
  String get stepSixInnerWingParity => 'Two inner wings flipped';

  @override
  String get stepSixInnerWingParityBody =>
      'Here the outer wings of the front top edge are fine and only the 2 inner wings are flipped. Keep that edge at the front of the top layer and turn only the third slices (3R, 3L): the inner wings flip back and the rest of the cube stays solved.';

  @override
  String get stageTwoFirstLayer => 'Build the bottom layer';

  @override
  String get stageTwoTopColor => 'Make the top one color';

  @override
  String get stageTwoFinish => 'Finish the corners';

  @override
  String get explainTwoFirstLayer =>
      'Complete the bottom layer: its four corners match each other and the side colors.';

  @override
  String get explainTwoTopColor =>
      'Turn the top until all four top stickers show the same color, keeping the bottom layer.';

  @override
  String get explainTwoFinish =>
      'Move the last corners into place to finish the cube.';

  @override
  String get tabSolve => 'Solve';

  @override
  String get tabScan => 'Scan';

  @override
  String get tabAcademy => 'Academy';

  @override
  String get tabTrain => 'Train';

  @override
  String get openCubeSolver => 'Open 3D Cube & Solver';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Training';

  @override
  String get trainSubtitle => 'Sharpen your skills every day.';

  @override
  String get settings => 'Settings';

  @override
  String get settingsSoundHaptics => 'Sound & haptics';

  @override
  String get settingsSoundHapticsDesc =>
      'Clicks and vibrations when you turn the cube.';

  @override
  String get settingsAnimationSpeed => 'Default animation speed';

  @override
  String get settingsAnimationSpeedDesc =>
      'How fast the cube turns when moves play.';

  @override
  String get settingsResetProgress => 'Reset progress';

  @override
  String get settingsResetProgressDesc =>
      'Clear finished Academy lessons and your daily streak.';

  @override
  String get resetProgressTitle => 'Reset all progress?';

  @override
  String get resetProgressBody =>
      'Your finished lessons and your daily streak will be erased. This cannot be undone.';

  @override
  String get resetProgressDone => 'Progress reset.';

  @override
  String get cancel => 'Cancel';

  @override
  String get settingsPrivacyAds => 'Privacy & ads';

  @override
  String get settingsPrivacyAdsDesc =>
      'Review or change your ad consent choices.';

  @override
  String get playbackPrevious => 'Previous';

  @override
  String get playbackNext => 'Next';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solved in $count moves!',
      one: 'Solved in 1 move!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Shape the Next Version';

  @override
  String get feedbackBody =>
      'Want to suggest a feature or influence the next version of CubeMentor? Write to us at:';

  @override
  String get feedbackEmailCopied =>
      'No email app found, so we copied the address to your clipboard.';

  @override
  String get adWatchToUnlock => 'Watch ad';

  @override
  String get adLoading => 'Loading a short video…';

  @override
  String get adRewardNotEarned => 'Watch the whole video to unlock it.';

  @override
  String get adUnavailableFreePass =>
      'No video available right now — unlocked for free this time.';

  @override
  String get settingsPrivacyAdsError =>
      'Couldn\'t open the privacy options. Try again later.';

  @override
  String get celebrateAnon => 'Way to go!';

  @override
  String get celebrateCubeSolved => 'Cube solved!';

  @override
  String get celebrateDailyDone => 'Daily challenge complete!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit moves',
      one: '$count / 1 move',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Any scramble can be solved in $limit moves or fewer',
      one: 'Any scramble can be solved in 1 move or fewer',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Not Now';

  @override
  String get settingsColorScheme => 'Cube color scheme';

  @override
  String get colorSchemeWestern => 'Western';

  @override
  String get colorSchemeJapanese => 'Japanese';

  @override
  String get colorSchemeWesternDesc =>
      'White opposite yellow, blue opposite green';

  @override
  String get colorSchemeJapaneseDesc =>
      'White opposite blue, yellow opposite green';

  @override
  String dailyYourTime(String time) {
    return 'Your time: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'You have $seconds seconds to inspect the cube. Tap to start the countdown.';
  }

  @override
  String get timerInspectTapReady => 'Tap when ready to start solving';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Inspection passed $seconds s, so the clock started on its own: +2 s penalty';
  }

  @override
  String timerAvgOf(int count) {
    return 'Avg of $count';
  }

  @override
  String get timerAvgNote => 'Averages drop the best and worst times';

  @override
  String get timerPbSub => 'Best single';

  @override
  String get timerPlus2Caption => '+2 s penalty';

  @override
  String get timerDnfCaption => 'Did Not Finish';

  @override
  String get timerDeleteCaption => 'Remove this solve';

  @override
  String get patternBullsEye => 'Bull\'s-eye';

  @override
  String get patternFramedCenter => 'Framed center';

  @override
  String get patternBlockCheckerboard => 'Block checkerboard';

  @override
  String get patternCubeInCubeInCube => 'Cube in a cube in a cube';

  @override
  String get patternUnionJack => 'Union Jack';

  @override
  String get patternKilt => 'Kilt';

  @override
  String get patternSixTs => 'Six T\'s';

  @override
  String get patternTwinPeaks => 'Twin peaks';

  @override
  String get patternSpiral => 'Spiral';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Center spots';

  @override
  String get patternStripes => 'Stripes';

  @override
  String get patternAnaconda => 'Anaconda';

  @override
  String get patternZigzag => 'Zigzag';

  @override
  String get patternFourSpots => 'Four spots';

  @override
  String get patternGreenMamba => 'Green mamba';

  @override
  String get patternPlusMinus => 'Plus minus';

  @override
  String guideStepCounter(int current, int total) {
    return 'Step $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Move $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Move $current / $total';
  }

  @override
  String get dailyStep1Title => 'Step 1: Scramble your cube';

  @override
  String get dailyStep2Title => 'Step 2: Solve the cube';

  @override
  String dailyPersonalBest(String time) {
    return 'Personal best: $time';
  }

  @override
  String get dailyRecentDays => 'Recent days';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-day streak! You\'re on fire!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Cube scrambled! Now go solve it';

  @override
  String get dailyCongratsTitle => 'Congratulations!';

  @override
  String dailyCongratsBody(String time) {
    return 'You solved today\'s challenge in $time.';
  }

  @override
  String get dailyCongratsDone => 'Back to the challenge';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count patterns',
      one: '1 pattern',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'Double turn · 180°';

  @override
  String get homeAcademy => 'Academy';

  @override
  String get homePatterns => 'Cool Patterns';

  @override
  String get homePractice => 'Timer & Daily Challenge';

  @override
  String get homeTapToPlay => 'Tap the cube to play in 3D';

  @override
  String get homeScanSolveDesc => 'Camera or manual entry';

  @override
  String get homeAcademyDesc => 'Step-by-step lessons';

  @override
  String get homePatternsDesc => 'Stunning 3D designs';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'Today\'s challenge awaits';

  @override
  String get scanChoiceSubtitle => 'How would you like to start?';

  @override
  String get scanChoiceCamera => 'Scan with camera';

  @override
  String get scanChoiceCameraDesc =>
      'Show each face to the camera and get the solution.';

  @override
  String get academyAllSizes => 'All sizes';

  @override
  String homeAcademyProgress(int done, int total) {
    return '$done / $total lessons completed';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total completed';
  }

  @override
  String get lessonStageConcept => 'Concept';

  @override
  String get lessonStageExamples => 'Examples';

  @override
  String get lessonStagePractice => 'Practice';

  @override
  String get lessonStageNext => 'You did it!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Stage $index of $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Example $index of $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Practice $index of $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Go straight on to $lesson.';
  }

  @override
  String get lessonFreePractice => 'Free practice';

  @override
  String freePracticeBanner(String topic) {
    return 'Practice freely: solve the cube from the start up through $topic!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Turn the $face face the way the arrow shows. Its center stays put; only the pieces around it travel.';
  }

  @override
  String cueTrigger(String front) {
    return 'Right-hand trigger, $front facing you: right face up, top to the left, right face down, top back to the right.';
  }

  @override
  String get cueTriggerBack =>
      'The sixth trigger in a row brings the cube back exactly as it was. Six is the magic number!';

  @override
  String cueSliceInner(String face) {
    return 'Turn only the inner slice next to the $face face. The $face face itself stays still, so the centers split apart.';
  }

  @override
  String cueSliceWide(String face) {
    return 'A wide turn: the $face face and the slice next to it turn together, like one thick layer.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Turn the whole cube so the $top center is on top and the $front center faces you.';
  }

  @override
  String get cueTurnTop =>
      'Turn only the top layer, as the arrow shows, to set up the next algorithm.';

  @override
  String get cueAlignTop =>
      'Last move: turn the top layer to line up its colors. Done!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'The $piece edge is in the top layer. Turn the top until it sits right above the $center center, then turn that face twice to bring it down.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'The $piece edge is stuck in the middle layer. Lift it to the top, line it up above the $center center, then bring it down.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'The $piece edge is in its spot but flipped: its white faces sideways. Take it out and lift it to the top, white facing up, then bring it down next to the $center center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'CFOP style: the bottom may turn too. Drop the $piece edge in and turn the bottom so it lines up with the $center center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Turn the top so the $piece corner sits right above its slot, between the $a and $b sides. Repeat the right-hand trigger until it drops in, correctly turned.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'The $piece corner is in its slot but twisted. One trigger pops it out (a yellow corner takes its place); keep repeating over the same slot until it drops back in with white down. Don\'t turn the cube to chase it.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Turn the top until the $piece edge lines up with the $a center, then send it down to the right, into the slot between $a and $b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Turn the top until the $piece edge lines up with the $a center, then send it down to the left, into the slot between $a and $b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'The $piece edge is in its slot but flipped. Insert a yellow edge there to push it out to the top, then insert it again between $a and $b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'A yellow line: turn the top so it runs from left to right, keep $front facing you, then apply the yellow-cross algorithm.';
  }

  @override
  String cueYellowL(String front) {
    return 'A yellow L: turn the top so the L points to the back left, keep $front facing you, then apply the algorithm. It becomes a line.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Only the yellow center is yellow: a dot. Apply the algorithm once with $front facing you to get an L. A dot can take three rounds, so keep going.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Turn the top until the $piece edge matches the $center center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Two matched edges sit at the back and on the right. With $front facing you, apply the swap: the front and left edges trade places.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'The matched edges sit opposite each other. Apply the swap once with $front facing you; afterwards two neighbors match.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'The $piece corner is already in its spot. Keep it at the front right, $front facing you, and cycle the other three corners.';
  }

  @override
  String cueCornersNone(String front) {
    return 'No yellow corner is in its spot yet. Cycle once with $front facing you; afterwards one corner is home.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Twist the $piece corner at the front right: repeat the down-trigger in pairs until its yellow faces up. The lower layers look messy for now; they come back with the last corner!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'The $piece corner needs four triggers this time. Keep going: yellow always comes up after two or four.';
  }

  @override
  String get cueTwistNext =>
      'Turn only the top layer to bring the next twisted corner to the front right. Don\'t turn the whole cube now!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Pair the $piece corner with the $edge edge on top, then insert the pair into the slot between $a and $b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'The $piece corner is stuck in its slot with the wrong edge. Take it out to the top first, then pair it up and insert it.';
  }

  @override
  String cueOllSune(String front) {
    return 'With $front facing you, apply Sune to turn the yellow corners up.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'One Sune was not enough this time. Turn the top and apply Sune again, $front facing you.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Two corners need to swap. Keep the matching pair (headlights) on the left, $front facing you, and apply the T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'The corners are done. Keep the $piece edge at the back and cycle the other three edges with the U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'No top edge matches its center yet. Apply the U-perm once from any side; afterwards one edge does.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Two neighboring top corners need to swap. Keep the matching pair on the left, $front facing you, and apply the swap.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'The two corners to swap sit diagonally. Apply the diagonal swap with $front facing you.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Bring the stray $color center piece home with the center 3-cycle: slice, top, slice, then everything back.';
  }

  @override
  String cueCenterBar(String color) {
    return 'A whole bar of $color center pieces sits on the wrong face. Lift it with the slice, turn the top, and bring it back home.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Pair both $piece edge pieces: line them up, slice, swap in an unpaired edge with the right-hand moves, then slice back.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'The last edges: pair the $piece edge with the last-two-edges algorithm, which keeps every finished edge intact.';
  }

  @override
  String cueParityOll(String front) {
    return 'OLL parity: one top edge is flipped, which never happens on a 3×3. Keep it at the front, $front facing you, and apply the parity fix before any normal OLL.';
  }

  @override
  String get cueParityPll =>
      'PLL parity: two top edges are swapped, which never happens on a 3×3. Keep them at the front and back, apply the parity swap, then line up the top.';

  @override
  String cueParityFive(String front) {
    return 'Edge parity: the two outer wings of one edge are swapped, the only parity a 5×5 has. Keep that edge at the front, $front facing you, and apply the fix once.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Inner-wing parity: only the 2 inner wings of the top edge are flipped. Keep it at the front, $front facing you, and turn only the third slices.';
  }

  @override
  String get wingRuleAllFour => 'All 4 wings flipped';

  @override
  String get wingRuleAllFourFix => '3-layer OLL parity (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Only the 2 inner wings flipped';

  @override
  String get wingRuleInnerTwoFix => 'Inner-wing parity (3R)';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingWhatTitle => 'Your cube, solved in seconds.';

  @override
  String get onboardingWhatBody =>
      'Solve, learn and play every cube from 2×2 to 6×6.';

  @override
  String get onboardingScanTitle => 'Point, scan, done!';

  @override
  String get onboardingScanBody => 'Point the camera, follow the 3D solution.';

  @override
  String get onboardingLearnTitle => 'Learn in the Academy';

  @override
  String get onboardingLearnBody =>
      'Short lessons take you from zero to solved.';

  @override
  String get scanChoiceManualDesc =>
      'Tap in the colors of each face, sticker by sticker.';

  @override
  String get scanChoiceManual => 'Enter colors manually';

  @override
  String get scanTryAgain => 'Try again';

  @override
  String get scanEditManually => 'Fix colors by hand';

  @override
  String get crownExplain =>
      'A layer is one horizontal slice of the cube: the first layer is the white layer at the bottom, the second is the middle layer and the third is the yellow layer on top.';

  @override
  String get lessonObjectiveHeading => 'Your Goal';

  @override
  String get dirRowTop => 'Top row of the front face';

  @override
  String get dirRowBottom => 'Bottom row of the front face';

  @override
  String get dirColumnRight => 'Right column of the front face';

  @override
  String get dirColumnLeft => 'Left column of the front face';

  @override
  String get solveChoiceTitle => 'How do you want to solve it?';

  @override
  String get solveChoiceFastDesc =>
      'The shortest solution, played move by move.';

  @override
  String get solveChoiceGuidedDesc =>
      'Learn the layer-by-layer method one step at a time.';

  @override
  String get guidedSolvedTitle => 'Solved!';

  @override
  String get guidedSolvedBody => 'You followed every step and solved the cube.';

  @override
  String get solveAgain => 'Solve again';

  @override
  String get backToHome => 'Back to Home';

  @override
  String get dailyStatTime => 'Today\'s time';

  @override
  String get dailyStatBest => 'Personal best';

  @override
  String get dailyStatStreak => 'Current streak';

  @override
  String get dailyStatBestStreak => 'Best streak';

  @override
  String get privacyPolicyTitle => 'Privacy policy';

  @override
  String get settingsPrivacyPolicyDesc =>
      'What CubeMentor stores and what the ads use.';

  @override
  String get privacyIntro =>
      'CubeMentor works without an account and without servers of its own. This page explains what stays on your device and what our ad partner uses.';

  @override
  String get privacyDataTitle => 'Your data stays on your device';

  @override
  String get privacyDataBody =>
      'Your language, settings, lesson progress, solve times and daily streak are saved only on this device. We have no servers, so we never receive them. Uninstalling the app deletes them.';

  @override
  String get privacyCameraTitle => 'Camera';

  @override
  String get privacyCameraBody =>
      'The camera is used only while you scan a cube. Frames are analyzed on your device to read the sticker colors; no photo or video is saved or sent anywhere.';

  @override
  String get privacyAdsTitle => 'Ads';

  @override
  String get privacyAdsBody =>
      'The app shows ads from Google AdMob. Google may use device identifiers and ad interaction data to show and measure ads, as described in Google\'s privacy policy. Where the law requires it, you are asked for consent first and can change it in Settings.';

  @override
  String get privacyContactTitle => 'Contact';

  @override
  String privacyContactBody(String email) {
    return 'Questions about privacy? Write to us at $email.';
  }

  @override
  String get scanTurnLeftShort => 'Turn left';

  @override
  String get scanTurnRightShort => 'Turn right';

  @override
  String get scanTurnDownShort => 'Turn down';

  @override
  String get scanTurnUpShort => 'Turn up';

  @override
  String get scanFlipCube => 'Flip the cube (180°)';

  @override
  String get scanHoldStill => 'Hold still…';

  @override
  String get scanCaptured => 'Captured!';

  @override
  String get scanSameFace => 'This face is already scanned';

  @override
  String get scanPreviewBadge => 'Preview · final colors checked after 6 faces';

  @override
  String get scanRescanThisFace => 'Rescan this face';

  @override
  String get scanStartOverTitle => 'Start over?';

  @override
  String get scanStartOverBody =>
      'This clears all 6 scanned faces. To fix one face, just rescan that face.';

  @override
  String get scanZoomHint => 'Tap a face to zoom in and fix its colors';

  @override
  String get scanFaceEditorDone => 'Done';

  @override
  String get scanReportInaccurate => 'Report inaccurate scan';

  @override
  String get scanReportSaved =>
      'Scan saved on this device to help improve the scanner.';

  @override
  String get scanReportCopy => 'Copy';

  @override
  String get scanReportCopied => 'Scan data copied';

  @override
  String get scanReportFailed => 'Couldn\'t save the scan.';

  @override
  String get scanIssueInnerCenters =>
      'Some center stickers look wrong: every color needs the same number of centers.';

  @override
  String get scanIssueEdges =>
      'Check the blinking edge stickers: their colors don’t fit.';

  @override
  String solveTitle(int size) {
    return '$size×$size Solve';
  }

  @override
  String get resetView => 'Reset view';

  @override
  String get holdTitle => 'Hold your cube like this';

  @override
  String get holdFlipBack =>
      'You scanned the bottom face last. Tip the top toward you once, so the first face you scanned looks at you again.';

  @override
  String get holdPromptScanned =>
      'Hold the cube the way you scanned the first face: that face toward you, the same face on top.';

  @override
  String get holdReady => 'Ready, let\'s solve';

  @override
  String get timerNewScramble => 'New scramble';

  @override
  String get introDetailsToggle => 'How it works';

  @override
  String get glossaryDaisy =>
      'Daisy = the yellow center with the four white edges around it, like a flower.';

  @override
  String get glossaryPetal =>
      'Petal = one of those white edges, its white sticker facing up.';

  @override
  String get glossarySune =>
      'Sune = the name of a short 7-move algorithm that twists the top corners until the top is all yellow.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = algorithms that swap the places of top pieces; the letter hints at the shape of the swap.';

  @override
  String get glossaryHeadlights =>
      'Headlights = two same-color stickers side by side on one side of the top layer, like a car\'s two lamps.';

  @override
  String get glossaryParity =>
      'Parity = a case a 3×3 never has, like one flipped edge. It\'s not your mistake: one special algorithm fixes it.';

  @override
  String get glossaryOllPll =>
      'OLL = make the top face all yellow. PLL = then move the top pieces to their places.';

  @override
  String get glossaryF2l =>
      'F2L = First Two Layers: each white corner goes in together with its middle edge.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Move $current / $total';
  }

  @override
  String get patternSuperflipSub => 'Every edge flipped';

  @override
  String get settingsDailyReminder => 'Daily reminder';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'A nudge at $time when today\'s challenge is still open';
  }

  @override
  String reminderEnabled(String time) {
    return 'Reminder set for $time every day';
  }

  @override
  String get reminderPermissionDenied =>
      'Notifications are blocked. Allow them for CubeMentor in your phone settings to get the reminder.';

  @override
  String get reminderChannelName => 'Daily challenge reminder';

  @override
  String get reminderNotificationTitle => 'Your daily challenge is waiting';

  @override
  String get reminderNotificationBody =>
      'A fresh scramble is ready. A few minutes keeps your streak going!';

  @override
  String dailyReminderOffer(String time) {
    return 'Want a reminder at $time for tomorrow\'s challenge?';
  }

  @override
  String get dailyReminderOfferAction => 'Remind me';

  @override
  String get privacyRemindersTitle => 'Reminders';

  @override
  String get privacyRemindersBody =>
      'The daily reminder is off unless you turn it on. It is scheduled on your device by the system; nothing is sent to us or anyone else. You can turn it off in Settings at any time.';

  @override
  String get privacyDiagnosticsTitle => 'Crash reports';

  @override
  String get privacyDiagnosticsBody =>
      'The app has no crash-reporting service of its own. If you allowed your phone to share usage and diagnostics with Google, Google Play may receive crash and performance reports under its own policy; we only see them as aggregated statistics.';

  @override
  String get patternPlaySteps => 'Play step by step';

  @override
  String get patternPreviewHint =>
      'Drag to turn the pattern and see every side';

  @override
  String get scanPaintHint =>
      'Pick a color below, then tap stickers to paint them · Long-press a face to edit it up close';

  @override
  String get scanFaceEditorHint =>
      'Tap a sticker to paint it · The strips around it show the neighboring faces';

  @override
  String get scanFriendlyRetry =>
      'Didn\'t come out right? No worries, try scanning again';

  @override
  String get scanScanAgain => 'Scan again';

  @override
  String get solveSomethingWrong => 'Something went wrong?';

  @override
  String get solveRescanBody =>
      'Started and something got mixed up? Rescan now and you\'ll get an even shorter solve!';

  @override
  String get solveRescanNow => 'Rescan now';

  @override
  String get solveKeepGoing => 'Keep going';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solved in $count moves!',
      one: 'Solved in 1 move!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pattern done in $count moves!',
      one: 'Pattern done in 1 move!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'Beautiful! Turn your cube and admire it from every side.';

  @override
  String get solvedCelebrationBody =>
      'Great job! Every face is one color again.';

  @override
  String get celebrationContinue => 'Awesome!';

  @override
  String get homePlay3d => 'Play in 3D';

  @override
  String get infoMore => 'Tell me more';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Unlocking $count more free lessons & patterns…',
      one: 'Unlocking 1 more free lesson or pattern…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Top: $top · Front: $front';
  }

  @override
  String get chunkTopTurn => 'Turn the top';

  @override
  String get chunkCubeTurn => 'Turn the whole cube';

  @override
  String get chunkRightTrigger => 'Right Hook';

  @override
  String get chunkLeftTrigger => 'Left Hook';

  @override
  String get chunkDownTrigger => 'Corner Twister';

  @override
  String get chunkTuckIn => 'Tuck-in';

  @override
  String get chunkHalfTurn => 'Double turn';

  @override
  String get chunkYellowCross => 'Cross Maker';

  @override
  String get chunkSune => 'Fish Spin';

  @override
  String get chunkEdgeSwap => 'Edge Swapper';

  @override
  String get chunkCornerCycle => 'Corner Carousel';

  @override
  String get chunkEdgeRight => 'Slide Right';

  @override
  String get chunkEdgeLeft => 'Slide Left';

  @override
  String get chunkTPerm => 'T-Switch';

  @override
  String get chunkUPerm => 'Edge Carousel';

  @override
  String get chunkYPerm => 'Diagonal Jump';

  @override
  String get chunkCenterCycle => 'Center Shuffle';

  @override
  String get chunkCenterBar => 'Bar Slide';

  @override
  String get chunkEdgePair => 'Edge Zipper';

  @override
  String get chunkEdgeLast => 'Final Zip';

  @override
  String get chunkParity => 'Edge Flip Fix';

  @override
  String get chunkPllParity => 'Edge Swap Fix';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index of $count';
  }

  @override
  String get capCubeTurn =>
      'Turn the whole cube the way the arrow shows: the layers stay as they are.';

  @override
  String get capTopTurn => 'Turn only the top layer to set up the next move.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Turn only the top until the $piece edge sits right above the $center center.';
  }

  @override
  String capCrossDrop(String center) {
    return 'Turn the $center side twice: the edge drops down next to the white center.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Wrong spot! Turn that side twice to lift the $piece edge up to the top.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Lift the $piece edge to the top: side up, top turns, side back down.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'The $piece edge is upside down. Turn the front once to pop it out.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Turn only the top until the $piece edge is at the top right, its white sticker facing right.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Turn the right side down: the edge moves next to the $center center.';
  }

  @override
  String get capCrossSideIn =>
      'Turn the front once: the edge drops in, white facing down.';

  @override
  String get capCrossSideRestore =>
      'Turn the right side back up, so the pieces already placed return home.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Turn only the top until the $piece corner sits above its slot, between $a and $b.';
  }

  @override
  String get capCornerTuck =>
      'Tuck it in: right side up, top away, right side down. White ends up on the bottom.';

  @override
  String get capCornerRepeat =>
      'Same trigger again: each one turns the corner a little. Keep the slot at the front right.';

  @override
  String capCornerPop(String piece) {
    return 'The $piece corner is stuck in its slot. This first trigger pops it out to the top.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Last trigger: the $piece corner drops in with white facing down!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Turn only the top until the $piece edge\'s front color matches the $center center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Part 1: move the $piece edge away and lift the slot\'s corner up to the top.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Part 2: bring the corner back down, and the edge drops into the $a–$b slot.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'The $piece edge is stuck in its slot. Send any top edge in to push it out.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'The $piece edge is on top now: line it up and send it in like before.';
  }

  @override
  String get capYellowAimL =>
      'Turn only the top so the yellow L points to the back left.';

  @override
  String get capYellowAimLine =>
      'Turn only the top so the yellow line runs from left to right.';

  @override
  String get capYellowDot =>
      'Dot: only the yellow center. One round turns it into an L.';

  @override
  String get capYellowL => 'L-shape: this round turns it into a line.';

  @override
  String get capYellowLine =>
      'Line: one last round and the yellow cross is done!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Turn only the top until two edges match, like the $piece edge on $center. Two match, yes!';
  }

  @override
  String get capEdgesSwap =>
      'The back and right edges already match: the edge swap trades the front and left ones.';

  @override
  String get capEdgesOpposite =>
      'Only opposite edges match. Swap once from here, then two neighbors will match.';

  @override
  String capCornersHome(String piece) {
    return 'The $piece corner is already home. Keep it at the front right while the other three move around.';
  }

  @override
  String get capCornersNone =>
      'No yellow corner is home yet. One cycle from here puts one home.';

  @override
  String capTwist(String piece) {
    return 'Down trigger, twice: the $piece corner twists a step. Repeat in pairs until yellow is up.';
  }

  @override
  String get capTwistKeepGoing =>
      'Keep going! The bottom looks messy now; it fixes itself with the last corner.';

  @override
  String get capTwistDone => 'Yellow is up: this corner is done!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'The $piece edge is down but in the wrong spot. Lift it to the top, line it up above the $center center and bring it down.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'The $piece edge is on top, but its white faces sideways. Bring it to the top right, then right side down, front, right side up: it drops in next to the $center center.';
  }

  @override
  String get stepCrossWrongSlot => 'Edge in the wrong spot';

  @override
  String get stepCrossFlipped => 'Edge flipped in place';

  @override
  String get stepCrossTopSide => 'White facing sideways';

  @override
  String get stepCrossTopSideBody =>
      'A white edge on top whose white sticker faces sideways would land flipped with a double turn. Instead, hold its other color’s center in front and turn the top until the edge is at the top right, white facing right. Then turn the right side down, turn the front once and turn the right side back up.';

  @override
  String get stepCornersFacing => 'White facing you';

  @override
  String get stepCornersStuck => 'Corner stuck below';

  @override
  String get stepMiddleStuck => 'Edge stuck in its slot';

  @override
  String get stepYellowLine => 'Case: line';

  @override
  String get stepYellowL => 'Case: L-shape';

  @override
  String get stepYellowDot => 'Case: dot';

  @override
  String get stepEdgesAdjacent => 'Two neighbors match';

  @override
  String get stepEdgesOpposite => 'Opposite edges match';

  @override
  String get stepCornersTwice => 'Cycle twice';

  @override
  String get stepCornersNoneHome => 'No corner home yet';

  @override
  String get stepTwistMore => 'A corner needing four';

  @override
  String get stepTwoSuneTwice => 'One corner up, mirrored';

  @override
  String get lessonChallengeTitle => 'Real-cube challenge';

  @override
  String lessonChallenge(String stage) {
    return 'Scramble your own cube and solve it up to “$stage” 5 times before the next lesson!';
  }

  @override
  String get lessonChallengeIntro =>
      'Grab your cube and try each move from this lesson 5 times, until your hands know them by heart.';

  @override
  String get lessonChallengeScan => 'Scan my real cube';

  @override
  String get lessonChallengeOnScreen => 'Scrambled cube on screen';

  @override
  String get lessonShowWord => 'Show the new words';

  @override
  String get introAlgorithmsHeading => 'Algorithms in this lesson';

  @override
  String get lessonReplay => 'Replay lesson';

  @override
  String get cubeSecretsTitle => 'Cube Secrets';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count discovered',
      one: '1 discovered',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Every video you watch to the end in CubeMentor reveals a new cube secret. How many will you discover?';

  @override
  String get cubeSecretsCompare =>
      'Compare with your friends — maybe they’ve already uncovered more secrets than you, and you can peek at theirs!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Secret #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Next secret: #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'A new secret is hiding here, waiting to be revealed.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Watch a video to reveal Secret #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Secret Unlocked! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Awesome! Thanks to watching, you just unlocked a brand-new cube secret!';

  @override
  String get cubeSecretsAwesome => 'Awesome!';

  @override
  String get cubeSecretsNoVideo =>
      'No video available right now. Try again in a little while!';

  @override
  String get cubeSecretsAllFound =>
      'You\'ve uncovered every secret for now. Keep cubing!';

  @override
  String get cubeSecret1 =>
      'A 3×3 cube can be mixed up in 43,252,003,274,489,856,000 different ways. Visiting one mix per second would take about 1.4 trillion years: roughly 100 times the age of the universe!';

  @override
  String get cubeSecret2 =>
      'Every scrambled 3×3 can be solved in 20 moves or fewer. Proving it in 2010 took computers donated by Google about 35 years of computing time!';

  @override
  String get cubeSecret3 =>
      'In 2024 a robot built by Mitsubishi Electric engineers solved a cube in 0.305 seconds: about the time it takes you to blink!';

  @override
  String get cubeSecret4 =>
      'Ernő Rubik, the inventor of the cube, needed more than a month to solve his own puzzle for the very first time.';

  @override
  String get cubeSecret5 =>
      'Repeat any move sequence over and over and the cube always comes back to solved. The longest any sequence can need is 1,260 repeats!';

  @override
  String get cubeSecret6 =>
      'Top blindfolded cubers memorize more than 60 scrambled cubes, put on a blindfold and solve them all in under an hour.';

  @override
  String get cubeSecret7 =>
      'Take a cube apart and snap the pieces back in at random: only 1 time in 12 will it still be solvable.';

  @override
  String get cubeSecret8 =>
      'Only about 490 million positions need the full 20 moves. Out of 43 quintillion, that is roughly 1 in 90 billion!';

  @override
  String get cubeSecret9 =>
      'In 2019 a robot hand trained by OpenAI learned to solve a cube with one hand, even while wearing a rubber glove or being poked by a toy giraffe!';

  @override
  String get cubeSecret10 =>
      'In 1981, 12-year-old Patrick Bossert wrote a book on how to solve the cube, and it sold more than a million copies!';

  @override
  String get cubeSecret11 =>
      'Do R U R\' U\' six times in a row and your cube lands right back where it started. Try it now!';

  @override
  String get cubeSecret12 =>
      'In 2019 an AI called DeepCubeA taught itself to solve the cube with zero human tips, and it often found the shortest possible solution.';

  @override
  String get cubeSecret13 =>
      'In 2023 Max Park solved a 3×3 in 3.13 seconds at an official competition. The very best solvers now need about 3 seconds!';

  @override
  String get cubeSecret14 =>
      'The \"superflip\" has every edge flipped while everything else looks solved. In 1995 it became the first position proven to need all 20 moves.';

  @override
  String get cubeSecret15 =>
      'In 2015, 14-year-old Lucas Etter became the first person to solve a cube in under 5 seconds in competition: 4.90!';

  @override
  String get cubeSecret16 =>
      'The Masterpiece Cube, made in 1995 with real gold and 185 carats of gemstones, was valued at 1.5 million dollars.';

  @override
  String get cubeSecret17 =>
      'In 1981 mathematicians could only prove that every cube was solvable in 52 moves. It took almost 30 more years to bring that number down to 20.';

  @override
  String get cubeSecret18 =>
      'In 2014 CubeStormer 3, a robot made of LEGO bricks and a smartphone, solved a cube in 3.253 seconds.';

  @override
  String get cubeSecret19 =>
      'In 2017 French puzzle maker Grégoire Pfennig built a working 33×33×33 cube with more than 6,000 pieces!';

  @override
  String get cubeSecret20 =>
      'Ernő Rubik built the first cube in 1974 out of wood, to help his design students understand how objects move in 3D.';

  @override
  String get cubeSecret21 =>
      'The first World Championship, in Budapest in 1982, was won with a solve of 22.95 seconds. Today thousands of kids beat that time.';

  @override
  String get cubeSecret22 =>
      'Cubers have solved cubes underwater on a single breath, and Guinness World Records keeps track of who solves the most.';

  @override
  String get cubeSecret23 =>
      'Chinese cuber Que Jianyu set a Guinness World Record by solving three cubes while juggling them!';

  @override
  String get cubeSecret24 =>
      'Tony Fisher built a giant 3×3 that is more than 1.5 meters tall on each side, and it really turns!';

  @override
  String get cubeSecret25 =>
      'Solving with your feet was an official competition event until 2019, and the best \"feet cubers\" finished in under 20 seconds!';

  @override
  String get cubeSecret26 =>
      'If someone twists just one corner in place, the cube can never be solved, no matter how many moves you try.';

  @override
  String get cubeSecret27 =>
      'On a 3×3 you can never swap just two pieces and leave everything else alone: swaps always come in pairs.';

  @override
  String get cubeSecret28 =>
      'In the 2006 movie \"The Pursuit of Happyness\", Will Smith\'s character impresses a future boss by solving a cube during a taxi ride.';

  @override
  String get cubeSecret29 =>
      'In the Pixar movie WALL-E (2008), the little robot shows EVE a cube, and she solves it in a flash.';

  @override
  String get cubeSecret30 =>
      'In 2014 Google celebrated the cube\'s 40th birthday with a Doodle you could actually twist and play.';

  @override
  String get cubeSecret31 =>
      'Jessica Fridrich, who made the most popular speed method famous, is a university professor who studies hidden messages in digital images.';

  @override
  String get cubeSecret32 =>
      'In 1976 Terutoshi Ishige patented an almost identical cube in Japan, invented completely on his own.';

  @override
  String get cubeSecret33 =>
      'Back in 1972, before the 3×3 existed, Larry Nichols patented a 2×2 puzzle whose pieces were held together by magnets.';

  @override
  String get cubeSecret34 =>
      'In the Fewest Moves event, cubers get one hour, pen and paper to find the shortest solution they can. The record is just 16 moves!';

  @override
  String get cubeSecret35 =>
      'Most randomly scrambled cubes have a shortest solution of exactly 18 moves.';

  @override
  String get cubeSecret36 =>
      'If you only count quarter turns, so a half turn counts as two moves, every cube can be solved in 26 moves. That was proven in 2014.';

  @override
  String get cubeSecret37 =>
      'A 4×4 cube has about 7.4 × 10^45 positions: a number with 46 digits!';

  @override
  String get cubeSecret38 =>
      'The 7×7, the biggest cube in official competitions, has so many positions that the number has 161 digits.';

  @override
  String get cubeSecret39 =>
      'In 2013 Mats Valk became the first person to break 6 seconds in competition, with a 5.55.';

  @override
  String get cubeSecret40 =>
      'In 2018 Yusheng Du solved a cube in 3.47 seconds, and that world record stood for almost five years.';

  @override
  String get cubeSecret41 =>
      'The world record for the 2×2 has dropped below half a second. Blink and you miss it!';

  @override
  String get cubeSecret42 =>
      'Top blindfolded solvers memorize and solve a 3×3 in under 15 seconds in total, memorizing included!';

  @override
  String get cubeSecret43 =>
      'Blindfolded cubers turn the pieces into letters and the letters into silly words and stories, so they can remember a whole scramble.';

  @override
  String get cubeSecret44 =>
      'In 2016 the robot Sub1 Reloaded became the first machine to solve a cube in under one second: 0.637!';

  @override
  String get cubeSecret45 =>
      'In 2018 two MIT students built a robot that solved a cube in 0.38 seconds.';

  @override
  String get cubeSecret46 =>
      'Oskar van Deventer designed a working 17×17×17 cube in 2011, printed piece by piece on a 3D printer.';

  @override
  String get cubeSecret47 =>
      'When the picture on the centers matters too, a 3×3 has 2,048 times more positions than a normal one.';

  @override
  String get cubeSecret48 =>
      'The Megaminx has 12 faces and about 10^68 positions: a number with 69 digits.';

  @override
  String get cubeSecret49 =>
      'A 2×2 cube has 3,674,160 positions, and every one of them can be solved in 11 moves or fewer.';

  @override
  String get cubeSecret50 =>
      'Mathematicians use the cube to teach \"group theory\", a part of math about moves that can be combined and undone.';

  @override
  String get cubeSecret51 =>
      'From a solved cube there are 18 different single moves, and after just two moves there are already 243 different positions.';

  @override
  String get cubeSecret52 =>
      'Flipping a single edge in place also makes a 3×3 impossible to solve until you flip it back.';

  @override
  String get cubeSecret53 =>
      'A 4×4 has no fixed centers. That is why big cubes have \"parity\": strange cases that can never happen on a 3×3.';

  @override
  String get cubeSecret54 =>
      'On a 3×3 the centers never change places with each other. That is why white is always opposite yellow on a standard cube.';

  @override
  String get cubeSecret55 =>
      'The Netflix documentary \"The Speed Cubers\" (2020) tells the story of the friendship between champions Feliks Zemdegs and Max Park.';

  @override
  String get cubeSecret56 =>
      'Australian cuber Feliks Zemdegs broke 3×3 world records again and again during the 2010s.';

  @override
  String get cubeSecret57 =>
      'The cube first went on sale in Hungary in 1977, under the name \"Magic Cube\".';

  @override
  String get cubeSecret58 =>
      'The cube went on sale around the world in 1980, and hundreds of millions have been sold since: one of the best-selling toys ever.';

  @override
  String get cubeSecret59 =>
      'In 1983 the cube even starred in its own Saturday-morning cartoon, as a magic cube with a face.';

  @override
  String get cubeSecret60 =>
      'The cube is part of the design collection of the Museum of Modern Art in New York.';

  @override
  String get cubeSecret61 =>
      'The World Cube Association, which runs official competitions, was founded in 2004. Hundreds of thousands of people have competed since.';

  @override
  String get cubeSecret62 =>
      'Official cube competitions are held in more than 100 countries.';

  @override
  String get cubeSecret63 =>
      'The fastest cubers make more than 10 turns every second during a solve.';

  @override
  String get cubeSecret64 =>
      'Top cubers can solve a 3×3 with just one hand in under 7 seconds.';

  @override
  String get cubeSecret65 =>
      'Popular speed methods are named after their inventors: Roux after Gilles Roux, and ZZ after Zbigniew Zborowski.';

  @override
  String get cubeSecret66 =>
      'The CFOP speed method has 78 algorithms just for the last layer: 57 for OLL and 21 for PLL.';

  @override
  String get cubeSecret67 =>
      'A beginner method takes around 100 moves. Speedcubers using CFOP average only about 55 to 60.';

  @override
  String get cubeSecret68 =>
      'Jessica Fridrich shared her speed method on the internet back in 1997, and it is still the most popular one today.';

  @override
  String get cubeSecret69 =>
      'Herbert Kociemba\'s Two-Phase Algorithm from 1992 finds a solution of around 20 moves for any cube in a split second.';

  @override
  String get cubeSecret70 =>
      'The letters cubers use for moves, like R, U and F, come from mathematician David Singmaster around 1980.';

  @override
  String get cubeSecret71 =>
      'The checkerboard pattern takes just three moves: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Cubers give their favorite algorithms funny names, like Sune, Niklas and the T-perm.';

  @override
  String get cubeSecret73 =>
      'In competition you get 15 seconds to inspect the cube before the timer starts, but you cannot turn it.';

  @override
  String get cubeSecret74 =>
      'The competition timer starts when you lift your hands off its pads and stops when you put both hands back down.';

  @override
  String get cubeSecret75 =>
      'In an \"average of 5\", the best and worst solves are dropped and the middle three are averaged.';

  @override
  String get cubeSecret76 =>
      'Most speedcubes have had magnets inside since around 2016. They help the layers snap neatly into place.';

  @override
  String get cubeSecret77 =>
      'Under each center cap of a speedcube hides a screw and a spring, so you can make it tighter or looser.';

  @override
  String get cubeSecret78 =>
      'Speedcubers put special silicone lube on their cubes to make them turn faster and smoother.';

  @override
  String get cubeSecret79 =>
      'Smart cubes with Bluetooth send every turn you make to an app on your phone.';

  @override
  String get cubeSecret80 =>
      'Fast cubers barely rotate the whole cube. They flick layers with quick \"finger tricks\" instead.';

  @override
  String get cubeSecret81 =>
      'The Square-1 changes its shape as you turn it, so solving means getting it back into a cube first.';

  @override
  String get cubeSecret82 =>
      'The Clock puzzle is an official event with no turning sides at all: you twist dials and push pins.';

  @override
  String get cubeSecret83 =>
      'The Pyraminx is a pyramid-shaped puzzle with 933,120 positions, not counting its easy tips.';

  @override
  String get cubeSecret84 =>
      'Mirror Blocks are a 3×3 where every side has the same color. You solve it by the shapes and sizes of the pieces instead.';

  @override
  String get cubeSecret85 =>
      'The Void Cube is a 3×3 with no centers at all: you can look straight through a hole in every face.';

  @override
  String get cubeSecret86 =>
      'On a Gear Cube, turning one face spins little gears all around the puzzle.';

  @override
  String get cubeSecret87 =>
      'The Floppy Cube is a 3×3 flattened to a single layer, so it is a great first twisty puzzle.';

  @override
  String get cubeSecret88 =>
      'In Japan many cubes use a different color scheme, with white opposite blue instead of yellow.';

  @override
  String get cubeSecret89 =>
      'Artists build giant portraits out of hundreds of cubes, twisting each one so its face becomes a few pixels of the picture.';

  @override
  String get cubeSecret90 =>
      'Many world records in cubing were set by teenagers.';

  @override
  String get cubeSecret91 =>
      'The 2×2 has no centers at all, so any corner can be treated as the one that stays in place.';

  @override
  String get cubeSecret92 =>
      'A 3×3 has 26 visible pieces: 8 corners, 12 edges and 6 centers.';

  @override
  String get cubeSecret93 =>
      'Corners have 3 stickers, edges have 2 and centers have just 1: 54 stickers in all on a 3×3.';

  @override
  String get cubeSecret94 =>
      'The original cube in Hungary was called \"Bűvös kocka\", which means \"Magic Cube\" in Hungarian.';

  @override
  String get cubeSecret95 =>
      'In 2020 Ernő Rubik wrote a book called \"Cubed\" about the story of his invention.';

  @override
  String get cubeSecret96 =>
      'The Pyraminx, Megaminx, Square-1 and Clock are all official competition puzzles, alongside cubes from 2×2 to 7×7.';

  @override
  String get cubeSecret97 =>
      'In official competitions, every scramble is made by a computer, so nobody can practice the exact same cube ahead of time.';

  @override
  String get cubeSecret98 =>
      'A 3×3 has 6 colors, and every color has its own opposite side that never changes.';

  @override
  String get cubeSecret99 =>
      'Cubers call their best time ever a \"PB\", short for personal best.';

  @override
  String get cubeSecret100 =>
      'You can solve a cube from any side you like: the colors of the centers always tell you where every piece belongs.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count of $total';
  }

  @override
  String get coachMessyBottom =>
      'Bottom looks messy — keep going, it fixes itself!';

  @override
  String get coachYellowDone => 'Yellow face done!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Real solve $number of $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Tick a star after each real solve: $count/$total';
  }

  @override
  String get challengeAllDone => 'All 5 done! You’re a real cuber!';

  @override
  String get holdFlipYellowTitle => 'Flip yellow to the top';

  @override
  String get holdFlipYellowBody =>
      'Turn the whole cube so the yellow center is on top and white is at the bottom. Keep it this way for the whole solve, just like in the Academy.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Discovered secrets';

  @override
  String get stepTwoFlip => 'Turn it over';

  @override
  String get stepTwoFlipBody =>
      'Your white side is done! Turn the cube over: white on the bottom, yellow on top. Now count the corners with yellow facing up: none, one or two. Next comes one fun move that turns them all yellow.';

  @override
  String get stepCornersRight => 'White facing right';

  @override
  String get stepMiddleWrongSlot => 'Edge in the wrong slot';

  @override
  String get stepMiddleWrongSlotBody =>
      'An edge with no yellow can sit in another edge\'s slot. Send any top edge into that slot to push it out to the top, then line it up and insert it where it belongs.';

  @override
  String get stepTwistThree => 'Three corners twisted';

  @override
  String get stepTwistAll => 'All four twisted';

  @override
  String get stepF2lWhiteUp => 'White facing up';

  @override
  String get stepF2lWhiteUpBody =>
      'A corner with white facing up can\'t go in yet. Lift the slot, turn the top twice and put the slot back: now white faces sideways and the corner and edge make a pair. Then insert the pair.';

  @override
  String get stepF2lSplit => 'Corner and edge apart';

  @override
  String get stepF2lSplitBody =>
      'If the corner and its edge sit apart on top, join them before they go in. Use the empty slot: lift it, turn the top to bring the two pieces together and put it back. Once they sit side by side as a pair, insert them.';

  @override
  String get stepF2lStuck => 'Piece stuck in a slot';

  @override
  String get stepF2lStuckBody =>
      'A corner or edge stuck in a slot, or paired with the wrong piece, has to come out first. Lift it to the top with a short insert move, then pair it and insert it like any other pair.';

  @override
  String get stepOllNoneUp => 'No yellow corner up';

  @override
  String get stepOllNoneUpBody =>
      'No corner shows yellow on top? Turn the top until the front-left corner has its yellow facing left, then do Sune. Count again and hold for the next Sune: a single yellow-up corner goes at the front left.';

  @override
  String get stepOllTwoUp => 'Two yellow corners up';

  @override
  String get stepOllTwoUpBody =>
      'Two corners show yellow on top? Turn the top until the front-left corner has its yellow facing you, then do Sune. Count again and repeat; three Sunes at most.';

  @override
  String get stepPllDiagonal => 'No headlights';

  @override
  String get stepPllDiagonalBody =>
      'No headlights on any side means two diagonal corners must swap: do the Y-perm from any side. Then check the edges: if they are not done yet, finish them with the U-perm.';

  @override
  String get stepPllUTwice => 'Edges the wrong way';

  @override
  String get stepPllNoEdge => 'No edge matches';

  @override
  String get stepBigCenterBar => 'Build a center';

  @override
  String get stepBigCenterBarBody =>
      'Join two matching center pieces into a bar, slide it onto its face with an inner slice, turn the top and slide back. Build one center, then the opposite one, then the four around the middle.';

  @override
  String get stepLastTwoCenters => 'The last two centers';

  @override
  String get stepLastTwoCentersBody =>
      'When only two centers are left, swap whole bars between them: slide a bar up with an inner slice, turn the top halfway round and slide it back. The other four centers stay finished.';

  @override
  String get stepEdgeFlipped => 'Flipped wing';

  @override
  String get stepEdgeFlippedBody =>
      'Sometimes the matching wing sits flipped, so its colors face the wrong way and the two can\'t join. Flip that edge in place first with the Wing Flipper, then pair as usual: slice, swap in, slice back.';

  @override
  String get stepParityCorners => 'Two corners swapped';

  @override
  String get stepParityCornersBody =>
      'Only two top corners look swapped and nothing else? That\'s PLL parity too. Hold them at the front, do the edge swap fix, turn the top so they move to the right, then finish with the T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'The $piece edge sits in the wrong middle slot. Send any top edge into that slot to push it out, then line it up and insert it between $a and $b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'No yellow corner faces up. Turn the top so the front-left corner shows its yellow on the left, $front facing you, and apply Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Two yellow corners face up. Turn the top so the front-left corner shows its yellow toward you, $front facing you, and apply Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'The three edges went round the wrong way. Keep the finished side at the back and apply the U-perm once more.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'The $piece wing is flipped and can\'t pair yet. Flip the edge in place with the Wing Flipper, then pair it: slice, swap in, slice back.';
  }

  @override
  String get cueParityCorners =>
      'PLL parity in disguise: only two corners look swapped. Keep them at the front, apply the edge swap fix, then finish with a top turn and the T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'The $piece edge is in the wrong slot. Send any top edge in to push it out.';
  }

  @override
  String get chunkEdgeFlip => 'Wing Flipper';

  @override
  String get holdPillHint => 'Tap to turn the 3D cube back to this view';

  @override
  String get algorithmPractice => 'Practice algorithm';

  @override
  String get algorithmPracticeAgain => 'Practice again';

  @override
  String lessonExampleDone(int index) {
    return 'Example $index done — great job!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Practice round $index done — you nailed it!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Lifts the front-right corner out and drops it back: the four-move pattern most algorithms are built on.';

  @override
  String get algoPurposeRightTrigger =>
      'Brings the corner above the front-right slot down into the bottom layer; repeat until it sits solved.';

  @override
  String get algoPurposeLeftTrigger =>
      'Brings the corner above the front-left slot down into the bottom layer; repeat until it sits solved.';

  @override
  String get algoPurposeDownTrigger =>
      'Twists the front-right top corner in place; repeat until its yellow faces up.';

  @override
  String get algoPurposeEdgeRight =>
      'Inserts the top-front edge into the right middle-layer slot.';

  @override
  String get algoPurposeEdgeLeft =>
      'Inserts the top-front edge into the left middle-layer slot.';

  @override
  String get algoPurposeYellowCross =>
      'Flips the top edges to turn a yellow dot, L or line into the yellow cross.';

  @override
  String get algoPurposeSune =>
      'Twists three top corners at once to finish the yellow top without breaking the layers below.';

  @override
  String get algoPurposeEdgeSwap =>
      'Swaps the front and left top edges while the rest of the yellow cross stays in place.';

  @override
  String get algoPurposeCornerCycle =>
      'Moves three top corners around in a circle while the front-right corner stays put.';

  @override
  String get algoPurposeTPerm =>
      'Swaps two side-by-side top corners (and two top edges) without disturbing the layers below.';

  @override
  String get algoPurposeTPermTwo =>
      'Swaps two side-by-side top corners without disturbing the bottom layer.';

  @override
  String get algoPurposeYPerm =>
      'Swaps two diagonally opposite top corners (and two top edges) without disturbing the layers below.';

  @override
  String get algoPurposeYPermTwo =>
      'Swaps two diagonally opposite top corners without disturbing the bottom layer.';

  @override
  String get algoPurposeUPerm =>
      'Cycles three top edges around while all four corners stay in place.';

  @override
  String get algoPurposeCenterBar =>
      'Slides a bar of center pieces from the top into the front center, then puts the slice back.';

  @override
  String get algoPurposeCenterCycle =>
      'Cycles three center pieces to bring a missing one in without breaking finished centers.';

  @override
  String get algoPurposeEdgePair =>
      'Zips two matching edge pieces into one edge and stores it away, keeping the centers intact.';

  @override
  String get algoPurposeEdgeLast =>
      'Pairs the last two edges at the same time while the centers stay solved.';

  @override
  String get algoPurposeEdgeFlip =>
      'Flips the front-right edge in place so its pieces can pair up.';

  @override
  String get algoPurposeOllParity =>
      'Flips one single top edge, a case a 3×3 can never have (OLL parity).';

  @override
  String get algoPurposeFiveParity =>
      'Fixes the last 5×5 edge that will not pair by swapping its two outer pieces.';

  @override
  String get algoPurposePllParity =>
      'Swaps the front and back top edges, a swap a 3×3 can never make (PLL parity).';
}
