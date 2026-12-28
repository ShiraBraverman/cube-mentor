// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      '2×2 dan 6×6 gacha har qanday kubikni skanerlang, tering va mukammal oʻzlashtiring.';

  @override
  String get chooseCubeSize => 'Kubikni tanlang';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Boshlovchi';

  @override
  String get cubeLevel3 => 'Klassik';

  @override
  String get cubeLevel4 => 'Murakkab';

  @override
  String get cubeLevel5 => 'Ekspert';

  @override
  String get cubeLevel6 => 'Usta';

  @override
  String get carouselPrevious => 'Oldingi kubik';

  @override
  String get carouselNext => 'Keyingi kubik';

  @override
  String get chooseMode => 'Nima qilmoqchisiz?';

  @override
  String get modePlayground => '3D maydoncha';

  @override
  String get modePlaygroundDesc =>
      'Qavatlarni burang, aralashtiring va yurishlarni 3D da qayta koʻring.';

  @override
  String get modeScanSolve => 'Skanerlash va terish';

  @override
  String get modeScanSolveDesc =>
      'Kubikni kamera bilan skanerlang va yechimini oling.';

  @override
  String get modeAcademy => 'Akademiya';

  @override
  String get modeAcademyDesc =>
      'Interaktiv darslar bilan qadamma-qadam oʻrganing.';

  @override
  String get language => 'Til';

  @override
  String get languageSearch => 'Tillarni qidirish';

  @override
  String get languageNoResults => 'Qidiruvingizga mos til topilmadi.';

  @override
  String playgroundTitle(int size) {
    return '$size×$size maydoncha';
  }

  @override
  String get scramble => 'Aralashtirish';

  @override
  String get reset => 'Asliga qaytarish';

  @override
  String get undo => 'Bekor qilish';

  @override
  String get speed => 'Tezlik';

  @override
  String get xray => 'Rentgen: kubik ichini koʻrish';

  @override
  String get prime => 'Shtrix';

  @override
  String get wide => 'Keng';

  @override
  String layer(int index) {
    return '$index-qavat';
  }

  @override
  String get cubeRotations => 'Kubikni aylantirish';

  @override
  String get play => 'Ijro etish';

  @override
  String get pause => 'Pauza';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta yurish',
      one: '1 ta yurish',
      zero: 'Yurishlar yoʻq',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Terilgan';

  @override
  String get scrambled => 'Aralashtirilgan';

  @override
  String get orbitHint =>
      'Burish uchun qatorni suring · Aylantirib koʻrish uchun fonni suring';

  @override
  String get notationPad => 'Yurish tugmalari';

  @override
  String get solve => 'Terish';

  @override
  String get solving => 'Terilmoqda…';

  @override
  String get solveFast => 'Tez terish';

  @override
  String get solveLearn => 'Qadamma-qadam oʻrganish';

  @override
  String get solveModeGuided => 'Koʻrsatmali (3 qavat)';

  @override
  String get solveModeFast => 'Tez (optimal)';

  @override
  String solveUnavailable(int size) {
    return '$size×$size yechuvchisi keyingi yangilanishda qoʻshiladi.';
  }

  @override
  String get solveAlreadySolved => 'Kubik allaqachon terilgan.';

  @override
  String solveFailed(String reason) {
    return 'Bu kubikni terib boʻlmaydi ($reason).';
  }

  @override
  String get solveEngineMissing => 'Yechish moduli bu qurilmada mavjud emas.';

  @override
  String get solveComplete => 'Terildi! Barakalla.';

  @override
  String solveSummary(int count) {
    return '$count ta yurish';
  }

  @override
  String get nextMove => 'Keyingi yurish';

  @override
  String get previousMove => 'Oldingi yurish';

  @override
  String get halfTurnHalfway =>
      'Zoʻr, yarmi bajarildi! Qoʻsh burilish (180°) uchun yana bir marta burang.';

  @override
  String get wideTurnInner =>
      'Ajoyib! Endi keng burilishni tugatish uchun yonidagi ichki qavatni suring.';

  @override
  String get wideTurnOuter =>
      'Ajoyib! Endi keng burilishni tugatish uchun yonidagi tashqi qavatni suring.';

  @override
  String get wideTurnMore =>
      'Ajoyib! Keng burilishni tugatish uchun strelka boʻyicha qavatlarni bittadan suring.';

  @override
  String get guideSwipeHint =>
      'Strelka ostidagi qavatni u koʻrsatgan tomonga suring yoki «Keyingi»ni bosing.';

  @override
  String get guideRotateHint =>
      'Butun kubikni strelka koʻrsatgandek aylantiring: «Keyingi»ni bosing.';

  @override
  String get guideWrongMove =>
      'Bu boshqa burilish, hechqisi yoʻq! Yoritilgan strelkaga qarab burang.';

  @override
  String get guideExit => 'Koʻrsatmadan chiqish';

  @override
  String get colorWhite => 'oq';

  @override
  String get colorYellow => 'sariq';

  @override
  String get colorGreen => 'yashil';

  @override
  String get colorBlue => 'koʻk';

  @override
  String get colorRed => 'qizil';

  @override
  String get colorOrange => 'toʻq sariq';

  @override
  String get phaseOptimal2x2 => 'Optimal yechim';

  @override
  String get phaseKociemba1 => '1-bosqich · Boʻlaklarni toʻgʻri qaratish';

  @override
  String get phaseKociemba2 => '2-bosqich · Kubikni yakunlash';

  @override
  String get phaseLblCross => 'Oq xoch';

  @override
  String get phaseLblCorners => 'Birinchi qavat burchaklari';

  @override
  String get phaseLblMiddle => 'Oʻrta qavat qirralari';

  @override
  String get phaseLblYellowCross => 'Sariq xoch';

  @override
  String get phaseLblYellowEdges => 'Sariq xoch qirralarini moslash';

  @override
  String get phaseLblYellowCorners => 'Sariq burchaklarni joylashtirish';

  @override
  String get phaseLblYellowCornersOrient => 'Sariq burchaklarni toʻgʻri burish';

  @override
  String get crownFirst => 'Birinchi qavat';

  @override
  String get crownSecond => 'Ikkinchi qavat';

  @override
  String get crownThird => 'Uchinchi qavat';

  @override
  String get crownFirstGoal => 'Oq tomon va birinchi qavat';

  @override
  String get crownSecondGoal => 'Oʻrta qavat';

  @override
  String get crownThirdGoal => 'Sariq tomon va oxirgi qavat';

  @override
  String get subStepGoal11 =>
      'Oq xoch tering: har bir oq qirra yonidagi markaz rangiga ham mos kelsin.';

  @override
  String get subStepGoal12 =>
      'Oq tomonni va butun birinchi qavatni tugatish uchun 4 ta oq burchakni oʻz uyachalariga joylang.';

  @override
  String get subStepGoal21 =>
      'Birinchi qavatni buzmasdan oʻrta qavatning 4 ta qirrasini joylang.';

  @override
  String get subStepGoal31 => 'Oxirgi qavatda sariq xoch tering.';

  @override
  String get subStepGoal32 =>
      'Har biri oʻz yon markaziga mos kelguncha sariq xoch qirralarini almashtiring.';

  @override
  String get subStepGoal33 =>
      '4 ta sariq burchakni toʻgʻri joylariga olib boring, ular hali burilib turgan boʻlsa ham.';

  @override
  String get subStepGoal34 =>
      'Barcha stikerlar mos kelib, kubik terilguncha har bir sariq burchakni joyida burang.';

  @override
  String get explainOptimal2x2 =>
      'Barcha 2×2 holatlarini qidirib topilgan eng qisqa yechim.';

  @override
  String get explainKociemba1 =>
      'Barcha boʻlaklarni toʻgʻri qarating va oʻrta qavat qirralarini oʻrta qavatga yigʻing.';

  @override
  String get explainKociemba2 =>
      'Faqat shu holatni saqlaydigan U, D va yarim burilishlar bilan yakunlang.';

  @override
  String get explainLblOrient =>
      'Butun kubikni oq markaz pastga qaraydigan qilib aylantiring.';

  @override
  String explainLblCrossEdge(String piece) {
    return '«$piece» qirrani oq markaz yoniga tushiring, yon rangi ham mos kelsin.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Moychechak: «$piece» qirrani gulbarg kabi, oq rangi yuqoriga qaragan holda sariq markaz yoniga koʻtaring.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return '«$piece» gulbarg oʻz yon rangidagi markaz ustiga aniq kelguncha yuqori qavatni burang.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return '«$piece» qirrani oq markazga tushirish uchun oʻsha tomonni ikki marta (180°) burang: oq xochning yana bir tarmogʻi tayyor.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return '«$piece» burchak notoʻgʻri joyda qolib ketgan. Uni R U R\' U\' bilan yuqoriga chiqaring.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return '«$piece» burchak oʻz uyachasi ustiga kelguncha yuqori qavatni burang.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return '«$piece» burchak joyiga tushguncha R U R\' U\' ni takrorlang.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return '«$piece» qirra oʻrta qavatda, lekin notoʻgʻri turibdi. Uni yuqoriga chiqaring.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Yuqori qavatni shunday burangki, «$piece» qirraning yon rangi oʻz markaziga mos kelsin.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return '«$piece» qirrani oʻngga joylang: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return '«$piece» qirrani chapga joylang: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Keyingi algoritm uchun sariq shaklni toʻgʻrilab, yuqori qavatni burang.';

  @override
  String get explainLblYellowCrossAlg =>
      'F R U R\' U\' F\' bilan sariq xoch tering.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Sariq qirralarni markazlariga moslash uchun yuqori qavatni burang.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Sariq qirralarni R U R\' U R U2 R\' U bilan almashtiring.';

  @override
  String get explainLblYellowCornersAlg =>
      'Sariq burchaklarni U R U\' L\' U R\' U\' L bilan aylantirib, joylariga olib boring.';

  @override
  String get explainLblNextCorner =>
      'Keyingi terilmagan sariq burchakni old-oʻngga keltirish uchun yuqori qavatni burang.';

  @override
  String get explainLblCornerTwist =>
      'Sariq yuqoriga qaraguncha R\' D\' R D ni takrorlang. Pastki qism oxirida oʻzi tiklanadi.';

  @override
  String get explainLblFinalAlign =>
      'Kubikni yakunlash uchun yuqori qavatni burang.';

  @override
  String scanTitle(int size) {
    return '$size×$size ni skanerlash';
  }

  @override
  String get scanManualInput => 'Ranglarni qoʻlda kiritish';

  @override
  String get scanUseCamera => 'Kamera bilan skanerlash';

  @override
  String scanFaceProgress(int current, int total) {
    return '$current-tomon, jami $total';
  }

  @override
  String get faceUp => 'Yuqori tomon';

  @override
  String get faceRight => 'Oʻng tomon';

  @override
  String get faceFront => 'Old tomon';

  @override
  String get faceDown => 'Pastki tomon';

  @override
  String get faceLeft => 'Chap tomon';

  @override
  String get faceBack => 'Orqa tomon';

  @override
  String get scanHintFront =>
      'Kubikni istalgan tomoni bilan oʻzingizga qarating. Bu sizning old tomoningiz: skanerlash davomida yuqorida doim oʻsha tomon tursin.';

  @override
  String get scanHintRight =>
      'Old tomondan boshlab, oʻng tomon sizga qarashi uchun butun kubikni bir marta chapga aylantiring.';

  @override
  String get scanHintBack =>
      'Old tomondan boshlab, butun kubikni ikki marta chapga aylantiring.';

  @override
  String get scanHintLeft =>
      'Old tomondan boshlab, butun kubikni bir marta oʻngga aylantiring.';

  @override
  String get scanHintUp =>
      'Old tomondan boshlab, yuqori qismini oʻzingizga egib, kameraga qarating.';

  @override
  String get scanHintDown =>
      'Old tomondan boshlab, pastki qismini oʻzingizga egib, kameraga qarating.';

  @override
  String get scanAlignHint => 'Tomonni toʻliq koʻrsating, surat oʻzi olinadi';

  @override
  String get scanCapture => 'Tomonni suratga olish';

  @override
  String get scanGlareTip =>
      'Yorugʻlik aks etyapti: kubikni biroz eging yoki tepadagi chiroqni toʻsish uchun telefonni uning ustida tuting.';

  @override
  String get scanDimTip =>
      'Juda qorongʻi: yorugʻroq joyga oʻting yoki fonarni yoqing.';

  @override
  String get scanTorch => 'Fonar';

  @override
  String get scanGuideLabel =>
      'Skanerlash koʻrsatmasi: skanerlangan tomonlar rangli. Qayta skanerlash uchun skanerlangan tomonni bosing.';

  @override
  String get scanTapToRescan =>
      'Qayta skanerlash uchun skanerlangan tomonni bosing.';

  @override
  String get scanCameraMissing => 'Bu qurilmada kamera topilmadi.';

  @override
  String get scanCameraDenied =>
      'Kameraga ruxsat berilmadi. Ranglarni baribir qoʻlda kiritishingiz mumkin.';

  @override
  String get scanCameraFailed => 'Kamera ishga tushmadi.';

  @override
  String get scanAllGood => 'Barcha stikerlar toʻgʻri koʻrinadi.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta stiker notoʻgʻri koʻrinadi',
      one: '1 ta stiker notoʻgʻri koʻrinadi',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Nimadir mos kelmayapti';

  @override
  String scanIssueColors(int count) {
    return 'Har bir rang aynan $count marta uchrashi kerak.';
  }

  @override
  String get scanIssueCenters => 'Ikki markazning rangi bir xil.';

  @override
  String get scanIssuePieces =>
      'Miltillayotgan stikerlarni tekshiring: ranglari bir-biriga mos emas.';

  @override
  String get scanIssueTwist =>
      'Miltillayotgan stikerlarni tekshiring: bitta burchak burilib qolganga oʻxshaydi.';

  @override
  String get scanIssueFlip =>
      'Miltillayotgan stikerlarni tekshiring: bitta qirra agʻdarilganga oʻxshaydi.';

  @override
  String get scanIssueParity =>
      'Miltillayotgan stikerlarni tekshiring: ikkita boʻlak almashib qolganga oʻxshaydi.';

  @override
  String get scanIssueUnavailable =>
      'Ranglarni tekshirish bu qurilmada mavjud emas.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ta stikerni oʻqish qiyin boʻldi: ularga bir qarab qoʻying.',
      one: '1 ta stikerni oʻqish qiyin boʻldi: unga bir qarab qoʻying.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Rangini oʻzgartirish uchun stikerni bosing · Palitra uchun bosib turing';

  @override
  String get scanRescanFace => 'Tomonni qayta skanerlash';

  @override
  String get scanCancelRescan => 'Ranglarga qaytish';

  @override
  String get scanPaletteTitle => 'Rang tanlang';

  @override
  String get scanOpen3d => '3D da ochish';

  @override
  String get scanRestart => 'Boshidan boshlash';

  @override
  String get modeTimer => 'Tezlik taymeri';

  @override
  String get modeTimerDesc =>
      'Skrambllar, koʻzdan kechirish, oʻrtacha vaqtlar va shaxsiy rekordlar.';

  @override
  String get modeDaily => 'Kunlik sinov';

  @override
  String get modeDailyDesc =>
      'Har kuni yangi skrambl. Seriyangizni uzib qoʻymang.';

  @override
  String get modePatterns => 'Naqshlar kutubxonasi';

  @override
  String get modePatternsDesc =>
      'Shaxmat naqshlari, superflip va boshqalar, hammasi 3D da.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kunlik seriya',
      one: '1 kunlik seriya',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Akademiya';

  @override
  String academyProgress(int done, int total) {
    return '$total ta darsdan $done tasi tugatildi';
  }

  @override
  String get lessonAdvanced => 'Murakkab';

  @override
  String get lessonNext => 'Keyingi';

  @override
  String get lessonPrevious => 'Oldingi';

  @override
  String get lessonFinish => 'Darsni tugatish';

  @override
  String get lessonComplete => 'Dars tugadi!';

  @override
  String get lessonNextLesson => 'Keyingi dars';

  @override
  String get lessonBackToAcademy => 'Akademiyaga qaytish';

  @override
  String get lessonTryIt =>
      'Navbat sizga: strelka koʻrsatgan qavatni suring yoki «Keyingi»ni bosing.';

  @override
  String get lessonLookAround =>
      'Kubikni har tomondan koʻrish uchun fonni suring.';

  @override
  String holdPrompt(String top, String front) {
    return 'Kubikni shunday tuting: «$top» markaz yuqorida, «$front» markaz sizga qaragan.';
  }

  @override
  String get trackBeginner => 'Boshlovchilar uchun 3×3: qavatma-qavat';

  @override
  String get trackCfop => 'CFOP bilan tanishuv';

  @override
  String get trackTwoByTwo => 'Boshlovchilar uchun 2×2';

  @override
  String get trackBigCubes => 'Katta kubiklar: reduksiya va paritet';

  @override
  String moveSentence(String layer, String direction) {
    return 'Burang: $layer — $direction';
  }

  @override
  String get moveFaceR => 'oʻng tomon';

  @override
  String get moveFaceL => 'chap tomon';

  @override
  String get moveFaceU => 'yuqori tomon';

  @override
  String get moveFaceD => 'pastki tomon';

  @override
  String get moveFaceF => 'old tomon';

  @override
  String get moveFaceB => 'orqa tomon';

  @override
  String moveLayerInner(int depth, String face) {
    return '$depth-qavat (${face}dan sanaganda)';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth qavat chuqurlikda)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return '$near–$far-qavatlar (${face}dan sanaganda)';
  }

  @override
  String get moveLayerMiddle => 'oʻrta qavat';

  @override
  String get moveDirUp => 'yuqoriga';

  @override
  String get moveDirDown => 'pastga';

  @override
  String get moveDirLeft => 'chapga';

  @override
  String get moveDirRight => 'oʻngga';

  @override
  String get moveDirClockwise => 'soat mili boʻyicha';

  @override
  String get moveDirCounter => 'soat miliga qarshi';

  @override
  String get moveDirBackClockwise => 'orqadan qaraganda soat mili boʻyicha';

  @override
  String get moveDirBackCounter => 'orqadan qaraganda soat miliga qarshi';

  @override
  String get moveDirHalf => 'yarim aylana (ikki marta)';

  @override
  String get moveRotateX => 'Butun kubikni eging: old tomon yuqoriga chiqadi';

  @override
  String get moveRotateXPrime =>
      'Butun kubikni eging: old tomon pastga tushadi';

  @override
  String get moveRotateX2 => 'Butun kubikni agʻdaring: old tomon orqaga oʻtadi';

  @override
  String get moveRotateY =>
      'Butun kubikni aylantiring: old tomon chapga oʻtadi';

  @override
  String get moveRotateYPrime =>
      'Butun kubikni aylantiring: old tomon oʻngga oʻtadi';

  @override
  String get moveRotateY2 =>
      'Butun kubikni yarim aylantiring: orqa tomon oldinga keladi';

  @override
  String get moveRotateZ =>
      'Butun kubikni soat mili boʻyicha yumalating: yuqori tomon oʻngga oʻtadi';

  @override
  String get moveRotateZPrime =>
      'Butun kubikni soat miliga qarshi yumalating: yuqori tomon chapga oʻtadi';

  @override
  String get moveRotateZ2 =>
      'Butun kubikni toʻntaring: yuqori tomon pastga tushadi';

  @override
  String get phaseReductionCenters => 'Markazlar';

  @override
  String get phaseReductionEdges => 'Qirralarni juftlash';

  @override
  String get phaseReductionEdgeParity => 'Qirra pariteti';

  @override
  String get phaseReductionOllParity => 'OLL pariteti';

  @override
  String get phaseReductionPllParity => 'PLL pariteti';

  @override
  String get explainReductionCenterBlock =>
      'Bir nechta markaz boʻlagini birdaniga joyiga olib boradigan ichki qavat burilishlari.';

  @override
  String explainReductionCenterCycle(String piece) {
    return '«$piece» markaz boʻlagini tayyor markazlarga tegmaydigan 3 talik sikl bilan oʻz tomoniga olib boring.';
  }

  @override
  String get explainReductionParityCenters =>
      'Paritet burilishi siljitgan markazlarni qayta tiklang.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return '«$piece» qirra boʻlaklarini 3 talik sikl bilan birlashtiring; markazlar terilganicha qoladi.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Oxirgi qirralarni faqat 3 talik sikllar bilan juftlab boʻlmaydi (qirra pariteti). Ichki qavatning bitta burilishi buni tuzatadi.';

  @override
  String get explainReductionOllParity =>
      'OLL pariteti: bitta qirra agʻdarilgan, 3×3 da bunday boʻlmaydi. Bu algoritm uni qaytarib agʻdaradi.';

  @override
  String get explainReductionPllParity =>
      'PLL pariteti: ikkita qirra almashib qolgan, 3×3 da bu mumkin emas. Bu algoritm ularni joyiga qaytaradi.';

  @override
  String get patternsTitle => 'Naqshlar kutubxonasi';

  @override
  String get patternsHint =>
      'Naqshni bosib tomosha qiling, keyin oʻz kubigingizda takrorlang.';

  @override
  String get patternCheckerboard => 'Shaxmat taxtasi';

  @override
  String get patternCubeInCube => 'Kubik ichida kubik';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Nuqtalar';

  @override
  String get patternCross => 'Xoch';

  @override
  String get patternPython => 'Piton';

  @override
  String get phasePattern => 'Naqsh yasash';

  @override
  String get explainPatternStep =>
      'Har bir yurishni oʻz kubigingizda takrorlang. Uni asl holiga qaytarish uchun «Terish»ni bosing.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Tezlik taymeri';

  @override
  String get timerHoldToStart =>
      'Boshlash uchun bosib turing va qoʻyib yuboring';

  @override
  String get timerReleaseToStart => 'Boshlash uchun qoʻyib yuboring';

  @override
  String get timerTapToStop => 'Toʻxtatish uchun istalgan joyni bosing';

  @override
  String get timerInspectionToggle => '15 s koʻzdan kechirish';

  @override
  String get timerLoadingScramble => 'Skrambl tuzilmoqda…';

  @override
  String get timerPb => 'Eng yaxshi';

  @override
  String get timerSolves => 'Terishlar';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Oʻchirish';

  @override
  String get timerHistory => 'Tarix';

  @override
  String get timerNoSolves =>
      'Hali terishlar yoʻq. Kubikni aralashtiring va boshlang!';

  @override
  String get timerNewPb => 'Yangi shaxsiy rekord!';

  @override
  String get timerClearHistory => 'Tarixni tozalash';

  @override
  String get timerScrambleHint =>
      'Oqni yuqorida, yashilni oldinda tutib aralashtiring:';

  @override
  String get dailyTitle => 'Kunlik sinov';

  @override
  String dailyFor(String date) {
    return '$date sinovi';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Eng uzun seriya: $count';
  }

  @override
  String get dailyDone => 'Bugungisi bajarildi! Ertaga qaytib keling.';

  @override
  String get dailyNotDone => 'Seriyani saqlash uchun bugungi skramblni tering.';

  @override
  String get dailySolveVirtual => '3D kubikda terish';

  @override
  String get dailyTimeIt => 'Oʻz kubigingizda vaqtni oʻlchash';

  @override
  String get dailyHint => 'Maslahat';

  @override
  String dailyHintText(String moves) {
    return 'Oq xochdan boshlang: $moves';
  }

  @override
  String get dailyHintFailed => 'Hozir maslahat mavjud emas.';

  @override
  String get lessonBasics => 'Kubik bilan tanishing';

  @override
  String get lessonBasicsDesc => 'Boʻlaklar, tomonlar va yurish nomlari.';

  @override
  String get stepBasicsPieces => 'Uch xil boʻlak';

  @override
  String get stepBasicsPiecesBody =>
      'Markazlar hech qachon siljimaydi va har bir tomon rangini belgilaydi. Qirralarda ikkita, burchaklarda uchta rang bor. Terish degani har bir qirra va burchakni oʻz rangidagi markazlar yoniga olib borishdir.';

  @override
  String get stepBasicsFaces => 'Olti tomon harfi';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F va B — oʻng, chap, yuqori, pastki, old va orqa tomonlar. Harfning oʻzi oʻsha tomonga toʻgʻri qarab turgandek soat mili boʻyicha chorak burilishni bildiradi.';

  @override
  String get stepBasicsPrime => 'Shtrix va qoʻsh burilishlar';

  @override
  String get stepBasicsPrimeBody =>
      'Apostrof (R\') teskari tomonga, soat miliga qarshi burishni bildiradi. 2 raqami (U2) yarim burilish: ikkita chorak burilish.';

  @override
  String get stepCrossGoal => 'Maqsad';

  @override
  String get stepCrossGoalBody =>
      'Sariqni yuqorida, yashilni oʻzingizga qaratib tuting. Avval toʻrtta oq qirrani gulbarglar kabi, oq rangi yuqoriga qaragan holda sariq markaz atrofiga yigʻing. Keyin har biri oq markazga tushadi va yon rangi yonidagi markazga mos keladi.';

  @override
  String get stepCrossTop => 'Qirra yuqorida';

  @override
  String get stepCrossTopBody =>
      'Yuqorida turgan, oq rangi tepaga qaragan oq qirra — moychechak gulbargi. Yon rangi xuddi shu rangdagi markaz ustiga aniq kelguncha yuqorini burang, keyin uni oq markazga tushirish uchun oʻsha tomonni ikki marta (180°) burang.';

  @override
  String get stepCrossMiddle => 'Qirra oʻrtada';

  @override
  String get stepCrossMiddleBody =>
      'Oʻrta qavatda qolib ketgan qirra avval yuqoriga chiqadi: uning yon tomonini yuqoriga burang, yuqorini chetga oling va yon tomonni qaytaring, shunda joylangan boʻlaklar oʻz joyida qoladi. Endi u yuqoridagi gulbarg: moslang va oʻsha tomonni ikki marta burang.';

  @override
  String get stepCornersInsert => 'Oʻz joyi ustida';

  @override
  String get stepCornersInsertBody =>
      'Oq burchak oʻz uyachasi ustiga, yon ranglariga mos ikki markaz orasiga aniq kelguncha yuqorini burang. Bu yerda yuqorini bir marta burish va R U\' R\' yetarli: U burchakni uyacha ustiga olib keladi, R U\' R\' esa uni oq rangi pastga qaragan holda ichkariga kiritadi.';

  @override
  String get stepCornersRepeat => 'Oq yuqoriga qaragan';

  @override
  String get stepCornersRepeatBody =>
      'Uyachani old-oʻngda tuting va oq pastga qaraguncha R U R\' U\' ni takrorlang: oq oʻngga qarasa bir marta, yuqoriga qarasa uch marta, sizga qarasa besh marta. Bu orada yuqori qism tartibsiz koʻrinadi; keyin oʻzi joyiga tushadi.';

  @override
  String get stepMiddleRight => 'Qirra oʻngga';

  @override
  String get stepMiddleRightBody =>
      'Yuqoridan sarigʻi yoʻq qirrani toping. Old rangi sizga qaragan markazga mos kelguncha yuqorini burang. Ustki rangi oʻng markazga mos kelsa, uni oʻngga yuboring: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Qirra chapga';

  @override
  String get stepMiddleLeftBody =>
      'Agar ustki rangi chap markazga mos kelsa, koʻzgudagi variantdan foydalaning: U\' L\' U L U F U\' F\'. Oq qavat har safar butunligicha qaytadi.';

  @override
  String get stepYellowCross => 'Bitta algoritm';

  @override
  String get stepYellowCrossBody =>
      'Faqat yuqoridagi sariq qirralarga qarang. L shaklini orqa-chapda, chiziqni chapdan oʻngga tuting va F R U R\' U\' F\' ni bajaring. Chiziqqa bir marta, L ga ikki marta, nuqtaga uch martagacha kerak.';

  @override
  String get stepYellowEdges => 'Qirralarni moslang';

  @override
  String get stepYellowEdgesBody =>
      'Ikkita qirra yon markazlariga mos kelguncha yuqorini burang. Biri orqada, biri oʻngda tursa, R U R\' U R U2 R\' U old va chap qirralarni almashtiradi.';

  @override
  String get stepPlaceCorners => 'Bir marta aylantirish';

  @override
  String get stepPlaceCornersBody =>
      'Burchakning ranglari atrofidagi uchta markazga mos kelsa, u burilib turgan boʻlsa ham oʻz uyida. Oʻz uyidagi burchakni old-oʻngda tuting: U R U\' L\' U R\' U\' L qolgan uchtasini aylantirib suradi. Toʻrttasi ham oʻz uyiga kelguncha takrorlang.';

  @override
  String get stepTwistCorners => 'Ikki burchak burilgan';

  @override
  String get stepTwistCornersBody =>
      'Terilmagan burchakni old-oʻngda tutib, sariq yuqoriga chiqquncha R\' D\' R D ni juft-juft takrorlang, keyin navbatdagisini keltirish uchun faqat yuqorini burang. Pastki qism eng oxirgi burchakkacha buzilgandek koʻrinadi: davom eting.';

  @override
  String get lessonCfopIntro => 'CFOP nima?';

  @override
  String get lessonCfopIntroDesc => 'Xoch, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Toʻrt bosqich';

  @override
  String get stepCfopOverviewBody =>
      'Tezkor teruvchilar avval xochni teradi, keyin birinchi qavatning har bir burchagini oʻrta qirrasi bilan juftlaydi (F2L), oxirgi qavatni toʻgʻri qaratadi (OLL) va nihoyat boʻlaklarni joylariga qoʻyadi (PLL).';

  @override
  String get stepCfopCross => 'Uch yurishli xochni rejalang';

  @override
  String get stepCfopCrossTwo => 'Ikki yurishli xochni rejalang';

  @override
  String get stepCfopCrossBody =>
      'CFOP da xoch koʻzdan kechirish vaqtida rejalanadi va pastda taxminan sakkiz yurishda teriladi.';

  @override
  String get lessonF2l => 'F2L asoslari';

  @override
  String get lessonF2lDesc => 'Burchakni oʻz qirrasi bilan juftlang.';

  @override
  String get stepF2lRight => 'Juftni joylash';

  @override
  String get stepF2lRightBody =>
      'Burchak va uning qirrasi yuqorida yonma-yon tursa, ularni uyachasi ustiga olib boring va birga joylang.';

  @override
  String get stepF2lLeft => 'Chap qoʻl jufti';

  @override
  String get stepF2lLeftBody =>
      'Boshqa tomondagi xuddi shu holat koʻzgudagi aksi: U\' L\' U L. Kubikni aylantirib (y), qaysi qoʻl qulay boʻlsa, oʻshani ishlating.';

  @override
  String get lessonOll => 'Ikki qadamli OLL';

  @override
  String get lessonOllDesc => 'Yuqorini sariq qiling.';

  @override
  String get stepOllSune => 'Bitta sariq burchak yuqorida';

  @override
  String get stepOllSuneBody =>
      'Bitta sariq burchak old-chapda yuqoriga qarab tursa, Sune (R U R\' U R U2 R\') qolgan uchtasini toʻgʻri qaratadi. Boshqa holatlarning koʻpida Sune va uning koʻzgudagi aksi ishlatiladi.';

  @override
  String get lessonPll => 'Ikki qadamli PLL';

  @override
  String get lessonPllDesc => 'Kubikni yakunlang.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm ikkita burchak va ikkita qirrani almashtiradi. Undan burchaklarni joylash uchun foydalaning: almashishi kerak boʻlgan ikki burchakni oʻngda tuting.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Burchaklar tayyor boʻlgach, U-perm uchta qirrani aylantirib suradi. Tayyor tomonni orqada tuting.';

  @override
  String get lessonTwoFirst => 'Oq tomonni terish';

  @override
  String get lessonTwoFirstDesc => 'Burchaklari mos bitta tomonni tering.';

  @override
  String get stepTwoIntro => 'Faqat burchaklar';

  @override
  String get stepTwoIntroBody =>
      '2×2 atigi sakkizta burchakdan iborat: qirra ham, markaz ham yoʻq. Oq qavatni pastda shunday teringki, qoʻshni yon ranglar mos kelsin, keyin bitta yoʻl bilan yakunlang: sariq yuqori uchun Sune, soʻng T-perm yoki Y-perm.';

  @override
  String get lessonTwoOll => 'Yuqorini sariq qilish';

  @override
  String get lessonTwoOllDesc =>
      'Kubikni agʻdaring, keyin yuqori butunlay sariq boʻlguncha bitta qiziqarli yurish.';

  @override
  String get lessonTwoPbl => 'Oxirgi burchaklarni almashtirish';

  @override
  String get lessonTwoPblDesc => 'Bitta almashtirish butun kubikni yakunlaydi.';

  @override
  String get stepTwoAdjacent => 'Qoʻshnilarni almashtirish';

  @override
  String get stepTwoAdjacentBody =>
      'Faralar — bir yondagi ikkita bir xil ustki stiker. Faralar chapda boʻlguncha yuqorini burang, shunda almashadigan ikki burchak oʻngda qoladi, keyin T-perm ni bajaring.';

  @override
  String get stepTwoDiagonal => 'Diagonal almashtirish';

  @override
  String get stepTwoDiagonalBody =>
      'Hech qayerda faralar boʻlmasa, diagonal boʻyicha ikki burchak almashishi kerak: istalgan tomondan Y-perm ni bajaring, keyin hammasini moslash uchun yuqorini burang.';

  @override
  String get lessonBigIntro => 'Katta kubik boʻlaklari';

  @override
  String get lessonBigIntroDesc => 'Markazlar, qanotlar va ichki qavatlar.';

  @override
  String get stepBigPieces => 'Qoʻzgʻalmas markazlar yoʻq';

  @override
  String get stepBigPiecesBody =>
      '4×4 da har bir tomonda siljiydigan toʻrtta markaz boʻlagi bor, har bir qirra esa ikkita qanotdan iborat. Hech bir markaz qoʻzgʻalmas emas, shuning uchun ranglar tartibini burchakka qarab tekshiring: oq sariqqa, koʻk yashilga, qizil toʻq sariqqa qarama-qarshi.';

  @override
  String get stepBigSlices => 'Keng va ichki burilishlar';

  @override
  String get stepSlicesInner => 'Ikki tomondagi ichki burilishlar';

  @override
  String get stepBigSlicesBody =>
      'Rw oʻngdagi ikki qavatni birga buradi. 2R faqat oʻngdan ikkinchi qavatni buradi. Bu burilishlar markazlar va qanotlarni siljitadi.';

  @override
  String get lessonBigCenters => 'Markazlar';

  @override
  String get lessonBigCentersDesc => 'Markaz boʻlaklarini guruhlang.';

  @override
  String get stepBigCenterCycle => 'Markazlarning 3 talik sikli';

  @override
  String get stepBigCenterCycleBody =>
      'Bu kommutator aynan uchta markaz boʻlagini siljitadi va qolganlariga tegmaydi, shuning uchun tayyor markazlar tayyorligicha qoladi. Bitta adashgan boʻlak ustunchaga qoʻshilmasa, shundan foydalaning.';

  @override
  String get lessonBigEdges => 'Qirralarni juftlash';

  @override
  String get lessonBigEdgesDesc =>
      'Qanotlarni toʻliq qirralarga birlashtiring.';

  @override
  String get lessonBigSolve => '4×4 ni 3×3 kabi terish';

  @override
  String get lessonBigSolveDesc => '3×3 kabi qavatma-qavat yakunlang.';

  @override
  String get introGoalBigSolve =>
      'Ixchamlangan 4×4 ni 3×3 kabi, qavatma-qavat, faqat tashqi burilishlar bilan tering.';

  @override
  String get introHowBigSolve =>
      'Endi faqat tashqi burilishlar, aks holda juftlangan qirralar ajralib ketadi.\nOq xoch va burchaklar, oʻrta qavat, keyin sariq qavat.\nOxirida bitta qirra agʻdarilganmi yoki ikki boʻlak almashganmi? Bu paritet: keyingi dars uni tuzatadi.';

  @override
  String get introHoldBigSolve =>
      'Birinchi qavat rangi pastda, xuddi 3×3 dagidek; joylanadigan burchak old-oʻngda.';

  @override
  String get introWhyBigSolve =>
      'Ichki burilishlar markaz va qirralarni yana ajratib yuboradi; tashqi burilishlar har bir blokni 3×3 ning bitta boʻlagi kabi siljitadi.';

  @override
  String get stepBigAsThree => 'Endi bu 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Markaz va qirralar tayyor boʻlgach, 4×4 katta 3×3 kabi ishlaydi. Faqat tashqi burilishlardan foydalaning va qavatma-qavat boring: oq xoch va burchaklar, oʻrta qavat, keyin sariq qavat. 4×4 da qoʻzgʻalmas markaz yoʻq: har bir tomon rangini siz tergan 2×2 markaz bloklari koʻrsatadi.';

  @override
  String get stepBigEdgePair => 'Juftlash va tiklash';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' ikkita mos qanotni toʻgʻrilaydi, R U R\' F R\' F\' R juftlanmagan qirrani oʻrniga qoʻyadi, Uw esa markazlarni qaytaradi. Ochgan qavatingizni doim yoping.';

  @override
  String get lessonBigParity => 'Paritet';

  @override
  String get lessonBigParityDesc =>
      'Juft oʻlchamli kubiklarda OLL va PLL pariteti.';

  @override
  String get stepBigOllParity => 'OLL pariteti';

  @override
  String get stepBigOllParityBody =>
      'Bitta agʻdarilgan qirra 3×3 da boʻlmaydi: bu xato emas, OLL pariteti. Uni yuqori qavatning old qismida tuting va uzun algoritmni bajaring. Bu chap va oʻng yuqori qirralarni hamda ikki burchakni ham almashtiradi; buni 3×3 ning oxirgi qadamlari tuzatadi.';

  @override
  String get stepBigPllParity => 'PLL pariteti';

  @override
  String get stepBigPllParityBody =>
      'Eng oxirida ikki qirra almashib qolgan va hech bir 3×3 algoritmi mos kelmayaptimi? Bu PLL pariteti. Ularni yuqori qavatning oldi va orqasida tuting: 2R2 U2 2R2 Uw2 2R2 2U2 ularni almashtiradi.';

  @override
  String get introGoalHeading => 'Maqsad nima?';

  @override
  String get introHowHeading => 'Buni qanday qilamiz?';

  @override
  String get introHoldHeading => 'Qanday tutish kerak';

  @override
  String get introWhyHeading => 'Nega bu ishlaydi';

  @override
  String get introStart => 'Tushunarli, qadamma-qadam boshlaymiz';

  @override
  String get introDontShowAgain => 'Boshqa avtomatik koʻrsatilmasin';

  @override
  String get introShowGoal => 'Maqsadni koʻrsatish';

  @override
  String get introStateStart => 'Boshlanish';

  @override
  String get introStateGoal => 'Maqsad';

  @override
  String get introPlayMorph => 'Boshidan maqsadgacha koʻrsatish';

  @override
  String get introGoalBasics =>
      'Kubikni oʻqishni oʻrganing: boʻlaklari, olti tomoni va yurish harflari ularni qanday burishi.';

  @override
  String get introGoalCross =>
      'Pastda oq plyus tering: har bir oq qirra yonidagi markaz rangiga ham mos kelsin.';

  @override
  String get introGoalCorners =>
      'Toʻrtta oq burchakni joylang, shunda butun birinchi qavat tayyor boʻladi: oq tomon va mos yon ranglar.';

  @override
  String get introGoalMiddle =>
      'Dastlabki ikki qavat terilishi uchun oʻrta qavatning toʻrtta qirrasini joylang.';

  @override
  String get introGoalYellowCross =>
      'Yuqorida sariq plyus tering; yon ranglar hozircha mos kelishi shart emas.';

  @override
  String get introGoalYellowEdges =>
      'Sariq xochning har bir qirrasini oʻz yonidagi markaz rangiga moslang.';

  @override
  String get introGoalYellowCorners =>
      'Har bir sariq burchakni oʻz joyiga olib boring, u hali burilib turgan boʻlsa ham.';

  @override
  String get introGoalTwistCorners =>
      'Butun kubik terilishi uchun sariq burchaklarni toʻgʻri burang.';

  @override
  String get introGoalCfopIntro =>
      'Tezkor terish rejasini koʻring: xoch, dastlabki ikki qavat, keyin oxirgi qavat ikki qadamda.';

  @override
  String get introGoalF2l =>
      'Har bir oq burchakni oʻrta qirrasi bilan birga joylab, ikki qavatni birdaniga tugating.';

  @override
  String get introGoalOll =>
      'Butun yuqori tomonni bir yoki ikki algoritm bilan sariq qiling.';

  @override
  String get introGoalPll =>
      'Kubikni yakunlash uchun oxirgi qavat boʻlaklarini joylariga olib boring.';

  @override
  String get introGoalTwoFirst => '2×2 da bitta toʻliq oq qavat tering.';

  @override
  String get introGoalTwoOll =>
      '2×2 ning yuqori tomonini butunlay sariq qiling.';

  @override
  String get introGoalTwoPbl =>
      'Oxirgi burchaklarni bitta T-perm yoki Y-perm bilan joyiga qoʻying, keyin yuqorini moslab 2×2 ni tering.';

  @override
  String get introGoalBigIntro =>
      '4×4 bilan tanishing: markazlar, qirra juftlari va burchaklar hamda ularni buradigan yurishlar.';

  @override
  String get introGoalBigCenters =>
      'Har bir tomonning markaz boʻlaklarini bitta yaxlit rangli blokka yigʻing.';

  @override
  String get introGoalBigEdges =>
      'Mos qirra boʻlaklarini juftlang, shunda har bir qirra 3×3 ning bitta qirrasidek koʻrinadi.';

  @override
  String get introGoalBigParity =>
      '3×3 da hech qachon boʻlmaydigan ikki 4×4 holatini tuzating: bitta agʻdarilgan qirra (OLL pariteti) yoki ikkita almashgan qirra (PLL pariteti).';

  @override
  String get introHowBasics =>
      'Markazlar hech qachon siljimaydi, shuning uchun har bir tomon rangini koʻrsatadi.\nHar bir harf bitta tomonni soat mili boʻyicha chorak aylanaga buradi.\nApostrof (\') uni qaytaradi; 2 esa ikki marta buradi.';

  @override
  String get introHoldBasics =>
      'Xohlaganingizcha: markazlar joyida turadi, shuning uchun qaysi tomon qayerdaligini doim ranglar aytadi.';

  @override
  String get introWhyBasics =>
      'Har bir algoritm ketma-ket kelgan shu harflardan iborat, shuning uchun ularni oʻqish — birinchi koʻnikma.';

  @override
  String get introHowCross =>
      'Har bir oq qirrani gulbarglar kabi, oq rangi yuqoriga qaragan holda sariq markaz atrofiga koʻtaring.\nGulbargning yon rangi mos markaz ustiga kelguncha yuqorini burang.\nUni tushirish uchun oʻsha tomonni ikki marta burang; toʻrttasi uchun ham takrorlang.';

  @override
  String get introHoldCross =>
      'Butun qadam davomida sariq markaz yuqorida, oq markaz pastda. Gulbargni moslash uchun kubikni emas, yuqori qavatni burang.';

  @override
  String get introWhyCross =>
      'Oq yuqoriga qarab tursa, old tomonni ikki marta burish qirrani oq markazga tushiradi: oq rangi pastda, yon rangi esa allaqachon mos.';

  @override
  String get introHowCorners =>
      'Oq burchak boʻsh uyachasi ustiga kelguncha yuqorini burang va oʻsha uyachani old-oʻngda tuting.\nR U R\' U\' ni takrorlang: oq oʻngga qarasa bir marta, yuqoriga qarasa uch, sizga qarasa besh marta.\nQolgan uchta burchak uchun ham shunday qiling.';

  @override
  String get introHoldCorners =>
      'Oq pastda, sariq yuqorida. Burchak old-oʻngda, aynan oʻz uyachasi ustida turadi.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' uyachani koʻtarib, joyiga qaytaradi: har aylanishda burchak biroz buriladi va oxiri oq pastga qaraydi, xoch esa hech qachon buzilmaydi.';

  @override
  String get introHowMiddle =>
      'Yuqoridan sarigʻi yoʻq qirrani toping va old rangini pastidagi markazga moslang.\nUstki rangi qayerga borishini aytadi: oʻngga yoki chapga.\nUni 8 yurishli joylash bilan yuboring; oq qavat har safar qaytadi.';

  @override
  String get introHoldMiddle =>
      'Oq pastda, sariq yuqorida. Qirra oldinda, old rangi pastidagi markazga mos.';

  @override
  String get introWhyMiddle =>
      'Joylash algoritmi uyachani chetga oladi, qirrani kiritadi va oq qavatni qaytaradi. Sarigʻi bor qirraning joyi yuqorida, oʻrtada emas.';

  @override
  String get introHowYellowCross =>
      'Faqat yuqoridagi sariq qirralarga qarang: nuqta, L yoki chiziq.\nL ni orqa-chapda, chiziqni chapdan oʻngga tuting va F R U R\' U\' F\' ni bajaring.\nChiziqqa bir marta, L ga ikki marta, nuqtaga uch martagacha kerak.';

  @override
  String get introHoldYellowCross =>
      'Oq pastda, sariq yuqorida. L orqa-chapda, chiziq chapdan oʻngga; nuqta istalgancha.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' dastlabki ikki qavatga tegmasdan har safar yuqoridagi ikki qirrani agʻdaradi.';

  @override
  String get introHowYellowEdges =>
      'Ikkita qirra yon markazlariga mos kelguncha yuqorini burang.\nUlarni orqada va oʻngda tutib, R U R\' U R U2 R\' U ni bajaring.\nMos qirralar qarama-qarshi tursa, avval istalgan tomondan bir marta bajaring.';

  @override
  String get introHoldYellowEdges =>
      'Sariq yuqorida. Bitta mos qirra orqada, ikkinchisi oʻngda.';

  @override
  String get introWhyYellowEdges =>
      'Bu algoritm faqat yuqori boʻlaklarni siljitadi, shuning uchun dastlabki ikki qavat doim qaytadi.';

  @override
  String get introHowYellowCorners =>
      'Burchak burilib turgan boʻlsa ham, ranglari atrofidagi uchta markazga mos kelsa, u oʻz uyida.\nOʻz uyidagi burchakni old-oʻngda tuting.\nU R U\' L\' U R\' U\' L qolgan uchtasini aylantiradi; toʻrttasi ham joyiga tushguncha takrorlang.';

  @override
  String get introHoldYellowCorners =>
      'Sariq yuqorida. Oʻz uyida turgan burchak old-oʻngda; bundayi boʻlmasa, istalgani.';

  @override
  String get introWhyYellowCorners =>
      'Bu algoritm uchta burchakni aylana boʻylab suradi va old-oʻngdagisini joyida qoldiradi, shuning uchun har takrorda koʻproq burchak uyiga keladi.';

  @override
  String get introHowTwistCorners =>
      'Terilmagan burchakni old-oʻngda tuting.\nSarigʻi yuqoriga qaraguncha R\' D\' R D ni juft-juft takrorlang.\nKeyingisi uchun faqat yuqorini burang; pastki qism oxirgi burchak bilan qaytadi.';

  @override
  String get introHoldTwistCorners =>
      'Sariq yuqorida, buriladigan burchak old-oʻngda. Burchaklar orasida faqat yuqorini burang, butun kubikni emas.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D burchakni buradi va pastki qismni aralashtiradi, lekin hamma burchak burilgach, pastki qism qaytadi. Yarmida toʻxtasangiz, buzilganicha qoladi.';

  @override
  String get introHowCfopIntro =>
      'Xoch: koʻzdan kechirishda rejalangan toʻrtta qirra.\nF2L: har bir burchak oʻz qirrasi bilan birga joylanadi.\nOLL yuqorini sariq qiladi, keyin PLL boʻlaklarni joyiga olib boradi.';

  @override
  String get introHoldCfopIntro =>
      'Tezkor teruvchilar xochni pastda teradi, shunda burayotganda keyingi boʻlaklarni oldindan koʻra oladi.';

  @override
  String get introWhyCfopIntro =>
      'Burchakni qirrasi bilan birga terish koʻp yurishni tejaydi, holatlarni tanish esa taxminiy urinishlar oʻrnini bosadi.';

  @override
  String get introHowF2l =>
      'Yuqori qavatdan burchak va unga mos qirrani toping.\nUlarni uyachasi ustida juftlang.\nJuftni uch-toʻrt yurishda joylang.';

  @override
  String get introHoldF2l =>
      'Xoch pastda. Juftning uyachasi old-oʻngda, koʻzgudagi holatda esa old-chapda.';

  @override
  String get introWhyF2l =>
      'Juftlangan burchak va qirra birga joylashadi, shuning uchun bittalab boʻlak emas, birdaniga ikki qavat oʻsadi.';

  @override
  String get introHowOll =>
      'Avval F R U R\' U\' F\' bilan sariq xoch.\nKeyin burchaklarni toʻgʻri qarating, masalan, Sune bilan.\nHolatni koʻrinib turgan sariqqa qarab aniqlang.';

  @override
  String get introHoldOll =>
      'Sariq yuqorida. Sune uchun sarigʻi yuqoriga qaragan yagona burchak old-chapda turadi.';

  @override
  String get introWhyOll =>
      'Oxirgi qavatni avval toʻgʻri qaratib, keyin joylashtirish algoritmlar sonini kam saqlaydi.';

  @override
  String get introHowPll =>
      'Yuqori allaqachon butunlay sariq.\nT-perm burchaklarni almashtiradi; U-perm uchta qirrani aylantiradi.\nAlgoritmni tanlash uchun yon ranglarga qarang.';

  @override
  String get introHoldPll =>
      'Sariq yuqorida. T-perm: faralar chapda. U-perm: tayyor tomon orqada.';

  @override
  String get introWhyPll =>
      'Yuqori butunlay sariq boʻlgach, faqat boʻlaklarning oʻrni notoʻgʻri boʻladi va bir nechta almashtirish kubikni yakunlaydi.';

  @override
  String get introHowTwoFirst =>
      'Tayanch sifatida bitta oq burchakni tanlang, oq rangi pastga qarasin.\nHar bir keyingi burchakni old-oʻngdagi uyachasi ustiga keltiring.\nYon ranglari mos holda tushguncha R U R\' U\' ni takrorlang.';

  @override
  String get introHoldTwoFirst =>
      'Oq pastda. Boʻsh uyacha old-oʻngda, uning burchagi yuqori qavatda aynan ustida.';

  @override
  String get introWhyTwoFirst =>
      '2×2 da markazlar yoʻq: qoʻygan birinchi burchagingiz qoʻshnilarining ranglarini belgilaydi, shuning uchun faqat oq emas, yon ranglar ham muhim.';

  @override
  String get introHowTwoOll =>
      'Sarigʻi yuqoriga qaragan burchaklarni sanang.\nBittasi boʻlsa, uni old-chapda tutib Sune ni bajaring: R U R\' U R U2 R\'.\nYana sanab takrorlang; koʻpi bilan uchta Sune.';

  @override
  String get introHoldTwoOll =>
      'Oq pastda, sariq yuqorida. Har bir Sune oldidan sarigʻi yuqoriga qaragan burchak old-chapda tursin.';

  @override
  String get introWhyTwoOll =>
      'Sune oq qavatni buzmasdan yuqori burchaklarni buradi; har safar qayta sanash kubikni keyin qanday tutishni aytadi.';

  @override
  String get introHowTwoPbl =>
      'Faralarni qidiring: bir yondagi ikkita bir xil ustki stiker.\nFaralar bir yonda boʻlsa: ularni chapda tutib T-perm ni bajaring.\nFaralar yoʻq: istalgan tomondan Y-perm ni bajaring, keyin yuqorini moslang.';

  @override
  String get introHoldTwoPbl =>
      'Oq pastda, sariq yuqorida. T-perm: faralar chapda. Y-perm: sizga istalgan tomoni qarasin.';

  @override
  String get introWhyTwoPbl =>
      'Yuqori sariq boʻlsa, faqat burchaklarning oʻrni notoʻgʻri: T-perm ikki qoʻshnini, Y-perm diagonaldagi ikkitasini almashtiradi.';

  @override
  String get introHowBigIntro =>
      'Hech bir markaz qoʻzgʻalmas emas: har bir tomon rangini toʻrtta markaz boʻlagi tashkil qiladi.\nRw kabi keng yurishlar birdaniga ikki qavatni buradi.\n2R kabi ichki yurishlar faqat bitta ichki qavatni buradi.';

  @override
  String get introHoldBigIntro =>
      'Boshida xohlaganingizcha: 4×4 da hech bir markaz qoʻzgʻalmas emas, qaysi rang qayerda boʻlishini oʻzingiz tanlaysiz.';

  @override
  String get introWhyBigIntro =>
      'Reduksiya markazlar va qirra boʻlaklarini guruhlaydi, shunda katta kubikni 3×3 kabi terish mumkin.';

  @override
  String get introHowBigCenters =>
      'Avval ranglar tartibini burchakka qarab tekshiring.\nIkkita qarama-qarshi markazni, keyin qolgan toʻrttasini tering.\nIchki qavatlar markaz boʻlaklarini siljitadi; ochgan qavatingizni doim qaytaring.';

  @override
  String get introHoldBigCenters =>
      'Terayotgan tomoningiz oldinda, tayyor markazlar xalaqit bermasligi uchun chap va oʻngda.';

  @override
  String get introWhyBigCenters =>
      'Qavat burilganda markazlar siljiydi, qaytarilganda esa tayyorlari tiklanadi, shuning uchun faqat moʻljallangan boʻlak oʻzgaradi.';

  @override
  String get introHowBigEdges =>
      'Ikki rangi bir xil boʻlgan ikkita qanotni toping.\nUlarni oldinda moslab, Uw\' bilan birlashtiring.\nJuftlanmagan qirrani oʻrniga qoʻying, keyin Uw markazlarni qaytaradi.';

  @override
  String get introHoldBigEdges =>
      'Juftlayotgan qirrangiz old qavatlarda; tayyor qirralar yuqori va pastki qavatlarda saqlanadi.';

  @override
  String get introWhyBigEdges =>
      'Uw\' ikki qanot uchrashishi uchun markazlarni chetga suradi; Uw natijani saqlab, markazlarni qaytaradi.';

  @override
  String get introHowBigParity =>
      '4×4 ni toʻxtab qolguncha 3×3 kabi tering.\nBitta agʻdarilgan qirra: uzun OLL paritet algoritmi.\nIkkita almashgan qirra: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'Oxirgi qavat yuqorida. OLL pariteti: agʻdarilgan qirra oldinda. PLL pariteti: almashgan qirralar old va orqada.';

  @override
  String get introWhyBigParity =>
      'Qirra qanotlari 3×3 da boʻlmaydigan holatlarga tushib qolishi mumkin; bu algoritmlar aynan shuni tuzatish uchun ichki qavatlarni buradi.';

  @override
  String get dirFaceR => 'Oʻng yon';

  @override
  String get dirFaceL => 'Chap yon';

  @override
  String get dirFaceU => 'Yuqori qator';

  @override
  String get dirFaceD => 'Pastki qator';

  @override
  String get dirFaceF => 'Old tomon';

  @override
  String get dirFaceB => 'Orqa tomon';

  @override
  String get dirMiddle => 'Oʻrta qavat';

  @override
  String get dirWholeCube => 'Butun kubik';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, $depth-qavat';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, $depth qavat chuqurlikda';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, $near–$far-qavatlar';
  }

  @override
  String get dirUp => 'Yuqoriga';

  @override
  String get dirDown => 'Pastga';

  @override
  String get dirLeft => 'Chapga';

  @override
  String get dirRight => 'Oʻngga';

  @override
  String get dirClockwise => 'Soat mili boʻyicha';

  @override
  String get dirCounter => 'Soat miliga qarshi';

  @override
  String get dirBackClockwise => 'Orqadan qaraganda soat mili boʻyicha';

  @override
  String get dirBackCounter => 'Orqadan qaraganda soat miliga qarshi';

  @override
  String get dirHalf => 'Qoʻsh burilish (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Qadamma-qadam aralashtirish';

  @override
  String get dailyScrambleGuide => '3D aralashtirish koʻrsatmasi';

  @override
  String get dailyShowMoves => 'Yurishlar matnini koʻrsatish';

  @override
  String get dailyHideMoves => 'Yurishlar matnini yashirish';

  @override
  String get dailyScrambleGuideTitle => 'Aralashtirish koʻrsatmasi';

  @override
  String get phaseDailyScramble => 'Bugungi kubikni aralashtiring';

  @override
  String get explainDailyScramble =>
      'Terilgan kubikdan boshlang, oq yuqorida, yashil oldinda, va har bir burilishni haqiqiy kubigingizda takrorlang.';

  @override
  String get stageCenters => 'Markaz bloklarini terish';

  @override
  String get stageEdges => 'Tashqi va ichki qirralarni juftlash';

  @override
  String get stageParity => 'Paritetni tuzatish';

  @override
  String get stageCrown1 => 'Birinchi qavat (oq)';

  @override
  String get stageCrown2 => 'Ikkinchi qavat';

  @override
  String get stageCrown3 => 'Uchinchi qavat (sariq)';

  @override
  String get stageOrient => 'Boʻlaklarni toʻgʻri qaratish';

  @override
  String get stageFinish => 'Kubikni yakunlash';

  @override
  String get stageAsThree => '3×3 kabi terish';

  @override
  String get stageTwoByTwo => '2×2 ni terish';

  @override
  String stageHeader(int number, int total, String title) {
    return '$number-bosqich, jami $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Barcha bosqichlar tugadi. Barakalla!';

  @override
  String get trackFiveByFive => '5×5 Professor kubigi';

  @override
  String get trackSixBySix => '6×6 kubik';

  @override
  String get lessonFiveIntro => '5×5 bilan tanishing';

  @override
  String get lessonFiveIntroDesc =>
      'Qoʻzgʻalmas oʻrtalar, markaz ustunchalari, oʻrta qirralar va qanotlar.';

  @override
  String get introGoalFiveIntro =>
      '5×5 bilan tanishing: qoʻzgʻalmas oʻrtalar, markaz ustunchalari, oʻrta qirralar va qanotlar.';

  @override
  String get introHowFiveIntro =>
      'Har bir tomonning qoq oʻrtasi hech qachon siljimaydi.\nHar bir qirra oʻrta boʻlak va ikkita qanotdan iborat.\nIchki qavatlar tashqi qismga tegmasdan boʻlaklarni siljitadi.';

  @override
  String get introHoldFiveIntro =>
      'Xohlaganingizcha: 5×5 da har bir tomonning qoq oʻrtasi hech qachon siljimaydi, shuning uchun oʻsha tomon rangini koʻrsatadi.';

  @override
  String get introWhyFiveIntro =>
      'Qoʻzgʻalmas oʻrtalar ranglar sxemasini belgilaydi, shuning uchun markazlarni notoʻgʻri tartibda terib boʻlmaydi.';

  @override
  String get lessonFiveCenters => '5×5 markazlari';

  @override
  String get lessonFiveCentersDesc =>
      'Har bir markazni uchtalik ustunchalardan tering.';

  @override
  String get introGoalFiveCenters =>
      'Har bir tomonda bir rangli 3×3 markaz blokini tering.';

  @override
  String get introHowFiveCenters =>
      'Qoʻzgʻalmas oʻrta boʻlakdan boshlang: rangni u belgilaydi.\nUchtalik ustunchalar tering va ularni ichki qavat bilan kiriting.\nUstunchani kiritadigan yurish tayyor markazni ham tiklaydi.';

  @override
  String get introHoldFiveCenters =>
      'Terayotgan markazingiz oldinda yoki yuqorida; tayyor markazlar xalaqit bermasligi uchun pastda, chapda yoki oʻngda.';

  @override
  String get introWhyFiveCenters =>
      'Qavatni kiriting, yuqorini burang, qavatni qaytaring: ustunchani kiritgan qavat tayyor markazlarni ham tiklaydi.';

  @override
  String get lessonFiveEdges => '5×5 qirralari';

  @override
  String get lessonFiveEdgesDesc => 'Ikki qanotni oʻrta qirrasiga ulang.';

  @override
  String get introGoalFiveEdges =>
      'Har bir oʻrta qirrani ikki qanoti bilan birlashtiring, shunda 12 ta qirraning hammasi yaxlit boʻlakdek koʻrinadi.';

  @override
  String get introHowFiveEdges =>
      'Oldinda har bir qanotni oʻrta qirrasiga moslang.\nIchki qavatni burang, terilmagan qirrani oʻrniga qoʻying, qaytarib burang.\nOxirgi qirralar uchun: qavat, agʻdarish, qavat.';

  @override
  String get introHoldFiveEdges =>
      'Terayotgan qirrangiz oldinda; tayyor qirralar yuqori va pastki qavatlarda saqlanadi.';

  @override
  String get introWhyFiveEdges =>
      'Ichki qavatni ochib-yopish qanotlarni birlashtiradi, markazlar va saqlangan qirralar esa qaytadi.';

  @override
  String get lessonFiveSolve => '5×5 ni 3×3 kabi terish';

  @override
  String get lessonFiveSolveDesc => '3×3 kabi qavatma-qavat yakunlang.';

  @override
  String get introGoalFiveSolve =>
      'Ixchamlangan 5×5 ni 3×3 kabi, qavatma-qavat, faqat tashqi burilishlar bilan tering.';

  @override
  String get introHowFiveSolve =>
      'Endi faqat tashqi burilishlar, aks holda juftlangan qirralar ajralib ketadi.\nOq xoch va burchaklar, oʻrta qavat, keyin sariq qavat.\nHar bir tomon rangini qoʻzgʻalmas oʻrtalar koʻrsatadi.';

  @override
  String get introHoldFiveSolve =>
      'Birinchi qavat rangi pastda, xuddi 3×3 dagidek; joylanadigan burchak old-oʻngda.';

  @override
  String get introWhyFiveSolve =>
      'Ichki burilishlar markaz va qirralarni yana ajratib yuboradi; tashqi burilishlar har bir blokni 3×3 ning bitta boʻlagi kabi siljitadi.';

  @override
  String get lessonFiveParity => '5×5 qirra pariteti';

  @override
  String get lessonFiveParityDesc =>
      'Qanotlari almashib qolgan qirrani tuzating.';

  @override
  String get introGoalFiveParity =>
      'Ikki tashqi qanoti almashib qolgan yagona qirrani tuzating: bu 5×5 dagi yagona paritet.';

  @override
  String get introHowFiveParity =>
      'Bu agʻdarilgandek koʻrinadigan bitta oxirgi qirra boʻlib chiqadi.\nUzun ichki qavat algoritmini bir marta bajaring.\n5×5 da PLL pariteti yoʻq.';

  @override
  String get introHoldFiveParity =>
      'Oxirgi qavat yuqorida, qanotlari almashgan qirra yuqori qavatning oldida.';

  @override
  String get introWhyFiveParity =>
      '5×5 da faqat bitta qirraning ikki tashqi qanoti almashishi mumkin, shuning uchun bitta algoritm yetarli.';

  @override
  String get lessonSixIntro => '6×6 bilan tanishing';

  @override
  String get lessonSixIntroDesc =>
      'Qoʻzgʻalmas markazlar yoʻq, har bir qirrada toʻrtta boʻlak.';

  @override
  String get introGoalSixIntro =>
      '6×6 bilan tanishing: har tomonda oʻn oltita markaz boʻlagi va har qirrada toʻrtta boʻlak.';

  @override
  String get introHowSixIntro =>
      'Hech bir markaz qoʻzgʻalmas emas: ranglarni terish davomida oʻzingiz tanlaysiz.\nHar bir qirraning tashqi va ichki qanotlari bor.\nKeng burilishlar uchtagacha qavatni siljitishi mumkin.';

  @override
  String get introHoldSixIntro =>
      'Boshida xohlaganingizcha: 4×4 kabi 6×6 da ham qoʻzgʻalmas markaz yoʻq.';

  @override
  String get introWhySixIntro =>
      '4×4 va 5×5 ni tera olsangiz, 6×6 — kattaroq bloklar bilan oʻsha reduksiyaning oʻzi.';

  @override
  String get lessonSixCenters => '6×6 markazlari';

  @override
  String get lessonSixCentersDesc =>
      '4×4 markazlarni toʻrttalik ustunchalardan tering.';

  @override
  String get introGoalSixCenters =>
      'Har bir tomonda yaxlit bir rangli 4×4 markaz blokini tering.';

  @override
  String get introHowSixCenters =>
      'Avval ranglar tartibini burchakka qarab tekshiring: hech bir markaz qoʻzgʻalmas emas.\nToʻrttalik ustunchalar tering va ularni yonma-yon suring.\nOxirgi ikki markazda boʻlaklarni bittadan suring: qavat, yuqori, qaytarish.';

  @override
  String get introHoldSixCenters =>
      'Terayotgan tomoningiz oldinda, tayyor markazlar chapda, oʻngda yoki pastda.';

  @override
  String get introWhySixCenters =>
      'Ustunchalar ichki qavatlar bilan birlashadi va har bir qavat qaytariladi, shuning uchun tayyor markazlar butun qoladi.';

  @override
  String get lessonSixEdges => '6×6 qirralari';

  @override
  String get lessonSixEdgesDesc =>
      'Har bir qirraning toʻrtta boʻlagini yigʻing.';

  @override
  String get introGoalSixEdges =>
      'Har bir qirraning toʻrtta boʻlagini yigʻing, shunda 6×6 da 12 ta butun qirra boʻladi.';

  @override
  String get introHowSixEdges =>
      'Bitta qirraning tashqi va ichki qanotlarini oldinda moslang.\nChuqur keng qavat qirrani kiritadi va chiqaradi.\nBitta boʻlakni boʻshatish uchun tayyor qirrani hech qachon buzmang.';

  @override
  String get introHoldSixEdges =>
      'Terayotgan qirrangiz oldinda; tayyor qirralar yuqori va pastki qavatlarda turadi.';

  @override
  String get introWhySixEdges =>
      'Chuqur keng burilish qanotlar uchrashishi uchun markazlarni chetga suradi, keyin ularni qaytaradi.';

  @override
  String get lessonSixSolve => '6×6 ni 3×3 kabi terish';

  @override
  String get lessonSixSolveDesc => '3×3 kabi qavatma-qavat yakunlang.';

  @override
  String get introGoalSixSolve =>
      'Ixchamlangan 6×6 ni 3×3 kabi, qavatma-qavat, faqat tashqi burilishlar bilan tering.';

  @override
  String get introHowSixSolve =>
      'Endi faqat tashqi burilishlar: ichki burilish markaz yoki qirrani ajratib yuboradi.\nHar bir tomon rangini siz tergan markazlar koʻrsatadi.\nOq xoch va burchaklar, oʻrta qavat, keyin sariq qavat.';

  @override
  String get introHoldSixSolve =>
      'Birinchi qavat rangi pastda, xuddi 3×3 dagidek; joylanadigan burchak old-oʻngda.';

  @override
  String get introWhySixSolve =>
      'Tashqi burilishlar har bir 4×4 markazni va har bir qirrani xuddi 3×3 dagidek bitta boʻlak kabi siljitadi.';

  @override
  String get lessonSixParity => '6×6 pariteti';

  @override
  String get lessonSixParityDesc =>
      'Bitta agʻdarilgan yoki ikkita almashgan qirra.';

  @override
  String get introGoalSixParity =>
      '3×3 da hech qachon boʻlmaydigan ikki 6×6 holatini tuzating: bitta agʻdarilgan yoki ikkita almashgan qirra.';

  @override
  String get introHowSixParity =>
      'Toʻxtab qolguncha 3×3 kabi tering.\nBitta agʻdarilgan qirra: 3Rw li uzun paritet algoritmi.\nIkkita almashgan qirra: ichki qoʻsh burilishlardan iborat qisqa algoritm.';

  @override
  String get introHoldSixParity =>
      'Oxirgi qavat yuqorida. Agʻdarilgan qirra oldinda; ikkita almashgan qirra boʻlsa, old va orqada.';

  @override
  String get introWhySixParity =>
      '4×4 kabi 6×6 ham bitta agʻdarilgan yoki ikkita almashgan qirra bilan tugashi mumkin; ichki qavat algoritmlari ularni tuzatadi va qolganiga tegmaydi.';

  @override
  String get stepFivePieces => '5×5 boʻlaklari';

  @override
  String get stepFivePiecesBody =>
      'Har bir tomonning qoq oʻrtadagi boʻlagi hech qachon siljimaydi, shuning uchun ranglar sxemasi notoʻgʻri chiqmaydi. Uning atrofida sakkizta markaz boʻlagi bor: burchak va qirra markazlari hech qachon turini almashtirmaydi. Har bir qirra oʻrta boʻlak va ikkita qanotdan iborat.';

  @override
  String get stepFiveSlices => 'Uch xil burilish';

  @override
  String get stepFiveSlicesBody =>
      'Tashqi burilishlar bitta tomonni siljitadi. Keng burilishlar tomonni orqasidagi qavat bilan birga siljitadi. Ichki burilishlar faqat ichkaridagi qavatni siljitadi: boʻlaklar tashqi qismga tegmasdan shunday oʻrin almashadi.';

  @override
  String get stepFiveCenterBar => 'Markaz ustunchalari';

  @override
  String get stepFiveCenterBarBody =>
      'Uchta mos markaz boʻlagidan qator tering, uni ichki qavat bilan kiriting, yuqorini burang va qavatni qaytaring: ustunchani kiritadigan yurish tayyor markazni ham tiklaydi. Uchta ustuncha bitta markaz boʻladi.';

  @override
  String get stepFiveCenterSwap => 'Buzmasdan almashtirish';

  @override
  String get stepFiveCenterSwapBody =>
      'Bitta markaz boʻlagini siljitish uchun: ichki qavatni burang, yuqorini burang, qavatni qaytaring, yuqorini qaytaring. Tayyor markazlar har safar tiklanadi.';

  @override
  String get stepFiveEdgePair => 'Qanotlarni oʻrta qirra bilan juftlash';

  @override
  String get stepFiveEdgePairBody =>
      'Qanotni oldinda mos oʻrta qirrasi yoniga keltiring, ichki qavatni pastga burang, qisqa trigger bilan terilmagan qirrani oʻrniga qoʻying, keyin ichki qavatni qaytaring.';

  @override
  String get stepFiveEdgeLast => 'Oxirgi qirralar';

  @override
  String get stepFiveEdgeLastBody =>
      'Almashtirish uchun boʻsh qirra qolmasa, «qavat, agʻdarish, qavat»dan foydalaning: keng burilish, qisqa trigger va teskari keng burilish tayyor qirralarni buzmasdan oxirgilarini juftlaydi.';

  @override
  String get stepFiveAsThree => 'Endi bu 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Markaz va qirralar tayyor boʻlgach, 5×5 katta 3×3 kabi ishlaydi. Faqat tashqi burilishlardan foydalaning va qavatma-qavat boring: oq xoch va burchaklar, oʻrta qavat, keyin sariq qavat. 5×5 da PLL pariteti yoʻq.';

  @override
  String get stepFiveEdgeParity => 'Oxirgi qirra qanotlarini almashtirish';

  @override
  String get stepFiveEdgeParityBack => 'Buzilgan qirra orqada';

  @override
  String get stepFiveEdgeParityBody =>
      'Baʼzan oxirgi qirraning ikki tashqi qanoti almashib qoladi va u agʻdarilgandek koʻrinadi: bu 5×5 ning yagona pariteti. Uni yuqori qavatning oldida tuting va ichki qavat algoritmini bir marta bajaring; qolgan hammasi joyiga qaytadi.';

  @override
  String get stepSixPieces => '6×6 boʻlaklari';

  @override
  String get stepSixPiecesBody =>
      '4×4 kabi 6×6 da ham qoʻzgʻalmas markaz yoʻq: har bir tomon rangini oʻn oltita markaz boʻlagi tashkil qiladi, shuning uchun avval ranglar tartibini burchakka qarab tekshiring. Har bir qirrada toʻrtta qanot bor: ikkita tashqi va ikkita ichki.';

  @override
  String get stepSixSlices => 'Chuqurroq qavatlarni burish';

  @override
  String get stepSixSlicesBody =>
      'Keng burilishlar tomondan boshlab ikki yoki uch qavatni siljitishi mumkin. Ikkinchi yoki uchinchi qavatdagi ichki burilishlar markazlar va qirralar uchun asosiy vositadir.';

  @override
  String get stepSixCenterBar => 'Toʻrttalik ustunchalar';

  @override
  String get stepSixCenterBarBody =>
      'Toʻrtta mos markaz boʻlagidan qatorlar tering va ularni ichki burilishlar bilan yonma-yon suring, har safar qavatni qaytaring, toki tomon yaxlit 4×4 blok boʻlguncha.';

  @override
  String get stepSixCenterSwap => 'Boʻlaklarni bittadan siljitish';

  @override
  String get stepSixCenterSwapBody =>
      'Uchinchi qavatni burang, yuqorini burang, qavatni qaytaring, yuqorini qaytaring: bitta markaz boʻlagi siljiydi, tayyor markazlar esa qaytadi. Bundan hech bir ustuncha toʻgʻri kelmaganda, oxirgi ikki markaz uchun foydalaning.';

  @override
  String get stepSixEdgePair => 'Toʻrt boʻlak, bitta qirra';

  @override
  String get stepSixEdgePairBody =>
      'Qirraning toʻrtta qanotini chuqur keng qavat bilan oldinga yigʻing, qisqa trigger bilan terilmagan qirrani oʻrniga qoʻying, keyin keng qavatni qaytaring.';

  @override
  String get stepSixEdgeLast => 'Oxirgi qirralar';

  @override
  String get stepSixEdgeLastBody =>
      'Oxirgi qirralarni chuqur keng burilish va uning teskarisi orasidagi qisqa trigger bilan juftlang, shunda tayyor qirralar juftligicha qoladi. Bitta boʻlakni boʻshatish uchun tayyor qirrani hech qachon buzmang.';

  @override
  String get stepSixAsThree => 'Endi bu 3×3';

  @override
  String get stepSixAsThreeBody =>
      '4×4 markazlar va juftlangan qirralar tayyor boʻlgach, 6×6 ni 3×3 kabi qavatma-qavat, faqat tashqi burilishlar bilan tering. Oxiridagi bitta agʻdarilgan yoki ikkita almashgan qirra xato emas, paritetdir.';

  @override
  String get stepSixOllParity => 'Bitta agʻdarilgan qirra';

  @override
  String get stepSixOllParityBody =>
      'Oxirgi qavatda agʻdarilgandek koʻringan bitta qirra — paritet. Uni yuqori qavatning oldida tuting va uzun algoritmni bajaring: u toʻrttala qanotni agʻdaradi, chap va oʻng yuqori qirralarni ham almashtiradi, dastlabki ikki qavatga esa tegmaydi.';

  @override
  String get stepSixPllParity => 'Ikkita almashgan qirra';

  @override
  String get stepSixPllParityBody =>
      'Eng oxirida ikki qirra almashgandek koʻrinsa, ularni yuqori qavatning oldi va orqasida tuting va ichki qoʻsh burilishlardan iborat qisqa algoritmni bajaring: ikkala qirraning toʻrttala qanoti oʻrin almashadi.';

  @override
  String get stepSixWingRule => 'Toʻrt qanotmi yoki ikki?';

  @override
  String get stepSixWingRuleBody =>
      '6×6 qirrasi 4 ta qanotdan iborat. Agʻdarilgandek koʻringan qirrani tuzatishdan oldin diqqat bilan qarang: 4 ta qanotning hammasi agʻdarilgan boʻlsa, odatiy 3 qavatli OLL paritetidan; faqat 2 ta ichki qanot agʻdarilgan boʻlsa, ichki qanot paritetidan foydalaning. Kubikda ichki qanot holati koʻrsatilgan.';

  @override
  String get stepSixInnerWingParity => 'Ikki ichki qanot agʻdarilgan';

  @override
  String get stepSixInnerWingParityBody =>
      'Bu yerda old yuqori qirraning tashqi qanotlari joyida, faqat 2 ta ichki qanot agʻdarilgan. Oʻsha qirrani yuqori qavatning oldida tuting va faqat uchinchi qavatlarni (3R, 3L) burang: ichki qanotlar qaytib agʻdariladi, kubikning qolgani terilganicha qoladi.';

  @override
  String get stageTwoFirstLayer => 'Pastki qavatni terish';

  @override
  String get stageTwoTopColor => 'Yuqorini bir rangli qilish';

  @override
  String get stageTwoFinish => 'Burchaklarni yakunlash';

  @override
  String get explainTwoFirstLayer =>
      'Pastki qavatni tugating: uning toʻrtta burchagi bir-biriga va yon ranglarga mos kelsin.';

  @override
  String get explainTwoTopColor =>
      'Pastki qavatni saqlagan holda toʻrtta ustki stiker bir xil rangda boʻlguncha yuqorini burang.';

  @override
  String get explainTwoFinish =>
      'Kubikni yakunlash uchun oxirgi burchaklarni joyiga olib boring.';

  @override
  String get tabSolve => 'Terish';

  @override
  String get tabScan => 'Skanerlash';

  @override
  String get tabAcademy => 'Akademiya';

  @override
  String get tabTrain => 'Mashq';

  @override
  String get openCubeSolver => '3D kubik va yechuvchini ochish';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Mashq';

  @override
  String get trainSubtitle => 'Mahoratingizni har kuni oshiring.';

  @override
  String get settings => 'Sozlamalar';

  @override
  String get settingsSoundHaptics => 'Ovoz va tebranish';

  @override
  String get settingsSoundHapticsDesc =>
      'Kubikni burganda chertish ovozi va tebranish.';

  @override
  String get settingsAnimationSpeed => 'Standart animatsiya tezligi';

  @override
  String get settingsAnimationSpeedDesc =>
      'Yurishlar ijro etilganda kubik qanchalik tez burilishi.';

  @override
  String get settingsResetProgress => 'Natijalarni tozalash';

  @override
  String get settingsResetProgressDesc =>
      'Akademiyadagi tugatilgan darslar va kunlik seriyani oʻchirish.';

  @override
  String get resetProgressTitle => 'Barcha natijalar tozalansinmi?';

  @override
  String get resetProgressBody =>
      'Tugatilgan darslaringiz va kunlik seriyangiz oʻchiriladi. Buni ortga qaytarib boʻlmaydi.';

  @override
  String get resetProgressDone => 'Natijalar tozalandi.';

  @override
  String get cancel => 'Bekor qilish';

  @override
  String get settingsPrivacyAds => 'Maxfiylik va reklama';

  @override
  String get settingsPrivacyAdsDesc =>
      'Reklama roziligi tanlovlarini koʻrish yoki oʻzgartirish.';

  @override
  String get playbackPrevious => 'Oldingi';

  @override
  String get playbackNext => 'Keyingi';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta yurishda terildi!',
      one: '1 ta yurishda terildi!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Keyingi versiyaga hissa qoʻshing';

  @override
  String get feedbackBody =>
      'Funksiya taklif qilmoqchimisiz yoki CubeMentorʼning keyingi versiyasiga taʼsir koʻrsatmoqchimisiz? Bizga yozing:';

  @override
  String get feedbackEmailCopied =>
      'Pochta ilovasi topilmadi, shuning uchun manzilni buferga nusxaladik.';

  @override
  String get adWatchToUnlock => 'Reklamani koʻrish';

  @override
  String get adLoading => 'Qisqa video yuklanmoqda…';

  @override
  String get adRewardNotEarned => 'Ochish uchun videoni oxirigacha koʻring.';

  @override
  String get adUnavailableFreePass =>
      'Hozir video mavjud emas — bu safar bepul ochildi.';

  @override
  String get settingsPrivacyAdsError =>
      'Maxfiylik sozlamalarini ochib boʻlmadi. Keyinroq urinib koʻring.';

  @override
  String get celebrateAnon => 'Barakalla!';

  @override
  String get celebrateCubeSolved => 'Kubik terildi!';

  @override
  String get celebrateDailyDone => 'Kunlik sinov bajarildi!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit yurish',
      one: '$count / 1 yurish',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Har qanday skramblni $limit ta yoki undan kam yurishda terish mumkin',
      one: 'Har qanday skramblni 1 ta yoki undan kam yurishda terish mumkin',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Hozir emas';

  @override
  String get settingsColorScheme => 'Kubik ranglar sxemasi';

  @override
  String get colorSchemeWestern => 'Gʻarbiy';

  @override
  String get colorSchemeJapanese => 'Yaponcha';

  @override
  String get colorSchemeWesternDesc =>
      'Oq sariqqa, koʻk yashilga qarama-qarshi';

  @override
  String get colorSchemeJapaneseDesc =>
      'Oq koʻkka, sariq yashilga qarama-qarshi';

  @override
  String dailyYourTime(String time) {
    return 'Vaqtingiz: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Kubikni koʻzdan kechirish uchun $seconds soniyangiz bor. Hisobni boshlash uchun bosing.';
  }

  @override
  String get timerInspectTapReady => 'Terishga tayyor boʻlsangiz, bosing';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Koʻzdan kechirish $seconds s dan oshdi, shuning uchun vaqt oʻzi boshlandi: +2 s jarima';
  }

  @override
  String timerAvgOf(int count) {
    return '$count talik oʻrtacha';
  }

  @override
  String get timerAvgNote => 'Oʻrtachaga eng yaxshi va eng yomon vaqt kirmaydi';

  @override
  String get timerPbSub => 'Eng yaxshi natija';

  @override
  String get timerPlus2Caption => '+2 s jarima';

  @override
  String get timerDnfCaption => 'Tugatilmagan';

  @override
  String get timerDeleteCaption => 'Bu natijani oʻchirish';

  @override
  String get patternBullsEye => 'Nishon';

  @override
  String get patternFramedCenter => 'Hoshiyali markaz';

  @override
  String get patternBlockCheckerboard => 'Blokli shaxmat taxtasi';

  @override
  String get patternCubeInCubeInCube => 'Kubik ichida kubik ichida kubik';

  @override
  String get patternUnionJack => 'Britaniya bayrogʻi';

  @override
  String get patternKilt => 'Kilt';

  @override
  String get patternSixTs => 'Oltita T';

  @override
  String get patternTwinPeaks => 'Egizak choʻqqilar';

  @override
  String get patternSpiral => 'Spiral';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Markaz nuqtalari';

  @override
  String get patternStripes => 'Yoʻl-yoʻl';

  @override
  String get patternAnaconda => 'Anakonda';

  @override
  String get patternZigzag => 'Zigzag';

  @override
  String get patternFourSpots => 'Toʻrt nuqta';

  @override
  String get patternGreenMamba => 'Yashil mamba';

  @override
  String get patternPlusMinus => 'Plyus-minus';

  @override
  String guideStepCounter(int current, int total) {
    return 'Qadam $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Yurish $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Yurish $current / $total';
  }

  @override
  String get dailyStep1Title => '1-qadam: kubikni aralashtiring';

  @override
  String get dailyStep2Title => '2-qadam: kubikni tering';

  @override
  String dailyPersonalBest(String time) {
    return 'Shaxsiy rekord: $time';
  }

  @override
  String get dailyRecentDays => 'Soʻnggi kunlar';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kunlik seriya! Zoʻr ketyapsiz!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Kubik aralashtirildi! Endi uni tering';

  @override
  String get dailyCongratsTitle => 'Tabriklaymiz!';

  @override
  String dailyCongratsBody(String time) {
    return 'Bugungi sinovni $time da terdingiz.';
  }

  @override
  String get dailyCongratsDone => 'Sinovga qaytish';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta naqsh',
      one: '1 ta naqsh',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'Qoʻsh burilish · 180°';

  @override
  String get homeAcademy => 'Akademiya';

  @override
  String get homePatterns => 'Ajoyib naqshlar';

  @override
  String get homePractice => 'Taymer va kunlik sinov';

  @override
  String get homeTapToPlay => '3D da oʻynash uchun kubikni bosing';

  @override
  String get homeScanSolveDesc => 'Kamera yoki qoʻlda kiritish';

  @override
  String get homeAcademyDesc => 'Qadamma-qadam darslar';

  @override
  String get homePatternsDesc => 'Hayratlanarli 3D naqshlar';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kun',
      one: '1 kun',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'Bugungi sinov sizni kutmoqda';

  @override
  String get scanChoiceSubtitle => 'Nimadan boshlaymiz?';

  @override
  String get scanChoiceCamera => 'Kamera bilan skanerlash';

  @override
  String get scanChoiceCameraDesc =>
      'Har bir tomonni kameraga koʻrsating va yechimini oling.';

  @override
  String get academyAllSizes => 'Barcha oʻlchamlar';

  @override
  String homeAcademyProgress(int done, int total) {
    return 'Tugatilgan darslar: $done / $total';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • tugatildi: $done / $total';
  }

  @override
  String get lessonStageConcept => 'Gʻoya';

  @override
  String get lessonStageExamples => 'Misollar';

  @override
  String get lessonStagePractice => 'Mashq';

  @override
  String get lessonStageNext => 'Barakalla!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return '$index-bosqich, jami $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return '$index-misol, jami $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return '$index-mashq, jami $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Toʻgʻridan-toʻgʻri «$lesson» darsiga oʻting.';
  }

  @override
  String get lessonFreePractice => 'Erkin mashq';

  @override
  String freePracticeBanner(String topic) {
    return 'Erkin mashq qiling: kubikni boshidan «$topic» bosqichigacha tering!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return '«$face» tomonni strelka koʻrsatgandek burang. Markazi joyida qoladi; faqat atrofidagi boʻlaklar siljiydi.';
  }

  @override
  String cueTrigger(String front) {
    return 'Oʻng qoʻl triggeri, «$front» sizga qaragan: oʻng tomon yuqoriga, yuqori chapga, oʻng tomon pastga, yuqori yana oʻngga.';
  }

  @override
  String get cueTriggerBack =>
      'Ketma-ket oltinchi trigger kubikni aynan asl holiga qaytaradi. Olti — sehrli son!';

  @override
  String cueSliceInner(String face) {
    return 'Faqat «$face» tomon yonidagi ichki qavatni burang. «$face» tomonning oʻzi qimirlamaydi, shuning uchun markazlar ajraladi.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Keng burilish: «$face» tomon va yonidagi qavat bitta qalin qavatdek birga buriladi.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Butun kubikni shunday aylantiringki, «$top» markaz yuqorida boʻlsin, «$front» markaz sizga qarasin.';
  }

  @override
  String get cueTurnTop =>
      'Keyingi algoritmga tayyorlash uchun strelka koʻrsatgandek faqat yuqori qavatni burang.';

  @override
  String get cueAlignTop =>
      'Oxirgi yurish: ranglar mos kelishi uchun yuqori qavatni burang. Tayyor!';

  @override
  String cueCrossTop(String piece, String center) {
    return '«$piece» qirra yuqori qavatda. Qirra «$center» markaz ustiga aniq kelguncha yuqorini burang, keyin uni tushirish uchun oʻsha tomonni ikki marta burang.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return '«$piece» qirra oʻrta qavatda qolib ketgan. Uni yuqoriga chiqaring, «$center» markaz ustiga moslang, keyin tushiring.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return '«$piece» qirra oʻz joyida, lekin agʻdarilgan: oq rangi yonga qaragan. Uni chiqarib, oq rangini tepaga qaratib yuqoriga koʻtaring, keyin «$center» markaz yoniga tushiring.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'CFOP uslubi: pastki qavat ham burilishi mumkin. «$piece» qirrani tushiring va «$center» markazga mos kelishi uchun pastni burang.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Yuqorini shunday burangki, «$piece» burchak oʻz uyachasi ustida, «$a» va «$b» tomonlar orasida tursin. Toʻgʻri holda tushguncha oʻng qoʻl triggerini takrorlang.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return '«$piece» burchak oʻz uyachasida, lekin burilib qolgan. Bitta trigger uni chiqaradi (oʻrniga sariq burchak kiradi); oq rangi pastda qaytib tushguncha oʻsha uyacha ustida takrorlang. Uning ortidan kubikni aylantirmang.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return '«$piece» qirra «$a» markazga mos kelguncha yuqorini burang, keyin uni pastga-oʻngga, «$a» va «$b» orasidagi uyachaga yuboring.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return '«$piece» qirra «$a» markazga mos kelguncha yuqorini burang, keyin uni pastga-chapga, «$a» va «$b» orasidagi uyachaga yuboring.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return '«$piece» qirra oʻz uyachasida, lekin agʻdarilgan. Uni yuqoriga itarib chiqarish uchun u yerga sariq qirra joylang, keyin uni yana «$a» va «$b» orasiga joylang.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Sariq chiziq: yuqorini chiziq chapdan oʻngga yotadigan qilib burang, «$front» sizga qarab tursin, keyin sariq xoch algoritmini bajaring.';
  }

  @override
  String cueYellowL(String front) {
    return 'Sariq L: yuqorini L orqa-chapga qaraydigan qilib burang, «$front» sizga qarab tursin, keyin algoritmni bajaring. Shakl chiziqqa aylanadi.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Faqat sariq markaz sariq: nuqta. L hosil qilish uchun «$front» sizga qaragan holda algoritmni bir marta bajaring. Nuqtaga uch aylanish kerak boʻlishi mumkin, davom eting.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return '«$piece» qirra «$center» markazga mos kelguncha yuqorini burang.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Ikkita mos qirra orqada va oʻngda turibdi. «$front» sizga qaragan holda almashtirishni bajaring: old va chap qirralar oʻrin almashadi.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Mos qirralar qarama-qarshi turibdi. «$front» sizga qaragan holda almashtirishni bir marta bajaring; shundan keyin ikki qoʻshni qirra mos keladi.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return '«$piece» burchak allaqachon oʻz joyida. Uni old-oʻngda, «$front» sizga qaragan holda tuting va qolgan uchta burchakni aylantiring.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Hali hech bir sariq burchak oʻz joyida emas. «$front» sizga qaragan holda bir marta aylantiring; shundan keyin bitta burchak uyiga keladi.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Old-oʻngdagi «$piece» burchakni burang: sarigʻi yuqoriga qaraguncha pastki triggerni juft-juft takrorlang. Pastki qavatlar hozircha tartibsiz; ular oxirgi burchak bilan qaytadi!';
  }

  @override
  String cueTwistFour(String piece) {
    return '«$piece» burchakka bu safar toʻrtta trigger kerak. Davom eting: sariq doim ikki yoki toʻrttadan keyin yuqoriga chiqadi.';
  }

  @override
  String get cueTwistNext =>
      'Navbatdagi burilgan burchakni old-oʻngga keltirish uchun faqat yuqori qavatni burang. Hozir butun kubikni aylantirmang!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Yuqorida «$piece» burchakni «$edge» qirra bilan juftlang, keyin juftni «$a» va «$b» orasidagi uyachaga joylang.';
  }

  @override
  String cueF2lStuck(String piece) {
    return '«$piece» burchak uyachasida notoʻgʻri qirra bilan qolib ketgan. Avval uni yuqoriga chiqaring, keyin juftlab joylang.';
  }

  @override
  String cueOllSune(String front) {
    return '«$front» sizga qaragan holda sariq burchaklarni yuqoriga qaratish uchun Sune ni bajaring.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Bu safar bitta Sune yetmadi. Yuqorini burang va «$front» sizga qaragan holda Sune ni yana bajaring.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Ikki burchak almashishi kerak. Bir xil juftni (faralarni) chapda, «$front» sizga qaragan holda tuting va T-perm ni bajaring.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Burchaklar tayyor. «$piece» qirrani orqada tuting va qolgan uchta qirrani U-perm bilan aylantiring.';
  }

  @override
  String get cuePllNoEdge =>
      'Hali hech bir yuqori qirra markaziga mos emas. Istalgan tomondan U-perm ni bir marta bajaring; shundan keyin bittasi mos keladi.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Yuqoridagi ikki qoʻshni burchak almashishi kerak. Bir xil juftni chapda, «$front» sizga qaragan holda tuting va almashtirishni bajaring.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Almashadigan ikki burchak diagonal boʻyicha turibdi. «$front» sizga qaragan holda diagonal almashtirishni bajaring.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Adashgan «$color» markaz boʻlagini markazlarning 3 talik sikli bilan uyiga qaytaring: qavat, yuqori, qavat, keyin hammasini qaytaring.';
  }

  @override
  String cueCenterBar(String color) {
    return '«$color» markaz boʻlaklarining butun ustunchasi notoʻgʻri tomonda turibdi. Uni ichki qavat bilan koʻtaring, yuqorini burang va uyiga qaytaring.';
  }

  @override
  String cueEdgePair(String piece) {
    return '«$piece» qirraning ikkala boʻlagini juftlang: ularni moslang, qavatni burang, oʻng qoʻl yurishlari bilan juftlanmagan qirrani oʻrniga qoʻying, keyin qavatni qaytaring.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Oxirgi qirralar: «$piece» qirrani barcha tayyor qirralarni saqlaydigan oxirgi ikki qirra algoritmi bilan juftlang.';
  }

  @override
  String cueParityOll(String front) {
    return 'OLL pariteti: yuqoridagi bitta qirra agʻdarilgan, 3×3 da bunday boʻlmaydi. Uni oldinda, «$front» sizga qaragan holda tuting va oddiy OLL dan oldin paritet algoritmini bajaring.';
  }

  @override
  String get cueParityPll =>
      'PLL pariteti: yuqoridagi ikki qirra almashib qolgan, 3×3 da bunday boʻlmaydi. Ularni old va orqada tuting, paritet almashtirishini bajaring, keyin yuqorini moslang.';

  @override
  String cueParityFive(String front) {
    return 'Qirra pariteti: bitta qirraning ikki tashqi qanoti almashib qolgan, bu 5×5 dagi yagona paritet. Oʻsha qirrani oldinda, «$front» sizga qaragan holda tuting va algoritmni bir marta bajaring.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Ichki qanot pariteti: yuqori qirraning faqat 2 ta ichki qanoti agʻdarilgan. Uni oldinda, «$front» sizga qaragan holda tuting va faqat uchinchi qavatlarni burang.';
  }

  @override
  String get wingRuleAllFour => '4 ta qanotning hammasi agʻdarilgan';

  @override
  String get wingRuleAllFourFix => '3 qavatli OLL pariteti (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Faqat 2 ta ichki qanot agʻdarilgan';

  @override
  String get wingRuleInnerTwoFix => 'Ichki qanot pariteti (3R)';

  @override
  String get onboardingSkip => 'Oʻtkazib yuborish';

  @override
  String get onboardingNext => 'Keyingi';

  @override
  String get onboardingStart => 'Boshlash';

  @override
  String get onboardingWhatTitle => 'Kubigingiz soniyalarda teriladi.';

  @override
  String get onboardingWhatBody =>
      '2×2 dan 6×6 gacha har qanday kubikni tering, oʻrganing va oʻynang.';

  @override
  String get onboardingScanTitle => 'Qarating, skanerlang, tayyor!';

  @override
  String get onboardingScanBody =>
      'Kamerani qarating va 3D yechimga ergashing.';

  @override
  String get onboardingLearnTitle => 'Akademiyada oʻrganing';

  @override
  String get onboardingLearnBody =>
      'Qisqa darslar sizni noldan terilgan kubikkacha olib boradi.';

  @override
  String get scanChoiceManualDesc =>
      'Har bir tomon ranglarini stikerma-stiker bosib kiriting.';

  @override
  String get scanChoiceManual => 'Ranglarni qoʻlda kiritish';

  @override
  String get scanTryAgain => 'Qayta urinish';

  @override
  String get scanEditManually => 'Ranglarni qoʻlda tuzatish';

  @override
  String get crownExplain =>
      'Qavat — kubikning bitta gorizontal kesimi: birinchisi pastdagi oq qavat, ikkinchisi oʻrta qavat, uchinchisi yuqoridagi sariq qavat.';

  @override
  String get lessonObjectiveHeading => 'Maqsadingiz';

  @override
  String get dirRowTop => 'Old tomonning yuqori qatori';

  @override
  String get dirRowBottom => 'Old tomonning pastki qatori';

  @override
  String get dirColumnRight => 'Old tomonning oʻng ustuni';

  @override
  String get dirColumnLeft => 'Old tomonning chap ustuni';

  @override
  String get solveChoiceTitle => 'Uni qanday termoqchisiz?';

  @override
  String get solveChoiceFastDesc => 'Eng qisqa yechim, yurishma-yurish.';

  @override
  String get solveChoiceGuidedDesc =>
      'Qavatma-qavat usulni qadam-baqadam oʻrganing.';

  @override
  String get guidedSolvedTitle => 'Terildi!';

  @override
  String get guidedSolvedBody =>
      'Barcha qadamlarni bajarib, kubikni terdingiz.';

  @override
  String get solveAgain => 'Yana terish';

  @override
  String get backToHome => 'Bosh sahifaga';

  @override
  String get dailyStatTime => 'Bugungi vaqt';

  @override
  String get dailyStatBest => 'Shaxsiy rekord';

  @override
  String get dailyStatStreak => 'Joriy seriya';

  @override
  String get dailyStatBestStreak => 'Eng uzun seriya';

  @override
  String get privacyPolicyTitle => 'Maxfiylik siyosati';

  @override
  String get settingsPrivacyPolicyDesc =>
      'CubeMentor nimani saqlaydi va reklama nimadan foydalanadi.';

  @override
  String get privacyIntro =>
      'CubeMentor hisobsiz va oʻz serverlarisiz ishlaydi. Bu sahifada qurilmangizda nima qolishi va reklama hamkorimiz nimadan foydalanishi tushuntiriladi.';

  @override
  String get privacyDataTitle => 'Maʼlumotlaringiz qurilmangizda qoladi';

  @override
  String get privacyDataBody =>
      'Tilingiz, sozlamalar, darslardagi natijalar, terish vaqtlari va kunlik seriya faqat shu qurilmada saqlanadi. Bizda serverlar yoʻq, shuning uchun ularni hech qachon olmaymiz. Ilovani oʻchirsangiz, ular ham oʻchadi.';

  @override
  String get privacyCameraTitle => 'Kamera';

  @override
  String get privacyCameraBody =>
      'Kamera faqat kubikni skanerlayotganingizda ishlatiladi. Kadrlar stiker ranglarini aniqlash uchun qurilmangizning oʻzida tahlil qilinadi; hech qanday foto yoki video saqlanmaydi va hech qayerga yuborilmaydi.';

  @override
  String get privacyAdsTitle => 'Reklama';

  @override
  String get privacyAdsBody =>
      'Ilova Google AdMob reklamalarini koʻrsatadi. Google reklamani koʻrsatish va oʻlchash uchun oʻz maxfiylik siyosatida yozilganidek qurilma identifikatorlari va reklama bilan oʻzaro taʼsir maʼlumotlaridan foydalanishi mumkin. Qonun talab qilgan joylarda avval roziligingiz soʻraladi, uni Sozlamalarda oʻzgartirishingiz mumkin.';

  @override
  String get privacyContactTitle => 'Aloqa';

  @override
  String privacyContactBody(String email) {
    return 'Maxfiylik boʻyicha savollaringiz bormi? Bizga yozing: $email.';
  }

  @override
  String get scanTurnLeftShort => 'Chapga burang';

  @override
  String get scanTurnRightShort => 'Oʻngga burang';

  @override
  String get scanTurnDownShort => 'Pastga burang';

  @override
  String get scanTurnUpShort => 'Yuqoriga burang';

  @override
  String get scanFlipCube => 'Kubikni agʻdaring (180°)';

  @override
  String get scanHoldStill => 'Qimirlatmang…';

  @override
  String get scanCaptured => 'Olindi!';

  @override
  String get scanSameFace => 'Bu tomon allaqachon skanerlangan';

  @override
  String get scanPreviewBadge =>
      'Dastlabki koʻrinish · ranglar 6 tomondan keyin tekshiriladi';

  @override
  String get scanRescanThisFace => 'Bu tomonni qayta skanerlash';

  @override
  String get scanStartOverTitle => 'Boshidan boshlansinmi?';

  @override
  String get scanStartOverBody =>
      'Bu skanerlangan 6 tomonning hammasini oʻchiradi. Bitta tomonni tuzatish uchun faqat oʻshani qayta skanerlang.';

  @override
  String get scanZoomHint =>
      'Kattalashtirish va ranglarini tuzatish uchun tomonni bosing';

  @override
  String get scanFaceEditorDone => 'Tayyor';

  @override
  String get scanReportInaccurate => 'Notoʻgʻri skanerlash haqida xabar berish';

  @override
  String get scanReportSaved =>
      'Skanerni yaxshilashga yordam berish uchun natija shu qurilmada saqlandi.';

  @override
  String get scanReportCopy => 'Nusxalash';

  @override
  String get scanReportCopied => 'Skanerlash maʼlumotlari nusxalandi';

  @override
  String get scanReportFailed => 'Skanerlashni saqlab boʻlmadi.';

  @override
  String get scanIssueInnerCenters =>
      'Baʼzi markaz stikerlari notoʻgʻri koʻrinadi: har bir rangda markazlar soni teng boʻlishi kerak.';

  @override
  String get scanIssueEdges =>
      'Miltillayotgan qirra stikerlarini tekshiring: ranglari mos emas.';

  @override
  String solveTitle(int size) {
    return '$size×$size ni terish';
  }

  @override
  String get resetView => 'Koʻrinishni tiklash';

  @override
  String get holdTitle => 'Kubikni shunday tuting';

  @override
  String get holdFlipBack =>
      'Oxirgi boʻlib pastki tomonni skanerladingiz. Birinchi skanerlangan tomon yana sizga qarashi uchun yuqorisini bir marta oʻzingizga eging.';

  @override
  String get holdPromptScanned =>
      'Kubikni birinchi tomonni skanerlagandagidek tuting: oʻsha tomon sizga qarasin, yuqorida oʻsha tomon tursin.';

  @override
  String get holdReady => 'Tayyor, teramiz';

  @override
  String get timerNewScramble => 'Yangi skrambl';

  @override
  String get introDetailsToggle => 'Bu qanday ishlaydi';

  @override
  String get glossaryDaisy =>
      'Moychechak = atrofida toʻrtta oq qirrasi bor sariq markaz, xuddi guldek.';

  @override
  String get glossaryPetal =>
      'Gulbarg = oʻsha oq qirralardan biri, oq stikeri yuqoriga qaragan.';

  @override
  String get glossarySune =>
      'Sune = 7 yurishli qisqa algoritm nomi; yuqori butunlay sariq boʻlguncha yuqori burchaklarni buradi.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = yuqori boʻlaklarning oʻrnini almashtiradigan algoritmlar; harf almashish shaklini eslatadi.';

  @override
  String get glossaryHeadlights =>
      'Faralar = yuqori qavatning bir yonidagi ikkita bir xil rangli stiker, xuddi mashinaning ikki chirogʻidek.';

  @override
  String get glossaryParity =>
      'Paritet = 3×3 da hech qachon boʻlmaydigan holat, masalan, bitta agʻdarilgan qirra. Bu sizning xatoingiz emas: uni maxsus algoritm tuzatadi.';

  @override
  String get glossaryOllPll =>
      'OLL = yuqori tomonni butunlay sariq qilish. PLL = keyin yuqori boʻlaklarni joylariga olib borish.';

  @override
  String get glossaryF2l =>
      'F2L = dastlabki ikki qavat: har bir oq burchak oʻrta qirrasi bilan birga joylanadi.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Yurish $current / $total';
  }

  @override
  String get patternSuperflipSub => 'Barcha qirralar agʻdarilgan';

  @override
  String get settingsDailyReminder => 'Kunlik eslatma';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Bugungi sinov hali bajarilmagan boʻlsa, soat $time da eslatadi';
  }

  @override
  String reminderEnabled(String time) {
    return 'Eslatma har kuni soat $time ga oʻrnatildi';
  }

  @override
  String get reminderPermissionDenied =>
      'Bildirishnomalar bloklangan. Eslatma olish uchun telefon sozlamalarida CubeMentorʼga ruxsat bering.';

  @override
  String get reminderChannelName => 'Kunlik sinov eslatmasi';

  @override
  String get reminderNotificationTitle => 'Kunlik sinovingiz kutmoqda';

  @override
  String get reminderNotificationBody =>
      'Yangi skrambl tayyor. Bir necha daqiqa — va seriyangiz davom etadi!';

  @override
  String dailyReminderOffer(String time) {
    return 'Ertangi sinovni soat $time da eslataylikmi?';
  }

  @override
  String get dailyReminderOfferAction => 'Eslatilsin';

  @override
  String get privacyRemindersTitle => 'Eslatmalar';

  @override
  String get privacyRemindersBody =>
      'Siz yoqmaguningizcha kunlik eslatma oʻchiq turadi. Uni qurilmangizdagi tizim rejalaydi; bizga ham, boshqa birovga ham hech narsa yuborilmaydi. Uni istalgan vaqtda Sozlamalarda oʻchirishingiz mumkin.';

  @override
  String get privacyDiagnosticsTitle => 'Nosozlik hisobotlari';

  @override
  String get privacyDiagnosticsBody =>
      'Ilovaning oʻz nosozlik hisobotlari xizmati yoʻq. Telefoningizga foydalanish va diagnostika maʼlumotlarini Google bilan ulashishga ruxsat bergan boʻlsangiz, Google Play oʻz siyosatiga koʻra nosozlik va unumdorlik hisobotlarini olishi mumkin; biz ularni faqat umumlashtirilgan statistika sifatida koʻramiz.';

  @override
  String get patternPlaySteps => 'Qadamma-qadam ijro etish';

  @override
  String get patternPreviewHint =>
      'Naqshni aylantirib, har tomonini koʻrish uchun suring';

  @override
  String get scanPaintHint =>
      'Pastdan rang tanlang, keyin boʻyash uchun stikerlarni bosing · Yaqindan tahrirlash uchun tomonni bosib turing';

  @override
  String get scanFaceEditorHint =>
      'Boʻyash uchun stikerni bosing · Atrofidagi chiziqlar qoʻshni tomonlarni koʻrsatadi';

  @override
  String get scanFriendlyRetry =>
      'Toʻgʻri chiqmadimi? Hechqisi yoʻq, qayta skanerlab koʻring';

  @override
  String get scanScanAgain => 'Qayta skanerlash';

  @override
  String get solveSomethingWrong => 'Nimadir xato ketdimi?';

  @override
  String get solveRescanBody =>
      'Boshlab, chalkashib ketdingizmi? Hozir qayta skanerlang, yechim yanada qisqaroq boʻladi!';

  @override
  String get solveRescanNow => 'Hozir skanerlash';

  @override
  String get solveKeepGoing => 'Davom etish';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta yurishda terildi!',
      one: '1 ta yurishda terildi!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Naqsh $count ta yurishda tayyor!',
      one: 'Naqsh 1 ta yurishda tayyor!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'Juda chiroyli! Kubikni aylantirib, har tomondan tomosha qiling.';

  @override
  String get solvedCelebrationBody =>
      'Barakalla! Har bir tomon yana bir rangda.';

  @override
  String get celebrationContinue => 'Zoʻr!';

  @override
  String get homePlay3d => '3D da oʻynash';

  @override
  String get infoMore => 'Batafsil';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yana $count ta bepul dars va naqsh ochilmoqda…',
      one: 'Yana 1 ta bepul dars yoki naqsh ochilmoqda…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Yuqori: $top · Old: $front';
  }

  @override
  String get chunkTopTurn => 'Yuqorini burish';

  @override
  String get chunkCubeTurn => 'Butun kubikni aylantirish';

  @override
  String get chunkRightTrigger => 'Oʻng ilgak';

  @override
  String get chunkLeftTrigger => 'Chap ilgak';

  @override
  String get chunkDownTrigger => 'Burchak burovchi';

  @override
  String get chunkTuckIn => 'Kiritish';

  @override
  String get chunkHalfTurn => 'Qoʻsh burilish';

  @override
  String get chunkYellowCross => 'Xoch ustasi';

  @override
  String get chunkSune => 'Baliqcha';

  @override
  String get chunkEdgeSwap => 'Qirra almashtirgich';

  @override
  String get chunkCornerCycle => 'Burchak karuseli';

  @override
  String get chunkEdgeRight => 'Oʻngga sirpanish';

  @override
  String get chunkEdgeLeft => 'Chapga sirpanish';

  @override
  String get chunkTPerm => 'T-almashuv';

  @override
  String get chunkUPerm => 'Qirra karuseli';

  @override
  String get chunkYPerm => 'Diagonal sakrash';

  @override
  String get chunkCenterCycle => 'Markaz aralashtirgich';

  @override
  String get chunkCenterBar => 'Ustuncha surish';

  @override
  String get chunkEdgePair => 'Qirra ilgagi';

  @override
  String get chunkEdgeLast => 'Yakuniy ilgak';

  @override
  String get chunkParity => 'Agʻdarilgan qirrani tuzatish';

  @override
  String get chunkPllParity => 'Almashgan qirralarni tuzatish';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index / $count';
  }

  @override
  String get capCubeTurn =>
      'Butun kubikni strelka koʻrsatgandek aylantiring: qavatlar oʻzgarmaydi.';

  @override
  String get capTopTurn =>
      'Keyingi yurishga tayyorlash uchun faqat yuqori qavatni burang.';

  @override
  String capCrossLineUp(String piece, String center) {
    return '«$piece» qirra «$center» markaz ustiga aniq kelguncha faqat yuqorini burang.';
  }

  @override
  String capCrossDrop(String center) {
    return '«$center» yonni ikki marta burang: qirra oq markaz yoniga tushadi.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Joyi notoʻgʻri! «$piece» qirrani yuqoriga chiqarish uchun oʻsha yonni ikki marta burang.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return '«$piece» qirrani yuqoriga chiqaring: yon yuqoriga, yuqori buriladi, yon pastga.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return '«$piece» qirra teskari turibdi. Uni chiqarish uchun oldni bir marta burang.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return '«$piece» qirra yuqori-oʻngga kelib, oq stikeri oʻngga qaraguncha faqat yuqorini burang.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Oʻng yonni pastga burang: qirra «$center» markaz yoniga oʻtadi.';
  }

  @override
  String get capCrossSideIn =>
      'Oldni bir marta burang: qirra oq rangi pastga qaragan holda joyiga tushadi.';

  @override
  String get capCrossSideRestore =>
      'Oʻng yonni qaytarib yuqoriga burang, shunda joylangan boʻlaklar uyiga qaytadi.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return '«$piece» burchak «$a» va «$b» orasidagi uyachasi ustiga kelguncha faqat yuqorini burang.';
  }

  @override
  String get capCornerTuck =>
      'Kiriting: oʻng yon yuqoriga, yuqori chetga, oʻng yon pastga. Oq pastda qoladi.';

  @override
  String get capCornerRepeat =>
      'Yana oʻsha trigger: har biri burchakni biroz buradi. Uyachani old-oʻngda tuting.';

  @override
  String capCornerPop(String piece) {
    return '«$piece» burchak uyachasida qolib ketgan. Bu birinchi trigger uni yuqoriga chiqaradi.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Oxirgi trigger: «$piece» burchak oq rangi pastga qaragan holda tushadi!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return '«$piece» qirraning old rangi «$center» markazga mos kelguncha faqat yuqorini burang.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return '1-qism: «$piece» qirrani chetga suring va uyacha burchagini yuqoriga koʻtaring.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return '2-qism: burchakni qaytarib tushiring, qirra «$a»–«$b» uyachasiga kiradi.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return '«$piece» qirra uyachasida qolib ketgan. Uni itarib chiqarish uchun yuqoridagi istalgan qirrani kiriting.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Endi «$piece» qirra yuqorida: moslang va avvalgidek kiriting.';
  }

  @override
  String get capYellowAimL =>
      'Sariq L orqa-chapga qarashi uchun faqat yuqorini burang.';

  @override
  String get capYellowAimLine =>
      'Sariq chiziq chapdan oʻngga yotishi uchun faqat yuqorini burang.';

  @override
  String get capYellowDot =>
      'Nuqta: faqat sariq markaz. Bir aylanish uni L ga aylantiradi.';

  @override
  String get capYellowL => 'L shakli: bu aylanish uni chiziqqa aylantiradi.';

  @override
  String get capYellowLine => 'Chiziq: oxirgi aylanish — va sariq xoch tayyor!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Ikkita qirra mos kelguncha faqat yuqorini burang, masalan, «$piece» qirra «$center» markazga. Ikkitasi mos keldi, ha!';
  }

  @override
  String get capEdgesSwap =>
      'Orqa va oʻng qirralar allaqachon mos: almashtirish old va chapdagilarni almashtiradi.';

  @override
  String get capEdgesOpposite =>
      'Faqat qarama-qarshi qirralar mos. Shu yerdan bir marta almashtiring, keyin ikki qoʻshni mos keladi.';

  @override
  String capCornersHome(String piece) {
    return '«$piece» burchak allaqachon uyida. Qolgan uchtasi aylanayotganda uni old-oʻngda tuting.';
  }

  @override
  String get capCornersNone =>
      'Hali hech bir sariq burchak uyida emas. Shu yerdan bir aylanish bittasini uyiga keltiradi.';

  @override
  String capTwist(String piece) {
    return 'Pastki trigger, ikki marta: «$piece» burchak bir qadam buriladi. Sariq yuqoriga chiqquncha juft-juft takrorlang.';
  }

  @override
  String get capTwistKeepGoing =>
      'Davom eting! Past hozir tartibsiz koʻrinadi; oxirgi burchak bilan oʻzi tuzaladi.';

  @override
  String get capTwistDone => 'Sariq yuqorida: bu burchak tayyor!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return '«$piece» qirra pastda, lekin notoʻgʻri joyda. Uni yuqoriga chiqaring, «$center» markaz ustiga moslang va tushiring.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return '«$piece» qirra yuqorida, lekin oq rangi yonga qaragan. Uni yuqori-oʻngga keltiring, keyin oʻng yon pastga, old, oʻng yon yuqoriga: u «$center» markaz yoniga tushadi.';
  }

  @override
  String get stepCrossWrongSlot => 'Qirra notoʻgʻri joyda';

  @override
  String get stepCrossFlipped => 'Qirra joyida agʻdarilgan';

  @override
  String get stepCrossTopSide => 'Oq yonga qaragan';

  @override
  String get stepCrossTopSideBody =>
      'Yuqorida turgan, oq stikeri yonga qaragan oq qirra qoʻsh burilishdan keyin agʻdarilib tushadi. Buning oʻrniga uning boshqa rangidagi markazni oldinda tuting va qirra yuqori-oʻngga kelib, oq oʻngga qaraguncha yuqorini burang. Keyin oʻng yonni pastga burang, oldni bir marta burang va oʻng yonni yana yuqoriga burang.';

  @override
  String get stepCornersFacing => 'Oq sizga qaragan';

  @override
  String get stepCornersStuck => 'Burchak pastda qolib ketgan';

  @override
  String get stepMiddleStuck => 'Qirra uyachasida qolib ketgan';

  @override
  String get stepYellowLine => 'Holat: chiziq';

  @override
  String get stepYellowL => 'Holat: L shakli';

  @override
  String get stepYellowDot => 'Holat: nuqta';

  @override
  String get stepEdgesAdjacent => 'Ikki qoʻshni mos';

  @override
  String get stepEdgesOpposite => 'Qarama-qarshi qirralar mos';

  @override
  String get stepCornersTwice => 'Ikki marta aylantirish';

  @override
  String get stepCornersNoneHome => 'Hali uyida burchak yoʻq';

  @override
  String get stepTwistMore => 'Toʻrtta trigger kerak burchak';

  @override
  String get stepTwoSuneTwice => 'Bitta burchak yuqorida, koʻzgu';

  @override
  String get lessonChallengeTitle => 'Haqiqiy kubik sinovi';

  @override
  String lessonChallenge(String stage) {
    return 'Keyingi darsdan oldin oʻz kubigingizni aralashtirib, uni «$stage» bosqichigacha 5 marta tering!';
  }

  @override
  String get lessonChallengeIntro =>
      'Kubigingizni oling va bu darsdagi har bir yurishni qoʻlingiz yodlab olguncha 5 marta bajaring.';

  @override
  String get lessonChallengeScan => 'Haqiqiy kubigimni skanerlash';

  @override
  String get lessonChallengeOnScreen => 'Ekrandagi aralash kubik';

  @override
  String get lessonShowWord => 'Yangi soʻzlarni koʻrsatish';

  @override
  String get introAlgorithmsHeading => 'Bu darsdagi algoritmlar';

  @override
  String get lessonReplay => 'Darsni takrorlash';

  @override
  String get cubeSecretsTitle => 'Kubik sirlari';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta ochildi',
      one: '1 ta ochildi',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'CubeMentorʼda oxirigacha koʻrgan har bir videongiz yangi kubik sirini ochadi. Nechtasini kashf qilasiz?';

  @override
  String get cubeSecretsCompare =>
      'Doʻstlaringiz bilan solishtiring — balki ular sizdan koʻproq sir ochgandir va siz ularnikiga moʻralashingiz mumkin!';

  @override
  String cubeSecretsNumber(int number) {
    return '$number-sir';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Keyingi sir: $number-sir';
  }

  @override
  String get cubeSecretsNextBody =>
      'Bu yerda yangi sir yashiringan va ochilishini kutmoqda.';

  @override
  String cubeSecretsWatch(int number) {
    return '$number-sirni ochish uchun video koʻring';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Sir ochildi! ($number-sir)';
  }

  @override
  String get cubeSecretsThanks =>
      'Ajoyib! Videoni koʻrganingiz uchun yangi kubik siri ochildi!';

  @override
  String get cubeSecretsAwesome => 'Zoʻr!';

  @override
  String get cubeSecretsNoVideo =>
      'Hozir video mavjud emas. Birozdan keyin urinib koʻring!';

  @override
  String get cubeSecretsAllFound =>
      'Hozircha barcha sirlarni ochdingiz. Kubik terishda davom eting!';

  @override
  String get cubeSecret1 =>
      '3×3 kubikni 43 252 003 274 489 856 000 xil usulda aralashtirish mumkin. Har soniyada bittasini koʻrsangiz, taxminan 1,4 trillion yil kerak boʻladi: bu koinot yoshidan qariyb 100 baravar koʻp!';

  @override
  String get cubeSecret2 =>
      'Har qanday aralashtirilgan 3×3 ni koʻpi bilan 20 yurishda terish mumkin. Buni 2010-yilda isbotlash uchun Google bergan kompyuterlar qariyb 35 yillik hisoblash vaqtini sarfladi!';

  @override
  String get cubeSecret3 =>
      '2024-yilda Mitsubishi Electric muhandislari yasagan robot kubikni 0,305 soniyada terdi: bu taxminan koʻz ochib yumguncha!';

  @override
  String get cubeSecret4 =>
      'Kubik ixtirochisi Ernyo Rubik oʻz boshqotirmasini birinchi marta terish uchun bir oydan koʻproq vaqt sarflagan.';

  @override
  String get cubeSecret5 =>
      'Istalgan yurishlar ketma-ketligini qayta-qayta takrorlang: kubik albatta terilgan holatiga qaytadi. Eng uzuni uchun koʻpi bilan 1260 marta takrorlash kifoya!';

  @override
  String get cubeSecret6 =>
      'Koʻzi bogʻliq holda teradigan eng kuchli ustalar 60 dan ortiq aralash kubikni yodlab, koʻzini bogʻlab, hammasini bir soatdan kam vaqtda teradi.';

  @override
  String get cubeSecret7 =>
      'Kubikni qismlarga ajratib, boʻlaklarini tavakkal qayta yigʻing: uni 12 holatdan faqat 1 tasida terib boʻladi.';

  @override
  String get cubeSecret8 =>
      'Atigi 490 millionga yaqin holat chindan ham 20 yurishning hammasini talab qiladi. 43 kvintilliondan bu taxminan 90 milliarddan 1 tasi!';

  @override
  String get cubeSecret9 =>
      '2019-yilda OpenAI oʻrgatgan robot qoʻl kubikni bir qoʻllab terishni oʻrgandi, hatto rezina qoʻlqopda yoki oʻyinchoq jirafa turtib turganda ham!';

  @override
  String get cubeSecret10 =>
      '1981-yilda 12 yoshli Patrik Bossert kubikni terish haqida kitob yozdi va u bir milliondan ortiq nusxada sotildi!';

  @override
  String get cubeSecret11 =>
      'R U R\' U\' ni ketma-ket olti marta bajaring, kubik aynan boshlangʻich holatiga qaytadi. Hoziroq sinab koʻring!';

  @override
  String get cubeSecret12 =>
      '2019-yilda DeepCubeA degan sunʼiy intellekt kubikni terishni insonning birorta maslahatisiz oʻzi oʻrgandi va koʻpincha eng qisqa yechimni topdi.';

  @override
  String get cubeSecret13 =>
      '2023-yilda Maks Park rasmiy musobaqada 3×3 ni 3,13 soniyada terdi. Endi eng zoʻrlariga taxminan 3 soniya yetadi!';

  @override
  String get cubeSecret14 =>
      '“Superflip”da barcha qirralar agʻdarilgan, qolgani esa terilgandek koʻrinadi. 1995-yilda u 20 yurishning hammasi kerakligi isbotlangan birinchi holat boʻldi.';

  @override
  String get cubeSecret15 =>
      '2015-yilda 14 yoshli Lukas Etter musobaqada kubikni 5 soniyadan tez tergan birinchi inson boʻldi: 4,90!';

  @override
  String get cubeSecret16 =>
      '1995-yilda haqiqiy oltin va 185 karatlik qimmatbaho toshlardan yasalgan Masterpiece Cube 1,5 million dollarga baholangan.';

  @override
  String get cubeSecret17 =>
      '1981-yilda matematiklar har qanday kubik 52 yurishda terilishinigina isbotlay olgan edi. Bu sonni 20 ga tushirish uchun yana qariyb 30 yil ketdi.';

  @override
  String get cubeSecret18 =>
      '2014-yilda LEGO boʻlaklari va smartfondan yasalgan CubeStormer 3 roboti kubikni 3,253 soniyada terdi.';

  @override
  String get cubeSecret19 =>
      '2017-yilda fransiyalik boshqotirma ustasi Greguar Pfennig 6000 dan ortiq boʻlakli, chindan ishlaydigan 33×33×33 kubik yasadi!';

  @override
  String get cubeSecret20 =>
      'Ernyo Rubik birinchi kubikni 1974-yilda yogʻochdan yasagan: u dizayn talabalariga jismlar 3D da qanday harakatlanishini tushuntirmoqchi edi.';

  @override
  String get cubeSecret21 =>
      '1982-yilda Budapeshtda oʻtgan birinchi jahon chempionatida 22,95 soniya bilan gʻolib boʻlishgan. Bugun minglab bolalar bundan tez teradi.';

  @override
  String get cubeSecret22 =>
      'Kubiklarni hatto suv ostida, bir nafasda terishgan, eng koʻp tergan odamni esa Ginnes rekordlar kitobi qayd etib boradi.';

  @override
  String get cubeSecret23 =>
      'Xitoylik kuber Syue Szyanyuy uchta kubikni jonglyorlik qila turib terib, Ginnes rekordini oʻrnatdi!';

  @override
  String get cubeSecret24 =>
      'Toni Fisher har tomoni 1,5 metrdan uzun ulkan 3×3 yasadi va u chindan ham aylanadi!';

  @override
  String get cubeSecret25 =>
      'Oyoq bilan terish 2019-yilgacha rasmiy musobaqa turi edi va eng zoʻr “oyoq kuberlar” 20 soniyadan kam vaqtda terardi!';

  @override
  String get cubeSecret26 =>
      'Kimdir faqat bitta burchakni joyida burab qoʻysa, necha yurish qilsangiz ham kubikni hech qachon terib boʻlmaydi.';

  @override
  String get cubeSecret27 =>
      '3×3 da faqat ikki boʻlakning oʻrnini almashtirib, qolganini tegmasdan qoldirib boʻlmaydi: almashishlar doim juft boʻladi.';

  @override
  String get cubeSecret28 =>
      '2006-yilgi “The Pursuit of Happyness” filmida Uill Smit qahramoni taksida kubikni terib, boʻlajak boshligʻini hayratga soladi.';

  @override
  String get cubeSecret29 =>
      'Pixar studiyasining WALL-E (2008) multfilmida kichkina robot EVEga kubik koʻrsatadi, u esa bir zumda terib qoʻyadi.';

  @override
  String get cubeSecret30 =>
      '2014-yilda Google kubikning 40 yoshini chindan aylantirib oʻynasa boʻladigan Doodle bilan nishonladi.';

  @override
  String get cubeSecret31 =>
      'Eng mashhur tezkor usulni tanitgan Jessika Fridrix raqamli tasvirlardagi yashirin xabarlarni oʻrganadigan universitet professoridir.';

  @override
  String get cubeSecret32 =>
      '1976-yilda Terutosi Isige Yaponiyada deyarli xuddi shunday kubikni patentladi: uni butunlay mustaqil oʻylab topgan edi.';

  @override
  String get cubeSecret33 =>
      '1972-yilda, hali 3×3 yoʻq paytda, Larri Nikols boʻlaklari magnit bilan ushlab turiladigan 2×2 boshqotirmani patentladi.';

  @override
  String get cubeSecret34 =>
      '“Eng kam yurish” turida kuberlarga eng qisqa yechimni topish uchun bir soat, ruchka va qogʻoz beriladi. Rekord atigi 16 yurish!';

  @override
  String get cubeSecret35 =>
      'Tasodifiy aralashtirilgan kubiklarning koʻpida eng qisqa yechim roppa-rosa 18 yurishdan iborat.';

  @override
  String get cubeSecret36 =>
      'Faqat chorak aylanishlar sanalsa, yaʼni yarim aylanish ikki yurish boʻlsa, har qanday kubik 26 yurishda teriladi. Bu 2014-yilda isbotlangan.';

  @override
  String get cubeSecret37 =>
      '4×4 kubikda taxminan 7,4 × 10^45 ta holat bor: bu 46 xonali son!';

  @override
  String get cubeSecret38 =>
      'Rasmiy musobaqalardagi eng katta kubik 7×7 da holatlar shunchalik koʻpki, ularning soni 161 xonali.';

  @override
  String get cubeSecret39 =>
      '2013-yilda Mats Valk musobaqada 5,55 natija bilan 6 soniyalik chegarani birinchi boʻlib yengdi.';

  @override
  String get cubeSecret40 =>
      '2018-yilda Yusheng Du kubikni 3,47 soniyada terdi va bu jahon rekordi qariyb besh yil turdi.';

  @override
  String get cubeSecret41 =>
      '2×2 boʻyicha jahon rekordi yarim soniyadan ham past. Koʻz yumsangiz, koʻrmay qolasiz!';

  @override
  String get cubeSecret42 =>
      'Koʻzi bogʻliq holda teradigan eng zoʻr ustalar 3×3 ni yodlash bilan birga jami 15 soniyadan kam vaqtda teradi!';

  @override
  String get cubeSecret43 =>
      'Koʻz bogʻlab teradiganlar butun skramblni eslab qolish uchun boʻlaklarni harflarga, harflarni esa kulgili soʻz va hikoyalarga aylantiradi.';

  @override
  String get cubeSecret44 =>
      '2016-yilda Sub1 Reloaded roboti kubikni bir soniyadan tez tergan birinchi mashina boʻldi: 0,637!';

  @override
  String get cubeSecret45 =>
      '2018-yilda MITning ikki talabasi kubikni 0,38 soniyada teradigan robot yasadi.';

  @override
  String get cubeSecret46 =>
      'Oskar van Deventer 2011-yilda ishlaydigan 17×17×17 kubikni yaratdi: har bir boʻlagi 3D printerda chop etilgan.';

  @override
  String get cubeSecret47 =>
      'Markazlardagi rasmning yoʻnalishi ham hisobga olinsa, 3×3 da oddiy kubikdagidan 2048 baravar koʻp holat boʻladi.';

  @override
  String get cubeSecret48 =>
      'Megaminksda 12 ta tomon va taxminan 10^68 ta holat bor: bu 69 xonali son.';

  @override
  String get cubeSecret49 =>
      '2×2 kubikda 3 674 160 ta holat bor va ularning har birini koʻpi bilan 11 yurishda terish mumkin.';

  @override
  String get cubeSecret50 =>
      'Matematiklar kubik yordamida “guruhlar nazariyasi”ni oʻrgatadi: bu qoʻshib va bekor qilib boʻladigan amallar haqidagi boʻlim.';

  @override
  String get cubeSecret51 =>
      'Terilgan kubikda 18 xil yurish qilish mumkin, atigi ikki yurishdan keyin esa 243 xil holat paydo boʻladi.';

  @override
  String get cubeSecret52 =>
      'Bitta qirrani joyida agʻdarib qoʻyilsa ham, uni qaytarmaguncha 3×3 ni terib boʻlmaydi.';

  @override
  String get cubeSecret53 =>
      '4×4 da qoʻzgʻalmas markazlar yoʻq. Shuning uchun katta kubiklarda “paritet” boʻladi: 3×3 da hech qachon uchramaydigan gʻalati holatlar.';

  @override
  String get cubeSecret54 =>
      '3×3 da markazlar hech qachon oʻrin almashmaydi. Shuning uchun standart kubikda oq doim sariqning qarshisida turadi.';

  @override
  String get cubeSecret55 =>
      'Netflixning “The Speed Cubers” (2020) hujjatli filmi chempionlar Feliks Zemdegs va Maks Parkning doʻstligi haqida hikoya qiladi.';

  @override
  String get cubeSecret56 =>
      'Avstraliyalik kuber Feliks Zemdegs 2010-yillar davomida 3×3 boʻyicha jahon rekordlarini qayta-qayta yangiladi.';

  @override
  String get cubeSecret57 =>
      'Kubik ilk bor 1977-yilda Vengriyada “Sehrli kubik” nomi bilan sotuvga chiqqan.';

  @override
  String get cubeSecret58 =>
      'Kubik 1980-yildan butun dunyoda sotila boshladi va shundan beri yuz millionlab dona sotildi: u tarixdagi eng koʻp sotilgan oʻyinchoqlardan biri.';

  @override
  String get cubeSecret59 =>
      '1983-yilda kubik hatto oʻzining shanba kungi multserialiga ega boʻldi: unda u yuzi bor sehrli kubik edi.';

  @override
  String get cubeSecret60 =>
      'Kubik Nyu-Yorkdagi Zamonaviy sanʼat muzeyining dizayn kolleksiyasidan oʻrin olgan.';

  @override
  String get cubeSecret61 =>
      'Rasmiy musobaqalarni oʻtkazadigan World Cube Association 2004-yilda tuzilgan. Oʻshandan beri yuz minglab odamlar qatnashdi.';

  @override
  String get cubeSecret62 =>
      'Kubik boʻyicha rasmiy musobaqalar 100 dan ortiq mamlakatda oʻtkaziladi.';

  @override
  String get cubeSecret63 =>
      'Eng tez kuberlar terish paytida har soniyada 10 dan ortiq burash bajaradi.';

  @override
  String get cubeSecret64 =>
      'Eng zoʻr kuberlar 3×3 ni bir qoʻlda 7 soniyadan kam vaqtda tera oladi.';

  @override
  String get cubeSecret65 =>
      'Mashhur tezkor usullar ixtirochilari nomi bilan ataladi: Roux Jil Ru sharafiga, ZZ esa Zbignev Zborovskiy sharafiga.';

  @override
  String get cubeSecret66 =>
      'CFOP tezkor usulining faqat oxirgi qavat uchun 78 ta algoritmi bor: 57 tasi OLL, 21 tasi PLL uchun.';

  @override
  String get cubeSecret67 =>
      'Boshlovchilar usuli 100 ga yaqin yurish oladi. CFOP bilan teradigan kuberlarga oʻrtacha 55–60 yurish yetadi.';

  @override
  String get cubeSecret68 =>
      'Jessika Fridrix tezkor usulini 1997-yildayoq internetga joylagan va u bugun ham eng ommabop usul.';

  @override
  String get cubeSecret69 =>
      'Herbert Kotsembaning 1992-yilgi ikki fazali algoritmi istalgan kubik uchun 20 yurishga yaqin yechimni bir zumda topadi.';

  @override
  String get cubeSecret70 =>
      'Yurishlarni bildiruvchi R, U va F kabi harflarni 1980-yil atrofida matematik Devid Singmaster kiritgan.';

  @override
  String get cubeSecret71 =>
      'Shaxmat naqshi uchun atigi uch yurish kerak: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Kuberlar sevimli algoritmlariga Sune, Niklas va T-perm kabi qiziq nomlar beradi.';

  @override
  String get cubeSecret73 =>
      'Musobaqada taymer boshlanishidan oldin kubikni koʻzdan kechirish uchun 15 soniya beriladi, lekin uni burash mumkin emas.';

  @override
  String get cubeSecret74 =>
      'Musobaqa taymeri qoʻlingizni paneldan koʻtarganingizda ishga tushadi va ikkala qoʻlingizni qaytarib qoʻyganingizda toʻxtaydi.';

  @override
  String get cubeSecret75 =>
      '“5 talik oʻrtacha”da eng yaxshi va eng yomon natija tashlab yuboriladi, qolgan uchtasidan oʻrtacha olinadi.';

  @override
  String get cubeSecret76 =>
      'Taxminan 2016-yildan beri tezkor kubiklarning koʻpida magnit bor. Ular qavatlarning joyiga aniq tushishiga yordam beradi.';

  @override
  String get cubeSecret77 =>
      'Tezkor kubikning har bir markaz qopqogʻi ostida vint va prujina yashiringan, shuning uchun uni qattiqroq yoki yumshoqroq qilish mumkin.';

  @override
  String get cubeSecret78 =>
      'Kuberlar kubigi tezroq va silliqroq aylanishi uchun uni maxsus silikon moy bilan moylaydi.';

  @override
  String get cubeSecret79 =>
      'Bluetoothli aqlli kubiklar har bir burashingizni telefondagi ilovaga yuboradi.';

  @override
  String get cubeSecret80 =>
      'Tez teradigan kuberlar butun kubikni deyarli aylantirmaydi. Ular qavatlarni chaqqon “barmoq usullari” bilan suradi.';

  @override
  String get cubeSecret81 =>
      'Square-1 burilganda shaklini oʻzgartiradi, shuning uchun avval uni yana kub holiga keltirish kerak.';

  @override
  String get cubeSecret82 =>
      'Clock boshqotirmasi rasmiy tur, lekin uning birorta aylanadigan tomoni yoʻq: siferblatlarni burab, tugmachalarni bosasiz.';

  @override
  String get cubeSecret83 =>
      'Piraminks 933 120 ta holatga ega piramida shaklidagi boshqotirma: oson uchlari bunga kirmaydi.';

  @override
  String get cubeSecret84 =>
      'Mirror Blocks hamma tomoni bir xil rangdagi 3×3 dir. Uni boʻlaklarning shakli va oʻlchamiga qarab terasiz.';

  @override
  String get cubeSecret85 =>
      'Void Cube umuman markazi yoʻq 3×3 dir: har bir tomonidagi teshikdan narigi tarafni koʻrasiz.';

  @override
  String get cubeSecret86 =>
      'Gear Cubeʼda bitta tomonni burasangiz, butun boshqotirma atrofidagi kichik tishli gʻildiraklar aylanadi.';

  @override
  String get cubeSecret87 =>
      'Floppy Cube bitta qavatga yassilangan 3×3 dir, shuning uchun u birinchi boshqotirma sifatida juda mos.';

  @override
  String get cubeSecret88 =>
      'Yaponiyada koʻp kubiklarning ranglari boshqacha joylashgan: oqning qarshisida sariq emas, koʻk turadi.';

  @override
  String get cubeSecret89 =>
      'Rassomlar yuzlab kubiklardan ulkan portretlar yasaydi: har biri shunday buraladiki, tomoni suratning bir necha pikseliga aylanadi.';

  @override
  String get cubeSecret90 =>
      'Kubik boʻyicha koʻplab jahon rekordlarini oʻsmirlar oʻrnatgan.';

  @override
  String get cubeSecret91 =>
      '2×2 da umuman markaz yoʻq, shuning uchun istalgan burchakni joyida turgan deb hisoblash mumkin.';

  @override
  String get cubeSecret92 =>
      '3×3 da koʻrinadigan 26 ta boʻlak bor: 8 ta burchak, 12 ta qirra va 6 ta markaz.';

  @override
  String get cubeSecret93 =>
      'Burchakda 3 ta, qirrada 2 ta, markazda esa faqat 1 ta stiker bor: 3×3 da jami 54 ta stiker.';

  @override
  String get cubeSecret94 =>
      'Vengriyadagi ilk kubik “Bűvös kocka” deb atalgan, bu vengercha “Sehrli kubik” degani.';

  @override
  String get cubeSecret95 =>
      '2020-yilda Ernyo Rubik ixtirosi tarixi haqida “Cubed” nomli kitob yozdi.';

  @override
  String get cubeSecret96 =>
      'Piraminks, megaminks, Square-1 va Clock 2×2 dan 7×7 gacha kubiklar qatorida rasmiy musobaqa boshqotirmalaridir.';

  @override
  String get cubeSecret97 =>
      'Rasmiy musobaqalarda har bir skramblni kompyuter tuzadi, shuning uchun hech kim aynan shu kubikni oldindan mashq qila olmaydi.';

  @override
  String get cubeSecret98 =>
      '3×3 da 6 ta rang bor va har bir rangning hech qachon oʻzgarmaydigan qarama-qarshi tomoni bor.';

  @override
  String get cubeSecret99 =>
      'Kuberlar eng yaxshi vaqtini “PB” deb ataydi: bu personal best, yaʼni shaxsiy rekord.';

  @override
  String get cubeSecret100 =>
      'Kubikni istalgan tomondan terishingiz mumkin: markazlarning ranglari har bir boʻlakning joyini doim koʻrsatib turadi.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count / $total';
  }

  @override
  String get coachMessyBottom =>
      'Past tartibsiz koʻrinadi — davom eting, oʻzi tuzaladi!';

  @override
  String get coachYellowDone => 'Sariq tomon tayyor!';

  @override
  String challengeStarLabel(int number, int total) {
    return '$number-haqiqiy terish, jami $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Har bir haqiqiy terishdan keyin yulduzchani belgilang: $count/$total';
  }

  @override
  String get challengeAllDone =>
      'Beshtasi ham tayyor! Siz haqiqiy kubikchisiz!';

  @override
  String get holdFlipYellowTitle => 'Sariqni yuqoriga agʻdaring';

  @override
  String get holdFlipYellowBody =>
      'Butun kubikni sariq markaz yuqorida, oq pastda boʻladigan qilib aylantiring. Akademiyadagidek, terish oxirigacha shunday tuting.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Ochilgan sirlar';

  @override
  String get stepTwoFlip => 'Agʻdaring';

  @override
  String get stepTwoFlipBody =>
      'Oq tomon tayyor! Kubikni agʻdaring: oq pastda, sariq yuqorida. Endi sarigʻi yuqoriga qaragan burchaklarni sanang: hech biri, bitta yoki ikkita. Keyin hammasini sariq qiladigan bitta qiziqarli yurish keladi.';

  @override
  String get stepCornersRight => 'Oq oʻngga qaragan';

  @override
  String get stepMiddleWrongSlot => 'Qirra notoʻgʻri uyachada';

  @override
  String get stepMiddleWrongSlotBody =>
      'Sarigʻi yoʻq qirra boshqa qirraning uyachasida turishi mumkin. Uni yuqoriga itarib chiqarish uchun oʻsha uyachaga yuqoridagi istalgan qirrani yuboring, keyin moslab, oʻz joyiga joylang.';

  @override
  String get stepTwistThree => 'Uch burchak burilgan';

  @override
  String get stepTwistAll => 'Toʻrttasi ham burilgan';

  @override
  String get stepF2lWhiteUp => 'Oq yuqoriga qaragan';

  @override
  String get stepF2lWhiteUpBody =>
      'Oq rangi yuqoriga qaragan burchak hali joylanmaydi. Uyachani koʻtaring, yuqorini ikki marta burang va uyachani qaytaring: endi oq yonga qaraydi, burchak va qirra juft boʻladi. Keyin juftni joylang.';

  @override
  String get stepF2lSplit => 'Burchak va qirra alohida';

  @override
  String get stepF2lSplitBody =>
      'Burchak va uning qirrasi yuqorida alohida tursa, joylashdan oldin ularni birlashtiring. Boʻsh uyachadan foydalaning: uni koʻtaring, ikki boʻlakni yaqinlashtirish uchun yuqorini burang va uyachani qaytaring. Ular juft boʻlib yonma-yon turgach, joylang.';

  @override
  String get stepF2lStuck => 'Boʻlak uyachada qolib ketgan';

  @override
  String get stepF2lStuckBody =>
      'Uyachada qolib ketgan yoki notoʻgʻri boʻlak bilan juftlashgan burchak yoki qirra avval chiqarilishi kerak. Uni qisqa joylash yurishi bilan yuqoriga chiqaring, keyin boshqa juftlar kabi juftlab joylang.';

  @override
  String get stepOllNoneUp => 'Yuqorida sariq burchak yoʻq';

  @override
  String get stepOllNoneUpBody =>
      'Hech bir burchakning sarigʻi yuqorida emasmi? Old-chap burchakning sarigʻi chapga qaraguncha yuqorini burang, keyin Sune ni bajaring. Yana sanang va keyingi Sune uchun tuting: sarigʻi yuqoridagi yagona burchak old-chapda turadi.';

  @override
  String get stepOllTwoUp => 'Yuqorida ikki sariq burchak';

  @override
  String get stepOllTwoUpBody =>
      'Ikki burchakning sarigʻi yuqoridami? Old-chap burchakning sarigʻi sizga qaraguncha yuqorini burang, keyin Sune ni bajaring. Yana sanab takrorlang; koʻpi bilan uchta Sune.';

  @override
  String get stepPllDiagonal => 'Faralar yoʻq';

  @override
  String get stepPllDiagonalBody =>
      'Hech bir yonda faralar boʻlmasa, diagonal boʻyicha ikki burchak almashishi kerak: istalgan tomondan Y-perm ni bajaring. Keyin qirralarni tekshiring: hali tayyor boʻlmasa, ularni U-perm bilan yakunlang.';

  @override
  String get stepPllUTwice => 'Qirralar teskari yoʻnalishda';

  @override
  String get stepPllNoEdge => 'Hech bir qirra mos emas';

  @override
  String get stepBigCenterBar => 'Markaz terish';

  @override
  String get stepBigCenterBarBody =>
      'Ikkita mos markaz boʻlagini ustunchaga birlashtiring, uni ichki qavat bilan oʻz tomoniga suring, yuqorini burang va qavatni qaytaring. Bitta markazni, keyin qarama-qarshisini, soʻng oʻrtadagi toʻrttasini tering.';

  @override
  String get stepLastTwoCenters => 'Oxirgi ikki markaz';

  @override
  String get stepLastTwoCentersBody =>
      'Faqat ikki markaz qolganda ular orasida butun ustunchalarni almashtiring: ustunchani ichki qavat bilan yuqoriga suring, yuqorini yarim aylantiring va qaytaring. Qolgan toʻrt markaz tayyorligicha qoladi.';

  @override
  String get stepEdgeFlipped => 'Agʻdarilgan qanot';

  @override
  String get stepEdgeFlippedBody =>
      'Baʼzan mos qanot agʻdarilgan boʻladi, ranglari boshqa tomonga qaraydi va ikkalasi birlasha olmaydi. Avval oʻsha qirrani «Qanot agʻdargich» bilan joyida agʻdaring, keyin odatdagidek juftlang: qavat, almashtirish, qavatni qaytarish.';

  @override
  String get stepParityCorners => 'Ikki burchak almashgan';

  @override
  String get stepParityCornersBody =>
      'Faqat yuqoridagi ikki burchak almashgandek koʻrinib, boshqa hammasi joyidami? Bu ham PLL pariteti. Ularni oldinda tuting, almashgan qirralarni tuzatish algoritmini bajaring, ular oʻngga oʻtishi uchun yuqorini burang, keyin T-perm bilan yakunlang.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return '«$piece» qirra notoʻgʻri oʻrta uyachada turibdi. Uni itarib chiqarish uchun oʻsha uyachaga yuqoridagi istalgan qirrani yuboring, keyin moslab «$a» va «$b» orasiga joylang.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Hech bir sariq burchak yuqoriga qaramagan. Yuqorini old-chap burchakning sarigʻi chapda boʻladigan qilib burang, «$front» sizga qarasin, va Sune ni bajaring.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Ikkita sariq burchak yuqoriga qaragan. Yuqorini old-chap burchakning sarigʻi sizga qaraydigan qilib burang, «$front» sizga qarasin, va Sune ni bajaring.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Uchta qirra teskari yoʻnalishda aylandi. Tayyor tomonni orqada tuting va U-perm ni yana bir marta bajaring.';

  @override
  String cueEdgeFlipped(String piece) {
    return '«$piece» qanot agʻdarilgan va hali juftlana olmaydi. Qirrani «Qanot agʻdargich» bilan joyida agʻdaring, keyin juftlang: qavat, almashtirish, qavatni qaytarish.';
  }

  @override
  String get cueParityCorners =>
      'Yashirin PLL pariteti: faqat ikki burchak almashgandek koʻrinadi. Ularni oldinda tuting, almashgan qirralarni tuzatish algoritmini bajaring, keyin yuqorini burib, T-perm bilan yakunlang.';

  @override
  String capMiddlePopWrong(String piece) {
    return '«$piece» qirra notoʻgʻri uyachada. Uni itarib chiqarish uchun yuqoridagi istalgan qirrani kiriting.';
  }

  @override
  String get chunkEdgeFlip => 'Qanot agʻdargich';

  @override
  String get holdPillHint =>
      '3D kubikni shu koʻrinishga qaytarish uchun bosing';

  @override
  String get algorithmPractice => 'Algoritmni mashq qilish';

  @override
  String get algorithmPracticeAgain => 'Yana mashq qilish';

  @override
  String lessonExampleDone(int index) {
    return '$index-misol tayyor — barakalla!';
  }

  @override
  String lessonPracticeDone(int index) {
    return '$index-mashq tayyor — qoyil!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Old-oʻng burchakni chiqarib, joyiga qaytaradi: aksariyat algoritmlar shu toʻrt yurishga qurilgan.';

  @override
  String get algoPurposeRightTrigger =>
      'Old-oʻng uyacha ustidagi burchakni pastki qavatga tushiradi; terilguncha takrorlang.';

  @override
  String get algoPurposeLeftTrigger =>
      'Old-chap uyacha ustidagi burchakni pastki qavatga tushiradi; terilguncha takrorlang.';

  @override
  String get algoPurposeDownTrigger =>
      'Old-oʻng yuqori burchakni joyida buradi; sarigʻi yuqoriga qaraguncha takrorlang.';

  @override
  String get algoPurposeEdgeRight =>
      'Yuqori old qirrani oʻrta qavatning oʻng uyachasiga joylaydi.';

  @override
  String get algoPurposeEdgeLeft =>
      'Yuqori old qirrani oʻrta qavatning chap uyachasiga joylaydi.';

  @override
  String get algoPurposeYellowCross =>
      'Yuqori qirralarni agʻdarib, sariq nuqta, L yoki chiziqni sariq xochga aylantiradi.';

  @override
  String get algoPurposeSune =>
      'Pastdagi qavatlarni buzmasdan uchta yuqori burchakni birdaniga burib, sariq yuqorini yakunlaydi.';

  @override
  String get algoPurposeEdgeSwap =>
      'Sariq xochning qolgani joyida turganda old va chap yuqori qirralarni almashtiradi.';

  @override
  String get algoPurposeCornerCycle =>
      'Old-oʻng burchak joyida turganda uchta yuqori burchakni aylana boʻylab suradi.';

  @override
  String get algoPurposeTPerm =>
      'Pastdagi qavatlarga tegmasdan yonma-yon ikki yuqori burchakni (va ikki yuqori qirrani) almashtiradi.';

  @override
  String get algoPurposeTPermTwo =>
      'Pastki qavatga tegmasdan yonma-yon ikki yuqori burchakni almashtiradi.';

  @override
  String get algoPurposeYPerm =>
      'Pastdagi qavatlarga tegmasdan diagonaldagi ikki yuqori burchakni (va ikki yuqori qirrani) almashtiradi.';

  @override
  String get algoPurposeYPermTwo =>
      'Pastki qavatga tegmasdan diagonaldagi ikki yuqori burchakni almashtiradi.';

  @override
  String get algoPurposeUPerm =>
      'Toʻrttala burchak joyida turganda uchta yuqori qirrani aylantirib suradi.';

  @override
  String get algoPurposeCenterBar =>
      'Markaz boʻlaklari ustunchasini yuqoridan old markazga suradi, keyin qavatni joyiga qaytaradi.';

  @override
  String get algoPurposeCenterCycle =>
      'Tayyor markazlarni buzmasdan yetishmayotganini keltirish uchun uchta markaz boʻlagini aylantiradi.';

  @override
  String get algoPurposeEdgePair =>
      'Ikkita mos qirra boʻlagini bitta qirraga birlashtiradi va markazlarni saqlagan holda uni chetga olib qoʻyadi.';

  @override
  String get algoPurposeEdgeLast =>
      'Markazlar terilganicha qolib, oxirgi ikki qirrani birdaniga juftlaydi.';

  @override
  String get algoPurposeEdgeFlip =>
      'Boʻlaklari juftlana olishi uchun old-oʻng qirrani joyida agʻdaradi.';

  @override
  String get algoPurposeOllParity =>
      'Yuqoridagi bitta qirrani agʻdaradi: bu holat 3×3 da hech qachon boʻlmaydi (OLL pariteti).';

  @override
  String get algoPurposeFiveParity =>
      'Juftlanmayotgan oxirgi 5×5 qirrasini ikki tashqi boʻlagini almashtirib tuzatadi.';

  @override
  String get algoPurposePllParity =>
      'Old va orqa yuqori qirralarni almashtiradi: 3×3 da bunday almashish mumkin emas (PLL pariteti).';
}
