// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'امسح المكعب وحلّه وأتقن كل المكعبات من 2×2 إلى 6×6.';

  @override
  String get chooseCubeSize => 'اختر مكعبك';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'مبتدئ';

  @override
  String get cubeLevel3 => 'كلاسيكي';

  @override
  String get cubeLevel4 => 'متقدم';

  @override
  String get cubeLevel5 => 'خبير';

  @override
  String get cubeLevel6 => 'محترف';

  @override
  String get carouselPrevious => 'المكعب السابق';

  @override
  String get carouselNext => 'المكعب التالي';

  @override
  String get chooseMode => 'ماذا تريد أن تفعل؟';

  @override
  String get modePlayground => 'ساحة ثلاثية الأبعاد';

  @override
  String get modePlaygroundDesc =>
      'أدر الطبقات، وابعثر المكعب، وأعد تشغيل الحركات بتقنية ثلاثية الأبعاد.';

  @override
  String get modeScanSolve => 'امسح وحُلّ';

  @override
  String get modeScanSolveDesc => 'امسح مكعبك بالكاميرا واحصل على الحل.';

  @override
  String get modeAcademy => 'الأكاديمية';

  @override
  String get modeAcademyDesc => 'تعلّم خطوة بخطوة من خلال دروس تفاعلية.';

  @override
  String get language => 'اللغة';

  @override
  String get languageSearch => 'ابحث عن لغة';

  @override
  String get languageNoResults => 'لا توجد لغة تطابق بحثك.';

  @override
  String playgroundTitle(int size) {
    return 'ساحة $size×$size';
  }

  @override
  String get scramble => 'بعثرة';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get undo => 'تراجع';

  @override
  String get speed => 'السرعة';

  @override
  String get xray => 'أشعة سينية: رؤية ما داخل المكعب';

  @override
  String get prime => 'عكسي';

  @override
  String get wide => 'عريض';

  @override
  String layer(int index) {
    return 'الطبقة $index';
  }

  @override
  String get cubeRotations => 'تدويرات';

  @override
  String get play => 'تشغيل';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حركة',
      many: '$count حركة',
      few: '$count حركات',
      two: 'حركتان',
      one: 'حركة واحدة',
      zero: 'لا توجد حركات',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'محلول';

  @override
  String get scrambled => 'مبعثر';

  @override
  String get orbitHint => 'اسحب صفًا لتدويره · اسحب الخلفية لتدوير العرض';

  @override
  String get notationPad => 'أزرار الحركات';

  @override
  String get solve => 'حُلّ';

  @override
  String get solving => 'جارٍ الحل…';

  @override
  String get solveFast => 'حل سريع';

  @override
  String get solveLearn => 'تعلّم خطوة بخطوة';

  @override
  String get solveModeGuided => 'موجَّه (3 طبقات)';

  @override
  String get solveModeFast => 'سريع (الأمثل)';

  @override
  String solveUnavailable(int size) {
    return 'سيصل حلّال $size×$size في تحديث لاحق.';
  }

  @override
  String get solveAlreadySolved => 'المكعب محلول بالفعل.';

  @override
  String solveFailed(String reason) {
    return 'لا يمكن حل هذا المكعب ($reason).';
  }

  @override
  String get solveEngineMissing => 'محرك الحل غير متاح على هذا الجهاز.';

  @override
  String get solveComplete => 'تم الحل! عمل رائع.';

  @override
  String solveSummary(int count) {
    return 'عدد الحركات: $count';
  }

  @override
  String get nextMove => 'الحركة التالية';

  @override
  String get previousMove => 'الحركة السابقة';

  @override
  String get halfTurnHalfway =>
      'أحسنت، وصلت إلى المنتصف! أدرها مرة أخرى في الاتجاه نفسه لإكمال الدورة المزدوجة (180°).';

  @override
  String get wideTurnInner =>
      'رائع! الآن اسحب الطبقة الداخلية المجاورة لإكمال الدورة العريضة.';

  @override
  String get wideTurnOuter =>
      'رائع! الآن اسحب الطبقة الخارجية المجاورة لإكمال الدورة العريضة.';

  @override
  String get wideTurnMore =>
      'رائع! واصل سحب الطبقات واحدة تلو الأخرى متتبعًا السهم لإكمال الدورة العريضة.';

  @override
  String get guideSwipeHint =>
      'اسحب الطبقة التي يشير إليها السهم في اتجاهه، أو اضغط التالي.';

  @override
  String get guideRotateHint => 'أدر المكعب كله كما يوضح السهم: اضغط التالي.';

  @override
  String get guideWrongMove =>
      'ليست هذه الحركة، ولم يتغيّر شيء! اتبع السهم المميّز.';

  @override
  String get guideExit => 'الخروج من الدليل';

  @override
  String get colorWhite => 'الأبيض';

  @override
  String get colorYellow => 'الأصفر';

  @override
  String get colorGreen => 'الأخضر';

  @override
  String get colorBlue => 'الأزرق';

  @override
  String get colorRed => 'الأحمر';

  @override
  String get colorOrange => 'البرتقالي';

  @override
  String get phaseOptimal2x2 => 'الحل الأمثل';

  @override
  String get phaseKociemba1 => 'المرحلة 1 · توجيه القطع';

  @override
  String get phaseKociemba2 => 'المرحلة 2 · إنهاء المكعب';

  @override
  String get phaseLblCross => 'الصليب الأبيض';

  @override
  String get phaseLblCorners => 'زوايا الطبقة الأولى';

  @override
  String get phaseLblMiddle => 'حواف الطبقة الوسطى';

  @override
  String get phaseLblYellowCross => 'الصليب الأصفر';

  @override
  String get phaseLblYellowEdges => 'محاذاة حواف الصليب الأصفر';

  @override
  String get phaseLblYellowCorners => 'وضع الزوايا الصفراء في أماكنها';

  @override
  String get phaseLblYellowCornersOrient => 'توجيه الزوايا الصفراء';

  @override
  String get crownFirst => 'الطبقة الأولى';

  @override
  String get crownSecond => 'الطبقة الثانية';

  @override
  String get crownThird => 'الطبقة الثالثة';

  @override
  String get crownFirstGoal => 'الوجه الأبيض والطبقة الأولى';

  @override
  String get crownSecondGoal => 'الطبقة الوسطى';

  @override
  String get crownThirdGoal => 'الوجه الأصفر والطبقة الأخيرة';

  @override
  String get subStepGoal11 =>
      'كوّن صليبًا أبيض تطابق فيه كل حافة بيضاء أيضًا لون المركز المجاور لها.';

  @override
  String get subStepGoal12 =>
      'أدخِل الزوايا البيضاء الأربع في أماكنها المطابقة لتُكمل الوجه الأبيض والطبقة الأولى كلها.';

  @override
  String get subStepGoal21 =>
      'أدخِل حواف الطبقة الوسطى الأربع دون أن تُفسد الطبقة الأولى.';

  @override
  String get subStepGoal31 => 'كوّن صليبًا أصفر في الطبقة الأخيرة.';

  @override
  String get subStepGoal32 =>
      'بدّل حواف الصليب الأصفر حتى تطابق كل منها مركز جانبها.';

  @override
  String get subStepGoal33 =>
      'انقل الزوايا الصفراء الأربع إلى أماكنها الصحيحة حتى لو كانت ما زالت ملتوية.';

  @override
  String get subStepGoal34 =>
      'دوّر كل زاوية صفراء في مكانها حتى تتطابق كل الملصقات ويُحل المكعب.';

  @override
  String get explainOptimal2x2 =>
      'أقصر حل ممكن، تم إيجاده بالبحث في كل أوضاع مكعب 2×2.';

  @override
  String get explainKociemba1 =>
      'وجّه كل القطع واجمع حواف الطبقة الوسطى في الطبقة الوسطى.';

  @override
  String get explainKociemba2 =>
      'أنهِ الحل باستخدام ⁦U⁩ و⁦D⁩ وأنصاف الدورات فقط، فهي تحافظ على ذلك التوجيه.';

  @override
  String get explainLblOrient =>
      'أدر المكعب كله بحيث يتجه المركز الأبيض إلى الأسفل.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'أنزل الحافة ($piece) بجانب المركز الأبيض بحيث يطابق لونها الجانبي.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'زهرة الأقحوان: اصعد بالحافة ($piece) حول المركز الأصفر والأبيض للأعلى، لتصبح بتلة.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'أدر الطبقة العليا حتى تصبح البتلة ($piece) فوق مركز لونها الجانبي تمامًا.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'أدر ذلك الوجه مرتين (180°) لتنزل الحافة ($piece) على المركز الأبيض: ذراع أخرى من الصليب الأبيض.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'الزاوية ($piece) عالقة في المكان الخطأ. ارفعها إلى الأعلى باستخدام ⁦R U R\' U\'⁩.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'أدر الطبقة العليا حتى تصبح الزاوية ($piece) فوق مكانها.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'كرّر ⁦R U R\' U\'⁩ حتى تستقر الزاوية ($piece) في مكانها.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'الحافة ($piece) في الطبقة الوسطى لكنها في غير مكانها. أخرجها إلى الأعلى.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'أدر الطبقة العليا حتى يطابق اللون الجانبي للحافة ($piece) مركزها.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'أدخل الحافة ($piece) إلى اليمين: ⁦U R U\' R\' U\' F\' U F⁩.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'أدخل الحافة ($piece) إلى اليسار: ⁦U\' L\' U L U F U\' F\'⁩.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'أدر الطبقة العليا لوضع الشكل الأصفر في موضعه قبل الخوارزمية التالية.';

  @override
  String get explainLblYellowCrossAlg =>
      'كوّن الصليب الأصفر باستخدام ⁦F R U R\' U\' F\'⁩.';

  @override
  String get explainLblYellowEdgesAlign =>
      'أدر الطبقة العليا لمحاذاة الحواف الصفراء مع مراكزها.';

  @override
  String get explainLblYellowEdgesAlg =>
      'بدّل الحواف الصفراء باستخدام ⁦R U R\' U R U2 R\' U⁩.';

  @override
  String get explainLblYellowCornersAlg =>
      'انقل الزوايا الصفراء إلى أماكنها باستخدام ⁦U R U\' L\' U R\' U\' L⁩.';

  @override
  String get explainLblNextCorner =>
      'أدر الطبقة العليا لإحضار الزاوية الصفراء التالية غير المحلولة إلى الأمام يمينًا.';

  @override
  String get explainLblCornerTwist =>
      'كرّر ⁦R\' D\' R D⁩ حتى يتجه الأصفر إلى الأعلى. ستُصلح الطبقة السفلى نفسها في النهاية.';

  @override
  String get explainLblFinalAlign => 'أدر الطبقة العليا لإنهاء المكعب.';

  @override
  String scanTitle(int size) {
    return 'مسح $size×$size';
  }

  @override
  String get scanManualInput => 'إدخال الألوان يدويًا';

  @override
  String get scanUseCamera => 'المسح بالكاميرا';

  @override
  String scanFaceProgress(int current, int total) {
    return 'الوجه $current من $total';
  }

  @override
  String get faceUp => 'الوجه العلوي';

  @override
  String get faceRight => 'الوجه الأيمن';

  @override
  String get faceFront => 'الوجه الأمامي';

  @override
  String get faceDown => 'الوجه السفلي';

  @override
  String get faceLeft => 'الوجه الأيسر';

  @override
  String get faceBack => 'الوجه الخلفي';

  @override
  String get scanHintFront =>
      'أمسك المكعب بحيث يواجهك أي وجه. هذا هو الوجه الأمامي: أبقِ الوجه العلوي نفسه في الأعلى أثناء المسح.';

  @override
  String get scanHintRight =>
      'من الوجه الأمامي، أدر المكعب كله مرة واحدة إلى اليسار ليواجهك الوجه الأيمن.';

  @override
  String get scanHintBack =>
      'من الوجه الأمامي، أدر المكعب كله مرتين إلى اليسار.';

  @override
  String get scanHintLeft =>
      'من الوجه الأمامي، أدر المكعب كله مرة واحدة إلى اليمين.';

  @override
  String get scanHintUp =>
      'من الوجه الأمامي، أمِل الجزء العلوي نحوك ليواجه الكاميرا.';

  @override
  String get scanHintDown =>
      'من الوجه الأمامي، أمِل الجزء السفلي نحوك ليواجه الكاميرا.';

  @override
  String get scanAlignHint => 'املأ الشبكة، ثم التقط';

  @override
  String get scanCapture => 'التقاط الوجه';

  @override
  String get scanGlareTip =>
      'تم رصد وهج: أمِل المكعب قليلًا، أو أمسك هاتفك فوقه لحجب الضوء العلوي.';

  @override
  String get scanDimTip =>
      'الإضاءة خافتة جدًا: انتقل إلى مكان أكثر إضاءة أو شغّل الكشاف.';

  @override
  String get scanTorch => 'الكشاف';

  @override
  String get scanGuideLabel =>
      'دليل المسح: الأوجه الممسوحة تظهر بألوانها. اضغط على وجه ممسوح لمسحه مرة أخرى.';

  @override
  String get scanTapToRescan => 'اضغط على وجه ممسوح لمسحه مرة أخرى.';

  @override
  String get scanCameraMissing => 'لم يتم العثور على كاميرا في هذا الجهاز.';

  @override
  String get scanCameraDenied =>
      'تم رفض الوصول إلى الكاميرا. لا يزال بإمكانك إدخال الألوان يدويًا.';

  @override
  String get scanCameraFailed => 'تعذّر تشغيل الكاميرا.';

  @override
  String get scanAllGood => 'تبدو كل الملصقات صحيحة.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملصق تبدو خاطئة',
      many: '$count ملصقًا تبدو خاطئة',
      few: '$count ملصقات تبدو خاطئة',
      two: 'ملصقان يبدوان خاطئين',
      one: 'ملصق واحد يبدو خاطئًا',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'هناك شيء غير منطقي';

  @override
  String scanIssueColors(int count) {
    return 'يجب أن يظهر كل لون $count مرة بالضبط.';
  }

  @override
  String get scanIssueCenters => 'مركزان لهما اللون نفسه.';

  @override
  String get scanIssuePieces =>
      'تحقق من الملصقات الوامضة: ألوانها لا تتناسب معًا.';

  @override
  String get scanIssueTwist =>
      'تحقق من الملصقات الوامضة: تبدو إحدى الزوايا ملتوية.';

  @override
  String get scanIssueFlip =>
      'تحقق من الملصقات الوامضة: تبدو إحدى الحواف مقلوبة.';

  @override
  String get scanIssueParity =>
      'تحقق من الملصقات الوامضة: تبدو قطعتان متبادلتين.';

  @override
  String get scanIssueUnavailable => 'فحص الألوان غير متاح على هذا الجهاز.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كان من الصعب قراءة $count ملصق: ألقِ عليها نظرة سريعة.',
      many: 'كان من الصعب قراءة $count ملصقًا: ألقِ عليها نظرة سريعة.',
      few: 'كان من الصعب قراءة $count ملصقات: ألقِ عليها نظرة سريعة.',
      two: 'كان من الصعب قراءة ملصقين: ألقِ عليهما نظرة سريعة.',
      one: 'كان من الصعب قراءة ملصق واحد: ألقِ عليه نظرة سريعة.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'اضغط على ملصق لتغيير لونه · اضغط مطولًا لعرض لوحة الألوان';

  @override
  String get scanRescanFace => 'إعادة مسح وجه';

  @override
  String get scanCancelRescan => 'العودة إلى الألوان';

  @override
  String get scanPaletteTitle => 'اختر لونًا';

  @override
  String get scanOpen3d => 'فتح بالعرض ثلاثي الأبعاد';

  @override
  String get scanRestart => 'البدء من جديد';

  @override
  String get modeTimer => 'مؤقت السرعة';

  @override
  String get modeTimerDesc => 'بعثرات، وفحص، ومتوسطات، وأرقام قياسية شخصية.';

  @override
  String get modeDaily => 'التحدي اليومي';

  @override
  String get modeDailyDesc => 'بعثرة جديدة كل يوم. حافظ على سلسلتك.';

  @override
  String get modePatterns => 'مكتبة الأنماط';

  @override
  String get modePatternsDesc =>
      'رقعة الشطرنج والسوبرفليب والمزيد، بالعرض ثلاثي الأبعاد.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سلسلة $count يوم',
      many: 'سلسلة $count يومًا',
      few: 'سلسلة $count أيام',
      two: 'سلسلة يومين',
      one: 'سلسلة يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'الأكاديمية';

  @override
  String academyProgress(int done, int total) {
    return 'اكتمل $done من $total دروس';
  }

  @override
  String get lessonAdvanced => 'متقدم';

  @override
  String get lessonNext => 'التالي';

  @override
  String get lessonPrevious => 'السابق';

  @override
  String get lessonFinish => 'إنهاء الدرس';

  @override
  String get lessonComplete => 'اكتمل الدرس!';

  @override
  String get lessonNextLesson => 'الدرس التالي';

  @override
  String get lessonBackToAcademy => 'العودة إلى الأكاديمية';

  @override
  String get lessonTryIt =>
      'دورك: اسحب الطبقة التي يشير إليها السهم، أو اضغط التالي.';

  @override
  String get lessonLookAround => 'اسحب الخلفية لرؤية المكعب من كل الجهات.';

  @override
  String holdPrompt(String top, String front) {
    return 'أمسك المكعب بحيث يكون المركز $top في الأعلى والمركز $front مواجهًا لك.';
  }

  @override
  String get trackBeginner => '3×3 للمبتدئين: طبقة بعد طبقة';

  @override
  String get trackCfop => 'مقدمة إلى CFOP';

  @override
  String get trackTwoByTwo => '2×2 للمبتدئين';

  @override
  String get trackBigCubes => 'المكعبات الكبيرة: الاختزال والتكافؤ';

  @override
  String moveSentence(String layer, String direction) {
    return 'أدر $layer $direction';
  }

  @override
  String get moveFaceR => 'الوجه الأيمن';

  @override
  String get moveFaceL => 'الوجه الأيسر';

  @override
  String get moveFaceU => 'الوجه العلوي';

  @override
  String get moveFaceD => 'الوجه السفلي';

  @override
  String get moveFaceF => 'الوجه الأمامي';

  @override
  String get moveFaceB => 'الوجه الخلفي';

  @override
  String moveLayerInner(int depth, String face) {
    return 'الطبقة $depth بدءًا من $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face (بعمق $depth طبقات)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'الطبقات $near–$far بدءًا من $face';
  }

  @override
  String get moveLayerMiddle => 'الطبقة الوسطى';

  @override
  String get moveDirUp => 'إلى الأعلى';

  @override
  String get moveDirDown => 'إلى الأسفل';

  @override
  String get moveDirLeft => 'إلى اليسار';

  @override
  String get moveDirRight => 'إلى اليمين';

  @override
  String get moveDirClockwise => 'باتجاه عقارب الساعة';

  @override
  String get moveDirCounter => 'عكس اتجاه عقارب الساعة';

  @override
  String get moveDirBackClockwise => 'باتجاه عقارب الساعة، كما يُرى من الخلف';

  @override
  String get moveDirBackCounter => 'عكس اتجاه عقارب الساعة، كما يُرى من الخلف';

  @override
  String get moveDirHalf => 'نصف دورة (مرتين)';

  @override
  String get moveRotateX => 'أمِل المكعب كله: يصعد الوجه الأمامي إلى الأعلى';

  @override
  String get moveRotateXPrime =>
      'أمِل المكعب كله: ينزل الوجه الأمامي إلى الأسفل';

  @override
  String get moveRotateX2 => 'اقلب المكعب كله: ينتقل الوجه الأمامي إلى الخلف';

  @override
  String get moveRotateY => 'أدر المكعب كله: ينتقل الوجه الأمامي إلى اليسار';

  @override
  String get moveRotateYPrime =>
      'أدر المكعب كله: ينتقل الوجه الأمامي إلى اليمين';

  @override
  String get moveRotateY2 =>
      'أدر المكعب كله نصف دورة: يأتي الوجه الخلفي إلى الأمام';

  @override
  String get moveRotateZ =>
      'دحرج المكعب كله باتجاه عقارب الساعة: ينتقل الأعلى إلى اليمين';

  @override
  String get moveRotateZPrime =>
      'دحرج المكعب كله عكس اتجاه عقارب الساعة: ينتقل الأعلى إلى اليسار';

  @override
  String get moveRotateZ2 =>
      'اقلب المكعب كله رأسًا على عقب: ينتقل الأعلى إلى الأسفل';

  @override
  String get phaseReductionCenters => 'المراكز';

  @override
  String get phaseReductionEdges => 'إقران الحواف';

  @override
  String get phaseReductionEdgeParity => 'تكافؤ الحواف';

  @override
  String get phaseReductionOllParity => 'تكافؤ OLL';

  @override
  String get phaseReductionPllParity => 'تكافؤ PLL';

  @override
  String get explainReductionCenterBlock =>
      'دورات شرائح تعيد عدة قطع مركزية إلى مكانها دفعة واحدة.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'انقل قطعة مركزية ($piece) إلى وجهها بدورة ثلاثية لا تمس المراكز المكتملة.';
  }

  @override
  String get explainReductionParityCenters =>
      'أعد بناء المراكز التي حرّكتها دورة التكافؤ.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'اجمع قطع الحافة ($piece) بدورة ثلاثية؛ تبقى المراكز محلولة.';
  }

  @override
  String get explainReductionEdgeParity =>
      'لا يمكن إقران آخر الحواف بالدورات الثلاثية وحدها (تكافؤ الحواف). دورة واحدة لشريحة داخلية تصلح ذلك.';

  @override
  String get explainReductionOllParity =>
      'تكافؤ OLL: هناك حافة مقلوبة، وهذا مستحيل في مكعب 3×3. هذه الخوارزمية تعيد قلبها.';

  @override
  String get explainReductionPllParity =>
      'تكافؤ PLL: هناك حافتان متبادلتان، وهذا مستحيل في مكعب 3×3. هذه الخوارزمية تعيدهما إلى مكانيهما.';

  @override
  String get patternsTitle => 'مكتبة الأنماط';

  @override
  String get patternsHint => 'اضغط على نمط لمشاهدته، ثم طبّقه على مكعبك.';

  @override
  String get patternCheckerboard => 'رقعة الشطرنج';

  @override
  String get patternCubeInCube => 'مكعب داخل مكعب';

  @override
  String get patternSuperflip => 'سوبرفليب';

  @override
  String get patternDots => 'النقاط';

  @override
  String get patternCross => 'الصليب';

  @override
  String get patternPython => 'الثعبان';

  @override
  String get phasePattern => 'كوّن النمط';

  @override
  String get explainPatternStep =>
      'طبّق كل حركة على مكعبك. اضغط حُلّ لإعادته إلى حالته الطبيعية.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'مؤقت السرعة';

  @override
  String get timerHoldToStart => 'اضغط مطولًا ثم ارفع إصبعك للبدء';

  @override
  String get timerReleaseToStart => 'ارفع إصبعك للبدء';

  @override
  String get timerTapToStop => 'اضغط في أي مكان للإيقاف';

  @override
  String get timerInspectionToggle => 'فحص 15 ث';

  @override
  String get timerLoadingScramble => 'جارٍ إنشاء بعثرة…';

  @override
  String get timerPb => 'الأفضل';

  @override
  String get timerSolves => 'الحلول';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'حذف';

  @override
  String get timerHistory => 'السجل';

  @override
  String get timerNoSolves => 'لا توجد حلول بعد. ابعثر مكعبك وانطلق!';

  @override
  String get timerNewPb => 'رقم قياسي شخصي جديد!';

  @override
  String get timerClearHistory => 'مسح السجل';

  @override
  String get timerScrambleHint =>
      'اجعل الأبيض في الأعلى والأخضر في الأمام، ثم ابعثر:';

  @override
  String get dailyTitle => 'التحدي اليومي';

  @override
  String dailyFor(String date) {
    return 'تحدي $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'أفضل سلسلة: $count';
  }

  @override
  String get dailyDone => 'أنجزت تحدي اليوم! عُد غدًا.';

  @override
  String get dailyNotDone => 'حُلّ بعثرة اليوم للحفاظ على سلسلتك.';

  @override
  String get dailySolveVirtual => 'الحل على المكعب ثلاثي الأبعاد';

  @override
  String get dailyTimeIt => 'احسب الوقت على مكعبك';

  @override
  String get dailyHint => 'تلميح';

  @override
  String dailyHintText(String moves) {
    return 'ابدأ بالصليب الأبيض: $moves';
  }

  @override
  String get dailyHintFailed => 'لا يتوفر تلميح الآن.';

  @override
  String get lessonBasics => 'تعرّف على المكعب';

  @override
  String get lessonBasicsDesc => 'القطع والأوجه وأسماء الحركات.';

  @override
  String get stepBasicsPieces => 'ثلاثة أنواع من القطع';

  @override
  String get stepBasicsPiecesBody =>
      'المراكز لا تتحرك أبدًا وهي التي تحدد لون كل وجه. للحواف لونان، وللزوايا ثلاثة ألوان. الحل يعني نقل كل حافة وكل زاوية بجانب المراكز المطابقة لألوانها.';

  @override
  String get stepBasicsFaces => 'ستة أحرف للأوجه';

  @override
  String get stepBasicsFacesBody =>
      '⁦R⁩ و⁦L⁩ و⁦U⁩ و⁦D⁩ و⁦F⁩ و⁦B⁩ هي الأوجه: الأيمن والأيسر والعلوي والسفلي والأمامي والخلفي. الحرف وحده يعني ربع دورة باتجاه عقارب الساعة، كما لو كنت تنظر إلى ذلك الوجه مباشرة.';

  @override
  String get stepBasicsPrime => 'الدورات العكسية والمزدوجة';

  @override
  String get stepBasicsPrimeBody =>
      'الفاصلة العليا (⁦R\'⁩) تعني الدوران في الاتجاه الآخر، عكس عقارب الساعة. والرقم 2 (⁦U2⁩) يعني نصف دورة: ربعا دورة.';

  @override
  String get stepCrossGoal => 'الهدف';

  @override
  String get stepCrossGoalBody =>
      'أمسك الأصفر في الأعلى والأخضر مواجهًا لك. اجمع أولًا الحواف البيضاء الأربع حول المركز الأصفر، والأبيض للأعلى، كبتلات زهرة. ثم تنزل كل حافة إلى المركز الأبيض ولونها الجانبي يطابق المركز المجاور.';

  @override
  String get stepCrossTop => 'حافة في الأعلى';

  @override
  String get stepCrossTopBody =>
      'الحافة البيضاء في الأعلى التي يتجه أبيضها للأعلى هي بتلة في زهرة الأقحوان. أدر الطبقة العليا حتى يصبح لونها الجانبي فوق المركز ذي اللون نفسه، ثم أدر ذلك الوجه 180° لتنزل على المركز الأبيض.';

  @override
  String get stepCrossMiddle => 'حافة في الوسط';

  @override
  String get stepCrossMiddleBody =>
      'الحافة العالقة في الطبقة الوسطى تصعد أولًا: ارفع جانبها، وأزِح الطبقة العليا، وأعِد الجانب، فتبقى القطع الموضوعة مكانها. صارت الآن بتلة في الأعلى: حاذِها وأدر ذلك الوجه 180°.';

  @override
  String get stepCornersInsert => 'فوق مكانها';

  @override
  String get stepCornersInsertBody =>
      'أدر الطبقة العليا حتى تصبح الزاوية البيضاء فوق مكانها، بين المركزين المطابقين لألوانها الجانبية. هنا تكفي دورة علوية و⁦R U\' R\'⁩: ⁦U⁩ تضع الزاوية فوق مكانها و⁦R U\' R\'⁩ تُدخلها والأبيض للأسفل.';

  @override
  String get stepCornersRepeat => 'الأبيض نحو الأعلى';

  @override
  String get stepCornersRepeatBody =>
      'أمسك المكان في الأمام يمينًا وكرر ⁦R U R\' U\'⁩ حتى يتجه الأبيض للأسفل: مرة إن كان الأبيض لليمين، وثلاثًا إن كان للأعلى، وخمسًا إن كان نحوك. يبدو الأعلى مبعثرًا في الأثناء ثم يترتب وحده.';

  @override
  String get stepMiddleRight => 'حافة إلى اليمين';

  @override
  String get stepMiddleRightBody =>
      'ابحث عن حافة علوية بلا أصفر. أدر الطبقة العليا حتى يطابق لونها الأمامي المركز المواجه لك. إن طابق لونها العلوي المركز الأيمن، أرسلها يمينًا: ⁦U R U\' R\' U\' F\' U F⁩.';

  @override
  String get stepMiddleLeft => 'حافة إلى اليسار';

  @override
  String get stepMiddleLeftBody =>
      'وإن طابق لونها العلوي المركز الأيسر، استخدم المعكوسة: ⁦U\' L\' U L U F U\' F\'⁩. تعود الطبقة البيضاء كاملة كل مرة.';

  @override
  String get stepYellowCross => 'خوارزمية واحدة';

  @override
  String get stepYellowCrossBody =>
      'انظر فقط إلى الحواف الصفراء في الأعلى. أمسك الـL في الخلف يسارًا والخط من اليسار إلى اليمين، ثم نفّذ ⁦F R U R\' U\' F\'⁩. الخط يحتاجها مرة، والـL مرتين، والنقطة حتى ثلاث مرات.';

  @override
  String get stepYellowEdges => 'طابق الحواف';

  @override
  String get stepYellowEdgesBody =>
      'أدر الطبقة العليا حتى تطابق حافتان مركزيهما الجانبيين. حين تكون واحدة في الخلف وأخرى على اليمين، تبادل ⁦R U R\' U R U2 R\' U⁩ الحافتين الأمامية واليسرى.';

  @override
  String get stepPlaceCorners => 'تدوير مرة واحدة';

  @override
  String get stepPlaceCornersBody =>
      'تكون الزاوية في مكانها حين تطابق ألوانها المراكز الثلاثة حولها، حتى لو كانت ملتوية. أمسك زاوية في مكانها في الأمام يمينًا: ⁦U R U\' L\' U R\' U\' L⁩ تدوّر الثلاث الأخرى. كرر حتى تستقر الأربع.';

  @override
  String get stepTwistCorners => 'زاويتان ملتويتان';

  @override
  String get stepTwistCornersBody =>
      'مع زاوية غير محلولة في الأمام يمينًا، كرر ⁦R\' D\' R D⁩ أزواجًا حتى يصبح الأصفر في الأعلى، ثم أدر الطبقة العليا فقط لتأتي بالتالية. يبدو الأسفل مكسورًا حتى آخر زاوية: استمر.';

  @override
  String get lessonCfopIntro => 'ما هي طريقة CFOP؟';

  @override
  String get lessonCfopIntroDesc => 'الصليب، F2L، OLL، PLL.';

  @override
  String get stepCfopOverview => 'أربع مراحل';

  @override
  String get stepCfopOverviewBody =>
      'يحل لاعبو السرعة الصليب أولًا، ثم يقرنون كل زاوية من الطبقة الأولى بحافتها الوسطى (F2L)، ثم يوجّهون الطبقة الأخيرة (OLL)، وأخيرًا يرتّبون قطعها (PLL).';

  @override
  String get stepCfopCross => 'خطّط لصليب من ثلاث حركات';

  @override
  String get stepCfopCrossTwo => 'خطّط لصليب من حركتين';

  @override
  String get stepCfopCrossBody =>
      'في طريقة CFOP يُخطَّط للصليب أثناء الفحص ويُبنى في الأسفل في نحو ثماني حركات.';

  @override
  String get lessonF2l => 'أساسيات F2L';

  @override
  String get lessonF2lDesc => 'اقرن زاوية بحافتها.';

  @override
  String get stepF2lRight => 'أدخل زوجًا';

  @override
  String get stepF2lRightBody =>
      'عندما تكون زاوية وحافتها متجاورتين في الأعلى، أحضرهما فوق موضعهما وأدخلهما معًا.';

  @override
  String get stepF2lLeft => 'زوج على اليسار';

  @override
  String get stepF2lLeftBody =>
      'الحالة نفسها على الجهة الأخرى هي الصورة المعكوسة، ⁦U\' L\' U L⁩. تدوير المكعب (⁦y⁩) يتيح لك استخدام اليد الأسهل.';

  @override
  String get lessonOll => 'OLL على مرحلتين';

  @override
  String get lessonOllDesc => 'اجعل الوجه العلوي أصفر.';

  @override
  String get stepOllSune => 'زاوية صفراء واحدة للأعلى';

  @override
  String get stepOllSuneBody =>
      'عندما تكون زاوية صفراء واحدة متجهة إلى الأعلى في الأمام يسارًا، توجّه خوارزمية Sune (⁦R U R\' U R U2 R\'⁩) الزوايا الثلاث الأخرى. معظم الحالات الأخرى تستخدم Sune وصورتها المعكوسة.';

  @override
  String get lessonPll => 'PLL على مرحلتين';

  @override
  String get lessonPllDesc => 'أنهِ المكعب.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'خوارزمية T-perm تبدّل زاويتين وحافتين. استخدمها لترتيب الزوايا: أمسك الزاويتين اللتين يجب تبديلهما على اليمين.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'بعد ترتيب الزوايا، تنقل خوارزمية U-perm ثلاث حواف دوريًا. أبقِ الجانب المكتمل في الخلف.';

  @override
  String get lessonTwoFirst => 'ابنِ الجانب الأبيض';

  @override
  String get lessonTwoFirstDesc => 'كوّن وجهًا بزوايا متطابقة.';

  @override
  String get stepTwoIntro => 'زوايا فقط';

  @override
  String get stepTwoIntroBody =>
      'المكعب 2×2 مجرد ثماني زوايا: بلا حواف ولا مراكز. ابنِ الطبقة البيضاء في الأسفل بحيث تتطابق الألوان الجانبية المتجاورة، ثم أكمِل بمسار واحد: ⁦Sune⁩ لأعلى أصفر، ثم ⁦T-perm⁩ أو ⁦Y-perm⁩.';

  @override
  String get lessonTwoOll => 'اجعل الوجه العلوي أصفر';

  @override
  String get lessonTwoOllDesc =>
      'اقلب المكعب، ثم حركة ممتعة واحدة حتى يصبح الوجه العلوي أصفر بالكامل.';

  @override
  String get lessonTwoPbl => 'بدّل الزوايا الأخيرة';

  @override
  String get lessonTwoPblDesc => 'حركة تبديل واحدة تُنهي المكعب كله.';

  @override
  String get stepTwoAdjacent => 'تبديل متجاور';

  @override
  String get stepTwoAdjacentBody =>
      'المصابيح الأمامية ملصقان علويان متطابقان في جانب واحد. أدر الطبقة العليا حتى تصبح المصابيح على اليسار، فتكون الزاويتان المراد تبديلهما على اليمين، ثم نفّذ ⁦T-perm⁩.';

  @override
  String get stepTwoDiagonal => 'تبديل قطري';

  @override
  String get stepTwoDiagonalBody =>
      'عدم وجود مصابيح في أي جانب يعني أن زاويتين قطريتين يجب أن تتبادلا: نفّذ ⁦Y-perm⁩ من أي جهة، ثم أدر الطبقة العليا لتحاذي كل شيء.';

  @override
  String get lessonBigIntro => 'قطع المكعبات الكبيرة';

  @override
  String get lessonBigIntroDesc => 'المراكز والأجنحة والشرائح.';

  @override
  String get stepBigPieces => 'لا مراكز ثابتة';

  @override
  String get stepBigPiecesBody =>
      'في 4×4 لكل وجه أربع قطع مركزية تتحرك، وكل حافة جناحان. لا يوجد مركز ثابت، فتحقق من ترتيب الألوان على زاوية: الأبيض مقابل الأصفر، والأزرق مقابل الأخضر، والأحمر مقابل البرتقالي.';

  @override
  String get stepBigSlices => 'الدورات العريضة والداخلية';

  @override
  String get stepSlicesInner => 'دورات داخلية على وجهين';

  @override
  String get stepBigSlicesBody =>
      '⁦Rw⁩ تدير الطبقتين اليمنيين معًا. ⁦2R⁩ تدير الطبقة الثانية من اليمين فقط. هذه الدورات تحرّك المراكز والأجنحة.';

  @override
  String get lessonBigCenters => 'المراكز';

  @override
  String get lessonBigCentersDesc => 'اجمع القطع المركزية.';

  @override
  String get stepBigCenterCycle => 'دورة ثلاثية للمراكز';

  @override
  String get stepBigCenterCycleBody =>
      'هذا المبدِّل يحرك ثلاث قطع مركزية بالضبط ويترك كل شيء آخر، فتبقى المراكز المكتملة مكتملة. استخدمه حين لا تنضم قطعة شاردة إلى شريط.';

  @override
  String get lessonBigEdges => 'إقران الحواف';

  @override
  String get lessonBigEdgesDesc => 'اجمع الأجنحة في حواف كاملة.';

  @override
  String get lessonBigSolve => 'حل 4×4 كمكعب 3×3';

  @override
  String get lessonBigSolveDesc => 'أكمل طبقة بعد طبقة، مثل 3×3.';

  @override
  String get introGoalBigSolve =>
      'حل 4×4 المختزل مثل 3×3، طبقة بعد طبقة، بالأوجه الخارجية فقط.';

  @override
  String get introHowBigSolve =>
      'من الآن الأوجه الخارجية فقط، وإلا تنفصل الحواف المقترنة.\nالصليب والزوايا البيضاء، ثم الطبقة الوسطى، ثم الطبقة الصفراء.\nحافة مقلوبة أو قطعتان متبادلتان في النهاية؟ هذا تكافؤ: الدرس التالي يصلحه.';

  @override
  String get introHoldBigSolve =>
      'لون الطبقة الأولى في الأسفل تمامًا كما في 3×3؛ والزاوية المراد إدخالها في الأمام يمينًا.';

  @override
  String get introWhyBigSolve =>
      'الدورات الداخلية ستفصل المراكز والحواف من جديد؛ أما الخارجية فتعامل كل كتلة كقطعة واحدة من 3×3.';

  @override
  String get stepBigAsThree => 'الآن هو 3×3';

  @override
  String get stepBigAsThreeBody =>
      'بعد اكتمال المراكز والحواف يتصرف 4×4 مثل 3×3 كبير. استخدم الأوجه الخارجية فقط وتقدّم طبقة بعد طبقة: الصليب والزوايا البيضاء، ثم الطبقة الوسطى، ثم الطبقة الصفراء. لا مركز ثابتًا في 4×4: كتل المراكز 2×2 التي بنيتها تحدد لون كل وجه.';

  @override
  String get stepBigEdgePair => 'اقرن واستعد';

  @override
  String get stepBigEdgePairBody =>
      '⁦Uw\'⁩ تحاذي جناحين متطابقين، و⁦R U R\' F R\' F\' R⁩ تُدخل حافة غير مقترنة، و⁦Uw⁩ تعيد المراكز. أغلِق دائمًا كل شريحة فتحتها.';

  @override
  String get lessonBigParity => 'التكافؤ';

  @override
  String get lessonBigParityDesc => 'تكافؤ OLL وPLL في المكعبات الزوجية.';

  @override
  String get stepBigOllParity => 'تكافؤ OLL';

  @override
  String get stepBigOllParityBody =>
      'الحافة المقلوبة وحدها لا تحدث في 3×3: إنها تكافؤ OLL وليست خطأ. أبقِها في أمام الطبقة العليا ونفّذ الخوارزمية الطويلة. إنها تبادل أيضًا الحافتين العلويتين اليمنى واليسرى وزاويتين؛ وتصلحها خطوات 3×3 الأخيرة.';

  @override
  String get stepBigPllParity => 'تكافؤ PLL';

  @override
  String get stepBigPllParityBody =>
      'حافتان متبادلتان في النهاية تمامًا ولا تناسبهما أي خوارزمية 3×3؟ هذا تكافؤ PLL. أمسكهما في أمام الطبقة العليا وخلفها: ⁦2R2 U2 2R2 Uw2 2R2 2U2⁩ تبادلهما.';

  @override
  String get introGoalHeading => 'ما الهدف؟';

  @override
  String get introHowHeading => 'كيف نفعل ذلك؟';

  @override
  String get introHoldHeading => 'كيف تمسكه';

  @override
  String get introWhyHeading => 'لماذا ينجح';

  @override
  String get introStart => 'فهمت، لنبدأ خطوة بخطوة';

  @override
  String get introDontShowAgain => 'لا تعرض هذا تلقائيًا مرة أخرى';

  @override
  String get introShowGoal => 'عرض الهدف';

  @override
  String get introStateStart => 'البداية';

  @override
  String get introStateGoal => 'الهدف';

  @override
  String get introPlayMorph => 'تشغيل من البداية إلى الهدف';

  @override
  String get introGoalBasics =>
      'تعلّم قراءة المكعب: قطعه ووجوهه الستة وكيف تديرها حروف الحركات.';

  @override
  String get introGoalCross =>
      'كوّن صليبًا أبيض في الأسفل تطابق فيه كل حافة بيضاء لون المركز المجاور لها.';

  @override
  String get introGoalCorners =>
      'أكمِل الزوايا البيضاء الأربع لتنتهي الطبقة الأولى كلها: وجه أبيض بألوان جانبية متطابقة.';

  @override
  String get introGoalMiddle =>
      'ضع حواف الطبقة الوسطى الأربع لتُحل الطبقتان الأوليان.';

  @override
  String get introGoalYellowCross =>
      'كوّن صليبًا أصفر في الأعلى؛ لا يلزم أن تتطابق الألوان الجانبية بعد.';

  @override
  String get introGoalYellowEdges =>
      'حاذِ كل حافة من حواف الصليب الأصفر مع لون المركز على جانبها.';

  @override
  String get introGoalYellowCorners =>
      'انقل كل زاوية صفراء إلى مكانها، حتى لو كانت ما تزال ملتوية.';

  @override
  String get introGoalTwistCorners =>
      'أدر الزوايا الصفراء إلى ألوانها الصحيحة ليُحل المكعب كله.';

  @override
  String get introGoalCfopIntro =>
      'تعرّف على خطة الحل السريع: الصليب، ثم الطبقتان الأوليان، ثم الطبقة الأخيرة على مرحلتين.';

  @override
  String get introGoalF2l =>
      'أدخل كل زاوية بيضاء مع حافتها الوسطى لتنهي طبقتين دفعة واحدة.';

  @override
  String get introGoalOll => 'اجعل الوجه العلوي كله أصفر بخوارزمية أو اثنتين.';

  @override
  String get introGoalPll =>
      'انقل قطع الطبقة الأخيرة إلى أماكنها لتنهي المكعب.';

  @override
  String get introGoalTwoFirst => 'ابنِ طبقة بيضاء كاملة على مكعب 2×2.';

  @override
  String get introGoalTwoOll => 'اجعل الوجه العلوي لمكعب 2×2 أصفر بالكامل.';

  @override
  String get introGoalTwoPbl =>
      'أعِد الزوايا الأخيرة إلى أماكنها بـ⁦T-perm⁩ أو ⁦Y-perm⁩ واحدة، ثم حاذِ الطبقة العليا لحل المكعب 2×2.';

  @override
  String get introGoalBigIntro =>
      'تعرّف على مكعب 4×4: المراكز وأزواج الحواف والزوايا، والحركات التي تديرها.';

  @override
  String get introGoalBigCenters =>
      'اجمع القطع المركزية لكل وجه في كتلة واحدة من لون واحد.';

  @override
  String get introGoalBigEdges =>
      'اجمع قطع الحواف المتطابقة أزواجًا لتبدو كل حافة مثل حافة واحدة في 3×3.';

  @override
  String get introGoalBigParity =>
      'أصلِح الحالتين اللتين لا تحدثان في 3×3: حافة واحدة مقلوبة (تكافؤ OLL) أو حافتان متبادلتان (تكافؤ PLL).';

  @override
  String get introHowBasics =>
      'المراكز لا تتحرك أبدًا، لذا فهي تحدد لون كل وجه.\nكل حرف يدير وجهًا واحدًا ربع دورة باتجاه عقارب الساعة.\nالفاصلة العليا (⁦\'⁩) تدير بالعكس، والرقم 2 يدير مرتين.';

  @override
  String get introHoldBasics =>
      'كما تشاء: المراكز لا تتحرك، لذا تخبرك الألوان دائمًا أي وجه هو أي وجه.';

  @override
  String get introWhyBasics =>
      'كل خوارزمية مجرد هذه الحروف متتالية، لذا فقراءتها هي المهارة الأولى.';

  @override
  String get introHowCross =>
      'اصعد بكل حافة بيضاء إلى الأعلى، والأبيض للأعلى، حول المركز الأصفر، كبتلات زهرة.\nأدر الطبقة العليا حتى يصبح لون جانب البتلة فوق مركزه المطابق.\nأدر ذلك الوجه 180° لتنزل، وكرر ذلك للأربع.';

  @override
  String get introHoldCross =>
      'المركز الأصفر في الأعلى والأبيض في الأسفل طوال الخطوة. أدر الطبقة العليا، لا المكعب، لتحاذي البتلة.';

  @override
  String get introWhyCross =>
      'حين يتجه الأبيض للأعلى، تُنزل دورتان للوجه الأمامي الحافة على المركز الأبيض، والأبيض للأسفل ولون الجانب مطابق مسبقًا.';

  @override
  String get introHowCorners =>
      'أدر الطبقة العليا حتى تصبح زاوية بيضاء فوق مكانها الفارغ، والمكان في الأمام يمينًا.\nكرر ⁦R U R\' U\'⁩: مرة إن كان الأبيض لليمين، وثلاثًا إن كان للأعلى، وخمسًا إن كان نحوك.\nافعل الشيء نفسه مع الزوايا الثلاث الأخرى.';

  @override
  String get introHoldCorners =>
      'الأبيض في الأسفل والأصفر في الأعلى. الزاوية في الأمام يمينًا، فوق مكانها مباشرة.';

  @override
  String get introWhyCorners =>
      '⁦R U R\' U\'⁩ ترفع المكان ثم تعيده: كل دورة تلوي الزاوية قليلًا حتى يتجه الأبيض للأسفل، والصليب لا ينكسر أبدًا.';

  @override
  String get introHowMiddle =>
      'ابحث عن حافة علوية بلا أصفر وطابِق لونها الأمامي مع المركز تحتها.\nلونها العلوي يحدد وجهتها: يمينًا أو يسارًا.\nأرسلها بخوارزمية الإدخال ذات الثماني حركات؛ تعود الطبقة البيضاء كاملة كل مرة.';

  @override
  String get introHoldMiddle =>
      'الأبيض في الأسفل والأصفر في الأعلى. الحافة في الأمام، ولونها الأمامي يطابق المركز تحتها.';

  @override
  String get introWhyMiddle =>
      'الإدخال يرفع المكان جانبًا، ويُدخل الحافة، ويعيد الطبقة البيضاء. الحافة التي فيها أصفر مكانها الأعلى، لا الوسط.';

  @override
  String get introHowYellowCross =>
      'انظر فقط إلى الحواف الصفراء في الأعلى: نقطة أو L أو خط.\nأمسك الـL في الخلف يسارًا والخط من اليسار إلى اليمين، ونفّذ ⁦F R U R\' U\' F\'⁩.\nالخط يحتاجها مرة، والـL مرتين، والنقطة حتى ثلاث مرات.';

  @override
  String get introHoldYellowCross =>
      'الأبيض في الأسفل والأصفر في الأعلى. الـL في الخلف يسارًا، والخط من اليسار إلى اليمين؛ والنقطة بأي اتجاه.';

  @override
  String get introWhyYellowCross =>
      '⁦F R U R\' U\' F\'⁩ تقلب حافتين علويتين في كل مرة دون أن تلمس الطبقتين الأوليين.';

  @override
  String get introHowYellowEdges =>
      'أدر الطبقة العليا حتى تطابق حافتان مركزيهما الجانبيين.\nأمسكهما في الخلف وعلى اليمين، ثم نفّذ ⁦R U R\' U R U2 R\' U⁩.\nإن كانت الحافتان المتطابقتان متقابلتين، نفّذها مرة من أي جهة أولًا.';

  @override
  String get introHoldYellowEdges =>
      'الأصفر في الأعلى. حافة متطابقة في الخلف والأخرى على اليمين.';

  @override
  String get introWhyYellowEdges =>
      'هذه الخوارزمية تحرك القطع العلوية فقط، لذا تعود الطبقتان الأوليان دائمًا.';

  @override
  String get introHowYellowCorners =>
      'تكون الزاوية في مكانها حين تطابق ألوانها المراكز الثلاثة حولها، حتى لو كانت ملتوية.\nأبقِ زاوية في مكانها في الأمام يمينًا.\n⁦U R U\' L\' U R\' U\' L⁩ تدوّر الثلاث الأخرى؛ كرر حتى تستقر الأربع.';

  @override
  String get introHoldYellowCorners =>
      'الأصفر في الأعلى. زاوية في مكانها الصحيح في الأمام يمينًا؛ وإن لم توجد، فأي زاوية.';

  @override
  String get introWhyYellowCorners =>
      'تدوّر ثلاث زوايا في دائرة وتترك زاوية الأمام يمينًا في مكانها، فكل تكرار يعيد زوايا أكثر.';

  @override
  String get introHowTwistCorners =>
      'أمسك زاوية غير محلولة في الأمام يمينًا.\nكرر ⁦R\' D\' R D⁩ أزواجًا حتى يتجه أصفرها للأعلى.\nأدر الطبقة العليا فقط للزاوية التالية؛ يعود الأسفل مع آخر زاوية.';

  @override
  String get introHoldTwistCorners =>
      'الأصفر في الأعلى، والزاوية المراد تدويرها في الأمام يمينًا. بين الزوايا أدر الطبقة العليا فقط، لا المكعب كله.';

  @override
  String get introWhyTwistCorners =>
      '⁦R\' D\' R D⁩ تلوي الزاوية وتبعثر الأسفل، لكن الأسفل يعود بعد تدوير كل الزوايا. التوقف في المنتصف يتركه مكسورًا.';

  @override
  String get introHowCfopIntro =>
      'الصليب: أربع حواف تُخطط لها أثناء الفحص.\nF2L: تدخل كل زاوية مع حافتها معًا.\nOLL يجعل الوجه العلوي أصفر، ثم PLL يعيد القطع إلى أماكنها.';

  @override
  String get introHoldCfopIntro =>
      'يبني محترفو السرعة الصليب في الأسفل، ليروا القطع التالية مسبقًا أثناء الإدارة.';

  @override
  String get introWhyCfopIntro =>
      'حل الزاوية مع حافتها معًا يوفر حركات كثيرة، والتعرف على الحالات يغني عن التجربة والخطأ.';

  @override
  String get introHowF2l =>
      'ابحث عن زاوية والحافة المطابقة لها في الطبقة العليا.\nاجمعهما زوجًا فوق خانتهما.\nأدخل الزوج بثلاث أو أربع حركات.';

  @override
  String get introHoldF2l =>
      'الصليب في الأسفل. مكان الزوج في الأمام يمينًا، أو في الأمام يسارًا للحالة المعكوسة.';

  @override
  String get introWhyF2l =>
      'الزاوية والحافة المقترنتان تدخلان معًا، فتنمو طبقتان في آن واحد بدل قطعة واحدة كل مرة.';

  @override
  String get introHowOll =>
      'أولًا الصليب الأصفر بـ ⁦F R U R\' U\' F\'⁩.\nثم وجّه الزوايا، مثلًا بخوارزمية Sune.\nتعرّف على الحالة من شكل الأصفر الذي تراه.';

  @override
  String get introHoldOll =>
      'الأصفر في الأعلى. في ⁦Sune⁩، الزاوية الوحيدة التي أصفرها للأعلى تكون في الأمام يسارًا.';

  @override
  String get introWhyOll =>
      'تقسيم الطبقة الأخيرة إلى توجيه ثم تبديل يُبقي عدد الخوارزميات قليلًا.';

  @override
  String get introHowPll =>
      'الوجه العلوي أصفر بالكامل بالفعل.\nT-perm يبدّل الزوايا، وU-perm يدوّر ثلاث حواف.\nاقرأ الألوان الجانبية لتختار الخوارزمية.';

  @override
  String get introHoldPll =>
      'الأصفر في الأعلى. ⁦T-perm⁩: المصابيح على اليسار. ⁦U-perm⁩: الجانب المكتمل في الخلف.';

  @override
  String get introWhyPll =>
      'حين يصبح الأعلى أصفر بالكامل، تكون أماكن القطع فقط خاطئة، وبضع تبديلات تُنهي المكعب.';

  @override
  String get introHowTwoFirst =>
      'اختر زاوية بيضاء كمرساة، والأبيض للأسفل.\nأحضر كل زاوية تالية فوق مكانها في الأمام يمينًا.\nكرر ⁦R U R\' U\'⁩ حتى تدخل بألوان جانبية متطابقة.';

  @override
  String get introHoldTwoFirst =>
      'الأبيض في الأسفل. المكان الفارغ في الأمام يمينًا، وزاويته فوقه مباشرة في الطبقة العليا.';

  @override
  String get introWhyTwoFirst =>
      'لا مراكز في 2×2: أول زاوية تضعها تحدد ألوان جاراتها، لذا تهم الألوان الجانبية لا الأبيض وحده.';

  @override
  String get introHowTwoOll =>
      'عُدّ الزوايا التي يتجه أصفرها للأعلى.\nإن كانت واحدة، أمسكها في الأمام يسارًا ونفّذ ⁦Sune⁩: ⁦R U R\' U R U2 R\'⁩.\nعُدّ من جديد وكرر؛ ثلاث مرات ⁦Sune⁩ على الأكثر.';

  @override
  String get introHoldTwoOll =>
      'الأبيض في الأسفل والأصفر في الأعلى. قبل كل ⁦Sune⁩ تكون الزاوية ذات الأصفر العلوي في الأمام يسارًا.';

  @override
  String get introWhyTwoOll =>
      '⁦Sune⁩ تلوي الزوايا العلوية دون كسر الطبقة البيضاء؛ والعدّ من جديد يخبرك كيف تمسكه في المرة التالية.';

  @override
  String get introHowTwoPbl =>
      'ابحث عن المصابيح الأمامية: ملصقان علويان متطابقان في جانب واحد.\nمصابيح في جانب واحد: ضعها على اليسار ونفّذ ⁦T-perm⁩.\nلا مصابيح: نفّذ ⁦Y-perm⁩ من أي جهة، ثم حاذِ الطبقة العليا.';

  @override
  String get introHoldTwoPbl =>
      'الأبيض في الأسفل والأصفر في الأعلى. ⁦T-perm⁩: المصابيح على اليسار. ⁦Y-perm⁩: أي جانب مواجه لك.';

  @override
  String get introWhyTwoPbl =>
      'حين يصبح الأعلى أصفر، تكون أماكن الزوايا فقط خاطئة: ⁦T-perm⁩ تبادل جارتين و⁦Y-perm⁩ قطريتين.';

  @override
  String get introHowBigIntro =>
      'لا يوجد مركز ثابت: أربع قطع مركزية تكوّن لون كل وجه.\nالحركات العريضة مثل ⁦Rw⁩ تدير طبقتين معًا.\nالحركات الداخلية مثل ⁦2R⁩ تدير شريحة داخلية واحدة فقط.';

  @override
  String get introHoldBigIntro =>
      'كما تشاء في البداية: لا يوجد مركز ثابت في 4×4، فأنت تختار مكان كل لون.';

  @override
  String get introWhyBigIntro =>
      'التبسيط يجمع المراكز وقطع الحواف ليُحل المكعب الكبير مثل 3×3.';

  @override
  String get introHowBigCenters =>
      'تحقق أولًا من ترتيب الألوان على زاوية.\nابنِ مركزين متقابلين، ثم الأربعة الأخرى.\nالشرائح الداخلية تنقل قطع المركز؛ أعِد دائمًا كل شريحة فتحتها.';

  @override
  String get introHoldBigCenters =>
      'الوجه الذي تبنيه في الأمام، والمراكز المكتملة بعيدًا على اليسار واليمين.';

  @override
  String get introWhyBigCenters =>
      'الشريحة تنقل المراكز، والتراجع عنها يعيد المكتملة، فلا يتغير إلا الجزء الذي قصدته.';

  @override
  String get introHowBigEdges =>
      'ابحث عن الجناحين اللذين لهما اللونان نفسهما.\nحاذِهما في الأمام واجمعهما بـ⁦Uw\'⁩.\nأدخِل حافة غير مقترنة، ثم تعيد ⁦Uw⁩ المراكز.';

  @override
  String get introHoldBigEdges =>
      'الحافة التي تقرنها في الطبقات الأمامية؛ والحواف المكتملة مركونة في الطبقتين العليا والسفلى.';

  @override
  String get introWhyBigEdges =>
      '⁦Uw\'⁩ تزيح المراكز ليلتقي الجناحان، و⁦Uw⁩ تعيدها فيبقى عملك سليمًا.';

  @override
  String get introHowBigParity =>
      'حُلّ 4×4 مثل 3×3 حتى تتعثر.\nحافة واحدة مقلوبة: خوارزمية تكافؤ OLL الطويلة.\nحافتان متبادلتان: ⁦2R2 U2 2R2 Uw2 2R2 2U2⁩.';

  @override
  String get introHoldBigParity =>
      'الطبقة الأخيرة في الأعلى. تكافؤ OLL: الحافة المقلوبة في الأمام. تكافؤ PLL: الحافتان المتبادلتان في الأمام والخلف.';

  @override
  String get introWhyBigParity =>
      'قد تصل أجنحة الحواف إلى حالات لا يصلها 3×3؛ وهذه الخوارزميات تدير طبقات داخلية لتُبطل ذلك بالضبط.';

  @override
  String get dirFaceR => 'الجانب الأيمن';

  @override
  String get dirFaceL => 'الجانب الأيسر';

  @override
  String get dirFaceU => 'الصف العلوي';

  @override
  String get dirFaceD => 'الصف السفلي';

  @override
  String get dirFaceF => 'الوجه الأمامي';

  @override
  String get dirFaceB => 'الوجه الخلفي';

  @override
  String get dirMiddle => 'الشريحة الوسطى';

  @override
  String get dirWholeCube => 'المكعب كله';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face، الطبقة $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face، بعمق $depth';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face، الطبقات $near–$far';
  }

  @override
  String get dirUp => 'لأعلى';

  @override
  String get dirDown => 'لأسفل';

  @override
  String get dirLeft => 'لليسار';

  @override
  String get dirRight => 'لليمين';

  @override
  String get dirClockwise => 'مع عقارب الساعة';

  @override
  String get dirCounter => 'عكس عقارب الساعة';

  @override
  String get dirBackClockwise => 'مع عقارب الساعة، من الخلف';

  @override
  String get dirBackCounter => 'عكس عقارب الساعة، من الخلف';

  @override
  String get dirHalf => 'دورة مزدوجة (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'الخلط خطوة بخطوة';

  @override
  String get dailyScrambleGuide => 'دليل الخلط ثلاثي الأبعاد';

  @override
  String get dailyShowMoves => 'عرض الحركات نصيًا';

  @override
  String get dailyHideMoves => 'إخفاء الحركات النصية';

  @override
  String get dailyScrambleGuideTitle => 'دليل الخلط';

  @override
  String get phaseDailyScramble => 'اخلط مكعب اليوم';

  @override
  String get explainDailyScramble =>
      'ابدأ بمكعب محلول، الأبيض في الأعلى والأخضر في الأمام، وكرّر كل دورة على مكعبك الحقيقي.';

  @override
  String get stageCenters => 'بناء كتل المراكز';

  @override
  String get stageEdges => 'إقران الحواف الخارجية والداخلية';

  @override
  String get stageParity => 'حل التكافؤ';

  @override
  String get stageCrown1 => 'الطبقة الأولى (البيضاء)';

  @override
  String get stageCrown2 => 'الطبقة الثانية';

  @override
  String get stageCrown3 => 'الطبقة الثالثة (الصفراء)';

  @override
  String get stageOrient => 'توجيه القطع';

  @override
  String get stageFinish => 'إنهاء المكعب';

  @override
  String get stageAsThree => 'الحل كمكعب 3×3';

  @override
  String get stageTwoByTwo => 'حل مكعب 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'المرحلة $number من $total: $title';
  }

  @override
  String get solveAllStagesDone => 'اكتملت كل المراحل. أحسنت!';

  @override
  String get trackFiveByFive => '5×5 مكعب البروفيسور';

  @override
  String get trackSixBySix => 'مكعب 6×6';

  @override
  String get lessonFiveIntro => 'تعرّف على 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'مراكز ثابتة، أشرطة مركزية، حواف وسطى وأجنحة.';

  @override
  String get introGoalFiveIntro =>
      'تعرّف على 5×5: مراكز ثابتة، أشرطة مركزية، حواف وسطى وأجنحة.';

  @override
  String get introHowFiveIntro =>
      'القطعة الوسطى في كل وجه لا تتحرك أبدًا.\nكل حافة قطعة وسطى مع جناحين.\nالشرائح الداخلية تحرك القطع دون لمس الخارج.';

  @override
  String get introHoldFiveIntro =>
      'كما تشاء: في 5×5 لا تتحرك القطعة الوسطى لكل وجه، فهي تُظهر لونه.';

  @override
  String get introWhyFiveIntro =>
      'القطع الوسطى الثابتة تحدد نظام الألوان، فلا يمكن بناء المراكز بترتيب خاطئ.';

  @override
  String get lessonFiveCenters => 'مراكز 5×5';

  @override
  String get lessonFiveCentersDesc => 'ابنِ كل مركز من أشرطة ثلاثية.';

  @override
  String get introGoalFiveCenters => 'ابنِ في كل وجه كتلة مركز 3×3 بلون واحد.';

  @override
  String get introHowFiveCenters =>
      'ابدأ من القطعة الوسطى الثابتة: هي التي تحدد اللون.\nابنِ أشرطة من ثلاث قطع وأدخلها بشريحة داخلية.\nالحركة التي تُدخل الشريط تعيد أيضًا المركز المكتمل.';

  @override
  String get introHoldFiveCenters =>
      'المركز الذي تبنيه في الأمام أو الأعلى؛ والمراكز المكتملة في الأسفل أو اليسار أو اليمين، بعيدًا.';

  @override
  String get introWhyFiveCenters =>
      'شريحة للداخل، دورة للأعلى، شريحة للخلف: الشريحة التي تُدخل الشريط تعيد أيضًا المراكز المكتملة.';

  @override
  String get lessonFiveEdges => 'حواف 5×5';

  @override
  String get lessonFiveEdgesDesc => 'اجمع جناحين مع حافتهما الوسطى.';

  @override
  String get introGoalFiveEdges =>
      'اجمع كل حافة وسطى مع جناحيها لتبدو الحواف الاثنتا عشرة قطعًا واحدة.';

  @override
  String get introHowFiveEdges =>
      'طابِق كل جناح مع حافته الوسطى في الأمام.\nأدر الطبقة الداخلية، أدخِل حافة غير محلولة، ثم أعِدها.\nللحواف الأخيرة: شريحة، قلب، شريحة.';

  @override
  String get introHoldFiveEdges =>
      'الحافة التي تبنيها في الأمام؛ والحواف المكتملة محفوظة في الطبقتين العليا والسفلى.';

  @override
  String get introWhyFiveEdges =>
      'فتح الشريحة الداخلية وإغلاقها يجمعان الأجنحة، وتعود المراكز والحواف المحفوظة.';

  @override
  String get lessonFiveSolve => 'حل 5×5 كمكعب 3×3';

  @override
  String get lessonFiveSolveDesc => 'أكمِل طبقة بعد طبقة، مثل 3×3.';

  @override
  String get introGoalFiveSolve =>
      'حُلّ المكعب 5×5 بعد التبسيط مثل 3×3، طبقة بعد طبقة، بالأوجه الخارجية فقط.';

  @override
  String get introHowFiveSolve =>
      'من الآن الأوجه الخارجية فقط، وإلا انفصلت الحواف المقترنة.\nالصليب والزوايا البيضاء، ثم الطبقة الوسطى، ثم الطبقة الصفراء.\nالقطع الوسطى الثابتة تُظهر لون كل وجه.';

  @override
  String get introHoldFiveSolve =>
      'لون الطبقة الأولى في الأسفل كما في 3×3 تمامًا؛ والزاوية المراد إدخالها في الأمام يمينًا.';

  @override
  String get introWhyFiveSolve =>
      'الدورات الداخلية ستفكك المراكز والحواف من جديد؛ أما الخارجية فتعامل كل كتلة كقطعة واحدة من 3×3.';

  @override
  String get lessonFiveParity => 'تكافؤ حواف 5×5';

  @override
  String get lessonFiveParityDesc => 'أصلح الحافة ذات الجناحين المتبادلين.';

  @override
  String get introGoalFiveParity =>
      'أصلِح الحافة الوحيدة التي تبادل جناحاها الخارجيان: هذا هو التكافؤ الوحيد في 5×5.';

  @override
  String get introHowFiveParity =>
      'تظهر كحافة أخيرة واحدة تبدو مقلوبة.\nنفّذ الإصلاح الطويل بالشرائح الداخلية مرة واحدة.\nلا يوجد تكافؤ PLL في 5×5.';

  @override
  String get introHoldFiveParity =>
      'الطبقة الأخيرة في الأعلى، والحافة ذات الجناحين المتبادلين في أمام الطبقة العليا.';

  @override
  String get introWhyFiveParity =>
      'في 5×5 لا يتبادل إلا الجناحان الخارجيان لحافة واحدة، لذا تكفي خوارزمية واحدة.';

  @override
  String get lessonSixIntro => 'تعرّف على 6×6';

  @override
  String get lessonSixIntroDesc => 'لا مراكز ثابتة، وأربع قطع في كل حافة.';

  @override
  String get introGoalSixIntro =>
      'تعرّف على 6×6: ست عشرة قطعة مركزية في كل وجه وأربع قطع في كل حافة.';

  @override
  String get introHowSixIntro =>
      'لا يوجد مركز ثابت: أنت تختار الألوان أثناء البناء.\nلكل حافة أجنحة خارجية وداخلية.\nالدورات العريضة تحرك حتى ثلاث طبقات.';

  @override
  String get introHoldSixIntro =>
      'كما تشاء في البداية: مثل 4×4، لا يوجد مركز ثابت في 6×6.';

  @override
  String get introWhySixIntro =>
      'إن كنت تحل 4×4 و5×5، فإن 6×6 هو التبسيط نفسه بكتل أكبر.';

  @override
  String get lessonSixCenters => 'مراكز 6×6';

  @override
  String get lessonSixCentersDesc => 'ابنِ مراكز 4×4 من أشرطة رباعية.';

  @override
  String get introGoalSixCenters => 'ابنِ في كل وجه كتلة مركز 4×4 بلون واحد.';

  @override
  String get introHowSixCenters =>
      'تحقق أولًا من ترتيب الألوان على زاوية: لا يوجد مركز ثابت.\nابنِ أشرطة من أربع قطع واجمعها معًا.\nفي آخر مركزين انقل القطع واحدة واحدة: شريحة، أعلى، تراجع.';

  @override
  String get introHoldSixCenters =>
      'الوجه الذي تبنيه في الأمام، والمراكز المكتملة على اليسار أو اليمين أو في الأسفل.';

  @override
  String get introWhySixCenters =>
      'تلتحم الأشرطة بشرائح داخلية، وكل شريحة يُتراجع عنها، فتبقى المراكز المكتملة سليمة.';

  @override
  String get lessonSixEdges => 'حواف 6×6';

  @override
  String get lessonSixEdgesDesc => 'اجمع القطع الأربع لكل حافة.';

  @override
  String get introGoalSixEdges =>
      'اجمع القطع الأربع لكل حافة ليصبح في 6×6 اثنتا عشرة حافة نظيفة.';

  @override
  String get introHowSixEdges =>
      'حاذِ الأجنحة الخارجية والداخلية لحافة واحدة في الأمام.\nالطبقة العريضة العميقة تُدخل الحافة وتُخرجها.\nلا تكسر حافة مكتملة أبدًا لتحرير قطعة.';

  @override
  String get introHoldSixEdges =>
      'الحافة التي تبنيها في الأمام؛ والحواف المكتملة مركونة في الطبقتين العليا والسفلى.';

  @override
  String get introWhySixEdges =>
      'الدورة العريضة العميقة تزيح المراكز ليلتقي الجناحان، ثم تعيدها.';

  @override
  String get lessonSixSolve => 'حل 6×6 كمكعب 3×3';

  @override
  String get lessonSixSolveDesc => 'أكمِل طبقة بعد طبقة، مثل 3×3.';

  @override
  String get introGoalSixSolve =>
      'حُلّ المكعب 6×6 بعد التبسيط مثل 3×3، طبقة بعد طبقة، بالأوجه الخارجية فقط.';

  @override
  String get introHowSixSolve =>
      'من الآن الأوجه الخارجية فقط: الشريحة ستفكك مركزًا أو حافة.\nالمراكز التي بنيتها تُظهر لون كل وجه.\nالصليب والزوايا البيضاء، ثم الطبقة الوسطى، ثم الطبقة الصفراء.';

  @override
  String get introHoldSixSolve =>
      'لون الطبقة الأولى في الأسفل كما في 3×3 تمامًا؛ والزاوية المراد إدخالها في الأمام يمينًا.';

  @override
  String get introWhySixSolve =>
      'الدورات الخارجية تحرك كل مركز 4×4 وكل حافة كقطعة واحدة، تمامًا كما في 3×3.';

  @override
  String get lessonSixParity => 'تكافؤ 6×6';

  @override
  String get lessonSixParityDesc => 'حافة مقلوبة واحدة أو حافتان متبادلتان.';

  @override
  String get introGoalSixParity =>
      'أصلح حالتي 6×6 اللتين لا تحدثان في 3×3: حافة مقلوبة واحدة أو حافتان متبادلتان.';

  @override
  String get introHowSixParity =>
      'حُلّ مثل 3×3 حتى تتعثر.\nحافة واحدة مقلوبة: الإصلاح الطويل بـ⁦3Rw⁩.\nحافتان متبادلتان: الإصلاح القصير بدورات داخلية مزدوجة.';

  @override
  String get introHoldSixParity =>
      'الطبقة الأخيرة في الأعلى. الحافة المقلوبة في الأمام؛ ولحافتين متبادلتين، الأمام والخلف.';

  @override
  String get introWhySixParity =>
      'مثل 4×4، قد ينتهي 6×6 بحافة مقلوبة أو حافتين متبادلتين؛ وخوارزميات الطبقات الداخلية تصلحها وتترك الباقي.';

  @override
  String get stepFivePieces => 'قطع 5×5';

  @override
  String get stepFivePiecesBody =>
      'القطعة الوسطى في كل وجه لا تتحرك أبدًا، لذا لا يمكن أن يخرج نظام الألوان خاطئًا. حولها ثماني قطع مركزية: مراكز الزوايا ومراكز الحواف لا تتبادل أنواعها أبدًا. وكل حافة قطعة وسطى بجناحين.';

  @override
  String get stepFiveSlices => 'ثلاثة أنواع من الدورات';

  @override
  String get stepFiveSlicesBody =>
      'الدورة الخارجية تدير وجهًا واحدًا. الدورة العريضة تدير الوجه مع الطبقة التي خلفه. دورة الشريحة الداخلية تدير طبقة داخلية فقط: هكذا تتبادل القطع أماكنها دون لمس الخارج.';

  @override
  String get stepFiveCenterBar => 'الأشرطة المركزية';

  @override
  String get stepFiveCenterBarBody =>
      'ابنِ صفًا من ثلاث قطع مركزية متطابقة، أدخله بشريحة داخلية، أدر الأعلى ثم أعِد الشريحة: الحركة التي تُدخل الشريط تعيد أيضًا المركز المكتمل. ثلاثة أشرطة تصنع مركزًا.';

  @override
  String get stepFiveCenterSwap => 'بدّل دون إفساد';

  @override
  String get stepFiveCenterSwapBody =>
      'لتحريك قطعة مركزية واحدة: أدر شريحة داخلية، أدر الوجه العلوي، تراجع عن الشريحة، ثم أعد الوجه العلوي. تعود المراكز المكتملة في كل مرة.';

  @override
  String get stepFiveEdgePair => 'اقرن الأجنحة بالحافة الوسطى';

  @override
  String get stepFiveEdgePairBody =>
      'حاذِ جناحًا بجوار حافته الوسطى المطابقة في الأمام، أنزل الطبقة الداخلية، أدخل حافة غير محلولة بمحفّز قصير، ثم أعِد الطبقة الداخلية.';

  @override
  String get stepFiveEdgeLast => 'الحواف الأخيرة';

  @override
  String get stepFiveEdgeLastBody =>
      'حين لا تبقى حافة حرة لإدخالها، استخدم شريحة ثم قلب ثم شريحة: دورة عريضة ومحفّز قصير ثم الدورة العريضة للخلف تقرن الحواف الأخيرة دون كسر المكتملة.';

  @override
  String get stepFiveAsThree => 'أصبح الآن 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'بعد اكتمال المراكز والحواف يتصرف 5×5 مثل 3×3 كبير. استخدم الأوجه الخارجية فقط وتقدّم طبقة بعد طبقة: الصليب والزوايا البيضاء، ثم الطبقة الوسطى، ثم الطبقة الصفراء. لا يوجد تكافؤ PLL في 5×5.';

  @override
  String get stepFiveEdgeParity => 'بدّل جناحي الحافة الأخيرة';

  @override
  String get stepFiveEdgeParityBack => 'الحافة المكسورة في الخلف';

  @override
  String get stepFiveEdgeParityBody =>
      'أحيانًا يتبادل الجناحان الخارجيان للحافة الأخيرة، فتبدو مقلوبة: إنه التكافؤ الوحيد في 5×5. أمسكها في أمام الطبقة العليا ونفّذ خوارزمية الشرائح الداخلية مرة واحدة؛ ويعود كل شيء آخر إلى مكانه.';

  @override
  String get stepSixPieces => 'قطع 6×6';

  @override
  String get stepSixPiecesBody =>
      'مثل 4×4، لا يوجد مركز ثابت في 6×6: ست عشرة قطعة مركزية تصنع لون كل وجه، فتحقق أولًا من ترتيب الألوان على زاوية. لكل حافة أربعة أجنحة: اثنان خارجيان واثنان داخليان.';

  @override
  String get stepSixSlices => 'تدوير طبقات أعمق';

  @override
  String get stepSixSlicesBody =>
      'الدورات العريضة تحرك طبقتين أو ثلاثًا من وجه واحد. الشرائح الداخلية في الطبقة الثانية أو الثالثة هي أدوات المراكز والحواف.';

  @override
  String get stepSixCenterBar => 'أشرطة رباعية';

  @override
  String get stepSixCenterBarBody =>
      'ابنِ صفوفًا من أربع قطع مركزية متطابقة وضعها جنبًا إلى جنب بدورات الشرائح الداخلية، متراجعًا عن كل شريحة، حتى يصبح الوجه كتلة 4×4 واحدة.';

  @override
  String get stepSixCenterSwap => 'قطعة واحدة في كل مرة';

  @override
  String get stepSixCenterSwapBody =>
      'أدر الطبقة الثالثة، أدر الأعلى، تراجع، ثم أعِد: تتحرك قطعة مركزية واحدة وتعود المراكز المكتملة. استخدمه لآخر مركزين حين لا يناسب أي شريط.';

  @override
  String get stepSixEdgePair => 'أربع قطع، حافة واحدة';

  @override
  String get stepSixEdgePairBody =>
      'اجمع الأجنحة الأربعة لحافة في الأمام بالطبقة العريضة العميقة، أدخل حافة غير محلولة بمحفّز قصير، ثم أعِد الطبقة العريضة.';

  @override
  String get stepSixEdgeLast => 'الحواف الأخيرة';

  @override
  String get stepSixEdgeLastBody =>
      'اقرن الحواف الأخيرة بمحفّز قصير بين دورة عريضة عميقة والتراجع عنها، فتبقى الحواف المكتملة مقترنة. لا تكسر حافة مكتملة أبدًا لتحرير قطعة.';

  @override
  String get stepSixAsThree => 'أصبح الآن 3×3';

  @override
  String get stepSixAsThreeBody =>
      'مع مراكز 4×4 وحواف مقترنة، حُلّ 6×6 مثل 3×3، طبقة بعد طبقة، بالأوجه الخارجية فقط. حافة مقلوبة أو حافتان متبادلتان في النهاية تكافؤ، لا خطأ.';

  @override
  String get stepSixOllParity => 'حافة مقلوبة واحدة';

  @override
  String get stepSixOllParityBody =>
      'الحافة الوحيدة التي تبدو مقلوبة في الطبقة الأخيرة تكافؤ. أمسكها في أمام الطبقة العليا ونفّذ الإصلاح الطويل: يقلب أجنحتها الأربعة، ويبادل أيضًا الحافتين العلويتين اليمنى واليسرى، ولا يلمس الطبقتين الأوليين.';

  @override
  String get stepSixPllParity => 'حافتان متبادلتان';

  @override
  String get stepSixPllParityBody =>
      'إن بدت حافتان متبادلتين في النهاية تمامًا، أمسكهما في أمام الطبقة العليا وخلفها ونفّذ الإصلاح القصير بدورات داخلية مزدوجة: تتبادل الأجنحة الأربعة لكلتا الحافتين.';

  @override
  String get stepSixWingRule => 'أربعة أجنحة أم اثنان؟';

  @override
  String get stepSixWingRuleBody =>
      'تتكون حافة المكعب 6×6 من 4 أجنحة. قبل إصلاح حافة تبدو مقلوبة، انظر جيدًا: إذا كانت الأجنحة الأربعة كلها مقلوبة فاستخدم تكافؤ OLL المعتاد بثلاث طبقات، وإذا كان الجناحان الداخليان فقط مقلوبين فاستخدم تكافؤ الأجنحة الداخلية. يعرض المكعب حالة الجناحين الداخليين.';

  @override
  String get stepSixInnerWingParity => 'جناحان داخليان مقلوبان';

  @override
  String get stepSixInnerWingParityBody =>
      'هنا الجناحان الخارجيان للحافة العلوية الأمامية سليمان، والجناحان الداخليان فقط مقلوبان. أبقِ هذه الحافة في أمام الطبقة العليا وأدر الشرائح الثالثة فقط (⁦3R, 3L⁩): يعود الجناحان الداخليان إلى وضعهما ويبقى باقي المكعب محلولًا.';

  @override
  String get stageTwoFirstLayer => 'ابنِ الطبقة السفلى';

  @override
  String get stageTwoTopColor => 'اجعل الوجه العلوي بلون واحد';

  @override
  String get stageTwoFinish => 'أكمل الزوايا';

  @override
  String get explainTwoFirstLayer =>
      'أكمل الطبقة السفلى: زواياها الأربع متطابقة فيما بينها ومع ألوان الجوانب.';

  @override
  String get explainTwoTopColor =>
      'أدر حتى تصبح الملصقات العلوية الأربعة بلون واحد، دون إفساد الطبقة السفلى.';

  @override
  String get explainTwoFinish =>
      'انقل الزوايا الأخيرة إلى أماكنها لتنهي المكعب.';

  @override
  String get tabSolve => 'الحل';

  @override
  String get tabScan => 'المسح';

  @override
  String get tabAcademy => 'الأكاديمية';

  @override
  String get tabTrain => 'التدريب';

  @override
  String get openCubeSolver => 'افتح المكعب ثلاثي الأبعاد والحلّال';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'التدريب';

  @override
  String get trainSubtitle => 'طوّر مهاراتك كل يوم.';

  @override
  String get settings => 'الإعدادات';

  @override
  String get settingsSoundHaptics => 'الصوت والاهتزاز';

  @override
  String get settingsSoundHapticsDesc => 'نقرات واهتزازات عند تدوير المكعب.';

  @override
  String get settingsAnimationSpeed => 'سرعة الحركة الافتراضية';

  @override
  String get settingsAnimationSpeedDesc =>
      'مدى سرعة دوران المكعب عند تشغيل الحركات.';

  @override
  String get settingsResetProgress => 'إعادة ضبط التقدّم';

  @override
  String get settingsResetProgressDesc =>
      'يمحو دروس الأكاديمية المكتملة وسلسلتك اليومية.';

  @override
  String get resetProgressTitle => 'إعادة ضبط كل التقدّم؟';

  @override
  String get resetProgressBody =>
      'ستُمحى دروسك المكتملة وسلسلتك اليومية. لا يمكن التراجع عن ذلك.';

  @override
  String get resetProgressDone => 'تمت إعادة ضبط التقدّم.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get settingsPrivacyAds => 'الخصوصية والإعلانات';

  @override
  String get settingsPrivacyAdsDesc =>
      'راجع خيارات موافقتك على الإعلانات أو غيّرها.';

  @override
  String get playbackPrevious => 'السابق';

  @override
  String get playbackNext => 'التالي';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُلّ في $count حركة!',
      many: 'حُلّ في $count حركة!',
      few: 'حُلّ في $count حركات!',
      two: 'حُلّ بحركتين!',
      one: 'حُلّ بحركة واحدة!',
      zero: 'حُلّ دون أي حركة!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'ساهم في تشكيل الإصدار القادم';

  @override
  String get feedbackBody =>
      'هل تريد اقتراح ميزة أو التأثير في الإصدار القادم من CubeMentor؟ راسلنا على:';

  @override
  String get feedbackEmailCopied =>
      'لم يُعثر على تطبيق بريد، لذا نسخنا العنوان إلى الحافظة.';

  @override
  String get adWatchToUnlock => 'شاهد إعلانًا';

  @override
  String get adLoading => 'جارٍ تحميل فيديو قصير…';

  @override
  String get adRewardNotEarned => 'شاهد الفيديو كاملًا لفتح القفل.';

  @override
  String get adUnavailableFreePass =>
      'لا يتوفر فيديو حاليًا — تم الفتح مجانًا هذه المرة.';

  @override
  String get settingsPrivacyAdsError =>
      'تعذّر فتح خيارات الخصوصية. حاول مرة أخرى لاحقًا.';

  @override
  String get celebrateAnon => 'أحسنت!';

  @override
  String get celebrateCubeSolved => 'تم حل المكعب!';

  @override
  String get celebrateDailyDone => 'اكتمل التحدي اليومي!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '⁦$count / $limit⁩ حركة',
      many: '⁦$count / $limit⁩ حركة',
      few: '⁦$count / $limit⁩ حركات',
      two: '⁦$count / $limit⁩ حركة',
      one: '⁦$count / $limit⁩ حركة',
      zero: '⁦$count / $limit⁩ حركة',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'يمكن حل أي خلطة في $limit حركة أو أقل',
      many: 'يمكن حل أي خلطة في $limit حركة أو أقل',
      few: 'يمكن حل أي خلطة في $limit حركات أو أقل',
      two: 'يمكن حل أي خلطة بحركتين أو أقل',
      one: 'يمكن حل أي خلطة بحركة واحدة أو أقل',
      zero: 'يمكن حل أي خلطة دون أي حركة',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'ليس الآن';

  @override
  String get settingsColorScheme => 'نظام ألوان المكعب';

  @override
  String get colorSchemeWestern => 'غربي';

  @override
  String get colorSchemeJapanese => 'ياباني';

  @override
  String get colorSchemeWesternDesc =>
      'الأبيض مقابل الأصفر، والأزرق مقابل الأخضر';

  @override
  String get colorSchemeJapaneseDesc =>
      'الأبيض مقابل الأزرق، والأصفر مقابل الأخضر';

  @override
  String dailyYourTime(String time) {
    return 'وقتك: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'لديك $seconds ثانية لفحص المكعب. اضغط لبدء العد التنازلي.';
  }

  @override
  String get timerInspectTapReady => 'اضغط عندما تكون مستعدًا لبدء الحل';

  @override
  String timerInspectPlus2(int seconds) {
    return 'تجاوز الفحص $seconds ثانية فبدأت الساعة تلقائيًا: عقوبة ⁦+2⁩ ثانية';
  }

  @override
  String timerAvgOf(int count) {
    return 'متوسط $count';
  }

  @override
  String get timerAvgNote => 'تُستبعد أفضل وأسوأ الأوقات من المتوسطات';

  @override
  String get timerPbSub => 'أفضل وقت';

  @override
  String get timerPlus2Caption => 'عقوبة ⁦+2⁩ ثانية';

  @override
  String get timerDnfCaption => 'لم يكتمل (DNF)';

  @override
  String get timerDeleteCaption => 'احذف هذا الحل';

  @override
  String get patternBullsEye => 'عين الثور';

  @override
  String get patternFramedCenter => 'مركز بإطار';

  @override
  String get patternBlockCheckerboard => 'شطرنج المربعات';

  @override
  String get patternCubeInCubeInCube => 'مكعب داخل مكعب داخل مكعب';

  @override
  String get patternUnionJack => 'علم الاتحاد';

  @override
  String get patternKilt => 'الكلت';

  @override
  String get patternSixTs => 'ستة أشكال ⁦T⁩';

  @override
  String get patternTwinPeaks => 'القمتان التوأمان';

  @override
  String get patternSpiral => 'الحلزون';

  @override
  String get patternTetris => 'تتريس';

  @override
  String get patternSpots => 'نقاط المركز';

  @override
  String get patternStripes => 'خطوط';

  @override
  String get patternAnaconda => 'أناكوندا';

  @override
  String get patternZigzag => 'متعرج';

  @override
  String get patternFourSpots => 'أربع نقاط';

  @override
  String get patternGreenMamba => 'المامبا الخضراء';

  @override
  String get patternPlusMinus => 'زائد وناقص';

  @override
  String guideStepCounter(int current, int total) {
    return 'الخطوة $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'الحركة $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'الحركة $current من $total';
  }

  @override
  String get dailyStep1Title => 'الخطوة 1: اخلط مكعبك';

  @override
  String get dailyStep2Title => 'الخطوة 2: حل المكعب';

  @override
  String dailyPersonalBest(String time) {
    return 'أفضل رقم شخصي: $time';
  }

  @override
  String get dailyRecentDays => 'الأيام الأخيرة';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سلسلة $count يوم! أنت متألق!',
      many: 'سلسلة $count يومًا! أنت متألق!',
      few: 'سلسلة $count أيام! أنت متألق!',
      two: 'سلسلة يومين! أنت متألق!',
      one: 'سلسلة يوم واحد! أنت متألق!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'تم خلط المكعب! والآن حلّه';

  @override
  String get dailyCongratsTitle => 'تهانينا!';

  @override
  String dailyCongratsBody(String time) {
    return 'لقد حللت تحدي اليوم في $time.';
  }

  @override
  String get dailyCongratsDone => 'العودة إلى التحدي';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نمطًا',
      many: '$count نمطًا',
      few: '$count أنماط',
      two: 'نمطان',
      one: 'نمط واحد',
      zero: '$count نمطًا',
    );
    return '⁦$size⁩ • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'دوران مزدوج · 180°';

  @override
  String get homeAcademy => 'الأكاديمية';

  @override
  String get homePatterns => 'أنماط رائعة';

  @override
  String get homePractice => 'المؤقت والتحدي اليومي';

  @override
  String get homeTapToPlay => 'اضغط على المكعب للعب بالأبعاد الثلاثية';

  @override
  String get homeScanSolveDesc => 'الكاميرا أو الإدخال اليدوي';

  @override
  String get homeAcademyDesc => 'دروس خطوة بخطوة';

  @override
  String get homePatternsDesc => 'أنماط ثلاثية الأبعاد مذهلة';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'تحدي اليوم بانتظارك';

  @override
  String get scanChoiceSubtitle => 'كيف تريد أن تبدأ؟';

  @override
  String get scanChoiceCamera => 'المسح بالكاميرا';

  @override
  String get scanChoiceCameraDesc => 'اعرض كل وجه على الكاميرا واحصل على الحل.';

  @override
  String get academyAllSizes => 'كل الأحجام';

  @override
  String homeAcademyProgress(int done, int total) {
    return 'اكتمل $done من $total دروس';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • اكتمل $done / $total';
  }

  @override
  String get lessonStageConcept => 'الشرح';

  @override
  String get lessonStageExamples => 'أمثلة';

  @override
  String get lessonStagePractice => 'تدريب عملي';

  @override
  String get lessonStageNext => 'لقد نجحت!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'المرحلة $index من $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'المثال $index من $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'التمرين $index من $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'انتقل مباشرة إلى $lesson.';
  }

  @override
  String get lessonFreePractice => 'تدريب حر';

  @override
  String freePracticeBanner(String topic) {
    return 'تدرّب بحرية: حل المكعب من البداية حتى $topic!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'أدر وجه المركز $face كما يشير السهم. المركز يبقى في مكانه؛ القطع حوله فقط هي التي تتحرك.';
  }

  @override
  String cueTrigger(String front) {
    return 'حركة اليد اليمنى، والمركز $front مواجه لك: الوجه الأيمن للأعلى، العلوي لليسار، الأيمن للأسفل، العلوي عائدًا لليمين.';
  }

  @override
  String get cueTriggerBack =>
      'الحركة السادسة على التوالي تعيد المكعب تمامًا كما كان. ستة هو الرقم السحري!';

  @override
  String cueSliceInner(String face) {
    return 'أدر الشريحة الداخلية المجاورة لوجه المركز $face فقط. الوجه نفسه يبقى ثابتًا، فتنفصل المراكز.';
  }

  @override
  String cueSliceWide(String face) {
    return 'دوران عريض: وجه المركز $face والشريحة المجاورة له يدوران معًا، كطبقة سميكة واحدة.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'أدر المكعب كله بحيث يكون المركز $top في الأعلى والمركز $front مواجهًا لك.';
  }

  @override
  String get cueTurnTop =>
      'أدر الطبقة العليا فقط، كما يشير السهم، لتجهيز الخوارزمية التالية.';

  @override
  String get cueAlignTop =>
      'الحركة الأخيرة: أدر الطبقة العليا لتصطف ألوانها. انتهيت!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'الحافة ذات الألوان $piece في الطبقة العليا. أدر الطبقة العليا حتى تصبح فوق المركز $center مباشرة، ثم أدر ذلك الوجه مرتين لإنزالها.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'الحافة ذات الألوان $piece عالقة في الطبقة الوسطى. ارفعها إلى الأعلى، وحاذها فوق المركز $center، ثم أنزلها.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'الحافة $piece في مكانها لكنها مقلوبة: أبيضها متجه إلى الجانب. أخرجها وارفعها إلى الأعلى والأبيض للأعلى، ثم أنزلها بجوار المركز $center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'على طريقة ⁦CFOP⁩ يمكن إدارة الأسفل أيضًا. أدخل الحافة ذات الألوان $piece وأدر الأسفل لتصطف مع المركز $center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'أدر الطبقة العليا حتى تصبح الزاوية ذات الألوان $piece فوق مكانها مباشرة، بين الجانب $a والجانب $b. كرر حركة اليد اليمنى حتى تنزل في مكانها بالاتجاه الصحيح.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'الزاوية $piece في مكانها لكنها ملتوية. حركة واحدة تُخرجها (وتحل محلها زاوية صفراء)؛ استمر بالتكرار فوق المكان نفسه حتى تعود والأبيض للأسفل. لا تُدِر المكعب لتلاحقها.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'أدر الطبقة العليا حتى تصطف الحافة ذات الألوان $piece مع المركز $a، ثم أنزلها إلى اليمين، في الفراغ بين $a و$b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'أدر الطبقة العليا حتى تصطف الحافة ذات الألوان $piece مع المركز $a، ثم أنزلها إلى اليسار، في الفراغ بين $a و$b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'الحافة $piece في مكانها لكنها مقلوبة. أدخِل حافة صفراء هناك لتدفعها إلى الأعلى، ثم أدخلها من جديد بين $a و$b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'خط أصفر: أدر الطبقة العليا ليمتد الخط من اليسار إلى اليمين، وأبقِ المركز $front مواجهًا لك، ثم طبّق خوارزمية الصليب الأصفر.';
  }

  @override
  String cueYellowL(String front) {
    return 'شكل ⁦L⁩ أصفر: أدر الطبقة العليا ليشير شكل ⁦L⁩ إلى الخلف يسارًا، وأبقِ المركز $front مواجهًا لك، ثم طبّق الخوارزمية. سيصبح خطًا.';
  }

  @override
  String cueYellowDot(String front) {
    return 'المركز الأصفر وحده أصفر: نقطة. نفّذ الخوارزمية مرة والمركز $front مواجه لك لتحصل على L. قد تحتاج النقطة إلى ثلاث جولات، فاستمر.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'أدر الطبقة العليا حتى تطابق الحافة ذات الألوان $piece المركز $center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'حافتان متطابقتان في الخلف وعلى اليمين. والمركز $front مواجه لك، طبّق التبديل: تتبادل الحافتان الأمامية واليسرى مكانيهما.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'الحافتان المتطابقتان متقابلتان. طبّق التبديل مرة واحدة والمركز $front مواجه لك؛ بعدها تتطابق حافتان متجاورتان.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'الزاوية ذات الألوان $piece في مكانها بالفعل. أبقها في الأمام يمينًا، والمركز $front مواجه لك، وبدّل الزوايا الثلاث الأخرى دوريًا.';
  }

  @override
  String cueCornersNone(String front) {
    return 'لا توجد زاوية صفراء في مكانها بعد. نفّذ دورة واحدة والمركز $front مواجه لك؛ بعدها تصبح زاوية واحدة في مكانها.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'أدِر الزاوية $piece في الأمام يمينًا: كرر الحركة السفلية أزواجًا حتى يتجه أصفرها للأعلى. ستبدو الطبقات السفلى مبعثرة الآن؛ وتعود مع آخر زاوية!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'الزاوية ذات الألوان $piece تحتاج هذه المرة إلى أربع حركات. واصل: الأصفر يصعد دائمًا بعد حركتين أو أربع.';
  }

  @override
  String get cueTwistNext =>
      'أدر الطبقة العليا فقط لتجلب الزاوية الملتوية التالية إلى الأمام يمينًا. لا تدر المكعب كله الآن!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'اجمع الزاوية ذات الألوان $piece مع الحافة ذات الألوان $edge في الأعلى، ثم أدخل الزوج في الفراغ بين $a و$b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'الزاوية ذات الألوان $piece عالقة في مكانها مع الحافة الخطأ. أخرجها إلى الأعلى أولًا، ثم كوّن الزوج وأدخله.';
  }

  @override
  String cueOllSune(String front) {
    return 'والمركز $front مواجه لك، طبّق ⁦Sune⁩ لتوجيه الزوايا الصفراء للأعلى.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'لم تكفِ ⁦Sune⁩ واحدة هذه المرة. أدر الطبقة العليا وطبّق ⁦Sune⁩ مرة أخرى، والمركز $front مواجه لك.';
  }

  @override
  String cuePllCorners(String front) {
    return 'زاويتان تحتاجان إلى التبادل. أبقِ الزوج المتطابق (المصابيح) على اليسار، والمركز $front مواجه لك، وطبّق ⁦T-perm⁩.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'الزوايا جاهزة. أبقِ الحافة ذات الألوان $piece في الخلف وبدّل الحواف الثلاث الأخرى دوريًا باستخدام ⁦U-perm⁩.';
  }

  @override
  String get cuePllNoEdge =>
      'لا توجد حافة علوية تطابق مركزها بعد. طبّق ⁦U-perm⁩ مرة واحدة من أي جهة؛ بعدها تتطابق حافة واحدة.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'زاويتان علويتان متجاورتان تحتاجان إلى التبادل. أبقِ الزوج المتطابق على اليسار، واللون $front مواجه لك، وطبّق التبديل.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'الزاويتان المطلوب تبديلهما متقابلتان قطريًا. طبّق التبديل القطري واللون $front مواجه لك.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'أعد قطعة المركز $color الشاردة إلى مكانها بدورة المراكز الثلاثية: شريحة، الأعلى، شريحة، ثم أرجع كل شيء.';
  }

  @override
  String cueCenterBar(String color) {
    return 'شريط كامل من قطع المركز $color على الوجه الخطأ. ارفعه بالشريحة، وأدر الطبقة العليا، وأعده إلى مكانه.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'اجمع قطعتي الحافة ذات الألوان $piece: حاذهما، أدر الشريحة، أدخل حافة غير مقترنة بحركات اليد اليمنى، ثم أعد الشريحة.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'الحواف الأخيرة: اجمع الحافة ذات الألوان $piece بخوارزمية آخر حافتين، التي تحافظ على كل الحواف المكتملة.';
  }

  @override
  String cueParityOll(String front) {
    return 'تكافؤ OLL: حافة علوية واحدة مقلوبة، وهذا لا يحدث في 3×3. أبقِها في الأمام والمركز $front مواجه لك، ونفّذ إصلاح التكافؤ قبل أي OLL عادية.';
  }

  @override
  String get cueParityPll =>
      'تكافؤ PLL: حافتان علويتان متبادلتان، وهذا لا يحدث في 3×3. أبقِهما في الأمام والخلف، ونفّذ تبديل التكافؤ، ثم حاذِ الطبقة العليا.';

  @override
  String cueParityFive(String front) {
    return 'تكافؤ الحواف: الجناحان الخارجيان لحافة واحدة متبادلان، وهو التكافؤ الوحيد في 5×5. أبقِ تلك الحافة في الأمام والمركز $front مواجه لك، ونفّذ الإصلاح مرة واحدة.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'تكافؤ الأجنحة الداخلية: الجناحان الداخليان فقط للحافة العلوية مقلوبان. أبقِها في الأمام والمركز $front مواجه لك، وأدر الشرائح الثالثة فقط.';
  }

  @override
  String get wingRuleAllFour => 'الأجنحة الأربعة كلها مقلوبة';

  @override
  String get wingRuleAllFourFix => 'تكافؤ OLL بثلاث طبقات (⁦3Rw⁩)';

  @override
  String get wingRuleInnerTwo => 'الجناحان الداخليان فقط مقلوبان';

  @override
  String get wingRuleInnerTwoFix => 'تكافؤ الأجنحة الداخلية (⁦3R⁩)';

  @override
  String get onboardingSkip => 'تخطٍّ';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingStart => 'لنبدأ';

  @override
  String get onboardingWhatTitle => 'مكعبك، محلول في ثوانٍ.';

  @override
  String get onboardingWhatBody => 'حُلّ وتعلّم والعب بكل مكعب من 2×2 إلى 6×6.';

  @override
  String get onboardingScanTitle => 'وجّه، امسح، وانتهى!';

  @override
  String get onboardingScanBody => 'وجّه الكاميرا واتبع الحل ثلاثي الأبعاد.';

  @override
  String get onboardingLearnTitle => 'تعلّم في الأكاديمية';

  @override
  String get onboardingLearnBody => 'دروس قصيرة تأخذك من الصفر إلى مكعب محلول.';

  @override
  String get scanChoiceManualDesc => 'أدخل ألوان كل وجه، ملصقًا بعد ملصق.';

  @override
  String get scanChoiceManual => 'إدخال الألوان يدويًا';

  @override
  String get scanTryAgain => 'حاول مرة أخرى';

  @override
  String get scanEditManually => 'تصحيح الألوان يدويًا';

  @override
  String get crownExplain =>
      'الطبقة شريحة أفقية واحدة من المكعب: الطبقة الأولى هي الطبقة البيضاء في الأسفل، والثانية هي الطبقة الوسطى، والثالثة هي الطبقة الصفراء في الأعلى.';

  @override
  String get lessonObjectiveHeading => 'مهمتك';

  @override
  String get dirRowTop => 'الصف العلوي من الوجه الأمامي';

  @override
  String get dirRowBottom => 'الصف السفلي من الوجه الأمامي';

  @override
  String get dirColumnRight => 'العمود الأيمن من الوجه الأمامي';

  @override
  String get dirColumnLeft => 'العمود الأيسر من الوجه الأمامي';

  @override
  String get solveChoiceTitle => 'كيف تريد حلّه؟';

  @override
  String get solveChoiceFastDesc => 'أقصر حل، حركةً بحركة.';

  @override
  String get solveChoiceGuidedDesc => 'تعلّم طريقة الطبقات خطوة بخطوة.';

  @override
  String get guidedSolvedTitle => 'تم الحل!';

  @override
  String get guidedSolvedBody => 'اتبعت كل الخطوات وحللت المكعب.';

  @override
  String get solveAgain => 'حُلّ مرة أخرى';

  @override
  String get backToHome => 'العودة إلى الرئيسية';

  @override
  String get dailyStatTime => 'وقت اليوم';

  @override
  String get dailyStatBest => 'الرقم القياسي الشخصي';

  @override
  String get dailyStatStreak => 'السلسلة الحالية';

  @override
  String get dailyStatBestStreak => 'أفضل سلسلة';

  @override
  String get privacyPolicyTitle => 'سياسة الخصوصية';

  @override
  String get settingsPrivacyPolicyDesc =>
      'ما الذي يحفظه CubeMentor وما الذي تستخدمه الإعلانات.';

  @override
  String get privacyIntro =>
      'يعمل CubeMentor دون حساب ودون خوادم خاصة به. توضح هذه الصفحة ما يبقى على جهازك وما يستخدمه شريكنا الإعلاني.';

  @override
  String get privacyDataTitle => 'بياناتك تبقى على جهازك';

  @override
  String get privacyDataBody =>
      'تُحفظ لغتك وإعداداتك وتقدّمك في الدروس وأوقات الحل وسلسلتك اليومية على هذا الجهاز فقط. ليست لدينا خوادم، لذلك لا تصلنا أبدًا. حذف التطبيق يمحوها.';

  @override
  String get privacyCameraTitle => 'الكاميرا';

  @override
  String get privacyCameraBody =>
      'تُستخدم الكاميرا فقط أثناء مسح المكعب. تُحلَّل الصور على جهازك لقراءة ألوان الملصقات، ولا تُحفظ أي صورة أو فيديو ولا تُرسل إلى أي مكان.';

  @override
  String get privacyAdsTitle => 'الإعلانات';

  @override
  String get privacyAdsBody =>
      'يعرض التطبيق إعلانات من Google AdMob. قد تستخدم Google معرّفات الجهاز وبيانات التفاعل مع الإعلانات لعرض الإعلانات وقياسها، كما هو موضّح في سياسة خصوصية Google. حيث يفرض القانون ذلك، تُطلب موافقتك أولًا ويمكنك تغييرها من الإعدادات.';

  @override
  String get privacyContactTitle => 'تواصل معنا';

  @override
  String privacyContactBody(String email) {
    return 'لديك أسئلة عن الخصوصية؟ راسلنا على $email.';
  }

  @override
  String get scanTurnLeftShort => 'أدر لليسار';

  @override
  String get scanTurnRightShort => 'أدر لليمين';

  @override
  String get scanTurnDownShort => 'أدر للأسفل';

  @override
  String get scanTurnUpShort => 'أدر للأعلى';

  @override
  String get scanFlipCube => 'اقلب المكعب (180°)';

  @override
  String get scanPreviewBadge =>
      'معاينة · تُفحص الألوان النهائية بعد الأوجه الستة';

  @override
  String get scanRescanThisFace => 'أعد مسح هذا الوجه';

  @override
  String get scanStartOverTitle => 'البدء من جديد؟';

  @override
  String get scanStartOverBody =>
      'سيؤدي هذا إلى حذف الأوجه الستة الممسوحة. لإصلاح وجه واحد، أعد مسحه فقط.';

  @override
  String get scanZoomHint => 'اضغط على وجه لتكبيره وتصحيح ألوانه';

  @override
  String get scanFaceEditorDone => 'تم';

  @override
  String get scanReportInaccurate => 'الإبلاغ عن مسح غير دقيق';

  @override
  String get scanReportSaved =>
      'حُفظ المسح على هذا الجهاز للمساعدة في تحسين الماسح.';

  @override
  String get scanReportCopy => 'نسخ';

  @override
  String get scanReportCopied => 'نُسخت بيانات المسح';

  @override
  String get scanReportFailed => 'تعذّر حفظ المسح.';

  @override
  String get scanIssueInnerCenters =>
      'تبدو بعض ملصقات المراكز خاطئة: يحتاج كل لون إلى العدد نفسه من المراكز.';

  @override
  String get scanIssueEdges =>
      'تحقق من ملصقات الحواف الوامضة: ألوانها لا تتناسب.';

  @override
  String solveTitle(int size) {
    return 'حل $size×$size';
  }

  @override
  String get resetView => 'إعادة ضبط العرض';

  @override
  String get holdTitle => 'أمسك مكعبك هكذا';

  @override
  String get holdFlipBack =>
      'آخر وجه مسحته كان الوجه السفلي. أمِل الجزء العلوي نحوك مرة واحدة، ليعود أول وجه مسحته مواجهًا لك.';

  @override
  String get holdPromptScanned =>
      'أمسك المكعب كما مسحت الوجه الأول: ذلك الوجه مواجهًا لك، والوجه نفسه في الأعلى.';

  @override
  String get holdReady => 'جاهز، لنبدأ الحل';

  @override
  String get timerNewScramble => 'بعثرة جديدة';

  @override
  String get introDetailsToggle => 'كيف يعمل ذلك';

  @override
  String get glossaryDaisy =>
      'زهرة الأقحوان = المركز الأصفر وحوله الحواف البيضاء الأربع، مثل زهرة.';

  @override
  String get glossaryPetal =>
      'البتلة = واحدة من تلك الحواف البيضاء، وملصقها الأبيض للأعلى.';

  @override
  String get glossarySune =>
      '⁦Sune⁩ = اسم خوارزمية قصيرة من 7 حركات تدوّر الزوايا العلوية حتى يصبح الوجه العلوي أصفر بالكامل.';

  @override
  String get glossaryPerms =>
      '⁦T-perm⁩ و⁦Y-perm⁩ و⁦U-perm⁩ = خوارزميات تبدّل أماكن القطع العلوية؛ والحرف يلمّح إلى شكل التبديل.';

  @override
  String get glossaryHeadlights =>
      'المصابيح = ملصقان بنفس اللون متجاوران على جانب واحد من الطبقة العليا، مثل مصباحي السيارة.';

  @override
  String get glossaryParity =>
      'التكافؤ = حالة لا تحدث أبدًا في مكعب 3×3، مثل حافة واحدة مقلوبة. ليست خطأك: خوارزمية خاصة واحدة تصلحها.';

  @override
  String get glossaryOllPll =>
      '⁦OLL⁩ = اجعل الوجه العلوي أصفر بالكامل. ⁦PLL⁩ = ثم انقل القطع العلوية إلى أماكنها.';

  @override
  String get glossaryF2l =>
      '⁦F2L⁩ = أول طبقتين: تدخل كل زاوية بيضاء مع حافتها الوسطى معًا.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'الحركة $current من $total';
  }

  @override
  String get patternSuperflipSub => 'كل الحواف مقلوبة';

  @override
  String get settingsDailyReminder => 'تذكير يومي';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'تنبيه في الساعة $time إذا كان تحدي اليوم لا يزال مفتوحًا';
  }

  @override
  String reminderEnabled(String time) {
    return 'تم ضبط التذكير على الساعة $time كل يوم';
  }

  @override
  String get reminderPermissionDenied =>
      'الإشعارات محظورة. اسمح بها لتطبيق CubeMentor من إعدادات هاتفك لتلقي التذكير.';

  @override
  String get reminderChannelName => 'تذكير التحدي اليومي';

  @override
  String get reminderNotificationTitle => 'تحديك اليومي في انتظارك';

  @override
  String get reminderNotificationBody =>
      'خلط جديد جاهز. بضع دقائق تحافظ على سلسلتك!';

  @override
  String dailyReminderOffer(String time) {
    return 'هل تريد تذكيرًا في الساعة $time لتحدي الغد؟';
  }

  @override
  String get dailyReminderOfferAction => 'ذكّرني';

  @override
  String get privacyRemindersTitle => 'التذكيرات';

  @override
  String get privacyRemindersBody =>
      'التذكير اليومي متوقف ما لم تفعّله. يجدوله النظام على جهازك، ولا يُرسَل أي شيء إلينا أو إلى أي جهة أخرى. يمكنك إيقافه من الإعدادات في أي وقت.';

  @override
  String get privacyDiagnosticsTitle => 'تقارير الأعطال';

  @override
  String get privacyDiagnosticsBody =>
      'لا يحتوي التطبيق على خدمة خاصة به للإبلاغ عن الأعطال. إذا سمحت لهاتفك بمشاركة بيانات الاستخدام والتشخيص مع Google، فقد يتلقى Google Play تقارير الأعطال والأداء وفق سياسته الخاصة؛ ونحن لا نراها إلا كإحصاءات مجمّعة.';

  @override
  String get patternPlaySteps => 'تشغيل خطوة بخطوة';

  @override
  String get patternPreviewHint => 'اسحب لتدوير النمط ورؤيته من كل الجهات';

  @override
  String get scanPaintHint =>
      'اختر لونًا في الأسفل ثم انقر على الملصقات لتلوينها · اضغط مطولًا على وجه لتراه عن قرب';

  @override
  String get scanFaceEditorHint =>
      'انقر على ملصق لتلوينه · الشرائط حوله تُظهر الوجوه المجاورة';

  @override
  String get scanFriendlyRetry =>
      'لم تنجح النتيجة؟ لا بأس، جرّب المسح مرة أخرى';

  @override
  String get scanScanAgain => 'المسح مرة أخرى';

  @override
  String get solveSomethingWrong => 'هل حدث خطأ ما؟';

  @override
  String get solveRescanBody =>
      'بدأت ثم اختلط شيء ما؟ امسح المكعب من جديد الآن وستحصل على حل أقصر!';

  @override
  String get solveRescanNow => 'المسح من جديد الآن';

  @override
  String get solveKeepGoing => 'متابعة';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم الحل في $count حركة!',
      many: 'تم الحل في $count حركة!',
      few: 'تم الحل في $count حركات!',
      two: 'تم الحل في حركتين!',
      one: 'تم الحل في حركة واحدة!',
      zero: 'تم الحل في $count حركة!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اكتمل النمط في $count حركة!',
      many: 'اكتمل النمط في $count حركة!',
      few: 'اكتمل النمط في $count حركات!',
      two: 'اكتمل النمط في حركتين!',
      one: 'اكتمل النمط في حركة واحدة!',
      zero: 'اكتمل النمط في $count حركة!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody => 'رائع! أدر مكعبك واستمتع به من كل الجهات.';

  @override
  String get solvedCelebrationBody => 'أحسنت! كل وجه عاد بلون واحد.';

  @override
  String get celebrationContinue => 'رائع!';

  @override
  String get homePlay3d => 'العب بالأبعاد الثلاثية';

  @override
  String get infoMore => 'أخبرني المزيد';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'جارٍ فتح $count درس ونمط مجاني آخر…',
      many: 'جارٍ فتح $count درسًا ونمطًا مجانيًا آخر…',
      few: 'جارٍ فتح $count دروس وأنماط مجانية أخرى…',
      two: 'جارٍ فتح درسين أو نمطين مجانيين آخرين…',
      one: 'جارٍ فتح درس أو نمط مجاني آخر…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'الأعلى: $top · الأمام: $front';
  }

  @override
  String get chunkTopTurn => 'أدر الطبقة العليا';

  @override
  String get chunkCubeTurn => 'أدر المكعب كله';

  @override
  String get chunkRightTrigger => 'الخطّاف الأيمن';

  @override
  String get chunkLeftTrigger => 'الخطّاف الأيسر';

  @override
  String get chunkDownTrigger => 'لافّ الزوايا';

  @override
  String get chunkTuckIn => 'إدخال';

  @override
  String get chunkHalfTurn => 'دورة مزدوجة';

  @override
  String get chunkYellowCross => 'صانع الصليب';

  @override
  String get chunkSune => 'دوران السمكة';

  @override
  String get chunkEdgeSwap => 'مبدّل الحواف';

  @override
  String get chunkCornerCycle => 'دوّامة الزوايا';

  @override
  String get chunkEdgeRight => 'انزلاق يمينًا';

  @override
  String get chunkEdgeLeft => 'انزلاق يسارًا';

  @override
  String get chunkTPerm => 'مبدّل ⁦T⁩';

  @override
  String get chunkUPerm => 'دوّامة الحواف';

  @override
  String get chunkYPerm => 'القفزة القطرية';

  @override
  String get chunkCenterCycle => 'خلط المراكز';

  @override
  String get chunkCenterBar => 'انزلاق الشريط';

  @override
  String get chunkEdgePair => 'سحّاب الحواف';

  @override
  String get chunkEdgeLast => 'السحّاب الأخير';

  @override
  String get chunkParity => 'إصلاح الحافة المقلوبة';

  @override
  String get chunkPllParity => 'إصلاح تبديل الحواف';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index من $count';
  }

  @override
  String get capCubeTurn =>
      'أدر المكعب كله كما يشير السهم: تبقى الطبقات كما هي.';

  @override
  String get capTopTurn => 'أدر الطبقة العليا فقط لتجهيز الحركة التالية.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'أدر الطبقة العليا فقط حتى تصبح الحافة $piece فوق المركز $center مباشرة.';
  }

  @override
  String capCrossDrop(String center) {
    return 'أدر الجانب $center مرتين: تنزل الحافة بجوار المركز الأبيض.';
  }

  @override
  String capCrossLift(String piece) {
    return 'مكان خاطئ! أدر ذلك الجانب مرتين لرفع الحافة $piece إلى الأعلى.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'ارفع الحافة $piece إلى الأعلى: الجانب لأعلى، ثم الطبقة العليا، ثم الجانب لأسفل.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'الحافة $piece مقلوبة. أدر الوجه الأمامي مرة واحدة لإخراجها.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'أدر الطبقة العليا فقط حتى تصبح الحافة $piece في الأعلى يمينًا وملصقها الأبيض متجهًا يمينًا.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'أنزل الجانب الأيمن: تنتقل الحافة بجانب المركز $center.';
  }

  @override
  String get capCrossSideIn =>
      'أدر الوجه الأمامي مرة واحدة: تنزل الحافة والأبيض متجه لأسفل.';

  @override
  String get capCrossSideRestore =>
      'أرجع الجانب الأيمن إلى الأعلى لتعود القطع التي رتبتها إلى أماكنها.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'أدر الطبقة العليا فقط حتى تصبح الزاوية $piece فوق مكانها، بين $a و$b.';
  }

  @override
  String get capCornerTuck =>
      'أدخلها: الجانب الأيمن لأعلى، الطبقة العليا جانبًا، الجانب الأيمن لأسفل. يصبح الأبيض في الأسفل.';

  @override
  String get capCornerRepeat =>
      'الحركة نفسها مرة أخرى: كل مرة تلف الزاوية قليلًا. أبقِ المكان في الأمام يمينًا.';

  @override
  String capCornerPop(String piece) {
    return 'الزاوية $piece عالقة في مكانها. هذه الحركة الأولى تخرجها إلى الأعلى.';
  }

  @override
  String capCornerLast(String piece) {
    return 'الحركة الأخيرة: تدخل الزاوية $piece والأبيض إلى الأسفل!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'أدر الطبقة العليا فقط حتى يطابق اللون الأمامي للحافة $piece المركز $center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'الجزء 1: أبعد الحافة $piece وارفع زاوية المكان إلى الأعلى.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'الجزء 2: أعد الزاوية إلى الأسفل، فتنزل الحافة في المكان بين $a و$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'الحافة $piece عالقة في مكانها. أدخل أي حافة من الأعلى لدفعها إلى الخارج.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'الحافة $piece في الأعلى الآن: اضبطها وأدخلها كما فعلت من قبل.';
  }

  @override
  String get capYellowAimL =>
      'أدر الطبقة العليا فقط ليشير شكل ⁦L⁩ الأصفر إلى الخلف يسارًا.';

  @override
  String get capYellowAimLine =>
      'أدر الطبقة العليا فقط ليمتد الخط الأصفر من اليسار إلى اليمين.';

  @override
  String get capYellowDot =>
      'نقطة: المركز الأصفر فقط. جولة واحدة تحولها إلى ⁦L⁩.';

  @override
  String get capYellowL => 'شكل ⁦L⁩: هذه الجولة تحوله إلى خط.';

  @override
  String get capYellowLine => 'خط: جولة أخيرة واحدة ويكتمل الصليب الأصفر!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'أدر الطبقة العليا فقط حتى تتطابق حافتان، مثل الحافة $piece مع $center. تطابقت اثنتان، رائع!';
  }

  @override
  String get capEdgesSwap =>
      'الحافتان الخلفية واليمنى متطابقتان بالفعل: تبديل الحواف يبدّل الأمامية واليسرى.';

  @override
  String get capEdgesOpposite =>
      'تتطابق الحواف المتقابلة فقط. بدّل مرة واحدة من هنا، ثم ستتطابق حافتان متجاورتان.';

  @override
  String capCornersHome(String piece) {
    return 'الزاوية $piece في مكانها بالفعل. أبقها في الأمام يمينًا بينما تتحرك الثلاث الأخرى.';
  }

  @override
  String get capCornersNone =>
      'لا توجد زاوية صفراء في مكانها بعد. تدوير واحد من هنا يضع واحدة في مكانها.';

  @override
  String capTwist(String piece) {
    return 'الحركة السفلية مرتين: تلتف الزاوية $piece خطوة. كرر في أزواج حتى يصبح الأصفر في الأعلى.';
  }

  @override
  String get capTwistKeepGoing =>
      'استمر! الأسفل يبدو مبعثرًا الآن، وسيعود بنفسه مع الزاوية الأخيرة.';

  @override
  String get capTwistDone => 'الأصفر في الأعلى: انتهت هذه الزاوية!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'الحافة $piece في الأسفل لكن في المكان الخطأ. ارفعها إلى الأعلى، واضبطها فوق المركز $center ثم أنزلها.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'الحافة $piece في الأعلى لكن أبيضها متجه جانبًا. انقلها إلى الأعلى يمينًا، ثم الأيمن لأسفل، الأمامي، الأيمن لأعلى: تنزل بجانب المركز $center.';
  }

  @override
  String get stepCrossWrongSlot => 'حافة في المكان الخطأ';

  @override
  String get stepCrossFlipped => 'حافة مقلوبة في مكانها';

  @override
  String get stepCrossTopSide => 'الأبيض متجه جانبًا';

  @override
  String get stepCrossTopSideBody =>
      'حافة بيضاء في الأعلى ملصقها الأبيض متجه جانبًا ستنزل مقلوبة بالدوران المزدوج. بدلًا من ذلك، اجعل مركز لونها الآخر في الأمام وأدر الطبقة العليا حتى تصبح الحافة في الأعلى يمينًا والأبيض متجهًا يمينًا. ثم أنزل الجانب الأيمن، وأدر الوجه الأمامي مرة واحدة، وأرجع الجانب الأيمن إلى الأعلى.';

  @override
  String get stepCornersFacing => 'الأبيض مواجه لك';

  @override
  String get stepCornersStuck => 'زاوية عالقة في الأسفل';

  @override
  String get stepMiddleStuck => 'حافة عالقة في مكانها';

  @override
  String get stepYellowLine => 'حالة: خط';

  @override
  String get stepYellowL => 'حالة: شكل ⁦L⁩';

  @override
  String get stepYellowDot => 'حالة: نقطة';

  @override
  String get stepEdgesAdjacent => 'تتطابق حافتان متجاورتان';

  @override
  String get stepEdgesOpposite => 'تتطابق حافتان متقابلتان';

  @override
  String get stepCornersTwice => 'تدوير مرتين';

  @override
  String get stepCornersNoneHome => 'لا زاوية في مكانها بعد';

  @override
  String get stepTwistMore => 'زاوية تحتاج أربعًا';

  @override
  String get stepTwoSuneTwice => 'زاوية واحدة للأعلى، معكوسة';

  @override
  String get lessonChallengeTitle => 'تحدٍّ على مكعب حقيقي';

  @override
  String lessonChallenge(String stage) {
    return 'الآن اخلط مكعبك وحلّه حتى مرحلة «$stage» 5 مرات قبل الدرس التالي!';
  }

  @override
  String get lessonChallengeIntro =>
      'أمسك مكعبك وجرّب كل حركة من هذا الدرس 5 مرات حتى تحفظها يداك.';

  @override
  String get lessonChallengeScan => 'امسح مكعبي الحقيقي';

  @override
  String get lessonChallengeOnScreen => 'مكعب مخلوط على الشاشة';

  @override
  String get lessonShowWord => 'إظهار الكلمات الجديدة';

  @override
  String get introAlgorithmsHeading => 'خوارزميات هذا الدرس';

  @override
  String get lessonReplay => 'أعد الدرس';

  @override
  String get cubeSecretsTitle => 'أسرار المكعب';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سرّ مكتشف',
      many: '$count سرًّا مكتشفًا',
      few: '$count أسرار مكتشفة',
      two: 'سرّان مكتشفان',
      one: 'سرّ واحد مكتشف',
      zero: 'لم يُكتشف أي سرّ بعد',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'كل فيديو تشاهده حتى النهاية في CubeMentor يكشف سرًّا جديدًا للمكعب. كم سرًّا ستكتشف؟';

  @override
  String get cubeSecretsCompare =>
      'قارن مع أصدقائك — ربما اكتشفوا أسرارًا أكثر منك، ويمكنك أن تلقي نظرة على أسرارهم!';

  @override
  String cubeSecretsNumber(int number) {
    return 'السرّ #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'السرّ التالي: #$number';
  }

  @override
  String get cubeSecretsNextBody => 'هنا يختبئ سرّ جديد ينتظر أن يُكشف.';

  @override
  String cubeSecretsWatch(int number) {
    return 'شاهد فيديو لتكشف السرّ #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'انكشف سرّ جديد! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'رائع! بفضل المشاهدة كشفت للتو سرًّا جديدًا من أسرار المكعب!';

  @override
  String get cubeSecretsAwesome => 'رائع!';

  @override
  String get cubeSecretsNoVideo =>
      'لا يوجد فيديو متاح الآن. حاول مرة أخرى بعد قليل!';

  @override
  String get cubeSecretsAllFound =>
      'لقد اكتشفت كل الأسرار حتى الآن. واصل تدوير المكعب!';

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
    return '$count من $total';
  }

  @override
  String get coachMessyBottom =>
      'الطبقة السفلى تبدو مبعثرة — تابع، ستعود مرتبة وحدها!';

  @override
  String get coachYellowDone => 'اكتمل الوجه الأصفر!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'حل حقيقي $number من $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'ضع نجمة بعد كل حل حقيقي: $count/$total';
  }

  @override
  String get challengeAllDone => 'أنجزت الخمسة! أنت محترف مكعبات حقيقي!';

  @override
  String get holdFlipYellowTitle => 'اقلب الأصفر إلى الأعلى';

  @override
  String get holdFlipYellowBody =>
      'أدر المكعب كله حتى يصبح المركز الأصفر في الأعلى والأبيض في الأسفل. أبقه هكذا طوال الحل، تمامًا كما في الأكاديمية.';

  @override
  String get cubeSecretsDiscoveredTitle => 'الأسرار المكتشفة';

  @override
  String get stepTwoFlip => 'اقلب المكعب';

  @override
  String get stepTwoFlipBody =>
      'اكتمل جانبك الأبيض! اقلب المكعب: الأبيض في الأسفل والأصفر في الأعلى. الآن عُدّ الزوايا التي يتجه أصفرها للأعلى: لا شيء أو واحدة أو اثنتان. بعد ذلك تأتي حركة ممتعة واحدة تجعلها كلها صفراء.';

  @override
  String get stepCornersRight => 'الأبيض نحو اليمين';

  @override
  String get stepMiddleWrongSlot => 'حافة في المكان الخطأ';

  @override
  String get stepMiddleWrongSlotBody =>
      'قد تجلس حافة بلا أصفر في مكان حافة أخرى. أدخِل أي حافة من الأعلى هناك لتدفعها إلى الأعلى، ثم حاذِها وأدخلها في مكانها.';

  @override
  String get stepTwistThree => 'ثلاث زوايا ملتوية';

  @override
  String get stepTwistAll => 'الأربع ملتوية';

  @override
  String get stepF2lWhiteUp => 'الأبيض نحو الأعلى';

  @override
  String get stepF2lWhiteUpBody =>
      'الزاوية التي أبيضها للأعلى لا تدخل بعد. ارفع الموضع، أدر الطبقة العليا مرتين ثم أعِده: صار الأبيض جانبيًا وصارت الزاوية والحافة زوجًا. ثم أدخل الزوج.';

  @override
  String get stepF2lSplit => 'الزاوية والحافة متباعدتان';

  @override
  String get stepF2lSplitBody =>
      'إذا كانت الزاوية وحافتها متباعدتين في الأعلى، فاجمعهما قبل إدخالهما. استخدم الموضع الفارغ: ارفعه، أدر الأعلى لتقريب القطعتين ثم أعِده. حين تصبحان متجاورتين كزوج، أدخلهما.';

  @override
  String get stepF2lStuck => 'قطعة عالقة في موضع';

  @override
  String get stepF2lStuckBody =>
      'الزاوية أو الحافة العالقة في موضع، أو المقترنة بالقطعة الخطأ، يجب إخراجها أولًا. ارفعها إلى الأعلى بحركة إدخال قصيرة، ثم كوّن الزوج وأدخله كأي زوج.';

  @override
  String get stepOllNoneUp => 'لا زاوية صفراء للأعلى';

  @override
  String get stepOllNoneUpBody =>
      'لا تُظهر أي زاوية الأصفر في الأعلى؟ أدر الطبقة العليا حتى يتجه أصفر الزاوية الأمامية اليسرى إلى اليسار، ثم طبّق ⁦Sune⁩. عُدّ مجددًا واستعد لـ⁦Sune⁩ التالي: الزاوية الوحيدة ذات الأصفر للأعلى توضع في الأمام يسارًا.';

  @override
  String get stepOllTwoUp => 'زاويتان صفراوان للأعلى';

  @override
  String get stepOllTwoUpBody =>
      'زاويتان تُظهران الأصفر في الأعلى؟ أدر الطبقة العليا حتى يتجه أصفر الزاوية الأمامية اليسرى نحوك، ثم طبّق ⁦Sune⁩. عُدّ مجددًا وكرّر؛ ثلاث مرات على الأكثر.';

  @override
  String get stepPllDiagonal => 'لا مصابيح';

  @override
  String get stepPllDiagonalBody =>
      'عدم وجود مصابيح في أي جانب يعني أن زاويتين قطريتين يجب أن تتبادلا: نفّذ ⁦Y-perm⁩ من أي جهة. ثم افحص الحواف: إن لم تكتمل بعد، فأنهِها بـ⁦U-perm⁩.';

  @override
  String get stepPllUTwice => 'الحواف دارت بالعكس';

  @override
  String get stepPllNoEdge => 'لا حافة متطابقة';

  @override
  String get stepBigCenterBar => 'ابنِ مركزًا';

  @override
  String get stepBigCenterBarBody =>
      'اجمع قطعتي مركز متطابقتين في شريط، أدخله إلى وجهه بشريحة داخلية، أدر الأعلى ثم أعِد الشريحة. ابنِ مركزًا، ثم المقابل له، ثم الأربعة من حوله.';

  @override
  String get stepLastTwoCenters => 'آخر مركزين';

  @override
  String get stepLastTwoCentersBody =>
      'عندما يتبقى مركزان فقط، بادل بينهما أشرطة كاملة: ارفع شريطًا بشريحة داخلية، أدر الأعلى نصف دورة ثم أعِده. تبقى المراكز الأربعة الأخرى مكتملة.';

  @override
  String get stepEdgeFlipped => 'جناح مقلوب';

  @override
  String get stepEdgeFlippedBody =>
      'أحيانًا يكون الجناح المطابق مقلوبًا: ألوانه في الاتجاه الخطأ فلا يتصلان. اقلب تلك الحافة في مكانها أولًا بقالب الأجنحة، ثم اقرن كالمعتاد: شريحة، تبديل، شريحة للخلف.';

  @override
  String get stepParityCorners => 'زاويتان متبادلتان';

  @override
  String get stepParityCornersBody =>
      'تبدو زاويتان علويتان فقط متبادلتين ولا شيء غيرهما؟ هذا أيضًا تكافؤ ⁦PLL⁩. أمسكهما في الأمام، نفّذ إصلاح تبديل الحواف، أدر الأعلى لتنتقلا إلى اليمين، ثم أنهِ بـ⁦T-perm⁩.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'الحافة $piece في المكان الخطأ من الطبقة الوسطى. أدخِل أي حافة من الأعلى هناك لتدفعها للخارج، ثم حاذِها وأدخلها بين $a و$b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'لا زاوية صفراء متجهة للأعلى. أدر الطبقة العليا ليظهر أصفر الزاوية الأمامية اليسرى على اليسار، والمركز $front مواجه لك، وطبّق ⁦Sune⁩.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'زاويتان صفراوان متجهتان للأعلى. أدر الطبقة العليا ليتجه أصفر الزاوية الأمامية اليسرى نحوك، والمركز $front مواجه لك، وطبّق ⁦Sune⁩.';
  }

  @override
  String get cuePllEdgesAgain =>
      'دارت الحواف الثلاث في الاتجاه الخطأ. أبقِ الجانب المكتمل في الخلف وطبّق ⁦U-perm⁩ مرة أخرى.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'الجناح $piece مقلوب ولا يمكن قرنه بعد. اقلب الحافة في مكانها بقالب الأجنحة، ثم اقرنها: شريحة، تبديل، شريحة للخلف.';
  }

  @override
  String get cueParityCorners =>
      'تكافؤ ⁦PLL⁩ متنكّر: زاويتان فقط تبدوان متبادلتين. أبقِهما في الأمام، نفّذ إصلاح تبديل الحواف، ثم أنهِ بتدوير الأعلى و⁦T-perm⁩.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'الحافة $piece في المكان الخطأ. أدخل أي حافة من الأعلى لدفعها إلى الخارج.';
  }

  @override
  String get chunkEdgeFlip => 'قالب الأجنحة';

  @override
  String get holdPillHint => 'انقر لإعادة المكعب ثلاثي الأبعاد إلى هذا العرض';

  @override
  String get algorithmPractice => 'تدرّب على الخوارزمية';

  @override
  String get algorithmPracticeAgain => 'تدرّب مجددًا';

  @override
  String lessonExampleDone(int index) {
    return 'اكتمل المثال $index — عمل رائع!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'اكتمل التمرين $index — أحسنت!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'يُخرج الزاوية الأمامية اليمنى ثم يعيدها: نمط الحركات الأربع الذي تُبنى عليه معظم الخوارزميات.';

  @override
  String get algoPurposeRightTrigger =>
      'يُنزل الزاوية الموجودة فوق الخانة الأمامية اليمنى إلى الطبقة السفلية؛ كرّره حتى تستقر في مكانها الصحيح.';

  @override
  String get algoPurposeLeftTrigger =>
      'يُنزل الزاوية الموجودة فوق الخانة الأمامية اليسرى إلى الطبقة السفلية؛ كرّره حتى تستقر في مكانها الصحيح.';

  @override
  String get algoPurposeDownTrigger =>
      'يدير الزاوية العلوية الأمامية اليمنى في مكانها؛ كرّره حتى يتجه لونها الأصفر إلى الأعلى.';

  @override
  String get algoPurposeEdgeRight =>
      'يُدخل الحافة العلوية الأمامية في الخانة اليمنى من الطبقة الوسطى.';

  @override
  String get algoPurposeEdgeLeft =>
      'يُدخل الحافة العلوية الأمامية في الخانة اليسرى من الطبقة الوسطى.';

  @override
  String get algoPurposeYellowCross =>
      'يقلب الحواف العلوية ليحوّل النقطة أو شكل L أو الخط الأصفر إلى الصليب الأصفر.';

  @override
  String get algoPurposeSune =>
      'يدير ثلاث زوايا علوية دفعة واحدة ليُكمل الوجه الأصفر دون إفساد الطبقات السفلية.';

  @override
  String get algoPurposeEdgeSwap =>
      'يبدّل الحافتين العلويتين الأمامية واليسرى بينما يبقى باقي الصليب الأصفر في مكانه.';

  @override
  String get algoPurposeCornerCycle =>
      'ينقل ثلاث زوايا علوية في دائرة بينما تبقى الزاوية الأمامية اليمنى في مكانها.';

  @override
  String get algoPurposeTPerm =>
      'يبدّل زاويتين علويتين متجاورتين (وحافتين علويتين) دون إفساد الطبقات السفلية.';

  @override
  String get algoPurposeTPermTwo =>
      'يبدّل زاويتين علويتين متجاورتين دون إفساد الطبقة السفلية.';

  @override
  String get algoPurposeYPerm =>
      'يبدّل زاويتين علويتين متقابلتين قطريًا (وحافتين علويتين) دون إفساد الطبقات السفلية.';

  @override
  String get algoPurposeYPermTwo =>
      'يبدّل زاويتين علويتين متقابلتين قطريًا دون إفساد الطبقة السفلية.';

  @override
  String get algoPurposeUPerm =>
      'يدوّر ثلاث حواف علوية في دائرة بينما تبقى الزوايا الأربع في أماكنها.';

  @override
  String get algoPurposeCenterBar =>
      'يزلق شريطًا من قطع المركز من الأعلى إلى المركز الأمامي، ثم يعيد الشريحة إلى مكانها.';

  @override
  String get algoPurposeCenterCycle =>
      'يدوّر ثلاث قطع مركزية لإدخال القطعة الناقصة دون إفساد المراكز المكتملة.';

  @override
  String get algoPurposeEdgePair =>
      'يضم قطعتي حافة متطابقتين في حافة واحدة ويضعها جانبًا مع بقاء المراكز سليمة.';

  @override
  String get algoPurposeEdgeLast =>
      'يزاوج آخر حافتين في الوقت نفسه بينما تبقى المراكز محلولة.';

  @override
  String get algoPurposeEdgeFlip =>
      'يقلب الحافة الأمامية اليمنى في مكانها كي تتمكن قطعها من الاقتران.';

  @override
  String get algoPurposeOllParity =>
      'يقلب حافة علوية واحدة فقط، وهي حالة لا تحدث أبدًا في مكعب 3×3 (تكافؤ OLL).';

  @override
  String get algoPurposeFiveParity =>
      'يصلح آخر حافة في مكعب 5×5 لا تقترن، بتبديل قطعتيها الخارجيتين.';

  @override
  String get algoPurposePllParity =>
      'يبدّل الحافتين العلويتين الأمامية والخلفية، وهو تبديل مستحيل في مكعب 3×3 (تكافؤ PLL).';
}
