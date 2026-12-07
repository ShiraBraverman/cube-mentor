// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tatar (`tt`).
class AppLocalizationsTt extends AppLocalizations {
  AppLocalizationsTt([String locale = 'tt']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      '2×2 дән 6×6 га кадәр һәр кубны сканерлагыз, җыегыз һәм остасы булыгыз.';

  @override
  String get chooseCubeSize => 'Кубыгызны сайлагыз';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Башлангыч';

  @override
  String get cubeLevel3 => 'Классик';

  @override
  String get cubeLevel4 => 'Алга киткән';

  @override
  String get cubeLevel5 => 'Белгеч';

  @override
  String get cubeLevel6 => 'Оста';

  @override
  String get carouselPrevious => 'Алдагы куб';

  @override
  String get carouselNext => 'Киләсе куб';

  @override
  String get chooseMode => 'Нәрсә эшлисегез килә?';

  @override
  String get modePlayground => '3D мәйданчык';

  @override
  String get modePlaygroundDesc =>
      '3D-та катламнарны борыгыз, бутагыз һәм хәрәкәтләрне кабатлагыз.';

  @override
  String get modeScanSolve => 'Сканерлау һәм җыю';

  @override
  String get modeScanSolveDesc =>
      'Кубны камера белән сканерлагыз һәм чишелешен алыгыз.';

  @override
  String get modeAcademy => 'Академия';

  @override
  String get modeAcademyDesc => 'Интерактив дәресләр белән адымлап өйрәнегез.';

  @override
  String get language => 'Тел';

  @override
  String get languageSearch => 'Тел эзләү';

  @override
  String get languageNoResults => 'Эзләвегезгә туры килгән тел юк.';

  @override
  String playgroundTitle(int size) {
    return '$size×$size мәйданчык';
  }

  @override
  String get scramble => 'Бутау';

  @override
  String get reset => 'Ташлату';

  @override
  String get undo => 'Кире кайтару';

  @override
  String get speed => 'Тизлек';

  @override
  String get xray => 'Рентген: кубны аркылы күрү';

  @override
  String get prime => 'Прайм';

  @override
  String get wide => 'Киң';

  @override
  String layer(int index) {
    return '$index катлам';
  }

  @override
  String get cubeRotations => 'Әйләндерүләр';

  @override
  String get play => 'Уйнату';

  @override
  String get pause => 'Туктату';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хәрәкәт',
      one: '1 хәрәкәт',
      zero: 'Хәрәкәт юк',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Җыелган';

  @override
  String get scrambled => 'Бутаган';

  @override
  String get orbitHint =>
      'Борыр өчен рәтне тартыгыз · Әйләндерер өчен фонны тартыгыз';

  @override
  String get notationPad => 'Адым төймәләре';

  @override
  String get solve => 'Җыю';

  @override
  String get solving => 'Җыела…';

  @override
  String get solveFast => 'Тиз җыю';

  @override
  String get solveLearn => 'Адымлап өйрәнү';

  @override
  String get solveModeGuided => 'Ярдәм белән (3 катлам)';

  @override
  String get solveModeFast => 'Тиз (оптималь)';

  @override
  String solveUnavailable(int size) {
    return '$size×$size чишүчесе киләсе яңартуда булачак.';
  }

  @override
  String get solveAlreadySolved => 'Куб инде җыелган.';

  @override
  String solveFailed(String reason) {
    return 'Бу кубны җыеп булмый ($reason).';
  }

  @override
  String get solveEngineMissing => 'Бу җайланмада чишү механизмы юк.';

  @override
  String get solveComplete => 'Җыелды! Афәрин.';

  @override
  String solveSummary(int count) {
    return '$count хәрәкәт';
  }

  @override
  String get nextMove => 'Киләсе хәрәкәт';

  @override
  String get previousMove => 'Алдагы хәрәкәт';

  @override
  String get halfTurnHalfway =>
      'Әйбәт, яртысы үтте! Икеле борылыш (180°) өчен тагын бер тапкыр борыгыз.';

  @override
  String get wideTurnInner =>
      'Шәп! Хәзер киң борылышны тәмамлар өчен янәшәдәге эчке катламны сыпырыгыз.';

  @override
  String get wideTurnOuter =>
      'Шәп! Хәзер киң борылышны тәмамлар өчен янәшәдәге тышкы катламны сыпырыгыз.';

  @override
  String get wideTurnMore =>
      'Шәп! Киң борылышны тәмамлар өчен катламнарны ук буенча берәм-берәм сыпыруны дәвам итегез.';

  @override
  String get guideSwipeHint =>
      'Ук күрсәткән катламны ук ягына сыпырыгыз яки «Алга» төймәсенә басыгыз.';

  @override
  String get guideRotateHint =>
      'Бөтен кубны ук күрсәткәнчә борыгыз: «Алга» төймәсенә басыгыз.';

  @override
  String get guideWrongMove =>
      'Бу борылыш түгел, бернәрсә дә бозылмады! Билгеләнгән ук буенча барыгыз.';

  @override
  String get guideExit => 'Ярдәмчедән чыгу';

  @override
  String get colorWhite => 'ак';

  @override
  String get colorYellow => 'сары';

  @override
  String get colorGreen => 'яшел';

  @override
  String get colorBlue => 'зәңгәр';

  @override
  String get colorRed => 'кызыл';

  @override
  String get colorOrange => 'кызгылт сары';

  @override
  String get phaseOptimal2x2 => 'Оптималь чишелеш';

  @override
  String get phaseKociemba1 => '1 нче этап · Кисәкләрне юнәлтү';

  @override
  String get phaseKociemba2 => '2 нче этап · Кубны тәмамлау';

  @override
  String get phaseLblCross => 'Ак хач';

  @override
  String get phaseLblCorners => 'Беренче катлам почмаклары';

  @override
  String get phaseLblMiddle => 'Урта катлам кырлары';

  @override
  String get phaseLblYellowCross => 'Сары хач';

  @override
  String get phaseLblYellowEdges => 'Сары хач кырларын тигезләү';

  @override
  String get phaseLblYellowCorners => 'Сары почмакларны урынына кую';

  @override
  String get phaseLblYellowCornersOrient => 'Сары почмакларны юнәлтү';

  @override
  String get crownFirst => 'Беренче катлам';

  @override
  String get crownSecond => 'Икенче катлам';

  @override
  String get crownThird => 'Өченче катлам';

  @override
  String get crownFirstGoal => 'Ак як һәм беренче катлам';

  @override
  String get crownSecondGoal => 'Урта катлам';

  @override
  String get crownThirdGoal => 'Сары як һәм соңгы катлам';

  @override
  String get subStepGoal11 =>
      'Ак хач ясагыз: һәр ак кыр янәшәдәге үзәк төсенә дә туры килсен.';

  @override
  String get subStepGoal12 =>
      '4 ак почмакны үз урыннарына куеп, ак якны һәм бөтен беренче катламны тәмамлагыз.';

  @override
  String get subStepGoal21 =>
      'Беренче катламны бозмыйча, урта катламның 4 кырын куегыз.';

  @override
  String get subStepGoal31 => 'Соңгы катламда сары хач ясагыз.';

  @override
  String get subStepGoal32 =>
      'Сары хач кырларын һәрберсе үз ягындагы үзәккә туры килгәнчегә кадәр алмаштырыгыз.';

  @override
  String get subStepGoal33 =>
      '4 сары почмакны дөрес урыннарына күчерегез, алар әле борылган булса да.';

  @override
  String get subStepGoal34 =>
      'Һәр сары почмакны урынында борыгыз: барлык стикерлар туры килеп, куб җыелганчы.';

  @override
  String get explainOptimal2x2 =>
      'Мөмкин булган иң кыска чишелеш, 2×2 нең һәр торышын тикшереп табылган.';

  @override
  String get explainKociemba1 =>
      'Һәр кисәкне юнәлтегез һәм урта катлам кырларын урта катламга җыегыз.';

  @override
  String get explainKociemba2 =>
      'Шул юнәлешне саклый торган U, D һәм ярты борылышлар белән генә тәмамлагыз.';

  @override
  String get explainLblOrient => 'Бөтен кубны ак үзәк аска караганчы борыгыз.';

  @override
  String explainLblCrossEdge(String piece) {
    return '$piece кырын ак үзәк янына аска төшерегез, ян төсе туры килсен.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Ромашка: $piece кырын, агы өскә карап, сары үзәк тирәсенә өскә күтәрегез — бу чәчәк яфрагы.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return '$piece яфрагы ян төсе белән бертөсле үзәк өстенә туры килгәнче өске катламны борыгыз.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return '$piece кырын ак үзәккә төшерү өчен шул якны ике тапкыр (180°) борыгыз: ак хачның тагын бер кулы.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return '$piece почмагы дөрес булмаган урында кысылган. Аны R U R\' U\' белән өскә күтәрегез.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return '$piece почмагы үз урыны өстенә килгәнче өске катламны борыгыз.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return '$piece почмагы урынына утырганчы R U R\' U\' кабатлагыз.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return '$piece кыры урта катламда, ләкин дөрес түгел. Аны өскә чыгарыгыз.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return '$piece кырының ян төсе үз үзәгенә туры килсен өчен өске катламны борыгыз.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return '$piece кырын уңга куегыз: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return '$piece кырын сулга куегыз: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Киләсе алгоритм өчен сары фигураны урнаштырырга өске катламны борыгыз.';

  @override
  String get explainLblYellowCrossAlg =>
      'F R U R\' U\' F\' белән сары хач ясагыз.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Сары кырларны үз үзәкләре белән тигезләр өчен өске катламны борыгыз.';

  @override
  String get explainLblYellowEdgesAlg =>
      'R U R\' U R U2 R\' U белән сары кырларны алмаштырыгыз.';

  @override
  String get explainLblYellowCornersAlg =>
      'U R U\' L\' U R\' U\' L белән сары почмакларны әйләндереп урыннарына китерегез.';

  @override
  String get explainLblNextCorner =>
      'Киләсе җыелмаган сары почмакны алгы-уң якка китерер өчен өске катламны борыгыз.';

  @override
  String get explainLblCornerTwist =>
      'Сары өскә караганчы R\' D\' R D кабатлагыз. Ахырда аскы өлеш үзе төзәлә.';

  @override
  String get explainLblFinalAlign =>
      'Кубны тәмамлар өчен өске катламны борыгыз.';

  @override
  String scanTitle(int size) {
    return '$size×$size сканерлау';
  }

  @override
  String get scanManualInput => 'Төсләрне кулдан кертү';

  @override
  String get scanUseCamera => 'Камера белән сканерлау';

  @override
  String scanFaceProgress(int current, int total) {
    return '$total яктан $current нчесе';
  }

  @override
  String get faceUp => 'Өске як';

  @override
  String get faceRight => 'Уң як';

  @override
  String get faceFront => 'Алгы як';

  @override
  String get faceDown => 'Аскы як';

  @override
  String get faceLeft => 'Сул як';

  @override
  String get faceBack => 'Арткы як';

  @override
  String get scanHintFront =>
      'Кубны теләсә кайсы ягы белән үзегезгә таба тотыгыз. Бу — алгы ягыгыз: сканерлаганда өске якны үзгәртмәгез.';

  @override
  String get scanHintRight =>
      'Алгы яктан бөтен кубны бер тапкыр сулга борыгыз, уң як сезгә карасын.';

  @override
  String get scanHintBack => 'Алгы яктан бөтен кубны ике тапкыр сулга борыгыз.';

  @override
  String get scanHintLeft => 'Алгы яктан бөтен кубны бер тапкыр уңга борыгыз.';

  @override
  String get scanHintUp =>
      'Алгы яктан өске якны үзегезгә таба авыштырыгыз, ул камерага карасын.';

  @override
  String get scanHintDown =>
      'Алгы яктан аскы якны үзегезгә таба авыштырыгыз, ул камерага карасын.';

  @override
  String get scanAlignHint => 'Челтәрне тутырыгыз, аннары төшерегез';

  @override
  String get scanCapture => 'Якны төшерү';

  @override
  String get scanGlareTip =>
      'Ялтырау бар: кубны бераз авыштырыгыз яки өстәге яктыны каплар өчен телефонны аның өстендә тотыгыз.';

  @override
  String get scanDimTip =>
      'Бик караңгы: яктырак урынга күчегез яки фонарьны кабызыгыз.';

  @override
  String get scanTorch => 'Фонарь';

  @override
  String get scanGuideLabel =>
      'Сканерлау ярдәмчесе: сканерланган яклар төсле. Кабат сканерлар өчен сканерланган якка басыгыз.';

  @override
  String get scanTapToRescan =>
      'Кабат сканерлар өчен сканерланган якка басыгыз.';

  @override
  String get scanCameraMissing => 'Бу җайланмада камера табылмады.';

  @override
  String get scanCameraDenied =>
      'Камерага рөхсәт бирелмәде. Төсләрне барыбер кулдан кертә аласыз.';

  @override
  String get scanCameraFailed => 'Камераны кабызып булмады.';

  @override
  String get scanAllGood => 'Барлык стикерлар дөрес күренә.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стикер дөрес түгел кебек',
      one: '1 стикер дөрес түгел кебек',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Нәрсәдер туры килми';

  @override
  String scanIssueColors(int count) {
    return 'Һәр төс нәкъ $count тапкыр булырга тиеш.';
  }

  @override
  String get scanIssueCenters => 'Ике үзәкнең төсе бер үк.';

  @override
  String get scanIssuePieces =>
      'Җемелдәүче стикерларны тикшерегез: аларның төсләре туры килми.';

  @override
  String get scanIssueTwist =>
      'Җемелдәүче стикерларны тикшерегез: бер почмак борылган кебек.';

  @override
  String get scanIssueFlip =>
      'Җемелдәүче стикерларны тикшерегез: бер кырый әйләнгән кебек.';

  @override
  String get scanIssueParity =>
      'Җемелдәүче стикерларны тикшерегез: ике кисәк урыннарын алышкан кебек.';

  @override
  String get scanIssueUnavailable => 'Бу җайланмада төсләрне тикшереп булмый.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стикерны уку авыр булды: аларга бер күз салыгыз.',
      one: '1 стикерны уку авыр булды: аңа бер күз салыгыз.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Төсен үзгәртер өчен стикерга басыгыз · Палитра өчен басып торыгыз';

  @override
  String get scanRescanFace => 'Якны кабат сканерлау';

  @override
  String get scanCancelRescan => 'Төсләргә кайту';

  @override
  String get scanPaletteTitle => 'Төс сайлагыз';

  @override
  String get scanOpen3d => '3D-та ачу';

  @override
  String get scanRestart => 'Яңадан башлау';

  @override
  String get modeTimer => 'Тизлек таймеры';

  @override
  String get modeTimerDesc =>
      'Бутаулар, карап чыгу, уртача нәтиҗәләр һәм шәхси рекордлар.';

  @override
  String get modeDaily => 'Көндәлек бурыч';

  @override
  String get modeDailyDesc => 'Көн саен яңа бутау. Сериягезне өзмәгез.';

  @override
  String get modePatterns => 'Үрнәкләр китапханәсе';

  @override
  String get modePatternsDesc =>
      'Шахмат тактасы, суперфлип һәм башкалар, 3D-та.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count көнлек серия',
      one: '1 көнлек серия',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Академия';

  @override
  String academyProgress(int done, int total) {
    return '$total дәрестән $done үтелде';
  }

  @override
  String get lessonAdvanced => 'Алга киткән';

  @override
  String get lessonNext => 'Алга';

  @override
  String get lessonPrevious => 'Артка';

  @override
  String get lessonFinish => 'Дәресне тәмамлау';

  @override
  String get lessonComplete => 'Дәрес тәмам!';

  @override
  String get lessonNextLesson => 'Киләсе дәрес';

  @override
  String get lessonBackToAcademy => 'Академиягә кайту';

  @override
  String get lessonTryIt =>
      'Сезнең чират: ук күрсәткән катламны сыпырыгыз яки «Алга» төймәсенә басыгыз.';

  @override
  String get lessonLookAround => 'Кубны һәр яктан карар өчен фонны тартыгыз.';

  @override
  String holdPrompt(String top, String front) {
    return 'Кубны $top үзәк өстә, $front үзәк сезгә караган итеп тотыгыз.';
  }

  @override
  String get trackBeginner => 'Башлап җыючы 3×3: катлам-катлам';

  @override
  String get trackCfop => 'CFOP белән танышу';

  @override
  String get trackTwoByTwo => 'Башлап җибәрүчеләр өчен 2×2';

  @override
  String get trackBigCubes => 'Зур кублар: редукция һәм паритет';

  @override
  String moveSentence(String layer, String direction) {
    return '$layer $direction борыгыз';
  }

  @override
  String get moveFaceR => 'уң якны';

  @override
  String get moveFaceL => 'сул якны';

  @override
  String get moveFaceU => 'өске якны';

  @override
  String get moveFaceD => 'аскы якны';

  @override
  String get moveFaceF => 'алгы якны';

  @override
  String get moveFaceB => 'арткы якны';

  @override
  String moveLayerInner(int depth, String face) {
    return '$face санап $depth нче катламны';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth катлам тирәнлегендә)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return '$face санап $near–$far катламнарны';
  }

  @override
  String get moveLayerMiddle => 'урта катламны';

  @override
  String get moveDirUp => 'өскә';

  @override
  String get moveDirDown => 'аска';

  @override
  String get moveDirLeft => 'сулга';

  @override
  String get moveDirRight => 'уңга';

  @override
  String get moveDirClockwise => 'сәгать угы уңаена';

  @override
  String get moveDirCounter => 'сәгать угына каршы';

  @override
  String get moveDirBackClockwise => 'арттан караганда сәгать угы уңаена';

  @override
  String get moveDirBackCounter => 'арттан караганда сәгать угына каршы';

  @override
  String get moveDirHalf => 'ярты әйләнешкә (ике тапкыр)';

  @override
  String get moveRotateX => 'Бөтен кубны авыштырыгыз: алгы як өскә күчә';

  @override
  String get moveRotateXPrime => 'Бөтен кубны авыштырыгыз: алгы як аска күчә';

  @override
  String get moveRotateX2 =>
      'Бөтен кубны әйләндереп куегыз: алгы як артка күчә';

  @override
  String get moveRotateY => 'Бөтен кубны борыгыз: алгы як сулга күчә';

  @override
  String get moveRotateYPrime => 'Бөтен кубны борыгыз: алгы як уңга күчә';

  @override
  String get moveRotateY2 =>
      'Бөтен кубны ярты әйләнешкә борыгыз: арткы як алга килә';

  @override
  String get moveRotateZ =>
      'Бөтен кубны сәгать угы уңаена тәгәрәтегез: өске як уңга күчә';

  @override
  String get moveRotateZPrime =>
      'Бөтен кубны сәгать угына каршы тәгәрәтегез: өске як сулга күчә';

  @override
  String get moveRotateZ2 =>
      'Бөтен кубны башы белән аска тәгәрәтегез: өске як аска күчә';

  @override
  String get phaseReductionCenters => 'Үзәкләр';

  @override
  String get phaseReductionEdges => 'Кырларны парлау';

  @override
  String get phaseReductionEdgeParity => 'Кыр паритеты';

  @override
  String get phaseReductionOllParity => 'OLL паритеты';

  @override
  String get phaseReductionPllParity => 'PLL паритеты';

  @override
  String get explainReductionCenterBlock =>
      'Берничә үзәк кисәген берьюлы урынына кайтара торган кисем борылышлары.';

  @override
  String explainReductionCenterCycle(String piece) {
    return '$piece үзәк кисәген әзер үзәкләргә тимәүче 3-цикл белән үз ягына китерегез.';
  }

  @override
  String get explainReductionParityCenters =>
      'Паритет кисеме күчергән үзәкләрне яңадан төзегез.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return '$piece кыр кисәкләрен 3-цикл белән кушыгыз; үзәкләр җыелган килеш кала.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Соңгы кырларны 3-цикллар белән генә парлап булмый (кыр паритеты). Бер эчке кисем борылышы моны төзәтә.';

  @override
  String get explainReductionOllParity =>
      'OLL паритеты: бер кыр әйләнгән, 3×3-та мондый хәл булмый. Бу алгоритм аны кире әйләндерә.';

  @override
  String get explainReductionPllParity =>
      'PLL паритеты: ике кыр алышынган, 3×3-та бу мөмкин түгел. Бу алгоритм аларны кире алмаштыра.';

  @override
  String get patternsTitle => 'Үрнәкләр китапханәсе';

  @override
  String get patternsHint =>
      'Карар өчен үрнәккә басыгыз, аннары үз кубыгызда кабатлагыз.';

  @override
  String get patternCheckerboard => 'Шахмат тактасы';

  @override
  String get patternCubeInCube => 'Куб эчендә куб';

  @override
  String get patternSuperflip => 'Суперфлип';

  @override
  String get patternDots => 'Нокталар';

  @override
  String get patternCross => 'Хач';

  @override
  String get patternPython => 'Питон';

  @override
  String get phasePattern => 'Үрнәкне ясау';

  @override
  String get explainPatternStep =>
      'Һәр хәрәкәтне үз кубыгызда кабатлагыз. Гадәти хәлгә кайтару өчен «Җыю» басыгыз.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Тизлек таймеры';

  @override
  String get timerHoldToStart => 'Басып торыгыз, аннары җибәреп башлагыз';

  @override
  String get timerReleaseToStart => 'Башлар өчен җибәрегез';

  @override
  String get timerTapToStop => 'Туктатыр өчен теләсә кайда басыгыз';

  @override
  String get timerInspectionToggle => '15 с карап чыгу';

  @override
  String get timerLoadingScramble => 'Бутау ясала…';

  @override
  String get timerPb => 'Рекорд';

  @override
  String get timerSolves => 'Җыюлар';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Бетерү';

  @override
  String get timerHistory => 'Тарих';

  @override
  String get timerNoSolves => 'Әлегә җыюлар юк. Кубны бутагыз да башлагыз!';

  @override
  String get timerNewPb => 'Яңа шәхси рекорд!';

  @override
  String get timerClearHistory => 'Тарихны чистарту';

  @override
  String get timerScrambleHint =>
      'Акны өстә, яшелне алда тотыгыз, аннары бутагыз:';

  @override
  String get dailyTitle => 'Көндәлек бурыч';

  @override
  String dailyFor(String date) {
    return '$date бурычы';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Иң яхшы серия: $count';
  }

  @override
  String get dailyDone => 'Бүгенгә җитте! Иртәгә килегез.';

  @override
  String get dailyNotDone => 'Сериягезне саклар өчен бүгенге бутауны җыегыз.';

  @override
  String get dailySolveVirtual => '3D кубта җыю';

  @override
  String get dailyTimeIt => 'Үз кубыгызда вакытны үлчәү';

  @override
  String get dailyHint => 'Ишарә';

  @override
  String dailyHintText(String moves) {
    return 'Ак хачтан башлагыз: $moves';
  }

  @override
  String get dailyHintFailed => 'Хәзерге вакытта ишарә юк.';

  @override
  String get lessonBasics => 'Куб белән танышу';

  @override
  String get lessonBasicsDesc => 'Кисәкләр, яклар һәм хәрәкәт исемнәре.';

  @override
  String get stepBasicsPieces => 'Кисәкләрнең өч төре';

  @override
  String get stepBasicsPiecesBody =>
      'Үзәкләр беркайчан да күчми һәм һәр якка аның төсен бирә. Кырларда ике төс, почмакларда өч төс. Җыю — һәр кырны һәм почмакны туры килгән үзәкләр янына күчерү.';

  @override
  String get stepBasicsFaces => 'Якларның алты хәрефе';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F һәм B — уң, сул, өске, аскы, алгы һәм арткы яклар. Ялгыз хәреф сәгать угы уңаена чирек борылышны аңлата, әйтерсең сез шул якка туп-туры карыйсыз.';

  @override
  String get stepBasicsPrime => 'Прайм һәм икеле борылышлар';

  @override
  String get stepBasicsPrimeBody =>
      'Апостроф (R\') икенче якка, сәгать угына каршы бора. 2 (U2) — ярты борылыш: ике чирек борылыш.';

  @override
  String get stepCrossGoal => 'Максат';

  @override
  String get stepCrossGoalBody =>
      'Сарыны өстә, яшелне үзегезгә таба тотыгыз. Башта дүрт ак кырны агы өскә карап, сары үзәк тирәсенә чәчәк яфраклары кебек җыегыз. Аннары һәрберсен ак үзәккә төшерегез, ян төсе янәшә үзәккә туры килсен.';

  @override
  String get stepCrossTop => 'Өстәге кыр';

  @override
  String get stepCrossTopBody =>
      'Өстә агы өскә караган ак кыр — ромашканың чәчәк яфрагы. Аның ян төсе бертөсле үзәк өстенә туры килгәнче өске катламны борыгыз, аннары шул якны ике тапкыр (180°) борып, аны ак үзәккә төшерегез.';

  @override
  String get stepCrossMiddle => 'Уртадагы кыр';

  @override
  String get stepCrossMiddleBody =>
      'Урта катламда кысылган кыр башта өскә чыга: аның ягын өскә, өсне читкә, якны кире борыгыз, куелган кисәкләр урыныннан күчмәсен. Хәзер ул өстәге яфрак: тигезләп, якны ике тапкыр борыгыз.';

  @override
  String get stepCornersInsert => 'Урыны өстендә';

  @override
  String get stepCornersInsertBody =>
      'Ак почмак ян төсләренә туры килгән ике үзәк арасындагы урыны өстенә килгәнче өске катламны борыгыз. Монда бер өске борылыш һәм R U\' R\' җитә: U почмакны урын өстенә китерә, R U\' R\' аны агы аска карап кертә.';

  @override
  String get stepCornersRepeat => 'Ак өскә карый';

  @override
  String get stepCornersRepeatBody =>
      'Урынны алгы-уңда тотып, ак аска караганчы R U R\' U\' кабатлагыз: ак уңга караса 1 тапкыр, өскә — 3, сезгә — 5 тапкыр. Бу арада өс буталган кебек күренә; ул үзе җайга килә.';

  @override
  String get stepMiddleRight => 'Кыр уңга';

  @override
  String get stepMiddleRightBody =>
      'Сарысы булмаган өске кырны табыгыз. Аның алгы төсе каршыдагы үзәккә туры килгәнче өсне борыгыз. Өске төсе уң үзәк белән бер булса, уңга җибәрегез: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Кыр сулга';

  @override
  String get stepMiddleLeftBody =>
      'Өске төсе сул үзәк белән бер булса, көзгедәгесен кулланыгыз: U\' L\' U L U F U\' F\'. Ак катлам һәр тапкыр бөтенләй кайта.';

  @override
  String get stepYellowCross => 'Бер алгоритм';

  @override
  String get stepYellowCrossBody =>
      'Өстәге сары кырларга гына карагыз. L ны арткы-сулда, сызыкны сулдан уңга тотып, F R U R\' U\' F\' эшләгез. Сызыкка 1 тапкыр, L га 2, ноктага 3 тапкырга кадәр кирәк.';

  @override
  String get stepYellowEdges => 'Кырларны тигезләү';

  @override
  String get stepYellowEdgesBody =>
      'Ике кыр үз үзәкләренә туры килгәнче өсне борыгыз. Берсе артта, берсе уңда булганда, R U R\' U R U2 R\' U алгы һәм сул кырларны алыштыра.';

  @override
  String get stepPlaceCorners => 'Бер тапкыр әйләндерү';

  @override
  String get stepPlaceCornersBody =>
      'Почмакның төсләре тирәдәге өч үзәккә туры килсә, ул борылган булса да урынында. Андый почмакны алгы-уңда тотыгыз: U R U\' L\' U R\' U\' L калган өчесен әйләндерә. Дүртесе дә урынга килгәнче кабатлагыз.';

  @override
  String get stepTwistCorners => 'Ике почмак борылган';

  @override
  String get stepTwistCornersBody =>
      'Җыелмаган почмак алгы-уңда булганда, сары өскә килгәнче R\' D\' R D ны парлап кабатлагыз, аннары киләсен китерү өчен өсне генә борыгыз. Соңгы почмакка кадәр ас бозык күренә: дәвам итегез.';

  @override
  String get lessonCfopIntro => 'CFOP нәрсә ул?';

  @override
  String get lessonCfopIntroDesc => 'Cross, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Дүрт этап';

  @override
  String get stepCfopOverviewBody =>
      'Спидкуберлар хачны җыя, аннары беренче катламның һәр почмагын үзенең урта кыры белән парлый (F2L), соңгы катламны юнәлтә (OLL) һәм ахырда урыннарына куя (PLL).';

  @override
  String get stepCfopCross => 'Өч хәрәкәтле хачны планлаштыру';

  @override
  String get stepCfopCrossTwo => 'Ике хәрәкәтле хачны планлаштыру';

  @override
  String get stepCfopCrossBody =>
      'CFOP та хач карап чыгу вакытында ук планлаштырыла һәм якынча сигез хәрәкәттә аста җыела.';

  @override
  String get lessonF2l => 'F2L нигезләре';

  @override
  String get lessonF2lDesc => 'Почмакны үз кыры белән парлагыз.';

  @override
  String get stepF2lRight => 'Парны кую';

  @override
  String get stepF2lRightBody =>
      'Почмак һәм аның кыры өстә янәшә торганда, аларны урыннары өстенә китереп бергә куегыз.';

  @override
  String get stepF2lLeft => 'Сул кул пары';

  @override
  String get stepF2lLeftBody =>
      'Икенче яктагы шундый ук хәл — көзге чагылыш, U\' L\' U L. Кубны борып (y), уңайлырак кулны куллана аласыз.';

  @override
  String get lessonOll => 'Ике карашлы OLL';

  @override
  String get lessonOllDesc => 'Өске якны сары итегез.';

  @override
  String get stepOllSune => 'Өстә бер сары почмак';

  @override
  String get stepOllSuneBody =>
      'Алгы-сул якта бер сары почмак өскә караганда, Sune (R U R\' U R U2 R\') калган өчесен юнәлтә. Башка күпчелек хәлләрдә Sune һәм аның көзге чагылышы кулланыла.';

  @override
  String get lessonPll => 'Ике карашлы PLL';

  @override
  String get lessonPllDesc => 'Кубны тәмамлагыз.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm ике почмакны һәм ике кырны алмаштыра. Почмакларны урнаштыру өчен кулланыгыз: алмашырга тиешле ике почмакны уңда тотыгыз.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Почмаклар әзер булгач, U-perm өч кырны әйләндерә. Әзер якны артта тотыгыз.';

  @override
  String get lessonTwoFirst => 'Ак якны җыегыз';

  @override
  String get lessonTwoFirstDesc => 'Туры килгән почмаклардан бер як җыегыз.';

  @override
  String get stepTwoIntro => 'Почмаклар гына';

  @override
  String get stepTwoIntroBody =>
      '2×2 — сигез почмак кына: кырлар да, үзәкләр дә юк. Күрше ян төсләр туры килерлек итеп ак катламны аста җыегыз, аннары бер юл белән тәмамлагыз: сары өс өчен Sune, аннары T-perm яки Y-perm.';

  @override
  String get lessonTwoOll => 'Өскене сары итегез';

  @override
  String get lessonTwoOllDesc =>
      'Әйләндерегез, аннары өске як тулысынча сары булганчы бер күңелле хәрәкәт.';

  @override
  String get lessonTwoPbl => 'Соңгы почмакларны алмаштырыгыз';

  @override
  String get lessonTwoPblDesc => 'Бер алмаштыру хәрәкәте бөтен кубны тәмамлый.';

  @override
  String get stepTwoAdjacent => 'Янәшә алмашу';

  @override
  String get stepTwoAdjacentBody =>
      'Фаралар — бер яктагы ике бертөсле өске стикер. Фаралар сулга килгәнче өсне борыгыз, шунда алыштырыла торган ике почмак уңда булыр, аннары T-perm эшләгез.';

  @override
  String get stepTwoDiagonal => 'Диагональ алмашу';

  @override
  String get stepTwoDiagonalBody =>
      'Бер якта да фаралар булмаса, ике диагональ почмак алышынырга тиеш: теләсә кайсы яктан Y-perm эшләгез, аннары барысын тигезләү өчен өсне борыгыз.';

  @override
  String get lessonBigIntro => 'Зур куб кисәкләре';

  @override
  String get lessonBigIntroDesc => 'Үзәкләр, канатлар һәм кисемнәр.';

  @override
  String get stepBigPieces => 'Даими үзәкләр юк';

  @override
  String get stepBigPiecesBody =>
      '4×4 тә һәр якта күчә торган дүрт үзәк кисәге бар, ә һәр кыр — ике канат. Күчми торган үзәк юк, шуңа почмак буенча төсләр тәртибен тикшерегез: ак сарыга, зәңгәр яшелгә, кызыл кызгылт сарыга каршы.';

  @override
  String get stepBigSlices => 'Киң һәм эчке борылышлар';

  @override
  String get stepSlicesInner => 'Ике якта эчке борылышлар';

  @override
  String get stepBigSlicesBody =>
      'Rw ике уң катламны бергә бора. 2R уңнан икенче катламны гына бора. Бу борылышлар үзәкләрне һәм канатларны күчерә.';

  @override
  String get lessonBigCenters => 'Үзәкләр';

  @override
  String get lessonBigCentersDesc => 'Үзәк кисәкләрен төркемләгез.';

  @override
  String get stepBigCenterCycle => 'Үзәк 3-циклы';

  @override
  String get stepBigCenterCycleBody =>
      'Бу коммутатор нәкъ өч үзәк кисәген күчерә һәм калганына кагылмый, шуңа әзер үзәкләр әзер кала. Адашкан бер кисәк таякчыкка кушылмаса, шуны кулланыгыз.';

  @override
  String get lessonBigEdges => 'Кырларны парлау';

  @override
  String get lessonBigEdgesDesc => 'Канатларны тулы кырларга кушыгыз.';

  @override
  String get lessonBigSolve => '4×4’не 3×3 кебек җыю';

  @override
  String get lessonBigSolveDesc => '3×3 кебек катлам-катлам тәмамлагыз.';

  @override
  String get introGoalBigSolve =>
      'Әзерләнгән 4×4’не 3×3 кебек, катлам-катлам, тышкы борылышлар белән генә җыегыз.';

  @override
  String get introHowBigSolve =>
      'Моннан соң тышкы борылышлар гына, югыйсә парлы кырлар аерыла.\nАк тәре һәм почмаклар, урта катлам, аннары сары катлам.\nАхырда бер әйләнгән кыр яки урыны алышынган ике кисәкме? Бу паритет: киләсе дәрес аны төзәтә.';

  @override
  String get introHoldBigSolve =>
      'Беренче катламның төсе аста, нәкъ 3×3 тагы кебек; куела торган почмак алгы-уңда.';

  @override
  String get introWhyBigSolve =>
      'Эчке борылышлар үзәкләрне һәм кырларны яңадан аерыр иде; тышкылары һәр блокны 3×3 тагы бер кисәк итеп кабул итә.';

  @override
  String get stepBigAsThree => 'Хәзер бу 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Үзәкләр һәм кырлар әзер булгач, 4×4 зур 3×3 кебек эшли. Тышкы борылышлар гына, катлам-катлам: ак тәре һәм почмаклар, урта катлам, аннары сары катлам. 4×4’тә хәрәкәтсез үзәк юк: сез җыйган 2×2 үзәк блоклары һәр якның төсен күрсәтә.';

  @override
  String get stepBigEdgePair => 'Парлау һәм кайтару';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' ике туры килгән канатны тигезли, R U R\' F R\' F\' R парсыз кырны кертә, ә Uw үзәкләрне кайтара. Ачкан катламны һәрвакыт ябыгыз.';

  @override
  String get lessonBigParity => 'Паритет';

  @override
  String get lessonBigParityDesc => 'Җөп кубларда OLL һәм PLL паритеты.';

  @override
  String get stepBigOllParity => 'OLL паритеты';

  @override
  String get stepBigOllParityBody =>
      'Бер генә әйләнгән кыр 3×3 тә була алмый: бу — OLL паритеты, хата түгел. Аны өске катламның алдында тотып, озын алгоритмны эшләгез. Ул өстәге сул һәм уң кырларны һәм ике почмакны да алыштыра; соңгы 3×3 адымнары аларны төзәтә.';

  @override
  String get stepBigPllParity => 'PLL паритеты';

  @override
  String get stepBigPllParityBody =>
      'Иң ахырда ике кыр алышынган һәм бер 3×3 алгоритмы да туры килми? Бу — PLL паритеты. Аларны өске катламның алдында һәм артында тотыгыз: 2R2 U2 2R2 Uw2 2R2 2U2 аларны алыштыра.';

  @override
  String get introGoalHeading => 'Максат нинди?';

  @override
  String get introHowHeading => 'Ничек эшлибез?';

  @override
  String get introHoldHeading => 'Ничек тотарга';

  @override
  String get introWhyHeading => 'Ни өчен эшли';

  @override
  String get introStart => 'Аңладым, адымлап башлыйк';

  @override
  String get introDontShowAgain => 'Автомат рәвештә башка күрсәтмәскә';

  @override
  String get introShowGoal => 'Максатны күрсәтү';

  @override
  String get introStateStart => 'Башлангыч';

  @override
  String get introStateGoal => 'Максат';

  @override
  String get introPlayMorph => 'Башлангычтан максатка кадәр уйнату';

  @override
  String get introGoalBasics =>
      'Кубны укырга өйрәнегез: аның кисәкләрен, алты ягын һәм хәрәкәт хәрефләре аларны ничек боруын.';

  @override
  String get introGoalCross =>
      'Аста ак хач ясагыз, анда һәр ак кыр янәшәдәге үзәк төсенә дә туры килсен.';

  @override
  String get introGoalCorners =>
      'Дүрт ак почмакны куеп, бөтен беренче катламны тәмамлагыз: ак як һәм туры килгән ян төсләр.';

  @override
  String get introGoalMiddle =>
      'Урта катламның дүрт кырын куегыз, беренче ике катлам җыелсын.';

  @override
  String get introGoalYellowCross =>
      'Өстә сары кушу билгесе ясагыз; ян төсләре әлегә туры килмәсә дә ярый.';

  @override
  String get introGoalYellowEdges =>
      'Сары хачның һәр кырын үз ягындагы үзәк төсе белән тигезләгез.';

  @override
  String get introGoalYellowCorners =>
      'Һәр сары почмакны үз урынына күчерегез, әле борылган булса да.';

  @override
  String get introGoalTwistCorners =>
      'Сары почмакларны дөрес якка борыгыз, бөтен куб җыелсын.';

  @override
  String get introGoalCfopIntro =>
      'Спидкубинг планын карагыз: хач, беренче ике катлам, аннары ике карашта соңгы катлам.';

  @override
  String get introGoalF2l =>
      'Һәр ак почмакны үз урта кыры белән бергә куеп, ике катламны берьюлы тәмамлагыз.';

  @override
  String get introGoalOll =>
      'Бер яки ике алгоритм белән бөтен өске якны сары итегез.';

  @override
  String get introGoalPll =>
      'Кубны тәмамлар өчен соңгы катлам кисәкләрен урыннарына күчерегез.';

  @override
  String get introGoalTwoFirst => '2×2 та бер тулы ак катлам җыегыз.';

  @override
  String get introGoalTwoOll => '2×2 нең өске ягын тулысынча сары итегез.';

  @override
  String get introGoalTwoPbl =>
      'Бер T-perm яки Y-perm белән соңгы почмакларны урынга кайтарыгыз, аннары өске катламны тигезләп, 2×2 не җыегыз.';

  @override
  String get introGoalBigIntro =>
      '4×4 белән танышыгыз: үзәкләр, кыр парлары һәм почмаклар, шулай ук аларны бора торган хәрәкәтләр.';

  @override
  String get introGoalBigCenters =>
      'Һәр якның үзәк кисәкләрен бер төсле бөтен блокка җыегыз.';

  @override
  String get introGoalBigEdges =>
      'Туры килгән кыр кисәкләрен парлагыз, һәр кыр 3×3 нең бер кыры кебек күренсен.';

  @override
  String get introGoalBigParity =>
      '3×3 тә беркайчан да булмый торган ике 4×4 очрагын төзәтегез: бер әйләнгән кыр (OLL паритеты) яки урыннары алышынган ике кыр (PLL паритеты).';

  @override
  String get introHowBasics =>
      'Үзәкләр беркайчан да күчми, шуңа күрә алар һәр якның төсен күрсәтә.\nҺәр хәреф бер якны сәгать угы уңаена чирек борылышка бора.\nАпостроф (\') аны кире бора; 2 ике тапкыр бора.';

  @override
  String get introHoldBasics =>
      'Теләгәнчә: үзәкләр күчми, шуңа күрә төсләр кайсы як кайсы икәнен һәрвакыт әйтә.';

  @override
  String get introWhyBasics =>
      'Һәр алгоритм — шушы хәрефләр рәте генә, шуңа күрә аларны уку — беренче күнекмә.';

  @override
  String get introHowCross =>
      'Һәр ак кырны агы өскә карап, сары үзәк тирәсенә чәчәк яфраклары кебек өскә күтәрегез.\nӨске катламны чәчәк яфрагының ян төсе үз үзәге өстенә килгәнче борыгыз.\nШул якны ике тапкыр борып, аны төшерегез; дүртесе белән дә шулай.';

  @override
  String get introHoldCross =>
      'Бөтен адым дәвамында сары үзәк өстә, ак үзәк аста. Чәчәк яфрагын тигезләү өчен кубикны түгел, өске катламны борыгыз.';

  @override
  String get introWhyCross =>
      'Ак өскә караганда, алгы якны ике тапкыр бору кырны ак үзәккә, агы аска һәм ян төсе инде туры килгән хәлдә, төшерә.';

  @override
  String get introHowCorners =>
      'Ак почмак алгы-уңдагы буш урыны өстенә килгәнче өске катламны борыгыз.\nR U R\' U\' кабатлагыз: ак уңга караса 1 тапкыр, өскә — 3, сезгә — 5 тапкыр.\nКалган өч почмак белән дә шулай эшләгез.';

  @override
  String get introHoldCorners =>
      'Ак аста, сары өстә. Почмак алгы-уңда, үз урыны өстендә генә.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' урынны күтәреп кире куя: һәр әйләнеш почмакны бераз бора, ак аска караганчы, ә хач беркайчан да бозылмый.';

  @override
  String get introHowMiddle =>
      'Сарысы булмаган өске кырны табып, алгы төсен астагы үзәк белән туры китерегез.\nАның өске төсе кая барасын әйтә: уңга яки сулга.\n8 хәрәкәтле алгоритм белән куегыз; ак катлам һәр тапкыр кире кайта.';

  @override
  String get introHoldMiddle =>
      'Ак аста, сары өстә. Кыр алда, аның алгы төсе астагы үзәк белән бер.';

  @override
  String get introWhyMiddle =>
      'Алгоритм урынны читкә ала, кырны кертә һәм ак катламны кайтара. Сарылы кыр өскә карый, уртага беркайчан да түгел.';

  @override
  String get introHowYellowCross =>
      'Өстәге сары кырларга гына карагыз: нокта, L яки сызык.\nL ны арткы-сулда, сызыкны сулдан уңга тотып, F R U R\' U\' F\' эшләгез.\nСызыкка 1 тапкыр, L га 2, ноктага 3 тапкырга кадәр кирәк.';

  @override
  String get introHoldYellowCross =>
      'Ак аста, сары өстә. L арткы-сулда, сызык сулдан уңга; нокта ничек кирәк.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' беренче ике катламга кагылмыйча, һәр тапкыр ике өске кырны әйләндерә.';

  @override
  String get introHowYellowEdges =>
      'Ике кыр үз үзәкләренә туры килгәнче өске катламны борыгыз.\nАларны артта һәм уңда тотып, R U R\' U R U2 R\' U эшләгез.\nТуры килгән кырлар каршы-каршы торса, башта теләсә кайсы яктан бер тапкыр эшләгез.';

  @override
  String get introHoldYellowEdges =>
      'Сары өстә. Туры килгән бер кыр артта, икенчесе уңда.';

  @override
  String get introWhyYellowEdges =>
      'Бу алгоритм өске кисәкләрне генә күчерә, шуңа беренче ике катлам һәрвакыт кайта.';

  @override
  String get introHowYellowCorners =>
      'Почмакның төсләре тирәдәге өч үзәккә туры килсә, ул борылган булса да урынында.\nАндый почмакны алгы-уңда тотыгыз.\nU R U\' L\' U R\' U\' L калган өчесен әйләндерә; барысы да урнашканчы кабатлагыз.';

  @override
  String get introHoldYellowCorners =>
      'Сары өстә. Урынында булган почмак алгы-уңда; булмаса, теләсә кайсы почмак.';

  @override
  String get introWhyYellowCorners =>
      'Ул өч почмакны түгәрәк буенча әйләндерә, алгы-уңдагысын калдыра, шуңа һәр кабатлау урынга күбрәк почмак китерә.';

  @override
  String get introHowTwistCorners =>
      'Җыелмаган почмакны алгы-уңда тотыгыз.\nСарысы өскә караганчы R\' D\' R D ны парлап кабатлагыз.\nКиләсе өчен өске катламны гына борыгыз; аскы өлеш соңгы почмак белән кайта.';

  @override
  String get introHoldTwistCorners =>
      'Сары өстә, борыла торган почмак алгы-уңда. Почмаклар арасында өске катламны гына борыгыз, бөтен кубикны беркайчан да түгел.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D почмакны бора һәм асны бута, ләкин барлык почмаклар борылгач, ас кире кайта. Уртада туктасагыз, ул бозык кала.';

  @override
  String get introHowCfopIntro =>
      'Хач: дүрт кыр, карап чыгу вакытында планлаштырыла.\nF2L: һәр почмак үз кыры белән бергә куела.\nOLL өскене сары итә, аннары PLL кисәкләрне урыннарына кайтара.';

  @override
  String get introHoldCfopIntro =>
      'Спидкуберлар хачны аста ясый, шуңа күрә борганда киләсе кисәкләрне алдан күрәләр.';

  @override
  String get introWhyCfopIntro =>
      'Почмакны үз кыры белән бергә җыю күп хәрәкәтне саклый, ә очракларны тану сынап карауны алыштыра.';

  @override
  String get introHowF2l =>
      'Өске катламда почмакны һәм аңа туры килгән кырны табыгыз.\nАларны урыннары өстендә парлагыз.\nПарны өч-дүрт хәрәкәттә төшерегез.';

  @override
  String get introHoldF2l =>
      'Хач аста. Парның урыны алгы-уңда, көзге очракта алгы-сулда.';

  @override
  String get introWhyF2l =>
      'Парлы почмак белән кыр бергә керә, шуңа берәмләп түгел, ике катлам бергә үсә.';

  @override
  String get introHowOll =>
      'Башта F R U R\' U\' F\' белән сары хач.\nАннары почмакларны юнәлтегез, мәсәлән Sune белән.\nХәлне күргән сары төс буенча танычыгыз.';

  @override
  String get introHoldOll =>
      'Сары өстә. Sune өчен сарысы өскә караган бердәнбер почмак алгы-сулда тора.';

  @override
  String get introWhyOll =>
      'Соңгы катламны башта юнәлеш, аннары урын итеп бүлү алгоритмнарны аз калдыра.';

  @override
  String get introHowPll =>
      'Өске як инде тулысынча сары.\nT-perm почмакларны алмаштыра; U-perm өч кырны әйләндерә.\nАлгоритмны сайлар өчен ян төсләрне укыгыз.';

  @override
  String get introHoldPll =>
      'Сары өстә. T-perm: фаралар сулда. U-perm: әзер як артта.';

  @override
  String get introWhyPll =>
      'Өс бөтенләй сары булгач, кисәкләрнең урыннары гына дөрес түгел, һәм берничә алыштыру кубикны тәмамлый.';

  @override
  String get introHowTwoFirst =>
      'Агы аска караган бер ак почмакны таяныч итеп сайлагыз.\nҺәр киләсе почмакны алгы-уңдагы урыны өстенә китерегез.\nЯн төсләре туры килеп утырганчы R U R\' U\' кабатлагыз.';

  @override
  String get introHoldTwoFirst =>
      'Ак аста. Буш урын алгы-уңда, аның почмагы өске катламда туп-туры өстендә.';

  @override
  String get introWhyTwoFirst =>
      '2×2 нең үзәкләре юк: беренче куелган почмак күршеләренең төсләрен билгели, шуңа ак кына түгел, ян төсләр дә мөһим.';

  @override
  String get introHowTwoOll =>
      'Сарысы өскә караган почмакларны санагыз.\nБерсе булса, аны алгы-сулга куеп, Sune эшләгез: R U R\' U R U2 R\'.\nЯңадан санап кабатлагыз; Sune иң күбе өч тапкыр.';

  @override
  String get introHoldTwoOll =>
      'Ак аста, сары өстә. Һәр Sune алдыннан сарысы өскә караган почмак алгы-сулда.';

  @override
  String get introWhyTwoOll =>
      'Sune ак катламны бозмыйча өске почмакларны бора; яңадан санау киләсе тапкыр ничек тотарга икәнен әйтә.';

  @override
  String get introHowTwoPbl =>
      'Фаралар эзләгез: бер яктагы ике бертөсле өске стикер.\nБер якта фаралар: сулга куеп, T-perm эшләгез.\nФаралар юк: теләсә кайсы яктан Y-perm, аннары өсне тигезләгез.';

  @override
  String get introHoldTwoPbl =>
      'Ак аста, сары өстә. T-perm: фаралар сулда. Y-perm: теләсә кайсы як сезгә таба.';

  @override
  String get introWhyTwoPbl =>
      'Өс сары булгач, почмакларның урыннары гына дөрес түгел: T-perm ике күршене, Y-perm ике диагональне алыштыра.';

  @override
  String get introHowBigIntro =>
      'Бер үзәк тә даими түгел: һәр як төсен дүрт үзәк кисәге тәшкил итә.\nRw кебек киң хәрәкәтләр ике катламны берьюлы бора.\n2R кебек эчке хәрәкәтләр бер эчке кисемне генә бора.';

  @override
  String get introHoldBigIntro =>
      'Башта теләгәнчә: 4×4 тә күчми торган үзәк юк, һәр төснең урынын үзегез сайлыйсыз.';

  @override
  String get introWhyBigIntro =>
      'Редукция үзәкләрне һәм кыр кисәкләрен берләштерә, шуңа зур кубик 3×3 кебек җыела.';

  @override
  String get introHowBigCenters =>
      'Башта почмак буенча төсләр тәртибен тикшерегез.\nИке каршы үзәкне, аннары калган дүртесен җыегыз.\nЭчке катламнар үзәк кисәкләрен күчерә; ачкан катламны һәрвакыт кире кайтарыгыз.';

  @override
  String get introHoldBigCenters =>
      'Җыела торган як алда, әзер үзәкләр сулда һәм уңда, комачауламасын.';

  @override
  String get introWhyBigCenters =>
      'Катлам үзәкләрне күчерә, ә кире бору әзерләрен кайтара, шуңа максат итеп алынган кисәк кенә үзгәрә.';

  @override
  String get introHowBigEdges =>
      'Ике төсе бер үк булган ике канатны табыгыз.\nАларны алда тезеп, Uw\' белән тоташтырыгыз.\nПарсыз кырны кертегез, аннары Uw үзәкләрне кайтара.';

  @override
  String get introHoldBigEdges =>
      'Парлана торган кыр алгы катламнарда; әзер кырлар өстә һәм аста куелган.';

  @override
  String get introWhyBigEdges =>
      'Uw\' ике канат очрашсын өчен үзәкләрне читкә ала; Uw аларны кайтара, хезмәтегез саклана.';

  @override
  String get introHowBigParity =>
      'Тыгылганчы 4×4 не 3×3 кебек җыегыз.\nБер әйләнгән кыр: озын OLL паритеты алгоритмы.\nИке алышынган кыр: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'Соңгы катлам өстә. OLL паритеты: әйләнгән кыр алда. PLL паритеты: алышынган кырлар алда һәм артта.';

  @override
  String get introWhyBigParity =>
      'Канатлар 3×3 тә булмаган хәлләргә эләгә ала; бу алгоритмнар эчке катламнарны борып, нәкъ шуны кире кайтара.';

  @override
  String get dirFaceR => 'Уң як';

  @override
  String get dirFaceL => 'Сул як';

  @override
  String get dirFaceU => 'Өске рәт';

  @override
  String get dirFaceD => 'Аскы рәт';

  @override
  String get dirFaceF => 'Алгы як';

  @override
  String get dirFaceB => 'Арткы як';

  @override
  String get dirMiddle => 'Урта кисем';

  @override
  String get dirWholeCube => 'Бөтен куб';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, $depth катлам';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, $depth катлам тирәнлегендә';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, $near–$far катламнар';
  }

  @override
  String get dirUp => 'Өскә';

  @override
  String get dirDown => 'Аска';

  @override
  String get dirLeft => 'Сулга';

  @override
  String get dirRight => 'Уңга';

  @override
  String get dirClockwise => 'Сәгать угы уңаена';

  @override
  String get dirCounter => 'Сәгать угына каршы';

  @override
  String get dirBackClockwise => 'Арттан караганда сәгать угы уңаена';

  @override
  String get dirBackCounter => 'Арттан караганда сәгать угына каршы';

  @override
  String get dirHalf => 'Икеле борылыш (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Адымлап бутау';

  @override
  String get dailyScrambleGuide => '3D бутау ярдәмчесе';

  @override
  String get dailyShowMoves => 'Хәрәкәтләрне текст белән күрсәтү';

  @override
  String get dailyHideMoves => 'Текст хәрәкәтләрне яшерү';

  @override
  String get dailyScrambleGuideTitle => 'Бутау ярдәмчесе';

  @override
  String get phaseDailyScramble => 'Бүгенге кубны бутагыз';

  @override
  String get explainDailyScramble =>
      'Җыелган кубтан башлагыз, ак өстә һәм яшел алда, һәм һәр борылышны үз чын кубыгызда кабатлагыз.';

  @override
  String get stageCenters => 'Үзәк блокларын җыю';

  @override
  String get stageEdges => 'Тышкы һәм эчке кырларны парлау';

  @override
  String get stageParity => 'Паритетны чишү';

  @override
  String get stageCrown1 => 'Беренче катлам (ак)';

  @override
  String get stageCrown2 => 'Икенче катлам';

  @override
  String get stageCrown3 => 'Өченче катлам (сары)';

  @override
  String get stageOrient => 'Кисәкләрне юнәлтү';

  @override
  String get stageFinish => 'Кубны тәмамлау';

  @override
  String get stageAsThree => '3×3 кебек җыю';

  @override
  String get stageTwoByTwo => '2×2 ны җыю';

  @override
  String stageHeader(int number, int total, String title) {
    return '$total этаптан $number нчесе: $title';
  }

  @override
  String get solveAllStagesDone => 'Барлык этаплар тәмам. Булдырдыгыз!';

  @override
  String get trackFiveByFive => '5×5 Professor\'s Cube';

  @override
  String get trackSixBySix => '6×6 куб';

  @override
  String get lessonFiveIntro => '5×5 белән танышу';

  @override
  String get lessonFiveIntroDesc =>
      'Даими урталар, үзәк баганалары, урта кырлар һәм канатлар.';

  @override
  String get introGoalFiveIntro =>
      '5×5 белән танышыгыз: даими урталар, үзәк баганалары, урта кырлар һәм канатлар.';

  @override
  String get introHowFiveIntro =>
      'Һәр якның нәкъ уртасы беркайчан да күчми.\nҺәр кыр — бер урта кисәк һәм ике канат.\nЭчке кисемнәр тышкы өлешкә тимичә кисәкләрне күчерә.';

  @override
  String get introHoldFiveIntro =>
      'Теләгәнчә: 5×5 тә һәр якның уртасы күчми, шуңа ул якның төсен күрсәтә.';

  @override
  String get introWhyFiveIntro =>
      'Күчми торган үзәкләр төсләр схемасын билгели, шуңа үзәкләрне ялгыш тәртиптә җыеп булмый.';

  @override
  String get lessonFiveCenters => '5×5 үзәкләре';

  @override
  String get lessonFiveCentersDesc => 'Һәр үзәкне өчәрле баганалардан җыегыз.';

  @override
  String get introGoalFiveCenters =>
      'Һәр якның 3×3 үзәк кисәкләре блогын бер төстә җыегыз.';

  @override
  String get introHowFiveCenters =>
      'Күчми торган урта кисәктән башлагыз: төсне ул билгели.\nӨчәрле таякчыклар ясап, эчке катлам белән кертегез.\nТаякчыкны керткән хәрәкәт әзер үзәкне дә кайтара.';

  @override
  String get introHoldFiveCenters =>
      'Җыела торган үзәк алда яки өстә; әзер үзәкләр аста, сулда яки уңда.';

  @override
  String get introWhyFiveCenters =>
      'Катлам эчкә, өсне бору, катлам кире: таякчыкны керткән катлам әзер үзәкләрне дә кайтара.';

  @override
  String get lessonFiveEdges => '5×5 кырлары';

  @override
  String get lessonFiveEdgesDesc => 'Ике канатны үз урта кырына кушыгыз.';

  @override
  String get introGoalFiveEdges =>
      'Һәр урта кырны ике канаты белән кушыгыз, 12 кыр да бер кисәк кебек күренсен.';

  @override
  String get introHowFiveEdges =>
      'Алда һәр канатны үзенең урта кыры белән туры китерегез.\nЭчке катламны борыгыз, җыелмаган кырны кертегез, кире борыгыз.\nСоңгы кырлар өчен: катлам, әйләндерү, катлам.';

  @override
  String get introHoldFiveEdges =>
      'Җыела торган кыр алда; әзер кырлар өске һәм аскы катламнарда саклана.';

  @override
  String get introWhyFiveEdges =>
      'Эчке катламны ачып ябу канатларны тоташтыра, ә үзәкләр һәм сакланган кырлар кайта.';

  @override
  String get lessonFiveSolve => '5×5 ны 3×3 кебек җыю';

  @override
  String get lessonFiveSolveDesc => '3×3 кебек катлам-катлам тәмамлагыз.';

  @override
  String get introGoalFiveSolve =>
      'Редукцияләнгән 5×5 не 3×3 кебек, тышкы борылышлар белән генә, катлам-катлам җыегыз.';

  @override
  String get introHowFiveSolve =>
      'Моннан соң тышкы борылышлар гына, югыйсә парлы кырлар аерылыр.\nАк хач һәм почмаклар, урта катлам, аннары сары катлам.\nКүчми торган үзәкләр һәр якның төсен күрсәтә.';

  @override
  String get introHoldFiveSolve =>
      'Беренче катламның төсе аста, нәкъ 3×3 тагы кебек; куела торган почмак алгы-уңда.';

  @override
  String get introWhyFiveSolve =>
      'Эчке борылышлар үзәкләрне һәм кырларны яңадан аерыр; тышкылары һәр блокны 3×3 нең бер кисәге итеп йөртә.';

  @override
  String get lessonFiveParity => '5×5 кыр паритеты';

  @override
  String get lessonFiveParityDesc => 'Канатлары алышынган кырны төзәтегез.';

  @override
  String get introGoalFiveParity =>
      'Ике тышкы канаты алышынган бер кырны төзәтегез: бу 5×5 нең бердәнбер паритеты.';

  @override
  String get introHowFiveParity =>
      'Ул әйләнгән кебек күренгән соңгы кыр булып чыга.\nЭчке катламнар белән озын төзәтүне бер тапкыр эшләгез.\n5×5 тә PLL паритеты юк.';

  @override
  String get introHoldFiveParity =>
      'Соңгы катлам өстә, канатлары алышынган кыр өске катламның алдында.';

  @override
  String get introWhyFiveParity =>
      '5×5 тә бер кырның ике тышкы канаты гына алышына ала, шуңа бер алгоритм җитә.';

  @override
  String get lessonSixIntro => '6×6 белән танышу';

  @override
  String get lessonSixIntroDesc => 'Даими үзәкләр юк, һәр кырда дүрт кисәк.';

  @override
  String get introGoalSixIntro =>
      '6×6 белән танышыгыз: һәр якта уналты үзәк кисәге һәм һәр кырда дүрт кисәк.';

  @override
  String get introHowSixIntro =>
      'Бер үзәк тә даими түгел: төсләрне җыйганда үзегез сайлыйсыз.\nҺәр кырның тышкы һәм эчке канатлары бар.\nКиң борылышлар өч катламга кадәр күчерә ала.';

  @override
  String get introHoldSixIntro =>
      'Башта теләгәнчә: 4×4 кебек, 6×6 да күчми торган үзәк юк.';

  @override
  String get introWhySixIntro =>
      '4×4 һәм 5×5 не җыя алсагыз, 6×6 — зуррак блоклар белән шул ук редукция.';

  @override
  String get lessonSixCenters => '6×6 үзәкләре';

  @override
  String get lessonSixCentersDesc =>
      '4×4 үзәкләрне дүртәрле баганалардан җыегыз.';

  @override
  String get introGoalSixCenters =>
      'Һәр якның 4×4 үзәк блогын бер бөтен төстә җыегыз.';

  @override
  String get introHowSixCenters =>
      'Башта почмак буенча төсләр тәртибен тикшерегез: күчми торган үзәк юк.\nДүртәрле таякчыклар ясап, тоташтырыгыз.\nСоңгы ике үзәктә кисәкләрне берәмләп күчерегез: катлам, өс, кире.';

  @override
  String get introHoldSixCenters =>
      'Җыела торган як алда, әзер үзәкләр сулда, уңда яки аста.';

  @override
  String get introWhySixCenters =>
      'Таякчыклар эчке катламнар белән тоташа һәм һәр катлам кире борыла, шуңа әзер үзәкләр бөтен кала.';

  @override
  String get lessonSixEdges => '6×6 кырлары';

  @override
  String get lessonSixEdgesDesc => 'Һәр кырның дүрт кисәген җыегыз.';

  @override
  String get introGoalSixEdges =>
      'Һәр кырның дүрт кисәген җыегыз, 6×6 та 12 чиста кыр булсын.';

  @override
  String get introHowSixEdges =>
      'Бер кырның тышкы һәм эчке канатларын алда тезегез.\nТирән киң катлам кырны кертә һәм чыгара.\nКисәкне азат итү өчен әзер кырны беркайчан да бозмагыз.';

  @override
  String get introHoldSixEdges =>
      'Җыела торган кыр алда; әзер кырлар өстә һәм аста куелган.';

  @override
  String get introWhySixEdges =>
      'Тирән киң борылыш канатлар очрашсын өчен үзәкләрне читкә ала, аннары кире кайтара.';

  @override
  String get lessonSixSolve => '6×6 ны 3×3 кебек җыю';

  @override
  String get lessonSixSolveDesc => '3×3 кебек катлам-катлам тәмамлагыз.';

  @override
  String get introGoalSixSolve =>
      'Редукцияләнгән 6×6 ны 3×3 кебек, тышкы борылышлар белән генә, катлам-катлам җыегыз.';

  @override
  String get introHowSixSolve =>
      'Моннан соң тышкы борылышлар гына: эчке катлам үзәкне яки кырны бозар.\nСез җыйган үзәкләр һәр якның төсен күрсәтә.\nАк хач һәм почмаклар, урта катлам, аннары сары катлам.';

  @override
  String get introHoldSixSolve =>
      'Беренче катламның төсе аста, нәкъ 3×3 тагы кебек; куела торган почмак алгы-уңда.';

  @override
  String get introWhySixSolve =>
      'Тышкы борылышлар һәр 4×4 үзәкне һәм һәр кырны бер кисәк итеп йөртә, нәкъ 3×3 тагы кебек.';

  @override
  String get lessonSixParity => '6×6 паритеты';

  @override
  String get lessonSixParityDesc => 'Бер әйләнгән кыр яки ике алышынган кыр.';

  @override
  String get introGoalSixParity =>
      '3×3 та беркайчан да булмый торган ике 6×6 хәлен төзәтегез: бер әйләнгән кыр яки ике алышынган кыр.';

  @override
  String get introHowSixParity =>
      'Тыгылганчы 3×3 кебек җыегыз.\nБер әйләнгән кыр: 3Rw белән озын төзәтү.\nИке алышынган кыр: эчке икеле борылышлар белән кыска төзәтү.';

  @override
  String get introHoldSixParity =>
      'Соңгы катлам өстә. Әйләнгән кыр алда; ике алышынган булса, алда һәм артта.';

  @override
  String get introWhySixParity =>
      '4×4 кебек, 6×6 та бер әйләнгән яки ике алышынган кыр белән бетәргә мөмкин; эчке катлам алгоритмнары аларны гына төзәтә.';

  @override
  String get stepFivePieces => '5×5 кисәкләре';

  @override
  String get stepFivePiecesBody =>
      'Һәр якның урта кисәге беркайчан да күчми, шуңа төсләр схемасы ялгыш була алмый. Аның тирәсендә сигез үзәк кисәге: почмак-үзәкләр һәм кыр-үзәкләр төрләрен беркайчан да алыштырмый. Һәр кыр — урта кисәк һәм ике канат.';

  @override
  String get stepFiveSlices => 'Борылышларның өч төре';

  @override
  String get stepFiveSlicesBody =>
      'Тышкы борылышлар бер якны күчерә. Киң борылышлар якны артындагы катлам белән бергә күчерә. Эчке кисем борылышлары эчтәге бер катламны гына күчерә: кисәкләр тышкы өлешкә тимичә шулай урын алмаштыра.';

  @override
  String get stepFiveCenterBar => 'Үзәк баганалары';

  @override
  String get stepFiveCenterBarBody =>
      'Өч бертөсле үзәк кисәгеннән рәт ясап, эчке катлам белән кертегез, өсне борып, катламны кире кайтарыгыз: таякчыкны керткән хәрәкәт әзер үзәкне дә кайтара. Өч таякчык — бер үзәк.';

  @override
  String get stepFiveCenterSwap => 'Бозмыйча алмаштыру';

  @override
  String get stepFiveCenterSwapBody =>
      'Бер үзәк кисәген күчерер өчен: эчке кисемне борыгыз, өске катламны борыгыз, кисемне кире кайтарыгыз, өске катламны кире борыгыз. Әзер үзәкләр һәр тапкыр кире кайта.';

  @override
  String get stepFiveEdgePair => 'Канатларны урта кыр белән парлау';

  @override
  String get stepFiveEdgePairBody =>
      'Алда канатны үзенең урта кыры янына тигезләп, эчке катламны төшерегез, кыска триггер белән җыелмаган кырны кертегез, аннары эчке катламны кире күтәрегез.';

  @override
  String get stepFiveEdgeLast => 'Соңгы кырлар';

  @override
  String get stepFiveEdgeLastBody =>
      'Алыштыру өчен буш кыр калмаса, катлам, әйләндерү, катлам кулланыгыз: киң борылыш, кыска триггер һәм кире киң борылыш әзер кырларны бозмыйча соңгы кырларны парлый.';

  @override
  String get stepFiveAsThree => 'Хәзер бу — 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Үзәкләр һәм кырлар әзер булгач, 5×5 зур 3×3 кебек. Тышкы борылышлар гына, катлам-катлам: ак хач һәм почмаклар, урта катлам, аннары сары катлам. 5×5 тә PLL паритеты юк.';

  @override
  String get stepFiveEdgeParity => 'Соңгы кырның канатларын алмаштыру';

  @override
  String get stepFiveEdgeParityBack => 'Ватылган кыр артта';

  @override
  String get stepFiveEdgeParityBody =>
      'Кайвакыт соңгы кырның ике тышкы канаты алышынган була һәм ул әйләнгән кебек күренә: 5×5 нең бердәнбер паритеты. Аны өске катламның алдында тотып, эчке катлам алгоритмын бер тапкыр эшләгез; калганы үз урынына кайта.';

  @override
  String get stepSixPieces => '6×6 кисәкләре';

  @override
  String get stepSixPiecesBody =>
      '4×4 кебек, 6×6 да күчми торган үзәк юк: уналты үзәк кисәге һәр якның төсен төзи, шуңа башта почмак буенча төсләр тәртибен тикшерегез. Һәр кырның дүрт канаты бар: икесе тышкы, икесе эчке.';

  @override
  String get stepSixSlices => 'Тирәнрәк катламнарны бору';

  @override
  String get stepSixSlicesBody =>
      'Киң борылышлар яктан ике яки өч катламны күчерә ала. Икенче яки өченче катламдагы эчке кисемнәр — үзәкләр һәм кырлар өчен кораллар.';

  @override
  String get stepSixCenterBar => 'Дүртәрле баганалар';

  @override
  String get stepSixCenterBarBody =>
      'Дүрт бертөсле үзәк кисәгеннән рәтләр ясап, эчке катлам борылышлары белән янәшә тезегез, һәр катламны кире кайтарып, як бер төстәге 4×4 блок булганчы.';

  @override
  String get stepSixCenterSwap => 'Бер мәлгә бер кисәк';

  @override
  String get stepSixCenterSwapBody =>
      'Өченче катламны борыгыз, өсне борыгыз, кире кайтарыгыз, өсне кире: бер үзәк кисәге күчә, әзер үзәкләр кайта. Таякчык сыймаган соңгы ике үзәктә кулланыгыз.';

  @override
  String get stepSixEdgePair => 'Дүрт кисәк, бер кыр';

  @override
  String get stepSixEdgePairBody =>
      'Тирән киң катлам белән бер кырның дүрт канатын алда җыегыз, кыска триггер белән җыелмаган кырны кертегез, аннары киң катламны кире борыгыз.';

  @override
  String get stepSixEdgeLast => 'Соңгы кырлар';

  @override
  String get stepSixEdgeLastBody =>
      'Соңгы кырларны тирән киң борылыш белән аның кире борылышы арасындагы кыска триггер белән парлагыз, әзер кырлар парлы калсын. Кисәкне азат итү өчен әзер кырны беркайчан да бозмагыз.';

  @override
  String get stepSixAsThree => 'Хәзер бу — 3×3';

  @override
  String get stepSixAsThreeBody =>
      '4×4 үзәкләр һәм парлы кырлар белән 6×6 ны 3×3 кебек, тышкы борылышлар белән генә, катлам-катлам җыегыз. Ахырда бер әйләнгән яки ике алышынган кыр — паритет, хата түгел.';

  @override
  String get stepSixOllParity => 'Бер әйләнгән кыр';

  @override
  String get stepSixOllParityBody =>
      'Соңгы катламда әйләнгән кебек күренгән бер кыр — паритет. Аны өске катламның алдында тотып, озын төзәтүне эшләгез: ул дүрт канатны да әйләндерә, өстәге сул һәм уң кырларны да алыштыра һәм беренче ике катламга кагылмый.';

  @override
  String get stepSixPllParity => 'Ике алышынган кыр';

  @override
  String get stepSixPllParityBody =>
      'Иң ахырда ике кыр алышынган кебек күренсә, аларны өске катламның алдында һәм артында тотып, эчке икеле борылышлар белән кыска төзәтүне эшләгез: ике кырның дүрт канаты да урын алыша.';

  @override
  String get stepSixWingRule => 'Дүрт канатмы, икеме?';

  @override
  String get stepSixWingRuleBody =>
      '6×6 кыры 4 канаттан тора. Әйләнгән кебек күренгән кырны төзәткәнче игътибар белән карагыз: 4 канат та әйләнгән булса, гадәти 3 катламлы OLL паритетын кулланыгыз; эчке 2 канат кына әйләнгән булса, эчке канат паритетын кулланыгыз. Кубик эчке канат очрагын күрсәтә.';

  @override
  String get stepSixInnerWingParity => 'Ике эчке канат әйләнгән';

  @override
  String get stepSixInnerWingParityBody =>
      'Монда алдагы өске кырның тышкы канатлары дөрес, эчке 2 канат кына әйләнгән. Шул кырны өске катламның алдында тотып, өченче кисемнәрне генә (3R, 3L) борыгыз: эчке канатлар урынына кайта, кубикның калганы җыелган килеш кала.';

  @override
  String get stageTwoFirstLayer => 'Аскы катламны җыю';

  @override
  String get stageTwoTopColor => 'Өскене бер төсле итү';

  @override
  String get stageTwoFinish => 'Почмакларны тәмамлау';

  @override
  String get explainTwoFirstLayer =>
      'Аскы катламны тәмамлагыз: аның дүрт почмагы бер-берсенә һәм ян төсләргә туры килә.';

  @override
  String get explainTwoTopColor =>
      'Аскы катламны саклап, өстәге дүрт стикер бер төсне күрсәткәнче өске катламны борыгыз.';

  @override
  String get explainTwoFinish =>
      'Кубны тәмамлар өчен соңгы почмакларны урыннарына күчерегез.';

  @override
  String get tabSolve => 'Җыю';

  @override
  String get tabScan => 'Сканер';

  @override
  String get tabAcademy => 'Академия';

  @override
  String get tabTrain => 'Күнегү';

  @override
  String get openCubeSolver => '3D куб һәм чишүчене ачу';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Күнегүләр';

  @override
  String get trainSubtitle => 'Осталыгыгызны көн саен үстерегез.';

  @override
  String get settings => 'Көйләүләр';

  @override
  String get settingsSoundHaptics => 'Тавыш һәм тибрәнү';

  @override
  String get settingsSoundHapticsDesc => 'Кубны борганда чыкылдау һәм тибрәнү.';

  @override
  String get settingsAnimationSpeed => 'Анимациянең баштагы тизлеге';

  @override
  String get settingsAnimationSpeedDesc =>
      'Хәрәкәтләр уйнаганда куб никадәр тиз борыла.';

  @override
  String get settingsResetProgress => 'Алгарышны ташлату';

  @override
  String get settingsResetProgressDesc =>
      'Үтелгән Академия дәресләрен һәм көндәлек сериягезне бетерү.';

  @override
  String get resetProgressTitle => 'Бөтен алгарышны ташлатырга?';

  @override
  String get resetProgressBody =>
      'Үтелгән дәресләрегез һәм көндәлек сериягез бетереләчәк. Моны кире кайтарып булмый.';

  @override
  String get resetProgressDone => 'Алгарыш ташлатылды.';

  @override
  String get cancel => 'Баш тарту';

  @override
  String get settingsPrivacyAds => 'Хосусыйлык һәм реклама';

  @override
  String get settingsPrivacyAdsDesc =>
      'Реклама ризалыгы көйләүләрен карагыз яки үзгәртегез.';

  @override
  String get playbackPrevious => 'Артка';

  @override
  String get playbackNext => 'Алга';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хәрәкәттә җыелды!',
      one: '1 хәрәкәттә җыелды!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Киләсе версияне бергә төзик';

  @override
  String get feedbackBody =>
      'Яңа мөмкинлек тәкъдим итәсегез яки CubeMentorның киләсе версиясенә йогынты ясыйсыгыз киләме? Безгә языгыз:';

  @override
  String get feedbackEmailCopied =>
      'Почта кушымтасы табылмады, шуңа күрә адрес алмашу буферына күчерелде.';

  @override
  String get adWatchToUnlock => 'Реклама карау';

  @override
  String get adLoading => 'Кыска видео йөкләнә…';

  @override
  String get adRewardNotEarned => 'Ачу өчен видеоны ахырына кадәр карагыз.';

  @override
  String get adUnavailableFreePass => 'Хәзер видео юк — бу юлы бушлай ачылды.';

  @override
  String get settingsPrivacyAdsError =>
      'Хосусыйлык көйләүләрен ачып булмады. Соңрак тагын карагыз.';

  @override
  String get celebrateAnon => 'Афәрин!';

  @override
  String get celebrateCubeSolved => 'Куб җыелды!';

  @override
  String get celebrateDailyDone => 'Көнлек бирем үтәлде!';

  @override
  String fastSolveRatio(int count, int limit) {
    return '$count / $limit хәрәкәт';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    return 'Теләсә нинди буталышны $limit яки азрак хәрәкәттә җыеп була';
  }

  @override
  String get patternsNotNow => 'Хәзер түгел';

  @override
  String get settingsColorScheme => 'Кубик төсләре схемасы';

  @override
  String get colorSchemeWestern => 'Көнбатыш';

  @override
  String get colorSchemeJapanese => 'Япон';

  @override
  String get colorSchemeWesternDesc =>
      'Ак – сарыга каршы, зәңгәр – яшелгә каршы';

  @override
  String get colorSchemeJapaneseDesc =>
      'Ак – зәңгәргә каршы, сары – яшелгә каршы';

  @override
  String dailyYourTime(String time) {
    return 'Сезнең вакыт: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Кубны карап чыгу өчен сездә $seconds секунд бар. Кире санауны башлар өчен басыгыз.';
  }

  @override
  String get timerInspectTapReady => 'Җыярга әзер булгач басыгыз';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Карап чыгу $seconds с узды, сәгать үзе башланды: +2 с штраф';
  }

  @override
  String timerAvgOf(int count) {
    return '$count җыюның уртачасы';
  }

  @override
  String get timerAvgNote => 'Уртачада иң яхшы һәм иң начар вакыт исәпләнми';

  @override
  String get timerPbSub => 'Иң яхшы җыю';

  @override
  String get timerPlus2Caption => '+2 с штраф';

  @override
  String get timerDnfCaption => 'Тәмамланмады (DNF)';

  @override
  String get timerDeleteCaption => 'Бу җыюны бетерү';

  @override
  String get patternBullsEye => 'Максат';

  @override
  String get patternFramedCenter => 'Рамкалы үзәк';

  @override
  String get patternBlockCheckerboard => 'Блоклы шахмат';

  @override
  String get patternCubeInCubeInCube => 'Куб эчендә куб эчендә куб';

  @override
  String get patternUnionJack => 'Юнион Джек';

  @override
  String get patternKilt => 'Килт';

  @override
  String get patternSixTs => 'Алты T';

  @override
  String get patternTwinPeaks => 'Игез түбәләр';

  @override
  String get patternSpiral => 'Спираль';

  @override
  String get patternTetris => 'Тетрис';

  @override
  String get patternSpots => 'Үзәк нокталар';

  @override
  String get patternStripes => 'Сызыклар';

  @override
  String get patternAnaconda => 'Анаконда';

  @override
  String get patternZigzag => 'Зигзаг';

  @override
  String get patternFourSpots => 'Дүрт нокта';

  @override
  String get patternGreenMamba => 'Яшел мамба';

  @override
  String get patternPlusMinus => 'Плюс-минус';

  @override
  String guideStepCounter(int current, int total) {
    return 'Адым $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Хәрәкәт $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Хәрәкәт $current / $total';
  }

  @override
  String get dailyStep1Title => '1 нче адым: кубыгызны бутагыз';

  @override
  String get dailyStep2Title => '2 нче адым: кубны җыегыз';

  @override
  String dailyPersonalBest(String time) {
    return 'Шәхси рекорд: $time';
  }

  @override
  String get dailyRecentDays => 'Соңгы көннәр';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count көнлек серия! Сез бик шәп!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Куб бутап куелды! Хәзер аны җыегыз';

  @override
  String get dailyCongratsTitle => 'Котлыйбыз!';

  @override
  String dailyCongratsBody(String time) {
    return 'Сез бүгенге бурычны $time эчендә җыйдыгыз.';
  }

  @override
  String get dailyCongratsDone => 'Бурычка кайту';

  @override
  String patternsSizeChip(String size, int count) {
    return '$size • $count үрнәк';
  }

  @override
  String get doubleTurnBadge => 'Ике тапкыр бору · 180°';

  @override
  String get homeAcademy => 'Академия';

  @override
  String get homePatterns => 'Шәп үрнәкләр';

  @override
  String get homePractice => 'Таймер һәм көндәлек бурыч';

  @override
  String get homeTapToPlay => '3D уйнау өчен кубикка басыгыз';

  @override
  String get homeScanSolveDesc => 'Камера яки кулдан кертү';

  @override
  String get homeAcademyDesc => 'Адымлап дәресләр';

  @override
  String get homePatternsDesc => 'Гаҗәеп 3D бизәкләр';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count көн',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'Бүгенге бурыч көтә';

  @override
  String get scanChoiceSubtitle => 'Ничек башлыйсыз?';

  @override
  String get scanChoiceCamera => 'Камера белән сканерлау';

  @override
  String get scanChoiceCameraDesc =>
      'Һәр ягын камерага күрсәтегез һәм чишелешне алыгыз.';

  @override
  String get academyAllSizes => 'Барлык зурлыклар';

  @override
  String homeAcademyProgress(int done, int total) {
    return '$done / $total дәрес үтелде';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total үтелде';
  }

  @override
  String get lessonStageConcept => 'Аңлатма';

  @override
  String get lessonStageExamples => 'Мисаллар';

  @override
  String get lessonStagePractice => 'Күнегү';

  @override
  String get lessonStageNext => 'Булдырдыгыз!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return '$total баскычтан $index нчесе: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Мисал $index/$total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Күнегү $index/$total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Турыдан-туры «$lesson» дәресенә күчегез.';
  }

  @override
  String get lessonFreePractice => 'Ирекле күнегү';

  @override
  String freePracticeBanner(String topic) {
    return 'Ирекле күнегү: кубны башыннан «$topic» адымына кадәр җыегыз!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return '$face үзәкле якны ук күрсәткәнчә борыгыз. Үзәк урынында кала; аның тирәсендәге кисәкләр генә күчә.';
  }

  @override
  String cueTrigger(String front) {
    return 'Уң кул хәрәкәте, $front сезгә карап: уң як өскә, өс сулга, уң як аска, өс кире уңга.';
  }

  @override
  String get cueTriggerBack =>
      'Рәттән алтынчы хәрәкәт кубны нәкъ элекке хәленә кайтара. Алты — тылсымлы сан!';

  @override
  String cueSliceInner(String face) {
    return '$face ягы янындагы эчке катламны гына борыгыз. Як үзе кузгалмый, шуңа үзәкләр аерыла.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Киң борылыш: $face ягы һәм аның янындагы эчке катлам бер калын катлам кебек бергә борыла.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Бөтен кубны $top үзәк өстә, $front үзәк сезгә караган итеп борыгыз.';
  }

  @override
  String get cueTurnTop =>
      'Киләсе алгоритмга әзерләнү өчен ук күрсәткәнчә өске катламны гына борыгыз.';

  @override
  String get cueAlignTop =>
      'Соңгы хәрәкәт: төсләр тигезләнсен өчен өске катламны борыгыз. Әзер!';

  @override
  String cueCrossTop(String piece, String center) {
    return '$piece кыры өске катламда. Ул $center үзәкнең нәкъ өстенә килгәнче өсне борыгыз, аннары аны төшерү өчен шул якны ике тапкыр борыгыз.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return '$piece кыры урта катламда кысылып калган. Аны өскә күтәрегез, $center үзәк өстенә тигезләгез һәм төшерегез.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return '$piece кыры урынында, ләкин әйләнгән: агы янга карый. Аны чыгарып, агы өскә карап өскә күтәрегез, аннары $center үзәге янына төшерегез.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'CFOP рәвешендә астны да борырга ярый. $piece кырын төшерегез һәм аны $center үзәк белән тигезләр өчен астны борыгыз.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return '$piece почмагы $a һәм $b яклар арасындагы үз урынының нәкъ өстенә килгәнче өсне борыгыз. Ул дөрес борылып кергәнче уң кул хәрәкәтен кабатлагыз.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return '$piece почмагы урынында, ләкин борылган. Бер триггер аны чыгара (урынына сары почмак керә); ул агы аска карап кире кергәнче шул ук урын өстендә кабатлагыз. Аны куып кубикны бормагыз.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return '$piece кыры $a үзәк белән тигезләнгәнче өсне борыгыз, аннары аны уңга аска, $a белән $b арасындагы урынга җибәрегез.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return '$piece кыры $a үзәк белән тигезләнгәнче өсне борыгыз, аннары аны сулга аска, $a белән $b арасындагы урынга җибәрегез.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return '$piece кыры урынында, ләкин әйләнгән. Анда сары кыр кертеп, аны өскә этәрегез, аннары $a белән $b арасына яңадан куегыз.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Сары сызык: сызык сулдан уңга сузылсын өчен өсне борыгыз, $front сезгә карап торсын, аннары сары хач алгоритмын эшләгез.';
  }

  @override
  String cueYellowL(String front) {
    return 'Сары L: L арткы сулга күрсәтсен өчен өсне борыгыз, $front сезгә карап торсын, аннары алгоритмны эшләгез. Ул сызыкка әйләнә.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Үзәк кенә сары: нокта. $front сезгә карап торганда алгоритмны бер тапкыр эшләгез, L килеп чыгар. Нокта өч әйләнеш алырга мөмкин, дәвам итегез.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return '$piece кыры $center үзәк белән туры килгәнче өсне борыгыз.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Туры килгән ике кыр артта һәм уңда. $front сезгә карап торганда алмаштыруны эшләгез: алгы һәм сул кырлар урын алмаша.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Туры килгән кырлар бер-берсенә каршы. $front сезгә карап торганда алмаштыруны бер тапкыр эшләгез; аннары күрше икесе туры килә.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return '$piece почмагы инде урынында. Аны алгы уңда тотыгыз, $front сезгә карап торсын, калган өч почмакны әйләндереп алмаштырыгыз.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Бер сары почмак та әле урынында түгел. $front сезгә карап торганда бер тапкыр әйләндерегез; аннары бер почмак урынына утыра.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Алгы-уңдагы $piece почмагын борыгыз: сарысы өскә караганчы аскы триггерны парлап кабатлагыз. Аскы катламнар әлегә буталган кебек; алар соңгы почмак белән кайта!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Бу юлы $piece почмагына дүрт хәрәкәт кирәк. Дәвам итегез: сары һәрвакыт ике яки дүрттән соң өскә чыга.';
  }

  @override
  String get cueTwistNext =>
      'Киләсе борылган почмакны алгы уңга китерү өчен өске катламны гына борыгыз. Хәзер бөтен кубны бормагыз!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Өстә $piece почмагын $edge кыры белән парлагыз, аннары парны $a белән $b арасындагы урынга кертегез.';
  }

  @override
  String cueF2lStuck(String piece) {
    return '$piece почмагы ялгыш кыр белән үз урынында кысылып калган. Башта аны өскә чыгарыгыз, аннары парлап кертегез.';
  }

  @override
  String cueOllSune(String front) {
    return '$front сезгә карап торганда, сары почмакларны өскә бору өчен Sune эшләгез.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Бу юлы бер Sune җитмәде. Өсне борыгыз һәм $front сезгә карап торганда Sune ны тагын эшләгез.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Ике почмак урын алмашырга тиеш. Туры килгән парны (фараларны) сулда тотыгыз, $front сезгә карап торсын, һәм T-perm эшләгез.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Почмаклар әзер. $piece кырын артта тотыгыз һәм калган өч кырны U-perm белән әйләндереп алмаштырыгыз.';
  }

  @override
  String get cuePllNoEdge =>
      'Өске кырларның берсе дә әле үз үзәгенә туры килми. Теләсә кайсы яктан U-perm ны бер тапкыр эшләгез; аннары берсе туры килә.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Өстәге ике күрше почмак урын алмашырга тиеш. Туры килгән парны сулда тотыгыз, $front сезгә карап торсын, һәм алмаштыруны эшләгез.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Алмаштырасы ике почмак диагональдә. $front сезгә карап торганда диагональ алмаштыруны эшләгез.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Адашкан $color үзәк кисәген үзәкләрнең 3-циклы белән кайтарыгыз: катлам, өс, катлам, аннары барысы да кире.';
  }

  @override
  String cueCenterBar(String color) {
    return '$color үзәк кисәкләренең бер тулы полосасы ялгыш якта. Аны эчке катлам белән күтәрегез, өсне борыгыз һәм урынына кайтарыгыз.';
  }

  @override
  String cueEdgePair(String piece) {
    return '$piece кырының ике кисәген парлагыз: тигезләгез, катламны борыгыз, уң кул хәрәкәтләре белән парсыз кырны алмаштырыгыз һәм катламны кире борыгыз.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Соңгы кырлар: $piece кырын соңгы ике кыр алгоритмы белән парлагыз — ул әзер кырларның берсен дә бозмый.';
  }

  @override
  String cueParityOll(String front) {
    return 'OLL паритеты: өстәге бер кыр әйләнгән, бу 3×3 тә беркайчан да булмый. $front сезгә карап торганда аны алда тотыгыз һәм гади OLL алдыннан паритет төзәтүен эшләгез.';
  }

  @override
  String get cueParityPll =>
      'PLL паритеты: өстәге ике кыр алышынган, бу 3×3 тә беркайчан да булмый. Аларны алда һәм артта тотып, паритет алыштыруын эшләгез, аннары өсне тигезләгез.';

  @override
  String cueParityFive(String front) {
    return 'Кыр паритеты: бер кырның ике тышкы канаты алышынган, 5×5 нең бердәнбер паритеты. $front сезгә карап торганда шул кырны алда тотыгыз һәм төзәтүне бер тапкыр эшләгез.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Эчке канат паритеты: өске кырның эчке 2 канаты гына әйләнгән. $front сезгә карап торганда аны алда тотыгыз һәм өченче кисемнәрне генә борыгыз.';
  }

  @override
  String get wingRuleAllFour => '4 канат та әйләнгән';

  @override
  String get wingRuleAllFourFix => '3 катламлы OLL паритеты (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Эчке 2 канат кына әйләнгән';

  @override
  String get wingRuleInnerTwoFix => 'Эчке канат паритеты (3R)';

  @override
  String get onboardingSkip => 'Калдыру';

  @override
  String get onboardingNext => 'Алга';

  @override
  String get onboardingStart => 'Башлау';

  @override
  String get onboardingWhatTitle => 'Кубигыз берничә секундта җыела.';

  @override
  String get onboardingWhatBody =>
      '2×2 дән 6×6 га кадәр һәр кубикны җый, өйрән, уйна.';

  @override
  String get onboardingScanTitle => 'Юнәлт, сканла, әзер!';

  @override
  String get onboardingScanBody => 'Камераны юнәлт тә 3D чишелешкә иярүче бул.';

  @override
  String get onboardingLearnTitle => 'Академиядә өйрән';

  @override
  String get onboardingLearnBody =>
      'Кыска дәресләр нульдән җыелган кубикка кадәр.';

  @override
  String get scanChoiceManualDesc => 'Һәр якның төсләрен стикерлап кертеп чык.';

  @override
  String get scanChoiceManual => 'Төсләрне кулдан кертү';

  @override
  String get scanTryAgain => 'Кабат тырышып карау';

  @override
  String get scanEditManually => 'Төсләрне кулдан төзәтү';

  @override
  String get crownExplain =>
      'Катлам — кубикның бер горизонталь кисәге: беренче катлам — астагы ак катлам, икенчесе — урта катлам, өченчесе — өстәге сары катлам.';

  @override
  String get lessonObjectiveHeading => 'Синең максат';

  @override
  String get dirRowTop => 'Алгы якның өске рәте';

  @override
  String get dirRowBottom => 'Алгы якның аскы рәте';

  @override
  String get dirColumnRight => 'Алгы якның уң баганасы';

  @override
  String get dirColumnLeft => 'Алгы якның сул баганасы';

  @override
  String get solveChoiceTitle => 'Ничек җыярга телисең?';

  @override
  String get solveChoiceFastDesc => 'Иң кыска чишелеш, адымлап.';

  @override
  String get solveChoiceGuidedDesc => 'Катлам-катлам ысулын адымлап өйрәнегез.';

  @override
  String get guidedSolvedTitle => 'Җыелды!';

  @override
  String get guidedSolvedBody => 'Син һәр адымны үтеп кубикны җыйдың.';

  @override
  String get solveAgain => 'Тагын җыю';

  @override
  String get backToHome => 'Баш биткә кайту';

  @override
  String get dailyStatTime => 'Бүгенге вакыт';

  @override
  String get dailyStatBest => 'Шәхси рекорд';

  @override
  String get dailyStatStreak => 'Хәзерге серия';

  @override
  String get dailyStatBestStreak => 'Иң яхшы серия';

  @override
  String get privacyPolicyTitle => 'Хосусыйлык сәясәте';

  @override
  String get settingsPrivacyPolicyDesc =>
      'CubeMentor нәрсә саклый һәм реклама нәрсә куллана.';

  @override
  String get privacyIntro =>
      'CubeMentor аккаунтсыз һәм үз серверларыннан башка эшли. Бу биттә җиһазыңда нәрсә кала һәм безнең реклама партнёры нәрсә куллана икәне аңлатыла.';

  @override
  String get privacyDataTitle => 'Мәгълүматларың җиһазыңда кала';

  @override
  String get privacyDataBody =>
      'Телең, көйләүләрең, дәресләрдәге алгарышың, җыю вакытларың һәм көндәлек сериясе бары тик шушы җиһазда саклана. Безнең серверлар юк, шуңа күрә без аларны беркайчан да алмыйбыз. Кушымтаны бетергәч, алар юкка чыга.';

  @override
  String get privacyCameraTitle => 'Камера';

  @override
  String get privacyCameraBody =>
      'Камера кубикны сканерлаганда гына кулланыла. Стикер төсләрен уку өчен кадрлар җиһазыңда анализлана; бер фото да, видео да сакланмый һәм беркая да җибәрелми.';

  @override
  String get privacyAdsTitle => 'Реклама';

  @override
  String get privacyAdsBody =>
      'Кушымта Google AdMob рекламасын күрсәтә. Google хосусыйлык сәясәтендә язылганча, Google рекламаны күрсәтү һәм бәяләү өчен җиһаз идентификаторларын һәм реклама белән эш турындагы мәгълүматларны куллана ала. Закон таләп иткән җирләрдә башта синең ризалыгың сорала, һәм аны көйләүләрдә үзгәртә аласың.';

  @override
  String get privacyContactTitle => 'Элемтә';

  @override
  String privacyContactBody(String email) {
    return 'Хосусыйлык буенча сораулар бармы? Безгә $email адресына яз.';
  }

  @override
  String get scanTurnLeftShort => 'Сулга борыгыз';

  @override
  String get scanTurnRightShort => 'Уңга борыгыз';

  @override
  String get scanTurnDownShort => 'Аска авыштырыгыз';

  @override
  String get scanTurnUpShort => 'Өскә авыштырыгыз';

  @override
  String get scanFlipCube => 'Кубны әйләндерегез (180°)';

  @override
  String get scanPreviewBadge =>
      'Алдан карау · соңгы төсләр 6 яктан соң тикшерелә';

  @override
  String get scanRescanThisFace => 'Бу якны кабат сканерлагыз';

  @override
  String get scanStartOverTitle => 'Яңадан башларгамы?';

  @override
  String get scanStartOverBody =>
      'Бу сканерланган барлык 6 якны да бетерә. Бер якны төзәтү өчен, аны гына кабат сканерлагыз.';

  @override
  String get scanZoomHint => 'Төсләрне зурайтып төзәтү өчен якка басыгыз';

  @override
  String get scanFaceEditorDone => 'Әзер';

  @override
  String get scanReportInaccurate => 'Төгәл булмаган скан турында хәбәр итү';

  @override
  String get scanReportSaved =>
      'Сканерны яхшыртуга ярдәм итү өчен скан бу җайланмада сакланды.';

  @override
  String get scanReportCopy => 'Күчереп алу';

  @override
  String get scanReportCopied => 'Скан мәгълүматлары күчереп алынды';

  @override
  String get scanReportFailed => 'Сканны саклап булмады.';

  @override
  String get scanIssueInnerCenters =>
      'Кайбер үзәк стикерлар дөрес түгел кебек: һәр төснең үзәкләре саны бертигез булырга тиеш.';

  @override
  String get scanIssueEdges =>
      'Җемелдәүче кырый стикерларын тикшерегез: төсләре туры килми.';

  @override
  String solveTitle(int size) {
    return '$size×$size җыю';
  }

  @override
  String get resetView => 'Күренешне ташлату';

  @override
  String get holdTitle => 'Кубны менә болай тотыгыз';

  @override
  String get holdFlipBack =>
      'Иң соңыннан сез аскы якны сканерладыгыз. Өске якны бер тапкыр үзегезгә таба авыштырыгыз, беренче сканерланган як сезгә кабат карасын.';

  @override
  String get holdPromptScanned =>
      'Кубны беренче якны сканерлаганда ничек тотсагыз, шулай тотыгыз: ул як сезгә таба, шул ук як өстә.';

  @override
  String get holdReady => 'Әзер, җыябыз';

  @override
  String get timerNewScramble => 'Яңа бутау';

  @override
  String get introDetailsToggle => 'Бу ничек эшли';

  @override
  String get glossaryDaisy =>
      'Ромашка = сары үзәк һәм аның тирәсендәге дүрт ак кыр, чәчәк кебек.';

  @override
  String get glossaryPetal =>
      'Чәчәк яфрагы = шул ак кырларның берсе, ак стикеры өскә карый.';

  @override
  String get glossarySune =>
      'Sune = өске почмакларны бөтен өс сары булганчы борган 7 хәрәкәтле кыска алгоритмның исеме.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = өске кисәкләрнең урыннарын алыштыручы алгоритмнар; хәреф алыштыруның формасына ишарә итә.';

  @override
  String get glossaryHeadlights =>
      'Фаралар = өске катламның бер ягында янәшә торган бер төстәге ике стикер, машинаның ике фарасы кебек.';

  @override
  String get glossaryParity =>
      'Паритет = 3×3 кубта беркайчан да булмый торган очрак, мәсәлән, бер генә әйләнгән кыр. Бу сезнең хата түгел: аны бер махсус алгоритм төзәтә.';

  @override
  String get glossaryOllPll =>
      'OLL = бөтен өске йөзне сары итү. PLL = аннары өске кисәкләрне үз урыннарына күчерү.';

  @override
  String get glossaryF2l =>
      'F2L = беренче ике катлам: һәр ак почмак үзенең урта кыры белән бергә керә.';

  @override
  String lessonMoveOf(int current, int total) {
    return '$total адымнан $current нчесе';
  }

  @override
  String get patternSuperflipSub => 'Барлык кырлар әйләндерелгән';

  @override
  String get settingsDailyReminder => 'Көндәлек искәртү';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Бүгенге бурыч үтәлмәгән булса, $time искәртү';
  }

  @override
  String reminderEnabled(String time) {
    return 'Искәртү көн саен $time куелды';
  }

  @override
  String get reminderPermissionDenied =>
      'Белдерүләр тыелган. Искәртү алу өчен телефон көйләүләрендә CubeMentor өчен аларны рөхсәт итегез.';

  @override
  String get reminderChannelName => 'Көндәлек бурыч искәртүе';

  @override
  String get reminderNotificationTitle => 'Көндәлек бурычыгыз көтә';

  @override
  String get reminderNotificationBody =>
      'Яңа бутау әзер. Берничә минут — һәм серия дәвам итә!';

  @override
  String dailyReminderOffer(String time) {
    return 'Иртәгәге бурыч турында $time искәртергәме?';
  }

  @override
  String get dailyReminderOfferAction => 'Искәрт';

  @override
  String get privacyRemindersTitle => 'Искәртүләр';

  @override
  String get privacyRemindersBody =>
      'Көндәлек искәртү сез аны кабызмыйча сүнгән килеш кала. Аны җайланмагызда система планлаштыра; безгә дә, башка беркемгә дә бернәрсә дә җибәрелми. Аны көйләүләрдә теләсә кайчан сүндерә аласыз.';

  @override
  String get privacyDiagnosticsTitle => 'Өзелү хисаплары';

  @override
  String get privacyDiagnosticsBody =>
      'Кушымтаның үз өзелү хисаплары хезмәте юк. Телефонга Google белән куллану һәм диагностика мәгълүматларын уртаклашырга рөхсәт иткән булсагыз, Google Play үз кагыйдәләре буенча өзелү һәм җитештерүчәнлек хисапларын ала ала; без аларны гомумиләштерелгән статистика буларак кына күрәбез.';

  @override
  String get patternPlaySteps => 'Адымлап уйнату';

  @override
  String get patternPreviewHint =>
      'Үрнәкне әйләндереп, һәр ягын күрү өчен тартыгыз';

  @override
  String get scanPaintHint =>
      'Астан төс сайлагыз, аннары стикерларга басып буягыз · Якынрак үзгәртү өчен ягына озак басыгыз';

  @override
  String get scanFaceEditorHint =>
      'Буяр өчен стикерга басыгыз · Тирәдәге полосалар күрше якларны күрсәтә';

  @override
  String get scanFriendlyRetry =>
      'Дөрес чыкмадымы? Борчылмагыз, тагын бер тапкыр сканерлап карагыз';

  @override
  String get scanScanAgain => 'Яңадан сканерлау';

  @override
  String get solveSomethingWrong => 'Нәрсәдер дөрес бармыймы?';

  @override
  String get solveRescanBody =>
      'Башладыгыз да нәрсәдер буталдымы? Хәзер яңадан сканерлагыз һәм тагын да кыскарак чишелеш алыгыз!';

  @override
  String get solveRescanNow => 'Хәзер яңадан сканерлау';

  @override
  String get solveKeepGoing => 'Дәвам итү';

  @override
  String solvedInMoves(int count) {
    return '$count хәрәкәттә җыелды!';
  }

  @override
  String patternDoneInMoves(int count) {
    return 'Үрнәк $count хәрәкәттә әзер!';
  }

  @override
  String get patternDoneBody =>
      'Матур! Кубикны әйләндереп, аны һәр яктан карагыз.';

  @override
  String get solvedCelebrationBody => 'Булдырдыгыз! Һәр як яңадан бер төстә.';

  @override
  String get celebrationContinue => 'Шәп!';

  @override
  String get homePlay3d => '3D уйнау';

  @override
  String get infoMore => 'Тулырак';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Тагын $count бушлай дәрес һәм үрнәк ачыла…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Өстә: $top · Алда: $front';
  }

  @override
  String get chunkTopTurn => 'Өске катламны бору';

  @override
  String get chunkCubeTurn => 'Бөтен кубны бору';

  @override
  String get chunkRightTrigger => 'Уң ыргак';

  @override
  String get chunkLeftTrigger => 'Сул ыргак';

  @override
  String get chunkDownTrigger => 'Почмак бөтергеч';

  @override
  String get chunkTuckIn => 'Кертеп кую';

  @override
  String get chunkHalfTurn => 'Ике тапкыр бору';

  @override
  String get chunkYellowCross => 'Тәре ясаучы';

  @override
  String get chunkSune => 'Балык әйләнеше';

  @override
  String get chunkEdgeSwap => 'Кыр алмаштыргыч';

  @override
  String get chunkCornerCycle => 'Почмак карусельсе';

  @override
  String get chunkEdgeRight => 'Уңга шуу';

  @override
  String get chunkEdgeLeft => 'Сулга шуу';

  @override
  String get chunkTPerm => 'T-күчергеч';

  @override
  String get chunkUPerm => 'Кыр карусельсе';

  @override
  String get chunkYPerm => 'Диагональ сикерүе';

  @override
  String get chunkCenterCycle => 'Үзәк бутагыч';

  @override
  String get chunkCenterBar => 'Таякчык шуу';

  @override
  String get chunkEdgePair => 'Кыр замогы';

  @override
  String get chunkEdgeLast => 'Соңгы замок';

  @override
  String get chunkParity => 'Әйләнгән кыр төзәтү';

  @override
  String get chunkPllParity => 'Кыр алмашын төзәтү';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $count тапкырдан $index';
  }

  @override
  String get capCubeTurn =>
      'Бөтен кубны ук күрсәткәнчә борыгыз: катламнар үзгәрми.';

  @override
  String get capTopTurn =>
      'Киләсе хәрәкәткә әзерләнү өчен өске катламны гына борыгыз.';

  @override
  String capCrossLineUp(String piece, String center) {
    return '$piece кыры $center үзәкнең нәкъ өстенә килгәнче өсне генә борыгыз.';
  }

  @override
  String capCrossDrop(String center) {
    return '$center якны ике тапкыр борыгыз: кыр ак үзәк янына төшә.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Урын дөрес түгел! $piece кырын өскә күтәрү өчен шул якны ике тапкыр борыгыз.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return '$piece кырын өскә күтәрегез: як өскә, өс борыла, як кире аска.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return '$piece кыры әйләнгән. Аны чыгару өчен алгы якны бер тапкыр борыгыз.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return '$piece кыры уң өскә килеп, ак стикеры уңга карагач кадәр өсне генә борыгыз.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Уң якны аска борыгыз: кыр $center үзәге янына күчә.';
  }

  @override
  String get capCrossSideIn =>
      'Алгы якны бер тапкыр борыгыз: кыр урынына төшә, агы аска карый.';

  @override
  String get capCrossSideRestore =>
      'Урнаштырылган кисәкләр урынына кайтсын өчен уң якны кире өскә борыгыз.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return '$piece почмагы $a һәм $b арасындагы үз урыны өстенә килгәнче өсне генә борыгыз.';
  }

  @override
  String get capCornerTuck =>
      'Кертегез: уң як өскә, өс читкә, уң як аска. Ак аска төшә.';

  @override
  String get capCornerRepeat =>
      'Шул ук триггер тагын: һәр тапкыр почмак бераз борыла. Урынны алгы уңда калдырыгыз.';

  @override
  String capCornerPop(String piece) {
    return '$piece почмагы үз урынында кысылып калган. Беренче триггер аны өскә чыгара.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Соңгы триггер: $piece почмагы ак ягы белән аска карап керә!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return '$piece кырының алгы төсе $center үзәк белән туры килгәнче өсне генә борыгыз.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return '1 нче өлеш: $piece кырын читкә алыгыз һәм урынның почмагын өскә күтәрегез.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return '2 нче өлеш: почмакны кире төшерегез, кыр $a-$b урынына керә.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return '$piece кыры үз урынында кысылып калган. Аны этеп чыгару өчен анда өстән теләсә нинди кырны кертегез.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Хәзер $piece кыры өстә: аны тигезләгез һәм элеккечә кертегез.';
  }

  @override
  String get capYellowAimL =>
      'Сары L арткы сулга күрсәтсен өчен өсне генә борыгыз.';

  @override
  String get capYellowAimLine =>
      'Сары сызык сулдан уңга сузылсын өчен өсне генә борыгыз.';

  @override
  String get capYellowDot => 'Нокта: сары үзәк кенә. Бер әйләнеш аны L итә.';

  @override
  String get capYellowL => 'L формасы: бу әйләнеш аны сызыкка әйләндерә.';

  @override
  String get capYellowLine =>
      'Сызык: тагын бер соңгы әйләнеш, һәм сары тәре әзер!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Ике кыр туры килгәнче өсне генә борыгыз, мәсәлән $piece кыры $center белән. Икесе туры килде, булдырдыгыз!';
  }

  @override
  String get capEdgesSwap =>
      'Арткы һәм уң кырлар инде туры килә: кырларны алыштыру алгы белән сулны алыштыра.';

  @override
  String get capEdgesOpposite =>
      'Каршы кырлар гына туры килә. Моннан бер тапкыр алыштырыгыз, аннары ике күрше туры килер.';

  @override
  String capCornersHome(String piece) {
    return '$piece почмагы инде үз урынында. Калган өчесе хәрәкәтләнгәндә аны алгы уңда тотыгыз.';
  }

  @override
  String get capCornersNone =>
      'Үз урынында сары почмак әлегә юк. Моннан бер әйләнеш берсен урынына куя.';

  @override
  String capTwist(String piece) {
    return 'Аскы триггер, ике тапкыр: $piece почмагы бер адымга борыла. Сары өскә чыкканчы парлап кабатлагыз.';
  }

  @override
  String get capTwistKeepGoing =>
      'Дәвам итегез! Аскы өлеш хәзер чуалган кебек; соңгы почмак белән үзе төзәлә.';

  @override
  String get capTwistDone => 'Сары өстә: бу почмак әзер!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return '$piece кыры аста, ләкин дөрес булмаган урында. Аны өскә күтәрегез, $center үзәк өстенә тигезләгез һәм төшерегез.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return '$piece кыры өстә, ләкин агы янга карый. Аны уң өскә китерегез, аннары уң аска, алгы, уң өскә: ул $center үзәге янына төшә.';
  }

  @override
  String get stepCrossWrongSlot => 'Ялгыш урындагы кыр';

  @override
  String get stepCrossFlipped => 'Урынында әйләнгән кыр';

  @override
  String get stepCrossTopSide => 'Ак ян якка карый';

  @override
  String get stepCrossTopSideBody =>
      'Өстәге ак кырның ак стикеры янга караса, ике тапкыр борганда ул әйләнеп утырачак. Аның урынына аның икенче төсе үзәген алга куегыз һәм кыр уң өскә килеп, ак уңга карагач кадәр өсне борыгыз. Аннары уң якны аска, алгы якны бер тапкыр, уң якны кире өскә борыгыз.';

  @override
  String get stepCornersFacing => 'Ак сезгә карый';

  @override
  String get stepCornersStuck => 'Аста кысылган почмак';

  @override
  String get stepMiddleStuck => 'Урынында кысылган кыр';

  @override
  String get stepYellowLine => 'Очрак: сызык';

  @override
  String get stepYellowL => 'Очрак: L формасы';

  @override
  String get stepYellowDot => 'Очрак: нокта';

  @override
  String get stepEdgesAdjacent => 'Ике күрше туры килә';

  @override
  String get stepEdgesOpposite => 'Каршы кырлар туры килә';

  @override
  String get stepCornersTwice => 'Ике тапкыр әйләндерү';

  @override
  String get stepCornersNoneHome => 'Урынында почмак юк';

  @override
  String get stepTwistMore => 'Дүртне сорый торган почмак';

  @override
  String get stepTwoSuneTwice => 'Өстә бер почмак, көзгедәге кебек';

  @override
  String get lessonChallengeTitle => 'Чын куб белән бирем';

  @override
  String lessonChallenge(String stage) {
    return 'Үз кубыгызны бутагыз һәм киләсе дәрескә кадәр аны «$stage» адымына кадәр 5 тапкыр җыегыз!';
  }

  @override
  String get lessonChallengeIntro =>
      'Кубыгызны алыгыз һәм бу дәреснең һәр хәрәкәтен куллар ятлаганчы 5 тапкыр эшләп карагыз.';

  @override
  String get lessonChallengeScan => 'Үз кубигымны сканерлау';

  @override
  String get lessonChallengeOnScreen => 'Экрандагы бутаулы куб';

  @override
  String get lessonShowWord => 'Яңа сүзләрне күрсәтү';

  @override
  String get introAlgorithmsHeading => 'Дәрестәге алгоритмнар';

  @override
  String get lessonReplay => 'Дәресне кабатлау';

  @override
  String get cubeSecretsTitle => 'Куб серләре';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ачылды',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'CubeMentor-да ахырынача караган һәр видео кубның яңа серен ача. Сез ничәсен табарсыз?';

  @override
  String get cubeSecretsCompare =>
      'Дусларыгыз белән чагыштырыгыз — бәлки алар сездән күбрәк сер ачкандыр, һәм сез аларныкына күз сала аласыз!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Сер #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Киләсе сер: #$number';
  }

  @override
  String get cubeSecretsNextBody => 'Монда яңа сер яшеренгән, ул ачылуын көтә.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Сер #$number ачу өчен видео карагыз';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Сер ачылды! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Шәп! Карап чыкканыгыз өчен сез яңа куб серен ачтыгыз!';

  @override
  String get cubeSecretsAwesome => 'Шәп!';

  @override
  String get cubeSecretsNoVideo =>
      'Хәзергә видео юк. Бераздан тагын тырышып карагыз!';

  @override
  String get cubeSecretsAllFound =>
      'Әлегә барлык серләр дә ачылды. Әйләндерүне дәвам итегез!';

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
    return '$total дән $count';
  }

  @override
  String get coachMessyBottom =>
      'Аскы катлам бутаулы күренә — дәвам итегез, ул үзе төзәлә!';

  @override
  String get coachYellowDone => 'Сары як әзер!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Чын җыю: $total дән $number';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Һәр чын җыюдан соң бер йолдыз билгеләгез: $count/$total';
  }

  @override
  String get challengeAllDone => 'Бишесе дә әзер! Сез чын кубчы!';

  @override
  String get holdFlipYellowTitle => 'Сарыны өскә әйләндерегез';

  @override
  String get holdFlipYellowBody =>
      'Бөтен кубны сары үзәк өстә, ак аста булырлык итеп борыгыз. Академиядәге кебек, җыеп бетергәнче шулай тотыгыз.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Ачылган серләр';

  @override
  String get stepTwoFlip => 'Әйләндерегез';

  @override
  String get stepTwoFlipBody =>
      'Ак ягыгыз әзер! Кубны әйләндерегез: ак аста, сары өстә. Хәзер сарысы өскә караган почмакларны санагыз: берсе дә юк, бер яки ике. Алга таба — барысын да сары итә торган бер күңелле хәрәкәт.';

  @override
  String get stepCornersRight => 'Ак уңга карый';

  @override
  String get stepMiddleWrongSlot => 'Ялгыш урындагы кыр';

  @override
  String get stepMiddleWrongSlotBody =>
      'Сарысыз кыр башка кырның урынында утырырга мөмкин. Аны өскә этәрү өчен анда өстән теләсә нинди кырны кертегез, аннары тигезләп, үз урынына куегыз.';

  @override
  String get stepTwistThree => 'Өч почмак борылган';

  @override
  String get stepTwistAll => 'Дүртесе дә борылган';

  @override
  String get stepF2lWhiteUp => 'Ак өскә карый';

  @override
  String get stepF2lWhiteUpBody =>
      'Агы өскә караган почмакны әле кертеп булмый. Урынны күтәрегез, өсне ике тапкыр борыгыз һәм урынны кире төшерегез: хәзер ак янга карый, почмак белән кыр пар булды. Аннары парны кертегез.';

  @override
  String get stepF2lSplit => 'Почмак белән кыр аерым';

  @override
  String get stepF2lSplitBody =>
      'Почмак һәм аның кыры өстә аерым торса, кертер алдыннан аларны кушыгыз. Буш урынны кулланыгыз: күтәрегез, ике кисәкне якынайту өчен өсне борыгыз һәм төшерегез. Пар булып янәшә торгач, кертегез.';

  @override
  String get stepF2lStuck => 'Урында кысылган кисәк';

  @override
  String get stepF2lStuckBody =>
      'Урында кысылып калган яки ялгыш кисәк белән парлашкан почмак яки кыр башта чыгарга тиеш. Кыска кертү хәрәкәте белән аны өскә чыгарыгыз, аннары парлап, башка парлар кебек кертегез.';

  @override
  String get stepOllNoneUp => 'Өстә сары почмак юк';

  @override
  String get stepOllNoneUpBody =>
      'Бер почмак та өстә сары күрсәтми? Алгы сул почмакның сарысы сулга караганчы өсне борыгыз, аннары Sune эшләгез. Яңадан санагыз һәм киләсе Sune өчен тотыгыз: өсте сары бердәнбер почмак алгы сулга куела.';

  @override
  String get stepOllTwoUp => 'Өстә ике сары почмак';

  @override
  String get stepOllTwoUpBody =>
      'Ике почмак өстә сары күрсәтә? Алгы сул почмакның сарысы сезгә караганчы өсне борыгыз, аннары Sune эшләгез. Яңадан санагыз һәм кабатлагыз; иң күбе өч Sune.';

  @override
  String get stepPllDiagonal => 'Фаралар юк';

  @override
  String get stepPllDiagonalBody =>
      'Бер якта да фаралар булмаса, ике диагональ почмак алышынырга тиеш: теләсә кайсы яктан Y-perm эшләгез. Аннары кырларны карагыз: әле әзер булмаса, U-perm белән тәмамлагыз.';

  @override
  String get stepPllUTwice => 'Кырлар кире якка';

  @override
  String get stepPllNoEdge => 'Бер кыр да туры килми';

  @override
  String get stepBigCenterBar => 'Үзәк җыегыз';

  @override
  String get stepBigCenterBarBody =>
      'Ике бертөсле үзәк кисәген таякчыкка кушыгыз, эчке катлам белән аны үз ягына шуышырыгыз, өсне борып, катламны кире кайтарыгыз. Бер үзәк, аннары каршыдагысы, аннары тирәдәге дүртесе.';

  @override
  String get stepLastTwoCenters => 'Соңгы ике үзәк';

  @override
  String get stepLastTwoCentersBody =>
      'Ике үзәк кенә калганда, алар арасында бөтен таякчыкларны алыштырыгыз: эчке катлам белән таякчыкны күтәрегез, өсне ярты әйләнешкә борыгыз һәм кире төшерегез. Калган дүрт үзәк әзер килеш кала.';

  @override
  String get stepEdgeFlipped => 'Әйләнгән канат';

  @override
  String get stepEdgeFlippedBody =>
      'Кайвакыт туры килгән канат әйләнгән була: төсләре ялгыш якка карый һәм алар кушылмый. Башта ул кырны Канат әйләндергеч белән урынында әйләндерегез, аннары гадәттәгечә парлагыз: катлам, алмаштыру, катлам кире.';

  @override
  String get stepParityCorners => 'Ике почмак алышынган';

  @override
  String get stepParityCornersBody =>
      'Өстәге ике почмак кына алышынган кебек, башка берни дә юк? Бу да PLL паритеты. Аларны алда тотыгыз, кыр алмашын төзәтүне эшләгез, уңга күчсеннәр өчен өсне борыгыз һәм T-perm белән тәмамлагыз.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return '$piece кыры урта катламның ялгыш урынында. Аны этеп чыгару өчен анда өстән теләсә нинди кырны кертегез, аннары тигезләп, $a белән $b арасына куегыз.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Өскә караган сары почмак юк. Алгы сул почмакның сарысы сулда күренсен өчен өсне борыгыз, $front сезгә карап торганда, Sune эшләгез.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Ике сары почмак өскә карый. Алгы сул почмакның сарысы сезгә карасын өчен өсне борыгыз, $front сезгә карап торганда, Sune эшләгез.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Өч кыр кире якка әйләнде. Әзер якны артта калдырып, U-perm ны тагын бер тапкыр эшләгез.';

  @override
  String cueEdgeFlipped(String piece) {
    return '$piece канаты әйләнгән һәм әле парлашмый. Кырны Канат әйләндергеч белән урынында әйләндерегез, аннары парлагыз: катлам, алмаштыру, катлам кире.';
  }

  @override
  String get cueParityCorners =>
      'Яшерен PLL паритеты: ике почмак кына алышынган кебек. Аларны алда тотыгыз, кыр алмашын төзәтүне эшләгез, аннары өсне борып, T-perm белән тәмамлагыз.';

  @override
  String capMiddlePopWrong(String piece) {
    return '$piece кыры ялгыш урында. Аны этеп чыгару өчен анда өстән теләсә нинди кырны кертегез.';
  }

  @override
  String get chunkEdgeFlip => 'Канат әйләндергеч';

  @override
  String get holdPillHint => '3D кубикны бу күренешкә кире бору өчен басыгыз';

  @override
  String get algorithmPractice => 'Алгоритмны күнегү';

  @override
  String get algorithmPracticeAgain => 'Тагын күнегү';

  @override
  String lessonExampleDone(int index) {
    return '$index нче мисал әзер — афәрин!';
  }

  @override
  String lessonPracticeDone(int index) {
    return '$index нче күнегү әзер — бик шәп!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Алгы уң почмакны чыгарып, кире урнаштыра: күпчелек алгоритмнар нигезендә яткан дүрт хәрәкәтле үрнәк.';

  @override
  String get algoPurposeRightTrigger =>
      'Алгы уң урын өстендәге почмакны аскы катламга төшерә; дөрес утырганчы кабатлагыз.';

  @override
  String get algoPurposeLeftTrigger =>
      'Алгы сул урын өстендәге почмакны аскы катламга төшерә; дөрес утырганчы кабатлагыз.';

  @override
  String get algoPurposeDownTrigger =>
      'Өске алгы уң почмакны үз урынында бора; сарысы өскә караганчы кабатлагыз.';

  @override
  String get algoPurposeEdgeRight =>
      'Өске алгы кырны урта катламның уң урынына куя.';

  @override
  String get algoPurposeEdgeLeft =>
      'Өске алгы кырны урта катламның сул урынына куя.';

  @override
  String get algoPurposeYellowCross =>
      'Өске кырларны әйләндереп, сары нокта, L яки сызыкны сары тәрегә әйләндерә.';

  @override
  String get algoPurposeSune =>
      'Өч өске почмакны бергә бороп, аскы катламнарны бозмыйча сары ягын тәмамлый.';

  @override
  String get algoPurposeEdgeSwap =>
      'Өске алгы һәм сул кырларны алмаштыра, сары тәренең калганы урынында кала.';

  @override
  String get algoPurposeCornerCycle =>
      'Өч өске почмакны түгәрәк буенча күчерә, алгы уң почмак урынында кала.';

  @override
  String get algoPurposeTPerm =>
      'Янәшә ике өске почмакны (һәм ике өске кырны) аскы катламнарны бозмыйча алмаштыра.';

  @override
  String get algoPurposeTPermTwo =>
      'Янәшә ике өске почмакны аскы катламны бозмыйча алмаштыра.';

  @override
  String get algoPurposeYPerm =>
      'Диагональ буенча каршы ике өске почмакны (һәм ике өске кырны) аскы катламнарны бозмыйча алмаштыра.';

  @override
  String get algoPurposeYPermTwo =>
      'Диагональ буенча каршы ике өске почмакны аскы катламны бозмыйча алмаштыра.';

  @override
  String get algoPurposeUPerm =>
      'Өч өске кырны түгәрәк буенча күчерә, дүрт почмак та урынында кала.';

  @override
  String get algoPurposeCenterBar =>
      'Үзәк кисәкләр рәтен өстән алгы үзәккә шуыштыра, аннары кисемне кире куя.';

  @override
  String get algoPurposeCenterCycle =>
      'Җитмәгән кисәкне кертү өчен өч үзәк кисәкне әйләндерә, әзер үзәкләрне бозмыйча.';

  @override
  String get algoPurposeEdgePair =>
      'Ике туры килгән кыр кисәген бер кырга тоташтырып читкә куя, үзәкләр бозылмый.';

  @override
  String get algoPurposeEdgeLast =>
      'Соңгы ике кырны бер үк вакытта парлый, үзәкләр җыелган килеш кала.';

  @override
  String get algoPurposeEdgeFlip =>
      'Алгы уң кырны үз урынында әйләндерә, кисәкләре парлаша алсын өчен.';

  @override
  String get algoPurposeOllParity =>
      'Бер генә өске кырны әйләндерә, 3×3-та мондый хәл беркайчан да булмый (OLL паритеты).';

  @override
  String get algoPurposeFiveParity =>
      'Парлашмый торган соңгы 5×5 кырын тышкы ике кисәген алмаштырып төзәтә.';

  @override
  String get algoPurposePllParity =>
      'Өске алгы һәм арткы кырларны алмаштыра, 3×3-та мондый алмашу мөмкин түгел (PLL паритеты).';
}
