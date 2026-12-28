// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      '2×2 سے 6×6 تک ہر کیوب کو اسکین کریں، حل کریں اور اس میں مہارت پائیں۔';

  @override
  String get chooseCubeSize => 'اپنا کیوب چنیں';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'نوآموز';

  @override
  String get cubeLevel3 => 'کلاسک';

  @override
  String get cubeLevel4 => 'ایڈوانسڈ';

  @override
  String get cubeLevel5 => 'ماہر';

  @override
  String get cubeLevel6 => 'استاد';

  @override
  String get carouselPrevious => 'پچھلا کیوب';

  @override
  String get carouselNext => 'اگلا کیوب';

  @override
  String get chooseMode => 'آپ کیا کرنا چاہتے ہیں؟';

  @override
  String get modePlayground => '3D میدان';

  @override
  String get modePlaygroundDesc =>
      '3D میں تہیں گھمائیں، کیوب بکھیریں اور چالیں دوبارہ دیکھیں۔';

  @override
  String get modeScanSolve => 'اسکین اور حل';

  @override
  String get modeScanSolveDesc => 'کیمرے سے اپنا کیوب اسکین کریں اور حل پائیں۔';

  @override
  String get modeAcademy => 'اکیڈمی';

  @override
  String get modeAcademyDesc => 'انٹرایکٹو اسباق سے قدم بہ قدم سیکھیں۔';

  @override
  String get language => 'زبان';

  @override
  String get languageSearch => 'زبانیں تلاش کریں';

  @override
  String get languageNoResults => 'آپ کی تلاش سے کوئی زبان نہیں ملی۔';

  @override
  String playgroundTitle(int size) {
    return '$size×$size میدان';
  }

  @override
  String get scramble => 'بکھیریں';

  @override
  String get reset => 'ری سیٹ';

  @override
  String get undo => 'واپس';

  @override
  String get speed => 'رفتار';

  @override
  String get xray => 'ایکسرے: کیوب کے آر پار دیکھیں';

  @override
  String get prime => 'پرائم';

  @override
  String get wide => 'چوڑی';

  @override
  String layer(int index) {
    return 'تہہ $index';
  }

  @override
  String get cubeRotations => 'کیوب گھمانا';

  @override
  String get play => 'چلائیں';

  @override
  String get pause => 'روکیں';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count چالیں',
      one: '1 چال',
      zero: 'کوئی چال نہیں',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'حل شدہ';

  @override
  String get scrambled => 'بکھرا ہوا';

  @override
  String get orbitHint =>
      'قطار گھمانے کے لیے اسے گھسیٹیں · چاروں طرف دیکھنے کے لیے پس منظر گھسیٹیں';

  @override
  String get notationPad => 'چالوں کے بٹن';

  @override
  String get solve => 'حل کریں';

  @override
  String get solving => 'حل ہو رہا ہے…';

  @override
  String get solveFast => 'تیز حل';

  @override
  String get solveLearn => 'قدم بہ قدم سیکھیں';

  @override
  String get solveModeGuided => 'رہنمائی کے ساتھ (3 تہیں)';

  @override
  String get solveModeFast => 'تیز (بہترین)';

  @override
  String solveUnavailable(int size) {
    return '$size×$size کا حل آئندہ اپ ڈیٹ میں آئے گا۔';
  }

  @override
  String get solveAlreadySolved => 'کیوب پہلے ہی حل شدہ ہے۔';

  @override
  String solveFailed(String reason) {
    return 'یہ کیوب حل نہیں ہو سکتا ($reason)۔';
  }

  @override
  String get solveEngineMissing => 'حل کرنے کا انجن اس ڈیوائس پر دستیاب نہیں۔';

  @override
  String get solveComplete => 'حل ہو گیا! بہت خوب۔';

  @override
  String solveSummary(int count) {
    return '$count چالیں';
  }

  @override
  String get nextMove => 'اگلی چال';

  @override
  String get previousMove => 'پچھلی چال';

  @override
  String get halfTurnHalfway =>
      'زبردست، آدھا ہو گیا! دوہرے گھماؤ (⁦180°⁩) کے لیے ایک بار اور گھمائیں۔';

  @override
  String get wideTurnInner =>
      'زبردست! اب چوڑا گھماؤ مکمل کرنے کے لیے ساتھ والی اندرونی تہہ سوائپ کریں۔';

  @override
  String get wideTurnOuter =>
      'زبردست! اب چوڑا گھماؤ مکمل کرنے کے لیے ساتھ والی بیرونی تہہ سوائپ کریں۔';

  @override
  String get wideTurnMore =>
      'زبردست! چوڑا گھماؤ مکمل کرنے کے لیے تیر کے مطابق ایک ایک کر کے تہیں سوائپ کرتے رہیں۔';

  @override
  String get guideSwipeHint =>
      'تیر کے نیچے والی تہہ کو اس کی سمت میں سوائپ کریں، یا ”آگے“ دبائیں۔';

  @override
  String get guideRotateHint => 'پورا کیوب تیر کے مطابق گھمائیں: ”آگے“ دبائیں۔';

  @override
  String get guideWrongMove =>
      'یہ والا گھماؤ نہیں، کوئی بات نہیں! نمایاں تیر کے پیچھے چلیں۔';

  @override
  String get guideExit => 'رہنمائی بند کریں';

  @override
  String get colorWhite => 'سفید';

  @override
  String get colorYellow => 'زرد';

  @override
  String get colorGreen => 'سبز';

  @override
  String get colorBlue => 'نیلا';

  @override
  String get colorRed => 'سرخ';

  @override
  String get colorOrange => 'نارنجی';

  @override
  String get phaseOptimal2x2 => 'بہترین حل';

  @override
  String get phaseKociemba1 => 'مرحلہ 1 · ٹکڑوں کا رخ درست کریں';

  @override
  String get phaseKociemba2 => 'مرحلہ 2 · کیوب مکمل کریں';

  @override
  String get phaseLblCross => 'سفید کراس';

  @override
  String get phaseLblCorners => 'پہلی تہہ کے کونے';

  @override
  String get phaseLblMiddle => 'درمیانی تہہ کے کنارے';

  @override
  String get phaseLblYellowCross => 'زرد کراس';

  @override
  String get phaseLblYellowEdges => 'زرد کراس کے کنارے ملائیں';

  @override
  String get phaseLblYellowCorners => 'زرد کونے اپنی جگہ لائیں';

  @override
  String get phaseLblYellowCornersOrient => 'زرد کونے سیدھے کریں';

  @override
  String get crownFirst => 'پہلی تہہ';

  @override
  String get crownSecond => 'دوسری تہہ';

  @override
  String get crownThird => 'تیسری تہہ';

  @override
  String get crownFirstGoal => 'سفید رخ اور پہلی تہہ';

  @override
  String get crownSecondGoal => 'درمیانی تہہ';

  @override
  String get crownThirdGoal => 'زرد رخ اور آخری تہہ';

  @override
  String get subStepGoal11 =>
      'سفید کراس بنائیں جس میں ہر سفید کنارہ اپنے ساتھ والے مرکز کے رنگ سے بھی ملتا ہو۔';

  @override
  String get subStepGoal12 =>
      'سفید رخ اور پوری پہلی تہہ مکمل کرنے کے لیے 4 سفید کونے ان کے خانوں میں ڈالیں۔';

  @override
  String get subStepGoal21 =>
      'پہلی تہہ کو چھیڑے بغیر درمیانی تہہ کے 4 کنارے ڈالیں۔';

  @override
  String get subStepGoal31 => 'آخری تہہ پر زرد کراس بنائیں۔';

  @override
  String get subStepGoal32 =>
      'زرد کراس کے کنارے آپس میں بدلیں یہاں تک کہ ہر ایک اپنے پہلو کے مرکز سے مل جائے۔';

  @override
  String get subStepGoal33 =>
      '4 زرد کونے ان کی درست جگہوں پر لائیں، چاہے وہ ابھی مڑے ہوئے ہوں۔';

  @override
  String get subStepGoal34 =>
      'ہر زرد کونے کو اس کی جگہ پر موڑیں یہاں تک کہ سب اسٹیکر مل جائیں اور کیوب حل ہو جائے۔';

  @override
  String get explainOptimal2x2 =>
      'سب سے چھوٹا ممکن حل، جو 2×2 کی ہر حالت چھان کر ڈھونڈا گیا۔';

  @override
  String get explainKociemba1 =>
      'ہر ٹکڑے کا رخ درست کریں اور درمیانی تہہ کے کنارے درمیانی تہہ میں جمع کریں۔';

  @override
  String get explainKociemba2 =>
      'صرف ⁦U⁩، ⁦D⁩ اور آدھے گھماؤ سے مکمل کریں، جو اس رخ کو برقرار رکھتے ہیں۔';

  @override
  String get explainLblOrient =>
      'پورا کیوب گھمائیں تاکہ سفید مرکز نیچے کی طرف ہو۔';

  @override
  String explainLblCrossEdge(String piece) {
    return '”$piece“ کنارے کو سفید مرکز کے ساتھ نیچے لائیں، اس طرح کہ پہلو کا رنگ بھی ملے۔';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'ڈیزی: ”$piece“ کنارے کو پنکھڑی کی طرح زرد مرکز کے گرد اوپر لائیں، سفید اوپر کی طرف۔';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'اوپر کی تہہ گھمائیں یہاں تک کہ ”$piece“ پنکھڑی اپنے پہلو کے رنگ والے مرکز کے عین اوپر آ جائے۔';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'اس رخ کو دو بار (⁦180°⁩) گھمائیں تاکہ ”$piece“ کنارہ سفید مرکز تک اتر جائے: سفید کراس کا ایک اور بازو تیار۔';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return '”$piece“ کونا غلط جگہ پھنسا ہے۔ اسے ⁦R U R\' U\'⁩ سے اوپر لائیں۔';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'اوپر کی تہہ گھمائیں یہاں تک کہ ”$piece“ کونا اپنے خانے کے اوپر آ جائے۔';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return '⁦R U R\' U\'⁩ دہرائیں یہاں تک کہ ”$piece“ کونا اپنی جگہ بیٹھ جائے۔';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return '”$piece“ کنارہ درمیانی تہہ میں ہے مگر غلط ہے۔ اسے نکال کر اوپر لائیں۔';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'اوپر کی تہہ گھمائیں تاکہ ”$piece“ کنارے کے پہلو کا رنگ اپنے مرکز سے مل جائے۔';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return '”$piece“ کنارہ دائیں طرف ڈالیں: ⁦U R U\' R\' U\' F\' U F⁩';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return '”$piece“ کنارہ بائیں طرف ڈالیں: ⁦U\' L\' U L U F U\' F\'⁩';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'اگلے الگورتھم کے لیے زرد شکل کو درست رکھنے کو اوپر کی تہہ گھمائیں۔';

  @override
  String get explainLblYellowCrossAlg =>
      '⁦F R U R\' U\' F\'⁩ سے زرد کراس بنائیں۔';

  @override
  String get explainLblYellowEdgesAlign =>
      'زرد کنارے ان کے مراکز سے ملانے کے لیے اوپر کی تہہ گھمائیں۔';

  @override
  String get explainLblYellowEdgesAlg =>
      '⁦R U R\' U R U2 R\' U⁩ سے زرد کنارے آپس میں بدلیں۔';

  @override
  String get explainLblYellowCornersAlg =>
      '⁦U R U\' L\' U R\' U\' L⁩ سے زرد کونے گھما کر ان کی جگہوں پر لائیں۔';

  @override
  String get explainLblNextCorner =>
      'اگلا نامکمل زرد کونا سامنے دائیں لانے کے لیے اوپر کی تہہ گھمائیں۔';

  @override
  String get explainLblCornerTwist =>
      '⁦R\' D\' R D⁩ دہرائیں یہاں تک کہ زرد اوپر ہو جائے۔ نچلا حصہ آخر میں خود ٹھیک ہو جاتا ہے۔';

  @override
  String get explainLblFinalAlign =>
      'کیوب مکمل کرنے کے لیے اوپر کی تہہ گھمائیں۔';

  @override
  String scanTitle(int size) {
    return '$size×$size اسکین کریں';
  }

  @override
  String get scanManualInput => 'رنگ ہاتھ سے درج کریں';

  @override
  String get scanUseCamera => 'کیمرے سے اسکین کریں';

  @override
  String scanFaceProgress(int current, int total) {
    return 'رخ $current، کل $total';
  }

  @override
  String get faceUp => 'اوپر کا رخ';

  @override
  String get faceRight => 'دایاں رخ';

  @override
  String get faceFront => 'سامنے کا رخ';

  @override
  String get faceDown => 'نیچے کا رخ';

  @override
  String get faceLeft => 'بایاں رخ';

  @override
  String get faceBack => 'پیچھے کا رخ';

  @override
  String get scanHintFront =>
      'کیوب کا کوئی بھی رخ اپنی طرف رکھیں۔ یہی آپ کا سامنے کا رخ ہے: اسکین کے دوران اوپر وہی رخ رہے۔';

  @override
  String get scanHintRight =>
      'سامنے سے شروع کر کے پورا کیوب ایک بار بائیں گھمائیں تاکہ دایاں رخ آپ کی طرف ہو۔';

  @override
  String get scanHintBack =>
      'سامنے سے شروع کر کے پورا کیوب دو بار بائیں گھمائیں۔';

  @override
  String get scanHintLeft =>
      'سامنے سے شروع کر کے پورا کیوب ایک بار دائیں گھمائیں۔';

  @override
  String get scanHintUp =>
      'سامنے سے شروع کر کے اوپر والا حصہ اپنی طرف جھکائیں تاکہ وہ کیمرے کی طرف ہو۔';

  @override
  String get scanHintDown =>
      'سامنے سے شروع کر کے نیچے والا حصہ اپنی طرف جھکائیں تاکہ وہ کیمرے کی طرف ہو۔';

  @override
  String get scanAlignHint => 'پورا رخ دکھائیں، تصویر خود بخود لی جائے گی';

  @override
  String get scanCapture => 'رخ کی تصویر لیں';

  @override
  String get scanGlareTip =>
      'چمک آ رہی ہے: کیوب کو تھوڑا جھکائیں، یا اوپر کی روشنی روکنے کے لیے فون اس کے اوپر رکھیں۔';

  @override
  String get scanDimTip => 'روشنی کم ہے: زیادہ روشن جگہ جائیں یا ٹارچ جلائیں۔';

  @override
  String get scanTorch => 'ٹارچ';

  @override
  String get scanGuideLabel =>
      'اسکین گائیڈ: اسکین شدہ رخ رنگین ہیں۔ دوبارہ اسکین کرنے کے لیے اسکین شدہ رخ دبائیں۔';

  @override
  String get scanTapToRescan => 'دوبارہ اسکین کرنے کے لیے اسکین شدہ رخ دبائیں۔';

  @override
  String get scanCameraMissing => 'اس ڈیوائس پر کوئی کیمرا نہیں ملا۔';

  @override
  String get scanCameraDenied =>
      'کیمرے کی اجازت نہیں ملی۔ آپ پھر بھی رنگ ہاتھ سے درج کر سکتے ہیں۔';

  @override
  String get scanCameraFailed => 'کیمرا شروع نہیں ہو سکا۔';

  @override
  String get scanAllGood => 'سب اسٹیکر درست لگ رہے ہیں۔';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اسٹیکر غلط لگ رہے ہیں',
      one: '1 اسٹیکر غلط لگ رہا ہے',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'کچھ ٹھیک نہیں بیٹھ رہا';

  @override
  String scanIssueColors(int count) {
    return 'ہر رنگ ٹھیک $count بار آنا چاہیے۔';
  }

  @override
  String get scanIssueCenters => 'دو مراکز کا رنگ ایک ہی ہے۔';

  @override
  String get scanIssuePieces =>
      'جھلملاتے اسٹیکر دیکھیں: ان کے رنگ آپس میں نہیں ملتے۔';

  @override
  String get scanIssueTwist =>
      'جھلملاتے اسٹیکر دیکھیں: ایک کونا مڑا ہوا لگتا ہے۔';

  @override
  String get scanIssueFlip => 'جھلملاتے اسٹیکر دیکھیں: ایک کنارہ الٹا لگتا ہے۔';

  @override
  String get scanIssueParity =>
      'جھلملاتے اسٹیکر دیکھیں: دو ٹکڑے آپس میں بدلے ہوئے لگتے ہیں۔';

  @override
  String get scanIssueUnavailable => 'رنگوں کی جانچ اس ڈیوائس پر دستیاب نہیں۔';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اسٹیکر پڑھنا مشکل تھا: ان پر ایک نظر ڈال لیں۔',
      one: '1 اسٹیکر پڑھنا مشکل تھا: اس پر ایک نظر ڈال لیں۔',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'رنگ بدلنے کے لیے اسٹیکر دبائیں · رنگوں کی فہرست کے لیے دبا کر رکھیں';

  @override
  String get scanRescanFace => 'ایک رخ دوبارہ اسکین کریں';

  @override
  String get scanCancelRescan => 'رنگوں پر واپس';

  @override
  String get scanPaletteTitle => 'رنگ چنیں';

  @override
  String get scanOpen3d => '3D میں کھولیں';

  @override
  String get scanRestart => 'نئے سرے سے شروع کریں';

  @override
  String get modeTimer => 'اسپیڈ ٹائمر';

  @override
  String get modeTimerDesc => 'اسکریمبل، معائنہ، اوسط اور ذاتی بہترین۔';

  @override
  String get modeDaily => 'روزانہ چیلنج';

  @override
  String get modeDailyDesc => 'ہر دن نیا اسکریمبل۔ اپنا سلسلہ جاری رکھیں۔';

  @override
  String get modePatterns => 'پیٹرن لائبریری';

  @override
  String get modePatternsDesc => 'شطرنجی پیٹرن، سپرفلپ اور بہت کچھ، 3D میں۔';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن کا سلسلہ',
      one: '1 دن کا سلسلہ',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'اکیڈمی';

  @override
  String academyProgress(int done, int total) {
    return '$total میں سے $done اسباق مکمل';
  }

  @override
  String get lessonAdvanced => 'ایڈوانسڈ';

  @override
  String get lessonNext => 'آگے';

  @override
  String get lessonPrevious => 'پیچھے';

  @override
  String get lessonFinish => 'سبق ختم کریں';

  @override
  String get lessonComplete => 'سبق مکمل!';

  @override
  String get lessonNextLesson => 'اگلا سبق';

  @override
  String get lessonBackToAcademy => 'اکیڈمی پر واپس';

  @override
  String get lessonTryIt =>
      'آپ کی باری: تیر والی تہہ سوائپ کریں، یا ”آگے“ دبائیں۔';

  @override
  String get lessonLookAround =>
      'کیوب کو ہر طرف سے دیکھنے کے لیے پس منظر گھسیٹیں۔';

  @override
  String holdPrompt(String top, String front) {
    return 'کیوب یوں پکڑیں کہ ”$top“ مرکز اوپر ہو اور ”$front“ مرکز آپ کی طرف ہو۔';
  }

  @override
  String get trackBeginner => 'نوآموزوں کا 3×3: تہہ بہ تہہ';

  @override
  String get trackCfop => '⁦CFOP⁩ کا تعارف';

  @override
  String get trackTwoByTwo => 'نوآموزوں کا 2×2';

  @override
  String get trackBigCubes => 'بڑے کیوب: ریڈکشن اور پیریٹی';

  @override
  String moveSentence(String layer, String direction) {
    return '$layer کو $direction گھمائیں';
  }

  @override
  String get moveFaceR => 'دائیں رخ';

  @override
  String get moveFaceL => 'بائیں رخ';

  @override
  String get moveFaceU => 'اوپر کے رخ';

  @override
  String get moveFaceD => 'نیچے کے رخ';

  @override
  String get moveFaceF => 'سامنے کے رخ';

  @override
  String get moveFaceB => 'پیچھے کے رخ';

  @override
  String moveLayerInner(int depth, String face) {
    return '$face سے گنتے ہوئے تہہ $depth';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth تہیں گہرائی تک)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return '$face سے گنتے ہوئے تہیں ⁦$near–$far⁩';
  }

  @override
  String get moveLayerMiddle => 'درمیانی تہہ';

  @override
  String get moveDirUp => 'اوپر کی طرف';

  @override
  String get moveDirDown => 'نیچے کی طرف';

  @override
  String get moveDirLeft => 'بائیں طرف';

  @override
  String get moveDirRight => 'دائیں طرف';

  @override
  String get moveDirClockwise => 'گھڑی کی سمت';

  @override
  String get moveDirCounter => 'گھڑی کی الٹی سمت';

  @override
  String get moveDirBackClockwise => 'پیچھے سے دیکھنے پر گھڑی کی سمت';

  @override
  String get moveDirBackCounter => 'پیچھے سے دیکھنے پر گھڑی کی الٹی سمت';

  @override
  String get moveDirHalf => 'آدھا چکر (دو بار)';

  @override
  String get moveRotateX => 'پورا کیوب جھکائیں: سامنے کا رخ اوپر چلا جائے';

  @override
  String get moveRotateXPrime => 'پورا کیوب جھکائیں: سامنے کا رخ نیچے چلا جائے';

  @override
  String get moveRotateX2 => 'پورا کیوب پلٹیں: سامنے کا رخ پیچھے چلا جائے';

  @override
  String get moveRotateY => 'پورا کیوب گھمائیں: سامنے کا رخ بائیں چلا جائے';

  @override
  String get moveRotateYPrime =>
      'پورا کیوب گھمائیں: سامنے کا رخ دائیں چلا جائے';

  @override
  String get moveRotateY2 =>
      'پورا کیوب آدھا چکر گھمائیں: پیچھے کا رخ سامنے آ جائے';

  @override
  String get moveRotateZ =>
      'پورا کیوب گھڑی کی سمت لڑھکائیں: اوپر کا رخ دائیں چلا جائے';

  @override
  String get moveRotateZPrime =>
      'پورا کیوب گھڑی کی الٹی سمت لڑھکائیں: اوپر کا رخ بائیں چلا جائے';

  @override
  String get moveRotateZ2 => 'پورا کیوب الٹا کریں: اوپر کا رخ نیچے چلا جائے';

  @override
  String get phaseReductionCenters => 'مراکز';

  @override
  String get phaseReductionEdges => 'کناروں کے جوڑے بنائیں';

  @override
  String get phaseReductionEdgeParity => 'کناروں کی پیریٹی';

  @override
  String get phaseReductionOllParity => '⁦OLL⁩ پیریٹی';

  @override
  String get phaseReductionPllParity => '⁦PLL⁩ پیریٹی';

  @override
  String get explainReductionCenterBlock =>
      'اندرونی تہہ کے گھماؤ جو کئی مرکزی ٹکڑے ایک ساتھ ان کی جگہ پہنچا دیتے ہیں۔';

  @override
  String explainReductionCenterCycle(String piece) {
    return '”$piece“ مرکزی ٹکڑے کو تین ٹکڑوں کے چکر سے اس کے رخ پر لائیں، جو مکمل مراکز کو نہیں چھیڑتا۔';
  }

  @override
  String get explainReductionParityCenters =>
      'پیریٹی والے گھماؤ سے ہلے ہوئے مراکز دوبارہ بنائیں۔';

  @override
  String explainReductionEdgeCycle(String piece) {
    return '”$piece“ کنارے کے ٹکڑوں کو تین ٹکڑوں کے چکر سے جوڑیں؛ مراکز حل شدہ رہتے ہیں۔';
  }

  @override
  String get explainReductionEdgeParity =>
      'آخری کناروں کے جوڑے صرف تین ٹکڑوں کے چکر سے نہیں بن سکتے (کناروں کی پیریٹی)۔ اندرونی تہہ کا ایک گھماؤ اسے ٹھیک کر دیتا ہے۔';

  @override
  String get explainReductionOllParity =>
      '⁦OLL⁩ پیریٹی: ایک کنارہ الٹا ہے، جو 3×3 پر نہیں ہو سکتا۔ یہ الگورتھم اسے واپس پلٹ دیتا ہے۔';

  @override
  String get explainReductionPllParity =>
      '⁦PLL⁩ پیریٹی: دو کنارے آپس میں بدلے ہوئے ہیں، جو 3×3 پر ناممکن ہے۔ یہ الگورتھم انہیں واپس بدل دیتا ہے۔';

  @override
  String get patternsTitle => 'پیٹرن لائبریری';

  @override
  String get patternsHint =>
      'پیٹرن دیکھنے کے لیے اسے دبائیں، پھر اپنے کیوب پر ساتھ ساتھ بنائیں۔';

  @override
  String get patternCheckerboard => 'شطرنجی بساط';

  @override
  String get patternCubeInCube => 'کیوب کے اندر کیوب';

  @override
  String get patternSuperflip => 'سپرفلپ';

  @override
  String get patternDots => 'نقطے';

  @override
  String get patternCross => 'کراس';

  @override
  String get patternPython => 'اژدہا';

  @override
  String get phasePattern => 'پیٹرن بنائیں';

  @override
  String get explainPatternStep =>
      'ہر چال اپنے کیوب پر دہرائیں۔ اسے معمول پر لانے کے لیے ”حل کریں“ دبائیں۔';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'اسپیڈ ٹائمر';

  @override
  String get timerHoldToStart => 'دبا کر رکھیں، پھر شروع کرنے کے لیے چھوڑ دیں';

  @override
  String get timerReleaseToStart => 'شروع کرنے کے لیے چھوڑ دیں';

  @override
  String get timerTapToStop => 'روکنے کے لیے کہیں بھی دبائیں';

  @override
  String get timerInspectionToggle => '15 سیکنڈ معائنہ';

  @override
  String get timerLoadingScramble => 'اسکریمبل بن رہا ہے…';

  @override
  String get timerPb => 'بہترین';

  @override
  String get timerSolves => 'حل';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'حذف کریں';

  @override
  String get timerHistory => 'ریکارڈ';

  @override
  String get timerNoSolves =>
      'ابھی کوئی حل نہیں۔ کیوب بکھیریں اور شروع ہو جائیں!';

  @override
  String get timerNewPb => 'نیا ذاتی بہترین!';

  @override
  String get timerClearHistory => 'ریکارڈ صاف کریں';

  @override
  String get timerScrambleHint =>
      'سفید اوپر اور سبز سامنے رکھیں، پھر یوں بکھیریں:';

  @override
  String get dailyTitle => 'روزانہ چیلنج';

  @override
  String dailyFor(String date) {
    return '$date کا چیلنج';
  }

  @override
  String dailyBestStreak(int count) {
    return 'سب سے لمبا سلسلہ: $count';
  }

  @override
  String get dailyDone => 'آج کا کام مکمل! کل پھر آئیں۔';

  @override
  String get dailyNotDone =>
      'سلسلہ برقرار رکھنے کے لیے آج کا اسکریمبل حل کریں۔';

  @override
  String get dailySolveVirtual => '3D کیوب پر حل کریں';

  @override
  String get dailyTimeIt => 'اپنے کیوب پر وقت ناپیں';

  @override
  String get dailyHint => 'اشارہ';

  @override
  String dailyHintText(String moves) {
    return 'سفید کراس سے شروع کریں: ⁦$moves⁩';
  }

  @override
  String get dailyHintFailed => 'ابھی کوئی اشارہ دستیاب نہیں۔';

  @override
  String get lessonBasics => 'کیوب سے ملیں';

  @override
  String get lessonBasicsDesc => 'ٹکڑے، رخ اور چالوں کے نام۔';

  @override
  String get stepBasicsPieces => 'تین قسم کے ٹکڑے';

  @override
  String get stepBasicsPiecesBody =>
      'مراکز کبھی نہیں ہلتے اور ہر رخ کا رنگ طے کرتے ہیں۔ کناروں کے دو رنگ ہوتے ہیں، کونوں کے تین۔ حل کرنے کا مطلب ہے ہر کنارے اور کونے کو اس کے رنگ والے مراکز کے ساتھ پہنچانا۔';

  @override
  String get stepBasicsFaces => 'چھ رخوں کے حروف';

  @override
  String get stepBasicsFacesBody =>
      '⁦R⁩، ⁦L⁩، ⁦U⁩، ⁦D⁩، ⁦F⁩ اور ⁦B⁩ بالترتیب دایاں، بایاں، اوپر، نیچے، سامنے اور پیچھے کا رخ ہیں۔ اکیلا حرف گھڑی کی سمت چوتھائی گھماؤ ہے، جیسے آپ اسی رخ کو سیدھا دیکھ رہے ہوں۔';

  @override
  String get stepBasicsPrime => 'پرائم اور دوہرے گھماؤ';

  @override
  String get stepBasicsPrimeBody =>
      'نشان (⁦R\'⁩) کا مطلب ہے دوسری طرف، یعنی گھڑی کی الٹی سمت۔ ہندسہ 2 (⁦U2⁩) آدھا چکر ہے: دو چوتھائی گھماؤ۔';

  @override
  String get stepCrossGoal => 'مقصد';

  @override
  String get stepCrossGoalBody =>
      'زرد اوپر اور سبز اپنی طرف رکھیں۔ پہلے چاروں سفید کنارے پھول کی پنکھڑیوں کی طرح زرد مرکز کے گرد جمع کریں، سفید اوپر کی طرف۔ پھر ہر ایک نیچے سفید مرکز تک جاتا ہے، اس طرح کہ اس کے پہلو کا رنگ ساتھ والے مرکز سے ملے۔';

  @override
  String get stepCrossTop => 'کنارہ اوپر';

  @override
  String get stepCrossTopBody =>
      'اوپر موجود سفید کنارہ جس کا سفید اوپر کی طرف ہو، ڈیزی کی پنکھڑی ہے۔ اوپر کی تہہ گھمائیں یہاں تک کہ اس کے پہلو کا رنگ اسی رنگ کے مرکز کے عین اوپر آ جائے، پھر اس رخ کو دو بار (⁦180°⁩) گھما کر اسے سفید مرکز تک اتاریں۔';

  @override
  String get stepCrossMiddle => 'کنارہ درمیان میں';

  @override
  String get stepCrossMiddleBody =>
      'درمیانی تہہ میں پھنسا کنارہ پہلے اوپر جاتا ہے: اس کا پہلو اوپر گھمائیں، اوپر کی تہہ کو راستے سے ہٹائیں اور پہلو واپس گھمائیں، تاکہ رکھے ہوئے ٹکڑے اپنی جگہ رہیں۔ اب یہ اوپر کی پنکھڑی ہے: اسے سیدھ میں لائیں اور اس رخ کو دو بار گھمائیں۔';

  @override
  String get stepCornersInsert => 'اپنی جگہ کے اوپر';

  @override
  String get stepCornersInsertBody =>
      'اوپر کی تہہ گھمائیں یہاں تک کہ سفید کونا اپنے خانے کے عین اوپر، اپنے پہلو کے رنگوں والے دو مراکز کے درمیان آ جائے۔ یہاں اوپر کا ایک گھماؤ اور ⁦R U\' R\'⁩ کافی ہیں: ⁦U⁩ کونے کو خانے کے اوپر لاتا ہے اور ⁦R U\' R\'⁩ اسے اندر بٹھا دیتا ہے، سفید نیچے کی طرف۔';

  @override
  String get stepCornersRepeat => 'سفید اوپر کی طرف';

  @override
  String get stepCornersRepeatBody =>
      'خانہ سامنے دائیں رکھیں اور ⁦R U R\' U\'⁩ دہرائیں یہاں تک کہ سفید نیچے ہو جائے: سفید دائیں ہو تو ایک بار، اوپر ہو تو تین بار، آپ کی طرف ہو تو پانچ بار۔ اس دوران اوپر کا حصہ بکھرا لگتا ہے؛ یہ خود ٹھیک ہو جاتا ہے۔';

  @override
  String get stepMiddleRight => 'کنارہ دائیں طرف';

  @override
  String get stepMiddleRightBody =>
      'اوپر ایسا کنارہ ڈھونڈیں جس میں زرد نہ ہو۔ اوپر کی تہہ گھمائیں یہاں تک کہ اس کا سامنے کا رنگ آپ کی طرف والے مرکز سے مل جائے۔ اگر اس کا اوپر کا رنگ دائیں مرکز سے ملے تو اسے دائیں بھیجیں: ⁦U R U\' R\' U\' F\' U F⁩';

  @override
  String get stepMiddleLeft => 'کنارہ بائیں طرف';

  @override
  String get stepMiddleLeftBody =>
      'اگر اس کا اوپر کا رنگ بائیں مرکز سے ملے تو آئینے والی چال کریں: ⁦U\' L\' U L U F U\' F\'⁩ سفید تہہ ہر بار پوری واپس آ جاتی ہے۔';

  @override
  String get stepYellowCross => 'ایک الگورتھم';

  @override
  String get stepYellowCrossBody =>
      'صرف اوپر کے زرد کنارے دیکھیں۔ ⁦L⁩ شکل کو پیچھے بائیں اور لکیر کو بائیں سے دائیں رکھیں، پھر ⁦F R U R\' U\' F\'⁩ کریں۔ لکیر کو ایک بار، ⁦L⁩ کو دو بار اور نقطے کو تین بار تک چاہیے۔';

  @override
  String get stepYellowEdges => 'کنارے ملائیں';

  @override
  String get stepYellowEdgesBody =>
      'اوپر کی تہہ گھمائیں یہاں تک کہ دو کنارے اپنے پہلو کے مراکز سے مل جائیں۔ جب ایک پیچھے اور ایک دائیں ہو تو ⁦R U R\' U R U2 R\' U⁩ سامنے اور بائیں کنارے آپس میں بدل دیتا ہے۔';

  @override
  String get stepPlaceCorners => 'ایک چکر';

  @override
  String get stepPlaceCornersBody =>
      'کونا تب گھر پر ہے جب اس کے رنگ ارد گرد کے تین مراکز سے ملیں، چاہے وہ مڑا ہوا ہو۔ گھر والا کونا سامنے دائیں رکھیں: ⁦U R U\' L\' U R\' U\' L⁩ باقی تین کو گھماتا ہے۔ چاروں کے گھر پہنچنے تک دہرائیں۔';

  @override
  String get stepTwistCorners => 'دو کونے مڑے ہوئے';

  @override
  String get stepTwistCornersBody =>
      'نامکمل کونا سامنے دائیں رکھ کر ⁦R\' D\' R D⁩ جوڑوں میں دہرائیں یہاں تک کہ زرد اوپر آ جائے، پھر اگلا کونا لانے کے لیے صرف اوپر کی تہہ گھمائیں۔ آخری کونے تک نچلا حصہ بگڑا لگتا ہے: جاری رکھیں۔';

  @override
  String get lessonCfopIntro => '⁦CFOP⁩ کیا ہے؟';

  @override
  String get lessonCfopIntroDesc => 'کراس، ⁦F2L⁩، ⁦OLL⁩، ⁦PLL⁩';

  @override
  String get stepCfopOverview => 'چار مرحلے';

  @override
  String get stepCfopOverviewBody =>
      'اسپیڈ کیوبر پہلے کراس بناتے ہیں، پھر پہلی تہہ کے ہر کونے کو اس کے درمیانی کنارے سے جوڑتے ہیں (⁦F2L⁩)، آخری تہہ کا رخ درست کرتے ہیں (⁦OLL⁩) اور آخر میں ٹکڑے جگہ پر لاتے ہیں (⁦PLL⁩)۔';

  @override
  String get stepCfopCross => 'تین چالوں کا کراس سوچیں';

  @override
  String get stepCfopCrossTwo => 'دو چالوں کا کراس سوچیں';

  @override
  String get stepCfopCrossBody =>
      '⁦CFOP⁩ میں کراس معائنے کے دوران سوچا جاتا ہے اور تقریباً آٹھ چالوں میں نیچے بنایا جاتا ہے۔';

  @override
  String get lessonF2l => '⁦F2L⁩ کی بنیادیں';

  @override
  String get lessonF2lDesc => 'کونے کو اس کے کنارے سے جوڑیں۔';

  @override
  String get stepF2lRight => 'جوڑا ڈالیں';

  @override
  String get stepF2lRightBody =>
      'جب کونا اور اس کا کنارہ اوپر ساتھ ساتھ ہوں، انہیں ان کے خانے کے اوپر لائیں اور اکٹھے ڈال دیں۔';

  @override
  String get stepF2lLeft => 'بائیں ہاتھ کا جوڑا';

  @override
  String get stepF2lLeftBody =>
      'دوسری طرف یہی صورت آئینے کی طرح ہے: ⁦U\' L\' U L⁩ پورا کیوب گھمانے (⁦y⁩) سے آپ وہ ہاتھ استعمال کر سکتے ہیں جو آسان لگے۔';

  @override
  String get lessonOll => 'دو مرحلوں کا ⁦OLL⁩';

  @override
  String get lessonOllDesc => 'اوپر کو زرد بنائیں۔';

  @override
  String get stepOllSune => 'ایک زرد کونا اوپر';

  @override
  String get stepOllSuneBody =>
      'جب ایک زرد کونا سامنے بائیں اوپر کی طرف ہو، تو ⁦Sune (R U R\' U R U2 R\')⁩ باقی تین کا رخ درست کر دیتا ہے۔ زیادہ تر دوسری صورتیں ⁦Sune⁩ اور اس کے آئینے سے حل ہوتی ہیں۔';

  @override
  String get lessonPll => 'دو مرحلوں کا ⁦PLL⁩';

  @override
  String get lessonPllDesc => 'کیوب مکمل کریں۔';

  @override
  String get stepPllT => '⁦T-perm⁩';

  @override
  String get stepPllTBody =>
      '⁦T-perm⁩ دو کونے اور دو کنارے آپس میں بدلتا ہے۔ اسے کونے جگہ پر لانے کے لیے استعمال کریں: جن دو کونوں کو بدلنا ہے انہیں دائیں رکھیں۔';

  @override
  String get stepPllU => '⁦U-perm⁩';

  @override
  String get stepPllUBody =>
      'کونے مکمل ہونے کے بعد ⁦U-perm⁩ تین کناروں کو گھماتا ہے۔ مکمل پہلو پیچھے رکھیں۔';

  @override
  String get lessonTwoFirst => 'سفید رخ بنائیں';

  @override
  String get lessonTwoFirstDesc => 'ملتے ہوئے کونوں کے ساتھ ایک رخ بنائیں۔';

  @override
  String get stepTwoIntro => 'صرف کونے';

  @override
  String get stepTwoIntroBody =>
      '2×2 میں صرف آٹھ کونے ہیں: نہ کنارے، نہ مراکز۔ سفید تہہ نیچے یوں بنائیں کہ ساتھ والے پہلو کے رنگ ملیں، پھر ایک ہی راستے سے مکمل کریں: زرد اوپر کے لیے ⁦Sune⁩، پھر ⁦T-perm⁩ یا ⁦Y-perm⁩۔';

  @override
  String get lessonTwoOll => 'اوپر کو زرد بنائیں';

  @override
  String get lessonTwoOllDesc =>
      'کیوب پلٹیں، پھر ایک مزے کی چال یہاں تک کہ اوپر سارا زرد ہو جائے۔';

  @override
  String get lessonTwoPbl => 'آخری کونے بدلیں';

  @override
  String get lessonTwoPblDesc => 'بدلنے کی ایک چال پورا کیوب مکمل کر دیتی ہے۔';

  @override
  String get stepTwoAdjacent => 'ساتھ والوں کی تبدیلی';

  @override
  String get stepTwoAdjacentBody =>
      'ہیڈلائٹس ایک پہلو پر اوپر کے دو ایک جیسے اسٹیکر ہیں۔ اوپر کی تہہ گھمائیں یہاں تک کہ ہیڈلائٹس بائیں ہوں، تاکہ بدلنے والے دو کونے دائیں ہوں، پھر ⁦T-perm⁩ کریں۔';

  @override
  String get stepTwoDiagonal => 'ترچھی تبدیلی';

  @override
  String get stepTwoDiagonalBody =>
      'کہیں بھی ہیڈلائٹس نہ ہوں تو دو ترچھے کونے بدلنے ہیں: کسی بھی طرف سے ⁦Y-perm⁩ کریں، پھر سب کچھ سیدھ میں لانے کے لیے اوپر کی تہہ گھمائیں۔';

  @override
  String get lessonBigIntro => 'بڑے کیوب کے ٹکڑے';

  @override
  String get lessonBigIntroDesc => 'مراکز، ونگ اور اندرونی تہیں۔';

  @override
  String get stepBigPieces => 'کوئی جما ہوا مرکز نہیں';

  @override
  String get stepBigPiecesBody =>
      '4×4 کے ہر رخ پر چار مرکزی ٹکڑے ہیں جو جگہ بدلتے ہیں، اور ہر کنارہ دو ونگ سے بنتا ہے۔ کوئی مرکز جما ہوا نہیں، اس لیے رنگوں کی ترتیب کسی کونے سے دیکھیں: سفید کے سامنے زرد، نیلے کے سامنے سبز، سرخ کے سامنے نارنجی۔';

  @override
  String get stepBigSlices => 'چوڑے اور اندرونی گھماؤ';

  @override
  String get stepSlicesInner => 'دو رخوں پر اندرونی گھماؤ';

  @override
  String get stepBigSlicesBody =>
      '⁦Rw⁩ دائیں طرف کی دو تہیں اکٹھی گھماتا ہے۔ ⁦2R⁩ صرف دائیں سے دوسری تہہ گھماتا ہے۔ یہ گھماؤ مراکز اور ونگ ہلاتے ہیں۔';

  @override
  String get lessonBigCenters => 'مراکز';

  @override
  String get lessonBigCentersDesc => 'مرکزی ٹکڑے اکٹھے کریں۔';

  @override
  String get stepBigCenterCycle => 'تین مرکزی ٹکڑوں کا چکر';

  @override
  String get stepBigCenterCycleBody =>
      'یہ کمیوٹیٹر ٹھیک تین مرکزی ٹکڑے ہلاتا ہے اور باقی سب کچھ ویسا ہی رہتا ہے، اس لیے مکمل مراکز مکمل رہتے ہیں۔ جب کوئی ایک بھٹکا ہوا ٹکڑا پٹی میں نہ جڑے تو اسے استعمال کریں۔';

  @override
  String get lessonBigEdges => 'کناروں کے جوڑے بنائیں';

  @override
  String get lessonBigEdgesDesc => 'ونگ جوڑ کر پورے کنارے بنائیں۔';

  @override
  String get lessonBigSolve => '4×4 کو 3×3 کی طرح حل کریں';

  @override
  String get lessonBigSolveDesc => '3×3 کی طرح تہہ بہ تہہ مکمل کریں۔';

  @override
  String get introGoalBigSolve =>
      'تیار شدہ 4×4 کو 3×3 کی طرح، تہہ بہ تہہ، صرف بیرونی گھماؤ سے حل کریں۔';

  @override
  String get introHowBigSolve =>
      'اب سے صرف بیرونی گھماؤ، ورنہ جڑے ہوئے کنارے ٹوٹ جائیں گے۔\nسفید کراس اور کونے، درمیانی تہہ، پھر زرد تہہ۔\nآخر میں ایک کنارہ الٹا ہے یا دو ٹکڑے بدلے ہوئے ہیں؟ یہ پیریٹی ہے: اگلا سبق اسے ٹھیک کرتا ہے۔';

  @override
  String get introHoldBigSolve =>
      'پہلی تہہ کا رنگ نیچے، بالکل 3×3 کی طرح؛ ڈالنے والا کونا سامنے دائیں۔';

  @override
  String get introWhyBigSolve =>
      'اندرونی گھماؤ مراکز اور کنارے پھر توڑ دیں گے؛ بیرونی گھماؤ ہر بلاک کو 3×3 کے ایک ٹکڑے کی طرح ہلاتے ہیں۔';

  @override
  String get stepBigAsThree => 'اب یہ 3×3 ہے';

  @override
  String get stepBigAsThreeBody =>
      'مراکز اور کنارے مکمل ہونے پر 4×4 ایک بڑے 3×3 کی طرح چلتا ہے۔ صرف بیرونی گھماؤ استعمال کریں اور تہہ بہ تہہ چلیں: سفید کراس اور کونے، درمیانی تہہ، پھر زرد تہہ۔ 4×4 میں کوئی جما ہوا مرکز نہیں: آپ کے بنائے ہوئے 2×2 مرکزی بلاک ہر رخ کا رنگ بتاتے ہیں۔';

  @override
  String get stepBigEdgePair => 'جوڑیں اور بحال کریں';

  @override
  String get stepBigEdgePairBody =>
      '⁦Uw\'⁩ دو ملتے ہوئے ونگ سیدھ میں لاتا ہے، ⁦R U R\' F R\' F\' R⁩ ایک بے جوڑ کنارہ اندر لاتا ہے، اور ⁦Uw⁩ مراکز واپس لے آتا ہے۔ جو تہہ کھولیں اسے ہمیشہ بند کریں۔';

  @override
  String get lessonBigParity => 'پیریٹی';

  @override
  String get lessonBigParityDesc => 'جفت کیوب پر ⁦OLL⁩ اور ⁦PLL⁩ پیریٹی۔';

  @override
  String get stepBigOllParity => '⁦OLL⁩ پیریٹی';

  @override
  String get stepBigOllParityBody =>
      '3×3 پر اکیلا الٹا کنارہ نہیں ہو سکتا: یہ غلطی نہیں، ⁦OLL⁩ پیریٹی ہے۔ اسے اوپر کی تہہ کے سامنے رکھیں اور لمبا الگورتھم چلائیں۔ یہ اوپر کے بائیں اور دائیں کنارے اور دو کونے بھی بدل دیتا ہے؛ 3×3 کے آخری قدم انہیں ٹھیک کر دیتے ہیں۔';

  @override
  String get stepBigPllParity => '⁦PLL⁩ پیریٹی';

  @override
  String get stepBigPllParityBody =>
      'بالکل آخر میں دو کنارے بدلے ہوئے ہیں اور 3×3 کا کوئی الگورتھم کام نہیں آتا؟ یہ ⁦PLL⁩ پیریٹی ہے۔ انہیں اوپر کی تہہ کے سامنے اور پیچھے رکھیں: ⁦2R2 U2 2R2 Uw2 2R2 2U2⁩ انہیں آپس میں بدل دیتا ہے۔';

  @override
  String get introGoalHeading => 'مقصد کیا ہے؟';

  @override
  String get introHowHeading => 'یہ کیسے کریں؟';

  @override
  String get introHoldHeading => 'کیسے پکڑیں';

  @override
  String get introWhyHeading => 'یہ کیوں کام کرتا ہے';

  @override
  String get introStart => 'سمجھ گیا، قدم بہ قدم شروع کریں';

  @override
  String get introDontShowAgain => 'دوبارہ خود بخود نہ دکھائیں';

  @override
  String get introShowGoal => 'مقصد دکھائیں';

  @override
  String get introStateStart => 'آغاز';

  @override
  String get introStateGoal => 'مقصد';

  @override
  String get introPlayMorph => 'آغاز سے مقصد تک چلائیں';

  @override
  String get introGoalBasics =>
      'کیوب کو پڑھنا سیکھیں: اس کے ٹکڑے، اس کے چھ رخ اور یہ کہ چالوں کے حروف انہیں کیسے گھماتے ہیں۔';

  @override
  String get introGoalCross =>
      'نیچے سفید جمع کا نشان بنائیں جس میں ہر سفید کنارہ اپنے ساتھ والے مرکز کے رنگ سے بھی ملتا ہو۔';

  @override
  String get introGoalCorners =>
      'چاروں سفید کونے ڈالیں تاکہ پوری پہلی تہہ مکمل ہو: سفید رخ اور پہلوؤں کے ملتے ہوئے رنگ۔';

  @override
  String get introGoalMiddle =>
      'درمیانی تہہ کے چاروں کنارے رکھیں تاکہ پہلی دو تہیں حل ہو جائیں۔';

  @override
  String get introGoalYellowCross =>
      'اوپر زرد جمع کا نشان بنائیں؛ پہلوؤں کے رنگ ابھی ملنا ضروری نہیں۔';

  @override
  String get introGoalYellowEdges =>
      'زرد کراس کے ہر کنارے کو اس کے پہلو کے مرکز کے رنگ سے ملائیں۔';

  @override
  String get introGoalYellowCorners =>
      'ہر زرد کونے کو اس کی اپنی جگہ پہنچائیں، چاہے وہ ابھی مڑا ہوا ہو۔';

  @override
  String get introGoalTwistCorners =>
      'زرد کونوں کو درست سمت موڑیں تاکہ پورا کیوب حل ہو جائے۔';

  @override
  String get introGoalCfopIntro =>
      'اسپیڈ کیوبنگ کا منصوبہ دیکھیں: کراس، پہلی دو تہیں، پھر آخری تہہ دو مرحلوں میں۔';

  @override
  String get introGoalF2l =>
      'ہر سفید کونا اس کے درمیانی کنارے کے ساتھ ڈالیں اور دو تہیں ایک ساتھ مکمل کریں۔';

  @override
  String get introGoalOll =>
      'ایک یا دو الگورتھم سے پورا اوپر کا رخ زرد بنائیں۔';

  @override
  String get introGoalPll =>
      'کیوب مکمل کرنے کے لیے آخری تہہ کے ٹکڑے ان کی جگہوں پر لائیں۔';

  @override
  String get introGoalTwoFirst => '2×2 پر ایک مکمل سفید تہہ بنائیں۔';

  @override
  String get introGoalTwoOll => '2×2 کا اوپر کا رخ سارا زرد بنائیں۔';

  @override
  String get introGoalTwoPbl =>
      'ایک ⁦T-perm⁩ یا ⁦Y-perm⁩ سے آخری کونے گھر پہنچائیں، پھر اوپر کو سیدھ میں لا کر 2×2 حل کریں۔';

  @override
  String get introGoalBigIntro =>
      '4×4 سے ملیں: مراکز، کناروں کے جوڑے اور کونے، اور وہ چالیں جو انہیں گھماتی ہیں۔';

  @override
  String get introGoalBigCenters =>
      'ہر رخ کے مرکزی ٹکڑے ایک ہی رنگ کے ٹھوس بلاک میں جمع کریں۔';

  @override
  String get introGoalBigEdges =>
      'کناروں کے ملتے ہوئے ٹکڑے جوڑیں تاکہ ہر کنارہ 3×3 کے ایک کنارے جیسا لگے۔';

  @override
  String get introGoalBigParity =>
      '4×4 کی وہ دو صورتیں ٹھیک کریں جو 3×3 میں کبھی نہیں ہوتیں: ایک الٹا کنارہ (⁦OLL⁩ پیریٹی) یا دو بدلے ہوئے کنارے (⁦PLL⁩ پیریٹی)۔';

  @override
  String get introHowBasics =>
      'مراکز کبھی نہیں ہلتے، اس لیے وہ ہر رخ کا رنگ بتاتے ہیں۔\nہر حرف ایک رخ کو گھڑی کی سمت چوتھائی گھماتا ہے۔\nنشان (⁦\'⁩) اسے واپس گھماتا ہے؛ 2 اسے دو بار گھماتا ہے۔';

  @override
  String get introHoldBasics =>
      'جیسے چاہیں: مراکز اپنی جگہ رہتے ہیں، اس لیے رنگ ہمیشہ بتا دیتے ہیں کہ کون سا رخ کہاں ہے۔';

  @override
  String get introWhyBasics =>
      'ہر الگورتھم انہی حروف کی ایک قطار ہے، اس لیے انہیں پڑھنا پہلا ہنر ہے۔';

  @override
  String get introHowCross =>
      'ہر سفید کنارے کو پھول کی پنکھڑیوں کی طرح زرد مرکز کے گرد اوپر لائیں، سفید اوپر کی طرف۔\nاوپر کی تہہ گھمائیں یہاں تک کہ پنکھڑی کے پہلو کا رنگ اپنے مرکز کے اوپر آ جائے۔\nاسے اتارنے کے لیے اس رخ کو دو بار گھمائیں؛ چاروں کے لیے دہرائیں۔';

  @override
  String get introHoldCross =>
      'پورے قدم میں زرد مرکز اوپر اور سفید مرکز نیچے۔ پنکھڑی کو سیدھ میں لانے کے لیے کیوب نہیں، اوپر کی تہہ گھمائیں۔';

  @override
  String get introWhyCross =>
      'جب سفید اوپر کی طرف ہو تو سامنے کے رخ کے دو گھماؤ کنارے کو سفید مرکز تک پہنچا دیتے ہیں، سفید نیچے کی طرف اور پہلو کا رنگ پہلے سے ملا ہوا۔';

  @override
  String get introHowCorners =>
      'اوپر کی تہہ گھمائیں یہاں تک کہ سفید کونا اپنے خالی خانے کے اوپر آ جائے، اور وہ خانہ سامنے دائیں رکھیں۔\n⁦R U R\' U\'⁩ دہرائیں: سفید دائیں ہو تو ایک بار، اوپر ہو تو تین بار، آپ کی طرف ہو تو پانچ بار۔\nباقی تین کونوں کے لیے بھی یہی کریں۔';

  @override
  String get introHoldCorners =>
      'سفید نیچے، زرد اوپر۔ کونا سامنے دائیں، اپنے خانے کے عین اوپر۔';

  @override
  String get introWhyCorners =>
      '⁦R U R\' U\'⁩ خانے کو اٹھا کر واپس رکھتا ہے: ہر چکر کونے کو تھوڑا موڑتا ہے یہاں تک کہ سفید نیچے ہو جائے، اور کراس کبھی نہیں ٹوٹتا۔';

  @override
  String get introHowMiddle =>
      'اوپر ایسا کنارہ ڈھونڈیں جس میں زرد نہ ہو اور اس کا سامنے کا رنگ نیچے والے مرکز سے ملائیں۔\nاس کا اوپر کا رنگ بتاتا ہے کہ اسے کہاں جانا ہے: دائیں یا بائیں۔\nاسے 8 چالوں کے الگورتھم سے بھیجیں؛ سفید تہہ ہر بار واپس آ جاتی ہے۔';

  @override
  String get introHoldMiddle =>
      'سفید نیچے، زرد اوپر۔ کنارہ سامنے ہے اور اس کا سامنے کا رنگ نیچے والے مرکز سے ملتا ہے۔';

  @override
  String get introWhyMiddle =>
      'یہ الگورتھم خانے کو راستے سے ہٹاتا ہے، کنارہ اندر لاتا ہے اور سفید تہہ واپس لے آتا ہے۔ زرد والا کنارہ اوپر کا ہے، درمیان کا کبھی نہیں۔';

  @override
  String get introHowYellowCross =>
      'صرف اوپر کے زرد کنارے دیکھیں: نقطہ، ⁦L⁩ یا لکیر۔\n⁦L⁩ کو پیچھے بائیں اور لکیر کو بائیں سے دائیں رکھیں، پھر ⁦F R U R\' U\' F\'⁩ کریں۔\nلکیر کو ایک بار، ⁦L⁩ کو دو بار اور نقطے کو تین بار تک چاہیے۔';

  @override
  String get introHoldYellowCross =>
      'سفید نیچے، زرد اوپر۔ ⁦L⁩ پیچھے بائیں، لکیر بائیں سے دائیں؛ نقطہ کسی بھی طرح۔';

  @override
  String get introWhyYellowCross =>
      '⁦F R U R\' U\' F\'⁩ پہلی دو تہوں کو چھیڑے بغیر ہر بار اوپر کے دو کنارے سیدھے کر دیتا ہے۔';

  @override
  String get introHowYellowEdges =>
      'اوپر کی تہہ گھمائیں یہاں تک کہ دو کنارے اپنے پہلو کے مراکز سے مل جائیں۔\nانہیں پیچھے اور دائیں رکھیں، پھر ⁦R U R\' U R U2 R\' U⁩ کریں۔\nاگر ملے ہوئے کنارے آمنے سامنے ہوں تو پہلے کسی بھی طرف سے ایک بار کر لیں۔';

  @override
  String get introHoldYellowEdges =>
      'زرد اوپر۔ ایک ملا ہوا کنارہ پیچھے اور دوسرا دائیں۔';

  @override
  String get introWhyYellowEdges =>
      'یہ الگورتھم صرف اوپر کے ٹکڑے ہلاتا ہے، اس لیے پہلی دو تہیں ہمیشہ واپس آ جاتی ہیں۔';

  @override
  String get introHowYellowCorners =>
      'کونا تب گھر پر ہے جب اس کے رنگ ارد گرد کے تین مراکز سے ملیں، چاہے وہ مڑا ہوا ہو۔\nگھر والا کونا سامنے دائیں رکھیں۔\n⁦U R U\' L\' U R\' U\' L⁩ باقی تین کو گھماتا ہے؛ چاروں کے بیٹھنے تک دہرائیں۔';

  @override
  String get introHoldYellowCorners =>
      'زرد اوپر۔ جو کونا پہلے سے گھر پر ہے وہ سامنے دائیں؛ اگر کوئی نہ ہو تو کوئی بھی کونا۔';

  @override
  String get introWhyYellowCorners =>
      'یہ تین کونوں کو دائرے میں گھماتا ہے اور سامنے دائیں والے کو اپنی جگہ چھوڑتا ہے، اس لیے ہر بار مزید کونے گھر پہنچتے ہیں۔';

  @override
  String get introHowTwistCorners =>
      'نامکمل کونا سامنے دائیں رکھیں۔\n⁦R\' D\' R D⁩ جوڑوں میں دہرائیں یہاں تک کہ اس کا زرد اوپر ہو جائے۔\nاگلے کونے کے لیے صرف اوپر کی تہہ گھمائیں؛ نچلا حصہ آخری کونے کے ساتھ واپس آ جاتا ہے۔';

  @override
  String get introHoldTwistCorners =>
      'زرد اوپر، موڑنے والا کونا سامنے دائیں۔ کونوں کے درمیان صرف اوپر کی تہہ گھمائیں، پورا کیوب کبھی نہیں۔';

  @override
  String get introWhyTwistCorners =>
      '⁦R\' D\' R D⁩ کونے کو موڑتا ہے اور نچلا حصہ بکھیر دیتا ہے، مگر سب کونے مڑ جانے پر نچلا حصہ واپس آ جاتا ہے۔ بیچ میں رک جائیں تو وہ بگڑا ہی رہتا ہے۔';

  @override
  String get introHowCfopIntro =>
      'کراس: چار کنارے، معائنے کے دوران سوچے گئے۔\n⁦F2L⁩: ہر کونا اپنے کنارے کے ساتھ اکٹھا جاتا ہے۔\n⁦OLL⁩ اوپر کو زرد بناتا ہے، پھر ⁦PLL⁩ ٹکڑوں کو گھر پہنچاتا ہے۔';

  @override
  String get introHoldCfopIntro =>
      'اسپیڈ کیوبر کراس نیچے بناتے ہیں، تاکہ گھماتے ہوئے اگلے ٹکڑے پہلے سے دیکھ سکیں۔';

  @override
  String get introWhyCfopIntro =>
      'کونا اور اس کا کنارہ اکٹھے حل کرنے سے بہت سی چالیں بچتی ہیں، اور صورتیں پہچاننا اندازے لگانے کی جگہ لے لیتا ہے۔';

  @override
  String get introHowF2l =>
      'اوپر کی تہہ میں کونا اور اس سے ملتا کنارہ ڈھونڈیں۔\nانہیں ان کے خانے کے اوپر جوڑیں۔\nتین یا چار چالوں میں جوڑا اندر ڈال دیں۔';

  @override
  String get introHoldF2l =>
      'کراس نیچے۔ جوڑے کا خانہ سامنے دائیں، یا آئینے والی صورت میں سامنے بائیں۔';

  @override
  String get introWhyF2l =>
      'جڑا ہوا کونا اور کنارہ اکٹھے اندر جاتے ہیں، اس لیے ایک ایک ٹکڑے کے بجائے دو تہیں ایک ساتھ بنتی ہیں۔';

  @override
  String get introHowOll =>
      'پہلے ⁦F R U R\' U\' F\'⁩ سے زرد کراس۔\nپھر کونوں کا رخ درست کریں، مثلاً ⁦Sune⁩ سے۔\nجو زرد نظر آئے اس سے صورت پہچانیں۔';

  @override
  String get introHoldOll =>
      'زرد اوپر۔ ⁦Sune⁩ کے لیے وہ اکیلا کونا جس کا زرد اوپر ہو، سامنے بائیں رہے۔';

  @override
  String get introWhyOll =>
      'آخری تہہ میں پہلے رخ درست کرنا اور پھر جگہ درست کرنا الگورتھم کی تعداد کم رکھتا ہے۔';

  @override
  String get introHowPll =>
      'اوپر پہلے ہی سارا زرد ہے۔\n⁦T-perm⁩ کونے بدلتا ہے؛ ⁦U-perm⁩ تین کناروں کو گھماتا ہے۔\nالگورتھم چننے کے لیے پہلوؤں کے رنگ دیکھیں۔';

  @override
  String get introHoldPll =>
      'زرد اوپر۔ ⁦T-perm⁩: ہیڈلائٹس بائیں۔ ⁦U-perm⁩: مکمل پہلو پیچھے۔';

  @override
  String get introWhyPll =>
      'جب اوپر سارا زرد ہو جائے تو صرف ٹکڑوں کی جگہیں غلط رہ جاتی ہیں، اور چند تبدیلیاں کیوب مکمل کر دیتی ہیں۔';

  @override
  String get introHowTwoFirst =>
      'ایک سفید کونا بنیاد کے طور پر چنیں، سفید نیچے کی طرف۔\nہر اگلا کونا سامنے دائیں اس کے خانے کے اوپر لائیں۔\n⁦R U R\' U\'⁩ دہرائیں یہاں تک کہ وہ پہلو کے ملتے رنگوں کے ساتھ بیٹھ جائے۔';

  @override
  String get introHoldTwoFirst =>
      'سفید نیچے۔ خالی خانہ سامنے دائیں، اس کا کونا اوپر کی تہہ میں عین اس کے اوپر۔';

  @override
  String get introWhyTwoFirst =>
      '2×2 میں مراکز نہیں ہوتے: پہلا کونا جو آپ رکھیں وہ اپنے پڑوسیوں کے رنگ طے کرتا ہے، اس لیے صرف سفید نہیں، پہلو کے رنگ بھی اہم ہیں۔';

  @override
  String get introHowTwoOll =>
      'وہ کونے گنیں جن کا زرد اوپر ہے۔\nایک ہو تو اسے سامنے بائیں رکھ کر ⁦Sune⁩ کریں: ⁦R U R\' U R U2 R\'⁩\nپھر گنیں اور دہرائیں؛ زیادہ سے زیادہ تین بار۔';

  @override
  String get introHoldTwoOll =>
      'سفید نیچے، زرد اوپر۔ ہر ⁦Sune⁩ سے پہلے زرد اوپر والا کونا سامنے بائیں۔';

  @override
  String get introWhyTwoOll =>
      '⁦Sune⁩ سفید تہہ توڑے بغیر اوپر کے کونے موڑتا ہے؛ ہر بار دوبارہ گننے سے پتا چلتا ہے کہ آگے کیسے پکڑنا ہے۔';

  @override
  String get introHowTwoPbl =>
      'ہیڈلائٹس ڈھونڈیں: ایک پہلو پر اوپر کے دو ایک جیسے اسٹیکر۔\nایک پہلو پر ہیڈلائٹس ہوں: انہیں بائیں رکھ کر ⁦T-perm⁩ کریں۔\nہیڈلائٹس نہ ہوں: کسی بھی طرف سے ⁦Y-perm⁩ کریں، پھر اوپر کو سیدھ میں لائیں۔';

  @override
  String get introHoldTwoPbl =>
      'سفید نیچے، زرد اوپر۔ ⁦T-perm⁩: ہیڈلائٹس بائیں۔ ⁦Y-perm⁩: کوئی بھی پہلو آپ کی طرف۔';

  @override
  String get introWhyTwoPbl =>
      'اوپر زرد ہو تو صرف کونوں کی جگہیں غلط ہیں: ⁦T-perm⁩ دو پڑوسی بدلتا ہے، ⁦Y-perm⁩ دو ترچھے کونے۔';

  @override
  String get introHowBigIntro =>
      'کوئی مرکز جما ہوا نہیں: ہر رخ کا رنگ چار مرکزی ٹکڑوں سے بنتا ہے۔\n⁦Rw⁩ جیسی چوڑی چالیں دو تہیں ایک ساتھ گھماتی ہیں۔\n⁦2R⁩ جیسی اندرونی چالیں صرف ایک اندرونی تہہ گھماتی ہیں۔';

  @override
  String get introHoldBigIntro =>
      'شروع میں جیسے چاہیں: 4×4 پر کوئی مرکز جما ہوا نہیں، اس لیے آپ خود چنتے ہیں کہ کون سا رنگ کہاں ہو۔';

  @override
  String get introWhyBigIntro =>
      'ریڈکشن میں مراکز اور کناروں کے ٹکڑے اکٹھے کیے جاتے ہیں تاکہ بڑا کیوب 3×3 کی طرح حل ہو سکے۔';

  @override
  String get introHowBigCenters =>
      'پہلے کسی کونے سے رنگوں کی ترتیب دیکھیں۔\nآمنے سامنے کے دو مراکز بنائیں، پھر باقی چار۔\nاندرونی تہیں مرکزی ٹکڑے ہلاتی ہیں؛ جو تہہ کھولیں اسے ہمیشہ واپس کریں۔';

  @override
  String get introHoldBigCenters =>
      'جو رخ بنا رہے ہیں وہ سامنے، مکمل مراکز راستے سے ہٹ کر بائیں اور دائیں۔';

  @override
  String get introWhyBigCenters =>
      'تہہ گھمانے سے مراکز ہلتے ہیں اور واپس کرنے سے مکمل مراکز بحال ہو جاتے ہیں، اس لیے صرف مطلوبہ ٹکڑا بدلتا ہے۔';

  @override
  String get introHowBigEdges =>
      'ایک جیسے دو رنگوں والے دو ونگ ڈھونڈیں۔\nانہیں سامنے سیدھ میں لائیں اور ⁦Uw\'⁩ سے جوڑیں۔\nایک بے جوڑ کنارہ اندر لائیں، پھر ⁦Uw⁩ مراکز واپس لے آتا ہے۔';

  @override
  String get introHoldBigEdges =>
      'جو کنارہ جوڑ رہے ہیں وہ سامنے کی تہوں میں؛ مکمل کنارے اوپر اور نیچے کی تہوں میں محفوظ۔';

  @override
  String get introWhyBigEdges =>
      '⁦Uw\'⁩ مراکز کو ایک طرف ہٹاتا ہے تاکہ دو ونگ مل سکیں؛ ⁦Uw⁩ آپ کا کام برقرار رکھتے ہوئے مراکز واپس رکھ دیتا ہے۔';

  @override
  String get introHowBigParity =>
      '4×4 کو 3×3 کی طرح حل کریں یہاں تک کہ وہ اٹک جائے۔\nایک الٹا کنارہ: ⁦OLL⁩ پیریٹی کا لمبا الگورتھم۔\nدو بدلے ہوئے کنارے: ⁦2R2 U2 2R2 Uw2 2R2 2U2⁩';

  @override
  String get introHoldBigParity =>
      'آخری تہہ اوپر۔ ⁦OLL⁩ پیریٹی: الٹا کنارہ سامنے۔ ⁦PLL⁩ پیریٹی: بدلے ہوئے کنارے سامنے اور پیچھے۔';

  @override
  String get introWhyBigParity =>
      'کناروں کے ونگ ایسی حالتوں میں آ سکتے ہیں جو 3×3 میں ممکن نہیں؛ یہ الگورتھم اندرونی تہیں گھما کر بالکل یہی ٹھیک کرتے ہیں۔';

  @override
  String get dirFaceR => 'دایاں پہلو';

  @override
  String get dirFaceL => 'بایاں پہلو';

  @override
  String get dirFaceU => 'اوپر کی قطار';

  @override
  String get dirFaceD => 'نیچے کی قطار';

  @override
  String get dirFaceF => 'سامنے کا رخ';

  @override
  String get dirFaceB => 'پیچھے کا رخ';

  @override
  String get dirMiddle => 'درمیانی تہہ';

  @override
  String get dirWholeCube => 'پورا کیوب';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face، تہہ $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face، $depth تہیں گہرائی تک';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face، تہیں ⁦$near–$far⁩';
  }

  @override
  String get dirUp => 'اوپر';

  @override
  String get dirDown => 'نیچے';

  @override
  String get dirLeft => 'بائیں';

  @override
  String get dirRight => 'دائیں';

  @override
  String get dirClockwise => 'گھڑی کی سمت';

  @override
  String get dirCounter => 'گھڑی کی الٹی سمت';

  @override
  String get dirBackClockwise => 'گھڑی کی سمت، پیچھے سے دیکھنے پر';

  @override
  String get dirBackCounter => 'گھڑی کی الٹی سمت، پیچھے سے دیکھنے پر';

  @override
  String get dirHalf => 'دوہرا گھماؤ (⁦180°⁩)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'قدم بہ قدم بکھیریں';

  @override
  String get dailyScrambleGuide => '3D اسکریمبل گائیڈ';

  @override
  String get dailyShowMoves => 'چالیں لکھی ہوئی دکھائیں';

  @override
  String get dailyHideMoves => 'لکھی ہوئی چالیں چھپائیں';

  @override
  String get dailyScrambleGuideTitle => 'اسکریمبل گائیڈ';

  @override
  String get phaseDailyScramble => 'آج کا کیوب بکھیریں';

  @override
  String get explainDailyScramble =>
      'حل شدہ کیوب سے شروع کریں، سفید اوپر اور سبز سامنے، اور ہر گھماؤ اپنے اصلی کیوب پر دہرائیں۔';

  @override
  String get stageCenters => 'مرکزی بلاک بنائیں';

  @override
  String get stageEdges => 'بیرونی اور اندرونی کنارے جوڑیں';

  @override
  String get stageParity => 'پیریٹی درست کریں';

  @override
  String get stageCrown1 => 'پہلی تہہ (سفید)';

  @override
  String get stageCrown2 => 'دوسری تہہ';

  @override
  String get stageCrown3 => 'تیسری تہہ (زرد)';

  @override
  String get stageOrient => 'ٹکڑوں کا رخ درست کریں';

  @override
  String get stageFinish => 'کیوب مکمل کریں';

  @override
  String get stageAsThree => '3×3 کی طرح حل کریں';

  @override
  String get stageTwoByTwo => '2×2 حل کریں';

  @override
  String stageHeader(int number, int total, String title) {
    return 'مرحلہ $number، کل $total: $title';
  }

  @override
  String get solveAllStagesDone => 'سب مرحلے مکمل۔ شاباش!';

  @override
  String get trackFiveByFive => '5×5 پروفیسر کیوب';

  @override
  String get trackSixBySix => '6×6 کیوب';

  @override
  String get lessonFiveIntro => '5×5 سے ملیں';

  @override
  String get lessonFiveIntroDesc =>
      'جمے ہوئے درمیانی ٹکڑے، مرکزی پٹیاں، درمیانی کنارے اور ونگ۔';

  @override
  String get introGoalFiveIntro =>
      '5×5 کو جانیں: جمے ہوئے درمیانی ٹکڑے، مرکزی پٹیاں، درمیانی کنارے اور ونگ۔';

  @override
  String get introHowFiveIntro =>
      'ہر رخ کا بالکل درمیانی ٹکڑا کبھی نہیں ہلتا۔\nہر کنارہ ایک درمیانی ٹکڑا اور دو ونگ ہے۔\nاندرونی تہیں باہر کو چھیڑے بغیر ٹکڑے ہلاتی ہیں۔';

  @override
  String get introHoldFiveIntro =>
      'جیسے چاہیں: 5×5 پر ہر رخ کا بالکل درمیانی ٹکڑا کبھی نہیں ہلتا، اس لیے وہ اس رخ کا رنگ بتاتا ہے۔';

  @override
  String get introWhyFiveIntro =>
      'جمے ہوئے درمیانی ٹکڑے رنگوں کی ترتیب طے کرتے ہیں، اس لیے مراکز غلط ترتیب میں بن ہی نہیں سکتے۔';

  @override
  String get lessonFiveCenters => '5×5 کے مراکز';

  @override
  String get lessonFiveCentersDesc => 'ہر مرکز تین تین کی پٹیوں سے بنائیں۔';

  @override
  String get introGoalFiveCenters =>
      'ہر رخ کا 3×3 مرکزی بلاک ایک ہی رنگ میں بنائیں۔';

  @override
  String get introHowFiveCenters =>
      'جمے ہوئے درمیانی ٹکڑے سے شروع کریں: رنگ وہی طے کرتا ہے۔\nتین تین کی پٹیاں بنائیں اور اندرونی تہہ سے اندر سرکائیں۔\nجو چال پٹی کو اندر لاتی ہے وہی مکمل مرکز بھی بحال کرتی ہے۔';

  @override
  String get introHoldFiveCenters =>
      'جو مرکز بنا رہے ہیں وہ سامنے یا اوپر؛ مکمل مراکز راستے سے ہٹ کر نیچے، بائیں یا دائیں۔';

  @override
  String get introWhyFiveCenters =>
      'تہہ اندر، اوپر گھمائیں، تہہ واپس: جو تہہ پٹی کو اندر لاتی ہے وہی مکمل مراکز بھی بحال کرتی ہے۔';

  @override
  String get lessonFiveEdges => '5×5 کے کنارے';

  @override
  String get lessonFiveEdgesDesc => 'دو ونگ ان کے درمیانی کنارے سے جوڑیں۔';

  @override
  String get introGoalFiveEdges =>
      'ہر درمیانی کنارے کو اس کے دو ونگ سے جوڑیں تاکہ سب 12 کنارے ایک ایک ٹکڑے جیسے لگیں۔';

  @override
  String get introHowFiveEdges =>
      'سامنے ہر ونگ کو اس کے درمیانی کنارے سے ملائیں۔\nاندرونی تہہ گھمائیں، ایک نامکمل کنارہ اندر لائیں، تہہ واپس گھمائیں۔\nآخری کناروں کے لیے: تہہ، پلٹنا، تہہ۔';

  @override
  String get introHoldFiveEdges =>
      'جو کنارہ بنا رہے ہیں وہ سامنے؛ مکمل کنارے اوپر اور نیچے کی تہوں میں محفوظ۔';

  @override
  String get introWhyFiveEdges =>
      'اندرونی تہہ کھولنے اور بند کرنے سے ونگ جڑتے ہیں جبکہ مراکز اور محفوظ کنارے واپس آ جاتے ہیں۔';

  @override
  String get lessonFiveSolve => '5×5 کو 3×3 کی طرح حل کریں';

  @override
  String get lessonFiveSolveDesc => '3×3 کی طرح تہہ بہ تہہ مکمل کریں۔';

  @override
  String get introGoalFiveSolve =>
      'تیار شدہ 5×5 کو 3×3 کی طرح، تہہ بہ تہہ، صرف بیرونی گھماؤ سے حل کریں۔';

  @override
  String get introHowFiveSolve =>
      'اب سے صرف بیرونی گھماؤ، ورنہ جڑے ہوئے کنارے ٹوٹ جائیں گے۔\nسفید کراس اور کونے، درمیانی تہہ، پھر زرد تہہ۔\nجمے ہوئے درمیانی ٹکڑے ہر رخ کا رنگ بتاتے ہیں۔';

  @override
  String get introHoldFiveSolve =>
      'پہلی تہہ کا رنگ نیچے، بالکل 3×3 کی طرح؛ ڈالنے والا کونا سامنے دائیں۔';

  @override
  String get introWhyFiveSolve =>
      'اندرونی گھماؤ مراکز اور کنارے پھر توڑ دیں گے؛ بیرونی گھماؤ ہر بلاک کو 3×3 کے ایک ٹکڑے کی طرح ہلاتے ہیں۔';

  @override
  String get lessonFiveParity => '5×5 کناروں کی پیریٹی';

  @override
  String get lessonFiveParityDesc =>
      'وہ کنارہ ٹھیک کریں جس کے ونگ بدلے ہوئے ہیں۔';

  @override
  String get introGoalFiveParity =>
      'وہ ایک کنارہ ٹھیک کریں جس کے دو بیرونی ونگ آپس میں بدلے ہوئے ہیں: 5×5 کی واحد پیریٹی۔';

  @override
  String get introHowFiveParity =>
      'یہ ایک آخری کنارے کی صورت میں نظر آتی ہے جو الٹا لگتا ہے۔\nاندرونی تہوں والا لمبا الگورتھم ایک بار چلائیں۔\n5×5 پر ⁦PLL⁩ پیریٹی نہیں ہوتی۔';

  @override
  String get introHoldFiveParity =>
      'آخری تہہ اوپر، بدلے ہوئے ونگ والا کنارہ اوپر کی تہہ کے سامنے۔';

  @override
  String get introWhyFiveParity =>
      '5×5 پر صرف ایک کنارے کے دو بیرونی ونگ بدل سکتے ہیں، اس لیے ایک ہی الگورتھم کافی ہے۔';

  @override
  String get lessonSixIntro => '6×6 سے ملیں';

  @override
  String get lessonSixIntroDesc =>
      'کوئی جما ہوا مرکز نہیں اور ہر کنارے میں چار ٹکڑے۔';

  @override
  String get introGoalSixIntro =>
      '6×6 کو جانیں: ہر رخ پر سولہ مرکزی ٹکڑے اور ہر کنارے میں چار ٹکڑے۔';

  @override
  String get introHowSixIntro =>
      'کوئی مرکز جما ہوا نہیں: بناتے ہوئے رنگ آپ خود چنتے ہیں۔\nہر کنارے کے بیرونی اور اندرونی ونگ ہوتے ہیں۔\nچوڑے گھماؤ تین تہوں تک ہلا سکتے ہیں۔';

  @override
  String get introHoldSixIntro =>
      'شروع میں جیسے چاہیں: 4×4 کی طرح 6×6 میں بھی کوئی جما ہوا مرکز نہیں۔';

  @override
  String get introWhySixIntro =>
      'اگر آپ 4×4 اور 5×5 حل کر سکتے ہیں تو 6×6 بڑے بلاکوں کے ساتھ وہی ریڈکشن ہے۔';

  @override
  String get lessonSixCenters => '6×6 کے مراکز';

  @override
  String get lessonSixCentersDesc => 'چار چار کی پٹیوں سے 4×4 مراکز بنائیں۔';

  @override
  String get introGoalSixCenters =>
      'ہر رخ کا 4×4 مرکزی بلاک ایک ہی ٹھوس رنگ میں بنائیں۔';

  @override
  String get introHowSixCenters =>
      'پہلے کسی کونے سے رنگوں کی ترتیب دیکھیں: کوئی مرکز جما ہوا نہیں۔\nچار چار کی پٹیاں بنائیں اور انہیں ساتھ ساتھ سرکائیں۔\nآخری دو مراکز کے لیے ایک ایک ٹکڑا ہلائیں: تہہ، اوپر، واپس۔';

  @override
  String get introHoldSixCenters =>
      'جو رخ بنا رہے ہیں وہ سامنے، مکمل مراکز بائیں، دائیں یا نیچے۔';

  @override
  String get introWhySixCenters =>
      'پٹیاں اندرونی تہوں سے جڑتی ہیں اور ہر تہہ واپس کی جاتی ہے، اس لیے مکمل مراکز سلامت رہتے ہیں۔';

  @override
  String get lessonSixEdges => '6×6 کے کنارے';

  @override
  String get lessonSixEdgesDesc => 'ہر کنارے کے چاروں ٹکڑے جمع کریں۔';

  @override
  String get introGoalSixEdges =>
      'ہر کنارے کے چاروں ٹکڑے جمع کریں تاکہ 6×6 کے 12 مکمل کنارے بن جائیں۔';

  @override
  String get introHowSixEdges =>
      'ایک کنارے کے بیرونی اور اندرونی ونگ سامنے سیدھ میں لائیں۔\nگہری چوڑی تہہ کنارے کو اندر اور باہر لاتی ہے۔\nایک ٹکڑا نکالنے کے لیے مکمل کنارہ کبھی نہ توڑیں۔';

  @override
  String get introHoldSixEdges =>
      'جو کنارہ بنا رہے ہیں وہ سامنے؛ مکمل کنارے اوپر اور نیچے کی تہوں میں۔';

  @override
  String get introWhySixEdges =>
      'گہرا چوڑا گھماؤ مراکز کو ہٹاتا ہے تاکہ ونگ مل سکیں، پھر انہیں واپس لے آتا ہے۔';

  @override
  String get lessonSixSolve => '6×6 کو 3×3 کی طرح حل کریں';

  @override
  String get lessonSixSolveDesc => '3×3 کی طرح تہہ بہ تہہ مکمل کریں۔';

  @override
  String get introGoalSixSolve =>
      'تیار شدہ 6×6 کو 3×3 کی طرح، تہہ بہ تہہ، صرف بیرونی گھماؤ سے حل کریں۔';

  @override
  String get introHowSixSolve =>
      'اب سے صرف بیرونی گھماؤ: اندرونی گھماؤ کسی مرکز یا کنارے کو توڑ دے گا۔\nآپ کے بنائے ہوئے مراکز ہر رخ کا رنگ بتاتے ہیں۔\nسفید کراس اور کونے، درمیانی تہہ، پھر زرد تہہ۔';

  @override
  String get introHoldSixSolve =>
      'پہلی تہہ کا رنگ نیچے، بالکل 3×3 کی طرح؛ ڈالنے والا کونا سامنے دائیں۔';

  @override
  String get introWhySixSolve =>
      'بیرونی گھماؤ ہر 4×4 مرکز اور ہر کنارے کو ایک ٹکڑے کی طرح ہلاتے ہیں، بالکل 3×3 کی طرح۔';

  @override
  String get lessonSixParity => '6×6 کی پیریٹی';

  @override
  String get lessonSixParityDesc => 'ایک الٹا کنارہ یا دو بدلے ہوئے کنارے۔';

  @override
  String get introGoalSixParity =>
      '6×6 کی وہ دو صورتیں ٹھیک کریں جو 3×3 میں کبھی نہیں ہوتیں: ایک الٹا کنارہ یا دو بدلے ہوئے کنارے۔';

  @override
  String get introHowSixParity =>
      '3×3 کی طرح حل کریں یہاں تک کہ وہ اٹک جائے۔\nایک الٹا کنارہ: ⁦3Rw⁩ والا پیریٹی کا لمبا الگورتھم۔\nدو بدلے ہوئے کنارے: اندرونی دوہرے گھماؤ کا مختصر الگورتھم۔';

  @override
  String get introHoldSixParity =>
      'آخری تہہ اوپر۔ الٹا کنارہ سامنے؛ دو بدلے ہوئے کنارے ہوں تو سامنے اور پیچھے۔';

  @override
  String get introWhySixParity =>
      '4×4 کی طرح 6×6 بھی ایک الٹے یا دو بدلے ہوئے کناروں پر ختم ہو سکتا ہے؛ اندرونی تہوں کے الگورتھم انہیں ٹھیک کرتے ہیں اور باقی کو نہیں چھیڑتے۔';

  @override
  String get stepFivePieces => '5×5 کے ٹکڑے';

  @override
  String get stepFivePiecesBody =>
      'ہر رخ کا بالکل درمیانی ٹکڑا کبھی نہیں ہلتا، اس لیے رنگوں کی ترتیب غلط نہیں ہو سکتی۔ اس کے گرد آٹھ مرکزی ٹکڑے ہیں: کونے والے اور کنارے والے مرکزی ٹکڑے کبھی قسم نہیں بدلتے۔ ہر کنارہ ایک درمیانی ٹکڑا اور دو ونگ ہے۔';

  @override
  String get stepFiveSlices => 'تین قسم کے گھماؤ';

  @override
  String get stepFiveSlicesBody =>
      'بیرونی گھماؤ ایک رخ ہلاتے ہیں۔ چوڑے گھماؤ رخ کو اس کے پیچھے والی تہہ سمیت ہلاتے ہیں۔ اندرونی گھماؤ صرف اندر کی تہہ ہلاتے ہیں: اسی طرح ٹکڑے باہر کو چھیڑے بغیر جگہ بدلتے ہیں۔';

  @override
  String get stepFiveCenterBar => 'مرکزی پٹیاں';

  @override
  String get stepFiveCenterBarBody =>
      'تین ملتے ہوئے مرکزی ٹکڑوں کی قطار بنائیں، اندرونی تہہ سے اسے اندر سرکائیں، اوپر گھمائیں اور تہہ واپس لائیں: جو چال پٹی کو اندر لاتی ہے وہی مکمل مرکز بھی بحال کرتی ہے۔ تین پٹیوں سے ایک مرکز بنتا ہے۔';

  @override
  String get stepFiveCenterSwap => 'توڑے بغیر بدلیں';

  @override
  String get stepFiveCenterSwapBody =>
      'ایک مرکزی ٹکڑا ہلانے کے لیے: اندرونی تہہ گھمائیں، اوپر گھمائیں، تہہ واپس کریں، اوپر واپس گھمائیں۔ مکمل مراکز ہر بار بحال ہو جاتے ہیں۔';

  @override
  String get stepFiveEdgePair => 'ونگ کو درمیانی کنارے سے جوڑیں';

  @override
  String get stepFiveEdgePairBody =>
      'سامنے ایک ونگ کو اس کے ملتے ہوئے درمیانی کنارے کے ساتھ سیدھ میں لائیں، اندرونی تہہ نیچے گھمائیں، ایک مختصر ٹریگر سے نامکمل کنارہ اندر لائیں، پھر اندرونی تہہ واپس گھمائیں۔';

  @override
  String get stepFiveEdgeLast => 'آخری کنارے';

  @override
  String get stepFiveEdgeLastBody =>
      'جب اندر لانے کے لیے کوئی خالی کنارہ نہ بچے تو ”تہہ، پلٹنا، تہہ“ استعمال کریں: چوڑا گھماؤ، مختصر ٹریگر اور واپسی کا چوڑا گھماؤ مکمل کنارے توڑے بغیر آخری کنارے جوڑ دیتے ہیں۔';

  @override
  String get stepFiveAsThree => 'اب یہ 3×3 ہے';

  @override
  String get stepFiveAsThreeBody =>
      'مراکز اور کنارے مکمل ہونے پر 5×5 ایک بڑے 3×3 کی طرح چلتا ہے۔ صرف بیرونی گھماؤ استعمال کریں اور تہہ بہ تہہ چلیں: سفید کراس اور کونے، درمیانی تہہ، پھر زرد تہہ۔ 5×5 میں ⁦PLL⁩ پیریٹی نہیں ہوتی۔';

  @override
  String get stepFiveEdgeParity => 'آخری کنارے کے ونگ بدلیں';

  @override
  String get stepFiveEdgeParityBack => 'ٹوٹا ہوا کنارہ پیچھے';

  @override
  String get stepFiveEdgeParityBody =>
      'کبھی آخری کنارے کے دو بیرونی ونگ بدلے ہوئے ہوتے ہیں، اس لیے وہ الٹا لگتا ہے: 5×5 کی واحد پیریٹی۔ اسے اوپر کی تہہ کے سامنے رکھیں اور اندرونی تہوں کا الگورتھم ایک بار چلائیں؛ باقی سب اپنی جگہ لوٹ آتا ہے۔';

  @override
  String get stepSixPieces => '6×6 کے ٹکڑے';

  @override
  String get stepSixPiecesBody =>
      '4×4 کی طرح 6×6 میں کوئی جما ہوا مرکز نہیں: ہر رخ کا رنگ سولہ مرکزی ٹکڑوں سے بنتا ہے، اس لیے پہلے کسی کونے سے رنگوں کی ترتیب دیکھیں۔ ہر کنارے کے چار ونگ ہیں: دو بیرونی اور دو اندرونی۔';

  @override
  String get stepSixSlices => 'گہری تہیں گھمانا';

  @override
  String get stepSixSlicesBody =>
      'چوڑے گھماؤ رخ سے دو یا تین تہیں ہلا سکتے ہیں۔ دوسری یا تیسری تہہ کے اندرونی گھماؤ مراکز اور کناروں کے لیے کام آتے ہیں۔';

  @override
  String get stepSixCenterBar => 'چار چار کی پٹیاں';

  @override
  String get stepSixCenterBarBody =>
      'چار ملتے ہوئے مرکزی ٹکڑوں کی قطاریں بنائیں اور اندرونی گھماؤ سے انہیں ساتھ ساتھ سرکائیں، ہر تہہ واپس کرتے جائیں، یہاں تک کہ رخ ایک ٹھوس 4×4 بلاک بن جائے۔';

  @override
  String get stepSixCenterSwap => 'ایک وقت میں ایک ٹکڑا';

  @override
  String get stepSixCenterSwapBody =>
      'تیسری تہہ گھمائیں، اوپر گھمائیں، تہہ واپس کریں، اوپر واپس گھمائیں: ایک مرکزی ٹکڑا ہلتا ہے جبکہ مکمل مراکز واپس آ جاتے ہیں۔ آخری دو مراکز کے لیے، جب کوئی پٹی نہ بیٹھے، یہی استعمال کریں۔';

  @override
  String get stepSixEdgePair => 'چار ٹکڑے، ایک کنارہ';

  @override
  String get stepSixEdgePairBody =>
      'گہری چوڑی تہہ سے ایک کنارے کے چاروں ونگ سامنے جمع کریں، ایک مختصر ٹریگر سے نامکمل کنارہ اندر لائیں، پھر چوڑی تہہ واپس گھمائیں۔';

  @override
  String get stepSixEdgeLast => 'آخری کنارے';

  @override
  String get stepSixEdgeLastBody =>
      'آخری کنارے ایک گہرے چوڑے گھماؤ اور اس کی واپسی کے درمیان مختصر ٹریگر سے جوڑیں، تاکہ مکمل کنارے جڑے رہیں۔ ایک ٹکڑا نکالنے کے لیے مکمل کنارہ کبھی نہ توڑیں۔';

  @override
  String get stepSixAsThree => 'اب یہ 3×3 ہے';

  @override
  String get stepSixAsThreeBody =>
      '4×4 مراکز اور جڑے ہوئے کناروں کے ساتھ 6×6 کو 3×3 کی طرح، تہہ بہ تہہ، صرف بیرونی گھماؤ سے حل کریں۔ آخر میں ایک الٹا یا دو بدلے ہوئے کنارے غلطی نہیں، پیریٹی ہے۔';

  @override
  String get stepSixOllParity => 'ایک الٹا کنارہ';

  @override
  String get stepSixOllParityBody =>
      'آخری تہہ میں اکیلا کنارہ جو الٹا لگے، پیریٹی ہے۔ اسے اوپر کی تہہ کے سامنے رکھیں اور لمبا الگورتھم چلائیں: یہ چاروں ونگ پلٹتا ہے، اوپر کے بائیں اور دائیں کنارے بھی بدلتا ہے، اور پہلی دو تہوں کو نہیں چھیڑتا۔';

  @override
  String get stepSixPllParity => 'دو بدلے ہوئے کنارے';

  @override
  String get stepSixPllParityBody =>
      'اگر بالکل آخر میں دو کنارے بدلے ہوئے لگیں تو انہیں اوپر کی تہہ کے سامنے اور پیچھے رکھیں اور اندرونی دوہرے گھماؤ کا مختصر الگورتھم چلائیں: دونوں کناروں کے چاروں ونگ جگہیں بدل لیتے ہیں۔';

  @override
  String get stepSixWingRule => 'چار ونگ یا دو؟';

  @override
  String get stepSixWingRuleBody =>
      '6×6 کا کنارہ 4 ونگ سے بنتا ہے۔ الٹا لگنے والا کنارہ ٹھیک کرنے سے پہلے غور سے دیکھیں: اگر سب 4 ونگ الٹے ہوں تو 3 تہوں والی عام ⁦OLL⁩ پیریٹی استعمال کریں؛ اگر صرف 2 اندرونی ونگ الٹے ہوں تو اندرونی ونگ کی پیریٹی۔ کیوب اندرونی ونگ والی صورت دکھا رہا ہے۔';

  @override
  String get stepSixInnerWingParity => 'دو اندرونی ونگ الٹے';

  @override
  String get stepSixInnerWingParityBody =>
      'یہاں سامنے اوپر والے کنارے کے بیرونی ونگ ٹھیک ہیں اور صرف 2 اندرونی ونگ الٹے ہیں۔ اس کنارے کو اوپر کی تہہ کے سامنے رکھیں اور صرف تیسری تہیں (⁦3R, 3L⁩) گھمائیں: اندرونی ونگ واپس پلٹ جاتے ہیں اور باقی کیوب حل شدہ رہتا ہے۔';

  @override
  String get stageTwoFirstLayer => 'نیچے کی تہہ بنائیں';

  @override
  String get stageTwoTopColor => 'اوپر کو ایک رنگ بنائیں';

  @override
  String get stageTwoFinish => 'کونے مکمل کریں';

  @override
  String get explainTwoFirstLayer =>
      'نیچے کی تہہ مکمل کریں: اس کے چاروں کونے آپس میں اور پہلو کے رنگوں سے ملتے ہوں۔';

  @override
  String get explainTwoTopColor =>
      'نیچے کی تہہ برقرار رکھتے ہوئے اوپر گھمائیں یہاں تک کہ اوپر کے چاروں اسٹیکر ایک ہی رنگ کے ہو جائیں۔';

  @override
  String get explainTwoFinish =>
      'کیوب مکمل کرنے کے لیے آخری کونے ان کی جگہ پر لائیں۔';

  @override
  String get tabSolve => 'حل کریں';

  @override
  String get tabScan => 'اسکین';

  @override
  String get tabAcademy => 'اکیڈمی';

  @override
  String get tabTrain => 'مشق';

  @override
  String get openCubeSolver => '3D کیوب اور حل کھولیں';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'مشق';

  @override
  String get trainSubtitle => 'ہر روز اپنی مہارت نکھاریں۔';

  @override
  String get settings => 'ترتیبات';

  @override
  String get settingsSoundHaptics => 'آواز اور وائبریشن';

  @override
  String get settingsSoundHapticsDesc =>
      'کیوب گھمانے پر کلک کی آواز اور وائبریشن۔';

  @override
  String get settingsAnimationSpeed => 'اینیمیشن کی طے شدہ رفتار';

  @override
  String get settingsAnimationSpeedDesc =>
      'چالیں چلتے وقت کیوب کتنی تیزی سے گھومے۔';

  @override
  String get settingsResetProgress => 'پیش رفت ری سیٹ کریں';

  @override
  String get settingsResetProgressDesc =>
      'اکیڈمی کے مکمل اسباق اور روزانہ سلسلہ مٹا دیں۔';

  @override
  String get resetProgressTitle => 'ساری پیش رفت ری سیٹ کریں؟';

  @override
  String get resetProgressBody =>
      'آپ کے مکمل اسباق اور روزانہ سلسلہ مٹ جائیں گے۔ یہ عمل واپس نہیں ہو سکتا۔';

  @override
  String get resetProgressDone => 'پیش رفت ری سیٹ ہو گئی۔';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get settingsPrivacyAds => 'رازداری اور اشتہارات';

  @override
  String get settingsPrivacyAdsDesc => 'اشتہارات کی رضامندی دیکھیں یا بدلیں۔';

  @override
  String get playbackPrevious => 'پیچھے';

  @override
  String get playbackNext => 'آگے';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count چالوں میں حل!',
      one: '1 چال میں حل!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'اگلا ورژن بنانے میں حصہ لیں';

  @override
  String get feedbackBody =>
      'کوئی فیچر تجویز کرنا چاہتے ہیں یا ⁦CubeMentor⁩ کے اگلے ورژن پر اثر ڈالنا چاہتے ہیں؟ ہمیں لکھیں:';

  @override
  String get feedbackEmailCopied =>
      'کوئی ای میل ایپ نہیں ملی، اس لیے ہم نے پتا کلپ بورڈ پر کاپی کر دیا۔';

  @override
  String get adWatchToUnlock => 'اشتہار دیکھیں';

  @override
  String get adLoading => 'مختصر ویڈیو لوڈ ہو رہی ہے…';

  @override
  String get adRewardNotEarned => 'کھولنے کے لیے پوری ویڈیو دیکھیں۔';

  @override
  String get adUnavailableFreePass =>
      'ابھی کوئی ویڈیو دستیاب نہیں — اس بار مفت کھول دیا گیا۔';

  @override
  String get settingsPrivacyAdsError =>
      'رازداری کے اختیارات نہیں کھل سکے۔ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get celebrateAnon => 'کیا بات ہے!';

  @override
  String get celebrateCubeSolved => 'کیوب حل ہو گیا!';

  @override
  String get celebrateDailyDone => 'روزانہ چیلنج مکمل!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '⁦$count / $limit⁩ چالیں',
      one: '⁦$count / 1⁩ چال',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'ہر اسکریمبل $limit یا اس سے کم چالوں میں حل ہو سکتا ہے',
      one: 'ہر اسکریمبل 1 یا اس سے کم چال میں حل ہو سکتا ہے',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'ابھی نہیں';

  @override
  String get settingsColorScheme => 'کیوب کے رنگوں کی ترتیب';

  @override
  String get colorSchemeWestern => 'مغربی';

  @override
  String get colorSchemeJapanese => 'جاپانی';

  @override
  String get colorSchemeWesternDesc => 'سفید کے سامنے زرد، نیلے کے سامنے سبز';

  @override
  String get colorSchemeJapaneseDesc => 'سفید کے سامنے نیلا، زرد کے سامنے سبز';

  @override
  String dailyYourTime(String time) {
    return 'آپ کا وقت: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'کیوب کے معائنے کے لیے آپ کے پاس $seconds سیکنڈ ہیں۔ الٹی گنتی شروع کرنے کے لیے دبائیں۔';
  }

  @override
  String get timerInspectTapReady => 'حل کرنے کے لیے تیار ہوں تو دبائیں';

  @override
  String timerInspectPlus2(int seconds) {
    return 'معائنہ $seconds سیکنڈ سے بڑھ گیا، اس لیے گھڑی خود چل پڑی: ⁦+2⁩ سیکنڈ جرمانہ';
  }

  @override
  String timerAvgOf(int count) {
    return '$count کی اوسط';
  }

  @override
  String get timerAvgNote => 'اوسط میں بہترین اور بدترین وقت شامل نہیں ہوتے';

  @override
  String get timerPbSub => 'بہترین اکیلا حل';

  @override
  String get timerPlus2Caption => '⁦+2⁩ سیکنڈ جرمانہ';

  @override
  String get timerDnfCaption => 'مکمل نہیں ہوا';

  @override
  String get timerDeleteCaption => 'یہ حل ہٹائیں';

  @override
  String get patternBullsEye => 'نشانہ';

  @override
  String get patternFramedCenter => 'فریم والا مرکز';

  @override
  String get patternBlockCheckerboard => 'بلاک شطرنجی';

  @override
  String get patternCubeInCubeInCube => 'کیوب کے اندر کیوب کے اندر کیوب';

  @override
  String get patternUnionJack => 'یونین جیک';

  @override
  String get patternKilt => 'کلٹ';

  @override
  String get patternSixTs => 'چھ ⁦T⁩';

  @override
  String get patternTwinPeaks => 'جڑواں چوٹیاں';

  @override
  String get patternSpiral => 'مرغولہ';

  @override
  String get patternTetris => 'ٹیٹرس';

  @override
  String get patternSpots => 'مرکزی دھبے';

  @override
  String get patternStripes => 'دھاریاں';

  @override
  String get patternAnaconda => 'ایناکونڈا';

  @override
  String get patternZigzag => 'زگ زیگ';

  @override
  String get patternFourSpots => 'چار دھبے';

  @override
  String get patternGreenMamba => 'سبز مامبا';

  @override
  String get patternPlusMinus => 'جمع تفریق';

  @override
  String guideStepCounter(int current, int total) {
    return 'قدم ⁦$current / $total⁩';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'چال ⁦$current / $total⁩';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'چال ⁦$current / $total⁩';
  }

  @override
  String get dailyStep1Title => 'قدم 1: اپنا کیوب بکھیریں';

  @override
  String get dailyStep2Title => 'قدم 2: کیوب حل کریں';

  @override
  String dailyPersonalBest(String time) {
    return 'ذاتی بہترین: $time';
  }

  @override
  String get dailyRecentDays => 'حالیہ دن';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن کا سلسلہ! آپ تو چھا گئے!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'کیوب بکھر گیا! اب اسے حل کریں';

  @override
  String get dailyCongratsTitle => 'مبارک ہو!';

  @override
  String dailyCongratsBody(String time) {
    return 'آپ نے آج کا چیلنج $time میں حل کیا۔';
  }

  @override
  String get dailyCongratsDone => 'چیلنج پر واپس';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پیٹرن',
      one: '1 پیٹرن',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'دوہرا گھماؤ · ⁦180°⁩';

  @override
  String get homeAcademy => 'اکیڈمی';

  @override
  String get homePatterns => 'شاندار پیٹرن';

  @override
  String get homePractice => 'ٹائمر اور روزانہ چیلنج';

  @override
  String get homeTapToPlay => '3D میں کھیلنے کے لیے کیوب دبائیں';

  @override
  String get homeScanSolveDesc => 'کیمرا یا ہاتھ سے اندراج';

  @override
  String get homeAcademyDesc => 'قدم بہ قدم اسباق';

  @override
  String get homePatternsDesc => 'حیرت انگیز 3D ڈیزائن';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن',
      one: '1 دن',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'آج کا چیلنج آپ کا منتظر ہے';

  @override
  String get scanChoiceSubtitle => 'کیسے شروع کرنا چاہیں گے؟';

  @override
  String get scanChoiceCamera => 'کیمرے سے اسکین کریں';

  @override
  String get scanChoiceCameraDesc => 'ہر رخ کیمرے کو دکھائیں اور حل پائیں۔';

  @override
  String get academyAllSizes => 'تمام سائز';

  @override
  String homeAcademyProgress(int done, int total) {
    return '$total میں سے $done اسباق مکمل';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • ⁦$done / $total⁩ مکمل';
  }

  @override
  String get lessonStageConcept => 'تصور';

  @override
  String get lessonStageExamples => 'مثالیں';

  @override
  String get lessonStagePractice => 'مشق';

  @override
  String get lessonStageNext => 'مکمل!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'مرحلہ $index، کل $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'مثال $index، کل $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'مشق $index، کل $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'سیدھا ”$lesson“ پر جائیں۔';
  }

  @override
  String get lessonFreePractice => 'آزاد مشق';

  @override
  String freePracticeBanner(String topic) {
    return 'آزادی سے مشق کریں: کیوب کو شروع سے ”$topic“ تک حل کریں!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return '”$face“ رخ کو تیر کے مطابق گھمائیں۔ اس کا مرکز اپنی جگہ رہتا ہے؛ صرف ارد گرد کے ٹکڑے چلتے ہیں۔';
  }

  @override
  String cueTrigger(String front) {
    return 'دائیں ہاتھ کا ٹریگر، ”$front“ آپ کی طرف: دایاں رخ اوپر، اوپر کی تہہ بائیں، دایاں رخ نیچے، اوپر کی تہہ واپس دائیں۔';
  }

  @override
  String get cueTriggerBack =>
      'لگاتار چھٹا ٹریگر کیوب کو بالکل پہلے جیسا کر دیتا ہے۔ چھ جادوئی عدد ہے!';

  @override
  String cueSliceInner(String face) {
    return 'صرف ”$face“ رخ کے ساتھ والی اندرونی تہہ گھمائیں۔ خود ”$face“ رخ نہیں ہلتا، اس لیے مراکز الگ ہو جاتے ہیں۔';
  }

  @override
  String cueSliceWide(String face) {
    return 'چوڑا گھماؤ: ”$face“ رخ اور اس کے ساتھ والی تہہ ایک موٹی تہہ کی طرح اکٹھے گھومتے ہیں۔';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'پورا کیوب گھمائیں تاکہ ”$top“ مرکز اوپر ہو اور ”$front“ مرکز آپ کی طرف ہو۔';
  }

  @override
  String get cueTurnTop =>
      'اگلے الگورتھم کی تیاری کے لیے تیر کے مطابق صرف اوپر کی تہہ گھمائیں۔';

  @override
  String get cueAlignTop =>
      'آخری چال: رنگ ملانے کے لیے اوپر کی تہہ گھمائیں۔ مکمل!';

  @override
  String cueCrossTop(String piece, String center) {
    return '”$piece“ کنارہ اوپر کی تہہ میں ہے۔ اوپر گھمائیں یہاں تک کہ یہ ”$center“ مرکز کے عین اوپر آ جائے، پھر اسے نیچے لانے کے لیے اس رخ کو دو بار گھمائیں۔';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return '”$piece“ کنارہ درمیانی تہہ میں پھنسا ہے۔ اسے اوپر اٹھائیں، ”$center“ مرکز کے اوپر سیدھ میں لائیں، پھر نیچے لے آئیں۔';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return '”$piece“ کنارہ اپنی جگہ پر ہے مگر الٹا ہے: اس کا سفید پہلو کی طرف ہے۔ اسے نکال کر اوپر لائیں، سفید اوپر کی طرف، پھر ”$center“ مرکز کے ساتھ نیچے لے آئیں۔';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return '⁦CFOP⁩ انداز: نیچے کی تہہ بھی گھوم سکتی ہے۔ ”$piece“ کنارہ اندر ڈالیں اور نیچے کی تہہ گھمائیں تاکہ وہ ”$center“ مرکز سے مل جائے۔';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'اوپر گھمائیں تاکہ ”$piece“ کونا اپنے خانے کے عین اوپر، ”$a“ اور ”$b“ پہلوؤں کے درمیان ہو۔ دائیں ہاتھ کا ٹریگر دہرائیں یہاں تک کہ وہ درست رخ میں بیٹھ جائے۔';
  }

  @override
  String cueCornerTwisted(String piece) {
    return '”$piece“ کونا اپنے خانے میں ہے مگر مڑا ہوا ہے۔ ایک ٹریگر اسے باہر نکالتا ہے (اس کی جگہ زرد کونا آ جاتا ہے)؛ اسی خانے پر دہراتے رہیں یہاں تک کہ وہ سفید نیچے کی طرف کر کے واپس بیٹھ جائے۔ اس کے پیچھے کیوب نہ گھمائیں۔';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'اوپر گھمائیں یہاں تک کہ ”$piece“ کنارہ ”$a“ مرکز سے مل جائے، پھر اسے نیچے دائیں، ”$a“ اور ”$b“ کے درمیان والے خانے میں بھیجیں۔';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'اوپر گھمائیں یہاں تک کہ ”$piece“ کنارہ ”$a“ مرکز سے مل جائے، پھر اسے نیچے بائیں، ”$a“ اور ”$b“ کے درمیان والے خانے میں بھیجیں۔';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return '”$piece“ کنارہ اپنے خانے میں ہے مگر الٹا ہے۔ اسے باہر اوپر نکالنے کے لیے وہاں ایک زرد کنارہ ڈالیں، پھر اسے دوبارہ ”$a“ اور ”$b“ کے درمیان ڈالیں۔';
  }

  @override
  String cueYellowLine(String front) {
    return 'زرد لکیر: اوپر گھمائیں تاکہ یہ بائیں سے دائیں ہو، ”$front“ اپنی طرف رکھیں، پھر زرد کراس کا الگورتھم کریں۔';
  }

  @override
  String cueYellowL(String front) {
    return 'زرد ⁦L⁩: اوپر گھمائیں تاکہ ⁦L⁩ پیچھے بائیں کی طرف ہو، ”$front“ اپنی طرف رکھیں، پھر الگورتھم کریں۔ یہ لکیر بن جاتی ہے۔';
  }

  @override
  String cueYellowDot(String front) {
    return 'صرف زرد مرکز زرد ہے: نقطہ۔ ”$front“ اپنی طرف رکھ کر الگورتھم ایک بار کریں تاکہ ⁦L⁩ بن جائے۔ نقطے کو تین چکر لگ سکتے ہیں، اس لیے جاری رکھیں۔';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'اوپر گھمائیں یہاں تک کہ ”$piece“ کنارہ ”$center“ مرکز سے مل جائے۔';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'دو ملے ہوئے کنارے پیچھے اور دائیں ہیں۔ ”$front“ اپنی طرف رکھ کر تبدیلی کریں: سامنے اور بائیں کنارے جگہ بدل لیتے ہیں۔';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'ملے ہوئے کنارے آمنے سامنے ہیں۔ ”$front“ اپنی طرف رکھ کر ایک بار تبدیلی کریں؛ اس کے بعد دو پڑوسی مل جاتے ہیں۔';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return '”$piece“ کونا پہلے ہی اپنی جگہ پر ہے۔ اسے سامنے دائیں رکھیں، ”$front“ اپنی طرف، اور باقی تین کونے گھمائیں۔';
  }

  @override
  String cueCornersNone(String front) {
    return 'ابھی کوئی زرد کونا اپنی جگہ پر نہیں۔ ”$front“ اپنی طرف رکھ کر ایک بار گھمائیں؛ اس کے بعد ایک کونا گھر پہنچ جاتا ہے۔';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'سامنے دائیں ”$piece“ کونے کو موڑیں: نیچے والا ٹریگر جوڑوں میں دہرائیں یہاں تک کہ اس کا زرد اوپر ہو جائے۔ نچلی تہیں فی الحال بکھری لگتی ہیں؛ وہ آخری کونے کے ساتھ واپس آ جاتی ہیں!';
  }

  @override
  String cueTwistFour(String piece) {
    return '”$piece“ کونے کو اس بار چار ٹریگر چاہییں۔ جاری رکھیں: زرد ہمیشہ دو یا چار کے بعد اوپر آتا ہے۔';
  }

  @override
  String get cueTwistNext =>
      'اگلا مڑا ہوا کونا سامنے دائیں لانے کے لیے صرف اوپر کی تہہ گھمائیں۔ اب پورا کیوب نہ گھمائیں!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'اوپر ”$piece“ کونے کو ”$edge“ کنارے سے جوڑیں، پھر جوڑے کو ”$a“ اور ”$b“ کے درمیان والے خانے میں ڈالیں۔';
  }

  @override
  String cueF2lStuck(String piece) {
    return '”$piece“ کونا غلط کنارے کے ساتھ اپنے خانے میں پھنسا ہے۔ پہلے اسے نکال کر اوپر لائیں، پھر جوڑیں اور ڈالیں۔';
  }

  @override
  String cueOllSune(String front) {
    return '”$front“ اپنی طرف رکھ کر زرد کونے اوپر کرنے کے لیے ⁦Sune⁩ کریں۔';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'اس بار ایک ⁦Sune⁩ کافی نہیں تھا۔ اوپر گھمائیں اور ”$front“ اپنی طرف رکھ کر دوبارہ ⁦Sune⁩ کریں۔';
  }

  @override
  String cuePllCorners(String front) {
    return 'دو کونے بدلنے ہیں۔ ایک جیسا جوڑا (ہیڈلائٹس) بائیں رکھیں، ”$front“ اپنی طرف، اور ⁦T-perm⁩ کریں۔';
  }

  @override
  String cuePllEdges(String piece) {
    return 'کونے مکمل ہیں۔ ”$piece“ کنارہ پیچھے رکھیں اور باقی تین کنارے ⁦U-perm⁩ سے گھمائیں۔';
  }

  @override
  String get cuePllNoEdge =>
      'ابھی اوپر کا کوئی کنارہ اپنے مرکز سے نہیں ملتا۔ کسی بھی طرف سے ایک بار ⁦U-perm⁩ کریں؛ اس کے بعد ایک مل جاتا ہے۔';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'اوپر کے دو پڑوسی کونے بدلنے ہیں۔ ایک جیسا جوڑا بائیں رکھیں، ”$front“ اپنی طرف، اور تبدیلی کریں۔';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'بدلنے والے دو کونے ترچھے ہیں۔ ”$front“ اپنی طرف رکھ کر ترچھی تبدیلی کریں۔';
  }

  @override
  String cueCenterCycle(String color) {
    return 'بھٹکے ہوئے ”$color“ مرکزی ٹکڑے کو تین ٹکڑوں کے چکر سے گھر لائیں: تہہ، اوپر، تہہ، پھر سب کچھ واپس۔';
  }

  @override
  String cueCenterBar(String color) {
    return '”$color“ مرکزی ٹکڑوں کی پوری پٹی غلط رخ پر ہے۔ اسے اندرونی تہہ سے اٹھائیں، اوپر گھمائیں اور واپس گھر لائیں۔';
  }

  @override
  String cueEdgePair(String piece) {
    return '”$piece“ کنارے کے دونوں ٹکڑے جوڑیں: انہیں سیدھ میں لائیں، تہہ گھمائیں، دائیں ہاتھ کی چالوں سے ایک بے جوڑ کنارہ اندر لائیں، پھر تہہ واپس کریں۔';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'آخری کنارے: ”$piece“ کنارے کو آخری دو کناروں کے الگورتھم سے جوڑیں، جو ہر مکمل کنارہ سلامت رکھتا ہے۔';
  }

  @override
  String cueParityOll(String front) {
    return '⁦OLL⁩ پیریٹی: اوپر کا ایک کنارہ الٹا ہے، جو 3×3 پر کبھی نہیں ہوتا۔ اسے سامنے رکھیں، ”$front“ اپنی طرف، اور عام ⁦OLL⁩ سے پہلے پیریٹی کا الگورتھم کریں۔';
  }

  @override
  String get cueParityPll =>
      '⁦PLL⁩ پیریٹی: اوپر کے دو کنارے بدلے ہوئے ہیں، جو 3×3 پر کبھی نہیں ہوتا۔ انہیں سامنے اور پیچھے رکھیں، پیریٹی کی تبدیلی کریں، پھر اوپر کو سیدھ میں لائیں۔';

  @override
  String cueParityFive(String front) {
    return 'کناروں کی پیریٹی: ایک کنارے کے دو بیرونی ونگ بدلے ہوئے ہیں، 5×5 کی واحد پیریٹی۔ اس کنارے کو سامنے رکھیں، ”$front“ اپنی طرف، اور الگورتھم ایک بار کریں۔';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'اندرونی ونگ کی پیریٹی: اوپر کے کنارے کے صرف 2 اندرونی ونگ الٹے ہیں۔ اسے سامنے رکھیں، ”$front“ اپنی طرف، اور صرف تیسری تہیں گھمائیں۔';
  }

  @override
  String get wingRuleAllFour => 'سب 4 ونگ الٹے';

  @override
  String get wingRuleAllFourFix => '3 تہوں والی ⁦OLL⁩ پیریٹی (⁦3Rw⁩)';

  @override
  String get wingRuleInnerTwo => 'صرف 2 اندرونی ونگ الٹے';

  @override
  String get wingRuleInnerTwoFix => 'اندرونی ونگ کی پیریٹی (⁦3R⁩)';

  @override
  String get onboardingSkip => 'چھوڑیں';

  @override
  String get onboardingNext => 'آگے';

  @override
  String get onboardingStart => 'شروع کریں';

  @override
  String get onboardingWhatTitle => 'آپ کا کیوب، سیکنڈوں میں حل۔';

  @override
  String get onboardingWhatBody =>
      '2×2 سے 6×6 تک ہر کیوب حل کریں، سیکھیں اور کھیلیں۔';

  @override
  String get onboardingScanTitle => 'کیمرا کریں، اسکین کریں، ہو گیا!';

  @override
  String get onboardingScanBody =>
      'کیمرا کیوب کی طرف کریں اور 3D حل کے ساتھ چلیں۔';

  @override
  String get onboardingLearnTitle => 'اکیڈمی میں سیکھیں';

  @override
  String get onboardingLearnBody =>
      'مختصر اسباق آپ کو صفر سے حل شدہ کیوب تک لے جاتے ہیں۔';

  @override
  String get scanChoiceManualDesc =>
      'ہر رخ کے رنگ ایک ایک اسٹیکر دبا کر درج کریں۔';

  @override
  String get scanChoiceManual => 'رنگ خود درج کریں';

  @override
  String get scanTryAgain => 'دوبارہ کوشش کریں';

  @override
  String get scanEditManually => 'رنگ ہاتھ سے درست کریں';

  @override
  String get crownExplain =>
      'تہہ کیوب کا ایک افقی حصہ ہے: پہلی تہہ نیچے والی سفید تہہ ہے، دوسری درمیانی تہہ اور تیسری اوپر والی زرد تہہ۔';

  @override
  String get lessonObjectiveHeading => 'آپ کا مقصد';

  @override
  String get dirRowTop => 'سامنے کے رخ کی اوپر کی قطار';

  @override
  String get dirRowBottom => 'سامنے کے رخ کی نیچے کی قطار';

  @override
  String get dirColumnRight => 'سامنے کے رخ کا دایاں کالم';

  @override
  String get dirColumnLeft => 'سامنے کے رخ کا بایاں کالم';

  @override
  String get solveChoiceTitle => 'آپ اسے کیسے حل کرنا چاہتے ہیں؟';

  @override
  String get solveChoiceFastDesc => 'سب سے مختصر حل، ایک ایک چال کر کے۔';

  @override
  String get solveChoiceGuidedDesc =>
      'تہہ بہ تہہ طریقہ ایک ایک قدم کر کے سیکھیں۔';

  @override
  String get guidedSolvedTitle => 'حل ہو گیا!';

  @override
  String get guidedSolvedBody => 'آپ نے ہر قدم مکمل کیا اور کیوب حل کر لیا۔';

  @override
  String get solveAgain => 'دوبارہ حل کریں';

  @override
  String get backToHome => 'ہوم پر واپس';

  @override
  String get dailyStatTime => 'آج کا وقت';

  @override
  String get dailyStatBest => 'ذاتی بہترین';

  @override
  String get dailyStatStreak => 'موجودہ سلسلہ';

  @override
  String get dailyStatBestStreak => 'سب سے لمبا سلسلہ';

  @override
  String get privacyPolicyTitle => 'رازداری کی پالیسی';

  @override
  String get settingsPrivacyPolicyDesc =>
      '⁦CubeMentor⁩ کیا محفوظ کرتا ہے اور اشتہارات کیا استعمال کرتے ہیں۔';

  @override
  String get privacyIntro =>
      '⁦CubeMentor⁩ بغیر اکاؤنٹ اور بغیر اپنے سرورز کے کام کرتا ہے۔ یہ صفحہ بتاتا ہے کہ آپ کی ڈیوائس پر کیا رہتا ہے اور ہمارا اشتہاری شراکت دار کیا استعمال کرتا ہے۔';

  @override
  String get privacyDataTitle => 'آپ کا ڈیٹا آپ کی ڈیوائس پر رہتا ہے';

  @override
  String get privacyDataBody =>
      'آپ کی زبان، ترتیبات، اسباق کی پیش رفت، حل کے اوقات اور روزانہ سلسلہ صرف اس ڈیوائس پر محفوظ ہوتے ہیں۔ ہمارے کوئی سرور نہیں، اس لیے یہ ہم تک کبھی نہیں پہنچتے۔ ایپ ہٹانے سے یہ مٹ جاتے ہیں۔';

  @override
  String get privacyCameraTitle => 'کیمرا';

  @override
  String get privacyCameraBody =>
      'کیمرا صرف کیوب اسکین کرتے وقت استعمال ہوتا ہے۔ اسٹیکروں کے رنگ پڑھنے کے لیے فریم آپ کی ڈیوائس پر ہی جانچے جاتے ہیں؛ کوئی تصویر یا ویڈیو نہ محفوظ ہوتی ہے نہ کہیں بھیجی جاتی ہے۔';

  @override
  String get privacyAdsTitle => 'اشتہارات';

  @override
  String get privacyAdsBody =>
      'ایپ ⁦Google AdMob⁩ کے اشتہارات دکھاتی ہے۔ ⁦Google⁩ اشتہارات دکھانے اور ناپنے کے لیے ڈیوائس کے شناخت کنندگان اور اشتہارات سے تعامل کا ڈیٹا استعمال کر سکتا ہے، جیسا کہ ⁦Google⁩ کی رازداری کی پالیسی میں بیان ہے۔ جہاں قانون کا تقاضا ہو وہاں پہلے آپ کی رضامندی لی جاتی ہے، اور آپ اسے ترتیبات میں بدل سکتے ہیں۔';

  @override
  String get privacyContactTitle => 'رابطہ';

  @override
  String privacyContactBody(String email) {
    return 'رازداری کے بارے میں سوالات؟ ہمیں لکھیں: ⁦$email⁩';
  }

  @override
  String get scanTurnLeftShort => 'بائیں گھمائیں';

  @override
  String get scanTurnRightShort => 'دائیں گھمائیں';

  @override
  String get scanTurnDownShort => 'نیچے گھمائیں';

  @override
  String get scanTurnUpShort => 'اوپر گھمائیں';

  @override
  String get scanFlipCube => 'کیوب پلٹیں (⁦180°⁩)';

  @override
  String get scanHoldStill => 'ہلائیں نہیں…';

  @override
  String get scanCaptured => 'تصویر لے لی!';

  @override
  String get scanSameFace => 'یہ رخ پہلے ہی اسکین ہو چکا ہے';

  @override
  String get scanPreviewBadge =>
      'پیش نظارہ · حتمی رنگ 6 رخوں کے بعد جانچے جاتے ہیں';

  @override
  String get scanRescanThisFace => 'یہ رخ دوبارہ اسکین کریں';

  @override
  String get scanStartOverTitle => 'نئے سرے سے شروع کریں؟';

  @override
  String get scanStartOverBody =>
      'اس سے اسکین کیے ہوئے سب 6 رخ مٹ جائیں گے۔ ایک رخ ٹھیک کرنے کے لیے صرف وہی دوبارہ اسکین کریں۔';

  @override
  String get scanZoomHint => 'رخ بڑا کر کے رنگ درست کرنے کے لیے اسے دبائیں';

  @override
  String get scanFaceEditorDone => 'ہو گیا';

  @override
  String get scanReportInaccurate => 'غلط اسکین کی اطلاع دیں';

  @override
  String get scanReportSaved =>
      'اسکینر بہتر بنانے میں مدد کے لیے اسکین اس ڈیوائس پر محفوظ کر لیا گیا۔';

  @override
  String get scanReportCopy => 'کاپی کریں';

  @override
  String get scanReportCopied => 'اسکین کا ڈیٹا کاپی ہو گیا';

  @override
  String get scanReportFailed => 'اسکین محفوظ نہیں ہو سکا۔';

  @override
  String get scanIssueInnerCenters =>
      'مرکز کے کچھ اسٹیکر غلط لگ رہے ہیں: ہر رنگ کے مراکز کی تعداد برابر ہونی چاہیے۔';

  @override
  String get scanIssueEdges =>
      'کناروں کے جھلملاتے اسٹیکر دیکھیں: ان کے رنگ نہیں ملتے۔';

  @override
  String solveTitle(int size) {
    return '$size×$size کا حل';
  }

  @override
  String get resetView => 'منظر ری سیٹ کریں';

  @override
  String get holdTitle => 'کیوب یوں پکڑیں';

  @override
  String get holdFlipBack =>
      'آپ نے آخر میں نیچے کا رخ اسکین کیا تھا۔ اوپر والا حصہ ایک بار اپنی طرف جھکائیں تاکہ پہلا اسکین شدہ رخ پھر آپ کی طرف ہو۔';

  @override
  String get holdPromptScanned =>
      'کیوب ویسے ہی پکڑیں جیسے پہلا رخ اسکین کرتے وقت پکڑا تھا: وہی رخ آپ کی طرف، وہی رخ اوپر۔';

  @override
  String get holdReady => 'تیار ہیں، حل کرتے ہیں';

  @override
  String get timerNewScramble => 'نیا اسکریمبل';

  @override
  String get introDetailsToggle => 'یہ کیسے کام کرتا ہے';

  @override
  String get glossaryDaisy =>
      'ڈیزی = زرد مرکز جس کے گرد چار سفید کنارے ہوں، پھول کی طرح۔';

  @override
  String get glossaryPetal =>
      'پنکھڑی = ان سفید کناروں میں سے ایک، جس کا سفید اسٹیکر اوپر کی طرف ہو۔';

  @override
  String get glossarySune =>
      '⁦Sune⁩ = 7 چالوں کے ایک مختصر الگورتھم کا نام جو اوپر کے کونے موڑتا ہے یہاں تک کہ اوپر سارا زرد ہو جائے۔';

  @override
  String get glossaryPerms =>
      '⁦T-perm, Y-perm, U-perm⁩ = وہ الگورتھم جو اوپر کے ٹکڑوں کی جگہیں بدلتے ہیں؛ حرف تبدیلی کی شکل کی طرف اشارہ کرتا ہے۔';

  @override
  String get glossaryHeadlights =>
      'ہیڈلائٹس = اوپر کی تہہ کے ایک پہلو پر ایک ہی رنگ کے دو اسٹیکر، گاڑی کی دو بتیوں کی طرح۔';

  @override
  String get glossaryParity =>
      'پیریٹی = ایسی صورت جو 3×3 میں کبھی نہیں ہوتی، جیسے ایک الٹا کنارہ۔ یہ آپ کی غلطی نہیں: ایک خاص الگورتھم اسے ٹھیک کرتا ہے۔';

  @override
  String get glossaryOllPll =>
      '⁦OLL⁩ = اوپر کا رخ سارا زرد بنانا۔ ⁦PLL⁩ = پھر اوپر کے ٹکڑوں کو ان کی جگہوں پر لانا۔';

  @override
  String get glossaryF2l =>
      '⁦F2L⁩ = پہلی دو تہیں: ہر سفید کونا اپنے درمیانی کنارے کے ساتھ اکٹھا جاتا ہے۔';

  @override
  String lessonMoveOf(int current, int total) {
    return 'چال ⁦$current / $total⁩';
  }

  @override
  String get patternSuperflipSub => 'ہر کنارہ الٹا';

  @override
  String get settingsDailyReminder => 'روزانہ یاد دہانی';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'جب آج کا چیلنج باقی ہو تو $time پر یاد دہانی';
  }

  @override
  String reminderEnabled(String time) {
    return 'ہر روز $time کی یاد دہانی لگ گئی';
  }

  @override
  String get reminderPermissionDenied =>
      'اطلاعات بند ہیں۔ یاد دہانی کے لیے فون کی ترتیبات میں ⁦CubeMentor⁩ کو اطلاعات کی اجازت دیں۔';

  @override
  String get reminderChannelName => 'روزانہ چیلنج کی یاد دہانی';

  @override
  String get reminderNotificationTitle => 'آپ کا روزانہ چیلنج منتظر ہے';

  @override
  String get reminderNotificationBody =>
      'نیا اسکریمبل تیار ہے۔ چند منٹ آپ کا سلسلہ جاری رکھیں گے!';

  @override
  String dailyReminderOffer(String time) {
    return 'کل کے چیلنج کے لیے $time پر یاد دلائیں؟';
  }

  @override
  String get dailyReminderOfferAction => 'یاد دلائیں';

  @override
  String get privacyRemindersTitle => 'یاد دہانیاں';

  @override
  String get privacyRemindersBody =>
      'روزانہ یاد دہانی تب تک بند رہتی ہے جب تک آپ اسے آن نہ کریں۔ اسے آپ کی ڈیوائس پر سسٹم طے کرتا ہے؛ ہمیں یا کسی اور کو کچھ نہیں بھیجا جاتا۔ آپ اسے ترتیبات میں کسی بھی وقت بند کر سکتے ہیں۔';

  @override
  String get privacyDiagnosticsTitle => 'کریش رپورٹس';

  @override
  String get privacyDiagnosticsBody =>
      'ایپ کی اپنی کوئی کریش رپورٹنگ سروس نہیں۔ اگر آپ نے فون کو استعمال اور تشخیص کا ڈیٹا ⁦Google⁩ سے شیئر کرنے کی اجازت دی ہے تو ⁦Google Play⁩ اپنی پالیسی کے تحت کریش اور کارکردگی کی رپورٹس لے سکتا ہے؛ ہم انہیں صرف مجموعی اعداد و شمار کے طور پر دیکھتے ہیں۔';

  @override
  String get patternPlaySteps => 'قدم بہ قدم چلائیں';

  @override
  String get patternPreviewHint =>
      'پیٹرن گھما کر ہر پہلو دیکھنے کے لیے گھسیٹیں';

  @override
  String get scanPaintHint =>
      'نیچے سے رنگ چنیں، پھر رنگنے کے لیے اسٹیکر دبائیں · قریب سے ترمیم کے لیے رخ دبا کر رکھیں';

  @override
  String get scanFaceEditorHint =>
      'رنگنے کے لیے اسٹیکر دبائیں · ارد گرد کی پٹیاں پڑوسی رخ دکھاتی ہیں';

  @override
  String get scanFriendlyRetry =>
      'ٹھیک نہیں آیا؟ کوئی بات نہیں، دوبارہ اسکین کر کے دیکھیں';

  @override
  String get scanScanAgain => 'دوبارہ اسکین کریں';

  @override
  String get solveSomethingWrong => 'کچھ گڑبڑ ہو گئی؟';

  @override
  String get solveRescanBody =>
      'شروع کیا اور کچھ گڈمڈ ہو گیا؟ ابھی دوبارہ اسکین کریں، حل اور بھی چھوٹا ملے گا!';

  @override
  String get solveRescanNow => 'ابھی اسکین کریں';

  @override
  String get solveKeepGoing => 'جاری رکھیں';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count چالوں میں حل!',
      one: '1 چال میں حل!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'پیٹرن $count چالوں میں مکمل!',
      one: 'پیٹرن 1 چال میں مکمل!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'خوبصورت! کیوب گھمائیں اور ہر طرف سے اس کا لطف لیں۔';

  @override
  String get solvedCelebrationBody => 'بہت خوب! ہر رخ پھر سے ایک رنگ کا ہے۔';

  @override
  String get celebrationContinue => 'زبردست!';

  @override
  String get homePlay3d => '3D میں کھیلیں';

  @override
  String get infoMore => 'مزید بتائیں';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مزید مفت اسباق اور پیٹرن کھل رہے ہیں…',
      one: '1 مزید مفت سبق یا پیٹرن کھل رہا ہے…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'اوپر: $top · سامنے: $front';
  }

  @override
  String get chunkTopTurn => 'اوپر گھمائیں';

  @override
  String get chunkCubeTurn => 'پورا کیوب گھمائیں';

  @override
  String get chunkRightTrigger => 'دایاں ہک';

  @override
  String get chunkLeftTrigger => 'بایاں ہک';

  @override
  String get chunkDownTrigger => 'کونا موڑ';

  @override
  String get chunkTuckIn => 'اندر بٹھانا';

  @override
  String get chunkHalfTurn => 'دوہرا گھماؤ';

  @override
  String get chunkYellowCross => 'کراس ساز';

  @override
  String get chunkSune => 'مچھلی چکر';

  @override
  String get chunkEdgeSwap => 'کنارہ بدل';

  @override
  String get chunkCornerCycle => 'کونوں کا جھولا';

  @override
  String get chunkEdgeRight => 'دائیں سرکاؤ';

  @override
  String get chunkEdgeLeft => 'بائیں سرکاؤ';

  @override
  String get chunkTPerm => '⁦T⁩ تبدیلی';

  @override
  String get chunkUPerm => 'کناروں کا جھولا';

  @override
  String get chunkYPerm => 'ترچھی چھلانگ';

  @override
  String get chunkCenterCycle => 'مرکز پھیر';

  @override
  String get chunkCenterBar => 'پٹی سرکاؤ';

  @override
  String get chunkEdgePair => 'کنارہ زپ';

  @override
  String get chunkEdgeLast => 'آخری زپ';

  @override
  String get chunkParity => 'الٹا کنارہ درستی';

  @override
  String get chunkPllParity => 'بدلے کنارے درستی';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · ⁦$index / $count⁩';
  }

  @override
  String get capCubeTurn =>
      'پورا کیوب تیر کے مطابق گھمائیں: تہیں جیسی ہیں ویسی رہتی ہیں۔';

  @override
  String get capTopTurn => 'اگلی چال کی تیاری کے لیے صرف اوپر کی تہہ گھمائیں۔';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'صرف اوپر گھمائیں یہاں تک کہ ”$piece“ کنارہ ”$center“ مرکز کے عین اوپر آ جائے۔';
  }

  @override
  String capCrossDrop(String center) {
    return '”$center“ پہلو کو دو بار گھمائیں: کنارہ سفید مرکز کے ساتھ نیچے اتر جاتا ہے۔';
  }

  @override
  String capCrossLift(String piece) {
    return 'غلط جگہ! ”$piece“ کنارے کو اوپر اٹھانے کے لیے اس پہلو کو دو بار گھمائیں۔';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return '”$piece“ کنارہ اوپر اٹھائیں: پہلو اوپر، اوپر کی تہہ گھومے، پہلو واپس نیچے۔';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return '”$piece“ کنارہ الٹا ہے۔ اسے نکالنے کے لیے سامنے کا رخ ایک بار گھمائیں۔';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'صرف اوپر گھمائیں یہاں تک کہ ”$piece“ کنارہ اوپر دائیں ہو اور اس کا سفید اسٹیکر دائیں طرف ہو۔';
  }

  @override
  String capCrossSideDown(String center) {
    return 'دایاں پہلو نیچے گھمائیں: کنارہ ”$center“ مرکز کے ساتھ آ جاتا ہے۔';
  }

  @override
  String get capCrossSideIn =>
      'سامنے کا رخ ایک بار گھمائیں: کنارہ سفید نیچے کی طرف کر کے بیٹھ جاتا ہے۔';

  @override
  String get capCrossSideRestore =>
      'دایاں پہلو واپس اوپر گھمائیں تاکہ پہلے سے رکھے ہوئے ٹکڑے گھر لوٹ آئیں۔';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'صرف اوپر گھمائیں یہاں تک کہ ”$piece“ کونا اپنے خانے کے اوپر، ”$a“ اور ”$b“ کے درمیان آ جائے۔';
  }

  @override
  String get capCornerTuck =>
      'اندر بٹھائیں: دایاں پہلو اوپر، اوپر کی تہہ ہٹائیں، دایاں پہلو نیچے۔ سفید نیچے پہنچ جاتا ہے۔';

  @override
  String get capCornerRepeat =>
      'وہی ٹریگر دوبارہ: ہر ایک کونے کو تھوڑا موڑتا ہے۔ خانہ سامنے دائیں رکھیں۔';

  @override
  String capCornerPop(String piece) {
    return '”$piece“ کونا اپنے خانے میں پھنسا ہے۔ یہ پہلا ٹریگر اسے نکال کر اوپر لاتا ہے۔';
  }

  @override
  String capCornerLast(String piece) {
    return 'آخری ٹریگر: ”$piece“ کونا سفید نیچے کی طرف کر کے بیٹھ جاتا ہے!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'صرف اوپر گھمائیں یہاں تک کہ ”$piece“ کنارے کا سامنے کا رنگ ”$center“ مرکز سے مل جائے۔';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'حصہ 1: ”$piece“ کنارے کو ہٹائیں اور خانے کا کونا اوپر اٹھائیں۔';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'حصہ 2: کونا واپس نیچے لائیں، اور کنارہ ”$a“ اور ”$b“ کے درمیان خانے میں بیٹھ جاتا ہے۔';
  }

  @override
  String capMiddlePopOut(String piece) {
    return '”$piece“ کنارہ اپنے خانے میں پھنسا ہے۔ اسے باہر نکالنے کے لیے اوپر کا کوئی بھی کنارہ اندر بھیجیں۔';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'اب ”$piece“ کنارہ اوپر ہے: اسے سیدھ میں لائیں اور پہلے کی طرح اندر بھیجیں۔';
  }

  @override
  String get capYellowAimL =>
      'صرف اوپر گھمائیں تاکہ زرد ⁦L⁩ پیچھے بائیں کی طرف ہو۔';

  @override
  String get capYellowAimLine =>
      'صرف اوپر گھمائیں تاکہ زرد لکیر بائیں سے دائیں ہو۔';

  @override
  String get capYellowDot => 'نقطہ: صرف زرد مرکز۔ ایک چکر اسے ⁦L⁩ بنا دیتا ہے۔';

  @override
  String get capYellowL => '⁦L⁩ شکل: یہ چکر اسے لکیر بنا دیتا ہے۔';

  @override
  String get capYellowLine => 'لکیر: ایک آخری چکر اور زرد کراس مکمل!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'صرف اوپر گھمائیں یہاں تک کہ دو کنارے مل جائیں، جیسے ”$piece“ کنارہ ”$center“ پر۔ دو مل گئے، ہاں!';
  }

  @override
  String get capEdgesSwap =>
      'پیچھے اور دائیں کنارے پہلے ہی ملتے ہیں: تبدیلی سامنے اور بائیں والے بدل دیتی ہے۔';

  @override
  String get capEdgesOpposite =>
      'صرف آمنے سامنے کے کنارے ملتے ہیں۔ یہاں سے ایک بار بدلیں، پھر دو پڑوسی مل جائیں گے۔';

  @override
  String capCornersHome(String piece) {
    return '”$piece“ کونا پہلے ہی گھر پر ہے۔ باقی تین گھومتے وقت اسے سامنے دائیں رکھیں۔';
  }

  @override
  String get capCornersNone =>
      'ابھی کوئی زرد کونا گھر پر نہیں۔ یہاں سے ایک چکر ایک کونے کو گھر پہنچا دیتا ہے۔';

  @override
  String capTwist(String piece) {
    return 'نیچے والا ٹریگر، دو بار: ”$piece“ کونا ایک قدم مڑتا ہے۔ زرد اوپر آنے تک جوڑوں میں دہرائیں۔';
  }

  @override
  String get capTwistKeepGoing =>
      'جاری رکھیں! نچلا حصہ ابھی بکھرا لگتا ہے؛ یہ آخری کونے کے ساتھ خود ٹھیک ہو جاتا ہے۔';

  @override
  String get capTwistDone => 'زرد اوپر ہے: یہ کونا مکمل!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return '”$piece“ کنارہ نیچے ہے مگر غلط جگہ پر۔ اسے اوپر اٹھائیں، ”$center“ مرکز کے اوپر سیدھ میں لائیں اور نیچے لے آئیں۔';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return '”$piece“ کنارہ اوپر ہے، مگر اس کا سفید پہلو کی طرف ہے۔ اسے اوپر دائیں لائیں، پھر دایاں پہلو نیچے، سامنے، دایاں پہلو اوپر: یہ ”$center“ مرکز کے ساتھ بیٹھ جاتا ہے۔';
  }

  @override
  String get stepCrossWrongSlot => 'کنارہ غلط جگہ پر';

  @override
  String get stepCrossFlipped => 'کنارہ اپنی جگہ پر الٹا';

  @override
  String get stepCrossTopSide => 'سفید پہلو کی طرف';

  @override
  String get stepCrossTopSideBody =>
      'اوپر کا وہ سفید کنارہ جس کا سفید اسٹیکر پہلو کی طرف ہو، دوہرے گھماؤ سے الٹا بیٹھے گا۔ اس کے بجائے اس کے دوسرے رنگ کا مرکز سامنے رکھیں اور اوپر گھمائیں یہاں تک کہ کنارہ اوپر دائیں ہو، سفید دائیں طرف۔ پھر دایاں پہلو نیچے گھمائیں، سامنے کا رخ ایک بار گھمائیں اور دایاں پہلو واپس اوپر گھمائیں۔';

  @override
  String get stepCornersFacing => 'سفید آپ کی طرف';

  @override
  String get stepCornersStuck => 'کونا نیچے پھنسا ہوا';

  @override
  String get stepMiddleStuck => 'کنارہ خانے میں پھنسا ہوا';

  @override
  String get stepYellowLine => 'صورت: لکیر';

  @override
  String get stepYellowL => 'صورت: ⁦L⁩ شکل';

  @override
  String get stepYellowDot => 'صورت: نقطہ';

  @override
  String get stepEdgesAdjacent => 'دو پڑوسی ملتے ہیں';

  @override
  String get stepEdgesOpposite => 'آمنے سامنے کے کنارے ملتے ہیں';

  @override
  String get stepCornersTwice => 'دو چکر';

  @override
  String get stepCornersNoneHome => 'ابھی کوئی کونا گھر پر نہیں';

  @override
  String get stepTwistMore => 'چار ٹریگر والا کونا';

  @override
  String get stepTwoSuneTwice => 'ایک کونا اوپر، آئینے میں';

  @override
  String get lessonChallengeTitle => 'اصلی کیوب کا چیلنج';

  @override
  String lessonChallenge(String stage) {
    return 'اگلے سبق سے پہلے اپنا کیوب بکھیر کر اسے ”$stage“ تک 5 بار حل کریں!';
  }

  @override
  String get lessonChallengeIntro =>
      'اپنا کیوب اٹھائیں اور اس سبق کی ہر چال 5 بار کریں، یہاں تک کہ ہاتھوں کو زبانی یاد ہو جائے۔';

  @override
  String get lessonChallengeScan => 'میرا اصلی کیوب اسکین کریں';

  @override
  String get lessonChallengeOnScreen => 'اسکرین پر بکھرا ہوا کیوب';

  @override
  String get lessonShowWord => 'نئے الفاظ دکھائیں';

  @override
  String get introAlgorithmsHeading => 'اس سبق کے الگورتھم';

  @override
  String get lessonReplay => 'سبق دوبارہ چلائیں';

  @override
  String get cubeSecretsTitle => 'کیوب کے راز';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دریافت',
      one: '1 دریافت',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      '⁦CubeMentor⁩ میں آخر تک دیکھی گئی ہر ویڈیو کیوب کا ایک نیا راز کھولتی ہے۔ آپ کتنے دریافت کریں گے؟';

  @override
  String get cubeSecretsCompare =>
      'دوستوں سے موازنہ کریں — شاید وہ آپ سے زیادہ راز کھول چکے ہوں، اور آپ ان کے راز جھانک کر دیکھ سکیں!';

  @override
  String cubeSecretsNumber(int number) {
    return 'راز نمبر $number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'اگلا راز: نمبر $number';
  }

  @override
  String get cubeSecretsNextBody =>
      'یہاں ایک نیا راز چھپا ہے، کھلنے کے انتظار میں۔';

  @override
  String cubeSecretsWatch(int number) {
    return 'راز نمبر $number کھولنے کے لیے ویڈیو دیکھیں';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'راز کھل گیا! (نمبر $number)';
  }

  @override
  String get cubeSecretsThanks =>
      'زبردست! دیکھنے کا شکریہ، آپ نے ابھی کیوب کا ایک بالکل نیا راز کھولا ہے!';

  @override
  String get cubeSecretsAwesome => 'زبردست!';

  @override
  String get cubeSecretsNoVideo =>
      'ابھی کوئی ویڈیو دستیاب نہیں۔ تھوڑی دیر میں دوبارہ کوشش کریں!';

  @override
  String get cubeSecretsAllFound =>
      'فی الحال آپ سب راز کھول چکے ہیں۔ کیوب گھماتے رہیں!';

  @override
  String get cubeSecret1 =>
      '⁦3×3⁩ کیوب کو ⁦43,252,003,274,489,856,000⁩ مختلف طریقوں سے بکھیرا جا سکتا ہے۔ ہر سیکنڈ میں ایک صورت دیکھیں تو تقریباً ⁦1.4⁩ ٹریلین سال لگیں گے: یعنی کائنات کی عمر سے لگ بھگ 100 گنا زیادہ!';

  @override
  String get cubeSecret2 =>
      'ہر بکھرا ہوا ⁦3×3⁩ زیادہ سے زیادہ 20 چالوں میں حل ہو سکتا ہے۔ 2010 میں اسے ثابت کرنے کے لیے گوگل کے فراہم کردہ کمپیوٹروں نے تقریباً 35 سال کے برابر حساب کیا!';

  @override
  String get cubeSecret3 =>
      '2024 میں مٹسوبشی الیکٹرک کے انجینئروں کے بنائے روبوٹ نے کیوب ⁦0.305⁩ سیکنڈ میں حل کیا: تقریباً پلک جھپکنے جتنا وقت!';

  @override
  String get cubeSecret4 =>
      'کیوب کے موجد ارنو روبک کو اپنی ہی پہیلی پہلی بار حل کرنے میں ایک مہینے سے زیادہ لگا۔';

  @override
  String get cubeSecret5 =>
      'چالوں کا کوئی بھی سلسلہ بار بار دہرائیں، کیوب ہمیشہ حل شدہ حالت میں لوٹ آتا ہے۔ سب سے لمبے سلسلے کو بھی زیادہ سے زیادہ ⁦1,260⁩ بار دہرانا پڑتا ہے!';

  @override
  String get cubeSecret6 =>
      'آنکھوں پر پٹی باندھ کر حل کرنے والے ماہر 60 سے زیادہ بکھرے کیوب یاد کرتے ہیں، پھر پٹی باندھ کر سب کو ایک گھنٹے سے کم میں حل کر دیتے ہیں۔';

  @override
  String get cubeSecret7 =>
      'کیوب کھول کر اس کے ٹکڑے بے ترتیب واپس لگائیں: 12 میں سے صرف 1 بار وہ حل ہونے کے قابل رہے گا۔';

  @override
  String get cubeSecret8 =>
      'صرف تقریباً 49 کروڑ حالتوں کو واقعی پوری 20 چالیں درکار ہوتی ہیں۔ 43 کوئنٹلین میں سے یہ لگ بھگ 90 ارب میں 1 ہے!';

  @override
  String get cubeSecret9 =>
      '2019 میں ⁦OpenAI⁩ کے سکھائے ہوئے روبوٹ ہاتھ نے ایک ہاتھ سے کیوب حل کرنا سیکھا، چاہے اس نے ربڑ کا دستانہ پہنا ہو یا کھلونا زرافہ اسے چھیڑ رہا ہو!';

  @override
  String get cubeSecret10 =>
      '1981 میں 12 سالہ پیٹرک بوسرٹ نے کیوب حل کرنے پر کتاب لکھی، اور اس کی دس لاکھ سے زیادہ کاپیاں بکیں!';

  @override
  String get cubeSecret11 =>
      '⁦R U R\' U\'⁩ لگاتار چھ بار کریں اور آپ کا کیوب ٹھیک وہیں لوٹ آئے گا جہاں سے چلا تھا۔ ابھی آزمائیں!';

  @override
  String get cubeSecret12 =>
      '2019 میں ⁦DeepCubeA⁩ نامی مصنوعی ذہانت نے کسی انسانی مشورے کے بغیر خود کیوب حل کرنا سیکھا، اور اکثر سب سے چھوٹا حل ڈھونڈ لیا۔';

  @override
  String get cubeSecret13 =>
      '2023 میں میکس پارک نے سرکاری مقابلے میں ⁦3×3⁩ کو ⁦3.13⁩ سیکنڈ میں حل کیا۔ اب بہترین کھلاڑیوں کو تقریباً 3 سیکنڈ ہی لگتے ہیں!';

  @override
  String get cubeSecret14 =>
      '”سپر فلپ“ میں ہر کنارہ الٹا ہوتا ہے جبکہ باقی سب حل شدہ لگتا ہے۔ 1995 میں یہ پہلی حالت بنی جس کے لیے پوری 20 چالیں ضروری ثابت ہوئیں۔';

  @override
  String get cubeSecret15 =>
      '2015 میں 14 سالہ لوکاس ایٹر مقابلے میں 5 سیکنڈ سے کم میں کیوب حل کرنے والے پہلے انسان بنے: ⁦4.90⁩!';

  @override
  String get cubeSecret16 =>
      '1995 میں اصلی سونے اور 185 قیراط کے قیمتی پتھروں سے بنے ⁦Masterpiece Cube⁩ کی قیمت 15 لاکھ ڈالر لگائی گئی۔';

  @override
  String get cubeSecret17 =>
      '1981 میں ریاضی دان صرف یہ ثابت کر سکے تھے کہ ہر کیوب 52 چالوں میں حل ہو سکتا ہے۔ اس عدد کو 20 تک لانے میں تقریباً 30 سال اور لگے۔';

  @override
  String get cubeSecret18 =>
      '2014 میں ⁦LEGO⁩ کے ٹکڑوں اور ایک اسمارٹ فون سے بنے روبوٹ ⁦CubeStormer 3⁩ نے کیوب ⁦3.253⁩ سیکنڈ میں حل کیا۔';

  @override
  String get cubeSecret19 =>
      '2017 میں فرانسیسی پہیلی ساز گریگوار فینِگ نے ⁦33×33×33⁩ کا کام کرنے والا کیوب بنایا، جس میں ⁦6,000⁩ سے زیادہ ٹکڑے ہیں!';

  @override
  String get cubeSecret20 =>
      'ارنو روبک نے 1974 میں پہلا کیوب لکڑی سے بنایا، تاکہ ڈیزائن کے طلبہ سمجھ سکیں کہ چیزیں ⁦3D⁩ میں کیسے حرکت کرتی ہیں۔';

  @override
  String get cubeSecret21 =>
      '1982 میں بوڈاپیسٹ میں ہونے والی پہلی عالمی چیمپئن شپ ⁦22.95⁩ سیکنڈ میں جیتی گئی۔ آج ہزاروں بچے اس سے تیز ہیں۔';

  @override
  String get cubeSecret22 =>
      'لوگ ایک ہی سانس میں پانی کے اندر بھی کیوب حل کر چکے ہیں، اور گنیز ورلڈ ریکارڈز حساب رکھتا ہے کہ سب سے زیادہ کس نے کیے۔';

  @override
  String get cubeSecret23 =>
      'چینی کھلاڑی چُوے جیان یُو نے تین کیوب ہوا میں اچھالتے ہوئے حل کر کے گنیز ورلڈ ریکارڈ بنایا!';

  @override
  String get cubeSecret24 =>
      'ٹونی فشر نے ایک دیو قامت ⁦3×3⁩ بنایا جس کی ہر سمت ⁦1.5⁩ میٹر سے لمبی ہے، اور وہ واقعی گھومتا ہے!';

  @override
  String get cubeSecret25 =>
      'پیروں سے کیوب حل کرنا 2019 تک باقاعدہ مقابلہ تھا، اور بہترین ”پیروں والے کھلاڑی“ 20 سیکنڈ سے بھی کم لیتے تھے!';

  @override
  String get cubeSecret26 =>
      'اگر کوئی صرف ایک کونے کو اپنی جگہ پر مروڑ دے تو کیوب کبھی حل نہیں ہو سکتا، چاہے آپ کتنی ہی چالیں چلیں۔';

  @override
  String get cubeSecret27 =>
      '⁦3×3⁩ پر آپ باقی سب کو چھیڑے بغیر صرف دو ٹکڑوں کی جگہ نہیں بدل سکتے: تبادلے ہمیشہ جوڑوں میں ہوتے ہیں۔';

  @override
  String get cubeSecret28 =>
      '2006 کی فلم ⁦“The Pursuit of Happyness”⁩ میں وِل اسمتھ کا کردار ٹیکسی میں کیوب حل کر کے اپنے ہونے والے باس کو متاثر کرتا ہے۔';

  @override
  String get cubeSecret29 =>
      'پکسار کی فلم ⁦WALL-E⁩ (2008) میں ننھا روبوٹ ⁦EVE⁩ کو کیوب دکھاتا ہے، اور وہ پل بھر میں اسے حل کر دیتی ہے۔';

  @override
  String get cubeSecret30 =>
      '2014 میں گوگل نے کیوب کی 40ویں سالگرہ ایسے ڈوڈل سے منائی جسے آپ سچ مچ گھما کر کھیل سکتے تھے۔';

  @override
  String get cubeSecret31 =>
      'سب سے مقبول تیز طریقے کو مشہور کرنے والی جیسیکا فریڈرِک یونیورسٹی کی پروفیسر ہیں جو ڈیجیٹل تصویروں میں چھپے پیغامات پر تحقیق کرتی ہیں۔';

  @override
  String get cubeSecret32 =>
      '1976 میں تیروتوشی ایشیگے نے جاپان میں تقریباً ہو بہو ایسا ہی کیوب پیٹنٹ کرایا، جو انہوں نے بالکل اپنے طور پر ایجاد کیا تھا۔';

  @override
  String get cubeSecret33 =>
      '1972 میں، جب ⁦3×3⁩ موجود بھی نہیں تھا، لیری نکولس نے ⁦2×2⁩ پہیلی پیٹنٹ کرائی جس کے ٹکڑے مقناطیس سے جڑے رہتے تھے۔';

  @override
  String get cubeSecret34 =>
      '”کم سے کم چالیں“ کے مقابلے میں سب سے چھوٹا حل ڈھونڈنے کے لیے ایک گھنٹہ، قلم اور کاغذ ملتا ہے۔ ریکارڈ صرف 16 چالوں کا ہے!';

  @override
  String get cubeSecret35 =>
      'بے ترتیب بکھرے زیادہ تر کیوبز کا سب سے چھوٹا حل ٹھیک 18 چالوں کا ہوتا ہے۔';

  @override
  String get cubeSecret36 =>
      'اگر صرف چوتھائی گھماؤ گنے جائیں، یعنی آدھا گھماؤ دو چالیں ہو، تو ہر کیوب 26 چالوں میں حل ہو سکتا ہے۔ یہ 2014 میں ثابت ہوا۔';

  @override
  String get cubeSecret37 =>
      '⁦4×4⁩ کیوب کی تقریباً ⁦7.4 × 10^45⁩ حالتیں ہیں: یہ 46 ہندسوں کا عدد ہے!';

  @override
  String get cubeSecret38 =>
      'سرکاری مقابلوں کے سب سے بڑے کیوب ⁦7×7⁩ کی حالتیں اتنی زیادہ ہیں کہ ان کی تعداد 161 ہندسوں میں لکھی جاتی ہے۔';

  @override
  String get cubeSecret39 =>
      '2013 میں ماٹس فالک ⁦5.55⁩ کے ساتھ مقابلے میں 6 سیکنڈ کی حد توڑنے والے پہلے شخص بنے۔';

  @override
  String get cubeSecret40 =>
      '2018 میں یوشینگ ڈو نے کیوب ⁦3.47⁩ سیکنڈ میں حل کیا، اور یہ عالمی ریکارڈ تقریباً پانچ سال قائم رہا۔';

  @override
  String get cubeSecret41 =>
      '⁦2×2⁩ کا عالمی ریکارڈ آدھے سیکنڈ سے بھی نیچے آ چکا ہے۔ پلک جھپکی اور منظر گیا!';

  @override
  String get cubeSecret42 =>
      'پٹی باندھ کر حل کرنے والے بہترین کھلاڑی ⁦3×3⁩ کو یاد کرنے سمیت کل 15 سیکنڈ سے کم میں حل کر لیتے ہیں!';

  @override
  String get cubeSecret43 =>
      'پٹی باندھ کر کھیلنے والے ٹکڑوں کو حروف میں اور حروف کو مزاحیہ لفظوں اور کہانیوں میں بدلتے ہیں، تاکہ پورا اسکریمبل یاد رہے۔';

  @override
  String get cubeSecret44 =>
      '2016 میں روبوٹ ⁦Sub1 Reloaded⁩ ایک سیکنڈ سے کم میں کیوب حل کرنے والی پہلی مشین بنا: ⁦0.637⁩!';

  @override
  String get cubeSecret45 =>
      '2018 میں ⁦MIT⁩ کے دو طلبہ نے ایسا روبوٹ بنایا جس نے کیوب ⁦0.38⁩ سیکنڈ میں حل کیا۔';

  @override
  String get cubeSecret46 =>
      'آسکر فان ڈیونٹر نے 2011 میں ⁦17×17×17⁩ کا کام کرنے والا کیوب ڈیزائن کیا، جس کا ہر ٹکڑا ⁦3D⁩ پرنٹر پر چھاپا گیا۔';

  @override
  String get cubeSecret47 =>
      'جب مرکزوں پر بنی تصویر کا رخ بھی اہم ہو تو ⁦3×3⁩ کی حالتیں عام کیوب سے ⁦2,048⁩ گنا زیادہ ہو جاتی ہیں۔';

  @override
  String get cubeSecret48 =>
      'میگامنکس کے 12 رخ اور تقریباً ⁦10^68⁩ حالتیں ہیں: یہ 69 ہندسوں کا عدد ہے۔';

  @override
  String get cubeSecret49 =>
      '⁦2×2⁩ کیوب کی ⁦3,674,160⁩ حالتیں ہیں، اور ہر ایک زیادہ سے زیادہ 11 چالوں میں حل ہو سکتی ہے۔';

  @override
  String get cubeSecret50 =>
      'ریاضی دان کیوب سے ”گروپ تھیوری“ پڑھاتے ہیں: ریاضی کی وہ شاخ جو ملائے اور واپس کیے جا سکنے والے عملوں کے بارے میں ہے۔';

  @override
  String get cubeSecret51 =>
      'حل شدہ کیوب سے 18 مختلف چالیں چلی جا سکتی ہیں، اور صرف دو چالوں کے بعد ہی 243 مختلف حالتیں بن جاتی ہیں۔';

  @override
  String get cubeSecret52 =>
      'صرف ایک کنارے کو اپنی جگہ پر الٹ دینے سے بھی ⁦3×3⁩ حل ہونا ناممکن ہو جاتا ہے، جب تک آپ اسے واپس نہ پلٹیں۔';

  @override
  String get cubeSecret53 =>
      '⁦4×4⁩ میں کوئی مرکز جما ہوا نہیں ہوتا۔ اسی لیے بڑے کیوبز میں ”پیریٹی“ ہوتی ہے: ایسی عجیب صورتیں جو ⁦3×3⁩ پر کبھی نہیں آ سکتیں۔';

  @override
  String get cubeSecret54 =>
      '⁦3×3⁩ پر مرکز کبھی آپس میں جگہ نہیں بدلتے۔ اسی لیے معیاری کیوب پر سفید ہمیشہ زرد کے سامنے والی سمت ہوتا ہے۔';

  @override
  String get cubeSecret55 =>
      'نیٹ فلکس کی دستاویزی فلم ⁦“The Speed Cubers”⁩ (2020) چیمپئن فیلکس زیمڈیگز اور میکس پارک کی دوستی کی کہانی سناتی ہے۔';

  @override
  String get cubeSecret56 =>
      'آسٹریلوی کھلاڑی فیلکس زیمڈیگز نے 2010 کی دہائی میں ⁦3×3⁩ کے عالمی ریکارڈ بار بار توڑے۔';

  @override
  String get cubeSecret57 =>
      'کیوب پہلی بار 1977 میں ہنگری میں ”جادوئی کیوب“ کے نام سے فروخت ہوا۔';

  @override
  String get cubeSecret58 =>
      'کیوب 1980 میں دنیا بھر میں فروخت ہونے لگا، اور تب سے کروڑوں بک چکے ہیں: یہ تاریخ کے سب سے زیادہ بکنے والے کھلونوں میں سے ہے۔';

  @override
  String get cubeSecret59 =>
      '1983 میں کیوب کو ہفتے کی صبح کا اپنا کارٹون بھی ملا، جس میں وہ چہرے والا جادوئی کیوب تھا۔';

  @override
  String get cubeSecret60 =>
      'کیوب نیویارک کے میوزیم آف ماڈرن آرٹ کے ڈیزائن کے مجموعے میں شامل ہے۔';

  @override
  String get cubeSecret61 =>
      'سرکاری مقابلے کرانے والی ورلڈ کیوب ایسوسی ایشن 2004 میں قائم ہوئی۔ تب سے لاکھوں لوگ مقابلوں میں حصہ لے چکے ہیں۔';

  @override
  String get cubeSecret62 =>
      'کیوب کے سرکاری مقابلے 100 سے زیادہ ملکوں میں ہوتے ہیں۔';

  @override
  String get cubeSecret63 =>
      'سب سے تیز کھلاڑی حل کرتے ہوئے ہر سیکنڈ میں 10 سے زیادہ گھماؤ کرتے ہیں۔';

  @override
  String get cubeSecret64 =>
      'بہترین کھلاڑی صرف ایک ہاتھ سے ⁦3×3⁩ کو 7 سیکنڈ سے کم میں حل کر سکتے ہیں۔';

  @override
  String get cubeSecret65 =>
      'مقبول تیز طریقے اپنے موجدوں کے نام پر ہیں: ⁦Roux⁩ ژیل رو کے نام پر، اور ⁦ZZ⁩ زبیگنیو زبوروسکی کے نام پر۔';

  @override
  String get cubeSecret66 =>
      'تیز طریقے ⁦CFOP⁩ میں صرف آخری تہہ کے 78 الگورتھم ہیں: 57 ⁦OLL⁩ کے لیے اور 21 ⁦PLL⁩ کے لیے۔';

  @override
  String get cubeSecret67 =>
      'ابتدائی طریقے میں تقریباً 100 چالیں لگتی ہیں۔ ⁦CFOP⁩ والے تیز کھلاڑی اوسطاً صرف 55 سے 60 چالیں لیتے ہیں۔';

  @override
  String get cubeSecret68 =>
      'جیسیکا فریڈرِک نے اپنا تیز طریقہ 1997 ہی میں انٹرنیٹ پر شیئر کر دیا تھا، اور یہ آج بھی سب سے مقبول ہے۔';

  @override
  String get cubeSecret69 =>
      'ہربرٹ کوسیمبا کا 1992 کا دو مرحلوں والا الگورتھم کسی بھی کیوب کے لیے تقریباً 20 چالوں کا حل پل بھر میں ڈھونڈ لیتا ہے۔';

  @override
  String get cubeSecret70 =>
      'چالوں کے حروف، جیسے ⁦R⁩، ⁦U⁩ اور ⁦F⁩، ریاضی دان ڈیوڈ سنگ ماسٹر نے 1980 کے آس پاس متعارف کرائے۔';

  @override
  String get cubeSecret71 =>
      'شطرنجی نمونے کے لیے صرف تین چالیں کافی ہیں: ⁦M2 E2 S2⁩۔';

  @override
  String get cubeSecret72 =>
      'کھلاڑی اپنے پسندیدہ الگورتھمز کو مزے دار نام دیتے ہیں، جیسے ⁦Sune⁩، ⁦Niklas⁩ اور ⁦T-perm⁩۔';

  @override
  String get cubeSecret73 =>
      'مقابلے میں ٹائمر چلنے سے پہلے کیوب کو دیکھنے کے لیے 15 سیکنڈ ملتے ہیں، لیکن آپ اسے گھما نہیں سکتے۔';

  @override
  String get cubeSecret74 =>
      'مقابلے کا ٹائمر تب چلتا ہے جب آپ اس کے پیڈ سے ہاتھ اٹھاتے ہیں، اور تب رکتا ہے جب دونوں ہاتھ واپس رکھتے ہیں۔';

  @override
  String get cubeSecret75 =>
      '”5 کی اوسط“ میں سب سے اچھا اور سب سے برا وقت نکال دیا جاتا ہے، اور باقی تین کی اوسط لی جاتی ہے۔';

  @override
  String get cubeSecret76 =>
      'تقریباً 2016 سے زیادہ تر تیز کیوبز کے اندر مقناطیس ہوتے ہیں۔ وہ تہوں کو صفائی سے اپنی جگہ بیٹھنے میں مدد دیتے ہیں۔';

  @override
  String get cubeSecret77 =>
      'تیز کیوب کے ہر مرکز کے ڈھکن کے نیچے ایک پیچ اور اسپرنگ چھپا ہوتا ہے، اس لیے آپ اسے کس یا ڈھیلا کر سکتے ہیں۔';

  @override
  String get cubeSecret78 =>
      'تیز کھلاڑی کیوب میں خاص سلیکون تیل لگاتے ہیں تاکہ وہ زیادہ تیزی اور روانی سے گھومے۔';

  @override
  String get cubeSecret79 =>
      'بلوٹوتھ والے اسمارٹ کیوب آپ کا ہر گھماؤ فون کی ایپ کو بھیجتے ہیں۔';

  @override
  String get cubeSecret80 =>
      'تیز کھلاڑی پورا کیوب بہت کم گھماتے ہیں۔ اس کے بجائے وہ ”انگلیوں کے کرتب“ سے تہوں کو جھٹکا دیتے ہیں۔';

  @override
  String get cubeSecret81 =>
      '⁦Square-1⁩ گھمانے پر اپنی شکل بدلتا ہے، اس لیے پہلے اسے دوبارہ مکعب بنانا پڑتا ہے۔';

  @override
  String get cubeSecret82 =>
      '⁦Clock⁩ ایسا سرکاری مقابلہ ہے جس میں گھومنے والا کوئی رخ ہی نہیں: آپ ڈائل گھماتے اور پن دباتے ہیں۔';

  @override
  String get cubeSecret83 =>
      'پیرامنکس اہرام کی شکل کی پہیلی ہے جس کی ⁦933,120⁩ حالتیں ہیں، اس کی آسان نوکیں گنے بغیر۔';

  @override
  String get cubeSecret84 =>
      '⁦Mirror Blocks⁩ ایسا ⁦3×3⁩ ہے جس کی ہر سمت ایک ہی رنگ کی ہے۔ اسے ٹکڑوں کی شکل اور سائز دیکھ کر حل کیا جاتا ہے۔';

  @override
  String get cubeSecret85 =>
      '⁦Void Cube⁩ ایسا ⁦3×3⁩ ہے جس میں مرکز سرے سے نہیں ہوتے: ہر رخ کے سوراخ سے آر پار نظر آتا ہے۔';

  @override
  String get cubeSecret86 =>
      '⁦Gear Cube⁩ پر ایک رخ گھمانے سے پوری پہیلی کے گرد لگے چھوٹے گیئر گھومتے ہیں۔';

  @override
  String get cubeSecret87 =>
      '⁦Floppy Cube⁩ ایک ہی تہہ والا چپٹا ⁦3×3⁩ ہے، اس لیے یہ گھمانے والی پہلی پہیلی کے طور پر بہترین ہے۔';

  @override
  String get cubeSecret88 =>
      'جاپان میں بہت سے کیوبز کی رنگوں کی ترتیب مختلف ہے: سفید کے سامنے زرد کے بجائے نیلا ہوتا ہے۔';

  @override
  String get cubeSecret89 =>
      'فنکار سینکڑوں کیوبز سے دیو قامت پورٹریٹ بناتے ہیں، اور ہر کیوب کو ایسے گھماتے ہیں کہ اس کا رخ تصویر کے چند پکسل بن جائے۔';

  @override
  String get cubeSecret90 =>
      'کیوب کے بہت سے عالمی ریکارڈ نوعمروں نے بنائے ہیں۔';

  @override
  String get cubeSecret91 =>
      '⁦2×2⁩ میں مرکز بالکل نہیں ہوتے، اس لیے کسی بھی کونے کو اپنی جگہ پر جما ہوا مانا جا سکتا ہے۔';

  @override
  String get cubeSecret92 =>
      '⁦3×3⁩ میں 26 ٹکڑے نظر آتے ہیں: 8 کونے، 12 کنارے اور 6 مرکز۔';

  @override
  String get cubeSecret93 =>
      'کونے پر 3 اسٹیکر، کنارے پر 2 اور مرکز پر صرف 1 ہوتا ہے: ⁦3×3⁩ پر کل 54 اسٹیکر۔';

  @override
  String get cubeSecret94 =>
      'ہنگری میں اصل کیوب کا نام ⁦“Bűvös kocka”⁩ تھا، جس کا ہنگیرین زبان میں مطلب ہے ”جادوئی کیوب“۔';

  @override
  String get cubeSecret95 =>
      '2020 میں ارنو روبک نے اپنی ایجاد کی کہانی پر ⁦“Cubed”⁩ نامی کتاب لکھی۔';

  @override
  String get cubeSecret96 =>
      'پیرامنکس، میگامنکس، ⁦Square-1⁩ اور ⁦Clock⁩ سب سرکاری مقابلوں کی پہیلیاں ہیں، ⁦2×2⁩ سے ⁦7×7⁩ تک کے کیوبز کے ساتھ۔';

  @override
  String get cubeSecret97 =>
      'سرکاری مقابلوں میں ہر اسکریمبل کمپیوٹر بناتا ہے، اس لیے کوئی بھی پہلے سے اسی کیوب کی مشق نہیں کر سکتا۔';

  @override
  String get cubeSecret98 =>
      '⁦3×3⁩ میں 6 رنگ ہیں، اور ہر رنگ کے سامنے والی سمت کا رنگ کبھی نہیں بدلتا۔';

  @override
  String get cubeSecret99 =>
      'کھلاڑی اپنے بہترین وقت کو ⁦PB⁩ کہتے ہیں، یعنی ⁦personal best⁩: ذاتی بہترین۔';

  @override
  String get cubeSecret100 =>
      'آپ کیوب کو کسی بھی سمت سے حل کر سکتے ہیں: مرکزوں کے رنگ ہمیشہ بتاتے ہیں کہ ہر ٹکڑا کہاں کا ہے۔';

  @override
  String coachRepeatOf(int count, int total) {
    return '$total میں سے $count';
  }

  @override
  String get coachMessyBottom =>
      'نچلا حصہ بکھرا لگتا ہے — جاری رکھیں، یہ خود ٹھیک ہو جاتا ہے!';

  @override
  String get coachYellowDone => 'زرد رخ مکمل!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'اصلی حل $number، کل $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'ہر اصلی حل کے بعد ایک ستارہ لگائیں: ⁦$count/$total⁩';
  }

  @override
  String get challengeAllDone => 'سب 5 مکمل! آپ سچے کیوبر ہیں!';

  @override
  String get holdFlipYellowTitle => 'زرد کو اوپر پلٹیں';

  @override
  String get holdFlipYellowBody =>
      'پورا کیوب گھمائیں تاکہ زرد مرکز اوپر اور سفید نیچے ہو۔ پورے حل کے دوران اسے یوں ہی رکھیں، بالکل اکیڈمی کی طرح۔';

  @override
  String get cubeSecretsDiscoveredTitle => 'دریافت شدہ راز';

  @override
  String get stepTwoFlip => 'اسے پلٹیں';

  @override
  String get stepTwoFlipBody =>
      'سفید رخ مکمل ہے! کیوب پلٹیں: سفید نیچے، زرد اوپر۔ اب وہ کونے گنیں جن کا زرد اوپر ہے: کوئی نہیں، ایک یا دو۔ اس کے بعد ایک مزے کی چال آتی ہے جو سب کو زرد کر دیتی ہے۔';

  @override
  String get stepCornersRight => 'سفید دائیں طرف';

  @override
  String get stepMiddleWrongSlot => 'کنارہ غلط خانے میں';

  @override
  String get stepMiddleWrongSlotBody =>
      'بغیر زرد کا کنارہ کسی دوسرے کنارے کے خانے میں ہو سکتا ہے۔ اسے باہر اوپر نکالنے کے لیے اوپر کا کوئی بھی کنارہ اس خانے میں بھیجیں، پھر اسے سیدھ میں لا کر اس کی اپنی جگہ ڈالیں۔';

  @override
  String get stepTwistThree => 'تین کونے مڑے ہوئے';

  @override
  String get stepTwistAll => 'چاروں مڑے ہوئے';

  @override
  String get stepF2lWhiteUp => 'سفید اوپر کی طرف';

  @override
  String get stepF2lWhiteUpBody =>
      'جس کونے کا سفید اوپر ہو وہ ابھی اندر نہیں جا سکتا۔ خانہ اٹھائیں، اوپر دو بار گھمائیں اور خانہ واپس رکھیں: اب سفید پہلو کی طرف ہے اور کونا اور کنارہ ایک جوڑا ہیں۔ پھر جوڑا ڈالیں۔';

  @override
  String get stepF2lSplit => 'کونا اور کنارہ الگ الگ';

  @override
  String get stepF2lSplitBody =>
      'اگر کونا اور اس کا کنارہ اوپر الگ الگ ہوں تو ڈالنے سے پہلے انہیں جوڑیں۔ خالی خانہ استعمال کریں: اسے اٹھائیں، دونوں ٹکڑے ملانے کے لیے اوپر گھمائیں اور خانہ واپس رکھیں۔ جب وہ جوڑے کی طرح ساتھ ساتھ ہوں تو انہیں ڈال دیں۔';

  @override
  String get stepF2lStuck => 'ٹکڑا خانے میں پھنسا ہوا';

  @override
  String get stepF2lStuckBody =>
      'خانے میں پھنسا یا غلط ٹکڑے کے ساتھ جڑا کونا یا کنارہ پہلے باہر آنا چاہیے۔ ایک مختصر چال سے اسے اوپر اٹھائیں، پھر جوڑیں اور کسی بھی جوڑے کی طرح ڈالیں۔';

  @override
  String get stepOllNoneUp => 'کوئی زرد کونا اوپر نہیں';

  @override
  String get stepOllNoneUpBody =>
      'کسی کونے کا زرد اوپر نہیں؟ اوپر گھمائیں یہاں تک کہ سامنے بائیں کونے کا زرد بائیں طرف ہو، پھر ⁦Sune⁩ کریں۔ دوبارہ گنیں اور اگلے ⁦Sune⁩ کے لیے پکڑیں: زرد اوپر والا اکیلا کونا سامنے بائیں آتا ہے۔';

  @override
  String get stepOllTwoUp => 'دو زرد کونے اوپر';

  @override
  String get stepOllTwoUpBody =>
      'دو کونوں کا زرد اوپر ہے؟ اوپر گھمائیں یہاں تک کہ سامنے بائیں کونے کا زرد آپ کی طرف ہو، پھر ⁦Sune⁩ کریں۔ دوبارہ گنیں اور دہرائیں؛ زیادہ سے زیادہ تین بار۔';

  @override
  String get stepPllDiagonal => 'ہیڈلائٹس نہیں';

  @override
  String get stepPllDiagonalBody =>
      'کسی پہلو پر ہیڈلائٹس نہ ہوں تو دو ترچھے کونے بدلنے ہیں: کسی بھی طرف سے ⁦Y-perm⁩ کریں۔ پھر کنارے دیکھیں: اگر ابھی مکمل نہیں تو ⁦U-perm⁩ سے مکمل کریں۔';

  @override
  String get stepPllUTwice => 'کنارے الٹی سمت میں';

  @override
  String get stepPllNoEdge => 'کوئی کنارہ نہیں ملتا';

  @override
  String get stepBigCenterBar => 'ایک مرکز بنائیں';

  @override
  String get stepBigCenterBarBody =>
      'دو ملتے ہوئے مرکزی ٹکڑے جوڑ کر پٹی بنائیں، اندرونی تہہ سے اسے اس کے رخ پر سرکائیں، اوپر گھمائیں اور تہہ واپس لائیں۔ ایک مرکز بنائیں، پھر اس کے سامنے والا، پھر درمیان کے گرد چار۔';

  @override
  String get stepLastTwoCenters => 'آخری دو مراکز';

  @override
  String get stepLastTwoCentersBody =>
      'جب صرف دو مراکز بچیں تو ان کے درمیان پوری پٹیاں بدلیں: پٹی کو اندرونی تہہ سے اوپر سرکائیں، اوپر آدھا چکر گھمائیں اور پٹی واپس سرکائیں۔ باقی چار مراکز مکمل رہتے ہیں۔';

  @override
  String get stepEdgeFlipped => 'الٹا ونگ';

  @override
  String get stepEdgeFlippedBody =>
      'کبھی ملتا ہوا ونگ الٹا ہوتا ہے، اس کے رنگ غلط طرف ہوتے ہیں اور دونوں جڑ نہیں سکتے۔ پہلے ”ونگ پلٹ“ سے اس کنارے کو اپنی جگہ پر پلٹیں، پھر معمول کے مطابق جوڑیں: تہہ، کنارہ اندر، تہہ واپس۔';

  @override
  String get stepParityCorners => 'دو کونے بدلے ہوئے';

  @override
  String get stepParityCornersBody =>
      'صرف اوپر کے دو کونے بدلے ہوئے لگتے ہیں اور کچھ نہیں؟ یہ بھی ⁦PLL⁩ پیریٹی ہے۔ انہیں سامنے رکھیں، بدلے کناروں کی درستی کریں، اوپر گھمائیں تاکہ وہ دائیں چلے جائیں، پھر ⁦T-perm⁩ سے مکمل کریں۔';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return '”$piece“ کنارہ درمیانی تہہ کے غلط خانے میں ہے۔ اسے باہر نکالنے کے لیے اوپر کا کوئی بھی کنارہ اس خانے میں بھیجیں، پھر سیدھ میں لا کر ”$a“ اور ”$b“ کے درمیان ڈالیں۔';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'کسی زرد کونے کا رخ اوپر نہیں۔ اوپر گھمائیں تاکہ سامنے بائیں کونے کا زرد بائیں طرف ہو، ”$front“ اپنی طرف، اور ⁦Sune⁩ کریں۔';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'دو زرد کونے اوپر کی طرف ہیں۔ اوپر گھمائیں تاکہ سامنے بائیں کونے کا زرد آپ کی طرف ہو، ”$front“ اپنی طرف، اور ⁦Sune⁩ کریں۔';
  }

  @override
  String get cuePllEdgesAgain =>
      'تینوں کنارے الٹی سمت گھوم گئے۔ مکمل پہلو پیچھے رکھیں اور ⁦U-perm⁩ ایک بار اور کریں۔';

  @override
  String cueEdgeFlipped(String piece) {
    return '”$piece“ ونگ الٹا ہے اور ابھی جڑ نہیں سکتا۔ ”ونگ پلٹ“ سے کنارے کو اپنی جگہ پر پلٹیں، پھر جوڑیں: تہہ، کنارہ اندر، تہہ واپس۔';
  }

  @override
  String get cueParityCorners =>
      'چھپی ہوئی ⁦PLL⁩ پیریٹی: صرف دو کونے بدلے ہوئے لگتے ہیں۔ انہیں سامنے رکھیں، بدلے کناروں کی درستی کریں، پھر اوپر کے ایک گھماؤ اور ⁦T-perm⁩ سے مکمل کریں۔';

  @override
  String capMiddlePopWrong(String piece) {
    return '”$piece“ کنارہ غلط خانے میں ہے۔ اسے باہر نکالنے کے لیے اوپر کا کوئی بھی کنارہ اندر بھیجیں۔';
  }

  @override
  String get chunkEdgeFlip => 'ونگ پلٹ';

  @override
  String get holdPillHint => '3D کیوب کو اس منظر پر واپس لانے کے لیے دبائیں';

  @override
  String get algorithmPractice => 'الگورتھم کی مشق';

  @override
  String get algorithmPracticeAgain => 'دوبارہ مشق';

  @override
  String lessonExampleDone(int index) {
    return 'مثال $index مکمل — بہت خوب!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'مشق $index مکمل — کمال کر دیا!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'سامنے دائیں کونے کو نکال کر واپس بٹھاتا ہے: چار چالوں کا وہ نمونہ جس پر زیادہ تر الگورتھم بنے ہیں۔';

  @override
  String get algoPurposeRightTrigger =>
      'سامنے دائیں خانے کے اوپر والے کونے کو نیچے کی تہہ میں لاتا ہے؛ حل ہونے تک دہرائیں۔';

  @override
  String get algoPurposeLeftTrigger =>
      'سامنے بائیں خانے کے اوپر والے کونے کو نیچے کی تہہ میں لاتا ہے؛ حل ہونے تک دہرائیں۔';

  @override
  String get algoPurposeDownTrigger =>
      'سامنے دائیں اوپر والے کونے کو اپنی جگہ پر موڑتا ہے؛ زرد اوپر ہونے تک دہرائیں۔';

  @override
  String get algoPurposeEdgeRight =>
      'اوپر سامنے والے کنارے کو درمیانی تہہ کے دائیں خانے میں ڈالتا ہے۔';

  @override
  String get algoPurposeEdgeLeft =>
      'اوپر سامنے والے کنارے کو درمیانی تہہ کے بائیں خانے میں ڈالتا ہے۔';

  @override
  String get algoPurposeYellowCross =>
      'اوپر کے کنارے پلٹ کر زرد نقطے، ⁦L⁩ یا لکیر کو زرد کراس بنا دیتا ہے۔';

  @override
  String get algoPurposeSune =>
      'نیچے کی تہیں توڑے بغیر اوپر کے تین کونے ایک ساتھ موڑ کر زرد اوپر مکمل کرتا ہے۔';

  @override
  String get algoPurposeEdgeSwap =>
      'سامنے اور بائیں کے اوپر والے کنارے بدلتا ہے جبکہ باقی زرد کراس اپنی جگہ رہتا ہے۔';

  @override
  String get algoPurposeCornerCycle =>
      'اوپر کے تین کونوں کو دائرے میں گھماتا ہے جبکہ سامنے دائیں کونا اپنی جگہ رہتا ہے۔';

  @override
  String get algoPurposeTPerm =>
      'نیچے کی تہوں کو چھیڑے بغیر اوپر کے دو ساتھ ساتھ کونے (اور دو کنارے) بدلتا ہے۔';

  @override
  String get algoPurposeTPermTwo =>
      'نیچے کی تہہ کو چھیڑے بغیر اوپر کے دو ساتھ ساتھ کونے بدلتا ہے۔';

  @override
  String get algoPurposeYPerm =>
      'نیچے کی تہوں کو چھیڑے بغیر اوپر کے دو ترچھے کونے (اور دو کنارے) بدلتا ہے۔';

  @override
  String get algoPurposeYPermTwo =>
      'نیچے کی تہہ کو چھیڑے بغیر اوپر کے دو ترچھے کونے بدلتا ہے۔';

  @override
  String get algoPurposeUPerm =>
      'اوپر کے تین کنارے گھماتا ہے جبکہ چاروں کونے اپنی جگہ رہتے ہیں۔';

  @override
  String get algoPurposeCenterBar =>
      'مرکزی ٹکڑوں کی پٹی اوپر سے سامنے کے مرکز میں سرکاتا ہے، پھر تہہ واپس رکھ دیتا ہے۔';

  @override
  String get algoPurposeCenterCycle =>
      'مکمل مراکز توڑے بغیر کوئی کم ٹکڑا اندر لانے کے لیے تین مرکزی ٹکڑے گھماتا ہے۔';

  @override
  String get algoPurposeEdgePair =>
      'کنارے کے دو ملتے ہوئے ٹکڑوں کو ایک کنارے میں جوڑ کر محفوظ کر دیتا ہے، اور مراکز سلامت رہتے ہیں۔';

  @override
  String get algoPurposeEdgeLast =>
      'آخری دو کنارے ایک ساتھ جوڑتا ہے جبکہ مراکز حل شدہ رہتے ہیں۔';

  @override
  String get algoPurposeEdgeFlip =>
      'سامنے دائیں کنارے کو اپنی جگہ پر پلٹتا ہے تاکہ اس کے ٹکڑے جڑ سکیں۔';

  @override
  String get algoPurposeOllParity =>
      'اوپر کا ایک اکیلا کنارہ پلٹتا ہے، ایسی صورت جو 3×3 میں کبھی نہیں ہو سکتی (⁦OLL⁩ پیریٹی)۔';

  @override
  String get algoPurposeFiveParity =>
      '5×5 کا وہ آخری کنارہ ٹھیک کرتا ہے جو نہیں جڑتا، اس کے دو بیرونی ٹکڑے بدل کر۔';

  @override
  String get algoPurposePllParity =>
      'سامنے اور پیچھے کے اوپر والے کنارے بدلتا ہے، ایسی تبدیلی جو 3×3 میں کبھی نہیں ہو سکتی (⁦PLL⁩ پیریٹی)۔';
}
