// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline => 'สแกน แก้ และพิชิตคิวบ์ทุกขนาดตั้งแต่ 2×2 ถึง 6×6';

  @override
  String get chooseCubeSize => 'เลือกคิวบ์ของคุณ';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'มือใหม่';

  @override
  String get cubeLevel3 => 'คลาสสิก';

  @override
  String get cubeLevel4 => 'ขั้นสูง';

  @override
  String get cubeLevel5 => 'ผู้เชี่ยวชาญ';

  @override
  String get cubeLevel6 => 'ระดับเซียน';

  @override
  String get carouselPrevious => 'คิวบ์ก่อนหน้า';

  @override
  String get carouselNext => 'คิวบ์ถัดไป';

  @override
  String get chooseMode => 'อยากทำอะไรดี';

  @override
  String get modePlayground => 'สนามเล่น 3D';

  @override
  String get modePlaygroundDesc =>
      'หมุนชั้น สลับคิวบ์ และเล่นย้อนท่าหมุนแบบ 3D';

  @override
  String get modeScanSolve => 'สแกนและแก้';

  @override
  String get modeScanSolveDesc => 'สแกนคิวบ์ด้วยกล้องแล้วรับวิธีแก้ได้เลย';

  @override
  String get modeAcademy => 'อะคาเดมี';

  @override
  String get modeAcademyDesc => 'เรียนทีละขั้นด้วยบทเรียนแบบโต้ตอบ';

  @override
  String get language => 'ภาษา';

  @override
  String get languageSearch => 'ค้นหาภาษา';

  @override
  String get languageNoResults => 'ไม่พบภาษาที่ตรงกับคำค้นหา';

  @override
  String playgroundTitle(int size) {
    return 'สนามเล่น $size×$size';
  }

  @override
  String get scramble => 'สลับ';

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get undo => 'เลิกทำ';

  @override
  String get speed => 'ความเร็ว';

  @override
  String get xray => 'เอกซเรย์: มองทะลุคิวบ์';

  @override
  String get prime => 'ไพรม์';

  @override
  String get wide => 'หมุนกว้าง';

  @override
  String layer(int index) {
    return 'ชั้นที่ $index';
  }

  @override
  String get cubeRotations => 'หมุนทั้งคิวบ์';

  @override
  String get play => 'เล่น';

  @override
  String get pause => 'หยุดชั่วคราว';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ท่า',
      zero: 'ไม่มีท่าหมุน',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'แก้สำเร็จ';

  @override
  String get scrambled => 'สลับแล้ว';

  @override
  String get orbitHint => 'ลากแถวเพื่อหมุน · ลากพื้นหลังเพื่อดูรอบคิวบ์';

  @override
  String get notationPad => 'ปุ่มท่าหมุน';

  @override
  String get solve => 'แก้';

  @override
  String get solving => 'กำลังแก้…';

  @override
  String get solveFast => 'แก้แบบเร็ว';

  @override
  String get solveLearn => 'เรียนทีละขั้น';

  @override
  String get solveModeGuided => 'แบบมีคำแนะนำ (3 ชั้น)';

  @override
  String get solveModeFast => 'แบบเร็ว (สั้นที่สุด)';

  @override
  String solveUnavailable(int size) {
    return 'ตัวแก้ $size×$size จะมาในอัปเดตถัดไป';
  }

  @override
  String get solveAlreadySolved => 'คิวบ์นี้แก้เสร็จอยู่แล้ว';

  @override
  String solveFailed(String reason) {
    return 'แก้คิวบ์นี้ไม่ได้ ($reason)';
  }

  @override
  String get solveEngineMissing => 'ระบบแก้คิวบ์ใช้ไม่ได้บนอุปกรณ์นี้';

  @override
  String get solveComplete => 'แก้สำเร็จ! เก่งมาก';

  @override
  String solveSummary(int count) {
    return '$count ท่า';
  }

  @override
  String get nextMove => 'ท่าถัดไป';

  @override
  String get previousMove => 'ท่าก่อนหน้า';

  @override
  String get halfTurnHalfway =>
      'ดีมาก ถึงครึ่งทางแล้ว! หมุนอีกครั้งให้ครบสองจังหวะ (180°)';

  @override
  String get wideTurnInner =>
      'เยี่ยม! ทีนี้ปัดชั้นในที่อยู่ติดกันเพื่อหมุนกว้างให้ครบ';

  @override
  String get wideTurnOuter =>
      'เยี่ยม! ทีนี้ปัดชั้นนอกที่อยู่ติดกันเพื่อหมุนกว้างให้ครบ';

  @override
  String get wideTurnMore =>
      'เยี่ยม! ปัดต่อทีละชั้นตามลูกศรเพื่อหมุนกว้างให้ครบ';

  @override
  String get guideSwipeHint => 'ปัดชั้นใต้ลูกศรไปตามทิศที่ชี้ หรือแตะ “ถัดไป”';

  @override
  String get guideRotateHint => 'หมุนทั้งคิวบ์ตามลูกศร: แตะ “ถัดไป”';

  @override
  String get guideWrongMove =>
      'ยังไม่ใช่ท่านี้ ไม่เป็นไร! ทำตามลูกศรที่ไฮไลต์ไว้';

  @override
  String get guideExit => 'ออกจากคำแนะนำ';

  @override
  String get colorWhite => 'ขาว';

  @override
  String get colorYellow => 'เหลือง';

  @override
  String get colorGreen => 'เขียว';

  @override
  String get colorBlue => 'น้ำเงิน';

  @override
  String get colorRed => 'แดง';

  @override
  String get colorOrange => 'ส้ม';

  @override
  String get phaseOptimal2x2 => 'วิธีแก้ที่สั้นที่สุด';

  @override
  String get phaseKociemba1 => 'ช่วงที่ 1 · จัดทิศของชิ้นส่วน';

  @override
  String get phaseKociemba2 => 'ช่วงที่ 2 · แก้คิวบ์ให้เสร็จ';

  @override
  String get phaseLblCross => 'กากบาทขาว';

  @override
  String get phaseLblCorners => 'ชิ้นมุมชั้นแรก';

  @override
  String get phaseLblMiddle => 'ชิ้นขอบชั้นกลาง';

  @override
  String get phaseLblYellowCross => 'กากบาทเหลือง';

  @override
  String get phaseLblYellowEdges => 'จัดชิ้นขอบของกากบาทเหลืองให้ตรง';

  @override
  String get phaseLblYellowCorners => 'จัดตำแหน่งชิ้นมุมเหลือง';

  @override
  String get phaseLblYellowCornersOrient => 'บิดชิ้นมุมเหลืองให้ถูกทิศ';

  @override
  String get crownFirst => 'ชั้นแรก';

  @override
  String get crownSecond => 'ชั้นที่สอง';

  @override
  String get crownThird => 'ชั้นที่สาม';

  @override
  String get crownFirstGoal => 'ด้านขาวและชั้นแรก';

  @override
  String get crownSecondGoal => 'ชั้นกลาง';

  @override
  String get crownThirdGoal => 'ด้านเหลืองและชั้นสุดท้าย';

  @override
  String get subStepGoal11 =>
      'ทำกากบาทขาว โดยให้ชิ้นขอบขาวทุกชิ้นตรงกับสีของชิ้นกลางที่อยู่ข้างกันด้วย';

  @override
  String get subStepGoal12 =>
      'ใส่ชิ้นมุมขาวทั้ง 4 ชิ้นลงในช่องที่ตรงกัน เพื่อทำด้านขาวและชั้นแรกให้เสร็จ';

  @override
  String get subStepGoal21 =>
      'ใส่ชิ้นขอบชั้นกลางทั้ง 4 ชิ้นโดยไม่ทำให้ชั้นแรกเสีย';

  @override
  String get subStepGoal31 => 'ทำกากบาทเหลืองบนชั้นสุดท้าย';

  @override
  String get subStepGoal32 =>
      'สลับที่ชิ้นขอบของกากบาทเหลืองจนทุกชิ้นตรงกับชิ้นกลางด้านข้าง';

  @override
  String get subStepGoal33 =>
      'ย้ายชิ้นมุมเหลืองทั้ง 4 ไปยังตำแหน่งที่ถูกต้อง แม้จะยังบิดอยู่ก็ตาม';

  @override
  String get subStepGoal34 =>
      'บิดชิ้นมุมเหลืองทีละชิ้นอยู่กับที่จนสติกเกอร์ตรงกันหมดและคิวบ์แก้เสร็จ';

  @override
  String get explainOptimal2x2 =>
      'วิธีแก้ที่สั้นที่สุดเท่าที่เป็นไปได้ จากการค้นหาทุกรูปแบบของ 2×2';

  @override
  String get explainKociemba1 =>
      'จัดทิศชิ้นส่วนทุกชิ้น และรวมชิ้นขอบชั้นกลางเข้าไปในชั้นกลาง';

  @override
  String get explainKociemba2 =>
      'จบด้วยท่า U, D และการหมุนครึ่งรอบเท่านั้น ซึ่งไม่ทำให้ทิศที่จัดไว้เปลี่ยน';

  @override
  String get explainLblOrient => 'หมุนทั้งคิวบ์ให้ชิ้นกลางสีขาวอยู่ด้านล่าง';

  @override
  String explainLblCrossEdge(String piece) {
    return 'นำชิ้นขอบสี$pieceลงไปข้างชิ้นกลางสีขาว โดยให้สีด้านข้างตรงกัน';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'ดอกเดซี่: ยกชิ้นขอบสี$pieceขึ้นไปรอบชิ้นกลางสีเหลือง หันสีขาวขึ้นด้านบนเหมือนกลีบดอก';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'หมุนชั้นบนจนกลีบสี$pieceอยู่เหนือชิ้นกลางที่ตรงกับสีด้านข้างของมันพอดี';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'หมุนด้านนั้นสองครั้ง (180°) เพื่อนำชิ้นขอบสี$pieceลงไปหาชิ้นกลางสีขาว: ได้แขนกากบาทขาวเพิ่มอีกหนึ่งข้าง';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'ชิ้นมุมสี$pieceติดอยู่ผิดที่ ยกมันขึ้นไปชั้นบนด้วย R U R\' U\'';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'หมุนชั้นบนจนชิ้นมุมสี$pieceอยู่เหนือช่องของมัน';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'ทำ R U R\' U\' ซ้ำจนชิ้นมุมสี$pieceลงช่อง';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'ชิ้นขอบสี$pieceอยู่ในชั้นกลางแต่ไม่ถูกต้อง ดันมันออกขึ้นไปชั้นบน';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'หมุนชั้นบนให้สีด้านข้างของชิ้นขอบสี$pieceตรงกับชิ้นกลางของมัน';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'ใส่ชิ้นขอบสี$pieceไปทางขวา: U R U\' R\' U\' F\' U F';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'ใส่ชิ้นขอบสี$pieceไปทางซ้าย: U\' L\' U L U F U\' F\'';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'หมุนชั้นบนเพื่อวางรูปสีเหลืองให้พร้อมสำหรับสูตรถัดไป';

  @override
  String get explainLblYellowCrossAlg => 'ทำกากบาทเหลืองด้วย F R U R\' U\' F\'';

  @override
  String get explainLblYellowEdgesAlign =>
      'หมุนชั้นบนให้ชิ้นขอบเหลืองตรงกับชิ้นกลางของมัน';

  @override
  String get explainLblYellowEdgesAlg =>
      'สลับที่ชิ้นขอบเหลืองด้วย R U R\' U R U2 R\' U';

  @override
  String get explainLblYellowCornersAlg =>
      'วนชิ้นมุมเหลืองเข้าตำแหน่งด้วย U R U\' L\' U R\' U\' L';

  @override
  String get explainLblNextCorner =>
      'หมุนชั้นบนเพื่อนำชิ้นมุมเหลืองถัดไปที่ยังไม่เสร็จมาไว้หน้าขวา';

  @override
  String get explainLblCornerTwist =>
      'ทำ R\' D\' R D ซ้ำจนสีเหลืองหันขึ้น ด้านล่างจะกลับเป็นปกติเองในตอนท้าย';

  @override
  String get explainLblFinalAlign => 'หมุนชั้นบนเพื่อแก้คิวบ์ให้เสร็จ';

  @override
  String scanTitle(int size) {
    return 'สแกน $size×$size';
  }

  @override
  String get scanManualInput => 'ใส่สีด้วยตัวเอง';

  @override
  String get scanUseCamera => 'สแกนด้วยกล้อง';

  @override
  String scanFaceProgress(int current, int total) {
    return 'ด้านที่ $current จาก $total';
  }

  @override
  String get faceUp => 'ด้านบน';

  @override
  String get faceRight => 'ด้านขวา';

  @override
  String get faceFront => 'ด้านหน้า';

  @override
  String get faceDown => 'ด้านล่าง';

  @override
  String get faceLeft => 'ด้านซ้าย';

  @override
  String get faceBack => 'ด้านหลัง';

  @override
  String get scanHintFront =>
      'ถือคิวบ์โดยหันด้านใดก็ได้เข้าหาตัว ด้านนั้นคือด้านหน้า: ให้ด้านเดิมอยู่ข้างบนตลอดการสแกน';

  @override
  String get scanHintRight =>
      'จากด้านหน้า หมุนทั้งคิวบ์ไปทางซ้ายหนึ่งครั้งให้ด้านขวาหันมาหาคุณ';

  @override
  String get scanHintBack => 'จากด้านหน้า หมุนทั้งคิวบ์ไปทางซ้ายสองครั้ง';

  @override
  String get scanHintLeft => 'จากด้านหน้า หมุนทั้งคิวบ์ไปทางขวาหนึ่งครั้ง';

  @override
  String get scanHintUp => 'จากด้านหน้า เอียงด้านบนเข้าหาตัวให้หันไปทางกล้อง';

  @override
  String get scanHintDown =>
      'จากด้านหน้า เอียงด้านล่างเข้าหาตัวให้หันไปทางกล้อง';

  @override
  String get scanAlignHint => 'ให้เห็นเต็มด้าน แล้วจะถ่ายเอง';

  @override
  String get scanCapture => 'ถ่ายด้านนี้';

  @override
  String get scanGlareTip =>
      'มีแสงสะท้อน: เอียงคิวบ์เล็กน้อย หรือถือโทรศัพท์ไว้เหนือคิวบ์เพื่อบังแสงจากด้านบน';

  @override
  String get scanDimTip => 'มืดเกินไป: ไปยังที่สว่างกว่านี้หรือเปิดไฟฉาย';

  @override
  String get scanTorch => 'ไฟฉาย';

  @override
  String get scanGuideLabel =>
      'คำแนะนำการสแกน: ด้านที่สแกนแล้วจะมีสี แตะด้านที่สแกนแล้วเพื่อสแกนใหม่';

  @override
  String get scanTapToRescan => 'แตะด้านที่สแกนแล้วเพื่อสแกนใหม่';

  @override
  String get scanCameraMissing => 'ไม่พบกล้องในอุปกรณ์นี้';

  @override
  String get scanCameraDenied =>
      'ไม่ได้รับสิทธิ์ใช้กล้อง คุณยังใส่สีด้วยตัวเองได้';

  @override
  String get scanCameraFailed => 'เปิดกล้องไม่ได้';

  @override
  String get scanAllGood => 'สติกเกอร์ทุกชิ้นดูถูกต้อง';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีสติกเกอร์ $count ชิ้นที่ดูไม่ถูกต้อง',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'มีบางอย่างไม่ลงตัว';

  @override
  String scanIssueColors(int count) {
    return 'แต่ละสีต้องมี $count ชิ้นพอดี';
  }

  @override
  String get scanIssueCenters => 'มีชิ้นกลางสองชิ้นที่สีเดียวกัน';

  @override
  String get scanIssuePieces => 'ตรวจสติกเกอร์ที่กะพริบ: สีของมันเข้ากันไม่ได้';

  @override
  String get scanIssueTwist =>
      'ตรวจสติกเกอร์ที่กะพริบ: ดูเหมือนมีชิ้นมุมหนึ่งบิดอยู่';

  @override
  String get scanIssueFlip =>
      'ตรวจสติกเกอร์ที่กะพริบ: ดูเหมือนมีชิ้นขอบหนึ่งพลิกอยู่';

  @override
  String get scanIssueParity =>
      'ตรวจสติกเกอร์ที่กะพริบ: ดูเหมือนมีสองชิ้นสลับที่กัน';

  @override
  String get scanIssueUnavailable => 'การตรวจสีใช้ไม่ได้บนอุปกรณ์นี้';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีสติกเกอร์ $count ชิ้นที่อ่านยาก: ช่วยตรวจดูสักนิด',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'แตะสติกเกอร์เพื่อเปลี่ยนสี · กดค้างเพื่อเปิดจานสี';

  @override
  String get scanRescanFace => 'สแกนด้านใดด้านหนึ่งใหม่';

  @override
  String get scanCancelRescan => 'กลับไปที่สี';

  @override
  String get scanPaletteTitle => 'เลือกสี';

  @override
  String get scanOpen3d => 'เปิดแบบ 3D';

  @override
  String get scanRestart => 'เริ่มใหม่';

  @override
  String get modeTimer => 'จับเวลาความเร็ว';

  @override
  String get modeTimerDesc =>
      'โจทย์สลับ เวลาตรวจดู ค่าเฉลี่ย และสถิติที่ดีที่สุด';

  @override
  String get modeDaily => 'ความท้าทายประจำวัน';

  @override
  String get modeDailyDesc => 'โจทย์ใหม่ทุกวัน รักษาสถิติต่อเนื่องไว้ให้ได้';

  @override
  String get modePatterns => 'คลังลวดลาย';

  @override
  String get modePatternsDesc =>
      'ลายตารางหมากรุก ซูเปอร์ฟลิป และอีกมากมาย เล่นแบบ 3D';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ต่อเนื่อง $count วัน',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'อะคาเดมี';

  @override
  String academyProgress(int done, int total) {
    return 'เรียนจบแล้ว $done จาก $total บท';
  }

  @override
  String get lessonAdvanced => 'ขั้นสูง';

  @override
  String get lessonNext => 'ถัดไป';

  @override
  String get lessonPrevious => 'ก่อนหน้า';

  @override
  String get lessonFinish => 'จบบทเรียน';

  @override
  String get lessonComplete => 'จบบทเรียนแล้ว!';

  @override
  String get lessonNextLesson => 'บทเรียนถัดไป';

  @override
  String get lessonBackToAcademy => 'กลับไปที่อะคาเดมี';

  @override
  String get lessonTryIt => 'ตาคุณแล้ว: ปัดชั้นที่ลูกศรชี้ หรือแตะ “ถัดไป”';

  @override
  String get lessonLookAround => 'ลากพื้นหลังเพื่อดูคิวบ์จากทุกด้าน';

  @override
  String holdPrompt(String top, String front) {
    return 'ถือคิวบ์โดยให้ชิ้นกลางสี$topอยู่ด้านบน และชิ้นกลางสี$frontหันมาหาคุณ';
  }

  @override
  String get trackBeginner => '3×3 สำหรับมือใหม่: ทีละชั้น';

  @override
  String get trackCfop => 'แนะนำ CFOP';

  @override
  String get trackTwoByTwo => '2×2 สำหรับมือใหม่';

  @override
  String get trackBigCubes => 'คิวบ์ใหญ่: การลดรูปและแพริตี';

  @override
  String moveSentence(String layer, String direction) {
    return 'หมุน$layer$direction';
  }

  @override
  String get moveFaceR => 'ด้านขวา';

  @override
  String get moveFaceL => 'ด้านซ้าย';

  @override
  String get moveFaceU => 'ด้านบน';

  @override
  String get moveFaceD => 'ด้านล่าง';

  @override
  String get moveFaceF => 'ด้านหน้า';

  @override
  String get moveFaceB => 'ด้านหลัง';

  @override
  String moveLayerInner(int depth, String face) {
    return 'ชั้นที่ $depth นับจาก$face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face (ลึก $depth ชั้น)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'ชั้นที่ $near–$far นับจาก$face';
  }

  @override
  String get moveLayerMiddle => 'ชั้นกลาง';

  @override
  String get moveDirUp => 'ขึ้น';

  @override
  String get moveDirDown => 'ลง';

  @override
  String get moveDirLeft => 'ไปทางซ้าย';

  @override
  String get moveDirRight => 'ไปทางขวา';

  @override
  String get moveDirClockwise => 'ตามเข็มนาฬิกา';

  @override
  String get moveDirCounter => 'ทวนเข็มนาฬิกา';

  @override
  String get moveDirBackClockwise => 'ตามเข็มนาฬิกาเมื่อมองจากด้านหลัง';

  @override
  String get moveDirBackCounter => 'ทวนเข็มนาฬิกาเมื่อมองจากด้านหลัง';

  @override
  String get moveDirHalf => 'ครึ่งรอบ (สองครั้ง)';

  @override
  String get moveRotateX => 'พลิกทั้งคิวบ์: ด้านหน้าขึ้นไปเป็นด้านบน';

  @override
  String get moveRotateXPrime => 'พลิกทั้งคิวบ์: ด้านหน้าลงไปเป็นด้านล่าง';

  @override
  String get moveRotateX2 => 'พลิกกลับทั้งคิวบ์: ด้านหน้าไปเป็นด้านหลัง';

  @override
  String get moveRotateY => 'หมุนทั้งคิวบ์: ด้านหน้าไปทางซ้าย';

  @override
  String get moveRotateYPrime => 'หมุนทั้งคิวบ์: ด้านหน้าไปทางขวา';

  @override
  String get moveRotateY2 => 'หมุนทั้งคิวบ์ครึ่งรอบ: ด้านหลังมาเป็นด้านหน้า';

  @override
  String get moveRotateZ => 'กลิ้งทั้งคิวบ์ตามเข็มนาฬิกา: ด้านบนไปทางขวา';

  @override
  String get moveRotateZPrime => 'กลิ้งทั้งคิวบ์ทวนเข็มนาฬิกา: ด้านบนไปทางซ้าย';

  @override
  String get moveRotateZ2 => 'กลิ้งทั้งคิวบ์ให้กลับหัว: ด้านบนไปเป็นด้านล่าง';

  @override
  String get phaseReductionCenters => 'ชิ้นกลาง';

  @override
  String get phaseReductionEdges => 'จับคู่ชิ้นขอบ';

  @override
  String get phaseReductionEdgeParity => 'แพริตีของชิ้นขอบ';

  @override
  String get phaseReductionOllParity => 'แพริตี OLL';

  @override
  String get phaseReductionPllParity => 'แพริตี PLL';

  @override
  String get explainReductionCenterBlock =>
      'การหมุนชั้นในที่นำชิ้นกลางหลายชิ้นกลับที่พร้อมกัน';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'นำชิ้นกลางสี$pieceไปยังด้านของมันด้วยการวน 3 ชิ้นที่ไม่กระทบชิ้นกลางที่เสร็จแล้ว';
  }

  @override
  String get explainReductionParityCenters =>
      'จัดชิ้นกลางที่ถูกการหมุนแก้แพริตีขยับไปให้กลับคืน';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'รวมชิ้นขอบสี$pieceด้วยการวน 3 ชิ้น โดยชิ้นกลางยังเรียบร้อยเหมือนเดิม';
  }

  @override
  String get explainReductionEdgeParity =>
      'ชิ้นขอบคู่สุดท้ายจับคู่ด้วยการวน 3 ชิ้นอย่างเดียวไม่ได้ (แพริตีของชิ้นขอบ) การหมุนชั้นในหนึ่งครั้งจะแก้ได้';

  @override
  String get explainReductionOllParity =>
      'แพริตี OLL: มีชิ้นขอบหนึ่งพลิกอยู่ ซึ่งไม่มีทางเกิดบน 3×3 สูตรนี้จะพลิกมันกลับ';

  @override
  String get explainReductionPllParity =>
      'แพริตี PLL: มีชิ้นขอบสองชิ้นสลับที่กัน ซึ่งเป็นไปไม่ได้บน 3×3 สูตรนี้จะสลับมันกลับ';

  @override
  String get patternsTitle => 'คลังลวดลาย';

  @override
  String get patternsHint => 'แตะลวดลายเพื่อดู แล้วทำตามบนคิวบ์ของคุณเอง';

  @override
  String get patternCheckerboard => 'ตารางหมากรุก';

  @override
  String get patternCubeInCube => 'คิวบ์ในคิวบ์';

  @override
  String get patternSuperflip => 'ซูเปอร์ฟลิป';

  @override
  String get patternDots => 'จุด';

  @override
  String get patternCross => 'กากบาท';

  @override
  String get patternPython => 'งูหลาม';

  @override
  String get phasePattern => 'สร้างลวดลาย';

  @override
  String get explainPatternStep =>
      'ทำตามทีละท่าบนคิวบ์ของคุณเอง แตะ “แก้” เพื่อทำให้กลับเป็นปกติ';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'จับเวลาความเร็ว';

  @override
  String get timerHoldToStart => 'กดค้าง แล้วปล่อยเพื่อเริ่ม';

  @override
  String get timerReleaseToStart => 'ปล่อยเพื่อเริ่ม';

  @override
  String get timerTapToStop => 'แตะที่ใดก็ได้เพื่อหยุด';

  @override
  String get timerInspectionToggle => 'ตรวจดู 15 วินาที';

  @override
  String get timerLoadingScramble => 'กำลังสร้างโจทย์สลับ…';

  @override
  String get timerPb => 'ดีที่สุด';

  @override
  String get timerSolves => 'จำนวนครั้ง';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'ลบ';

  @override
  String get timerHistory => 'ประวัติ';

  @override
  String get timerNoSolves => 'ยังไม่มีเวลาที่บันทึก สลับคิวบ์แล้วเริ่มเลย!';

  @override
  String get timerNewPb => 'สถิติใหม่ที่ดีที่สุดของคุณ!';

  @override
  String get timerClearHistory => 'ล้างประวัติ';

  @override
  String get timerScrambleHint =>
      'ถือให้สีขาวอยู่บน สีเขียวอยู่หน้า แล้วสลับตามนี้:';

  @override
  String get dailyTitle => 'ความท้าทายประจำวัน';

  @override
  String dailyFor(String date) {
    return 'ความท้าทายของวันที่ $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'ต่อเนื่องนานที่สุด: $count';
  }

  @override
  String get dailyDone => 'วันนี้เสร็จแล้ว! พรุ่งนี้กลับมาใหม่นะ';

  @override
  String get dailyNotDone => 'แก้โจทย์ของวันนี้เพื่อรักษาสถิติต่อเนื่อง';

  @override
  String get dailySolveVirtual => 'แก้บนคิวบ์ 3D';

  @override
  String get dailyTimeIt => 'จับเวลากับคิวบ์ของคุณ';

  @override
  String get dailyHint => 'คำใบ้';

  @override
  String dailyHintText(String moves) {
    return 'เริ่มจากกากบาทขาว: $moves';
  }

  @override
  String get dailyHintFailed => 'ตอนนี้ยังไม่มีคำใบ้';

  @override
  String get lessonBasics => 'รู้จักคิวบ์';

  @override
  String get lessonBasicsDesc => 'ชิ้นส่วน ด้าน และชื่อท่าหมุน';

  @override
  String get stepBasicsPieces => 'ชิ้นส่วนสามแบบ';

  @override
  String get stepBasicsPiecesBody =>
      'ชิ้นกลางไม่เคยย้ายที่และเป็นตัวกำหนดสีของแต่ละด้าน ชิ้นขอบมีสองสี ชิ้นมุมมีสามสี การแก้คิวบ์คือการย้ายชิ้นขอบและชิ้นมุมทุกชิ้นไปอยู่ข้างชิ้นกลางที่สีตรงกัน';

  @override
  String get stepBasicsFaces => 'ตัวอักษรของหกด้าน';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F และ B คือด้านขวา ซ้าย บน ล่าง หน้า และหลัง ตัวอักษรเดี่ยวๆ หมายถึงหมุนตามเข็มนาฬิกาหนึ่งในสี่รอบ เหมือนมองตรงไปที่ด้านนั้น';

  @override
  String get stepBasicsPrime => 'ไพรม์และการหมุนสองครั้ง';

  @override
  String get stepBasicsPrimeBody =>
      'เครื่องหมายอะพอสทรอฟี (R\') คือหมุนกลับทาง หรือทวนเข็มนาฬิกา ส่วนเลข 2 (U2) คือหมุนครึ่งรอบ: หนึ่งในสี่รอบสองครั้ง';

  @override
  String get stepCrossGoal => 'เป้าหมาย';

  @override
  String get stepCrossGoalBody =>
      'ถือให้สีเหลืองอยู่บนและสีเขียวหันมาหาคุณ ขั้นแรกรวมชิ้นขอบขาวทั้งสี่ไว้รอบชิ้นกลางสีเหลือง หันสีขาวขึ้นเหมือนกลีบดอกไม้ จากนั้นนำแต่ละชิ้นลงไปหาชิ้นกลางสีขาว โดยให้สีด้านข้างตรงกับชิ้นกลางที่อยู่ข้างกัน';

  @override
  String get stepCrossTop => 'ชิ้นขอบอยู่ชั้นบน';

  @override
  String get stepCrossTopBody =>
      'ชิ้นขอบขาวที่อยู่ชั้นบนและหันสีขาวขึ้นคือกลีบเดซี่ หมุนชั้นบนจนสีด้านข้างอยู่เหนือชิ้นกลางสีเดียวกันพอดี แล้วหมุนด้านนั้นสองครั้ง (180°) เพื่อนำลงไปหาชิ้นกลางสีขาว';

  @override
  String get stepCrossMiddle => 'ชิ้นขอบอยู่ชั้นกลาง';

  @override
  String get stepCrossMiddleBody =>
      'ชิ้นขอบที่ติดอยู่ในชั้นกลางต้องขึ้นบนก่อน: หมุนด้านของมันขึ้น หมุนชั้นบนหลบไป แล้วหมุนด้านนั้นกลับ ชิ้นที่วางไว้แล้วจะได้อยู่ที่เดิม ตอนนี้มันเป็นกลีบอยู่ชั้นบนแล้ว: จัดให้ตรงและหมุนด้านนั้นสองครั้ง';

  @override
  String get stepCornersInsert => 'เหนือช่องของมัน';

  @override
  String get stepCornersInsertBody =>
      'หมุนชั้นบนจนชิ้นมุมขาวอยู่เหนือช่องของมันพอดี ระหว่างชิ้นกลางสองชิ้นที่ตรงกับสีด้านข้าง ตรงนี้หมุนชั้นบนครั้งเดียวแล้วทำ R U\' R\' ก็พอ: U พาชิ้นมุมมาเหนือช่อง และ R U\' R\' สอดมันเข้าไปโดยหันสีขาวลง';

  @override
  String get stepCornersRepeat => 'สีขาวหันขึ้น';

  @override
  String get stepCornersRepeatBody =>
      'ให้ช่องอยู่หน้าขวาแล้วทำ R U R\' U\' ซ้ำจนสีขาวหันลง: หนึ่งครั้งถ้าสีขาวหันขวา สามครั้งถ้าหันขึ้น ห้าครั้งถ้าหันมาหาคุณ ระหว่างนั้นชั้นบนจะดูยุ่ง แต่เดี๋ยวก็เข้าที่เอง';

  @override
  String get stepMiddleRight => 'ใส่ชิ้นขอบไปทางขวา';

  @override
  String get stepMiddleRightBody =>
      'หาชิ้นขอบชั้นบนที่ไม่มีสีเหลือง หมุนชั้นบนจนสีด้านหน้าตรงกับชิ้นกลางที่หันมาหาคุณ ถ้าสีด้านบนตรงกับชิ้นกลางด้านขวา ให้ส่งไปทางขวา: U R U\' R\' U\' F\' U F';

  @override
  String get stepMiddleLeft => 'ใส่ชิ้นขอบไปทางซ้าย';

  @override
  String get stepMiddleLeftBody =>
      'ถ้าสีด้านบนตรงกับชิ้นกลางด้านซ้ายแทน ให้ใช้ท่ากลับด้าน: U\' L\' U L U F U\' F\' ชั้นสีขาวจะกลับมาครบทุกครั้ง';

  @override
  String get stepYellowCross => 'สูตรเดียว';

  @override
  String get stepYellowCrossBody =>
      'ดูเฉพาะชิ้นขอบเหลืองที่อยู่ด้านบน ถือให้รูป L อยู่หลังซ้าย และเส้นตรงวางจากซ้ายไปขวา แล้วทำ F R U R\' U\' F\' เส้นตรงทำหนึ่งครั้ง รูป L สองครั้ง จุดไม่เกินสามครั้ง';

  @override
  String get stepYellowEdges => 'จัดชิ้นขอบให้ตรง';

  @override
  String get stepYellowEdgesBody =>
      'หมุนชั้นบนจนชิ้นขอบสองชิ้นตรงกับชิ้นกลางด้านข้าง เมื่อชิ้นหนึ่งอยู่หลังและอีกชิ้นอยู่ขวา R U R\' U R U2 R\' U จะสลับที่ชิ้นขอบหน้ากับซ้าย';

  @override
  String get stepPlaceCorners => 'วนหนึ่งครั้ง';

  @override
  String get stepPlaceCornersBody =>
      'ชิ้นมุมถือว่าอยู่ถูกบ้านเมื่อสีของมันตรงกับชิ้นกลางสามชิ้นรอบๆ แม้จะบิดอยู่ ให้ชิ้นมุมที่ถูกบ้านอยู่หน้าขวา: U R U\' L\' U R\' U\' L จะวนอีกสามชิ้น ทำซ้ำจนครบทั้งสี่';

  @override
  String get stepTwistCorners => 'ชิ้นมุมบิดสองชิ้น';

  @override
  String get stepTwistCornersBody =>
      'ให้ชิ้นมุมที่ยังไม่เสร็จอยู่หน้าขวา ทำ R\' D\' R D ซ้ำทีละคู่จนสีเหลืองอยู่ด้านบน แล้วหมุนเฉพาะชั้นบนเพื่อนำชิ้นถัดไปมา ด้านล่างจะดูพังจนถึงชิ้นมุมสุดท้าย: ทำต่อไปได้เลย';

  @override
  String get lessonCfopIntro => 'CFOP คืออะไร';

  @override
  String get lessonCfopIntroDesc => 'กากบาท, F2L, OLL, PLL';

  @override
  String get stepCfopOverview => 'สี่ขั้นตอน';

  @override
  String get stepCfopOverviewBody =>
      'นักเล่นคิวบ์สายความเร็วเริ่มจากกากบาท จากนั้นจับคู่ชิ้นมุมชั้นแรกกับชิ้นขอบชั้นกลาง (F2L) จัดทิศชั้นสุดท้าย (OLL) และปิดท้ายด้วยการจัดตำแหน่ง (PLL)';

  @override
  String get stepCfopCross => 'วางแผนกากบาทสามท่า';

  @override
  String get stepCfopCrossTwo => 'วางแผนกากบาทสองท่า';

  @override
  String get stepCfopCrossBody =>
      'ใน CFOP เราวางแผนกากบาทตั้งแต่ช่วงตรวจดู แล้วทำไว้ด้านล่างในราวแปดท่า';

  @override
  String get lessonF2l => 'พื้นฐาน F2L';

  @override
  String get lessonF2lDesc => 'จับคู่ชิ้นมุมกับชิ้นขอบของมัน';

  @override
  String get stepF2lRight => 'ใส่เป็นคู่';

  @override
  String get stepF2lRightBody =>
      'เมื่อชิ้นมุมกับชิ้นขอบของมันอยู่ติดกันบนชั้นบน ให้พามาเหนือช่องแล้วใส่ลงไปพร้อมกัน';

  @override
  String get stepF2lLeft => 'คู่ฝั่งมือซ้าย';

  @override
  String get stepF2lLeftBody =>
      'กรณีเดียวกันในอีกฝั่งคือท่ากลับด้าน U\' L\' U L การหมุนทั้งคิวบ์ (y) ช่วยให้คุณใช้มือข้างที่ถนัดกว่าได้';

  @override
  String get lessonOll => 'OLL สองขั้น';

  @override
  String get lessonOllDesc => 'ทำด้านบนให้เป็นสีเหลือง';

  @override
  String get stepOllSune => 'ชิ้นมุมเหลืองหันขึ้นหนึ่งชิ้น';

  @override
  String get stepOllSuneBody =>
      'เมื่อมีชิ้นมุมเหลืองหันขึ้นหนึ่งชิ้นที่หน้าซ้าย Sune (R U R\' U R U2 R\') จะจัดทิศอีกสามชิ้นที่เหลือ กรณีอื่นส่วนใหญ่ก็ใช้ Sune และท่ากลับด้านของมัน';

  @override
  String get lessonPll => 'PLL สองขั้น';

  @override
  String get lessonPllDesc => 'แก้คิวบ์ให้เสร็จ';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm สลับที่ชิ้นมุมสองชิ้นและชิ้นขอบสองชิ้น ใช้มันจัดตำแหน่งชิ้นมุม: ถือให้ชิ้นมุมสองชิ้นที่ต้องสลับที่กันอยู่ทางขวา';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'เมื่อชิ้นมุมเสร็จแล้ว U-perm จะวนชิ้นขอบสามชิ้น ให้ด้านที่เสร็จแล้วอยู่ด้านหลัง';

  @override
  String get lessonTwoFirst => 'ทำด้านขาว';

  @override
  String get lessonTwoFirstDesc => 'ทำหนึ่งด้านโดยให้ชิ้นมุมสีตรงกัน';

  @override
  String get stepTwoIntro => 'มีแต่ชิ้นมุม';

  @override
  String get stepTwoIntroBody =>
      '2×2 มีแค่ชิ้นมุมแปดชิ้น: ไม่มีชิ้นขอบ ไม่มีชิ้นกลาง ทำชั้นขาวไว้ด้านล่างให้สีด้านข้างที่อยู่ติดกันตรงกัน แล้วจบด้วยเส้นทางเดียว: Sune ให้ด้านบนเป็นสีเหลือง แล้วต่อด้วย T-perm หรือ Y-perm';

  @override
  String get lessonTwoOll => 'ทำด้านบนให้เหลือง';

  @override
  String get lessonTwoOllDesc =>
      'พลิกคิวบ์กลับ แล้วใช้ท่าสนุกๆ ท่าเดียวจนด้านบนเหลืองทั้งหมด';

  @override
  String get lessonTwoPbl => 'สลับที่ชิ้นมุมสุดท้าย';

  @override
  String get lessonTwoPblDesc => 'ท่าสลับที่ท่าเดียวก็แก้ทั้งคิวบ์ได้เสร็จ';

  @override
  String get stepTwoAdjacent => 'สลับที่แบบติดกัน';

  @override
  String get stepTwoAdjacentBody =>
      'ไฟหน้าคือสติกเกอร์สีเดียวกันสองชิ้นบนแถวบนของด้านหนึ่ง หมุนชั้นบนจนไฟหน้าอยู่ทางซ้าย ชิ้นมุมสองชิ้นที่ต้องสลับที่จะได้อยู่ทางขวา แล้วทำ T-perm';

  @override
  String get stepTwoDiagonal => 'สลับที่แบบทแยง';

  @override
  String get stepTwoDiagonalBody =>
      'ถ้าไม่มีไฟหน้าเลย แปลว่าชิ้นมุมที่ทแยงกันสองชิ้นต้องสลับที่กัน: ทำ Y-perm จากด้านไหนก็ได้ แล้วหมุนชั้นบนให้ตรงกันทั้งหมด';

  @override
  String get lessonBigIntro => 'ชิ้นส่วนของคิวบ์ใหญ่';

  @override
  String get lessonBigIntroDesc => 'ชิ้นกลาง ปีก และชั้นใน';

  @override
  String get stepBigPieces => 'ไม่มีชิ้นกลางที่อยู่กับที่';

  @override
  String get stepBigPiecesBody =>
      'บน 4×4 แต่ละด้านมีชิ้นกลางสี่ชิ้นที่ย้ายที่ได้ และชิ้นขอบแต่ละชิ้นประกอบด้วยปีกสองข้าง ไม่มีชิ้นกลางไหนอยู่กับที่ จึงต้องดูลำดับสีจากชิ้นมุม: ขาวตรงข้ามเหลือง น้ำเงินตรงข้ามเขียว แดงตรงข้ามส้ม';

  @override
  String get stepBigSlices => 'การหมุนกว้างและหมุนชั้นใน';

  @override
  String get stepSlicesInner => 'หมุนชั้นในของสองด้าน';

  @override
  String get stepBigSlicesBody =>
      'Rw หมุนสองชั้นทางขวาพร้อมกัน ส่วน 2R หมุนเฉพาะชั้นที่สองนับจากขวา ท่าเหล่านี้ย้ายชิ้นกลางและปีก';

  @override
  String get lessonBigCenters => 'ชิ้นกลาง';

  @override
  String get lessonBigCentersDesc => 'รวมกลุ่มชิ้นกลาง';

  @override
  String get stepBigCenterCycle => 'วนชิ้นกลาง 3 ชิ้น';

  @override
  String get stepBigCenterCycleBody =>
      'คอมมิวเทเตอร์นี้ย้ายชิ้นกลางสามชิ้นพอดีและไม่กระทบส่วนอื่น ชิ้นกลางที่เสร็จแล้วจึงยังเรียบร้อย ใช้เมื่อมีชิ้นหลงหนึ่งชิ้นที่เข้าแถบไม่ได้';

  @override
  String get lessonBigEdges => 'จับคู่ชิ้นขอบ';

  @override
  String get lessonBigEdgesDesc => 'รวมปีกให้เป็นชิ้นขอบเต็มชิ้น';

  @override
  String get lessonBigSolve => 'แก้ 4×4 แบบ 3×3';

  @override
  String get lessonBigSolveDesc => 'ทำให้เสร็จทีละชั้นเหมือน 3×3';

  @override
  String get introGoalBigSolve =>
      'แก้ 4×4 ที่ลดรูปแล้วเหมือน 3×3 ทีละชั้น โดยหมุนเฉพาะชั้นนอก';

  @override
  String get introHowBigSolve =>
      'ตั้งแต่นี้หมุนเฉพาะชั้นนอก ไม่อย่างนั้นชิ้นขอบที่จับคู่ไว้จะแยกออกจากกัน\nกากบาทขาวและชิ้นมุม ชั้นกลาง แล้วต่อด้วยชั้นเหลือง\nตอนจบมีชิ้นขอบหนึ่งพลิกหรือสองชิ้นสลับที่กันใช่ไหม นั่นคือแพริตี: บทเรียนถัดไปจะแก้ให้';

  @override
  String get introHoldBigSolve =>
      'สีของชั้นแรกอยู่ด้านล่างเหมือนบน 3×3 เป๊ะ ส่วนชิ้นมุมที่จะใส่อยู่หน้าขวา';

  @override
  String get introWhyBigSolve =>
      'การหมุนชั้นในจะทำให้ชิ้นกลางและชิ้นขอบแยกกันอีก ส่วนการหมุนชั้นนอกจะย้ายแต่ละบล็อกเหมือนเป็นชิ้นเดียวของ 3×3';

  @override
  String get stepBigAsThree => 'ตอนนี้มันคือ 3×3 แล้ว';

  @override
  String get stepBigAsThreeBody =>
      'เมื่อชิ้นกลางและชิ้นขอบเสร็จ 4×4 จะเล่นเหมือน 3×3 ขนาดใหญ่ หมุนเฉพาะชั้นนอกและไปทีละชั้น: กากบาทขาวและชิ้นมุม ชั้นกลาง แล้วต่อด้วยชั้นเหลือง 4×4 ไม่มีชิ้นกลางที่อยู่กับที่: บล็อกชิ้นกลาง 2×2 ที่คุณทำไว้คือตัวบอกสีของแต่ละด้าน';

  @override
  String get stepBigEdgePair => 'จับคู่แล้วคืนที่';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' จัดปีกสองข้างที่ตรงกันให้อยู่แนวเดียวกัน R U R\' F R\' F\' R สลับชิ้นขอบที่ยังไม่จับคู่เข้ามา และ Uw นำชิ้นกลางกลับที่ เปิดชั้นไหนไว้ต้องปิดชั้นนั้นเสมอ';

  @override
  String get lessonBigParity => 'แพริตี';

  @override
  String get lessonBigParityDesc => 'แพริตี OLL และ PLL บนคิวบ์ขนาดเลขคู่';

  @override
  String get stepBigOllParity => 'แพริตี OLL';

  @override
  String get stepBigOllParityBody =>
      'ชิ้นขอบพลิกเพียงชิ้นเดียวเกิดบน 3×3 ไม่ได้: นี่คือแพริตี OLL ไม่ใช่ความผิดพลาด ให้มันอยู่ด้านหน้าของชั้นบนแล้วเล่นสูตรยาว สูตรนี้ยังสลับที่ชิ้นขอบบนซ้ายกับขวาและชิ้นมุมสองชิ้นด้วย ซึ่งขั้นท้ายๆ ของ 3×3 จะแก้ให้';

  @override
  String get stepBigPllParity => 'แพริตี PLL';

  @override
  String get stepBigPllParityBody =>
      'ตอนจบมีชิ้นขอบสองชิ้นสลับที่กัน และไม่มีสูตร 3×3 ไหนใช้ได้เลยใช่ไหม นั่นคือแพริตี PLL ถือให้สองชิ้นนั้นอยู่ด้านหน้าและด้านหลังของชั้นบน: 2R2 U2 2R2 Uw2 2R2 2U2 จะสลับที่ให้';

  @override
  String get introGoalHeading => 'เป้าหมายคืออะไร';

  @override
  String get introHowHeading => 'ทำอย่างไร';

  @override
  String get introHoldHeading => 'ถืออย่างไร';

  @override
  String get introWhyHeading => 'ทำไมถึงได้ผล';

  @override
  String get introStart => 'เข้าใจแล้ว เริ่มทีละขั้น';

  @override
  String get introDontShowAgain => 'ไม่ต้องแสดงอัตโนมัติอีก';

  @override
  String get introShowGoal => 'ดูเป้าหมาย';

  @override
  String get introStateStart => 'เริ่มต้น';

  @override
  String get introStateGoal => 'เป้าหมาย';

  @override
  String get introPlayMorph => 'เล่นตั้งแต่เริ่มจนถึงเป้าหมาย';

  @override
  String get introGoalBasics =>
      'เรียนรู้วิธีอ่านคิวบ์: ชิ้นส่วน ด้านทั้งหก และตัวอักษรที่บอกท่าหมุน';

  @override
  String get introGoalCross =>
      'ทำเครื่องหมายบวกสีขาวไว้ด้านล่าง โดยให้ชิ้นขอบขาวทุกชิ้นตรงกับสีของชิ้นกลางที่อยู่ข้างกันด้วย';

  @override
  String get introGoalCorners =>
      'ใส่ชิ้นมุมขาวทั้งสี่เพื่อให้ชั้นแรกเสร็จทั้งชั้น: ด้านขาวพร้อมสีด้านข้างที่ตรงกัน';

  @override
  String get introGoalMiddle =>
      'ใส่ชิ้นขอบชั้นกลางทั้งสี่ชิ้นเพื่อให้สองชั้นแรกเสร็จ';

  @override
  String get introGoalYellowCross =>
      'ทำเครื่องหมายบวกสีเหลืองไว้ด้านบน สีด้านข้างยังไม่ต้องตรงกันก็ได้';

  @override
  String get introGoalYellowEdges =>
      'จัดชิ้นขอบของกากบาทเหลืองทุกชิ้นให้ตรงกับสีของชิ้นกลางด้านข้าง';

  @override
  String get introGoalYellowCorners =>
      'ย้ายชิ้นมุมเหลืองทุกชิ้นไปยังที่ของมัน แม้จะยังบิดอยู่ก็ตาม';

  @override
  String get introGoalTwistCorners =>
      'บิดชิ้นมุมเหลืองให้ถูกทิศเพื่อให้ทั้งคิวบ์แก้เสร็จ';

  @override
  String get introGoalCfopIntro =>
      'ดูแผนของสายความเร็ว: กากบาท สองชั้นแรก แล้วชั้นสุดท้ายในสองขั้น';

  @override
  String get introGoalF2l =>
      'ใส่ชิ้นมุมขาวแต่ละชิ้นพร้อมกับชิ้นขอบชั้นกลางของมัน เสร็จสองชั้นในคราวเดียว';

  @override
  String get introGoalOll => 'ทำด้านบนให้เหลืองทั้งด้านด้วยหนึ่งหรือสองสูตร';

  @override
  String get introGoalPll =>
      'ย้ายชิ้นส่วนชั้นสุดท้ายเข้าที่เพื่อแก้คิวบ์ให้เสร็จ';

  @override
  String get introGoalTwoFirst => 'ทำชั้นขาวให้ครบหนึ่งชั้นบน 2×2';

  @override
  String get introGoalTwoOll => 'ทำด้านบนของ 2×2 ให้เหลืองทั้งหมด';

  @override
  String get introGoalTwoPbl =>
      'พาชิ้นมุมสุดท้ายเข้าที่ด้วย T-perm หรือ Y-perm หนึ่งครั้ง แล้วจัดชั้นบนให้ตรงเพื่อแก้ 2×2 ให้เสร็จ';

  @override
  String get introGoalBigIntro =>
      'รู้จัก 4×4: ชิ้นกลาง ชิ้นขอบคู่ ชิ้นมุม และท่าที่ใช้หมุนมัน';

  @override
  String get introGoalBigCenters =>
      'รวมชิ้นกลางของแต่ละด้านให้เป็นบล็อกสีเดียวกัน';

  @override
  String get introGoalBigEdges =>
      'จับคู่ชิ้นขอบที่ตรงกันจนทุกขอบดูเหมือนชิ้นขอบเดี่ยวของ 3×3';

  @override
  String get introGoalBigParity =>
      'แก้สองกรณีของ 4×4 ที่ไม่มีทางเกิดบน 3×3: ชิ้นขอบพลิกหนึ่งชิ้น (แพริตี OLL) หรือชิ้นขอบสลับที่กันสองชิ้น (แพริตี PLL)';

  @override
  String get introHowBasics =>
      'ชิ้นกลางไม่เคยย้ายที่ จึงบอกสีของแต่ละด้านได้\nตัวอักษรแต่ละตัวหมุนหนึ่งด้านตามเข็มนาฬิกาหนึ่งในสี่รอบ\nเครื่องหมาย (\') คือหมุนกลับ ส่วนเลข 2 คือหมุนสองครั้ง';

  @override
  String get introHoldBasics =>
      'ถืออย่างไรก็ได้: ชิ้นกลางอยู่ที่เดิม สีจึงบอกได้เสมอว่าด้านไหนเป็นด้านไหน';

  @override
  String get introWhyBasics =>
      'ทุกสูตรก็คือตัวอักษรเหล่านี้เรียงต่อกัน การอ่านให้ออกจึงเป็นทักษะแรก';

  @override
  String get introHowCross =>
      'นำชิ้นขอบขาวแต่ละชิ้นขึ้นด้านบน หันสีขาวขึ้น รอบชิ้นกลางสีเหลืองเหมือนกลีบดอกไม้\nหมุนชั้นบนจนสีด้านข้างของกลีบอยู่เหนือชิ้นกลางที่ตรงกัน\nหมุนด้านนั้นสองครั้งเพื่อนำลง ทำซ้ำให้ครบสี่ชิ้น';

  @override
  String get introHoldCross =>
      'ชิ้นกลางสีเหลืองอยู่บน สีขาวอยู่ล่างตลอดขั้นนี้ ใช้การหมุนชั้นบน ไม่ใช่หมุนทั้งคิวบ์ เพื่อจัดกลีบให้ตรง';

  @override
  String get introWhyCross =>
      'เมื่อสีขาวหันขึ้นอยู่ด้านบน หมุนด้านหน้าสองครั้งจะพาชิ้นขอบไปอยู่ข้างชิ้นกลางสีขาว หันสีขาวลง และสีด้านข้างตรงกันอยู่แล้ว';

  @override
  String get introHowCorners =>
      'หมุนชั้นบนจนชิ้นมุมขาวอยู่เหนือช่องว่างของมัน แล้วถือให้ช่องนั้นอยู่หน้าขวา\nทำ R U R\' U\' ซ้ำ: หนึ่งครั้งถ้าสีขาวหันขวา สามครั้งถ้าหันขึ้น ห้าครั้งถ้าหันมาหาคุณ\nทำแบบเดียวกันกับชิ้นมุมอีกสามชิ้น';

  @override
  String get introHoldCorners =>
      'สีขาวอยู่ล่าง สีเหลืองอยู่บน ชิ้นมุมอยู่หน้าขวา เหนือช่องของมันพอดี';

  @override
  String get introWhyCorners =>
      'R U R\' U\' ยกช่องขึ้นแล้ววางกลับ: แต่ละรอบบิดชิ้นมุมทีละนิดจนสีขาวหันลง โดยกากบาทไม่เสียเลย';

  @override
  String get introHowMiddle =>
      'หาชิ้นขอบชั้นบนที่ไม่มีสีเหลือง แล้วจัดสีด้านหน้าให้ตรงกับชิ้นกลางข้างใต้\nสีด้านบนจะบอกว่าต้องไปทางไหน: ขวาหรือซ้าย\nส่งลงไปด้วยท่าใส่ 8 ท่า ชั้นขาวจะกลับมาทุกครั้ง';

  @override
  String get introHoldMiddle =>
      'สีขาวอยู่ล่าง สีเหลืองอยู่บน ชิ้นขอบอยู่ด้านหน้า โดยสีด้านหน้าตรงกับชิ้นกลางข้างใต้';

  @override
  String get introWhyMiddle =>
      'ท่าใส่จะยกช่องหลบไป สอดชิ้นขอบเข้า แล้วพาชั้นขาวกลับมา ชิ้นขอบที่มีสีเหลืองต้องอยู่ด้านบน ไม่ใช่ชั้นกลาง';

  @override
  String get introHowYellowCross =>
      'ดูเฉพาะชิ้นขอบเหลืองที่อยู่ด้านบน: จุด รูป L หรือเส้นตรง\nถือให้รูป L อยู่หลังซ้าย เส้นตรงวางจากซ้ายไปขวา แล้วทำ F R U R\' U\' F\'\nเส้นตรงทำหนึ่งครั้ง รูป L สองครั้ง จุดไม่เกินสามครั้ง';

  @override
  String get introHoldYellowCross =>
      'สีขาวอยู่ล่าง สีเหลืองอยู่บน รูป L อยู่หลังซ้าย เส้นตรงวางจากซ้ายไปขวา ส่วนจุดถืออย่างไรก็ได้';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' พลิกชิ้นขอบบนให้หันขึ้นครั้งละสองชิ้น โดยไม่กระทบสองชั้นแรก';

  @override
  String get introHowYellowEdges =>
      'หมุนชั้นบนจนชิ้นขอบสองชิ้นตรงกับชิ้นกลางด้านข้าง\nถือให้สองชิ้นนั้นอยู่ด้านหลังและด้านขวา แล้วทำ R U R\' U R U2 R\' U\nถ้าชิ้นที่ตรงอยู่ตรงข้ามกัน ให้ทำหนึ่งครั้งจากด้านไหนก็ได้ก่อน';

  @override
  String get introHoldYellowEdges =>
      'สีเหลืองอยู่บน ชิ้นขอบที่ตรงแล้วชิ้นหนึ่งอยู่หลัง อีกชิ้นอยู่ขวา';

  @override
  String get introWhyYellowEdges =>
      'สูตรนี้ย้ายเฉพาะชิ้นส่วนด้านบน สองชั้นแรกจึงกลับมาเสมอ';

  @override
  String get introHowYellowCorners =>
      'ชิ้นมุมถือว่าอยู่ถูกบ้านเมื่อสีของมันตรงกับชิ้นกลางสามชิ้นรอบๆ แม้จะบิดอยู่\nให้ชิ้นมุมที่ถูกบ้านอยู่หน้าขวา\nU R U\' L\' U R\' U\' L จะวนอีกสามชิ้น ทำซ้ำจนครบทั้งสี่';

  @override
  String get introHoldYellowCorners =>
      'สีเหลืองอยู่บน ชิ้นมุมที่ถูกบ้านแล้วอยู่หน้าขวา ถ้ายังไม่มี ใช้ชิ้นมุมไหนก็ได้';

  @override
  String get introWhyYellowCorners =>
      'สูตรนี้วนชิ้นมุมสามชิ้นเป็นวงและปล่อยชิ้นที่หน้าขวาไว้ที่เดิม ทุกครั้งที่ทำซ้ำจึงมีชิ้นมุมกลับบ้านเพิ่มขึ้น';

  @override
  String get introHowTwistCorners =>
      'ให้ชิ้นมุมที่ยังไม่เสร็จอยู่หน้าขวา\nทำ R\' D\' R D ซ้ำทีละคู่จนสีเหลืองของมันหันขึ้น\nหมุนเฉพาะชั้นบนเพื่อทำชิ้นถัดไป ด้านล่างจะกลับมาพร้อมชิ้นมุมสุดท้าย';

  @override
  String get introHoldTwistCorners =>
      'สีเหลืองอยู่บน ชิ้นมุมที่จะบิดอยู่หน้าขวา ระหว่างชิ้นมุมแต่ละชิ้นให้หมุนเฉพาะชั้นบน ห้ามหมุนทั้งคิวบ์';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D บิดชิ้นมุมและทำให้ด้านล่างยุ่ง แต่ด้านล่างจะกลับมาเมื่อบิดครบทุกชิ้นมุม ถ้าหยุดกลางทางมันจะค้างพังอยู่แบบนั้น';

  @override
  String get introHowCfopIntro =>
      'กากบาท: ชิ้นขอบสี่ชิ้น วางแผนตั้งแต่ช่วงตรวจดู\nF2L: ใส่ชิ้นมุมแต่ละชิ้นพร้อมชิ้นขอบของมัน\nOLL ทำด้านบนให้เหลือง แล้ว PLL พาชิ้นส่วนกลับบ้าน';

  @override
  String get introHoldCfopIntro =>
      'สายความเร็วทำกากบาทไว้ด้านล่าง เพื่อให้มองหาชิ้นถัดไปได้ระหว่างหมุน';

  @override
  String get introWhyCfopIntro =>
      'แก้ชิ้นมุมพร้อมชิ้นขอบช่วยประหยัดท่าไปมาก และการจำกรณีได้ก็ดีกว่าการลองผิดลองถูก';

  @override
  String get introHowF2l =>
      'หาชิ้นมุมและชิ้นขอบที่เข้าคู่กันในชั้นบน\nจับคู่กันเหนือช่องของมัน\nใส่ทั้งคู่ลงไปในสามหรือสี่ท่า';

  @override
  String get introHoldF2l =>
      'กากบาทอยู่ด้านล่าง ช่องของคู่อยู่หน้าขวา หรือหน้าซ้ายถ้าเป็นท่ากลับด้าน';

  @override
  String get introWhyF2l =>
      'ชิ้นมุมและชิ้นขอบที่จับคู่แล้วลงช่องพร้อมกัน จึงได้สองชั้นไปพร้อมกันแทนที่จะทีละชิ้น';

  @override
  String get introHowOll =>
      'ทำกากบาทเหลืองก่อนด้วย F R U R\' U\' F\'\nแล้วจัดทิศชิ้นมุม เช่น ด้วย Sune\nดูจากสีเหลืองที่เห็นเพื่อจำว่าเป็นกรณีไหน';

  @override
  String get introHoldOll =>
      'สีเหลืองอยู่บน สำหรับ Sune ให้ชิ้นมุมเดียวที่สีเหลืองหันขึ้นอยู่หน้าซ้าย';

  @override
  String get introWhyOll =>
      'แบ่งชั้นสุดท้ายเป็นจัดทิศก่อนแล้วค่อยจัดตำแหน่ง ช่วยให้จำสูตรน้อยลง';

  @override
  String get introHowPll =>
      'ด้านบนเหลืองทั้งหมดแล้ว\nT-perm สลับที่ชิ้นมุม ส่วน U-perm วนชิ้นขอบสามชิ้น\nดูสีด้านข้างเพื่อเลือกสูตร';

  @override
  String get introHoldPll =>
      'สีเหลืองอยู่บน T-perm: ไฟหน้าอยู่ซ้าย U-perm: ด้านที่เสร็จแล้วอยู่หลัง';

  @override
  String get introWhyPll =>
      'เมื่อด้านบนเหลืองทั้งหมด เหลือผิดแค่ตำแหน่งของชิ้นส่วน สลับที่อีกไม่กี่ครั้งคิวบ์ก็เสร็จ';

  @override
  String get introHowTwoFirst =>
      'เลือกชิ้นมุมขาวหนึ่งชิ้นเป็นหลัก หันสีขาวลง\nพาชิ้นมุมถัดไปมาเหนือช่องของมันที่หน้าขวา\nทำ R U R\' U\' ซ้ำจนลงช่องโดยสีด้านข้างตรงกัน';

  @override
  String get introHoldTwoFirst =>
      'สีขาวอยู่ล่าง ช่องว่างอยู่หน้าขวา ชิ้นมุมของมันอยู่เหนือช่องพอดีบนชั้นบน';

  @override
  String get introWhyTwoFirst =>
      '2×2 ไม่มีชิ้นกลาง: ชิ้นมุมแรกที่คุณวางเป็นตัวกำหนดสีของเพื่อนบ้าน สีด้านข้างจึงสำคัญ ไม่ใช่แค่สีขาว';

  @override
  String get introHowTwoOll =>
      'นับชิ้นมุมที่สีเหลืองหันขึ้น\nถ้ามีหนึ่งชิ้น ให้อยู่หน้าซ้ายแล้วทำ Sune: R U R\' U R U2 R\'\nนับใหม่แล้วทำซ้ำ ไม่เกินสาม Sune';

  @override
  String get introHoldTwoOll =>
      'สีขาวอยู่ล่าง สีเหลืองอยู่บน ก่อนทำ Sune ทุกครั้งให้ชิ้นมุมที่สีเหลืองหันขึ้นอยู่หน้าซ้าย';

  @override
  String get introWhyTwoOll =>
      'Sune บิดชิ้นมุมบนโดยไม่ทำให้ชั้นขาวเสีย การนับใหม่ทุกครั้งจะบอกว่าครั้งต่อไปต้องถืออย่างไร';

  @override
  String get introHowTwoPbl =>
      'มองหาไฟหน้า: สติกเกอร์บนสีเดียวกันสองชิ้นในด้านเดียว\nมีไฟหน้าด้านหนึ่ง: ให้อยู่ทางซ้ายแล้วทำ T-perm\nไม่มีไฟหน้า: ทำ Y-perm จากด้านไหนก็ได้ แล้วจัดชั้นบนให้ตรง';

  @override
  String get introHoldTwoPbl =>
      'สีขาวอยู่ล่าง สีเหลืองอยู่บน T-perm: ไฟหน้าอยู่ซ้าย Y-perm: หันด้านไหนเข้าหาตัวก็ได้';

  @override
  String get introWhyTwoPbl =>
      'เมื่อด้านบนเหลืองแล้ว เหลือผิดแค่ตำแหน่งของชิ้นมุม: T-perm สลับที่สองชิ้นที่ติดกัน Y-perm สลับที่สองชิ้นที่ทแยงกัน';

  @override
  String get introHowBigIntro =>
      'ไม่มีชิ้นกลางไหนอยู่กับที่: ชิ้นกลางสี่ชิ้นรวมกันเป็นสีของแต่ละด้าน\nท่าหมุนกว้างอย่าง Rw หมุนสองชั้นพร้อมกัน\nท่าหมุนชั้นในอย่าง 2R หมุนชั้นในเพียงชั้นเดียว';

  @override
  String get introHoldBigIntro =>
      'ตอนแรกถืออย่างไรก็ได้: บน 4×4 ไม่มีชิ้นกลางที่อยู่กับที่ คุณจึงเลือกเองว่าสีไหนอยู่ตรงไหน';

  @override
  String get introWhyBigIntro =>
      'การลดรูปคือการรวมชิ้นกลางและชิ้นขอบเข้าด้วยกัน เพื่อให้แก้คิวบ์ใหญ่ได้เหมือน 3×3';

  @override
  String get introHowBigCenters =>
      'ดูลำดับสีจากชิ้นมุมก่อน\nทำชิ้นกลางสองด้านที่ตรงข้ามกัน แล้วค่อยทำอีกสี่ด้าน\nชั้นในใช้ย้ายชิ้นกลาง เปิดชั้นไหนแล้วต้องหมุนกลับเสมอ';

  @override
  String get introHoldBigCenters =>
      'ด้านที่กำลังทำอยู่ข้างหน้า ชิ้นกลางที่เสร็จแล้วหลบไปอยู่ซ้ายและขวา';

  @override
  String get introWhyBigCenters =>
      'การหมุนชั้นในขยับชิ้นกลาง พอหมุนกลับชิ้นที่เสร็จแล้วก็คืนที่ จึงเปลี่ยนเฉพาะชิ้นที่คุณตั้งใจ';

  @override
  String get introHowBigEdges =>
      'หาปีกสองข้างที่มีสองสีเหมือนกัน\nจัดให้ตรงกันด้านหน้าแล้วรวมด้วย Uw\'\nสลับชิ้นขอบที่ยังไม่จับคู่เข้ามา แล้ว Uw จะพาชิ้นกลางกลับที่';

  @override
  String get introHoldBigEdges =>
      'ชิ้นขอบที่กำลังจับคู่อยู่ในชั้นด้านหน้า ชิ้นที่เสร็จแล้วพักไว้ในชั้นบนและชั้นล่าง';

  @override
  String get introWhyBigEdges =>
      'Uw\' ขยับชิ้นกลางหลบไปให้ปีกสองข้างมาเจอกัน แล้ว Uw พาชิ้นกลางกลับที่โดยไม่เสียสิ่งที่ทำไว้';

  @override
  String get introHowBigParity =>
      'แก้ 4×4 เหมือน 3×3 จนกว่าจะติด\nชิ้นขอบพลิกหนึ่งชิ้น: สูตรยาวสำหรับแพริตี OLL\nชิ้นขอบสลับที่กันสองชิ้น: 2R2 U2 2R2 Uw2 2R2 2U2';

  @override
  String get introHoldBigParity =>
      'ชั้นสุดท้ายอยู่บน แพริตี OLL: ชิ้นขอบที่พลิกอยู่ด้านหน้า แพริตี PLL: ชิ้นขอบที่สลับที่กันอยู่ด้านหน้าและด้านหลัง';

  @override
  String get introWhyBigParity =>
      'ปีกของชิ้นขอบอาจไปอยู่ในสภาพที่ 3×3 ไม่มีทางเป็น สูตรเหล่านี้หมุนชั้นในเพื่อแก้เรื่องนั้นโดยเฉพาะ';

  @override
  String get dirFaceR => 'ฝั่งขวา';

  @override
  String get dirFaceL => 'ฝั่งซ้าย';

  @override
  String get dirFaceU => 'แถวบน';

  @override
  String get dirFaceD => 'แถวล่าง';

  @override
  String get dirFaceF => 'ด้านหน้า';

  @override
  String get dirFaceB => 'ด้านหลัง';

  @override
  String get dirMiddle => 'ชั้นกลาง';

  @override
  String get dirWholeCube => 'ทั้งคิวบ์';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face ชั้นที่ $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face ลึก $depth ชั้น';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face ชั้นที่ $near–$far';
  }

  @override
  String get dirUp => 'ขึ้น';

  @override
  String get dirDown => 'ลง';

  @override
  String get dirLeft => 'ซ้าย';

  @override
  String get dirRight => 'ขวา';

  @override
  String get dirClockwise => 'ตามเข็มนาฬิกา';

  @override
  String get dirCounter => 'ทวนเข็มนาฬิกา';

  @override
  String get dirBackClockwise => 'ตามเข็มนาฬิกา มองจากด้านหลัง';

  @override
  String get dirBackCounter => 'ทวนเข็มนาฬิกา มองจากด้านหลัง';

  @override
  String get dirHalf => 'หมุนสองครั้ง (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'สลับทีละขั้น';

  @override
  String get dailyScrambleGuide => 'คำแนะนำการสลับแบบ 3D';

  @override
  String get dailyShowMoves => 'แสดงท่าเป็นตัวอักษร';

  @override
  String get dailyHideMoves => 'ซ่อนท่าตัวอักษร';

  @override
  String get dailyScrambleGuideTitle => 'คำแนะนำการสลับ';

  @override
  String get phaseDailyScramble => 'สลับคิวบ์ของวันนี้';

  @override
  String get explainDailyScramble =>
      'เริ่มจากคิวบ์ที่แก้เสร็จ สีขาวอยู่บน สีเขียวอยู่หน้า แล้วหมุนตามทีละท่าบนคิวบ์จริงของคุณ';

  @override
  String get stageCenters => 'ทำบล็อกชิ้นกลาง';

  @override
  String get stageEdges => 'จับคู่ชิ้นขอบนอกและใน';

  @override
  String get stageParity => 'แก้แพริตี';

  @override
  String get stageCrown1 => 'ชั้นแรก (ขาว)';

  @override
  String get stageCrown2 => 'ชั้นที่สอง';

  @override
  String get stageCrown3 => 'ชั้นที่สาม (เหลือง)';

  @override
  String get stageOrient => 'จัดทิศชิ้นส่วน';

  @override
  String get stageFinish => 'แก้คิวบ์ให้เสร็จ';

  @override
  String get stageAsThree => 'แก้แบบ 3×3';

  @override
  String get stageTwoByTwo => 'แก้ 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'ขั้นที่ $number จาก $total: $title';
  }

  @override
  String get solveAllStagesDone => 'ครบทุกขั้นแล้ว ทำได้ดีมาก!';

  @override
  String get trackFiveByFive => 'คิวบ์ศาสตราจารย์ 5×5';

  @override
  String get trackSixBySix => 'คิวบ์ 6×6';

  @override
  String get lessonFiveIntro => 'รู้จัก 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'ชิ้นใจกลางที่อยู่กับที่ แถบชิ้นกลาง ชิ้นขอบกลาง และปีก';

  @override
  String get introGoalFiveIntro =>
      'ทำความรู้จัก 5×5: ชิ้นใจกลางที่อยู่กับที่ แถบชิ้นกลาง ชิ้นขอบกลาง และปีก';

  @override
  String get introHowFiveIntro =>
      'ชิ้นใจกลางของแต่ละด้านไม่เคยย้ายที่\nชิ้นขอบแต่ละชิ้นคือชิ้นกลางกับปีกสองข้าง\nชั้นในใช้ย้ายชิ้นส่วนโดยไม่กระทบด้านนอก';

  @override
  String get introHoldFiveIntro =>
      'ถืออย่างไรก็ได้: บน 5×5 ชิ้นใจกลางของแต่ละด้านไม่เคยย้ายที่ จึงบอกสีของด้านนั้นได้';

  @override
  String get introWhyFiveIntro =>
      'ชิ้นใจกลางที่อยู่กับที่เป็นตัวกำหนดผังสี จึงไม่มีทางเรียงชิ้นกลางผิดลำดับ';

  @override
  String get lessonFiveCenters => 'ชิ้นกลางของ 5×5';

  @override
  String get lessonFiveCentersDesc => 'ทำชิ้นกลางแต่ละด้านจากแถบสามชิ้น';

  @override
  String get introGoalFiveCenters =>
      'ทำบล็อกชิ้นกลาง 3×3 ของทุกด้านให้เป็นสีเดียวกัน';

  @override
  String get introHowFiveCenters =>
      'เริ่มจากชิ้นใจกลางที่อยู่กับที่: มันกำหนดสี\nทำแถบสามชิ้นแล้วเลื่อนเข้าไปด้วยชั้นใน\nท่าที่พาแถบเข้าไปจะคืนชิ้นกลางที่เสร็จแล้วด้วย';

  @override
  String get introHoldFiveCenters =>
      'ชิ้นกลางที่กำลังทำอยู่ด้านหน้าหรือด้านบน ชิ้นที่เสร็จแล้วหลบไปอยู่ล่าง ซ้าย หรือขวา';

  @override
  String get introWhyFiveCenters =>
      'หมุนชั้นในเข้า หมุนด้านบน หมุนชั้นในกลับ: ชั้นที่พาแถบเข้าไปจะคืนชิ้นกลางที่เสร็จแล้วด้วย';

  @override
  String get lessonFiveEdges => 'ชิ้นขอบของ 5×5';

  @override
  String get lessonFiveEdgesDesc => 'รวมปีกสองข้างเข้ากับชิ้นขอบกลางของมัน';

  @override
  String get introGoalFiveEdges =>
      'รวมชิ้นขอบกลางแต่ละชิ้นกับปีกทั้งสองข้าง ให้ชิ้นขอบทั้ง 12 ดูเหมือนเป็นชิ้นเดียว';

  @override
  String get introHowFiveEdges =>
      'จับคู่ปีกแต่ละข้างกับชิ้นขอบกลางของมันที่ด้านหน้า\nหมุนชั้นใน สลับชิ้นขอบที่ยังไม่เสร็จเข้ามา แล้วหมุนกลับ\nชิ้นขอบท้ายๆ ใช้ ชั้นใน พลิก ชั้นใน';

  @override
  String get introHoldFiveEdges =>
      'ชิ้นขอบที่กำลังทำอยู่ด้านหน้า ชิ้นที่เสร็จแล้วเก็บไว้ในชั้นบนและชั้นล่าง';

  @override
  String get introWhyFiveEdges =>
      'การเปิดและปิดชั้นในรวมปีกเข้าด้วยกัน ส่วนชิ้นกลางและชิ้นขอบที่เก็บไว้จะกลับมาที่เดิม';

  @override
  String get lessonFiveSolve => 'แก้ 5×5 แบบ 3×3';

  @override
  String get lessonFiveSolveDesc => 'ทำให้เสร็จทีละชั้นเหมือน 3×3';

  @override
  String get introGoalFiveSolve =>
      'แก้ 5×5 ที่ลดรูปแล้วเหมือน 3×3 ทีละชั้น โดยหมุนเฉพาะชั้นนอก';

  @override
  String get introHowFiveSolve =>
      'ตั้งแต่นี้หมุนเฉพาะชั้นนอก ไม่อย่างนั้นชิ้นขอบที่จับคู่ไว้จะแยกออกจากกัน\nกากบาทขาวและชิ้นมุม ชั้นกลาง แล้วต่อด้วยชั้นเหลือง\nชิ้นใจกลางที่อยู่กับที่บอกสีของแต่ละด้าน';

  @override
  String get introHoldFiveSolve =>
      'สีของชั้นแรกอยู่ด้านล่างเหมือนบน 3×3 เป๊ะ ส่วนชิ้นมุมที่จะใส่อยู่หน้าขวา';

  @override
  String get introWhyFiveSolve =>
      'การหมุนชั้นในจะทำให้ชิ้นกลางและชิ้นขอบแยกกันอีก ส่วนการหมุนชั้นนอกจะย้ายแต่ละบล็อกเหมือนเป็นชิ้นเดียวของ 3×3';

  @override
  String get lessonFiveParity => 'แพริตีของชิ้นขอบ 5×5';

  @override
  String get lessonFiveParityDesc => 'แก้ชิ้นขอบที่ปีกสลับที่กัน';

  @override
  String get introGoalFiveParity =>
      'แก้ชิ้นขอบเดียวที่ปีกนอกสองข้างสลับที่กัน: แพริตีเดียวที่ 5×5 มี';

  @override
  String get introHowFiveParity =>
      'จะเห็นเป็นชิ้นขอบสุดท้ายหนึ่งชิ้นที่ดูเหมือนพลิกอยู่\nเล่นสูตรยาวที่หมุนชั้นในหนึ่งครั้ง\n5×5 ไม่มีแพริตี PLL';

  @override
  String get introHoldFiveParity =>
      'ชั้นสุดท้ายอยู่บน ชิ้นขอบที่ปีกสลับที่กันอยู่ด้านหน้าของชั้นบน';

  @override
  String get introWhyFiveParity =>
      'บน 5×5 มีเพียงปีกนอกสองข้างของชิ้นขอบเดียวที่สลับที่กันได้ สูตรเดียวจึงพอ';

  @override
  String get lessonSixIntro => 'รู้จัก 6×6';

  @override
  String get lessonSixIntroDesc =>
      'ไม่มีชิ้นกลางที่อยู่กับที่ และแต่ละขอบมีสี่ชิ้น';

  @override
  String get introGoalSixIntro =>
      'ทำความรู้จัก 6×6: ชิ้นกลางสิบหกชิ้นต่อด้าน และสี่ชิ้นต่อขอบ';

  @override
  String get introHowSixIntro =>
      'ไม่มีชิ้นกลางไหนอยู่กับที่: คุณเลือกสีเองระหว่างทำ\nแต่ละขอบมีปีกนอกและปีกใน\nการหมุนกว้างย้ายได้สูงสุดสามชั้น';

  @override
  String get introHoldSixIntro =>
      'ตอนแรกถืออย่างไรก็ได้: 6×6 ไม่มีชิ้นกลางที่อยู่กับที่เหมือน 4×4';

  @override
  String get introWhySixIntro =>
      'ถ้าคุณแก้ 4×4 และ 5×5 ได้ 6×6 ก็คือการลดรูปแบบเดียวกันแต่บล็อกใหญ่ขึ้น';

  @override
  String get lessonSixCenters => 'ชิ้นกลางของ 6×6';

  @override
  String get lessonSixCentersDesc => 'ทำชิ้นกลาง 4×4 จากแถบสี่ชิ้น';

  @override
  String get introGoalSixCenters =>
      'ทำบล็อกชิ้นกลาง 4×4 ของทุกด้านให้เป็นสีเดียวล้วน';

  @override
  String get introHowSixCenters =>
      'ดูลำดับสีจากชิ้นมุมก่อน: ไม่มีชิ้นกลางไหนอยู่กับที่\nทำแถบสี่ชิ้นแล้วเลื่อนมาชิดกัน\nสองด้านสุดท้ายให้ย้ายทีละชิ้นด้วย ชั้นใน ด้านบน หมุนกลับ';

  @override
  String get introHoldSixCenters =>
      'ด้านที่กำลังทำอยู่ข้างหน้า ชิ้นกลางที่เสร็จแล้วอยู่ซ้าย ขวา หรือล่าง';

  @override
  String get introWhySixCenters =>
      'แถบต่อกันด้วยชั้นใน และทุกชั้นจะถูกหมุนกลับ ชิ้นกลางที่เสร็จแล้วจึงยังครบ';

  @override
  String get lessonSixEdges => 'ชิ้นขอบของ 6×6';

  @override
  String get lessonSixEdgesDesc => 'รวมสี่ชิ้นของแต่ละขอบ';

  @override
  String get introGoalSixEdges =>
      'รวมสี่ชิ้นของแต่ละขอบเพื่อให้ 6×6 มีชิ้นขอบที่เรียบร้อย 12 ชิ้น';

  @override
  String get introHowSixEdges =>
      'จัดปีกนอกและปีกในของขอบเดียวกันให้ตรงกันด้านหน้า\nชั้นกว้างที่ลึกพาชิ้นขอบเข้าและออก\nอย่าทำลายขอบที่เสร็จแล้วเพื่อเอาชิ้นเดียวออกมา';

  @override
  String get introHoldSixEdges =>
      'ชิ้นขอบที่กำลังทำอยู่ด้านหน้า ชิ้นที่เสร็จแล้วพักไว้ในชั้นบนและชั้นล่าง';

  @override
  String get introWhySixEdges =>
      'การหมุนกว้างแบบลึกขยับชิ้นกลางหลบให้ปีกมาเจอกัน แล้วพามันกลับที่';

  @override
  String get lessonSixSolve => 'แก้ 6×6 แบบ 3×3';

  @override
  String get lessonSixSolveDesc => 'ทำให้เสร็จทีละชั้นเหมือน 3×3';

  @override
  String get introGoalSixSolve =>
      'แก้ 6×6 ที่ลดรูปแล้วเหมือน 3×3 ทีละชั้น โดยหมุนเฉพาะชั้นนอก';

  @override
  String get introHowSixSolve =>
      'ตั้งแต่นี้หมุนเฉพาะชั้นนอก: การหมุนชั้นในจะทำให้ชิ้นกลางหรือชิ้นขอบแยกออก\nชิ้นกลางที่คุณทำไว้บอกสีของแต่ละด้าน\nกากบาทขาวและชิ้นมุม ชั้นกลาง แล้วต่อด้วยชั้นเหลือง';

  @override
  String get introHoldSixSolve =>
      'สีของชั้นแรกอยู่ด้านล่างเหมือนบน 3×3 เป๊ะ ส่วนชิ้นมุมที่จะใส่อยู่หน้าขวา';

  @override
  String get introWhySixSolve =>
      'การหมุนชั้นนอกย้ายชิ้นกลาง 4×4 และชิ้นขอบแต่ละชิ้นเหมือนเป็นชิ้นเดียว เหมือนบน 3×3 เลย';

  @override
  String get lessonSixParity => 'แพริตีของ 6×6';

  @override
  String get lessonSixParityDesc => 'ชิ้นขอบพลิกหนึ่งชิ้นหรือสลับที่กันสองชิ้น';

  @override
  String get introGoalSixParity =>
      'แก้สองกรณีของ 6×6 ที่ไม่มีทางเกิดบน 3×3: ชิ้นขอบพลิกหนึ่งชิ้นหรือสลับที่กันสองชิ้น';

  @override
  String get introHowSixParity =>
      'แก้เหมือน 3×3 จนกว่าจะติด\nชิ้นขอบพลิกหนึ่งชิ้น: สูตรแพริตียาวที่ใช้ 3Rw\nชิ้นขอบสลับที่กันสองชิ้น: สูตรสั้นที่หมุนชั้นในสองครั้ง';

  @override
  String get introHoldSixParity =>
      'ชั้นสุดท้ายอยู่บน ชิ้นขอบที่พลิกอยู่ด้านหน้า ถ้าสลับที่กันสองชิ้นให้อยู่ด้านหน้าและด้านหลัง';

  @override
  String get introWhySixParity =>
      '6×6 อาจจบด้วยชิ้นขอบพลิกหนึ่งชิ้นหรือสลับที่กันสองชิ้นเหมือน 4×4 สูตรหมุนชั้นในจะแก้ได้โดยไม่กระทบส่วนอื่น';

  @override
  String get stepFivePieces => 'ชิ้นส่วนของ 5×5';

  @override
  String get stepFivePiecesBody =>
      'ชิ้นใจกลางของแต่ละด้านไม่เคยย้ายที่ ผังสีจึงไม่มีทางผิด รอบๆ มันมีชิ้นกลางแปดชิ้น: ชิ้นกลางแบบมุมและแบบขอบไม่เคยสลับประเภทกัน ชิ้นขอบแต่ละชิ้นคือชิ้นกลางกับปีกสองข้าง';

  @override
  String get stepFiveSlices => 'การหมุนสามแบบ';

  @override
  String get stepFiveSlicesBody =>
      'การหมุนชั้นนอกย้ายหนึ่งด้าน การหมุนกว้างย้ายด้านหนึ่งพร้อมชั้นที่อยู่ข้างหลัง การหมุนชั้นในย้ายเฉพาะชั้นข้างใน: นี่คือวิธีที่ชิ้นส่วนเปลี่ยนที่กันโดยไม่กระทบด้านนอก';

  @override
  String get stepFiveCenterBar => 'แถบชิ้นกลาง';

  @override
  String get stepFiveCenterBarBody =>
      'เรียงชิ้นกลางสีเดียวกันสามชิ้นเป็นแถว เลื่อนเข้าไปด้วยชั้นใน หมุนด้านบน แล้วเลื่อนกลับ: ท่าที่พาแถบเข้าไปจะคืนชิ้นกลางที่เสร็จแล้วด้วย สามแถบรวมกันเป็นหนึ่งด้าน';

  @override
  String get stepFiveCenterSwap => 'สลับที่โดยไม่ทำของเดิมเสีย';

  @override
  String get stepFiveCenterSwapBody =>
      'ย้ายชิ้นกลางทีละชิ้น: หมุนชั้นใน หมุนด้านบน หมุนชั้นในกลับ หมุนด้านบนกลับ ชิ้นกลางที่เสร็จแล้วจะคืนที่ทุกครั้ง';

  @override
  String get stepFiveEdgePair => 'จับคู่ปีกกับชิ้นขอบกลาง';

  @override
  String get stepFiveEdgePairBody =>
      'จัดปีกให้อยู่ข้างชิ้นขอบกลางที่ตรงกันด้านหน้า หมุนชั้นในลง สลับชิ้นขอบที่ยังไม่เสร็จเข้ามาด้วยท่าสั้นๆ แล้วหมุนชั้นในกลับ';

  @override
  String get stepFiveEdgeLast => 'ชิ้นขอบท้ายๆ';

  @override
  String get stepFiveEdgeLastBody =>
      'เมื่อไม่มีชิ้นขอบว่างให้สลับเข้ามา ใช้ ชั้นใน พลิก ชั้นใน: หมุนกว้าง ท่าสั้นๆ แล้วหมุนกว้างกลับ จะจับคู่ชิ้นขอบท้ายๆ ได้โดยไม่ทำลายชิ้นที่เสร็จแล้ว';

  @override
  String get stepFiveAsThree => 'ตอนนี้มันคือ 3×3 แล้ว';

  @override
  String get stepFiveAsThreeBody =>
      'เมื่อชิ้นกลางและชิ้นขอบเสร็จ 5×5 จะเล่นเหมือน 3×3 ขนาดใหญ่ หมุนเฉพาะชั้นนอกและไปทีละชั้น: กากบาทขาวและชิ้นมุม ชั้นกลาง แล้วต่อด้วยชั้นเหลือง 5×5 ไม่มีแพริตี PLL';

  @override
  String get stepFiveEdgeParity => 'สลับที่ปีกของชิ้นขอบสุดท้าย';

  @override
  String get stepFiveEdgeParityBack => 'ชิ้นขอบที่เสียอยู่ด้านหลัง';

  @override
  String get stepFiveEdgeParityBody =>
      'บางครั้งชิ้นขอบสุดท้ายมีปีกนอกสองข้างสลับที่กันจนดูเหมือนพลิก: นี่คือแพริตีเดียวของ 5×5 ให้มันอยู่ด้านหน้าของชั้นบนแล้วเล่นสูตรหมุนชั้นในหนึ่งครั้ง ส่วนอื่นทั้งหมดจะกลับที่เดิม';

  @override
  String get stepSixPieces => 'ชิ้นส่วนของ 6×6';

  @override
  String get stepSixPiecesBody =>
      '6×6 ไม่มีชิ้นกลางที่อยู่กับที่เหมือน 4×4: สีของแต่ละด้านมาจากชิ้นกลางสิบหกชิ้น จึงต้องดูลำดับสีจากชิ้นมุมก่อน แต่ละขอบมีปีกสี่ข้าง: นอกสอง ในสอง';

  @override
  String get stepSixSlices => 'หมุนชั้นที่ลึกขึ้น';

  @override
  String get stepSixSlicesBody =>
      'การหมุนกว้างย้ายได้สองหรือสามชั้นนับจากด้าน การหมุนชั้นในที่ชั้นที่สองหรือสามคือเครื่องมือสำหรับชิ้นกลางและชิ้นขอบ';

  @override
  String get stepSixCenterBar => 'แถบสี่ชิ้น';

  @override
  String get stepSixCenterBarBody =>
      'เรียงชิ้นกลางสีเดียวกันสี่ชิ้นเป็นแถว แล้วเลื่อนมาชิดกันด้วยการหมุนชั้นใน หมุนชั้นกลับทุกครั้ง จนด้านนั้นเป็นบล็อก 4×4 สีเดียวล้วน';

  @override
  String get stepSixCenterSwap => 'ย้ายทีละชิ้น';

  @override
  String get stepSixCenterSwapBody =>
      'หมุนชั้นที่สาม หมุนด้านบน หมุนชั้นกลับ หมุนด้านบนกลับ: ชิ้นกลางหนึ่งชิ้นย้ายที่ ส่วนชิ้นที่เสร็จแล้วกลับที่เดิม ใช้กับสองด้านสุดท้ายเมื่อไม่มีแถบไหนพอดี';

  @override
  String get stepSixEdgePair => 'สี่ชิ้น หนึ่งขอบ';

  @override
  String get stepSixEdgePairBody =>
      'รวมปีกทั้งสี่ของขอบไว้ด้านหน้าด้วยชั้นกว้างที่ลึก สลับชิ้นขอบที่ยังไม่เสร็จเข้ามาด้วยท่าสั้นๆ แล้วหมุนชั้นกว้างกลับ';

  @override
  String get stepSixEdgeLast => 'ชิ้นขอบท้ายๆ';

  @override
  String get stepSixEdgeLastBody =>
      'จับคู่ชิ้นขอบท้ายๆ ด้วยท่าสั้นๆ ระหว่างการหมุนกว้างแบบลึกกับการหมุนกลับ ชิ้นขอบที่เสร็จแล้วจะยังเข้าคู่อยู่ อย่าทำลายขอบที่เสร็จแล้วเพื่อเอาชิ้นเดียวออกมา';

  @override
  String get stepSixAsThree => 'ตอนนี้มันคือ 3×3 แล้ว';

  @override
  String get stepSixAsThreeBody =>
      'เมื่อชิ้นกลาง 4×4 และชิ้นขอบจับคู่เสร็จ ให้แก้ 6×6 เหมือน 3×3 ทีละชั้น โดยหมุนเฉพาะชั้นนอก ถ้าตอนจบมีชิ้นขอบพลิกหนึ่งชิ้นหรือสลับที่กันสองชิ้น นั่นคือแพริตี ไม่ใช่ความผิดพลาด';

  @override
  String get stepSixOllParity => 'ชิ้นขอบพลิกหนึ่งชิ้น';

  @override
  String get stepSixOllParityBody =>
      'ชิ้นขอบเดียวในชั้นสุดท้ายที่ดูเหมือนพลิกคือแพริตี ให้มันอยู่ด้านหน้าของชั้นบนแล้วเล่นสูตรยาว: สูตรจะพลิกปีกทั้งสี่ สลับที่ชิ้นขอบบนซ้ายกับขวาด้วย และไม่กระทบสองชั้นแรก';

  @override
  String get stepSixPllParity => 'ชิ้นขอบสลับที่กันสองชิ้น';

  @override
  String get stepSixPllParityBody =>
      'ถ้าตอนจบดูเหมือนมีชิ้นขอบสองชิ้นสลับที่กัน ให้สองชิ้นนั้นอยู่ด้านหน้าและด้านหลังของชั้นบน แล้วเล่นสูตรสั้นที่หมุนชั้นในสองครั้ง: ปีกทั้งสี่ของชิ้นขอบทั้งสองจะแลกที่กัน';

  @override
  String get stepSixWingRule => 'ปีกสี่ข้างหรือสองข้าง';

  @override
  String get stepSixWingRuleBody =>
      'ชิ้นขอบของ 6×6 ประกอบด้วยปีก 4 ข้าง ก่อนแก้ชิ้นขอบที่ดูเหมือนพลิก ให้ดูดีๆ: ถ้าปีกพลิกทั้ง 4 ข้าง ใช้แพริตี OLL แบบ 3 ชั้นตามปกติ ถ้าพลิกเฉพาะปีกใน 2 ข้าง ใช้แพริตีปีกใน คิวบ์นี้แสดงกรณีปีกใน';

  @override
  String get stepSixInnerWingParity => 'ปีกในพลิกสองข้าง';

  @override
  String get stepSixInnerWingParityBody =>
      'กรณีนี้ปีกนอกของชิ้นขอบบนด้านหน้าถูกต้องแล้ว มีเพียงปีกใน 2 ข้างที่พลิก ให้ชิ้นขอบนั้นอยู่ด้านหน้าของชั้นบนแล้วหมุนเฉพาะชั้นที่สาม (3R, 3L): ปีกในจะพลิกกลับ ส่วนที่เหลือของคิวบ์ยังเรียบร้อย';

  @override
  String get stageTwoFirstLayer => 'ทำชั้นล่าง';

  @override
  String get stageTwoTopColor => 'ทำด้านบนให้เป็นสีเดียว';

  @override
  String get stageTwoFinish => 'จัดชิ้นมุมให้เสร็จ';

  @override
  String get explainTwoFirstLayer =>
      'ทำชั้นล่างให้เสร็จ: ชิ้นมุมทั้งสี่ตรงกันเองและสีด้านข้างก็ตรงกันด้วย';

  @override
  String get explainTwoTopColor =>
      'หมุนชั้นบนจนสติกเกอร์ด้านบนทั้งสี่เป็นสีเดียวกัน โดยรักษาชั้นล่างไว้';

  @override
  String get explainTwoFinish =>
      'ย้ายชิ้นมุมสุดท้ายเข้าที่เพื่อแก้คิวบ์ให้เสร็จ';

  @override
  String get tabSolve => 'แก้';

  @override
  String get tabScan => 'สแกน';

  @override
  String get tabAcademy => 'อะคาเดมี';

  @override
  String get tabTrain => 'ฝึก';

  @override
  String get openCubeSolver => 'เปิดคิวบ์ 3D และตัวแก้';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'ฝึกฝน';

  @override
  String get trainSubtitle => 'ลับฝีมือของคุณทุกวัน';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get settingsSoundHaptics => 'เสียงและการสั่น';

  @override
  String get settingsSoundHapticsDesc => 'เสียงคลิกและการสั่นเมื่อหมุนคิวบ์';

  @override
  String get settingsAnimationSpeed => 'ความเร็วแอนิเมชันเริ่มต้น';

  @override
  String get settingsAnimationSpeedDesc =>
      'คิวบ์หมุนเร็วแค่ไหนเมื่อเล่นท่าหมุน';

  @override
  String get settingsResetProgress => 'รีเซ็ตความคืบหน้า';

  @override
  String get settingsResetProgressDesc =>
      'ล้างบทเรียนที่เรียนจบในอะคาเดมีและสถิติต่อเนื่องรายวัน';

  @override
  String get resetProgressTitle => 'รีเซ็ตความคืบหน้าทั้งหมดไหม';

  @override
  String get resetProgressBody =>
      'บทเรียนที่เรียนจบและสถิติต่อเนื่องรายวันจะถูกลบ และเรียกคืนไม่ได้';

  @override
  String get resetProgressDone => 'รีเซ็ตความคืบหน้าแล้ว';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get settingsPrivacyAds => 'ความเป็นส่วนตัวและโฆษณา';

  @override
  String get settingsPrivacyAdsDesc =>
      'ดูหรือเปลี่ยนตัวเลือกความยินยอมเรื่องโฆษณา';

  @override
  String get playbackPrevious => 'ก่อนหน้า';

  @override
  String get playbackNext => 'ถัดไป';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แก้เสร็จใน $count ท่า!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'ร่วมออกแบบเวอร์ชันถัดไป';

  @override
  String get feedbackBody =>
      'อยากเสนอฟีเจอร์หรือมีส่วนร่วมกับ CubeMentor เวอร์ชันถัดไปไหม เขียนถึงเราได้ที่:';

  @override
  String get feedbackEmailCopied =>
      'ไม่พบแอปอีเมล เราจึงคัดลอกที่อยู่อีเมลไว้ในคลิปบอร์ดให้แล้ว';

  @override
  String get adWatchToUnlock => 'ดูโฆษณา';

  @override
  String get adLoading => 'กำลังโหลดวิดีโอสั้น…';

  @override
  String get adRewardNotEarned => 'ดูวิดีโอให้จบเพื่อปลดล็อก';

  @override
  String get adUnavailableFreePass =>
      'ตอนนี้ไม่มีวิดีโอ — ครั้งนี้ปลดล็อกให้ฟรี';

  @override
  String get settingsPrivacyAdsError =>
      'เปิดตัวเลือกความเป็นส่วนตัวไม่ได้ ลองใหม่ภายหลัง';

  @override
  String get celebrateAnon => 'สุดยอดไปเลย!';

  @override
  String get celebrateCubeSolved => 'แก้คิวบ์สำเร็จ!';

  @override
  String get celebrateDailyDone => 'พิชิตความท้าทายประจำวันแล้ว!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit ท่า',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'ไม่ว่าจะสลับแบบไหนก็แก้ได้ภายใน $limit ท่า',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'ไว้ทีหลัง';

  @override
  String get settingsColorScheme => 'ผังสีของคิวบ์';

  @override
  String get colorSchemeWestern => 'แบบตะวันตก';

  @override
  String get colorSchemeJapanese => 'แบบญี่ปุ่น';

  @override
  String get colorSchemeWesternDesc => 'ขาวตรงข้ามเหลือง น้ำเงินตรงข้ามเขียว';

  @override
  String get colorSchemeJapaneseDesc => 'ขาวตรงข้ามน้ำเงิน เหลืองตรงข้ามเขียว';

  @override
  String dailyYourTime(String time) {
    return 'เวลาของคุณ: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'คุณมีเวลา $seconds วินาทีในการตรวจดูคิวบ์ แตะเพื่อเริ่มนับถอยหลัง';
  }

  @override
  String get timerInspectTapReady => 'แตะเมื่อพร้อมเริ่มแก้';

  @override
  String timerInspectPlus2(int seconds) {
    return 'ตรวจดูเกิน $seconds วินาที นาฬิกาจึงเริ่มเอง: โทษปรับ +2 วินาที';
  }

  @override
  String timerAvgOf(int count) {
    return 'เฉลี่ย $count ครั้ง';
  }

  @override
  String get timerAvgNote => 'ค่าเฉลี่ยไม่นับเวลาที่ดีที่สุดและแย่ที่สุด';

  @override
  String get timerPbSub => 'ครั้งเดียวที่ดีที่สุด';

  @override
  String get timerPlus2Caption => 'โทษปรับ +2 วินาที';

  @override
  String get timerDnfCaption => 'แก้ไม่สำเร็จ';

  @override
  String get timerDeleteCaption => 'ลบการแก้ครั้งนี้';

  @override
  String get patternBullsEye => 'เป้าตรงกลาง';

  @override
  String get patternFramedCenter => 'ชิ้นกลางใส่กรอบ';

  @override
  String get patternBlockCheckerboard => 'หมากรุกแบบบล็อก';

  @override
  String get patternCubeInCubeInCube => 'คิวบ์ในคิวบ์ในคิวบ์';

  @override
  String get patternUnionJack => 'ธงยูเนียนแจ็ก';

  @override
  String get patternKilt => 'ลายคิลต์';

  @override
  String get patternSixTs => 'ตัว T หกตัว';

  @override
  String get patternTwinPeaks => 'ยอดเขาคู่';

  @override
  String get patternSpiral => 'เกลียว';

  @override
  String get patternTetris => 'เททริส';

  @override
  String get patternSpots => 'จุดตรงกลาง';

  @override
  String get patternStripes => 'ลายทาง';

  @override
  String get patternAnaconda => 'อนาคอนดา';

  @override
  String get patternZigzag => 'ซิกแซก';

  @override
  String get patternFourSpots => 'สี่จุด';

  @override
  String get patternGreenMamba => 'งูกรีนแมมบา';

  @override
  String get patternPlusMinus => 'บวกลบ';

  @override
  String guideStepCounter(int current, int total) {
    return 'ขั้นที่ $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'ท่าที่ $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'ท่าที่ $current / $total';
  }

  @override
  String get dailyStep1Title => 'ขั้นที่ 1: สลับคิวบ์ของคุณ';

  @override
  String get dailyStep2Title => 'ขั้นที่ 2: แก้คิวบ์';

  @override
  String dailyPersonalBest(String time) {
    return 'สถิติที่ดีที่สุด: $time';
  }

  @override
  String get dailyRecentDays => 'วันที่ผ่านมา';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ต่อเนื่อง $count วันแล้ว! ไฟลุกเลย!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'สลับคิวบ์เรียบร้อย! ทีนี้ลงมือแก้เลย';

  @override
  String get dailyCongratsTitle => 'ยินดีด้วย!';

  @override
  String dailyCongratsBody(String time) {
    return 'คุณแก้ความท้าทายของวันนี้ได้ใน $time';
  }

  @override
  String get dailyCongratsDone => 'กลับไปที่ความท้าทาย';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ลาย',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'หมุนสองครั้ง · 180°';

  @override
  String get homeAcademy => 'อะคาเดมี';

  @override
  String get homePatterns => 'ลวดลายเจ๋งๆ';

  @override
  String get homePractice => 'จับเวลาและความท้าทายประจำวัน';

  @override
  String get homeTapToPlay => 'แตะคิวบ์เพื่อเล่นแบบ 3D';

  @override
  String get homeScanSolveDesc => 'กล้องหรือใส่สีเอง';

  @override
  String get homeAcademyDesc => 'บทเรียนทีละขั้น';

  @override
  String get homePatternsDesc => 'ลวดลาย 3D สุดตื่นตา';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'ความท้าทายวันนี้รอคุณอยู่';

  @override
  String get scanChoiceSubtitle => 'อยากเริ่มแบบไหนดี';

  @override
  String get scanChoiceCamera => 'สแกนด้วยกล้อง';

  @override
  String get scanChoiceCameraDesc => 'ให้กล้องเห็นทีละด้าน แล้วรับวิธีแก้';

  @override
  String get academyAllSizes => 'ทุกขนาด';

  @override
  String homeAcademyProgress(int done, int total) {
    return 'เรียนจบแล้ว $done / $total บท';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • จบแล้ว $done / $total';
  }

  @override
  String get lessonStageConcept => 'แนวคิด';

  @override
  String get lessonStageExamples => 'ตัวอย่าง';

  @override
  String get lessonStagePractice => 'ฝึกทำ';

  @override
  String get lessonStageNext => 'สำเร็จ!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'ช่วงที่ $index จาก $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'ตัวอย่างที่ $index จาก $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'แบบฝึกที่ $index จาก $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'ไปต่อที่บท “$lesson” ได้เลย';
  }

  @override
  String get lessonFreePractice => 'ฝึกอิสระ';

  @override
  String freePracticeBanner(String topic) {
    return 'ฝึกได้ตามใจ: แก้คิวบ์ตั้งแต่ต้นจนถึงขั้น “$topic”!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'หมุนด้านสี$faceตามลูกศร ชิ้นกลางอยู่กับที่ มีแค่ชิ้นส่วนรอบๆ ที่ย้ายไป';
  }

  @override
  String cueTrigger(String front) {
    return 'ท่ามือขวา หันสี$frontเข้าหาตัว: ด้านขวาขึ้น ด้านบนไปทางซ้าย ด้านขวาลง ด้านบนกลับไปทางขวา';
  }

  @override
  String get cueTriggerBack =>
      'พอทำท่ามือขวาติดกันครบหกครั้ง คิวบ์จะกลับมาเหมือนเดิมทุกอย่าง หกคือเลขมหัศจรรย์!';

  @override
  String cueSliceInner(String face) {
    return 'หมุนเฉพาะชั้นในที่ติดกับด้านสี$face ตัวด้านสี$faceเองไม่ขยับ ชิ้นกลางจึงแยกออกจากกัน';
  }

  @override
  String cueSliceWide(String face) {
    return 'หมุนกว้าง: ด้านสี$faceกับชั้นที่ติดกันหมุนไปพร้อมกันเหมือนเป็นชั้นหนาชั้นเดียว';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'หมุนทั้งคิวบ์ให้ชิ้นกลางสี$topอยู่ด้านบน และชิ้นกลางสี$frontหันมาหาคุณ';
  }

  @override
  String get cueTurnTop => 'หมุนเฉพาะชั้นบนตามลูกศรเพื่อเตรียมใช้สูตรถัดไป';

  @override
  String get cueAlignTop => 'ท่าสุดท้าย: หมุนชั้นบนให้สีตรงกัน เสร็จแล้ว!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'ชิ้นขอบสี$pieceอยู่ในชั้นบน หมุนชั้นบนจนมันอยู่เหนือชิ้นกลางสี$centerพอดี แล้วหมุนด้านนั้นสองครั้งเพื่อนำลง';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'ชิ้นขอบสี$pieceติดอยู่ในชั้นกลาง ยกขึ้นไปชั้นบน จัดให้อยู่เหนือชิ้นกลางสี$center แล้วนำลง';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'ชิ้นขอบสี$pieceอยู่ถูกที่แต่พลิกอยู่: สีขาวหันออกข้าง เอามันออกขึ้นไปชั้นบนโดยหันสีขาวขึ้น แล้วนำลงข้างชิ้นกลางสี$center';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'สไตล์ CFOP: ชั้นล่างก็หมุนได้ ใส่ชิ้นขอบสี$pieceลงไป แล้วหมุนชั้นล่างให้ตรงกับชิ้นกลางสี$center';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'หมุนชั้นบนให้ชิ้นมุมสี$pieceอยู่เหนือช่องของมันพอดี ระหว่างด้านสี$aกับสี$b ทำท่ามือขวาซ้ำจนมันลงช่องอย่างถูกทิศ';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'ชิ้นมุมสี$pieceอยู่ในช่องของมันแต่บิดอยู่ ท่ามือขวาหนึ่งครั้งจะดันมันออก (มีชิ้นมุมเหลืองเข้าไปแทน) ทำซ้ำเหนือช่องเดิมจนมันลงไปโดยหันสีขาวลง อย่าหมุนทั้งคิวบ์ตามมัน';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'หมุนชั้นบนจนชิ้นขอบสี$pieceตรงกับชิ้นกลางสี$a แล้วส่งมันลงไปทางขวา เข้าช่องระหว่างสี$aกับสี$b';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'หมุนชั้นบนจนชิ้นขอบสี$pieceตรงกับชิ้นกลางสี$a แล้วส่งมันลงไปทางซ้าย เข้าช่องระหว่างสี$aกับสี$b';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'ชิ้นขอบสี$pieceอยู่ในช่องของมันแต่พลิกอยู่ ใส่ชิ้นขอบเหลืองลงไปเพื่อดันมันออกขึ้นชั้นบน แล้วใส่กลับระหว่างสี$aกับสี$b';
  }

  @override
  String cueYellowLine(String front) {
    return 'เส้นตรงสีเหลือง: หมุนชั้นบนให้เส้นวางจากซ้ายไปขวา หันสี$frontเข้าหาตัว แล้วใช้สูตรกากบาทเหลือง';
  }

  @override
  String cueYellowL(String front) {
    return 'รูป L สีเหลือง: หมุนชั้นบนให้ L ชี้ไปทางหลังซ้าย หันสี$frontเข้าหาตัว แล้วใช้สูตร มันจะกลายเป็นเส้นตรง';
  }

  @override
  String cueYellowDot(String front) {
    return 'มีแค่ชิ้นกลางที่เป็นสีเหลือง: จุด ใช้สูตรหนึ่งครั้งโดยหันสี$frontเข้าหาตัวเพื่อให้ได้รูป L จุดอาจต้องทำสามรอบ ทำต่อไปเลย';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'หมุนชั้นบนจนชิ้นขอบสี$pieceตรงกับชิ้นกลางสี$center';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'ชิ้นขอบที่ตรงแล้วสองชิ้นอยู่ด้านหลังและด้านขวา หันสี$frontเข้าหาตัวแล้วใช้ท่าสลับที่: ชิ้นขอบหน้ากับซ้ายจะแลกที่กัน';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'ชิ้นขอบที่ตรงแล้วอยู่ตรงข้ามกัน ใช้ท่าสลับที่หนึ่งครั้งโดยหันสี$frontเข้าหาตัว หลังจากนั้นจะมีสองชิ้นที่ติดกันตรง';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'ชิ้นมุมสี$pieceอยู่ถูกที่แล้ว ให้มันอยู่หน้าขวา หันสี$frontเข้าหาตัว แล้ววนชิ้นมุมอีกสามชิ้น';
  }

  @override
  String cueCornersNone(String front) {
    return 'ยังไม่มีชิ้นมุมเหลืองอยู่ถูกที่ วนหนึ่งครั้งโดยหันสี$frontเข้าหาตัว หลังจากนั้นจะมีหนึ่งชิ้นกลับบ้าน';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'บิดชิ้นมุมสี$pieceที่หน้าขวา: ทำท่าบิดลงซ้ำทีละคู่จนสีเหลืองของมันหันขึ้น ชั้นล่างจะดูยุ่งไปก่อน เดี๋ยวจะกลับมาพร้อมชิ้นมุมสุดท้าย!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'ครั้งนี้ชิ้นมุมสี$pieceต้องทำท่าบิดสี่ครั้ง ทำต่อไปเลย: สีเหลืองจะขึ้นมาหลังครั้งที่สองหรือสี่เสมอ';
  }

  @override
  String get cueTwistNext =>
      'หมุนเฉพาะชั้นบนเพื่อนำชิ้นมุมที่บิดอยู่ถัดไปมาไว้หน้าขวา ตอนนี้ห้ามหมุนทั้งคิวบ์นะ!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'จับคู่ชิ้นมุมสี$pieceกับชิ้นขอบสี$edgeบนชั้นบน แล้วใส่ทั้งคู่ลงช่องระหว่างสี$aกับสี$b';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'ชิ้นมุมสี$pieceติดอยู่ในช่องกับชิ้นขอบผิดชิ้น เอามันออกขึ้นชั้นบนก่อน แล้วค่อยจับคู่และใส่ลงไป';
  }

  @override
  String cueOllSune(String front) {
    return 'หันสี$frontเข้าหาตัว แล้วใช้ Sune เพื่อบิดชิ้นมุมเหลืองให้หันขึ้น';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'ครั้งนี้ Sune รอบเดียวไม่พอ หมุนชั้นบนแล้วใช้ Sune อีกครั้ง โดยหันสี$frontเข้าหาตัว';
  }

  @override
  String cuePllCorners(String front) {
    return 'มีชิ้นมุมสองชิ้นต้องสลับที่กัน ให้คู่ที่สีเดียวกัน (ไฟหน้า) อยู่ทางซ้าย หันสี$frontเข้าหาตัว แล้วใช้ T-perm';
  }

  @override
  String cuePllEdges(String piece) {
    return 'ชิ้นมุมเสร็จแล้ว ให้ชิ้นขอบสี$pieceอยู่ด้านหลัง แล้ววนชิ้นขอบอีกสามชิ้นด้วย U-perm';
  }

  @override
  String get cuePllNoEdge =>
      'ยังไม่มีชิ้นขอบบนไหนตรงกับชิ้นกลาง ใช้ U-perm หนึ่งครั้งจากด้านไหนก็ได้ หลังจากนั้นจะมีหนึ่งชิ้นที่ตรง';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'ชิ้นมุมบนสองชิ้นที่ติดกันต้องสลับที่กัน ให้คู่ที่สีเดียวกันอยู่ทางซ้าย หันสี$frontเข้าหาตัว แล้วใช้ท่าสลับที่';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'ชิ้นมุมสองชิ้นที่ต้องสลับที่อยู่ทแยงกัน ใช้ท่าสลับที่แบบทแยงโดยหันสี$frontเข้าหาตัว';
  }

  @override
  String cueCenterCycle(String color) {
    return 'พาชิ้นกลางสี$colorที่หลงอยู่กลับบ้านด้วยการวน 3 ชิ้น: ชั้นใน ด้านบน ชั้นใน แล้วหมุนกลับทั้งหมด';
  }

  @override
  String cueCenterBar(String color) {
    return 'แถบชิ้นกลางสี$colorทั้งแถบอยู่ผิดด้าน ยกมันขึ้นด้วยชั้นใน หมุนด้านบน แล้วพากลับบ้าน';
  }

  @override
  String cueEdgePair(String piece) {
    return 'จับคู่ชิ้นขอบสี$pieceทั้งสองชิ้น: จัดให้ตรงกัน หมุนชั้นใน สลับชิ้นขอบที่ยังไม่จับคู่เข้ามาด้วยท่ามือขวา แล้วหมุนชั้นในกลับ';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'ชิ้นขอบท้ายๆ: จับคู่ชิ้นขอบสี$pieceด้วยสูตรสองขอบสุดท้าย ซึ่งไม่กระทบชิ้นขอบที่เสร็จแล้วเลย';
  }

  @override
  String cueParityOll(String front) {
    return 'แพริตี OLL: ชิ้นขอบบนหนึ่งชิ้นพลิกอยู่ ซึ่งไม่มีทางเกิดบน 3×3 ให้มันอยู่ด้านหน้า หันสี$frontเข้าหาตัว แล้วใช้สูตรแพริตีก่อนทำ OLL ตามปกติ';
  }

  @override
  String get cueParityPll =>
      'แพริตี PLL: ชิ้นขอบบนสองชิ้นสลับที่กัน ซึ่งไม่มีทางเกิดบน 3×3 ให้อยู่ด้านหน้าและด้านหลัง ใช้ท่าสลับที่แพริตี แล้วจัดชั้นบนให้ตรง';

  @override
  String cueParityFive(String front) {
    return 'แพริตีของชิ้นขอบ: ปีกนอกสองข้างของชิ้นขอบหนึ่งสลับที่กัน เป็นแพริตีเดียวที่ 5×5 มี ให้ชิ้นขอบนั้นอยู่ด้านหน้า หันสี$frontเข้าหาตัว แล้วใช้สูตรหนึ่งครั้ง';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'แพริตีปีกใน: มีเพียงปีกใน 2 ข้างของชิ้นขอบบนที่พลิกอยู่ ให้มันอยู่ด้านหน้า หันสี$frontเข้าหาตัว แล้วหมุนเฉพาะชั้นที่สาม';
  }

  @override
  String get wingRuleAllFour => 'ปีกพลิกครบ 4 ข้าง';

  @override
  String get wingRuleAllFourFix => 'แพริตี OLL แบบ 3 ชั้น (3Rw)';

  @override
  String get wingRuleInnerTwo => 'พลิกเฉพาะปีกใน 2 ข้าง';

  @override
  String get wingRuleInnerTwoFix => 'แพริตีปีกใน (3R)';

  @override
  String get onboardingSkip => 'ข้าม';

  @override
  String get onboardingNext => 'ถัดไป';

  @override
  String get onboardingStart => 'เริ่มเลย';

  @override
  String get onboardingWhatTitle => 'คิวบ์ของคุณ แก้เสร็จในไม่กี่วินาที';

  @override
  String get onboardingWhatBody =>
      'แก้ เรียนรู้ และเล่นคิวบ์ทุกขนาดตั้งแต่ 2×2 ถึง 6×6';

  @override
  String get onboardingScanTitle => 'เล็ง สแกน เสร็จ!';

  @override
  String get onboardingScanBody => 'เล็งกล้อง แล้วทำตามวิธีแก้แบบ 3D';

  @override
  String get onboardingLearnTitle => 'เรียนรู้ในอะคาเดมี';

  @override
  String get onboardingLearnBody => 'บทเรียนสั้นๆ พาคุณจากศูนย์จนแก้คิวบ์ได้';

  @override
  String get scanChoiceManualDesc => 'แตะใส่สีของแต่ละด้าน ทีละสติกเกอร์';

  @override
  String get scanChoiceManual => 'ใส่สีด้วยตัวเอง';

  @override
  String get scanTryAgain => 'ลองอีกครั้ง';

  @override
  String get scanEditManually => 'แก้สีด้วยตัวเอง';

  @override
  String get crownExplain =>
      'ชั้นคือคิวบ์หนึ่งแผ่นในแนวนอน: ชั้นแรกคือชั้นขาวด้านล่าง ชั้นที่สองคือชั้นกลาง และชั้นที่สามคือชั้นเหลืองด้านบน';

  @override
  String get lessonObjectiveHeading => 'เป้าหมายของคุณ';

  @override
  String get dirRowTop => 'แถวบนของด้านหน้า';

  @override
  String get dirRowBottom => 'แถวล่างของด้านหน้า';

  @override
  String get dirColumnRight => 'คอลัมน์ขวาของด้านหน้า';

  @override
  String get dirColumnLeft => 'คอลัมน์ซ้ายของด้านหน้า';

  @override
  String get solveChoiceTitle => 'อยากแก้แบบไหน';

  @override
  String get solveChoiceFastDesc => 'วิธีแก้ที่สั้นที่สุด เล่นให้ดูทีละท่า';

  @override
  String get solveChoiceGuidedDesc => 'เรียนวิธีแก้ทีละชั้น ทีละขั้นตอน';

  @override
  String get guidedSolvedTitle => 'แก้สำเร็จ!';

  @override
  String get guidedSolvedBody => 'คุณทำครบทุกขั้นและแก้คิวบ์ได้แล้ว';

  @override
  String get solveAgain => 'แก้อีกครั้ง';

  @override
  String get backToHome => 'กลับหน้าหลัก';

  @override
  String get dailyStatTime => 'เวลาวันนี้';

  @override
  String get dailyStatBest => 'สถิติที่ดีที่สุด';

  @override
  String get dailyStatStreak => 'ต่อเนื่องตอนนี้';

  @override
  String get dailyStatBestStreak => 'ต่อเนื่องนานที่สุด';

  @override
  String get privacyPolicyTitle => 'นโยบายความเป็นส่วนตัว';

  @override
  String get settingsPrivacyPolicyDesc =>
      'CubeMentor เก็บอะไรบ้าง และโฆษณาใช้อะไรบ้าง';

  @override
  String get privacyIntro =>
      'CubeMentor ใช้งานได้โดยไม่ต้องมีบัญชีและไม่มีเซิร์ฟเวอร์ของตัวเอง หน้านี้อธิบายว่ามีอะไรเก็บอยู่ในอุปกรณ์ของคุณ และพาร์ตเนอร์โฆษณาของเราใช้อะไร';

  @override
  String get privacyDataTitle => 'ข้อมูลของคุณอยู่ในอุปกรณ์ของคุณ';

  @override
  String get privacyDataBody =>
      'ภาษา การตั้งค่า ความคืบหน้าบทเรียน เวลาที่แก้ และสถิติต่อเนื่องรายวัน บันทึกไว้ในอุปกรณ์นี้เท่านั้น เราไม่มีเซิร์ฟเวอร์ จึงไม่เคยได้รับข้อมูลเหล่านี้ การถอนการติดตั้งแอปจะลบข้อมูลทั้งหมด';

  @override
  String get privacyCameraTitle => 'กล้อง';

  @override
  String get privacyCameraBody =>
      'กล้องใช้เฉพาะตอนที่คุณสแกนคิวบ์ ภาพจะวิเคราะห์ในอุปกรณ์ของคุณเพื่ออ่านสีสติกเกอร์ ไม่มีการบันทึกหรือส่งภาพถ่ายหรือวิดีโอไปที่ใด';

  @override
  String get privacyAdsTitle => 'โฆษณา';

  @override
  String get privacyAdsBody =>
      'แอปแสดงโฆษณาจาก Google AdMob โดย Google อาจใช้ตัวระบุอุปกรณ์และข้อมูลการโต้ตอบกับโฆษณาเพื่อแสดงและวัดผลโฆษณา ตามที่อธิบายในนโยบายความเป็นส่วนตัวของ Google ในพื้นที่ที่กฎหมายกำหนด ระบบจะขอความยินยอมจากคุณก่อน และคุณเปลี่ยนได้ในการตั้งค่า';

  @override
  String get privacyContactTitle => 'ติดต่อ';

  @override
  String privacyContactBody(String email) {
    return 'มีคำถามเรื่องความเป็นส่วนตัวไหม เขียนถึงเราที่ $email';
  }

  @override
  String get scanTurnLeftShort => 'หมุนไปทางซ้าย';

  @override
  String get scanTurnRightShort => 'หมุนไปทางขวา';

  @override
  String get scanTurnDownShort => 'หมุนลง';

  @override
  String get scanTurnUpShort => 'หมุนขึ้น';

  @override
  String get scanFlipCube => 'พลิกคิวบ์ (180°)';

  @override
  String get scanHoldStill => 'ถือนิ่งๆ…';

  @override
  String get scanCaptured => 'ถ่ายแล้ว!';

  @override
  String get scanSameFace => 'ด้านนี้สแกนไปแล้ว';

  @override
  String get scanPreviewBadge => 'ตัวอย่าง · ตรวจสีจริงหลังสแกนครบ 6 ด้าน';

  @override
  String get scanRescanThisFace => 'สแกนด้านนี้ใหม่';

  @override
  String get scanStartOverTitle => 'เริ่มใหม่ไหม';

  @override
  String get scanStartOverBody =>
      'การทำแบบนี้จะล้างด้านที่สแกนไว้ทั้ง 6 ด้าน ถ้าอยากแก้แค่ด้านเดียว ให้สแกนเฉพาะด้านนั้นใหม่';

  @override
  String get scanZoomHint => 'แตะด้านเพื่อซูมเข้าไปแก้สี';

  @override
  String get scanFaceEditorDone => 'เสร็จแล้ว';

  @override
  String get scanReportInaccurate => 'รายงานการสแกนที่ไม่แม่นยำ';

  @override
  String get scanReportSaved =>
      'บันทึกการสแกนไว้ในอุปกรณ์นี้แล้ว เพื่อช่วยปรับปรุงตัวสแกน';

  @override
  String get scanReportCopy => 'คัดลอก';

  @override
  String get scanReportCopied => 'คัดลอกข้อมูลการสแกนแล้ว';

  @override
  String get scanReportFailed => 'บันทึกการสแกนไม่ได้';

  @override
  String get scanIssueInnerCenters =>
      'สติกเกอร์ชิ้นกลางบางชิ้นดูไม่ถูกต้อง: ทุกสีต้องมีจำนวนชิ้นกลางเท่ากัน';

  @override
  String get scanIssueEdges =>
      'ตรวจสติกเกอร์ชิ้นขอบที่กะพริบ: สีของมันไม่เข้ากัน';

  @override
  String solveTitle(int size) {
    return 'แก้ $size×$size';
  }

  @override
  String get resetView => 'รีเซ็ตมุมมอง';

  @override
  String get holdTitle => 'ถือคิวบ์แบบนี้';

  @override
  String get holdFlipBack =>
      'คุณสแกนด้านล่างเป็นด้านสุดท้าย เอียงด้านบนเข้าหาตัวหนึ่งครั้ง ให้ด้านแรกที่สแกนกลับมาหันหาคุณ';

  @override
  String get holdPromptScanned =>
      'ถือคิวบ์แบบเดียวกับตอนสแกนด้านแรก: หันด้านนั้นเข้าหาตัว และให้ด้านเดิมอยู่ข้างบน';

  @override
  String get holdReady => 'พร้อมแล้ว มาแก้กันเลย';

  @override
  String get timerNewScramble => 'โจทย์สลับใหม่';

  @override
  String get introDetailsToggle => 'วิธีการทำงาน';

  @override
  String get glossaryDaisy =>
      'ดอกเดซี่ = ชิ้นกลางสีเหลืองที่มีชิ้นขอบขาวสี่ชิ้นล้อมรอบเหมือนดอกไม้';

  @override
  String get glossaryPetal =>
      'กลีบ = หนึ่งในชิ้นขอบขาวเหล่านั้น โดยสติกเกอร์สีขาวหันขึ้น';

  @override
  String get glossarySune =>
      'Sune = ชื่อสูตรสั้น 7 ท่าที่บิดชิ้นมุมบนจนด้านบนเหลืองทั้งหมด';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = สูตรที่สลับที่ชิ้นส่วนด้านบน ตัวอักษรบอกใบ้รูปร่างของการสลับที่';

  @override
  String get glossaryHeadlights =>
      'ไฟหน้า = สติกเกอร์สีเดียวกันสองชิ้นในด้านเดียวกันของชั้นบน เหมือนไฟหน้ารถสองดวง';

  @override
  String get glossaryParity =>
      'แพริตี = กรณีที่ 3×3 ไม่มีวันเจอ เช่น ชิ้นขอบพลิกเพียงชิ้นเดียว ไม่ใช่ความผิดของคุณ: มีสูตรพิเศษสูตรหนึ่งแก้ได้';

  @override
  String get glossaryOllPll =>
      'OLL = ทำด้านบนให้เหลืองทั้งหมด PLL = แล้วย้ายชิ้นส่วนด้านบนเข้าที่';

  @override
  String get glossaryF2l =>
      'F2L = สองชั้นแรก: ใส่ชิ้นมุมขาวแต่ละชิ้นพร้อมกับชิ้นขอบชั้นกลางของมัน';

  @override
  String lessonMoveOf(int current, int total) {
    return 'ท่าที่ $current / $total';
  }

  @override
  String get patternSuperflipSub => 'ชิ้นขอบพลิกครบทุกชิ้น';

  @override
  String get settingsDailyReminder => 'เตือนประจำวัน';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'เตือนเวลา $time เมื่อยังไม่ได้ทำความท้าทายของวันนี้';
  }

  @override
  String reminderEnabled(String time) {
    return 'ตั้งเตือนไว้เวลา $time ทุกวันแล้ว';
  }

  @override
  String get reminderPermissionDenied =>
      'การแจ้งเตือนถูกบล็อกอยู่ อนุญาตให้ CubeMentor แจ้งเตือนในการตั้งค่าโทรศัพท์เพื่อรับการเตือน';

  @override
  String get reminderChannelName => 'เตือนความท้าทายประจำวัน';

  @override
  String get reminderNotificationTitle => 'ความท้าทายประจำวันรอคุณอยู่';

  @override
  String get reminderNotificationBody =>
      'โจทย์ใหม่พร้อมแล้ว ใช้เวลาไม่กี่นาทีก็รักษาสถิติต่อเนื่องไว้ได้!';

  @override
  String dailyReminderOffer(String time) {
    return 'ให้เตือนเวลา $time สำหรับความท้าทายพรุ่งนี้ไหม';
  }

  @override
  String get dailyReminderOfferAction => 'เตือนฉัน';

  @override
  String get privacyRemindersTitle => 'การเตือน';

  @override
  String get privacyRemindersBody =>
      'การเตือนประจำวันจะปิดอยู่จนกว่าคุณจะเปิด ระบบในอุปกรณ์ของคุณเป็นผู้ตั้งเวลา ไม่มีการส่งข้อมูลใดๆ ถึงเราหรือใครทั้งนั้น คุณปิดได้ทุกเมื่อในการตั้งค่า';

  @override
  String get privacyDiagnosticsTitle => 'รายงานข้อขัดข้อง';

  @override
  String get privacyDiagnosticsBody =>
      'แอปไม่มีบริการรายงานข้อขัดข้องของตัวเอง หากคุณอนุญาตให้โทรศัพท์แชร์ข้อมูลการใช้งานและการวินิจฉัยกับ Google ทาง Google Play อาจได้รับรายงานข้อขัดข้องและประสิทธิภาพตามนโยบายของตน เราจะเห็นเป็นสถิติรวมเท่านั้น';

  @override
  String get patternPlaySteps => 'เล่นทีละขั้น';

  @override
  String get patternPreviewHint => 'ลากเพื่อหมุนดูลวดลายทุกด้าน';

  @override
  String get scanPaintHint =>
      'เลือกสีด้านล่าง แล้วแตะสติกเกอร์เพื่อระบายสี · กดด้านค้างไว้เพื่อแก้ไขแบบใกล้ๆ';

  @override
  String get scanFaceEditorHint =>
      'แตะสติกเกอร์เพื่อระบายสี · แถบรอบๆ แสดงด้านที่อยู่ติดกัน';

  @override
  String get scanFriendlyRetry =>
      'ออกมาไม่ถูกใช่ไหม ไม่ต้องกังวล ลองสแกนใหม่ได้';

  @override
  String get scanScanAgain => 'สแกนอีกครั้ง';

  @override
  String get solveSomethingWrong => 'มีอะไรผิดพลาดหรือเปล่า';

  @override
  String get solveRescanBody =>
      'เริ่มแล้วแต่สลับสับสนใช่ไหม สแกนใหม่ตอนนี้ คุณจะได้วิธีแก้ที่สั้นกว่าเดิมอีก!';

  @override
  String get solveRescanNow => 'สแกนใหม่เลย';

  @override
  String get solveKeepGoing => 'ทำต่อ';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แก้เสร็จใน $count ท่า!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทำลวดลายเสร็จใน $count ท่า!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody => 'สวยมาก! หมุนคิวบ์แล้วชื่นชมให้ครบทุกด้าน';

  @override
  String get solvedCelebrationBody => 'เก่งมาก! ทุกด้านกลับมาเป็นสีเดียวแล้ว';

  @override
  String get celebrationContinue => 'เจ๋งมาก!';

  @override
  String get homePlay3d => 'เล่นแบบ 3D';

  @override
  String get infoMore => 'บอกเพิ่มอีกหน่อย';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังปลดล็อกบทเรียนและลวดลายฟรีเพิ่มอีก $count รายการ…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'บน: $top · หน้า: $front';
  }

  @override
  String get chunkTopTurn => 'หมุนชั้นบน';

  @override
  String get chunkCubeTurn => 'หมุนทั้งคิวบ์';

  @override
  String get chunkRightTrigger => 'ตะขอขวา';

  @override
  String get chunkLeftTrigger => 'ตะขอซ้าย';

  @override
  String get chunkDownTrigger => 'ท่าบิดมุม';

  @override
  String get chunkTuckIn => 'สอดเข้า';

  @override
  String get chunkHalfTurn => 'หมุนสองครั้ง';

  @override
  String get chunkYellowCross => 'ท่าสร้างกากบาท';

  @override
  String get chunkSune => 'ปลาหมุนตัว';

  @override
  String get chunkEdgeSwap => 'ท่าสลับขอบ';

  @override
  String get chunkCornerCycle => 'ม้าหมุนชิ้นมุม';

  @override
  String get chunkEdgeRight => 'สไลด์ขวา';

  @override
  String get chunkEdgeLeft => 'สไลด์ซ้าย';

  @override
  String get chunkTPerm => 'ท่าสลับรูปตัว T';

  @override
  String get chunkUPerm => 'ม้าหมุนชิ้นขอบ';

  @override
  String get chunkYPerm => 'กระโดดทแยง';

  @override
  String get chunkCenterCycle => 'ท่าสับชิ้นกลาง';

  @override
  String get chunkCenterBar => 'เลื่อนแถบ';

  @override
  String get chunkEdgePair => 'รูดซิปขอบ';

  @override
  String get chunkEdgeLast => 'รูดซิปปิดท้าย';

  @override
  String get chunkParity => 'ซ่อมขอบพลิก';

  @override
  String get chunkPllParity => 'ซ่อมขอบสลับที่';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index จาก $count';
  }

  @override
  String get capCubeTurn => 'หมุนทั้งคิวบ์ตามลูกศร: แต่ละชั้นยังเหมือนเดิม';

  @override
  String get capTopTurn => 'หมุนเฉพาะชั้นบนเพื่อเตรียมท่าถัดไป';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'หมุนเฉพาะชั้นบนจนชิ้นขอบสี$pieceอยู่เหนือชิ้นกลางสี$centerพอดี';
  }

  @override
  String capCrossDrop(String center) {
    return 'หมุนด้านสี$centerสองครั้ง: ชิ้นขอบจะลงไปอยู่ข้างชิ้นกลางสีขาว';
  }

  @override
  String capCrossLift(String piece) {
    return 'ผิดที่แล้ว! หมุนด้านนั้นสองครั้งเพื่อยกชิ้นขอบสี$pieceขึ้นไปชั้นบน';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'ยกชิ้นขอบสี$pieceขึ้นชั้นบน: ด้านข้างขึ้น หมุนด้านบน ด้านข้างกลับลง';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'ชิ้นขอบสี$pieceกลับหัวอยู่ หมุนด้านหน้าหนึ่งครั้งเพื่อดันมันออก';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'หมุนเฉพาะชั้นบนจนชิ้นขอบสี$pieceอยู่บนขวา โดยสติกเกอร์สีขาวหันไปทางขวา';
  }

  @override
  String capCrossSideDown(String center) {
    return 'หมุนด้านขวาลง: ชิ้นขอบย้ายไปอยู่ข้างชิ้นกลางสี$center';
  }

  @override
  String get capCrossSideIn =>
      'หมุนด้านหน้าหนึ่งครั้ง: ชิ้นขอบลงช่องโดยหันสีขาวลง';

  @override
  String get capCrossSideRestore =>
      'หมุนด้านขวากลับขึ้น ชิ้นที่วางไว้แล้วจะได้กลับบ้าน';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'หมุนเฉพาะชั้นบนจนชิ้นมุมสี$pieceอยู่เหนือช่องของมัน ระหว่างสี$aกับสี$b';
  }

  @override
  String get capCornerTuck =>
      'สอดเข้าไป: ด้านขวาขึ้น ด้านบนหลบไป ด้านขวาลง สีขาวจะไปอยู่ด้านล่าง';

  @override
  String get capCornerRepeat =>
      'ทำท่าเดิมอีกครั้ง: แต่ละครั้งบิดชิ้นมุมทีละนิด ให้ช่องอยู่หน้าขวาไว้';

  @override
  String capCornerPop(String piece) {
    return 'ชิ้นมุมสี$pieceติดอยู่ในช่องของมัน ท่าแรกนี้ดันมันออกขึ้นชั้นบน';
  }

  @override
  String capCornerLast(String piece) {
    return 'ท่าสุดท้าย: ชิ้นมุมสี$pieceลงช่องโดยหันสีขาวลง!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'หมุนเฉพาะชั้นบนจนสีด้านหน้าของชิ้นขอบสี$pieceตรงกับชิ้นกลางสี$center';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'ตอนที่ 1: ย้ายชิ้นขอบสี$pieceหลบไป แล้วยกชิ้นมุมของช่องขึ้นชั้นบน';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'ตอนที่ 2: พาชิ้นมุมกลับลง แล้วชิ้นขอบจะลงช่องสี$a–$b';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'ชิ้นขอบสี$pieceติดอยู่ในช่องของมัน ส่งชิ้นขอบบนชิ้นไหนก็ได้ลงไปดันมันออก';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'ตอนนี้ชิ้นขอบสี$pieceอยู่ชั้นบนแล้ว: จัดให้ตรงแล้วส่งลงเหมือนเดิม';
  }

  @override
  String get capYellowAimL =>
      'หมุนเฉพาะชั้นบนให้รูป L สีเหลืองชี้ไปทางหลังซ้าย';

  @override
  String get capYellowAimLine =>
      'หมุนเฉพาะชั้นบนให้เส้นสีเหลืองวางจากซ้ายไปขวา';

  @override
  String get capYellowDot =>
      'จุด: มีแค่ชิ้นกลางที่เหลือง หนึ่งรอบจะเปลี่ยนเป็นรูป L';

  @override
  String get capYellowL => 'รูป L: รอบนี้จะเปลี่ยนเป็นเส้นตรง';

  @override
  String get capYellowLine => 'เส้นตรง: รอบสุดท้ายแล้วกากบาทเหลืองก็เสร็จ!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'หมุนเฉพาะชั้นบนจนชิ้นขอบสองชิ้นตรง เช่น ชิ้นขอบสี$pieceกับสี$center ตรงสองชิ้นแล้ว เยี่ยม!';
  }

  @override
  String get capEdgesSwap =>
      'ชิ้นขอบหลังและขวาตรงแล้ว: ท่าสลับขอบจะแลกที่ชิ้นหน้ากับซ้าย';

  @override
  String get capEdgesOpposite =>
      'มีแค่ชิ้นขอบที่อยู่ตรงข้ามกันที่ตรง สลับที่จากตรงนี้หนึ่งครั้ง แล้วสองชิ้นที่ติดกันจะตรง';

  @override
  String capCornersHome(String piece) {
    return 'ชิ้นมุมสี$pieceถูกบ้านแล้ว ให้มันอยู่หน้าขวาระหว่างที่อีกสามชิ้นวนไป';
  }

  @override
  String get capCornersNone =>
      'ยังไม่มีชิ้นมุมเหลืองถูกบ้าน วนจากตรงนี้หนึ่งรอบจะพากลับบ้านได้หนึ่งชิ้น';

  @override
  String capTwist(String piece) {
    return 'ท่าบิดลงสองครั้ง: ชิ้นมุมสี$pieceบิดไปหนึ่งขั้น ทำซ้ำทีละคู่จนสีเหลืองขึ้น';
  }

  @override
  String get capTwistKeepGoing =>
      'ทำต่อไป! ตอนนี้ด้านล่างดูยุ่ง แต่จะเข้าที่เองพร้อมชิ้นมุมสุดท้าย';

  @override
  String get capTwistDone => 'สีเหลืองขึ้นแล้ว: ชิ้นมุมนี้เสร็จ!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'ชิ้นขอบสี$pieceอยู่ด้านล่างแต่ผิดที่ ยกขึ้นชั้นบน จัดให้อยู่เหนือชิ้นกลางสี$center แล้วนำลง';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'ชิ้นขอบสี$pieceอยู่ชั้นบนแต่สีขาวหันออกข้าง พามันไปบนขวา แล้วด้านขวาลง ด้านหน้า ด้านขวาขึ้น: มันจะลงไปข้างชิ้นกลางสี$center';
  }

  @override
  String get stepCrossWrongSlot => 'ชิ้นขอบอยู่ผิดที่';

  @override
  String get stepCrossFlipped => 'ชิ้นขอบพลิกอยู่กับที่';

  @override
  String get stepCrossTopSide => 'สีขาวหันออกข้าง';

  @override
  String get stepCrossTopSideBody =>
      'ชิ้นขอบขาวบนชั้นบนที่สติกเกอร์ขาวหันออกข้าง ถ้าหมุนสองครั้งจะลงไปแบบพลิก ให้ถือชิ้นกลางของอีกสีหนึ่งไว้ด้านหน้า แล้วหมุนชั้นบนจนชิ้นขอบอยู่บนขวาโดยสีขาวหันขวา จากนั้นหมุนด้านขวาลง หมุนด้านหน้าหนึ่งครั้ง แล้วหมุนด้านขวากลับขึ้น';

  @override
  String get stepCornersFacing => 'สีขาวหันมาหาคุณ';

  @override
  String get stepCornersStuck => 'ชิ้นมุมติดอยู่ข้างล่าง';

  @override
  String get stepMiddleStuck => 'ชิ้นขอบติดอยู่ในช่อง';

  @override
  String get stepYellowLine => 'กรณี: เส้นตรง';

  @override
  String get stepYellowL => 'กรณี: รูป L';

  @override
  String get stepYellowDot => 'กรณี: จุด';

  @override
  String get stepEdgesAdjacent => 'ตรงสองชิ้นที่ติดกัน';

  @override
  String get stepEdgesOpposite => 'ตรงสองชิ้นที่ตรงข้ามกัน';

  @override
  String get stepCornersTwice => 'วนสองครั้ง';

  @override
  String get stepCornersNoneHome => 'ยังไม่มีชิ้นมุมถูกบ้าน';

  @override
  String get stepTwistMore => 'ชิ้นมุมที่ต้องทำสี่ครั้ง';

  @override
  String get stepTwoSuneTwice => 'หันขึ้นหนึ่งชิ้น แบบกลับด้าน';

  @override
  String get lessonChallengeTitle => 'ความท้าทายกับคิวบ์จริง';

  @override
  String lessonChallenge(String stage) {
    return 'สลับคิวบ์ของคุณเองแล้วแก้จนถึงขั้น “$stage” ให้ครบ 5 ครั้งก่อนบทเรียนถัดไป!';
  }

  @override
  String get lessonChallengeIntro =>
      'หยิบคิวบ์ขึ้นมาแล้วลองทุกท่าในบทนี้ 5 ครั้ง จนมือจำได้เอง';

  @override
  String get lessonChallengeScan => 'สแกนคิวบ์จริงของฉัน';

  @override
  String get lessonChallengeOnScreen => 'คิวบ์ที่สลับแล้วบนหน้าจอ';

  @override
  String get lessonShowWord => 'แสดงคำศัพท์ใหม่';

  @override
  String get introAlgorithmsHeading => 'สูตรในบทเรียนนี้';

  @override
  String get lessonReplay => 'เล่นบทเรียนอีกครั้ง';

  @override
  String get cubeSecretsTitle => 'ความลับของคิวบ์';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ค้นพบแล้ว $count ข้อ',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'ทุกวิดีโอที่คุณดูจนจบใน CubeMentor จะเผยความลับใหม่ของคิวบ์ คุณจะค้นพบได้กี่ข้อ';

  @override
  String get cubeSecretsCompare =>
      'ลองเทียบกับเพื่อนๆ — พวกเขาอาจเปิดความลับได้มากกว่าคุณแล้ว และคุณแอบดูของเขาได้!';

  @override
  String cubeSecretsNumber(int number) {
    return 'ความลับข้อที่ $number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'ความลับถัดไป: ข้อที่ $number';
  }

  @override
  String get cubeSecretsNextBody =>
      'มีความลับใหม่ซ่อนอยู่ตรงนี้ รอให้คุณเปิดดู';

  @override
  String cubeSecretsWatch(int number) {
    return 'ดูวิดีโอเพื่อเปิดความลับข้อที่ $number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'ปลดล็อกความลับแล้ว! (ข้อที่ $number)';
  }

  @override
  String get cubeSecretsThanks =>
      'เยี่ยมมาก! ขอบคุณที่ดูจนจบ คุณเพิ่งปลดล็อกความลับใหม่ของคิวบ์!';

  @override
  String get cubeSecretsAwesome => 'เจ๋งมาก!';

  @override
  String get cubeSecretsNoVideo => 'ตอนนี้ไม่มีวิดีโอ ลองใหม่อีกสักครู่นะ!';

  @override
  String get cubeSecretsAllFound =>
      'ตอนนี้คุณค้นพบความลับครบทุกข้อแล้ว เล่นคิวบ์ต่อไปนะ!';

  @override
  String get cubeSecret1 =>
      'คิวบ์ 3×3 สลับได้ 43,252,003,274,489,856,000 แบบไม่ซ้ำกัน ถ้าดูวินาทีละแบบจะต้องใช้เวลาราว 1.4 ล้านล้านปี หรือประมาณ 100 เท่าของอายุจักรวาล!';

  @override
  String get cubeSecret2 =>
      'คิวบ์ 3×3 ไม่ว่าจะสลับแบบไหนก็แก้ได้ใน 20 ท่าหรือน้อยกว่า การพิสูจน์เรื่องนี้ในปี 2010 ใช้คอมพิวเตอร์ที่ Google มอบให้ คิดเป็นเวลาประมวลผลราว 35 ปี!';

  @override
  String get cubeSecret3 =>
      'ในปี 2024 หุ่นยนต์ฝีมือวิศวกรของ Mitsubishi Electric แก้คิวบ์ได้ใน 0.305 วินาที เร็วพอๆ กับการกะพริบตาหนึ่งครั้ง!';

  @override
  String get cubeSecret4 =>
      'แอร์เนอ รูบิก ผู้คิดค้นคิวบ์ ต้องใช้เวลากว่าหนึ่งเดือนกว่าจะแก้ปริศนาของตัวเองได้เป็นครั้งแรก';

  @override
  String get cubeSecret5 =>
      'ทำชุดท่าหมุนใดก็ได้ซ้ำไปเรื่อยๆ คิวบ์จะกลับมาเรียบร้อยเหมือนเดิมเสมอ ชุดที่นานที่สุดก็ทำซ้ำไม่เกิน 1,260 รอบ!';

  @override
  String get cubeSecret6 =>
      'ยอดนักเล่นคิวบ์แบบปิดตาจำคิวบ์ที่สลับแล้วได้มากกว่า 60 ลูก จากนั้นปิดตาแล้วแก้ทั้งหมดในเวลาไม่ถึงหนึ่งชั่วโมง';

  @override
  String get cubeSecret7 =>
      'ลองแกะคิวบ์แล้วประกอบกลับแบบสุ่ม จะมีแค่ 1 ใน 12 ครั้งเท่านั้นที่ยังแก้ได้';

  @override
  String get cubeSecret8 =>
      'มีเพียงราว 490 ล้านรูปแบบที่ต้องใช้ครบ 20 ท่าจริงๆ เทียบกับทั้งหมด 43 ล้านล้านล้านแบบ ก็ราว 1 ใน 9 หมื่นล้านเท่านั้น!';

  @override
  String get cubeSecret9 =>
      'ในปี 2019 มือหุ่นยนต์ที่ OpenAI ฝึกสอนเรียนรู้การแก้คิวบ์ด้วยมือเดียว แม้จะสวมถุงมือยางหรือโดนตุ๊กตายีราฟจิ้มก็ตาม!';

  @override
  String get cubeSecret10 =>
      'ในปี 1981 แพทริก บอสเซิร์ต วัย 12 ปี เขียนหนังสือสอนวิธีแก้คิวบ์ และขายได้มากกว่าหนึ่งล้านเล่ม!';

  @override
  String get cubeSecret11 =>
      'ทำ R U R\' U\' ติดกันหกครั้ง แล้วคิวบ์จะกลับมาอยู่ที่จุดเริ่มต้นพอดี ลองเลยตอนนี้!';

  @override
  String get cubeSecret12 =>
      'ในปี 2019 AI ชื่อ DeepCubeA สอนตัวเองให้แก้คิวบ์ได้โดยไม่มีคำแนะนำจากมนุษย์เลย และมักหาวิธีแก้ที่สั้นที่สุดเจอ';

  @override
  String get cubeSecret13 =>
      'ในปี 2023 แม็กซ์ พาร์ก แก้ 3×3 ได้ใน 3.13 วินาทีในการแข่งขันทางการ ตอนนี้นักแก้ที่เก่งที่สุดใช้เวลาแค่ราว 3 วินาที!';

  @override
  String get cubeSecret14 =>
      'ลาย “ซูเปอร์ฟลิป” มีชิ้นขอบพลิกทุกชิ้น แต่ที่เหลือดูเรียบร้อยหมด ในปี 1995 ลายนี้เป็นรูปแบบแรกที่พิสูจน์ได้ว่าต้องใช้ครบ 20 ท่า';

  @override
  String get cubeSecret15 =>
      'ในปี 2015 ลูคัส เอตเตอร์ วัย 14 ปี เป็นคนแรกที่แก้คิวบ์ได้ต่ำกว่า 5 วินาทีในการแข่งขัน ด้วยเวลา 4.90!';

  @override
  String get cubeSecret16 =>
      'Masterpiece Cube สร้างขึ้นในปี 1995 จากทองคำแท้และอัญมณี 185 กะรัต มีมูลค่าประเมิน 1.5 ล้านดอลลาร์';

  @override
  String get cubeSecret17 =>
      'ในปี 1981 นักคณิตศาสตร์พิสูจน์ได้แค่ว่าคิวบ์ทุกแบบแก้ได้ใน 52 ท่า กว่าจะลดตัวเลขลงเหลือ 20 ต้องใช้เวลาอีกเกือบ 30 ปี';

  @override
  String get cubeSecret18 =>
      'ในปี 2014 CubeStormer 3 หุ่นยนต์ที่สร้างจากตัวต่อ LEGO กับสมาร์ตโฟน แก้คิวบ์ได้ใน 3.253 วินาที';

  @override
  String get cubeSecret19 =>
      'ในปี 2017 เกรกัวร์ เฟนนิก นักสร้างของเล่นปริศนาชาวฝรั่งเศส สร้างคิวบ์ 33×33×33 ที่หมุนได้จริง มีชิ้นส่วนมากกว่า 6,000 ชิ้น!';

  @override
  String get cubeSecret20 =>
      'แอร์เนอ รูบิก สร้างคิวบ์ลูกแรกจากไม้ในปี 1974 เพื่อช่วยให้นักศึกษาออกแบบเข้าใจการเคลื่อนที่ของวัตถุใน 3D';

  @override
  String get cubeSecret21 =>
      'การแข่งชิงแชมป์โลกครั้งแรกที่บูดาเปสต์ในปี 1982 ชนะกันด้วยเวลา 22.95 วินาที ทุกวันนี้เด็กหลายพันคนทำได้เร็วกว่านั้น';

  @override
  String get cubeSecret22 =>
      'มีคนแก้คิวบ์ใต้น้ำด้วยการกลั้นหายใจครั้งเดียวมาแล้ว และกินเนสส์เวิลด์เรคคอร์ดส์ก็บันทึกไว้ว่าใครแก้ได้มากที่สุด';

  @override
  String get cubeSecret23 =>
      'เชวี่ย เจี้ยนอวี่ นักเล่นคิวบ์ชาวจีน ทำสถิติกินเนสส์เวิลด์เรคคอร์ดส์ด้วยการแก้คิวบ์สามลูกไปพร้อมกับโยนสลับมือ!';

  @override
  String get cubeSecret24 =>
      'โทนี ฟิชเชอร์ สร้าง 3×3 ยักษ์ที่แต่ละด้านยาวเกิน 1.5 เมตร และหมุนได้จริง!';

  @override
  String get cubeSecret25 =>
      'การแก้คิวบ์ด้วยเท้าเคยเป็นรายการแข่งทางการจนถึงปี 2019 และ “นักแก้ด้วยเท้า” ที่เก่งที่สุดใช้เวลาไม่ถึง 20 วินาที!';

  @override
  String get cubeSecret26 =>
      'ถ้ามีใครบิดชิ้นมุมแค่ชิ้นเดียวอยู่กับที่ คิวบ์ลูกนั้นจะแก้ไม่ได้อีกเลย ไม่ว่าจะหมุนกี่ท่าก็ตาม';

  @override
  String get cubeSecret27 =>
      'ใน 3×3 คุณไม่มีทางสลับที่แค่สองชิ้นโดยไม่กระทบส่วนอื่น เพราะการสลับที่เกิดเป็นคู่เสมอ';

  @override
  String get cubeSecret28 =>
      'ในหนังปี 2006 เรื่อง “The Pursuit of Happyness” ตัวละครของวิลล์ สมิธ ทำให้ว่าที่เจ้านายทึ่งด้วยการแก้คิวบ์บนแท็กซี่';

  @override
  String get cubeSecret29 =>
      'ในหนัง WALL-E (2008) ของพิกซาร์ หุ่นยนต์ตัวน้อยยื่นคิวบ์ให้อีฟดู แล้วเธอก็แก้เสร็จในพริบตา';

  @override
  String get cubeSecret30 =>
      'ในปี 2014 Google ฉลองวันเกิดครบ 40 ปีของคิวบ์ด้วย Doodle ที่หมุนเล่นได้จริง';

  @override
  String get cubeSecret31 =>
      'เจสซิกา ฟริดริช ผู้ทำให้วิธีแก้เร็วที่นิยมที่สุดโด่งดัง เป็นอาจารย์มหาวิทยาลัยที่ศึกษาข้อความซ่อนในภาพดิจิทัล';

  @override
  String get cubeSecret32 =>
      'ในปี 1976 เทรุโทชิ อิชิเงะ จดสิทธิบัตรคิวบ์ที่แทบเหมือนกันในญี่ปุ่น โดยคิดขึ้นเองทั้งหมด';

  @override
  String get cubeSecret33 =>
      'ย้อนไปปี 1972 ก่อนจะมี 3×3 แลร์รี นิโคลส์ จดสิทธิบัตรของเล่นปริศนา 2×2 ที่ยึดชิ้นส่วนเข้าด้วยกันด้วยแม่เหล็ก';

  @override
  String get cubeSecret34 =>
      'ในรายการ Fewest Moves ผู้แข่งมีเวลาหนึ่งชั่วโมงกับปากกาและกระดาษ เพื่อหาวิธีแก้ที่สั้นที่สุด สถิติอยู่ที่แค่ 16 ท่า!';

  @override
  String get cubeSecret35 =>
      'คิวบ์ที่สลับแบบสุ่มส่วนใหญ่มีวิธีแก้ที่สั้นที่สุดอยู่ที่ 18 ท่าพอดี';

  @override
  String get cubeSecret36 =>
      'ถ้านับเฉพาะการหมุนหนึ่งในสี่รอบ โดยให้ครึ่งรอบนับเป็นสองท่า คิวบ์ทุกแบบแก้ได้ใน 26 ท่า เรื่องนี้พิสูจน์ได้ในปี 2014';

  @override
  String get cubeSecret37 =>
      'คิวบ์ 4×4 มีราว 7.4 × 10^45 รูปแบบ เป็นตัวเลขที่ยาวถึง 46 หลัก!';

  @override
  String get cubeSecret38 =>
      '7×7 ซึ่งเป็นคิวบ์ใหญ่ที่สุดในการแข่งขันทางการ มีรูปแบบมากจนตัวเลขยาวถึง 161 หลัก';

  @override
  String get cubeSecret39 =>
      'ในปี 2013 มัตส์ ฟัลก์ เป็นคนแรกที่ทำลายกำแพง 6 วินาทีในการแข่งขัน ด้วยเวลา 5.55';

  @override
  String get cubeSecret40 =>
      'ในปี 2018 ตู้ อวี่เซิง แก้คิวบ์ได้ใน 3.47 วินาที และสถิติโลกนั้นอยู่ยาวเกือบห้าปี';

  @override
  String get cubeSecret41 =>
      'สถิติโลกของ 2×2 ลงมาต่ำกว่าครึ่งวินาทีแล้ว แค่กะพริบตาก็พลาดแล้ว!';

  @override
  String get cubeSecret42 =>
      'ยอดนักแก้แบบปิดตาจำและแก้ 3×3 เสร็จในเวลารวมไม่ถึง 15 วินาที นับเวลาจำด้วย!';

  @override
  String get cubeSecret43 =>
      'นักเล่นคิวบ์แบบปิดตาแปลงชิ้นส่วนเป็นตัวอักษร แล้วแปลงตัวอักษรเป็นคำกับเรื่องราวตลกๆ เพื่อจำโจทย์สลับได้ทั้งหมด';

  @override
  String get cubeSecret44 =>
      'ในปี 2016 หุ่นยนต์ Sub1 Reloaded เป็นเครื่องจักรเครื่องแรกที่แก้คิวบ์ได้ต่ำกว่าหนึ่งวินาที ด้วยเวลา 0.637!';

  @override
  String get cubeSecret45 =>
      'ในปี 2018 นักศึกษา MIT สองคนสร้างหุ่นยนต์ที่แก้คิวบ์ได้ใน 0.38 วินาที';

  @override
  String get cubeSecret46 =>
      'ออสการ์ ฟาน เดเฟนเตอร์ ออกแบบคิวบ์ 17×17×17 ที่หมุนได้จริงในปี 2011 โดยพิมพ์ทีละชิ้นด้วยเครื่องพิมพ์ 3D';

  @override
  String get cubeSecret47 =>
      'ถ้านับทิศของภาพบนชิ้นกลางด้วย 3×3 จะมีรูปแบบมากกว่าคิวบ์ธรรมดา 2,048 เท่า';

  @override
  String get cubeSecret48 =>
      'เมกามิงซ์มี 12 ด้านและราว 10^68 รูปแบบ เป็นตัวเลขที่ยาว 69 หลัก';

  @override
  String get cubeSecret49 =>
      'คิวบ์ 2×2 มี 3,674,160 รูปแบบ และทุกแบบแก้ได้ใน 11 ท่าหรือน้อยกว่า';

  @override
  String get cubeSecret50 =>
      'นักคณิตศาสตร์ใช้คิวบ์สอน “ทฤษฎีกรุป” ซึ่งเป็นคณิตศาสตร์ว่าด้วยการกระทำที่นำมาต่อกันและย้อนกลับได้';

  @override
  String get cubeSecret51 =>
      'จากคิวบ์ที่แก้แล้ว หมุนท่าเดียวได้ 18 แบบ และพอหมุนครบสองท่าก็มีรูปแบบต่างกันแล้วถึง 243 แบบ';

  @override
  String get cubeSecret52 =>
      'แค่พลิกชิ้นขอบชิ้นเดียวอยู่กับที่ ก็ทำให้ 3×3 แก้ไม่ได้เช่นกัน จนกว่าคุณจะพลิกกลับ';

  @override
  String get cubeSecret53 =>
      '4×4 ไม่มีชิ้นกลางที่อยู่กับที่ คิวบ์ใหญ่จึงมี “แพริตี” หรือกรณีแปลกๆ ที่ไม่มีทางเกิดใน 3×3';

  @override
  String get cubeSecret54 =>
      'ใน 3×3 ชิ้นกลางไม่เคยสลับที่กันเลย สีขาวจึงอยู่ตรงข้ามสีเหลืองเสมอในคิวบ์มาตรฐาน';

  @override
  String get cubeSecret55 =>
      'สารคดี “The Speed Cubers” (2020) ของ Netflix เล่าเรื่องมิตรภาพระหว่างแชมป์อย่างเฟลิกส์ เซมเดกส์ กับแม็กซ์ พาร์ก';

  @override
  String get cubeSecret56 =>
      'เฟลิกส์ เซมเดกส์ นักเล่นคิวบ์ชาวออสเตรเลีย ทำลายสถิติโลก 3×3 ครั้งแล้วครั้งเล่าตลอดช่วงปี 2010–2019';

  @override
  String get cubeSecret57 =>
      'คิวบ์วางขายครั้งแรกในฮังการีเมื่อปี 1977 ในชื่อ “คิวบ์วิเศษ”';

  @override
  String get cubeSecret58 =>
      'คิวบ์เริ่มวางขายทั่วโลกในปี 1980 และขายไปแล้วหลายร้อยล้านลูก เป็นหนึ่งในของเล่นที่ขายดีที่สุดตลอดกาล';

  @override
  String get cubeSecret59 =>
      'ในปี 1983 คิวบ์ถึงกับมีการ์ตูนเช้าวันเสาร์ของตัวเอง โดยรับบทเป็นคิวบ์วิเศษที่มีใบหน้า';

  @override
  String get cubeSecret60 =>
      'คิวบ์เป็นส่วนหนึ่งของคอลเลกชันงานออกแบบในพิพิธภัณฑ์ศิลปะสมัยใหม่ที่นิวยอร์ก';

  @override
  String get cubeSecret61 =>
      'World Cube Association ผู้จัดการแข่งขันทางการ ก่อตั้งขึ้นในปี 2004 และมีผู้เข้าแข่งขันแล้วหลายแสนคน';

  @override
  String get cubeSecret62 => 'การแข่งขันคิวบ์ทางการจัดขึ้นในมากกว่า 100 ประเทศ';

  @override
  String get cubeSecret63 =>
      'นักเล่นคิวบ์ที่เร็วที่สุดหมุนได้มากกว่า 10 ครั้งในทุกวินาทีระหว่างแก้';

  @override
  String get cubeSecret64 =>
      'ยอดนักเล่นคิวบ์แก้ 3×3 ด้วยมือเดียวได้ในเวลาไม่ถึง 7 วินาที';

  @override
  String get cubeSecret65 =>
      'วิธีแก้เร็วที่นิยมตั้งชื่อตามผู้คิดค้น Roux มาจากฌีล รู ส่วน ZZ มาจากซบิกเนียว ซโบรอฟสกี';

  @override
  String get cubeSecret66 =>
      'วิธีแก้เร็ว CFOP มีสูตรเฉพาะชั้นสุดท้ายถึง 78 สูตร แบ่งเป็น OLL 57 สูตร และ PLL 21 สูตร';

  @override
  String get cubeSecret67 =>
      'วิธีสำหรับมือใหม่ใช้ราว 100 ท่า ส่วนนักแก้เร็วที่ใช้ CFOP เฉลี่ยแค่ราว 55 ถึง 60 ท่า';

  @override
  String get cubeSecret68 =>
      'เจสซิกา ฟริดริช เผยแพร่วิธีแก้เร็วของเธอบนอินเทอร์เน็ตตั้งแต่ปี 1997 และทุกวันนี้ก็ยังเป็นวิธีที่นิยมที่สุด';

  @override
  String get cubeSecret69 =>
      'อัลกอริทึมสองเฟสของแฮร์แบร์ต โคเซียมบา จากปี 1992 หาวิธีแก้ราว 20 ท่าให้คิวบ์ลูกไหนก็ได้ในเสี้ยววินาที';

  @override
  String get cubeSecret70 =>
      'ตัวอักษรที่ใช้เรียกท่าหมุน เช่น R, U และ F มาจากนักคณิตศาสตร์เดวิด ซิงมาสเตอร์ ในช่วงปี 1980';

  @override
  String get cubeSecret71 => 'ลายตาหมากรุกใช้แค่สามท่า: M2 E2 S2';

  @override
  String get cubeSecret72 =>
      'นักเล่นคิวบ์ตั้งชื่อสนุกๆ ให้สูตรโปรด เช่น Sune, Niklas และ T-perm';

  @override
  String get cubeSecret73 =>
      'ในการแข่งขัน คุณมีเวลา 15 วินาทีเพื่อสำรวจคิวบ์ก่อนเริ่มจับเวลา แต่ห้ามหมุน';

  @override
  String get cubeSecret74 =>
      'นาฬิกาแข่งขันเริ่มเดินเมื่อคุณยกมือออกจากแป้น และหยุดเมื่อวางมือทั้งสองข้างกลับลงไป';

  @override
  String get cubeSecret75 =>
      'ใน “ค่าเฉลี่ย 5 ครั้ง” จะตัดเวลาที่ดีที่สุดกับแย่ที่สุดออก แล้วเฉลี่ยสามครั้งที่เหลือ';

  @override
  String get cubeSecret76 =>
      'สปีดคิวบ์ส่วนใหญ่มีแม่เหล็กอยู่ข้างในตั้งแต่ราวปี 2016 ช่วยให้แต่ละชั้นเข้าที่พอดี';

  @override
  String get cubeSecret77 =>
      'ใต้ฝาชิ้นกลางทุกอันของสปีดคิวบ์มีสกรูกับสปริงซ่อนอยู่ จึงปรับให้แน่นหรือหลวมได้';

  @override
  String get cubeSecret78 =>
      'นักแก้เร็วใช้สารหล่อลื่นซิลิโคนชนิดพิเศษกับคิวบ์ เพื่อให้หมุนเร็วและลื่นขึ้น';

  @override
  String get cubeSecret79 =>
      'คิวบ์อัจฉริยะที่มีบลูทูธส่งทุกการหมุนของคุณไปยังแอปในโทรศัพท์';

  @override
  String get cubeSecret80 =>
      'นักแก้เร็วแทบไม่หมุนทั้งคิวบ์เลย แต่ใช้ “เทคนิคนิ้ว” ปัดแต่ละชั้นอย่างว่องไวแทน';

  @override
  String get cubeSecret81 =>
      'Square-1 เปลี่ยนรูปทรงไปเรื่อยๆ ตามที่คุณหมุน การแก้จึงต้องทำให้กลับเป็นทรงลูกบาศก์ก่อน';

  @override
  String get cubeSecret82 =>
      'Clock เป็นรายการแข่งทางการที่ไม่มีด้านให้หมุนเลย คุณต้องหมุนหน้าปัดและกดหมุดแทน';

  @override
  String get cubeSecret83 =>
      'พีระมิงซ์เป็นปริศนาทรงพีระมิดที่มี 933,120 รูปแบบ ไม่นับยอดแหลมที่แก้ง่ายๆ';

  @override
  String get cubeSecret84 =>
      'Mirror Blocks คือ 3×3 ที่ทุกด้านเป็นสีเดียวกัน คุณต้องแก้โดยดูรูปทรงกับขนาดของชิ้นส่วนแทน';

  @override
  String get cubeSecret85 =>
      'Void Cube คือ 3×3 ที่ไม่มีชิ้นกลางเลย มองทะลุรูในทุกด้านได้';

  @override
  String get cubeSecret86 =>
      'ใน Gear Cube แค่หมุนด้านเดียวก็ทำให้เฟืองเล็กๆ หมุนไปรอบลูก';

  @override
  String get cubeSecret87 =>
      'Floppy Cube คือ 3×3 ที่แบนเหลือชั้นเดียว จึงเหมาะเป็นของเล่นปริศนาแบบหมุนชิ้นแรก';

  @override
  String get cubeSecret88 =>
      'ในญี่ปุ่น คิวบ์จำนวนมากใช้แผนผังสีต่างออกไป โดยสีขาวอยู่ตรงข้ามสีน้ำเงินแทนสีเหลือง';

  @override
  String get cubeSecret89 =>
      'ศิลปินสร้างภาพเหมือนขนาดยักษ์จากคิวบ์หลายร้อยลูก โดยหมุนแต่ละลูกให้ด้านหนึ่งกลายเป็นไม่กี่พิกเซลของภาพ';

  @override
  String get cubeSecret90 =>
      'สถิติโลกของวงการคิวบ์หลายรายการเป็นฝีมือของวัยรุ่น';

  @override
  String get cubeSecret91 =>
      '2×2 ไม่มีชิ้นกลางเลย จะถือว่าชิ้นมุมไหนเป็นชิ้นที่อยู่กับที่ก็ได้';

  @override
  String get cubeSecret92 =>
      '3×3 มีชิ้นส่วนที่มองเห็นได้ 26 ชิ้น คือ ชิ้นมุม 8 ชิ้น ชิ้นขอบ 12 ชิ้น และชิ้นกลาง 6 ชิ้น';

  @override
  String get cubeSecret93 =>
      'ชิ้นมุมมีสติกเกอร์ 3 แผ่น ชิ้นขอบมี 2 แผ่น และชิ้นกลางมีแค่ 1 แผ่น รวมทั้งหมด 54 แผ่นใน 3×3';

  @override
  String get cubeSecret94 =>
      'คิวบ์รุ่นแรกในฮังการีชื่อ “Bűvös kocka” ซึ่งแปลว่า “คิวบ์วิเศษ” ในภาษาฮังการี';

  @override
  String get cubeSecret95 =>
      'ในปี 2020 แอร์เนอ รูบิก เขียนหนังสือชื่อ “Cubed” เล่าเรื่องราวของสิ่งประดิษฐ์ของเขา';

  @override
  String get cubeSecret96 =>
      'พีระมิงซ์ เมกามิงซ์ Square-1 และ Clock ล้วนเป็นปริศนาในการแข่งขันทางการ เคียงข้างคิวบ์ตั้งแต่ 2×2 ถึง 7×7';

  @override
  String get cubeSecret97 =>
      'ในการแข่งขันทางการ คอมพิวเตอร์เป็นผู้สร้างโจทย์สลับทุกข้อ จึงไม่มีใครซ้อมคิวบ์แบบเดียวกันล่วงหน้าได้';

  @override
  String get cubeSecret98 =>
      '3×3 มี 6 สี และแต่ละสีมีด้านตรงข้ามของตัวเองที่ไม่เคยเปลี่ยน';

  @override
  String get cubeSecret99 =>
      'นักเล่นคิวบ์เรียกเวลาที่ดีที่สุดของตัวเองว่า “PB” ย่อมาจาก personal best';

  @override
  String get cubeSecret100 =>
      'คุณเริ่มแก้คิวบ์จากด้านไหนก็ได้ เพราะสีของชิ้นกลางจะบอกเสมอว่าแต่ละชิ้นต้องอยู่ตรงไหน';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count จาก $total';
  }

  @override
  String get coachMessyBottom => 'ด้านล่างดูยุ่ง — ทำต่อไป มันจะเข้าที่เอง!';

  @override
  String get coachYellowDone => 'ด้านเหลืองเสร็จแล้ว!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'แก้จริงครั้งที่ $number จาก $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'แตะดาวหลังแก้จริงแต่ละครั้ง: $count/$total';
  }

  @override
  String get challengeAllDone => 'ครบ 5 ครั้งแล้ว! คุณคือนักเล่นคิวบ์ตัวจริง!';

  @override
  String get holdFlipYellowTitle => 'พลิกสีเหลืองขึ้นด้านบน';

  @override
  String get holdFlipYellowBody =>
      'หมุนทั้งคิวบ์ให้ชิ้นกลางสีเหลืองอยู่บนและสีขาวอยู่ล่าง ถือแบบนี้ไปตลอดการแก้ เหมือนในอะคาเดมี';

  @override
  String get cubeSecretsDiscoveredTitle => 'ความลับที่ค้นพบแล้ว';

  @override
  String get stepTwoFlip => 'พลิกคิวบ์กลับ';

  @override
  String get stepTwoFlipBody =>
      'ด้านขาวเสร็จแล้ว! พลิกคิวบ์กลับ: สีขาวอยู่ล่าง สีเหลืองอยู่บน ทีนี้นับชิ้นมุมที่สีเหลืองหันขึ้น: ไม่มีเลย หนึ่ง หรือสองชิ้น ต่อไปเป็นท่าสนุกๆ ท่าเดียวที่ทำให้เหลืองครบทุกชิ้น';

  @override
  String get stepCornersRight => 'สีขาวหันขวา';

  @override
  String get stepMiddleWrongSlot => 'ชิ้นขอบอยู่ผิดช่อง';

  @override
  String get stepMiddleWrongSlotBody =>
      'ชิ้นขอบที่ไม่มีสีเหลืองอาจไปอยู่ในช่องของชิ้นอื่น ส่งชิ้นขอบบนชิ้นไหนก็ได้ลงช่องนั้นเพื่อดันมันออกขึ้นชั้นบน แล้วจัดให้ตรงและใส่ในที่ของมัน';

  @override
  String get stepTwistThree => 'ชิ้นมุมบิดสามชิ้น';

  @override
  String get stepTwistAll => 'บิดครบทั้งสี่ชิ้น';

  @override
  String get stepF2lWhiteUp => 'สีขาวหันขึ้น';

  @override
  String get stepF2lWhiteUpBody =>
      'ชิ้นมุมที่สีขาวหันขึ้นยังใส่ไม่ได้ ยกช่องขึ้น หมุนชั้นบนสองครั้ง แล้ววางช่องกลับ: ตอนนี้สีขาวหันออกข้าง ชิ้นมุมกับชิ้นขอบเข้าคู่กันแล้ว จากนั้นใส่ทั้งคู่ลงไป';

  @override
  String get stepF2lSplit => 'ชิ้นมุมกับชิ้นขอบแยกกัน';

  @override
  String get stepF2lSplitBody =>
      'ถ้าชิ้นมุมกับชิ้นขอบของมันอยู่แยกกันบนชั้นบน ให้รวมกันก่อนใส่ ใช้ช่องที่ว่าง: ยกขึ้น หมุนชั้นบนให้สองชิ้นมาเจอกัน แล้ววางกลับ เมื่ออยู่ติดกันเป็นคู่แล้วค่อยใส่';

  @override
  String get stepF2lStuck => 'ชิ้นส่วนติดอยู่ในช่อง';

  @override
  String get stepF2lStuckBody =>
      'ชิ้นมุมหรือชิ้นขอบที่ติดอยู่ในช่อง หรือจับคู่กับชิ้นผิด ต้องเอาออกก่อน ยกขึ้นชั้นบนด้วยท่าใส่สั้นๆ แล้วจับคู่และใส่เหมือนคู่อื่น';

  @override
  String get stepOllNoneUp => 'ไม่มีชิ้นมุมเหลืองหันขึ้น';

  @override
  String get stepOllNoneUpBody =>
      'ไม่มีชิ้นมุมไหนที่สีเหลืองอยู่ด้านบนเลยใช่ไหม หมุนชั้นบนจนชิ้นมุมหน้าซ้ายหันสีเหลืองไปทางซ้าย แล้วทำ Sune นับใหม่และถือให้พร้อมสำหรับ Sune ถัดไป: ถ้ามีสีเหลืองหันขึ้นชิ้นเดียว ให้อยู่หน้าซ้าย';

  @override
  String get stepOllTwoUp => 'ชิ้นมุมเหลืองหันขึ้นสองชิ้น';

  @override
  String get stepOllTwoUpBody =>
      'มีชิ้นมุมสองชิ้นที่สีเหลืองอยู่ด้านบนใช่ไหม หมุนชั้นบนจนชิ้นมุมหน้าซ้ายหันสีเหลืองมาหาคุณ แล้วทำ Sune นับใหม่แล้วทำซ้ำ ไม่เกินสาม Sune';

  @override
  String get stepPllDiagonal => 'ไม่มีไฟหน้า';

  @override
  String get stepPllDiagonalBody =>
      'ถ้าไม่มีไฟหน้าเลยสักด้าน แปลว่าชิ้นมุมที่ทแยงกันสองชิ้นต้องสลับที่กัน: ทำ Y-perm จากด้านไหนก็ได้ แล้วตรวจชิ้นขอบ: ถ้ายังไม่เสร็จให้จบด้วย U-perm';

  @override
  String get stepPllUTwice => 'ชิ้นขอบวนผิดทาง';

  @override
  String get stepPllNoEdge => 'ไม่มีชิ้นขอบไหนตรง';

  @override
  String get stepBigCenterBar => 'ทำชิ้นกลางหนึ่งด้าน';

  @override
  String get stepBigCenterBarBody =>
      'รวมชิ้นกลางสีเดียวกันสองชิ้นเป็นแถบ เลื่อนไปยังด้านของมันด้วยชั้นใน หมุนด้านบน แล้วเลื่อนกลับ ทำหนึ่งด้าน ต่อด้วยด้านตรงข้าม แล้วค่อยทำอีกสี่ด้านรอบๆ';

  @override
  String get stepLastTwoCenters => 'ชิ้นกลางสองด้านสุดท้าย';

  @override
  String get stepLastTwoCentersBody =>
      'เมื่อเหลือชิ้นกลางแค่สองด้าน ให้สลับที่กันทีละแถบ: เลื่อนแถบขึ้นด้วยชั้นใน หมุนด้านบนครึ่งรอบ แล้วเลื่อนกลับ อีกสี่ด้านจะยังเรียบร้อย';

  @override
  String get stepEdgeFlipped => 'ปีกพลิกอยู่';

  @override
  String get stepEdgeFlippedBody =>
      'บางครั้งปีกที่เข้าคู่กันพลิกอยู่ สีจึงหันผิดทางและรวมกันไม่ได้ พลิกชิ้นขอบนั้นอยู่กับที่ก่อนด้วย “ท่าพลิกปีก” แล้วจับคู่ตามปกติ: ชั้นใน สลับเข้ามา ชั้นในกลับ';

  @override
  String get stepParityCorners => 'ชิ้นมุมสลับที่กันสองชิ้น';

  @override
  String get stepParityCornersBody =>
      'มีแค่ชิ้นมุมบนสองชิ้นที่ดูเหมือนสลับที่กันใช่ไหม นั่นก็แพริตี PLL เหมือนกัน ให้อยู่ด้านหน้า ทำท่าซ่อมขอบสลับที่ หมุนชั้นบนให้ทั้งสองไปอยู่ทางขวา แล้วจบด้วย T-perm';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'ชิ้นขอบสี$pieceอยู่ผิดช่องในชั้นกลาง ส่งชิ้นขอบบนชิ้นไหนก็ได้ลงช่องนั้นเพื่อดันมันออก แล้วจัดให้ตรงและใส่ระหว่างสี$aกับสี$b';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'ไม่มีชิ้นมุมเหลืองหันขึ้น หมุนชั้นบนให้ชิ้นมุมหน้าซ้ายมีสีเหลืองอยู่ทางซ้าย หันสี$frontเข้าหาตัว แล้วใช้ Sune';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'มีชิ้นมุมเหลืองหันขึ้นสองชิ้น หมุนชั้นบนให้ชิ้นมุมหน้าซ้ายหันสีเหลืองมาหาคุณ หันสี$frontเข้าหาตัว แล้วใช้ Sune';
  }

  @override
  String get cuePllEdgesAgain =>
      'ชิ้นขอบสามชิ้นวนไปผิดทาง ให้ด้านที่เสร็จแล้วอยู่ด้านหลัง แล้วใช้ U-perm อีกหนึ่งครั้ง';

  @override
  String cueEdgeFlipped(String piece) {
    return 'ปีกสี$pieceพลิกอยู่และยังจับคู่ไม่ได้ พลิกชิ้นขอบอยู่กับที่ด้วย “ท่าพลิกปีก” แล้วจับคู่: ชั้นใน สลับเข้ามา ชั้นในกลับ';
  }

  @override
  String get cueParityCorners =>
      'แพริตี PLL แฝงตัวมา: ดูเหมือนสลับที่กันแค่ชิ้นมุมสองชิ้น ให้อยู่ด้านหน้า ใช้ท่าซ่อมขอบสลับที่ แล้วหมุนชั้นบนและจบด้วย T-perm';

  @override
  String capMiddlePopWrong(String piece) {
    return 'ชิ้นขอบสี$pieceอยู่ผิดช่อง ส่งชิ้นขอบบนชิ้นไหนก็ได้ลงไปดันมันออก';
  }

  @override
  String get chunkEdgeFlip => 'ท่าพลิกปีก';

  @override
  String get holdPillHint => 'แตะเพื่อหมุนคิวบ์ 3D กลับมาที่มุมมองนี้';

  @override
  String get algorithmPractice => 'ฝึกสูตรนี้';

  @override
  String get algorithmPracticeAgain => 'ฝึกอีกครั้ง';

  @override
  String lessonExampleDone(int index) {
    return 'จบตัวอย่างที่ $index แล้ว — เก่งมาก!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'จบแบบฝึกที่ $index แล้ว — เป๊ะเลย!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'ยกชิ้นมุมหน้าขวาออกแล้ววางกลับ: ท่าสี่จังหวะที่เป็นพื้นฐานของสูตรส่วนใหญ่';

  @override
  String get algoPurposeRightTrigger =>
      'นำชิ้นมุมที่อยู่เหนือช่องหน้าขวาลงไปชั้นล่าง ทำซ้ำจนมันเข้าที่';

  @override
  String get algoPurposeLeftTrigger =>
      'นำชิ้นมุมที่อยู่เหนือช่องหน้าซ้ายลงไปชั้นล่าง ทำซ้ำจนมันเข้าที่';

  @override
  String get algoPurposeDownTrigger =>
      'บิดชิ้นมุมบนหน้าขวาอยู่กับที่ ทำซ้ำจนสีเหลืองหันขึ้น';

  @override
  String get algoPurposeEdgeRight => 'ใส่ชิ้นขอบบนด้านหน้าลงช่องขวาของชั้นกลาง';

  @override
  String get algoPurposeEdgeLeft => 'ใส่ชิ้นขอบบนด้านหน้าลงช่องซ้ายของชั้นกลาง';

  @override
  String get algoPurposeYellowCross =>
      'พลิกชิ้นขอบบนเพื่อเปลี่ยนจุด รูป L หรือเส้นตรงสีเหลืองให้เป็นกากบาทเหลือง';

  @override
  String get algoPurposeSune =>
      'บิดชิ้นมุมบนสามชิ้นพร้อมกันเพื่อทำด้านบนสีเหลืองให้เสร็จ โดยไม่ทำให้ชั้นล่างๆ เสีย';

  @override
  String get algoPurposeEdgeSwap =>
      'สลับที่ชิ้นขอบบนด้านหน้ากับด้านซ้าย ส่วนที่เหลือของกากบาทเหลืองอยู่ที่เดิม';

  @override
  String get algoPurposeCornerCycle =>
      'วนชิ้นมุมบนสามชิ้นเป็นวง ส่วนชิ้นมุมหน้าขวาอยู่ที่เดิม';

  @override
  String get algoPurposeTPerm =>
      'สลับที่ชิ้นมุมบนที่ติดกันสองชิ้น (และชิ้นขอบบนสองชิ้น) โดยไม่กระทบชั้นล่างๆ';

  @override
  String get algoPurposeTPermTwo =>
      'สลับที่ชิ้นมุมบนที่ติดกันสองชิ้นโดยไม่กระทบชั้นล่าง';

  @override
  String get algoPurposeYPerm =>
      'สลับที่ชิ้นมุมบนที่ทแยงกันสองชิ้น (และชิ้นขอบบนสองชิ้น) โดยไม่กระทบชั้นล่างๆ';

  @override
  String get algoPurposeYPermTwo =>
      'สลับที่ชิ้นมุมบนที่ทแยงกันสองชิ้นโดยไม่กระทบชั้นล่าง';

  @override
  String get algoPurposeUPerm =>
      'วนชิ้นขอบบนสามชิ้น โดยชิ้นมุมทั้งสี่อยู่ที่เดิม';

  @override
  String get algoPurposeCenterBar =>
      'เลื่อนแถบชิ้นกลางจากด้านบนเข้าสู่ชิ้นกลางด้านหน้า แล้วหมุนชั้นในกลับที่';

  @override
  String get algoPurposeCenterCycle =>
      'วนชิ้นกลางสามชิ้นเพื่อพาชิ้นที่ขาดเข้ามา โดยไม่ทำให้ชิ้นกลางที่เสร็จแล้วเสีย';

  @override
  String get algoPurposeEdgePair =>
      'รวมชิ้นขอบที่ตรงกันสองชิ้นเป็นขอบเดียวแล้วเก็บไว้ โดยชิ้นกลางยังครบ';

  @override
  String get algoPurposeEdgeLast =>
      'จับคู่ชิ้นขอบสองขอบสุดท้ายพร้อมกัน โดยชิ้นกลางยังเรียบร้อย';

  @override
  String get algoPurposeEdgeFlip =>
      'พลิกชิ้นขอบหน้าขวาอยู่กับที่เพื่อให้ชิ้นส่วนของมันจับคู่กันได้';

  @override
  String get algoPurposeOllParity =>
      'พลิกชิ้นขอบบนเพียงชิ้นเดียว กรณีที่ 3×3 ไม่มีวันเจอ (แพริตี OLL)';

  @override
  String get algoPurposeFiveParity =>
      'แก้ชิ้นขอบสุดท้ายของ 5×5 ที่จับคู่ไม่ได้ ด้วยการสลับที่ชิ้นนอกสองชิ้นของมัน';

  @override
  String get algoPurposePllParity =>
      'สลับที่ชิ้นขอบบนด้านหน้ากับด้านหลัง การสลับที่ที่ 3×3 ไม่มีวันทำได้ (แพริตี PLL)';
}
