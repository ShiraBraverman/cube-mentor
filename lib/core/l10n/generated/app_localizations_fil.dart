// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'I-scan, lutasin, at masterin ang bawat cube mula 2×2 hanggang 6×6.';

  @override
  String get chooseCubeSize => 'Piliin ang iyong cube';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Baguhan';

  @override
  String get cubeLevel3 => 'Klasiko';

  @override
  String get cubeLevel4 => 'Advanced';

  @override
  String get cubeLevel5 => 'Eksperto';

  @override
  String get cubeLevel6 => 'Master';

  @override
  String get carouselPrevious => 'Nakaraang cube';

  @override
  String get carouselNext => 'Susunod na cube';

  @override
  String get chooseMode => 'Ano ang gusto mong gawin?';

  @override
  String get modePlayground => '3D Playground';

  @override
  String get modePlaygroundDesc =>
      'Paikutin ang mga layer, i-scramble, at ulitin ang mga galaw sa 3D.';

  @override
  String get modeScanSolve => 'I-scan at Lutasin';

  @override
  String get modeScanSolveDesc =>
      'I-scan ang cube mo gamit ang camera at kumuha ng solusyon.';

  @override
  String get modeAcademy => 'Akademya';

  @override
  String get modeAcademyDesc =>
      'Matuto nang hakbang-hakbang sa mga interactive na aralin.';

  @override
  String get language => 'Wika';

  @override
  String get languageSearch => 'Maghanap ng wika';

  @override
  String get languageNoResults => 'Walang wikang tumugma sa hinanap mo.';

  @override
  String playgroundTitle(int size) {
    return '$size×$size Playground';
  }

  @override
  String get scramble => 'I-scramble';

  @override
  String get reset => 'I-reset';

  @override
  String get undo => 'I-undo';

  @override
  String get speed => 'Bilis';

  @override
  String get xray => 'X-ray: tingnan ang loob ng cube';

  @override
  String get prime => 'Prime';

  @override
  String get wide => 'Wide';

  @override
  String layer(int index) {
    return 'Layer $index';
  }

  @override
  String get cubeRotations => 'Mga pag-ikot';

  @override
  String get play => 'I-play';

  @override
  String get pause => 'I-pause';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galaw',
      one: '1 galaw',
      zero: 'Walang galaw',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Lutas na';

  @override
  String get scrambled => 'Gulo';

  @override
  String get orbitHint =>
      'I-drag ang isang hilera para paikutin · I-drag ang background para iikot ang view';

  @override
  String get notationPad => 'Mga button ng galaw';

  @override
  String get solve => 'Lutasin';

  @override
  String get solving => 'Nilulutas…';

  @override
  String get solveFast => 'Mabilis na solusyon';

  @override
  String get solveLearn => 'Matuto nang hakbang-hakbang';

  @override
  String get solveModeGuided => 'May gabay (3 layer)';

  @override
  String get solveModeFast => 'Mabilis (optimal)';

  @override
  String solveUnavailable(int size) {
    return 'Darating ang $size×$size solver sa susunod na update.';
  }

  @override
  String get solveAlreadySolved => 'Lutas na ang cube.';

  @override
  String solveFailed(String reason) {
    return 'Hindi malulutas ang cube na ito ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'Hindi available ang solving engine sa device na ito.';

  @override
  String get solveComplete => 'Lutas na! Ang galing mo.';

  @override
  String solveSummary(int count) {
    return '$count galaw';
  }

  @override
  String get nextMove => 'Susunod na galaw';

  @override
  String get previousMove => 'Nakaraang galaw';

  @override
  String get halfTurnHalfway =>
      'Ayos, kalahati na! Iikot pa ito nang isang beses sa parehong direksyon para sa double turn (180°).';

  @override
  String get wideTurnInner =>
      'Galing! Ngayon, i-swipe ang katabing inner layer para makumpleto ang wide turn.';

  @override
  String get wideTurnOuter =>
      'Galing! Ngayon, i-swipe ang katabing outer layer para makumpleto ang wide turn.';

  @override
  String get wideTurnMore =>
      'Galing! Ituloy ang pag-swipe sa mga layer, isa-isa, ayon sa arrow, para makumpleto ang wide turn.';

  @override
  String get guideSwipeHint =>
      'I-swipe ang layer na tinuturo ng arrow ayon sa direksyon nito, o i-tap ang Susunod.';

  @override
  String get guideRotateHint =>
      'Paikutin ang buong cube gaya ng ipinapakita ng arrow: i-tap ang Susunod.';

  @override
  String get guideWrongMove =>
      'Hindi ang ikot na iyan, walang nasira! Sundan ang naka-highlight na arrow.';

  @override
  String get guideExit => 'Lumabas sa gabay';

  @override
  String get colorWhite => 'puti';

  @override
  String get colorYellow => 'dilaw';

  @override
  String get colorGreen => 'berde';

  @override
  String get colorBlue => 'asul';

  @override
  String get colorRed => 'pula';

  @override
  String get colorOrange => 'orange';

  @override
  String get phaseOptimal2x2 => 'Pinakamaikling solusyon';

  @override
  String get phaseKociemba1 => 'Phase 1 · Iayos ang oryentasyon';

  @override
  String get phaseKociemba2 => 'Phase 2 · Tapusin ang cube';

  @override
  String get phaseLblCross => 'Puting cross';

  @override
  String get phaseLblCorners => 'Mga kanto ng unang layer';

  @override
  String get phaseLblMiddle => 'Mga edge ng gitnang layer';

  @override
  String get phaseLblYellowCross => 'Dilaw na cross';

  @override
  String get phaseLblYellowEdges => 'Itugma ang mga edge ng dilaw na cross';

  @override
  String get phaseLblYellowCorners =>
      'Ilagay sa puwesto ang mga dilaw na kanto';

  @override
  String get phaseLblYellowCornersOrient => 'Pihitin ang mga dilaw na kanto';

  @override
  String get crownFirst => 'Unang layer';

  @override
  String get crownSecond => 'Ikalawang layer';

  @override
  String get crownThird => 'Ikatlong layer';

  @override
  String get crownFirstGoal => 'Puting mukha at unang layer';

  @override
  String get crownSecondGoal => 'Gitnang layer';

  @override
  String get crownThirdGoal => 'Dilaw na mukha at huling layer';

  @override
  String get subStepGoal11 =>
      'Bumuo ng puting cross kung saan tugma rin ang bawat puting edge sa kulay ng center na katabi nito.';

  @override
  String get subStepGoal12 =>
      'Ipasok ang 4 na puting kanto sa tamang puwesto para matapos ang puting mukha at ang buong unang layer.';

  @override
  String get subStepGoal21 =>
      'Ipasok ang 4 na edge ng gitnang layer nang hindi sinisira ang unang layer.';

  @override
  String get subStepGoal31 => 'Bumuo ng dilaw na cross sa huling layer.';

  @override
  String get subStepGoal32 =>
      'Pagpalitin ang mga edge ng dilaw na cross hanggang tumugma ang bawat isa sa center ng gilid nito.';

  @override
  String get subStepGoal33 =>
      'Ilipat ang 4 na dilaw na kanto sa tamang puwesto, kahit nakapihit pa sila.';

  @override
  String get subStepGoal34 =>
      'Pihitin sa puwesto ang bawat dilaw na kanto hanggang tumugma ang lahat ng sticker at malutas ang cube.';

  @override
  String get explainOptimal2x2 =>
      'Ang pinakamaikling posibleng solusyon, nahanap sa pagsuri sa bawat posisyon ng 2×2.';

  @override
  String get explainKociemba1 =>
      'Iayos ang oryentasyon ng bawat piraso at tipunin ang mga edge ng gitnang layer sa gitnang layer.';

  @override
  String get explainKociemba2 =>
      'Tapusin gamit lang ang U, D, at kalahating ikot, na hindi sumisira sa oryentasyong iyon.';

  @override
  String get explainLblOrient =>
      'Paikutin ang buong cube para nakaharap sa ibaba ang puting center.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Ibaba ang $piece na edge sa tabi ng puting center, katugma ang kulay sa gilid.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Daisy: iakyat ang $piece na edge sa paligid ng dilaw na center, puti pataas, bilang talulot.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Ikutin ang itaas na layer hanggang mismong nasa ibabaw ng center na kakulay ng gilid nito ang $piece na talulot.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Ikutin nang dalawang beses (180°) ang mukhang iyon para ibaba ang $piece na edge sa puting center: isa pang braso ng puting cross.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'Naipit sa maling puwesto ang $piece na kanto. Iangat ito gamit ang R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Paikutin ang itaas na layer hanggang mapunta ang $piece na kanto sa ibabaw ng puwesto nito.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Ulitin ang R U R\' U\' hanggang pumasok sa puwesto ang $piece na kanto.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'Nasa gitnang layer ang $piece na edge pero mali. Ilabas ito pataas.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Paikutin ang itaas na layer para tumugma sa center ang kulay sa gilid ng $piece na edge.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Ipasok ang $piece na edge sa kanan: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Ipasok ang $piece na edge sa kaliwa: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Paikutin ang itaas na layer para maihanda ang dilaw na hugis para sa susunod na algorithm.';

  @override
  String get explainLblYellowCrossAlg =>
      'Buuin ang dilaw na cross gamit ang F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Paikutin ang itaas na layer para ihanay ang mga dilaw na edge sa kanilang mga center.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Pagpalitin ang mga dilaw na edge gamit ang R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Iikot ang mga dilaw na kanto papunta sa kanilang puwesto gamit ang U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Paikutin ang itaas na layer para dalhin sa harap-kanan ang susunod na hindi pa lutas na dilaw na kanto.';

  @override
  String get explainLblCornerTwist =>
      'Ulitin ang R\' D\' R D hanggang nakaharap pataas ang dilaw. Kusang maaayos ang ibaba sa dulo.';

  @override
  String get explainLblFinalAlign =>
      'Paikutin ang itaas na layer para tapusin ang cube.';

  @override
  String scanTitle(int size) {
    return 'I-scan ang $size×$size';
  }

  @override
  String get scanManualInput => 'Ilagay ang mga kulay nang mano-mano';

  @override
  String get scanUseCamera => 'I-scan gamit ang camera';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Mukha $current ng $total';
  }

  @override
  String get faceUp => 'Itaas na mukha';

  @override
  String get faceRight => 'Kanang mukha';

  @override
  String get faceFront => 'Harap na mukha';

  @override
  String get faceDown => 'Ibabang mukha';

  @override
  String get faceLeft => 'Kaliwang mukha';

  @override
  String get faceBack => 'Likod na mukha';

  @override
  String get scanHintFront =>
      'Hawakan ang cube nang nakaharap sa iyo ang kahit anong mukha. Iyan ang harap mo: panatilihing pareho ang mukha sa itaas habang nag-i-scan.';

  @override
  String get scanHintRight =>
      'Mula sa harap, paikutin ang buong cube pakaliwa nang isang beses para humarap sa iyo ang kanang mukha.';

  @override
  String get scanHintBack =>
      'Mula sa harap, paikutin ang buong cube pakaliwa nang dalawang beses.';

  @override
  String get scanHintLeft =>
      'Mula sa harap, paikutin ang buong cube pakanan nang isang beses.';

  @override
  String get scanHintUp =>
      'Mula sa harap, ikiling ang itaas papunta sa iyo para humarap ito sa camera.';

  @override
  String get scanHintDown =>
      'Mula sa harap, ikiling ang ibaba papunta sa iyo para humarap ito sa camera.';

  @override
  String get scanAlignHint => 'Ipakita ang buong mukha, kusa itong kukunan';

  @override
  String get scanCapture => 'Kunan ang mukha';

  @override
  String get scanGlareTip =>
      'May silaw: ikiling nang kaunti ang cube, o itapat ang phone sa ibabaw nito para matakpan ang ilaw sa itaas.';

  @override
  String get scanDimTip =>
      'Masyadong madilim: lumipat sa mas maliwanag na lugar o buksan ang flashlight.';

  @override
  String get scanTorch => 'Flashlight';

  @override
  String get scanGuideLabel =>
      'Gabay sa pag-scan: may kulay ang mga na-scan na mukha. I-tap ang na-scan na mukha para i-scan ito ulit.';

  @override
  String get scanTapToRescan => 'I-tap ang na-scan na mukha para i-scan ulit.';

  @override
  String get scanCameraMissing => 'Walang nakitang camera sa device na ito.';

  @override
  String get scanCameraDenied =>
      'Hindi pinayagan ang access sa camera. Puwede mo pa ring ilagay ang mga kulay nang mano-mano.';

  @override
  String get scanCameraFailed => 'Hindi mabuksan ang camera.';

  @override
  String get scanAllGood => 'Mukhang tama ang lahat ng sticker.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'May $count sticker na mukhang mali',
      one: 'May 1 sticker na mukhang mali',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'May hindi tugma';

  @override
  String scanIssueColors(int count) {
    return 'Dapat lumabas ang bawat kulay nang eksaktong $count beses.';
  }

  @override
  String get scanIssueCenters => 'Magkapareho ang kulay ng dalawang center.';

  @override
  String get scanIssuePieces =>
      'Suriin ang mga kumikislap na sticker: hindi bagay ang mga kulay nila.';

  @override
  String get scanIssueTwist =>
      'Suriin ang mga kumikislap na sticker: mukhang napihit ang isang kanto.';

  @override
  String get scanIssueFlip =>
      'Suriin ang mga kumikislap na sticker: mukhang baligtad ang isang gilid.';

  @override
  String get scanIssueParity =>
      'Suriin ang mga kumikislap na sticker: mukhang nagkapalit ang dalawang piraso.';

  @override
  String get scanIssueUnavailable =>
      'Hindi available ang pagsusuri ng kulay sa device na ito.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'May $count sticker na mahirap basahin: silipin ang mga ito saglit.',
      one: 'May 1 sticker na mahirap basahin: silipin ito saglit.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'I-tap ang sticker para palitan ang kulay · Pindutin nang matagal para sa palette';

  @override
  String get scanRescanFace => 'I-scan ulit ang isang mukha';

  @override
  String get scanCancelRescan => 'Bumalik sa mga kulay';

  @override
  String get scanPaletteTitle => 'Pumili ng kulay';

  @override
  String get scanOpen3d => 'Buksan sa 3D';

  @override
  String get scanRestart => 'Magsimula ulit';

  @override
  String get modeTimer => 'Speed timer';

  @override
  String get modeTimerDesc =>
      'Mga scramble, inspection, average, at personal best.';

  @override
  String get modeDaily => 'Pang-araw-araw na hamon';

  @override
  String get modeDailyDesc =>
      'Bagong scramble araw-araw. Panatilihin ang iyong streak.';

  @override
  String get modePatterns => 'Library ng pattern';

  @override
  String get modePatternsDesc => 'Checkerboard, superflip, at iba pa, sa 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araw na streak',
      one: '1 araw na streak',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Akademya';

  @override
  String academyProgress(int done, int total) {
    return '$done sa $total aralin ang natapos';
  }

  @override
  String get lessonAdvanced => 'Advanced';

  @override
  String get lessonNext => 'Susunod';

  @override
  String get lessonPrevious => 'Nakaraan';

  @override
  String get lessonFinish => 'Tapusin ang aralin';

  @override
  String get lessonComplete => 'Tapos na ang aralin!';

  @override
  String get lessonNextLesson => 'Susunod na aralin';

  @override
  String get lessonBackToAcademy => 'Bumalik sa Akademya';

  @override
  String get lessonTryIt =>
      'Ikaw naman: i-swipe ang layer na itinuturo ng arrow, o i-tap ang Susunod.';

  @override
  String get lessonLookAround =>
      'I-drag ang background para makita ang cube mula sa lahat ng panig.';

  @override
  String holdPrompt(String top, String front) {
    return 'Hawakan ang cube nang nasa itaas ang $top na center at nakaharap sa iyo ang $front na center.';
  }

  @override
  String get trackBeginner => 'Baguhang 3×3: layer by layer';

  @override
  String get trackCfop => 'Panimula sa CFOP';

  @override
  String get trackTwoByTwo => '2×2 para sa baguhan';

  @override
  String get trackBigCubes => 'Malalaking cube: reduction at parity';

  @override
  String moveSentence(String layer, String direction) {
    return 'Paikutin ang $layer $direction';
  }

  @override
  String get moveFaceR => 'kanang mukha';

  @override
  String get moveFaceL => 'kaliwang mukha';

  @override
  String get moveFaceU => 'itaas na mukha';

  @override
  String get moveFaceD => 'ibabang mukha';

  @override
  String get moveFaceF => 'harap na mukha';

  @override
  String get moveFaceB => 'likod na mukha';

  @override
  String moveLayerInner(int depth, String face) {
    return 'ika-$depth na layer mula sa $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth layer ang lalim)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'mga layer $near–$far mula sa $face';
  }

  @override
  String get moveLayerMiddle => 'gitnang layer';

  @override
  String get moveDirUp => 'pataas';

  @override
  String get moveDirDown => 'pababa';

  @override
  String get moveDirLeft => 'pakaliwa';

  @override
  String get moveDirRight => 'pakanan';

  @override
  String get moveDirClockwise => 'nang clockwise';

  @override
  String get moveDirCounter => 'nang counter-clockwise';

  @override
  String get moveDirBackClockwise =>
      'nang clockwise, kung titingnan mula sa likod';

  @override
  String get moveDirBackCounter =>
      'nang counter-clockwise, kung titingnan mula sa likod';

  @override
  String get moveDirHalf => 'nang kalahating ikot (dalawang beses)';

  @override
  String get moveRotateX => 'Ikiling ang buong cube: aakyat sa itaas ang harap';

  @override
  String get moveRotateXPrime =>
      'Ikiling ang buong cube: bababa sa ilalim ang harap';

  @override
  String get moveRotateX2 =>
      'Baligtarin ang buong cube: mapupunta sa likod ang harap';

  @override
  String get moveRotateY =>
      'Paikutin ang buong cube: mapupunta sa kaliwa ang harap';

  @override
  String get moveRotateYPrime =>
      'Paikutin ang buong cube: mapupunta sa kanan ang harap';

  @override
  String get moveRotateY2 =>
      'Paikutin nang kalahati ang buong cube: mapupunta sa harap ang likod';

  @override
  String get moveRotateZ =>
      'Igulong nang clockwise ang buong cube: mapupunta sa kanan ang itaas';

  @override
  String get moveRotateZPrime =>
      'Igulong nang counter-clockwise ang buong cube: mapupunta sa kaliwa ang itaas';

  @override
  String get moveRotateZ2 =>
      'Itaob ang buong cube: mapupunta sa ibaba ang itaas';

  @override
  String get phaseReductionCenters => 'Mga center';

  @override
  String get phaseReductionEdges => 'Ipares ang mga edge';

  @override
  String get phaseReductionEdgeParity => 'Edge parity';

  @override
  String get phaseReductionOllParity => 'OLL parity';

  @override
  String get phaseReductionPllParity => 'PLL parity';

  @override
  String get explainReductionCenterBlock =>
      'Mga slice turn na sabay-sabay na nag-uuwi ng ilang center piece.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Dalhin ang isang $piece na center piece sa mukha nito gamit ang 3-cycle na hindi gumagalaw sa mga tapos nang center.';
  }

  @override
  String get explainReductionParityCenters =>
      'Buuin ulit ang mga center na nagalaw ng parity slice turn.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Pagdugtungin ang mga piraso ng $piece na edge gamit ang 3-cycle; lutas pa rin ang mga center.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Hindi maipapares ang mga huling edge gamit lang ang 3-cycle (edge parity). Isang inner-slice turn ang aayos dito.';

  @override
  String get explainReductionOllParity =>
      'OLL parity: may isang edge na baligtad, na imposible sa 3×3. Babaligtarin ito pabalik ng algorithm na ito.';

  @override
  String get explainReductionPllParity =>
      'PLL parity: may dalawang edge na nagkapalit, na imposible sa 3×3. Ibabalik sila ng algorithm na ito.';

  @override
  String get patternsTitle => 'Library ng pattern';

  @override
  String get patternsHint =>
      'I-tap ang isang pattern para panoorin ito, saka gayahin sa sarili mong cube.';

  @override
  String get patternCheckerboard => 'Checkerboard';

  @override
  String get patternCubeInCube => 'Cube sa loob ng cube';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Mga tuldok';

  @override
  String get patternCross => 'Krus';

  @override
  String get patternPython => 'Sawa';

  @override
  String get phasePattern => 'Buuin ang pattern';

  @override
  String get explainPatternStep =>
      'Sundan ang bawat galaw sa sarili mong cube. I-tap ang Lutasin para ibalik ito sa dati.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Speed timer';

  @override
  String get timerHoldToStart =>
      'Pindutin nang matagal, saka bitawan para magsimula';

  @override
  String get timerReleaseToStart => 'Bitawan para magsimula';

  @override
  String get timerTapToStop => 'I-tap kahit saan para huminto';

  @override
  String get timerInspectionToggle => '15 s na inspection';

  @override
  String get timerLoadingScramble => 'Gumagawa ng scramble…';

  @override
  String get timerPb => 'Best';

  @override
  String get timerSolves => 'Mga solve';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Burahin';

  @override
  String get timerHistory => 'Kasaysayan';

  @override
  String get timerNoSolves =>
      'Wala pang solve. I-scramble ang cube mo at simulan na!';

  @override
  String get timerNewPb => 'Bagong personal best!';

  @override
  String get timerClearHistory => 'Burahin ang kasaysayan';

  @override
  String get timerScrambleHint =>
      'Hawakan nang puti sa itaas at berde sa harap, saka i-scramble:';

  @override
  String get dailyTitle => 'Pang-araw-araw na hamon';

  @override
  String dailyFor(String date) {
    return 'Hamon para sa $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Pinakamahabang streak: $count';
  }

  @override
  String get dailyDone => 'Tapos na para ngayong araw! Bumalik bukas.';

  @override
  String get dailyNotDone =>
      'Lutasin ang scramble ngayong araw para mapanatili ang streak mo.';

  @override
  String get dailySolveVirtual => 'Lutasin sa 3D cube';

  @override
  String get dailyTimeIt => 'I-time sa sarili mong cube';

  @override
  String get dailyHint => 'Pahiwatig';

  @override
  String dailyHintText(String moves) {
    return 'Magsimula sa puting cross: $moves';
  }

  @override
  String get dailyHintFailed => 'Walang available na pahiwatig sa ngayon.';

  @override
  String get lessonBasics => 'Kilalanin ang cube';

  @override
  String get lessonBasicsDesc => 'Mga piraso, mukha, at pangalan ng galaw.';

  @override
  String get stepBasicsPieces => 'Tatlong uri ng piraso';

  @override
  String get stepBasicsPiecesBody =>
      'Hindi gumagalaw ang mga center at sila ang nagbibigay ng kulay sa bawat mukha. Dalawa ang kulay ng mga edge, tatlo naman ang sa mga kanto. Ang paglutas ay ang paglipat ng bawat edge at kanto sa tabi ng mga center na kakulay nila.';

  @override
  String get stepBasicsFaces => 'Anim na letra ng mukha';

  @override
  String get stepBasicsFacesBody =>
      'Ang R, L, U, D, F, at B ay ang kanan, kaliwa, itaas, ibaba, harap, at likod na mukha. Ang letra lang ay nangangahulugang quarter turn nang clockwise, na para bang diretso kang nakatingin sa mukhang iyon.';

  @override
  String get stepBasicsPrime => 'Prime at dobleng ikot';

  @override
  String get stepBasicsPrimeBody =>
      'Ang apostrophe (R\') ay ikot sa kabilang direksyon, counter-clockwise. Ang 2 (U2) ay kalahating ikot: dalawang quarter turn.';

  @override
  String get stepCrossGoal => 'Ang layunin';

  @override
  String get stepCrossGoalBody =>
      'Hawakan ang dilaw sa itaas at ang berde na nakaharap sa iyo. Una, ipunin ang apat na puting edge sa paligid ng dilaw na center, puti pataas, parang mga talulot ng bulaklak. Saka bababa ang bawat isa sa puting center, tugma ang gilid na kulay sa katabing center.';

  @override
  String get stepCrossTop => 'Edge sa itaas';

  @override
  String get stepCrossTopBody =>
      'Ang puting edge sa itaas na nakataas ang puti ay isang talulot ng daisy. Ikutin ang itaas hanggang mismong nasa ibabaw ng kakulay na center ang gilid na kulay nito, saka ikutin nang dalawang beses (180°) ang mukhang iyon para ibaba ito sa puting center.';

  @override
  String get stepCrossMiddle => 'Edge sa gitna';

  @override
  String get stepCrossMiddleBody =>
      'Ang edge na naipit sa gitnang layer ay iaakyat muna: itaas ang gilid nito, ilayo ang itaas, ibalik ang gilid, para hindi magalaw ang mga nakalagay na. Talulot na ito sa itaas: ihanay at ikutin nang dalawang beses ang mukha.';

  @override
  String get stepCornersInsert => 'Sa ibabaw ng puwesto nito';

  @override
  String get stepCornersInsertBody =>
      'Ikutin ang itaas hanggang mismong nasa ibabaw ng puwesto nito ang puting kanto, sa pagitan ng dalawang center na katugma ng gilid na kulay. Dito, sapat ang isang ikot sa itaas at R U\' R\': dinadala ng U ang kanto sa ibabaw ng puwesto at ipinapasok ito ng R U\' R\' na puti pababa.';

  @override
  String get stepCornersRepeat => 'Puti nakaharap pataas';

  @override
  String get stepCornersRepeatBody =>
      'Hawakan ang puwesto sa harap-kanan at ulitin ang R U R\' U\' hanggang pababa ang puti: isang beses kung pakanan ang puti, tatlo kung pataas, lima kung nakaharap sa iyo. Mukhang magulo ang itaas habang ginagawa; kusa itong aayos.';

  @override
  String get stepMiddleRight => 'Edge pakanan';

  @override
  String get stepMiddleRightBody =>
      'Maghanap ng edge sa itaas na walang dilaw. Ikutin ang itaas hanggang tumugma ang harap na kulay nito sa center sa harap mo. Kung tugma ang itaas na kulay nito sa kanang center, ipadala ito pakanan: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Edge pakaliwa';

  @override
  String get stepMiddleLeftBody =>
      'Kung sa kaliwang center naman tugma ang itaas na kulay nito, gamitin ang salamin: U\' L\' U L U F U\' F\'. Laging bumabalik nang buo ang puting layer.';

  @override
  String get stepYellowCross => 'Isang algorithm';

  @override
  String get stepYellowCrossBody =>
      'Tingnan lang ang mga dilaw na edge sa itaas. Hawakan ang L sa likod-kaliwa at ang linya mula kaliwa pakanan, saka gawin ang F R U R\' U\' F\'. Isang beses sa linya, dalawa sa L, hanggang tatlo sa tuldok.';

  @override
  String get stepYellowEdges => 'Itugma ang mga edge';

  @override
  String get stepYellowEdgesBody =>
      'Ikutin ang itaas hanggang tumugma ang dalawang edge sa kanilang center. Kapag isa sa likod at isa sa kanan, pinagpapalit ng R U R\' U R U2 R\' U ang edge sa harap at sa kaliwa.';

  @override
  String get stepPlaceCorners => 'Isang ikot';

  @override
  String get stepPlaceCornersBody =>
      'Nasa puwesto ang kanto kapag tugma ang kulay nito sa tatlong center sa paligid, kahit nakapilipit. Hawakan ang ganoong kanto sa harap-kanan: pinaiikot ng U R U\' L\' U R\' U\' L ang tatlo pa. Ulitin hanggang nasa puwesto ang apat.';

  @override
  String get stepTwistCorners => 'Dalawang kantong nakapihit';

  @override
  String get stepTwistCornersBody =>
      'Habang nasa harap-kanan ang kantong hindi pa ayos, ulitin ang R\' D\' R D nang pares-pares hanggang nasa itaas ang dilaw, saka itaas lang ang ikutin para dalhin ang susunod. Mukhang sira ang ibaba hanggang sa huling kanto: tuloy lang.';

  @override
  String get lessonCfopIntro => 'Ano ang CFOP?';

  @override
  String get lessonCfopIntroDesc => 'Cross, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Apat na yugto';

  @override
  String get stepCfopOverviewBody =>
      'Nilulutas ng mga speedcuber ang cross, ipinapares ang bawat kanto ng unang layer sa gitnang edge nito (F2L), inaayos ang oryentasyon ng huling layer (OLL), at saka ang permutation nito (PLL).';

  @override
  String get stepCfopCross => 'Planuhin ang cross sa tatlong galaw';

  @override
  String get stepCfopCrossTwo => 'Planuhin ang cross sa dalawang galaw';

  @override
  String get stepCfopCrossBody =>
      'Sa CFOP, pinaplano ang cross habang nag-i-inspection at binubuo sa ibaba sa mga walong galaw.';

  @override
  String get lessonF2l => 'Mga batayan ng F2L';

  @override
  String get lessonF2lDesc => 'Ipares ang kanto sa edge nito.';

  @override
  String get stepF2lRight => 'Magpasok ng pares';

  @override
  String get stepF2lRightBody =>
      'Kapag magkatabi sa itaas ang isang kanto at ang edge nito, dalhin sila sa ibabaw ng slot nila at sabay na ipasok.';

  @override
  String get stepF2lLeft => 'Pares sa kaliwa';

  @override
  String get stepF2lLeftBody =>
      'Ang parehong kaso sa kabilang panig ay ang mirror, U\' L\' U L. Sa pag-ikot ng cube (y), magagamit mo ang kamay na mas komportable sa iyo.';

  @override
  String get lessonOll => 'Two-look OLL';

  @override
  String get lessonOllDesc => 'Gawing dilaw ang buong itaas.';

  @override
  String get stepOllSune => 'Isang dilaw na kanto sa itaas';

  @override
  String get stepOllSuneBody =>
      'Kapag may isang dilaw na kantong nakaharap pataas sa harap-kaliwa, inaayos ng Sune (R U R\' U R U2 R\') ang tatlo pa. Sune at ang mirror nito ang ginagamit sa karamihan ng ibang kaso.';

  @override
  String get lessonPll => 'Two-look PLL';

  @override
  String get lessonPllDesc => 'Tapusin ang cube.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'Pinagpapalit ng T-perm ang dalawang kanto at dalawang edge. Gamitin ito sa paglagay ng mga kanto: hawakan sa kanan ang dalawang kantong kailangang magpalit.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Kapag tapos na ang mga kanto, iniikot ng U-perm ang tatlong edge. Ilagay sa likod ang tapos nang panig.';

  @override
  String get lessonTwoFirst => 'Buuin ang puting gilid';

  @override
  String get lessonTwoFirstDesc =>
      'Bumuo ng isang mukha na may magkakatugmang kanto.';

  @override
  String get stepTwoIntro => 'Mga kanto lang';

  @override
  String get stepTwoIntroBody =>
      'Walong kanto lang ang 2×2: walang edge, walang center. Buuin ang puting layer sa ibaba nang tugma ang kulay ng magkakatabi, saka tapusin sa iisang ruta: Sune para sa dilaw na itaas, saka T-perm o Y-perm.';

  @override
  String get lessonTwoOll => 'Gawing dilaw ang itaas';

  @override
  String get lessonTwoOllDesc =>
      'Baligtarin ito, saka isang masayang galaw hanggang dilaw na lahat ang itaas.';

  @override
  String get lessonTwoPbl => 'Pagpalitin ang huling mga kanto';

  @override
  String get lessonTwoPblDesc =>
      'Isang galaw na pagpapalit ang tatapos sa buong cube.';

  @override
  String get stepTwoAdjacent => 'Magkatabing palitan';

  @override
  String get stepTwoAdjacentBody =>
      'Ang headlights ay dalawang magkaparehong sticker sa itaas sa iisang gilid. Ikutin ang itaas hanggang nasa kaliwa ang headlights, kaya nasa kanan ang dalawang kantong magpapalit, saka gawin ang T-perm.';

  @override
  String get stepTwoDiagonal => 'Pahilis na palitan';

  @override
  String get stepTwoDiagonalBody =>
      'Kapag walang headlights sa kahit anong gilid, dalawang pahilis na kanto ang dapat magpalit: gawin ang Y-perm mula sa kahit anong gilid, saka ikutin ang itaas para ihanay lahat.';

  @override
  String get lessonBigIntro => 'Mga piraso ng malalaking cube';

  @override
  String get lessonBigIntroDesc => 'Mga center, wing, at slice.';

  @override
  String get stepBigPieces => 'Walang nakapirming center';

  @override
  String get stepBigPiecesBody =>
      'Sa 4×4, may apat na gumagalaw na center piece ang bawat mukha, at dalawang wing ang bawat edge. Walang nakapirming center, kaya suriin ang ayos ng kulay sa isang kanto: puti katapat ng dilaw, asul ng berde, pula ng kahel.';

  @override
  String get stepBigSlices => 'Wide at inner turn';

  @override
  String get stepSlicesInner => 'Inner turn sa dalawang mukha';

  @override
  String get stepBigSlicesBody =>
      'Sabay na pinapaikot ng Rw ang dalawang kanang layer. Ang ikalawang layer lang mula sa kanan ang pinapaikot ng 2R. Ginagalaw ng mga ikot na ito ang mga center at wing.';

  @override
  String get lessonBigCenters => 'Mga center';

  @override
  String get lessonBigCentersDesc => 'Pagsama-samahin ang mga center piece.';

  @override
  String get stepBigCenterCycle => 'Center 3-cycle';

  @override
  String get stepBigCenterCycleBody =>
      'Eksaktong tatlong center piece ang inililipat ng commutator na ito at iniiwan ang lahat ng iba, kaya nananatiling tapos ang tapos na center. Gamitin ito kapag ayaw sumama sa bar ng isang ligaw na piyesa.';

  @override
  String get lessonBigEdges => 'Ipares ang mga edge';

  @override
  String get lessonBigEdgesDesc =>
      'Pagdugtungin ang mga wing para maging buong edge.';

  @override
  String get lessonBigSolve => 'Lutasin ang 4×4 na parang 3×3';

  @override
  String get lessonBigSolveDesc => 'Tapusin nang layer by layer, gaya ng 3×3.';

  @override
  String get introGoalBigSolve =>
      'Lutasin ang na-reduce na 4×4 na parang 3×3, layer by layer, panlabas na ikot lang.';

  @override
  String get introHowBigSolve =>
      'Mula ngayon panlabas na ikot lang, kundi maghihiwalay ang mga naipares na edge.\nPuting krus at mga kanto, ang gitnang layer, saka ang dilaw na layer.\nIsang baligtad na edge o dalawang nagpalit na piraso sa dulo? Parity iyan: aayusin ng susunod na aralin.';

  @override
  String get introHoldBigSolve =>
      'Ang kulay ng unang layer sa ibaba, gaya mismo sa 3×3; ang kantong ipapasok sa harap-kanan.';

  @override
  String get introWhyBigSolve =>
      'Mahihiwalay ulit ng panloob na ikot ang mga center at edge; itinuturing ng panlabas na ikot ang bawat bloke bilang isang piraso ng 3×3.';

  @override
  String get stepBigAsThree => 'Ngayon, 3×3 na ito';

  @override
  String get stepBigAsThreeBody =>
      'Kapag tapos na ang mga center at edge, kumikilos ang 4×4 na parang malaking 3×3. Panlabas na ikot lang at isa-isang layer: puting krus at mga kanto, ang gitnang layer, saka ang dilaw. Walang nakapirming center ang 4×4: ang mga 2×2 center block na binuo mo ang nagpapakita ng kulay ng bawat mukha.';

  @override
  String get stepBigEdgePair => 'Ipares at ibalik';

  @override
  String get stepBigEdgePairBody =>
      'Inihahanay ng Uw\' ang dalawang magkatugmang wing, ipinapasok ng R U R\' F R\' F\' R ang edge na hindi pa nakapares, at ibinabalik ng Uw ang mga center. Laging isara ang slice na binuksan mo.';

  @override
  String get lessonBigParity => 'Parity';

  @override
  String get lessonBigParityDesc => 'OLL at PLL parity sa even na cube.';

  @override
  String get stepBigOllParity => 'OLL parity';

  @override
  String get stepBigOllParityBody =>
      'Hindi nangyayari sa 3×3 ang iisang baligtad na edge: OLL parity ito, hindi pagkakamali. Ilagay ito sa harap ng itaas na layer at gawin ang mahabang algorithm. Pinagpapalit din nito ang kaliwa at kanang edge sa itaas at dalawang kanto; aayusin iyon ng huling mga hakbang ng 3×3.';

  @override
  String get stepBigPllParity => 'PLL parity';

  @override
  String get stepBigPllParityBody =>
      'Dalawang edge na nagpalit sa pinakahuli at walang 3×3 algorithm na bagay? PLL parity iyan. Hawakan ang mga ito sa harap at likod ng itaas na layer: pinagpapalit sila ng 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introGoalHeading => 'Ano ang layunin?';

  @override
  String get introHowHeading => 'Paano ito gagawin?';

  @override
  String get introHoldHeading => 'Paano hawakan';

  @override
  String get introWhyHeading => 'Bakit ito gumagana';

  @override
  String get introStart => 'Gets ko, simulan nang paisa-isa';

  @override
  String get introDontShowAgain => 'Huwag nang awtomatikong ipakita';

  @override
  String get introShowGoal => 'Ipakita ang layunin';

  @override
  String get introStateStart => 'Simula';

  @override
  String get introStateGoal => 'Layunin';

  @override
  String get introPlayMorph => 'I-play mula simula hanggang layunin';

  @override
  String get introGoalBasics =>
      'Matutong basahin ang cube: ang mga piraso, ang anim na mukha, at kung paano sila iniikot ng mga letra ng galaw.';

  @override
  String get introGoalCross =>
      'Gumawa ng puting cross sa ibaba kung saan tugma rin ang bawat puting edge sa center sa tabi nito.';

  @override
  String get introGoalCorners =>
      'Ilagay ang apat na puting kanto para matapos ang buong unang layer: puting mukha at tugmang kulay sa gilid.';

  @override
  String get introGoalMiddle =>
      'Ilagay ang apat na edge ng gitnang layer para tapos na ang unang dalawang layer.';

  @override
  String get introGoalYellowCross =>
      'Bumuo ng dilaw na cross sa itaas; hindi pa kailangang tumugma ang mga kulay sa gilid.';

  @override
  String get introGoalYellowEdges =>
      'Itugma ang bawat edge ng dilaw na cross sa kulay ng center sa gilid nito.';

  @override
  String get introGoalYellowCorners =>
      'Ilipat ang bawat dilaw na kanto sa sarili nitong puwesto, kahit nakapihit pa.';

  @override
  String get introGoalTwistCorners =>
      'Pihitin ang mga dilaw na kanto sa tamang kulay para buo na ang cube.';

  @override
  String get introGoalCfopIntro =>
      'Kilalanin ang plano ng speedcubing: cross, unang dalawang layer, at huling layer sa dalawang tingin.';

  @override
  String get introGoalF2l =>
      'Ipasok ang bawat puting kanto kasama ang edge nito sa gitna para matapos ang dalawang layer nang sabay.';

  @override
  String get introGoalOll =>
      'Padilawin ang buong itaas na mukha gamit ang isa o dalawang algorithm.';

  @override
  String get introGoalPll =>
      'Ilipat ang mga piraso ng huling layer sa puwesto nila para matapos ang cube.';

  @override
  String get introGoalTwoFirst => 'Bumuo ng isang buong puting layer sa 2×2.';

  @override
  String get introGoalTwoOll => 'Padilawin ang buong itaas na mukha ng 2×2.';

  @override
  String get introGoalTwoPbl =>
      'Iuwi ang huling mga kanto gamit ang isang T-perm o Y-perm, saka ihanay ang itaas para ma-solve ang 2×2.';

  @override
  String get introGoalBigIntro =>
      'Kilalanin ang 4×4: mga center, pares ng edge at kanto, at ang mga galaw na umiikot sa kanila.';

  @override
  String get introGoalBigCenters =>
      'Tipunin ang mga center piece ng bawat mukha sa iisang bloke ng kulay.';

  @override
  String get introGoalBigEdges =>
      'Pagpares-parisin ang magkakatugmang edge piece para magmukhang iisang 3×3 edge ang bawat edge.';

  @override
  String get introGoalBigParity =>
      'Ayusin ang dalawang kaso ng 4×4 na hindi kailanman nangyayari sa 3×3: isang baligtad na edge (OLL parity) o dalawang nagpalit na edge (PLL parity).';

  @override
  String get introHowBasics =>
      'Hindi gumagalaw ang mga center, kaya sila ang nagsasabi ng kulay ng bawat mukha.\nAng bawat letra ay umiikot ng isang mukha nang quarter turn pakanan.\nAng apostrophe (\') ay pabalik; ang 2 ay dalawang beses.';

  @override
  String get introHoldBasics =>
      'Kahit paano: hindi gumagalaw ang mga center, kaya laging sinasabi ng kulay kung aling mukha ang alin.';

  @override
  String get introWhyBasics =>
      'Ang bawat algorithm ay hanay lang ng mga letrang ito, kaya ang pagbasa sa mga ito ang unang kasanayan.';

  @override
  String get introHowCross =>
      'Iakyat ang bawat puting edge, puti pataas, sa paligid ng dilaw na center, parang mga talulot ng bulaklak.\nIkutin ang itaas hanggang nasa ibabaw ng katugmang center ang gilid na kulay ng isang talulot.\nIkutin nang dalawang beses ang mukhang iyon para ibaba ito; ulitin sa apat.';

  @override
  String get introHoldCross =>
      'Dilaw na center sa itaas at puting center sa ibaba sa buong hakbang. Ikutin ang itaas, hindi ang cube, para ihanay ang talulot.';

  @override
  String get introWhyCross =>
      'Kapag nakataas ang puti, dalawang ikot ng harap na mukha ang naglalapag ng edge sa puting center, puti pababa at tugma na ang gilid.';

  @override
  String get introHowCorners =>
      'Ikutin ang itaas hanggang nasa ibabaw ng bakanteng puwesto nito ang puting kanto, sa harap-kanan.\nUlitin ang R U R\' U\': isang beses kung pakanan ang puti, tatlo kung pataas, lima kung nakaharap sa iyo.\nGanoon din sa tatlo pang kanto.';

  @override
  String get introHoldCorners =>
      'Puti sa ibaba, dilaw sa itaas. Ang kanto ay nasa harap-kanan, mismong nasa ibabaw ng puwesto nito.';

  @override
  String get introWhyCorners =>
      'Inaangat at ibinabalik ng R U R\' U\' ang slot: bawat ikot ay bahagyang pumipilipit sa kanto hanggang pababa ang puti, at hindi nasisira ang cross.';

  @override
  String get introHowMiddle =>
      'Maghanap ng edge sa itaas na walang dilaw at itugma ang harap na kulay nito sa center sa ilalim.\nAng kulay nito sa itaas ang nagsasabi kung saan ito pupunta: kanan o kaliwa.\nIpasok gamit ang 8-galaw na algorithm; laging bumabalik nang buo ang puting layer.';

  @override
  String get introHoldMiddle =>
      'Puti sa ibaba, dilaw sa itaas. Ang edge ay nasa harap, tugma ang harap na kulay nito sa center sa ilalim.';

  @override
  String get introWhyMiddle =>
      'Inilalayo ng algorithm ang slot, ipinapasok ang edge at ibinabalik ang puting layer. Ang edge na may dilaw ay pang-itaas, hindi kailanman pang-gitna.';

  @override
  String get introHowYellowCross =>
      'Tingnan lang ang mga dilaw na edge sa itaas: tuldok, L o linya.\nHawakan ang L sa likod-kaliwa at ang linya mula kaliwa pakanan, saka gawin ang F R U R\' U\' F\'.\nIsang beses sa linya, dalawa sa L, hanggang tatlo sa tuldok.';

  @override
  String get introHoldYellowCross =>
      'Puti sa ibaba, dilaw sa itaas. Ang L sa likod-kaliwa, ang linya mula kaliwa pakanan; ang tuldok, kahit paano.';

  @override
  String get introWhyYellowCross =>
      'Binabaligtad ng F R U R\' U\' F\' ang dalawang edge sa itaas bawat beses nang hindi ginagalaw ang unang dalawang layer.';

  @override
  String get introHowYellowEdges =>
      'Ikutin ang itaas hanggang tumugma ang dalawang edge sa kanilang center.\nHawakan ang mga ito sa likod at sa kanan, saka gawin ang R U R\' U R U2 R\' U.\nKung magkatapat ang mga tugmang edge, gawin muna ito nang isang beses mula sa kahit anong gilid.';

  @override
  String get introHoldYellowEdges =>
      'Dilaw sa itaas. Isang tugmang edge sa likod at ang isa sa kanan.';

  @override
  String get introWhyYellowEdges =>
      'Itaas na piyesa lang ang ginagalaw ng algorithm na ito, kaya laging bumabalik ang unang dalawang layer.';

  @override
  String get introHowYellowCorners =>
      'Nasa puwesto ang kanto kapag tugma ang kulay nito sa tatlong center sa paligid, kahit nakapilipit pa.\nPanatilihin sa harap-kanan ang kantong nasa puwesto na.\nPinaiikot ng U R U\' L\' U R\' U\' L ang tatlo pa; ulitin hanggang magkasya lahat.';

  @override
  String get introHoldYellowCorners =>
      'Dilaw sa itaas. Isang kantong nasa puwesto na sa harap-kanan; kung wala, kahit anong kanto.';

  @override
  String get introWhyYellowCorners =>
      'Pinaiikot nito ang tatlong kanto at iniiwan ang nasa harap-kanan, kaya bawat ulit ay nag-uuwi ng mas maraming kanto.';

  @override
  String get introHowTwistCorners =>
      'Hawakan sa harap-kanan ang kantong hindi pa ayos.\nUlitin ang R\' D\' R D nang pares-pares hanggang pataas ang dilaw nito.\nItaas lang ang ikutin para sa susunod; babalik ang ibaba sa huling kanto.';

  @override
  String get introHoldTwistCorners =>
      'Dilaw sa itaas, ang kantong pipilipitin sa harap-kanan. Sa pagitan ng mga kanto, itaas lang ang ikutin, hindi kailanman ang buong cube.';

  @override
  String get introWhyTwistCorners =>
      'Pinipilipit ng R\' D\' R D ang kanto at ginugulo ang ibaba, pero bumabalik ang ibaba kapag napilipit na ang lahat ng kanto. Kapag tumigil sa gitna, sira ito.';

  @override
  String get introHowCfopIntro =>
      'Cross: apat na edge na pinaplano habang nag-i-inspect.\nF2L: magkasamang pumapasok ang bawat kanto at ang edge nito.\nPinadidilaw ng OLL ang itaas, saka ibinabalik ng PLL ang mga piraso.';

  @override
  String get introHoldCfopIntro =>
      'Ginagawa ng mga speedcuber ang cross sa ibaba para makita na nila ang susunod na piyesa habang umiikot.';

  @override
  String get introWhyCfopIntro =>
      'Ang pag-solve ng kanto kasama ang edge nito ay nakakatipid ng maraming galaw, at ang pagkilala sa kaso ay pumapalit sa hula-hula.';

  @override
  String get introHowF2l =>
      'Maghanap ng kanto at ng katugmang edge nito sa itaas na layer.\nPagpares-parisin sila sa itaas ng slot nila.\nIpasok ang pares sa tatlo o apat na galaw.';

  @override
  String get introHoldF2l =>
      'Cross sa ibaba. Ang slot ng pares sa harap-kanan, o sa harap-kaliwa para sa salamin.';

  @override
  String get introWhyF2l =>
      'Sabay na pumapasok ang nakapares na kanto at edge, kaya dalawang layer ang lumalaki nang sabay sa halip na isa-isang piyesa.';

  @override
  String get introHowOll =>
      'Una ang dilaw na cross gamit ang F R U R\' U\' F\'.\nSaka i-orient ang mga kanto, halimbawa gamit ang Sune.\nKilalanin ang kaso mula sa dilaw na nakikita mo.';

  @override
  String get introHoldOll =>
      'Dilaw sa itaas. Sa Sune, ang nag-iisang kantong nakataas ang dilaw ay nasa harap-kaliwa.';

  @override
  String get introWhyOll =>
      'Ang paghahati sa huling layer sa orientation muna, saka permutation, ay nagpapanatiling kaunti ang algorithm.';

  @override
  String get introHowPll =>
      'Dilaw na lahat ang itaas.\nNagpapalit ng kanto ang T-perm; nagpapaikot ng tatlong edge ang U-perm.\nBasahin ang mga kulay sa gilid para pumili ng algorithm.';

  @override
  String get introHoldPll =>
      'Dilaw sa itaas. T-perm: headlights sa kaliwa. U-perm: ang tapos na gilid sa likod.';

  @override
  String get introWhyPll =>
      'Kapag dilaw na ang buong itaas, puwesto na lang ng piyesa ang mali, at ilang palitan lang ay tapos na ang cube.';

  @override
  String get introHowTwoFirst =>
      'Pumili ng puting kanto bilang angkla, puti pababa.\nDalhin ang bawat susunod na kanto sa ibabaw ng puwesto nito sa harap-kanan.\nUlitin ang R U R\' U\' hanggang pumasok itong tugma ang kulay sa gilid.';

  @override
  String get introHoldTwoFirst =>
      'Puti sa ibaba. Ang bakanteng puwesto sa harap-kanan, at ang kanto nito ay mismong nasa ibabaw sa itaas na layer.';

  @override
  String get introWhyTwoFirst =>
      'Walang center ang 2×2: ang unang kantong inilagay ang nagtatakda ng kulay ng mga katabi, kaya mahalaga ang kulay sa gilid, hindi lang ang puti.';

  @override
  String get introHowTwoOll =>
      'Bilangin ang mga kantong nakataas ang dilaw.\nKung isa, ilagay ito sa harap-kaliwa at gawin ang Sune: R U R\' U R U2 R\'.\nBilangin ulit at ulitin; hanggang tatlong Sune lang.';

  @override
  String get introHoldTwoOll =>
      'Puti sa ibaba, dilaw sa itaas. Bago ang bawat Sune, ang kantong nakataas ang dilaw ay nasa harap-kaliwa.';

  @override
  String get introWhyTwoOll =>
      'Pinipilipit ng Sune ang mga kanto sa itaas nang hindi sinisira ang puting layer; ang muling pagbilang ang nagsasabi kung paano hahawakan sa susunod.';

  @override
  String get introHowTwoPbl =>
      'Hanapin ang headlights: dalawang magkaparehong sticker sa itaas sa iisang gilid.\nMay headlights sa isang gilid: ilagay sa kaliwa at gawin ang T-perm.\nWalang headlights: gawin ang Y-perm mula sa kahit anong gilid, saka ihanay ang itaas.';

  @override
  String get introHoldTwoPbl =>
      'Puti sa ibaba, dilaw sa itaas. T-perm: headlights sa kaliwa. Y-perm: kahit anong gilid na nakaharap sa iyo.';

  @override
  String get introWhyTwoPbl =>
      'Kapag dilaw na ang itaas, puwesto na lang ng kanto ang mali: nagpapalit ng dalawang magkatabi ang T-perm, at ng dalawang pahilis ang Y-perm.';

  @override
  String get introHowBigIntro =>
      'Walang nakapirming center: apat na center piece ang bumubuo sa kulay ng mukha.\nAng mga wide na galaw tulad ng Rw ay umiikot ng dalawang layer nang sabay.\nAng mga inner na galaw tulad ng 2R ay umiikot ng isang inner slice lang.';

  @override
  String get introHoldBigIntro =>
      'Sa simula, kahit paano: walang nakapirming center sa 4×4, kaya ikaw ang pipili kung saan ang bawat kulay.';

  @override
  String get introWhyBigIntro =>
      'Pinagsasama ng reduction ang mga center at edge piece para ma-solve ang malaking cube na parang 3×3.';

  @override
  String get introHowBigCenters =>
      'Suriin muna ang ayos ng kulay sa isang kanto.\nBuuin ang dalawang magkatapat na center, saka ang apat pa.\nAng inner slice ang naglilipat ng center pieces; laging ibalik ang slice na binuksan mo.';

  @override
  String get introHoldBigCenters =>
      'Ang mukhang binubuo mo ay nasa harap; ang tapos na center ay nasa kaliwa at kanan, malayo sa daan.';

  @override
  String get introWhyBigCenters =>
      'Naglilipat ng center ang slice, at ibinabalik ng pagbawi nito ang tapos na, kaya ang piyesang target mo lang ang nagbabago.';

  @override
  String get introHowBigEdges =>
      'Hanapin ang dalawang wing na may parehong dalawang kulay.\nIhanay sa harap at pagsamahin gamit ang Uw\'.\nMagpasok ng edge na hindi pa nakapares, saka ibinabalik ng Uw ang mga center.';

  @override
  String get introHoldBigEdges =>
      'Ang edge na pinapares mo ay nasa harap na layer; nakaparada sa itaas at ibaba ang tapos na edge.';

  @override
  String get introWhyBigEdges =>
      'Inilalayo ng Uw\' ang mga center para magtagpo ang dalawang wing; ibinabalik sila ng Uw kaya buo pa rin ang trabaho mo.';

  @override
  String get introHowBigParity =>
      'I-solve ang 4×4 na parang 3×3 hanggang maipit.\nIsang baligtad na edge: ang mahabang OLL parity algorithm.\nDalawang nagpalit na edge: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'Huling layer sa itaas. OLL parity: ang baligtad na edge sa harap. PLL parity: ang nagpalit na edge sa harap at likod.';

  @override
  String get introWhyBigParity =>
      'Puwedeng mapunta ang mga wing sa estadong hindi kayang abutin ng 3×3; iniikot ng mga algorithm na ito ang inner layer para bawiin mismo iyon.';

  @override
  String get dirFaceR => 'Kanang bahagi';

  @override
  String get dirFaceL => 'Kaliwang bahagi';

  @override
  String get dirFaceU => 'Itaas na hanay';

  @override
  String get dirFaceD => 'Ibabang hanay';

  @override
  String get dirFaceF => 'Harapang mukha';

  @override
  String get dirFaceB => 'Likurang mukha';

  @override
  String get dirMiddle => 'Gitnang slice';

  @override
  String get dirWholeCube => 'Buong cube';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, layer $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, $depth layer ang lalim';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, layer $near–$far';
  }

  @override
  String get dirUp => 'Pataas';

  @override
  String get dirDown => 'Pababa';

  @override
  String get dirLeft => 'Pakaliwa';

  @override
  String get dirRight => 'Pakanan';

  @override
  String get dirClockwise => 'Pakanan (clockwise)';

  @override
  String get dirCounter => 'Pakaliwa (counter-clockwise)';

  @override
  String get dirBackClockwise => 'Clockwise, kung titingnan mula sa likod';

  @override
  String get dirBackCounter =>
      'Counter-clockwise, kung titingnan mula sa likod';

  @override
  String get dirHalf => 'Dobleng ikot (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Pag-scramble nang paisa-isa';

  @override
  String get dailyScrambleGuide => '3D na gabay sa pag-scramble';

  @override
  String get dailyShowMoves => 'Ipakita ang mga galaw bilang teksto';

  @override
  String get dailyHideMoves => 'Itago ang mga galaw na teksto';

  @override
  String get dailyScrambleGuideTitle => 'Gabay sa pag-scramble';

  @override
  String get phaseDailyScramble => 'I-scramble ang cube ngayong araw';

  @override
  String get explainDailyScramble =>
      'Magsimula sa buong cube, puti sa itaas at berde sa harap, at gayahin ang bawat ikot sa totoong cube mo.';

  @override
  String get stageCenters => 'Buuin ang mga center block';

  @override
  String get stageEdges => 'Ipares ang panlabas at panloob na edge';

  @override
  String get stageParity => 'Ayusin ang parity';

  @override
  String get stageCrown1 => 'Unang layer (puti)';

  @override
  String get stageCrown2 => 'Ikalawang layer';

  @override
  String get stageCrown3 => 'Ikatlong layer (dilaw)';

  @override
  String get stageOrient => 'I-orient ang mga piraso';

  @override
  String get stageFinish => 'Tapusin ang cube';

  @override
  String get stageAsThree => 'Lutasin na parang 3×3';

  @override
  String get stageTwoByTwo => 'Lutasin ang 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Yugto $number sa $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Tapos na ang lahat ng yugto. Galing!';

  @override
  String get trackFiveByFive => '5×5 Professor\'s Cube';

  @override
  String get trackSixBySix => '6×6 na cube';

  @override
  String get lessonFiveIntro => 'Kilalanin ang 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Nakapirming gitna, center bar, gitnang edge at wing.';

  @override
  String get introGoalFiveIntro =>
      'Kilalanin ang 5×5: nakapirming gitna, center bar, gitnang edge at wing.';

  @override
  String get introHowFiveIntro =>
      'Hindi kailanman gumagalaw ang pinakagitnang piraso ng bawat mukha.\nAng bawat edge ay isang gitnang piraso na may dalawang wing.\nGinagalaw ng inner slice ang mga piraso nang hindi ginagalaw ang labas.';

  @override
  String get introHoldFiveIntro =>
      'Kahit paano: sa 5×5 hindi kailanman gumagalaw ang gitna ng bawat mukha, kaya ito ang nagpapakita ng kulay.';

  @override
  String get introWhyFiveIntro =>
      'Ang nakapirming center ang nagtatakda ng color scheme, kaya hindi mabubuo ang mga center sa maling ayos.';

  @override
  String get lessonFiveCenters => 'Mga center ng 5×5';

  @override
  String get lessonFiveCentersDesc =>
      'Buuin ang bawat center mula sa mga bar na tigtatlo.';

  @override
  String get introGoalFiveCenters =>
      'Buuin sa bawat mukha ang 3×3 na center block na iisa ang kulay.';

  @override
  String get introHowFiveCenters =>
      'Magsimula sa nakapirming gitnang piyesa: ito ang nagtatakda ng kulay.\nGumawa ng tig-tatlong bar at ipasok gamit ang inner slice.\nAng galaw na nagpapasok ng bar ang nagbabalik din sa tapos na center.';

  @override
  String get introHoldFiveCenters =>
      'Ang center na binubuo mo ay nasa harap o itaas; ang tapos ay nasa ibaba, kaliwa o kanan.';

  @override
  String get introWhyFiveCenters =>
      'Slice papasok, ikot sa itaas, slice pabalik: ang slice na nagpapasok ng bar ang nagbabalik din sa tapos na center.';

  @override
  String get lessonFiveEdges => 'Mga edge ng 5×5';

  @override
  String get lessonFiveEdgesDesc =>
      'Pagsamahin ang dalawang wing at ang gitnang edge.';

  @override
  String get introGoalFiveEdges =>
      'Pagsamahin ang bawat gitnang edge at ang dalawang wing nito para mukhang iisang piraso ang 12 edge.';

  @override
  String get introHowFiveEdges =>
      'Itugma sa harap ang bawat wing sa gitnang edge nito.\nIkutin ang inner layer, magpasok ng hindi pa ayos na edge, ibalik.\nSa huling mga edge: slice, baligtad, slice.';

  @override
  String get introHoldFiveEdges =>
      'Ang edge na binubuo mo ay nasa harap; nakatago sa itaas at ibabang layer ang tapos na edge.';

  @override
  String get introWhyFiveEdges =>
      'Ang pagbukas at pagsara ng inner slice ang nagdudugtong ng mga wing, habang bumabalik ang mga center at nakatagong edge.';

  @override
  String get lessonFiveSolve => 'Lutasin ang 5×5 na parang 3×3';

  @override
  String get lessonFiveSolveDesc => 'Tapusin nang layer by layer, gaya ng 3×3.';

  @override
  String get introGoalFiveSolve =>
      'I-solve ang na-reduce na 5×5 na parang 3×3, layer by layer, gamit lang ang panlabas na ikot.';

  @override
  String get introHowFiveSolve =>
      'Panlabas na ikot na lang mula ngayon, kung hindi ay maghihiwalay ang mga nakapares na edge.\nPuting cross at mga kanto, gitnang layer, saka dilaw na layer.\nAng mga nakapirming center ang nagpapakita ng kulay ng bawat mukha.';

  @override
  String get introHoldFiveSolve =>
      'Ang kulay ng unang layer sa ibaba, gaya mismo sa 3×3; ang kantong ipapasok sa harap-kanan.';

  @override
  String get introWhyFiveSolve =>
      'Paghihiwalayin ulit ng inner turn ang mga center at edge; ang panlabas na ikot ay tinatrato ang bawat bloke bilang isang piyesa ng 3×3.';

  @override
  String get lessonFiveParity => 'Edge parity ng 5×5';

  @override
  String get lessonFiveParityDesc =>
      'Ayusin ang edge na nagpalit ang mga wing.';

  @override
  String get introGoalFiveParity =>
      'Ayusin ang nag-iisang edge na nagpalit ang dalawang panlabas na wing: ang tanging parity ng 5×5.';

  @override
  String get introHowFiveParity =>
      'Lumalabas ito bilang huling edge na mukhang baligtad.\nGawin nang isang beses ang mahabang ayos gamit ang inner slice.\nWalang PLL parity sa 5×5.';

  @override
  String get introHoldFiveParity =>
      'Huling layer sa itaas, ang edge na nagpalit ang wing sa harap ng itaas na layer.';

  @override
  String get introWhyFiveParity =>
      'Sa 5×5, ang dalawang panlabas na wing lang ng isang edge ang puwedeng magpalit, kaya sapat ang isang algorithm.';

  @override
  String get lessonSixIntro => 'Kilalanin ang 6×6';

  @override
  String get lessonSixIntroDesc =>
      'Walang nakapirming center at apat na piraso sa bawat edge.';

  @override
  String get introGoalSixIntro =>
      'Kilalanin ang 6×6: labing-anim na center piece bawat mukha at apat na piraso bawat edge.';

  @override
  String get introHowSixIntro =>
      'Walang nakapirming center: ikaw ang pipili ng kulay habang bumubuo.\nMay panlabas at panloob na wing ang bawat edge.\nKayang galawin ng wide turn ang hanggang tatlong layer.';

  @override
  String get introHoldSixIntro =>
      'Sa simula, kahit paano: gaya ng 4×4, walang nakapirming center ang 6×6.';

  @override
  String get introWhySixIntro =>
      'Kung kaya mo ang 4×4 at 5×5, ang 6×6 ay parehong reduction na may mas malalaking bloke.';

  @override
  String get lessonSixCenters => 'Mga center ng 6×6';

  @override
  String get lessonSixCentersDesc =>
      'Buuin ang 4×4 na center mula sa mga bar na tig-aapat.';

  @override
  String get introGoalSixCenters =>
      'Buuin sa bawat mukha ang 4×4 na center block na iisa ang kulay.';

  @override
  String get introHowSixCenters =>
      'Suriin muna ang ayos ng kulay sa isang kanto: walang nakapirming center.\nGumawa ng tig-apat na bar at pagdugtungin.\nSa huling dalawang center, isa-isang ilipat ang piyesa: slice, itaas, bawiin.';

  @override
  String get introHoldSixCenters =>
      'Ang mukhang binubuo mo ay nasa harap; ang tapos na center ay nasa kaliwa, kanan o ibaba.';

  @override
  String get introWhySixCenters =>
      'Nagdudugtong ang mga bar gamit ang inner slice, at binabawi ang bawat slice, kaya buo pa rin ang tapos na center.';

  @override
  String get lessonSixEdges => 'Mga edge ng 6×6';

  @override
  String get lessonSixEdgesDesc => 'Tipunin ang apat na piraso ng bawat edge.';

  @override
  String get introGoalSixEdges =>
      'Tipunin ang apat na piraso ng bawat edge para may 12 malinis na edge ang 6×6.';

  @override
  String get introHowSixEdges =>
      'Ihanay sa harap ang panlabas at panloob na wing ng isang edge.\nAng malalim na wide layer ang nagpapasok at naglalabas ng edge.\nHuwag kailanman sirain ang tapos na edge para mapalaya ang isang piyesa.';

  @override
  String get introHoldSixEdges =>
      'Ang edge na binubuo mo ay nasa harap; nakaparada sa itaas at ibaba ang tapos na edge.';

  @override
  String get introWhySixEdges =>
      'Inilalayo ng malalim na wide turn ang mga center para magtagpo ang mga wing, saka ibinabalik sila.';

  @override
  String get lessonSixSolve => 'Lutasin ang 6×6 na parang 3×3';

  @override
  String get lessonSixSolveDesc => 'Tapusin nang layer by layer, gaya ng 3×3.';

  @override
  String get introGoalSixSolve =>
      'I-solve ang na-reduce na 6×6 na parang 3×3, layer by layer, gamit lang ang panlabas na ikot.';

  @override
  String get introHowSixSolve =>
      'Panlabas na ikot na lang mula ngayon: masisira ng slice ang center o edge.\nAng mga center na binuo mo ang nagpapakita ng kulay ng bawat mukha.\nPuting cross at mga kanto, gitnang layer, saka dilaw na layer.';

  @override
  String get introHoldSixSolve =>
      'Ang kulay ng unang layer sa ibaba, gaya mismo sa 3×3; ang kantong ipapasok sa harap-kanan.';

  @override
  String get introWhySixSolve =>
      'Ginagalaw ng panlabas na ikot ang bawat 4×4 center at bawat edge bilang isang piyesa, gaya mismo ng 3×3.';

  @override
  String get lessonSixParity => 'Parity ng 6×6';

  @override
  String get lessonSixParityDesc =>
      'Isang baligtad na edge o dalawang nagpalit na edge.';

  @override
  String get introGoalSixParity =>
      'Ayusin ang dalawang kaso ng 6×6 na wala sa 3×3: isang baligtad na edge o dalawang nagpalit na edge.';

  @override
  String get introHowSixParity =>
      'I-solve na parang 3×3 hanggang maipit.\nIsang baligtad na edge: ang mahabang ayos gamit ang 3Rw.\nDalawang nagpalit na edge: ang maikling ayos na may dobleng inner turn.';

  @override
  String get introHoldSixParity =>
      'Huling layer sa itaas. Ang baligtad na edge sa harap; kung dalawang nagpalit, sa harap at likod.';

  @override
  String get introWhySixParity =>
      'Gaya ng 4×4, puwedeng matapos ang 6×6 na may isang baligtad o dalawang nagpalit na edge; inaayos ito ng mga inner-layer algorithm at iniiwan ang iba.';

  @override
  String get stepFivePieces => 'Ang mga piraso ng 5×5';

  @override
  String get stepFivePiecesBody =>
      'Hindi kailanman gumagalaw ang gitnang piyesa ng bawat mukha, kaya hindi puwedeng magkamali ang color scheme. Sa paligid nito ay walong center piece: hindi nagpapalit ng uri ang corner center at edge center. Ang bawat edge ay gitnang piyesa na may dalawang wing.';

  @override
  String get stepFiveSlices => 'Tatlong uri ng ikot';

  @override
  String get stepFiveSlicesBody =>
      'Ang panlabas na ikot ay isang mukha. Ang wide turn ay ang mukha kasama ang layer sa likod nito. Ang inner slice ay isang layer lang sa loob: ganito nagpapalit ng puwesto ang mga piraso nang hindi ginagalaw ang labas.';

  @override
  String get stepFiveCenterBar => 'Mga center bar';

  @override
  String get stepFiveCenterBarBody =>
      'Gumawa ng hanay ng tatlong magkatugmang center piece, ipasok gamit ang inner slice, ikutin ang itaas at ibalik ang slice: ang galaw na nagpapasok ng bar ang nagbabalik din sa tapos na center. Tatlong bar ang isang center.';

  @override
  String get stepFiveCenterSwap => 'Magpalit nang hindi sinisira';

  @override
  String get stepFiveCenterSwapBody =>
      'Para ilipat ang isang center piece: iikot ang inner slice, iikot ang itaas, bawiin ang slice, saka ibalik ang itaas. Bumabalik ang tapos na mga center tuwing gagawin.';

  @override
  String get stepFiveEdgePair => 'Ipares ang wing sa gitnang edge';

  @override
  String get stepFiveEdgePairBody =>
      'Ihanay sa harap ang isang wing sa tabi ng katugmang gitnang edge nito, ibaba ang inner layer, magpasok ng hindi pa ayos na edge gamit ang maikling trigger, saka ibalik ang inner layer.';

  @override
  String get stepFiveEdgeLast => 'Ang huling mga edge';

  @override
  String get stepFiveEdgeLastBody =>
      'Kapag wala nang bakanteng edge na maipapasok, gamitin ang slice, baligtad, slice: isang wide turn, maikling trigger at ang wide turn pabalik ang nagpapares sa huling mga edge nang hindi sinisira ang tapos na.';

  @override
  String get stepFiveAsThree => 'Ngayon ay 3×3 na ito';

  @override
  String get stepFiveAsThreeBody =>
      'Kapag tapos na ang mga center at edge, kumikilos ang 5×5 na parang malaking 3×3. Panlabas na ikot lang at layer by layer: puting cross at mga kanto, gitnang layer, saka dilaw na layer. Walang PLL parity ang 5×5.';

  @override
  String get stepFiveEdgeParity => 'Ipalit ang mga wing ng huling edge';

  @override
  String get stepFiveEdgeParityBack => 'Sirang edge sa likod';

  @override
  String get stepFiveEdgeParityBody =>
      'Minsan nagpalit ang dalawang panlabas na wing ng huling edge kaya mukha itong baligtad: ang tanging parity ng 5×5. Ilagay ito sa harap ng itaas na layer at gawin nang isang beses ang inner-slice algorithm; babalik sa puwesto ang lahat ng iba.';

  @override
  String get stepSixPieces => 'Ang mga piraso ng 6×6';

  @override
  String get stepSixPiecesBody =>
      'Gaya ng 4×4, walang nakapirming center ang 6×6: labing-anim na center piece ang bumubuo sa kulay ng bawat mukha, kaya suriin muna ang ayos ng kulay sa isang kanto. Apat na wing ang bawat edge: dalawang panlabas at dalawang panloob.';

  @override
  String get stepSixSlices => 'Pag-ikot ng mas malalalim na layer';

  @override
  String get stepSixSlicesBody =>
      'Kayang galawin ng wide turn ang dalawa o tatlong layer mula sa isang mukha. Ang inner slice sa ikalawa o ikatlong layer ang gamit para sa mga center at edge.';

  @override
  String get stepSixCenterBar => 'Mga bar na tig-aapat';

  @override
  String get stepSixCenterBarBody =>
      'Gumawa ng mga hanay ng apat na magkatugmang center piece at pagtabihin gamit ang inner slice, binabawi ang bawat slice, hanggang maging iisang kulay na 4×4 na bloke ang mukha.';

  @override
  String get stepSixCenterSwap => 'Isang piraso bawat beses';

  @override
  String get stepSixCenterSwapBody =>
      'Ikutin ang ikatlong layer, ikutin ang itaas, bawiin, ibalik: isang center piece ang lumilipat at bumabalik ang tapos na center. Gamitin ito sa huling dalawang center, kapag walang bar na kasya.';

  @override
  String get stepSixEdgePair => 'Apat na piraso, isang edge';

  @override
  String get stepSixEdgePairBody =>
      'Ipunin sa harap ang apat na wing ng isang edge gamit ang malalim na wide layer, magpasok ng hindi pa ayos na edge gamit ang maikling trigger, saka ibalik ang wide layer.';

  @override
  String get stepSixEdgeLast => 'Ang huling mga edge';

  @override
  String get stepSixEdgeLastBody =>
      'Ipares ang huling mga edge gamit ang maikling trigger sa pagitan ng malalim na wide turn at ng pagbawi nito, para manatiling nakapares ang tapos na edge. Huwag kailanman sirain ang tapos na edge para mapalaya ang isang piyesa.';

  @override
  String get stepSixAsThree => 'Ngayon ay 3×3 na ito';

  @override
  String get stepSixAsThreeBody =>
      'Kapag may 4×4 center at nakapares na edge na, i-solve ang 6×6 na parang 3×3, layer by layer, gamit lang ang panlabas na ikot. Ang isang baligtad o dalawang nagpalit na edge sa dulo ay parity, hindi pagkakamali.';

  @override
  String get stepSixOllParity => 'Isang baligtad na edge';

  @override
  String get stepSixOllParityBody =>
      'Ang iisang edge na mukhang baligtad sa huling layer ay parity. Ilagay ito sa harap ng itaas na layer at gawin ang mahabang ayos: binabaligtad nito ang apat na wing, pinagpapalit din ang kaliwa at kanang edge sa itaas, at hindi ginagalaw ang unang dalawang layer.';

  @override
  String get stepSixPllParity => 'Dalawang nagpalit na edge';

  @override
  String get stepSixPllParityBody =>
      'Kung mukhang nagpalit ang dalawang edge sa pinakahuli, hawakan ang mga ito sa harap at likod ng itaas na layer at gawin ang maikling ayos na may dobleng inner turn: nagpapalit ng puwesto ang apat na wing ng dalawang edge.';

  @override
  String get stepSixWingRule => 'Apat na wing o dalawa?';

  @override
  String get stepSixWingRuleBody =>
      'Ang edge ng 6×6 ay binubuo ng 4 na wing. Bago ayusin ang edge na mukhang baligtad, tingnang mabuti: kung baligtad ang lahat ng 4 na wing, gamitin ang karaniwang 3-layer na OLL parity; kung ang 2 panloob na wing lang ang baligtad, gamitin ang inner-wing parity. Ipinapakita ng cube ang kaso ng panloob na wing.';

  @override
  String get stepSixInnerWingParity => 'Dalawang panloob na wing ang baligtad';

  @override
  String get stepSixInnerWingParityBody =>
      'Dito, maayos ang mga panlabas na wing ng edge sa itaas sa harap at ang 2 panloob na wing lang ang baligtad. Ilagay ang edge na iyon sa harap ng itaas na layer at ikutin lang ang ikatlong slice (3R, 3L): bumabalik sa ayos ang mga panloob na wing at nananatiling solved ang ibang bahagi ng cube.';

  @override
  String get stageTwoFirstLayer => 'Buuin ang ibabang layer';

  @override
  String get stageTwoTopColor => 'Gawing iisang kulay ang itaas';

  @override
  String get stageTwoFinish => 'Tapusin ang mga kanto';

  @override
  String get explainTwoFirstLayer =>
      'Kumpletuhin ang ibabang layer: tugma ang apat na kanto nito sa isa’t isa at sa mga kulay sa gilid.';

  @override
  String get explainTwoTopColor =>
      'Iikot hanggang iisang kulay ang apat na sticker sa itaas, nang hindi sinisira ang ibabang layer.';

  @override
  String get explainTwoFinish =>
      'Ilipat sa puwesto ang huling mga kanto para matapos ang cube.';

  @override
  String get tabSolve => 'Lutasin';

  @override
  String get tabScan => 'I-scan';

  @override
  String get tabAcademy => 'Akademya';

  @override
  String get tabTrain => 'Magsanay';

  @override
  String get openCubeSolver => 'Buksan ang 3D Cube at Solver';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Pagsasanay';

  @override
  String get trainSubtitle => 'Hasain ang iyong galing araw-araw.';

  @override
  String get settings => 'Settings';

  @override
  String get settingsSoundHaptics => 'Tunog at vibration';

  @override
  String get settingsSoundHapticsDesc =>
      'Mga click at vibration kapag pinipihit mo ang cube.';

  @override
  String get settingsAnimationSpeed => 'Default na bilis ng animation';

  @override
  String get settingsAnimationSpeedDesc =>
      'Gaano kabilis umiikot ang cube kapag pinapatugtog ang mga galaw.';

  @override
  String get settingsResetProgress => 'I-reset ang progreso';

  @override
  String get settingsResetProgressDesc =>
      'Burahin ang mga natapos na aralin sa Akademya at ang iyong araw-araw na streak.';

  @override
  String get resetProgressTitle => 'I-reset ang lahat ng progreso?';

  @override
  String get resetProgressBody =>
      'Mabubura ang mga natapos mong aralin at ang iyong araw-araw na streak. Hindi na ito maibabalik.';

  @override
  String get resetProgressDone => 'Na-reset ang progreso.';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get settingsPrivacyAds => 'Privacy at ads';

  @override
  String get settingsPrivacyAdsDesc =>
      'Suriin o baguhin ang mga pagpipilian mo sa pahintulot sa ads.';

  @override
  String get playbackPrevious => 'Nakaraan';

  @override
  String get playbackNext => 'Susunod';

  @override
  String fastSolveMoves(int count) {
    return 'Nalutas sa $count galaw!';
  }

  @override
  String get feedbackTitle => 'Hubugin ang Susunod na Bersyon';

  @override
  String get feedbackBody =>
      'Gusto mo bang magmungkahi ng feature o makaimpluwensya sa susunod na bersyon ng CubeMentor? Sumulat sa amin sa:';

  @override
  String get feedbackEmailCopied =>
      'Walang nakitang email app, kaya kinopya namin ang address sa clipboard.';

  @override
  String get adWatchToUnlock => 'Manood ng ad';

  @override
  String get adLoading => 'Naglo-load ng maikling video…';

  @override
  String get adRewardNotEarned =>
      'Panoorin ang buong video para ma-unlock ito.';

  @override
  String get adUnavailableFreePass =>
      'Walang available na video ngayon — libreng na-unlock ngayong pagkakataon.';

  @override
  String get settingsPrivacyAdsError =>
      'Hindi mabuksan ang mga opsyon sa privacy. Subukan ulit mamaya.';

  @override
  String get celebrateAnon => 'Ang galing mo!';

  @override
  String get celebrateCubeSolved => 'Nalutas ang cube!';

  @override
  String get celebrateDailyDone => 'Tapos na ang daily challenge!';

  @override
  String fastSolveRatio(int count, int limit) {
    return '$count / $limit galaw';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    return 'Malulutas ang anumang scramble sa $limit galaw o mas kaunti';
  }

  @override
  String get patternsNotNow => 'Mamaya na';

  @override
  String get settingsColorScheme => 'Color scheme ng cube';

  @override
  String get colorSchemeWestern => 'Western';

  @override
  String get colorSchemeJapanese => 'Japanese';

  @override
  String get colorSchemeWesternDesc =>
      'Puti katapat ng dilaw, asul katapat ng berde';

  @override
  String get colorSchemeJapaneseDesc =>
      'Puti katapat ng asul, dilaw katapat ng berde';

  @override
  String dailyYourTime(String time) {
    return 'Oras mo: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'May $seconds segundo ka para suriin ang cube. I-tap para simulan ang countdown.';
  }

  @override
  String get timerInspectTapReady => 'I-tap kapag handa ka nang mag-solve';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Lumampas ng $seconds s ang inspection kaya kusang nagsimula ang orasan: +2 s na multa';
  }

  @override
  String timerAvgOf(int count) {
    return 'Avg ng $count';
  }

  @override
  String get timerAvgNote =>
      'Inaalis sa average ang pinakamabilis at pinakamabagal na oras';

  @override
  String get timerPbSub => 'Pinakamabilis';

  @override
  String get timerPlus2Caption => '+2 s na multa';

  @override
  String get timerDnfCaption => 'Hindi natapos (DNF)';

  @override
  String get timerDeleteCaption => 'Burahin ang solve na ito';

  @override
  String get patternBullsEye => 'Bull\'s-eye';

  @override
  String get patternFramedCenter => 'Nakakuwadrong gitna';

  @override
  String get patternBlockCheckerboard => 'Checkerboard na bloke';

  @override
  String get patternCubeInCubeInCube => 'Cube sa loob ng cube sa loob ng cube';

  @override
  String get patternUnionJack => 'Union Jack';

  @override
  String get patternKilt => 'Kilt';

  @override
  String get patternSixTs => 'Anim na T';

  @override
  String get patternTwinPeaks => 'Kambal na tuktok';

  @override
  String get patternSpiral => 'Spiral';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Mga tuldok sa gitna';

  @override
  String get patternStripes => 'Mga guhit';

  @override
  String get patternAnaconda => 'Anaconda';

  @override
  String get patternZigzag => 'Zigzag';

  @override
  String get patternFourSpots => 'Apat na tuldok';

  @override
  String get patternGreenMamba => 'Berdeng mamba';

  @override
  String get patternPlusMinus => 'Plus minus';

  @override
  String guideStepCounter(int current, int total) {
    return 'Hakbang $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Galaw $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Galaw $current / $total';
  }

  @override
  String get dailyStep1Title => 'Hakbang 1: I-scramble ang cube mo';

  @override
  String get dailyStep2Title => 'Hakbang 2: I-solve ang cube';

  @override
  String dailyPersonalBest(String time) {
    return 'Personal best: $time';
  }

  @override
  String get dailyRecentDays => 'Mga nakaraang araw';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araw na streak! Ang galing mo!',
      one: '1 araw na streak! Ang galing mo!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Na-scramble na ang cube! I-solve mo na';

  @override
  String get dailyCongratsTitle => 'Binabati kita!';

  @override
  String dailyCongratsBody(String time) {
    return 'Na-solve mo ang hamon ngayong araw sa $time.';
  }

  @override
  String get dailyCongratsDone => 'Bumalik sa hamon';

  @override
  String patternsSizeChip(String size, int count) {
    return '$size • $count pattern';
  }

  @override
  String get doubleTurnBadge => 'Dobleng ikot · 180°';

  @override
  String get homeAcademy => 'Akademya';

  @override
  String get homePatterns => 'Astig na Pattern';

  @override
  String get homePractice => 'Timer at Araw-araw na Hamon';

  @override
  String get homeTapToPlay => 'I-tap ang cube para maglaro sa 3D';

  @override
  String get homeScanSolveDesc => 'Camera o mano-manong input';

  @override
  String get homeAcademyDesc => 'Mga aralin, hakbang-hakbang';

  @override
  String get homePatternsDesc => 'Magagandang 3D pattern';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araw',
      one: '1 araw',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'Naghihintay ang hamon ngayon';

  @override
  String get scanChoiceSubtitle => 'Paano mo gustong magsimula?';

  @override
  String get scanChoiceCamera => 'I-scan gamit ang camera';

  @override
  String get scanChoiceCameraDesc =>
      'Ipakita ang bawat mukha sa camera at kunin ang solusyon.';

  @override
  String get academyAllSizes => 'Lahat ng laki';

  @override
  String homeAcademyProgress(int done, int total) {
    return '$done / $total aralin ang natapos';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total natapos';
  }

  @override
  String get lessonStageConcept => 'Konsepto';

  @override
  String get lessonStageExamples => 'Halimbawa';

  @override
  String get lessonStagePractice => 'Praktis';

  @override
  String get lessonStageNext => 'Nagawa mo!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Yugto $index ng $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Halimbawa $index ng $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Pagsasanay $index ng $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Dumiretso sa $lesson.';
  }

  @override
  String get lessonFreePractice => 'Malayang praktis';

  @override
  String freePracticeBanner(String topic) {
    return 'Malayang magpraktis: lutasin ang cube mula sa simula hanggang $topic!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Paikutin ang mukha na may $face na center ayon sa arrow. Nananatili ang center; ang mga piraso lang sa paligid nito ang gumagalaw.';
  }

  @override
  String cueTrigger(String front) {
    return 'Right-hand trigger, nakaharap sa iyo ang $front: kanang mukha pataas, itaas pakaliwa, kanang mukha pababa, itaas pabalik sa kanan.';
  }

  @override
  String get cueTriggerBack =>
      'Ang ikaanim na sunod-sunod na trigger ay nagbabalik sa cube sa dati nitong ayos. Anim ang mahiwagang numero!';

  @override
  String cueSliceInner(String face) {
    return 'Paikutin lang ang panloob na slice sa tabi ng mukhang $face. Hindi gumagalaw ang mukha mismo, kaya naghihiwalay ang mga center.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Isang wide turn: sabay na umiikot ang mukhang $face at ang slice sa tabi nito, parang isang makapal na layer.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Paikutin ang buong cube para nasa itaas ang $top na center at nakaharap sa iyo ang $front na center.';
  }

  @override
  String get cueTurnTop =>
      'Paikutin lang ang itaas na layer, ayon sa arrow, para ihanda ang susunod na algorithm.';

  @override
  String get cueAlignTop =>
      'Huling galaw: paikutin ang itaas na layer para magkahanay ang mga kulay. Tapos na!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'Nasa itaas na layer ang edge na $piece. Paikutin ang itaas hanggang nasa mismong ibabaw ito ng $center na center, saka paikutin nang dalawang beses ang mukhang iyon para maibaba.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'Naipit sa gitnang layer ang edge na $piece. Iangat ito sa itaas, ihanay sa ibabaw ng $center na center, saka ibaba.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'Nasa puwesto na ang $piece na edge pero baligtad: patagilid ang puti nito. Ilabas ito at iakyat na puti pataas, saka ibaba sa tabi ng $center na center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'Sa istilong CFOP, puwede ring paikutin ang ibaba. Ibaba ang edge na $piece at paikutin ang ibaba para pumantay ito sa $center na center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Paikutin ang itaas hanggang nasa mismong ibabaw ng puwesto nito ang kanto na $piece, sa pagitan ng mga gilid na $a at $b. Ulitin ang right-hand trigger hanggang pumasok ito nang tama ang ikot.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'Nasa slot na ang $piece na kanto pero nakapilipit. Inilalabas ito ng isang trigger (isang dilaw na kanto ang papalit); ulitin lang sa parehong slot hanggang bumalik ito na puti pababa. Huwag iikot ang cube para habulin ito.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Paikutin ang itaas hanggang pumantay ang edge na $piece sa $a na center, saka ipadala ito pababa sa kanan, sa puwang sa pagitan ng $a at $b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Paikutin ang itaas hanggang pumantay ang edge na $piece sa $a na center, saka ipadala ito pababa sa kaliwa, sa puwang sa pagitan ng $a at $b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'Nasa slot na ang $piece na edge pero baligtad. Magpasok doon ng dilaw na edge para itulak ito pataas, saka ipasok itong muli sa pagitan ng $a at $b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Dilaw na linya: paikutin ang itaas para pahiga ito mula kaliwa pakanan, panatilihing nakaharap sa iyo ang $front, saka gawin ang algorithm ng dilaw na krus.';
  }

  @override
  String cueYellowL(String front) {
    return 'Dilaw na L: paikutin ang itaas para tumuro ang L sa likod-kaliwa, panatilihing nakaharap sa iyo ang $front, saka gawin ang algorithm. Magiging linya ito.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Center lang ang dilaw: tuldok. Gawin nang isang beses ang algorithm na nakaharap sa iyo ang $front para makakuha ng L. Puwedeng tumagal nang tatlong ikot ang tuldok, kaya tuloy lang.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Paikutin ang itaas hanggang tumugma ang edge na $piece sa $center na center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Nasa likod at kanan ang dalawang tumutugmang edge. Nakaharap sa iyo ang $front, gawin ang palitan: magpapalit ng puwesto ang edge sa harap at sa kaliwa.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Magkatapat ang mga tumutugmang edge. Gawin ang palitan nang isang beses, nakaharap sa iyo ang $front; pagkatapos, dalawang magkatabi ang tutugma.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'Nasa puwesto na ang kanto na $piece. Panatilihin ito sa harap-kanan, nakaharap sa iyo ang $front, at paikutin ang puwesto ng tatlo pang kanto.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Wala pang dilaw na kanto sa puwesto nito. Gumawa ng isang ikot, nakaharap sa iyo ang $front; pagkatapos, may isang kanto nang nasa puwesto.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Pilipitin ang $piece na kanto sa harap-kanan: ulitin ang down-trigger nang pares-pares hanggang pataas ang dilaw nito. Mukhang magulo muna ang ibabang layer; babalik sila sa huling kanto!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Apat na trigger ang kailangan ng kanto na $piece ngayon. Ituloy: laging umaakyat ang dilaw pagkatapos ng dalawa o apat.';
  }

  @override
  String get cueTwistNext =>
      'Paikutin lang ang itaas na layer para dalhin ang susunod na nakapihit na kanto sa harap-kanan. Huwag paikutin ang buong cube ngayon!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Ipares ang kanto na $piece sa edge na $edge sa itaas, saka ipasok ang pares sa puwang sa pagitan ng $a at $b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'Naipit ang kanto na $piece sa puwesto nito kasama ang maling edge. Ilabas muna ito sa itaas, saka ipares at ipasok.';
  }

  @override
  String cueOllSune(String front) {
    return 'Nakaharap sa iyo ang $front, gawin ang Sune para maiharap paitaas ang mga dilaw na kanto.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Hindi sapat ang isang Sune ngayon. Paikutin ang itaas at gawin ulit ang Sune, nakaharap sa iyo ang $front.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Kailangang magpalit ang dalawang kanto. Panatilihin sa kaliwa ang magkatugmang pares (headlights), nakaharap sa iyo ang $front, at gawin ang T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Tapos na ang mga kanto. Panatilihin sa likod ang edge na $piece at paikutin ang puwesto ng tatlo pang edge gamit ang U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'Wala pang itaas na edge na tugma sa center nito. Gawin ang U-perm nang isang beses mula sa kahit anong gilid; pagkatapos, may isang tutugma.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Kailangang magpalit ang dalawang magkatabing kanto sa itaas. Panatilihin sa kaliwa ang magkatugmang pares, nakaharap sa iyo ang $front, at gawin ang palitan.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Pahilis ang dalawang kantong papalitan. Gawin ang pahilis na palitan, nakaharap sa iyo ang $front.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Iuwi ang naligaw na pirasong $color ng center gamit ang center 3-cycle: slice, itaas, slice, saka ibalik lahat.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Isang buong bar ng mga pirasong $color ng center ang nasa maling mukha. Iangat ito gamit ang slice, paikutin ang itaas, at ibalik sa puwesto.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Ipares ang dalawang piraso ng edge na $piece: ihanay sila, paikutin ang slice, ipalit ang hindi pa nakapares na edge gamit ang right-hand moves, saka ibalik ang slice.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Ang mga huling edge: ipares ang edge na $piece gamit ang algorithm ng huling dalawang edge, na hindi gumagalaw sa mga tapos nang edge.';
  }

  @override
  String cueParityOll(String front) {
    return 'OLL parity: baligtad ang isang edge sa itaas, na hindi nangyayari sa 3×3. Ilagay ito sa harap, nakaharap sa iyo ang $front, at gawin ang parity fix bago ang kahit anong karaniwang OLL.';
  }

  @override
  String get cueParityPll =>
      'PLL parity: nagpalit ang dalawang edge sa itaas, na hindi nangyayari sa 3×3. Ilagay ang mga ito sa harap at likod, gawin ang parity swap, saka ihanay ang itaas.';

  @override
  String cueParityFive(String front) {
    return 'Edge parity: nagpalit ang dalawang panlabas na wing ng isang edge, ang tanging parity ng 5×5. Ilagay ang edge na iyon sa harap, nakaharap sa iyo ang $front, at gawin ang ayos nang isang beses.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Inner-wing parity: ang 2 panloob na wing lang ng edge sa itaas ang baligtad. Ilagay ito sa harap, nakaharap sa iyo ang $front, at ikutin lang ang ikatlong slice.';
  }

  @override
  String get wingRuleAllFour => 'Baligtad ang lahat ng 4 na wing';

  @override
  String get wingRuleAllFourFix => '3-layer na OLL parity (3Rw)';

  @override
  String get wingRuleInnerTwo => '2 panloob na wing lang ang baligtad';

  @override
  String get wingRuleInnerTwoFix => 'Inner-wing parity (3R)';

  @override
  String get onboardingSkip => 'Laktawan';

  @override
  String get onboardingNext => 'Susunod';

  @override
  String get onboardingStart => 'Magsimula';

  @override
  String get onboardingWhatTitle => 'Ang cube mo, solved sa ilang segundo.';

  @override
  String get onboardingWhatBody =>
      'Lutasin, pag-aralan at laruin ang bawat cube mula 2×2 hanggang 6×6.';

  @override
  String get onboardingScanTitle => 'Itutok, i-scan, tapos!';

  @override
  String get onboardingScanBody =>
      'Itutok ang camera, sundan ang 3D na solusyon.';

  @override
  String get onboardingLearnTitle => 'Matuto sa Academy';

  @override
  String get onboardingLearnBody =>
      'Maiikling aralin mula umpisa hanggang lutas.';

  @override
  String get scanChoiceManualDesc =>
      'I-tap ang mga kulay ng bawat mukha, sticker kada sticker.';

  @override
  String get scanChoiceManual => 'Ilagay ang kulay nang mano-mano';

  @override
  String get scanTryAgain => 'Subukan ulit';

  @override
  String get scanEditManually => 'Ayusin ang mga kulay nang mano-mano';

  @override
  String get crownExplain =>
      'Ang layer ay isang pahalang na hiwa ng cube: ang unang layer ay ang puting layer sa ibaba, ang ikalawa ay ang gitnang layer at ang ikatlo ay ang dilaw na layer sa itaas.';

  @override
  String get lessonObjectiveHeading => 'Ang misyon mo';

  @override
  String get dirRowTop => 'Itaas na hanay ng harapang mukha';

  @override
  String get dirRowBottom => 'Ibabang hanay ng harapang mukha';

  @override
  String get dirColumnRight => 'Kanang kolum ng harapang mukha';

  @override
  String get dirColumnLeft => 'Kaliwang kolum ng harapang mukha';

  @override
  String get solveChoiceTitle => 'Paano mo ito gustong lutasin?';

  @override
  String get solveChoiceFastDesc => 'Ang pinakamaikling solusyon, bawat galaw.';

  @override
  String get solveChoiceGuidedDesc =>
      'Aralin ang layer-by-layer na paraan nang paisa-isang hakbang.';

  @override
  String get guidedSolvedTitle => 'Nalutas!';

  @override
  String get guidedSolvedBody =>
      'Sinunod mo ang bawat hakbang at nalutas mo ang cube.';

  @override
  String get solveAgain => 'Lutasin ulit';

  @override
  String get backToHome => 'Bumalik sa Home';

  @override
  String get dailyStatTime => 'Oras ngayong araw';

  @override
  String get dailyStatBest => 'Personal best';

  @override
  String get dailyStatStreak => 'Kasalukuyang streak';

  @override
  String get dailyStatBestStreak => 'Pinakamahabang streak';

  @override
  String get privacyPolicyTitle => 'Patakaran sa privacy';

  @override
  String get settingsPrivacyPolicyDesc =>
      'Ano ang iniimbak ng CubeMentor at ano ang ginagamit ng ads.';

  @override
  String get privacyIntro =>
      'Gumagana ang CubeMentor nang walang account at walang sariling server. Ipinapaliwanag ng pahinang ito kung ano ang nananatili sa iyong device at kung ano ang ginagamit ng aming ad partner.';

  @override
  String get privacyDataTitle => 'Nananatili sa device mo ang iyong data';

  @override
  String get privacyDataBody =>
      'Ang iyong wika, settings, progreso sa mga aralin, oras ng paglutas at daily streak ay naka-save lang sa device na ito. Wala kaming server, kaya hindi namin ito natatanggap. Mabubura ang mga ito kapag in-uninstall mo ang app.';

  @override
  String get privacyCameraTitle => 'Camera';

  @override
  String get privacyCameraBody =>
      'Ginagamit lang ang camera habang nag-i-scan ka ng cube. Sinusuri ang mga frame sa iyong device para mabasa ang kulay ng mga sticker; walang larawan o video na sine-save o ipinapadala.';

  @override
  String get privacyAdsTitle => 'Ads';

  @override
  String get privacyAdsBody =>
      'Nagpapakita ang app ng ads mula sa Google AdMob. Maaaring gumamit ang Google ng mga device identifier at data ng pakikipag-ugnayan sa ads para magpakita at sumukat ng ads, gaya ng nakasaad sa patakaran sa privacy ng Google. Kung saan hinihingi ng batas, hihingin muna ang iyong pahintulot at mababago mo ito sa Settings.';

  @override
  String get privacyContactTitle => 'Makipag-ugnayan';

  @override
  String privacyContactBody(String email) {
    return 'May tanong tungkol sa privacy? Sumulat sa amin sa $email.';
  }

  @override
  String get scanTurnLeftShort => 'Ikot pakaliwa';

  @override
  String get scanTurnRightShort => 'Ikot pakanan';

  @override
  String get scanTurnDownShort => 'Ikot pababa';

  @override
  String get scanTurnUpShort => 'Ikot pataas';

  @override
  String get scanFlipCube => 'Baligtarin ang cube (180°)';

  @override
  String get scanHoldStill => 'Huwag igalaw…';

  @override
  String get scanCaptured => 'Nakuha na!';

  @override
  String get scanSameFace => 'Na-scan na ang mukhang ito';

  @override
  String get scanPreviewBadge =>
      'Preview · susuriin ang mga huling kulay pagkatapos ng 6 na mukha';

  @override
  String get scanRescanThisFace => 'I-scan ulit ang mukhang ito';

  @override
  String get scanStartOverTitle => 'Magsimula ulit?';

  @override
  String get scanStartOverBody =>
      'Buburahin nito ang lahat ng 6 na na-scan na mukha. Para ayusin ang isang mukha, i-scan lang ulit iyon.';

  @override
  String get scanZoomHint =>
      'I-tap ang isang mukha para palakihin ito at ayusin ang mga kulay';

  @override
  String get scanFaceEditorDone => 'Tapos na';

  @override
  String get scanReportInaccurate => 'I-report ang maling scan';

  @override
  String get scanReportSaved =>
      'Na-save ang scan sa device na ito para makatulong na pahusayin ang scanner.';

  @override
  String get scanReportCopy => 'Kopyahin';

  @override
  String get scanReportCopied => 'Nakopya ang data ng scan';

  @override
  String get scanReportFailed => 'Hindi ma-save ang scan.';

  @override
  String get scanIssueInnerCenters =>
      'Mukhang mali ang ilang sticker sa gitna: kailangan ng bawat kulay ng parehong bilang ng gitna.';

  @override
  String get scanIssueEdges =>
      'Suriin ang mga kumikislap na sticker sa gilid: hindi bagay ang mga kulay.';

  @override
  String solveTitle(int size) {
    return '$size×$size na Solve';
  }

  @override
  String get resetView => 'I-reset ang view';

  @override
  String get holdTitle => 'Hawakan nang ganito ang cube';

  @override
  String get holdFlipBack =>
      'Ang huling face na na-scan mo ay ang ibaba. Ikiling nang isang beses ang itaas papunta sa iyo, para nakaharap ulit sa iyo ang unang face na na-scan mo.';

  @override
  String get holdPromptScanned =>
      'Hawakan ang cube gaya nang i-scan mo ang unang face: nakaharap sa iyo ang face na iyon, at pareho ang face sa itaas.';

  @override
  String get holdReady => 'Handa na, simulan natin';

  @override
  String get timerNewScramble => 'Bagong scramble';

  @override
  String get introDetailsToggle => 'Paano ito gumagana';

  @override
  String get glossaryDaisy =>
      'Daisy = ang dilaw na center na may apat na puting edge sa paligid, parang bulaklak.';

  @override
  String get glossaryPetal =>
      'Talulot = isa sa mga puting edge na iyon, nakataas ang puting sticker.';

  @override
  String get glossarySune =>
      'Sune = pangalan ng maikling algorithm na may 7 galaw na pumipihit sa mga corner sa itaas hanggang maging dilaw lahat ang itaas.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = mga algorithm na nagpapalit ng puwesto ng mga piraso sa itaas; ang letra ay pahiwatig sa hugis ng palitan.';

  @override
  String get glossaryHeadlights =>
      'Headlights = dalawang magkakulay na sticker na magkatabi sa isang gilid ng itaas na layer, parang dalawang ilaw ng kotse.';

  @override
  String get glossaryParity =>
      'Parity = kasong hindi kailanman nangyayari sa 3×3, gaya ng iisang baligtad na edge. Hindi mo ito pagkakamali: isang espesyal na algorithm ang aayos nito.';

  @override
  String get glossaryOllPll =>
      'OLL = gawing dilaw lahat ang itaas na face. PLL = pagkatapos, ilipat ang mga piraso sa itaas sa kanilang puwesto.';

  @override
  String get glossaryF2l =>
      'F2L = unang dalawang layer: bawat puting corner ay pumapasok kasama ang edge nito sa gitna.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Galaw $current / $total';
  }

  @override
  String get patternSuperflipSub => 'Nakabaligtad ang lahat ng edge';

  @override
  String get settingsDailyReminder => 'Araw-araw na paalala';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Paalala nang $time kung bukas pa ang hamon ngayong araw';
  }

  @override
  String reminderEnabled(String time) {
    return 'Naka-set ang paalala nang $time araw-araw';
  }

  @override
  String get reminderPermissionDenied =>
      'Naka-block ang mga notification. Payagan ang mga ito para sa CubeMentor sa settings ng phone para matanggap ang paalala.';

  @override
  String get reminderChannelName => 'Paalala sa pang-araw-araw na hamon';

  @override
  String get reminderNotificationTitle =>
      'Naghihintay na ang pang-araw-araw mong hamon';

  @override
  String get reminderNotificationBody =>
      'May bagong scramble na. Ilang minuto lang para tuloy ang streak mo!';

  @override
  String dailyReminderOffer(String time) {
    return 'Gusto mo ng paalala nang $time para sa hamon bukas?';
  }

  @override
  String get dailyReminderOfferAction => 'Paalalahanan ako';

  @override
  String get privacyRemindersTitle => 'Mga paalala';

  @override
  String get privacyRemindersBody =>
      'Naka-off ang araw-araw na paalala maliban kung i-on mo ito. Ang system ang nag-iiskedyul nito sa device mo; walang ipinapadala sa amin o sa iba. Puwede mo itong i-off sa Settings anumang oras.';

  @override
  String get privacyDiagnosticsTitle => 'Mga crash report';

  @override
  String get privacyDiagnosticsBody =>
      'Walang sariling crash-reporting service ang app. Kung pinayagan mo ang phone na magbahagi ng usage at diagnostics sa Google, maaaring makatanggap ang Google Play ng mga crash at performance report ayon sa sarili nitong patakaran; nakikita lang namin ang mga ito bilang pinagsama-samang istatistika.';

  @override
  String get patternPlaySteps => 'I-play nang step by step';

  @override
  String get patternPreviewHint =>
      'I-drag para paikutin ang pattern at makita ang bawat gilid';

  @override
  String get scanPaintHint =>
      'Pumili ng kulay sa ibaba, saka i-tap ang mga sticker para kulayan · I-long-press ang isang mukha para makita ito nang malapitan';

  @override
  String get scanFaceEditorHint =>
      'I-tap ang sticker para kulayan ito · Ipinapakita ng mga guhit sa paligid ang katabing mga mukha';

  @override
  String get scanFriendlyRetry =>
      'Hindi tama ang lumabas? Okay lang, subukang mag-scan ulit';

  @override
  String get scanScanAgain => 'Mag-scan ulit';

  @override
  String get solveSomethingWrong => 'May nagkamali ba?';

  @override
  String get solveRescanBody =>
      'Nagsimula ka na at may nagulo? Mag-scan ulit ngayon at mas maikli pa ang solusyon mo!';

  @override
  String get solveRescanNow => 'Mag-scan ulit ngayon';

  @override
  String get solveKeepGoing => 'Ituloy';

  @override
  String solvedInMoves(int count) {
    return 'Nalutas sa $count galaw!';
  }

  @override
  String patternDoneInMoves(int count) {
    return 'Tapos ang pattern sa $count galaw!';
  }

  @override
  String get patternDoneBody =>
      'Ang ganda! Paikutin ang cube mo at hangaan ito sa bawat gilid.';

  @override
  String get solvedCelebrationBody =>
      'Magaling! Iisa na ulit ang kulay ng bawat mukha.';

  @override
  String get celebrationContinue => 'Astig!';

  @override
  String get homePlay3d => 'Maglaro sa 3D';

  @override
  String get infoMore => 'Alamin pa';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nagbubukas ng $count pang libreng aralin at pattern…',
      one: 'Nagbubukas ng 1 pang libreng aralin o pattern…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Itaas: $top · Harap: $front';
  }

  @override
  String get chunkTopTurn => 'Ikot ng itaas';

  @override
  String get chunkCubeTurn => 'Ikot ng buong cube';

  @override
  String get chunkRightTrigger => 'Kanang kawit';

  @override
  String get chunkLeftTrigger => 'Kaliwang kawit';

  @override
  String get chunkDownTrigger => 'Pampihit ng kanto';

  @override
  String get chunkTuckIn => 'Ipasok';

  @override
  String get chunkHalfTurn => 'Dobleng ikot';

  @override
  String get chunkYellowCross => 'Gumagawa ng krus';

  @override
  String get chunkSune => 'Ikot ng isda';

  @override
  String get chunkEdgeSwap => 'Pampalit ng edge';

  @override
  String get chunkCornerCycle => 'Ruweda ng kanto';

  @override
  String get chunkEdgeRight => 'Dausdos pakanan';

  @override
  String get chunkEdgeLeft => 'Dausdos pakaliwa';

  @override
  String get chunkTPerm => 'T-Switch';

  @override
  String get chunkUPerm => 'Ruweda ng edge';

  @override
  String get chunkYPerm => 'Pahilis na talon';

  @override
  String get chunkCenterCycle => 'Halo ng center';

  @override
  String get chunkCenterBar => 'Dausdos ng bar';

  @override
  String get chunkEdgePair => 'Siper ng edge';

  @override
  String get chunkEdgeLast => 'Huling siper';

  @override
  String get chunkParity => 'Ayos ng baligtad na edge';

  @override
  String get chunkPllParity => 'Ayos ng palit-edge';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index sa $count';
  }

  @override
  String get capCubeTurn =>
      'Paikutin ang buong cube ayon sa arrow: hindi nagbabago ang mga layer.';

  @override
  String get capTopTurn =>
      'Paikutin lang ang itaas na layer para ihanda ang susunod na galaw.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Paikutin lang ang itaas hanggang nasa mismong ibabaw ng $center na center ang edge na $piece.';
  }

  @override
  String capCrossDrop(String center) {
    return 'Paikutin nang dalawang beses ang $center na gilid: bababa ang edge sa tabi ng puting center.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Maling puwesto! Paikutin nang dalawang beses ang gilid na iyon para iakyat ang edge na $piece.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Iakyat ang edge na $piece: gilid pataas, ikot sa itaas, gilid pababa.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'Baligtad ang edge na $piece. Paikutin nang isang beses ang harap para alisin ito.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Itaas lang ang ikutin hanggang nasa kanang itaas ang $piece na edge, nakaharap sa kanan ang puting sticker.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Ibaba ang kanang gilid: lilipat ang edge sa tabi ng $center na center.';
  }

  @override
  String get capCrossSideIn =>
      'Ikutin nang isang beses ang harap: papasok ang edge, nakaharap pababa ang puti.';

  @override
  String get capCrossSideRestore =>
      'Itaas muli ang kanang gilid para bumalik sa puwesto ang mga nailagay na piraso.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Paikutin lang ang itaas hanggang nasa ibabaw ng puwesto nito ang kanto na $piece, sa pagitan ng $a at $b.';
  }

  @override
  String get capCornerTuck =>
      'Ipasok: kanang gilid pataas, itaas palayo, kanang gilid pababa. Mapupunta sa ilalim ang puti.';

  @override
  String get capCornerRepeat =>
      'Parehong trigger ulit: bawat isa ay umiikot nang kaunti sa kanto. Panatilihin ang puwesto sa harap-kanan.';

  @override
  String capCornerPop(String piece) {
    return 'Naipit ang kanto na $piece sa puwesto nito. Inaakyat ito ng unang trigger na ito.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Huling trigger: papasok ang kanto na $piece nang nakababa ang puti!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Paikutin lang ang itaas hanggang tumugma ang kulay sa harap ng edge na $piece sa $center na center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Bahagi 1: ilayo ang edge na $piece at iakyat ang kanto ng puwesto.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Bahagi 2: ibalik pababa ang kanto, at papasok ang edge sa puwestong $a-$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'Naipit ang edge na $piece sa puwesto nito. Magpasok doon ng kahit anong edge mula sa itaas para itulak ito palabas.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Nasa itaas na ang edge na $piece: ihanay ito at ipasok tulad ng dati.';
  }

  @override
  String get capYellowAimL =>
      'Paikutin lang ang itaas para tumuro sa likod-kaliwa ang dilaw na L.';

  @override
  String get capYellowAimLine =>
      'Paikutin lang ang itaas para mula kaliwa pakanan ang dilaw na linya.';

  @override
  String get capYellowDot =>
      'Tuldok: ang dilaw na center lang. Magiging L ito sa isang ikot.';

  @override
  String get capYellowL => 'Hugis L: magiging linya ito sa ikot na ito.';

  @override
  String get capYellowLine =>
      'Linya: isang huling ikot at tapos na ang dilaw na krus!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Paikutin lang ang itaas hanggang may dalawang edge na tugma, tulad ng edge na $piece sa $center. Dalawa na ang tugma, yehey!';
  }

  @override
  String get capEdgesSwap =>
      'Tugma na ang edge sa likod at sa kanan: pinagpapalit ng edge swap ang nasa harap at kaliwa.';

  @override
  String get capEdgesOpposite =>
      'Magkatapat na edge lang ang tugma. Mag-swap nang isang beses dito, saka magtutugma ang dalawang magkatabi.';

  @override
  String capCornersHome(String piece) {
    return 'Nasa puwesto na ang kanto na $piece. Panatilihin ito sa harap-kanan habang gumagalaw ang tatlo pa.';
  }

  @override
  String get capCornersNone =>
      'Wala pang dilaw na kanto sa puwesto. Isang ikot mula rito ay maglalagay ng isa.';

  @override
  String capTwist(String piece) {
    return 'Down trigger, dalawang beses: iikot nang isang hakbang ang kanto na $piece. Ulitin nang tigdalawa hanggang nasa itaas ang dilaw.';
  }

  @override
  String get capTwistKeepGoing =>
      'Tuloy lang! Mukhang magulo ang ilalim ngayon; aayos ito nang kusa sa huling kanto.';

  @override
  String get capTwistDone => 'Nasa itaas ang dilaw: tapos na ang kantong ito!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'Nasa ibaba ang edge na $piece pero nasa maling puwesto. Iakyat ito, ihanay sa ibabaw ng $center na center, saka ibaba.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'Nasa itaas ang $piece na edge, pero patagilid ang puti nito. Dalhin ito sa kanang itaas, saka kanan pababa, harap, kanan pataas: papasok ito sa tabi ng $center na center.';
  }

  @override
  String get stepCrossWrongSlot => 'Edge sa maling puwesto';

  @override
  String get stepCrossFlipped => 'Edge na baligtad sa puwesto';

  @override
  String get stepCrossTopSide => 'Puting nakaharap patagilid';

  @override
  String get stepCrossTopSideBody =>
      'Ang puting edge sa itaas na nakaharap patagilid ang puting sticker ay babaligtad kapag dobleng ikot. Sa halip, iharap ang center ng kabilang kulay nito at ikutin ang itaas hanggang nasa kanang itaas ang edge, puti ay nakaharap sa kanan. Saka ibaba ang kanang gilid, ikutin nang isang beses ang harap, at itaas muli ang kanang gilid.';

  @override
  String get stepCornersFacing => 'Nakaharap sa iyo ang puti';

  @override
  String get stepCornersStuck => 'Kantong naipit sa ibaba';

  @override
  String get stepMiddleStuck => 'Edge na naipit sa puwesto';

  @override
  String get stepYellowLine => 'Kaso: linya';

  @override
  String get stepYellowL => 'Kaso: hugis L';

  @override
  String get stepYellowDot => 'Kaso: tuldok';

  @override
  String get stepEdgesAdjacent => 'Tugma ang dalawang magkatabi';

  @override
  String get stepEdgesOpposite => 'Tugma ang magkatapat';

  @override
  String get stepCornersTwice => 'Dalawang ikot';

  @override
  String get stepCornersNoneHome => 'Wala pang kanto sa puwesto';

  @override
  String get stepTwistMore => 'Kantong kailangan ng apat';

  @override
  String get stepTwoSuneTwice => 'Isang kanto sa itaas, baligtad';

  @override
  String get lessonChallengeTitle => 'Hamon sa totoong cube';

  @override
  String lessonChallenge(String stage) {
    return 'Guluhin ang sarili mong cube at lutasin hanggang “$stage” nang 5 beses bago ang susunod na aralin!';
  }

  @override
  String get lessonChallengeIntro =>
      'Kunin ang cube mo at subukan ang bawat galaw sa araling ito nang 5 beses, hanggang kabisado na ng mga kamay mo.';

  @override
  String get lessonChallengeScan => 'I-scan ang totoong cube ko';

  @override
  String get lessonChallengeOnScreen => 'Ginulong cube sa screen';

  @override
  String get lessonShowWord => 'Ipakita ang mga bagong salita';

  @override
  String get introAlgorithmsHeading => 'Mga algorithm sa araling ito';

  @override
  String get lessonReplay => 'Ulitin ang aralin';

  @override
  String get cubeSecretsTitle => 'Mga Sikreto ng Cube';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count natuklasan',
      one: '$count natuklasan',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Bawat video na pinanood mo hanggang dulo sa CubeMentor ay nagbubukas ng bagong sikreto ng cube. Ilan ang matutuklasan mo?';

  @override
  String get cubeSecretsCompare =>
      'Ikumpara sa mga kaibigan mo — baka mas marami na silang natuklasang sikreto, at puwede kang sumilip sa kanila!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Sikreto #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Susunod na sikreto: #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'May bagong sikretong nakatago rito, naghihintay na mabunyag.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Manood ng video para buksan ang Sikreto #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Nabuksan ang Sikreto! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Astig! Dahil nanood ka, nabuksan mo ang isang bagong sikreto ng cube!';

  @override
  String get cubeSecretsAwesome => 'Astig!';

  @override
  String get cubeSecretsNoVideo =>
      'Walang available na video ngayon. Subukan ulit mamaya!';

  @override
  String get cubeSecretsAllFound =>
      'Natuklasan mo na ang lahat ng sikreto sa ngayon. Ituloy lang ang pag-cube!';

  @override
  String get cubeSecret1 =>
      'Puwedeng guluhin ang 3×3 na cube sa 43,252,003,274,489,856,000 magkakaibang paraan. Kung isa kada segundo ang titingnan mo, aabot ito ng mga 1.4 trilyong taon: halos 100 beses ng edad ng uniberso!';

  @override
  String get cubeSecret2 =>
      'Kayang buuin ang bawat gulong 3×3 sa 20 galaw o mas kaunti. Para mapatunayan ito noong 2010, kinailangan ang mga computer na ipinagamit ng Google at mga 35 taong oras ng pagkukuwenta!';

  @override
  String get cubeSecret3 =>
      'Noong 2024, binuo ng robot na gawa ng mga inhinyero ng Mitsubishi Electric ang cube sa loob ng 0.305 segundo: halos kasintagal ng isang kurap mo!';

  @override
  String get cubeSecret4 =>
      'Si Ernő Rubik, ang imbentor ng cube, ay inabot ng mahigit isang buwan bago nabuo ang sarili niyang puzzle sa unang pagkakataon.';

  @override
  String get cubeSecret5 =>
      'Ulit-ulitin ang kahit anong serye ng galaw at laging babalik sa buo ang cube. Ang pinakamahaba ay nangangailangan ng hanggang 1,260 ulit!';

  @override
  String get cubeSecret6 =>
      'Ang pinakamagagaling na nakapiring na cuber ay nagsasaulo ng mahigit 60 gulong cube, nagpipiring, at binubuo ang lahat sa loob ng wala pang isang oras.';

  @override
  String get cubeSecret7 =>
      'Kalasin ang cube at ibalik ang mga piyesa nang kahit paano: 1 beses lang sa 12 na mabubuo pa ito.';

  @override
  String get cubeSecret8 =>
      'Mga 490 milyong posisyon lang ang talagang nangangailangan ng 20 galaw. Sa 43 quintillion, halos 1 iyon sa bawat 90 bilyon!';

  @override
  String get cubeSecret9 =>
      'Noong 2019, natuto ang kamay ng robot na sinanay ng OpenAI na bumuo ng cube gamit ang isang kamay, kahit may suot na gomang guwantes o sinusundot ng laruang giraffe!';

  @override
  String get cubeSecret10 =>
      'Noong 1981, sumulat ang 12 taong gulang na si Patrick Bossert ng libro kung paano buuin ang cube, at mahigit isang milyong kopya ang nabenta!';

  @override
  String get cubeSecret11 =>
      'Gawin ang R U R\' U\' nang anim na sunod-sunod na beses at babalik ang cube mo sa mismong pinagsimulan nito. Subukan mo ngayon!';

  @override
  String get cubeSecret12 =>
      'Noong 2019, tinuruan ng AI na DeepCubeA ang sarili nitong bumuo ng cube nang walang anumang tulong ng tao, at madalas nitong makita ang pinakamaikling solusyon.';

  @override
  String get cubeSecret13 =>
      'Noong 2023, binuo ni Max Park ang 3×3 sa loob ng 3.13 segundo sa opisyal na kompetisyon. Mga 3 segundo na lang ang kailangan ng pinakamagagaling!';

  @override
  String get cubeSecret14 =>
      'Sa \"superflip\", baligtad ang lahat ng edge pero mukhang buo ang lahat ng iba pa. Noong 1995, ito ang unang posisyong napatunayang nangangailangan ng buong 20 galaw.';

  @override
  String get cubeSecret15 =>
      'Noong 2015, ang 14 taong gulang na si Lucas Etter ang unang nakabuo ng cube nang wala pang 5 segundo sa kompetisyon: 4.90!';

  @override
  String get cubeSecret16 =>
      'Ang Masterpiece Cube, na gawa noong 1995 sa tunay na ginto at 185 karat ng mamahaling bato, ay tinatayang nagkakahalaga ng 1.5 milyong dolyar.';

  @override
  String get cubeSecret17 =>
      'Noong 1981, ang kaya lang patunayan ng mga matematiko ay nabubuo ang bawat cube sa 52 galaw. Halos 30 taon pa bago ito naibaba sa 20.';

  @override
  String get cubeSecret18 =>
      'Noong 2014, binuo ng CubeStormer 3, isang robot na gawa sa LEGO at smartphone, ang cube sa loob ng 3.253 segundo.';

  @override
  String get cubeSecret19 =>
      'Noong 2017, gumawa ang Pranses na si Grégoire Pfennig ng gumaganang 33×33×33 na cube na may mahigit 6,000 piyesa!';

  @override
  String get cubeSecret20 =>
      'Ginawa ni Ernő Rubik ang unang cube noong 1974 mula sa kahoy, para tulungan ang mga estudyante niya sa disenyo na maunawaan kung paano gumagalaw ang mga bagay sa 3D.';

  @override
  String get cubeSecret21 =>
      'Napanalunan ang unang World Championship, sa Budapest noong 1982, sa oras na 22.95 segundo. Ngayon, libo-libong bata na ang mas mabilis doon.';

  @override
  String get cubeSecret22 =>
      'May mga cuber na nakabuo ng mga cube sa ilalim ng tubig sa isang hinga lang, at itinatala ng Guinness World Records kung sino ang pinakamarami.';

  @override
  String get cubeSecret23 =>
      'Nagtala ng Guinness World Record ang Tsinong cuber na si Que Jianyu nang buuin niya ang tatlong cube habang jina-juggle ang mga ito!';

  @override
  String get cubeSecret24 =>
      'Gumawa si Tony Fisher ng higanteng 3×3 na mahigit 1.5 metro ang bawat gilid, at talagang umiikot ito!';

  @override
  String get cubeSecret25 =>
      'Opisyal na event ang pagbuo gamit ang paa hanggang 2019, at natatapos ng pinakamagagaling nang wala pang 20 segundo!';

  @override
  String get cubeSecret26 =>
      'Kapag may pumihit ng kahit isang kanto lang sa puwesto nito, hindi na mabubuo ang cube, kahit gaano karaming galaw ang subukan mo.';

  @override
  String get cubeSecret27 =>
      'Sa 3×3, hindi mo kailanman mapagpapalit ang dalawang piyesa lang nang walang ibang nagbabago: laging pares-pares ang palitan.';

  @override
  String get cubeSecret28 =>
      'Sa pelikulang \"The Pursuit of Happyness\" (2006), napahanga ng karakter ni Will Smith ang magiging boss niya nang buuin niya ang cube habang nakasakay sa taxi.';

  @override
  String get cubeSecret29 =>
      'Sa pelikulang WALL-E (2008) ng Pixar, ipinakita ng maliit na robot kay EVE ang isang cube, at nabuo niya ito sa isang iglap.';

  @override
  String get cubeSecret30 =>
      'Noong 2014, ipinagdiwang ng Google ang ika-40 kaarawan ng cube sa isang Doodle na talagang napipihit at nalalaro.';

  @override
  String get cubeSecret31 =>
      'Si Jessica Fridrich, na nagpasikat sa pinakakilalang mabilis na paraan, ay propesor sa unibersidad na nag-aaral ng mga nakatagong mensahe sa digital na larawan.';

  @override
  String get cubeSecret32 =>
      'Noong 1976, nagpa-patent si Terutoshi Ishige sa Japan ng halos kaparehong cube, na siya mismo ang nakaimbento.';

  @override
  String get cubeSecret33 =>
      'Noon pang 1972, bago nagkaroon ng 3×3, nagpa-patent na si Larry Nichols ng 2×2 na puzzle na magnet ang nagdidikit sa mga piyesa.';

  @override
  String get cubeSecret34 =>
      'Sa Fewest Moves na event, may isang oras, papel, at bolpen ang mga cuber para hanapin ang pinakamaikling solusyon. 16 na galaw lang ang record!';

  @override
  String get cubeSecret35 =>
      'Karamihan sa mga cube na ginulo nang random ay may pinakamaikling solusyon na eksaktong 18 galaw.';

  @override
  String get cubeSecret36 =>
      'Kung quarter turn lang ang bibilangin, kaya dalawang galaw ang kalahating ikot, mabubuo ang bawat cube sa 26 galaw. Napatunayan ito noong 2014.';

  @override
  String get cubeSecret37 =>
      'May mga 7.4 × 10^45 posisyon ang 4×4 na cube: numerong may 46 na digit!';

  @override
  String get cubeSecret38 =>
      'Ang 7×7, ang pinakamalaking cube sa opisyal na kompetisyon, ay may napakaraming posisyon na umaabot sa 161 digit ang numero.';

  @override
  String get cubeSecret39 =>
      'Noong 2013, si Mats Valk ang unang nakababa sa 6 na segundo sa kompetisyon, sa oras na 5.55.';

  @override
  String get cubeSecret40 =>
      'Noong 2018, binuo ni Yusheng Du ang cube sa loob ng 3.47 segundo, at halos limang taong tumagal ang world record na iyon.';

  @override
  String get cubeSecret41 =>
      'Bumaba na sa kalahating segundo ang world record sa 2×2. Kumurap ka lang, tapos na!';

  @override
  String get cubeSecret42 =>
      'Ang pinakamagagaling na nakapiring na cuber ay nagsasaulo at bumubuo ng 3×3 sa kabuuang wala pang 15 segundo, kasama na ang pagsasaulo!';

  @override
  String get cubeSecret43 =>
      'Ginagawang letra ng mga nakapiring na cuber ang mga piyesa, at ang mga letra naman ay ginagawang nakakatawang salita at kuwento, para matandaan ang buong scramble.';

  @override
  String get cubeSecret44 =>
      'Noong 2016, ang robot na Sub1 Reloaded ang unang makinang nakabuo ng cube nang wala pang isang segundo: 0.637!';

  @override
  String get cubeSecret45 =>
      'Noong 2018, gumawa ang dalawang estudyante ng MIT ng robot na nakabuo ng cube sa loob ng 0.38 segundo.';

  @override
  String get cubeSecret46 =>
      'Noong 2011, dinisenyo ni Oskar van Deventer ang gumaganang 17×17×17 na cube, na inimprenta nang isa-isang piyesa sa 3D printer.';

  @override
  String get cubeSecret47 =>
      'Kapag mahalaga rin ang larawan sa mga center, may 2,048 beses na mas maraming posisyon ang 3×3 kaysa sa karaniwan.';

  @override
  String get cubeSecret48 =>
      'May 12 mukha at mga 10^68 posisyon ang Megaminx: numerong may 69 na digit.';

  @override
  String get cubeSecret49 =>
      'May 3,674,160 posisyon ang 2×2 na cube, at bawat isa ay nabubuo sa 11 galaw o mas kaunti.';

  @override
  String get cubeSecret50 =>
      'Ginagamit ng mga matematiko ang cube para ituro ang \"group theory\", isang bahagi ng math tungkol sa mga galaw na puwedeng pagsamahin at bawiin.';

  @override
  String get cubeSecret51 =>
      'Mula sa buong cube, may 18 magkakaibang galaw, at pagkatapos ng dalawang galaw lang ay may 243 magkakaibang posisyon na.';

  @override
  String get cubeSecret52 =>
      'Kapag binaligtad ang kahit isang edge lang sa puwesto nito, hindi na rin mabubuo ang 3×3 hanggang sa baligtarin mo itong muli.';

  @override
  String get cubeSecret53 =>
      'Walang nakapirming center ang 4×4. Kaya may \"parity\" ang malalaking cube: mga kakaibang kaso na hindi kailanman nangyayari sa 3×3.';

  @override
  String get cubeSecret54 =>
      'Sa 3×3, hindi kailanman nagpapalit ng puwesto ang mga center. Kaya laging katapat ng puti ang dilaw sa karaniwang cube.';

  @override
  String get cubeSecret55 =>
      'Ikinukuwento ng dokumentaryo ng Netflix na \"The Speed Cubers\" (2020) ang pagkakaibigan ng mga kampeong sina Feliks Zemdegs at Max Park.';

  @override
  String get cubeSecret56 =>
      'Paulit-ulit na binasag ng Australyanong cuber na si Feliks Zemdegs ang mga world record sa 3×3 noong dekada 2010.';

  @override
  String get cubeSecret57 =>
      'Unang ibinenta ang cube sa Hungary noong 1977, sa pangalang \"Magic Cube\".';

  @override
  String get cubeSecret58 =>
      'Ibinenta ang cube sa buong mundo simula 1980, at daan-daang milyon na ang nabili mula noon: isa sa pinakamabentang laruan sa kasaysayan.';

  @override
  String get cubeSecret59 =>
      'Noong 1983, bumida pa ang cube sa sarili nitong cartoon tuwing Sabado ng umaga, bilang mahiwagang cube na may mukha.';

  @override
  String get cubeSecret60 =>
      'Kasama ang cube sa koleksiyon ng disenyo ng Museum of Modern Art sa New York.';

  @override
  String get cubeSecret61 =>
      'Itinatag noong 2004 ang World Cube Association, na namamahala sa mga opisyal na kompetisyon. Daan-daang libong tao na ang sumali mula noon.';

  @override
  String get cubeSecret62 =>
      'Ginaganap ang mga opisyal na kompetisyon ng cube sa mahigit 100 bansa.';

  @override
  String get cubeSecret63 =>
      'Mahigit 10 pihit kada segundo ang nagagawa ng pinakamabibilis na cuber habang bumubuo.';

  @override
  String get cubeSecret64 =>
      'Kayang buuin ng pinakamagagaling na cuber ang 3×3 gamit ang isang kamay lang nang wala pang 7 segundo.';

  @override
  String get cubeSecret65 =>
      'Ipinangalan sa mga imbentor ang mga sikat na mabilis na paraan: Roux kay Gilles Roux, at ZZ kay Zbigniew Zborowski.';

  @override
  String get cubeSecret66 =>
      'May 78 algorithm ang mabilis na paraang CFOP para lang sa huling layer: 57 para sa OLL at 21 para sa PLL.';

  @override
  String get cubeSecret67 =>
      'Mga 100 galaw ang paraan para sa baguhan. Mga 55 hanggang 60 lang ang karaniwan ng mga speedcuber na gumagamit ng CFOP.';

  @override
  String get cubeSecret68 =>
      'Ibinahagi ni Jessica Fridrich ang mabilis niyang paraan sa internet noon pang 1997, at ito pa rin ang pinakasikat ngayon.';

  @override
  String get cubeSecret69 =>
      'Ang Two-Phase Algorithm ni Herbert Kociemba mula 1992 ay nakakahanap ng solusyong mga 20 galaw para sa kahit anong cube sa isang iglap.';

  @override
  String get cubeSecret70 =>
      'Ang mga letrang gamit ng mga cuber para sa galaw, tulad ng R, U, at F, ay galing sa matematikong si David Singmaster noong mga 1980.';

  @override
  String get cubeSecret71 =>
      'Tatlong galaw lang ang checkerboard na pattern: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Binibigyan ng mga cuber ng nakakatuwang pangalan ang mga paborito nilang algorithm, tulad ng Sune, Niklas, at T-perm.';

  @override
  String get cubeSecret73 =>
      'Sa kompetisyon, may 15 segundo kang suriin ang cube bago magsimula ang timer, pero bawal itong pihitin.';

  @override
  String get cubeSecret74 =>
      'Nagsisimula ang timer ng kompetisyon kapag inangat mo ang mga kamay mo sa mga pad nito, at humihinto kapag ibinalik mo ang dalawang kamay.';

  @override
  String get cubeSecret75 =>
      'Sa \"average of 5\", inaalis ang pinakamabilis at pinakamabagal na oras, at kinukuha ang average ng tatlong nasa gitna.';

  @override
  String get cubeSecret76 =>
      'Mula noong mga 2016, may magnet na sa loob ang karamihan sa mga speedcube. Tinutulungan nito ang mga layer na lumapat sa tamang puwesto.';

  @override
  String get cubeSecret77 =>
      'Sa ilalim ng takip ng bawat center ng speedcube ay may nakatagong turnilyo at spring, para mahigpitan o maluwagan mo ito.';

  @override
  String get cubeSecret78 =>
      'Naglalagay ang mga speedcuber ng espesyal na silicone lube sa cube nila para mas mabilis at mas madulas ang ikot.';

  @override
  String get cubeSecret79 =>
      'Ipinapadala ng mga smart cube na may Bluetooth ang bawat pihit mo sa isang app sa telepono.';

  @override
  String get cubeSecret80 =>
      'Bihirang iikot ng mabibilis na cuber ang buong cube. Pinipitik nila ang mga layer gamit ang mabilis na \"finger trick\".';

  @override
  String get cubeSecret81 =>
      'Nagbabago ang hugis ng Square-1 habang pinipihit mo, kaya para mabuo ito, kailangan muna itong ibalik sa pagiging cube.';

  @override
  String get cubeSecret82 =>
      'Ang Clock ay opisyal na event na walang umiikot na mukha: nagpipihit ka ng mga dial at pumipindot ng mga pin.';

  @override
  String get cubeSecret83 =>
      'Ang Pyraminx ay puzzle na hugis-piramide na may 933,120 posisyon, hindi pa kasama ang madadaling dulo nito.';

  @override
  String get cubeSecret84 =>
      'Ang Mirror Blocks ay 3×3 na iisa ang kulay ng lahat ng mukha. Binubuo mo ito ayon sa hugis at laki ng mga piyesa.';

  @override
  String get cubeSecret85 =>
      'Ang Void Cube ay 3×3 na walang kahit isang center: tagos ang tingin mo sa butas ng bawat mukha.';

  @override
  String get cubeSecret86 =>
      'Sa Gear Cube, kapag pinihit mo ang isang mukha, umiikot ang maliliit na gear sa buong puzzle.';

  @override
  String get cubeSecret87 =>
      'Ang Floppy Cube ay 3×3 na pinatag sa iisang layer, kaya magandang unang puzzle ito.';

  @override
  String get cubeSecret88 =>
      'Sa Japan, iba ang ayos ng kulay ng maraming cube: asul ang katapat ng puti sa halip na dilaw.';

  @override
  String get cubeSecret89 =>
      'Gumagawa ang mga artist ng higanteng larawan mula sa daan-daang cube, at pinipihit ang bawat isa para maging ilang pixel ng larawan ang mukha nito.';

  @override
  String get cubeSecret90 =>
      'Maraming world record sa cubing ang naitala ng mga tinedyer.';

  @override
  String get cubeSecret91 =>
      'Walang kahit isang center ang 2×2, kaya puwede mong ituring ang alinmang kanto na siyang hindi gumagalaw.';

  @override
  String get cubeSecret92 =>
      'May 26 na nakikitang piyesa ang 3×3: 8 kanto, 12 edge, at 6 na center.';

  @override
  String get cubeSecret93 =>
      'May 3 sticker ang bawat kanto, 2 ang bawat edge, at 1 lang ang bawat center: 54 na sticker lahat sa 3×3.';

  @override
  String get cubeSecret94 =>
      '\"Bűvös kocka\" ang tawag sa orihinal na cube sa Hungary, na ang ibig sabihin sa wikang Hungarian ay \"Magic Cube\".';

  @override
  String get cubeSecret95 =>
      'Noong 2020, sumulat si Ernő Rubik ng librong pinamagatang \"Cubed\" tungkol sa kuwento ng imbensiyon niya.';

  @override
  String get cubeSecret96 =>
      'Opisyal na event sa kompetisyon ang Pyraminx, Megaminx, Square-1, at Clock, kasama ng mga cube mula 2×2 hanggang 7×7.';

  @override
  String get cubeSecret97 =>
      'Sa mga opisyal na kompetisyon, computer ang gumagawa ng bawat scramble, kaya walang makakapag-ensayo sa mismong cube na iyon nang mas maaga.';

  @override
  String get cubeSecret98 =>
      'May 6 na kulay ang 3×3, at bawat kulay ay may sariling katapat na hindi kailanman nagbabago.';

  @override
  String get cubeSecret99 =>
      '\"PB\" ang tawag ng mga cuber sa pinakamabilis nilang oras, pinaikling \"personal best\".';

  @override
  String get cubeSecret100 =>
      'Puwede mong buuin ang cube simula sa kahit anong mukha: laging sinasabi ng mga kulay ng center kung saan dapat ang bawat piyesa.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count sa $total';
  }

  @override
  String get coachMessyBottom =>
      'Mukhang magulo ang ibaba — tuloy lang, aayos din ito nang kusa!';

  @override
  String get coachYellowDone => 'Tapos ang dilaw na mukha!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Totoong lutas $number sa $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Mag-tsek ng isang bituin sa bawat totoong lutas: $count/$total';
  }

  @override
  String get challengeAllDone => 'Tapos ang lahat ng 5! Tunay kang cuber!';

  @override
  String get holdFlipYellowTitle => 'Ibaliktad: dilaw sa itaas';

  @override
  String get holdFlipYellowBody =>
      'Ikutin ang buong cube para nasa itaas ang dilaw na center at nasa ibaba ang puti. Hawakan ito nang ganito sa buong paglutas, gaya ng sa Academy.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Mga natuklasang sikreto';

  @override
  String get stepTwoFlip => 'Baligtarin ito';

  @override
  String get stepTwoFlipBody =>
      'Tapos na ang puting gilid mo! Baligtarin ang cube: puti sa ibaba, dilaw sa itaas. Bilangin ngayon ang mga kanto na dilaw ang nakaharap pataas: wala, isa o dalawa. Susunod ang isang masayang galaw na magpapadilaw sa lahat.';

  @override
  String get stepCornersRight => 'Puti nakaharap sa kanan';

  @override
  String get stepMiddleWrongSlot => 'Edge sa maling slot';

  @override
  String get stepMiddleWrongSlotBody =>
      'Ang edge na walang dilaw ay puwedeng mapunta sa slot ng ibang edge. Magpasok doon ng kahit anong edge mula sa itaas para itulak ito pataas, saka ihanay at ipasok sa tamang puwesto.';

  @override
  String get stepTwistThree => 'Tatlong kantong nakapihit';

  @override
  String get stepTwistAll => 'Lahat ng apat nakapihit';

  @override
  String get stepF2lWhiteUp => 'Puti nakaharap pataas';

  @override
  String get stepF2lWhiteUpBody =>
      'Ang kantong nakaharap pataas ang puti ay hindi pa maipapasok. Iangat ang slot, ikutin nang dalawang beses ang itaas at ibalik ang slot: nakatagilid na ang puti at magkapares na ang kanto at edge. Saka ipasok ang pares.';

  @override
  String get stepF2lSplit => 'Magkahiwalay ang kanto at edge';

  @override
  String get stepF2lSplitBody =>
      'Kung magkahiwalay sa itaas ang kanto at ang edge nito, pagsamahin muna bago ipasok. Gamitin ang bakanteng slot: iangat ito, ikutin ang itaas para paglapitin ang dalawang piraso at ibalik. Kapag magkatabi na bilang pares, ipasok sila.';

  @override
  String get stepF2lStuck => 'Pirasong naipit sa slot';

  @override
  String get stepF2lStuckBody =>
      'Ang kanto o edge na naipit sa slot, o nakapares sa maling piraso, ay dapat munang ilabas. Iakyat ito gamit ang maikling pagpasok, saka ipares at ipasok gaya ng ibang pares.';

  @override
  String get stepOllNoneUp => 'Walang dilaw na kanto sa itaas';

  @override
  String get stepOllNoneUpBody =>
      'Walang kantong may dilaw sa itaas? Ikutin ang itaas hanggang ang dilaw ng kanto sa harap-kaliwa ay nakaharap sa kaliwa, saka gawin ang Sune. Magbilang ulit at humawak para sa susunod na Sune: ang nag-iisang kantong dilaw-sa-itaas ay ilagay sa harap-kaliwa.';

  @override
  String get stepOllTwoUp => 'Dalawang dilaw na kanto sa itaas';

  @override
  String get stepOllTwoUpBody =>
      'Dalawang kanto ang may dilaw sa itaas? Ikutin ang itaas hanggang ang dilaw ng kanto sa harap-kaliwa ay nakaharap sa iyo, saka gawin ang Sune. Magbilang ulit at ulitin; tatlong Sune ang pinakamarami.';

  @override
  String get stepPllDiagonal => 'Walang headlights';

  @override
  String get stepPllDiagonalBody =>
      'Kapag walang headlights sa kahit anong gilid, dalawang pahilis na kanto ang dapat magpalit: gawin ang Y-perm mula sa kahit anong gilid. Saka tingnan ang mga edge: kung hindi pa tapos, tapusin gamit ang U-perm.';

  @override
  String get stepPllUTwice => 'Baligtad ang ikot ng mga edge';

  @override
  String get stepPllNoEdge => 'Walang edge na tugma';

  @override
  String get stepBigCenterBar => 'Bumuo ng center';

  @override
  String get stepBigCenterBarBody =>
      'Pagsamahin ang dalawang magkatugmang center piece sa isang bar, ipasok ito sa mukha nito gamit ang inner slice, ikutin ang itaas at ibalik ang slice. Bumuo ng isang center, saka ang katapat nito, saka ang apat sa paligid.';

  @override
  String get stepLastTwoCenters => 'Ang huling dalawang center';

  @override
  String get stepLastTwoCentersBody =>
      'Kapag dalawang center na lang ang natitira, magpalitan sila ng buong bar: iakyat ang bar gamit ang inner slice, ikutin ang itaas nang kalahating ikot at ibalik ito. Tapos pa rin ang apat na ibang center.';

  @override
  String get stepEdgeFlipped => 'Baligtad na wing';

  @override
  String get stepEdgeFlippedBody =>
      'Minsan baligtad ang katugmang wing: mali ang harap ng mga kulay nito kaya hindi sila magdugtong. Baligtarin muna ang edge na iyon sa puwesto gamit ang Wing Flipper, saka ipares gaya ng dati: slice, palit, ibalik ang slice.';

  @override
  String get stepParityCorners => 'Dalawang kantong nagpalit';

  @override
  String get stepParityCornersBody =>
      'Dalawang kanto lang sa itaas ang mukhang nagpalit at wala nang iba? PLL parity din iyan. Hawakan sila sa harap, gawin ang ayos ng palit-edge, ikutin ang itaas para lumipat sila sa kanan, saka tapusin gamit ang T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'Nasa maling slot ng gitnang layer ang edge na $piece. Magpasok doon ng kahit anong edge mula sa itaas para itulak ito palabas, saka ihanay at ipasok sa pagitan ng $a at $b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Walang dilaw na kantong nakaharap pataas. Ikutin ang itaas para makita sa kaliwa ang dilaw ng kanto sa harap-kaliwa, nakaharap sa iyo ang $front, at gawin ang Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Dalawang dilaw na kanto ang nakaharap pataas. Ikutin ang itaas para nakaharap sa iyo ang dilaw ng kanto sa harap-kaliwa, nakaharap sa iyo ang $front, at gawin ang Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Baligtad ang ikot ng tatlong edge. Panatilihin sa likod ang tapos na gilid at gawin ulit ang U-perm.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'Baligtad ang wing na $piece at hindi pa maipapares. Baligtarin ang edge sa puwesto gamit ang Wing Flipper, saka ipares: slice, palit, ibalik ang slice.';
  }

  @override
  String get cueParityCorners =>
      'Nakatagong PLL parity: dalawang kanto lang ang mukhang nagpalit. Hawakan sila sa harap, gawin ang ayos ng palit-edge, saka tapusin sa isang ikot ng itaas at ang T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'Nasa maling slot ang edge na $piece. Magpasok doon ng kahit anong edge mula sa itaas para itulak ito palabas.';
  }

  @override
  String get chunkEdgeFlip => 'Wing Flipper';

  @override
  String get holdPillHint => 'I-tap para ibalik ang 3D cube sa view na ito';

  @override
  String get algorithmPractice => 'Sanayin ang algorithm';

  @override
  String get algorithmPracticeAgain => 'Sanayin ulit';

  @override
  String lessonExampleDone(int index) {
    return 'Tapos na ang halimbawa $index — ang galing!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Tapos na ang pagsasanay $index — napakahusay!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Inaalis ang kanto sa harap-kanan at ibinabalik ito: ang apat na galaw na pinagbabatayan ng karamihan sa mga algorithm.';

  @override
  String get algoPurposeRightTrigger =>
      'Ibinababa sa ilalim na layer ang kanto na nasa itaas ng slot sa harap-kanan; ulitin hanggang maayos na ito.';

  @override
  String get algoPurposeLeftTrigger =>
      'Ibinababa sa ilalim na layer ang kanto na nasa itaas ng slot sa harap-kaliwa; ulitin hanggang maayos na ito.';

  @override
  String get algoPurposeDownTrigger =>
      'Pinipihit sa puwesto ang itaas na kanto sa harap-kanan; ulitin hanggang nakaharap pataas ang dilaw nito.';

  @override
  String get algoPurposeEdgeRight =>
      'Ipinapasok ang edge sa itaas-harap sa kanang slot ng gitnang layer.';

  @override
  String get algoPurposeEdgeLeft =>
      'Ipinapasok ang edge sa itaas-harap sa kaliwang slot ng gitnang layer.';

  @override
  String get algoPurposeYellowCross =>
      'Binabaligtad ang mga edge sa itaas para gawing dilaw na krus ang tuldok, hugis-L o linya.';

  @override
  String get algoPurposeSune =>
      'Sabay na pinipihit ang tatlong kanto sa itaas para tapusin ang dilaw na mukha nang hindi sinisira ang mga layer sa ibaba.';

  @override
  String get algoPurposeEdgeSwap =>
      'Pinagpapalit ang edge sa harap at sa kaliwa sa itaas; nananatili ang iba pang bahagi ng dilaw na krus.';

  @override
  String get algoPurposeCornerCycle =>
      'Pinapaikot nang pabilog ang tatlong kanto sa itaas habang nananatili ang kanto sa harap-kanan.';

  @override
  String get algoPurposeTPerm =>
      'Pinagpapalit ang dalawang magkatabing kanto sa itaas (at dalawang edge sa itaas) nang hindi ginugulo ang mga layer sa ibaba.';

  @override
  String get algoPurposeTPermTwo =>
      'Pinagpapalit ang dalawang magkatabing kanto sa itaas nang hindi ginugulo ang ilalim na layer.';

  @override
  String get algoPurposeYPerm =>
      'Pinagpapalit ang dalawang magkapahilis na kanto sa itaas (at dalawang edge sa itaas) nang hindi ginugulo ang mga layer sa ibaba.';

  @override
  String get algoPurposeYPermTwo =>
      'Pinagpapalit ang dalawang magkapahilis na kanto sa itaas nang hindi ginugulo ang ilalim na layer.';

  @override
  String get algoPurposeUPerm =>
      'Pinapaikot nang pabilog ang tatlong edge sa itaas habang nananatili ang apat na kanto.';

  @override
  String get algoPurposeCenterBar =>
      'Idinudulas ang isang hanay ng center piece mula sa itaas papunta sa center sa harap, saka ibinabalik ang slice.';

  @override
  String get algoPurposeCenterCycle =>
      'Pinapaikot ang tatlong center piece para maipasok ang kulang nang hindi sinisira ang tapos nang mga center.';

  @override
  String get algoPurposeEdgePair =>
      'Pinagdudugtong ang dalawang magkatugmang piraso ng edge sa iisang edge at itinatabi ito, buo pa rin ang mga center.';

  @override
  String get algoPurposeEdgeLast =>
      'Sabay na ipinapares ang huling dalawang edge habang nananatiling buo ang mga center.';

  @override
  String get algoPurposeEdgeFlip =>
      'Binabaligtad sa puwesto ang edge sa harap-kanan para maipares ang mga piraso nito.';

  @override
  String get algoPurposeOllParity =>
      'Binabaligtad ang iisang edge sa itaas, kasong hindi kailanman nangyayari sa 3×3 (OLL parity).';

  @override
  String get algoPurposeFiveParity =>
      'Inaayos ang huling edge ng 5×5 na ayaw magpares sa pagpapalit ng dalawang panlabas na piraso nito.';

  @override
  String get algoPurposePllParity =>
      'Pinagpapalit ang edge sa harap at sa likod sa itaas, palitang imposible sa 3×3 (PLL parity).';
}
