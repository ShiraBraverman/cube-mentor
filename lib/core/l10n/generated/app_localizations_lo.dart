// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lao (`lo`).
class AppLocalizationsLo extends AppLocalizations {
  AppLocalizationsLo([String locale = 'lo']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'ສະແກນ ແກ້ ແລະ ຊຳນານລູກບາດທຸກຂະໜາດຕັ້ງແຕ່ 2×2 ຫາ 6×6.';

  @override
  String get chooseCubeSize => 'ເລືອກລູກບາດຂອງທ່ານ';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'ມືໃໝ່';

  @override
  String get cubeLevel3 => 'ຄລາສສິກ';

  @override
  String get cubeLevel4 => 'ຂັ້ນສູງ';

  @override
  String get cubeLevel5 => 'ຊ່ຽວຊານ';

  @override
  String get cubeLevel6 => 'ຂັ້ນເທບ';

  @override
  String get carouselPrevious => 'ລູກບາດກ່ອນໜ້າ';

  @override
  String get carouselNext => 'ລູກບາດຕໍ່ໄປ';

  @override
  String get chooseMode => 'ທ່ານຢາກເຮັດຫຍັງ?';

  @override
  String get modePlayground => 'ສະໜາມຫຼິ້ນ 3D';

  @override
  String get modePlaygroundDesc =>
      'ໝຸນຊັ້ນ ສະຫຼັບລູກບາດ ແລະ ເບິ່ງທ່າໝຸນຄືນແບບ 3D.';

  @override
  String get modeScanSolve => 'ສະແກນ ແລະ ແກ້';

  @override
  String get modeScanSolveDesc => 'ສະແກນລູກບາດດ້ວຍກ້ອງ ແລ້ວຮັບວິທີແກ້.';

  @override
  String get modeAcademy => 'ອະຄາເດມີ';

  @override
  String get modeAcademyDesc => 'ຮຽນເທື່ອລະຂັ້ນດ້ວຍບົດຮຽນແບບໂຕ້ຕອບ.';

  @override
  String get language => 'ພາສາ';

  @override
  String get languageSearch => 'ຄົ້ນຫາພາສາ';

  @override
  String get languageNoResults => 'ບໍ່ພົບພາສາທີ່ກົງກັບການຄົ້ນຫາ.';

  @override
  String playgroundTitle(int size) {
    return 'ສະໜາມຫຼິ້ນ $size×$size';
  }

  @override
  String get scramble => 'ສະຫຼັບ';

  @override
  String get reset => 'ຕັ້ງຄືນໃໝ່';

  @override
  String get undo => 'ຍ້ອນກັບ';

  @override
  String get speed => 'ຄວາມໄວ';

  @override
  String get xray => 'ເອັກສະເຣ: ເບິ່ງທະລຸລູກບາດ';

  @override
  String get prime => 'ໄພຣມ໌';

  @override
  String get wide => 'ໝຸນກວ້າງ';

  @override
  String layer(int index) {
    return 'ຊັ້ນທີ $index';
  }

  @override
  String get cubeRotations => 'ໝຸນທັງລູກບາດ';

  @override
  String get play => 'ຫຼິ້ນ';

  @override
  String get pause => 'ຢຸດຊົ່ວຄາວ';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ທ່າ',
      zero: 'ບໍ່ມີທ່າໝຸນ',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'ແກ້ແລ້ວ';

  @override
  String get scrambled => 'ສະຫຼັບແລ້ວ';

  @override
  String get orbitHint => 'ລາກແຖວເພື່ອໝຸນ · ລາກພື້ນຫຼັງເພື່ອເບິ່ງອ້ອມລູກບາດ';

  @override
  String get notationPad => 'ປຸ່ມທ່າໝຸນ';

  @override
  String get solve => 'ແກ້';

  @override
  String get solving => 'ກຳລັງແກ້…';

  @override
  String get solveFast => 'ແກ້ແບບໄວ';

  @override
  String get solveLearn => 'ຮຽນເທື່ອລະຂັ້ນ';

  @override
  String get solveModeGuided => 'ແບບມີຄຳແນະນຳ (3 ຊັ້ນ)';

  @override
  String get solveModeFast => 'ແບບໄວ (ສັ້ນທີ່ສຸດ)';

  @override
  String solveUnavailable(int size) {
    return 'ຕົວແກ້ $size×$size ຈະມາໃນການອັບເດດຕໍ່ໄປ.';
  }

  @override
  String get solveAlreadySolved => 'ລູກບາດນີ້ແກ້ແລ້ວ.';

  @override
  String solveFailed(String reason) {
    return 'ລູກບາດນີ້ແກ້ບໍ່ໄດ້ ($reason).';
  }

  @override
  String get solveEngineMissing => 'ລະບົບແກ້ລູກບາດໃຊ້ບໍ່ໄດ້ໃນອຸປະກອນນີ້.';

  @override
  String get solveComplete => 'ແກ້ສຳເລັດ! ເກັ່ງຫຼາຍ.';

  @override
  String solveSummary(int count) {
    return '$count ທ່າ';
  }

  @override
  String get nextMove => 'ທ່າຕໍ່ໄປ';

  @override
  String get previousMove => 'ທ່າກ່ອນໜ້າ';

  @override
  String get halfTurnHalfway =>
      'ດີຫຼາຍ, ໄດ້ເຄິ່ງທາງແລ້ວ! ໝຸນອີກເທື່ອໜຶ່ງໃຫ້ຄົບສອງຈັງຫວະ (180°).';

  @override
  String get wideTurnInner =>
      'ດີຫຼາຍ! ບັດນີ້ປັດຊັ້ນໃນທີ່ຢູ່ຕິດກັນເພື່ອໝຸນກວ້າງໃຫ້ຄົບ.';

  @override
  String get wideTurnOuter =>
      'ດີຫຼາຍ! ບັດນີ້ປັດຊັ້ນນອກທີ່ຢູ່ຕິດກັນເພື່ອໝຸນກວ້າງໃຫ້ຄົບ.';

  @override
  String get wideTurnMore =>
      'ດີຫຼາຍ! ປັດຕໍ່ໄປເທື່ອລະຊັ້ນຕາມລູກສອນເພື່ອໝຸນກວ້າງໃຫ້ຄົບ.';

  @override
  String get guideSwipeHint =>
      'ປັດຊັ້ນຢູ່ກ້ອງລູກສອນໄປຕາມທິດທີ່ຊີ້ ຫຼື ແຕະ “ຕໍ່ໄປ”.';

  @override
  String get guideRotateHint => 'ໝຸນທັງລູກບາດຕາມລູກສອນ: ແຕະ “ຕໍ່ໄປ”.';

  @override
  String get guideWrongMove =>
      'ບໍ່ແມ່ນທ່ານີ້, ບໍ່ເປັນຫຍັງ! ເຮັດຕາມລູກສອນທີ່ເນັ້ນໄວ້.';

  @override
  String get guideExit => 'ອອກຈາກຄຳແນະນຳ';

  @override
  String get colorWhite => 'ຂາວ';

  @override
  String get colorYellow => 'ເຫຼືອງ';

  @override
  String get colorGreen => 'ຂຽວ';

  @override
  String get colorBlue => 'ຟ້າ';

  @override
  String get colorRed => 'ແດງ';

  @override
  String get colorOrange => 'ສົ້ມ';

  @override
  String get phaseOptimal2x2 => 'ວິທີແກ້ທີ່ສັ້ນທີ່ສຸດ';

  @override
  String get phaseKociemba1 => 'ໄລຍະ 1 · ຈັດທິດຂອງຊິ້ນສ່ວນ';

  @override
  String get phaseKociemba2 => 'ໄລຍະ 2 · ແກ້ລູກບາດໃຫ້ແລ້ວ';

  @override
  String get phaseLblCross => 'ກາກະບາດຂາວ';

  @override
  String get phaseLblCorners => 'ຊິ້ນມຸມຊັ້ນທຳອິດ';

  @override
  String get phaseLblMiddle => 'ຊິ້ນຂອບຊັ້ນກາງ';

  @override
  String get phaseLblYellowCross => 'ກາກະບາດເຫຼືອງ';

  @override
  String get phaseLblYellowEdges => 'ຈັດຊິ້ນຂອບຂອງກາກະບາດເຫຼືອງໃຫ້ກົງ';

  @override
  String get phaseLblYellowCorners => 'ຈັດບ່ອນໃຫ້ຊິ້ນມຸມເຫຼືອງ';

  @override
  String get phaseLblYellowCornersOrient => 'ບິດຊິ້ນມຸມເຫຼືອງໃຫ້ຖືກທິດ';

  @override
  String get crownFirst => 'ຊັ້ນທຳອິດ';

  @override
  String get crownSecond => 'ຊັ້ນທີສອງ';

  @override
  String get crownThird => 'ຊັ້ນທີສາມ';

  @override
  String get crownFirstGoal => 'ດ້ານຂາວ ແລະ ຊັ້ນທຳອິດ';

  @override
  String get crownSecondGoal => 'ຊັ້ນກາງ';

  @override
  String get crownThirdGoal => 'ດ້ານເຫຼືອງ ແລະ ຊັ້ນສຸດທ້າຍ';

  @override
  String get subStepGoal11 =>
      'ເຮັດກາກະບາດຂາວ ໂດຍໃຫ້ຊິ້ນຂອບຂາວທຸກຊິ້ນກົງກັບສີຂອງຊິ້ນກາງທີ່ຢູ່ຂ້າງກັນນຳ.';

  @override
  String get subStepGoal12 =>
      'ໃສ່ຊິ້ນມຸມຂາວທັງ 4 ລົງໃນຊ່ອງຂອງມັນ ເພື່ອເຮັດດ້ານຂາວ ແລະ ຊັ້ນທຳອິດໃຫ້ແລ້ວ.';

  @override
  String get subStepGoal21 => 'ໃສ່ຊິ້ນຂອບຊັ້ນກາງທັງ 4 ໂດຍບໍ່ໃຫ້ຊັ້ນທຳອິດເສຍ.';

  @override
  String get subStepGoal31 => 'ເຮັດກາກະບາດເຫຼືອງຢູ່ຊັ້ນສຸດທ້າຍ.';

  @override
  String get subStepGoal32 =>
      'ປ່ຽນບ່ອນຊິ້ນຂອບຂອງກາກະບາດເຫຼືອງຈົນທຸກຊິ້ນກົງກັບຊິ້ນກາງດ້ານຂ້າງ.';

  @override
  String get subStepGoal33 =>
      'ຍ້າຍຊິ້ນມຸມເຫຼືອງທັງ 4 ໄປບ່ອນທີ່ຖືກຕ້ອງ ເຖິງວ່າຈະຍັງບິດຢູ່ກໍຕາມ.';

  @override
  String get subStepGoal34 =>
      'ບິດຊິ້ນມຸມເຫຼືອງແຕ່ລະຊິ້ນຢູ່ກັບບ່ອນ ຈົນສະຕິກເກີກົງກັນໝົດ ແລະ ແກ້ລູກບາດແລ້ວ.';

  @override
  String get explainOptimal2x2 =>
      'ວິທີແກ້ທີ່ສັ້ນທີ່ສຸດເທົ່າທີ່ເປັນໄປໄດ້ ຈາກການຄົ້ນຫາທຸກຮູບແບບຂອງ 2×2.';

  @override
  String get explainKociemba1 =>
      'ຈັດທິດໃຫ້ທຸກຊິ້ນ ແລະ ຮວມຊິ້ນຂອບຊັ້ນກາງເຂົ້າໃນຊັ້ນກາງ.';

  @override
  String get explainKociemba2 =>
      'ຈົບດ້ວຍທ່າ U, D ແລະ ການໝຸນເຄິ່ງຮອບເທົ່ານັ້ນ ເຊິ່ງບໍ່ປ່ຽນທິດທີ່ຈັດໄວ້.';

  @override
  String get explainLblOrient => 'ໝຸນທັງລູກບາດໃຫ້ຊິ້ນກາງສີຂາວຢູ່ລຸ່ມ.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'ເອົາຊິ້ນຂອບສີ$piece ລົງໄປຂ້າງຊິ້ນກາງສີຂາວ ໂດຍໃຫ້ສີດ້ານຂ້າງກົງກັນ.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'ດອກເດຊີ: ຍົກຊິ້ນຂອບສີ$piece ຂຶ້ນໄປອ້ອມຊິ້ນກາງສີເຫຼືອງ ໃຫ້ສີຂາວຫັນຂຶ້ນ ຄືກີບດອກໄມ້.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'ໝຸນຊັ້ນເທິງຈົນກີບສີ$piece ຢູ່ເໜືອຊິ້ນກາງທີ່ກົງກັບສີດ້ານຂ້າງຂອງມັນພໍດີ.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'ໝຸນດ້ານນັ້ນສອງເທື່ອ (180°) ເພື່ອເອົາຊິ້ນຂອບສີ$piece ລົງໄປຫາຊິ້ນກາງສີຂາວ: ໄດ້ແຂນກາກະບາດຂາວເພີ່ມອີກໜຶ່ງ.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'ຊິ້ນມຸມສີ$piece ຄາຢູ່ຜິດບ່ອນ. ຍົກມັນຂຶ້ນຊັ້ນເທິງດ້ວຍ R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'ໝຸນຊັ້ນເທິງຈົນຊິ້ນມຸມສີ$piece ຢູ່ເໜືອຊ່ອງຂອງມັນ.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'ເຮັດ R U R\' U\' ຊ້ຳ ຈົນຊິ້ນມຸມສີ$piece ລົງຊ່ອງ.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'ຊິ້ນຂອບສີ$piece ຢູ່ຊັ້ນກາງແຕ່ບໍ່ຖືກຕ້ອງ. ດັນມັນອອກຂຶ້ນຊັ້ນເທິງ.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'ໝຸນຊັ້ນເທິງໃຫ້ສີດ້ານຂ້າງຂອງຊິ້ນຂອບສີ$piece ກົງກັບຊິ້ນກາງຂອງມັນ.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'ໃສ່ຊິ້ນຂອບສີ$piece ໄປທາງຂວາ: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'ໃສ່ຊິ້ນຂອບສີ$piece ໄປທາງຊ້າຍ: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'ໝຸນຊັ້ນເທິງເພື່ອວາງຮູບສີເຫຼືອງໃຫ້ພ້ອມສຳລັບສູດຕໍ່ໄປ.';

  @override
  String get explainLblYellowCrossAlg =>
      'ເຮັດກາກະບາດເຫຼືອງດ້ວຍ F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'ໝຸນຊັ້ນເທິງໃຫ້ຊິ້ນຂອບເຫຼືອງກົງກັບຊິ້ນກາງຂອງມັນ.';

  @override
  String get explainLblYellowEdgesAlg =>
      'ປ່ຽນບ່ອນຊິ້ນຂອບເຫຼືອງດ້ວຍ R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'ວົນຊິ້ນມຸມເຫຼືອງເຂົ້າບ່ອນດ້ວຍ U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'ໝຸນຊັ້ນເທິງເພື່ອເອົາຊິ້ນມຸມເຫຼືອງຕໍ່ໄປທີ່ຍັງບໍ່ແລ້ວ ມາໄວ້ໜ້າຂວາ.';

  @override
  String get explainLblCornerTwist =>
      'ເຮັດ R\' D\' R D ຊ້ຳ ຈົນສີເຫຼືອງຫັນຂຶ້ນ. ດ້ານລຸ່ມຈະກັບເປັນປົກກະຕິເອງໃນຕອນທ້າຍ.';

  @override
  String get explainLblFinalAlign => 'ໝຸນຊັ້ນເທິງເພື່ອແກ້ລູກບາດໃຫ້ແລ້ວ.';

  @override
  String scanTitle(int size) {
    return 'ສະແກນ $size×$size';
  }

  @override
  String get scanManualInput => 'ໃສ່ສີດ້ວຍຕົນເອງ';

  @override
  String get scanUseCamera => 'ສະແກນດ້ວຍກ້ອງ';

  @override
  String scanFaceProgress(int current, int total) {
    return 'ດ້ານທີ $current ຈາກ $total';
  }

  @override
  String get faceUp => 'ດ້ານເທິງ';

  @override
  String get faceRight => 'ດ້ານຂວາ';

  @override
  String get faceFront => 'ດ້ານໜ້າ';

  @override
  String get faceDown => 'ດ້ານລຸ່ມ';

  @override
  String get faceLeft => 'ດ້ານຊ້າຍ';

  @override
  String get faceBack => 'ດ້ານຫຼັງ';

  @override
  String get scanHintFront =>
      'ຖືລູກບາດໂດຍຫັນດ້ານໃດກໍໄດ້ເຂົ້າຫາທ່ານ. ດ້ານນັ້ນແມ່ນດ້ານໜ້າ: ໃຫ້ດ້ານເກົ່າຢູ່ເທິງຕະຫຼອດການສະແກນ.';

  @override
  String get scanHintRight =>
      'ຈາກດ້ານໜ້າ, ໝຸນທັງລູກບາດໄປທາງຊ້າຍໜຶ່ງເທື່ອ ໃຫ້ດ້ານຂວາຫັນມາຫາທ່ານ.';

  @override
  String get scanHintBack => 'ຈາກດ້ານໜ້າ, ໝຸນທັງລູກບາດໄປທາງຊ້າຍສອງເທື່ອ.';

  @override
  String get scanHintLeft => 'ຈາກດ້ານໜ້າ, ໝຸນທັງລູກບາດໄປທາງຂວາໜຶ່ງເທື່ອ.';

  @override
  String get scanHintUp => 'ຈາກດ້ານໜ້າ, ອຽງດ້ານເທິງເຂົ້າຫາທ່ານ ໃຫ້ຫັນໄປຫາກ້ອງ.';

  @override
  String get scanHintDown =>
      'ຈາກດ້ານໜ້າ, ອຽງດ້ານລຸ່ມເຂົ້າຫາທ່ານ ໃຫ້ຫັນໄປຫາກ້ອງ.';

  @override
  String get scanAlignHint => 'ຈັດໃຫ້ເຕັມຕາຕະລາງ ແລ້ວຈະຖ່າຍເອງ';

  @override
  String get scanCapture => 'ຖ່າຍດ້ານນີ້';

  @override
  String get scanGlareTip =>
      'ມີແສງສະທ້ອນ: ອຽງລູກບາດໜ້ອຍໜຶ່ງ ຫຼື ຖືໂທລະສັບໄວ້ເໜືອລູກບາດເພື່ອບັງແສງຈາກເທິງ.';

  @override
  String get scanDimTip => 'ມືດເກີນໄປ: ໄປບ່ອນທີ່ແຈ້ງກວ່າ ຫຼື ເປີດໄຟສາຍ.';

  @override
  String get scanTorch => 'ໄຟສາຍ';

  @override
  String get scanGuideLabel =>
      'ຄຳແນະນຳການສະແກນ: ດ້ານທີ່ສະແກນແລ້ວຈະມີສີ. ແຕະດ້ານທີ່ສະແກນແລ້ວເພື່ອສະແກນຄືນ.';

  @override
  String get scanTapToRescan => 'ແຕະດ້ານທີ່ສະແກນແລ້ວເພື່ອສະແກນຄືນ.';

  @override
  String get scanCameraMissing => 'ບໍ່ພົບກ້ອງໃນອຸປະກອນນີ້.';

  @override
  String get scanCameraDenied =>
      'ບໍ່ໄດ້ຮັບອະນຸຍາດໃຊ້ກ້ອງ. ທ່ານຍັງໃສ່ສີດ້ວຍຕົນເອງໄດ້.';

  @override
  String get scanCameraFailed => 'ເປີດກ້ອງບໍ່ໄດ້.';

  @override
  String get scanAllGood => 'ສະຕິກເກີທຸກອັນເບິ່ງຖືກຕ້ອງ.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ມີ $count ສະຕິກເກີທີ່ເບິ່ງບໍ່ຖືກຕ້ອງ',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'ມີບາງຢ່າງບໍ່ລົງຕົວ';

  @override
  String scanIssueColors(int count) {
    return 'ແຕ່ລະສີຕ້ອງມີ $count ອັນພໍດີ.';
  }

  @override
  String get scanIssueCenters => 'ມີຊິ້ນກາງສອງຊິ້ນທີ່ມີສີດຽວກັນ.';

  @override
  String get scanIssuePieces => 'ກວດສະຕິກເກີທີ່ກະພິບ: ສີຂອງມັນເຂົ້າກັນບໍ່ໄດ້.';

  @override
  String get scanIssueTwist => 'ກວດສະຕິກເກີທີ່ກະພິບ: ຄືວ່າມີຊິ້ນມຸມໜຶ່ງບິດຢູ່.';

  @override
  String get scanIssueFlip => 'ກວດສະຕິກເກີທີ່ກະພິບ: ຄືວ່າມີຊິ້ນຂອບໜຶ່ງປີ້ນຢູ່.';

  @override
  String get scanIssueParity =>
      'ກວດສະຕິກເກີທີ່ກະພິບ: ຄືວ່າມີສອງຊິ້ນສະຫຼັບບ່ອນກັນ.';

  @override
  String get scanIssueUnavailable => 'ການກວດສີໃຊ້ບໍ່ໄດ້ໃນອຸປະກອນນີ້.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ມີ $count ສະຕິກເກີທີ່ອ່ານຍາກ: ກະລຸນາກວດເບິ່ງໜ້ອຍໜຶ່ງ.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint => 'ແຕະສະຕິກເກີເພື່ອປ່ຽນສີ · ກົດຄ້າງເພື່ອເປີດຈານສີ';

  @override
  String get scanRescanFace => 'ສະແກນດ້ານໃດໜຶ່ງຄືນ';

  @override
  String get scanCancelRescan => 'ກັບໄປທີ່ສີ';

  @override
  String get scanPaletteTitle => 'ເລືອກສີ';

  @override
  String get scanOpen3d => 'ເປີດແບບ 3D';

  @override
  String get scanRestart => 'ເລີ່ມໃໝ່';

  @override
  String get modeTimer => 'ຈັບເວລາຄວາມໄວ';

  @override
  String get modeTimerDesc =>
      'ໂຈດສະຫຼັບ, ເວລາກວດເບິ່ງ, ຄ່າສະເລ່ຍ ແລະ ສະຖິຕິທີ່ດີທີ່ສຸດ.';

  @override
  String get modeDaily => 'ສິ່ງທ້າທາຍປະຈຳວັນ';

  @override
  String get modeDailyDesc => 'ໂຈດໃໝ່ທຸກມື້. ຮັກສາສະຖິຕິຕໍ່ເນື່ອງໄວ້.';

  @override
  String get modePatterns => 'ຄັງລວດລາຍ';

  @override
  String get modePatternsDesc => 'ລາຍໝາກຮຸກ, ຊູເປີຟລິບ ແລະ ອື່ນໆ ຫຼິ້ນແບບ 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ຕໍ່ເນື່ອງ $count ມື້',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'ອະຄາເດມີ';

  @override
  String academyProgress(int done, int total) {
    return 'ຮຽນຈົບແລ້ວ $done ຈາກ $total ບົດ';
  }

  @override
  String get lessonAdvanced => 'ຂັ້ນສູງ';

  @override
  String get lessonNext => 'ຕໍ່ໄປ';

  @override
  String get lessonPrevious => 'ກ່ອນໜ້າ';

  @override
  String get lessonFinish => 'ຈົບບົດຮຽນ';

  @override
  String get lessonComplete => 'ຮຽນຈົບບົດແລ້ວ!';

  @override
  String get lessonNextLesson => 'ບົດຮຽນຕໍ່ໄປ';

  @override
  String get lessonBackToAcademy => 'ກັບໄປອະຄາເດມີ';

  @override
  String get lessonTryIt =>
      'ຮອດຜຽນທ່ານແລ້ວ: ປັດຊັ້ນທີ່ລູກສອນຊີ້ ຫຼື ແຕະ “ຕໍ່ໄປ”.';

  @override
  String get lessonLookAround => 'ລາກພື້ນຫຼັງເພື່ອເບິ່ງລູກບາດຈາກທຸກດ້ານ.';

  @override
  String holdPrompt(String top, String front) {
    return 'ຖືລູກບາດໂດຍໃຫ້ຊິ້ນກາງສີ$top ຢູ່ເທິງ ແລະ ຊິ້ນກາງສີ$front ຫັນມາຫາທ່ານ.';
  }

  @override
  String get trackBeginner => '3×3 ສຳລັບມືໃໝ່: ເທື່ອລະຊັ້ນ';

  @override
  String get trackCfop => 'ແນະນຳ CFOP';

  @override
  String get trackTwoByTwo => '2×2 ສຳລັບມືໃໝ່';

  @override
  String get trackBigCubes => 'ລູກບາດໃຫຍ່: ການຫຼຸດຮູບ ແລະ ແພຣິຕີ';

  @override
  String moveSentence(String layer, String direction) {
    return 'ໝຸນ$layer $direction';
  }

  @override
  String get moveFaceR => 'ດ້ານຂວາ';

  @override
  String get moveFaceL => 'ດ້ານຊ້າຍ';

  @override
  String get moveFaceU => 'ດ້ານເທິງ';

  @override
  String get moveFaceD => 'ດ້ານລຸ່ມ';

  @override
  String get moveFaceF => 'ດ້ານໜ້າ';

  @override
  String get moveFaceB => 'ດ້ານຫຼັງ';

  @override
  String moveLayerInner(int depth, String face) {
    return 'ຊັ້ນທີ $depth ນັບຈາກ$face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face (ເລິກ $depth ຊັ້ນ)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'ຊັ້ນທີ $near–$far ນັບຈາກ$face';
  }

  @override
  String get moveLayerMiddle => 'ຊັ້ນກາງ';

  @override
  String get moveDirUp => 'ຂຶ້ນ';

  @override
  String get moveDirDown => 'ລົງ';

  @override
  String get moveDirLeft => 'ໄປທາງຊ້າຍ';

  @override
  String get moveDirRight => 'ໄປທາງຂວາ';

  @override
  String get moveDirClockwise => 'ຕາມເຂັມໂມງ';

  @override
  String get moveDirCounter => 'ທວນເຂັມໂມງ';

  @override
  String get moveDirBackClockwise => 'ຕາມເຂັມໂມງ ເມື່ອເບິ່ງຈາກດ້ານຫຼັງ';

  @override
  String get moveDirBackCounter => 'ທວນເຂັມໂມງ ເມື່ອເບິ່ງຈາກດ້ານຫຼັງ';

  @override
  String get moveDirHalf => 'ເຄິ່ງຮອບ (ສອງເທື່ອ)';

  @override
  String get moveRotateX => 'ປີ້ນທັງລູກບາດ: ດ້ານໜ້າຂຶ້ນໄປເທິງ';

  @override
  String get moveRotateXPrime => 'ປີ້ນທັງລູກບາດ: ດ້ານໜ້າລົງໄປລຸ່ມ';

  @override
  String get moveRotateX2 => 'ປີ້ນກັບທັງລູກບາດ: ດ້ານໜ້າໄປຢູ່ຫຼັງ';

  @override
  String get moveRotateY => 'ໝຸນທັງລູກບາດ: ດ້ານໜ້າໄປທາງຊ້າຍ';

  @override
  String get moveRotateYPrime => 'ໝຸນທັງລູກບາດ: ດ້ານໜ້າໄປທາງຂວາ';

  @override
  String get moveRotateY2 => 'ໝຸນທັງລູກບາດເຄິ່ງຮອບ: ດ້ານຫຼັງມາຢູ່ໜ້າ';

  @override
  String get moveRotateZ => 'ກິ້ງທັງລູກບາດຕາມເຂັມໂມງ: ດ້ານເທິງໄປທາງຂວາ';

  @override
  String get moveRotateZPrime => 'ກິ້ງທັງລູກບາດທວນເຂັມໂມງ: ດ້ານເທິງໄປທາງຊ້າຍ';

  @override
  String get moveRotateZ2 => 'ກິ້ງທັງລູກບາດໃຫ້ຫົວລົງລຸ່ມ: ດ້ານເທິງໄປຢູ່ລຸ່ມ';

  @override
  String get phaseReductionCenters => 'ຊິ້ນກາງ';

  @override
  String get phaseReductionEdges => 'ຈັບຄູ່ຊິ້ນຂອບ';

  @override
  String get phaseReductionEdgeParity => 'ແພຣິຕີຂອງຊິ້ນຂອບ';

  @override
  String get phaseReductionOllParity => 'ແພຣິຕີ OLL';

  @override
  String get phaseReductionPllParity => 'ແພຣິຕີ PLL';

  @override
  String get explainReductionCenterBlock =>
      'ການໝຸນຊັ້ນໃນທີ່ພາຊິ້ນກາງຫຼາຍຊິ້ນກັບບ່ອນພ້ອມກັນ.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'ເອົາຊິ້ນກາງສີ$piece ໄປດ້ານຂອງມັນດ້ວຍການວົນ 3 ຊິ້ນ ທີ່ບໍ່ກະທົບຊິ້ນກາງທີ່ແລ້ວແລ້ວ.';
  }

  @override
  String get explainReductionParityCenters =>
      'ຈັດຊິ້ນກາງທີ່ຖືກການໝຸນແກ້ແພຣິຕີຍ້າຍໄປ ໃຫ້ກັບຄືນ.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'ຮວມຊິ້ນຂອບສີ$piece ດ້ວຍການວົນ 3 ຊິ້ນ; ຊິ້ນກາງຍັງຮຽບຮ້ອຍຄືເກົ່າ.';
  }

  @override
  String get explainReductionEdgeParity =>
      'ຊິ້ນຂອບສຸດທ້າຍຈັບຄູ່ດ້ວຍການວົນ 3 ຊິ້ນຢ່າງດຽວບໍ່ໄດ້ (ແພຣິຕີຂອງຊິ້ນຂອບ). ການໝຸນຊັ້ນໃນໜຶ່ງເທື່ອຈະແກ້ໄດ້.';

  @override
  String get explainReductionOllParity =>
      'ແພຣິຕີ OLL: ມີຊິ້ນຂອບໜຶ່ງປີ້ນຢູ່ ເຊິ່ງເກີດບໍ່ໄດ້ໃນ 3×3. ສູດນີ້ຈະປີ້ນມັນກັບ.';

  @override
  String get explainReductionPllParity =>
      'ແພຣິຕີ PLL: ມີຊິ້ນຂອບສອງຊິ້ນສະຫຼັບບ່ອນກັນ ເຊິ່ງເປັນໄປບໍ່ໄດ້ໃນ 3×3. ສູດນີ້ຈະປ່ຽນພວກມັນກັບຄືນ.';

  @override
  String get patternsTitle => 'ຄັງລວດລາຍ';

  @override
  String get patternsHint => 'ແຕະລວດລາຍເພື່ອເບິ່ງ ແລ້ວເຮັດຕາມໃນລູກບາດຂອງທ່ານ.';

  @override
  String get patternCheckerboard => 'ຕາໝາກຮຸກ';

  @override
  String get patternCubeInCube => 'ລູກບາດໃນລູກບາດ';

  @override
  String get patternSuperflip => 'ຊູເປີຟລິບ';

  @override
  String get patternDots => 'ຈຸດ';

  @override
  String get patternCross => 'ກາກະບາດ';

  @override
  String get patternPython => 'ງູເຫຼືອມ';

  @override
  String get phasePattern => 'ສ້າງລວດລາຍ';

  @override
  String get explainPatternStep =>
      'ເຮັດຕາມແຕ່ລະທ່າໃນລູກບາດຂອງທ່ານ. ແຕະ “ແກ້” ເພື່ອໃຫ້ກັບເປັນປົກກະຕິ.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'ຈັບເວລາຄວາມໄວ';

  @override
  String get timerHoldToStart => 'ກົດຄ້າງ ແລ້ວປ່ອຍເພື່ອເລີ່ມ';

  @override
  String get timerReleaseToStart => 'ປ່ອຍເພື່ອເລີ່ມ';

  @override
  String get timerTapToStop => 'ແຕະບ່ອນໃດກໍໄດ້ເພື່ອຢຸດ';

  @override
  String get timerInspectionToggle => 'ກວດເບິ່ງ 15 ວິນາທີ';

  @override
  String get timerLoadingScramble => 'ກຳລັງສ້າງໂຈດສະຫຼັບ…';

  @override
  String get timerPb => 'ດີທີ່ສຸດ';

  @override
  String get timerSolves => 'ຈຳນວນເທື່ອ';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'ລຶບ';

  @override
  String get timerHistory => 'ປະຫວັດ';

  @override
  String get timerNoSolves => 'ຍັງບໍ່ມີເວລາບັນທຶກ. ສະຫຼັບລູກບາດ ແລ້ວເລີ່ມເລີຍ!';

  @override
  String get timerNewPb => 'ສະຖິຕິໃໝ່ທີ່ດີທີ່ສຸດຂອງທ່ານ!';

  @override
  String get timerClearHistory => 'ລ້າງປະຫວັດ';

  @override
  String get timerScrambleHint =>
      'ຖືໃຫ້ສີຂາວຢູ່ເທິງ ສີຂຽວຢູ່ໜ້າ ແລ້ວສະຫຼັບຕາມນີ້:';

  @override
  String get dailyTitle => 'ສິ່ງທ້າທາຍປະຈຳວັນ';

  @override
  String dailyFor(String date) {
    return 'ສິ່ງທ້າທາຍຂອງວັນທີ $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'ຕໍ່ເນື່ອງດົນທີ່ສຸດ: $count';
  }

  @override
  String get dailyDone => 'ມື້ນີ້ແລ້ວແລ້ວ! ມື້ອື່ນກັບມາໃໝ່ເດີ.';

  @override
  String get dailyNotDone => 'ແກ້ໂຈດຂອງມື້ນີ້ເພື່ອຮັກສາສະຖິຕິຕໍ່ເນື່ອງ.';

  @override
  String get dailySolveVirtual => 'ແກ້ໃນລູກບາດ 3D';

  @override
  String get dailyTimeIt => 'ຈັບເວລາກັບລູກບາດຂອງທ່ານ';

  @override
  String get dailyHint => 'ຄຳໃບ້';

  @override
  String dailyHintText(String moves) {
    return 'ເລີ່ມຈາກກາກະບາດຂາວ: $moves';
  }

  @override
  String get dailyHintFailed => 'ຕອນນີ້ຍັງບໍ່ມີຄຳໃບ້.';

  @override
  String get lessonBasics => 'ຮູ້ຈັກລູກບາດ';

  @override
  String get lessonBasicsDesc => 'ຊິ້ນສ່ວນ, ດ້ານ ແລະ ຊື່ທ່າໝຸນ.';

  @override
  String get stepBasicsPieces => 'ຊິ້ນສ່ວນສາມແບບ';

  @override
  String get stepBasicsPiecesBody =>
      'ຊິ້ນກາງບໍ່ເຄີຍຍ້າຍບ່ອນ ແລະ ເປັນຕົວກຳນົດສີຂອງແຕ່ລະດ້ານ. ຊິ້ນຂອບມີສອງສີ, ຊິ້ນມຸມມີສາມສີ. ການແກ້ລູກບາດແມ່ນການຍ້າຍຊິ້ນຂອບ ແລະ ຊິ້ນມຸມທຸກຊິ້ນໄປຢູ່ຂ້າງຊິ້ນກາງທີ່ມີສີກົງກັນ.';

  @override
  String get stepBasicsFaces => 'ຕົວອັກສອນຂອງຫົກດ້ານ';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F ແລະ B ແມ່ນດ້ານຂວາ, ຊ້າຍ, ເທິງ, ລຸ່ມ, ໜ້າ ແລະ ຫຼັງ. ຕົວອັກສອນດ່ຽວໝາຍເຖິງໝຸນຕາມເຂັມໂມງໜຶ່ງສ່ວນສີ່ຮອບ ຄືກັບເບິ່ງກົງໄປທີ່ດ້ານນັ້ນ.';

  @override
  String get stepBasicsPrime => 'ໄພຣມ໌ ແລະ ການໝຸນສອງເທື່ອ';

  @override
  String get stepBasicsPrimeBody =>
      'ເຄື່ອງໝາຍຂີດເທິງ (R\') ແມ່ນໝຸນກັບທາງ ຄືທວນເຂັມໂມງ. ເລກ 2 (U2) ແມ່ນໝຸນເຄິ່ງຮອບ: ໜຶ່ງສ່ວນສີ່ຮອບສອງເທື່ອ.';

  @override
  String get stepCrossGoal => 'ເປົ້າໝາຍ';

  @override
  String get stepCrossGoalBody =>
      'ຖືໃຫ້ສີເຫຼືອງຢູ່ເທິງ ແລະ ສີຂຽວຫັນມາຫາທ່ານ. ທຳອິດ ຮວມຊິ້ນຂອບຂາວທັງສີ່ໄວ້ອ້ອມຊິ້ນກາງສີເຫຼືອງ ໃຫ້ສີຂາວຫັນຂຶ້ນ ຄືກີບດອກໄມ້. ຈາກນັ້ນເອົາແຕ່ລະຊິ້ນລົງໄປຫາຊິ້ນກາງສີຂາວ ໂດຍໃຫ້ສີດ້ານຂ້າງກົງກັບຊິ້ນກາງທີ່ຢູ່ຂ້າງກັນ.';

  @override
  String get stepCrossTop => 'ຊິ້ນຂອບຢູ່ຊັ້ນເທິງ';

  @override
  String get stepCrossTopBody =>
      'ຊິ້ນຂອບຂາວທີ່ຢູ່ຊັ້ນເທິງ ແລະ ສີຂາວຫັນຂຶ້ນ ແມ່ນກີບເດຊີ. ໝຸນຊັ້ນເທິງຈົນສີດ້ານຂ້າງຂອງມັນຢູ່ເໜືອຊິ້ນກາງສີດຽວກັນພໍດີ ແລ້ວໝຸນດ້ານນັ້ນສອງເທື່ອ (180°) ເພື່ອເອົາລົງໄປຫາຊິ້ນກາງສີຂາວ.';

  @override
  String get stepCrossMiddle => 'ຊິ້ນຂອບຢູ່ຊັ້ນກາງ';

  @override
  String get stepCrossMiddleBody =>
      'ຊິ້ນຂອບທີ່ຄາຢູ່ຊັ້ນກາງຕ້ອງຂຶ້ນເທິງກ່ອນ: ໝຸນດ້ານຂອງມັນຂຶ້ນ, ໝຸນຊັ້ນເທິງຫຼົບໄປ ແລ້ວໝຸນດ້ານນັ້ນກັບ ເພື່ອໃຫ້ຊິ້ນທີ່ວາງແລ້ວຢູ່ບ່ອນເກົ່າ. ຕອນນີ້ມັນເປັນກີບຢູ່ຊັ້ນເທິງແລ້ວ: ຈັດໃຫ້ກົງ ແລະ ໝຸນດ້ານນັ້ນສອງເທື່ອ.';

  @override
  String get stepCornersInsert => 'ເໜືອຊ່ອງຂອງມັນ';

  @override
  String get stepCornersInsertBody =>
      'ໝຸນຊັ້ນເທິງຈົນຊິ້ນມຸມຂາວຢູ່ເໜືອຊ່ອງຂອງມັນພໍດີ ລະຫວ່າງຊິ້ນກາງສອງຊິ້ນທີ່ກົງກັບສີດ້ານຂ້າງ. ຢູ່ນີ້ໝຸນຊັ້ນເທິງເທື່ອດຽວແລ້ວເຮັດ R U\' R\' ກໍພໍ: U ພາຊິ້ນມຸມມາເໜືອຊ່ອງ ແລະ R U\' R\' ສອດມັນເຂົ້າໄປ ໂດຍສີຂາວຫັນລົງ.';

  @override
  String get stepCornersRepeat => 'ສີຂາວຫັນຂຶ້ນ';

  @override
  String get stepCornersRepeatBody =>
      'ໃຫ້ຊ່ອງຢູ່ໜ້າຂວາ ແລ້ວເຮັດ R U R\' U\' ຊ້ຳ ຈົນສີຂາວຫັນລົງ: ໜຶ່ງເທື່ອຖ້າສີຂາວຫັນຂວາ, ສາມເທື່ອຖ້າຫັນຂຶ້ນ, ຫ້າເທື່ອຖ້າຫັນມາຫາທ່ານ. ລະຫວ່າງນັ້ນຊັ້ນເທິງຈະເບິ່ງຫຍຸ້ງ ແຕ່ມັນຈະເຂົ້າບ່ອນເອງ.';

  @override
  String get stepMiddleRight => 'ໃສ່ຊິ້ນຂອບໄປທາງຂວາ';

  @override
  String get stepMiddleRightBody =>
      'ຫາຊິ້ນຂອບຊັ້ນເທິງທີ່ບໍ່ມີສີເຫຼືອງ. ໝຸນຊັ້ນເທິງຈົນສີດ້ານໜ້າກົງກັບຊິ້ນກາງທີ່ຫັນມາຫາທ່ານ. ຖ້າສີດ້ານເທິງກົງກັບຊິ້ນກາງດ້ານຂວາ ໃຫ້ສົ່ງໄປທາງຂວາ: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'ໃສ່ຊິ້ນຂອບໄປທາງຊ້າຍ';

  @override
  String get stepMiddleLeftBody =>
      'ຖ້າສີດ້ານເທິງກົງກັບຊິ້ນກາງດ້ານຊ້າຍແທນ ໃຫ້ໃຊ້ທ່າກັບດ້ານ: U\' L\' U L U F U\' F\'. ຊັ້ນສີຂາວຈະກັບມາຄົບທຸກເທື່ອ.';

  @override
  String get stepYellowCross => 'ສູດດຽວ';

  @override
  String get stepYellowCrossBody =>
      'ເບິ່ງສະເພາະຊິ້ນຂອບເຫຼືອງຢູ່ດ້ານເທິງ. ຖືໃຫ້ຮູບ L ຢູ່ຫຼັງຊ້າຍ ແລະ ເສັ້ນຊື່ວາງຈາກຊ້າຍໄປຂວາ ແລ້ວເຮັດ F R U R\' U\' F\'. ເສັ້ນຊື່ເຮັດໜຶ່ງເທື່ອ, ຮູບ L ສອງເທື່ອ, ຈຸດບໍ່ເກີນສາມເທື່ອ.';

  @override
  String get stepYellowEdges => 'ຈັດຊິ້ນຂອບໃຫ້ກົງ';

  @override
  String get stepYellowEdgesBody =>
      'ໝຸນຊັ້ນເທິງຈົນຊິ້ນຂອບສອງຊິ້ນກົງກັບຊິ້ນກາງດ້ານຂ້າງ. ເມື່ອຊິ້ນໜຶ່ງຢູ່ຫຼັງ ແລະ ອີກຊິ້ນຢູ່ຂວາ, R U R\' U R U2 R\' U ຈະປ່ຽນບ່ອນຊິ້ນຂອບໜ້າກັບຊ້າຍ.';

  @override
  String get stepPlaceCorners => 'ວົນໜຶ່ງເທື່ອ';

  @override
  String get stepPlaceCornersBody =>
      'ຊິ້ນມຸມຖືວ່າຢູ່ຖືກບ່ອນເມື່ອສີຂອງມັນກົງກັບຊິ້ນກາງສາມຊິ້ນອ້ອມຂ້າງ ເຖິງວ່າຈະບິດຢູ່. ໃຫ້ຊິ້ນມຸມທີ່ຖືກບ່ອນຢູ່ໜ້າຂວາ: U R U\' L\' U R\' U\' L ຈະວົນອີກສາມຊິ້ນ. ເຮັດຊ້ຳຈົນຄົບທັງສີ່.';

  @override
  String get stepTwistCorners => 'ຊິ້ນມຸມບິດສອງຊິ້ນ';

  @override
  String get stepTwistCornersBody =>
      'ໃຫ້ຊິ້ນມຸມທີ່ຍັງບໍ່ແລ້ວຢູ່ໜ້າຂວາ, ເຮັດ R\' D\' R D ຊ້ຳເທື່ອລະຄູ່ ຈົນສີເຫຼືອງຢູ່ເທິງ ແລ້ວໝຸນສະເພາະຊັ້ນເທິງເພື່ອເອົາຊິ້ນຕໍ່ໄປມາ. ດ້ານລຸ່ມຈະເບິ່ງຄືເສຍຈົນຮອດຊິ້ນມຸມສຸດທ້າຍ: ເຮັດຕໍ່ໄປ.';

  @override
  String get lessonCfopIntro => 'CFOP ແມ່ນຫຍັງ?';

  @override
  String get lessonCfopIntroDesc => 'ກາກະບາດ, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'ສີ່ຂັ້ນຕອນ';

  @override
  String get stepCfopOverviewBody =>
      'ນັກແກ້ລູກບາດໄວເລີ່ມຈາກກາກະບາດ, ຈາກນັ້ນຈັບຄູ່ຊິ້ນມຸມຊັ້ນທຳອິດກັບຊິ້ນຂອບຊັ້ນກາງ (F2L), ຈັດທິດຊັ້ນສຸດທ້າຍ (OLL) ແລະ ປິດທ້າຍດ້ວຍການຈັດບ່ອນ (PLL).';

  @override
  String get stepCfopCross => 'ວາງແຜນກາກະບາດສາມທ່າ';

  @override
  String get stepCfopCrossTwo => 'ວາງແຜນກາກະບາດສອງທ່າ';

  @override
  String get stepCfopCrossBody =>
      'ໃນ CFOP ເຮົາວາງແຜນກາກະບາດຕັ້ງແຕ່ຕອນກວດເບິ່ງ ແລ້ວເຮັດໄວ້ດ້ານລຸ່ມໃນປະມານແປດທ່າ.';

  @override
  String get lessonF2l => 'ພື້ນຖານ F2L';

  @override
  String get lessonF2lDesc => 'ຈັບຄູ່ຊິ້ນມຸມກັບຊິ້ນຂອບຂອງມັນ.';

  @override
  String get stepF2lRight => 'ໃສ່ເປັນຄູ່';

  @override
  String get stepF2lRightBody =>
      'ເມື່ອຊິ້ນມຸມກັບຊິ້ນຂອບຂອງມັນຢູ່ຕິດກັນຊັ້ນເທິງ ໃຫ້ພາມາເໜືອຊ່ອງ ແລ້ວໃສ່ລົງພ້ອມກັນ.';

  @override
  String get stepF2lLeft => 'ຄູ່ເບື້ອງມືຊ້າຍ';

  @override
  String get stepF2lLeftBody =>
      'ກໍລະນີດຽວກັນຢູ່ອີກເບື້ອງແມ່ນທ່າກັບດ້ານ U\' L\' U L. ການໝຸນທັງລູກບາດ (y) ຊ່ວຍໃຫ້ທ່ານໃຊ້ມືເບື້ອງທີ່ຖະໜັດກວ່າໄດ້.';

  @override
  String get lessonOll => 'OLL ສອງຂັ້ນ';

  @override
  String get lessonOllDesc => 'ເຮັດດ້ານເທິງໃຫ້ເປັນສີເຫຼືອງ.';

  @override
  String get stepOllSune => 'ຊິ້ນມຸມເຫຼືອງຫັນຂຶ້ນໜຶ່ງຊິ້ນ';

  @override
  String get stepOllSuneBody =>
      'ເມື່ອມີຊິ້ນມຸມເຫຼືອງຫັນຂຶ້ນໜຶ່ງຊິ້ນຢູ່ໜ້າຊ້າຍ, Sune (R U R\' U R U2 R\') ຈະຈັດທິດອີກສາມຊິ້ນທີ່ເຫຼືອ. ກໍລະນີອື່ນສ່ວນໃຫຍ່ກໍໃຊ້ Sune ແລະ ທ່າກັບດ້ານຂອງມັນ.';

  @override
  String get lessonPll => 'PLL ສອງຂັ້ນ';

  @override
  String get lessonPllDesc => 'ແກ້ລູກບາດໃຫ້ແລ້ວ.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm ປ່ຽນບ່ອນຊິ້ນມຸມສອງຊິ້ນ ແລະ ຊິ້ນຂອບສອງຊິ້ນ. ໃຊ້ມັນຈັດບ່ອນຊິ້ນມຸມ: ຖືໃຫ້ຊິ້ນມຸມສອງຊິ້ນທີ່ຕ້ອງປ່ຽນບ່ອນຢູ່ທາງຂວາ.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'ເມື່ອຊິ້ນມຸມແລ້ວ, U-perm ຈະວົນຊິ້ນຂອບສາມຊິ້ນ. ໃຫ້ດ້ານທີ່ແລ້ວແລ້ວຢູ່ດ້ານຫຼັງ.';

  @override
  String get lessonTwoFirst => 'ເຮັດດ້ານຂາວ';

  @override
  String get lessonTwoFirstDesc => 'ເຮັດໜຶ່ງດ້ານໂດຍໃຫ້ຊິ້ນມຸມສີກົງກັນ.';

  @override
  String get stepTwoIntro => 'ມີແຕ່ຊິ້ນມຸມ';

  @override
  String get stepTwoIntroBody =>
      '2×2 ມີແຕ່ຊິ້ນມຸມແປດຊິ້ນ: ບໍ່ມີຊິ້ນຂອບ, ບໍ່ມີຊິ້ນກາງ. ເຮັດຊັ້ນຂາວໄວ້ດ້ານລຸ່ມໃຫ້ສີດ້ານຂ້າງທີ່ຢູ່ຕິດກັນກົງກັນ ແລ້ວຈົບດ້ວຍເສັ້ນທາງດຽວ: Sune ໃຫ້ດ້ານເທິງເປັນສີເຫຼືອງ ແລ້ວຕໍ່ດ້ວຍ T-perm ຫຼື Y-perm.';

  @override
  String get lessonTwoOll => 'ເຮັດດ້ານເທິງໃຫ້ເຫຼືອງ';

  @override
  String get lessonTwoOllDesc =>
      'ປີ້ນລູກບາດ ແລ້ວໃຊ້ທ່າມ່ວນໆທ່າດຽວ ຈົນດ້ານເທິງເຫຼືອງໝົດ.';

  @override
  String get lessonTwoPbl => 'ປ່ຽນບ່ອນຊິ້ນມຸມສຸດທ້າຍ';

  @override
  String get lessonTwoPblDesc => 'ທ່າປ່ຽນບ່ອນທ່າດຽວກໍແກ້ທັງລູກບາດໄດ້ແລ້ວ.';

  @override
  String get stepTwoAdjacent => 'ປ່ຽນບ່ອນແບບຕິດກັນ';

  @override
  String get stepTwoAdjacentBody =>
      'ໄຟໜ້າແມ່ນສະຕິກເກີດ້ານເທິງສີດຽວກັນສອງອັນຢູ່ດ້ານໜຶ່ງ. ໝຸນຊັ້ນເທິງຈົນໄຟໜ້າຢູ່ທາງຊ້າຍ ເພື່ອໃຫ້ຊິ້ນມຸມສອງຊິ້ນທີ່ຕ້ອງປ່ຽນບ່ອນຢູ່ທາງຂວາ ແລ້ວເຮັດ T-perm.';

  @override
  String get stepTwoDiagonal => 'ປ່ຽນບ່ອນແບບຂວາງແຈ';

  @override
  String get stepTwoDiagonalBody =>
      'ຖ້າບໍ່ມີໄຟໜ້າເລີຍ ແປວ່າຊິ້ນມຸມຂວາງແຈສອງຊິ້ນຕ້ອງປ່ຽນບ່ອນກັນ: ເຮັດ Y-perm ຈາກດ້ານໃດກໍໄດ້ ແລ້ວໝຸນຊັ້ນເທິງໃຫ້ກົງກັນໝົດ.';

  @override
  String get lessonBigIntro => 'ຊິ້ນສ່ວນຂອງລູກບາດໃຫຍ່';

  @override
  String get lessonBigIntroDesc => 'ຊິ້ນກາງ, ປີກ ແລະ ຊັ້ນໃນ.';

  @override
  String get stepBigPieces => 'ບໍ່ມີຊິ້ນກາງທີ່ຢູ່ກັບທີ່';

  @override
  String get stepBigPiecesBody =>
      'ໃນ 4×4 ແຕ່ລະດ້ານມີຊິ້ນກາງສີ່ຊິ້ນທີ່ຍ້າຍບ່ອນໄດ້ ແລະ ຊິ້ນຂອບແຕ່ລະອັນປະກອບດ້ວຍສອງປີກ. ບໍ່ມີຊິ້ນກາງໃດຢູ່ກັບທີ່ ຈຶ່ງຕ້ອງເບິ່ງລຳດັບສີຈາກຊິ້ນມຸມ: ຂາວກົງຂ້າມເຫຼືອງ, ຟ້າກົງຂ້າມຂຽວ, ແດງກົງຂ້າມສົ້ມ.';

  @override
  String get stepBigSlices => 'ການໝຸນກວ້າງ ແລະ ໝຸນຊັ້ນໃນ';

  @override
  String get stepSlicesInner => 'ໝຸນຊັ້ນໃນຂອງສອງດ້ານ';

  @override
  String get stepBigSlicesBody =>
      'Rw ໝຸນສອງຊັ້ນທາງຂວາພ້ອມກັນ. 2R ໝຸນສະເພາະຊັ້ນທີສອງນັບຈາກຂວາ. ທ່າເຫຼົ່ານີ້ຍ້າຍຊິ້ນກາງ ແລະ ປີກ.';

  @override
  String get lessonBigCenters => 'ຊິ້ນກາງ';

  @override
  String get lessonBigCentersDesc => 'ຮວມກຸ່ມຊິ້ນກາງ.';

  @override
  String get stepBigCenterCycle => 'ວົນຊິ້ນກາງ 3 ຊິ້ນ';

  @override
  String get stepBigCenterCycleBody =>
      'ຄອມມິວເທເຕີນີ້ຍ້າຍຊິ້ນກາງສາມຊິ້ນພໍດີ ແລະ ບໍ່ກະທົບສ່ວນອື່ນ, ຊິ້ນກາງທີ່ແລ້ວແລ້ວຈຶ່ງຍັງຮຽບຮ້ອຍ. ໃຊ້ມັນເມື່ອມີຊິ້ນຫຼົງໜຶ່ງຊິ້ນທີ່ເຂົ້າແຖບບໍ່ໄດ້.';

  @override
  String get lessonBigEdges => 'ຈັບຄູ່ຊິ້ນຂອບ';

  @override
  String get lessonBigEdgesDesc => 'ຮວມປີກໃຫ້ເປັນຊິ້ນຂອບເຕັມ.';

  @override
  String get lessonBigSolve => 'ແກ້ 4×4 ແບບ 3×3';

  @override
  String get lessonBigSolveDesc => 'ເຮັດໃຫ້ແລ້ວເທື່ອລະຊັ້ນຄື 3×3.';

  @override
  String get introGoalBigSolve =>
      'ແກ້ 4×4 ທີ່ຫຼຸດຮູບແລ້ວຄື 3×3 ເທື່ອລະຊັ້ນ ໂດຍໝຸນສະເພາະຊັ້ນນອກ.';

  @override
  String get introHowBigSolve =>
      'ແຕ່ນີ້ໄປໝຸນສະເພາະຊັ້ນນອກ ບໍ່ດັ່ງນັ້ນຊິ້ນຂອບທີ່ຈັບຄູ່ໄວ້ຈະແຍກອອກຈາກກັນ.\nກາກະບາດຂາວ ແລະ ຊິ້ນມຸມ, ຊັ້ນກາງ, ແລ້ວຕໍ່ດ້ວຍຊັ້ນເຫຼືອງ.\nຕອນທ້າຍມີຊິ້ນຂອບໜຶ່ງປີ້ນ ຫຼື ສອງຊິ້ນສະຫຼັບບ່ອນກັນບໍ? ນັ້ນແມ່ນແພຣິຕີ: ບົດຮຽນຕໍ່ໄປຈະແກ້ໃຫ້.';

  @override
  String get introHoldBigSolve =>
      'ສີຂອງຊັ້ນທຳອິດຢູ່ດ້ານລຸ່ມ ຄືກັບ 3×3 ທຸກຢ່າງ; ຊິ້ນມຸມທີ່ຈະໃສ່ຢູ່ໜ້າຂວາ.';

  @override
  String get introWhyBigSolve =>
      'ການໝຸນຊັ້ນໃນຈະເຮັດໃຫ້ຊິ້ນກາງ ແລະ ຊິ້ນຂອບແຍກກັນອີກ; ການໝຸນຊັ້ນນອກຍ້າຍແຕ່ລະບລັອກຄືກັບເປັນຊິ້ນດຽວຂອງ 3×3.';

  @override
  String get stepBigAsThree => 'ຕອນນີ້ມັນແມ່ນ 3×3 ແລ້ວ';

  @override
  String get stepBigAsThreeBody =>
      'ເມື່ອຊິ້ນກາງ ແລະ ຊິ້ນຂອບແລ້ວ, 4×4 ຈະຄືກັບ 3×3 ຂະໜາດໃຫຍ່. ໝຸນສະເພາະຊັ້ນນອກ ແລະ ໄປເທື່ອລະຊັ້ນ: ກາກະບາດຂາວ ແລະ ຊິ້ນມຸມ, ຊັ້ນກາງ, ແລ້ວຕໍ່ດ້ວຍຊັ້ນເຫຼືອງ. 4×4 ບໍ່ມີຊິ້ນກາງທີ່ຢູ່ກັບທີ່: ບລັອກຊິ້ນກາງ 2×2 ທີ່ທ່ານເຮັດໄວ້ບອກສີຂອງແຕ່ລະດ້ານ.';

  @override
  String get stepBigEdgePair => 'ຈັບຄູ່ ແລ້ວຄືນບ່ອນ';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' ຈັດສອງປີກທີ່ກົງກັນໃຫ້ຢູ່ແນວດຽວກັນ, R U R\' F R\' F\' R ເອົາຊິ້ນຂອບທີ່ຍັງບໍ່ໄດ້ຈັບຄູ່ເຂົ້າມາແທນ ແລະ Uw ພາຊິ້ນກາງກັບບ່ອນ. ເປີດຊັ້ນໃດໄວ້ ຕ້ອງປິດຊັ້ນນັ້ນສະເໝີ.';

  @override
  String get lessonBigParity => 'ແພຣິຕີ';

  @override
  String get lessonBigParityDesc => 'ແພຣິຕີ OLL ແລະ PLL ໃນລູກບາດຂະໜາດເລກຄູ່.';

  @override
  String get stepBigOllParity => 'ແພຣິຕີ OLL';

  @override
  String get stepBigOllParityBody =>
      'ຊິ້ນຂອບປີ້ນພຽງຊິ້ນດຽວເກີດບໍ່ໄດ້ໃນ 3×3: ນີ້ແມ່ນແພຣິຕີ OLL ບໍ່ແມ່ນຄວາມຜິດພາດ. ໃຫ້ມັນຢູ່ດ້ານໜ້າຂອງຊັ້ນເທິງ ແລ້ວເຮັດສູດຍາວ. ສູດນີ້ຍັງປ່ຽນບ່ອນຊິ້ນຂອບເທິງຊ້າຍກັບຂວາ ແລະ ຊິ້ນມຸມສອງຊິ້ນນຳ; ຂັ້ນຕອນທ້າຍຂອງ 3×3 ຈະແກ້ໃຫ້.';

  @override
  String get stepBigPllParity => 'ແພຣິຕີ PLL';

  @override
  String get stepBigPllParityBody =>
      'ຕອນທ້າຍມີຊິ້ນຂອບສອງຊິ້ນສະຫຼັບບ່ອນກັນ ແລະ ບໍ່ມີສູດ 3×3 ໃດໃຊ້ໄດ້ບໍ? ນັ້ນແມ່ນແພຣິຕີ PLL. ຖືໃຫ້ພວກມັນຢູ່ດ້ານໜ້າ ແລະ ດ້ານຫຼັງຂອງຊັ້ນເທິງ: 2R2 U2 2R2 Uw2 2R2 2U2 ຈະປ່ຽນບ່ອນພວກມັນ.';

  @override
  String get introGoalHeading => 'ເປົ້າໝາຍແມ່ນຫຍັງ?';

  @override
  String get introHowHeading => 'ເຮັດແນວໃດ?';

  @override
  String get introHoldHeading => 'ວິທີຖື';

  @override
  String get introWhyHeading => 'ເປັນຫຍັງຈຶ່ງໄດ້ຜົນ';

  @override
  String get introStart => 'ເຂົ້າໃຈແລ້ວ, ເລີ່ມເທື່ອລະຂັ້ນ';

  @override
  String get introDontShowAgain => 'ບໍ່ຕ້ອງສະແດງອັດຕະໂນມັດອີກ';

  @override
  String get introShowGoal => 'ສະແດງເປົ້າໝາຍ';

  @override
  String get introStateStart => 'ຈຸດເລີ່ມ';

  @override
  String get introStateGoal => 'ເປົ້າໝາຍ';

  @override
  String get introPlayMorph => 'ຫຼິ້ນຈາກຈຸດເລີ່ມຮອດເປົ້າໝາຍ';

  @override
  String get introGoalBasics =>
      'ຮຽນຮູ້ວິທີອ່ານລູກບາດ: ຊິ້ນສ່ວນ, ຫົກດ້ານ ແລະ ຕົວອັກສອນທີ່ບອກທ່າໝຸນ.';

  @override
  String get introGoalCross =>
      'ເຮັດເຄື່ອງໝາຍບວກສີຂາວໄວ້ດ້ານລຸ່ມ ໂດຍໃຫ້ຊິ້ນຂອບຂາວທຸກຊິ້ນກົງກັບສີຂອງຊິ້ນກາງທີ່ຢູ່ຂ້າງກັນນຳ.';

  @override
  String get introGoalCorners =>
      'ໃສ່ຊິ້ນມຸມຂາວທັງສີ່ ເພື່ອໃຫ້ຊັ້ນທຳອິດແລ້ວທັງຊັ້ນ: ດ້ານຂາວພ້ອມສີດ້ານຂ້າງທີ່ກົງກັນ.';

  @override
  String get introGoalMiddle =>
      'ວາງຊິ້ນຂອບຊັ້ນກາງທັງສີ່ ເພື່ອໃຫ້ສອງຊັ້ນທຳອິດແລ້ວ.';

  @override
  String get introGoalYellowCross =>
      'ເຮັດເຄື່ອງໝາຍບວກສີເຫຼືອງໄວ້ດ້ານເທິງ; ສີດ້ານຂ້າງຍັງບໍ່ຕ້ອງກົງກັນກໍໄດ້.';

  @override
  String get introGoalYellowEdges =>
      'ຈັດຊິ້ນຂອບຂອງກາກະບາດເຫຼືອງທຸກຊິ້ນໃຫ້ກົງກັບສີຂອງຊິ້ນກາງດ້ານຂ້າງ.';

  @override
  String get introGoalYellowCorners =>
      'ຍ້າຍຊິ້ນມຸມເຫຼືອງທຸກຊິ້ນໄປບ່ອນຂອງມັນ ເຖິງວ່າຈະຍັງບິດຢູ່ກໍຕາມ.';

  @override
  String get introGoalTwistCorners =>
      'ບິດຊິ້ນມຸມເຫຼືອງໃຫ້ຖືກທິດ ເພື່ອໃຫ້ທັງລູກບາດແລ້ວ.';

  @override
  String get introGoalCfopIntro =>
      'ເບິ່ງແຜນການແກ້ໄວ: ກາກະບາດ, ສອງຊັ້ນທຳອິດ, ແລ້ວຊັ້ນສຸດທ້າຍໃນສອງຂັ້ນ.';

  @override
  String get introGoalF2l =>
      'ໃສ່ຊິ້ນມຸມຂາວແຕ່ລະຊິ້ນພ້ອມກັບຊິ້ນຂອບຊັ້ນກາງຂອງມັນ ໃຫ້ສອງຊັ້ນແລ້ວພ້ອມກັນ.';

  @override
  String get introGoalOll => 'ເຮັດດ້ານເທິງໃຫ້ເຫຼືອງທັງດ້ານດ້ວຍໜຶ່ງ ຫຼື ສອງສູດ.';

  @override
  String get introGoalPll =>
      'ຍ້າຍຊິ້ນສ່ວນຊັ້ນສຸດທ້າຍເຂົ້າບ່ອນ ເພື່ອແກ້ລູກບາດໃຫ້ແລ້ວ.';

  @override
  String get introGoalTwoFirst => 'ເຮັດຊັ້ນຂາວໃຫ້ຄົບໜຶ່ງຊັ້ນໃນ 2×2.';

  @override
  String get introGoalTwoOll => 'ເຮັດດ້ານເທິງຂອງ 2×2 ໃຫ້ເຫຼືອງໝົດ.';

  @override
  String get introGoalTwoPbl =>
      'ພາຊິ້ນມຸມສຸດທ້າຍເຂົ້າບ່ອນດ້ວຍ T-perm ຫຼື Y-perm ໜຶ່ງເທື່ອ ແລ້ວຈັດຊັ້ນເທິງໃຫ້ກົງເພື່ອແກ້ 2×2.';

  @override
  String get introGoalBigIntro =>
      'ຮູ້ຈັກ 4×4: ຊິ້ນກາງ, ຄູ່ຊິ້ນຂອບ, ຊິ້ນມຸມ ແລະ ທ່າທີ່ໃຊ້ໝຸນພວກມັນ.';

  @override
  String get introGoalBigCenters =>
      'ຮວມຊິ້ນກາງຂອງແຕ່ລະດ້ານໃຫ້ເປັນບລັອກສີດຽວກັນ.';

  @override
  String get introGoalBigEdges =>
      'ຈັບຄູ່ຊິ້ນຂອບທີ່ກົງກັນ ຈົນທຸກຂອບຄືກັບຊິ້ນຂອບດຽວຂອງ 3×3.';

  @override
  String get introGoalBigParity =>
      'ແກ້ສອງກໍລະນີຂອງ 4×4 ທີ່ 3×3 ບໍ່ເຄີຍມີ: ຊິ້ນຂອບປີ້ນໜຶ່ງຊິ້ນ (ແພຣິຕີ OLL) ຫຼື ຊິ້ນຂອບສະຫຼັບບ່ອນກັນສອງຊິ້ນ (ແພຣິຕີ PLL).';

  @override
  String get introHowBasics =>
      'ຊິ້ນກາງບໍ່ເຄີຍຍ້າຍບ່ອນ ຈຶ່ງບອກສີຂອງແຕ່ລະດ້ານ.\nຕົວອັກສອນແຕ່ລະຕົວໝຸນໜຶ່ງດ້ານຕາມເຂັມໂມງໜຶ່ງສ່ວນສີ່ຮອບ.\nເຄື່ອງໝາຍ (\') ແມ່ນໝຸນກັບ; ເລກ 2 ແມ່ນໝຸນສອງເທື່ອ.';

  @override
  String get introHoldBasics =>
      'ຖືແນວໃດກໍໄດ້: ຊິ້ນກາງຢູ່ບ່ອນເກົ່າ ສີຈຶ່ງບອກໄດ້ສະເໝີວ່າດ້ານໃດເປັນດ້ານໃດ.';

  @override
  String get introWhyBasics =>
      'ທຸກສູດກໍແມ່ນຕົວອັກສອນເຫຼົ່ານີ້ລຽນຕໍ່ກັນ, ການອ່ານໃຫ້ເປັນຈຶ່ງແມ່ນທັກສະທຳອິດ.';

  @override
  String get introHowCross =>
      'ເອົາຊິ້ນຂອບຂາວແຕ່ລະຊິ້ນຂຶ້ນເທິງ ໃຫ້ສີຂາວຫັນຂຶ້ນ ອ້ອມຊິ້ນກາງສີເຫຼືອງ ຄືກີບດອກໄມ້.\nໝຸນຊັ້ນເທິງຈົນສີດ້ານຂ້າງຂອງກີບຢູ່ເໜືອຊິ້ນກາງທີ່ກົງກັນ.\nໝຸນດ້ານນັ້ນສອງເທື່ອເພື່ອເອົາລົງ; ເຮັດຊ້ຳໃຫ້ຄົບສີ່ຊິ້ນ.';

  @override
  String get introHoldCross =>
      'ຊິ້ນກາງສີເຫຼືອງຢູ່ເທິງ ສີຂາວຢູ່ລຸ່ມຕະຫຼອດຂັ້ນນີ້. ໃຫ້ໝຸນຊັ້ນເທິງ ບໍ່ແມ່ນທັງລູກບາດ ເພື່ອຈັດກີບໃຫ້ກົງ.';

  @override
  String get introWhyCross =>
      'ເມື່ອສີຂາວຫັນຂຶ້ນຢູ່ເທິງ, ໝຸນດ້ານໜ້າສອງເທື່ອຈະພາຊິ້ນຂອບໄປຫາຊິ້ນກາງສີຂາວ ໂດຍສີຂາວຫັນລົງ ແລະ ສີດ້ານຂ້າງກົງກັນຢູ່ແລ້ວ.';

  @override
  String get introHowCorners =>
      'ໝຸນຊັ້ນເທິງຈົນຊິ້ນມຸມຂາວຢູ່ເໜືອຊ່ອງວ່າງຂອງມັນ ແລ້ວຖືໃຫ້ຊ່ອງນັ້ນຢູ່ໜ້າຂວາ.\nເຮັດ R U R\' U\' ຊ້ຳ: ໜຶ່ງເທື່ອຖ້າສີຂາວຫັນຂວາ, ສາມເທື່ອຖ້າຫັນຂຶ້ນ, ຫ້າເທື່ອຖ້າຫັນມາຫາທ່ານ.\nເຮັດແບບດຽວກັນກັບອີກສາມຊິ້ນມຸມ.';

  @override
  String get introHoldCorners =>
      'ສີຂາວຢູ່ລຸ່ມ, ສີເຫຼືອງຢູ່ເທິງ. ຊິ້ນມຸມຢູ່ໜ້າຂວາ ເໜືອຊ່ອງຂອງມັນພໍດີ.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' ຍົກຊ່ອງຂຶ້ນ ແລ້ວວາງກັບ: ແຕ່ລະຮອບບິດຊິ້ນມຸມເທື່ອລະໜ້ອຍ ຈົນສີຂາວຫັນລົງ ແລະ ກາກະບາດບໍ່ເສຍເລີຍ.';

  @override
  String get introHowMiddle =>
      'ຫາຊິ້ນຂອບຊັ້ນເທິງທີ່ບໍ່ມີສີເຫຼືອງ ແລ້ວຈັດສີດ້ານໜ້າໃຫ້ກົງກັບຊິ້ນກາງຂ້າງລຸ່ມ.\nສີດ້ານເທິງບອກວ່າຕ້ອງໄປທາງໃດ: ຂວາ ຫຼື ຊ້າຍ.\nສົ່ງມັນດ້ວຍສູດໃສ່ 8 ທ່າ; ຊັ້ນຂາວຈະກັບມາທຸກເທື່ອ.';

  @override
  String get introHoldMiddle =>
      'ສີຂາວຢູ່ລຸ່ມ, ສີເຫຼືອງຢູ່ເທິງ. ຊິ້ນຂອບຢູ່ດ້ານໜ້າ ໂດຍສີດ້ານໜ້າກົງກັບຊິ້ນກາງຂ້າງລຸ່ມ.';

  @override
  String get introWhyMiddle =>
      'ສູດໃສ່ຈະຍົກຊ່ອງຫຼົບໄປ, ສອດຊິ້ນຂອບເຂົ້າ ແລະ ພາຊັ້ນຂາວກັບມາ. ຊິ້ນຂອບທີ່ມີສີເຫຼືອງຕ້ອງຢູ່ເທິງ ບໍ່ແມ່ນຊັ້ນກາງ.';

  @override
  String get introHowYellowCross =>
      'ເບິ່ງສະເພາະຊິ້ນຂອບເຫຼືອງຢູ່ດ້ານເທິງ: ຈຸດ, ຮູບ L ຫຼື ເສັ້ນຊື່.\nຖືໃຫ້ຮູບ L ຢູ່ຫຼັງຊ້າຍ, ເສັ້ນຊື່ວາງຈາກຊ້າຍໄປຂວາ ແລ້ວເຮັດ F R U R\' U\' F\'.\nເສັ້ນຊື່ເຮັດໜຶ່ງເທື່ອ, ຮູບ L ສອງເທື່ອ, ຈຸດບໍ່ເກີນສາມເທື່ອ.';

  @override
  String get introHoldYellowCross =>
      'ສີຂາວຢູ່ລຸ່ມ, ສີເຫຼືອງຢູ່ເທິງ. ຮູບ L ຢູ່ຫຼັງຊ້າຍ, ເສັ້ນຊື່ຈາກຊ້າຍໄປຂວາ; ຈຸດຖືແນວໃດກໍໄດ້.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' ປີ້ນຊິ້ນຂອບເທິງໃຫ້ຫັນຂຶ້ນເທື່ອລະສອງຊິ້ນ ໂດຍບໍ່ກະທົບສອງຊັ້ນທຳອິດ.';

  @override
  String get introHowYellowEdges =>
      'ໝຸນຊັ້ນເທິງຈົນຊິ້ນຂອບສອງຊິ້ນກົງກັບຊິ້ນກາງດ້ານຂ້າງ.\nຖືໃຫ້ພວກມັນຢູ່ດ້ານຫຼັງ ແລະ ດ້ານຂວາ ແລ້ວເຮັດ R U R\' U R U2 R\' U.\nຖ້າຊິ້ນທີ່ກົງຢູ່ກົງຂ້າມກັນ ໃຫ້ເຮັດໜຶ່ງເທື່ອຈາກດ້ານໃດກໍໄດ້ກ່ອນ.';

  @override
  String get introHoldYellowEdges =>
      'ສີເຫຼືອງຢູ່ເທິງ. ຊິ້ນຂອບທີ່ກົງແລ້ວຊິ້ນໜຶ່ງຢູ່ຫຼັງ ອີກຊິ້ນຢູ່ຂວາ.';

  @override
  String get introWhyYellowEdges =>
      'ສູດນີ້ຍ້າຍສະເພາະຊິ້ນສ່ວນດ້ານເທິງ ສອງຊັ້ນທຳອິດຈຶ່ງກັບມາສະເໝີ.';

  @override
  String get introHowYellowCorners =>
      'ຊິ້ນມຸມຖືວ່າຢູ່ຖືກບ່ອນເມື່ອສີຂອງມັນກົງກັບຊິ້ນກາງສາມຊິ້ນອ້ອມຂ້າງ ເຖິງວ່າຈະບິດຢູ່.\nໃຫ້ຊິ້ນມຸມທີ່ຖືກບ່ອນຢູ່ໜ້າຂວາ.\nU R U\' L\' U R\' U\' L ຈະວົນອີກສາມຊິ້ນ; ເຮັດຊ້ຳຈົນຄົບທັງສີ່.';

  @override
  String get introHoldYellowCorners =>
      'ສີເຫຼືອງຢູ່ເທິງ. ຊິ້ນມຸມທີ່ຖືກບ່ອນແລ້ວຢູ່ໜ້າຂວາ; ຖ້າຍັງບໍ່ມີ ໃຊ້ຊິ້ນໃດກໍໄດ້.';

  @override
  String get introWhyYellowCorners =>
      'ສູດນີ້ວົນຊິ້ນມຸມສາມຊິ້ນເປັນວົງ ແລະ ປ່ອຍຊິ້ນໜ້າຂວາໄວ້ບ່ອນເກົ່າ, ທຸກເທື່ອທີ່ເຮັດຊ້ຳຈຶ່ງມີຊິ້ນມຸມເຂົ້າບ່ອນເພີ່ມຂຶ້ນ.';

  @override
  String get introHowTwistCorners =>
      'ໃຫ້ຊິ້ນມຸມທີ່ຍັງບໍ່ແລ້ວຢູ່ໜ້າຂວາ.\nເຮັດ R\' D\' R D ຊ້ຳເທື່ອລະຄູ່ ຈົນສີເຫຼືອງຂອງມັນຫັນຂຶ້ນ.\nໝຸນສະເພາະຊັ້ນເທິງເພື່ອເຮັດຊິ້ນຕໍ່ໄປ; ດ້ານລຸ່ມຈະກັບມາພ້ອມຊິ້ນມຸມສຸດທ້າຍ.';

  @override
  String get introHoldTwistCorners =>
      'ສີເຫຼືອງຢູ່ເທິງ, ຊິ້ນມຸມທີ່ຈະບິດຢູ່ໜ້າຂວາ. ລະຫວ່າງແຕ່ລະຊິ້ນໃຫ້ໝຸນສະເພາະຊັ້ນເທິງ ຢ່າໝຸນທັງລູກບາດ.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D ບິດຊິ້ນມຸມ ແລະ ເຮັດໃຫ້ດ້ານລຸ່ມຫຍຸ້ງ ແຕ່ດ້ານລຸ່ມຈະກັບມາເມື່ອບິດຄົບທຸກຊິ້ນມຸມ. ຖ້າຢຸດເຄິ່ງທາງ ມັນຈະຄ້າງເສຍຢູ່ແນວນັ້ນ.';

  @override
  String get introHowCfopIntro =>
      'ກາກະບາດ: ຊິ້ນຂອບສີ່ຊິ້ນ ວາງແຜນຕັ້ງແຕ່ຕອນກວດເບິ່ງ.\nF2L: ໃສ່ຊິ້ນມຸມແຕ່ລະຊິ້ນພ້ອມຊິ້ນຂອບຂອງມັນ.\nOLL ເຮັດດ້ານເທິງໃຫ້ເຫຼືອງ ແລ້ວ PLL ພາຊິ້ນສ່ວນເຂົ້າບ່ອນ.';

  @override
  String get introHoldCfopIntro =>
      'ນັກແກ້ໄວເຮັດກາກະບາດໄວ້ດ້ານລຸ່ມ ເພື່ອໃຫ້ເບິ່ງຫາຊິ້ນຕໍ່ໄປໄດ້ລະຫວ່າງໝຸນ.';

  @override
  String get introWhyCfopIntro =>
      'ການແກ້ຊິ້ນມຸມພ້ອມຊິ້ນຂອບຊ່ວຍປະຢັດທ່າຫຼາຍ ແລະ ການຈື່ກໍລະນີໄດ້ດີກວ່າການລອງຜິດລອງຖືກ.';

  @override
  String get introHowF2l =>
      'ຫາຊິ້ນມຸມ ແລະ ຊິ້ນຂອບທີ່ເຂົ້າຄູ່ກັນໃນຊັ້ນເທິງ.\nຈັບຄູ່ກັນເໜືອຊ່ອງຂອງມັນ.\nໃສ່ທັງຄູ່ລົງໃນສາມ ຫຼື ສີ່ທ່າ.';

  @override
  String get introHoldF2l =>
      'ກາກະບາດຢູ່ດ້ານລຸ່ມ. ຊ່ອງຂອງຄູ່ຢູ່ໜ້າຂວາ ຫຼື ໜ້າຊ້າຍຖ້າເປັນທ່າກັບດ້ານ.';

  @override
  String get introWhyF2l =>
      'ຊິ້ນມຸມ ແລະ ຊິ້ນຂອບທີ່ຈັບຄູ່ແລ້ວລົງຊ່ອງພ້ອມກັນ, ຈຶ່ງໄດ້ສອງຊັ້ນພ້ອມກັນ ບໍ່ແມ່ນເທື່ອລະຊິ້ນ.';

  @override
  String get introHowOll =>
      'ເຮັດກາກະບາດເຫຼືອງກ່ອນດ້ວຍ F R U R\' U\' F\'.\nແລ້ວຈັດທິດຊິ້ນມຸມ ເຊັ່ນ ດ້ວຍ Sune.\nເບິ່ງຈາກສີເຫຼືອງທີ່ເຫັນ ເພື່ອຈື່ວ່າແມ່ນກໍລະນີໃດ.';

  @override
  String get introHoldOll =>
      'ສີເຫຼືອງຢູ່ເທິງ. ສຳລັບ Sune, ໃຫ້ຊິ້ນມຸມດຽວທີ່ສີເຫຼືອງຫັນຂຶ້ນຢູ່ໜ້າຊ້າຍ.';

  @override
  String get introWhyOll =>
      'ການແບ່ງຊັ້ນສຸດທ້າຍເປັນຈັດທິດກ່ອນ ແລ້ວຈຶ່ງຈັດບ່ອນ ຊ່ວຍໃຫ້ຈື່ສູດໜ້ອຍລົງ.';

  @override
  String get introHowPll =>
      'ດ້ານເທິງເຫຼືອງໝົດແລ້ວ.\nT-perm ປ່ຽນບ່ອນຊິ້ນມຸມ; U-perm ວົນຊິ້ນຂອບສາມຊິ້ນ.\nເບິ່ງສີດ້ານຂ້າງເພື່ອເລືອກສູດ.';

  @override
  String get introHoldPll =>
      'ສີເຫຼືອງຢູ່ເທິງ. T-perm: ໄຟໜ້າຢູ່ຊ້າຍ. U-perm: ດ້ານທີ່ແລ້ວແລ້ວຢູ່ຫຼັງ.';

  @override
  String get introWhyPll =>
      'ເມື່ອດ້ານເທິງເຫຼືອງໝົດ ເຫຼືອຜິດແຕ່ບ່ອນຂອງຊິ້ນສ່ວນ, ປ່ຽນບ່ອນອີກບໍ່ເທົ່າໃດເທື່ອລູກບາດກໍແລ້ວ.';

  @override
  String get introHowTwoFirst =>
      'ເລືອກຊິ້ນມຸມຂາວໜຶ່ງຊິ້ນເປັນຫຼັກ ໃຫ້ສີຂາວຫັນລົງ.\nພາຊິ້ນມຸມຕໍ່ໄປມາເໜືອຊ່ອງຂອງມັນຢູ່ໜ້າຂວາ.\nເຮັດ R U R\' U\' ຊ້ຳ ຈົນລົງຊ່ອງໂດຍສີດ້ານຂ້າງກົງກັນ.';

  @override
  String get introHoldTwoFirst =>
      'ສີຂາວຢູ່ລຸ່ມ. ຊ່ອງວ່າງຢູ່ໜ້າຂວາ, ຊິ້ນມຸມຂອງມັນຢູ່ເໜືອພໍດີໃນຊັ້ນເທິງ.';

  @override
  String get introWhyTwoFirst =>
      '2×2 ບໍ່ມີຊິ້ນກາງ: ຊິ້ນມຸມທຳອິດທີ່ທ່ານວາງກຳນົດສີຂອງເພື່ອນບ້ານ, ສີດ້ານຂ້າງຈຶ່ງສຳຄັນ ບໍ່ແມ່ນແຕ່ສີຂາວ.';

  @override
  String get introHowTwoOll =>
      'ນັບຊິ້ນມຸມທີ່ສີເຫຼືອງຫັນຂຶ້ນ.\nຖ້າມີໜຶ່ງຊິ້ນ ໃຫ້ຢູ່ໜ້າຊ້າຍ ແລ້ວເຮັດ Sune: R U R\' U R U2 R\'.\nນັບໃໝ່ ແລ້ວເຮັດຊ້ຳ; ບໍ່ເກີນສາມ Sune.';

  @override
  String get introHoldTwoOll =>
      'ສີຂາວຢູ່ລຸ່ມ, ສີເຫຼືອງຢູ່ເທິງ. ກ່ອນເຮັດ Sune ທຸກເທື່ອ ໃຫ້ຊິ້ນມຸມທີ່ສີເຫຼືອງຫັນຂຶ້ນຢູ່ໜ້າຊ້າຍ.';

  @override
  String get introWhyTwoOll =>
      'Sune ບິດຊິ້ນມຸມເທິງໂດຍບໍ່ໃຫ້ຊັ້ນຂາວເສຍ; ການນັບໃໝ່ທຸກເທື່ອບອກວ່າເທື່ອຕໍ່ໄປຕ້ອງຖືແນວໃດ.';

  @override
  String get introHowTwoPbl =>
      'ຊອກຫາໄຟໜ້າ: ສະຕິກເກີດ້ານເທິງສີດຽວກັນສອງອັນຢູ່ດ້ານໜຶ່ງ.\nມີໄຟໜ້າດ້ານໜຶ່ງ: ໃຫ້ຢູ່ທາງຊ້າຍ ແລ້ວເຮັດ T-perm.\nບໍ່ມີໄຟໜ້າ: ເຮັດ Y-perm ຈາກດ້ານໃດກໍໄດ້ ແລ້ວຈັດຊັ້ນເທິງໃຫ້ກົງ.';

  @override
  String get introHoldTwoPbl =>
      'ສີຂາວຢູ່ລຸ່ມ, ສີເຫຼືອງຢູ່ເທິງ. T-perm: ໄຟໜ້າຢູ່ຊ້າຍ. Y-perm: ຫັນດ້ານໃດເຂົ້າຫາທ່ານກໍໄດ້.';

  @override
  String get introWhyTwoPbl =>
      'ເມື່ອດ້ານເທິງເຫຼືອງແລ້ວ ເຫຼືອຜິດແຕ່ບ່ອນຂອງຊິ້ນມຸມ: T-perm ປ່ຽນບ່ອນສອງຊິ້ນທີ່ຕິດກັນ, Y-perm ປ່ຽນບ່ອນສອງຊິ້ນຂວາງແຈ.';

  @override
  String get introHowBigIntro =>
      'ບໍ່ມີຊິ້ນກາງໃດຢູ່ກັບທີ່: ຊິ້ນກາງສີ່ຊິ້ນຮວມກັນເປັນສີຂອງແຕ່ລະດ້ານ.\nທ່າໝຸນກວ້າງ ເຊັ່ນ Rw ໝຸນສອງຊັ້ນພ້ອມກັນ.\nທ່າໝຸນຊັ້ນໃນ ເຊັ່ນ 2R ໝຸນຊັ້ນໃນພຽງຊັ້ນດຽວ.';

  @override
  String get introHoldBigIntro =>
      'ທຳອິດຖືແນວໃດກໍໄດ້: ໃນ 4×4 ບໍ່ມີຊິ້ນກາງທີ່ຢູ່ກັບທີ່ ທ່ານຈຶ່ງເລືອກເອງວ່າສີໃດຢູ່ບ່ອນໃດ.';

  @override
  String get introWhyBigIntro =>
      'ການຫຼຸດຮູບແມ່ນການຮວມຊິ້ນກາງ ແລະ ຊິ້ນຂອບເຂົ້າກັນ ເພື່ອໃຫ້ແກ້ລູກບາດໃຫຍ່ໄດ້ຄື 3×3.';

  @override
  String get introHowBigCenters =>
      'ເບິ່ງລຳດັບສີຈາກຊິ້ນມຸມກ່ອນ.\nເຮັດຊິ້ນກາງສອງດ້ານທີ່ກົງຂ້າມກັນ ແລ້ວຈຶ່ງເຮັດອີກສີ່ດ້ານ.\nຊັ້ນໃນໃຊ້ຍ້າຍຊິ້ນກາງ; ເປີດຊັ້ນໃດແລ້ວຕ້ອງໝຸນກັບສະເໝີ.';

  @override
  String get introHoldBigCenters =>
      'ດ້ານທີ່ກຳລັງເຮັດຢູ່ທາງໜ້າ, ຊິ້ນກາງທີ່ແລ້ວແລ້ວຫຼົບໄປຢູ່ຊ້າຍ ແລະ ຂວາ.';

  @override
  String get introWhyBigCenters =>
      'ການໝຸນຊັ້ນໃນຍ້າຍຊິ້ນກາງ ແລະ ເມື່ອໝຸນກັບ ຊິ້ນທີ່ແລ້ວແລ້ວກໍຄືນບ່ອນ, ຈຶ່ງປ່ຽນສະເພາະຊິ້ນທີ່ທ່ານຕັ້ງໃຈ.';

  @override
  String get introHowBigEdges =>
      'ຫາສອງປີກທີ່ມີສອງສີຄືກັນ.\nຈັດໃຫ້ກົງກັນຢູ່ດ້ານໜ້າ ແລ້ວຮວມດ້ວຍ Uw\'.\nເອົາຊິ້ນຂອບທີ່ຍັງບໍ່ໄດ້ຈັບຄູ່ເຂົ້າມາແທນ ແລ້ວ Uw ຈະພາຊິ້ນກາງກັບບ່ອນ.';

  @override
  String get introHoldBigEdges =>
      'ຊິ້ນຂອບທີ່ກຳລັງຈັບຄູ່ຢູ່ຊັ້ນດ້ານໜ້າ; ຊິ້ນທີ່ແລ້ວແລ້ວພັກໄວ້ໃນຊັ້ນເທິງ ແລະ ຊັ້ນລຸ່ມ.';

  @override
  String get introWhyBigEdges =>
      'Uw\' ຍ້າຍຊິ້ນກາງຫຼົບໄປໃຫ້ສອງປີກມາພົບກັນ; Uw ພາຊິ້ນກາງກັບບ່ອນ ໂດຍຮັກສາສິ່ງທີ່ເຮັດໄວ້.';

  @override
  String get introHowBigParity =>
      'ແກ້ 4×4 ຄື 3×3 ຈົນກວ່າຈະຄາ.\nຊິ້ນຂອບປີ້ນໜຶ່ງຊິ້ນ: ສູດຍາວຂອງແພຣິຕີ OLL.\nຊິ້ນຂອບສະຫຼັບບ່ອນກັນສອງຊິ້ນ: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'ຊັ້ນສຸດທ້າຍຢູ່ເທິງ. ແພຣິຕີ OLL: ຊິ້ນຂອບທີ່ປີ້ນຢູ່ດ້ານໜ້າ. ແພຣິຕີ PLL: ຊິ້ນຂອບທີ່ສະຫຼັບບ່ອນກັນຢູ່ດ້ານໜ້າ ແລະ ດ້ານຫຼັງ.';

  @override
  String get introWhyBigParity =>
      'ປີກຂອງຊິ້ນຂອບອາດໄປຢູ່ໃນສະພາບທີ່ 3×3 ບໍ່ມີທາງເປັນ; ສູດເຫຼົ່ານີ້ໝຸນຊັ້ນໃນເພື່ອແກ້ສິ່ງນັ້ນໂດຍສະເພາະ.';

  @override
  String get dirFaceR => 'ເບື້ອງຂວາ';

  @override
  String get dirFaceL => 'ເບື້ອງຊ້າຍ';

  @override
  String get dirFaceU => 'ແຖວເທິງ';

  @override
  String get dirFaceD => 'ແຖວລຸ່ມ';

  @override
  String get dirFaceF => 'ດ້ານໜ້າ';

  @override
  String get dirFaceB => 'ດ້ານຫຼັງ';

  @override
  String get dirMiddle => 'ຊັ້ນກາງ';

  @override
  String get dirWholeCube => 'ທັງລູກບາດ';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, ຊັ້ນທີ $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, ເລິກ $depth ຊັ້ນ';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, ຊັ້ນທີ $near–$far';
  }

  @override
  String get dirUp => 'ຂຶ້ນ';

  @override
  String get dirDown => 'ລົງ';

  @override
  String get dirLeft => 'ຊ້າຍ';

  @override
  String get dirRight => 'ຂວາ';

  @override
  String get dirClockwise => 'ຕາມເຂັມໂມງ';

  @override
  String get dirCounter => 'ທວນເຂັມໂມງ';

  @override
  String get dirBackClockwise => 'ຕາມເຂັມໂມງ, ເບິ່ງຈາກດ້ານຫຼັງ';

  @override
  String get dirBackCounter => 'ທວນເຂັມໂມງ, ເບິ່ງຈາກດ້ານຫຼັງ';

  @override
  String get dirHalf => 'ໝຸນສອງເທື່ອ (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'ສະຫຼັບເທື່ອລະຂັ້ນ';

  @override
  String get dailyScrambleGuide => 'ຄຳແນະນຳການສະຫຼັບແບບ 3D';

  @override
  String get dailyShowMoves => 'ສະແດງທ່າເປັນຕົວອັກສອນ';

  @override
  String get dailyHideMoves => 'ເຊື່ອງທ່າຕົວອັກສອນ';

  @override
  String get dailyScrambleGuideTitle => 'ຄຳແນະນຳການສະຫຼັບ';

  @override
  String get phaseDailyScramble => 'ສະຫຼັບລູກບາດຂອງມື້ນີ້';

  @override
  String get explainDailyScramble =>
      'ເລີ່ມຈາກລູກບາດທີ່ແກ້ແລ້ວ ສີຂາວຢູ່ເທິງ ສີຂຽວຢູ່ໜ້າ ແລ້ວໝຸນຕາມແຕ່ລະທ່າໃນລູກບາດຈິງຂອງທ່ານ.';

  @override
  String get stageCenters => 'ເຮັດບລັອກຊິ້ນກາງ';

  @override
  String get stageEdges => 'ຈັບຄູ່ຊິ້ນຂອບນອກ ແລະ ໃນ';

  @override
  String get stageParity => 'ແກ້ແພຣິຕີ';

  @override
  String get stageCrown1 => 'ຊັ້ນທຳອິດ (ຂາວ)';

  @override
  String get stageCrown2 => 'ຊັ້ນທີສອງ';

  @override
  String get stageCrown3 => 'ຊັ້ນທີສາມ (ເຫຼືອງ)';

  @override
  String get stageOrient => 'ຈັດທິດຊິ້ນສ່ວນ';

  @override
  String get stageFinish => 'ແກ້ລູກບາດໃຫ້ແລ້ວ';

  @override
  String get stageAsThree => 'ແກ້ແບບ 3×3';

  @override
  String get stageTwoByTwo => 'ແກ້ 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'ຂັ້ນທີ $number ຈາກ $total: $title';
  }

  @override
  String get solveAllStagesDone => 'ຄົບທຸກຂັ້ນແລ້ວ. ເຮັດໄດ້ດີຫຼາຍ!';

  @override
  String get trackFiveByFive => 'ລູກບາດສາດສະດາຈານ 5×5';

  @override
  String get trackSixBySix => 'ລູກບາດ 6×6';

  @override
  String get lessonFiveIntro => 'ຮູ້ຈັກ 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'ຊິ້ນໃຈກາງທີ່ຢູ່ກັບທີ່, ແຖບຊິ້ນກາງ, ຊິ້ນຂອບກາງ ແລະ ປີກ.';

  @override
  String get introGoalFiveIntro =>
      'ມາຮູ້ຈັກ 5×5: ຊິ້ນໃຈກາງທີ່ຢູ່ກັບທີ່, ແຖບຊິ້ນກາງ, ຊິ້ນຂອບກາງ ແລະ ປີກ.';

  @override
  String get introHowFiveIntro =>
      'ຊິ້ນໃຈກາງຂອງແຕ່ລະດ້ານບໍ່ເຄີຍຍ້າຍບ່ອນ.\nຊິ້ນຂອບແຕ່ລະອັນແມ່ນຊິ້ນກາງກັບສອງປີກ.\nຊັ້ນໃນໃຊ້ຍ້າຍຊິ້ນສ່ວນໂດຍບໍ່ກະທົບດ້ານນອກ.';

  @override
  String get introHoldFiveIntro =>
      'ຖືແນວໃດກໍໄດ້: ໃນ 5×5 ຊິ້ນໃຈກາງຂອງແຕ່ລະດ້ານບໍ່ເຄີຍຍ້າຍບ່ອນ ຈຶ່ງບອກສີຂອງດ້ານນັ້ນ.';

  @override
  String get introWhyFiveIntro =>
      'ຊິ້ນໃຈກາງທີ່ຢູ່ກັບທີ່ກຳນົດແຜນຜັງສີ, ຈຶ່ງບໍ່ມີທາງລຽງຊິ້ນກາງຜິດລຳດັບ.';

  @override
  String get lessonFiveCenters => 'ຊິ້ນກາງຂອງ 5×5';

  @override
  String get lessonFiveCentersDesc => 'ເຮັດຊິ້ນກາງແຕ່ລະດ້ານຈາກແຖບສາມຊິ້ນ.';

  @override
  String get introGoalFiveCenters =>
      'ເຮັດບລັອກຊິ້ນກາງ 3×3 ຂອງທຸກດ້ານໃຫ້ເປັນສີດຽວກັນ.';

  @override
  String get introHowFiveCenters =>
      'ເລີ່ມຈາກຊິ້ນໃຈກາງທີ່ຢູ່ກັບທີ່: ມັນກຳນົດສີ.\nເຮັດແຖບສາມຊິ້ນ ແລ້ວເລື່ອນເຂົ້າໄປດ້ວຍຊັ້ນໃນ.\nທ່າທີ່ພາແຖບເຂົ້າໄປຈະຄືນຊິ້ນກາງທີ່ແລ້ວແລ້ວນຳ.';

  @override
  String get introHoldFiveCenters =>
      'ຊິ້ນກາງທີ່ກຳລັງເຮັດຢູ່ດ້ານໜ້າ ຫຼື ດ້ານເທິງ; ຊິ້ນທີ່ແລ້ວແລ້ວຫຼົບໄປຢູ່ລຸ່ມ, ຊ້າຍ ຫຼື ຂວາ.';

  @override
  String get introWhyFiveCenters =>
      'ໝຸນຊັ້ນໃນເຂົ້າ, ໝຸນດ້ານເທິງ, ໝຸນຊັ້ນໃນກັບ: ຊັ້ນທີ່ພາແຖບເຂົ້າໄປຈະຄືນຊິ້ນກາງທີ່ແລ້ວແລ້ວນຳ.';

  @override
  String get lessonFiveEdges => 'ຊິ້ນຂອບຂອງ 5×5';

  @override
  String get lessonFiveEdgesDesc => 'ຮວມສອງປີກເຂົ້າກັບຊິ້ນຂອບກາງຂອງມັນ.';

  @override
  String get introGoalFiveEdges =>
      'ຮວມຊິ້ນຂອບກາງແຕ່ລະຊິ້ນກັບສອງປີກຂອງມັນ ໃຫ້ຊິ້ນຂອບທັງ 12 ຄືກັບເປັນຊິ້ນດຽວ.';

  @override
  String get introHowFiveEdges =>
      'ຈັບຄູ່ແຕ່ລະປີກກັບຊິ້ນຂອບກາງຂອງມັນຢູ່ດ້ານໜ້າ.\nໝຸນຊັ້ນໃນ, ເອົາຊິ້ນຂອບທີ່ຍັງບໍ່ແລ້ວເຂົ້າມາແທນ, ແລ້ວໝຸນກັບ.\nຊິ້ນຂອບສຸດທ້າຍໃຊ້ ຊັ້ນໃນ, ປີ້ນ, ຊັ້ນໃນ.';

  @override
  String get introHoldFiveEdges =>
      'ຊິ້ນຂອບທີ່ກຳລັງເຮັດຢູ່ດ້ານໜ້າ; ຊິ້ນທີ່ແລ້ວແລ້ວເກັບໄວ້ໃນຊັ້ນເທິງ ແລະ ຊັ້ນລຸ່ມ.';

  @override
  String get introWhyFiveEdges =>
      'ການເປີດ ແລະ ປິດຊັ້ນໃນຮວມປີກເຂົ້າກັນ ສ່ວນຊິ້ນກາງ ແລະ ຊິ້ນຂອບທີ່ເກັບໄວ້ຈະກັບມາບ່ອນເກົ່າ.';

  @override
  String get lessonFiveSolve => 'ແກ້ 5×5 ແບບ 3×3';

  @override
  String get lessonFiveSolveDesc => 'ເຮັດໃຫ້ແລ້ວເທື່ອລະຊັ້ນຄື 3×3.';

  @override
  String get introGoalFiveSolve =>
      'ແກ້ 5×5 ທີ່ຫຼຸດຮູບແລ້ວຄື 3×3 ເທື່ອລະຊັ້ນ ໂດຍໝຸນສະເພາະຊັ້ນນອກ.';

  @override
  String get introHowFiveSolve =>
      'ແຕ່ນີ້ໄປໝຸນສະເພາະຊັ້ນນອກ ບໍ່ດັ່ງນັ້ນຊິ້ນຂອບທີ່ຈັບຄູ່ໄວ້ຈະແຍກອອກຈາກກັນ.\nກາກະບາດຂາວ ແລະ ຊິ້ນມຸມ, ຊັ້ນກາງ, ແລ້ວຕໍ່ດ້ວຍຊັ້ນເຫຼືອງ.\nຊິ້ນໃຈກາງທີ່ຢູ່ກັບທີ່ບອກສີຂອງແຕ່ລະດ້ານ.';

  @override
  String get introHoldFiveSolve =>
      'ສີຂອງຊັ້ນທຳອິດຢູ່ດ້ານລຸ່ມ ຄືກັບ 3×3 ທຸກຢ່າງ; ຊິ້ນມຸມທີ່ຈະໃສ່ຢູ່ໜ້າຂວາ.';

  @override
  String get introWhyFiveSolve =>
      'ການໝຸນຊັ້ນໃນຈະເຮັດໃຫ້ຊິ້ນກາງ ແລະ ຊິ້ນຂອບແຍກກັນອີກ; ການໝຸນຊັ້ນນອກຍ້າຍແຕ່ລະບລັອກຄືກັບເປັນຊິ້ນດຽວຂອງ 3×3.';

  @override
  String get lessonFiveParity => 'ແພຣິຕີຂອງຊິ້ນຂອບ 5×5';

  @override
  String get lessonFiveParityDesc => 'ແກ້ຊິ້ນຂອບທີ່ປີກສະຫຼັບບ່ອນກັນ.';

  @override
  String get introGoalFiveParity =>
      'ແກ້ຊິ້ນຂອບດຽວທີ່ສອງປີກນອກສະຫຼັບບ່ອນກັນ: ແພຣິຕີດຽວທີ່ 5×5 ມີ.';

  @override
  String get introHowFiveParity =>
      'ຈະເຫັນເປັນຊິ້ນຂອບສຸດທ້າຍໜຶ່ງຊິ້ນທີ່ຄືກັບປີ້ນຢູ່.\nເຮັດສູດຍາວທີ່ໝຸນຊັ້ນໃນໜຶ່ງເທື່ອ.\n5×5 ບໍ່ມີແພຣິຕີ PLL.';

  @override
  String get introHoldFiveParity =>
      'ຊັ້ນສຸດທ້າຍຢູ່ເທິງ, ຊິ້ນຂອບທີ່ປີກສະຫຼັບບ່ອນກັນຢູ່ດ້ານໜ້າຂອງຊັ້ນເທິງ.';

  @override
  String get introWhyFiveParity =>
      'ໃນ 5×5 ມີແຕ່ສອງປີກນອກຂອງຊິ້ນຂອບດຽວທີ່ສະຫຼັບບ່ອນກັນໄດ້, ສູດດຽວຈຶ່ງພໍ.';

  @override
  String get lessonSixIntro => 'ຮູ້ຈັກ 6×6';

  @override
  String get lessonSixIntroDesc =>
      'ບໍ່ມີຊິ້ນກາງທີ່ຢູ່ກັບທີ່ ແລະ ແຕ່ລະຂອບມີສີ່ຊິ້ນ.';

  @override
  String get introGoalSixIntro =>
      'ມາຮູ້ຈັກ 6×6: ຊິ້ນກາງສິບຫົກຊິ້ນຕໍ່ດ້ານ ແລະ ສີ່ຊິ້ນຕໍ່ຂອບ.';

  @override
  String get introHowSixIntro =>
      'ບໍ່ມີຊິ້ນກາງໃດຢູ່ກັບທີ່: ທ່ານເລືອກສີເອງຕອນເຮັດ.\nແຕ່ລະຂອບມີປີກນອກ ແລະ ປີກໃນ.\nການໝຸນກວ້າງຍ້າຍໄດ້ສູງສຸດສາມຊັ້ນ.';

  @override
  String get introHoldSixIntro =>
      'ທຳອິດຖືແນວໃດກໍໄດ້: 6×6 ບໍ່ມີຊິ້ນກາງທີ່ຢູ່ກັບທີ່ ຄືກັບ 4×4.';

  @override
  String get introWhySixIntro =>
      'ຖ້າທ່ານແກ້ 4×4 ແລະ 5×5 ໄດ້, 6×6 ກໍແມ່ນການຫຼຸດຮູບແບບດຽວກັນແຕ່ບລັອກໃຫຍ່ຂຶ້ນ.';

  @override
  String get lessonSixCenters => 'ຊິ້ນກາງຂອງ 6×6';

  @override
  String get lessonSixCentersDesc => 'ເຮັດຊິ້ນກາງ 4×4 ຈາກແຖບສີ່ຊິ້ນ.';

  @override
  String get introGoalSixCenters =>
      'ເຮັດບລັອກຊິ້ນກາງ 4×4 ຂອງທຸກດ້ານໃຫ້ເປັນສີດຽວລ້ວນ.';

  @override
  String get introHowSixCenters =>
      'ເບິ່ງລຳດັບສີຈາກຊິ້ນມຸມກ່ອນ: ບໍ່ມີຊິ້ນກາງໃດຢູ່ກັບທີ່.\nເຮັດແຖບສີ່ຊິ້ນ ແລ້ວເລື່ອນມາຕິດກັນ.\nສອງດ້ານສຸດທ້າຍໃຫ້ຍ້າຍເທື່ອລະຊິ້ນດ້ວຍ ຊັ້ນໃນ, ດ້ານເທິງ, ໝຸນກັບ.';

  @override
  String get introHoldSixCenters =>
      'ດ້ານທີ່ກຳລັງເຮັດຢູ່ທາງໜ້າ, ຊິ້ນກາງທີ່ແລ້ວແລ້ວຢູ່ຊ້າຍ, ຂວາ ຫຼື ລຸ່ມ.';

  @override
  String get introWhySixCenters =>
      'ແຖບຕໍ່ກັນດ້ວຍຊັ້ນໃນ ແລະ ທຸກຊັ້ນຈະຖືກໝຸນກັບ, ຊິ້ນກາງທີ່ແລ້ວແລ້ວຈຶ່ງຍັງຄົບ.';

  @override
  String get lessonSixEdges => 'ຊິ້ນຂອບຂອງ 6×6';

  @override
  String get lessonSixEdgesDesc => 'ຮວມສີ່ຊິ້ນຂອງແຕ່ລະຂອບ.';

  @override
  String get introGoalSixEdges =>
      'ຮວມສີ່ຊິ້ນຂອງແຕ່ລະຂອບ ເພື່ອໃຫ້ 6×6 ມີຊິ້ນຂອບທີ່ຮຽບຮ້ອຍ 12 ຊິ້ນ.';

  @override
  String get introHowSixEdges =>
      'ຈັດປີກນອກ ແລະ ປີກໃນຂອງຂອບດຽວກັນໃຫ້ກົງກັນຢູ່ດ້ານໜ້າ.\nຊັ້ນກວ້າງທີ່ເລິກພາຊິ້ນຂອບເຂົ້າ ແລະ ອອກ.\nຢ່າທຳລາຍຂອບທີ່ແລ້ວແລ້ວເພື່ອເອົາຊິ້ນດຽວອອກມາ.';

  @override
  String get introHoldSixEdges =>
      'ຊິ້ນຂອບທີ່ກຳລັງເຮັດຢູ່ດ້ານໜ້າ; ຊິ້ນທີ່ແລ້ວແລ້ວພັກໄວ້ໃນຊັ້ນເທິງ ແລະ ຊັ້ນລຸ່ມ.';

  @override
  String get introWhySixEdges =>
      'ການໝຸນກວ້າງແບບເລິກຍ້າຍຊິ້ນກາງຫຼົບໃຫ້ປີກມາພົບກັນ ແລ້ວພາພວກມັນກັບບ່ອນ.';

  @override
  String get lessonSixSolve => 'ແກ້ 6×6 ແບບ 3×3';

  @override
  String get lessonSixSolveDesc => 'ເຮັດໃຫ້ແລ້ວເທື່ອລະຊັ້ນຄື 3×3.';

  @override
  String get introGoalSixSolve =>
      'ແກ້ 6×6 ທີ່ຫຼຸດຮູບແລ້ວຄື 3×3 ເທື່ອລະຊັ້ນ ໂດຍໝຸນສະເພາະຊັ້ນນອກ.';

  @override
  String get introHowSixSolve =>
      'ແຕ່ນີ້ໄປໝຸນສະເພາະຊັ້ນນອກ: ການໝຸນຊັ້ນໃນຈະເຮັດໃຫ້ຊິ້ນກາງ ຫຼື ຊິ້ນຂອບແຍກອອກ.\nຊິ້ນກາງທີ່ທ່ານເຮັດໄວ້ບອກສີຂອງແຕ່ລະດ້ານ.\nກາກະບາດຂາວ ແລະ ຊິ້ນມຸມ, ຊັ້ນກາງ, ແລ້ວຕໍ່ດ້ວຍຊັ້ນເຫຼືອງ.';

  @override
  String get introHoldSixSolve =>
      'ສີຂອງຊັ້ນທຳອິດຢູ່ດ້ານລຸ່ມ ຄືກັບ 3×3 ທຸກຢ່າງ; ຊິ້ນມຸມທີ່ຈະໃສ່ຢູ່ໜ້າຂວາ.';

  @override
  String get introWhySixSolve =>
      'ການໝຸນຊັ້ນນອກຍ້າຍຊິ້ນກາງ 4×4 ແລະ ຊິ້ນຂອບແຕ່ລະອັນຄືກັບເປັນຊິ້ນດຽວ ຄືກັບໃນ 3×3.';

  @override
  String get lessonSixParity => 'ແພຣິຕີຂອງ 6×6';

  @override
  String get lessonSixParityDesc =>
      'ຊິ້ນຂອບປີ້ນໜຶ່ງຊິ້ນ ຫຼື ສະຫຼັບບ່ອນກັນສອງຊິ້ນ.';

  @override
  String get introGoalSixParity =>
      'ແກ້ສອງກໍລະນີຂອງ 6×6 ທີ່ 3×3 ບໍ່ເຄີຍມີ: ຊິ້ນຂອບປີ້ນໜຶ່ງຊິ້ນ ຫຼື ສະຫຼັບບ່ອນກັນສອງຊິ້ນ.';

  @override
  String get introHowSixParity =>
      'ແກ້ຄື 3×3 ຈົນກວ່າຈະຄາ.\nຊິ້ນຂອບປີ້ນໜຶ່ງຊິ້ນ: ສູດແພຣິຕີຍາວທີ່ໃຊ້ 3Rw.\nຊິ້ນຂອບສະຫຼັບບ່ອນກັນສອງຊິ້ນ: ສູດສັ້ນທີ່ໝຸນຊັ້ນໃນສອງເທື່ອ.';

  @override
  String get introHoldSixParity =>
      'ຊັ້ນສຸດທ້າຍຢູ່ເທິງ. ຊິ້ນຂອບທີ່ປີ້ນຢູ່ດ້ານໜ້າ; ຖ້າສະຫຼັບບ່ອນກັນສອງຊິ້ນ ໃຫ້ຢູ່ດ້ານໜ້າ ແລະ ດ້ານຫຼັງ.';

  @override
  String get introWhySixParity =>
      '6×6 ອາດຈົບດ້ວຍຊິ້ນຂອບປີ້ນໜຶ່ງຊິ້ນ ຫຼື ສະຫຼັບບ່ອນກັນສອງຊິ້ນຄືກັບ 4×4; ສູດໝຸນຊັ້ນໃນຈະແກ້ໄດ້ໂດຍບໍ່ກະທົບສ່ວນອື່ນ.';

  @override
  String get stepFivePieces => 'ຊິ້ນສ່ວນຂອງ 5×5';

  @override
  String get stepFivePiecesBody =>
      'ຊິ້ນໃຈກາງຂອງແຕ່ລະດ້ານບໍ່ເຄີຍຍ້າຍບ່ອນ, ແຜນຜັງສີຈຶ່ງບໍ່ມີທາງຜິດ. ອ້ອມມັນມີຊິ້ນກາງແປດຊິ້ນ: ຊິ້ນກາງແບບມຸມ ແລະ ແບບຂອບບໍ່ເຄີຍປ່ຽນປະເພດກັນ. ຊິ້ນຂອບແຕ່ລະອັນແມ່ນຊິ້ນກາງກັບສອງປີກ.';

  @override
  String get stepFiveSlices => 'ການໝຸນສາມແບບ';

  @override
  String get stepFiveSlicesBody =>
      'ການໝຸນຊັ້ນນອກຍ້າຍໜຶ່ງດ້ານ. ການໝຸນກວ້າງຍ້າຍດ້ານໜຶ່ງພ້ອມຊັ້ນທີ່ຢູ່ທາງຫຼັງ. ການໝຸນຊັ້ນໃນຍ້າຍສະເພາະຊັ້ນຂ້າງໃນ: ນີ້ແມ່ນວິທີທີ່ຊິ້ນສ່ວນປ່ຽນບ່ອນກັນໂດຍບໍ່ກະທົບດ້ານນອກ.';

  @override
  String get stepFiveCenterBar => 'ແຖບຊິ້ນກາງ';

  @override
  String get stepFiveCenterBarBody =>
      'ລຽງຊິ້ນກາງສີດຽວກັນສາມຊິ້ນເປັນແຖວ, ເລື່ອນເຂົ້າໄປດ້ວຍຊັ້ນໃນ, ໝຸນດ້ານເທິງ ແລ້ວເລື່ອນກັບ: ທ່າທີ່ພາແຖບເຂົ້າໄປຈະຄືນຊິ້ນກາງທີ່ແລ້ວແລ້ວນຳ. ສາມແຖບຮວມເປັນໜຶ່ງດ້ານ.';

  @override
  String get stepFiveCenterSwap => 'ປ່ຽນບ່ອນໂດຍບໍ່ໃຫ້ຂອງເກົ່າເສຍ';

  @override
  String get stepFiveCenterSwapBody =>
      'ຍ້າຍຊິ້ນກາງເທື່ອລະຊິ້ນ: ໝຸນຊັ້ນໃນ, ໝຸນດ້ານເທິງ, ໝຸນຊັ້ນໃນກັບ, ໝຸນດ້ານເທິງກັບ. ຊິ້ນກາງທີ່ແລ້ວແລ້ວຈະຄືນບ່ອນທຸກເທື່ອ.';

  @override
  String get stepFiveEdgePair => 'ຈັບຄູ່ປີກກັບຊິ້ນຂອບກາງ';

  @override
  String get stepFiveEdgePairBody =>
      'ຈັດປີກໃຫ້ຢູ່ຂ້າງຊິ້ນຂອບກາງທີ່ກົງກັນຢູ່ດ້ານໜ້າ, ໝຸນຊັ້ນໃນລົງ, ເອົາຊິ້ນຂອບທີ່ຍັງບໍ່ແລ້ວເຂົ້າມາແທນດ້ວຍທ່າສັ້ນໆ ແລ້ວໝຸນຊັ້ນໃນກັບ.';

  @override
  String get stepFiveEdgeLast => 'ຊິ້ນຂອບສຸດທ້າຍ';

  @override
  String get stepFiveEdgeLastBody =>
      'ເມື່ອບໍ່ມີຊິ້ນຂອບວ່າງໃຫ້ເອົາເຂົ້າມາແທນ ໃຫ້ໃຊ້ ຊັ້ນໃນ, ປີ້ນ, ຊັ້ນໃນ: ໝຸນກວ້າງ, ທ່າສັ້ນໆ ແລ້ວໝຸນກວ້າງກັບ ຈະຈັບຄູ່ຊິ້ນຂອບສຸດທ້າຍໄດ້ໂດຍບໍ່ທຳລາຍຊິ້ນທີ່ແລ້ວແລ້ວ.';

  @override
  String get stepFiveAsThree => 'ຕອນນີ້ມັນແມ່ນ 3×3 ແລ້ວ';

  @override
  String get stepFiveAsThreeBody =>
      'ເມື່ອຊິ້ນກາງ ແລະ ຊິ້ນຂອບແລ້ວ, 5×5 ຈະຄືກັບ 3×3 ຂະໜາດໃຫຍ່. ໝຸນສະເພາະຊັ້ນນອກ ແລະ ໄປເທື່ອລະຊັ້ນ: ກາກະບາດຂາວ ແລະ ຊິ້ນມຸມ, ຊັ້ນກາງ, ແລ້ວຕໍ່ດ້ວຍຊັ້ນເຫຼືອງ. 5×5 ບໍ່ມີແພຣິຕີ PLL.';

  @override
  String get stepFiveEdgeParity => 'ປ່ຽນບ່ອນປີກຂອງຊິ້ນຂອບສຸດທ້າຍ';

  @override
  String get stepFiveEdgeParityBack => 'ຊິ້ນຂອບທີ່ເສຍຢູ່ດ້ານຫຼັງ';

  @override
  String get stepFiveEdgeParityBody =>
      'ບາງເທື່ອຊິ້ນຂອບສຸດທ້າຍມີສອງປີກນອກສະຫຼັບບ່ອນກັນ ຈຶ່ງຄືກັບປີ້ນຢູ່: ນີ້ແມ່ນແພຣິຕີດຽວຂອງ 5×5. ໃຫ້ມັນຢູ່ດ້ານໜ້າຂອງຊັ້ນເທິງ ແລ້ວເຮັດສູດໝຸນຊັ້ນໃນໜຶ່ງເທື່ອ; ສ່ວນອື່ນທັງໝົດຈະກັບບ່ອນເກົ່າ.';

  @override
  String get stepSixPieces => 'ຊິ້ນສ່ວນຂອງ 6×6';

  @override
  String get stepSixPiecesBody =>
      '6×6 ບໍ່ມີຊິ້ນກາງທີ່ຢູ່ກັບທີ່ຄືກັບ 4×4: ສີຂອງແຕ່ລະດ້ານມາຈາກຊິ້ນກາງສິບຫົກຊິ້ນ, ຈຶ່ງຕ້ອງເບິ່ງລຳດັບສີຈາກຊິ້ນມຸມກ່ອນ. ແຕ່ລະຂອບມີສີ່ປີກ: ນອກສອງ ແລະ ໃນສອງ.';

  @override
  String get stepSixSlices => 'ໝຸນຊັ້ນທີ່ເລິກກວ່າ';

  @override
  String get stepSixSlicesBody =>
      'ການໝຸນກວ້າງຍ້າຍໄດ້ສອງ ຫຼື ສາມຊັ້ນນັບຈາກດ້ານ. ການໝຸນຊັ້ນໃນທີສອງ ຫຼື ທີສາມແມ່ນເຄື່ອງມືສຳລັບຊິ້ນກາງ ແລະ ຊິ້ນຂອບ.';

  @override
  String get stepSixCenterBar => 'ແຖບສີ່ຊິ້ນ';

  @override
  String get stepSixCenterBarBody =>
      'ລຽງຊິ້ນກາງສີດຽວກັນສີ່ຊິ້ນເປັນແຖວ ແລ້ວເລື່ອນມາຕິດກັນດ້ວຍການໝຸນຊັ້ນໃນ, ໝຸນຊັ້ນກັບທຸກເທື່ອ, ຈົນດ້ານນັ້ນເປັນບລັອກ 4×4 ສີດຽວລ້ວນ.';

  @override
  String get stepSixCenterSwap => 'ຍ້າຍເທື່ອລະຊິ້ນ';

  @override
  String get stepSixCenterSwapBody =>
      'ໝຸນຊັ້ນທີສາມ, ໝຸນດ້ານເທິງ, ໝຸນຊັ້ນກັບ, ໝຸນດ້ານເທິງກັບ: ຊິ້ນກາງໜຶ່ງຊິ້ນຍ້າຍບ່ອນ ສ່ວນຊິ້ນທີ່ແລ້ວແລ້ວກັບບ່ອນເກົ່າ. ໃຊ້ກັບສອງດ້ານສຸດທ້າຍເມື່ອບໍ່ມີແຖບໃດພໍດີ.';

  @override
  String get stepSixEdgePair => 'ສີ່ຊິ້ນ ໜຶ່ງຂອບ';

  @override
  String get stepSixEdgePairBody =>
      'ຮວມສີ່ປີກຂອງຂອບໜຶ່ງໄວ້ດ້ານໜ້າດ້ວຍຊັ້ນກວ້າງທີ່ເລິກ, ເອົາຊິ້ນຂອບທີ່ຍັງບໍ່ແລ້ວເຂົ້າມາແທນດ້ວຍທ່າສັ້ນໆ ແລ້ວໝຸນຊັ້ນກວ້າງກັບ.';

  @override
  String get stepSixEdgeLast => 'ຊິ້ນຂອບສຸດທ້າຍ';

  @override
  String get stepSixEdgeLastBody =>
      'ຈັບຄູ່ຊິ້ນຂອບສຸດທ້າຍດ້ວຍທ່າສັ້ນໆ ລະຫວ່າງການໝຸນກວ້າງແບບເລິກກັບການໝຸນກັບ, ຊິ້ນຂອບທີ່ແລ້ວແລ້ວຈະຍັງເຂົ້າຄູ່ຢູ່. ຢ່າທຳລາຍຂອບທີ່ແລ້ວແລ້ວເພື່ອເອົາຊິ້ນດຽວອອກມາ.';

  @override
  String get stepSixAsThree => 'ຕອນນີ້ມັນແມ່ນ 3×3 ແລ້ວ';

  @override
  String get stepSixAsThreeBody =>
      'ເມື່ອຊິ້ນກາງ 4×4 ແລະ ຊິ້ນຂອບຈັບຄູ່ແລ້ວ ໃຫ້ແກ້ 6×6 ຄື 3×3 ເທື່ອລະຊັ້ນ ໂດຍໝຸນສະເພາະຊັ້ນນອກ. ຊິ້ນຂອບປີ້ນໜຶ່ງຊິ້ນ ຫຼື ສະຫຼັບບ່ອນກັນສອງຊິ້ນໃນຕອນທ້າຍແມ່ນແພຣິຕີ ບໍ່ແມ່ນຄວາມຜິດພາດ.';

  @override
  String get stepSixOllParity => 'ຊິ້ນຂອບປີ້ນໜຶ່ງຊິ້ນ';

  @override
  String get stepSixOllParityBody =>
      'ຊິ້ນຂອບດຽວໃນຊັ້ນສຸດທ້າຍທີ່ຄືກັບປີ້ນຢູ່ແມ່ນແພຣິຕີ. ໃຫ້ມັນຢູ່ດ້ານໜ້າຂອງຊັ້ນເທິງ ແລ້ວເຮັດສູດຍາວ: ສູດຈະປີ້ນທັງສີ່ປີກ, ປ່ຽນບ່ອນຊິ້ນຂອບເທິງຊ້າຍກັບຂວານຳ ແລະ ບໍ່ກະທົບສອງຊັ້ນທຳອິດ.';

  @override
  String get stepSixPllParity => 'ຊິ້ນຂອບສະຫຼັບບ່ອນກັນສອງຊິ້ນ';

  @override
  String get stepSixPllParityBody =>
      'ຖ້າຕອນທ້າຍຄືກັບມີຊິ້ນຂອບສອງຊິ້ນສະຫຼັບບ່ອນກັນ ໃຫ້ພວກມັນຢູ່ດ້ານໜ້າ ແລະ ດ້ານຫຼັງຂອງຊັ້ນເທິງ ແລ້ວເຮັດສູດສັ້ນທີ່ໝຸນຊັ້ນໃນສອງເທື່ອ: ທັງສີ່ປີກຂອງຊິ້ນຂອບທັງສອງຈະແລກບ່ອນກັນ.';

  @override
  String get stepSixWingRule => 'ສີ່ປີກ ຫຼື ສອງປີກ?';

  @override
  String get stepSixWingRuleBody =>
      'ຊິ້ນຂອບຂອງ 6×6 ປະກອບດ້ວຍ 4 ປີກ. ກ່ອນແກ້ຊິ້ນຂອບທີ່ຄືກັບປີ້ນຢູ່ ໃຫ້ເບິ່ງດີໆ: ຖ້າປີ້ນທັງ 4 ປີກ ໃຊ້ແພຣິຕີ OLL ແບບ 3 ຊັ້ນຕາມປົກກະຕິ; ຖ້າປີ້ນສະເພາະ 2 ປີກໃນ ໃຊ້ແພຣິຕີປີກໃນ. ລູກບາດນີ້ສະແດງກໍລະນີປີກໃນ.';

  @override
  String get stepSixInnerWingParity => 'ປີ້ນສອງປີກໃນ';

  @override
  String get stepSixInnerWingParityBody =>
      'ກໍລະນີນີ້ປີກນອກຂອງຊິ້ນຂອບເທິງດ້ານໜ້າຖືກຕ້ອງແລ້ວ ມີແຕ່ 2 ປີກໃນທີ່ປີ້ນ. ໃຫ້ຊິ້ນຂອບນັ້ນຢູ່ດ້ານໜ້າຂອງຊັ້ນເທິງ ແລ້ວໝຸນສະເພາະຊັ້ນທີສາມ (3R, 3L): ປີກໃນຈະປີ້ນກັບ ແລະ ສ່ວນທີ່ເຫຼືອຂອງລູກບາດຍັງຮຽບຮ້ອຍ.';

  @override
  String get stageTwoFirstLayer => 'ເຮັດຊັ້ນລຸ່ມ';

  @override
  String get stageTwoTopColor => 'ເຮັດດ້ານເທິງໃຫ້ເປັນສີດຽວ';

  @override
  String get stageTwoFinish => 'ຈັດຊິ້ນມຸມໃຫ້ແລ້ວ';

  @override
  String get explainTwoFirstLayer =>
      'ເຮັດຊັ້ນລຸ່ມໃຫ້ແລ້ວ: ຊິ້ນມຸມທັງສີ່ກົງກັນ ແລະ ສີດ້ານຂ້າງກໍກົງກັນນຳ.';

  @override
  String get explainTwoTopColor =>
      'ໝຸນຊັ້ນເທິງຈົນສະຕິກເກີດ້ານເທິງທັງສີ່ເປັນສີດຽວກັນ ໂດຍຮັກສາຊັ້ນລຸ່ມໄວ້.';

  @override
  String get explainTwoFinish =>
      'ຍ້າຍຊິ້ນມຸມສຸດທ້າຍເຂົ້າບ່ອນ ເພື່ອແກ້ລູກບາດໃຫ້ແລ້ວ.';

  @override
  String get tabSolve => 'ແກ້';

  @override
  String get tabScan => 'ສະແກນ';

  @override
  String get tabAcademy => 'ອະຄາເດມີ';

  @override
  String get tabTrain => 'ຝຶກ';

  @override
  String get openCubeSolver => 'ເປີດລູກບາດ 3D ແລະ ຕົວແກ້';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'ການຝຶກ';

  @override
  String get trainSubtitle => 'ຝຶກສີມືຂອງທ່ານທຸກມື້.';

  @override
  String get settings => 'ການຕັ້ງຄ່າ';

  @override
  String get settingsSoundHaptics => 'ສຽງ ແລະ ການສັ່ນ';

  @override
  String get settingsSoundHapticsDesc => 'ສຽງຄລິກ ແລະ ການສັ່ນເມື່ອໝຸນລູກບາດ.';

  @override
  String get settingsAnimationSpeed => 'ຄວາມໄວອະນິເມຊັນເລີ່ມຕົ້ນ';

  @override
  String get settingsAnimationSpeedDesc => 'ລູກບາດໝຸນໄວປານໃດເມື່ອຫຼິ້ນທ່າໝຸນ.';

  @override
  String get settingsResetProgress => 'ຕັ້ງຄວາມຄືບໜ້າຄືນໃໝ່';

  @override
  String get settingsResetProgressDesc =>
      'ລ້າງບົດຮຽນທີ່ຮຽນຈົບໃນອະຄາເດມີ ແລະ ສະຖິຕິຕໍ່ເນື່ອງປະຈຳວັນ.';

  @override
  String get resetProgressTitle => 'ຕັ້ງຄວາມຄືບໜ້າທັງໝົດຄືນໃໝ່ບໍ?';

  @override
  String get resetProgressBody =>
      'ບົດຮຽນທີ່ຮຽນຈົບ ແລະ ສະຖິຕິຕໍ່ເນື່ອງປະຈຳວັນຈະຖືກລຶບ. ກູ້ຄືນບໍ່ໄດ້.';

  @override
  String get resetProgressDone => 'ຕັ້ງຄວາມຄືບໜ້າຄືນໃໝ່ແລ້ວ.';

  @override
  String get cancel => 'ຍົກເລີກ';

  @override
  String get settingsPrivacyAds => 'ຄວາມເປັນສ່ວນຕົວ ແລະ ໂຄສະນາ';

  @override
  String get settingsPrivacyAdsDesc =>
      'ກວດເບິ່ງ ຫຼື ປ່ຽນການຍິນຍອມເລື່ອງໂຄສະນາ.';

  @override
  String get playbackPrevious => 'ກ່ອນໜ້າ';

  @override
  String get playbackNext => 'ຕໍ່ໄປ';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ແກ້ແລ້ວໃນ $count ທ່າ!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'ຮ່ວມອອກແບບເວີຊັນຕໍ່ໄປ';

  @override
  String get feedbackBody =>
      'ຢາກສະເໜີຄຸນສົມບັດ ຫຼື ມີສ່ວນຮ່ວມກັບ CubeMentor ເວີຊັນຕໍ່ໄປບໍ? ຂຽນຫາພວກເຮົາທີ່:';

  @override
  String get feedbackEmailCopied =>
      'ບໍ່ພົບແອັບອີເມວ, ພວກເຮົາຈຶ່ງສຳເນົາທີ່ຢູ່ໄວ້ໃນຄລິບບອດໃຫ້ແລ້ວ.';

  @override
  String get adWatchToUnlock => 'ເບິ່ງໂຄສະນາ';

  @override
  String get adLoading => 'ກຳລັງໂຫຼດວິດີໂອສັ້ນ…';

  @override
  String get adRewardNotEarned => 'ເບິ່ງວິດີໂອໃຫ້ຈົບເພື່ອປົດລັອກ.';

  @override
  String get adUnavailableFreePass =>
      'ຕອນນີ້ບໍ່ມີວິດີໂອ — ເທື່ອນີ້ປົດລັອກໃຫ້ຟຣີ.';

  @override
  String get settingsPrivacyAdsError =>
      'ເປີດຕົວເລືອກຄວາມເປັນສ່ວນຕົວບໍ່ໄດ້. ລອງໃໝ່ພາຍຫຼັງ.';

  @override
  String get celebrateAnon => 'ສຸດຍອດ!';

  @override
  String get celebrateCubeSolved => 'ແກ້ລູກບາດສຳເລັດ!';

  @override
  String get celebrateDailyDone => 'ສິ່ງທ້າທາຍປະຈຳວັນສຳເລັດແລ້ວ!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit ທ່າ',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'ບໍ່ວ່າຈະສະຫຼັບແບບໃດກໍແກ້ໄດ້ພາຍໃນ $limit ທ່າ',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'ບໍ່ແມ່ນຕອນນີ້';

  @override
  String get settingsColorScheme => 'ແຜນຜັງສີຂອງລູກບາດ';

  @override
  String get colorSchemeWestern => 'ແບບຕາເວັນຕົກ';

  @override
  String get colorSchemeJapanese => 'ແບບຍີ່ປຸ່ນ';

  @override
  String get colorSchemeWesternDesc => 'ຂາວກົງຂ້າມເຫຼືອງ, ຟ້າກົງຂ້າມຂຽວ';

  @override
  String get colorSchemeJapaneseDesc => 'ຂາວກົງຂ້າມຟ້າ, ເຫຼືອງກົງຂ້າມຂຽວ';

  @override
  String dailyYourTime(String time) {
    return 'ເວລາຂອງທ່ານ: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'ທ່ານມີເວລາ $seconds ວິນາທີເພື່ອກວດເບິ່ງລູກບາດ. ແຕະເພື່ອເລີ່ມນັບຖອຍຫຼັງ.';
  }

  @override
  String get timerInspectTapReady => 'ແຕະເມື່ອພ້ອມເລີ່ມແກ້';

  @override
  String timerInspectPlus2(int seconds) {
    return 'ກວດເບິ່ງເກີນ $seconds ວິນາທີ, ໂມງຈຶ່ງເລີ່ມເອງ: ປັບໂທດ +2 ວິນາທີ';
  }

  @override
  String timerAvgOf(int count) {
    return 'ສະເລ່ຍ $count ເທື່ອ';
  }

  @override
  String get timerAvgNote => 'ຄ່າສະເລ່ຍບໍ່ນັບເວລາທີ່ດີທີ່ສຸດ ແລະ ຊ້າທີ່ສຸດ';

  @override
  String get timerPbSub => 'ເທື່ອດຽວທີ່ດີທີ່ສຸດ';

  @override
  String get timerPlus2Caption => 'ປັບໂທດ +2 ວິນາທີ';

  @override
  String get timerDnfCaption => 'ແກ້ບໍ່ແລ້ວ';

  @override
  String get timerDeleteCaption => 'ລຶບການແກ້ເທື່ອນີ້';

  @override
  String get patternBullsEye => 'ເປົ້າກາງ';

  @override
  String get patternFramedCenter => 'ຊິ້ນກາງໃສ່ກອບ';

  @override
  String get patternBlockCheckerboard => 'ໝາກຮຸກແບບບລັອກ';

  @override
  String get patternCubeInCubeInCube => 'ລູກບາດໃນລູກບາດໃນລູກບາດ';

  @override
  String get patternUnionJack => 'ທຸງຢູນຽນແຈັກ';

  @override
  String get patternKilt => 'ລາຍຄິລ';

  @override
  String get patternSixTs => 'ຕົວ T ຫົກຕົວ';

  @override
  String get patternTwinPeaks => 'ຈອມພູຄູ່';

  @override
  String get patternSpiral => 'ກ້ຽວວຽນ';

  @override
  String get patternTetris => 'ເທດຣິສ';

  @override
  String get patternSpots => 'ຈຸດໃຈກາງ';

  @override
  String get patternStripes => 'ລາຍທາງ';

  @override
  String get patternAnaconda => 'ອະນາຄອນດາ';

  @override
  String get patternZigzag => 'ຊິກແຊັກ';

  @override
  String get patternFourSpots => 'ສີ່ຈຸດ';

  @override
  String get patternGreenMamba => 'ງູແມມບາຂຽວ';

  @override
  String get patternPlusMinus => 'ບວກລົບ';

  @override
  String guideStepCounter(int current, int total) {
    return 'ຂັ້ນທີ $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'ທ່າທີ $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'ທ່າທີ $current / $total';
  }

  @override
  String get dailyStep1Title => 'ຂັ້ນທີ 1: ສະຫຼັບລູກບາດຂອງທ່ານ';

  @override
  String get dailyStep2Title => 'ຂັ້ນທີ 2: ແກ້ລູກບາດ';

  @override
  String dailyPersonalBest(String time) {
    return 'ສະຖິຕິທີ່ດີທີ່ສຸດ: $time';
  }

  @override
  String get dailyRecentDays => 'ມື້ທີ່ຜ່ານມາ';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ຕໍ່ເນື່ອງ $count ມື້ແລ້ວ! ທ່ານກຳລັງມາແຮງ!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'ສະຫຼັບລູກບາດແລ້ວ! ບັດນີ້ລົງມືແກ້ເລີຍ';

  @override
  String get dailyCongratsTitle => 'ຊົມເຊີຍ!';

  @override
  String dailyCongratsBody(String time) {
    return 'ທ່ານແກ້ສິ່ງທ້າທາຍຂອງມື້ນີ້ໃນເວລາ $time.';
  }

  @override
  String get dailyCongratsDone => 'ກັບໄປສິ່ງທ້າທາຍ';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ລາຍ',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'ໝຸນສອງເທື່ອ · 180°';

  @override
  String get homeAcademy => 'ອະຄາເດມີ';

  @override
  String get homePatterns => 'ລວດລາຍງາມໆ';

  @override
  String get homePractice => 'ຈັບເວລາ ແລະ ສິ່ງທ້າທາຍປະຈຳວັນ';

  @override
  String get homeTapToPlay => 'ແຕະລູກບາດເພື່ອຫຼິ້ນແບບ 3D';

  @override
  String get homeScanSolveDesc => 'ກ້ອງ ຫຼື ໃສ່ສີເອງ';

  @override
  String get homeAcademyDesc => 'ບົດຮຽນເທື່ອລະຂັ້ນ';

  @override
  String get homePatternsDesc => 'ລວດລາຍ 3D ທີ່ໜ້າຕື່ນຕາ';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ມື້',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'ສິ່ງທ້າທາຍມື້ນີ້ລໍຖ້າທ່ານຢູ່';

  @override
  String get scanChoiceSubtitle => 'ທ່ານຢາກເລີ່ມແບບໃດ?';

  @override
  String get scanChoiceCamera => 'ສະແກນດ້ວຍກ້ອງ';

  @override
  String get scanChoiceCameraDesc => 'ໃຫ້ກ້ອງເຫັນແຕ່ລະດ້ານ ແລ້ວຮັບວິທີແກ້.';

  @override
  String get academyAllSizes => 'ທຸກຂະໜາດ';

  @override
  String homeAcademyProgress(int done, int total) {
    return 'ຮຽນຈົບແລ້ວ $done / $total ບົດ';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • ຈົບແລ້ວ $done / $total';
  }

  @override
  String get lessonStageConcept => 'ແນວຄິດ';

  @override
  String get lessonStageExamples => 'ຕົວຢ່າງ';

  @override
  String get lessonStagePractice => 'ຝຶກ';

  @override
  String get lessonStageNext => 'ສຳເລັດ!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'ຂັ້ນທີ $index ຈາກ $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'ຕົວຢ່າງທີ $index ຈາກ $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'ບົດຝຶກທີ $index ຈາກ $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'ໄປຕໍ່ບົດ “$lesson” ໄດ້ເລີຍ.';
  }

  @override
  String get lessonFreePractice => 'ຝຶກອິດສະຫຼະ';

  @override
  String freePracticeBanner(String topic) {
    return 'ຝຶກຕາມໃຈ: ແກ້ລູກບາດຕັ້ງແຕ່ຕົ້ນຈົນຮອດຂັ້ນ “$topic”!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'ໝຸນດ້ານສີ$face ຕາມລູກສອນ. ຊິ້ນກາງຢູ່ກັບທີ່; ມີແຕ່ຊິ້ນສ່ວນອ້ອມຂ້າງທີ່ຍ້າຍໄປ.';
  }

  @override
  String cueTrigger(String front) {
    return 'ທ່າມືຂວາ ໃຫ້ສີ$front ຫັນມາຫາທ່ານ: ດ້ານຂວາຂຶ້ນ, ດ້ານເທິງໄປທາງຊ້າຍ, ດ້ານຂວາລົງ, ດ້ານເທິງກັບໄປທາງຂວາ.';
  }

  @override
  String get cueTriggerBack =>
      'ພໍເຮັດທ່າມືຂວາຕິດຕໍ່ກັນຄົບຫົກເທື່ອ ລູກບາດຈະກັບມາຄືເກົ່າທຸກຢ່າງ. ຫົກແມ່ນເລກມະຫັດສະຈັນ!';

  @override
  String cueSliceInner(String face) {
    return 'ໝຸນສະເພາະຊັ້ນໃນທີ່ຕິດກັບດ້ານສີ$face. ດ້ານສີ$face ເອງບໍ່ເໜັງ, ຊິ້ນກາງຈຶ່ງແຍກອອກຈາກກັນ.';
  }

  @override
  String cueSliceWide(String face) {
    return 'ໝຸນກວ້າງ: ດ້ານສີ$face ແລະ ຊັ້ນທີ່ຕິດກັນໝຸນໄປພ້ອມກັນຄືກັບຊັ້ນໜາຊັ້ນດຽວ.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'ໝຸນທັງລູກບາດໃຫ້ຊິ້ນກາງສີ$top ຢູ່ເທິງ ແລະ ຊິ້ນກາງສີ$front ຫັນມາຫາທ່ານ.';
  }

  @override
  String get cueTurnTop => 'ໝຸນສະເພາະຊັ້ນເທິງຕາມລູກສອນ ເພື່ອກຽມໃຊ້ສູດຕໍ່ໄປ.';

  @override
  String get cueAlignTop => 'ທ່າສຸດທ້າຍ: ໝຸນຊັ້ນເທິງໃຫ້ສີກົງກັນ. ແລ້ວແລ້ວ!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'ຊິ້ນຂອບສີ$piece ຢູ່ຊັ້ນເທິງ. ໝຸນຊັ້ນເທິງຈົນມັນຢູ່ເໜືອຊິ້ນກາງສີ$center ພໍດີ ແລ້ວໝຸນດ້ານນັ້ນສອງເທື່ອເພື່ອເອົາລົງ.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'ຊິ້ນຂອບສີ$piece ຄາຢູ່ຊັ້ນກາງ. ຍົກຂຶ້ນຊັ້ນເທິງ, ຈັດໃຫ້ຢູ່ເໜືອຊິ້ນກາງສີ$center ແລ້ວເອົາລົງ.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'ຊິ້ນຂອບສີ$piece ຢູ່ຖືກບ່ອນແຕ່ປີ້ນຢູ່: ສີຂາວຫັນອອກຂ້າງ. ເອົາມັນອອກຂຶ້ນຊັ້ນເທິງໂດຍໃຫ້ສີຂາວຫັນຂຶ້ນ ແລ້ວເອົາລົງຂ້າງຊິ້ນກາງສີ$center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'ແບບ CFOP: ຊັ້ນລຸ່ມກໍໝຸນໄດ້. ໃສ່ຊິ້ນຂອບສີ$piece ລົງໄປ ແລ້ວໝຸນຊັ້ນລຸ່ມໃຫ້ກົງກັບຊິ້ນກາງສີ$center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'ໝຸນຊັ້ນເທິງໃຫ້ຊິ້ນມຸມສີ$piece ຢູ່ເໜືອຊ່ອງຂອງມັນພໍດີ ລະຫວ່າງດ້ານສີ$a ແລະ ສີ$b. ເຮັດທ່າມືຂວາຊ້ຳ ຈົນມັນລົງຊ່ອງຢ່າງຖືກທິດ.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'ຊິ້ນມຸມສີ$piece ຢູ່ໃນຊ່ອງຂອງມັນແຕ່ບິດຢູ່. ທ່າມືຂວາໜຶ່ງເທື່ອຈະດັນມັນອອກ (ມີຊິ້ນມຸມເຫຼືອງເຂົ້າໄປແທນ); ເຮັດຊ້ຳເໜືອຊ່ອງເກົ່າຈົນມັນລົງໄປໂດຍສີຂາວຫັນລົງ. ຢ່າໝຸນທັງລູກບາດຕາມມັນ.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'ໝຸນຊັ້ນເທິງຈົນຊິ້ນຂອບສີ$piece ກົງກັບຊິ້ນກາງສີ$a ແລ້ວສົ່ງມັນລົງໄປທາງຂວາ ເຂົ້າຊ່ອງລະຫວ່າງສີ$a ແລະ ສີ$b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'ໝຸນຊັ້ນເທິງຈົນຊິ້ນຂອບສີ$piece ກົງກັບຊິ້ນກາງສີ$a ແລ້ວສົ່ງມັນລົງໄປທາງຊ້າຍ ເຂົ້າຊ່ອງລະຫວ່າງສີ$a ແລະ ສີ$b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'ຊິ້ນຂອບສີ$piece ຢູ່ໃນຊ່ອງຂອງມັນແຕ່ປີ້ນຢູ່. ໃສ່ຊິ້ນຂອບເຫຼືອງລົງໄປເພື່ອດັນມັນອອກຂຶ້ນຊັ້ນເທິງ ແລ້ວໃສ່ກັບລະຫວ່າງສີ$a ແລະ ສີ$b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'ເສັ້ນຊື່ສີເຫຼືອງ: ໝຸນຊັ້ນເທິງໃຫ້ເສັ້ນວາງຈາກຊ້າຍໄປຂວາ, ໃຫ້ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໃຊ້ສູດກາກະບາດເຫຼືອງ.';
  }

  @override
  String cueYellowL(String front) {
    return 'ຮູບ L ສີເຫຼືອງ: ໝຸນຊັ້ນເທິງໃຫ້ L ຊີ້ໄປທາງຫຼັງຊ້າຍ, ໃຫ້ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໃຊ້ສູດ. ມັນຈະກາຍເປັນເສັ້ນຊື່.';
  }

  @override
  String cueYellowDot(String front) {
    return 'ມີແຕ່ຊິ້ນກາງທີ່ເປັນສີເຫຼືອງ: ຈຸດ. ໃຊ້ສູດໜຶ່ງເທື່ອໂດຍໃຫ້ສີ$front ຫັນມາຫາທ່ານ ເພື່ອໃຫ້ໄດ້ຮູບ L. ຈຸດອາດຕ້ອງເຮັດສາມຮອບ, ເຮັດຕໍ່ໄປເລີຍ.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'ໝຸນຊັ້ນເທິງຈົນຊິ້ນຂອບສີ$piece ກົງກັບຊິ້ນກາງສີ$center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'ຊິ້ນຂອບທີ່ກົງແລ້ວສອງຊິ້ນຢູ່ດ້ານຫຼັງ ແລະ ດ້ານຂວາ. ໃຫ້ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໃຊ້ທ່າປ່ຽນບ່ອນ: ຊິ້ນຂອບໜ້າກັບຊ້າຍຈະແລກບ່ອນກັນ.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'ຊິ້ນຂອບທີ່ກົງແລ້ວຢູ່ກົງຂ້າມກັນ. ໃຊ້ທ່າປ່ຽນບ່ອນໜຶ່ງເທື່ອໂດຍໃຫ້ສີ$front ຫັນມາຫາທ່ານ; ຫຼັງຈາກນັ້ນຈະມີສອງຊິ້ນທີ່ຕິດກັນກົງ.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'ຊິ້ນມຸມສີ$piece ຢູ່ຖືກບ່ອນແລ້ວ. ໃຫ້ມັນຢູ່ໜ້າຂວາ, ສີ$front ຫັນມາຫາທ່ານ ແລ້ວວົນອີກສາມຊິ້ນມຸມ.';
  }

  @override
  String cueCornersNone(String front) {
    return 'ຍັງບໍ່ມີຊິ້ນມຸມເຫຼືອງຢູ່ຖືກບ່ອນ. ວົນໜຶ່ງເທື່ອໂດຍໃຫ້ສີ$front ຫັນມາຫາທ່ານ; ຫຼັງຈາກນັ້ນຈະມີໜຶ່ງຊິ້ນເຂົ້າບ່ອນ.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'ບິດຊິ້ນມຸມສີ$piece ຢູ່ໜ້າຂວາ: ເຮັດທ່າບິດລົງຊ້ຳເທື່ອລະຄູ່ ຈົນສີເຫຼືອງຂອງມັນຫັນຂຶ້ນ. ຊັ້ນລຸ່ມຈະເບິ່ງຫຍຸ້ງໄປກ່ອນ; ມັນຈະກັບມາພ້ອມຊິ້ນມຸມສຸດທ້າຍ!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'ເທື່ອນີ້ຊິ້ນມຸມສີ$piece ຕ້ອງເຮັດທ່າບິດສີ່ເທື່ອ. ເຮັດຕໍ່ໄປ: ສີເຫຼືອງຈະຂຶ້ນມາຫຼັງຈາກສອງ ຫຼື ສີ່ເທື່ອສະເໝີ.';
  }

  @override
  String get cueTwistNext =>
      'ໝຸນສະເພາະຊັ້ນເທິງເພື່ອເອົາຊິ້ນມຸມທີ່ບິດຢູ່ຕໍ່ໄປມາໄວ້ໜ້າຂວາ. ຕອນນີ້ຢ່າໝຸນທັງລູກບາດ!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'ຈັບຄູ່ຊິ້ນມຸມສີ$piece ກັບຊິ້ນຂອບສີ$edge ຢູ່ຊັ້ນເທິງ ແລ້ວໃສ່ທັງຄູ່ລົງຊ່ອງລະຫວ່າງສີ$a ແລະ ສີ$b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'ຊິ້ນມຸມສີ$piece ຄາຢູ່ໃນຊ່ອງກັບຊິ້ນຂອບຜິດອັນ. ເອົາມັນອອກຂຶ້ນຊັ້ນເທິງກ່ອນ ແລ້ວຈຶ່ງຈັບຄູ່ ແລະ ໃສ່ລົງໄປ.';
  }

  @override
  String cueOllSune(String front) {
    return 'ໃຫ້ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໃຊ້ Sune ເພື່ອບິດຊິ້ນມຸມເຫຼືອງໃຫ້ຫັນຂຶ້ນ.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'ເທື່ອນີ້ Sune ຮອບດຽວບໍ່ພໍ. ໝຸນຊັ້ນເທິງ ແລ້ວໃຊ້ Sune ອີກເທື່ອໜຶ່ງ ໂດຍໃຫ້ສີ$front ຫັນມາຫາທ່ານ.';
  }

  @override
  String cuePllCorners(String front) {
    return 'ມີຊິ້ນມຸມສອງຊິ້ນຕ້ອງປ່ຽນບ່ອນກັນ. ໃຫ້ຄູ່ທີ່ສີດຽວກັນ (ໄຟໜ້າ) ຢູ່ທາງຊ້າຍ, ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໃຊ້ T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'ຊິ້ນມຸມແລ້ວແລ້ວ. ໃຫ້ຊິ້ນຂອບສີ$piece ຢູ່ດ້ານຫຼັງ ແລ້ວວົນອີກສາມຊິ້ນຂອບດ້ວຍ U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'ຍັງບໍ່ມີຊິ້ນຂອບເທິງໃດກົງກັບຊິ້ນກາງ. ໃຊ້ U-perm ໜຶ່ງເທື່ອຈາກດ້ານໃດກໍໄດ້; ຫຼັງຈາກນັ້ນຈະມີໜຶ່ງຊິ້ນທີ່ກົງ.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'ຊິ້ນມຸມເທິງສອງຊິ້ນທີ່ຕິດກັນຕ້ອງປ່ຽນບ່ອນກັນ. ໃຫ້ຄູ່ທີ່ສີດຽວກັນຢູ່ທາງຊ້າຍ, ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໃຊ້ທ່າປ່ຽນບ່ອນ.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'ຊິ້ນມຸມສອງຊິ້ນທີ່ຕ້ອງປ່ຽນບ່ອນຢູ່ຂວາງແຈກັນ. ໃຊ້ທ່າປ່ຽນບ່ອນແບບຂວາງແຈໂດຍໃຫ້ສີ$front ຫັນມາຫາທ່ານ.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'ພາຊິ້ນກາງສີ$color ທີ່ຫຼົງຢູ່ກັບບ່ອນດ້ວຍການວົນ 3 ຊິ້ນ: ຊັ້ນໃນ, ດ້ານເທິງ, ຊັ້ນໃນ, ແລ້ວໝຸນກັບທັງໝົດ.';
  }

  @override
  String cueCenterBar(String color) {
    return 'ແຖບຊິ້ນກາງສີ$color ທັງແຖບຢູ່ຜິດດ້ານ. ຍົກມັນຂຶ້ນດ້ວຍຊັ້ນໃນ, ໝຸນດ້ານເທິງ ແລ້ວພາກັບບ່ອນ.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'ຈັບຄູ່ຊິ້ນຂອບສີ$piece ທັງສອງຊິ້ນ: ຈັດໃຫ້ກົງກັນ, ໝຸນຊັ້ນໃນ, ເອົາຊິ້ນຂອບທີ່ຍັງບໍ່ໄດ້ຈັບຄູ່ເຂົ້າມາແທນດ້ວຍທ່າມືຂວາ ແລ້ວໝຸນຊັ້ນໃນກັບ.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'ຊິ້ນຂອບສຸດທ້າຍ: ຈັບຄູ່ຊິ້ນຂອບສີ$piece ດ້ວຍສູດສອງຂອບສຸດທ້າຍ ເຊິ່ງບໍ່ກະທົບຊິ້ນຂອບທີ່ແລ້ວແລ້ວເລີຍ.';
  }

  @override
  String cueParityOll(String front) {
    return 'ແພຣິຕີ OLL: ຊິ້ນຂອບເທິງໜຶ່ງຊິ້ນປີ້ນຢູ່ ເຊິ່ງບໍ່ເຄີຍເກີດໃນ 3×3. ໃຫ້ມັນຢູ່ດ້ານໜ້າ, ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໃຊ້ສູດແພຣິຕີກ່ອນເຮັດ OLL ຕາມປົກກະຕິ.';
  }

  @override
  String get cueParityPll =>
      'ແພຣິຕີ PLL: ຊິ້ນຂອບເທິງສອງຊິ້ນສະຫຼັບບ່ອນກັນ ເຊິ່ງບໍ່ເຄີຍເກີດໃນ 3×3. ໃຫ້ຢູ່ດ້ານໜ້າ ແລະ ດ້ານຫຼັງ, ໃຊ້ທ່າປ່ຽນບ່ອນແພຣິຕີ ແລ້ວຈັດຊັ້ນເທິງໃຫ້ກົງ.';

  @override
  String cueParityFive(String front) {
    return 'ແພຣິຕີຂອງຊິ້ນຂອບ: ສອງປີກນອກຂອງຊິ້ນຂອບໜຶ່ງສະຫຼັບບ່ອນກັນ, ແພຣິຕີດຽວທີ່ 5×5 ມີ. ໃຫ້ຊິ້ນຂອບນັ້ນຢູ່ດ້ານໜ້າ, ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໃຊ້ສູດໜຶ່ງເທື່ອ.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'ແພຣິຕີປີກໃນ: ມີແຕ່ 2 ປີກໃນຂອງຊິ້ນຂອບເທິງທີ່ປີ້ນຢູ່. ໃຫ້ມັນຢູ່ດ້ານໜ້າ, ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໝຸນສະເພາະຊັ້ນທີສາມ.';
  }

  @override
  String get wingRuleAllFour => 'ປີ້ນທັງ 4 ປີກ';

  @override
  String get wingRuleAllFourFix => 'ແພຣິຕີ OLL ແບບ 3 ຊັ້ນ (3Rw)';

  @override
  String get wingRuleInnerTwo => 'ປີ້ນສະເພາະ 2 ປີກໃນ';

  @override
  String get wingRuleInnerTwoFix => 'ແພຣິຕີປີກໃນ (3R)';

  @override
  String get onboardingSkip => 'ຂ້າມ';

  @override
  String get onboardingNext => 'ຕໍ່ໄປ';

  @override
  String get onboardingStart => 'ເລີ່ມເລີຍ';

  @override
  String get onboardingWhatTitle => 'ລູກບາດຂອງທ່ານ ແກ້ແລ້ວໃນບໍ່ເທົ່າໃດວິນາທີ.';

  @override
  String get onboardingWhatBody =>
      'ແກ້ ຮຽນຮູ້ ແລະ ຫຼິ້ນລູກບາດທຸກຂະໜາດຕັ້ງແຕ່ 2×2 ຫາ 6×6.';

  @override
  String get onboardingScanTitle => 'ເລັງ ສະແກນ ແລ້ວ!';

  @override
  String get onboardingScanBody => 'ເລັງກ້ອງ ແລ້ວເຮັດຕາມວິທີແກ້ແບບ 3D.';

  @override
  String get onboardingLearnTitle => 'ຮຽນໃນອະຄາເດມີ';

  @override
  String get onboardingLearnBody => 'ບົດຮຽນສັ້ນໆພາທ່ານຈາກສູນຈົນແກ້ລູກບາດໄດ້.';

  @override
  String get scanChoiceManualDesc => 'ແຕະໃສ່ສີຂອງແຕ່ລະດ້ານ ເທື່ອລະສະຕິກເກີ.';

  @override
  String get scanChoiceManual => 'ໃສ່ສີດ້ວຍຕົນເອງ';

  @override
  String get scanTryAgain => 'ລອງອີກເທື່ອໜຶ່ງ';

  @override
  String get scanEditManually => 'ແກ້ສີດ້ວຍຕົນເອງ';

  @override
  String get crownExplain =>
      'ຊັ້ນແມ່ນລູກບາດໜຶ່ງແຜ່ນໃນແນວນອນ: ຊັ້ນທຳອິດແມ່ນຊັ້ນຂາວຢູ່ລຸ່ມ, ຊັ້ນທີສອງແມ່ນຊັ້ນກາງ ແລະ ຊັ້ນທີສາມແມ່ນຊັ້ນເຫຼືອງຢູ່ເທິງ.';

  @override
  String get lessonObjectiveHeading => 'ເປົ້າໝາຍຂອງທ່ານ';

  @override
  String get dirRowTop => 'ແຖວເທິງຂອງດ້ານໜ້າ';

  @override
  String get dirRowBottom => 'ແຖວລຸ່ມຂອງດ້ານໜ້າ';

  @override
  String get dirColumnRight => 'ຖັນຂວາຂອງດ້ານໜ້າ';

  @override
  String get dirColumnLeft => 'ຖັນຊ້າຍຂອງດ້ານໜ້າ';

  @override
  String get solveChoiceTitle => 'ທ່ານຢາກແກ້ແບບໃດ?';

  @override
  String get solveChoiceFastDesc =>
      'ວິທີແກ້ທີ່ສັ້ນທີ່ສຸດ ຫຼິ້ນໃຫ້ເບິ່ງເທື່ອລະທ່າ.';

  @override
  String get solveChoiceGuidedDesc => 'ຮຽນວິທີແກ້ເທື່ອລະຊັ້ນ ເທື່ອລະຂັ້ນຕອນ.';

  @override
  String get guidedSolvedTitle => 'ແກ້ແລ້ວ!';

  @override
  String get guidedSolvedBody => 'ທ່ານເຮັດຄົບທຸກຂັ້ນ ແລະ ແກ້ລູກບາດໄດ້ແລ້ວ.';

  @override
  String get solveAgain => 'ແກ້ອີກເທື່ອໜຶ່ງ';

  @override
  String get backToHome => 'ກັບໜ້າຫຼັກ';

  @override
  String get dailyStatTime => 'ເວລາມື້ນີ້';

  @override
  String get dailyStatBest => 'ສະຖິຕິທີ່ດີທີ່ສຸດ';

  @override
  String get dailyStatStreak => 'ຕໍ່ເນື່ອງຕອນນີ້';

  @override
  String get dailyStatBestStreak => 'ຕໍ່ເນື່ອງດົນທີ່ສຸດ';

  @override
  String get privacyPolicyTitle => 'ນະໂຍບາຍຄວາມເປັນສ່ວນຕົວ';

  @override
  String get settingsPrivacyPolicyDesc =>
      'CubeMentor ເກັບຫຍັງແດ່ ແລະ ໂຄສະນາໃຊ້ຫຍັງແດ່.';

  @override
  String get privacyIntro =>
      'CubeMentor ໃຊ້ໄດ້ໂດຍບໍ່ຕ້ອງມີບັນຊີ ແລະ ບໍ່ມີເຊີບເວີຂອງຕົນເອງ. ໜ້ານີ້ອະທິບາຍວ່າມີຫຍັງຢູ່ໃນອຸປະກອນຂອງທ່ານ ແລະ ຄູ່ຮ່ວມງານໂຄສະນາຂອງພວກເຮົາໃຊ້ຫຍັງ.';

  @override
  String get privacyDataTitle => 'ຂໍ້ມູນຂອງທ່ານຢູ່ໃນອຸປະກອນຂອງທ່ານ';

  @override
  String get privacyDataBody =>
      'ພາສາ, ການຕັ້ງຄ່າ, ຄວາມຄືບໜ້າບົດຮຽນ, ເວລາທີ່ແກ້ ແລະ ສະຖິຕິຕໍ່ເນື່ອງປະຈຳວັນ ບັນທຶກໄວ້ໃນອຸປະກອນນີ້ເທົ່ານັ້ນ. ພວກເຮົາບໍ່ມີເຊີບເວີ, ຈຶ່ງບໍ່ເຄີຍໄດ້ຮັບຂໍ້ມູນເຫຼົ່ານີ້. ການຖອນການຕິດຕັ້ງແອັບຈະລຶບຂໍ້ມູນທັງໝົດ.';

  @override
  String get privacyCameraTitle => 'ກ້ອງ';

  @override
  String get privacyCameraBody =>
      'ກ້ອງໃຊ້ສະເພາະຕອນທີ່ທ່ານສະແກນລູກບາດ. ພາບຖືກວິເຄາະໃນອຸປະກອນຂອງທ່ານເພື່ອອ່ານສີສະຕິກເກີ; ບໍ່ມີການບັນທຶກ ຫຼື ສົ່ງຮູບພາບ ຫຼື ວິດີໂອໄປບ່ອນໃດ.';

  @override
  String get privacyAdsTitle => 'ໂຄສະນາ';

  @override
  String get privacyAdsBody =>
      'ແອັບສະແດງໂຄສະນາຈາກ Google AdMob. Google ອາດໃຊ້ຕົວລະບຸອຸປະກອນ ແລະ ຂໍ້ມູນການໂຕ້ຕອບກັບໂຄສະນາ ເພື່ອສະແດງ ແລະ ວັດຜົນໂຄສະນາ ຕາມທີ່ອະທິບາຍໄວ້ໃນນະໂຍບາຍຄວາມເປັນສ່ວນຕົວຂອງ Google. ໃນບ່ອນທີ່ກົດໝາຍກຳນົດ ຈະຂໍການຍິນຍອມຈາກທ່ານກ່ອນ ແລະ ທ່ານປ່ຽນໄດ້ໃນການຕັ້ງຄ່າ.';

  @override
  String get privacyContactTitle => 'ຕິດຕໍ່';

  @override
  String privacyContactBody(String email) {
    return 'ມີຄຳຖາມເລື່ອງຄວາມເປັນສ່ວນຕົວບໍ? ຂຽນຫາພວກເຮົາທີ່ $email.';
  }

  @override
  String get scanTurnLeftShort => 'ໝຸນໄປທາງຊ້າຍ';

  @override
  String get scanTurnRightShort => 'ໝຸນໄປທາງຂວາ';

  @override
  String get scanTurnDownShort => 'ໝຸນລົງ';

  @override
  String get scanTurnUpShort => 'ໝຸນຂຶ້ນ';

  @override
  String get scanFlipCube => 'ປີ້ນລູກບາດ (180°)';

  @override
  String get scanHoldStill => 'ຖືໄວ້ນິ້ງໆ…';

  @override
  String get scanCaptured => 'ຖ່າຍແລ້ວ!';

  @override
  String get scanSameFace => 'ດ້ານນີ້ສະແກນແລ້ວ';

  @override
  String get scanPreviewBadge => 'ຕົວຢ່າງ · ກວດສີຈິງຫຼັງຈາກຄົບ 6 ດ້ານ';

  @override
  String get scanRescanThisFace => 'ສະແກນດ້ານນີ້ຄືນ';

  @override
  String get scanStartOverTitle => 'ເລີ່ມໃໝ່ບໍ?';

  @override
  String get scanStartOverBody =>
      'ອັນນີ້ຈະລ້າງດ້ານທີ່ສະແກນແລ້ວທັງ 6 ດ້ານ. ຖ້າຢາກແກ້ດ້ານດຽວ ໃຫ້ສະແກນສະເພາະດ້ານນັ້ນຄືນ.';

  @override
  String get scanZoomHint => 'ແຕະດ້ານເພື່ອຂະຫຍາຍ ແລະ ແກ້ສີ';

  @override
  String get scanFaceEditorDone => 'ແລ້ວແລ້ວ';

  @override
  String get scanReportInaccurate => 'ລາຍງານການສະແກນທີ່ບໍ່ຖືກຕ້ອງ';

  @override
  String get scanReportSaved =>
      'ບັນທຶກການສະແກນໄວ້ໃນອຸປະກອນນີ້ແລ້ວ ເພື່ອຊ່ວຍປັບປຸງຕົວສະແກນ.';

  @override
  String get scanReportCopy => 'ສຳເນົາ';

  @override
  String get scanReportCopied => 'ສຳເນົາຂໍ້ມູນການສະແກນແລ້ວ';

  @override
  String get scanReportFailed => 'ບັນທຶກການສະແກນບໍ່ໄດ້.';

  @override
  String get scanIssueInnerCenters =>
      'ສະຕິກເກີຊິ້ນກາງບາງອັນເບິ່ງບໍ່ຖືກຕ້ອງ: ທຸກສີຕ້ອງມີຈຳນວນຊິ້ນກາງເທົ່າກັນ.';

  @override
  String get scanIssueEdges =>
      'ກວດສະຕິກເກີຊິ້ນຂອບທີ່ກະພິບ: ສີຂອງມັນບໍ່ເຂົ້າກັນ.';

  @override
  String solveTitle(int size) {
    return 'ແກ້ $size×$size';
  }

  @override
  String get resetView => 'ຕັ້ງມຸມມອງຄືນໃໝ່';

  @override
  String get holdTitle => 'ຖືລູກບາດແບບນີ້';

  @override
  String get holdFlipBack =>
      'ທ່ານສະແກນດ້ານລຸ່ມເປັນດ້ານສຸດທ້າຍ. ອຽງດ້ານເທິງເຂົ້າຫາທ່ານໜຶ່ງເທື່ອ ໃຫ້ດ້ານທຳອິດທີ່ສະແກນຫັນມາຫາທ່ານອີກ.';

  @override
  String get holdPromptScanned =>
      'ຖືລູກບາດຄືຕອນສະແກນດ້ານທຳອິດ: ດ້ານນັ້ນຫັນມາຫາທ່ານ, ດ້ານເກົ່າຢູ່ເທິງ.';

  @override
  String get holdReady => 'ພ້ອມແລ້ວ, ມາແກ້ກັນເລີຍ';

  @override
  String get timerNewScramble => 'ໂຈດສະຫຼັບໃໝ່';

  @override
  String get introDetailsToggle => 'ວິທີເຮັດວຽກ';

  @override
  String get glossaryDaisy =>
      'ດອກເດຊີ = ຊິ້ນກາງສີເຫຼືອງທີ່ມີຊິ້ນຂອບຂາວສີ່ຊິ້ນອ້ອມຮອບ ຄືດອກໄມ້.';

  @override
  String get glossaryPetal =>
      'ກີບ = ໜຶ່ງໃນຊິ້ນຂອບຂາວເຫຼົ່ານັ້ນ ໂດຍສະຕິກເກີສີຂາວຫັນຂຶ້ນ.';

  @override
  String get glossarySune =>
      'Sune = ຊື່ຂອງສູດສັ້ນ 7 ທ່າ ທີ່ບິດຊິ້ນມຸມເທິງຈົນດ້ານເທິງເຫຼືອງໝົດ.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = ສູດທີ່ປ່ຽນບ່ອນຊິ້ນສ່ວນດ້ານເທິງ; ຕົວອັກສອນບອກໃບ້ຮູບຮ່າງຂອງການປ່ຽນບ່ອນ.';

  @override
  String get glossaryHeadlights =>
      'ໄຟໜ້າ = ສະຕິກເກີສີດຽວກັນສອງອັນຢູ່ດ້ານດຽວກັນຂອງຊັ້ນເທິງ ຄືໄຟໜ້າລົດສອງດວງ.';

  @override
  String get glossaryParity =>
      'ແພຣິຕີ = ກໍລະນີທີ່ 3×3 ບໍ່ເຄີຍມີ ເຊັ່ນ ຊິ້ນຂອບປີ້ນພຽງຊິ້ນດຽວ. ບໍ່ແມ່ນຄວາມຜິດຂອງທ່ານ: ມີສູດພິເສດໜຶ່ງສູດແກ້ໄດ້.';

  @override
  String get glossaryOllPll =>
      'OLL = ເຮັດດ້ານເທິງໃຫ້ເຫຼືອງໝົດ. PLL = ແລ້ວຍ້າຍຊິ້ນສ່ວນດ້ານເທິງເຂົ້າບ່ອນ.';

  @override
  String get glossaryF2l =>
      'F2L = ສອງຊັ້ນທຳອິດ: ໃສ່ຊິ້ນມຸມຂາວແຕ່ລະຊິ້ນພ້ອມກັບຊິ້ນຂອບຊັ້ນກາງຂອງມັນ.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'ທ່າທີ $current / $total';
  }

  @override
  String get patternSuperflipSub => 'ຊິ້ນຂອບປີ້ນທຸກຊິ້ນ';

  @override
  String get settingsDailyReminder => 'ແຈ້ງເຕືອນປະຈຳວັນ';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'ເຕືອນເວລາ $time ຖ້າຍັງບໍ່ໄດ້ເຮັດສິ່ງທ້າທາຍຂອງມື້ນີ້';
  }

  @override
  String reminderEnabled(String time) {
    return 'ຕັ້ງເຕືອນໄວ້ເວລາ $time ທຸກມື້ແລ້ວ';
  }

  @override
  String get reminderPermissionDenied =>
      'ການແຈ້ງເຕືອນຖືກບລັອກ. ອະນຸຍາດໃຫ້ CubeMentor ໃນການຕັ້ງຄ່າໂທລະສັບເພື່ອຮັບການເຕືອນ.';

  @override
  String get reminderChannelName => 'ເຕືອນສິ່ງທ້າທາຍປະຈຳວັນ';

  @override
  String get reminderNotificationTitle => 'ສິ່ງທ້າທາຍປະຈຳວັນຂອງທ່ານລໍຖ້າຢູ່';

  @override
  String get reminderNotificationBody =>
      'ໂຈດໃໝ່ພ້ອມແລ້ວ. ໃຊ້ເວລາບໍ່ເທົ່າໃດນາທີກໍຮັກສາສະຖິຕິຕໍ່ເນື່ອງໄວ້ໄດ້!';

  @override
  String dailyReminderOffer(String time) {
    return 'ໃຫ້ເຕືອນເວລາ $time ສຳລັບສິ່ງທ້າທາຍມື້ອື່ນບໍ?';
  }

  @override
  String get dailyReminderOfferAction => 'ເຕືອນຂ້ອຍ';

  @override
  String get privacyRemindersTitle => 'ການເຕືອນ';

  @override
  String get privacyRemindersBody =>
      'ການເຕືອນປະຈຳວັນຈະປິດຢູ່ຈົນກວ່າທ່ານຈະເປີດ. ລະບົບໃນອຸປະກອນຂອງທ່ານເປັນຜູ້ຕັ້ງເວລາ; ບໍ່ມີການສົ່ງຫຍັງຫາພວກເຮົາ ຫຼື ໃຜທັງນັ້ນ. ທ່ານປິດໄດ້ທຸກເວລາໃນການຕັ້ງຄ່າ.';

  @override
  String get privacyDiagnosticsTitle => 'ລາຍງານການຂັດຂ້ອງ';

  @override
  String get privacyDiagnosticsBody =>
      'ແອັບບໍ່ມີບໍລິການລາຍງານການຂັດຂ້ອງຂອງຕົນເອງ. ຖ້າທ່ານອະນຸຍາດໃຫ້ໂທລະສັບແບ່ງປັນຂໍ້ມູນການໃຊ້ງານ ແລະ ການວິນິດໄສກັບ Google, Google Play ອາດໄດ້ຮັບລາຍງານການຂັດຂ້ອງ ແລະ ປະສິດທິພາບຕາມນະໂຍບາຍຂອງເຂົາເຈົ້າ; ພວກເຮົາເຫັນເປັນສະຖິຕິລວມເທົ່ານັ້ນ.';

  @override
  String get patternPlaySteps => 'ຫຼິ້ນເທື່ອລະຂັ້ນ';

  @override
  String get patternPreviewHint => 'ລາກເພື່ອໝຸນເບິ່ງລວດລາຍທຸກດ້ານ';

  @override
  String get scanPaintHint =>
      'ເລືອກສີຂ້າງລຸ່ມ ແລ້ວແຕະສະຕິກເກີເພື່ອທາສີ · ກົດດ້ານຄ້າງໄວ້ເພື່ອແກ້ໄຂແບບໃກ້ໆ';

  @override
  String get scanFaceEditorHint =>
      'ແຕະສະຕິກເກີເພື່ອທາສີ · ແຖບອ້ອມຂ້າງສະແດງດ້ານທີ່ຢູ່ຕິດກັນ';

  @override
  String get scanFriendlyRetry => 'ອອກມາບໍ່ຖືກບໍ? ບໍ່ຕ້ອງກັງວົນ, ລອງສະແກນໃໝ່';

  @override
  String get scanScanAgain => 'ສະແກນອີກເທື່ອໜຶ່ງ';

  @override
  String get solveSomethingWrong => 'ມີຫຍັງຜິດພາດບໍ?';

  @override
  String get solveRescanBody =>
      'ເລີ່ມແລ້ວແຕ່ສັບສົນບໍ? ສະແກນຄືນຕອນນີ້ ທ່ານຈະໄດ້ວິທີແກ້ທີ່ສັ້ນກວ່າເກົ່າອີກ!';

  @override
  String get solveRescanNow => 'ສະແກນຄືນຕອນນີ້';

  @override
  String get solveKeepGoing => 'ເຮັດຕໍ່ໄປ';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ແກ້ແລ້ວໃນ $count ທ່າ!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ເຮັດລວດລາຍແລ້ວໃນ $count ທ່າ!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody => 'ງາມຫຼາຍ! ໝຸນລູກບາດ ແລ້ວຊົມໃຫ້ຄົບທຸກດ້ານ.';

  @override
  String get solvedCelebrationBody => 'ເກັ່ງຫຼາຍ! ທຸກດ້ານກັບມາເປັນສີດຽວແລ້ວ.';

  @override
  String get celebrationContinue => 'ສຸດຍອດເລີຍ!';

  @override
  String get homePlay3d => 'ຫຼິ້ນແບບ 3D';

  @override
  String get infoMore => 'ບອກເພີ່ມເຕີມ';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ກຳລັງປົດລັອກບົດຮຽນ ແລະ ລວດລາຍຟຣີເພີ່ມອີກ $count ລາຍການ…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'ເທິງ: $top · ໜ້າ: $front';
  }

  @override
  String get chunkTopTurn => 'ໝຸນຊັ້ນເທິງ';

  @override
  String get chunkCubeTurn => 'ໝຸນທັງລູກບາດ';

  @override
  String get chunkRightTrigger => 'ຂໍຂວາ';

  @override
  String get chunkLeftTrigger => 'ຂໍຊ້າຍ';

  @override
  String get chunkDownTrigger => 'ທ່າບິດມຸມ';

  @override
  String get chunkTuckIn => 'ສອດເຂົ້າ';

  @override
  String get chunkHalfTurn => 'ໝຸນສອງເທື່ອ';

  @override
  String get chunkYellowCross => 'ທ່າສ້າງກາກະບາດ';

  @override
  String get chunkSune => 'ປາໝຸນຕົວ';

  @override
  String get chunkEdgeSwap => 'ທ່າປ່ຽນບ່ອນຂອບ';

  @override
  String get chunkCornerCycle => 'ມ້າໝຸນຊິ້ນມຸມ';

  @override
  String get chunkEdgeRight => 'ເລື່ອນຂວາ';

  @override
  String get chunkEdgeLeft => 'ເລື່ອນຊ້າຍ';

  @override
  String get chunkTPerm => 'ທ່າປ່ຽນບ່ອນຕົວ T';

  @override
  String get chunkUPerm => 'ມ້າໝຸນຊິ້ນຂອບ';

  @override
  String get chunkYPerm => 'ໂດດຂວາງແຈ';

  @override
  String get chunkCenterCycle => 'ທ່າສັບຊິ້ນກາງ';

  @override
  String get chunkCenterBar => 'ເລື່ອນແຖບ';

  @override
  String get chunkEdgePair => 'ຮູດຊິບຂອບ';

  @override
  String get chunkEdgeLast => 'ຮູດຊິບປິດທ້າຍ';

  @override
  String get chunkParity => 'ແກ້ຂອບປີ້ນ';

  @override
  String get chunkPllParity => 'ແກ້ຂອບສະຫຼັບບ່ອນ';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index ຈາກ $count';
  }

  @override
  String get capCubeTurn => 'ໝຸນທັງລູກບາດຕາມລູກສອນ: ແຕ່ລະຊັ້ນຍັງຄືເກົ່າ.';

  @override
  String get capTopTurn => 'ໝຸນສະເພາະຊັ້ນເທິງເພື່ອກຽມທ່າຕໍ່ໄປ.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'ໝຸນສະເພາະຊັ້ນເທິງຈົນຊິ້ນຂອບສີ$piece ຢູ່ເໜືອຊິ້ນກາງສີ$center ພໍດີ.';
  }

  @override
  String capCrossDrop(String center) {
    return 'ໝຸນດ້ານສີ$center ສອງເທື່ອ: ຊິ້ນຂອບຈະລົງໄປຢູ່ຂ້າງຊິ້ນກາງສີຂາວ.';
  }

  @override
  String capCrossLift(String piece) {
    return 'ຜິດບ່ອນແລ້ວ! ໝຸນດ້ານນັ້ນສອງເທື່ອເພື່ອຍົກຊິ້ນຂອບສີ$piece ຂຶ້ນຊັ້ນເທິງ.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'ຍົກຊິ້ນຂອບສີ$piece ຂຶ້ນຊັ້ນເທິງ: ດ້ານຂ້າງຂຶ້ນ, ໝຸນດ້ານເທິງ, ດ້ານຂ້າງກັບລົງ.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'ຊິ້ນຂອບສີ$piece ປີ້ນຫົວຢູ່. ໝຸນດ້ານໜ້າໜຶ່ງເທື່ອເພື່ອດັນມັນອອກ.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'ໝຸນສະເພາະຊັ້ນເທິງຈົນຊິ້ນຂອບສີ$piece ຢູ່ເທິງຂວາ ໂດຍສະຕິກເກີສີຂາວຫັນໄປທາງຂວາ.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'ໝຸນດ້ານຂວາລົງ: ຊິ້ນຂອບຍ້າຍໄປຢູ່ຂ້າງຊິ້ນກາງສີ$center.';
  }

  @override
  String get capCrossSideIn =>
      'ໝຸນດ້ານໜ້າໜຶ່ງເທື່ອ: ຊິ້ນຂອບລົງບ່ອນໂດຍສີຂາວຫັນລົງ.';

  @override
  String get capCrossSideRestore =>
      'ໝຸນດ້ານຂວາກັບຂຶ້ນ ເພື່ອໃຫ້ຊິ້ນທີ່ວາງແລ້ວກັບບ່ອນ.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'ໝຸນສະເພາະຊັ້ນເທິງຈົນຊິ້ນມຸມສີ$piece ຢູ່ເໜືອຊ່ອງຂອງມັນ ລະຫວ່າງສີ$a ແລະ ສີ$b.';
  }

  @override
  String get capCornerTuck =>
      'ສອດເຂົ້າໄປ: ດ້ານຂວາຂຶ້ນ, ດ້ານເທິງຫຼົບໄປ, ດ້ານຂວາລົງ. ສີຂາວຈະໄປຢູ່ລຸ່ມ.';

  @override
  String get capCornerRepeat =>
      'ເຮັດທ່າເກົ່າອີກ: ແຕ່ລະເທື່ອບິດຊິ້ນມຸມໜ້ອຍໜຶ່ງ. ໃຫ້ຊ່ອງຢູ່ໜ້າຂວາໄວ້.';

  @override
  String capCornerPop(String piece) {
    return 'ຊິ້ນມຸມສີ$piece ຄາຢູ່ໃນຊ່ອງຂອງມັນ. ທ່າທຳອິດນີ້ດັນມັນອອກຂຶ້ນຊັ້ນເທິງ.';
  }

  @override
  String capCornerLast(String piece) {
    return 'ທ່າສຸດທ້າຍ: ຊິ້ນມຸມສີ$piece ລົງຊ່ອງໂດຍສີຂາວຫັນລົງ!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'ໝຸນສະເພາະຊັ້ນເທິງຈົນສີດ້ານໜ້າຂອງຊິ້ນຂອບສີ$piece ກົງກັບຊິ້ນກາງສີ$center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'ຕອນທີ 1: ຍ້າຍຊິ້ນຂອບສີ$piece ຫຼົບໄປ ແລ້ວຍົກຊິ້ນມຸມຂອງຊ່ອງຂຶ້ນຊັ້ນເທິງ.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'ຕອນທີ 2: ພາຊິ້ນມຸມກັບລົງ ແລ້ວຊິ້ນຂອບຈະລົງຊ່ອງສີ$a–$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'ຊິ້ນຂອບສີ$piece ຄາຢູ່ໃນຊ່ອງຂອງມັນ. ສົ່ງຊິ້ນຂອບເທິງອັນໃດກໍໄດ້ລົງໄປດັນມັນອອກ.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'ຕອນນີ້ຊິ້ນຂອບສີ$piece ຢູ່ຊັ້ນເທິງແລ້ວ: ຈັດໃຫ້ກົງ ແລ້ວສົ່ງລົງຄືເກົ່າ.';
  }

  @override
  String get capYellowAimL =>
      'ໝຸນສະເພາະຊັ້ນເທິງໃຫ້ຮູບ L ສີເຫຼືອງຊີ້ໄປທາງຫຼັງຊ້າຍ.';

  @override
  String get capYellowAimLine =>
      'ໝຸນສະເພາະຊັ້ນເທິງໃຫ້ເສັ້ນສີເຫຼືອງວາງຈາກຊ້າຍໄປຂວາ.';

  @override
  String get capYellowDot =>
      'ຈຸດ: ມີແຕ່ຊິ້ນກາງທີ່ເຫຼືອງ. ໜຶ່ງຮອບຈະປ່ຽນເປັນຮູບ L.';

  @override
  String get capYellowL => 'ຮູບ L: ຮອບນີ້ຈະປ່ຽນເປັນເສັ້ນຊື່.';

  @override
  String get capYellowLine => 'ເສັ້ນຊື່: ຮອບສຸດທ້າຍ ແລ້ວກາກະບາດເຫຼືອງກໍແລ້ວ!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'ໝຸນສະເພາະຊັ້ນເທິງຈົນຊິ້ນຂອບສອງຊິ້ນກົງ ເຊັ່ນ ຊິ້ນຂອບສີ$piece ກັບສີ$center. ກົງສອງຊິ້ນແລ້ວ, ດີຫຼາຍ!';
  }

  @override
  String get capEdgesSwap =>
      'ຊິ້ນຂອບຫຼັງ ແລະ ຂວາກົງແລ້ວ: ທ່າປ່ຽນບ່ອນຂອບຈະແລກຊິ້ນໜ້າກັບຊ້າຍ.';

  @override
  String get capEdgesOpposite =>
      'ມີແຕ່ຊິ້ນຂອບທີ່ຢູ່ກົງຂ້າມກັນທີ່ກົງ. ປ່ຽນບ່ອນຈາກບ່ອນນີ້ໜຶ່ງເທື່ອ ແລ້ວສອງຊິ້ນທີ່ຕິດກັນຈະກົງ.';

  @override
  String capCornersHome(String piece) {
    return 'ຊິ້ນມຸມສີ$piece ຖືກບ່ອນແລ້ວ. ໃຫ້ມັນຢູ່ໜ້າຂວາລະຫວ່າງທີ່ອີກສາມຊິ້ນວົນໄປ.';
  }

  @override
  String get capCornersNone =>
      'ຍັງບໍ່ມີຊິ້ນມຸມເຫຼືອງຖືກບ່ອນ. ວົນຈາກບ່ອນນີ້ໜຶ່ງຮອບຈະພາເຂົ້າບ່ອນໄດ້ໜຶ່ງຊິ້ນ.';

  @override
  String capTwist(String piece) {
    return 'ທ່າບິດລົງສອງເທື່ອ: ຊິ້ນມຸມສີ$piece ບິດໄປໜຶ່ງຂັ້ນ. ເຮັດຊ້ຳເທື່ອລະຄູ່ຈົນສີເຫຼືອງຂຶ້ນ.';
  }

  @override
  String get capTwistKeepGoing =>
      'ເຮັດຕໍ່ໄປ! ຕອນນີ້ດ້ານລຸ່ມເບິ່ງຫຍຸ້ງ; ມັນຈະເຂົ້າບ່ອນເອງພ້ອມຊິ້ນມຸມສຸດທ້າຍ.';

  @override
  String get capTwistDone => 'ສີເຫຼືອງຂຶ້ນແລ້ວ: ຊິ້ນມຸມນີ້ແລ້ວ!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'ຊິ້ນຂອບສີ$piece ຢູ່ລຸ່ມແຕ່ຜິດບ່ອນ. ຍົກຂຶ້ນຊັ້ນເທິງ, ຈັດໃຫ້ຢູ່ເໜືອຊິ້ນກາງສີ$center ແລ້ວເອົາລົງ.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'ຊິ້ນຂອບສີ$piece ຢູ່ຊັ້ນເທິງ ແຕ່ສີຂາວຫັນອອກຂ້າງ. ພາມັນໄປເທິງຂວາ ແລ້ວດ້ານຂວາລົງ, ດ້ານໜ້າ, ດ້ານຂວາຂຶ້ນ: ມັນຈະລົງໄປຂ້າງຊິ້ນກາງສີ$center.';
  }

  @override
  String get stepCrossWrongSlot => 'ຊິ້ນຂອບຢູ່ຜິດບ່ອນ';

  @override
  String get stepCrossFlipped => 'ຊິ້ນຂອບປີ້ນຢູ່ກັບບ່ອນ';

  @override
  String get stepCrossTopSide => 'ສີຂາວຫັນອອກຂ້າງ';

  @override
  String get stepCrossTopSideBody =>
      'ຊິ້ນຂອບຂາວຢູ່ຊັ້ນເທິງທີ່ສະຕິກເກີຂາວຫັນອອກຂ້າງ ຖ້າໝຸນສອງເທື່ອຈະລົງໄປແບບປີ້ນ. ໃຫ້ຖືຊິ້ນກາງຂອງອີກສີໜຶ່ງໄວ້ດ້ານໜ້າ ແລ້ວໝຸນຊັ້ນເທິງຈົນຊິ້ນຂອບຢູ່ເທິງຂວາ ໂດຍສີຂາວຫັນຂວາ. ຈາກນັ້ນໝຸນດ້ານຂວາລົງ, ໝຸນດ້ານໜ້າໜຶ່ງເທື່ອ ແລ້ວໝຸນດ້ານຂວາກັບຂຶ້ນ.';

  @override
  String get stepCornersFacing => 'ສີຂາວຫັນມາຫາທ່ານ';

  @override
  String get stepCornersStuck => 'ຊິ້ນມຸມຄາຢູ່ຂ້າງລຸ່ມ';

  @override
  String get stepMiddleStuck => 'ຊິ້ນຂອບຄາຢູ່ໃນຊ່ອງ';

  @override
  String get stepYellowLine => 'ກໍລະນີ: ເສັ້ນຊື່';

  @override
  String get stepYellowL => 'ກໍລະນີ: ຮູບ L';

  @override
  String get stepYellowDot => 'ກໍລະນີ: ຈຸດ';

  @override
  String get stepEdgesAdjacent => 'ກົງສອງຊິ້ນທີ່ຕິດກັນ';

  @override
  String get stepEdgesOpposite => 'ກົງສອງຊິ້ນທີ່ກົງຂ້າມກັນ';

  @override
  String get stepCornersTwice => 'ວົນສອງເທື່ອ';

  @override
  String get stepCornersNoneHome => 'ຍັງບໍ່ມີຊິ້ນມຸມຖືກບ່ອນ';

  @override
  String get stepTwistMore => 'ຊິ້ນມຸມທີ່ຕ້ອງເຮັດສີ່ເທື່ອ';

  @override
  String get stepTwoSuneTwice => 'ຫັນຂຶ້ນໜຶ່ງຊິ້ນ ແບບກັບດ້ານ';

  @override
  String get lessonChallengeTitle => 'ສິ່ງທ້າທາຍກັບລູກບາດຈິງ';

  @override
  String lessonChallenge(String stage) {
    return 'ສະຫຼັບລູກບາດຂອງທ່ານເອງ ແລ້ວແກ້ຈົນຮອດຂັ້ນ “$stage” ໃຫ້ຄົບ 5 ເທື່ອກ່ອນບົດຮຽນຕໍ່ໄປ!';
  }

  @override
  String get lessonChallengeIntro =>
      'ຈັບລູກບາດຂຶ້ນມາ ແລ້ວລອງແຕ່ລະທ່າໃນບົດນີ້ 5 ເທື່ອ ຈົນມືຈື່ໄດ້ເອງ.';

  @override
  String get lessonChallengeScan => 'ສະແກນລູກບາດຈິງຂອງຂ້ອຍ';

  @override
  String get lessonChallengeOnScreen => 'ລູກບາດທີ່ສະຫຼັບແລ້ວໃນໜ້າຈໍ';

  @override
  String get lessonShowWord => 'ສະແດງຄຳສັບໃໝ່';

  @override
  String get introAlgorithmsHeading => 'ສູດໃນບົດຮຽນນີ້';

  @override
  String get lessonReplay => 'ຫຼິ້ນບົດຮຽນຄືນ';

  @override
  String get cubeSecretsTitle => 'ຄວາມລັບຂອງລູກບາດ';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ຄົ້ນພົບແລ້ວ $count ຂໍ້',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'ທຸກວິດີໂອທີ່ທ່ານເບິ່ງຈົນຈົບໃນ CubeMentor ຈະເປີດເຜີຍຄວາມລັບໃໝ່ຂອງລູກບາດ. ທ່ານຈະຄົ້ນພົບໄດ້ຈັກຂໍ້?';

  @override
  String get cubeSecretsCompare =>
      'ລອງທຽບກັບໝູ່ — ເຂົາເຈົ້າອາດເປີດຄວາມລັບໄດ້ຫຼາຍກວ່າທ່ານແລ້ວ ແລະ ທ່ານແນມເບິ່ງຂອງເຂົາເຈົ້າໄດ້!';

  @override
  String cubeSecretsNumber(int number) {
    return 'ຄວາມລັບຂໍ້ທີ $number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'ຄວາມລັບຕໍ່ໄປ: ຂໍ້ທີ $number';
  }

  @override
  String get cubeSecretsNextBody =>
      'ມີຄວາມລັບໃໝ່ເຊື່ອງຢູ່ນີ້ ລໍຖ້າໃຫ້ເປີດເຜີຍ.';

  @override
  String cubeSecretsWatch(int number) {
    return 'ເບິ່ງວິດີໂອເພື່ອເປີດຄວາມລັບຂໍ້ທີ $number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'ປົດລັອກຄວາມລັບແລ້ວ! (ຂໍ້ທີ $number)';
  }

  @override
  String get cubeSecretsThanks =>
      'ດີຫຼາຍ! ຂອບໃຈທີ່ເບິ່ງ, ທ່ານຫາກໍປົດລັອກຄວາມລັບໃໝ່ຂອງລູກບາດ!';

  @override
  String get cubeSecretsAwesome => 'ສຸດຍອດເລີຍ!';

  @override
  String get cubeSecretsNoVideo => 'ຕອນນີ້ບໍ່ມີວິດີໂອ. ລອງໃໝ່ອີກຈັກໜ້ອຍ!';

  @override
  String get cubeSecretsAllFound =>
      'ຕອນນີ້ທ່ານເປີດຄວາມລັບຄົບທຸກຂໍ້ແລ້ວ. ຫຼິ້ນລູກບາດຕໍ່ໄປເດີ!';

  @override
  String get cubeSecret1 =>
      'ລູກບາດ 3×3 ສະຫຼັບໄດ້ 43,252,003,274,489,856,000 ແບບທີ່ບໍ່ຊ້ຳກັນ. ຖ້າເບິ່ງວິນາທີລະແບບ ຈະຕ້ອງໃຊ້ເວລາປະມານ 1.4 ລ້ານລ້ານປີ: ປະມານ 100 ເທົ່າຂອງອາຍຸຈັກກະວານ!';

  @override
  String get cubeSecret2 =>
      'ລູກບາດ 3×3 ບໍ່ວ່າຈະສະຫຼັບແບບໃດກໍແກ້ໄດ້ໃນ 20 ທ່າ ຫຼື ໜ້ອຍກວ່າ. ການພິສູດເລື່ອງນີ້ໃນປີ 2010 ໃຊ້ຄອມພິວເຕີທີ່ Google ມອບໃຫ້ ຄິດເປັນເວລາປະມວນຜົນປະມານ 35 ປີ!';

  @override
  String get cubeSecret3 =>
      'ໃນປີ 2024 ຫຸ່ນຍົນຝີມືວິສະວະກອນຂອງ Mitsubishi Electric ແກ້ລູກບາດໄດ້ໃນ 0.305 ວິນາທີ: ໄວພໍໆກັບການກະພິບຕາ!';

  @override
  String get cubeSecret4 =>
      'ແອເນີ ຣູບິກ ຜູ້ປະດິດລູກບາດ ຕ້ອງໃຊ້ເວລາຫຼາຍກວ່າໜຶ່ງເດືອນ ຈຶ່ງແກ້ປິດສະໜາຂອງຕົນເອງໄດ້ເປັນເທື່ອທຳອິດ.';

  @override
  String get cubeSecret5 =>
      'ເຮັດຊຸດທ່າໝຸນໃດກໍໄດ້ຊ້ຳໄປເລື້ອຍໆ ລູກບາດຈະກັບມາແກ້ແລ້ວສະເໝີ. ຊຸດທີ່ຍາວທີ່ສຸດກໍເຮັດຊ້ຳບໍ່ເກີນ 1,260 ຮອບ!';

  @override
  String get cubeSecret6 =>
      'ຍອດນັກແກ້ລູກບາດແບບປິດຕາຈື່ລູກບາດທີ່ສະຫຼັບແລ້ວໄດ້ຫຼາຍກວ່າ 60 ລູກ ແລ້ວປິດຕາແກ້ທັງໝົດໃນເວລາບໍ່ຮອດໜຶ່ງຊົ່ວໂມງ.';

  @override
  String get cubeSecret7 =>
      'ລອງແກະລູກບາດອອກແລ້ວປະກອບຄືນແບບສຸ່ມ: ມີພຽງ 1 ໃນ 12 ເທື່ອເທົ່ານັ້ນທີ່ຍັງແກ້ໄດ້.';

  @override
  String get cubeSecret8 =>
      'ມີພຽງປະມານ 490 ລ້ານຮູບແບບທີ່ຕ້ອງໃຊ້ຄົບ 20 ທ່າແທ້ໆ. ທຽບກັບທັງໝົດ 43 ລ້ານລ້ານລ້ານແບບ ກໍປະມານ 1 ໃນ 90 ຕື້ເທົ່ານັ້ນ!';

  @override
  String get cubeSecret9 =>
      'ໃນປີ 2019 ມືຫຸ່ນຍົນທີ່ OpenAI ຝຶກສອນ ຮຽນຮູ້ການແກ້ລູກບາດດ້ວຍມືດຽວ ເຖິງຈະໃສ່ຖົງມືຢາງ ຫຼື ຖືກຕຸກກະຕາຢີຣາຟຈີ້ກໍຕາມ!';

  @override
  String get cubeSecret10 =>
      'ໃນປີ 1981 ແພດຕຣິກ ບອດເຊີດ ອາຍຸ 12 ປີ ຂຽນປຶ້ມສອນວິທີແກ້ລູກບາດ ແລະ ຂາຍໄດ້ຫຼາຍກວ່າໜຶ່ງລ້ານຫົວ!';

  @override
  String get cubeSecret11 =>
      'ເຮັດ R U R\' U\' ຕິດຕໍ່ກັນຫົກເທື່ອ ແລ້ວລູກບາດຈະກັບມາຢູ່ຈຸດເລີ່ມພໍດີ. ລອງເລີຍດຽວນີ້!';

  @override
  String get cubeSecret12 =>
      'ໃນປີ 2019 AI ຊື່ DeepCubeA ສອນຕົນເອງໃຫ້ແກ້ລູກບາດໄດ້ໂດຍບໍ່ມີຄຳແນະນຳຈາກມະນຸດເລີຍ ແລະ ມັກຊອກຫາວິທີແກ້ທີ່ສັ້ນທີ່ສຸດພົບ.';

  @override
  String get cubeSecret13 =>
      'ໃນປີ 2023 ແມັກສ໌ ພາກ ແກ້ 3×3 ໄດ້ໃນ 3.13 ວິນາທີໃນການແຂ່ງຂັນທາງການ. ຕອນນີ້ນັກແກ້ທີ່ເກັ່ງທີ່ສຸດໃຊ້ເວລາແຕ່ປະມານ 3 ວິນາທີ!';

  @override
  String get cubeSecret14 =>
      'ລາຍ “ຊູເປີຟລິບ” ມີຊິ້ນຂອບປີ້ນທຸກຊິ້ນ ແຕ່ສ່ວນອື່ນເບິ່ງຄືແກ້ແລ້ວ. ໃນປີ 1995 ມັນເປັນຮູບແບບທຳອິດທີ່ພິສູດໄດ້ວ່າຕ້ອງໃຊ້ຄົບ 20 ທ່າ.';

  @override
  String get cubeSecret15 =>
      'ໃນປີ 2015 ລູຄັສ ເອັດເຕີ ອາຍຸ 14 ປີ ເປັນຄົນທຳອິດທີ່ແກ້ລູກບາດໄດ້ຕ່ຳກວ່າ 5 ວິນາທີໃນການແຂ່ງຂັນ: 4.90!';

  @override
  String get cubeSecret16 =>
      'Masterpiece Cube ສ້າງຂຶ້ນໃນປີ 1995 ດ້ວຍຄຳແທ້ ແລະ ເພັດພອຍ 185 ກະລັດ ມີມູນຄ່າປະເມີນ 1.5 ລ້ານໂດລາ.';

  @override
  String get cubeSecret17 =>
      'ໃນປີ 1981 ນັກຄະນິດສາດພິສູດໄດ້ພຽງວ່າລູກບາດທຸກແບບແກ້ໄດ້ໃນ 52 ທ່າ. ກວ່າຈະຫຼຸດຕົວເລກລົງເຫຼືອ 20 ຕ້ອງໃຊ້ເວລາອີກເກືອບ 30 ປີ.';

  @override
  String get cubeSecret18 =>
      'ໃນປີ 2014 CubeStormer 3 ຫຸ່ນຍົນທີ່ສ້າງຈາກຕົວຕໍ່ LEGO ກັບສະມາດໂຟນ ແກ້ລູກບາດໄດ້ໃນ 3.253 ວິນາທີ.';

  @override
  String get cubeSecret19 =>
      'ໃນປີ 2017 ເກຣກົວ ເຟນນິກ ນັກສ້າງປິດສະໜາຊາວຝຣັ່ງ ສ້າງລູກບາດ 33×33×33 ທີ່ໝຸນໄດ້ແທ້ ມີຫຼາຍກວ່າ 6,000 ຊິ້ນ!';

  @override
  String get cubeSecret20 =>
      'ແອເນີ ຣູບິກ ສ້າງລູກບາດໜ່ວຍທຳອິດຈາກໄມ້ໃນປີ 1974 ເພື່ອຊ່ວຍໃຫ້ນັກສຶກສາອອກແບບເຂົ້າໃຈການເຄື່ອນທີ່ຂອງວັດຖຸໃນ 3D.';

  @override
  String get cubeSecret21 =>
      'ການແຂ່ງຂັນຊິງແຊ້ມໂລກຄັ້ງທຳອິດ ທີ່ບູດາເປສໃນປີ 1982 ຊະນະກັນດ້ວຍເວລາ 22.95 ວິນາທີ. ທຸກມື້ນີ້ເດັກນ້ອຍຫຼາຍພັນຄົນເຮັດໄດ້ໄວກວ່ານັ້ນ.';

  @override
  String get cubeSecret22 =>
      'ມີຄົນແກ້ລູກບາດຢູ່ໃຕ້ນ້ຳດ້ວຍການກັ້ນຫາຍໃຈເທື່ອດຽວມາແລ້ວ ແລະ Guinness World Records ກໍບັນທຶກໄວ້ວ່າໃຜແກ້ໄດ້ຫຼາຍທີ່ສຸດ.';

  @override
  String get cubeSecret23 =>
      'ເຊວ ຈ້ຽນອວີ ນັກແກ້ລູກບາດຊາວຈີນ ສ້າງສະຖິຕິ Guinness World Record ດ້ວຍການແກ້ລູກບາດສາມໜ່ວຍໄປພ້ອມກັບໂຍນສະຫຼັບມື!';

  @override
  String get cubeSecret24 =>
      'ໂທນີ ຟິດເຊີ ສ້າງ 3×3 ຍັກທີ່ແຕ່ລະດ້ານຍາວເກີນ 1.5 ແມັດ ແລະ ໝຸນໄດ້ແທ້ໆ!';

  @override
  String get cubeSecret25 =>
      'ການແກ້ລູກບາດດ້ວຍຕີນເຄີຍເປັນລາຍການແຂ່ງຂັນທາງການຈົນຮອດປີ 2019 ແລະ “ນັກແກ້ດ້ວຍຕີນ” ທີ່ເກັ່ງທີ່ສຸດໃຊ້ເວລາບໍ່ຮອດ 20 ວິນາທີ!';

  @override
  String get cubeSecret26 =>
      'ຖ້າມີໃຜບິດຊິ້ນມຸມພຽງຊິ້ນດຽວຢູ່ກັບບ່ອນ ລູກບາດນັ້ນຈະແກ້ບໍ່ໄດ້ອີກເລີຍ ບໍ່ວ່າຈະໝຸນຈັກທ່າກໍຕາມ.';

  @override
  String get cubeSecret27 =>
      'ໃນ 3×3 ທ່ານບໍ່ມີທາງປ່ຽນບ່ອນພຽງສອງຊິ້ນໂດຍບໍ່ກະທົບສ່ວນອື່ນ: ການປ່ຽນບ່ອນເກີດເປັນຄູ່ສະເໝີ.';

  @override
  String get cubeSecret28 =>
      'ໃນໜັງປີ 2006 ເລື່ອງ “The Pursuit of Happyness” ຕົວລະຄອນຂອງວິວ ສະມິດ ເຮັດໃຫ້ວ່າທີ່ເຈົ້ານາຍປະທັບໃຈດ້ວຍການແກ້ລູກບາດໃນລົດແທັກຊີ.';

  @override
  String get cubeSecret29 =>
      'ໃນໜັງ WALL-E (2008) ຂອງ Pixar ຫຸ່ນຍົນໂຕນ້ອຍເອົາລູກບາດໃຫ້ EVE ເບິ່ງ ແລ້ວນາງກໍແກ້ແລ້ວໃນພິບຕາ.';

  @override
  String get cubeSecret30 =>
      'ໃນປີ 2014 Google ສະຫຼອງວັນເກີດຄົບ 40 ປີຂອງລູກບາດດ້ວຍ Doodle ທີ່ໝຸນຫຼິ້ນໄດ້ແທ້.';

  @override
  String get cubeSecret31 =>
      'ເຈສຊິກາ ຟຣິດຣິກ ຜູ້ເຮັດໃຫ້ວິທີແກ້ໄວທີ່ນິຍົມທີ່ສຸດໂດ່ງດັງ ເປັນອາຈານມະຫາວິທະຍາໄລທີ່ສຶກສາຂໍ້ຄວາມເຊື່ອງໃນພາບດິຈິຕອນ.';

  @override
  String get cubeSecret32 =>
      'ໃນປີ 1976 ເທຣຸໂຕຊິ ອິຊິເງະ ຈົດສິດທິບັດລູກບາດທີ່ເກືອບຄືກັນໃນຍີ່ປຸ່ນ ໂດຍຄິດຂຶ້ນເອງທັງໝົດ.';

  @override
  String get cubeSecret33 =>
      'ກັບໄປປີ 1972 ກ່ອນຈະມີ 3×3 ແລຣີ ນິໂຄລສ໌ ຈົດສິດທິບັດປິດສະໜາ 2×2 ທີ່ຊິ້ນສ່ວນຕິດກັນດ້ວຍແມ່ເຫຼັກ.';

  @override
  String get cubeSecret34 =>
      'ໃນລາຍການ Fewest Moves ຜູ້ແຂ່ງມີເວລາໜຶ່ງຊົ່ວໂມງ ພ້ອມປາກກາ ແລະ ເຈ້ຍ ເພື່ອຊອກຫາວິທີແກ້ທີ່ສັ້ນທີ່ສຸດ. ສະຖິຕິແມ່ນພຽງ 16 ທ່າ!';

  @override
  String get cubeSecret35 =>
      'ລູກບາດທີ່ສະຫຼັບແບບສຸ່ມສ່ວນຫຼາຍ ມີວິທີແກ້ທີ່ສັ້ນທີ່ສຸດ 18 ທ່າພໍດີ.';

  @override
  String get cubeSecret36 =>
      'ຖ້ານັບສະເພາະການໝຸນໜຶ່ງສ່ວນສີ່ຮອບ ໂດຍເຄິ່ງຮອບນັບເປັນສອງທ່າ ລູກບາດທຸກແບບແກ້ໄດ້ໃນ 26 ທ່າ. ເລື່ອງນີ້ພິສູດໄດ້ໃນປີ 2014.';

  @override
  String get cubeSecret37 =>
      'ລູກບາດ 4×4 ມີປະມານ 7.4 × 10^45 ຮູບແບບ: ຕົວເລກທີ່ຍາວເຖິງ 46 ຫຼັກ!';

  @override
  String get cubeSecret38 =>
      '7×7 ລູກບາດໃຫຍ່ທີ່ສຸດໃນການແຂ່ງຂັນທາງການ ມີຮູບແບບຫຼາຍຈົນຕົວເລກຍາວເຖິງ 161 ຫຼັກ.';

  @override
  String get cubeSecret39 =>
      'ໃນປີ 2013 ແມັດສ໌ ວາລກ໌ ເປັນຄົນທຳອິດທີ່ແກ້ໄດ້ໄວກວ່າ 6 ວິນາທີໃນການແຂ່ງຂັນ ດ້ວຍເວລາ 5.55.';

  @override
  String get cubeSecret40 =>
      'ໃນປີ 2018 ຕູ້ ອວີເຊິງ ແກ້ລູກບາດໄດ້ໃນ 3.47 ວິນາທີ ແລະ ສະຖິຕິໂລກນັ້ນຢູ່ໄດ້ເກືອບຫ້າປີ.';

  @override
  String get cubeSecret41 =>
      'ສະຖິຕິໂລກຂອງ 2×2 ລົງມາຕ່ຳກວ່າເຄິ່ງວິນາທີແລ້ວ. ກະພິບຕາກໍພາດແລ້ວ!';

  @override
  String get cubeSecret42 =>
      'ຍອດນັກແກ້ແບບປິດຕາຈື່ ແລະ ແກ້ 3×3 ແລ້ວໃນເວລາລວມບໍ່ຮອດ 15 ວິນາທີ ນັບເວລາຈື່ນຳ!';

  @override
  String get cubeSecret43 =>
      'ນັກແກ້ແບບປິດຕາປ່ຽນຊິ້ນສ່ວນເປັນຕົວອັກສອນ ແລ້ວປ່ຽນຕົວອັກສອນເປັນຄຳ ແລະ ເລື່ອງຕະຫຼົກໆ ເພື່ອຈື່ໂຈດສະຫຼັບໄດ້ທັງໝົດ.';

  @override
  String get cubeSecret44 =>
      'ໃນປີ 2016 ຫຸ່ນຍົນ Sub1 Reloaded ເປັນເຄື່ອງຈັກທຳອິດທີ່ແກ້ລູກບາດໄດ້ຕ່ຳກວ່າໜຶ່ງວິນາທີ: 0.637!';

  @override
  String get cubeSecret45 =>
      'ໃນປີ 2018 ນັກສຶກສາ MIT ສອງຄົນສ້າງຫຸ່ນຍົນທີ່ແກ້ລູກບາດໄດ້ໃນ 0.38 ວິນາທີ.';

  @override
  String get cubeSecret46 =>
      'ອອສກາ ຟານ ເດເວນເຕີ ອອກແບບລູກບາດ 17×17×17 ທີ່ໝຸນໄດ້ແທ້ໃນປີ 2011 ໂດຍພິມເທື່ອລະຊິ້ນດ້ວຍເຄື່ອງພິມ 3D.';

  @override
  String get cubeSecret47 =>
      'ຖ້ານັບທິດຂອງຮູບເທິງຊິ້ນກາງນຳ 3×3 ຈະມີຮູບແບບຫຼາຍກວ່າລູກບາດທຳມະດາ 2,048 ເທົ່າ.';

  @override
  String get cubeSecret48 =>
      'ເມກາມິງຊ໌ມີ 12 ດ້ານ ແລະ ປະມານ 10^68 ຮູບແບບ: ຕົວເລກທີ່ຍາວ 69 ຫຼັກ.';

  @override
  String get cubeSecret49 =>
      'ລູກບາດ 2×2 ມີ 3,674,160 ຮູບແບບ ແລະ ທຸກແບບແກ້ໄດ້ໃນ 11 ທ່າ ຫຼື ໜ້ອຍກວ່າ.';

  @override
  String get cubeSecret50 =>
      'ນັກຄະນິດສາດໃຊ້ລູກບາດສອນ “ທິດສະດີກຸ່ມ” ເຊິ່ງເປັນຄະນິດສາດກ່ຽວກັບການກະທຳທີ່ເອົາມາຕໍ່ກັນ ແລະ ເຮັດກັບຄືນໄດ້.';

  @override
  String get cubeSecret51 =>
      'ຈາກລູກບາດທີ່ແກ້ແລ້ວ ໝຸນທ່າດຽວໄດ້ 18 ແບບ ແລະ ພໍໝຸນຄົບສອງທ່າກໍມີຮູບແບບຕ່າງກັນເຖິງ 243 ແບບແລ້ວ.';

  @override
  String get cubeSecret52 =>
      'ພຽງແຕ່ປີ້ນຊິ້ນຂອບຊິ້ນດຽວຢູ່ກັບບ່ອນ ກໍເຮັດໃຫ້ 3×3 ແກ້ບໍ່ໄດ້ຄືກັນ ຈົນກວ່າທ່ານຈະປີ້ນກັບ.';

  @override
  String get cubeSecret53 =>
      '4×4 ບໍ່ມີຊິ້ນກາງທີ່ຢູ່ກັບທີ່. ລູກບາດໃຫຍ່ຈຶ່ງມີ “ແພຣິຕີ”: ກໍລະນີແປກໆທີ່ບໍ່ມີທາງເກີດໃນ 3×3.';

  @override
  String get cubeSecret54 =>
      'ໃນ 3×3 ຊິ້ນກາງບໍ່ເຄີຍປ່ຽນບ່ອນກັນເລີຍ. ສີຂາວຈຶ່ງຢູ່ກົງຂ້າມສີເຫຼືອງສະເໝີໃນລູກບາດມາດຕະຖານ.';

  @override
  String get cubeSecret55 =>
      'ສາລະຄະດີ “The Speed Cubers” (2020) ຂອງ Netflix ເລົ່າເລື່ອງມິດຕະພາບລະຫວ່າງແຊ້ມເຟລິກສ໌ ເຊມເດັກສ໌ ແລະ ແມັກສ໌ ພາກ.';

  @override
  String get cubeSecret56 =>
      'ເຟລິກສ໌ ເຊມເດັກສ໌ ນັກແກ້ລູກບາດຊາວອົດສະຕຣາລີ ທຳລາຍສະຖິຕິໂລກ 3×3 ເທື່ອແລ້ວເທື່ອອີກໃນຊ່ວງປີ 2010–2019.';

  @override
  String get cubeSecret57 =>
      'ລູກບາດວາງຂາຍຄັ້ງທຳອິດໃນຮັງກາຣີເມື່ອປີ 1977 ໃນຊື່ “ລູກບາດວິເສດ”.';

  @override
  String get cubeSecret58 =>
      'ລູກບາດເລີ່ມວາງຂາຍທົ່ວໂລກໃນປີ 1980 ແລະ ຂາຍໄປແລ້ວຫຼາຍຮ້ອຍລ້ານໜ່ວຍ: ເປັນໜຶ່ງໃນຂອງຫຼິ້ນທີ່ຂາຍດີທີ່ສຸດຕະຫຼອດການ.';

  @override
  String get cubeSecret59 =>
      'ໃນປີ 1983 ລູກບາດເຖິງກັບມີກາຕູນເຊົ້າວັນເສົາຂອງຕົນເອງ ໂດຍເປັນລູກບາດວິເສດທີ່ມີໜ້າຕາ.';

  @override
  String get cubeSecret60 =>
      'ລູກບາດເປັນສ່ວນໜຶ່ງຂອງຄໍເລັກຊັນງານອອກແບບໃນຫໍພິພິທະພັນສິລະປະສະໄໝໃໝ່ທີ່ນິວຢອກ.';

  @override
  String get cubeSecret61 =>
      'World Cube Association ຜູ້ຈັດການແຂ່ງຂັນທາງການ ກໍ່ຕັ້ງຂຶ້ນໃນປີ 2004. ນັບແຕ່ນັ້ນມີຜູ້ເຂົ້າແຂ່ງຂັນແລ້ວຫຼາຍແສນຄົນ.';

  @override
  String get cubeSecret62 =>
      'ການແຂ່ງຂັນລູກບາດທາງການຈັດຂຶ້ນໃນຫຼາຍກວ່າ 100 ປະເທດ.';

  @override
  String get cubeSecret63 =>
      'ນັກແກ້ລູກບາດທີ່ໄວທີ່ສຸດໝຸນໄດ້ຫຼາຍກວ່າ 10 ເທື່ອທຸກວິນາທີໃນລະຫວ່າງການແກ້.';

  @override
  String get cubeSecret64 =>
      'ຍອດນັກແກ້ລູກບາດແກ້ 3×3 ດ້ວຍມືດຽວໄດ້ໃນເວລາບໍ່ຮອດ 7 ວິນາທີ.';

  @override
  String get cubeSecret65 =>
      'ວິທີແກ້ໄວທີ່ນິຍົມຕັ້ງຊື່ຕາມຜູ້ຄິດຄົ້ນ: Roux ມາຈາກ Gilles Roux ແລະ ZZ ມາຈາກ Zbigniew Zborowski.';

  @override
  String get cubeSecret66 =>
      'ວິທີແກ້ໄວ CFOP ມີສູດສະເພາະຊັ້ນສຸດທ້າຍເຖິງ 78 ສູດ: OLL 57 ສູດ ແລະ PLL 21 ສູດ.';

  @override
  String get cubeSecret67 =>
      'ວິທີສຳລັບມືໃໝ່ໃຊ້ປະມານ 100 ທ່າ. ນັກແກ້ໄວທີ່ໃຊ້ CFOP ສະເລ່ຍພຽງປະມານ 55 ຫາ 60 ທ່າ.';

  @override
  String get cubeSecret68 =>
      'ເຈສຊິກາ ຟຣິດຣິກ ເຜີຍແຜ່ວິທີແກ້ໄວຂອງລາວທາງອິນເຕີເນັດຕັ້ງແຕ່ປີ 1997 ແລະ ທຸກມື້ນີ້ກໍຍັງເປັນວິທີທີ່ນິຍົມທີ່ສຸດ.';

  @override
  String get cubeSecret69 =>
      'ອັລກໍຣິທຶມສອງໄລຍະຂອງ Herbert Kociemba ຈາກປີ 1992 ຊອກຫາວິທີແກ້ປະມານ 20 ທ່າໃຫ້ລູກບາດໃດກໍໄດ້ໃນພິບຕາ.';

  @override
  String get cubeSecret70 =>
      'ຕົວອັກສອນທີ່ໃຊ້ເອີ້ນທ່າໝຸນ ເຊັ່ນ R, U ແລະ F ມາຈາກນັກຄະນິດສາດ David Singmaster ໃນຊ່ວງປີ 1980.';

  @override
  String get cubeSecret71 => 'ລາຍຕາໝາກຮຸກໃຊ້ພຽງສາມທ່າ: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'ນັກແກ້ລູກບາດຕັ້ງຊື່ມ່ວນໆໃຫ້ສູດທີ່ມັກ ເຊັ່ນ Sune, Niklas ແລະ T-perm.';

  @override
  String get cubeSecret73 =>
      'ໃນການແຂ່ງຂັນ ທ່ານມີເວລາ 15 ວິນາທີເພື່ອກວດເບິ່ງລູກບາດກ່ອນເລີ່ມຈັບເວລາ ແຕ່ຫ້າມໝຸນ.';

  @override
  String get cubeSecret74 =>
      'ໂມງແຂ່ງຂັນເລີ່ມນັບເມື່ອທ່ານຍົກມືອອກຈາກແປ້ນ ແລະ ຢຸດເມື່ອວາງມືທັງສອງກັບລົງໄປ.';

  @override
  String get cubeSecret75 =>
      'ໃນ “ສະເລ່ຍ 5 ເທື່ອ” ຈະຕັດເວລາທີ່ດີທີ່ສຸດ ແລະ ຊ້າທີ່ສຸດອອກ ແລ້ວສະເລ່ຍສາມເທື່ອທີ່ເຫຼືອ.';

  @override
  String get cubeSecret76 =>
      'ລູກບາດແຂ່ງສ່ວນຫຼາຍມີແມ່ເຫຼັກຢູ່ຂ້າງໃນຕັ້ງແຕ່ປະມານປີ 2016. ມັນຊ່ວຍໃຫ້ແຕ່ລະຊັ້ນເຂົ້າບ່ອນພໍດີ.';

  @override
  String get cubeSecret77 =>
      'ກ້ອງຝາຊິ້ນກາງທຸກອັນຂອງລູກບາດແຂ່ງມີສະກຣູ ແລະ ສະປຣິງເຊື່ອງຢູ່ ຈຶ່ງປັບໃຫ້ແໜ້ນ ຫຼື ຫຼວມໄດ້.';

  @override
  String get cubeSecret78 =>
      'ນັກແກ້ໄວໃຊ້ນ້ຳມັນຊິລິໂຄນພິເສດໃສ່ລູກບາດ ເພື່ອໃຫ້ໝຸນໄວ ແລະ ລື່ນຂຶ້ນ.';

  @override
  String get cubeSecret79 =>
      'ລູກບາດອັດສະລິຍະທີ່ມີ Bluetooth ສົ່ງທຸກການໝຸນຂອງທ່ານໄປຫາແອັບໃນໂທລະສັບ.';

  @override
  String get cubeSecret80 =>
      'ນັກແກ້ໄວເກືອບບໍ່ໝຸນທັງລູກບາດເລີຍ. ເຂົາເຈົ້າໃຊ້ “ເຕັກນິກນິ້ວມື” ປັດແຕ່ລະຊັ້ນຢ່າງວ່ອງໄວແທນ.';

  @override
  String get cubeSecret81 =>
      'Square-1 ປ່ຽນຮູບຊົງໄປຕາມທີ່ທ່ານໝຸນ ການແກ້ຈຶ່ງຕ້ອງເຮັດໃຫ້ກັບເປັນຮູບລູກບາດກ່ອນ.';

  @override
  String get cubeSecret82 =>
      'Clock ເປັນລາຍການແຂ່ງຂັນທາງການທີ່ບໍ່ມີດ້ານໃຫ້ໝຸນເລີຍ: ທ່ານຕ້ອງໝຸນໜ້າປັດ ແລະ ກົດເຂັມແທນ.';

  @override
  String get cubeSecret83 =>
      'ພີຣະມິງຊ໌ເປັນປິດສະໜາຮູບພີຣະມິດທີ່ມີ 933,120 ຮູບແບບ ບໍ່ນັບຍອດແຫຼມທີ່ແກ້ງ່າຍ.';

  @override
  String get cubeSecret84 =>
      'Mirror Blocks ແມ່ນ 3×3 ທີ່ທຸກດ້ານເປັນສີດຽວກັນ. ທ່ານຕ້ອງແກ້ໂດຍເບິ່ງຮູບຮ່າງ ແລະ ຂະໜາດຂອງຊິ້ນສ່ວນແທນ.';

  @override
  String get cubeSecret85 =>
      'Void Cube ແມ່ນ 3×3 ທີ່ບໍ່ມີຊິ້ນກາງເລີຍ: ແນມທະລຸຮູໃນທຸກດ້ານໄດ້.';

  @override
  String get cubeSecret86 =>
      'ໃນ Gear Cube ພຽງໝຸນດ້ານດຽວກໍເຮັດໃຫ້ເຟືອງນ້ອຍໆໝຸນໄປທົ່ວ.';

  @override
  String get cubeSecret87 =>
      'Floppy Cube ແມ່ນ 3×3 ທີ່ແປເຫຼືອຊັ້ນດຽວ ຈຶ່ງເໝາະເປັນປິດສະໜາແບບໝຸນອັນທຳອິດ.';

  @override
  String get cubeSecret88 =>
      'ໃນຍີ່ປຸ່ນ ລູກບາດຫຼາຍໜ່ວຍໃຊ້ແຜນຜັງສີຕ່າງອອກໄປ ໂດຍສີຂາວຢູ່ກົງຂ້າມສີຟ້າແທນສີເຫຼືອງ.';

  @override
  String get cubeSecret89 =>
      'ສິນລະປິນສ້າງຮູບຄົນຂະໜາດຍັກຈາກລູກບາດຫຼາຍຮ້ອຍໜ່ວຍ ໂດຍໝຸນແຕ່ລະໜ່ວຍໃຫ້ດ້ານໜຶ່ງກາຍເປັນບໍ່ເທົ່າໃດພິກເຊວຂອງພາບ.';

  @override
  String get cubeSecret90 =>
      'ສະຖິຕິໂລກຂອງວົງການລູກບາດຫຼາຍລາຍການເປັນຝີມືຂອງໄວລຸ້ນ.';

  @override
  String get cubeSecret91 =>
      '2×2 ບໍ່ມີຊິ້ນກາງເລີຍ ຈຶ່ງຖືວ່າຊິ້ນມຸມໃດກໍໄດ້ເປັນຊິ້ນທີ່ຢູ່ກັບທີ່.';

  @override
  String get cubeSecret92 =>
      '3×3 ມີຊິ້ນສ່ວນທີ່ເຫັນໄດ້ 26 ຊິ້ນ: ຊິ້ນມຸມ 8 ຊິ້ນ, ຊິ້ນຂອບ 12 ຊິ້ນ ແລະ ຊິ້ນກາງ 6 ຊິ້ນ.';

  @override
  String get cubeSecret93 =>
      'ຊິ້ນມຸມມີສະຕິກເກີ 3 ອັນ, ຊິ້ນຂອບມີ 2 ອັນ ແລະ ຊິ້ນກາງມີພຽງ 1 ອັນ: ລວມທັງໝົດ 54 ອັນໃນ 3×3.';

  @override
  String get cubeSecret94 =>
      'ລູກບາດລຸ້ນທຳອິດໃນຮັງກາຣີຊື່ “Bűvös kocka” ເຊິ່ງແປວ່າ “ລູກບາດວິເສດ” ໃນພາສາຮັງກາຣີ.';

  @override
  String get cubeSecret95 =>
      'ໃນປີ 2020 ແອເນີ ຣູບິກ ຂຽນປຶ້ມຊື່ “Cubed” ເລົ່າເລື່ອງສິ່ງປະດິດຂອງລາວ.';

  @override
  String get cubeSecret96 =>
      'ພີຣະມິງຊ໌, ເມກາມິງຊ໌, Square-1 ແລະ Clock ລ້ວນແຕ່ເປັນປິດສະໜາໃນການແຂ່ງຂັນທາງການ ຄຽງຂ້າງລູກບາດຕັ້ງແຕ່ 2×2 ຫາ 7×7.';

  @override
  String get cubeSecret97 =>
      'ໃນການແຂ່ງຂັນທາງການ ຄອມພິວເຕີເປັນຜູ້ສ້າງໂຈດສະຫຼັບທຸກຂໍ້ ຈຶ່ງບໍ່ມີໃຜຝຶກລູກບາດແບບດຽວກັນລ່ວງໜ້າໄດ້.';

  @override
  String get cubeSecret98 =>
      '3×3 ມີ 6 ສີ ແລະ ແຕ່ລະສີມີດ້ານກົງຂ້າມຂອງຕົນເອງທີ່ບໍ່ເຄີຍປ່ຽນ.';

  @override
  String get cubeSecret99 =>
      'ນັກແກ້ລູກບາດເອີ້ນເວລາທີ່ດີທີ່ສຸດຂອງຕົນເອງວ່າ “PB” ຫຍໍ້ມາຈາກ personal best.';

  @override
  String get cubeSecret100 =>
      'ທ່ານເລີ່ມແກ້ລູກບາດຈາກດ້ານໃດກໍໄດ້: ສີຂອງຊິ້ນກາງຈະບອກສະເໝີວ່າແຕ່ລະຊິ້ນຕ້ອງຢູ່ບ່ອນໃດ.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count ຈາກ $total';
  }

  @override
  String get coachMessyBottom =>
      'ດ້ານລຸ່ມເບິ່ງຫຍຸ້ງ — ເຮັດຕໍ່ໄປ, ມັນຈະເຂົ້າບ່ອນເອງ!';

  @override
  String get coachYellowDone => 'ດ້ານເຫຼືອງແລ້ວແລ້ວ!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'ແກ້ຈິງເທື່ອທີ $number ຈາກ $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'ແຕະດາວຫຼັງຈາກແກ້ຈິງແຕ່ລະເທື່ອ: $count/$total';
  }

  @override
  String get challengeAllDone => 'ຄົບ 5 ເທື່ອແລ້ວ! ທ່ານແມ່ນນັກແກ້ລູກບາດຕົວຈິງ!';

  @override
  String get holdFlipYellowTitle => 'ປີ້ນສີເຫຼືອງຂຶ້ນເທິງ';

  @override
  String get holdFlipYellowBody =>
      'ໝຸນທັງລູກບາດໃຫ້ຊິ້ນກາງສີເຫຼືອງຢູ່ເທິງ ແລະ ສີຂາວຢູ່ລຸ່ມ. ຖືແບບນີ້ຕະຫຼອດການແກ້ ຄືໃນອະຄາເດມີ.';

  @override
  String get cubeSecretsDiscoveredTitle => 'ຄວາມລັບທີ່ຄົ້ນພົບແລ້ວ';

  @override
  String get stepTwoFlip => 'ປີ້ນລູກບາດ';

  @override
  String get stepTwoFlipBody =>
      'ດ້ານຂາວແລ້ວແລ້ວ! ປີ້ນລູກບາດ: ສີຂາວຢູ່ລຸ່ມ, ສີເຫຼືອງຢູ່ເທິງ. ບັດນີ້ນັບຊິ້ນມຸມທີ່ສີເຫຼືອງຫັນຂຶ້ນ: ບໍ່ມີ, ໜຶ່ງ ຫຼື ສອງ. ຕໍ່ໄປແມ່ນທ່າມ່ວນໆທ່າດຽວທີ່ເຮັດໃຫ້ເຫຼືອງຄົບທຸກຊິ້ນ.';

  @override
  String get stepCornersRight => 'ສີຂາວຫັນຂວາ';

  @override
  String get stepMiddleWrongSlot => 'ຊິ້ນຂອບຢູ່ຜິດຊ່ອງ';

  @override
  String get stepMiddleWrongSlotBody =>
      'ຊິ້ນຂອບທີ່ບໍ່ມີສີເຫຼືອງອາດຢູ່ໃນຊ່ອງຂອງຊິ້ນອື່ນ. ສົ່ງຊິ້ນຂອບເທິງອັນໃດກໍໄດ້ລົງຊ່ອງນັ້ນເພື່ອດັນມັນອອກຂຶ້ນຊັ້ນເທິງ ແລ້ວຈັດໃຫ້ກົງ ແລະ ໃສ່ບ່ອນຂອງມັນ.';

  @override
  String get stepTwistThree => 'ຊິ້ນມຸມບິດສາມຊິ້ນ';

  @override
  String get stepTwistAll => 'ບິດທັງສີ່ຊິ້ນ';

  @override
  String get stepF2lWhiteUp => 'ສີຂາວຫັນຂຶ້ນ';

  @override
  String get stepF2lWhiteUpBody =>
      'ຊິ້ນມຸມທີ່ສີຂາວຫັນຂຶ້ນຍັງໃສ່ບໍ່ໄດ້. ຍົກຊ່ອງຂຶ້ນ, ໝຸນຊັ້ນເທິງສອງເທື່ອ ແລ້ວວາງຊ່ອງກັບ: ຕອນນີ້ສີຂາວຫັນອອກຂ້າງ ແລະ ຊິ້ນມຸມກັບຊິ້ນຂອບເຂົ້າຄູ່ກັນ. ຈາກນັ້ນໃສ່ທັງຄູ່ລົງໄປ.';

  @override
  String get stepF2lSplit => 'ຊິ້ນມຸມກັບຊິ້ນຂອບແຍກກັນ';

  @override
  String get stepF2lSplitBody =>
      'ຖ້າຊິ້ນມຸມກັບຊິ້ນຂອບຂອງມັນຢູ່ແຍກກັນຊັ້ນເທິງ ໃຫ້ຮວມກັນກ່ອນໃສ່. ໃຊ້ຊ່ອງທີ່ວ່າງ: ຍົກຂຶ້ນ, ໝຸນຊັ້ນເທິງໃຫ້ສອງຊິ້ນມາພົບກັນ ແລ້ວວາງກັບ. ເມື່ອຢູ່ຕິດກັນເປັນຄູ່ແລ້ວ ຈຶ່ງໃສ່.';

  @override
  String get stepF2lStuck => 'ຊິ້ນສ່ວນຄາຢູ່ໃນຊ່ອງ';

  @override
  String get stepF2lStuckBody =>
      'ຊິ້ນມຸມ ຫຼື ຊິ້ນຂອບທີ່ຄາຢູ່ໃນຊ່ອງ ຫຼື ຈັບຄູ່ກັບຊິ້ນຜິດ ຕ້ອງເອົາອອກກ່ອນ. ຍົກຂຶ້ນຊັ້ນເທິງດ້ວຍທ່າໃສ່ສັ້ນໆ ແລ້ວຈັບຄູ່ ແລະ ໃສ່ຄືຄູ່ອື່ນ.';

  @override
  String get stepOllNoneUp => 'ບໍ່ມີຊິ້ນມຸມເຫຼືອງຫັນຂຶ້ນ';

  @override
  String get stepOllNoneUpBody =>
      'ບໍ່ມີຊິ້ນມຸມໃດທີ່ສີເຫຼືອງຢູ່ເທິງບໍ? ໝຸນຊັ້ນເທິງຈົນຊິ້ນມຸມໜ້າຊ້າຍມີສີເຫຼືອງຫັນໄປທາງຊ້າຍ ແລ້ວເຮັດ Sune. ນັບໃໝ່ ແລະ ຖືໃຫ້ພ້ອມສຳລັບ Sune ຕໍ່ໄປ: ຊິ້ນມຸມດຽວທີ່ສີເຫຼືອງຫັນຂຶ້ນໃຫ້ຢູ່ໜ້າຊ້າຍ.';

  @override
  String get stepOllTwoUp => 'ຊິ້ນມຸມເຫຼືອງຫັນຂຶ້ນສອງຊິ້ນ';

  @override
  String get stepOllTwoUpBody =>
      'ມີຊິ້ນມຸມສອງຊິ້ນທີ່ສີເຫຼືອງຢູ່ເທິງບໍ? ໝຸນຊັ້ນເທິງຈົນຊິ້ນມຸມໜ້າຊ້າຍມີສີເຫຼືອງຫັນມາຫາທ່ານ ແລ້ວເຮັດ Sune. ນັບໃໝ່ ແລ້ວເຮັດຊ້ຳ; ບໍ່ເກີນສາມ Sune.';

  @override
  String get stepPllDiagonal => 'ບໍ່ມີໄຟໜ້າ';

  @override
  String get stepPllDiagonalBody =>
      'ຖ້າບໍ່ມີໄຟໜ້າຈັກດ້ານ ແປວ່າຊິ້ນມຸມຂວາງແຈສອງຊິ້ນຕ້ອງປ່ຽນບ່ອນກັນ: ເຮັດ Y-perm ຈາກດ້ານໃດກໍໄດ້. ແລ້ວກວດຊິ້ນຂອບ: ຖ້າຍັງບໍ່ແລ້ວ ໃຫ້ຈົບດ້ວຍ U-perm.';

  @override
  String get stepPllUTwice => 'ຊິ້ນຂອບວົນຜິດທາງ';

  @override
  String get stepPllNoEdge => 'ບໍ່ມີຊິ້ນຂອບໃດກົງ';

  @override
  String get stepBigCenterBar => 'ເຮັດຊິ້ນກາງໜຶ່ງດ້ານ';

  @override
  String get stepBigCenterBarBody =>
      'ຮວມຊິ້ນກາງສີດຽວກັນສອງຊິ້ນເປັນແຖບ, ເລື່ອນໄປດ້ານຂອງມັນດ້ວຍຊັ້ນໃນ, ໝຸນດ້ານເທິງ ແລ້ວເລື່ອນກັບ. ເຮັດໜຶ່ງດ້ານ, ຕໍ່ດ້ວຍດ້ານກົງຂ້າມ, ແລ້ວຈຶ່ງເຮັດອີກສີ່ດ້ານອ້ອມຂ້າງ.';

  @override
  String get stepLastTwoCenters => 'ຊິ້ນກາງສອງດ້ານສຸດທ້າຍ';

  @override
  String get stepLastTwoCentersBody =>
      'ເມື່ອເຫຼືອຊິ້ນກາງແຕ່ສອງດ້ານ ໃຫ້ແລກກັນເທື່ອລະແຖບ: ເລື່ອນແຖບຂຶ້ນດ້ວຍຊັ້ນໃນ, ໝຸນດ້ານເທິງເຄິ່ງຮອບ ແລ້ວເລື່ອນກັບ. ອີກສີ່ດ້ານຈະຍັງຮຽບຮ້ອຍ.';

  @override
  String get stepEdgeFlipped => 'ປີກປີ້ນຢູ່';

  @override
  String get stepEdgeFlippedBody =>
      'ບາງເທື່ອປີກທີ່ເຂົ້າຄູ່ກັນປີ້ນຢູ່ ສີຈຶ່ງຫັນຜິດທາງ ແລະ ຮວມກັນບໍ່ໄດ້. ປີ້ນຊິ້ນຂອບນັ້ນຢູ່ກັບບ່ອນກ່ອນດ້ວຍ “ທ່າປີ້ນປີກ” ແລ້ວຈັບຄູ່ຕາມປົກກະຕິ: ຊັ້ນໃນ, ເອົາເຂົ້າມາແທນ, ຊັ້ນໃນກັບ.';

  @override
  String get stepParityCorners => 'ຊິ້ນມຸມສະຫຼັບບ່ອນກັນສອງຊິ້ນ';

  @override
  String get stepParityCornersBody =>
      'ມີແຕ່ຊິ້ນມຸມເທິງສອງຊິ້ນທີ່ຄືກັບສະຫຼັບບ່ອນກັນບໍ? ນັ້ນກໍແມ່ນແພຣິຕີ PLL ຄືກັນ. ໃຫ້ຢູ່ດ້ານໜ້າ, ເຮັດທ່າແກ້ຂອບສະຫຼັບບ່ອນ, ໝຸນຊັ້ນເທິງໃຫ້ທັງສອງໄປຢູ່ທາງຂວາ ແລ້ວຈົບດ້ວຍ T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'ຊິ້ນຂອບສີ$piece ຢູ່ຜິດຊ່ອງໃນຊັ້ນກາງ. ສົ່ງຊິ້ນຂອບເທິງອັນໃດກໍໄດ້ລົງຊ່ອງນັ້ນເພື່ອດັນມັນອອກ ແລ້ວຈັດໃຫ້ກົງ ແລະ ໃສ່ລະຫວ່າງສີ$a ແລະ ສີ$b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'ບໍ່ມີຊິ້ນມຸມເຫຼືອງຫັນຂຶ້ນ. ໝຸນຊັ້ນເທິງໃຫ້ຊິ້ນມຸມໜ້າຊ້າຍມີສີເຫຼືອງຢູ່ທາງຊ້າຍ, ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໃຊ້ Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'ມີຊິ້ນມຸມເຫຼືອງຫັນຂຶ້ນສອງຊິ້ນ. ໝຸນຊັ້ນເທິງໃຫ້ຊິ້ນມຸມໜ້າຊ້າຍມີສີເຫຼືອງຫັນມາຫາທ່ານ, ສີ$front ຫັນມາຫາທ່ານ ແລ້ວໃຊ້ Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'ຊິ້ນຂອບສາມຊິ້ນວົນໄປຜິດທາງ. ໃຫ້ດ້ານທີ່ແລ້ວແລ້ວຢູ່ດ້ານຫຼັງ ແລ້ວໃຊ້ U-perm ອີກເທື່ອໜຶ່ງ.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'ປີກສີ$piece ປີ້ນຢູ່ ແລະ ຍັງຈັບຄູ່ບໍ່ໄດ້. ປີ້ນຊິ້ນຂອບຢູ່ກັບບ່ອນດ້ວຍ “ທ່າປີ້ນປີກ” ແລ້ວຈັບຄູ່: ຊັ້ນໃນ, ເອົາເຂົ້າມາແທນ, ຊັ້ນໃນກັບ.';
  }

  @override
  String get cueParityCorners =>
      'ແພຣິຕີ PLL ແຝງຕົວມາ: ຄືກັບສະຫຼັບບ່ອນກັນແຕ່ຊິ້ນມຸມສອງຊິ້ນ. ໃຫ້ຢູ່ດ້ານໜ້າ, ໃຊ້ທ່າແກ້ຂອບສະຫຼັບບ່ອນ ແລ້ວໝຸນຊັ້ນເທິງ ແລະ ຈົບດ້ວຍ T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'ຊິ້ນຂອບສີ$piece ຢູ່ຜິດຊ່ອງ. ສົ່ງຊິ້ນຂອບເທິງອັນໃດກໍໄດ້ລົງໄປດັນມັນອອກ.';
  }

  @override
  String get chunkEdgeFlip => 'ທ່າປີ້ນປີກ';

  @override
  String get holdPillHint => 'ແຕະເພື່ອໝຸນລູກບາດ 3D ກັບມາມຸມມອງນີ້';

  @override
  String get algorithmPractice => 'ຝຶກສູດນີ້';

  @override
  String get algorithmPracticeAgain => 'ຝຶກອີກເທື່ອໜຶ່ງ';

  @override
  String lessonExampleDone(int index) {
    return 'ຈົບຕົວຢ່າງທີ $index ແລ້ວ — ເກັ່ງຫຼາຍ!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'ຈົບບົດຝຶກທີ $index ແລ້ວ — ເຮັດໄດ້ດີຫຼາຍ!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'ຍົກຊິ້ນມຸມໜ້າຂວາອອກ ແລ້ວວາງກັບ: ທ່າສີ່ຈັງຫວະທີ່ເປັນພື້ນຖານຂອງສູດສ່ວນໃຫຍ່.';

  @override
  String get algoPurposeRightTrigger =>
      'ເອົາຊິ້ນມຸມທີ່ຢູ່ເໜືອຊ່ອງໜ້າຂວາລົງໄປຊັ້ນລຸ່ມ; ເຮັດຊ້ຳຈົນມັນເຂົ້າບ່ອນ.';

  @override
  String get algoPurposeLeftTrigger =>
      'ເອົາຊິ້ນມຸມທີ່ຢູ່ເໜືອຊ່ອງໜ້າຊ້າຍລົງໄປຊັ້ນລຸ່ມ; ເຮັດຊ້ຳຈົນມັນເຂົ້າບ່ອນ.';

  @override
  String get algoPurposeDownTrigger =>
      'ບິດຊິ້ນມຸມເທິງໜ້າຂວາຢູ່ກັບບ່ອນ; ເຮັດຊ້ຳຈົນສີເຫຼືອງຫັນຂຶ້ນ.';

  @override
  String get algoPurposeEdgeRight =>
      'ໃສ່ຊິ້ນຂອບເທິງດ້ານໜ້າລົງຊ່ອງຂວາຂອງຊັ້ນກາງ.';

  @override
  String get algoPurposeEdgeLeft =>
      'ໃສ່ຊິ້ນຂອບເທິງດ້ານໜ້າລົງຊ່ອງຊ້າຍຂອງຊັ້ນກາງ.';

  @override
  String get algoPurposeYellowCross =>
      'ປີ້ນຊິ້ນຂອບເທິງເພື່ອປ່ຽນຈຸດ, ຮູບ L ຫຼື ເສັ້ນຊື່ສີເຫຼືອງໃຫ້ເປັນກາກະບາດເຫຼືອງ.';

  @override
  String get algoPurposeSune =>
      'ບິດຊິ້ນມຸມເທິງສາມຊິ້ນພ້ອມກັນ ເພື່ອເຮັດດ້ານເທິງສີເຫຼືອງໃຫ້ແລ້ວ ໂດຍບໍ່ໃຫ້ຊັ້ນຂ້າງລຸ່ມເສຍ.';

  @override
  String get algoPurposeEdgeSwap =>
      'ປ່ຽນບ່ອນຊິ້ນຂອບເທິງດ້ານໜ້າກັບດ້ານຊ້າຍ ສ່ວນທີ່ເຫຼືອຂອງກາກະບາດເຫຼືອງຢູ່ບ່ອນເກົ່າ.';

  @override
  String get algoPurposeCornerCycle =>
      'ວົນຊິ້ນມຸມເທິງສາມຊິ້ນເປັນວົງ ສ່ວນຊິ້ນມຸມໜ້າຂວາຢູ່ບ່ອນເກົ່າ.';

  @override
  String get algoPurposeTPerm =>
      'ປ່ຽນບ່ອນຊິ້ນມຸມເທິງທີ່ຕິດກັນສອງຊິ້ນ (ແລະ ຊິ້ນຂອບເທິງສອງຊິ້ນ) ໂດຍບໍ່ກະທົບຊັ້ນຂ້າງລຸ່ມ.';

  @override
  String get algoPurposeTPermTwo =>
      'ປ່ຽນບ່ອນຊິ້ນມຸມເທິງທີ່ຕິດກັນສອງຊິ້ນໂດຍບໍ່ກະທົບຊັ້ນລຸ່ມ.';

  @override
  String get algoPurposeYPerm =>
      'ປ່ຽນບ່ອນຊິ້ນມຸມເທິງຂວາງແຈສອງຊິ້ນ (ແລະ ຊິ້ນຂອບເທິງສອງຊິ້ນ) ໂດຍບໍ່ກະທົບຊັ້ນຂ້າງລຸ່ມ.';

  @override
  String get algoPurposeYPermTwo =>
      'ປ່ຽນບ່ອນຊິ້ນມຸມເທິງຂວາງແຈສອງຊິ້ນໂດຍບໍ່ກະທົບຊັ້ນລຸ່ມ.';

  @override
  String get algoPurposeUPerm =>
      'ວົນຊິ້ນຂອບເທິງສາມຊິ້ນ ໂດຍຊິ້ນມຸມທັງສີ່ຢູ່ບ່ອນເກົ່າ.';

  @override
  String get algoPurposeCenterBar =>
      'ເລື່ອນແຖບຊິ້ນກາງຈາກດ້ານເທິງເຂົ້າຊິ້ນກາງດ້ານໜ້າ ແລ້ວໝຸນຊັ້ນໃນກັບບ່ອນ.';

  @override
  String get algoPurposeCenterCycle =>
      'ວົນຊິ້ນກາງສາມຊິ້ນເພື່ອພາຊິ້ນທີ່ຂາດເຂົ້າມາ ໂດຍບໍ່ໃຫ້ຊິ້ນກາງທີ່ແລ້ວແລ້ວເສຍ.';

  @override
  String get algoPurposeEdgePair =>
      'ຮວມຊິ້ນຂອບທີ່ກົງກັນສອງຊິ້ນເປັນຂອບດຽວ ແລ້ວເກັບໄວ້ ໂດຍຊິ້ນກາງຍັງຄົບ.';

  @override
  String get algoPurposeEdgeLast =>
      'ຈັບຄູ່ສອງຂອບສຸດທ້າຍພ້ອມກັນ ໂດຍຊິ້ນກາງຍັງຮຽບຮ້ອຍ.';

  @override
  String get algoPurposeEdgeFlip =>
      'ປີ້ນຊິ້ນຂອບໜ້າຂວາຢູ່ກັບບ່ອນ ເພື່ອໃຫ້ຊິ້ນສ່ວນຂອງມັນຈັບຄູ່ກັນໄດ້.';

  @override
  String get algoPurposeOllParity =>
      'ປີ້ນຊິ້ນຂອບເທິງພຽງຊິ້ນດຽວ, ກໍລະນີທີ່ 3×3 ບໍ່ມີທາງເກີດ (ແພຣິຕີ OLL).';

  @override
  String get algoPurposeFiveParity =>
      'ແກ້ຊິ້ນຂອບສຸດທ້າຍຂອງ 5×5 ທີ່ຈັບຄູ່ບໍ່ໄດ້ ດ້ວຍການປ່ຽນບ່ອນສອງຊິ້ນນອກຂອງມັນ.';

  @override
  String get algoPurposePllParity =>
      'ປ່ຽນບ່ອນຊິ້ນຂອບເທິງດ້ານໜ້າກັບດ້ານຫຼັງ, ການປ່ຽນບ່ອນທີ່ 3×3 ເຮັດບໍ່ໄດ້ (ແພຣິຕີ PLL).';
}
