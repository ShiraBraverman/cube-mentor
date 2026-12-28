// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      '2×2 မှ 6×6 အထိ ကုဗတိုင်းကို စကင်ဖတ်၊ ဖြေရှင်းပြီး ကျွမ်းကျင်အောင် လေ့ကျင့်ပါ။';

  @override
  String get chooseCubeSize => 'သင့်ကုဗကို ရွေးပါ';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'အခြေခံ';

  @override
  String get cubeLevel3 => 'ဂန္ထဝင်';

  @override
  String get cubeLevel4 => 'အဆင့်မြင့်';

  @override
  String get cubeLevel5 => 'ကျွမ်းကျင်သူ';

  @override
  String get cubeLevel6 => 'ဆရာကြီး';

  @override
  String get carouselPrevious => 'ယခင်ကုဗ';

  @override
  String get carouselNext => 'နောက်ကုဗ';

  @override
  String get chooseMode => 'ဘာလုပ်ချင်ပါသလဲ။';

  @override
  String get modePlayground => '3D ကစားကွင်း';

  @override
  String get modePlaygroundDesc =>
      '3D တွင် အလွှာများကို လှည့်၊ ရောမွှေပြီး လှုပ်ရှားမှုများကို ပြန်ဖွင့်ပါ။';

  @override
  String get modeScanSolve => 'စကင်ဖတ်ပြီး ဖြေရှင်း';

  @override
  String get modeScanSolveDesc => 'ကင်မရာဖြင့် ကုဗကို စကင်ဖတ်ပြီး အဖြေရယူပါ။';

  @override
  String get modeAcademy => 'အကယ်ဒမီ';

  @override
  String get modeAcademyDesc =>
      'အပြန်အလှန် သင်ခန်းစာများဖြင့် တစ်ဆင့်ချင်း လေ့လာပါ။';

  @override
  String get language => 'ဘာသာစကား';

  @override
  String get languageSearch => 'ဘာသာစကား ရှာရန်';

  @override
  String get languageNoResults => 'ရှာဖွေမှုနှင့် ကိုက်ညီသော ဘာသာစကား မရှိပါ။';

  @override
  String playgroundTitle(int size) {
    return '$size×$size ကစားကွင်း';
  }

  @override
  String get scramble => 'ရောမွှေ';

  @override
  String get reset => 'ပြန်စ';

  @override
  String get undo => 'နောက်ပြန်';

  @override
  String get speed => 'အမြန်နှုန်း';

  @override
  String get xray => 'ဖောက်မြင်: ကုဗကို ဖောက်ကြည့်ပါ';

  @override
  String get prime => 'ပြောင်းပြန်';

  @override
  String get wide => 'အလွှာနှစ်ထပ်';

  @override
  String layer(int index) {
    return 'အလွှာ $index';
  }

  @override
  String get cubeRotations => 'ကုဗတစ်ခုလုံး လှည့်ခြင်း';

  @override
  String get play => 'ဖွင့်';

  @override
  String get pause => 'ခဏရပ်';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'လှုပ်ရှားမှု $count ကြိမ်',
      zero: 'လှုပ်ရှားမှု မရှိ',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'ဖြေရှင်းပြီး';

  @override
  String get scrambled => 'ရောမွှေထား';

  @override
  String get orbitHint =>
      'လှည့်ရန် အတန်းကို ဆွဲပါ · မြင်ကွင်းလှည့်ရန် နောက်ခံကို ဆွဲပါ';

  @override
  String get notationPad => 'လှည့်ခလုတ်များ';

  @override
  String get solve => 'ဖြေရှင်း';

  @override
  String get solving => 'ဖြေရှင်းနေသည်…';

  @override
  String get solveFast => 'အမြန်ဖြေရှင်း';

  @override
  String get solveLearn => 'တစ်ဆင့်ချင်း လေ့လာ';

  @override
  String get solveModeGuided => 'လမ်းညွှန်ဖြင့် (အလွှာ ၃ ခု)';

  @override
  String get solveModeFast => 'အမြန် (အကောင်းဆုံး)';

  @override
  String solveUnavailable(int size) {
    return '$size×$size ဖြေရှင်းစနစ်ကို နောက်ထပ် အပ်ဒိတ်တွင် ထည့်ပေးပါမည်။';
  }

  @override
  String get solveAlreadySolved => 'ကုဗကို ဖြေရှင်းပြီးသားဖြစ်သည်။';

  @override
  String solveFailed(String reason) {
    return 'ဤကုဗကို ဖြေရှင်း၍ မရပါ ($reason)။';
  }

  @override
  String get solveEngineMissing => 'ဤစက်တွင် ဖြေရှင်းစနစ် မရနိုင်ပါ။';

  @override
  String get solveComplete => 'ဖြေရှင်းပြီးပါပြီ။ တော်လိုက်တာ။';

  @override
  String solveSummary(int count) {
    return 'လှုပ်ရှားမှု $count ကြိမ်';
  }

  @override
  String get nextMove => 'နောက်လှုပ်ရှားမှု';

  @override
  String get previousMove => 'ယခင်လှုပ်ရှားမှု';

  @override
  String get halfTurnHalfway =>
      'ကောင်းတယ်၊ တစ်ဝက်ရောက်ပြီ။ နှစ်ဆလှည့် (180°) ဖြစ်ရန် နောက်တစ်ကြိမ် လှည့်ပါ။';

  @override
  String get wideTurnInner =>
      'အရမ်းကောင်းတယ်။ အလွှာနှစ်ထပ်လှည့်ခြင်း ပြီးစေရန် ကပ်လျက်ရှိ အတွင်းအလွှာကို ပွတ်ဆွဲပါ။';

  @override
  String get wideTurnOuter =>
      'အရမ်းကောင်းတယ်။ အလွှာနှစ်ထပ်လှည့်ခြင်း ပြီးစေရန် ဘေးရှိ အပြင်အလွှာကို ပွတ်ဆွဲပါ။';

  @override
  String get wideTurnMore =>
      'အရမ်းကောင်းတယ်။ အလွှာနှစ်ထပ်လှည့်ခြင်း ပြီးစေရန် မြှားအတိုင်း အလွှာများကို တစ်ခုချင်း ဆက်ပွတ်ဆွဲပါ။';

  @override
  String get guideSwipeHint =>
      'မြှားပြထားသော အလွှာကို မြှားညွှန်ရာဘက် ပွတ်ဆွဲပါ၊ သို့မဟုတ် ရှေ့သို့ ကို နှိပ်ပါ။';

  @override
  String get guideRotateHint =>
      'မြှားပြသည့်အတိုင်း ကုဗတစ်ခုလုံးကို လှည့်ပါ- ရှေ့သို့ ကို နှိပ်ပါ။';

  @override
  String get guideWrongMove =>
      'ထိုလှည့်ကွက် မဟုတ်ပါ၊ ဘာမှ မပျက်ပါ! အရောင်တောက်ထားသော မြှားအတိုင်း လုပ်ပါ။';

  @override
  String get guideExit => 'လမ်းညွှန်မှ ထွက်ရန်';

  @override
  String get colorWhite => 'အဖြူ';

  @override
  String get colorYellow => 'အဝါ';

  @override
  String get colorGreen => 'အစိမ်း';

  @override
  String get colorBlue => 'အပြာ';

  @override
  String get colorRed => 'အနီ';

  @override
  String get colorOrange => 'လိမ္မော်';

  @override
  String get phaseOptimal2x2 => 'အကောင်းဆုံး အဖြေ';

  @override
  String get phaseKociemba1 => 'အဆင့် ၁ · အပိုင်းများ၏ ဦးတည်ရာ ညှိ';

  @override
  String get phaseKociemba2 => 'အဆင့် ၂ · ကုဗကို အပြီးသတ်';

  @override
  String get phaseLblCross => 'အဖြူ ကြက်ခြေ';

  @override
  String get phaseLblCorners => 'ပထမအလွှာ၏ ထောင့်များ';

  @override
  String get phaseLblMiddle => 'အလယ်အလွှာ၏ အနားများ';

  @override
  String get phaseLblYellowCross => 'အဝါ ကြက်ခြေ';

  @override
  String get phaseLblYellowEdges => 'အဝါကြက်ခြေ၏ အနားများကို ညှိ';

  @override
  String get phaseLblYellowCorners => 'အဝါထောင့်များကို နေရာချ';

  @override
  String get phaseLblYellowCornersOrient => 'အဝါထောင့်များကို လှည့်ညှိ';

  @override
  String get crownFirst => 'ပထမ အလွှာ';

  @override
  String get crownSecond => 'ဒုတိယ အလွှာ';

  @override
  String get crownThird => 'တတိယ အလွှာ';

  @override
  String get crownFirstGoal => 'အဖြူမျက်နှာနှင့် ပထမအလွှာ';

  @override
  String get crownSecondGoal => 'အလယ်အလွှာ';

  @override
  String get crownThirdGoal => 'အဝါမျက်နှာနှင့် နောက်ဆုံးအလွှာ';

  @override
  String get subStepGoal11 =>
      'အဖြူအနားတိုင်းသည် ဘေးရှိ အလယ်အရောင်နှင့်ပါ ကိုက်ညီသော အဖြူကြက်ခြေကို ဖွဲ့ပါ။';

  @override
  String get subStepGoal12 =>
      'အဖြူထောင့် ၄ ခုကို ကိုက်ညီသောနေရာများထဲ ထည့်ပြီး အဖြူမျက်နှာနှင့် ပထမအလွှာတစ်ခုလုံးကို ပြီးအောင်လုပ်ပါ။';

  @override
  String get subStepGoal21 =>
      'ပထမအလွှာကို မပျက်စေဘဲ အလယ်အလွှာ၏ အနား ၄ ခုကို ထည့်ပါ။';

  @override
  String get subStepGoal31 => 'နောက်ဆုံးအလွှာတွင် အဝါကြက်ခြေ ဖွဲ့ပါ။';

  @override
  String get subStepGoal32 =>
      'အနားတစ်ခုစီသည် ဘေးအလယ်နှင့် ကိုက်ညီသည်အထိ အဝါကြက်ခြေ၏ အနားများကို နေရာလဲပါ။';

  @override
  String get subStepGoal33 =>
      'အဝါထောင့် ၄ ခုကို လှည့်နေသေးလျှင်ပင် ၎င်းတို့၏ မှန်ကန်သောနေရာသို့ ရွှေ့ပါ။';

  @override
  String get subStepGoal34 =>
      'စတစ်ကာတိုင်း ကိုက်ညီပြီး ကုဗ ဖြေရှင်းပြီးသည်အထိ အဝါထောင့်တစ်ခုစီကို နေရာတွင်ပင် လှည့်ပါ။';

  @override
  String get explainOptimal2x2 =>
      '2×2 အနေအထားအားလုံးကို ရှာဖွေ၍ တွေ့ရှိသော အတိုဆုံး အဖြေ။';

  @override
  String get explainKociemba1 =>
      'အပိုင်းတိုင်း၏ ဦးတည်ရာကို ညှိပြီး အလယ်အလွှာ အနားများကို အလယ်အလွှာထဲ စုပါ။';

  @override
  String get explainKociemba2 =>
      'ထိုဦးတည်ရာကို ထိန်းထားသော U၊ D နှင့် တစ်ဝက်လှည့်ခြင်းများဖြင့်သာ အပြီးသတ်ပါ။';

  @override
  String get explainLblOrient =>
      'အဖြူအလယ် အောက်ဘက်သို့ မျက်နှာမူစေရန် ကုဗတစ်ခုလုံးကို လှည့်ပါ။';

  @override
  String explainLblCrossEdge(String piece) {
    return '$piece အနားကို ဘေးအရောင် ကိုက်ညီအောင် အဖြူအလယ်ဘေးသို့ ချပါ။';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Daisy: $piece အနားကို အဖြူ အပေါ်မူ၍ အဝါအလယ်ပတ်လည် အပေါ်သို့ တင်ပြီး ပွင့်ဖတ်တစ်ခု ဖြစ်စေပါ။';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return '$piece ပွင့်ဖတ်သည် ၎င်း၏ ဘေးအရောင်နှင့် တူသော အလယ်အပေါ်တည့်တည့် ရောက်သည်အထိ အပေါ်အလွှာကို လှည့်ပါ။';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return '$piece အနားကို အဖြူအလယ်ပေါ် ချရန် ထိုမျက်နှာကို နှစ်ကြိမ် (180°) လှည့်ပါ- အဖြူ ကြက်ခြေ၏ လက်တံတစ်ခု ထပ်ရပါပြီ။';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return '$piece ထောင့်သည် မှားသောနေရာတွင် ပိတ်မိနေသည်။ R U R\' U\' ဖြင့် အပေါ်သို့ ထုတ်ပါ။';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return '$piece ထောင့်သည် ၎င်း၏နေရာ အပေါ်တည့်တည့် ရောက်သည်အထိ အပေါ်အလွှာကို လှည့်ပါ။';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return '$piece ထောင့် နေရာကျသည်အထိ R U R\' U\' ကို ထပ်လုပ်ပါ။';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return '$piece အနားသည် အလယ်အလွှာတွင် ရှိသော်လည်း မှားနေသည်။ အပေါ်သို့ ထုတ်ပါ။';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return '$piece အနား၏ ဘေးအရောင်သည် ၎င်း၏အလယ်နှင့် ကိုက်ညီစေရန် အပေါ်အလွှာကို လှည့်ပါ။';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return '$piece အနားကို ညာဘက်သို့ ထည့်ပါ- U R U\' R\' U\' F\' U F။';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return '$piece အနားကို ဘယ်ဘက်သို့ ထည့်ပါ- U\' L\' U L U F U\' F\'။';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'နောက်ဖော်မြူလာအတွက် အဝါပုံသဏ္ဌာန်ကို နေရာချရန် အပေါ်အလွှာကို လှည့်ပါ။';

  @override
  String get explainLblYellowCrossAlg =>
      'F R U R\' U\' F\' ဖြင့် အဝါကြက်ခြေကို ဖွဲ့ပါ။';

  @override
  String get explainLblYellowEdgesAlign =>
      'အဝါအနားများကို ၎င်းတို့၏ အလယ်များနှင့် တန်းစီရန် အပေါ်အလွှာကို လှည့်ပါ။';

  @override
  String get explainLblYellowEdgesAlg =>
      'R U R\' U R U2 R\' U ဖြင့် အဝါအနားများကို နေရာလဲပါ။';

  @override
  String get explainLblYellowCornersAlg =>
      'U R U\' L\' U R\' U\' L ဖြင့် အဝါထောင့်များကို ၎င်းတို့နေရာသို့ လည်ပတ်ရွှေ့ပါ။';

  @override
  String get explainLblNextCorner =>
      'မဖြေရှင်းရသေးသော နောက်အဝါထောင့်ကို ရှေ့ညာသို့ ယူလာရန် အပေါ်အလွှာကို လှည့်ပါ။';

  @override
  String get explainLblCornerTwist =>
      'အဝါ အပေါ်သို့ မျက်နှာမူသည်အထိ R\' D\' R D ကို ထပ်လုပ်ပါ။ အောက်အလွှာသည် နောက်ဆုံးတွင် အလိုလို ပြန်ကောင်းသွားမည်။';

  @override
  String get explainLblFinalAlign =>
      'ကုဗကို အပြီးသတ်ရန် အပေါ်အလွှာကို လှည့်ပါ။';

  @override
  String scanTitle(int size) {
    return '$size×$size စကင်ဖတ်';
  }

  @override
  String get scanManualInput => 'အရောင်များကို လက်ဖြင့် ထည့်ပါ';

  @override
  String get scanUseCamera => 'ကင်မရာဖြင့် စကင်ဖတ်ပါ';

  @override
  String scanFaceProgress(int current, int total) {
    return 'မျက်နှာ $current / $total';
  }

  @override
  String get faceUp => 'အပေါ်မျက်နှာ';

  @override
  String get faceRight => 'ညာမျက်နှာ';

  @override
  String get faceFront => 'ရှေ့မျက်နှာ';

  @override
  String get faceDown => 'အောက်မျက်နှာ';

  @override
  String get faceLeft => 'ဘယ်မျက်နှာ';

  @override
  String get faceBack => 'နောက်မျက်နှာ';

  @override
  String get scanHintFront =>
      'မည်သည့်မျက်နှာမဆို သင့်ဘက်သို့ မူ၍ ကုဗကို ကိုင်ပါ။ ၎င်းသည် ရှေ့မျက်နှာဖြစ်သည်- စကင်ဖတ်နေစဉ် အပေါ်မျက်နှာကို မပြောင်းပါနှင့်။';

  @override
  String get scanHintRight =>
      'ရှေ့မျက်နှာမှစ၍ ညာမျက်နှာ သင့်ဘက်လှည့်လာစေရန် ကုဗတစ်ခုလုံးကို ဘယ်ဘက်သို့ တစ်ကြိမ် လှည့်ပါ။';

  @override
  String get scanHintBack =>
      'ရှေ့မျက်နှာမှစ၍ ကုဗတစ်ခုလုံးကို ဘယ်ဘက်သို့ နှစ်ကြိမ် လှည့်ပါ။';

  @override
  String get scanHintLeft =>
      'ရှေ့မျက်နှာမှစ၍ ကုဗတစ်ခုလုံးကို ညာဘက်သို့ တစ်ကြိမ် လှည့်ပါ။';

  @override
  String get scanHintUp =>
      'ရှေ့မျက်နှာမှစ၍ အပေါ်မျက်နှာ ကင်မရာဘက် မူလာစေရန် သင့်ဘက်သို့ ငဲ့ပါ။';

  @override
  String get scanHintDown =>
      'ရှေ့မျက်နှာမှစ၍ အောက်မျက်နှာ ကင်မရာဘက် မူလာစေရန် သင့်ဘက်သို့ ငဲ့ပါ။';

  @override
  String get scanAlignHint =>
      'မျက်နှာတစ်ခုလုံးကို ပြပါ၊ အလိုအလျောက် ရိုက်ပါမည်';

  @override
  String get scanCapture => 'မျက်နှာကို ရိုက်ယူ';

  @override
  String get scanGlareTip =>
      'အလင်းပြန်မှု တွေ့ရသည်- ကုဗကို အနည်းငယ် စောင်းပါ၊ သို့မဟုတ် အပေါ်မီးကို ဖုန်းဖြင့် ကွယ်ပါ။';

  @override
  String get scanDimTip =>
      'မှောင်လွန်းသည်- ပိုလင်းသောနေရာသို့ ရွှေ့ပါ၊ သို့မဟုတ် ဓာတ်မီး ဖွင့်ပါ။';

  @override
  String get scanTorch => 'ဓာတ်မီး';

  @override
  String get scanGuideLabel =>
      'စကင်ဖတ်လမ်းညွှန်- စကင်ဖတ်ပြီးသော မျက်နှာများကို အရောင်ဖြင့် ပြထားသည်။ ပြန်စကင်ဖတ်ရန် ၎င်းကို နှိပ်ပါ။';

  @override
  String get scanTapToRescan =>
      'ပြန်စကင်ဖတ်ရန် စကင်ဖတ်ပြီးသော မျက်နှာကို နှိပ်ပါ။';

  @override
  String get scanCameraMissing => 'ဤစက်တွင် ကင်မရာ မတွေ့ပါ။';

  @override
  String get scanCameraDenied =>
      'ကင်မရာ အသုံးပြုခွင့်ကို ငြင်းထားသည်။ အရောင်များကို လက်ဖြင့် ထည့်နိုင်ပါသေးသည်။';

  @override
  String get scanCameraFailed => 'ကင်မရာ စတင်၍ မရပါ။';

  @override
  String get scanAllGood => 'စတစ်ကာအားလုံး မှန်ပုံရသည်။';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'စတစ်ကာ $count ခု မှားပုံရသည်',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'တစ်ခုခု မကိုက်ညီပါ';

  @override
  String scanIssueColors(int count) {
    return 'အရောင်တစ်ခုစီသည် $count ကြိမ် အတိအကျ ပါရမည်။';
  }

  @override
  String get scanIssueCenters => 'အလယ်နှစ်ခု အရောင်တူနေသည်။';

  @override
  String get scanIssuePieces =>
      'မှိတ်တုတ်မှိတ်တုတ် စတစ်ကာများကို စစ်ပါ- အရောင်များ မကိုက်ညီပါ။';

  @override
  String get scanIssueTwist =>
      'မှိတ်တုတ်မှိတ်တုတ် စတစ်ကာများကို စစ်ပါ- ထောင့်တစ်ခု လှည့်နေပုံရသည်။';

  @override
  String get scanIssueFlip =>
      'မှိတ်တုတ်မှိတ်တုတ် စတစ်ကာများကို စစ်ပါ- အစွန်းတစ်ခု ပြောင်းပြန်ဖြစ်နေပုံရသည်။';

  @override
  String get scanIssueParity =>
      'မှိတ်တုတ်မှိတ်တုတ် စတစ်ကာများကို စစ်ပါ- အပိုင်းနှစ်ခု နေရာလဲနေပုံရသည်။';

  @override
  String get scanIssueUnavailable => 'ဤစက်တွင် အရောင်စစ်ဆေးခြင်း မရနိုင်ပါ။';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'စတစ်ကာ $count ခုကို ဖတ်ရခက်ခဲ့သည်- အမြန် တစ်ချက်ကြည့်ပေးပါ။',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'အရောင်ပြောင်းရန် စတစ်ကာကို နှိပ်ပါ · အရောင်စာရင်းအတွက် ဖိထားပါ';

  @override
  String get scanRescanFace => 'မျက်နှာတစ်ခု ပြန်စကင်ဖတ်';

  @override
  String get scanCancelRescan => 'အရောင်များသို့ ပြန်သွား';

  @override
  String get scanPaletteTitle => 'အရောင်ရွေးပါ';

  @override
  String get scanOpen3d => '3D တွင် ဖွင့်';

  @override
  String get scanRestart => 'အစမှ ပြန်စ';

  @override
  String get modeTimer => 'အမြန်ဖြေ အချိန်တိုင်းကိရိယာ';

  @override
  String get modeTimerDesc =>
      'ရောမွှေမှုများ၊ စစ်ဆေးချိန်၊ ပျမ်းမျှနှင့် ကိုယ်ပိုင်အကောင်းဆုံးများ။';

  @override
  String get modeDaily => 'နေ့စဉ် စိန်ခေါ်မှု';

  @override
  String get modeDailyDesc =>
      'နေ့တိုင်း ရောမွှေမှုအသစ်။ ဆက်တိုက်ရက်ကို မပြတ်စေပါနှင့်။';

  @override
  String get modePatterns => 'ပုံစံ စာကြည့်တိုက်';

  @override
  String get modePatternsDesc =>
      'စစ်တုရင်ကွက်၊ superflip နှင့် အခြားများကို 3D တွင် ပြသည်။';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ဆက်တိုက် $count ရက်',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'အကယ်ဒမီ';

  @override
  String academyProgress(int done, int total) {
    return 'သင်ခန်းစာ $total ခုအနက် $done ခု ပြီးပြီ';
  }

  @override
  String get lessonAdvanced => 'အဆင့်မြင့်';

  @override
  String get lessonNext => 'ရှေ့သို့';

  @override
  String get lessonPrevious => 'နောက်သို့';

  @override
  String get lessonFinish => 'သင်ခန်းစာ အဆုံးသတ်';

  @override
  String get lessonComplete => 'သင်ခန်းစာ ပြီးပါပြီ။';

  @override
  String get lessonNextLesson => 'နောက်သင်ခန်းစာ';

  @override
  String get lessonBackToAcademy => 'အကယ်ဒမီသို့ ပြန်သွား';

  @override
  String get lessonTryIt =>
      'သင့်အလှည့်- မြှားပြသော အလွှာကို ပွတ်ဆွဲပါ၊ သို့မဟုတ် ရှေ့သို့ ကို နှိပ်ပါ။';

  @override
  String get lessonLookAround =>
      'ကုဗကို ဘက်ပေါင်းစုံမှ ကြည့်ရန် နောက်ခံကို ဆွဲပါ။';

  @override
  String holdPrompt(String top, String front) {
    return '$top အလယ်ကို အပေါ်တွင်၊ $front အလယ်ကို သင့်ဘက်သို့ မူ၍ ကုဗကို ကိုင်ပါ။';
  }

  @override
  String get trackBeginner => 'အစပြု 3×3: အလွှာလိုက်';

  @override
  String get trackCfop => 'CFOP မိတ်ဆက်';

  @override
  String get trackTwoByTwo => 'အစပြုသူများအတွက် 2×2';

  @override
  String get trackBigCubes => 'ကုဗကြီးများ- လျှော့ချနည်းနှင့် parity';

  @override
  String moveSentence(String layer, String direction) {
    return '$layerကို $direction လှည့်ပါ';
  }

  @override
  String get moveFaceR => 'ညာမျက်နှာ';

  @override
  String get moveFaceL => 'ဘယ်မျက်နှာ';

  @override
  String get moveFaceU => 'အပေါ်မျက်နှာ';

  @override
  String get moveFaceD => 'အောက်မျက်နှာ';

  @override
  String get moveFaceF => 'ရှေ့မျက်နှာ';

  @override
  String get moveFaceB => 'နောက်မျက်နှာ';

  @override
  String moveLayerInner(int depth, String face) {
    return '$faceမှ $depth ခုမြောက် အလွှာ';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face (အလွှာ $depth ထပ်)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return '$faceမှ အလွှာ $near–$far';
  }

  @override
  String get moveLayerMiddle => 'အလယ်အလွှာ';

  @override
  String get moveDirUp => 'အပေါ်သို့';

  @override
  String get moveDirDown => 'အောက်သို့';

  @override
  String get moveDirLeft => 'ဘယ်ဘက်သို့';

  @override
  String get moveDirRight => 'ညာဘက်သို့';

  @override
  String get moveDirClockwise => 'နာရီလက်တံအတိုင်း';

  @override
  String get moveDirCounter => 'နာရီလက်တံ ပြောင်းပြန်';

  @override
  String get moveDirBackClockwise => 'နောက်ဘက်မှကြည့်လျှင် နာရီလက်တံအတိုင်း';

  @override
  String get moveDirBackCounter => 'နောက်ဘက်မှကြည့်လျှင် နာရီလက်တံ ပြောင်းပြန်';

  @override
  String get moveDirHalf => 'တစ်ဝက်ပတ် (နှစ်ကြိမ်)';

  @override
  String get moveRotateX =>
      'ကုဗတစ်ခုလုံးကို ငဲ့ပါ- ရှေ့မျက်နှာ အပေါ်သို့ ရောက်သည်';

  @override
  String get moveRotateXPrime =>
      'ကုဗတစ်ခုလုံးကို ငဲ့ပါ- ရှေ့မျက်နှာ အောက်သို့ ရောက်သည်';

  @override
  String get moveRotateX2 =>
      'ကုဗတစ်ခုလုံးကို လှန်ပါ- ရှေ့မျက်နှာ နောက်သို့ ရောက်သည်';

  @override
  String get moveRotateY =>
      'ကုဗတစ်ခုလုံးကို လှည့်ပါ- ရှေ့မျက်နှာ ဘယ်သို့ ရောက်သည်';

  @override
  String get moveRotateYPrime =>
      'ကုဗတစ်ခုလုံးကို လှည့်ပါ- ရှေ့မျက်နှာ ညာသို့ ရောက်သည်';

  @override
  String get moveRotateY2 =>
      'ကုဗတစ်ခုလုံးကို တစ်ဝက်ပတ် လှည့်ပါ- နောက်မျက်နှာ ရှေ့သို့ ရောက်လာသည်';

  @override
  String get moveRotateZ =>
      'ကုဗတစ်ခုလုံးကို နာရီလက်တံအတိုင်း လှိမ့်ပါ- အပေါ်မျက်နှာ ညာသို့ ရောက်သည်';

  @override
  String get moveRotateZPrime =>
      'ကုဗတစ်ခုလုံးကို နာရီလက်တံ ပြောင်းပြန် လှိမ့်ပါ- အပေါ်မျက်နှာ ဘယ်သို့ ရောက်သည်';

  @override
  String get moveRotateZ2 =>
      'ကုဗတစ်ခုလုံးကို ဇောက်ထိုး လှန်ပါ- အပေါ်မျက်နှာ အောက်သို့ ရောက်သည်';

  @override
  String get phaseReductionCenters => 'အလယ်များ';

  @override
  String get phaseReductionEdges => 'အနားများကို တွဲ';

  @override
  String get phaseReductionEdgeParity => 'အနား parity';

  @override
  String get phaseReductionOllParity => 'OLL parity';

  @override
  String get phaseReductionPllParity => 'PLL parity';

  @override
  String get explainReductionCenterBlock =>
      'အလယ်အပိုင်း အများအပြားကို တစ်ပြိုင်နက် နေရာပြန်ပို့သော အတွင်းအလွှာ လှည့်ခြင်းများ။';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'ပြီးသားအလယ်များကို မထိဘဲ 3-cycle ဖြင့် $piece အလယ်အပိုင်းကို ၎င်း၏မျက်နှာသို့ ပို့ပါ။';
  }

  @override
  String get explainReductionParityCenters =>
      'parity လှည့်ခြင်းကြောင့် ရွေ့သွားသော အလယ်များကို ပြန်ဖွဲ့ပါ။';

  @override
  String explainReductionEdgeCycle(String piece) {
    return '$piece အနားအပိုင်းများကို 3-cycle ဖြင့် ပေါင်းပါ- အလယ်များ မပျက်ပါ။';
  }

  @override
  String get explainReductionEdgeParity =>
      'နောက်ဆုံးအနားများကို 3-cycle သက်သက်ဖြင့် တွဲ၍မရပါ (အနား parity)။ အတွင်းအလွှာ လှည့်ခြင်း တစ်ကြိမ်က ပြင်ပေးသည်။';

  @override
  String get explainReductionOllParity =>
      'OLL parity- အနားတစ်ခု ပြောင်းပြန်ဖြစ်နေသည်၊ 3×3 တွင် မဖြစ်နိုင်ပါ။ ဤဖော်မြူလာက ပြန်လှန်ပေးသည်။';

  @override
  String get explainReductionPllParity =>
      'PLL parity- အနားနှစ်ခု နေရာလဲနေသည်၊ 3×3 တွင် မဖြစ်နိုင်ပါ။ ဤဖော်မြူလာက ပြန်လဲပေးသည်။';

  @override
  String get patternsTitle => 'ပုံစံ စာကြည့်တိုက်';

  @override
  String get patternsHint =>
      'ကြည့်ရန် ပုံစံတစ်ခုကို နှိပ်ပြီး သင့်ကုဗပေါ်တွင် လိုက်လုပ်ပါ။';

  @override
  String get patternCheckerboard => 'စစ်တုရင်ကွက်';

  @override
  String get patternCubeInCube => 'ကုဗထဲက ကုဗ';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'အစက်များ';

  @override
  String get patternCross => 'ကြက်ခြေ';

  @override
  String get patternPython => 'စပါးကြီးမြွေ';

  @override
  String get phasePattern => 'ပုံစံ ဖန်တီး';

  @override
  String get explainPatternStep =>
      'လှုပ်ရှားမှုတိုင်းကို သင့်ကုဗပေါ်တွင် လိုက်လုပ်ပါ။ ပုံမှန်ပြန်ဖြစ်ရန် ဖြေရှင်း ကို နှိပ်ပါ။';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'အမြန်ဖြေ အချိန်တိုင်းကိရိယာ';

  @override
  String get timerHoldToStart => 'ဖိထားပြီး စတင်ရန် လွှတ်ပါ';

  @override
  String get timerReleaseToStart => 'စတင်ရန် လွှတ်ပါ';

  @override
  String get timerTapToStop => 'ရပ်ရန် မည်သည့်နေရာမဆို နှိပ်ပါ';

  @override
  String get timerInspectionToggle => '၁၅ စက္ကန့် စစ်ဆေးချိန်';

  @override
  String get timerLoadingScramble => 'ရောမွှေမှု ဖန်တီးနေသည်…';

  @override
  String get timerPb => 'အကောင်းဆုံး';

  @override
  String get timerSolves => 'ဖြေရှင်းမှုများ';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'ဖျက်';

  @override
  String get timerHistory => 'မှတ်တမ်း';

  @override
  String get timerNoSolves =>
      'ဖြေရှင်းမှု မရှိသေးပါ။ ကုဗကို ရောမွှေပြီး စလိုက်ပါ။';

  @override
  String get timerNewPb => 'ကိုယ်ပိုင် စံချိန်သစ်။';

  @override
  String get timerClearHistory => 'မှတ်တမ်း ရှင်းလင်း';

  @override
  String get timerScrambleHint =>
      'အဖြူကို အပေါ်၊ အစိမ်းကို ရှေ့တွင်ထား၍ ရောမွှေပါ-';

  @override
  String get dailyTitle => 'နေ့စဉ် စိန်ခေါ်မှု';

  @override
  String dailyFor(String date) {
    return '$date အတွက် စိန်ခေါ်မှု';
  }

  @override
  String dailyBestStreak(int count) {
    return 'အကောင်းဆုံး ဆက်တိုက်ရက်- $count';
  }

  @override
  String get dailyDone => 'ဒီနေ့အတွက် ပြီးပါပြီ။ မနက်ဖြန် ပြန်လာခဲ့ပါ။';

  @override
  String get dailyNotDone =>
      'ဆက်တိုက်ရက် မပြတ်စေရန် ဒီနေ့ ရောမွှေမှုကို ဖြေရှင်းပါ။';

  @override
  String get dailySolveVirtual => '3D ကုဗပေါ်တွင် ဖြေရှင်း';

  @override
  String get dailyTimeIt => 'သင့်ကုဗပေါ်တွင် အချိန်တိုင်း';

  @override
  String get dailyHint => 'အရိပ်အမြွက်';

  @override
  String dailyHintText(String moves) {
    return 'အဖြူကြက်ခြေဖြင့် စပါ- $moves';
  }

  @override
  String get dailyHintFailed => 'ယခု အရိပ်အမြွက် မရနိုင်ပါ။';

  @override
  String get lessonBasics => 'ကုဗနှင့် မိတ်ဆက်';

  @override
  String get lessonBasicsDesc =>
      'အပိုင်းများ၊ မျက်နှာများနှင့် လှုပ်ရှားမှု အမည်များ။';

  @override
  String get stepBasicsPieces => 'အပိုင်း သုံးမျိုး';

  @override
  String get stepBasicsPiecesBody =>
      'အလယ်များသည် ဘယ်တော့မှ မရွေ့ဘဲ မျက်နှာတစ်ခုစီ၏ အရောင်ကို သတ်မှတ်သည်။ အနားများတွင် အရောင်နှစ်ရောင်၊ ထောင့်များတွင် သုံးရောင် ရှိသည်။ ဖြေရှင်းခြင်းဆိုသည်မှာ အနားနှင့် ထောင့်တိုင်းကို ကိုက်ညီသော အလယ်များဘေးသို့ ရွှေ့ခြင်းဖြစ်သည်။';

  @override
  String get stepBasicsFaces => 'မျက်နှာ အက္ခရာ ခြောက်လုံး';

  @override
  String get stepBasicsFacesBody =>
      'R၊ L၊ U၊ D၊ F နှင့် B တို့သည် ညာ၊ ဘယ်၊ အပေါ်၊ အောက်၊ ရှေ့နှင့် နောက် မျက်နှာများ ဖြစ်သည်။ အက္ခရာတစ်လုံးတည်းဆိုလျှင် ထိုမျက်နှာကို တည့်တည့်ကြည့်နေသကဲ့သို့ နာရီလက်တံအတိုင်း လေးပုံတစ်ပုံ လှည့်ခြင်းဖြစ်သည်။';

  @override
  String get stepBasicsPrime => 'ပြောင်းပြန်နှင့် နှစ်ဆလှည့်ခြင်း';

  @override
  String get stepBasicsPrimeBody =>
      'ပုဒ်ဖြတ်အမှတ် (R\') သည် အခြားဘက်၊ နာရီလက်တံ ပြောင်းပြန် လှည့်ခြင်းဖြစ်သည်။ 2 (U2) သည် တစ်ဝက်ပတ်- လေးပုံတစ်ပုံ နှစ်ကြိမ် ဖြစ်သည်။';

  @override
  String get stepCrossGoal => 'ပန်းတိုင်';

  @override
  String get stepCrossGoalBody =>
      'အဝါကို အပေါ်၊ အစိမ်းကို သင့်ဘက် ကိုင်ပါ။ ပထမ အဖြူအနား လေးခုကို အဖြူ အပေါ်မူ၍ အဝါအလယ်ပတ်လည် ပန်းပွင့်ဖတ်များကဲ့သို့ စုပါ။ ထို့နောက် တစ်ခုချင်းကို အဖြူအလယ်သို့ ချပြီး ဘေးအရောင်ကို ဘေးရှိအလယ်နှင့် ကိုက်ပါ။';

  @override
  String get stepCrossTop => 'အပေါ်ရှိ အနား';

  @override
  String get stepCrossTopBody =>
      'အဖြူ အပေါ်မူသော အပေါ်ရှိ အဖြူအနားသည် daisy ၏ ပွင့်ဖတ်ဖြစ်သည်။ ၎င်း၏ ဘေးအရောင်သည် အရောင်တူအလယ် အပေါ်တည့်တည့် ရောက်သည်အထိ အပေါ်အလွှာကို လှည့်ပြီး ထိုမျက်နှာကို နှစ်ကြိမ် (180°) လှည့်၍ အဖြူအလယ်ပေါ် ချပါ။';

  @override
  String get stepCrossMiddle => 'အလယ်ရှိ အနား';

  @override
  String get stepCrossMiddleBody =>
      'အလယ်အလွှာတွင် ညပ်နေသောအနားကို အရင်အပေါ်တင်ပါ- ၎င်း၏ဘေးကို မ၊ အပေါ်ကို ဖယ်၊ ဘေးကို ပြန်ချလျှင် ထားပြီးသားအပိုင်းများ မရွေ့ပါ။ ယခု ၎င်းသည် အပေါ်ရှိ ပွင့်ဖတ်ဖြစ်၍ ညှိပြီး မျက်နှာကို နှစ်ကြိမ်လှည့်ပါ။';

  @override
  String get stepCornersInsert => 'နေရာအပေါ်တည့်တည့်';

  @override
  String get stepCornersInsertBody =>
      'အဖြူထောင့်သည် ၎င်း၏ ဘေးအရောင်တူ အလယ်နှစ်ခုကြားရှိ နေရာ အပေါ်တည့်တည့် ရောက်သည်အထိ အပေါ်အလွှာကို လှည့်ပါ။ ဤနေရာတွင် အပေါ်တစ်ချက်နှင့် R U\' R\' လုံလောက်သည်- U က ထောင့်ကို နေရာအပေါ် ယူလာပြီး R U\' R\' က အဖြူ အောက်မူ၍ ထည့်သည်။';

  @override
  String get stepCornersRepeat => 'အဖြူ အပေါ်မူ';

  @override
  String get stepCornersRepeatBody =>
      'နေရာကို ရှေ့-ညာတွင်ထားပြီး အဖြူ အောက်မူသည်အထိ R U R\' U\' ထပ်လုပ်ပါ- အဖြူ ညာမူလျှင် ၁ ကြိမ်၊ အပေါ်မူလျှင် ၃ ကြိမ်၊ သင့်ဘက်မူလျှင် ၅ ကြိမ်။ ကြားတွင် အပေါ်ပိုင်း ရှုပ်နေပုံရသော်လည်း အလိုလို ပြန်ကောင်းသည်။';

  @override
  String get stepMiddleRight => 'အနားကို ညာဘက်သို့';

  @override
  String get stepMiddleRightBody =>
      'အဝါမပါသော အပေါ်အနားကို ရှာပါ။ ၎င်း၏ ရှေ့အရောင်သည် သင့်ရှေ့ရှိ အလယ်နှင့် ကိုက်သည်အထိ အပေါ်ကို လှည့်ပါ။ အပေါ်အရောင်က ညာအလယ်နှင့် ကိုက်လျှင် ညာသို့ ပို့ပါ- U R U\' R\' U\' F\' U F။';

  @override
  String get stepMiddleLeft => 'အနားကို ဘယ်ဘက်သို့';

  @override
  String get stepMiddleLeftBody =>
      'အပေါ်အရောင်က ဘယ်အလယ်နှင့် ကိုက်လျှင် ပုံရိပ်ပြောင်းကို သုံးပါ- U\' L\' U L U F U\' F\'။ အဖြူအလွှာ အမြဲ အပြည့်အစုံ ပြန်ရောက်လာသည်။';

  @override
  String get stepYellowCross => 'ဖော်မြူလာ တစ်ခု';

  @override
  String get stepYellowCrossBody =>
      'အပေါ်ရှိ အဝါအနားများကိုသာ ကြည့်ပါ။ L ကို နောက်-ဘယ်၊ မျဉ်းကို ဘယ်မှညာ ထားပြီး F R U R\' U\' F\' လုပ်ပါ။ မျဉ်း ၁ ကြိမ်၊ L ၂ ကြိမ်၊ အစက် ၃ ကြိမ်အထိ လိုသည်။';

  @override
  String get stepYellowEdges => 'အနားများကို ကိုက်ညီစေ';

  @override
  String get stepYellowEdgesBody =>
      'အနားနှစ်ခု ၎င်းတို့၏ အလယ်များနှင့် ကိုက်သည်အထိ အပေါ်ကို လှည့်ပါ။ တစ်ခု နောက်၊ တစ်ခု ညာတွင်ရှိလျှင် R U R\' U R U2 R\' U က ရှေ့နှင့်ဘယ် အနားများကို လဲပေးသည်။';

  @override
  String get stepPlaceCorners => 'တစ်ပတ် လှည့်';

  @override
  String get stepPlaceCornersBody =>
      'ထောင့်၏ အရောင်များ ပတ်လည် အလယ်သုံးခုနှင့် ကိုက်လျှင် လိမ်နေသော်လည်း နေရာမှန်ဖြစ်သည်။ ထိုထောင့်ကို ရှေ့-ညာတွင်ထားပါ- U R U\' L\' U R\' U\' L က ကျန်သုံးခုကို လည်စေသည်။ လေးခုလုံး နေရာရောက်သည်အထိ ထပ်လုပ်ပါ။';

  @override
  String get stepTwistCorners => 'ထောင့်နှစ်ခု လှည့်နေ';

  @override
  String get stepTwistCornersBody =>
      'မပြီးသေးသောထောင့် ရှေ့-ညာတွင်ရှိစဉ် အဝါ အပေါ်ရောက်သည်အထိ R\' D\' R D ကို နှစ်ကြိမ်တွဲ ထပ်လုပ်ပြီး နောက်တစ်ခုယူရန် အပေါ်အလွှာကိုသာ လှည့်ပါ။ နောက်ဆုံးထောင့်အထိ အောက်ပိုင်း ပျက်နေပုံရသည်- ဆက်လုပ်ပါ။';

  @override
  String get lessonCfopIntro => 'CFOP ဆိုတာ ဘာလဲ။';

  @override
  String get lessonCfopIntroDesc => 'Cross၊ F2L၊ OLL၊ PLL။';

  @override
  String get stepCfopOverview => 'အဆင့် လေးဆင့်';

  @override
  String get stepCfopOverviewBody =>
      'Speedcuber များသည် ကြက်ခြေကို ဖြေရှင်းပြီး ပထမအလွှာ ထောင့်တစ်ခုစီကို ၎င်း၏ အလယ်အနားနှင့် တွဲကာ (F2L)၊ နောက်ဆုံးအလွှာ၏ ဦးတည်ရာကို ညှိ (OLL) ပြီး နောက်ဆုံးတွင် နေရာချ (PLL) သည်။';

  @override
  String get stepCfopCross => 'သုံးလှည့်ဖြင့် ကြက်ခြေကို စီစဉ်';

  @override
  String get stepCfopCrossTwo => 'နှစ်လှည့်ဖြင့် ကြက်ခြေကို စီစဉ်';

  @override
  String get stepCfopCrossBody =>
      'CFOP တွင် ကြက်ခြေကို စစ်ဆေးချိန်အတွင်း စီစဉ်ပြီး အောက်ဘက်တွင် လှုပ်ရှားမှု ရှစ်ကြိမ်ခန့်ဖြင့် ဖွဲ့သည်။';

  @override
  String get lessonF2l => 'F2L အခြေခံ';

  @override
  String get lessonF2lDesc => 'ထောင့်တစ်ခုကို ၎င်း၏အနားနှင့် တွဲပါ။';

  @override
  String get stepF2lRight => 'အတွဲတစ်ခု ထည့်';

  @override
  String get stepF2lRightBody =>
      'ထောင့်နှင့် ၎င်း၏အနား အပေါ်တွင် ဘေးချင်းကပ်လျက်ရှိလျှင် ၎င်းတို့၏နေရာအပေါ် ယူလာပြီး အတူတကွ ထည့်ပါ။';

  @override
  String get stepF2lLeft => 'ဘယ်လက် အတွဲ';

  @override
  String get stepF2lLeftBody =>
      'အခြားဘက်ရှိ တူညီသော အခြေအနေသည် ကြေးမုံပုံစံ U\' L\' U L ဖြစ်သည်။ ကုဗကို လှည့်ခြင်း (y) ဖြင့် လွယ်ကူသောလက်ကို သုံးနိုင်သည်။';

  @override
  String get lessonOll => 'နှစ်ကြိမ်ကြည့် OLL';

  @override
  String get lessonOllDesc => 'အပေါ်ကို အဝါဖြစ်စေပါ။';

  @override
  String get stepOllSune => 'အပေါ်အဝါ ထောင့်တစ်ခု';

  @override
  String get stepOllSuneBody =>
      'ရှေ့ဘယ်တွင် အဝါထောင့်တစ်ခု အပေါ်မူနေလျှင် Sune (R U R\' U R U2 R\') က ကျန်သုံးခုကို ညှိပေးသည်။ အခြားအခြေအနေ အများစုသည် Sune နှင့် ၎င်း၏ ကြေးမုံပုံစံကို သုံးသည်။';

  @override
  String get lessonPll => 'နှစ်ကြိမ်ကြည့် PLL';

  @override
  String get lessonPllDesc => 'ကုဗကို အပြီးသတ်ပါ။';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm သည် ထောင့်နှစ်ခုနှင့် အနားနှစ်ခုကို နေရာလဲသည်။ ထောင့်များ နေရာချရန် သုံးပါ- နေရာလဲရမည့် ထောင့်နှစ်ခုကို ညာဘက်တွင် ထားပါ။';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'ထောင့်များ ပြီးလျှင် U-perm က အနားသုံးခုကို လည်ပတ်ရွှေ့သည်။ ပြီးသားဘက်ကို နောက်တွင် ထားပါ။';

  @override
  String get lessonTwoFirst => 'အဖြူဘက်ကို တည်ဆောက်ပါ';

  @override
  String get lessonTwoFirstDesc =>
      'ကိုက်ညီသော ထောင့်များဖြင့် ဘက်တစ်ဘက် ဖွဲ့ပါ။';

  @override
  String get stepTwoIntro => 'ထောင့်များသာ';

  @override
  String get stepTwoIntroBody =>
      '2×2 တွင် ထောင့်ရှစ်ခုသာ ရှိသည်- အနားလည်း မရှိ၊ အလယ်လည်း မရှိ။ ကပ်လျက်ဘေးအရောင်များ ကိုက်အောင် အဖြူအလွှာကို အောက်တွင်ဖွဲ့ပြီး လမ်းကြောင်းတစ်ခုတည်းဖြင့် ပြီးပါ- အပေါ်အဝါအတွက် Sune၊ ထို့နောက် T-perm သို့မဟုတ် Y-perm။';

  @override
  String get lessonTwoOll => 'အပေါ်ကို အဝါဖြစ်အောင်';

  @override
  String get lessonTwoOllDesc =>
      'လှန်ပြီး အပေါ်တစ်ခုလုံး အဝါဖြစ်သည်အထိ ပျော်စရာ လှည့်ကွက်တစ်ခု။';

  @override
  String get lessonTwoPbl => 'နောက်ဆုံးထောင့်များကို လဲပါ';

  @override
  String get lessonTwoPblDesc =>
      'လဲလှယ်သည့် လှည့်ကွက်တစ်ခုဖြင့် ကုဗတစ်ခုလုံး ပြီးသည်။';

  @override
  String get stepTwoAdjacent => 'ကပ်လျက် နေရာလဲ';

  @override
  String get stepTwoAdjacentBody =>
      'headlights ဆိုသည်မှာ ဘေးမျက်နှာတစ်ခုအပေါ်ရှိ အရောင်တူ စတစ်ကာနှစ်ခု ဖြစ်သည်။ headlights ဘယ်ဘက်ရောက်သည်အထိ အပေါ်ကိုလှည့်လျှင် လဲမည့်ထောင့်နှစ်ခု ညာဘက်ရောက်မည်၊ ထို့နောက် T-perm လုပ်ပါ။';

  @override
  String get stepTwoDiagonal => 'ထောင့်ဖြတ် နေရာလဲ';

  @override
  String get stepTwoDiagonalBody =>
      'မည်သည့်ဘက်တွင်မှ headlights မရှိလျှင် ထောင့်ဖြတ်ထောင့်နှစ်ခုကို လဲရမည်- မည်သည့်ဘက်မှမဆို Y-perm လုပ်ပြီး အားလုံးညှိရန် အပေါ်အလွှာကို လှည့်ပါ။';

  @override
  String get lessonBigIntro => 'ကုဗကြီး၏ အပိုင်းများ';

  @override
  String get lessonBigIntroDesc => 'အလယ်များ၊ အတောင်များနှင့် အတွင်းအလွှာများ။';

  @override
  String get stepBigPieces => 'ပုံသေ အလယ် မရှိ';

  @override
  String get stepBigPiecesBody =>
      '4×4 တွင် မျက်နှာတိုင်း၌ ရွေ့နိုင်သော အလယ်အပိုင်း လေးခုရှိပြီး အနားတိုင်းသည် အတောင်နှစ်ခု ဖြစ်သည်။ မရွေ့သောအလယ် မရှိသဖြင့် ထောင့်တစ်ခုတွင် အရောင်အစီအစဉ်ကို စစ်ပါ- အဖြူနှင့် အဝါ၊ အပြာနှင့် အစိမ်း၊ အနီနှင့် လိမ္မော် ဆန့်ကျင်ဘက်။';

  @override
  String get stepBigSlices => 'နှစ်ထပ်နှင့် အတွင်း လှည့်ခြင်း';

  @override
  String get stepSlicesInner => 'မျက်နှာနှစ်ဖက်တွင် အတွင်း လှည့်ခြင်း';

  @override
  String get stepBigSlicesBody =>
      'Rw သည် ညာဘက် အလွှာနှစ်ခုကို အတူလှည့်သည်။ 2R သည် ညာမှ ဒုတိယအလွှာကိုသာ လှည့်သည်။ ဤလှည့်ခြင်းများက အလယ်နှင့် အတောင်များကို ရွှေ့သည်။';

  @override
  String get lessonBigCenters => 'အလယ်များ';

  @override
  String get lessonBigCentersDesc => 'အလယ်အပိုင်းများကို စုစည်းပါ။';

  @override
  String get stepBigCenterCycle => 'အလယ် 3-cycle';

  @override
  String get stepBigCenterCycleBody =>
      'ဤ commutator သည် အလယ်အပိုင်း သုံးခုကိုသာ ရွှေ့ပြီး ကျန်အားလုံးကို ထိန်းထားသဖြင့် ပြီးသောအလယ်များ မပျက်ပါ။ လွင့်နေသောအပိုင်းတစ်ခု ဘားနှင့် မဆက်နိုင်လျှင် သုံးပါ။';

  @override
  String get lessonBigEdges => 'အနားများကို တွဲ';

  @override
  String get lessonBigEdgesDesc => 'အတောင်များကို အနားအပြည့်အဖြစ် ပေါင်းပါ။';

  @override
  String get lessonBigSolve => '4×4 ကို 3×3 ကဲ့သို့ ဖြေရှင်းပါ';

  @override
  String get lessonBigSolveDesc => '3×3 ကဲ့သို့ အလွှာလိုက် ပြီးအောင်လုပ်ပါ။';

  @override
  String get introGoalBigSolve =>
      'လျှော့ချပြီးသော 4×4 ကို အပြင်လှည့်ခြင်းဖြင့်သာ 3×3 ကဲ့သို့ အလွှာလိုက် ဖြေရှင်းပါ။';

  @override
  String get introHowBigSolve =>
      'ယခုမှစ၍ အပြင်လှည့်ခြင်းသာ၊ မဟုတ်ပါက တွဲထားသောအနားများ ကွဲသွားမည်။\nအဖြူကြက်ခြေနှင့် ထောင့်များ၊ အလယ်အလွှာ၊ ထို့နောက် အဝါအလွှာ။\nနောက်ဆုံးတွင် အနားတစ်ခု ပြောင်းပြန် သို့မဟုတ် အပိုင်းနှစ်ခု လဲနေသလား? ၎င်းသည် parity ဖြစ်ပြီး နောက်သင်ခန်းစာက ပြင်ပေးမည်။';

  @override
  String get introHoldBigSolve =>
      'ပထမအလွှာ၏အရောင် အောက်တွင်၊ 3×3 နှင့် အတူတူ၊ ထည့်မည့်ထောင့် ရှေ့-ညာ။';

  @override
  String get introWhyBigSolve =>
      'အတွင်းလှည့်ခြင်းက အလယ်နှင့်အနားများကို ပြန်ခွဲမည်၊ အပြင်လှည့်ခြင်းက အတုံးတစ်ခုစီကို 3×3 အပိုင်းတစ်ခုအဖြစ် ဆက်ဆံသည်။';

  @override
  String get stepBigAsThree => 'ယခု ၎င်းသည် 3×3 ဖြစ်ပြီ';

  @override
  String get stepBigAsThreeBody =>
      'အလယ်နှင့်အနားများ ပြီးလျှင် 4×4 သည် 3×3 အကြီးတစ်ခုကဲ့သို့ ပြုမူသည်။ အပြင်လှည့်ခြင်းသာ သုံးပြီး အလွှာလိုက် သွားပါ- အဖြူကြက်ခြေနှင့်ထောင့်များ၊ အလယ်အလွှာ၊ ထို့နောက် အဝါအလွှာ။ 4×4 တွင် ပုံသေအလယ်မရှိပါ- သင်တည်ဆောက်ထားသော 2×2 အလယ်အတုံးများက မျက်နှာတစ်ခုစီ၏ အရောင်ကို ပြသည်။';

  @override
  String get stepBigEdgePair => 'တွဲပြီး ပြန်ထား';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' က ကိုက်ညီသော အတောင်နှစ်ခုကို တန်းစီပေး၊ R U R\' F R\' F\' R က မတွဲရသေးသော အနားကို လဲထည့်ပြီး Uw က အလယ်များကို ပြန်ထားပေးသည်။ ဖွင့်ထားသော အလွှာကို အမြဲ ပိတ်ပါ။';

  @override
  String get lessonBigParity => 'Parity';

  @override
  String get lessonBigParityDesc => 'စုံကုဗများပေါ်ရှိ OLL နှင့် PLL parity။';

  @override
  String get stepBigOllParity => 'OLL parity';

  @override
  String get stepBigOllParityBody =>
      'အနားတစ်ခုတည်း လှန်နေခြင်းသည် 3×3 တွင် မဖြစ်နိုင်ပါ- ၎င်းမှာ OLL parity ဖြစ်ပြီး အမှားမဟုတ်ပါ။ အပေါ်အလွှာ၏ ရှေ့တွင်ထားပြီး ရှည်သောဖော်မြူလာကို လုပ်ပါ။ ၎င်းက အပေါ် ဘယ်-ညာ အနားများနှင့် ထောင့်နှစ်ခုကိုလည်း လဲသော်လည်း 3×3 နောက်ဆုံးအဆင့်များက ပြင်ပေးမည်။';

  @override
  String get stepBigPllParity => 'PLL parity';

  @override
  String get stepBigPllParityBody =>
      'အဆုံးတွင် အနားနှစ်ခု လဲနေပြီး မည်သည့် 3×3 ဖော်မြူလာမှ မကိုက်လျှင် ၎င်းမှာ PLL parity ဖြစ်သည်။ ၎င်းတို့ကို အပေါ်အလွှာ၏ ရှေ့နှင့်နောက်တွင် ထားပါ- 2R2 U2 2R2 Uw2 2R2 2U2 က လဲပေးသည်။';

  @override
  String get introGoalHeading => 'ပန်းတိုင်က ဘာလဲ။';

  @override
  String get introHowHeading => 'ဘယ်လို လုပ်မလဲ။';

  @override
  String get introHoldHeading => 'ကိုင်ပုံ';

  @override
  String get introWhyHeading => 'ဘာကြောင့် အလုပ်ဖြစ်သလဲ';

  @override
  String get introStart => 'နားလည်ပြီ၊ တစ်ဆင့်ချင်း စမည်';

  @override
  String get introDontShowAgain => 'အလိုအလျောက် ထပ်မပြပါနှင့်';

  @override
  String get introShowGoal => 'ပန်းတိုင်ကို ပြ';

  @override
  String get introStateStart => 'အစ';

  @override
  String get introStateGoal => 'ပန်းတိုင်';

  @override
  String get introPlayMorph => 'အစမှ ပန်းတိုင်အထိ ဖွင့်ပြ';

  @override
  String get introGoalBasics =>
      'ကုဗကို ဖတ်တတ်အောင် သင်ယူပါ- ၎င်း၏အပိုင်းများ၊ မျက်နှာ ခြောက်ခုနှင့် လှုပ်ရှားမှု အက္ခရာများက ၎င်းတို့ကို မည်သို့လှည့်သည်ကို။';

  @override
  String get introGoalCross =>
      'အောက်ခြေတွင် အဖြူကြက်ခြေ ဖွဲ့ပါ၊ အဖြူအနားတိုင်းသည် ဘေးရှိ အလယ်အရောင်နှင့်လည်း ကိုက်ရမည်။';

  @override
  String get introGoalCorners =>
      'အဖြူထောင့် လေးခုကို ထည့်၍ ပထမအလွှာတစ်ခုလုံး ပြီးစေပါ- အဖြူမျက်နှာနှင့် ကိုက်ညီသော ဘေးအရောင်များ။';

  @override
  String get introGoalMiddle =>
      'ပထမအလွှာနှစ်ခု ပြီးစေရန် အလယ်အလွှာ အနား လေးခုကို နေရာချပါ။';

  @override
  String get introGoalYellowCross =>
      'အပေါ်တွင် အဝါအပေါင်းလက္ခဏာ ဖွဲ့ပါ- ဘေးအရောင်များ ကိုက်ညီရန် မလိုသေးပါ။';

  @override
  String get introGoalYellowEdges =>
      'အဝါကြက်ခြေ အနားတိုင်းကို ၎င်း၏ဘေးရှိ အလယ်အရောင်နှင့် တန်းစီပါ။';

  @override
  String get introGoalYellowCorners =>
      'အဝါထောင့်တိုင်းကို လှည့်နေသေးလျှင်ပင် ၎င်း၏ကိုယ်ပိုင်နေရာသို့ ရွှေ့ပါ။';

  @override
  String get introGoalTwistCorners =>
      'ကုဗတစ်ခုလုံး ဖြေရှင်းပြီးစေရန် အဝါထောင့်များကို မှန်ကန်သောဘက်သို့ လှည့်ပါ။';

  @override
  String get introGoalCfopIntro =>
      'Speedcubing အစီအစဉ်ကို ကြည့်ပါ- ကြက်ခြေ၊ ပထမအလွှာနှစ်ခု၊ ထို့နောက် နောက်ဆုံးအလွှာကို နှစ်ကြိမ်ကြည့်ဖြင့်။';

  @override
  String get introGoalF2l =>
      'အဖြူထောင့်တစ်ခုစီကို ၎င်း၏ အလယ်အနားနှင့်အတူ ထည့်၍ အလွှာနှစ်ခုကို တစ်ပြိုင်နက် ပြီးစေပါ။';

  @override
  String get introGoalOll =>
      'ဖော်မြူလာ တစ်ခု သို့မဟုတ် နှစ်ခုဖြင့် အပေါ်မျက်နှာတစ်ခုလုံးကို အဝါဖြစ်စေပါ။';

  @override
  String get introGoalPll =>
      'ကုဗကို အပြီးသတ်ရန် နောက်ဆုံးအလွှာ အပိုင်းများကို ၎င်းတို့နေရာသို့ ရွှေ့ပါ။';

  @override
  String get introGoalTwoFirst =>
      '2×2 ပေါ်တွင် ပြည့်စုံသော အဖြူအလွှာ တစ်ခု ဖွဲ့ပါ။';

  @override
  String get introGoalTwoOll => '2×2 ၏ အပေါ်မျက်နှာကို အဝါအပြည့် ဖြစ်စေပါ။';

  @override
  String get introGoalTwoPbl =>
      'T-perm သို့မဟုတ် Y-perm တစ်ကြိမ်ဖြင့် နောက်ဆုံးထောင့်များကို နေရာပြန်ပို့ပြီး အပေါ်အလွှာကို ညှိကာ 2×2 ကို ဖြေပါ။';

  @override
  String get introGoalBigIntro =>
      '4×4 နှင့် မိတ်ဆက်ပါ- အလယ်များ၊ အနားတွဲများ၊ ထောင့်များနှင့် ၎င်းတို့ကို လှည့်သော လှုပ်ရှားမှုများ။';

  @override
  String get introGoalBigCenters =>
      'မျက်နှာတစ်ခုစီ၏ အလယ်အပိုင်းများကို အရောင်တစ်မျိုးတည်း အကွက်တစ်ခုအဖြစ် စုပါ။';

  @override
  String get introGoalBigEdges =>
      'အနားတိုင်းသည် 3×3 အနားတစ်ခုတည်းကဲ့သို့ မြင်ရစေရန် ကိုက်ညီသော အနားအပိုင်းများကို တွဲပါ။';

  @override
  String get introGoalBigParity =>
      '3×3 တွင် ဘယ်တော့မှမဖြစ်သော 4×4 အခြေအနေ နှစ်ခုကို ပြင်ပါ- အနားတစ်ခု လှန်နေခြင်း (OLL parity) သို့မဟုတ် အနားနှစ်ခု နေရာလဲနေခြင်း (PLL parity)။';

  @override
  String get introHowBasics =>
      'အလယ်များ ဘယ်တော့မှ မရွေ့သဖြင့် မျက်နှာတစ်ခုစီ၏ အရောင်ကို ပြသည်။\nအက္ခရာတစ်လုံးစီသည် မျက်နှာတစ်ခုကို နာရီလက်တံအတိုင်း လေးပုံတစ်ပုံ လှည့်သည်။\nပုဒ်ဖြတ်အမှတ် (\') က ပြန်လှည့်ပြီး 2 က နှစ်ကြိမ်လှည့်သည်။';

  @override
  String get introHoldBasics =>
      'စိတ်ကြိုက်ကိုင်ပါ- အလယ်များ မရွေ့သဖြင့် အရောင်များက မည်သည့်မျက်နှာဖြစ်သည်ကို အမြဲပြောပြသည်။';

  @override
  String get introWhyBasics =>
      'ဖော်မြူလာတိုင်းသည် ဤအက္ခရာများ၏ အတန်းသာဖြစ်၍ ၎င်းတို့ကို ဖတ်တတ်ခြင်းသည် ပထမကျွမ်းကျင်မှု ဖြစ်သည်။';

  @override
  String get introHowCross =>
      'အဖြူအနားတိုင်းကို အဖြူ အပေါ်မူ၍ အဝါအလယ်ပတ်လည် ပန်းပွင့်ဖတ်များကဲ့သို့ အပေါ်သို့ တင်ပါ။\nပွင့်ဖတ်တစ်ခု၏ ဘေးအရောင်သည် တူညီသောအလယ်အပေါ် ရောက်သည်အထိ အပေါ်အလွှာကို လှည့်ပါ။\nထိုမျက်နှာကို နှစ်ကြိမ်လှည့်၍ အောက်ချပါ၊ လေးခုလုံး လုပ်ပါ။';

  @override
  String get introHoldCross =>
      'ဤအဆင့်တစ်လျှောက် အဝါအလယ် အပေါ်၊ အဖြူအလယ် အောက်။ ပွင့်ဖတ်ကို ညှိရန် ကုဗကို မဟုတ်ဘဲ အပေါ်အလွှာကို လှည့်ပါ။';

  @override
  String get introWhyCross =>
      'အဖြူ အပေါ်မူနေလျှင် ရှေ့မျက်နှာကို နှစ်ကြိမ်လှည့်ရုံဖြင့် အနားသည် အဖြူအလယ်ပေါ် အဖြူ အောက်မူ၍ ဘေးအရောင်ကိုက်ပြီးသား ကျသွားသည်။';

  @override
  String get introHowCorners =>
      'အဖြူထောင့်တစ်ခုသည် ရှေ့-ညာ နေရာလွတ်အပေါ် ရောက်သည်အထိ အပေါ်အလွှာကို လှည့်ပါ။\nR U R\' U\' ကို ထပ်လုပ်ပါ- အဖြူ ညာဘက်မူလျှင် ၁ ကြိမ်၊ အပေါ်မူလျှင် ၃ ကြိမ်၊ သင့်ဘက်မူလျှင် ၅ ကြိမ်။\nကျန်ထောင့် သုံးခုကိုလည်း အလားတူလုပ်ပါ။';

  @override
  String get introHoldCorners =>
      'အဖြူ အောက်၊ အဝါ အပေါ်။ ထောင့်သည် ရှေ့-ညာ၊ ၎င်း၏နေရာ အပေါ်တည့်တည့်တွင်။';

  @override
  String get introWhyCorners =>
      'R U R\' U\' က နေရာကို မ၍ ပြန်ချသည်- တစ်ကြိမ်လှည့်တိုင်း ထောင့် အနည်းငယ်လိမ်ပြီး အဖြူ အောက်မူသည်အထိ ဖြစ်ကာ ကြက်ခြေ ဘယ်တော့မှ မပျက်ပါ။';

  @override
  String get introHowMiddle =>
      'အဝါမပါသော အပေါ်အနားတစ်ခုကို ရှာပြီး ၎င်း၏ ရှေ့အရောင်ကို အောက်ရှိ အလယ်နှင့် ကိုက်ပါ။\n၎င်း၏ အပေါ်အရောင်က ဘယ်သွားမလဲ ပြောသည်- ညာ သို့မဟုတ် ဘယ်။\nလှည့်ကွက် ၈ ကွက်ဖြင့် ထည့်ပါ၊ အဖြူအလွှာ အမြဲ ပြန်ရောက်လာသည်။';

  @override
  String get introHoldMiddle =>
      'အဖြူ အောက်၊ အဝါ အပေါ်။ အနားသည် ရှေ့တွင်၊ ၎င်း၏ ရှေ့အရောင်သည် အောက်ရှိ အလယ်နှင့် တူသည်။';

  @override
  String get introWhyMiddle =>
      'ဖော်မြူလာက နေရာကို ဖယ်ပြီး အနားကို ထိုးသွင်းကာ အဖြူအလွှာကို ပြန်ထားသည်။ အဝါပါသောအနားသည် အပေါ်အတွက်ဖြစ်ပြီး အလယ်အတွက် ဘယ်တော့မှ မဟုတ်ပါ။';

  @override
  String get introHowYellowCross =>
      'အပေါ်ရှိ အဝါအနားများကိုသာ ကြည့်ပါ- အစက်၊ L သို့မဟုတ် မျဉ်း။\nL ကို နောက်-ဘယ်၊ မျဉ်းကို ဘယ်မှညာ ထားပြီး F R U R\' U\' F\' လုပ်ပါ။\nမျဉ်း ၁ ကြိမ်၊ L ၂ ကြိမ်၊ အစက် ၃ ကြိမ်အထိ လိုသည်။';

  @override
  String get introHoldYellowCross =>
      'အဖြူ အောက်၊ အဝါ အပေါ်။ L ကို နောက်-ဘယ်၊ မျဉ်းကို ဘယ်မှညာ၊ အစက်ကို ကြိုက်သလို။';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' သည် ပထမ အလွှာနှစ်ခုကို မထိဘဲ အပေါ်အနားနှစ်ခုစီကို လှန်ပေးသည်။';

  @override
  String get introHowYellowEdges =>
      'အနားနှစ်ခုသည် ၎င်းတို့၏ ဘေးအလယ်များနှင့် ကိုက်သည်အထိ အပေါ်အလွှာကို လှည့်ပါ။\n၎င်းတို့ကို နောက်နှင့် ညာတွင်ထားပြီး R U R\' U R U2 R\' U လုပ်ပါ။\nကိုက်သောအနားများ မျက်နှာချင်းဆိုင်နေလျှင် မည်သည့်ဘက်မှမဆို တစ်ကြိမ် အရင်လုပ်ပါ။';

  @override
  String get introHoldYellowEdges =>
      'အဝါ အပေါ်။ ကိုက်သောအနားတစ်ခု နောက်တွင်၊ နောက်တစ်ခု ညာတွင်။';

  @override
  String get introWhyYellowEdges =>
      'ဤဖော်မြူလာသည် အပေါ်အပိုင်းများကိုသာ ရွှေ့သဖြင့် ပထမ အလွှာနှစ်ခု အမြဲပြန်ရောက်လာသည်။';

  @override
  String get introHowYellowCorners =>
      'ထောင့်၏ အရောင်များသည် ပတ်လည် အလယ်သုံးခုနှင့် ကိုက်လျှင် လိမ်နေသော်လည်း နေရာမှန်ဖြစ်သည်။\nနေရာမှန်ထောင့်ကို ရှေ့-ညာတွင် ထားပါ။\nU R U\' L\' U R\' U\' L က ကျန်သုံးခုကို လည်စေသည်၊ အားလုံးကိုက်သည်အထိ ထပ်လုပ်ပါ။';

  @override
  String get introHoldYellowCorners =>
      'အဝါ အပေါ်။ နေရာမှန်ပြီးသားထောင့်ကို ရှေ့-ညာတွင်၊ မရှိလျှင် မည်သည့်ထောင့်မဆို။';

  @override
  String get introWhyYellowCorners =>
      'ထောင့်သုံးခုကို စက်ဝိုင်းလည်စေပြီး ရှေ့-ညာထောင့်ကို ထိန်းထားသဖြင့် ထပ်လုပ်တိုင်း နေရာမှန်ထောင့် ပိုများလာသည်။';

  @override
  String get introHowTwistCorners =>
      'မပြီးသေးသော ထောင့်ကို ရှေ့-ညာတွင် ကိုင်ပါ။\n၎င်း၏ အဝါ အပေါ်မူသည်အထိ R\' D\' R D ကို နှစ်ကြိမ်တွဲ ထပ်လုပ်ပါ။\nနောက်တစ်ခုအတွက် အပေါ်အလွှာကိုသာ လှည့်ပါ၊ အောက်ပိုင်းသည် နောက်ဆုံးထောင့်တွင် ပြန်ကောင်းသည်။';

  @override
  String get introHoldTwistCorners =>
      'အဝါ အပေါ်၊ လှည့်မည့်ထောင့် ရှေ့-ညာ။ ထောင့်များကြား အပေါ်အလွှာကိုသာ လှည့်ပါ၊ ကုဗတစ်ခုလုံးကို ဘယ်တော့မှ မလှည့်ပါနှင့်။';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D က ထောင့်ကိုလိမ်ပြီး အောက်ကိုရှုပ်စေသော်လည်း ထောင့်အားလုံးလှည့်ပြီးလျှင် အောက်ပိုင်း ပြန်ကောင်းသည်။ တစ်ဝက်တွင်ရပ်လျှင် ပျက်နေမည်။';

  @override
  String get introHowCfopIntro =>
      'Cross- စစ်ဆေးချိန်အတွင်း စီစဉ်ထားသော အနား လေးခု။\nF2L- ထောင့်တစ်ခုစီသည် ၎င်း၏အနားနှင့်အတူ ဝင်သည်။\nOLL က အပေါ်ကို အဝါဖြစ်စေပြီး PLL က အပိုင်းများကို နေရာပြန်ပို့သည်။';

  @override
  String get introHoldCfopIntro =>
      'speedcuber များသည် ကြက်ခြေကို အောက်တွင်ဖွဲ့ပြီး လှည့်နေစဉ် နောက်အပိုင်းများကို ကြိုမြင်သည်။';

  @override
  String get introWhyCfopIntro =>
      'ထောင့်ကို ၎င်း၏အနားနှင့်အတူ ဖြေခြင်းဖြင့် လှည့်ကွက်များစွာ သက်သာပြီး အခြေအနေကို မှတ်မိခြင်းက စမ်းသပ်မှုကို အစားထိုးသည်။';

  @override
  String get introHowF2l =>
      'အပေါ်အလွှာတွင် ထောင့်တစ်ခုနှင့် ကိုက်ညီသော ၎င်း၏အနားကို ရှာပါ။\n၎င်းတို့၏ နေရာအပေါ်တွင် တွဲပါ။\nလှုပ်ရှားမှု သုံး သို့မဟုတ် လေးကြိမ်ဖြင့် အတွဲကို ထည့်ပါ။';

  @override
  String get introHoldF2l =>
      'ကြက်ခြေ အောက်တွင်။ အတွဲ၏နေရာ ရှေ့-ညာ၊ ပုံရိပ်ပြောင်းကိစ္စတွင် ရှေ့-ဘယ်။';

  @override
  String get introWhyF2l =>
      'တွဲပြီးသော ထောင့်နှင့်အနား အတူဝင်သဖြင့် တစ်ခုချင်းမဟုတ်ဘဲ အလွှာနှစ်ခု တစ်ပြိုင်နက် တိုးလာသည်။';

  @override
  String get introHowOll =>
      'ပထမဦးစွာ F R U R\' U\' F\' ဖြင့် အဝါကြက်ခြေ။\nထို့နောက် ထောင့်များကို ညှိပါ၊ ဥပမာ Sune ဖြင့်။\nမြင်ရသော အဝါပုံစံဖြင့် အခြေအနေကို မှတ်သားပါ။';

  @override
  String get introHoldOll =>
      'အဝါ အပေါ်။ Sune အတွက် အဝါ အပေါ်မူသော တစ်ခုတည်းသောထောင့်ကို ရှေ့-ဘယ်တွင် ထားပါ။';

  @override
  String get introWhyOll =>
      'နောက်ဆုံးအလွှာကို ဦးတည်ချက်အရင်၊ နေရာနောက်မှ ခွဲခြင်းဖြင့် ဖော်မြူလာ နည်းနည်းသာ လိုသည်။';

  @override
  String get introHowPll =>
      'အပေါ်သည် အဝါအပြည့် ဖြစ်နေပြီ။\nT-perm က ထောင့်များကို နေရာလဲပြီး U-perm က အနားသုံးခုကို လည်ပတ်ရွှေ့သည်။\nဖော်မြူလာ ရွေးရန် ဘေးအရောင်များကို ဖတ်ပါ။';

  @override
  String get introHoldPll =>
      'အဝါ အပေါ်။ T-perm: headlights ဘယ်ဘက်။ U-perm: ပြီးသောဘက် နောက်တွင်။';

  @override
  String get introWhyPll =>
      'အပေါ်တစ်ခုလုံး အဝါဖြစ်ပြီးလျှင် အပိုင်းများ၏ နေရာသာ မှားနေပြီး လဲလှယ်မှု အနည်းငယ်ဖြင့် ပြီးသည်။';

  @override
  String get introHowTwoFirst =>
      'အဖြူ အောက်မူသော အဖြူထောင့်တစ်ခုကို အခြေအဖြစ် ရွေးပါ။\nနောက်ထောင့်တိုင်းကို ရှေ့-ညာရှိ ၎င်း၏နေရာအပေါ် ယူလာပါ။\nဘေးအရောင်များ ကိုက်၍ ဝင်သည်အထိ R U R\' U\' ထပ်လုပ်ပါ။';

  @override
  String get introHoldTwoFirst =>
      'အဖြူ အောက်။ နေရာလွတ် ရှေ့-ညာ၊ ၎င်း၏ထောင့် အပေါ်အလွှာတွင် တည့်တည့်အပေါ်။';

  @override
  String get introWhyTwoFirst =>
      '2×2 တွင် အလယ်မရှိ- ပထမထားသောထောင့်က အိမ်နီးချင်းများ၏ အရောင်ကို သတ်မှတ်သဖြင့် အဖြူသာမက ဘေးအရောင်လည်း အရေးကြီးသည်။';

  @override
  String get introHowTwoOll =>
      'အဝါ အပေါ်မူသော ထောင့်များကို ရေတွက်ပါ။\nတစ်ခုရှိလျှင် ရှေ့-ဘယ်တွင်ထားပြီး Sune လုပ်ပါ- R U R\' U R U2 R\'။\nပြန်ရေတွက်ပြီး ထပ်လုပ်ပါ၊ Sune အများဆုံး သုံးကြိမ်။';

  @override
  String get introHoldTwoOll =>
      'အဖြူ အောက်၊ အဝါ အပေါ်။ Sune တိုင်းမတိုင်မီ အဝါ အပေါ်မူသောထောင့် ရှေ့-ဘယ်တွင်။';

  @override
  String get introWhyTwoOll =>
      'Sune သည် အဖြူအလွှာကို မပျက်စေဘဲ အပေါ်ထောင့်များကို လိမ်ပေးသည်၊ ပြန်ရေတွက်ခြင်းက နောက်တစ်ကြိမ် ကိုင်ပုံကို ပြောပြသည်။';

  @override
  String get introHowTwoPbl =>
      'headlights ကို ရှာပါ- ဘေးမျက်နှာတစ်ခုအပေါ်ရှိ အရောင်တူ စတစ်ကာ နှစ်ခု။\nတစ်ဘက်တွင် headlights ရှိလျှင် ဘယ်ဘက်ထားပြီး T-perm လုပ်ပါ။\nheadlights မရှိလျှင် မည်သည့်ဘက်မှမဆို Y-perm လုပ်ပြီး အပေါ်ကို ညှိပါ။';

  @override
  String get introHoldTwoPbl =>
      'အဖြူ အောက်၊ အဝါ အပေါ်။ T-perm: headlights ဘယ်ဘက်။ Y-perm: မည်သည့်ဘက်မဆို သင့်ဘက်။';

  @override
  String get introWhyTwoPbl =>
      'အပေါ် အဝါဖြစ်ပြီးလျှင် ထောင့်နေရာသာ မှားသည်- T-perm က ကပ်လျက်နှစ်ခု၊ Y-perm က ထောင့်ဖြတ်နှစ်ခုကို လဲသည်။';

  @override
  String get introHowBigIntro =>
      'ပုံသေ အလယ် မရှိပါ- အလယ်အပိုင်း လေးခုက မျက်နှာအရောင်တစ်ခုစီကို ဖွဲ့သည်။\nRw ကဲ့သို့ နှစ်ထပ်လှည့်ခြင်းက အလွှာနှစ်ခုကို တစ်ပြိုင်နက် လှည့်သည်။\n2R ကဲ့သို့ အတွင်းလှည့်ခြင်းက အတွင်းအလွှာ တစ်ခုကိုသာ လှည့်သည်။';

  @override
  String get introHoldBigIntro =>
      'အစတွင် စိတ်ကြိုက်- 4×4 တွင် မရွေ့သောအလယ် မရှိသဖြင့် အရောင်တစ်ခုစီ၏နေရာကို သင်ရွေးသည်။';

  @override
  String get introWhyBigIntro =>
      'လျှော့ချနည်းက အလယ်နှင့် အနားအပိုင်းများကို စုပေးသဖြင့် ကုဗကြီးကို 3×3 ကဲ့သို့ ဖြေနိုင်သည်။';

  @override
  String get introHowBigCenters =>
      'ထောင့်တစ်ခုတွင် အရောင်အစီအစဉ်ကို အရင်စစ်ပါ။\nဆန့်ကျင်ဘက် အလယ်နှစ်ခု အရင်ဖွဲ့ပြီး ကျန်လေးခုကို ဖွဲ့ပါ။\nအတွင်းအလွှာများက အလယ်အပိုင်းများကို ရွှေ့သည်၊ ဖွင့်ထားသော အလွှာကို အမြဲ ပြန်ပိတ်ပါ။';

  @override
  String get introHoldBigCenters =>
      'ဖွဲ့နေသောမျက်နှာ ရှေ့တွင်၊ ပြီးသောအလယ်များ ဘယ်နှင့်ညာတွင် လမ်းဖယ်ထား။';

  @override
  String get introWhyBigCenters =>
      'အလွှာတစ်ခုက အလယ်များကို ရွှေ့ပြီး ပြန်လှည့်ခြင်းက ပြီးသောအလယ်များကို ပြန်ထားသဖြင့် ရည်ရွယ်သောအပိုင်းသာ ပြောင်းသည်။';

  @override
  String get introHowBigEdges =>
      'အရောင်နှစ်ရောင်တူ အတောင်နှစ်ခုကို ရှာပါ။\nရှေ့တွင် တန်းစီပြီး Uw\' ဖြင့် ဆက်ပါ။\nမတွဲရသေးသော အနားကို လဲထည့်ပြီး Uw က အလယ်များကို ပြန်ထားသည်။';

  @override
  String get introHoldBigEdges =>
      'တွဲနေသောအနား ရှေ့အလွှာများတွင်၊ ပြီးသောအနားများ အပေါ်နှင့်အောက် အလွှာတွင် ထားသည်။';

  @override
  String get introWhyBigEdges =>
      'Uw\' က အလယ်များကို ဖယ်ပေးပြီး အတောင်နှစ်ခု တွေ့စေသည်၊ Uw က ပြန်ထားသဖြင့် သင့်အလုပ် မပျက်ပါ။';

  @override
  String get introHowBigParity =>
      'ပိတ်မိသည်အထိ 4×4 ကို 3×3 ကဲ့သို့ ဖြေပါ။\nအနားတစ်ခု လှန်နေလျှင်- ရှည်သော OLL parity ဖော်မြူလာ။\nအနားနှစ်ခု နေရာလဲလျှင်- 2R2 U2 2R2 Uw2 2R2 2U2။';

  @override
  String get introHoldBigParity =>
      'နောက်ဆုံးအလွှာ အပေါ်။ OLL parity: လှန်နေသောအနား ရှေ့တွင်။ PLL parity: နေရာလဲအနားများ ရှေ့နှင့်နောက်။';

  @override
  String get introWhyBigParity =>
      'အတောင်များသည် 3×3 မရောက်နိုင်သော အခြေအနေသို့ ရောက်နိုင်သည်၊ ဤဖော်မြူလာများက အတွင်းအလွှာကိုလှည့်၍ ထိုအရာကိုသာ ပြန်ဖြေပေးသည်။';

  @override
  String get dirFaceR => 'ညာဘက်';

  @override
  String get dirFaceL => 'ဘယ်ဘက်';

  @override
  String get dirFaceU => 'အပေါ်တန်း';

  @override
  String get dirFaceD => 'အောက်တန်း';

  @override
  String get dirFaceF => 'ရှေ့မျက်နှာ';

  @override
  String get dirFaceB => 'နောက်မျက်နှာ';

  @override
  String get dirMiddle => 'အလယ်အလွှာ';

  @override
  String get dirWholeCube => 'ကုဗတစ်ခုလုံး';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face၊ အလွှာ $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face၊ အလွှာ $depth ထပ်';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face၊ အလွှာ $near–$far';
  }

  @override
  String get dirUp => 'အပေါ်';

  @override
  String get dirDown => 'အောက်';

  @override
  String get dirLeft => 'ဘယ်';

  @override
  String get dirRight => 'ညာ';

  @override
  String get dirClockwise => 'နာရီလက်တံအတိုင်း';

  @override
  String get dirCounter => 'နာရီလက်တံ ပြောင်းပြန်';

  @override
  String get dirBackClockwise => 'နောက်မှကြည့်လျှင် နာရီလက်တံအတိုင်း';

  @override
  String get dirBackCounter => 'နောက်မှကြည့်လျှင် နာရီလက်တံ ပြောင်းပြန်';

  @override
  String get dirHalf => 'နှစ်ဆလှည့် (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'တစ်ဆင့်ချင်း ရောမွှေ';

  @override
  String get dailyScrambleGuide => '3D ရောမွှေ လမ်းညွှန်';

  @override
  String get dailyShowMoves => 'စာသား လှုပ်ရှားမှုများ ပြ';

  @override
  String get dailyHideMoves => 'စာသား လှုပ်ရှားမှုများ ဖျောက်';

  @override
  String get dailyScrambleGuideTitle => 'ရောမွှေ လမ်းညွှန်';

  @override
  String get phaseDailyScramble => 'ဒီနေ့ ကုဗကို ရောမွှေ';

  @override
  String get explainDailyScramble =>
      'ဖြေရှင်းပြီးသား ကုဗမှ စပါ၊ အဖြူ အပေါ်၊ အစိမ်း ရှေ့တွင်ထားပြီး လှည့်ခြင်းတိုင်းကို သင့်ကုဗအစစ်ပေါ်တွင် လိုက်လုပ်ပါ။';

  @override
  String get stageCenters => 'အလယ်အကွက်များ ဖွဲ့';

  @override
  String get stageEdges => 'အပြင်နှင့် အတွင်း အနားများ တွဲ';

  @override
  String get stageParity => 'Parity ဖြေရှင်းခြင်း';

  @override
  String get stageCrown1 => 'ပထမ အလွှာ (အဖြူ)';

  @override
  String get stageCrown2 => 'ဒုတိယ အလွှာ';

  @override
  String get stageCrown3 => 'တတိယ အလွှာ (အဝါ)';

  @override
  String get stageOrient => 'အပိုင်းများ ညှိ';

  @override
  String get stageFinish => 'ကုဗကို အပြီးသတ်';

  @override
  String get stageAsThree => '3×3 ကဲ့သို့ ဖြေရှင်း';

  @override
  String get stageTwoByTwo => '2×2 ကို ဖြေရှင်း';

  @override
  String stageHeader(int number, int total, String title) {
    return 'အဆင့် $number / $total- $title';
  }

  @override
  String get solveAllStagesDone => 'အဆင့်အားလုံး ပြီးပါပြီ။ တော်လိုက်တာ။';

  @override
  String get trackFiveByFive => '5×5 Professor\'s Cube';

  @override
  String get trackSixBySix => '6×6 ကုဗ';

  @override
  String get lessonFiveIntro => '5×5 နှင့် မိတ်ဆက်';

  @override
  String get lessonFiveIntroDesc =>
      'ပုံသေအလယ်များ၊ အလယ်တန်းများ၊ အလယ်အနားများနှင့် အတောင်များ။';

  @override
  String get introGoalFiveIntro =>
      '5×5 ကို သိကျွမ်းပါ- ပုံသေအလယ်များ၊ အလယ်တန်းများ၊ အလယ်အနားများနှင့် အတောင်များ။';

  @override
  String get introHowFiveIntro =>
      'မျက်နှာတစ်ခုစီ၏ အလယ်ဗဟိုသည် ဘယ်တော့မှ မရွေ့ပါ။\nအနားတစ်ခုစီသည် အလယ်အပိုင်း တစ်ခုနှင့် အတောင် နှစ်ခု ဖြစ်သည်။\nအတွင်းအလွှာများက အပြင်ကို မထိဘဲ အပိုင်းများကို ရွှေ့သည်။';

  @override
  String get introHoldFiveIntro =>
      'စိတ်ကြိုက်ကိုင်ပါ- 5×5 တွင် မျက်နှာတိုင်း၏ အလယ်ဗဟို မရွေ့သဖြင့် ၎င်းက အရောင်ကို ပြသည်။';

  @override
  String get introWhyFiveIntro =>
      'မရွေ့သောအလယ်များက အရောင်စနစ်ကို သတ်မှတ်သဖြင့် အလယ်များကို အစီအစဉ်မှား မဖွဲ့နိုင်ပါ။';

  @override
  String get lessonFiveCenters => '5×5 အလယ်များ';

  @override
  String get lessonFiveCentersDesc =>
      'အလယ်တစ်ခုစီကို သုံးခုတန်းများဖြင့် ဖွဲ့ပါ။';

  @override
  String get introGoalFiveCenters =>
      'မျက်နှာတိုင်း၏ 3×3 အလယ်အကွက်ကို အရောင်တစ်မျိုးတည်းဖြင့် ဖွဲ့ပါ။';

  @override
  String get introHowFiveCenters =>
      'မရွေ့သော အလယ်အပိုင်းမှ စပါ- အရောင်ကို ၎င်းက သတ်မှတ်သည်။\nသုံးခုတန်း ဘားများဖွဲ့ပြီး အတွင်းအလွှာဖြင့် ထိုးသွင်းပါ။\nဘားကို ထည့်သော လှည့်ကွက်က ပြီးသောအလယ်ကိုလည်း ပြန်ထားပေးသည်။';

  @override
  String get introHoldFiveCenters =>
      'ဖွဲ့နေသောအလယ် ရှေ့ သို့မဟုတ် အပေါ်တွင်၊ ပြီးသောအလယ်များ အောက်၊ ဘယ် သို့မဟုတ် ညာ။';

  @override
  String get introWhyFiveCenters =>
      'အလွှာဝင်၊ အပေါ်လှည့်၊ အလွှာပြန်- ဘားသွင်းသော အလွှာက ပြီးသောအလယ်များကိုလည်း ပြန်ထားသည်။';

  @override
  String get lessonFiveEdges => '5×5 အနားများ';

  @override
  String get lessonFiveEdgesDesc =>
      'အတောင်နှစ်ခုကို ၎င်းတို့၏ အလယ်အနားနှင့် ပေါင်းပါ။';

  @override
  String get introGoalFiveEdges =>
      'အနား ၁၂ ခုလုံး အပိုင်းတစ်ခုတည်းကဲ့သို့ မြင်ရစေရန် အလယ်အနားတစ်ခုစီကို ၎င်း၏ အတောင်နှစ်ခုနှင့် ပေါင်းပါ။';

  @override
  String get introHowFiveEdges =>
      'ရှေ့တွင် အတောင်တိုင်းကို ၎င်း၏ အလယ်အနားနှင့် ကိုက်ပါ။\nအတွင်းအလွှာကို လှည့်၊ မပြီးသောအနားကို လဲထည့်၊ ပြန်လှည့်ပါ။\nနောက်ဆုံးအနားများအတွက်- အလွှာ၊ လှန်၊ အလွှာ။';

  @override
  String get introHoldFiveEdges =>
      'ဖွဲ့နေသောအနား ရှေ့တွင်၊ ပြီးသောအနားများ အပေါ်နှင့်အောက် အလွှာတွင် သိမ်းထား။';

  @override
  String get introWhyFiveEdges =>
      'အတွင်းအလွှာကို ဖွင့်ပိတ်ခြင်းက အတောင်များကို ဆက်ပေးပြီး အလယ်နှင့် သိမ်းထားသောအနားများ ပြန်ရောက်လာသည်။';

  @override
  String get lessonFiveSolve => '5×5 ကို 3×3 ကဲ့သို့ ဖြေရှင်း';

  @override
  String get lessonFiveSolveDesc => '3×3 ကဲ့သို့ အလွှာလိုက် ပြီးအောင်လုပ်ပါ။';

  @override
  String get introGoalFiveSolve =>
      'လျှော့ချပြီးသော 5×5 ကို 3×3 ကဲ့သို့ အပြင်လှည့်ကွက်များဖြင့်သာ အလွှာလိုက် ဖြေပါ။';

  @override
  String get introHowFiveSolve =>
      'ယခုမှစ၍ အပြင်လှည့်ကွက်သာ၊ မဟုတ်လျှင် တွဲပြီးအနားများ ကွဲသွားမည်။\nအဖြူကြက်ခြေနှင့် ထောင့်များ၊ အလယ်အလွှာ၊ ထို့နောက် အဝါအလွှာ။\nမရွေ့သော အလယ်များက မျက်နှာတိုင်း၏ အရောင်ကို ပြသည်။';

  @override
  String get introHoldFiveSolve =>
      'ပထမအလွှာ၏အရောင် အောက်တွင်၊ 3×3 နှင့် အတူတူ၊ ထည့်မည့်ထောင့် ရှေ့-ညာ။';

  @override
  String get introWhyFiveSolve =>
      'အတွင်းလှည့်ကွက်များက အလယ်နှင့်အနားများကို ထပ်ခွဲမည်၊ အပြင်လှည့်ကွက်များက အတုံးတိုင်းကို 3×3 အပိုင်းတစ်ခုအဖြစ် ရွှေ့သည်။';

  @override
  String get lessonFiveParity => '5×5 အနား parity';

  @override
  String get lessonFiveParityDesc => 'အတောင်များ နေရာလဲနေသော အနားကို ပြင်ပါ။';

  @override
  String get introGoalFiveParity =>
      'အပြင်အတောင်နှစ်ခု နေရာလဲနေသော အနားတစ်ခုကို ပြင်ပါ- 5×5 ၏ တစ်ခုတည်းသော parity ဖြစ်သည်။';

  @override
  String get introHowFiveParity =>
      'လှန်နေပုံရသော နောက်ဆုံးအနားတစ်ခုအဖြစ် ပေါ်လာသည်။\nအတွင်းအလွှာသုံး ရှည်သောပြင်ဆင်မှုကို တစ်ကြိမ်လုပ်ပါ။\n5×5 တွင် PLL parity မရှိပါ။';

  @override
  String get introHoldFiveParity =>
      'နောက်ဆုံးအလွှာ အပေါ်၊ အတောင်လဲနေသောအနား အပေါ်အလွှာ၏ ရှေ့တွင်။';

  @override
  String get introWhyFiveParity =>
      '5×5 တွင် အနားတစ်ခု၏ အပြင်အတောင်နှစ်ခုသာ လဲနိုင်သဖြင့် ဖော်မြူလာတစ်ခုဖြင့် လုံလောက်သည်။';

  @override
  String get lessonSixIntro => '6×6 နှင့် မိတ်ဆက်';

  @override
  String get lessonSixIntroDesc =>
      'ပုံသေ အလယ်မရှိဘဲ အနားတိုင်းတွင် အပိုင်း လေးခု။';

  @override
  String get introGoalSixIntro =>
      '6×6 ကို သိကျွမ်းပါ- မျက်နှာတစ်ခုလျှင် အလယ်အပိုင်း ဆယ့်ခြောက်ခုနှင့် အနားတစ်ခုလျှင် အပိုင်း လေးခု။';

  @override
  String get introHowSixIntro =>
      'ပုံသေ အလယ် မရှိပါ- ဖွဲ့ရင်း အရောင်များကို သင်ရွေးသည်။\nအနားတစ်ခုစီတွင် အပြင်နှင့် အတွင်း အတောင်များ ရှိသည်။\nနှစ်ထပ်လှည့်ခြင်းက အလွှာ သုံးခုအထိ ရွှေ့နိုင်သည်။';

  @override
  String get introHoldSixIntro =>
      'အစတွင် စိတ်ကြိုက်- 4×4 ကဲ့သို့ 6×6 တွင်လည်း မရွေ့သောအလယ် မရှိ။';

  @override
  String get introWhySixIntro =>
      '4×4 နှင့် 5×5 ဖြေတတ်လျှင် 6×6 သည် အတုံးပိုကြီးသော တူညီသည့် လျှော့ချနည်းသာ ဖြစ်သည်။';

  @override
  String get lessonSixCenters => '6×6 အလယ်များ';

  @override
  String get lessonSixCentersDesc =>
      'လေးခုတန်းများဖြင့် 4×4 အလယ်များကို ဖွဲ့ပါ။';

  @override
  String get introGoalSixCenters =>
      'မျက်နှာတိုင်း၏ 4×4 အလယ်အကွက်ကို အရောင်တစ်မျိုးတည်းဖြင့် ဖွဲ့ပါ။';

  @override
  String get introHowSixCenters =>
      'ထောင့်တစ်ခုတွင် အရောင်အစီအစဉ်ကို အရင်စစ်ပါ- မရွေ့သော အလယ် မရှိပါ။\nလေးခုတန်း ဘားများဖွဲ့ပြီး ဆက်ပါ။\nနောက်ဆုံးအလယ်နှစ်ခုတွင် တစ်ခုချင်းရွှေ့ပါ- အလွှာ၊ အပေါ်၊ ပြန်။';

  @override
  String get introHoldSixCenters =>
      'ဖွဲ့နေသောမျက်နှာ ရှေ့တွင်၊ ပြီးသောအလယ်များ ဘယ်၊ ညာ သို့မဟုတ် အောက်။';

  @override
  String get introWhySixCenters =>
      'ဘားများကို အတွင်းအလွှာဖြင့် ဆက်ပြီး အလွှာတိုင်းကို ပြန်လှည့်သဖြင့် ပြီးသောအလယ်များ မပျက်ပါ။';

  @override
  String get lessonSixEdges => '6×6 အနားများ';

  @override
  String get lessonSixEdgesDesc => 'အနားတိုင်း၏ အပိုင်း လေးခုကို စုပါ။';

  @override
  String get introGoalSixEdges =>
      '6×6 တွင် သန့်ရှင်းသော အနား ၁၂ ခု ရှိစေရန် အနားတစ်ခုစီ၏ အပိုင်း လေးခုကို စုပါ။';

  @override
  String get introHowSixEdges =>
      'အနားတစ်ခု၏ အပြင်နှင့် အတွင်း အတောင်များကို ရှေ့တွင် တန်းစီပါ။\nနက်သော ကျယ်အလွှာက အနားကို အဝင်အထွက် လုပ်ပေးသည်။\nအပိုင်းတစ်ခု ထုတ်ရန် ပြီးသောအနားကို ဘယ်တော့မှ မဖျက်ပါနှင့်။';

  @override
  String get introHoldSixEdges =>
      'ဖွဲ့နေသောအနား ရှေ့တွင်၊ ပြီးသောအနားများ အပေါ်နှင့်အောက်တွင် ထား။';

  @override
  String get introWhySixEdges =>
      'နက်သော ကျယ်လှည့်ကွက်က အလယ်များကို ဖယ်ပေးပြီး အတောင်များ တွေ့စေကာ ပြန်ထားသည်။';

  @override
  String get lessonSixSolve => '6×6 ကို 3×3 ကဲ့သို့ ဖြေရှင်း';

  @override
  String get lessonSixSolveDesc => '3×3 ကဲ့သို့ အလွှာလိုက် ပြီးအောင်လုပ်ပါ။';

  @override
  String get introGoalSixSolve =>
      'လျှော့ချပြီးသော 6×6 ကို 3×3 ကဲ့သို့ အပြင်လှည့်ကွက်များဖြင့်သာ အလွှာလိုက် ဖြေပါ။';

  @override
  String get introHowSixSolve =>
      'ယခုမှစ၍ အပြင်လှည့်ကွက်သာ- အတွင်းအလွှာက အလယ် သို့မဟုတ် အနားကို ဖျက်မည်။\nသင်ဖွဲ့ထားသော အလယ်များက မျက်နှာတိုင်း၏ အရောင်ကို ပြသည်။\nအဖြူကြက်ခြေနှင့် ထောင့်များ၊ အလယ်အလွှာ၊ ထို့နောက် အဝါအလွှာ။';

  @override
  String get introHoldSixSolve =>
      'ပထမအလွှာ၏အရောင် အောက်တွင်၊ 3×3 နှင့် အတူတူ၊ ထည့်မည့်ထောင့် ရှေ့-ညာ။';

  @override
  String get introWhySixSolve =>
      'အပြင်လှည့်ကွက်များက 4×4 အလယ်တိုင်းနှင့် အနားတိုင်းကို အပိုင်းတစ်ခုအဖြစ် ရွှေ့သည်၊ 3×3 နှင့် အတူတူ။';

  @override
  String get lessonSixParity => '6×6 parity';

  @override
  String get lessonSixParityDesc =>
      'အနားတစ်ခု ပြောင်းပြန် သို့မဟုတ် အနားနှစ်ခု နေရာလဲ။';

  @override
  String get introGoalSixParity =>
      '3×3 တွင် ဘယ်တော့မှ မရှိသော 6×6 အခြေအနေ နှစ်ခုကို ပြင်ပါ- အနားတစ်ခု ပြောင်းပြန် သို့မဟုတ် အနားနှစ်ခု နေရာလဲ။';

  @override
  String get introHowSixParity =>
      'ပိတ်မိသည်အထိ 3×3 ကဲ့သို့ ဖြေပါ။\nအနားတစ်ခု လှန်နေလျှင်- 3Rw သုံး ရှည်သောပြင်ဆင်မှု။\nအနားနှစ်ခု နေရာလဲလျှင်- အတွင်း နှစ်ချက်လှည့် တိုသောပြင်ဆင်မှု။';

  @override
  String get introHoldSixParity =>
      'နောက်ဆုံးအလွှာ အပေါ်။ လှန်နေသောအနား ရှေ့တွင်၊ နှစ်ခုလဲလျှင် ရှေ့နှင့်နောက်။';

  @override
  String get introWhySixParity =>
      '4×4 ကဲ့သို့ 6×6 လည်း အနားတစ်ခုလှန် သို့မဟုတ် နှစ်ခုလဲဖြင့် ပြီးနိုင်သည်၊ အတွင်းအလွှာ ဖော်မြူလာများက ၎င်းကိုသာ ပြင်ပြီး ကျန်တာကို ထိန်းထားသည်။';

  @override
  String get stepFivePieces => '5×5 ၏ အပိုင်းများ';

  @override
  String get stepFivePiecesBody =>
      'မျက်နှာတိုင်း၏ အလယ်ဗဟိုအပိုင်း မရွေ့သဖြင့် အရောင်စနစ် မှားမည်မဟုတ်ပါ။ ၎င်းပတ်လည်တွင် အလယ်အပိုင်း ရှစ်ခုရှိပြီး ထောင့်-အလယ်နှင့် အနား-အလယ်တို့ အမျိုးအစား ဘယ်တော့မှ မလဲပါ။ အနားတိုင်းသည် အလယ်အပိုင်းတစ်ခုနှင့် အတောင်နှစ်ခု ဖြစ်သည်။';

  @override
  String get stepFiveSlices => 'လှည့်ခြင်း သုံးမျိုး';

  @override
  String get stepFiveSlicesBody =>
      'အပြင်လှည့်ခြင်းက မျက်နှာတစ်ခုကို ရွှေ့သည်။ နှစ်ထပ်လှည့်ခြင်းက မျက်နှာနှင့် ၎င်းနောက်ရှိ အလွှာကို ရွှေ့သည်။ အတွင်းလှည့်ခြင်းက အတွင်းရှိ အလွှာကိုသာ ရွှေ့သည်- အပြင်ကို မထိဘဲ အပိုင်းများ နေရာပြောင်းပုံ ဖြစ်သည်။';

  @override
  String get stepFiveCenterBar => 'အလယ်တန်းများ';

  @override
  String get stepFiveCenterBarBody =>
      'အရောင်တူ အလယ်အပိုင်း သုံးခုကို တန်းစီပြီး အတွင်းအလွှာဖြင့် ထိုးသွင်း၊ အပေါ်ကိုလှည့်ကာ အလွှာကို ပြန်လှည့်ပါ- ဘားသွင်းသော လှည့်ကွက်က ပြီးသောအလယ်ကိုလည်း ပြန်ထားသည်။ ဘားသုံးခုသည် အလယ်တစ်ခု ဖြစ်သည်။';

  @override
  String get stepFiveCenterSwap => 'မပျက်စေဘဲ နေရာလဲ';

  @override
  String get stepFiveCenterSwapBody =>
      'အလယ်အပိုင်း တစ်ခုတည်းကို ရွှေ့ရန်- အတွင်းအလွှာ လှည့်၊ အပေါ်လှည့်၊ အလွှာကို နောက်ပြန်၊ အပေါ်ကို ပြန်လှည့်ပါ။ ပြီးသားအလယ်များ အမြဲ ပြန်ကောင်းသည်။';

  @override
  String get stepFiveEdgePair => 'အတောင်များကို အလယ်အနားနှင့် တွဲ';

  @override
  String get stepFiveEdgePairBody =>
      'ရှေ့တွင် အတောင်တစ်ခုကို ၎င်း၏ အလယ်အနားဘေး တန်းစီပြီး အတွင်းအလွှာကို ချ၊ trigger တိုဖြင့် မပြီးသောအနားကို လဲထည့်ကာ အတွင်းအလွှာကို ပြန်တင်ပါ။';

  @override
  String get stepFiveEdgeLast => 'နောက်ဆုံး အနားများ';

  @override
  String get stepFiveEdgeLastBody =>
      'လဲထည့်စရာ အနားလွတ် မကျန်တော့လျှင် အလွှာ၊ လှန်၊ အလွှာ ကို သုံးပါ- ကျယ်လှည့်ကွက်၊ trigger တိုနှင့် ကျယ်လှည့်ကွက်ပြန်တို့က ပြီးသောအနားများကို မဖျက်ဘဲ နောက်ဆုံးအနားများကို တွဲပေးသည်။';

  @override
  String get stepFiveAsThree => 'ယခု 3×3 ဖြစ်သွားပြီ';

  @override
  String get stepFiveAsThreeBody =>
      'အလယ်နှင့်အနားများ ပြီးလျှင် 5×5 သည် 3×3 အကြီးကဲ့သို့ ဖြစ်သည်။ အပြင်လှည့်ကွက်သာ သုံး၍ အလွှာလိုက်- အဖြူကြက်ခြေနှင့် ထောင့်များ၊ အလယ်အလွှာ၊ ထို့နောက် အဝါအလွှာ။ 5×5 တွင် PLL parity မရှိပါ။';

  @override
  String get stepFiveEdgeParity => 'နောက်ဆုံးအနား၏ အတောင်များကို နေရာလဲ';

  @override
  String get stepFiveEdgeParityBack => 'ပျက်နေသော အနား နောက်ဘက်တွင်';

  @override
  String get stepFiveEdgeParityBody =>
      'တခါတရံ နောက်ဆုံးအနား၏ အပြင်အတောင်နှစ်ခု လဲနေ၍ လှန်နေပုံရသည်- 5×5 ၏ တစ်ခုတည်းသော parity ဖြစ်သည်။ အပေါ်အလွှာ၏ ရှေ့တွင်ထားပြီး အတွင်းအလွှာ ဖော်မြူလာကို တစ်ကြိမ်လုပ်ပါ၊ ကျန်အားလုံး နေရာပြန်ရောက်သည်။';

  @override
  String get stepSixPieces => '6×6 ၏ အပိုင်းများ';

  @override
  String get stepSixPiecesBody =>
      '4×4 ကဲ့သို့ 6×6 တွင် မရွေ့သောအလယ် မရှိ- အလယ်အပိုင်း ဆယ့်ခြောက်ခုက မျက်နှာတိုင်း၏ အရောင်ကို ဖွဲ့သဖြင့် ထောင့်တစ်ခုတွင် အရောင်အစီအစဉ်ကို အရင်စစ်ပါ။ အနားတိုင်းတွင် အတောင်လေးခု- အပြင်နှစ်ခု၊ အတွင်းနှစ်ခု။';

  @override
  String get stepSixSlices => 'ပိုနက်သော အလွှာများကို လှည့်ခြင်း';

  @override
  String get stepSixSlicesBody =>
      'နှစ်ထပ်လှည့်ခြင်းက မျက်နှာတစ်ခုမှ အလွှာ နှစ်ခု သို့မဟုတ် သုံးခုကို ရွှေ့နိုင်သည်။ ဒုတိယ သို့မဟုတ် တတိယ အတွင်းအလွှာများသည် အလယ်နှင့် အနားများအတွက် ကိရိယာများ ဖြစ်သည်။';

  @override
  String get stepSixCenterBar => 'လေးခုတန်းများ';

  @override
  String get stepSixCenterBarBody =>
      'အရောင်တူ အလယ်အပိုင်း လေးခုစီ တန်းများဖွဲ့ပြီး အတွင်းအလွှာ လှည့်ကွက်များဖြင့် ဘေးချင်းကပ်ကာ အလွှာတိုင်းကို ပြန်လှည့်ပါ၊ မျက်နှာသည် အရောင်တစ်ရောင်တည်း 4×4 အတုံး ဖြစ်သည်အထိ။';

  @override
  String get stepSixCenterSwap => 'တစ်ကြိမ်လျှင် အပိုင်းတစ်ခု ရွှေ့';

  @override
  String get stepSixCenterSwapBody =>
      'တတိယအလွှာကို လှည့်၊ အပေါ်ကို လှည့်၊ ပြန်၊ အပေါ်ပြန်- အလယ်အပိုင်း တစ်ခုရွှေ့ပြီး ပြီးသောအလယ်များ ပြန်ရောက်သည်။ ဘားမဝင်တော့သော နောက်ဆုံးအလယ်နှစ်ခုတွင် သုံးပါ။';

  @override
  String get stepSixEdgePair => 'အပိုင်း လေးခု၊ အနား တစ်ခု';

  @override
  String get stepSixEdgePairBody =>
      'နက်သော ကျယ်အလွှာဖြင့် အနားတစ်ခု၏ အတောင်လေးခုကို ရှေ့တွင်စုပြီး trigger တိုဖြင့် မပြီးသောအနားကို လဲထည့်ကာ ကျယ်အလွှာကို ပြန်လှည့်ပါ။';

  @override
  String get stepSixEdgeLast => 'နောက်ဆုံး အနားများ';

  @override
  String get stepSixEdgeLastBody =>
      'နက်သော ကျယ်လှည့်ကွက်နှင့် ၎င်း၏ပြန်လှည့်ကွက်ကြားတွင် trigger တိုဖြင့် နောက်ဆုံးအနားများကို တွဲပါ၊ ပြီးသောအနားများ တွဲလျက်ရှိနေမည်။ အပိုင်းတစ်ခု ထုတ်ရန် ပြီးသောအနားကို ဘယ်တော့မှ မဖျက်ပါနှင့်။';

  @override
  String get stepSixAsThree => 'ယခု 3×3 ဖြစ်သွားပြီ';

  @override
  String get stepSixAsThreeBody =>
      '4×4 အလယ်များနှင့် တွဲပြီးအနားများဖြင့် 6×6 ကို 3×3 ကဲ့သို့ အပြင်လှည့်ကွက်သာဖြင့် အလွှာလိုက် ဖြေပါ။ အဆုံးတွင် အနားတစ်ခုလှန် သို့မဟုတ် နှစ်ခုလဲသည်မှာ parity ဖြစ်ပြီး အမှားမဟုတ်ပါ။';

  @override
  String get stepSixOllParity => 'အနားတစ်ခု ပြောင်းပြန်';

  @override
  String get stepSixOllParityBody =>
      'နောက်ဆုံးအလွှာတွင် လှန်နေပုံရသော အနားတစ်ခုတည်းသည် parity ဖြစ်သည်။ အပေါ်အလွှာ၏ ရှေ့တွင်ထားပြီး ရှည်သောပြင်ဆင်မှုကို လုပ်ပါ- ၎င်းက အတောင်လေးခုလုံးကို လှန်ပြီး အပေါ် ဘယ်-ညာ အနားများကိုလည်း လဲကာ ပထမ အလွှာနှစ်ခုကို မထိပါ။';

  @override
  String get stepSixPllParity => 'အနားနှစ်ခု နေရာလဲ';

  @override
  String get stepSixPllParityBody =>
      'အဆုံးတွင် အနားနှစ်ခု လဲနေပုံရလျှင် ၎င်းတို့ကို အပေါ်အလွှာ၏ ရှေ့နှင့်နောက်တွင်ထားပြီး အတွင်း နှစ်ချက်လှည့် တိုသောပြင်ဆင်မှုကို လုပ်ပါ- အနားနှစ်ခု၏ အတောင်လေးခုလုံး နေရာလဲသည်။';

  @override
  String get stepSixWingRule => 'အတောင် လေးခုလား၊ နှစ်ခုလား။';

  @override
  String get stepSixWingRuleBody =>
      '6×6 ၏ အနားတစ်ခုသည် အတောင် 4 ခုဖြင့် ဖွဲ့စည်းထားသည်။ လှန်နေပုံရသော အနားကို မပြင်မီ သေချာကြည့်ပါ- အတောင် 4 ခုလုံး လှန်နေလျှင် ပုံမှန် အလွှာ 3 ခု OLL parity ကို သုံးပါ၊ အတွင်းအတောင် 2 ခုသာ လှန်နေလျှင် အတွင်းအတောင် parity ကို သုံးပါ။ ကုဗတုံးသည် အတွင်းအတောင် အခြေအနေကို ပြထားသည်။';

  @override
  String get stepSixInnerWingParity => 'အတွင်းအတောင် နှစ်ခု လှန်နေသည်';

  @override
  String get stepSixInnerWingParityBody =>
      'ဤနေရာတွင် ရှေ့အပေါ်အနား၏ အပြင်အတောင်များ မှန်နေပြီး အတွင်းအတောင် 2 ခုသာ လှန်နေသည်။ ထိုအနားကို အပေါ်အလွှာ၏ ရှေ့တွင်ထားပြီး တတိယ အလွှာပါးများ (3R, 3L) ကိုသာ လှည့်ပါ- အတွင်းအတောင်များ ပြန်မှန်လာပြီး ကျန်ကုဗတုံး ဖြေရှင်းပြီးအတိုင်း ရှိနေမည်။';

  @override
  String get stageTwoFirstLayer => 'အောက်အလွှာကို ဖွဲ့';

  @override
  String get stageTwoTopColor => 'အပေါ်ကို အရောင်တစ်မျိုးတည်း ဖြစ်စေ';

  @override
  String get stageTwoFinish => 'ထောင့်များကို အပြီးသတ်';

  @override
  String get explainTwoFirstLayer =>
      'အောက်အလွှာကို ပြီးအောင်လုပ်ပါ- ၎င်း၏ထောင့် လေးခုသည် အချင်းချင်းနှင့် ဘေးအရောင်များနှင့် ကိုက်ညီရမည်။';

  @override
  String get explainTwoTopColor =>
      'အောက်အလွှာကို ထိန်းထားရင်း အပေါ်စတစ်ကာ လေးခုလုံး အရောင်တူသည်အထိ အပေါ်ကို လှည့်ပါ။';

  @override
  String get explainTwoFinish =>
      'ကုဗကို အပြီးသတ်ရန် နောက်ဆုံးထောင့်များကို နေရာချပါ။';

  @override
  String get tabSolve => 'ဖြေရှင်း';

  @override
  String get tabScan => 'စကင်ဖတ်';

  @override
  String get tabAcademy => 'အကယ်ဒမီ';

  @override
  String get tabTrain => 'လေ့ကျင့်';

  @override
  String get openCubeSolver => '3D ကုဗနှင့် ဖြေရှင်းစနစ် ဖွင့်';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'လေ့ကျင့်ရေး';

  @override
  String get trainSubtitle => 'နေ့တိုင်း သင့်စွမ်းရည်ကို သွေးပါ။';

  @override
  String get settings => 'ဆက်တင်များ';

  @override
  String get settingsSoundHaptics => 'အသံနှင့် တုန်ခါမှု';

  @override
  String get settingsSoundHapticsDesc =>
      'ကုဗကို လှည့်သည့်အခါ ကလစ်သံနှင့် တုန်ခါမှု။';

  @override
  String get settingsAnimationSpeed => 'မူလ ကာတွန်းအမြန်နှုန်း';

  @override
  String get settingsAnimationSpeedDesc =>
      'လှုပ်ရှားမှုများ ဖွင့်သည့်အခါ ကုဗ လှည့်ပုံ အမြန်နှုန်း။';

  @override
  String get settingsResetProgress => 'တိုးတက်မှုကို ပြန်စ';

  @override
  String get settingsResetProgressDesc =>
      'ပြီးသော အကယ်ဒမီ သင်ခန်းစာများနှင့် နေ့စဉ် ဆက်တိုက်ရက်ကို ဖျက်ပါ။';

  @override
  String get resetProgressTitle => 'တိုးတက်မှုအားလုံးကို ပြန်စမလား။';

  @override
  String get resetProgressBody =>
      'ပြီးသော သင်ခန်းစာများနှင့် နေ့စဉ် ဆက်တိုက်ရက်ကို ဖျက်ပါမည်။ ပြန်ပြင်၍ မရပါ။';

  @override
  String get resetProgressDone => 'တိုးတက်မှုကို ပြန်စပြီးပါပြီ။';

  @override
  String get cancel => 'မလုပ်တော့';

  @override
  String get settingsPrivacyAds => 'ကိုယ်ရေးလုံခြုံမှုနှင့် ကြော်ငြာ';

  @override
  String get settingsPrivacyAdsDesc =>
      'ကြော်ငြာ သဘောတူညီချက် ရွေးချယ်မှုများကို ပြန်ကြည့် သို့မဟုတ် ပြောင်းပါ။';

  @override
  String get playbackPrevious => 'နောက်သို့';

  @override
  String get playbackNext => 'ရှေ့သို့';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'လှုပ်ရှားမှု $count ကြိမ်ဖြင့် ဖြေရှင်းပြီး။',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'နောက်ဗားရှင်းကို အတူ ပုံဖော်ကြစို့';

  @override
  String get feedbackBody =>
      'လုပ်ဆောင်ချက်တစ်ခု အကြံပြုချင်သလား၊ CubeMentor ၏ နောက်ဗားရှင်းကို လွှမ်းမိုးချင်သလား။ ဤလိပ်စာသို့ ရေးပို့ပါ-';

  @override
  String get feedbackEmailCopied =>
      'အီးမေးလ်အက်ပ် မတွေ့သဖြင့် လိပ်စာကို ကလစ်ဘုတ်သို့ ကူးထားပေးပါပြီ။';

  @override
  String get adWatchToUnlock => 'ကြော်ငြာ ကြည့်';

  @override
  String get adLoading => 'ဗီဒီယိုတို ဖွင့်နေသည်…';

  @override
  String get adRewardNotEarned => 'ဖွင့်ရန် ဗီဒီယိုကို အဆုံးထိ ကြည့်ပါ။';

  @override
  String get adUnavailableFreePass =>
      'ယခု ဗီဒီယို မရှိပါ — ဤတစ်ကြိမ် အခမဲ့ ဖွင့်ပေးလိုက်ပါပြီ။';

  @override
  String get settingsPrivacyAdsError =>
      'ကိုယ်ရေးလုံခြုံမှု ရွေးချယ်စရာများကို ဖွင့်၍ မရပါ။ နောက်မှ ထပ်စမ်းပါ။';

  @override
  String get celebrateAnon => 'တော်လိုက်တာ။';

  @override
  String get celebrateCubeSolved => 'ကုဗ ဖြေရှင်းပြီးပါပြီ။';

  @override
  String get celebrateDailyDone => 'နေ့စဉ် စိန်ခေါ်မှု ပြီးပါပြီ။';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit ကြိမ်',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'မည်သည့် ရောမွှေမှုကိုမဆို လှုပ်ရှားမှု $limit ကြိမ် သို့မဟုတ် ထိုထက်နည်း၍ ဖြေရှင်းနိုင်သည်',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'ယခု မဟုတ်သေး';

  @override
  String get settingsColorScheme => 'ကုဗ အရောင်စနစ်';

  @override
  String get colorSchemeWestern => 'အနောက်တိုင်း';

  @override
  String get colorSchemeJapanese => 'ဂျပန်';

  @override
  String get colorSchemeWesternDesc =>
      'အဖြူနှင့် အဝါ ဆန့်ကျင်ဘက်၊ အပြာနှင့် အစိမ်း ဆန့်ကျင်ဘက်';

  @override
  String get colorSchemeJapaneseDesc =>
      'အဖြူနှင့် အပြာ ဆန့်ကျင်ဘက်၊ အဝါနှင့် အစိမ်း ဆန့်ကျင်ဘက်';

  @override
  String dailyYourTime(String time) {
    return 'သင့်အချိန်: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'ကုဗကို ကြည့်ရှုရန် $seconds စက္ကန့် ရှိသည်။ နောက်ပြန်ရေတွက်ရန် နှိပ်ပါ။';
  }

  @override
  String get timerInspectTapReady => 'ဖြေရှင်းရန် အသင့်ဖြစ်လျှင် နှိပ်ပါ';

  @override
  String timerInspectPlus2(int seconds) {
    return 'စစ်ဆေးချိန် $seconds စက္ကန့် ကျော်သွား၍ နာရီ အလိုအလျောက် စတင်သည်- +2 စက္ကန့် ဒဏ်';
  }

  @override
  String timerAvgOf(int count) {
    return '$count ကြိမ် ပျမ်းမျှ';
  }

  @override
  String get timerAvgNote =>
      'ပျမ်းမျှတွင် အကောင်းဆုံးနှင့် အဆိုးဆုံး အချိန်ကို ဖယ်ထားသည်';

  @override
  String get timerPbSub => 'အကောင်းဆုံး တစ်ကြိမ်';

  @override
  String get timerPlus2Caption => '+2 စက္ကန့် ဒဏ်';

  @override
  String get timerDnfCaption => 'မပြီးဆုံး (DNF)';

  @override
  String get timerDeleteCaption => 'ဤဖြေရှင်းမှုကို ဖျက်ရန်';

  @override
  String get patternBullsEye => 'ပစ်မှတ်';

  @override
  String get patternFramedCenter => 'ဘောင်ခတ် အလယ်';

  @override
  String get patternBlockCheckerboard => 'အကွက်ကြီး စစ်တုရင်';

  @override
  String get patternCubeInCubeInCube => 'ကုဗထဲ ကုဗထဲ ကုဗ';

  @override
  String get patternUnionJack => 'ယူနီယံဂျက်';

  @override
  String get patternKilt => 'ကစ်လ်';

  @override
  String get patternSixTs => 'T ခြောက်ခု';

  @override
  String get patternTwinPeaks => 'အမြင့်ထိပ် နှစ်ခု';

  @override
  String get patternSpiral => 'ခရုပတ်';

  @override
  String get patternTetris => 'တက်ထရစ်';

  @override
  String get patternSpots => 'အလယ် အစက်များ';

  @override
  String get patternStripes => 'အစင်းများ';

  @override
  String get patternAnaconda => 'အနာကွန်ဒါ';

  @override
  String get patternZigzag => 'ဇစ်ဇက်';

  @override
  String get patternFourSpots => 'အစက် လေးခု';

  @override
  String get patternGreenMamba => 'မာမ်ဘာ အစိမ်း';

  @override
  String get patternPlusMinus => 'အပေါင်း အနုတ်';

  @override
  String guideStepCounter(int current, int total) {
    return 'အဆင့် $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'လှည့်ကွက် $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'လှည့်ကွက် $current / $total';
  }

  @override
  String get dailyStep1Title => 'အဆင့် 1- သင့်ကုဗကို ရောမွှေပါ';

  @override
  String get dailyStep2Title => 'အဆင့် 2- ကုဗကို ဖြေရှင်းပါ';

  @override
  String dailyPersonalBest(String time) {
    return 'ကိုယ်ပိုင် အကောင်းဆုံး: $time';
  }

  @override
  String get dailyRecentDays => 'မကြာသေးမီ ရက်များ';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ဆက်တိုက် $count ရက်! အရမ်းတော်တယ်!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'ကုဗ ရောမွှေပြီးပါပြီ! ယခု ဖြေရှင်းပါ';

  @override
  String get dailyCongratsTitle => 'ဂုဏ်ယူပါတယ်!';

  @override
  String dailyCongratsBody(String time) {
    return 'ယနေ့ စိန်ခေါ်မှုကို $time ဖြင့် ဖြေရှင်းခဲ့သည်။';
  }

  @override
  String get dailyCongratsDone => 'စိန်ခေါ်မှုသို့ ပြန်သွားရန်';

  @override
  String patternsSizeChip(String size, int count) {
    return '$size • ပုံစံ $count ခု';
  }

  @override
  String get doubleTurnBadge => 'နှစ်ကြိမ်လှည့် · 180°';

  @override
  String get homeAcademy => 'အကယ်ဒမီ';

  @override
  String get homePatterns => 'မိုက်တဲ့ ပုံစံများ';

  @override
  String get homePractice => 'အချိန်တိုင်းနှင့် နေ့စဉ်';

  @override
  String get homeTapToPlay => '3D ဖြင့် ကစားရန် ကုဗကို တို့ပါ';

  @override
  String get homeScanSolveDesc => 'ကင်မရာ သို့ လက်ဖြင့်';

  @override
  String get homeAcademyDesc => 'အဆင့်လိုက် သင်ခန်းစာ';

  @override
  String get homePatternsDesc => 'လှပသော 3D ပုံစံများ';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ရက်',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'ယနေ့စိန်ခေါ်မှု စောင့်နေသည်';

  @override
  String get scanChoiceSubtitle => 'ဘယ်လို စတင်မလဲ?';

  @override
  String get scanChoiceCamera => 'ကင်မရာဖြင့် စကင်ဖတ်';

  @override
  String get scanChoiceCameraDesc =>
      'မျက်နှာတိုင်းကို ကင်မရာသို့ပြပြီး အဖြေရယူပါ။';

  @override
  String get academyAllSizes => 'အရွယ်အစား အားလုံး';

  @override
  String homeAcademyProgress(int done, int total) {
    return 'သင်ခန်းစာ $done / $total ပြီးပြီ';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total ပြီး';
  }

  @override
  String get lessonStageConcept => 'ရှင်းလင်း';

  @override
  String get lessonStageExamples => 'ဥပမာ';

  @override
  String get lessonStagePractice => 'လက်တွေ့';

  @override
  String get lessonStageNext => 'အောင်မြင်ပြီ!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'အဆင့် $index / $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'ဥပမာ $index / $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'လေ့ကျင့်ခန်း $index / $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return '$lesson သို့ တန်းသွားပါ။';
  }

  @override
  String get lessonFreePractice => 'လွတ်လပ်စွာ လေ့ကျင့်';

  @override
  String freePracticeBanner(String topic) {
    return 'လွတ်လပ်စွာ လေ့ကျင့်ပါ: ကုဗကို အစမှ $topic အထိ ဖြေရှင်းပါ!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return '$face အလယ်ရှိသော မျက်နှာကို မြှားအတိုင်း လှည့်ပါ။ အလယ်က နေရာမပြောင်း; ပတ်လည်အပိုင်းများသာ ရွေ့သည်။';
  }

  @override
  String cueTrigger(String front) {
    return 'ညာလက် trigger, $front ကို သင့်ဘက်မူ၍: ညာမျက်နှာ အပေါ်, အပေါ်ကို ဘယ်, ညာမျက်နှာ အောက်, အပေါ်ကို ညာသို့ ပြန်။';
  }

  @override
  String get cueTriggerBack =>
      'ဆက်တိုက် ခြောက်ကြိမ်မြောက် trigger က ကုဗကို မူလအတိုင်း အတိအကျ ပြန်ဖြစ်စေသည်။ ခြောက်က မှော်ဂဏန်း!';

  @override
  String cueSliceInner(String face) {
    return '$face မျက်နှာဘေးရှိ အတွင်းအလွှာကိုသာ လှည့်ပါ။ မျက်နှာကိုယ်တိုင် မရွေ့၍ အလယ်များ ကွဲသွားသည်။';
  }

  @override
  String cueSliceWide(String face) {
    return 'ကျယ်လှည့်: $face မျက်နှာနှင့် ဘေးအတွင်းအလွှာ အထူတစ်လွှာကဲ့သို့ အတူလှည့်သည်။';
  }

  @override
  String cueTurnCube(String top, String front) {
    return '$top အလယ် အပေါ်တွင်၊ $front အလယ် သင့်ဘက်မူရန် ကုဗတစ်ခုလုံးကို လှည့်ကိုင်ပါ။';
  }

  @override
  String get cueTurnTop =>
      'နောက် algorithm အတွက် ပြင်ဆင်ရန် မြှားအတိုင်း အပေါ်အလွှာကိုသာ လှည့်ပါ။';

  @override
  String get cueAlignTop =>
      'နောက်ဆုံးလှည့်ကွက်: အရောင်များ တန်းစီရန် အပေါ်အလွှာကို လှည့်ပါ။ ပြီးပြီ!';

  @override
  String cueCrossTop(String piece, String center) {
    return '$piece အနားသည် အပေါ်အလွှာတွင် ရှိသည်။ $center အလယ်၏ အပေါ်တည့်တည့် ရောက်သည်အထိ အပေါ်ကို လှည့်ပြီး ထိုမျက်နှာကို နှစ်ကြိမ်လှည့်၍ အောက်ချပါ။';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return '$piece အနားသည် အလယ်အလွှာတွင် ညပ်နေသည်။ အပေါ်သို့ တင်၊ $center အလယ်အပေါ် တန်းစီ၊ ပြီးမှ အောက်ချပါ။';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return '$piece အနားသည် နေရာမှန်တွင်ရှိသော်လည်း လှန်နေသည်- ၎င်း၏ အဖြူ ဘေးမူနေသည်။ ထုတ်ပြီး အဖြူ အပေါ်မူ၍ အပေါ်တင်ကာ $center အလယ်ဘေးသို့ ချပါ။';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'CFOP ပုံစံတွင် အောက်ကိုလည်း လှည့်နိုင်သည်။ $piece အနားကို ချပြီး $center အလယ်နှင့် ကိုက်အောင် အောက်ကို လှည့်ပါ။';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return '$piece ထောင့်သည် $a နှင့် $b ဘက်ကြားရှိ ၎င်းနေရာ၏ အပေါ်တည့်တည့် ရောက်သည်အထိ အပေါ်ကို လှည့်ပါ။ မှန်ကန်စွာ ဝင်သည်အထိ ညာလက် trigger ကို ထပ်လုပ်ပါ။';
  }

  @override
  String cueCornerTwisted(String piece) {
    return '$piece ထောင့်သည် ၎င်း၏နေရာတွင် ရှိသော်လည်း လိမ်နေသည်။ trigger တစ်ကြိမ်က ၎င်းကို ထုတ်ပေးသည် (အဝါထောင့်တစ်ခု အစားဝင်သည်)၊ အဖြူ အောက်မူ၍ ပြန်ဝင်သည်အထိ နေရာတစ်ခုတည်းပေါ်တွင် ဆက်လုပ်ပါ။ ၎င်းနောက်လိုက်ရန် ကုဗကို မလှည့်ပါနှင့်။';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return '$piece အနားသည် $a အလယ်နှင့် တန်းသည်အထိ အပေါ်ကို လှည့်ပြီး $a နှင့် $b ကြားနေရာသို့ ညာဘက်အောက် ပို့ပါ။';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return '$piece အနားသည် $a အလယ်နှင့် တန်းသည်အထိ အပေါ်ကို လှည့်ပြီး $a နှင့် $b ကြားနေရာသို့ ဘယ်ဘက်အောက် ပို့ပါ။';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return '$piece အနားသည် ၎င်း၏နေရာတွင် ရှိသော်လည်း လှန်နေသည်။ ထိုနေရာသို့ အဝါအနားတစ်ခု ထည့်၍ ၎င်းကို အပေါ်တွန်းထုတ်ပြီး $a နှင့် $b ကြား ပြန်ထည့်ပါ။';
  }

  @override
  String cueYellowLine(String front) {
    return 'အဝါမျဉ်း: မျဉ်းသည် ဘယ်မှညာ ဖြစ်အောင် အပေါ်ကို လှည့်၊ $front ကို သင့်ဘက်ထားပြီး အဝါကြက်ခြေ algorithm လုပ်ပါ။';
  }

  @override
  String cueYellowL(String front) {
    return 'အဝါ L: L က နောက်-ဘယ်ကို ညွှန်အောင် အပေါ်ကို လှည့်၊ $front ကို သင့်ဘက်ထားပြီး algorithm လုပ်ပါ။ မျဉ်းဖြစ်လာမည်။';
  }

  @override
  String cueYellowDot(String front) {
    return 'အလယ်သာ အဝါဖြစ်သည်- အစက်။ $front ကို သင့်ဘက်မူ၍ ဖော်မြူလာကို တစ်ကြိမ်လုပ်လျှင် L ရမည်။ အစက်သည် သုံးကြိမ်ထိ ကြာနိုင်သဖြင့် ဆက်လုပ်ပါ။';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return '$piece အနားသည် $center အလယ်နှင့် ကိုက်သည်အထိ အပေါ်ကို လှည့်ပါ။';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'ကိုက်ပြီး အနားနှစ်ခု နောက်နှင့် ညာတွင် ရှိသည်။ $front ကို သင့်ဘက်ထား၍ လဲလှယ်ပါ: ရှေ့နှင့် ဘယ်အနား နေရာချင်း လဲသည်။';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'ကိုက်ပြီး အနားများ မျက်နှာချင်းဆိုင်နေသည်။ $front ကို သင့်ဘက်ထား၍ တစ်ကြိမ်လဲပါ; ပြီးလျှင် ကပ်လျက် နှစ်ခု ကိုက်မည်။';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return '$piece ထောင့်သည် နေရာမှန်တွင် ရှိပြီ။ ရှေ့-ညာတွင် ထား၊ $front ကို သင့်ဘက်ထားပြီး ကျန်ထောင့်သုံးခုကို လှည့်လဲပါ။';
  }

  @override
  String cueCornersNone(String front) {
    return 'အဝါထောင့် တစ်ခုမှ နေရာမမှန်သေး။ $front ကို သင့်ဘက်ထား၍ တစ်ကြိမ်လှည့်လဲပါ; ပြီးလျှင် ထောင့်တစ်ခု နေရာရမည်။';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'ရှေ့-ညာရှိ $piece ထောင့်ကို လှည့်ပါ- ၎င်း၏ အဝါ အပေါ်မူသည်အထိ အောက် trigger ကို နှစ်ကြိမ်တွဲ ထပ်လုပ်ပါ။ အောက်အလွှာများ ယခု ရှုပ်နေပုံရသော်လည်း နောက်ဆုံးထောင့်တွင် ပြန်ကောင်းမည်!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'ဤတစ်ကြိမ် $piece ထောင့်အတွက် trigger လေးကြိမ်လိုသည်။ ဆက်လုပ်ပါ: အဝါသည် နှစ် သို့ လေးကြိမ်ပြီးလျှင် အမြဲ တက်လာသည်။';
  }

  @override
  String get cueTwistNext =>
      'နောက်လိမ်နေသော ထောင့်ကို ရှေ့-ညာသို့ ယူရန် အပေါ်အလွှာကိုသာ လှည့်ပါ။ ယခု ကုဗတစ်ခုလုံး မလှည့်ပါနှင့်!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'အပေါ်တွင် $piece ထောင့်ကို $edge အနားနှင့် တွဲပြီး ထိုအတွဲကို $a နှင့် $b ကြားနေရာသို့ ထည့်ပါ။';
  }

  @override
  String cueF2lStuck(String piece) {
    return '$piece ထောင့်သည် မှားသောအနားနှင့် ၎င်းနေရာတွင် ညပ်နေသည်။ အပေါ်သို့ အရင်ထုတ်ပြီး တွဲ၍ ထည့်ပါ။';
  }

  @override
  String cueOllSune(String front) {
    return '$front ကို သင့်ဘက်ထား၍ အဝါထောင့်များ အပေါ်မူစေရန် Sune လုပ်ပါ။';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'ဤတစ်ကြိမ် Sune တစ်ခု မလုံလောက်ပါ။ အပေါ်ကို လှည့်ပြီး $front ကို သင့်ဘက်ထား၍ Sune ထပ်လုပ်ပါ။';
  }

  @override
  String cuePllCorners(String front) {
    return 'ထောင့်နှစ်ခု လဲရမည်။ ကိုက်သောအတွဲ (headlights) ကို ဘယ်တွင်ထား၊ $front ကို သင့်ဘက်ထားပြီး T-perm လုပ်ပါ။';
  }

  @override
  String cuePllEdges(String piece) {
    return 'ထောင့်များ ပြီးပြီ။ $piece အနားကို နောက်တွင်ထားပြီး ကျန်အနားသုံးခုကို U-perm ဖြင့် လှည့်လဲပါ။';
  }

  @override
  String get cuePllNoEdge =>
      'အပေါ်အနား တစ်ခုမှ ၎င်းအလယ်နှင့် မကိုက်သေး။ မည်သည့်ဘက်မှမဆို U-perm တစ်ကြိမ်လုပ်ပါ; ပြီးလျှင် တစ်ခု ကိုက်မည်။';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'အပေါ်ရှိ ကပ်လျက်ထောင့်နှစ်ခု လဲရမည်။ ကိုက်သောအတွဲကို ဘယ်တွင်ထား၊ $front ကို သင့်ဘက်ထားပြီး လဲလှယ်ပါ။';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'လဲရမည့် ထောင့်နှစ်ခုသည် ထောင့်ဖြတ်တွင် ရှိသည်။ $front ကို သင့်ဘက်ထား၍ ထောင့်ဖြတ်လဲလှယ်ပါ။';
  }

  @override
  String cueCenterCycle(String color) {
    return 'လမ်းလွဲနေသော $color အလယ်အပိုင်းကို အလယ် 3-cycle ဖြင့် ပြန်ပို့ပါ: အလွှာ, အပေါ်, အလွှာ, ပြီးမှ အားလုံး ပြန်။';
  }

  @override
  String cueCenterBar(String color) {
    return '$color အလယ်အပိုင်း တစ်တန်းလုံး မှားသောမျက်နှာတွင် ရှိသည်။ အတွင်းအလွှာဖြင့် မ၊ အပေါ်ကို လှည့်ပြီး နေရာသို့ ပြန်ပို့ပါ။';
  }

  @override
  String cueEdgePair(String piece) {
    return '$piece အနား၏ အပိုင်းနှစ်ခုကို တွဲပါ: တန်းစီ၊ အလွှာလှည့်၊ ညာလက်လှည့်ကွက်ဖြင့် မတွဲရသေးသော အနားနှင့် လဲ၊ အလွှာကို ပြန်လှည့်ပါ။';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'နောက်ဆုံးအနားများ: $piece အနားကို နောက်ဆုံးအနားနှစ်ခု algorithm ဖြင့် တွဲပါ; ပြီးပြီးသားအနားများ မပျက်ပါ။';
  }

  @override
  String cueParityOll(String front) {
    return 'OLL parity: အပေါ်အနားတစ်ခု လှန်နေသည်၊ 3×3 တွင် ဘယ်တော့မှ မဖြစ်ပါ။ $front ကို သင့်ဘက်မူ၍ ၎င်းကို ရှေ့တွင်ထားပြီး ပုံမှန် OLL မတိုင်မီ parity ပြင်ဆင်မှုကို လုပ်ပါ။';
  }

  @override
  String get cueParityPll =>
      'PLL parity: အပေါ်အနားနှစ်ခု လဲနေသည်၊ 3×3 တွင် ဘယ်တော့မှ မဖြစ်ပါ။ ၎င်းတို့ကို ရှေ့နှင့်နောက်တွင်ထားပြီး parity လဲလှယ်မှုကို လုပ်ကာ အပေါ်ကို ညှိပါ။';

  @override
  String cueParityFive(String front) {
    return 'အနား parity: အနားတစ်ခု၏ အပြင်အတောင်နှစ်ခု လဲနေသည်၊ 5×5 ၏ တစ်ခုတည်းသော parity ဖြစ်သည်။ $front ကို သင့်ဘက်မူ၍ ထိုအနားကို ရှေ့တွင်ထားပြီး ပြင်ဆင်မှုကို တစ်ကြိမ်လုပ်ပါ။';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'အတွင်းအတောင် parity: အပေါ်အနား၏ အတွင်းအတောင် 2 ခုသာ လှန်နေသည်။ $front ကို သင့်ဘက်မူ၍ ၎င်းကို ရှေ့တွင်ထားပြီး တတိယ အလွှာပါးများကိုသာ လှည့်ပါ။';
  }

  @override
  String get wingRuleAllFour => 'အတောင် 4 ခုလုံး လှန်နေသည်';

  @override
  String get wingRuleAllFourFix => 'အလွှာ 3 ခု OLL parity (3Rw)';

  @override
  String get wingRuleInnerTwo => 'အတွင်းအတောင် 2 ခုသာ လှန်နေသည်';

  @override
  String get wingRuleInnerTwoFix => 'အတွင်းအတောင် parity (3R)';

  @override
  String get onboardingSkip => 'ကျော်ရန်';

  @override
  String get onboardingNext => 'ရှေ့သို့';

  @override
  String get onboardingStart => 'စတင်မည်';

  @override
  String get onboardingWhatTitle => 'သင့်ကုဗ စက္ကန့်ပိုင်းအတွင်း ပြေလည်။';

  @override
  String get onboardingWhatBody => '2×2 မှ 6×6 အထိ ဖြေရှင်း၊ လေ့လာ၊ ကစားပါ။';

  @override
  String get onboardingScanTitle => 'ချိန်၊ စကင်ဖတ်၊ ပြီးပြီ!';

  @override
  String get onboardingScanBody =>
      'ကင်မရာ ချိန်ပြီး 3D ဖြေရှင်းနည်းကို လိုက်ပါ။';

  @override
  String get onboardingLearnTitle => 'Academy တွင် လေ့လာပါ';

  @override
  String get onboardingLearnBody =>
      'တိုတောင်းသော သင်ခန်းစာများဖြင့် အစမှ အဆုံးထိ။';

  @override
  String get scanChoiceManualDesc =>
      'မျက်နှာတစ်ခုစီ၏ အရောင်များကို စတစ်ကာတစ်ခုချင်း နှိပ်ထည့်ပါ။';

  @override
  String get scanChoiceManual => 'အရောင်ကို လက်ဖြင့် ထည့်ပါ';

  @override
  String get scanTryAgain => 'ထပ်စမ်းကြည့်ရန်';

  @override
  String get scanEditManually => 'အရောင်များကို လက်ဖြင့် ပြင်ရန်';

  @override
  String get crownExplain =>
      'အလွှာဆိုသည်မှာ ကုဗ၏ အလျားလိုက်အပိုင်းတစ်ခုဖြစ်သည်- ပထမအလွှာမှာ အောက်ခြေရှိ အဖြူအလွှာ၊ ဒုတိယမှာ အလယ်အလွှာ၊ တတိယမှာ အပေါ်ရှိ အဝါအလွှာ ဖြစ်သည်။';

  @override
  String get lessonObjectiveHeading => 'သင့်ရဲ့ မစ်ရှင်';

  @override
  String get dirRowTop => 'ရှေ့မျက်နှာ၏ အပေါ်တန်း';

  @override
  String get dirRowBottom => 'ရှေ့မျက်နှာ၏ အောက်တန်း';

  @override
  String get dirColumnRight => 'ရှေ့မျက်နှာ၏ ညာကော်လံ';

  @override
  String get dirColumnLeft => 'ရှေ့မျက်နှာ၏ ဘယ်ကော်လံ';

  @override
  String get solveChoiceTitle => 'ဘယ်လို ဖြေရှင်းချင်ပါသလဲ။';

  @override
  String get solveChoiceFastDesc => 'အတိုဆုံး ဖြေရှင်းချက်၊ တစ်လှည့်ချင်း။';

  @override
  String get solveChoiceGuidedDesc => 'အလွှာလိုက်နည်းကို တစ်ဆင့်ချင်း လေ့လာပါ။';

  @override
  String get guidedSolvedTitle => 'ဖြေရှင်းပြီးပါပြီ!';

  @override
  String get guidedSolvedBody =>
      'အဆင့်တိုင်းကို လိုက်လုပ်ပြီး ကုဗကို ဖြေရှင်းနိုင်ခဲ့သည်။';

  @override
  String get solveAgain => 'ထပ်ဖြေရှင်းရန်';

  @override
  String get backToHome => 'ပင်မစာမျက်နှာသို့';

  @override
  String get dailyStatTime => 'ယနေ့ အချိန်';

  @override
  String get dailyStatBest => 'ကိုယ်ပိုင် စံချိန်';

  @override
  String get dailyStatStreak => 'လက်ရှိ ဆက်တိုက်ရက်';

  @override
  String get dailyStatBestStreak => 'အကောင်းဆုံး ဆက်တိုက်ရက်';

  @override
  String get privacyPolicyTitle => 'ကိုယ်ရေးလုံခြုံမှု မူဝါဒ';

  @override
  String get settingsPrivacyPolicyDesc =>
      'CubeMentor က ဘာသိမ်းသလဲ၊ ကြော်ငြာများက ဘာသုံးသလဲ။';

  @override
  String get privacyIntro =>
      'CubeMentor သည် အကောင့်မလိုဘဲ ကိုယ်ပိုင်ဆာဗာမရှိဘဲ အလုပ်လုပ်သည်။ သင့်စက်ပေါ်တွင် ဘာကျန်ရှိသလဲ၊ ကျွန်ုပ်တို့၏ ကြော်ငြာမိတ်ဖက်က ဘာသုံးသလဲကို ဤစာမျက်နှာတွင် ရှင်းပြထားသည်။';

  @override
  String get privacyDataTitle => 'သင့်ဒေတာ သင့်စက်ပေါ်တွင်သာ ရှိသည်';

  @override
  String get privacyDataBody =>
      'သင့်ဘာသာစကား၊ ဆက်တင်များ၊ သင်ခန်းစာ တိုးတက်မှု၊ ဖြေရှင်းချိန်များနှင့် နေ့စဉ် ဆက်တိုက်ရက်တို့ကို ဤစက်ပေါ်တွင်သာ သိမ်းဆည်းသည်။ ကျွန်ုပ်တို့တွင် ဆာဗာမရှိသဖြင့် ၎င်းတို့ကို ဘယ်တော့မှ မရရှိပါ။ အက်ပ်ကို ဖြုတ်လိုက်လျှင် ၎င်းတို့ ပျက်သွားမည်။';

  @override
  String get privacyCameraTitle => 'ကင်မရာ';

  @override
  String get privacyCameraBody =>
      'ကုဗကို စကင်ဖတ်နေစဉ်သာ ကင်မရာကို သုံးသည်။ စတစ်ကာအရောင်များကို ဖတ်ရန် ပုံရိပ်များကို သင့်စက်ပေါ်တွင် ခွဲခြမ်းစိတ်ဖြာပြီး ဓာတ်ပုံ သို့မဟုတ် ဗီဒီယို တစ်ခုမှ မသိမ်းပါ၊ မပို့ပါ။';

  @override
  String get privacyAdsTitle => 'ကြော်ငြာများ';

  @override
  String get privacyAdsBody =>
      'အက်ပ်သည် Google AdMob ကြော်ငြာများကို ပြသည်။ Google ၏ ကိုယ်ရေးလုံခြုံမှုမူဝါဒတွင် ဖော်ပြထားသည့်အတိုင်း Google သည် ကြော်ငြာများ ပြသရန်နှင့် တိုင်းတာရန် စက်ကိရိယာ အမှတ်အသားများနှင့် ကြော်ငြာ တုံ့ပြန်မှုဒေတာကို သုံးနိုင်သည်။ ဥပဒေအရ လိုအပ်သည့်နေရာများတွင် သင့်ခွင့်ပြုချက်ကို ဦးစွာ တောင်းမည်ဖြစ်ပြီး ဆက်တင်များတွင် ပြောင်းနိုင်သည်။';

  @override
  String get privacyContactTitle => 'ဆက်သွယ်ရန်';

  @override
  String privacyContactBody(String email) {
    return 'ကိုယ်ရေးလုံခြုံမှုနှင့် ပတ်သက်၍ မေးစရာရှိပါသလား။ $email သို့ စာရေးပါ။';
  }

  @override
  String get scanTurnLeftShort => 'ဘယ်ဘက်လှည့်ပါ';

  @override
  String get scanTurnRightShort => 'ညာဘက်လှည့်ပါ';

  @override
  String get scanTurnDownShort => 'အောက်သို့လှည့်ပါ';

  @override
  String get scanTurnUpShort => 'အပေါ်သို့လှည့်ပါ';

  @override
  String get scanFlipCube => 'ကုဗကို ပြောင်းပြန်လှန်ပါ (180°)';

  @override
  String get scanHoldStill => 'ငြိမ်ငြိမ်ထားပါ…';

  @override
  String get scanCaptured => 'ရိုက်ပြီးပါပြီ!';

  @override
  String get scanSameFace => 'ဤမျက်နှာကို စကင်ဖတ်ပြီးပါပြီ';

  @override
  String get scanPreviewBadge =>
      'အစမ်းကြည့်ခြင်း · နောက်ဆုံးအရောင်များကို မျက်နှာ 6 ခုပြီးမှ စစ်ဆေးမည်';

  @override
  String get scanRescanThisFace => 'ဤမျက်နှာကို ပြန်စကင်ဖတ်ပါ';

  @override
  String get scanStartOverTitle => 'အစမှ ပြန်စမလား?';

  @override
  String get scanStartOverBody =>
      'စကင်ဖတ်ထားသော မျက်နှာ 6 ခုလုံးကို ဖျက်ပါမည်။ မျက်နှာတစ်ခုတည်းကို ပြင်လိုပါက ၎င်းကိုသာ ပြန်စကင်ဖတ်ပါ။';

  @override
  String get scanZoomHint =>
      'အရောင်များကို ချဲ့ပြီး ပြင်ရန် မျက်နှာတစ်ခုကို နှိပ်ပါ';

  @override
  String get scanFaceEditorDone => 'ပြီးပါပြီ';

  @override
  String get scanReportInaccurate => 'မတိကျသော စကင်ကို တိုင်ကြားရန်';

  @override
  String get scanReportSaved =>
      'စကင်နာ ပိုကောင်းလာစေရန် ဤစက်ပေါ်တွင် စကင်ကို သိမ်းထားပါသည်။';

  @override
  String get scanReportCopy => 'ကူးယူရန်';

  @override
  String get scanReportCopied => 'စကင်ဒေတာကို ကူးယူပြီးပါပြီ';

  @override
  String get scanReportFailed => 'စကင်ကို သိမ်း၍ မရပါ။';

  @override
  String get scanIssueInnerCenters =>
      'အလယ်စတစ်ကာအချို့ မှားနေပုံရသည်- အရောင်တိုင်းတွင် အလယ်အရေအတွက် တူညီရမည်။';

  @override
  String get scanIssueEdges =>
      'မှိတ်တုတ်မှိတ်တုတ် အစွန်းစတစ်ကာများကို စစ်ပါ- အရောင် မကိုက်ညီပါ။';

  @override
  String solveTitle(int size) {
    return '$size×$size ဖြေရှင်းမှု';
  }

  @override
  String get resetView => 'မြင်ကွင်း ပြန်စ';

  @override
  String get holdTitle => 'ကုဗကို ဤသို့ ကိုင်ပါ';

  @override
  String get holdFlipBack =>
      'နောက်ဆုံး စကင်ဖတ်ခဲ့သည်မှာ အောက်မျက်နှာ ဖြစ်သည်။ ပထမဆုံး စကင်ဖတ်ခဲ့သော မျက်နှာ သင့်ဘက်သို့ ပြန်မူလာစေရန် အပေါ်ပိုင်းကို သင့်ဘက်သို့ တစ်ကြိမ် ငဲ့ပါ။';

  @override
  String get holdPromptScanned =>
      'ပထမမျက်နှာကို စကင်ဖတ်စဉ်က အတိုင်း ကိုင်ပါ- ထိုမျက်နှာ သင့်ဘက်သို့၊ တူညီသော မျက်နှာ အပေါ်တွင်။';

  @override
  String get holdReady => 'အသင့်ပါ၊ ဖြေရှင်းကြစို့';

  @override
  String get timerNewScramble => 'ရောမွှေမှု အသစ်';

  @override
  String get introDetailsToggle => 'အလုပ်လုပ်ပုံ';

  @override
  String get glossaryDaisy =>
      'Daisy = အဝါအလယ်နှင့် ၎င်းပတ်လည်ရှိ အဖြူအနား လေးခု၊ ပန်းပွင့်တစ်ပွင့်လို။';

  @override
  String get glossaryPetal =>
      'ပွင့်ဖတ် = ထိုအဖြူအနားများထဲမှ တစ်ခု၊ အဖြူစတစ်ကာ အပေါ်မူသည်။';

  @override
  String get glossarySune =>
      'Sune = အပေါ်ထောင့်များကို လှည့်ပြီး အပေါ်မျက်နှာ အဝါရောင်ဖြစ်သည်အထိ လုပ်သော အဆင့် 7 ဆင့်ပါ algorithm တိုတစ်ခု၏ အမည်။';

  @override
  String get glossaryPerms =>
      'T-perm၊ Y-perm၊ U-perm = အပေါ်အပိုင်းများ၏ နေရာချင်း လဲပေးသော algorithm များ။ စာလုံးက လဲပုံကို ညွှန်ပြသည်။';

  @override
  String get glossaryHeadlights =>
      'headlights = အပေါ်အလွှာ၏ ဘေးတစ်ဖက်တွင် ဘေးချင်းကပ်နေသော အရောင်တူ စတစ်ကာ နှစ်ခု၊ ကား၏ မီးနှစ်လုံးကဲ့သို့။';

  @override
  String get glossaryParity =>
      'Parity = 3×3 တွင် ဘယ်တော့မှ မဖြစ်သော အခြေအနေ၊ ဥပမာ အနားတစ်ခုတည်း ပြောင်းပြန်ဖြစ်နေခြင်း။ သင့်အမှား မဟုတ်ပါ- algorithm အထူးတစ်ခုက ပြင်ပေးသည်။';

  @override
  String get glossaryOllPll =>
      'OLL = အပေါ်မျက်နှာတစ်ခုလုံး အဝါရောင်ဖြစ်အောင်လုပ်။ PLL = ထို့နောက် အပေါ်အပိုင်းများကို သူတို့နေရာသို့ ရွှေ့။';

  @override
  String get glossaryF2l =>
      'F2L = ပထမ အလွှာနှစ်ခု- ထောင့်အဖြူတိုင်းကို ၎င်း၏ အလယ်အနားနှင့်အတူ ထည့်သည်။';

  @override
  String lessonMoveOf(int current, int total) {
    return 'လှုပ်ရှားမှု $current / $total';
  }

  @override
  String get patternSuperflipSub => 'အနားအားလုံး လှန်ထားသည်';

  @override
  String get settingsDailyReminder => 'နေ့စဉ် သတိပေးချက်';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'ယနေ့ စိန်ခေါ်မှု မပြီးသေးလျှင် $time တွင် သတိပေးမည်';
  }

  @override
  String reminderEnabled(String time) {
    return 'နေ့တိုင်း $time တွင် သတိပေးရန် သတ်မှတ်ပြီးပါပြီ';
  }

  @override
  String get reminderPermissionDenied =>
      'အသိပေးချက်များကို ပိတ်ထားသည်။ သတိပေးချက် ရရှိရန် ဖုန်း ဆက်တင်တွင် CubeMentor အတွက် ခွင့်ပြုပါ။';

  @override
  String get reminderChannelName => 'နေ့စဉ် စိန်ခေါ်မှု သတိပေးချက်';

  @override
  String get reminderNotificationTitle =>
      'သင့် နေ့စဉ် စိန်ခေါ်မှု စောင့်နေပါသည်';

  @override
  String get reminderNotificationBody =>
      'ရောမွှေမှု အသစ် အဆင်သင့်ဖြစ်ပြီ။ မိနစ်အနည်းငယ်ဖြင့် ဆက်တိုက်ရက်ကို ထိန်းထားနိုင်သည်!';

  @override
  String dailyReminderOffer(String time) {
    return 'မနက်ဖြန် စိန်ခေါ်မှုအတွက် $time တွင် သတိပေးစေလိုပါသလား?';
  }

  @override
  String get dailyReminderOfferAction => 'သတိပေးပါ';

  @override
  String get privacyRemindersTitle => 'သတိပေးချက်များ';

  @override
  String get privacyRemindersBody =>
      'နေ့စဉ် သတိပေးချက်ကို သင် မဖွင့်မချင်း ပိတ်ထားသည်။ ၎င်းကို သင့်စက်ပေါ်တွင် စနစ်က အချိန်ဇယားဆွဲပေးပြီး ကျွန်ုပ်တို့ထံ သို့မဟုတ် အခြားမည်သူ့ထံမျှ မပို့ပါ။ ဆက်တင်တွင် အချိန်မရွေး ပိတ်နိုင်သည်။';

  @override
  String get privacyDiagnosticsTitle => 'ပျက်ကျမှု အစီရင်ခံစာများ';

  @override
  String get privacyDiagnosticsBody =>
      'ဤအက်ပ်တွင် ကိုယ်ပိုင် ပျက်ကျမှု အစီရင်ခံသည့် ဝန်ဆောင်မှု မရှိပါ။ အသုံးပြုမှုနှင့် ချို့ယွင်းချက်ရှာဖွေမှု ဒေတာကို Google နှင့် မျှဝေရန် ဖုန်းကို ခွင့်ပြုထားလျှင် Google Play သည် ၎င်း၏ ကိုယ်ပိုင်မူဝါဒအတိုင်း ပျက်ကျမှုနှင့် စွမ်းဆောင်ရည် အစီရင်ခံစာများကို ရရှိနိုင်သည်။ ကျွန်ုပ်တို့သည် ၎င်းတို့ကို စုစုပေါင်း စာရင်းအင်းအဖြစ်သာ မြင်ရပါသည်။';

  @override
  String get patternPlaySteps => 'အဆင့်လိုက် ဖွင့်ပြရန်';

  @override
  String get patternPreviewHint =>
      'ပုံစံကို လှည့်ပြီး ဘက်တိုင်းမှ ကြည့်ရန် ဆွဲပါ';

  @override
  String get scanPaintHint =>
      'အောက်တွင် အရောင်တစ်ခုရွေးပြီး စတစ်ကာများကို တို့၍ ဆေးခြယ်ပါ · မျက်နှာတစ်ခုကို ကြာကြာဖိ၍ အနီးကပ် ပြင်ပါ';

  @override
  String get scanFaceEditorHint =>
      'စတစ်ကာကို တို့၍ ဆေးခြယ်ပါ · ပတ်လည်ရှိ အစင်းများက ကပ်လျက် မျက်နှာများကို ပြသည်';

  @override
  String get scanFriendlyRetry =>
      'မှန်ကန်စွာ မထွက်လာဘူးလား။ ကိစ္စမရှိပါ၊ ထပ်စကင်ဖတ်ကြည့်ပါ';

  @override
  String get scanScanAgain => 'ထပ်စကင်ဖတ်ရန်';

  @override
  String get solveSomethingWrong => 'တစ်ခုခု မှားသွားလား။';

  @override
  String get solveRescanBody =>
      'စလုပ်ပြီးမှ တစ်ခုခု ရောထွေးသွားလား။ ယခု ထပ်စကင်ဖတ်ပါက ပိုတိုသော ဖြေရှင်းနည်း ရပါမည်!';

  @override
  String get solveRescanNow => 'ယခု ထပ်စကင်ဖတ်ရန်';

  @override
  String get solveKeepGoing => 'ဆက်လုပ်ရန်';

  @override
  String solvedInMoves(int count) {
    return 'လှုပ်ရှားမှု $count ကြိမ်ဖြင့် ဖြေရှင်းပြီးပါပြီ!';
  }

  @override
  String patternDoneInMoves(int count) {
    return 'လှုပ်ရှားမှု $count ကြိမ်ဖြင့် ပုံစံ ပြီးပါပြီ!';
  }

  @override
  String get patternDoneBody =>
      'လှပလိုက်တာ! ကုဗကို လှည့်ပြီး ဘက်တိုင်းမှ ကြည့်ရှုပါ။';

  @override
  String get solvedCelebrationBody =>
      'တော်လိုက်တာ! မျက်နှာတိုင်း တစ်ရောင်တည်း ပြန်ဖြစ်သွားပါပြီ။';

  @override
  String get celebrationContinue => 'အရမ်းကောင်း!';

  @override
  String get homePlay3d => '3D ဖြင့် ကစားမယ်';

  @override
  String get infoMore => 'ထပ်သိချင်တယ်';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'အခမဲ့ သင်ခန်းစာနဲ့ ပုံစံ $count ခု ထပ်ဖွင့်နေသည်…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'အပေါ်: $top · ရှေ့: $front';
  }

  @override
  String get chunkTopTurn => 'အပေါ်အလွှာ လှည့်';

  @override
  String get chunkCubeTurn => 'ကုဗတစ်ခုလုံး လှည့်';

  @override
  String get chunkRightTrigger => 'ညာချိတ်';

  @override
  String get chunkLeftTrigger => 'ဘယ်ချိတ်';

  @override
  String get chunkDownTrigger => 'ထောင့်လိမ်';

  @override
  String get chunkTuckIn => 'ထိုးထည့်';

  @override
  String get chunkHalfTurn => 'နှစ်ကြိမ်လှည့်';

  @override
  String get chunkYellowCross => 'ကြက်ခြေဖန်တီးသူ';

  @override
  String get chunkSune => 'ငါးလှည့်';

  @override
  String get chunkEdgeSwap => 'အနားလဲသူ';

  @override
  String get chunkCornerCycle => 'ထောင့်ချားရဟတ်';

  @override
  String get chunkEdgeRight => 'ညာသို့ ချော်';

  @override
  String get chunkEdgeLeft => 'ဘယ်သို့ ချော်';

  @override
  String get chunkTPerm => 'T-ခလုတ်';

  @override
  String get chunkUPerm => 'အနားချားရဟတ်';

  @override
  String get chunkYPerm => 'ထောင့်ဖြတ်ခုန်';

  @override
  String get chunkCenterCycle => 'အလယ် ရောမွှေ';

  @override
  String get chunkCenterBar => 'ဘားချော်';

  @override
  String get chunkEdgePair => 'အနားဇစ်';

  @override
  String get chunkEdgeLast => 'နောက်ဆုံးဇစ်';

  @override
  String get chunkParity => 'ပြောင်းပြန်အနား ပြင်ဆင်ချက်';

  @override
  String get chunkPllParity => 'အနားလဲ ပြင်ဆင်ချက်';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $count ကြိမ်တွင် $index';
  }

  @override
  String get capCubeTurn =>
      'မြားပြသည့်အတိုင်း ကုဗတစ်ခုလုံးကို လှည့်ပါ။ အလွှာများ မပြောင်းပါ။';

  @override
  String get capTopTurn => 'နောက်လှုပ်ရှားမှုအတွက် အပေါ်အလွှာကိုသာ လှည့်ပါ။';

  @override
  String capCrossLineUp(String piece, String center) {
    return '$piece အနား $center အလယ်၏ အပေါ်တည့်တည့် ရောက်သည်အထိ အပေါ်ကိုသာ လှည့်ပါ။';
  }

  @override
  String capCrossDrop(String center) {
    return '$center ဘက်ကို နှစ်ကြိမ်လှည့်ပါ။ အနားသည် အဖြူအလယ်ဘေးသို့ ကျသွားမည်။';
  }

  @override
  String capCrossLift(String piece) {
    return 'နေရာမှားနေသည်! $piece အနားကို အပေါ်တင်ရန် ထိုဘက်ကို နှစ်ကြိမ်လှည့်ပါ။';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return '$piece အနားကို အပေါ်တင်ပါ - ဘေး အပေါ်၊ အပေါ်လှည့်၊ ဘေး အောက်။';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return '$piece အနား ပြောင်းပြန်ဖြစ်နေသည်။ ထုတ်ရန် ရှေ့ကို တစ်ကြိမ်လှည့်ပါ။';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return '$piece အနားသည် ညာဘက်အပေါ်ရောက်ပြီး အဖြူစတစ်ကာ ညာဘက်မူသည်အထိ အပေါ်ကိုသာ လှည့်ပါ။';
  }

  @override
  String capCrossSideDown(String center) {
    return 'ညာဘက်ကို အောက်သို့လှည့်ပါ- အနားသည် $center အလယ်ဘေးသို့ ရောက်သည်။';
  }

  @override
  String get capCrossSideIn =>
      'ရှေ့ကို တစ်ကြိမ်လှည့်ပါ- အနား ဝင်သွားပြီး အဖြူ အောက်မူသည်။';

  @override
  String get capCrossSideRestore =>
      'ထားပြီးသော အပိုင်းများ နေရာပြန်ရောက်စေရန် ညာဘက်ကို အပေါ်သို့ ပြန်လှည့်ပါ။';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return '$piece ထောင့်သည် $a နှင့် $b ကြား ၎င်းနေရာအပေါ် ရောက်သည်အထိ အပေါ်ကိုသာ လှည့်ပါ။';
  }

  @override
  String get capCornerTuck =>
      'ထိုးထည့်ပါ - ညာဘက် အပေါ်၊ အပေါ် ဖယ်၊ ညာဘက် အောက်။ အဖြူ အောက်ရောက်မည်။';

  @override
  String get capCornerRepeat =>
      'trigger တူတူ ထပ်လုပ်ပါ - တစ်ခါစီ ထောင့် နည်းနည်းလှည့်သည်။ နေရာကို ရှေ့-ညာတွင် ထားပါ။';

  @override
  String capCornerPop(String piece) {
    return '$piece ထောင့် ၎င်းနေရာတွင် ပိတ်မိနေသည်။ ပထမ trigger က အပေါ်သို့ ထုတ်ပေးသည်။';
  }

  @override
  String capCornerLast(String piece) {
    return 'နောက်ဆုံး trigger - $piece ထောင့် အဖြူအောက်ဘက်ဖြင့် ဝင်သွားပြီ!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return '$piece အနား၏ ရှေ့အရောင်သည် $center အလယ်နှင့် ကိုက်သည်အထိ အပေါ်ကိုသာ လှည့်ပါ။';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'အပိုင်း ၁ - $piece အနားကို ဖယ်ပြီး နေရာ၏ ထောင့်ကို အပေါ်တင်ပါ။';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'အပိုင်း ၂ - ထောင့်ကို ပြန်ချလိုက်လျှင် အနားသည် $a-$b နေရာသို့ ဝင်သည်။';
  }

  @override
  String capMiddlePopOut(String piece) {
    return '$piece အနား ၎င်းနေရာတွင် ပိတ်မိနေသည်။ ထုတ်ရန် အပေါ်အနား တစ်ခုခုကို ထိုနေရာ ထည့်ပါ။';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'ယခု $piece အနား အပေါ်ရောက်ပြီ - ချိန်ပြီး ယခင်ကဲ့သို့ ထည့်ပါ။';
  }

  @override
  String get capYellowAimL =>
      'အဝါ L သည် နောက်-ဘယ်ကို ညွှန်စေရန် အပေါ်ကိုသာ လှည့်ပါ။';

  @override
  String get capYellowAimLine =>
      'အဝါမျဉ်းသည် ဘယ်မှ ညာသို့ ဖြစ်စေရန် အပေါ်ကိုသာ လှည့်ပါ။';

  @override
  String get capYellowDot => 'အစက် - အဝါအလယ်သာ။ တစ်ကြိမ်လုပ်လျှင် L ဖြစ်မည်။';

  @override
  String get capYellowL => 'L ပုံ - ဤတစ်ကြိမ်က မျဉ်းဖြစ်စေမည်။';

  @override
  String get capYellowLine =>
      'မျဉ်း - နောက်ဆုံးတစ်ကြိမ်ဖြင့် အဝါကြက်ခြေ ပြီးပြီ!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'အနားနှစ်ခု ကိုက်သည်အထိ အပေါ်ကိုသာ လှည့်ပါ၊ $piece အနားနှင့် $center ကဲ့သို့။ နှစ်ခုကိုက်ပြီ၊ ကောင်းတယ်!';
  }

  @override
  String get capEdgesSwap =>
      'နောက်နှင့် ညာအနားများ ကိုက်ပြီးသား - အနားလဲခြင်းက ရှေ့နှင့် ဘယ်ကို လဲပေးသည်။';

  @override
  String get capEdgesOpposite =>
      'ဆန့်ကျင်ဘက်အနားများသာ ကိုက်သည်။ ဤနေရာမှ တစ်ကြိမ်လဲပါ၊ ထို့နောက် ကပ်လျက်နှစ်ခု ကိုက်မည်။';

  @override
  String capCornersHome(String piece) {
    return '$piece ထောင့် နေရာမှန်ရောက်ပြီးသား။ ကျန်သုံးခု ရွေ့နေစဉ် ၎င်းကို ရှေ့-ညာတွင် ထားပါ။';
  }

  @override
  String get capCornersNone =>
      'နေရာမှန်ရောက်သော အဝါထောင့် မရှိသေးပါ။ ဤနေရာမှ တစ်ပတ်လှည့်လျှင် တစ်ခု ရောက်မည်။';

  @override
  String capTwist(String piece) {
    return 'အောက် trigger နှစ်ကြိမ် - $piece ထောင့် တစ်ဆင့် လှည့်သည်။ အဝါ အပေါ်ရောက်သည်အထိ နှစ်ကြိမ်စီ ထပ်လုပ်ပါ။';
  }

  @override
  String get capTwistKeepGoing =>
      'ဆက်လုပ်ပါ! အောက်ပိုင်း ရှုပ်နေသလို ထင်ရသော်လည်း နောက်ဆုံးထောင့်တွင် အလိုလို ပြန်မှန်မည်။';

  @override
  String get capTwistDone => 'အဝါ အပေါ်ရောက်ပြီ - ဤထောင့် ပြီးပြီ!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return '$piece အနား အောက်တွင်ရှိသော်လည်း နေရာမှားနေသည်။ အပေါ်တင်၊ $center အလယ်အပေါ် ချိန်ပြီး ပြန်ချပါ။';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return '$piece အနားသည် အပေါ်တွင်ရှိသော်လည်း အဖြူက ဘေးဘက်မူနေသည်။ ညာဘက်အပေါ်သို့ ယူလာပြီး ညာ အောက်၊ ရှေ့၊ ညာ အပေါ်- $center အလယ်ဘေးတွင် ဝင်သွားမည်။';
  }

  @override
  String get stepCrossWrongSlot => 'နေရာမှား အနား';

  @override
  String get stepCrossFlipped => 'နေရာတွင် ပြောင်းပြန် အနား';

  @override
  String get stepCrossTopSide => 'အဖြူ ဘေးဘက်မျက်နှာမူ';

  @override
  String get stepCrossTopSideBody =>
      'အပေါ်ရှိ အဖြူစတစ်ကာ ဘေးဘက်မူနေသော အဖြူအနားကို နှစ်ချက်လှည့်လျှင် ပြောင်းပြန်ဝင်သွားမည်။ ယင်းအစား ၎င်း၏ အခြားအရောင်အလယ်ကို ရှေ့တွင်ထားပြီး အနားသည် ညာဘက်အပေါ်ရောက်၍ အဖြူ ညာဘက်မူသည်အထိ အပေါ်ကို လှည့်ပါ။ ထို့နောက် ညာဘက်ကို အောက်သို့၊ ရှေ့ကို တစ်ကြိမ်၊ ညာဘက်ကို အပေါ်သို့ ပြန်လှည့်ပါ။';

  @override
  String get stepCornersFacing => 'အဖြူ သင့်ဘက်မူ';

  @override
  String get stepCornersStuck => 'အောက်တွင် ပိတ်မိ ထောင့်';

  @override
  String get stepMiddleStuck => 'နေရာတွင် ပိတ်မိ အနား';

  @override
  String get stepYellowLine => 'အခြေအနေ - မျဉ်း';

  @override
  String get stepYellowL => 'အခြေအနေ - L ပုံ';

  @override
  String get stepYellowDot => 'အခြေအနေ - အစက်';

  @override
  String get stepEdgesAdjacent => 'ကပ်လျက် နှစ်ခု ကိုက်';

  @override
  String get stepEdgesOpposite => 'ဆန့်ကျင်ဘက် ကိုက်';

  @override
  String get stepCornersTwice => 'နှစ်ပတ် လှည့်';

  @override
  String get stepCornersNoneHome => 'နေရာမှန် ထောင့် မရှိ';

  @override
  String get stepTwistMore => 'လေးကြိမ် လိုသော ထောင့်';

  @override
  String get stepTwoSuneTwice => 'ထောင့်တစ်ခု အပေါ်မူ၊ ပြောင်းပြန်';

  @override
  String get lessonChallengeTitle => 'တကယ့်ကုဗ စိန်ခေါ်မှု';

  @override
  String lessonChallenge(String stage) {
    return 'ကိုယ့်ကုဗကို ရှုပ်ပြီး နောက်သင်ခန်းစာမတိုင်မီ “$stage” အထိ ၅ ကြိမ် ဖြေရှင်းပါ!';
  }

  @override
  String get lessonChallengeIntro =>
      'ကုဗကို ကိုင်ပြီး ဤသင်ခန်းစာမှ လှုပ်ရှားမှုတိုင်းကို လက်က အလွတ်ရသည်အထိ ၅ ကြိမ်စီ လုပ်ကြည့်ပါ။';

  @override
  String get lessonChallengeScan => 'ကိုယ့်ကုဗကို စကင်ဖတ်မည်';

  @override
  String get lessonChallengeOnScreen => 'မျက်နှာပြင်ပေါ်ရှိ ရောထားသောကုဗ';

  @override
  String get lessonShowWord => 'စကားလုံးအသစ်များ ပြမည်';

  @override
  String get introAlgorithmsHeading => 'ဤသင်ခန်းစာရှိ algorithm များ';

  @override
  String get lessonReplay => 'သင်ခန်းစာ ပြန်လုပ်';

  @override
  String get cubeSecretsTitle => 'ကုဗ လျှို့ဝှက်ချက်များ';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ခု တွေ့ပြီး',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'CubeMentor မှာ ဗီဒီယိုတစ်ခုကို အဆုံးထိ ကြည့်တိုင်း ကုဗရဲ့ လျှို့ဝှက်ချက်အသစ်တစ်ခု ပေါ်လာပါမယ်။ ဘယ်နှစ်ခု တွေ့မလဲ။';

  @override
  String get cubeSecretsCompare =>
      'သူငယ်ချင်းတွေနဲ့ နှိုင်းယှဉ်ကြည့်ပါ — သူတို့က သင့်ထက် လျှို့ဝှက်ချက် ပိုတွေ့ထားပြီး သူတို့ဟာကို ချောင်းကြည့်လို့ရနိုင်ပါတယ်!';

  @override
  String cubeSecretsNumber(int number) {
    return 'လျှို့ဝှက်ချက် #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'နောက်လျှို့ဝှက်ချက်: #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'လျှို့ဝှက်ချက်အသစ်တစ်ခု ဒီမှာ ပုန်းနေပြီး ဖော်ထုတ်ခံရဖို့ စောင့်နေပါတယ်။';

  @override
  String cubeSecretsWatch(int number) {
    return 'လျှို့ဝှက်ချက် #$number ကို ဖော်ထုတ်ရန် ဗီဒီယိုကြည့်ပါ';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'လျှို့ဝှက်ချက် ပွင့်သွားပြီ! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'အံ့ဩစရာ! ကြည့်ပေးတဲ့အတွက် ကုဗလျှို့ဝှက်ချက်အသစ်တစ်ခု ဖွင့်လိုက်ပါပြီ!';

  @override
  String get cubeSecretsAwesome => 'အရမ်းမိုက်တယ်!';

  @override
  String get cubeSecretsNoVideo =>
      'လောလောဆယ် ဗီဒီယို မရနိုင်သေးပါ။ ခဏနေမှ ပြန်ကြိုးစားပါ!';

  @override
  String get cubeSecretsAllFound =>
      'လောလောဆယ် လျှို့ဝှက်ချက်အားလုံးကို ရှာတွေ့ပြီးပါပြီ။ ဆက်လှည့်ပါ!';

  @override
  String get cubeSecret1 =>
      '3×3 ကုဗတစ်ခုကို မတူညီတဲ့ နည်း 43,252,003,274,489,856,000 မျိုးနဲ့ ရောမွှေနိုင်ပါတယ်။ တစ်စက္ကန့်ကို တစ်မျိုးကြည့်ရင် နှစ်ပေါင်း 1.4 ထရီလီယံလောက် ကြာမယ်၊ စကြဝဠာရဲ့ အသက်ထက် အဆ 100 လောက်ပါ!';

  @override
  String get cubeSecret2 =>
      'ရောမွှေထားတဲ့ 3×3 တိုင်းကို 20 ချက် သို့မဟုတ် အဲဒီထက်နည်းပြီး ဖြေရှင်းနိုင်ပါတယ်။ 2010 မှာ ဒါကို သက်သေပြဖို့ Google က ပေးတဲ့ ကွန်ပျူတာတွေနဲ့ တွက်ချက်ချိန် 35 နှစ်လောက် လိုခဲ့ပါတယ်!';

  @override
  String get cubeSecret3 =>
      '2024 မှာ Mitsubishi Electric အင်ဂျင်နီယာတွေ တည်ဆောက်တဲ့ စက်ရုပ်က ကုဗကို 0.305 စက္ကန့်နဲ့ ဖြေရှင်းခဲ့ပါတယ်။ သင် မျက်တောင်တစ်ခတ် ခတ်ချိန်လောက်ပါပဲ!';

  @override
  String get cubeSecret4 =>
      'ကုဗကို တီထွင်သူ Ernő Rubik ဟာ ကိုယ့်ပဟေဠိကို ပထမဆုံးအကြိမ် ဖြေရှင်းဖို့ တစ်လကျော် ကြာခဲ့ပါတယ်။';

  @override
  String get cubeSecret5 =>
      'ဘယ်လှည့်ကွက်တွဲကိုမဆို ထပ်ခါထပ်ခါ လုပ်ရင် ကုဗက ဖြေရှင်းပြီး အနေအထားကို အမြဲပြန်ရောက်ပါတယ်။ အရှည်ဆုံးတောင် အများဆုံး 1,260 ကြိမ်ပဲ လိုပါတယ်!';

  @override
  String get cubeSecret6 =>
      'မျက်လုံးစည်းပြီး ဖြေတဲ့ ထိပ်တန်းကစားသမားတွေဟာ ရောမွှေထားတဲ့ ကုဗ 60 ကျော်ကို မှတ်မိအောင်ကျက်၊ မျက်လုံးစည်းပြီး တစ်နာရီအတွင်း အားလုံး ဖြေရှင်းကြပါတယ်။';

  @override
  String get cubeSecret7 =>
      'ကုဗကို ဖြုတ်ပြီး အပိုင်းတွေကို ကျပန်း ပြန်တပ်ကြည့်ပါ။ 12 ကြိမ်မှာ 1 ကြိမ်ပဲ ဖြေရှင်းလို့ရတဲ့ ကုဗ ဖြစ်ပါလိမ့်မယ်။';

  @override
  String get cubeSecret8 =>
      '20 ချက်လုံး လိုတဲ့ အနေအထားက သန်း 490 လောက်ပဲ ရှိပါတယ်။ 43 quintillion ထဲမှာဆိုရင် ဘီလီယံ 90 မှာ 1 ခုလောက်ပါ!';

  @override
  String get cubeSecret9 =>
      '2019 မှာ OpenAI က လေ့ကျင့်ပေးတဲ့ စက်ရုပ်လက်က ကုဗကို လက်တစ်ဖက်တည်းနဲ့ ဖြေရှင်းတတ်သွားပါတယ်။ ရာဘာလက်အိတ် ဝတ်ထားလည်း၊ ကစားစရာ သစ်ကုလားအုတ်နဲ့ တို့လည်း ရပါတယ်!';

  @override
  String get cubeSecret10 =>
      '1981 မှာ အသက် 12 နှစ်အရွယ် Patrick Bossert က ကုဗဖြေရှင်းနည်း စာအုပ်ရေးခဲ့ပြီး အုပ်ရေ တစ်သန်းကျော် ရောင်းခဲ့ရပါတယ်!';

  @override
  String get cubeSecret11 =>
      'R U R\' U\' ကို ခြောက်ကြိမ်ဆက်တိုက် လုပ်ရင် သင့်ကုဗ စခဲ့တဲ့ အနေအထားကို အတိအကျ ပြန်ရောက်ပါတယ်။ အခုပဲ စမ်းကြည့်ပါ!';

  @override
  String get cubeSecret12 =>
      '2019 မှာ DeepCubeA ဆိုတဲ့ AI က လူ့အကူအညီ လုံးဝမပါဘဲ ကုဗဖြေရှင်းနည်းကို ကိုယ်တိုင်သင်ယူခဲ့ပြီး အတိုဆုံးအဖြေကို မကြာခဏ ရှာတွေ့ခဲ့ပါတယ်။';

  @override
  String get cubeSecret13 =>
      '2023 မှာ Max Park က တရားဝင်ပြိုင်ပွဲတစ်ခုမှာ 3×3 ကို 3.13 စက္ကန့်နဲ့ ဖြေရှင်းခဲ့ပါတယ်။ အတော်ဆုံးသူတွေက အခု 3 စက္ကန့်လောက်ပဲ လိုပါတော့တယ်!';

  @override
  String get cubeSecret14 =>
      '\"superflip\" မှာ အနားအားလုံး ပြောင်းပြန်ဖြစ်နေပြီး ကျန်တာအားလုံးက ဖြေရှင်းပြီးသလို မြင်ရပါတယ်။ 1995 မှာ ဒါဟာ 20 ချက်လုံး လိုကြောင်း သက်သေပြနိုင်တဲ့ ပထမဆုံး အနေအထား ဖြစ်လာပါတယ်။';

  @override
  String get cubeSecret15 =>
      '2015 မှာ အသက် 14 နှစ်အရွယ် Lucas Etter ဟာ ပြိုင်ပွဲမှာ ကုဗကို 5 စက္ကန့်အောက်နဲ့ ဖြေရှင်းနိုင်တဲ့ ပထမဆုံးသူ ဖြစ်လာပါတယ်- 4.90!';

  @override
  String get cubeSecret16 =>
      '1995 မှာ ရွှေစစ်နဲ့ 185 ကာရက် ကျောက်မျက်တွေသုံးပြီး လုပ်ခဲ့တဲ့ Masterpiece Cube ကို ဒေါ်လာ 1.5 သန်း တန်ဖိုးဖြတ်ခဲ့ပါတယ်။';

  @override
  String get cubeSecret17 =>
      '1981 မှာ သင်္ချာပညာရှင်တွေဟာ ကုဗတိုင်းကို 52 ချက်နဲ့ ဖြေရှင်းနိုင်ကြောင်းပဲ သက်သေပြနိုင်ခဲ့ပါတယ်။ ဒီဂဏန်းကို 20 အထိ လျှော့ဖို့ နောက်ထပ် နှစ် 30 နီးပါး ကြာခဲ့ပါတယ်။';

  @override
  String get cubeSecret18 =>
      '2014 မှာ LEGO တုံးတွေနဲ့ စမတ်ဖုန်းတစ်လုံးနဲ့ လုပ်ထားတဲ့ စက်ရုပ် CubeStormer 3 က ကုဗကို 3.253 စက္ကန့်နဲ့ ဖြေရှင်းခဲ့ပါတယ်။';

  @override
  String get cubeSecret19 =>
      '2017 မှာ ပြင်သစ် ပဟေဠိဖန်တီးသူ Grégoire Pfennig က အပိုင်း 6,000 ကျော်ပါပြီး တကယ်လှည့်လို့ရတဲ့ 33×33×33 ကုဗကို တည်ဆောက်ခဲ့ပါတယ်!';

  @override
  String get cubeSecret20 =>
      'Ernő Rubik က ပထမဆုံးကုဗကို 1974 မှာ သစ်သားနဲ့ လုပ်ခဲ့ပါတယ်။ သူ့ရဲ့ ဒီဇိုင်းကျောင်းသားတွေ အရာဝတ္ထုတွေ 3D မှာ ဘယ်လိုရွေ့လျားလဲ နားလည်အောင် ကူညီဖို့ပါ။';

  @override
  String get cubeSecret21 =>
      '1982 မှာ ဘူဒါပက်မြို့မှာ ကျင်းပတဲ့ ပထမဆုံး ကမ္ဘာ့ချန်ပီယံရှစ်ကို 22.95 စက္ကန့်နဲ့ အနိုင်ရခဲ့ပါတယ်။ ဒီနေ့မှာ ကလေးထောင်ပေါင်းများစွာက အဲဒီထက် မြန်ပါတယ်။';

  @override
  String get cubeSecret22 =>
      'တချို့က ရေအောက်မှာ အသက်တစ်ရှိုက်တည်းနဲ့ ကုဗတွေ ဖြေရှင်းခဲ့ဖူးပြီး အများဆုံး ဖြေနိုင်သူကို Guinness World Records က မှတ်တမ်းတင်ပါတယ်။';

  @override
  String get cubeSecret23 =>
      'တရုတ်ကစားသမား Que Jianyu ဟာ ကုဗသုံးခုကို လေထဲပစ်ဖမ်းကစားရင်း ဖြေရှင်းပြီး Guinness ကမ္ဘာ့စံချိန် တင်ခဲ့ပါတယ်!';

  @override
  String get cubeSecret24 =>
      'Tony Fisher က အနားတစ်ဖက် 1.5 မီတာကျော်ရှည်တဲ့ 3×3 အကြီးကြီးကို တည်ဆောက်ခဲ့ပြီး တကယ်လည်း လှည့်လို့ရပါတယ်!';

  @override
  String get cubeSecret25 =>
      'ခြေထောက်နဲ့ ဖြေရှင်းတာဟာ 2019 အထိ တရားဝင် ပြိုင်ပွဲအမျိုးအစား ဖြစ်ခဲ့ပြီး အတော်ဆုံးသူတွေက 20 စက္ကန့်အောက်နဲ့ ပြီးပါတယ်!';

  @override
  String get cubeSecret26 =>
      'တစ်ယောက်ယောက်က ထောင့်တစ်ခုတည်းကို နေရာမှာတင် လိမ်လိုက်ရင် ဘယ်နှစ်ချက်လှည့်လှည့် ကုဗကို ဘယ်တော့မှ ဖြေရှင်းလို့မရတော့ပါဘူး။';

  @override
  String get cubeSecret27 =>
      '3×3 မှာ ကျန်တာတွေ မပြောင်းဘဲ အပိုင်းနှစ်ခုတည်းကို ဘယ်တော့မှ နေရာလဲလို့မရပါဘူး။ နေရာလဲတာက အမြဲ အတွဲလိုက် ဖြစ်ပါတယ်။';

  @override
  String get cubeSecret28 =>
      '2006 ရုပ်ရှင် \"The Pursuit of Happyness\" မှာ Will Smith ရဲ့ ဇာတ်ကောင်က တက္ကစီပေါ်မှာ ကုဗဖြေရှင်းပြပြီး အနာဂတ်အလုပ်ရှင်ကို အထင်ကြီးသွားစေပါတယ်။';

  @override
  String get cubeSecret29 =>
      'Pixar ရုပ်ရှင် WALL-E (2008) မှာ စက်ရုပ်လေးက EVE ကို ကုဗတစ်ခု ပြတော့ သူက ချက်ချင်း ဖြေရှင်းလိုက်ပါတယ်။';

  @override
  String get cubeSecret30 =>
      '2014 မှာ Google က ကုဗရဲ့ နှစ် 40 ပြည့်မွေးနေ့ကို တကယ်လှည့်ကစားလို့ရတဲ့ Doodle နဲ့ ဂုဏ်ပြုခဲ့ပါတယ်။';

  @override
  String get cubeSecret31 =>
      'လူကြိုက်အများဆုံး အမြန်နည်းလမ်းကို ကျော်ကြားစေခဲ့တဲ့ Jessica Fridrich ဟာ ဒစ်ဂျစ်တယ်ပုံတွေထဲက လျှို့ဝှက်စာတွေကို လေ့လာတဲ့ တက္ကသိုလ်ပါမောက္ခ ဖြစ်ပါတယ်။';

  @override
  String get cubeSecret32 =>
      '1976 မှာ Terutoshi Ishige က ဂျပန်မှာ တူလုနီးပါး ကုဗတစ်ခုကို မူပိုင်ခွင့်တင်ခဲ့ပါတယ်။ သူ့ဘာသာ သီးသန့် တီထွင်ခဲ့တာပါ။';

  @override
  String get cubeSecret33 =>
      '3×3 မပေါ်သေးတဲ့ 1972 ကတည်းက Larry Nichols ဟာ အပိုင်းတွေကို သံလိုက်နဲ့ ဆက်ထားတဲ့ 2×2 ပဟေဠိကို မူပိုင်ခွင့် ရခဲ့ပါတယ်။';

  @override
  String get cubeSecret34 =>
      'လှည့်ချက်အနည်းဆုံး ပြိုင်ပွဲမှာ အတိုဆုံးအဖြေ ရှာဖို့ တစ်နာရီ၊ စာရွက်နဲ့ ဘောပင် ရပါတယ်။ စံချိန်က 16 ချက်တည်းပါ!';

  @override
  String get cubeSecret35 =>
      'ကျပန်းရောမွှေထားတဲ့ ကုဗအများစုရဲ့ အတိုဆုံးအဖြေက 18 ချက် အတိအကျပါ။';

  @override
  String get cubeSecret36 =>
      'လေးပုံတစ်ပုံလှည့်တာကိုပဲ ရေတွက်ပြီး တစ်ဝက်လှည့်တာကို နှစ်ချက်လို့ယူရင် ကုဗတိုင်းကို 26 ချက်နဲ့ ဖြေရှင်းနိုင်ပါတယ်။ 2014 မှာ သက်သေပြခဲ့ပါတယ်။';

  @override
  String get cubeSecret37 =>
      '4×4 ကုဗမှာ အနေအထား 7.4 × 10^45 လောက် ရှိပါတယ်။ ဂဏန်း 46 လုံးပါတဲ့ ကိန်းပါ!';

  @override
  String get cubeSecret38 =>
      'တရားဝင်ပြိုင်ပွဲတွေမှာ အကြီးဆုံးဖြစ်တဲ့ 7×7 ရဲ့ အနေအထားအရေအတွက်က အရမ်းများလို့ ဂဏန်း 161 လုံးတောင် ရှိပါတယ်။';

  @override
  String get cubeSecret39 =>
      '2013 မှာ Mats Valk ဟာ 5.55 နဲ့ ပြိုင်ပွဲမှာ 6 စက္ကန့်အောက် ရောက်တဲ့ ပထမဆုံးသူ ဖြစ်လာပါတယ်။';

  @override
  String get cubeSecret40 =>
      '2018 မှာ Yusheng Du က ကုဗကို 3.47 စက္ကန့်နဲ့ ဖြေရှင်းခဲ့ပြီး အဲဒီကမ္ဘာ့စံချိန်ဟာ ငါးနှစ်နီးပါး ခံခဲ့ပါတယ်။';

  @override
  String get cubeSecret41 =>
      '2×2 ကမ္ဘာ့စံချိန်က စက္ကန့်ဝက်အောက် ရောက်သွားပါပြီ။ မျက်တောင်ခတ်လိုက်ရင် မမြင်လိုက်ရတော့ဘူး!';

  @override
  String get cubeSecret42 =>
      'မျက်လုံးစည်းဖြေတဲ့ ထိပ်တန်းသမားတွေဟာ 3×3 ကို မှတ်ချိန်အပါအဝင် စုစုပေါင်း 15 စက္ကန့်အောက်နဲ့ ပြီးပါတယ်!';

  @override
  String get cubeSecret43 =>
      'မျက်လုံးစည်းကစားသူတွေဟာ အပိုင်းတွေကို စာလုံးအဖြစ်၊ စာလုံးတွေကို ရယ်စရာစကားလုံးနဲ့ ပုံပြင်အဖြစ် ပြောင်းပြီး ရောမွှေမှုတစ်ခုလုံးကို မှတ်ကြပါတယ်။';

  @override
  String get cubeSecret44 =>
      '2016 မှာ စက်ရုပ် Sub1 Reloaded ဟာ ကုဗကို တစ်စက္ကန့်အောက်နဲ့ ဖြေရှင်းတဲ့ ပထမဆုံးစက် ဖြစ်လာပါတယ်- 0.637!';

  @override
  String get cubeSecret45 =>
      '2018 မှာ MIT ကျောင်းသားနှစ်ယောက်က ကုဗကို 0.38 စက္ကန့်နဲ့ ဖြေရှင်းတဲ့ စက်ရုပ် တည်ဆောက်ခဲ့ပါတယ်။';

  @override
  String get cubeSecret46 =>
      '2011 မှာ Oskar van Deventer က တကယ်လှည့်လို့ရတဲ့ 17×17×17 ကုဗကို ဒီဇိုင်းဆွဲခဲ့ပြီး အပိုင်းတစ်ခုချင်းကို 3D ပရင်တာနဲ့ ထုတ်ခဲ့ပါတယ်။';

  @override
  String get cubeSecret47 =>
      'အလယ်တွေပေါ်က ပုံကိုပါ မှန်အောင်လုပ်ရမယ်ဆိုရင် 3×3 ရဲ့ အနေအထားဟာ ပုံမှန်ထက် 2,048 ဆ များပါတယ်။';

  @override
  String get cubeSecret48 =>
      'Megaminx မှာ မျက်နှာ 12 ခုနဲ့ အနေအထား 10^68 လောက် ရှိပါတယ်။ ဂဏန်း 69 လုံးပါတဲ့ ကိန်းပါ။';

  @override
  String get cubeSecret49 =>
      '2×2 ကုဗမှာ အနေအထား 3,674,160 မျိုး ရှိပြီး တစ်ခုချင်းစီကို 11 ချက် သို့မဟုတ် အဲဒီထက်နည်းပြီး ဖြေရှင်းနိုင်ပါတယ်။';

  @override
  String get cubeSecret50 =>
      'သင်္ချာပညာရှင်တွေက ကုဗကိုသုံးပြီး \"group theory\" ကို သင်ကြပါတယ်။ ပေါင်းစပ်လို့ရ၊ ပြန်ဖျက်လို့ရတဲ့ လှုပ်ရှားမှုတွေအကြောင်း သင်္ချာဘာသာရပ်ပါ။';

  @override
  String get cubeSecret51 =>
      'ဖြေရှင်းပြီးကုဗကနေ မတူညီတဲ့ လှည့်နည်း 18 မျိုးရှိပြီး နှစ်ချက်လှည့်ရုံနဲ့ မတူညီတဲ့ အနေအထား 243 မျိုး ရှိနေပါပြီ။';

  @override
  String get cubeSecret52 =>
      'အနားတစ်ခုတည်းကို နေရာမှာတင် လှန်လိုက်ရင်လည်း ပြန်မလှန်မချင်း 3×3 ကို ဖြေရှင်းလို့မရပါဘူး။';

  @override
  String get cubeSecret53 =>
      '4×4 မှာ ပုံသေအလယ်တွေ မရှိပါဘူး။ ဒါကြောင့် ကုဗကြီးတွေမှာ 3×3 မှာ ဘယ်တော့မှ မဖြစ်နိုင်တဲ့ ထူးဆန်းတဲ့အခြေအနေ \"parity\" ရှိပါတယ်။';

  @override
  String get cubeSecret54 =>
      '3×3 မှာ အလယ်တွေဟာ အချင်းချင်း ဘယ်တော့မှ နေရာမလဲပါဘူး။ ဒါကြောင့် စံကုဗမှာ အဖြူက အဝါရဲ့ မျက်နှာချင်းဆိုင်မှာ အမြဲရှိပါတယ်။';

  @override
  String get cubeSecret55 =>
      'Netflix မှတ်တမ်းရုပ်ရှင် \"The Speed Cubers\" (2020) က ချန်ပီယံ Feliks Zemdegs နဲ့ Max Park တို့ရဲ့ ခင်မင်မှုအကြောင်း ပြောပြပါတယ်။';

  @override
  String get cubeSecret56 =>
      'ဩစတြေးလျကစားသမား Feliks Zemdegs ဟာ 2010 ပြည့်လွန်နှစ်တွေမှာ 3×3 ကမ္ဘာ့စံချိန်တွေကို အကြိမ်ကြိမ် ချိုးခဲ့ပါတယ်။';

  @override
  String get cubeSecret57 =>
      'ကုဗကို 1977 မှာ ဟန်ဂေရီနိုင်ငံမှာ \"Magic Cube\" ဆိုတဲ့ နာမည်နဲ့ ပထမဆုံး စရောင်းခဲ့ပါတယ်။';

  @override
  String get cubeSecret58 =>
      'ကုဗကို 1980 မှာ ကမ္ဘာတစ်ဝန်း စရောင်းခဲ့ပြီး အဲဒီကတည်းက သန်းရာပေါင်းများစွာ ရောင်းခဲ့ရပါပြီ။ သမိုင်းမှာ အရောင်းရဆုံး ကစားစရာတွေထဲက တစ်ခုပါ။';

  @override
  String get cubeSecret59 =>
      '1983 မှာ ကုဗဟာ စနေနေ့မနက်တိုင်းပြတဲ့ ကိုယ်ပိုင်ကာတွန်းကားမှာ မျက်နှာပါတဲ့ မှော်ကုဗအဖြစ် သရုပ်ဆောင်ခဲ့ပါသေးတယ်။';

  @override
  String get cubeSecret60 =>
      'ကုဗဟာ နယူးယောက်က Museum of Modern Art ရဲ့ ဒီဇိုင်းစုဆောင်းမှုထဲမှာ ပါဝင်ပါတယ်။';

  @override
  String get cubeSecret61 =>
      'တရားဝင်ပြိုင်ပွဲတွေ ကြီးကြပ်တဲ့ World Cube Association ကို 2004 မှာ တည်ထောင်ခဲ့ပါတယ်။ အဲဒီကတည်းက လူသိန်းပေါင်းများစွာ ယှဉ်ပြိုင်ခဲ့ကြပါပြီ။';

  @override
  String get cubeSecret62 =>
      'တရားဝင် ကုဗပြိုင်ပွဲတွေကို နိုင်ငံ 100 ကျော်မှာ ကျင်းပပါတယ်။';

  @override
  String get cubeSecret63 =>
      'အမြန်ဆုံးကစားသမားတွေဟာ ဖြေရှင်းနေစဉ် တစ်စက္ကန့်ကို 10 ချက်ကျော် လှည့်ကြပါတယ်။';

  @override
  String get cubeSecret64 =>
      'ထိပ်တန်းကစားသမားတွေဟာ 3×3 ကို လက်တစ်ဖက်တည်းနဲ့ 7 စက္ကန့်အောက်မှာ ဖြေရှင်းနိုင်ပါတယ်။';

  @override
  String get cubeSecret65 =>
      'လူသိများတဲ့ အမြန်နည်းလမ်းတွေကို တီထွင်သူတွေရဲ့ နာမည်နဲ့ ခေါ်ပါတယ်။ Roux က Gilles Roux၊ ZZ က Zbigniew Zborowski ကို အစွဲပြုတာပါ။';

  @override
  String get cubeSecret66 =>
      'CFOP အမြန်နည်းလမ်းမှာ နောက်ဆုံးအလွှာအတွက်ချည်း ဖော်မြူလာ 78 ခု ရှိပါတယ်။ OLL အတွက် 57 ခု၊ PLL အတွက် 21 ခုပါ။';

  @override
  String get cubeSecret67 =>
      'အခြေခံနည်းလမ်းက 100 ချက်လောက် လိုပါတယ်။ CFOP သုံးတဲ့ အမြန်ကစားသမားတွေက ပျမ်းမျှ 55 ချက်ကနေ 60 လောက်ပဲ လိုပါတယ်။';

  @override
  String get cubeSecret68 =>
      'Jessica Fridrich က သူ့အမြန်နည်းလမ်းကို 1997 ကတည်းက အင်တာနက်မှာ မျှဝေခဲ့ပြီး ဒီနေ့အထိ လူကြိုက်အများဆုံး ဖြစ်နေဆဲပါ။';

  @override
  String get cubeSecret69 =>
      'Herbert Kociemba ရဲ့ 1992 နှစ်ဆင့် algorithm က ဘယ်ကုဗအတွက်မဆို 20 ချက်လောက်ရှိတဲ့ အဖြေကို ခဏလေးနဲ့ ရှာပေးပါတယ်။';

  @override
  String get cubeSecret70 =>
      'R, U, F လို လှည့်ချက်ပြစာလုံးတွေဟာ 1980 ဝန်းကျင်က သင်္ချာပညာရှင် David Singmaster ဆီက လာတာပါ။';

  @override
  String get cubeSecret71 => 'စစ်တုရင်ကွက်ပုံစံက သုံးချက်ပဲ လိုပါတယ်- M2 E2 S2';

  @override
  String get cubeSecret72 =>
      'ကစားသမားတွေဟာ အကြိုက်ဆုံးဖော်မြူလာတွေကို Sune, Niklas, T-perm လို ရယ်စရာနာမည်တွေ ပေးကြပါတယ်။';

  @override
  String get cubeSecret73 =>
      'ပြိုင်ပွဲမှာ အချိန်မစခင် ကုဗကို ကြည့်ဖို့ 15 စက္ကန့် ရပါတယ်၊ ဒါပေမဲ့ လှည့်လို့တော့ မရပါဘူး။';

  @override
  String get cubeSecret74 =>
      'ပြိုင်ပွဲသုံး အချိန်မှတ်စက်က လက်နှစ်ဖက်ကို ခုံပြားပေါ်က မလိုက်တာနဲ့ စပြီး လက်နှစ်ဖက်လုံး ပြန်ချလိုက်ရင် ရပ်ပါတယ်။';

  @override
  String get cubeSecret75 =>
      '\"5 ကြိမ်ပျမ်းမျှ\" မှာ အကောင်းဆုံးနဲ့ အဆိုးဆုံးအချိန်ကို ဖယ်ပြီး အလယ်သုံးခုကို ပျမ်းမျှယူပါတယ်။';

  @override
  String get cubeSecret76 =>
      '2016 ဝန်းကျင်ကစပြီး အမြန်ကုဗအများစုထဲမှာ သံလိုက်တွေ ပါပါတယ်။ အလွှာတွေ နေရာတကျ ကပ်သွားအောင် ကူညီပေးပါတယ်။';

  @override
  String get cubeSecret77 =>
      'အမြန်ကုဗရဲ့ အလယ်အဖုံးတိုင်းအောက်မှာ ဝက်အူတစ်ချောင်းနဲ့ စပရင်တစ်ခု ပုန်းနေပါတယ်။ ဒါကြောင့် တင်းအောင် ဒါမှမဟုတ် လျော့အောင် ချိန်လို့ရပါတယ်။';

  @override
  String get cubeSecret78 =>
      'အမြန်ကစားသမားတွေဟာ ကုဗပိုမြန်ပြီး ပိုချောအောင် အထူးဆီလီကွန်ချောဆီ ထည့်ကြပါတယ်။';

  @override
  String get cubeSecret79 =>
      'Bluetooth ပါတဲ့ စမတ်ကုဗတွေက သင်လှည့်သမျှကို ဖုန်းထဲက အက်ပ်ဆီ ပို့ပေးပါတယ်။';

  @override
  String get cubeSecret80 =>
      'မြန်တဲ့ကစားသမားတွေဟာ ကုဗတစ်ခုလုံးကို လှည့်ခဲပါတယ်။ အဲဒီအစား မြန်ဆန်တဲ့ \"finger tricks\" နဲ့ အလွှာတွေကို တောက်လှည့်ကြပါတယ်။';

  @override
  String get cubeSecret81 =>
      'Square-1 က လှည့်လိုက်တိုင်း ပုံသဏ္ဌာန်ပြောင်းလို့ ဖြေရှင်းဖို့ အရင်ဆုံး ကုဗပုံစံ ပြန်ဖြစ်အောင် လုပ်ရပါတယ်။';

  @override
  String get cubeSecret82 =>
      'Clock ဟာ လှည့်လို့ရတဲ့မျက်နှာ လုံးဝမပါတဲ့ တရားဝင်ပြိုင်ပွဲ ပဟေဠိပါ။ ဒိုင်ခွက်တွေကို လှည့်ပြီး ပင်တွေကို နှိပ်ရပါတယ်။';

  @override
  String get cubeSecret83 =>
      'Pyraminx က ပိရမစ်ပုံ ပဟေဠိဖြစ်ပြီး လွယ်ကူတဲ့ ထိပ်ဖျားတွေ မပါဘဲ အနေအထား 933,120 မျိုး ရှိပါတယ်။';

  @override
  String get cubeSecret84 =>
      'Mirror Blocks ဟာ မျက်နှာအားလုံး အရောင်တူတဲ့ 3×3 ပါ။ အပိုင်းတွေရဲ့ ပုံသဏ္ဌာန်နဲ့ အရွယ်အစားကို ကြည့်ပြီး ဖြေရှင်းရပါတယ်။';

  @override
  String get cubeSecret85 =>
      'Void Cube ဟာ အလယ်တွေ လုံးဝမရှိတဲ့ 3×3 ပါ။ မျက်နှာတိုင်းက အပေါက်ကနေ ဟိုဘက်ကို ထွင်းမြင်ရပါတယ်။';

  @override
  String get cubeSecret86 =>
      'Gear Cube မှာ မျက်နှာတစ်ခုကို လှည့်လိုက်ရင် ပဟေဠိတစ်ခုလုံးက ဂီယာလေးတွေ လည်သွားပါတယ်။';

  @override
  String get cubeSecret87 =>
      'Floppy Cube ဟာ အလွှာတစ်ခုတည်း ပြားသွားတဲ့ 3×3 ဖြစ်လို့ ပထမဆုံးလှည့်ကစားတဲ့ ပဟေဠိအဖြစ် အရမ်းကောင်းပါတယ်။';

  @override
  String get cubeSecret88 =>
      'ဂျပန်မှာ ကုဗအများအပြားက အရောင်စီစဉ်ပုံ မတူပါဘူး။ အဖြူရဲ့ မျက်နှာချင်းဆိုင်မှာ အဝါအစား အပြာရှိပါတယ်။';

  @override
  String get cubeSecret89 =>
      'အနုပညာရှင်တွေဟာ ကုဗရာပေါင်းများစွာနဲ့ ပုံတူကြီးတွေ ဖန်တီးကြပါတယ်။ တစ်ခုချင်းကို လှည့်ပြီး မျက်နှာတစ်ဖက်က ပုံရဲ့ ပစ်ဆယ်အနည်းငယ် ဖြစ်လာစေပါတယ်။';

  @override
  String get cubeSecret90 =>
      'ကုဗကမ္ဘာ့စံချိန် အများအပြားကို ဆယ်ကျော်သက်တွေက တင်ခဲ့တာပါ။';

  @override
  String get cubeSecret91 =>
      '2×2 မှာ အလယ်တွေ လုံးဝမရှိလို့ ဘယ်ထောင့်ကိုမဆို နေရာမှာ ငြိမ်နေတဲ့ထောင့်လို့ သတ်မှတ်နိုင်ပါတယ်။';

  @override
  String get cubeSecret92 =>
      '3×3 မှာ မြင်ရတဲ့အပိုင်း 26 ခု ရှိပါတယ်။ ထောင့် 8 ခု၊ အနား 12 ခုနဲ့ အလယ် 6 ခုပါ။';

  @override
  String get cubeSecret93 =>
      'ထောင့်မှာ စတစ်ကာ 3 ခု၊ အနားမှာ 2 ခု၊ အလယ်မှာ 1 ခုပဲ ရှိပါတယ်။ 3×3 တစ်ခုလုံးမှာ စတစ်ကာ 54 ခုပါ။';

  @override
  String get cubeSecret94 =>
      'ဟန်ဂေရီက မူရင်းကုဗကို \"Bűvös kocka\" လို့ ခေါ်ပြီး ဟန်ဂေရီဘာသာနဲ့ \"မှော်ကုဗ\" လို့ အဓိပ္ပာယ်ရပါတယ်။';

  @override
  String get cubeSecret95 =>
      '2020 မှာ Ernő Rubik က သူ့တီထွင်မှုအကြောင်း \"Cubed\" ဆိုတဲ့ စာအုပ်ကို ရေးခဲ့ပါတယ်။';

  @override
  String get cubeSecret96 =>
      'Pyraminx, Megaminx, Square-1 နဲ့ Clock တို့ဟာ 2×2 ကနေ 7×7 အထိ ကုဗတွေနဲ့အတူ တရားဝင်ပြိုင်ပွဲ ပဟေဠိတွေ ဖြစ်ပါတယ်။';

  @override
  String get cubeSecret97 =>
      'တရားဝင်ပြိုင်ပွဲတွေမှာ ရောမွှေမှုတိုင်းကို ကွန်ပျူတာက ဖန်တီးလို့ ဘယ်သူမှ အဲဒီကုဗကို ကြိုလေ့ကျင့်လို့မရပါဘူး။';

  @override
  String get cubeSecret98 =>
      '3×3 မှာ အရောင် 6 ရောင်ရှိပြီး အရောင်တိုင်းမှာ ဘယ်တော့မှမပြောင်းတဲ့ မျက်နှာချင်းဆိုင်အရောင် ရှိပါတယ်။';

  @override
  String get cubeSecret99 =>
      'ကစားသမားတွေက ကိုယ့်အကောင်းဆုံးအချိန်ကို \"PB\" လို့ ခေါ်ပါတယ်။ personal best (ကိုယ်ပိုင်စံချိန်) ရဲ့ အတိုကောက်ပါ။';

  @override
  String get cubeSecret100 =>
      'ကုဗကို ကြိုက်တဲ့မျက်နှာကနေ စဖြေရှင်းနိုင်ပါတယ်။ အလယ်တွေရဲ့ အရောင်က အပိုင်းတိုင်း ဘယ်နေရာမှာ ရှိရမလဲ အမြဲပြောပြပါတယ်။';

  @override
  String coachRepeatOf(int count, int total) {
    return '$total ခုတွင် $count';
  }

  @override
  String get coachMessyBottom =>
      'အောက်အလွှာ ရှုပ်နေသလို မြင်ရပေမယ့် ဆက်လုပ်ပါ၊ သူ့အလိုလို ပြန်မှန်လာမယ်!';

  @override
  String get coachYellowDone => 'အဝါမျက်နှာ ပြီးပါပြီ!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'အစစ်ဖြေရှင်းမှု $total ခုတွင် $number';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'အစစ်ဖြေပြီးတိုင်း ကြယ်တစ်ပွင့် နှိပ်ပါ- $count/$total';
  }

  @override
  String get challengeAllDone =>
      '၅ ကြိမ်လုံး ပြီးပါပြီ! သင် တကယ့် ကုဗကစားသူပါ!';

  @override
  String get holdFlipYellowTitle => 'အဝါကို အပေါ်သို့ လှန်ပါ';

  @override
  String get holdFlipYellowBody =>
      'အဝါအလယ် အပေါ်၊ အဖြူ အောက်ရောက်အောင် ကုဗတစ်ခုလုံးကို လှည့်ပါ။ Academy ထဲကလိုပဲ ဖြေရှင်းနေစဉ် တစ်လျှောက်လုံး ဒီလို ကိုင်ထားပါ။';

  @override
  String get cubeSecretsDiscoveredTitle => 'တွေ့ရှိထားသော လျှို့ဝှက်ချက်များ';

  @override
  String get stepTwoFlip => 'လှန်လိုက်ပါ';

  @override
  String get stepTwoFlipBody =>
      'သင့်အဖြူဘက် ပြီးပါပြီ! ကုဗကို လှန်ပါ- အဖြူ အောက်၊ အဝါ အပေါ်။ အခု အဝါ အပေါ်မူနေသော ထောင့်များကို ရေတွက်ပါ- မရှိ၊ တစ်ခု သို့မဟုတ် နှစ်ခု။ နောက်တွင် အားလုံးကို အဝါဖြစ်စေမည့် ပျော်စရာ လှည့်ကွက်တစ်ခု လာပါမည်။';

  @override
  String get stepCornersRight => 'အဖြူ ညာဘက်မူ';

  @override
  String get stepMiddleWrongSlot => 'နေရာမှားနေသော အနား';

  @override
  String get stepMiddleWrongSlotBody =>
      'အဝါမပါသော အနားသည် အခြားအနား၏ နေရာတွင် ရောက်နေနိုင်သည်။ ၎င်းကို အပေါ်တွန်းထုတ်ရန် အပေါ်အနား တစ်ခုခုကို ထိုနေရာ ထည့်ပါ၊ ပြီးလျှင် ညှိ၍ ၎င်း၏နေရာသို့ ထည့်ပါ။';

  @override
  String get stepTwistThree => 'ထောင့်သုံးခု လှည့်နေ';

  @override
  String get stepTwistAll => 'လေးခုလုံး လှည့်နေ';

  @override
  String get stepF2lWhiteUp => 'အဖြူ အပေါ်မူ';

  @override
  String get stepF2lWhiteUpBody =>
      'အဖြူ အပေါ်မူနေသော ထောင့်ကို မထည့်နိုင်သေးပါ။ နေရာကို မြှင့်၊ အပေါ်ကို နှစ်ကြိမ်လှည့်ပြီး နေရာကို ပြန်ချပါ- ယခု အဖြူ ဘေးမူပြီး ထောင့်နှင့်အနား တစ်တွဲဖြစ်သည်။ ထို့နောက် တွဲကို ထည့်ပါ။';

  @override
  String get stepF2lSplit => 'ထောင့်နှင့်အနား ခွဲနေ';

  @override
  String get stepF2lSplitBody =>
      'ထောင့်နှင့် ၎င်း၏အနား အပေါ်တွင် ခွဲနေလျှင် မထည့်မီ ပေါင်းပါ။ နေရာလွတ်ကို သုံးပါ- မြှင့်၊ အပိုင်းနှစ်ခု နီးလာစေရန် အပေါ်ကိုလှည့်ပြီး ပြန်ချပါ။ တွဲအဖြစ် ဘေးချင်းကပ်လျှင် ထည့်ပါ။';

  @override
  String get stepF2lStuck => 'နေရာတွင် ပိတ်မိသော အပိုင်း';

  @override
  String get stepF2lStuckBody =>
      'နေရာတွင် ပိတ်မိနေသော သို့မဟုတ် မှားသောအပိုင်းနှင့် တွဲနေသော ထောင့် သို့မဟုတ် အနားကို အရင်ထုတ်ရမည်။ တိုတောင်းသော ထည့်လှည့်ကွက်ဖြင့် အပေါ်တင်ပြီး တွဲကာ အခြားတွဲများကဲ့သို့ ထည့်ပါ။';

  @override
  String get stepOllNoneUp => 'အပေါ်အဝါ ထောင့် မရှိ';

  @override
  String get stepOllNoneUpBody =>
      'အပေါ်တွင် အဝါပြသော ထောင့် မရှိလား။ ရှေ့ဘယ်ထောင့်၏ အဝါ ဘယ်ဘက်မူသည်အထိ အပေါ်ကိုလှည့်ပြီး Sune လုပ်ပါ။ ပြန်ရေတွက်ပြီး နောက် Sune အတွက် ကိုင်ပါ- အပေါ်အဝါ ထောင့်တစ်ခုတည်းကို ရှေ့ဘယ်တွင် ထားပါ။';

  @override
  String get stepOllTwoUp => 'အပေါ်အဝါ ထောင့်နှစ်ခု';

  @override
  String get stepOllTwoUpBody =>
      'ထောင့်နှစ်ခု အပေါ်တွင် အဝါပြသလား။ ရှေ့ဘယ်ထောင့်၏ အဝါ သင့်ဘက်မူသည်အထိ အပေါ်ကိုလှည့်ပြီး Sune လုပ်ပါ။ ပြန်ရေတွက်ပြီး ထပ်လုပ်ပါ; Sune အများဆုံး သုံးကြိမ်။';

  @override
  String get stepPllDiagonal => 'headlights မရှိ';

  @override
  String get stepPllDiagonalBody =>
      'မည်သည့်ဘက်တွင်မှ headlights မရှိလျှင် ထောင့်ဖြတ်ထောင့်နှစ်ခုကို လဲရမည်- မည်သည့်ဘက်မှမဆို Y-perm လုပ်ပါ။ ပြီးလျှင် အနားများကို ကြည့်ပါ- မပြီးသေးလျှင် U-perm ဖြင့် အပြီးသတ်ပါ။';

  @override
  String get stepPllUTwice => 'အနားများ ပြောင်းပြန်လည်';

  @override
  String get stepPllNoEdge => 'ကိုက်သော အနား မရှိ';

  @override
  String get stepBigCenterBar => 'အလယ်တစ်ခု တည်ဆောက်';

  @override
  String get stepBigCenterBarBody =>
      'အရောင်တူ အလယ်အပိုင်း နှစ်ခုကို ဘားတစ်ခုအဖြစ် ပေါင်း၊ အတွင်းအလွှာဖြင့် ၎င်း၏မျက်နှာပြင်သို့ ထိုးသွင်း၊ အပေါ်ကိုလှည့်ပြီး အလွှာကို ပြန်လှည့်ပါ။ အလယ်တစ်ခု၊ ထို့နောက် ဆန့်ကျင်ဘက်အလယ်၊ ထို့နောက် ပတ်လည်ရှိ လေးခု။';

  @override
  String get stepLastTwoCenters => 'နောက်ဆုံး အလယ်နှစ်ခု';

  @override
  String get stepLastTwoCentersBody =>
      'အလယ်နှစ်ခုသာ ကျန်လျှင် ၎င်းတို့ကြား ဘားတစ်ခုလုံးကို လဲပါ- အတွင်းအလွှာဖြင့် ဘားကို မြှင့်၊ အပေါ်ကို တစ်ဝက်လှည့်ပြီး ပြန်ချပါ။ ကျန်အလယ်လေးခု ပြီးဆဲ ရှိနေသည်။';

  @override
  String get stepEdgeFlipped => 'လှန်နေသော အတောင်';

  @override
  String get stepEdgeFlippedBody =>
      'တစ်ခါတစ်ရံ ကိုက်ညီသော အတောင် လှန်နေပြီး အရောင်များ မှားဘက်မူကာ နှစ်ခု မပေါင်းနိုင်ပါ။ အတောင်လှန်စက်ဖြင့် ထိုအနားကို နေရာတွင် အရင်လှန်ပြီး ပုံမှန်အတိုင်း တွဲပါ- အလွှာ၊ လဲ၊ အလွှာပြန်။';

  @override
  String get stepParityCorners => 'ထောင့်နှစ်ခု လဲနေ';

  @override
  String get stepParityCornersBody =>
      'အပေါ်ထောင့် နှစ်ခုသာ လဲနေပုံရပြီး အခြား ဘာမှ မရှိလား။ ၎င်းလည်း PLL parity ဖြစ်သည်။ ရှေ့တွင်ကိုင်၊ အနားလဲ ပြင်ဆင်ချက် လုပ်၊ ညာဘက်ရွှေ့စေရန် အပေါ်ကိုလှည့်ပြီး T-perm ဖြင့် အပြီးသတ်ပါ။';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return '$piece အနားသည် အလယ်အလွှာ၏ နေရာမှားတွင် ရှိနေသည်။ ၎င်းကို တွန်းထုတ်ရန် အပေါ်အနား တစ်ခုခုကို ထိုနေရာ ထည့်ပြီး ညှိကာ $a နှင့် $b ကြား ထည့်ပါ။';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'အပေါ်မူသော အဝါထောင့် မရှိပါ။ ရှေ့ဘယ်ထောင့်၏ အဝါ ဘယ်ဘက်တွင် ပေါ်စေရန် အပေါ်ကိုလှည့်၊ $front ကို သင့်ဘက်ထား၍ Sune လုပ်ပါ။';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'အဝါထောင့် နှစ်ခု အပေါ်မူနေသည်။ ရှေ့ဘယ်ထောင့်၏ အဝါ သင့်ဘက်မူစေရန် အပေါ်ကိုလှည့်၊ $front ကို သင့်ဘက်ထား၍ Sune လုပ်ပါ။';
  }

  @override
  String get cuePllEdgesAgain =>
      'အနားသုံးခု ပြောင်းပြန်လည်သွားသည်။ ပြီးသောဘက်ကို နောက်တွင်ထားပြီး U-perm ကို နောက်တစ်ကြိမ် လုပ်ပါ။';

  @override
  String cueEdgeFlipped(String piece) {
    return '$piece အတောင် လှန်နေ၍ မတွဲနိုင်သေးပါ။ အတောင်လှန်စက်ဖြင့် အနားကို နေရာတွင်လှန်ပြီး တွဲပါ- အလွှာ၊ လဲ၊ အလွှာပြန်။';
  }

  @override
  String get cueParityCorners =>
      'ဖုံးကွယ်ထားသော PLL parity- ထောင့်နှစ်ခုသာ လဲနေပုံရသည်။ ရှေ့တွင်ထားပြီး အနားလဲ ပြင်ဆင်ချက် လုပ်ကာ အပေါ်လှည့်ခြင်းနှင့် T-perm ဖြင့် အပြီးသတ်ပါ။';

  @override
  String capMiddlePopWrong(String piece) {
    return '$piece အနား နေရာမှားတွင် ရှိသည်။ ထုတ်ရန် အပေါ်အနား တစ်ခုခုကို ထိုနေရာ ထည့်ပါ။';
  }

  @override
  String get chunkEdgeFlip => 'အတောင်လှန်စက်';

  @override
  String get holdPillHint => '3D ကုဗကို ဤမြင်ကွင်းသို့ ပြန်လှည့်ရန် နှိပ်ပါ';

  @override
  String get algorithmPractice => 'algorithm ကို လေ့ကျင့်ရန်';

  @override
  String get algorithmPracticeAgain => 'ထပ်လေ့ကျင့်ရန်';

  @override
  String lessonExampleDone(int index) {
    return 'ဥပမာ $index ပြီးပါပြီ — တော်လိုက်တာ။';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'လေ့ကျင့်ခန်း $index ပြီးပါပြီ — အရမ်းတော်တယ်။';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'ရှေ့-ညာထောင့်ကို ထုတ်ပြီး ပြန်ထည့်သည်- ဖော်မြူလာအများစု အခြေခံထားသည့် လှုပ်ရှားမှု လေးခု ပုံစံ။';

  @override
  String get algoPurposeRightTrigger =>
      'ရှေ့-ညာနေရာအပေါ်ရှိ ထောင့်ကို အောက်အလွှာသို့ ချပေးသည်။ မှန်မှန်ကန်ကန် နေရာကျသည်အထိ ထပ်လုပ်ပါ။';

  @override
  String get algoPurposeLeftTrigger =>
      'ရှေ့-ဘယ်နေရာအပေါ်ရှိ ထောင့်ကို အောက်အလွှာသို့ ချပေးသည်။ မှန်မှန်ကန်ကန် နေရာကျသည်အထိ ထပ်လုပ်ပါ။';

  @override
  String get algoPurposeDownTrigger =>
      'အပေါ် ရှေ့-ညာထောင့်ကို နေရာတွင်ပင် လှည့်သည်။ အဝါရောင် အပေါ်သို့ မျက်နှာမူသည်အထိ ထပ်လုပ်ပါ။';

  @override
  String get algoPurposeEdgeRight =>
      'အပေါ်-ရှေ့ အနားကို အလယ်အလွှာ၏ ညာဘက်နေရာသို့ ထည့်သည်။';

  @override
  String get algoPurposeEdgeLeft =>
      'အပေါ်-ရှေ့ အနားကို အလယ်အလွှာ၏ ဘယ်ဘက်နေရာသို့ ထည့်သည်။';

  @override
  String get algoPurposeYellowCross =>
      'အပေါ်အနားများကို လှန်၍ အဝါအစက်၊ L ပုံ သို့မဟုတ် မျဉ်းကို အဝါကြက်ခြေခတ် ဖြစ်စေသည်။';

  @override
  String get algoPurposeSune =>
      'အပေါ်ထောင့် သုံးခုကို တစ်ပြိုင်နက် လှည့်ပြီး အောက်အလွှာများ မပျက်စေဘဲ အဝါမျက်နှာကို ပြီးစေသည်။';

  @override
  String get algoPurposeEdgeSwap =>
      'အပေါ်ရှိ ရှေ့အနားနှင့် ဘယ်အနားကို လဲလှယ်သည်၊ ကျန်အဝါကြက်ခြေခတ်သည် နေရာတွင် ရှိနေသည်။';

  @override
  String get algoPurposeCornerCycle =>
      'အပေါ်ထောင့် သုံးခုကို စက်ဝိုင်းပုံ ရွှေ့ပြီး ရှေ့-ညာထောင့်ကမူ နေရာတွင် ရှိနေသည်။';

  @override
  String get algoPurposeTPerm =>
      'ဘေးချင်းကပ် အပေါ်ထောင့် နှစ်ခု (နှင့် အပေါ်အနား နှစ်ခု) ကို အောက်အလွှာများ မထိခိုက်စေဘဲ လဲလှယ်သည်။';

  @override
  String get algoPurposeTPermTwo =>
      'ဘေးချင်းကပ် အပေါ်ထောင့် နှစ်ခုကို အောက်အလွှာ မထိခိုက်စေဘဲ လဲလှယ်သည်။';

  @override
  String get algoPurposeYPerm =>
      'ထောင့်ဖြတ် မျက်နှာချင်းဆိုင် အပေါ်ထောင့် နှစ်ခု (နှင့် အပေါ်အနား နှစ်ခု) ကို အောက်အလွှာများ မထိခိုက်စေဘဲ လဲလှယ်သည်။';

  @override
  String get algoPurposeYPermTwo =>
      'ထောင့်ဖြတ် မျက်နှာချင်းဆိုင် အပေါ်ထောင့် နှစ်ခုကို အောက်အလွှာ မထိခိုက်စေဘဲ လဲလှယ်သည်။';

  @override
  String get algoPurposeUPerm =>
      'အပေါ်အနား သုံးခုကို စက်ဝိုင်းပုံ ရွှေ့ပြီး ထောင့်လေးခုစလုံး နေရာတွင် ရှိနေသည်။';

  @override
  String get algoPurposeCenterBar =>
      'အလယ်အပိုင်းတန်းတစ်ခုကို အပေါ်မှ ရှေ့အလယ်သို့ လျှောထည့်ပြီး အလွှာကို ပြန်ထားသည်။';

  @override
  String get algoPurposeCenterCycle =>
      'ပြီးပြီးသား အလယ်များ မပျက်စေဘဲ ကျန်နေသည့်အပိုင်းကို ထည့်ရန် အလယ်အပိုင်း သုံးခုကို လှည့်ပတ်သည်။';

  @override
  String get algoPurposeEdgePair =>
      'ကိုက်ညီသည့် အနားအပိုင်း နှစ်ခုကို အနားတစ်ခုအဖြစ် ဆက်ပြီး သိမ်းထားသည်၊ အလယ်များ မပျက်ပါ။';

  @override
  String get algoPurposeEdgeLast =>
      'နောက်ဆုံး အနားနှစ်ခုကို တစ်ပြိုင်နက် တွဲပေးပြီး အလယ်များ ပြီးဆုံးလျက် ရှိနေသည်။';

  @override
  String get algoPurposeEdgeFlip =>
      'ရှေ့-ညာ အနားကို နေရာတွင်ပင် လှန်ပြီး ၎င်း၏အပိုင်းများ တွဲနိုင်အောင် လုပ်သည်။';

  @override
  String get algoPurposeOllParity =>
      'အပေါ်အနား တစ်ခုတည်းကို လှန်သည်၊ 3×3 တွင် ဘယ်တော့မှ မဖြစ်သည့် အခြေအနေ (OLL parity)။';

  @override
  String get algoPurposeFiveParity =>
      'မတွဲနိုင်သည့် 5×5 ၏ နောက်ဆုံးအနားကို အပြင်ဘက်အပိုင်း နှစ်ခု လဲလှယ်၍ ပြင်သည်။';

  @override
  String get algoPurposePllParity =>
      'အပေါ်ရှိ ရှေ့အနားနှင့် နောက်အနားကို လဲလှယ်သည်၊ 3×3 တွင် မဖြစ်နိုင်သည့် လဲလှယ်မှု (PLL parity)။';
}
