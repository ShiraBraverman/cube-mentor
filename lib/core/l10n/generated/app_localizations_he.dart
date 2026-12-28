// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline => 'סרקו, פתרו ושלטו בכל קובייה מ־2×2 ועד 6×6.';

  @override
  String get chooseCubeSize => 'בחרו את הקובייה שלכם';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'מתחילים';

  @override
  String get cubeLevel3 => 'קלאסי';

  @override
  String get cubeLevel4 => 'מתקדמים';

  @override
  String get cubeLevel5 => 'מומחים';

  @override
  String get cubeLevel6 => 'אלופים';

  @override
  String get carouselPrevious => 'הקובייה הקודמת';

  @override
  String get carouselNext => 'הקובייה הבאה';

  @override
  String get chooseMode => 'מה תרצו לעשות?';

  @override
  String get modePlayground => 'מגרש תלת־ממד';

  @override
  String get modePlaygroundDesc => 'סובבו שכבות, ערבבו והריצו מהלכים בתלת־ממד.';

  @override
  String get modeScanSolve => 'סריקה ופתרון';

  @override
  String get modeScanSolveDesc => 'סרקו את הקובייה במצלמה וקבלו פתרון.';

  @override
  String get modeAcademy => 'אקדמיה';

  @override
  String get modeAcademyDesc => 'למדו צעד אחר צעד בשיעורים אינטראקטיביים.';

  @override
  String get language => 'שפה';

  @override
  String get languageSearch => 'חיפוש שפה';

  @override
  String get languageNoResults => 'אין שפה שמתאימה לחיפוש.';

  @override
  String playgroundTitle(int size) {
    return 'מגרש $size×$size';
  }

  @override
  String get scramble => 'ערבוב';

  @override
  String get reset => 'איפוס';

  @override
  String get undo => 'ביטול';

  @override
  String get speed => 'מהירות';

  @override
  String get xray => 'רנטגן: לראות דרך הקובייה';

  @override
  String get prime => 'הפוך';

  @override
  String get wide => 'רחב';

  @override
  String layer(int index) {
    return 'שכבה $index';
  }

  @override
  String get cubeRotations => 'סיבובי קובייה';

  @override
  String get play => 'נגן';

  @override
  String get pause => 'השהה';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מהלכים',
      one: 'מהלך אחד',
      zero: 'אין מהלכים',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'פתורה';

  @override
  String get scrambled => 'מעורבבת';

  @override
  String get orbitHint =>
      'גררו שורה כדי לסובב אותה · גררו את הרקע כדי לסובב את הקובייה';

  @override
  String get notationPad => 'כפתורי מהלכים';

  @override
  String get solve => 'פתרון';

  @override
  String get solving => 'פותר…';

  @override
  String get solveFast => 'פתרון מהיר';

  @override
  String get solveLearn => 'ללמוד צעד אחר צעד';

  @override
  String get solveModeGuided => 'מודרך (3 שכבות)';

  @override
  String get solveModeFast => 'מהיר (אופטימלי)';

  @override
  String solveUnavailable(int size) {
    return 'הפותר ל־$size×$size יגיע בעדכון הבא.';
  }

  @override
  String get solveAlreadySolved => 'הקובייה כבר פתורה.';

  @override
  String solveFailed(String reason) {
    return 'אי אפשר לפתור את הקובייה הזו ($reason).';
  }

  @override
  String get solveEngineMissing => 'מנוע הפתרון אינו זמין במכשיר הזה.';

  @override
  String get solveComplete => 'נפתרה! כל הכבוד.';

  @override
  String solveSummary(int count) {
    return '$count מהלכים';
  }

  @override
  String get nextMove => 'המהלך הבא';

  @override
  String get previousMove => 'המהלך הקודם';

  @override
  String get halfTurnHalfway =>
      'יפה, הגעתם לחצי! סובבו אותה פעם נוספת לאותו כיוון לסיבוב כפול (180°).';

  @override
  String get wideTurnInner =>
      'מצוין! עכשיו החליקו את השכבה הפנימית הסמוכה כדי להשלים את הסיבוב הרחב.';

  @override
  String get wideTurnOuter =>
      'מצוין! עכשיו החליקו את השכבה החיצונית שלידה כדי להשלים את הסיבוב הרחב.';

  @override
  String get wideTurnMore =>
      'מצוין! המשיכו להחליק את השכבות אחת אחת לפי החץ כדי להשלים את הסיבוב הרחב.';

  @override
  String get guideSwipeHint =>
      'החליקו את השכבה שהחץ מסמן בכיוון החץ, או הקישו על הבא.';

  @override
  String get guideRotateHint =>
      'סובבו את כל הקובייה כפי שהחץ מראה: הקישו על הבא.';

  @override
  String get guideWrongMove =>
      'לא הסיבוב הזה, שום דבר לא נהרס! עקבו אחרי החץ המודגש.';

  @override
  String get guideExit => 'יציאה מההדרכה';

  @override
  String get colorWhite => 'לבן';

  @override
  String get colorYellow => 'צהוב';

  @override
  String get colorGreen => 'ירוק';

  @override
  String get colorBlue => 'כחול';

  @override
  String get colorRed => 'אדום';

  @override
  String get colorOrange => 'כתום';

  @override
  String get phaseOptimal2x2 => 'הפתרון הקצר ביותר';

  @override
  String get phaseKociemba1 => 'שלב 1 · כיוון החלקים';

  @override
  String get phaseKociemba2 => 'שלב 2 · סיום הקובייה';

  @override
  String get phaseLblCross => 'צלב לבן מותאם למרכזים';

  @override
  String get phaseLblCorners => 'פינות השכבה הראשונה';

  @override
  String get phaseLblMiddle => 'השלמת השכבה האמצעית';

  @override
  String get phaseLblYellowCross => 'צלב צהוב';

  @override
  String get phaseLblYellowEdges => 'התאמת קצוות הצלב הצהוב';

  @override
  String get phaseLblYellowCorners => 'מיקום הפינות למקומן';

  @override
  String get phaseLblYellowCornersOrient => 'סיבוב הפינות לצבעים הנכונים';

  @override
  String get crownFirst => 'השכבה הראשונה';

  @override
  String get crownSecond => 'השכבה השנייה';

  @override
  String get crownThird => 'השכבה השלישית';

  @override
  String get crownFirstGoal => 'הפאה הלבנה והשכבה הראשונה';

  @override
  String get crownSecondGoal => 'השכבה האמצעית';

  @override
  String get crownThirdGoal => 'הפאה הצהובה והשכבה האחרונה';

  @override
  String get subStepGoal11 =>
      'בונים צלב לבן שבו כל קצה לבן מתאים גם לצבע המרכז שלידו.';

  @override
  String get subStepGoal12 =>
      'מכניסים את 4 הפינות הלבנות למקומות התואמים שלהן ומסיימים את הפאה הלבנה ואת כל השכבה הראשונה.';

  @override
  String get subStepGoal21 =>
      'מכניסים את 4 הקצוות של השכבה האמצעית בלי לפרק את השכבה הראשונה.';

  @override
  String get subStepGoal31 => 'בונים צלב צהוב בשכבה האחרונה.';

  @override
  String get subStepGoal32 =>
      'מחליפים את קצוות הצלב הצהוב עד שכל אחד מתאים למרכז הצד שלו.';

  @override
  String get subStepGoal33 =>
      'מעבירים את 4 הפינות הצהובות למקום הנכון שלהן, גם אם הן עדיין מסובבות.';

  @override
  String get subStepGoal34 =>
      'מסובבים כל פינה צהובה במקומה עד שכל המדבקות מתאימות והקובייה פתורה.';

  @override
  String get explainOptimal2x2 =>
      'הפתרון הקצר ביותר האפשרי, שנמצא בחיפוש בכל מצבי ה־2×2.';

  @override
  String get explainKociemba1 =>
      'מכוונים את כל החלקים ואוספים את קצוות השכבה האמצעית אל השכבה האמצעית.';

  @override
  String get explainKociemba2 =>
      'מסיימים רק עם ⁦U⁩, ⁦D⁩ וחצאי סיבובים, ששומרים על הכיוון.';

  @override
  String get explainLblOrient =>
      'סובבו את כל הקובייה כך שהמרכז הלבן יפנה למטה.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'הורידו את הקצה $piece אל ליד המרכז הלבן, כשהצבע בצד תואם למרכז.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'חרצית: העלו את הקצה $piece סביב המרכז הצהוב, כשהלבן פונה למעלה – עוד עלה כותרת.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'סובבו את השכבה העליונה עד שעלה הכותרת $piece יעמוד בדיוק מעל המרכז בצבע הצד שלו.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'סובבו את הפאה הזו פעמיים (180 מעלות) כדי להוריד את הקצה $piece אל המרכז הלבן – עוד זרוע של הצלב הלבן.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'הפינה $piece תקועה במקום הלא נכון. העלו אותה למעלה עם ⁦R U R\' U\'⁩.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'סובבו את השכבה העליונה עד שהפינה $piece תהיה מעל המקום שלה.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'חזרו על ⁦R U R\' U\'⁩ עד שהפינה $piece תיכנס למקומה.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'הקצה $piece בשכבה האמצעית אבל לא במקום. הוציאו אותו למעלה.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'סובבו את השכבה העליונה כך שצבע הצד של הקצה $piece יתאים למרכז.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'הכניסו את הקצה $piece ימינה: ⁦U R U\' R\' U\' F\' U F⁩.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'הכניסו את הקצה $piece שמאלה: ⁦U\' L\' U L U F U\' F\'⁩.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'סובבו את השכבה העליונה כדי למקם את הצורה הצהובה לאלגוריתם הבא.';

  @override
  String get explainLblYellowCrossAlg =>
      'בנו את הצלב הצהוב עם ⁦F R U R\' U\' F\'⁩.';

  @override
  String get explainLblYellowEdgesAlign =>
      'סובבו את השכבה העליונה כדי ליישר את הקצוות הצהובים מול המרכזים.';

  @override
  String get explainLblYellowEdgesAlg =>
      'החליפו קצוות צהובים עם ⁦R U R\' U R U2 R\' U⁩.';

  @override
  String get explainLblYellowCornersAlg =>
      'העבירו את הפינות הצהובות למקומן עם ⁦U R U\' L\' U R\' U\' L⁩.';

  @override
  String get explainLblNextCorner =>
      'סובבו את השכבה העליונה כדי להביא את הפינה הצהובה הבאה לימין־קדימה.';

  @override
  String get explainLblCornerTwist =>
      'חזרו על ⁦R\' D\' R D⁩ עד שהצהוב יפנה למעלה. התחתית תסתדר בסוף.';

  @override
  String get explainLblFinalAlign =>
      'סובבו את השכבה העליונה כדי לסיים את הקובייה.';

  @override
  String scanTitle(int size) {
    return 'סריקת $size×$size';
  }

  @override
  String get scanManualInput => 'הזנה ידנית';

  @override
  String get scanUseCamera => 'סריקה במצלמה';

  @override
  String scanFaceProgress(int current, int total) {
    return 'פאה $current מתוך $total';
  }

  @override
  String get faceUp => 'פאה עליונה';

  @override
  String get faceRight => 'פאה ימנית';

  @override
  String get faceFront => 'פאה קדמית';

  @override
  String get faceDown => 'פאה תחתונה';

  @override
  String get faceLeft => 'פאה שמאלית';

  @override
  String get faceBack => 'פאה אחורית';

  @override
  String get scanHintFront =>
      'החזיקו את הקובייה כשפאה כלשהי פונה אליכם. זו הפאה הקדמית: שמרו על אותה פאה למעלה לאורך הסריקה.';

  @override
  String get scanHintRight =>
      'מהמצב הקדמי, סובבו את כל הקובייה שמאלה פעם אחת כך שהפאה הימנית תפנה אליכם.';

  @override
  String get scanHintBack => 'מהמצב הקדמי, סובבו את כל הקובייה שמאלה פעמיים.';

  @override
  String get scanHintLeft => 'מהמצב הקדמי, סובבו את כל הקובייה ימינה פעם אחת.';

  @override
  String get scanHintUp =>
      'מהמצב הקדמי, הטו את החלק העליון אליכם כך שיפנה למצלמה.';

  @override
  String get scanHintDown =>
      'מהמצב הקדמי, הטו את החלק התחתון אליכם כך שיפנה למצלמה.';

  @override
  String get scanAlignHint => 'הראו פאה שלמה, והצילום יקרה לבד';

  @override
  String get scanCapture => 'צילום הפאה';

  @override
  String get scanGlareTip =>
      'זוהה בוהק: הטו מעט את הקובייה, או החזיקו את הטלפון מעליה כדי לחסום את האור מלמעלה.';

  @override
  String get scanDimTip => 'חשוך מדי: עברו למקום מואר יותר או הדליקו את הפנס.';

  @override
  String get scanTorch => 'פנס';

  @override
  String get scanGuideLabel =>
      'מדריך סריקה: פאות שנסרקו מוצגות בצבע. הקישו על פאה שנסרקה כדי לסרוק אותה שוב.';

  @override
  String get scanTapToRescan => 'הקישו על פאה שנסרקה כדי לסרוק אותה שוב.';

  @override
  String get scanCameraMissing => 'לא נמצאה מצלמה במכשיר.';

  @override
  String get scanCameraDenied =>
      'הגישה למצלמה נדחתה. אפשר עדיין להזין את הצבעים ידנית.';

  @override
  String get scanCameraFailed => 'לא ניתן להפעיל את המצלמה.';

  @override
  String get scanAllGood => 'כל המדבקות נראות תקינות.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מדבקות נראות שגויות',
      one: 'מדבקה אחת נראית שגויה',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'משהו לא מסתדר';

  @override
  String scanIssueColors(int count) {
    return 'כל צבע צריך להופיע בדיוק $count פעמים.';
  }

  @override
  String get scanIssueCenters => 'לשני מרכזים יש אותו צבע.';

  @override
  String get scanIssuePieces =>
      'בדקו את המדבקות המהבהבות: הצבעים שלהן לא מתאימים זה לזה.';

  @override
  String get scanIssueTwist =>
      'בדקו את המדבקות המהבהבות: פינה אחת נראית מסובבת.';

  @override
  String get scanIssueFlip => 'בדקו את המדבקות המהבהבות: שפה אחת נראית הפוכה.';

  @override
  String get scanIssueParity =>
      'בדקו את המדבקות המהבהבות: נראה ששני חלקים הוחלפו.';

  @override
  String get scanIssueUnavailable => 'בדיקת הצבעים אינה זמינה במכשיר הזה.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מדבקות היו קשות לזיהוי: כדאי להציץ בהן.',
      one: 'מדבקה אחת הייתה קשה לזיהוי: כדאי להציץ בה.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint => 'הקישו על מדבקה כדי לשנות צבע · לחיצה ארוכה לפלטה';

  @override
  String get scanRescanFace => 'סריקה חוזרת של פאה';

  @override
  String get scanCancelRescan => 'חזרה לצבעים';

  @override
  String get scanPaletteTitle => 'בחרו צבע';

  @override
  String get scanOpen3d => 'פתיחה בתלת־ממד';

  @override
  String get scanRestart => 'התחלה מחדש';

  @override
  String get modeTimer => 'טיימר מהירות';

  @override
  String get modeTimerDesc => 'ערבובים, זמן בחינה, ממוצעים ושיאים אישיים.';

  @override
  String get modeDaily => 'האתגר היומי';

  @override
  String get modeDailyDesc => 'ערבוב חדש בכל יום. שמרו על הרצף.';

  @override
  String get modePatterns => 'ספריית דוגמאות';

  @override
  String get modePatternsDesc => 'לוח שחמט, סופרפליפ ועוד – בתלת־ממד.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'רצף של $count ימים',
      one: 'רצף של יום אחד',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'אקדמיה';

  @override
  String academyProgress(int done, int total) {
    return '$done מתוך $total שיעורים הושלמו';
  }

  @override
  String get lessonAdvanced => 'מתקדם';

  @override
  String get lessonNext => 'הבא';

  @override
  String get lessonPrevious => 'הקודם';

  @override
  String get lessonFinish => 'סיום השיעור';

  @override
  String get lessonComplete => 'השיעור הושלם!';

  @override
  String get lessonNextLesson => 'לשיעור הבא';

  @override
  String get lessonBackToAcademy => 'חזרה לאקדמיה';

  @override
  String get lessonTryIt =>
      'תורכם: החליקו את השכבה שהחץ מראה, או הקישו על \"הבא\".';

  @override
  String get lessonLookAround =>
      'גררו את הרקע כדי להסתכל על הקובייה מכל הצדדים.';

  @override
  String holdPrompt(String top, String front) {
    return 'החזיקו את הקובייה כשהמרכז ה$top למעלה והמרכז ה$front מולכם.';
  }

  @override
  String get trackBeginner => '3×3 למתחילים: שכבה אחרי שכבה';

  @override
  String get trackCfop => 'מבוא ל־CFOP';

  @override
  String get trackTwoByTwo => '2×2 למתחילים';

  @override
  String get trackBigCubes => 'קוביות גדולות: רדוקציה ופריטי';

  @override
  String moveSentence(String layer, String direction) {
    return 'סובבו את $layer $direction';
  }

  @override
  String get moveFaceR => 'הפאה הימנית';

  @override
  String get moveFaceL => 'הפאה השמאלית';

  @override
  String get moveFaceU => 'הפאה העליונה';

  @override
  String get moveFaceD => 'הפאה התחתונה';

  @override
  String get moveFaceF => 'הפאה הקדמית';

  @override
  String get moveFaceB => 'הפאה האחורית';

  @override
  String moveLayerInner(int depth, String face) {
    return 'השכבה ה־$depth מ$face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth שכבות לעומק)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'שכבות $near–$far מ$face';
  }

  @override
  String get moveLayerMiddle => 'השכבה האמצעית';

  @override
  String get moveDirUp => 'למעלה';

  @override
  String get moveDirDown => 'למטה';

  @override
  String get moveDirLeft => 'שמאלה';

  @override
  String get moveDirRight => 'ימינה';

  @override
  String get moveDirClockwise => 'עם כיוון השעון';

  @override
  String get moveDirCounter => 'נגד כיוון השעון';

  @override
  String get moveDirBackClockwise => 'עם כיוון השעון, במבט מאחור';

  @override
  String get moveDirBackCounter => 'נגד כיוון השעון, במבט מאחור';

  @override
  String get moveDirHalf => 'חצי סיבוב (פעמיים)';

  @override
  String get moveRotateX => 'הטו את כל הקובייה: הפאה הקדמית עולה למעלה';

  @override
  String get moveRotateXPrime => 'הטו את כל הקובייה: הפאה הקדמית יורדת למטה';

  @override
  String get moveRotateX2 => 'הפכו את כל הקובייה: הפאה הקדמית עוברת לאחור';

  @override
  String get moveRotateY => 'סובבו את כל הקובייה: הפאה הקדמית זזה שמאלה';

  @override
  String get moveRotateYPrime => 'סובבו את כל הקובייה: הפאה הקדמית זזה ימינה';

  @override
  String get moveRotateY2 =>
      'סובבו את כל הקובייה חצי סיבוב: הפאה האחורית מגיעה קדימה';

  @override
  String get moveRotateZ =>
      'גלגלו את כל הקובייה עם כיוון השעון: הפאה העליונה עוברת ימינה';

  @override
  String get moveRotateZPrime =>
      'גלגלו את כל הקובייה נגד כיוון השעון: הפאה העליונה עוברת שמאלה';

  @override
  String get moveRotateZ2 => 'גלגלו את כל הקובייה: הפאה העליונה עוברת למטה';

  @override
  String get phaseReductionCenters => 'מרכזים';

  @override
  String get phaseReductionEdges => 'הצמדת קצוות';

  @override
  String get phaseReductionEdgeParity => 'פריטי קצוות';

  @override
  String get phaseReductionOllParity => 'פריטי OLL';

  @override
  String get phaseReductionPllParity => 'פריטי PLL';

  @override
  String get explainReductionCenterBlock =>
      'סיבובי פרוסה שמחזירים כמה חלקי מרכז למקומם בבת אחת.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'מביאים חלק מרכז $piece לפאה שלו במחזור של שלושה, בלי לפגוע במרכזים גמורים.';
  }

  @override
  String get explainReductionParityCenters =>
      'בונים מחדש את המרכזים שסיבוב הפרוסה הזיז.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'מצמידים את חלקי הקצה $piece במחזור של שלושה; המרכזים נשארים פתורים.';
  }

  @override
  String get explainReductionEdgeParity =>
      'את הקצוות האחרונים אי אפשר להצמיד רק במחזורים של שלושה (פריטי קצוות). סיבוב אחד של פרוסה פנימית פותר את זה.';

  @override
  String get explainReductionOllParity =>
      'פריטי OLL: קצה אחד הפוך – דבר שלא קורה ב־3×3. האלגוריתם הזה הופך אותו בחזרה.';

  @override
  String get explainReductionPllParity =>
      'פריטי PLL: שני קצוות מוחלפים – דבר בלתי אפשרי ב־3×3. האלגוריתם הזה מחליף אותם בחזרה.';

  @override
  String get patternsTitle => 'ספריית דוגמאות';

  @override
  String get patternsHint =>
      'הקישו על דוגמה כדי לצפות בה, ואז בצעו אותה על הקובייה שלכם.';

  @override
  String get patternCheckerboard => 'לוח שחמט';

  @override
  String get patternCubeInCube => 'קובייה בתוך קובייה';

  @override
  String get patternSuperflip => 'סופרפליפ';

  @override
  String get patternDots => 'נקודות';

  @override
  String get patternCross => 'פלוס';

  @override
  String get patternPython => 'פיתון';

  @override
  String get phasePattern => 'יוצרים את הדוגמה';

  @override
  String get explainPatternStep =>
      'בצעו כל מהלך על הקובייה שלכם. הקישו על \"פתרון\" כדי להחזיר אותה למצב רגיל.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'טיימר מהירות';

  @override
  String get timerHoldToStart => 'החזיקו ושחררו כדי להתחיל';

  @override
  String get timerReleaseToStart => 'שחררו כדי להתחיל';

  @override
  String get timerTapToStop => 'הקישו בכל מקום כדי לעצור';

  @override
  String get timerInspectionToggle => '15 שניות בחינה';

  @override
  String get timerLoadingScramble => 'יוצר ערבוב…';

  @override
  String get timerPb => 'שיא';

  @override
  String get timerSolves => 'פתרונות';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'מחיקה';

  @override
  String get timerHistory => 'היסטוריה';

  @override
  String get timerNoSolves => 'עוד אין פתרונות. ערבבו את הקובייה ויאללה!';

  @override
  String get timerNewPb => 'שיא אישי חדש!';

  @override
  String get timerClearHistory => 'ניקוי ההיסטוריה';

  @override
  String get timerScrambleHint =>
      'החזיקו את הלבן למעלה ואת הירוק מלפנים, ואז ערבבו:';

  @override
  String get dailyTitle => 'האתגר היומי';

  @override
  String dailyFor(String date) {
    return 'האתגר של $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'הרצף הארוך ביותר: $count';
  }

  @override
  String get dailyDone => 'סיימתם להיום! חזרו מחר.';

  @override
  String get dailyNotDone => 'פתרו את הערבוב של היום כדי לשמור על הרצף.';

  @override
  String get dailySolveVirtual => 'פתרו בקובייה התלת־ממדית';

  @override
  String get dailyTimeIt => 'מדדו זמן עם הקובייה שלכם';

  @override
  String get dailyHint => 'רמז';

  @override
  String dailyHintText(String moves) {
    return 'התחילו מהצלב הלבן: $moves';
  }

  @override
  String get dailyHintFailed => 'אין רמז זמין כרגע.';

  @override
  String get lessonBasics => 'הכירו את הקובייה';

  @override
  String get lessonBasicsDesc => 'חלקים, פאות ושמות המהלכים.';

  @override
  String get stepBasicsPieces => 'שלושה סוגי חלקים';

  @override
  String get stepBasicsPiecesBody =>
      'המרכזים אף פעם לא זזים, והם קובעים את צבע הפאה. לקצוות יש שני צבעים ולפינות שלושה. לפתור פירושו להביא כל קצה וכל פינה אל המרכזים התואמים.';

  @override
  String get stepBasicsFaces => 'שש אותיות לפאות';

  @override
  String get stepBasicsFacesBody =>
      '⁦R⁩, ⁦L⁩, ⁦U⁩, ⁦D⁩, ⁦F⁩ ו־⁦B⁩ הן הפאות הימנית, השמאלית, העליונה, התחתונה, הקדמית והאחורית. אות לבדה היא רבע סיבוב עם כיוון השעון, כאילו מסתכלים ישר על הפאה.';

  @override
  String get stepBasicsPrime => 'מהלכים הפוכים וכפולים';

  @override
  String get stepBasicsPrimeBody =>
      'גרש (⁦R\'⁩) מסובב לכיוון השני, נגד כיוון השעון. הספרה 2 (⁦U2⁩) היא חצי סיבוב: שני רבעי סיבוב.';

  @override
  String get stepCrossGoal => 'המטרה';

  @override
  String get stepCrossGoalBody =>
      'החזיקו צהוב למעלה וירוק מולכם. קודם אוספים את ארבעת הקצוות הלבנים סביב המרכז הצהוב, הלבן כלפי מעלה, כמו עלי כותרת של פרח. אחר כך כל אחד יורד אל המרכז הלבן, וצבע הצד שלו תואם את המרכז שלידו.';

  @override
  String get stepCrossTop => 'קצה למעלה';

  @override
  String get stepCrossTopBody =>
      'קצה לבן למעלה שהלבן שלו פונה למעלה הוא עלה כותרת של החרצית. סובבו את השורה העליונה עד שצבע הצד שלו בדיוק מעל המרכז באותו צבע, ואז סובבו את הפאה הזו פעמיים (180 מעלות) כדי להוריד אותו אל המרכז הלבן.';

  @override
  String get stepCrossMiddle => 'קצה בשכבה האמצעית';

  @override
  String get stepCrossMiddleBody =>
      'קצה שתקוע בשכבה האמצעית עולה קודם: מעלים את הצד שלו, מזיזים את השורה העליונה מהדרך ומחזירים את הצד, כך שחלקים שכבר במקום נשארים. עכשיו הוא עלה כותרת למעלה: מיישרים ומסובבים את הפאה פעמיים.';

  @override
  String get stepCornersInsert => 'מעל המקום שלה';

  @override
  String get stepCornersInsertBody =>
      'סובבו את השורה העליונה עד שהפינה הלבנה בדיוק מעל המקום שלה, בין שני המרכזים שתואמים את צבעי הצד שלה. כאן מספיקים סיבוב אחד למעלה ו־⁦R U\' R\'⁩: ⁦U⁩ מביא את הפינה מעל המקום ו־⁦R U\' R\'⁩ מכניס אותה, הלבן כלפי מטה.';

  @override
  String get stepCornersRepeat => 'הלבן פונה למעלה';

  @override
  String get stepCornersRepeatBody =>
      'החזיקו את המקום קדימה מימין וחזרו על ⁦R U R\' U\'⁩ עד שהלבן פונה למטה: פעם אחת אם הלבן פונה ימינה, שלוש אם הוא פונה למעלה, חמש אם הוא פונה אליכם. בינתיים החלק העליון נראה מבולגן; הוא מסתדר לבד.';

  @override
  String get stepMiddleRight => 'קצה ימינה';

  @override
  String get stepMiddleRightBody =>
      'מצאו קצה עליון בלי צהוב. סובבו את השורה העליונה עד שהצבע הקדמי שלו תואם את המרכז שמולכם. אם הצבע העליון שלו תואם את המרכז הימני, שלחו אותו ימינה: ⁦U R U\' R\' U\' F\' U F⁩.';

  @override
  String get stepMiddleLeft => 'קצה שמאלה';

  @override
  String get stepMiddleLeftBody =>
      'אם הצבע העליון שלו תואם דווקא את המרכז השמאלי, השתמשו בתמונת המראה: ⁦U\' L\' U L U F U\' F\'⁩. השכבה הלבנה חוזרת שלמה בכל פעם.';

  @override
  String get stepYellowCross => 'אלגוריתם אחד';

  @override
  String get stepYellowCrossBody =>
      'הסתכלו רק על הקצוות הצהובים למעלה. החזיקו L מאחור משמאל וקו משמאל לימין, ואז בצעו ⁦F R U R\' U\' F\'⁩. קו צריך פעם אחת, L פעמיים, נקודה עד שלוש פעמים.';

  @override
  String get stepYellowEdges => 'מתאימים את הקצוות';

  @override
  String get stepYellowEdgesBody =>
      'סובבו את השורה העליונה עד ששני קצוות תואמים את מרכזי הצד שלהם. כשאחד מאחור ואחד מימין, ⁦R U R\' U R U2 R\' U⁩ מחליף את הקצה הקדמי והשמאלי.';

  @override
  String get stepPlaceCorners => 'סבב פעם אחת';

  @override
  String get stepPlaceCornersBody =>
      'פינה נמצאת בבית כשהצבעים שלה תואמים את שלושת המרכזים סביבה, גם אם היא מסובבת. החזיקו פינה שבבית קדימה מימין: ⁦U R U\' L\' U R\' U\' L⁩ מזיז את שלוש האחרות במעגל. חזרו עד שכל הארבע בבית.';

  @override
  String get stepTwistCorners => 'שתי פינות מסובבות';

  @override
  String get stepTwistCornersBody =>
      'כשפינה לא פתורה קדימה מימין, חזרו על ⁦R\' D\' R D⁩ בזוגות עד שהצהוב למעלה, ואז סובבו רק את השכבה העליונה כדי להביא את הבאה. התחתית נראית שבורה עד הפינה האחרונה: המשיכו.';

  @override
  String get lessonCfopIntro => 'מה זה CFOP?';

  @override
  String get lessonCfopIntroDesc => 'פלוס, F2L,‏ OLL,‏ PLL.';

  @override
  String get stepCfopOverview => 'ארבעה שלבים';

  @override
  String get stepCfopOverviewBody =>
      'ספידקיוברים פותרים צלב, מצמידים כל פינה של השכבה הראשונה לקצה האמצעי שלה (F2L), מכוונים את השכבה האחרונה (OLL) ולבסוף ממקמים אותה (PLL).';

  @override
  String get stepCfopCross => 'מתכננים פלוס בשלושה מהלכים';

  @override
  String get stepCfopCrossTwo => 'מתכננים פלוס בשני מהלכים';

  @override
  String get stepCfopCrossBody =>
      'ב־CFOP מתכננים את הפלוס בזמן הבחינה ובונים אותו בתחתית בכשמונה מהלכים.';

  @override
  String get lessonF2l => 'יסודות F2L';

  @override
  String get lessonF2lDesc => 'מצמידים פינה לקצה שלה.';

  @override
  String get stepF2lRight => 'מכניסים זוג';

  @override
  String get stepF2lRightBody =>
      'כשפינה והקצה שלה צמודים למעלה, הביאו אותם מעל המקום שלהם והכניסו יחד.';

  @override
  String get stepF2lLeft => 'זוג לשמאל';

  @override
  String get stepF2lLeftBody =>
      'אותו מקרה בצד השני הוא תמונת המראה, ⁦U\' L\' U L⁩. סיבוב הקובייה (⁦y⁩) מאפשר להשתמש ביד הנוחה.';

  @override
  String get lessonOll => 'OLL בשני מבטים';

  @override
  String get lessonOllDesc => 'צובעים את הפאה העליונה בצהוב.';

  @override
  String get stepOllSune => 'פינה צהובה אחת למעלה';

  @override
  String get stepOllSuneBody =>
      'כשפינה צהובה אחת פונה למעלה בקדמי־שמאלי, סון (⁦R U R\' U R U2 R\'⁩) מכוון את שלוש האחרות. רוב שאר המקרים נפתרים בסון ובתמונת המראה שלו.';

  @override
  String get lessonPll => 'PLL בשני מבטים';

  @override
  String get lessonPllDesc => 'מסיימים את הקובייה.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'ה־⁦T-perm⁩ מחליף שתי פינות ושני קצוות. משתמשים בו כדי למקם פינות: החזיקו את שתי הפינות שצריך להחליף בצד ימין, והפנסים משמאל.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'כשהפינות מסודרות, ה־⁦U-perm⁩ מסובב שלושה קצוות. השאירו את הצד הגמור מאחור.';

  @override
  String get lessonTwoFirst => 'בונים את הצד הלבן';

  @override
  String get lessonTwoFirstDesc => 'בונים צד אחד עם פינות תואמות.';

  @override
  String get stepTwoIntro => 'רק פינות';

  @override
  String get stepTwoIntroBody =>
      '‏2×2 הוא רק שמונה פינות: בלי קצוות ובלי מרכזים. בונים את השכבה הלבנה למטה כך שצבעי הצד של שכנות תואמים, ואז מסיימים במסלול אחד: Sune לפאה עליונה צהובה, ואז ⁦T-perm⁩ או ⁦Y-perm⁩.';

  @override
  String get lessonTwoOll => 'צובעים את הפאה העליונה בצהוב';

  @override
  String get lessonTwoOllDesc =>
      'הופכים את הקובייה, ואז מהלך כיפי אחד עד שכל הפאה העליונה צהובה.';

  @override
  String get lessonTwoPbl => 'מחליפים את הפינות האחרונות';

  @override
  String get lessonTwoPblDesc => 'מהלך החלפה אחד מסיים את כל הקובייה.';

  @override
  String get stepTwoAdjacent => 'החלפה סמוכה';

  @override
  String get stepTwoAdjacentBody =>
      'פנסים הם שתי מדבקות עליונות זהות בצד אחד. סובבו את השורה העליונה עד שהפנסים משמאל, כך ששתי הפינות להחלפה מימין, ובצעו ⁦T-perm⁩.';

  @override
  String get stepTwoDiagonal => 'החלפה אלכסונית';

  @override
  String get stepTwoDiagonalBody =>
      'אין פנסים בשום צד? שתי פינות אלכסוניות צריכות להתחלף: בצעו ⁦Y-perm⁩ מכל צד, ואז סובבו את השכבה העליונה כדי ליישר הכול.';

  @override
  String get lessonBigIntro => 'החלקים בקובייה גדולה';

  @override
  String get lessonBigIntroDesc => 'מרכזים, כנפיים ופרוסות.';

  @override
  String get stepBigPieces => 'אין מרכזים קבועים';

  @override
  String get stepBigPiecesBody =>
      'ב־4×4 לכל פאה יש ארבעה חלקי מרכז שזזים, וכל קצה הוא שתי כנפיים. אין מרכז קבוע, אז בדקו את סדר הצבעים לפי פינה: לבן מול צהוב, כחול מול ירוק, אדום מול כתום.';

  @override
  String get stepBigSlices => 'סיבובים רחבים ופנימיים';

  @override
  String get stepSlicesInner => 'סיבובים פנימיים בשתי פאות';

  @override
  String get stepBigSlicesBody =>
      '⁦Rw⁩ מסובב יחד את שתי השכבות הימניות. ⁦2R⁩ מסובב רק את השכבה השנייה מימין. הסיבובים האלה מזיזים מרכזים וכנפיים.';

  @override
  String get lessonBigCenters => 'מרכזים';

  @override
  String get lessonBigCentersDesc => 'מקבצים את חלקי המרכז.';

  @override
  String get stepBigCenterCycle => 'מחזור של שלושה מרכזים';

  @override
  String get stepBigCenterCycleBody =>
      'הקומוטטור הזה מזיז בדיוק שלושה חלקי מרכז ומשאיר את כל השאר, כך שמרכזים גמורים נשארים גמורים. השתמשו בו כשחלק תועה אחד לא מצטרף לפס.';

  @override
  String get lessonBigEdges => 'מצמידים קצוות';

  @override
  String get lessonBigEdgesDesc => 'מחברים כנפיים לקצוות שלמים.';

  @override
  String get lessonBigSolve => 'פותרים את ה־4×4 כמו 3×3';

  @override
  String get lessonBigSolveDesc => 'מסיימים שכבה אחרי שכבה, כמו 3×3.';

  @override
  String get introGoalBigSolve =>
      'פותרים את ה־4×4 המוכן כמו 3×3, שכבה אחרי שכבה, רק בסיבובים חיצוניים.';

  @override
  String get introHowBigSolve =>
      'מעכשיו רק סיבובים חיצוניים, אחרת קצוות מזווגים נפרדים.\nצלב ופינות לבנים, השכבה האמצעית, ואז השכבה הצהובה.\nקצה אחד הפוך או שני חלקים מוחלפים בסוף? זו פריטי: השיעור הבא מתקן אותה.';

  @override
  String get introHoldBigSolve =>
      'הצבע של השכבה הראשונה למטה, בדיוק כמו ב־3×3; הפינה שמכניסים מקדימה מימין.';

  @override
  String get introWhyBigSolve =>
      'סיבובים פנימיים היו מפרקים שוב מרכזים וקצוות; סיבובים חיצוניים מתייחסים לכל גוש כאל חלק אחד של 3×3.';

  @override
  String get stepBigAsThree => 'עכשיו זה 3×3';

  @override
  String get stepBigAsThreeBody =>
      'כשהמרכזים והקצוות מוכנים, ה־4×4 מתנהג כמו 3×3 גדול. משתמשים רק בסיבובים חיצוניים ומתקדמים שכבה אחרי שכבה: צלב ופינות לבנים, השכבה האמצעית, ואז השכבה הצהובה. ל־4×4 אין מרכז קבוע: גושי המרכז 2×2 שבניתם מראים את הצבע של כל פאה.';

  @override
  String get stepBigEdgePair => 'מצמידים ומחזירים';

  @override
  String get stepBigEdgePairBody =>
      '⁦Uw\'⁩ מיישר שתי כנפיים תואמות, ⁦R U R\' F R\' F\' R⁩ מכניס קצה לא מוצמד, ו־⁦Uw⁩ מחזיר את המרכזים. תמיד סוגרים פרוסה שפתחתם.';

  @override
  String get lessonBigParity => 'פריטי';

  @override
  String get lessonBigParityDesc => 'פריטי OLL ו־PLL בקוביות זוגיות.';

  @override
  String get stepBigOllParity => 'פריטי OLL';

  @override
  String get stepBigOllParityBody =>
      'קצה הפוך יחיד לא יכול לקרות ב־3×3: זה פריטי OLL, לא טעות. השאירו אותו בחזית השכבה העליונה ובצעו את האלגוריתם הארוך. הוא גם מחליף את הקצוות העליונים משמאל ומימין ושתי פינות; שלבי ה־3×3 האחרונים מתקנים אותם.';

  @override
  String get stepBigPllParity => 'פריטי PLL';

  @override
  String get stepBigPllParityBody =>
      'שני קצוות מוחלפים ממש בסוף, ואף אלגוריתם של 3×3 לא מתאים? זה פריטי PLL. החזיקו אותם בחזית ומאחור בשכבה העליונה: ⁦2R2 U2 2R2 Uw2 2R2 2U2⁩ מחליף ביניהם.';

  @override
  String get introGoalHeading => 'מה המטרה?';

  @override
  String get introHowHeading => 'איך עושים את זה?';

  @override
  String get introHoldHeading => 'איך מחזיקים';

  @override
  String get introWhyHeading => 'למה זה עובד';

  @override
  String get introStart => 'הבנתי, בוא נתחיל';

  @override
  String get introDontShowAgain => 'לא להציג אוטומטית שוב';

  @override
  String get introShowGoal => 'הצגת המטרה';

  @override
  String get introStateStart => 'התחלה';

  @override
  String get introStateGoal => 'מטרה';

  @override
  String get introPlayMorph => 'הפעלה מההתחלה עד המטרה';

  @override
  String get introGoalBasics =>
      'לומדים לקרוא את הקובייה: החלקים, שש הפאות ואיך אותיות המהלכים מסובבות אותן.';

  @override
  String get introGoalCross =>
      'בונים צלב לבן למטה שבו כל קצה לבן מתאים גם לצבע המרכז שלידו.';

  @override
  String get introGoalCorners =>
      'משלימים את ארבע הפינות הלבנות כך שכל השכבה הראשונה גמורה: פאה לבנה עם צבעי צד תואמים.';

  @override
  String get introGoalMiddle =>
      'מציבים את ארבעת הקצוות של השכבה האמצעית, וכך שתי השכבות הראשונות פתורות.';

  @override
  String get introGoalYellowCross =>
      'בונים צלב צהוב למעלה; צבעי הצדדים עוד לא חייבים להתאים.';

  @override
  String get introGoalYellowEdges =>
      'מתאימים כל קצה של הצלב הצהוב לצבע המרכז שבצד שלו.';

  @override
  String get introGoalYellowCorners =>
      'מעבירים כל פינה צהובה למקום שלה, גם אם היא עדיין מסובבת.';

  @override
  String get introGoalTwistCorners =>
      'מסובבים את הפינות הצהובות לצבעים הנכונים, וכל הקובייה פתורה.';

  @override
  String get introGoalCfopIntro =>
      'מכירים את התוכנית של הספידקיובינג: צלב, שתי שכבות ראשונות, ואז השכבה האחרונה בשני מבטים.';

  @override
  String get introGoalF2l =>
      'מכניסים כל פינה לבנה יחד עם הקצה האמצעי שלה, ומסיימים שתי שכבות בבת אחת.';

  @override
  String get introGoalOll =>
      'צובעים את כל הפאה העליונה בצהוב באלגוריתם אחד או שניים.';

  @override
  String get introGoalPll =>
      'מעבירים את חלקי השכבה האחרונה למקומם ומסיימים את הקובייה.';

  @override
  String get introGoalTwoFirst => 'בונים שכבה לבנה שלמה אחת בקובייה 2×2.';

  @override
  String get introGoalTwoOll => 'צובעים את כל הפאה העליונה של ה־2×2 בצהוב.';

  @override
  String get introGoalTwoPbl =>
      'מחזירים את הפינות האחרונות הביתה עם ⁦T-perm⁩ או ⁦Y-perm⁩ אחד, ומיישרים את השכבה העליונה כדי לפתור את ה־2×2.';

  @override
  String get introGoalBigIntro =>
      'מכירים את ה־4×4: מרכזים, זוגות קצוות ופינות, והמהלכים שמסובבים אותם.';

  @override
  String get introGoalBigCenters =>
      'אוספים את חלקי המרכז של כל פאה לגוש אחד בצבע אחיד.';

  @override
  String get introGoalBigEdges =>
      'מצמידים חלקי קצה תואמים, כך שכל קצה נראה כמו קצה אחד של 3×3.';

  @override
  String get introGoalBigParity =>
      'מתקנים את שני המקרים של 4×4 שאין ב־3×3: קצה הפוך אחד (פריטי OLL) או שני קצוות מוחלפים (פריטי PLL).';

  @override
  String get introHowBasics =>
      'המרכזים לא זזים, ולכן הם קובעים את צבע כל פאה.\nכל אות מסובבת פאה אחת רבע סיבוב עם כיוון השעון.\nגרש (\') מסובב בחזרה, ו־2 מסובב פעמיים.';

  @override
  String get introHoldBasics =>
      'איך שנוח: המרכזים לא זזים, אז הצבעים תמיד אומרים איזו פאה היא איזו.';

  @override
  String get introWhyBasics =>
      'כל אלגוריתם הוא פשוט האותיות האלה ברצף, אז לקרוא אותן זו המיומנות הראשונה.';

  @override
  String get introHowCross =>
      'מעלים כל קצה לבן למעלה, הלבן כלפי מעלה, סביב המרכז הצהוב, כמו עלי כותרת של פרח.\nמסובבים את השורה העליונה עד שצבע הצד של עלה הכותרת נמצא מעל המרכז התואם.\nמסובבים את הפאה הזו פעמיים כדי להוריד אותו; חוזרים על זה לכל הארבעה.';

  @override
  String get introHoldCross =>
      'המרכז הצהוב למעלה והמרכז הלבן למטה לאורך כל השלב. מסובבים את השורה העליונה, לא את הקובייה, כדי ליישר עלה כותרת.';

  @override
  String get introWhyCross =>
      'כשהלבן פונה למעלה, שני סיבובים של הפאה הקדמית מנחיתים את הקצה על המרכז הלבן, הלבן כלפי מטה וצבע הצד כבר תואם.';

  @override
  String get introHowCorners =>
      'מסובבים את השורה העליונה עד שפינה לבנה נמצאת מעל המקום הריק שלה, במקום הקדמי־ימני.\nחוזרים על ⁦R U R\' U\'⁩: פעם אחת אם הלבן פונה ימינה, שלוש אם הוא פונה למעלה, חמש אם הוא פונה אליכם.\nעושים אותו דבר לשלוש הפינות האחרות.';

  @override
  String get introHoldCorners =>
      'לבן למטה, צהוב למעלה. הפינה נמצאת קדימה מימין, בדיוק מעל המקום שלה.';

  @override
  String get introWhyCorners =>
      '⁦R U R\' U\'⁩ מרים את המקום ומחזיר אותו: כל סיבוב מסובב מעט את הפינה עד שהלבן פונה למטה, והצלב אף פעם לא מתפרק.';

  @override
  String get introHowMiddle =>
      'מוצאים קצה עליון בלי צהוב ומתאימים את הצבע הקדמי שלו למרכז שמתחתיו.\nהצבע העליון שלו אומר לאן הוא הולך: ימינה או שמאלה.\nשולחים אותו בהכנסה של 8 מהלכים; השכבה הלבנה חוזרת שלמה בכל פעם.';

  @override
  String get introHoldMiddle =>
      'לבן למטה, צהוב למעלה. הקצה נמצא בחזית, והצבע הקדמי שלו תואם את המרכז שמתחתיו.';

  @override
  String get introWhyMiddle =>
      'ההכנסה מרימה את המקום מהדרך, מחליקה פנימה את הקצה ומחזירה את השכבה הלבנה. קצה עם צהוב שייך למעלה, אף פעם לא לאמצע.';

  @override
  String get introHowYellowCross =>
      'מסתכלים רק על הקצוות הצהובים למעלה: נקודה, L או קו.\nמחזיקים את ה־L מאחור משמאל ואת הקו משמאל לימין, ומבצעים ⁦F R U R\' U\' F\'⁩.\nקו צריך פעם אחת, L פעמיים, נקודה עד שלוש פעמים.';

  @override
  String get introHoldYellowCross =>
      'לבן למטה, צהוב למעלה. L מאחור משמאל, קו משמאל לימין; נקודה בכל כיוון.';

  @override
  String get introWhyYellowCross =>
      '⁦F R U R\' U\' F\'⁩ הופך שני קצוות עליונים בכל פעם בלי לגעת בשתי השכבות הראשונות.';

  @override
  String get introHowYellowEdges =>
      'מסובבים את השורה העליונה עד ששני קצוות מתאימים למרכזי הצד שלהם.\nמחזיקים אותם מאחור ומימין, ומבצעים ⁦R U R\' U R U2 R\' U⁩.\nאם הקצוות התואמים זה מול זה, מבצעים פעם אחת מכל צד קודם.';

  @override
  String get introHoldYellowEdges =>
      'צהוב למעלה. קצה תואם אחד מאחור והשני מימין.';

  @override
  String get introWhyYellowEdges =>
      'האלגוריתם הזה מזיז רק חלקים עליונים, ולכן שתי השכבות הראשונות תמיד חוזרות.';

  @override
  String get introHowYellowCorners =>
      'פינה נמצאת בבית כשהצבעים שלה מתאימים לשלושת המרכזים סביבה, גם אם היא מסובבת.\nמשאירים פינה שבבית במקום הקדמי־ימני.\n⁦U R U\' L\' U R\' U\' L⁩ מסובב את שלוש האחרות במעגל; חוזרים עד שכל הארבע מתאימות.';

  @override
  String get introHoldYellowCorners =>
      'צהוב למעלה. פינה שכבר בבית קדימה מימין; אם אין כזו, כל פינה.';

  @override
  String get introWhyYellowCorners =>
      'הוא מזיז שלוש פינות במעגל ומשאיר במקום את זו שקדימה מימין, כך שכל חזרה מביאה עוד פינות הביתה.';

  @override
  String get introHowTwistCorners =>
      'מחזיקים פינה לא פתורה במקום הקדמי־ימני.\nחוזרים על ⁦R\' D\' R D⁩ בזוגות עד שהצהוב שלה פונה למעלה.\nמסובבים רק את השכבה העליונה לפינה הבאה; התחתית חוזרת עם הפינה האחרונה.';

  @override
  String get introHoldTwistCorners =>
      'צהוב למעלה, הפינה לסיבוב קדימה מימין. בין פינות מסובבים רק את השכבה העליונה, אף פעם לא את כל הקובייה.';

  @override
  String get introWhyTwistCorners =>
      '⁦R\' D\' R D⁩ מסובב את הפינה ומבלגן את התחתית, אבל התחתית חוזרת ברגע שכל הפינות מסובבות. עצירה באמצע משאירה אותה שבורה.';

  @override
  String get introHowCfopIntro =>
      'צלב: ארבעה קצוות שמתכננים בזמן הבדיקה.\nF2L: כל פינה נכנסת יחד עם הקצה שלה.\nOLL צובע את הפאה העליונה בצהוב, ואז PLL מחזיר את החלקים למקום.';

  @override
  String get introHoldCfopIntro =>
      'ספידקיוברים בונים את הצלב למטה, כדי לראות מראש את החלקים הבאים בזמן שהם מסובבים.';

  @override
  String get introWhyCfopIntro =>
      'פתרון פינה והקצה שלה יחד חוסך הרבה מהלכים, וזיהוי מקרים מחליף ניסוי וטעייה.';

  @override
  String get introHowF2l =>
      'מוצאים פינה ואת הקצה המתאים לה בשכבה העליונה.\nמחברים אותם לזוג מעל המקום שלהם.\nמורידים את הזוג פנימה בשלושה–ארבעה מהלכים.';

  @override
  String get introHoldF2l =>
      'הצלב למטה. המקום של הזוג קדימה מימין, או קדימה משמאל בתמונת המראה.';

  @override
  String get introWhyF2l =>
      'פינה וקצה מוצמדים נכנסים יחד, כך ששתי שכבות גדלות בבת אחת במקום חלק אחד בכל פעם.';

  @override
  String get introHowOll =>
      'קודם הצלב הצהוב עם ⁦F R U R\' U\' F\'⁩.\nאחר כך מסובבים את הפינות, למשל עם Sune.\nמזהים את המקרה לפי הצהוב שרואים.';

  @override
  String get introHoldOll =>
      'צהוב למעלה. ב־Sune, הפינה היחידה שהצהוב שלה למעלה הולכת קדימה משמאל.';

  @override
  String get introWhyOll =>
      'פיצול השכבה האחרונה לכיוון ואז למיקום שומר על מספר קטן של אלגוריתמים.';

  @override
  String get introHowPll =>
      'הפאה העליונה כבר כולה צהובה.\n⁦T-perm⁩ מחליף פינות; ⁦U-perm⁩ מסובב שלושה קצוות.\nקוראים את צבעי הצדדים כדי לבחור אלגוריתם.';

  @override
  String get introHoldPll =>
      'צהוב למעלה. ⁦T-perm⁩: הפנסים משמאל. ⁦U-perm⁩: הצד הגמור מאחור.';

  @override
  String get introWhyPll =>
      'כשהפאה העליונה כולה צהובה, רק המקומות של החלקים לא נכונים, וכמה החלפות מסיימות את הקובייה.';

  @override
  String get introHowTwoFirst =>
      'בוחרים פינה לבנה כעוגן, הלבן כלפי מטה.\nמביאים כל פינה נוספת מעל המקום שלה, קדימה מימין.\nחוזרים על ⁦R U R\' U\'⁩ עד שהיא נכנסת עם צבעי צד תואמים.';

  @override
  String get introHoldTwoFirst =>
      'לבן למטה. המקום הריק קדימה מימין, והפינה שלו בדיוק מעליו בשכבה העליונה.';

  @override
  String get introWhyTwoFirst =>
      'ב־2×2 אין מרכזים: הפינה הראשונה שמניחים קובעת את צבעי השכנות שלה, ולכן צבעי הצד חשובים, לא רק הלבן.';

  @override
  String get introHowTwoOll =>
      'סופרים כמה פינות מראות צהוב למעלה.\nכשיש אחת, מחזיקים אותה קדימה משמאל ומבצעים Sune: ⁦R U R\' U R U2 R\'⁩.\nסופרים שוב וחוזרים; לכל היותר שלושה Sune.';

  @override
  String get introHoldTwoOll =>
      'לבן למטה, צהוב למעלה. לפני כל Sune, הפינה שהצהוב שלה למעלה קדימה משמאל.';

  @override
  String get introWhyTwoOll =>
      'Sune מסובב את הפינות העליונות בלי לשבור את השכבה הלבנה; ספירה מחדש בכל פעם אומרת איך להחזיק בפעם הבאה.';

  @override
  String get introHowTwoPbl =>
      'מחפשים פנסים: שתי מדבקות עליונות זהות בצד אחד.\nפנסים בצד אחד: מחזיקים אותם משמאל ומבצעים ⁦T-perm⁩.\nאין פנסים: מבצעים ⁦Y-perm⁩ מכל צד, ואז מיישרים את השכבה העליונה.';

  @override
  String get introHoldTwoPbl =>
      'לבן למטה, צהוב למעלה. ⁦T-perm⁩: הפנסים משמאל. ⁦Y-perm⁩: כל צד מולכם.';

  @override
  String get introWhyTwoPbl =>
      'כשהחלק העליון צהוב, רק המקומות של הפינות לא נכונים: ⁦T-perm⁩ מחליף שתי שכנות, ⁦Y-perm⁩ שתי אלכסוניות.';

  @override
  String get introHowBigIntro =>
      'אין מרכז קבוע: ארבעה חלקי מרכז יוצרים את צבע הפאה.\nמהלכים רחבים כמו ⁦Rw⁩ מסובבים שתי שכבות יחד.\nמהלכים פנימיים כמו ⁦2R⁩ מסובבים רק פרוסה פנימית אחת.';

  @override
  String get introHoldBigIntro =>
      'בהתחלה איך שנוח: ב־4×4 אין מרכז קבוע, אז אתם בוחרים איפה כל צבע.';

  @override
  String get introWhyBigIntro =>
      'הצמצום מקבץ מרכזים וחלקי קצה, כך שאפשר לפתור את הקובייה הגדולה כמו 3×3.';

  @override
  String get introHowBigCenters =>
      'קודם בודקים את סדר הצבעים לפי פינה.\nבונים שני מרכזים נגדיים, ואז את ארבעת האחרים.\nפרוסות פנימיות מזיזות חלקי מרכז; תמיד מחזירים פרוסה שפתחתם.';

  @override
  String get introHoldBigCenters =>
      'הפאה שבונים בחזית, והמרכזים הגמורים מחוץ לדרך, משמאל ומימין.';

  @override
  String get introWhyBigCenters =>
      'פרוסה מזיזה מרכזים, וביטול שלה מחזיר את הגמורים, כך שרק החלק שכיוונתם אליו משתנה.';

  @override
  String get introHowBigEdges =>
      'מוצאים את שתי הכנפיים עם אותם שני צבעים.\nמיישרים אותן בחזית ומחברים אותן עם ⁦Uw\'⁩.\nמכניסים קצה לא מוצמד, ואז ⁦Uw⁩ מחזיר את המרכזים.';

  @override
  String get introHoldBigEdges =>
      'הקצה שמצמידים בשכבות הקדמיות; קצוות גמורים חונים בשכבה העליונה ובתחתונה.';

  @override
  String get introWhyBigEdges =>
      '⁦Uw\'⁩ מזיז את המרכזים הצידה כדי ששתי כנפיים ייפגשו; ⁦Uw⁩ מחזיר את המרכזים ושומר על העבודה שלכם.';

  @override
  String get introHowBigParity =>
      'פותרים את ה־4×4 כמו 3×3 עד שנתקעים.\nקצה הפוך אחד: אלגוריתם פריטי ה־OLL הארוך.\nשני קצוות מוחלפים: ⁦2R2 U2 2R2 Uw2 2R2 2U2⁩.';

  @override
  String get introHoldBigParity =>
      'השכבה האחרונה למעלה. פריטי OLL: הקצה ההפוך בחזית. פריטי PLL: הקצוות המוחלפים בחזית ומאחור.';

  @override
  String get introWhyBigParity =>
      'כנפיים יכולות להגיע למצבים ש־3×3 לא מגיע אליהם; האלגוריתמים האלה מסובבים שכבות פנימיות כדי לבטל בדיוק את זה.';

  @override
  String get dirFaceR => 'צד ימין';

  @override
  String get dirFaceL => 'צד שמאל';

  @override
  String get dirFaceU => 'שורה עליונה';

  @override
  String get dirFaceD => 'שורה תחתונה';

  @override
  String get dirFaceF => 'פאה קדמית';

  @override
  String get dirFaceB => 'פאה אחורית';

  @override
  String get dirMiddle => 'פרוסה אמצעית';

  @override
  String get dirWholeCube => 'כל הקובייה';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, שכבה $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, $depth שכבות לעומק';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, שכבות $near–$far';
  }

  @override
  String get dirUp => 'למעלה';

  @override
  String get dirDown => 'למטה';

  @override
  String get dirLeft => 'שמאלה';

  @override
  String get dirRight => 'ימינה';

  @override
  String get dirClockwise => 'עם כיוון השעון';

  @override
  String get dirCounter => 'נגד כיוון השעון';

  @override
  String get dirBackClockwise => 'עם כיוון השעון, במבט מאחור';

  @override
  String get dirBackCounter => 'נגד כיוון השעון, במבט מאחור';

  @override
  String get dirHalf => 'סיבוב כפול (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'ערבוב צעד אחר צעד';

  @override
  String get dailyScrambleGuide => 'מדריך ערבוב בתלת־ממד';

  @override
  String get dailyShowMoves => 'הצגת המהלכים כטקסט';

  @override
  String get dailyHideMoves => 'הסתרת המהלכים בטקסט';

  @override
  String get dailyScrambleGuideTitle => 'מדריך ערבוב';

  @override
  String get phaseDailyScramble => 'מערבבים את הקובייה של היום';

  @override
  String get explainDailyScramble =>
      'מתחילים מקובייה פתורה, לבן למעלה וירוק מלפנים, ומעתיקים כל סיבוב לקובייה האמיתית.';

  @override
  String get stageCenters => 'בניית גושי המרכז';

  @override
  String get stageEdges => 'הצמדת קצוות חיצוניים ופנימיים';

  @override
  String get stageParity => 'פתרון זוגיות';

  @override
  String get stageCrown1 => 'השכבה הראשונה (לבנה)';

  @override
  String get stageCrown2 => 'השכבה השנייה';

  @override
  String get stageCrown3 => 'השכבה השלישית (צהובה)';

  @override
  String get stageOrient => 'כיוון החלקים';

  @override
  String get stageFinish => 'סיום הקובייה';

  @override
  String get stageAsThree => 'פתרון כמו 3×3';

  @override
  String get stageTwoByTwo => 'פתרון ה־2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'שלב $number מתוך $total: $title';
  }

  @override
  String get solveAllStagesDone => 'כל השלבים הושלמו. כל הכבוד!';

  @override
  String get trackFiveByFive => '5×5 קוביית הפרופסור';

  @override
  String get trackSixBySix => 'קובייה 6×6';

  @override
  String get lessonFiveIntro => 'הכירו את ה־5×5';

  @override
  String get lessonFiveIntroDesc =>
      'מרכזים קבועים, פסי מרכז, קצוות אמצעיים וכנפיים.';

  @override
  String get introGoalFiveIntro =>
      'מכירים את ה־5×5: מרכזים קבועים, פסי מרכז, קצוות אמצעיים וכנפיים.';

  @override
  String get introHowFiveIntro =>
      'החלק האמצעי בכל פאה לא זז אף פעם.\nכל קצה הוא חלק אמצעי ושתי כנפיים.\nפרוסות פנימיות מזיזות חלקים בלי לגעת בחוץ.';

  @override
  String get introHoldFiveIntro =>
      'איך שנוח: ב־5×5 האמצע של כל פאה לא זז, אז הוא מראה את צבע הפאה.';

  @override
  String get introWhyFiveIntro =>
      'האמצעים הקבועים קובעים את סכמת הצבעים, ולכן אי אפשר לבנות את המרכזים בסדר הלא נכון.';

  @override
  String get lessonFiveCenters => 'מרכזי ה־5×5';

  @override
  String get lessonFiveCentersDesc => 'בונים כל מרכז משלושה פסים של שלושה.';

  @override
  String get introGoalFiveCenters => 'בונים בכל פאה גוש מרכז של 3×3 בצבע אחד.';

  @override
  String get introHowFiveCenters =>
      'מתחילים מחלק האמצע הקבוע: הוא קובע את הצבע.\nבונים פסים של שלושה ומחליקים אותם פנימה בפרוסה פנימית.\nהמהלך שמכניס פס גם מחזיר את המרכז הגמור.';

  @override
  String get introHoldFiveCenters =>
      'המרכז שבונים בחזית או למעלה; מרכזים גמורים למטה, משמאל או מימין, מחוץ לדרך.';

  @override
  String get introWhyFiveCenters =>
      'פרוסה פנימה, סיבוב למעלה, פרוסה חזרה: הפרוסה שמכניסה את הפס גם מחזירה את המרכזים הגמורים.';

  @override
  String get lessonFiveEdges => 'קצוות ה־5×5';

  @override
  String get lessonFiveEdgesDesc => 'מחברים שתי כנפיים לקצה האמצעי שלהן.';

  @override
  String get introGoalFiveEdges =>
      'מחברים כל קצה אמצעי לשתי הכנפיים שלו, כך שכל 12 הקצוות נראים כחלק אחד.';

  @override
  String get introHowFiveEdges =>
      'מתאימים כל כנף לקצה האמצעי שלה בחזית.\nמסובבים את השכבה הפנימית, מכניסים קצה לא פתור ומחזירים אותה.\nלקצוות האחרונים: פרוסה, היפוך, פרוסה.';

  @override
  String get introHoldFiveEdges =>
      'הקצה שבונים בחזית; קצוות גמורים שמורים בשכבה העליונה ובתחתונה.';

  @override
  String get introWhyFiveEdges =>
      'פתיחה וסגירה של הפרוסה הפנימית מחברות כנפיים, והמרכזים והקצוות השמורים חוזרים.';

  @override
  String get lessonFiveSolve => 'פותרים את ה־5×5 כמו 3×3';

  @override
  String get lessonFiveSolveDesc => 'מסיימים שכבה אחרי שכבה, כמו ב־3×3.';

  @override
  String get introGoalFiveSolve =>
      'פותרים את ה־5×5 המצומצם כמו 3×3, שכבה אחרי שכבה, רק בסיבובים חיצוניים.';

  @override
  String get introHowFiveSolve =>
      'מעכשיו רק סיבובים חיצוניים, אחרת הקצוות המוצמדים מתפרקים.\nצלב ופינות לבנים, השכבה האמצעית, ואז השכבה הצהובה.\nחלקי האמצע הקבועים מראים את צבע כל פאה.';

  @override
  String get introHoldFiveSolve =>
      'צבע השכבה הראשונה למטה, בדיוק כמו ב־3×3; הפינה להכנסה קדימה מימין.';

  @override
  String get introWhyFiveSolve =>
      'סיבובים פנימיים היו מפרקים שוב מרכזים וקצוות; סיבובים חיצוניים מתייחסים לכל גוש כחלק אחד של 3×3.';

  @override
  String get lessonFiveParity => 'פריטי קצוות ב־5×5';

  @override
  String get lessonFiveParityDesc => 'מתקנים קצה שהכנפיים שלו מוחלפות.';

  @override
  String get introGoalFiveParity =>
      'מתקנים את הקצה היחיד ששתי הכנפיים החיצוניות שלו מוחלפות: הפריטי היחיד שיש ב־5×5.';

  @override
  String get introHowFiveParity =>
      'זה נראה כמו קצה אחרון אחד שנראה הפוך.\nמבצעים פעם אחת את התיקון הארוך בפרוסות פנימיות.\nב־5×5 אין פריטי PLL.';

  @override
  String get introHoldFiveParity =>
      'השכבה האחרונה למעלה, והקצה עם הכנפיים המוחלפות בחזית השכבה העליונה.';

  @override
  String get introWhyFiveParity =>
      'ב־5×5 רק שתי הכנפיים החיצוניות של קצה אחד יכולות להתחלף, ולכן אלגוריתם אחד מכסה את זה.';

  @override
  String get lessonSixIntro => 'הכירו את ה־6×6';

  @override
  String get lessonSixIntroDesc => 'אין מרכזים קבועים, וארבעה חלקים בכל קצה.';

  @override
  String get introGoalSixIntro =>
      'מכירים את ה־6×6: שישה־עשר חלקי מרכז בכל פאה וארבעה חלקים בכל קצה.';

  @override
  String get introHowSixIntro =>
      'אין מרכז קבוע: אתם בוחרים את הצבעים תוך כדי בנייה.\nבכל קצה יש כנפיים חיצוניות ופנימיות.\nסיבובים רחבים יכולים להזיז עד שלוש שכבות.';

  @override
  String get introHoldSixIntro =>
      'בהתחלה איך שנוח: כמו ב־4×4, ב־6×6 אין מרכז קבוע.';

  @override
  String get introWhySixIntro =>
      'אם אתם פותרים 4×4 ו־5×5, ה־6×6 הוא אותו צמצום עם גושים גדולים יותר.';

  @override
  String get lessonSixCenters => 'מרכזי ה־6×6';

  @override
  String get lessonSixCentersDesc => 'בונים מרכזי 4×4 מפסים של ארבעה.';

  @override
  String get introGoalSixCenters =>
      'בונים בכל פאה גוש מרכז של 4×4 בצבע אחד אחיד.';

  @override
  String get introHowSixCenters =>
      'קודם בודקים את סדר הצבעים לפי פינה: אין מרכז קבוע.\nבונים פסים של ארבעה ומחליקים אותם יחד.\nבשני המרכזים האחרונים מזיזים חלקים בודדים: פרוסה, למעלה, ביטול.';

  @override
  String get introHoldSixCenters =>
      'הפאה שבונים בחזית, ומרכזים גמורים משמאל, מימין או למטה.';

  @override
  String get introWhySixCenters =>
      'פסים מתחברים בפרוסות פנימיות, וכל פרוסה מבוטלת, כך שהמרכזים הגמורים נשארים שלמים.';

  @override
  String get lessonSixEdges => 'קצוות ה־6×6';

  @override
  String get lessonSixEdgesDesc => 'אוספים את ארבעת החלקים של כל קצה.';

  @override
  String get introGoalSixEdges =>
      'אוספים את ארבעת החלקים של כל קצה, כך שב־6×6 יש 12 קצוות נקיים.';

  @override
  String get introHowSixEdges =>
      'מיישרים בחזית את הכנפיים החיצוניות והפנימיות של קצה אחד.\nהשכבה הרחבה העמוקה מכניסה ומוציאה קצה.\nלעולם לא מפרקים קצה גמור כדי לשחרר חלק.';

  @override
  String get introHoldSixEdges =>
      'הקצה שבונים בחזית; קצוות גמורים חונים בשכבה העליונה ובתחתונה.';

  @override
  String get introWhySixEdges =>
      'הסיבוב הרחב העמוק מזיז את המרכזים הצידה כדי שכנפיים ייפגשו, ואז מחזיר אותם.';

  @override
  String get lessonSixSolve => 'פותרים את ה־6×6 כמו 3×3';

  @override
  String get lessonSixSolveDesc => 'מסיימים שכבה אחרי שכבה, כמו ב־3×3.';

  @override
  String get introGoalSixSolve =>
      'פותרים את ה־6×6 המצומצם כמו 3×3, שכבה אחרי שכבה, רק בסיבובים חיצוניים.';

  @override
  String get introHowSixSolve =>
      'מעכשיו רק סיבובים חיצוניים: פרוסה הייתה מפרקת מרכז או קצה.\nהמרכזים שבניתם מראים את צבע כל פאה.\nצלב ופינות לבנים, השכבה האמצעית, ואז השכבה הצהובה.';

  @override
  String get introHoldSixSolve =>
      'צבע השכבה הראשונה למטה, בדיוק כמו ב־3×3; הפינה להכנסה קדימה מימין.';

  @override
  String get introWhySixSolve =>
      'סיבובים חיצוניים מזיזים כל מרכז 4×4 וכל קצה כחלק אחד, בדיוק כמו ב־3×3.';

  @override
  String get lessonSixParity => 'זוגיות ב־6×6';

  @override
  String get lessonSixParityDesc => 'קצה הפוך אחד או שני קצוות מוחלפים.';

  @override
  String get introGoalSixParity =>
      'מתקנים את שני המקרים של 6×6 שאין ב־3×3: קצה הפוך אחד או שני קצוות מוחלפים.';

  @override
  String get introHowSixParity =>
      'פותרים כמו 3×3 עד שנתקעים.\nקצה הפוך אחד: התיקון הארוך עם ⁦3Rw⁩.\nשני קצוות מוחלפים: התיקון הקצר בסיבובים פנימיים כפולים.';

  @override
  String get introHoldSixParity =>
      'השכבה האחרונה למעלה. הקצה ההפוך בחזית; לשני קצוות מוחלפים, בחזית ומאחור.';

  @override
  String get introWhySixParity =>
      'כמו ב־4×4, ב־6×6 אפשר לסיים עם קצה הפוך אחד או שני קצוות מוחלפים; אלגוריתמים של שכבות פנימיות מתקנים אותם ומשאירים את השאר.';

  @override
  String get stepFivePieces => 'החלקים של 5×5';

  @override
  String get stepFivePiecesBody =>
      'החלק האמצעי בכל פאה לא זז אף פעם, ולכן סכמת הצבעים לא יכולה לצאת שגויה. סביבו שמונה חלקי מרכז: מרכזי פינה ומרכזי קצה אף פעם לא מתחלפים ביניהם. כל קצה הוא חלק אמצעי עם שתי כנפיים.';

  @override
  String get stepFiveSlices => 'שלושה סוגי סיבובים';

  @override
  String get stepFiveSlicesBody =>
      'סיבוב חיצוני מזיז פאה אחת. סיבוב רחב מזיז פאה יחד עם השכבה שמאחוריה. סיבוב פרוסה פנימית מזיז רק שכבה בפנים: כך חלקים מחליפים מקום בלי לגעת בחוץ.';

  @override
  String get stepFiveCenterBar => 'פסי מרכז';

  @override
  String get stepFiveCenterBarBody =>
      'בנו שורה של שלושה חלקי מרכז תואמים, החליקו אותה פנימה בפרוסה פנימית, סובבו את השכבה העליונה והחזירו: המהלך שמכניס את הפס גם מחזיר את המרכז הגמור. שלושה פסים הם מרכז.';

  @override
  String get stepFiveCenterSwap => 'מחליפים בלי לשבור';

  @override
  String get stepFiveCenterSwapBody =>
      'כדי להזיז חלק מרכז בודד: מסובבים פרוסה פנימית, מסובבים את הפאה העליונה, מבטלים את הפרוסה ומחזירים את העליונה. מרכזים גמורים חוזרים בכל פעם.';

  @override
  String get stepFiveEdgePair => 'מצמידים כנפיים לקצה אמצעי';

  @override
  String get stepFiveEdgePairBody =>
      'יישרו כנף ליד הקצה האמצעי התואם שלה בחזית, הורידו את השכבה הפנימית, הכניסו קצה לא פתור בטריגר קצר, ואז החזירו את השכבה הפנימית.';

  @override
  String get stepFiveEdgeLast => 'הקצוות האחרונים';

  @override
  String get stepFiveEdgeLastBody =>
      'כשלא נשאר קצה פנוי להכניס, משתמשים בפרוסה, היפוך, פרוסה: סיבוב רחב, טריגר קצר והסיבוב הרחב חזרה מצמידים את הקצוות האחרונים בלי לשבור את הגמורים.';

  @override
  String get stepFiveAsThree => 'עכשיו זו 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'כשהמרכזים והקצוות מוכנים, ה־5×5 מתנהג כמו 3×3 גדול. משתמשים רק בסיבובים חיצוניים ומתקדמים שכבה אחרי שכבה: צלב ופינות לבנים, השכבה האמצעית, ואז השכבה הצהובה. ב־5×5 אין פריטי PLL.';

  @override
  String get stepFiveEdgeParity => 'מחליפים את כנפי הקצה האחרון';

  @override
  String get stepFiveEdgeParityBack => 'הקצה השבור מאחור';

  @override
  String get stepFiveEdgeParityBody =>
      'לפעמים לקצה האחרון שתי הכנפיים החיצוניות מוחלפות, אז הוא נראה הפוך: הפריטי היחיד של ה־5×5. החזיקו אותו בחזית השכבה העליונה ובצעו פעם אחת את אלגוריתם הפרוסות הפנימיות; כל השאר חוזר למקומו.';

  @override
  String get stepSixPieces => 'החלקים של 6×6';

  @override
  String get stepSixPiecesBody =>
      'כמו ב־4×4, ב־6×6 אין מרכז קבוע: שישה־עשר חלקי מרכז יוצרים את צבע כל פאה, אז קודם בודקים את סדר הצבעים לפי פינה. לכל קצה ארבע כנפיים: שתיים חיצוניות ושתיים פנימיות.';

  @override
  String get stepSixSlices => 'מסובבים שכבות עמוקות';

  @override
  String get stepSixSlicesBody =>
      'סיבובים רחבים יכולים להזיז שתיים או שלוש שכבות מפאה. פרוסות פנימיות בשכבה השנייה או השלישית הן הכלים למרכזים ולקצוות.';

  @override
  String get stepSixCenterBar => 'פסים של ארבעה';

  @override
  String get stepSixCenterBarBody =>
      'בנו שורות של ארבעה חלקי מרכז תואמים והחליקו אותן זו ליד זו בסיבובי פרוסה פנימיים, תוך ביטול כל פרוסה, עד שהפאה היא גוש 4×4 אחיד.';

  @override
  String get stepSixCenterSwap => 'מזיזים חלק אחד בכל פעם';

  @override
  String get stepSixCenterSwapBody =>
      'סובבו את השכבה השלישית, סובבו את השכבה העליונה, בטלו, החזירו: חלק מרכז אחד זז והמרכזים הגמורים חוזרים. השתמשו בזה לשני המרכזים האחרונים, כשאף פס לא נכנס.';

  @override
  String get stepSixEdgePair => 'ארבעה חלקים, קצה אחד';

  @override
  String get stepSixEdgePairBody =>
      'אספו את ארבע הכנפיים של קצה בחזית בעזרת השכבה הרחבה העמוקה, הכניסו קצה לא פתור בטריגר קצר, ואז החזירו את השכבה הרחבה.';

  @override
  String get stepSixEdgeLast => 'הקצוות האחרונים';

  @override
  String get stepSixEdgeLastBody =>
      'הצמידו את הקצוות האחרונים בטריגר קצר בין סיבוב רחב עמוק לביטול שלו, כך שקצוות גמורים נשארים מוצמדים. לעולם לא מפרקים קצה גמור כדי לשחרר חלק.';

  @override
  String get stepSixAsThree => 'עכשיו זו 3×3';

  @override
  String get stepSixAsThreeBody =>
      'עם מרכזי 4×4 וקצוות מוצמדים, פותרים את ה־6×6 כמו 3×3, שכבה אחרי שכבה, רק בסיבובים חיצוניים. קצה הפוך אחד או שני קצוות מוחלפים בסוף הם פריטי, לא טעות.';

  @override
  String get stepSixOllParity => 'קצה הפוך אחד';

  @override
  String get stepSixOllParityBody =>
      'קצה יחיד שנראה הפוך בשכבה האחרונה הוא פריטי. החזיקו אותו בחזית השכבה העליונה ובצעו את התיקון הארוך: הוא הופך את כל ארבע הכנפיים, מחליף גם את הקצוות העליונים משמאל ומימין, ולא נוגע בשתי השכבות הראשונות.';

  @override
  String get stepSixPllParity => 'שני קצוות מוחלפים';

  @override
  String get stepSixPllParityBody =>
      'אם שני קצוות נראים מוחלפים ממש בסוף, החזיקו אותם בחזית ומאחור בשכבה העליונה ובצעו את התיקון הקצר בסיבובים פנימיים כפולים: כל ארבע הכנפיים של שני הקצוות מתחלפות.';

  @override
  String get stepSixWingRule => 'ארבע כנפיים או שתיים?';

  @override
  String get stepSixWingRuleBody =>
      'קצה ב־6×6 בנוי מ־4 כנפיים. לפני שמתקנים קצה שנראה הפוך, הסתכלו מקרוב: אם כל 4 הכנפיים הפוכות – משתמשים בפריטי OLL הרגיל של 3 שכבות; אם רק 2 הכנפיים הפנימיות הפוכות – משתמשים בפריטי הכנפיים הפנימיות. הקובייה מראה את מקרה הכנפיים הפנימיות.';

  @override
  String get stepSixInnerWingParity => 'שתי כנפיים פנימיות הפוכות';

  @override
  String get stepSixInnerWingParityBody =>
      'כאן הכנפיים החיצוניות של הקצה העליון הקדמי תקינות, ורק 2 הכנפיים הפנימיות הפוכות. השאירו את הקצה הזה בחזית השכבה העליונה וסובבו רק את הפרוסות השלישיות (⁦3R, 3L⁩): הכנפיים הפנימיות מתהפכות בחזרה ושאר הקובייה נשארת פתורה.';

  @override
  String get stageTwoFirstLayer => 'בונים את השכבה התחתונה';

  @override
  String get stageTwoTopColor => 'צובעים את הפאה העליונה בצבע אחד';

  @override
  String get stageTwoFinish => 'מסיימים את הפינות';

  @override
  String get explainTwoFirstLayer =>
      'משלימים את השכבה התחתונה: ארבע הפינות שלה מתאימות זו לזו ולצבעי הצדדים.';

  @override
  String get explainTwoTopColor =>
      'מסובבים עד שכל ארבע המדבקות העליונות באותו צבע, בלי לפרק את השכבה התחתונה.';

  @override
  String get explainTwoFinish =>
      'מעבירים את הפינות האחרונות למקומן ומסיימים את הקובייה.';

  @override
  String get tabSolve => 'פתרון';

  @override
  String get tabScan => 'סריקה';

  @override
  String get tabAcademy => 'אקדמיה';

  @override
  String get tabTrain => 'אימון';

  @override
  String get openCubeSolver => 'פתיחת קובייה תלת־ממדית ופותר';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'אימון';

  @override
  String get trainSubtitle => 'חדדו את הכישורים שלכם בכל יום.';

  @override
  String get settings => 'הגדרות';

  @override
  String get settingsSoundHaptics => 'צליל ורטט';

  @override
  String get settingsSoundHapticsDesc => 'קליקים ורטט כשמסובבים את הקובייה.';

  @override
  String get settingsAnimationSpeed => 'מהירות אנימציה ברירת מחדל';

  @override
  String get settingsAnimationSpeedDesc =>
      'כמה מהר הקובייה מסתובבת כשמהלכים מתנגנים.';

  @override
  String get settingsResetProgress => 'איפוס התקדמות';

  @override
  String get settingsResetProgressDesc =>
      'מחיקת השיעורים שהושלמו באקדמיה ורצף האתגר היומי.';

  @override
  String get resetProgressTitle => 'לאפס את כל ההתקדמות?';

  @override
  String get resetProgressBody =>
      'השיעורים שהשלמתם ורצף האתגר היומי יימחקו. אי אפשר לבטל את הפעולה.';

  @override
  String get resetProgressDone => 'ההתקדמות אופסה.';

  @override
  String get cancel => 'ביטול';

  @override
  String get settingsPrivacyAds => 'פרטיות ופרסומות';

  @override
  String get settingsPrivacyAdsDesc =>
      'עיון בבחירות ההסכמה לפרסומות או שינוין.';

  @override
  String get playbackPrevious => 'הקודם';

  @override
  String get playbackNext => 'הבא';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נפתר ב־$count מהלכים!',
      two: 'נפתר בשני מהלכים!',
      one: 'נפתר במהלך אחד!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'עזרו לעצב את הגרסה הבאה';

  @override
  String get feedbackBody =>
      'רוצים להציע פיצ\'ר או להשפיע על הגרסה הבאה של CubeMentor? כתבו לנו:';

  @override
  String get feedbackEmailCopied =>
      'לא נמצאה אפליקציית דוא\"ל, אז העתקנו את הכתובת ללוח.';

  @override
  String get adWatchToUnlock => 'צפייה בפרסומת';

  @override
  String get adLoading => 'טוען סרטון קצר…';

  @override
  String get adRewardNotEarned => 'צפו בסרטון עד הסוף כדי לפתוח.';

  @override
  String get adUnavailableFreePass => 'אין סרטון זמין כרגע — נפתח בחינם הפעם.';

  @override
  String get settingsPrivacyAdsError =>
      'לא ניתן לפתוח את אפשרויות הפרטיות. נסו שוב מאוחר יותר.';

  @override
  String get celebrateAnon => 'כל הכבוד!';

  @override
  String get celebrateCubeSolved => 'הקובייה נפתרה!';

  @override
  String get celebrateDailyDone => 'האתגר היומי הושלם!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '⁦$count / $limit⁩ מהלכים',
      one: '⁦$count / 1⁩ מהלך',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'כל ערבוב ניתן לפתור ב־$limit מהלכים או פחות',
      one: 'כל ערבוב ניתן לפתור במהלך אחד או פחות',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'לא עכשיו';

  @override
  String get settingsColorScheme => 'ערכת הצבעים של הקובייה';

  @override
  String get colorSchemeWestern => 'מערבית';

  @override
  String get colorSchemeJapanese => 'יפנית';

  @override
  String get colorSchemeWesternDesc => 'לבן מול צהוב, כחול מול ירוק';

  @override
  String get colorSchemeJapaneseDesc => 'לבן מול כחול, צהוב מול ירוק';

  @override
  String dailyYourTime(String time) {
    return 'הזמן שלכם: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'יש לכם $seconds שניות לבחון את הקובייה. הקישו כדי להתחיל את הספירה לאחור.';
  }

  @override
  String get timerInspectTapReady => 'הקישו כשאתם מוכנים להתחיל לפתור';

  @override
  String timerInspectPlus2(int seconds) {
    return 'הבחינה עברה $seconds שניות, אז השעון התחיל לבד: קנס של ⁦+2⁩ שניות';
  }

  @override
  String timerAvgOf(int count) {
    return 'ממוצע של $count';
  }

  @override
  String get timerAvgNote => 'בממוצעים לא נספרים הזמן הטוב והגרוע ביותר';

  @override
  String get timerPbSub => 'הזמן הטוב ביותר';

  @override
  String get timerPlus2Caption => 'קנס של ⁦+2⁩ שניות';

  @override
  String get timerDnfCaption => 'לא הושלם';

  @override
  String get timerDeleteCaption => 'מחיקת הפתרון הזה';

  @override
  String get patternBullsEye => 'בול בעין';

  @override
  String get patternFramedCenter => 'מרכז ממוסגר';

  @override
  String get patternBlockCheckerboard => 'שחמט של ריבועים';

  @override
  String get patternCubeInCubeInCube => 'קובייה בתוך קובייה בתוך קובייה';

  @override
  String get patternUnionJack => 'יוניון ג\'ק';

  @override
  String get patternKilt => 'קילט';

  @override
  String get patternSixTs => 'שש צורות ⁦T⁩';

  @override
  String get patternTwinPeaks => 'פסגות תאומות';

  @override
  String get patternSpiral => 'ספירלה';

  @override
  String get patternTetris => 'טטריס';

  @override
  String get patternSpots => 'נקודות במרכז';

  @override
  String get patternStripes => 'פסים';

  @override
  String get patternAnaconda => 'אנקונדה';

  @override
  String get patternZigzag => 'זיגזג';

  @override
  String get patternFourSpots => 'ארבע נקודות';

  @override
  String get patternGreenMamba => 'ממבה ירוקה';

  @override
  String get patternPlusMinus => 'פלוס מינוס';

  @override
  String guideStepCounter(int current, int total) {
    return 'שלב $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'מהלך $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'מהלך $current מתוך $total';
  }

  @override
  String get dailyStep1Title => 'שלב 1: ערבבו את הקובייה';

  @override
  String get dailyStep2Title => 'שלב 2: פתרו את הקובייה';

  @override
  String dailyPersonalBest(String time) {
    return 'שיא אישי: $time';
  }

  @override
  String get dailyRecentDays => 'ימים אחרונים';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'רצף של $count ימים! אתם בוערים!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'הקובייה מעורבבת! עכשיו לכו לפתור אותה';

  @override
  String get dailyCongratsTitle => 'כל הכבוד!';

  @override
  String dailyCongratsBody(String time) {
    return 'פתרתם את האתגר של היום ב־$time.';
  }

  @override
  String get dailyCongratsDone => 'חזרה לאתגר';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דוגמאות',
      one: 'דוגמה אחת',
    );
    return '⁦$size⁩ • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'סיבוב כפול · 180°';

  @override
  String get homeAcademy => 'האקדמיה';

  @override
  String get homePatterns => 'דוגמאות מגניבות';

  @override
  String get homePractice => 'טיימר ואתגר יומי';

  @override
  String get homeTapToPlay => 'הקישו על הקובייה לשחק בתלת־ממד';

  @override
  String get homeScanSolveDesc => 'מצלמה או הזנה ידנית';

  @override
  String get homeAcademyDesc => 'שיעורים צעד אחר צעד';

  @override
  String get homePatternsDesc => 'דוגמאות מרהיבות בתלת־ממד';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ימים',
      two: 'יומיים',
      one: 'יום אחד',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'האתגר של היום מחכה';

  @override
  String get scanChoiceSubtitle => 'איך תרצו להתחיל?';

  @override
  String get scanChoiceCamera => 'סריקה במצלמה';

  @override
  String get scanChoiceCameraDesc => 'הראו למצלמה כל פאה וקבלו את הפתרון.';

  @override
  String get academyAllSizes => 'כל הגדלים';

  @override
  String homeAcademyProgress(int done, int total) {
    return 'הושלמו $done מתוך $total שיעורים';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total הושלמו';
  }

  @override
  String get lessonStageConcept => 'הסבר';

  @override
  String get lessonStageExamples => 'דוגמאות';

  @override
  String get lessonStagePractice => 'תרגול מעשי';

  @override
  String get lessonStageNext => 'הצלחתם!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'שלב $index מתוך $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'דוגמה $index מתוך $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'תרגול $index מתוך $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'ממשיכים ישר אל $lesson.';
  }

  @override
  String get lessonFreePractice => 'תרגול חופשי';

  @override
  String freePracticeBanner(String topic) {
    return 'תרגלו בחופשיות: פתרו את הקובייה מההתחלה ועד $topic!';
  }

  @override
  String get pieceColorSeparator => '־';

  @override
  String cueFaceTurn(String face) {
    return 'סובבו את הפאה של המרכז ה$face לפי החץ. המרכז נשאר במקומו; רק החלקים סביבו זזים.';
  }

  @override
  String cueTrigger(String front) {
    return 'תנועת יד ימין, כשה$front מולכם: הפאה הימנית למעלה, העליונה שמאלה, הימנית למטה, העליונה חזרה ימינה.';
  }

  @override
  String get cueTriggerBack =>
      'התנועה השישית ברצף מחזירה את הקובייה בדיוק למצב שבו התחילה. שש זה המספר הקסום!';

  @override
  String cueSliceInner(String face) {
    return 'סובבו רק את השכבה הפנימית שליד הפאה של המרכז ה$face. הפאה עצמה לא זזה, ולכן המרכזים נפרדים.';
  }

  @override
  String cueSliceWide(String face) {
    return 'סיבוב רחב: הפאה של המרכז ה$face והשכבה הפנימית שלידה מסתובבות יחד, כמו שכבה עבה אחת.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'סובבו את כל הקובייה כך שהמרכז ה$top יהיה למעלה והמרכז ה$front מולכם.';
  }

  @override
  String get cueTurnTop =>
      'סובבו רק את השכבה העליונה, לפי החץ, כדי להכין את האלגוריתם הבא.';

  @override
  String get cueAlignTop =>
      'מהלך אחרון: סובבו את השכבה העליונה כדי ליישר את הצבעים. סיימתם!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'הקצה בצבעי $piece נמצא בשכבה העליונה. סובבו את השורה העליונה עד שהוא בדיוק מעל המרכז ה$center, ואז סובבו את הפאה הזו פעמיים כדי להוריד אותו.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'הקצה בצבעי $piece תקוע בשכבה האמצעית. העלו אותו למעלה, יישרו אותו מעל המרכז ה$center, ואז הורידו אותו.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'הקצה בצבעי $piece במקום שלו אבל הפוך: הלבן שלו פונה הצידה. הוציאו אותו והעלו אותו למעלה, הלבן כלפי מעלה, ואז הורידו אותו ליד המרכז ה$center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'בסגנון ⁦CFOP⁩ מותר לסובב גם את התחתית. הכניסו את הקצה בצבעי $piece וסובבו את התחתית כך שיתיישר עם המרכז ה$center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'סובבו את הפאה העליונה עד שהפינה בצבעי $piece נמצאת בדיוק מעל המקום שלה, בין הצד ה$a לצד ה$b. חזרו על תנועת יד ימין עד שהיא נכנסת, מסובבת נכון.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'הפינה בצבעי $piece במקום שלה אבל מסובבת. טריגר אחד מקפיץ אותה החוצה (פינה צהובה נכנסת במקומה); המשיכו לחזור מעל אותו מקום עד שהיא נכנסת שוב עם הלבן למטה. אל תסובבו את הקובייה כדי לרדוף אחריה.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'סובבו את השורה העליונה עד שהקצה בצבעי $piece מיושר עם המרכז ה$a, ואז שלחו אותו למטה ימינה, אל המקום שבין ה$a ל$b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'סובבו את השורה העליונה עד שהקצה בצבעי $piece מיושר עם המרכז ה$a, ואז שלחו אותו למטה שמאלה, אל המקום שבין ה$a ל$b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'הקצה בצבעי $piece במקום שלו אבל הפוך. הכניסו לשם קצה צהוב כדי לדחוף אותו למעלה, ואז הכניסו אותו שוב בין ה$a ל$b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'קו צהוב: סובבו את השורה העליונה כך שהקו יעבור משמאל לימין, השאירו את ה$front מולכם ובצעו את אלגוריתם הצלב הצהוב.';
  }

  @override
  String cueYellowL(String front) {
    return 'צורת ⁦L⁩ צהובה: סובבו את הפאה העליונה כך שה־⁦L⁩ תצביע אחורה־שמאלה, השאירו את ה$front מולכם ובצעו את האלגוריתם. היא תהפוך לקו.';
  }

  @override
  String cueYellowDot(String front) {
    return 'רק המרכז הצהוב צהוב: נקודה. בצעו את האלגוריתם פעם אחת כשה$front מולכם כדי לקבל L. נקודה יכולה לקחת שלושה סבבים, אז המשיכו.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'סובבו את השורה העליונה עד שהקצה בצבעי $piece תואם את המרכז ה$center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'שני קצוות תואמים נמצאים מאחור ומימין. כשה$front מולכם, בצעו את ההחלפה: הקצה הקדמי והשמאלי מתחלפים.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'הקצוות התואמים נמצאים זה מול זה. בצעו את ההחלפה פעם אחת כשה$front מולכם; אחר כך שני קצוות שכנים יתאימו.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'הפינה בצבעי $piece כבר במקום שלה. השאירו אותה בקדמי־ימני, כשה$front מולכם, והעבירו במחזור את שלוש הפינות האחרות.';
  }

  @override
  String cueCornersNone(String front) {
    return 'אף פינה צהובה עוד לא במקומה. בצעו מחזור אחד כשה$front מולכם; אחריו פינה אחת תהיה בבית.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'סובבו את הפינה בצבעי $piece שקדימה מימין: חזרו על הטריגר התחתון בזוגות עד שהצהוב שלה פונה למעלה. השכבות התחתונות נראות מבולגנות בינתיים; הן חוזרות עם הפינה האחרונה!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'הפינה בצבעי $piece צריכה הפעם ארבע חזרות. המשיכו: הצהוב תמיד עולה אחרי שתיים או ארבע.';
  }

  @override
  String get cueTwistNext =>
      'סובבו רק את השכבה העליונה כדי להביא את הפינה המסובבת הבאה לקדמי־ימני. לא לסובב עכשיו את כל הקובייה!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'חברו את הפינה בצבעי $piece עם הקצה בצבעי $edge למעלה, ואז הכניסו את הזוג למקום שבין ה$a ל$b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'הפינה בצבעי $piece תקועה במקום שלה עם הקצה הלא נכון. קודם הוציאו אותה למעלה, ואז חברו אותה לזוג והכניסו.';
  }

  @override
  String cueOllSune(String front) {
    return 'כשה$front מולכם, בצעו ⁦Sune⁩ כדי להפוך את הפינות הצהובות כלפי מעלה.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'הפעם ⁦Sune⁩ אחד לא הספיק. סובבו את הפאה העליונה ובצעו ⁦Sune⁩ שוב, כשה$front מולכם.';
  }

  @override
  String cuePllCorners(String front) {
    return 'שתי פינות צריכות להתחלף. השאירו את הזוג התואם (״פנסים״) משמאל, כשה$front מולכם, ובצעו ⁦T-perm⁩.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'הפינות מוכנות. השאירו את הקצה בצבעי $piece מאחור והעבירו במחזור את שלושת הקצוות האחרים עם ⁦U-perm⁩.';
  }

  @override
  String get cuePllNoEdge =>
      'אף קצה עליון עוד לא תואם את המרכז שלו. בצעו ⁦U-perm⁩ פעם אחת מכל צד שתבחרו; אחריו קצה אחד יתאים.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'שתי פינות עליונות שכנות צריכות להתחלף. השאירו את הזוג התואם משמאל, כשה$front מולכם, ובצעו את ההחלפה.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'שתי הפינות שצריך להחליף נמצאות באלכסון. בצעו את ההחלפה האלכסונית כשה$front מולכם.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'החזירו הביתה את חלק המרכז ה$color שנדד, בעזרת מחזור מרכזים: שכבה פנימית, למעלה, שכבה פנימית, ואז הכול חזרה.';
  }

  @override
  String cueCenterBar(String color) {
    return 'פס שלם של חלקי מרכז בצבע $color נמצא על הפאה הלא נכונה. הרימו אותו עם השכבה הפנימית, סובבו את הפאה העליונה והחזירו אותו הביתה.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'הצמידו את שני חלקי הקצה בצבעי $piece: יישרו אותם, סובבו שכבה פנימית, הכניסו קצה לא מוצמד בתנועות יד ימין והחזירו את השכבה.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'הקצוות האחרונים: הצמידו את הקצה בצבעי $piece באלגוריתם שני הקצוות האחרונים, ששומר על כל הקצוות הגמורים.';
  }

  @override
  String cueParityOll(String front) {
    return 'פריטי OLL: קצה עליון אחד הפוך, דבר שלא קורה ב־3×3. השאירו אותו בחזית, כשה$front מולכם, ובצעו את תיקון הפריטי לפני כל OLL רגיל.';
  }

  @override
  String get cueParityPll =>
      'פריטי PLL: שני קצוות עליונים מוחלפים, דבר שלא קורה ב־3×3. השאירו אותם בחזית ומאחור, בצעו את החלפת הפריטי, ואז יישרו את השכבה העליונה.';

  @override
  String cueParityFive(String front) {
    return 'פריטי קצוות: שתי הכנפיים החיצוניות של קצה אחד מוחלפות, הפריטי היחיד שיש ב־5×5. השאירו את הקצה בחזית, כשה$front מולכם, ובצעו את התיקון פעם אחת.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'פריטי כנפיים פנימיות: רק 2 הכנפיים הפנימיות של הקצה העליון הפוכות. השאירו אותו בחזית, כשה$front מולכם, וסובבו רק את הפרוסות השלישיות.';
  }

  @override
  String get wingRuleAllFour => 'כל 4 הכנפיים הפוכות';

  @override
  String get wingRuleAllFourFix => 'פריטי OLL של 3 שכבות (⁦3Rw⁩)';

  @override
  String get wingRuleInnerTwo => 'רק 2 הכנפיים הפנימיות הפוכות';

  @override
  String get wingRuleInnerTwoFix => 'פריטי כנפיים פנימיות (⁦3R⁩)';

  @override
  String get onboardingSkip => 'דלגו';

  @override
  String get onboardingNext => 'הבא';

  @override
  String get onboardingStart => 'בואו נתחיל';

  @override
  String get onboardingWhatTitle => 'הקובייה שלך נפתרת. תוך שניות.';

  @override
  String get onboardingWhatBody =>
      'פותרים, לומדים ומשחקים בכל קובייה מ־2×2 ועד 6×6.';

  @override
  String get onboardingScanTitle => 'מכוונים, סורקים, וזהו!';

  @override
  String get onboardingScanBody =>
      'מכוונים מצלמה ועוקבים אחרי הפתרון בתלת־ממד.';

  @override
  String get onboardingLearnTitle => 'לומדים באקדמיה';

  @override
  String get onboardingLearnBody =>
      'שיעורים קצרים שלוקחים אתכם מאפס לקובייה פתורה.';

  @override
  String get scanChoiceManualDesc => 'הקישו את צבעי כל פאה, מדבקה אחר מדבקה.';

  @override
  String get scanChoiceManual => 'הזנה ידנית של צבעים';

  @override
  String get scanTryAgain => 'נסו שוב';

  @override
  String get scanEditManually => 'תיקון צבעים ידני';

  @override
  String get crownExplain =>
      'שכבה היא פרוסה אופקית אחת של הקובייה: השכבה הראשונה היא השכבה הלבנה למטה, השנייה היא השכבה האמצעית והשלישית היא השכבה הצהובה למעלה.';

  @override
  String get lessonObjectiveHeading => 'המשימה שלך';

  @override
  String get dirRowTop => 'השורה העליונה של הפאה הקדמית';

  @override
  String get dirRowBottom => 'השורה התחתונה של הפאה הקדמית';

  @override
  String get dirColumnRight => 'העמודה הימנית של הפאה הקדמית';

  @override
  String get dirColumnLeft => 'העמודה השמאלית של הפאה הקדמית';

  @override
  String get solveChoiceTitle => 'איך תרצו לפתור?';

  @override
  String get solveChoiceFastDesc => 'הפתרון הקצר ביותר, מהלך אחר מהלך.';

  @override
  String get solveChoiceGuidedDesc => 'לומדים את שיטת השכבות צעד אחר צעד.';

  @override
  String get guidedSolvedTitle => 'נפתרה!';

  @override
  String get guidedSolvedBody => 'עברתם כל שלב ופתרתם את הקובייה.';

  @override
  String get solveAgain => 'לפתור שוב';

  @override
  String get backToHome => 'חזרה למסך הבית';

  @override
  String get dailyStatTime => 'הזמן של היום';

  @override
  String get dailyStatBest => 'שיא אישי';

  @override
  String get dailyStatStreak => 'רצף נוכחי';

  @override
  String get dailyStatBestStreak => 'הרצף הארוך ביותר';

  @override
  String get privacyPolicyTitle => 'מדיניות פרטיות';

  @override
  String get settingsPrivacyPolicyDesc =>
      'מה CubeMentor שומרת ובמה הפרסומות משתמשות.';

  @override
  String get privacyIntro =>
      'CubeMentor פועלת בלי חשבון ובלי שרתים משלה. בעמוד הזה מוסבר מה נשאר במכשיר שלכם ובמה משתמש שותף הפרסום שלנו.';

  @override
  String get privacyDataTitle => 'המידע שלכם נשאר במכשיר';

  @override
  String get privacyDataBody =>
      'השפה, ההגדרות, ההתקדמות בשיעורים, זמני הפתרון והרצף היומי נשמרים רק במכשיר הזה. אין לנו שרתים, ולכן הם אף פעם לא מגיעים אלינו. הסרת האפליקציה מוחקת אותם.';

  @override
  String get privacyCameraTitle => 'מצלמה';

  @override
  String get privacyCameraBody =>
      'המצלמה פועלת רק בזמן סריקת קובייה. התמונות מנותחות במכשיר כדי לזהות את צבעי המדבקות; אף תמונה או סרטון לא נשמרים ולא נשלחים לשום מקום.';

  @override
  String get privacyAdsTitle => 'פרסומות';

  @override
  String get privacyAdsBody =>
      'האפליקציה מציגה פרסומות של Google AdMob. Google עשויה להשתמש במזהי מכשיר ובנתוני אינטראקציה עם פרסומות כדי להציג ולמדוד פרסומות, כמתואר במדיניות הפרטיות של Google. היכן שהחוק מחייב, תתבקשו קודם להסכים, ותוכלו לשנות זאת בהגדרות.';

  @override
  String get privacyContactTitle => 'יצירת קשר';

  @override
  String privacyContactBody(String email) {
    return 'שאלות על פרטיות? כתבו לנו לכתובת $email.';
  }

  @override
  String get scanTurnLeftShort => 'סובבו שמאלה';

  @override
  String get scanTurnRightShort => 'סובבו ימינה';

  @override
  String get scanTurnDownShort => 'סובבו למטה';

  @override
  String get scanTurnUpShort => 'סובבו למעלה';

  @override
  String get scanFlipCube => 'הפכו את הקובייה (180°)';

  @override
  String get scanHoldStill => 'לא לזוז…';

  @override
  String get scanCaptured => 'צולם!';

  @override
  String get scanSameFace => 'הפאה הזאת כבר נסרקה';

  @override
  String get scanPreviewBadge =>
      'תצוגה מקדימה · הצבעים הסופיים ייבדקו אחרי 6 פאות';

  @override
  String get scanRescanThisFace => 'סרקו שוב את הפאה הזו';

  @override
  String get scanStartOverTitle => 'להתחיל מחדש?';

  @override
  String get scanStartOverBody =>
      'פעולה זו תמחק את כל 6 הפאות שנסרקו. כדי לתקן פאה אחת, פשוט סרקו אותה שוב.';

  @override
  String get scanZoomHint => 'הקישו על פאה כדי להגדיל אותה ולתקן את הצבעים';

  @override
  String get scanFaceEditorDone => 'סיום';

  @override
  String get scanReportInaccurate => 'דיווח על סריקה לא מדויקת';

  @override
  String get scanReportSaved => 'הסריקה נשמרה במכשיר כדי לעזור לשפר את הסורק.';

  @override
  String get scanReportCopy => 'העתקה';

  @override
  String get scanReportCopied => 'נתוני הסריקה הועתקו';

  @override
  String get scanReportFailed => 'לא ניתן היה לשמור את הסריקה.';

  @override
  String get scanIssueInnerCenters =>
      'חלק ממדבקות המרכז נראות שגויות: לכל צבע צריך אותו מספר של מרכזים.';

  @override
  String get scanIssueEdges =>
      'בדקו את מדבקות הקצה המהבהבות: הצבעים שלהן לא מתאימים.';

  @override
  String solveTitle(int size) {
    return 'פתרון $size×$size';
  }

  @override
  String get resetView => 'איפוס תצוגה';

  @override
  String get holdTitle => 'החזיקו את הקובייה כך';

  @override
  String get holdFlipBack =>
      'הפאה האחרונה שסרקתם הייתה התחתונה. הטו את החלק העליון אליכם פעם אחת, כך שהפאה הראשונה שסרקתם תפנה אליכם שוב.';

  @override
  String get holdPromptScanned =>
      'החזיקו את הקובייה כמו שסרקתם את הפאה הראשונה: אותה פאה מולכם, ואותה פאה למעלה.';

  @override
  String get holdReady => 'מוכנים, בואו נפתור';

  @override
  String get timerNewScramble => 'ערבוב חדש';

  @override
  String get introDetailsToggle => 'איך זה עובד';

  @override
  String get glossaryDaisy =>
      'חרצית = המרכז הצהוב עם ארבעת הקצוות הלבנים סביבו, כמו פרח.';

  @override
  String get glossaryPetal =>
      'עלה כותרת = אחד מהקצוות הלבנים האלה, כשהמדבקה הלבנה פונה למעלה.';

  @override
  String get glossarySune =>
      '⁦Sune⁩ = השם של אלגוריתם קצר בן 7 מהלכים שמסובב את הפינות העליונות עד שכל החלק העליון צהוב.';

  @override
  String get glossaryPerms =>
      '⁦T-perm⁩, ⁦Y-perm⁩, ⁦U-perm⁩ = אלגוריתמים שמחליפים מקומות של חלקים עליונים; האות רומזת על צורת ההחלפה.';

  @override
  String get glossaryHeadlights =>
      'פנסים = שתי מדבקות באותו צבע זו ליד זו בצד אחד של השכבה העליונה, כמו שני הפנסים של מכונית.';

  @override
  String get glossaryParity =>
      'פריטי = מצב שאין אף פעם ב־3×3, כמו קצה אחד הפוך. זו לא טעות שלכם: אלגוריתם מיוחד אחד מתקן אותו.';

  @override
  String get glossaryOllPll =>
      '⁦OLL⁩ = צובעים את כל הפאה העליונה בצהוב. ⁦PLL⁩ = אחר כך מזיזים את החלקים העליונים למקום שלהם.';

  @override
  String get glossaryF2l =>
      '⁦F2L⁩ = שתי השכבות הראשונות: כל פינה לבנה נכנסת יחד עם הקצה האמצעי שלה.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'מהלך $current מתוך $total';
  }

  @override
  String get patternSuperflipSub => 'כל הקצוות הפוכים';

  @override
  String get settingsDailyReminder => 'תזכורת יומית';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'תזכורת בשעה $time כשהאתגר של היום עדיין פתוח';
  }

  @override
  String reminderEnabled(String time) {
    return 'התזכורת נקבעה לשעה $time בכל יום';
  }

  @override
  String get reminderPermissionDenied =>
      'ההתראות חסומות. אפשרו אותן ל-CubeMentor בהגדרות הטלפון כדי לקבל את התזכורת.';

  @override
  String get reminderChannelName => 'תזכורת לאתגר היומי';

  @override
  String get reminderNotificationTitle => 'האתגר היומי מחכה לכם';

  @override
  String get reminderNotificationBody =>
      'ערבוב חדש מוכן. כמה דקות ישמרו על הרצף שלכם!';

  @override
  String dailyReminderOffer(String time) {
    return 'רוצים תזכורת בשעה $time לאתגר של מחר?';
  }

  @override
  String get dailyReminderOfferAction => 'הזכירו לי';

  @override
  String get privacyRemindersTitle => 'תזכורות';

  @override
  String get privacyRemindersBody =>
      'התזכורת היומית כבויה אלא אם תפעילו אותה. המערכת מתזמנת אותה במכשיר שלכם; שום דבר לא נשלח אלינו או לאף אחד אחר. אפשר לכבות אותה בהגדרות בכל עת.';

  @override
  String get privacyDiagnosticsTitle => 'דוחות קריסה';

  @override
  String get privacyDiagnosticsBody =>
      'באפליקציה אין שירות דיווח קריסות משלה. אם אישרתם לטלפון לשתף נתוני שימוש ואבחון עם Google, ‏Google Play עשויה לקבל דוחות קריסה וביצועים לפי המדיניות שלה; אנחנו רואים אותם רק כסטטיסטיקה מצטברת.';

  @override
  String get patternPlaySteps => 'הפעלה שלב אחר שלב';

  @override
  String get patternPreviewHint =>
      'גררו כדי לסובב את הדוגמה ולראות אותה מכל צד';

  @override
  String get scanPaintHint =>
      'בחרו צבע למטה והקישו על מדבקות כדי לצבוע אותן · לחיצה ארוכה על פאה פותחת אותה בגדול';

  @override
  String get scanFaceEditorHint =>
      'הקישו על מדבקה כדי לצבוע אותה · הפסים מסביב מראים את הפאות השכנות';

  @override
  String get scanFriendlyRetry => 'לא יצא נכון? לא נורא, נסו לסרוק מחדש';

  @override
  String get scanScanAgain => 'סריקה מחדש';

  @override
  String get solveSomethingWrong => 'משהו השתבש?';

  @override
  String get solveRescanBody =>
      'התחלתם ומשהו השתבש? סרקו מחדש ותקבלו פתרון אפילו קצר יותר!';

  @override
  String get solveRescanNow => 'לסריקה מחדש';

  @override
  String get solveKeepGoing => 'להמשיך בפתרון';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הצלחת לפתור ב־$count מהלכים!',
      one: 'הצלחת לפתור במהלך אחד!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הדוגמה מוכנה ב־$count מהלכים!',
      one: 'הדוגמה מוכנה במהלך אחד!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody => 'יפהפה! סובבו את הקובייה והתפעלו ממנה מכל צד.';

  @override
  String get solvedCelebrationBody => 'כל הכבוד! כל פאה שוב בצבע אחד.';

  @override
  String get celebrationContinue => 'מעולה!';

  @override
  String get homePlay3d => 'שחקו בתלת־ממד';

  @override
  String get infoMore => 'ספרו לי עוד';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'פותח עוד $count שיעורים ודוגמאות בחינם…',
      one: 'פותח עוד שיעור או דוגמה בחינם…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'למעלה: $top · מקדימה: $front';
  }

  @override
  String get chunkTopTurn => 'סיבוב השורה העליונה';

  @override
  String get chunkCubeTurn => 'סיבוב כל הקובייה';

  @override
  String get chunkRightTrigger => 'הוק ימני';

  @override
  String get chunkLeftTrigger => 'הוק שמאלי';

  @override
  String get chunkDownTrigger => 'מסובב הפינות';

  @override
  String get chunkTuckIn => 'הכנסה פנימה';

  @override
  String get chunkHalfTurn => 'סיבוב כפול';

  @override
  String get chunkYellowCross => 'יוצר הצלב';

  @override
  String get chunkSune => 'סיבוב הדג';

  @override
  String get chunkEdgeSwap => 'מחליף הקצוות';

  @override
  String get chunkCornerCycle => 'קרוסלת הפינות';

  @override
  String get chunkEdgeRight => 'החלקה ימינה';

  @override
  String get chunkEdgeLeft => 'החלקה שמאלה';

  @override
  String get chunkTPerm => 'מתג ה־⁦T⁩';

  @override
  String get chunkUPerm => 'קרוסלת הקצוות';

  @override
  String get chunkYPerm => 'קפיצה באלכסון';

  @override
  String get chunkCenterCycle => 'ערבוב המרכזים';

  @override
  String get chunkCenterBar => 'החלקת פס';

  @override
  String get chunkEdgePair => 'רוכסן הקצוות';

  @override
  String get chunkEdgeLast => 'הרוכסן האחרון';

  @override
  String get chunkParity => 'תיקון היפוך קצה';

  @override
  String get chunkPllParity => 'תיקון החלפת קצוות';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index מתוך $count';
  }

  @override
  String get capCubeTurn =>
      'סובבו את כל הקובייה לכיוון החץ: השכבות נשארות כמו שהן.';

  @override
  String get capTopTurn => 'סובבו רק את השכבה העליונה כדי להתכונן למהלך הבא.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'סובבו רק את השורה העליונה עד שהקצה בצבעי $piece נמצא בדיוק מעל המרכז ה$center.';
  }

  @override
  String capCrossDrop(String center) {
    return 'סובבו את הצד ה$center פעמיים: הקצה יורד למטה ליד המרכז הלבן.';
  }

  @override
  String capCrossLift(String piece) {
    return 'מקום לא נכון! סובבו את הצד הזה פעמיים כדי להרים את הקצה בצבעי $piece למעלה.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'מרימים את הקצה בצבעי $piece למעלה: צד למעלה, השורה העליונה מסתובבת, הצד חוזר למטה.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'הקצה בצבעי $piece הפוך. סובבו את החזית פעם אחת כדי להוציא אותו.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'סובבו רק את השורה העליונה עד שהקצה בצבעי $piece נמצא למעלה מימין, המדבקה הלבנה פונה ימינה.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'סובבו את הצד הימני למטה: הקצה עובר ליד המרכז ה$center.';
  }

  @override
  String get capCrossSideIn =>
      'סובבו את החזית פעם אחת: הקצה נכנס למקום, הלבן פונה למטה.';

  @override
  String get capCrossSideRestore =>
      'סובבו את הצד הימני בחזרה למעלה, כדי שהחלקים שכבר סידרתם יחזרו למקומם.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'סובבו רק את השורה העליונה עד שהפינה בצבעי $piece מעל המקום שלה, בין ה$a ל$b.';
  }

  @override
  String get capCornerTuck =>
      'מכניסים: צד ימין למעלה, העליונה הצידה, צד ימין למטה. הלבן מגיע למטה.';

  @override
  String get capCornerRepeat =>
      'שוב אותו טריגר: כל פעם הפינה מסתובבת עוד קצת. השאירו את המקום בקדמי־ימני.';

  @override
  String capCornerPop(String piece) {
    return 'הפינה בצבעי $piece תקועה במקום שלה. הטריגר הראשון מוציא אותה למעלה.';
  }

  @override
  String capCornerLast(String piece) {
    return 'טריגר אחרון: הפינה בצבעי $piece נכנסת כשהלבן למטה!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'סובבו רק את השורה העליונה עד שהצבע הקדמי של הקצה בצבעי $piece תואם למרכז ה$center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'חלק 1: מזיזים את הקצה בצבעי $piece הצידה ומרימים את פינת המקום למעלה.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'חלק 2: מחזירים את הפינה למטה, והקצה נכנס למקום שבין ה$a ל$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'הקצה בצבעי $piece תקוע במקום שלו. שלחו לשם קצה כלשהו מלמעלה כדי לדחוף אותו החוצה.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'עכשיו הקצה בצבעי $piece למעלה: יישרו אותו ושלחו אותו פנימה כמו קודם.';
  }

  @override
  String get capYellowAimL =>
      'סובבו רק את השורה העליונה כך שה־⁦L⁩ הצהוב יצביע אחורה־שמאלה.';

  @override
  String get capYellowAimLine =>
      'סובבו רק את השורה העליונה כך שהקו הצהוב יעבור משמאל לימין.';

  @override
  String get capYellowDot =>
      'נקודה: רק המרכז הצהוב. סיבוב אחד הופך אותה ל־⁦L⁩.';

  @override
  String get capYellowL => 'צורת ⁦L⁩: הסיבוב הזה הופך אותה לקו.';

  @override
  String get capYellowLine => 'קו: עוד סיבוב אחד אחרון והצלב הצהוב מוכן!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'סובבו רק את השורה העליונה עד ששני קצוות תואמים, כמו הקצה בצבעי $piece על ה$center. שניים תואמים, יש!';
  }

  @override
  String get capEdgesSwap =>
      'הקצוות שמאחור ומימין כבר תואמים: החלפת הקצוות מחליפה בין הקדמי לשמאלי.';

  @override
  String get capEdgesOpposite =>
      'רק קצוות נגדיים תואמים. מחליפים פעם אחת מכאן, ואז שני קצוות שכנים יתאימו.';

  @override
  String capCornersHome(String piece) {
    return 'הפינה בצבעי $piece כבר בבית. השאירו אותה בקדמי־ימני בזמן ששלוש האחרות זזות.';
  }

  @override
  String get capCornersNone =>
      'אף פינה צהובה עוד לא בבית. סבב אחד מכאן מכניס אחת הביתה.';

  @override
  String capTwist(String piece) {
    return 'טריגר למטה, פעמיים: הפינה בצבעי $piece מסתובבת צעד. חזרו בזוגות עד שהצהוב למעלה.';
  }

  @override
  String get capTwistKeepGoing =>
      'ממשיכים! למטה נראה מבולגן עכשיו, זה מסתדר לבד עם הפינה האחרונה.';

  @override
  String get capTwistDone => 'הצהוב למעלה: הפינה הזו מוכנה!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'הקצה בצבעי $piece למטה אבל במקום הלא נכון. הרימו אותו למעלה, יישרו אותו מעל המרכז ה$center והורידו אותו.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'הקצה בצבעי $piece למעלה, אבל הלבן שלו פונה הצידה. הביאו אותו למעלה מימין, ואז צד ימין למטה, חזית, צד ימין למעלה: הוא נכנס ליד המרכז ה$center.';
  }

  @override
  String get stepCrossWrongSlot => 'קצה במקום הלא נכון';

  @override
  String get stepCrossFlipped => 'קצה הפוך במקומו';

  @override
  String get stepCrossTopSide => 'הלבן פונה הצידה';

  @override
  String get stepCrossTopSideBody =>
      'קצה לבן למעלה שהמדבקה הלבנה שלו פונה הצידה ינחת הפוך בסיבוב כפול. במקום זה, החזיקו את המרכז של הצבע השני שלו מקדימה וסובבו את השורה העליונה עד שהקצה נמצא למעלה מימין, הלבן פונה ימינה. אז סובבו את הצד הימני למטה, את החזית פעם אחת, ואת הצד הימני בחזרה למעלה.';

  @override
  String get stepCornersFacing => 'הלבן מולכם';

  @override
  String get stepCornersStuck => 'פינה תקועה למטה';

  @override
  String get stepMiddleStuck => 'קצה תקוע במקומו';

  @override
  String get stepYellowLine => 'מקרה: קו';

  @override
  String get stepYellowL => 'מקרה: צורת ⁦L⁩';

  @override
  String get stepYellowDot => 'מקרה: נקודה';

  @override
  String get stepEdgesAdjacent => 'שני שכנים תואמים';

  @override
  String get stepEdgesOpposite => 'קצוות נגדיים תואמים';

  @override
  String get stepCornersTwice => 'סבב פעמיים';

  @override
  String get stepCornersNoneHome => 'אף פינה לא בבית';

  @override
  String get stepTwistMore => 'פינה שצריכה ארבעה';

  @override
  String get stepTwoSuneTwice => 'פינה אחת למעלה, בתמונת ראי';

  @override
  String get lessonChallengeTitle => 'אתגר על קובייה אמיתית';

  @override
  String lessonChallenge(String stage) {
    return 'עכשיו ערבבו את הקובייה שלכם ופתרו עד שלב „$stage” 5 פעמים לפני השיעור הבא!';
  }

  @override
  String get lessonChallengeIntro =>
      'קחו את הקובייה ונסו כל מהלך מהשיעור 5 פעמים, עד שהידיים יזכרו אותו בעל פה.';

  @override
  String get lessonChallengeScan => 'סריקת הקובייה שלי';

  @override
  String get lessonChallengeOnScreen => 'קובייה מעורבבת על המסך';

  @override
  String get lessonShowWord => 'הצגת המילים החדשות';

  @override
  String get introAlgorithmsHeading => 'האלגוריתמים בשיעור';

  @override
  String get lessonReplay => 'לשיעור מההתחלה';

  @override
  String get cubeSecretsTitle => 'סודות הקובייה';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count נחשפו',
      one: 'סוד אחד נחשף',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'כל סרטון שאתם צופים בו עד הסוף ב־CubeMentor חושף סוד חדש של הקובייה. כמה תגלו?';

  @override
  String get cubeSecretsCompare =>
      'השוו עם חברים — אולי הם כבר גילו יותר סודות מכם ותוכלו להציץ אצלהם בסודות!';

  @override
  String cubeSecretsNumber(int number) {
    return 'סוד #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'הסוד הבא: #$number';
  }

  @override
  String get cubeSecretsNextBody => 'סוד חדש מסתתר כאן ומחכה להיחשף.';

  @override
  String cubeSecretsWatch(int number) {
    return 'צפה בסרטון לחשיפת סוד #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'נחשף סוד חדש! (#$number)';
  }

  @override
  String get cubeSecretsThanks => 'איזה כיף! בזכות הצפייה חשפתם סוד חדש!';

  @override
  String get cubeSecretsAwesome => 'מגניב!';

  @override
  String get cubeSecretsNoVideo =>
      'אין סרטון זמין כרגע. נסו שוב בעוד כמה רגעים!';

  @override
  String get cubeSecretsAllFound => 'חשפתם את כל הסודות בינתיים. המשיכו לסובב!';

  @override
  String get cubeSecret1 =>
      'אפשר לערבב קובייה 3×3 ב־43,252,003,274,489,856,000 דרכים שונות. גם אם תעברו על ערבוב אחד בכל שנייה, זה ייקח בערך 1.4 טריליון שנה: בערך פי 100 מגיל היקום!';

  @override
  String get cubeSecret2 =>
      'כל קובייה 3×3 מעורבבת אפשר לפתור ב־20 מהלכים או פחות. כדי להוכיח את זה ב־2010 נדרשו מחשבים שתרמה גוגל וכ־35 שנים של זמן חישוב!';

  @override
  String get cubeSecret3 =>
      'ב־2024 רובוט שבנו מהנדסים של מיצובישי אלקטריק פתר קובייה ב־0.305 שניות: בערך הזמן שלוקח לכם למצמץ!';

  @override
  String get cubeSecret4 =>
      'לארנו רוביק, הממציא של הקובייה, לקח יותר מחודש לפתור את החידה של עצמו בפעם הראשונה.';

  @override
  String get cubeSecret5 =>
      'חזרו על רצף מהלכים כלשהו שוב ושוב, והקובייה תמיד תחזור למצב פתור. הרצף הכי ארוך צריך לכל היותר 1,260 חזרות!';

  @override
  String get cubeSecret6 =>
      'פותרים עיוורים מובילים משננים יותר מ־60 קוביות מעורבבות, שמים כיסוי עיניים ופותרים את כולן בפחות משעה.';

  @override
  String get cubeSecret7 =>
      'פרקו קובייה והרכיבו את החלקים בחזרה באקראי: רק פעם אחת מתוך 12 אפשר יהיה לפתור אותה.';

  @override
  String get cubeSecret8 =>
      'רק כ־490 מיליון מצבים צריכים את כל 20 המהלכים. מתוך 43 קווינטיליון, זה בערך 1 מתוך 90 מיליארד!';

  @override
  String get cubeSecret9 =>
      'ב־2019 יד רובוטית שאומנה ב־OpenAI למדה לפתור קובייה ביד אחת, אפילו עם כפפת גומי או כשג\'ירפת צעצוע נדחפה אליה!';

  @override
  String get cubeSecret10 =>
      'ב־1981 פטריק בוסרט, ילד בן 12, כתב ספר על פתרון הקובייה, והספר נמכר ביותר ממיליון עותקים!';

  @override
  String get cubeSecret11 =>
      'עשו ⁦R U R\' U\'⁩ שש פעמים ברצף, והקובייה תחזור בדיוק למצב שבו התחילה. נסו עכשיו!';

  @override
  String get cubeSecret12 =>
      'ב־2019 בינה מלאכותית בשם DeepCubeA לימדה את עצמה לפתור את הקובייה בלי שום טיפ מבני אדם, ולעיתים קרובות מצאה את הפתרון הקצר ביותר האפשרי.';

  @override
  String get cubeSecret13 =>
      'ב־2023 מקס פארק פתר קובייה 3×3 ב־3.13 שניות בתחרות רשמית. הפותרים הטובים בעולם צריכים היום בערך 3 שניות!';

  @override
  String get cubeSecret14 =>
      'ב„סופרפליפ” כל הקצוות הפוכים וכל השאר נראה פתור. ב־1995 הוא היה המצב הראשון שהוכח שצריך את כל 20 המהלכים.';

  @override
  String get cubeSecret15 =>
      'ב־2015 לוקאס אטר, בן 14, היה האדם הראשון שפתר קובייה בפחות מ־5 שניות בתחרות: 4.90!';

  @override
  String get cubeSecret16 =>
      'קוביית המופת, שנבנתה ב־1995 מזהב אמיתי ו־185 קראט של אבני חן, הוערכה במיליון וחצי דולר.';

  @override
  String get cubeSecret17 =>
      'ב־1981 מתמטיקאים הצליחו להוכיח רק שכל קובייה פתירה ב־52 מהלכים. לקח עוד כמעט 30 שנה להוריד את המספר ל־20.';

  @override
  String get cubeSecret18 =>
      'ב־2014 הרובוט CubeStormer 3, שנבנה מלבני לגו וטלפון חכם, פתר קובייה ב־3.253 שניות.';

  @override
  String get cubeSecret19 =>
      'ב־2017 בונה החידות הצרפתי גרגואר פפניג בנה קובייה 33×33×33 שעובדת באמת, עם יותר מ־6,000 חלקים!';

  @override
  String get cubeSecret20 =>
      'ארנו רוביק בנה את הקובייה הראשונה ב־1974 מעץ, כדי לעזור לסטודנטים שלו לעיצוב להבין איך עצמים זזים בתלת־ממד.';

  @override
  String get cubeSecret21 =>
      'אליפות העולם הראשונה, בבודפשט ב־1982, נוצחה עם פתרון של 22.95 שניות. היום אלפי ילדים מנצחים את הזמן הזה.';

  @override
  String get cubeSecret22 =>
      'קובייסטים פתרו קוביות מתחת למים בנשימה אחת, וספר השיאים של גינס עוקב אחרי מי שפותר הכי הרבה.';

  @override
  String get cubeSecret23 =>
      'הקובייסט הסיני צ\'ואה ג\'יאניו קבע שיא גינס כשפתר שלוש קוביות תוך כדי ג\'אגלינג בהן!';

  @override
  String get cubeSecret24 =>
      'טוני פישר בנה קובייה 3×3 ענקית שכל צלע שלה גבוהה מ־1.5 מטר, והיא באמת מסתובבת!';

  @override
  String get cubeSecret25 =>
      'פתרון עם הרגליים היה מקצה תחרותי רשמי עד 2019, והפותרים הטובים ביותר ברגליים סיימו בפחות מ־20 שניות!';

  @override
  String get cubeSecret26 =>
      'אם מישהו מסובב רק פינה אחת במקום, אי אפשר יהיה לפתור את הקובייה לעולם, לא משנה כמה מהלכים תנסו.';

  @override
  String get cubeSecret27 =>
      'בקובייה 3×3 אי אפשר להחליף רק שני חלקים ולהשאיר את כל השאר במקום: החלפות תמיד באות בזוגות.';

  @override
  String get cubeSecret28 =>
      'בסרט „המרדף אחר האושר” מ־2006, הדמות של וויל סמית\' מרשימה בוס לעתיד כשהיא פותרת קובייה בנסיעה במונית.';

  @override
  String get cubeSecret29 =>
      'בסרט של פיקסאר וול־E מ־2008, הרובוט הקטן מראה לאיב קובייה, והיא פותרת אותה בהרף עין.';

  @override
  String get cubeSecret30 =>
      'ב־2014 גוגל חגגה לקובייה 40 עם דודל שאפשר היה באמת לסובב ולשחק בו.';

  @override
  String get cubeSecret31 =>
      'ג\'סיקה פרידריך, שפרסמה את שיטת המהירות הפופולרית ביותר, היא פרופסורית באוניברסיטה שחוקרת מסרים נסתרים בתמונות דיגיטליות.';

  @override
  String get cubeSecret32 =>
      'ב־1976 טרוטושי אישיגה רשם בפטנט ביפן קובייה כמעט זהה, שהמציא לגמרי בעצמו.';

  @override
  String get cubeSecret33 =>
      'כבר ב־1972, לפני שהקובייה 3×3 הייתה קיימת, לארי ניקולס רשם פטנט על חידת 2×2 שהחלקים שלה מוחזקים במגנטים.';

  @override
  String get cubeSecret34 =>
      'במקצה המהלכים הספורים מקבלים שעה, עט ונייר כדי למצוא את הפתרון הקצר ביותר. השיא הוא רק 16 מהלכים!';

  @override
  String get cubeSecret35 =>
      'לרוב הקוביות המעורבבות באקראי, הפתרון הקצר ביותר הוא בדיוק 18 מהלכים.';

  @override
  String get cubeSecret36 =>
      'אם סופרים רק רבעי סיבוב, כך שחצי סיבוב נחשב לשני מהלכים, כל קובייה פתירה ב־26 מהלכים. זה הוכח ב־2014.';

  @override
  String get cubeSecret37 =>
      'לקובייה 4×4 יש בערך ⁦7.4 × 10^45⁩ מצבים: מספר עם 46 ספרות!';

  @override
  String get cubeSecret38 =>
      'לקובייה 7×7, הגדולה ביותר בתחרויות רשמיות, יש כל כך הרבה מצבים שהמספר הוא בן 161 ספרות.';

  @override
  String get cubeSecret39 =>
      'ב־2013 מאטס ואלק היה הראשון ששבר את 6 השניות בתחרות, עם 5.55.';

  @override
  String get cubeSecret40 =>
      'ב־2018 יושנג דו פתר קובייה ב־3.47 שניות, ושיא העולם הזה החזיק מעמד כמעט חמש שנים.';

  @override
  String get cubeSecret41 =>
      'שיא העולם בקובייה 2×2 ירד אל מתחת לחצי שנייה. ממצמצים ומפספסים!';

  @override
  String get cubeSecret42 =>
      'פותרים עיוורים מובילים משננים ופותרים קובייה 3×3 בפחות מ־15 שניות בסך הכול, כולל השינון!';

  @override
  String get cubeSecret43 =>
      'פותרים עיוורים הופכים את החלקים לאותיות, ואת האותיות למילים ולסיפורים מצחיקים, כדי לזכור ערבוב שלם.';

  @override
  String get cubeSecret44 =>
      'ב־2016 הרובוט Sub1 Reloaded היה המכונה הראשונה שפתרה קובייה בפחות משנייה: 0.637!';

  @override
  String get cubeSecret45 =>
      'ב־2018 שני סטודנטים מ־MIT בנו רובוט שפתר קובייה ב־0.38 שניות.';

  @override
  String get cubeSecret46 =>
      'אוסקר ואן דבנטר תכנן ב־2011 קובייה 17×17×17 שעובדת באמת, שהודפסה חלק אחרי חלק במדפסת תלת־ממד.';

  @override
  String get cubeSecret47 =>
      'כשגם הכיוון של המרכזים חשוב, למשל בקובייה עם תמונות, יש לקובייה 3×3 פי 2,048 יותר מצבים מקובייה רגילה.';

  @override
  String get cubeSecret48 =>
      'למגהמינקס יש 12 פאות ובערך ⁦10^68⁩ מצבים: מספר עם 69 ספרות.';

  @override
  String get cubeSecret49 =>
      'לקובייה 2×2 יש 3,674,160 מצבים, וכל אחד מהם אפשר לפתור ב־11 מהלכים או פחות.';

  @override
  String get cubeSecret50 =>
      'מתמטיקאים משתמשים בקובייה כדי ללמד „תורת החבורות”, תחום במתמטיקה על פעולות שאפשר לשלב ולבטל.';

  @override
  String get cubeSecret51 =>
      'מקובייה פתורה יש 18 מהלכים בודדים שונים, ואחרי שני מהלכים בלבד יש כבר 243 מצבים שונים.';

  @override
  String get cubeSecret52 =>
      'גם היפוך של קצה אחד במקום הופך קובייה 3×3 לבלתי פתירה, עד שהופכים אותו בחזרה.';

  @override
  String get cubeSecret53 =>
      'לקובייה 4×4 אין מרכזים קבועים. בגלל זה בקוביות גדולות יש „פריטי”: מצבים מוזרים שלעולם לא קורים ב־3×3.';

  @override
  String get cubeSecret54 =>
      'בקובייה 3×3 המרכזים אף פעם לא מחליפים מקומות זה עם זה. בגלל זה בקובייה רגילה הלבן תמיד מול הצהוב.';

  @override
  String get cubeSecret55 =>
      'הסרט התיעודי של נטפליקס „The Speed Cubers” מ־2020 מספר על החברות בין האלופים פליקס זמדגס ומקס פארק.';

  @override
  String get cubeSecret56 =>
      'הקובייסט האוסטרלי פליקס זמדגס שבר שיאי עולם ב־3×3 שוב ושוב בשנות ה־2010.';

  @override
  String get cubeSecret57 =>
      'הקובייה נמכרה לראשונה בהונגריה ב־1977, בשם „הקובייה הקסומה”.';

  @override
  String get cubeSecret58 =>
      'הקובייה יצאה למכירה בכל העולם ב־1980, ומאז נמכרו מאות מיליוני קוביות: אחד הצעצועים הנמכרים ביותר אי פעם.';

  @override
  String get cubeSecret59 =>
      'ב־1983 הקובייה אפילו כיכבה בסדרה מצוירת משלה, בתור קובייה קסומה עם פרצוף.';

  @override
  String get cubeSecret60 =>
      'הקובייה היא חלק מאוסף העיצוב של המוזיאון לאמנות מודרנית בניו יורק.';

  @override
  String get cubeSecret61 =>
      'איגוד הקובייה העולמי, שמארגן את התחרויות הרשמיות, נוסד ב־2004. מאז השתתפו בתחרויות מאות אלפי אנשים.';

  @override
  String get cubeSecret62 =>
      'תחרויות קובייה רשמיות מתקיימות ביותר מ־100 מדינות.';

  @override
  String get cubeSecret63 =>
      'הקובייסטים המהירים ביותר מבצעים יותר מ־10 סיבובים בכל שנייה במהלך פתרון.';

  @override
  String get cubeSecret64 =>
      'קובייסטים מובילים פותרים קובייה 3×3 ביד אחת בלבד בפחות מ־7 שניות.';

  @override
  String get cubeSecret65 =>
      'שיטות מהירות פופולריות נקראות על שם הממציאים שלהן: Roux על שם ז\'יל רו, ו־ZZ על שם זביגנייב זבורובסקי.';

  @override
  String get cubeSecret66 =>
      'בשיטת המהירות CFOP יש 78 אלגוריתמים רק לשכבה האחרונה: 57 ל־OLL ו־21 ל־PLL.';

  @override
  String get cubeSecret67 =>
      'שיטת מתחילים לוקחת בערך 100 מהלכים. קובייסטים מהירים בשיטת CFOP עושים בממוצע רק כ־55 עד 60.';

  @override
  String get cubeSecret68 =>
      'ג\'סיקה פרידריך שיתפה את שיטת המהירות שלה באינטרנט כבר ב־1997, והיא עדיין הפופולרית ביותר היום.';

  @override
  String get cubeSecret69 =>
      'האלגוריתם הדו־שלבי של הרברט קוצ\'מבה מ־1992 מוצא לכל קובייה פתרון של כ־20 מהלכים בשבריר שנייה.';

  @override
  String get cubeSecret70 =>
      'האותיות שקובייסטים משתמשים בהן למהלכים, כמו R, U ו־F, באות מהמתמטיקאי דייוויד סינגמאסטר, בסביבות 1980.';

  @override
  String get cubeSecret71 =>
      'דוגמת לוח השחמט דורשת רק שלושה מהלכים: ⁦M2 E2 S2⁩.';

  @override
  String get cubeSecret72 =>
      'קובייסטים נותנים לאלגוריתמים האהובים עליהם שמות מצחיקים, כמו Sune, Niklas ו־T-perm.';

  @override
  String get cubeSecret73 =>
      'בתחרות מקבלים 15 שניות לבחון את הקובייה לפני שהשעון מתחיל, אבל אסור לסובב אותה.';

  @override
  String get cubeSecret74 =>
      'שעון התחרות מתחיל כשמרימים את הידיים מהמשטחים שלו, ונעצר כששתי הידיים חוזרות אליהם.';

  @override
  String get cubeSecret75 =>
      'ב„ממוצע של 5” מורידים את הפתרון הטוב ביותר ואת הגרוע ביותר, ומחשבים ממוצע של שלושת האמצעיים.';

  @override
  String get cubeSecret76 =>
      'ברוב קוביות המהירות יש מגנטים מבפנים מאז 2016 בערך. הם עוזרים לשכבות להיכנס למקום בדיוק.';

  @override
  String get cubeSecret77 =>
      'מתחת לכל מכסה מרכז בקוביית מהירות מסתתרים בורג וקפיץ, כדי שתוכלו להדק או לשחרר אותה.';

  @override
  String get cubeSecret78 =>
      'קובייסטים מהירים שמים על הקוביות שמן סיליקון מיוחד כדי שיסתובבו מהר וחלק יותר.';

  @override
  String get cubeSecret79 =>
      'קוביות חכמות עם בלוטות\' שולחות כל סיבוב שאתם עושים לאפליקציה בטלפון.';

  @override
  String get cubeSecret80 =>
      'קובייסטים מהירים כמעט לא מסובבים את כל הקובייה. במקום זה הם מקפיצים שכבות ב„טריקים של אצבעות” מהירים.';

  @override
  String get cubeSecret81 =>
      'ה־Square-1 משנה את הצורה שלו כשמסובבים אותו, אז הפתרון מתחיל בלהחזיר אותו לצורת קובייה.';

  @override
  String get cubeSecret82 =>
      'השעון הוא מקצה רשמי בלי שום צד מסתובב: מסובבים חוגות ולוחצים על פינים.';

  @override
  String get cubeSecret83 =>
      'הפירמינקס הוא חידה בצורת פירמידה עם 933,120 מצבים, בלי לספור את הקצוות הקלים שלה.';

  @override
  String get cubeSecret84 =>
      'Mirror Blocks היא קובייה 3×3 שבה לכל הצדדים אותו צבע. פותרים אותה לפי הצורות והגדלים של החלקים.';

  @override
  String get cubeSecret85 =>
      'קוביית הריק היא 3×3 בלי מרכזים בכלל: אפשר להסתכל דרך חור בכל פאה.';

  @override
  String get cubeSecret86 =>
      'בקוביית גלגלי השיניים, סיבוב של פאה אחת מסובב גלגלי שיניים קטנים מסביב לכל החידה.';

  @override
  String get cubeSecret87 =>
      'ה־Floppy Cube הוא 3×3 שטוח בשכבה אחת בלבד, ולכן הוא חידת סיבוב ראשונה מצוינת.';

  @override
  String get cubeSecret88 =>
      'ביפן הרבה קוביות משתמשות בסכמת צבעים אחרת, שבה הלבן מול הכחול ולא מול הצהוב.';

  @override
  String get cubeSecret89 =>
      'אמנים בונים פורטרטים ענקיים ממאות קוביות, ומסובבים כל אחת כך שהפאה שלה הופכת לכמה פיקסלים של התמונה.';

  @override
  String get cubeSecret90 => 'הרבה שיאי עולם בקובייה נקבעו על ידי בני נוער.';

  @override
  String get cubeSecret91 =>
      'לקובייה 2×2 אין מרכזים בכלל, אז אפשר להתייחס לכל פינה כאל זו שנשארת במקום.';

  @override
  String get cubeSecret92 =>
      'לקובייה 3×3 יש 26 חלקים גלויים: 8 פינות, 12 קצוות ו־6 מרכזים.';

  @override
  String get cubeSecret93 =>
      'לפינות יש 3 מדבקות, לקצוות 2 ולמרכזים רק 1: בסך הכול 54 מדבקות בקובייה 3×3.';

  @override
  String get cubeSecret94 =>
      'הקובייה המקורית בהונגריה נקראה „Bűvös kocka”, שפירושו בהונגרית „הקובייה הקסומה”.';

  @override
  String get cubeSecret95 =>
      'ב־2020 ארנו רוביק כתב ספר בשם „Cubed” על הסיפור של ההמצאה שלו.';

  @override
  String get cubeSecret96 =>
      'הפירמינקס, המגהמינקס, ה־Square-1 והשעון הם כולם חידות תחרות רשמיות, לצד קוביות מ־2×2 ועד 7×7.';

  @override
  String get cubeSecret97 =>
      'בתחרויות רשמיות כל ערבוב נוצר על ידי מחשב, כך שאף אחד לא יכול להתאמן מראש על אותה קובייה בדיוק.';

  @override
  String get cubeSecret98 =>
      'לקובייה 3×3 יש 6 צבעים, ולכל צבע יש צד מולו שלעולם לא משתנה.';

  @override
  String get cubeSecret99 =>
      'קובייסטים קוראים לשיא אישי „PB”, קיצור של Personal Best.';

  @override
  String get cubeSecret100 =>
      'אפשר לפתור קובייה מכל צד שרוצים: הצבעים של המרכזים תמיד מראים לאן כל חלק שייך.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count מתוך $total';
  }

  @override
  String get coachMessyBottom =>
      'השכבה התחתונה נראית מבולגנת — ממשיכים, היא מסתדרת לבד!';

  @override
  String get coachYellowDone => 'הפאה הצהובה מוכנה!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'פתרון אמיתי $number מתוך $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'מסמנים כוכב אחרי כל פתרון אמיתי: $count/$total';
  }

  @override
  String get challengeAllDone => 'כל ה־5 הושלמו! אתם קיובר אמיתי!';

  @override
  String get holdFlipYellowTitle => 'הופכים את הצהוב למעלה';

  @override
  String get holdFlipYellowBody =>
      'מסובבים את כל הקובייה כך שהמרכז הצהוב למעלה והלבן למטה. מחזיקים כך לאורך כל הפתרון, בדיוק כמו באקדמיה.';

  @override
  String get cubeSecretsDiscoveredTitle => 'סודות שגיליתם';

  @override
  String get stepTwoFlip => 'הופכים את הקובייה';

  @override
  String get stepTwoFlipBody =>
      'הצד הלבן מוכן! הופכים את הקובייה: לבן למטה, צהוב למעלה. עכשיו סופרים כמה פינות מראות צהוב למעלה: אף אחת, אחת או שתיים. עכשיו מגיע מהלך כיפי אחד שהופך את כולן לצהובות.';

  @override
  String get stepCornersRight => 'הלבן פונה ימינה';

  @override
  String get stepMiddleWrongSlot => 'קצה במקום הלא נכון';

  @override
  String get stepMiddleWrongSlotBody =>
      'קצה בלי צהוב יכול לשבת במקום של קצה אחר. שלחו לשם קצה כלשהו מלמעלה כדי לדחוף אותו החוצה, ואז יישרו אותו והכניסו אותו למקום שלו.';

  @override
  String get stepTwistThree => 'שלוש פינות מסובבות';

  @override
  String get stepTwistAll => 'כל הארבע מסובבות';

  @override
  String get stepF2lWhiteUp => 'הלבן פונה למעלה';

  @override
  String get stepF2lWhiteUpBody =>
      'פינה שהלבן שלה פונה למעלה עוד לא יכולה להיכנס. הרימו את המקום, סובבו את השכבה העליונה פעמיים והחזירו: עכשיו הלבן פונה הצידה, והפינה והקצה יוצרים זוג. ואז הכניסו את הזוג.';

  @override
  String get stepF2lSplit => 'פינה וקצה רחוקים';

  @override
  String get stepF2lSplitBody =>
      'אם הפינה והקצה שלה רחוקים זה מזה למעלה, חברו אותם לפני שמכניסים. השתמשו במקום הריק: הרימו אותו, סובבו את השכבה העליונה כדי לקרב את שני החלקים והחזירו. כשהם צמודים כזוג, הכניסו אותם.';

  @override
  String get stepF2lStuck => 'חלק תקוע במקום';

  @override
  String get stepF2lStuckBody =>
      'פינה או קצה שתקועים במקום, או מחוברים לחלק הלא נכון, צריכים לצאת קודם. הוציאו אותם למעלה בהכנסה קצרה, ואז חברו והכניסו כמו כל זוג.';

  @override
  String get stepOllNoneUp => 'אף פינה צהובה למעלה';

  @override
  String get stepOllNoneUpBody =>
      'אף פינה לא מראה צהוב למעלה? סובבו את השכבה העליונה עד שלפינה השמאלית הקדמית הצהוב פונה שמאלה, ואז בצעו ⁦Sune⁩. ספרו שוב והחזיקו לקראת ה־⁦Sune⁩ הבא: פינה אחת עם צהוב למעלה הולכת לשמאל מקדימה.';

  @override
  String get stepOllTwoUp => 'שתי פינות צהובות למעלה';

  @override
  String get stepOllTwoUpBody =>
      'שתי פינות מראות צהוב למעלה? סובבו את השכבה העליונה עד שלפינה השמאלית הקדמית הצהוב פונה אליכם, ואז בצעו ⁦Sune⁩. ספרו שוב וחזרו; לכל היותר שלושה.';

  @override
  String get stepPllDiagonal => 'אין פנסים';

  @override
  String get stepPllDiagonalBody =>
      'אין פנסים בשום צד? שתי פינות אלכסוניות צריכות להתחלף: בצעו ⁦Y-perm⁩ מכל צד. אחר כך בדקו את הקצוות: אם הם עוד לא מסודרים, סיימו עם ⁦U-perm⁩.';

  @override
  String get stepPllUTwice => 'הקצוות הלכו הפוך';

  @override
  String get stepPllNoEdge => 'אף קצה לא תואם';

  @override
  String get stepBigCenterBar => 'בונים מרכז';

  @override
  String get stepBigCenterBarBody =>
      'חברו שני חלקי מרכז תואמים לפס, החליקו אותו אל הפאה שלו בפרוסה פנימית, סובבו את השכבה העליונה והחזירו. בנו מרכז אחד, אחר כך את המרכז שמולו, ואז את הארבעה שמסביב.';

  @override
  String get stepLastTwoCenters => 'שני המרכזים האחרונים';

  @override
  String get stepLastTwoCentersBody =>
      'כשנשארו רק שני מרכזים, החליפו ביניהם פסים שלמים: הרימו פס בפרוסה פנימית, סובבו את השכבה העליונה חצי סיבוב והחזירו. ארבעת המרכזים האחרים נשארים גמורים.';

  @override
  String get stepEdgeFlipped => 'כנף הפוכה';

  @override
  String get stepEdgeFlippedBody =>
      'לפעמים הכנף התואמת הפוכה, הצבעים שלה פונים לכיוון הלא נכון ושתיהן לא מתחברות. קודם הפכו את הקצה במקום עם מהפך הכנפיים, ואז חברו כרגיל: פרוסה, החלפה, פרוסה חזרה.';

  @override
  String get stepParityCorners => 'שתי פינות מוחלפות';

  @override
  String get stepParityCornersBody =>
      'רק שתי פינות עליונות נראות מוחלפות ושום דבר אחר? גם זה פריטי ⁦PLL⁩. החזיקו אותן מקדימה, בצעו את תיקון החלפת הקצוות, סובבו את השכבה העליונה כך שיעברו ימינה, וסיימו עם ⁦T-perm⁩.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'הקצה בצבעי $piece יושב במקום הלא נכון בשכבה האמצעית. שלחו לשם קצה כלשהו מלמעלה כדי לדחוף אותו החוצה, ואז יישרו אותו והכניסו אותו בין ה$a ל$b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'אף פינה צהובה לא פונה למעלה. סובבו את השכבה העליונה כך שלפינה השמאלית הקדמית הצהוב פונה שמאלה, כשה$front מולכם, ובצעו ⁦Sune⁩.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'שתי פינות צהובות פונות למעלה. סובבו את השכבה העליונה כך שלפינה השמאלית הקדמית הצהוב פונה אליכם, כשה$front מולכם, ובצעו ⁦Sune⁩.';
  }

  @override
  String get cuePllEdgesAgain =>
      'שלושת הקצוות הסתובבו בכיוון הלא נכון. השאירו את הצד הגמור מאחור ובצעו ⁦U-perm⁩ פעם נוספת.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'הכנף בצבעי $piece הפוכה ועוד לא יכולה להתחבר. הפכו את הקצה במקום עם מהפך הכנפיים, ואז חברו: פרוסה, החלפה, פרוסה חזרה.';
  }

  @override
  String get cueParityCorners =>
      'פריטי ⁦PLL⁩ בתחפושת: רק שתי פינות נראות מוחלפות. השאירו אותן מקדימה, בצעו את תיקון החלפת הקצוות, ואז סיימו בסיבוב של השכבה העליונה וב־⁦T-perm⁩.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'הקצה בצבעי $piece במקום הלא נכון. שלחו לשם קצה כלשהו מלמעלה כדי לדחוף אותו החוצה.';
  }

  @override
  String get chunkEdgeFlip => 'מהפך הכנפיים';

  @override
  String get holdPillHint =>
      'הקישו כדי להחזיר את הקובייה התלת־ממדית לתצוגה הזו';

  @override
  String get algorithmPractice => 'תרגלו אלגוריתם';

  @override
  String get algorithmPracticeAgain => 'לתרגל שוב';

  @override
  String lessonExampleDone(int index) {
    return 'דוגמה $index הושלמה — כל הכבוד!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'תרגול $index הושלם — אלופים!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'מוציא את הפינה הימנית־קדמית ומחזיר אותה: דפוס ארבעת המהלכים שרוב האלגוריתמים בנויים עליו.';

  @override
  String get algoPurposeRightTrigger =>
      'מוריד את הפינה שמעל המשבצת הימנית־קדמית אל השכבה התחתונה; חוזרים עד שהיא במקומה ובכיוון הנכון.';

  @override
  String get algoPurposeLeftTrigger =>
      'מוריד את הפינה שמעל המשבצת השמאלית־קדמית אל השכבה התחתונה; חוזרים עד שהיא במקומה ובכיוון הנכון.';

  @override
  String get algoPurposeDownTrigger =>
      'מסובב במקום את הפינה העליונה הימנית־קדמית; חוזרים עד שהצהוב שלה פונה למעלה.';

  @override
  String get algoPurposeEdgeRight =>
      'מכניס את הקצה העליון־קדמי למקום הימני בשכבה האמצעית.';

  @override
  String get algoPurposeEdgeLeft =>
      'מכניס את הקצה העליון־קדמי למקום השמאלי בשכבה האמצעית.';

  @override
  String get algoPurposeYellowCross =>
      'הופך את הקצוות העליונים כדי להפוך נקודה, צורת L או קו צהובים לצלב הצהוב.';

  @override
  String get algoPurposeSune =>
      'מסובב שלוש פינות עליונות בבת אחת ומשלים את הפאה הצהובה בלי להרוס את השכבות התחתונות.';

  @override
  String get algoPurposeEdgeSwap =>
      'מחליף בין הקצה הקדמי לקצה השמאלי למעלה, ושאר הצלב הצהוב נשאר במקומו.';

  @override
  String get algoPurposeCornerCycle =>
      'מעביר שלוש פינות עליונות במעגל, והפינה הימנית־קדמית נשארת במקומה.';

  @override
  String get algoPurposeTPerm =>
      'מחליף בין שתי פינות עליונות סמוכות (ובין שני קצוות עליונים) בלי להרוס את השכבות התחתונות.';

  @override
  String get algoPurposeTPermTwo =>
      'מחליף בין שתי פינות עליונות סמוכות בלי להרוס את השכבה התחתונה.';

  @override
  String get algoPurposeYPerm =>
      'מחליף בין שתי פינות עליונות שבאלכסון (ובין שני קצוות עליונים) בלי להרוס את השכבות התחתונות.';

  @override
  String get algoPurposeYPermTwo =>
      'מחליף בין שתי פינות עליונות שבאלכסון בלי להרוס את השכבה התחתונה.';

  @override
  String get algoPurposeUPerm =>
      'מעביר שלושה קצוות עליונים במעגל, וכל ארבע הפינות נשארות במקומן.';

  @override
  String get algoPurposeCenterBar =>
      'מחליק פס של חלקי מרכז מלמעלה אל המרכז הקדמי ומחזיר את הפרוסה למקומה.';

  @override
  String get algoPurposeCenterCycle =>
      'מסובב שלושה חלקי מרכז במעגל כדי להכניס חלק חסר בלי להרוס מרכזים גמורים.';

  @override
  String get algoPurposeEdgePair =>
      'רוכס שני חלקי קצה תואמים לקצה אחד ומאחסן אותו, והמרכזים נשארים שלמים.';

  @override
  String get algoPurposeEdgeLast =>
      'מצמיד את שני הקצוות האחרונים בבת אחת, והמרכזים נשארים פתורים.';

  @override
  String get algoPurposeEdgeFlip =>
      'הופך במקום את הקצה הימני־קדמי כדי שחלקיו יוכלו להתחבר לזוג.';

  @override
  String get algoPurposeOllParity =>
      'הופך קצה עליון אחד בודד – מצב שלא קורה אף פעם ב־3×3 (פריטי OLL).';

  @override
  String get algoPurposeFiveParity =>
      'מתקן את הקצה האחרון של ה־5×5 שלא מתחבר, בהחלפת שני החלקים החיצוניים שלו.';

  @override
  String get algoPurposePllParity =>
      'מחליף בין הקצה הקדמי לקצה האחורי למעלה – החלפה שלא אפשרית ב־3×3 (פריטי PLL).';
}
