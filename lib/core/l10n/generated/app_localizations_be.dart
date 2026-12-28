// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class AppLocalizationsBe extends AppLocalizations {
  AppLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Скануйце, збірайце і асвойвайце ўсе кубікі ад 2×2 да 6×6.';

  @override
  String get chooseCubeSize => 'Выберыце свой кубік';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Пачатковец';

  @override
  String get cubeLevel3 => 'Класіка';

  @override
  String get cubeLevel4 => 'Прасунуты';

  @override
  String get cubeLevel5 => 'Эксперт';

  @override
  String get cubeLevel6 => 'Майстар';

  @override
  String get carouselPrevious => 'Папярэдні кубік';

  @override
  String get carouselNext => 'Наступны кубік';

  @override
  String get chooseMode => 'Што хочаце зрабіць?';

  @override
  String get modePlayground => '3D-пляцоўка';

  @override
  String get modePlaygroundDesc =>
      'Круціце слаі, перамешвайце і паўтарайце хады ў 3D.';

  @override
  String get modeScanSolve => 'Скан і зборка';

  @override
  String get modeScanSolveDesc =>
      'Адскануйце кубік камерай і атрымайце рашэнне.';

  @override
  String get modeAcademy => 'Акадэмія';

  @override
  String get modeAcademyDesc =>
      'Вучыцеся крок за крокам на інтэрактыўных уроках.';

  @override
  String get language => 'Мова';

  @override
  String get languageSearch => 'Пошук мовы';

  @override
  String get languageNoResults => 'Ніводная мова не адпавядае запыту.';

  @override
  String playgroundTitle(int size) {
    return 'Пляцоўка $size×$size';
  }

  @override
  String get scramble => 'Перамяшаць';

  @override
  String get reset => 'Скінуць';

  @override
  String get undo => 'Адрабіць';

  @override
  String get speed => 'Хуткасць';

  @override
  String get xray => 'Рэнтген: бачыць кубік наскрозь';

  @override
  String get prime => 'Штрых';

  @override
  String get wide => 'Шырокі';

  @override
  String layer(int index) {
    return 'Слой $index';
  }

  @override
  String get cubeRotations => 'Павароты кубіка';

  @override
  String get play => 'Пуск';

  @override
  String get pause => 'Паўза';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хода',
      many: '$count хадоў',
      few: '$count хады',
      one: '$count ход',
      zero: 'Няма хадоў',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Сабраны';

  @override
  String get scrambled => 'Перамяшаны';

  @override
  String get orbitHint =>
      'Пацягніце рад, каб павярнуць яго · Пацягніце фон, каб агледзець кубік';

  @override
  String get notationPad => 'Кнопкі хадоў';

  @override
  String get solve => 'Сабраць';

  @override
  String get solving => 'Збіраю…';

  @override
  String get solveFast => 'Хуткая зборка';

  @override
  String get solveLearn => 'Вучыцца крок за крокам';

  @override
  String get solveModeGuided => 'З падказкамі (3 слаі)';

  @override
  String get solveModeFast => 'Хутка (аптымальна)';

  @override
  String solveUnavailable(int size) {
    return 'Зборшчык $size×$size з’явіцца ў наступным абнаўленні.';
  }

  @override
  String get solveAlreadySolved => 'Кубік ужо сабраны.';

  @override
  String solveFailed(String reason) {
    return 'Гэты кубік немагчыма сабраць ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'Модуль рашэння недаступны на гэтай прыладзе.';

  @override
  String get solveComplete => 'Сабрана! Выдатная праца.';

  @override
  String solveSummary(int count) {
    return 'Хадоў: $count';
  }

  @override
  String get nextMove => 'Наступны ход';

  @override
  String get previousMove => 'Папярэдні ход';

  @override
  String get halfTurnHalfway =>
      'Выдатна, палова шляху! Павярніце яшчэ раз, каб завяршыць падвойны паварот (180°).';

  @override
  String get wideTurnInner =>
      'Выдатна! Цяпер правядзіце па суседнім унутраным слоі, каб завяршыць шырокі паварот.';

  @override
  String get wideTurnOuter =>
      'Выдатна! Цяпер правядзіце па суседнім вонкавым слоі, каб завяршыць шырокі паварот.';

  @override
  String get wideTurnMore =>
      'Выдатна! Праводзьце па слаях адзін за адным паводле стрэлкі, каб завяршыць шырокі паварот.';

  @override
  String get guideSwipeHint =>
      'Правядзіце па слоі пад стрэлкай у яе кірунку або націсніце «Далей».';

  @override
  String get guideRotateHint =>
      'Павярніце ўвесь кубік, як паказвае стрэлка: націсніце «Далей».';

  @override
  String get guideWrongMove =>
      'Не той паварот, нічога страшнага! Рухайцеся за падсвечанай стрэлкай.';

  @override
  String get guideExit => 'Выйсці з падказак';

  @override
  String get colorWhite => 'белы';

  @override
  String get colorYellow => 'жоўты';

  @override
  String get colorGreen => 'зялёны';

  @override
  String get colorBlue => 'сіні';

  @override
  String get colorRed => 'чырвоны';

  @override
  String get colorOrange => 'аранжавы';

  @override
  String get phaseOptimal2x2 => 'Аптымальнае рашэнне';

  @override
  String get phaseKociemba1 => 'Фаза 1 · Арыентацыя дэталяў';

  @override
  String get phaseKociemba2 => 'Фаза 2 · Завяршэнне кубіка';

  @override
  String get phaseLblCross => 'Белы крыж';

  @override
  String get phaseLblCorners => 'Вуглы першага слоя';

  @override
  String get phaseLblMiddle => 'Рэбры сярэдняга слоя';

  @override
  String get phaseLblYellowCross => 'Жоўты крыж';

  @override
  String get phaseLblYellowEdges => 'Выраўнаваць рэбры жоўтага крыжа';

  @override
  String get phaseLblYellowCorners => 'Расставіць жоўтыя вуглы';

  @override
  String get phaseLblYellowCornersOrient => 'Разгарнуць жоўтыя вуглы';

  @override
  String get crownFirst => 'Першы слой';

  @override
  String get crownSecond => 'Другі слой';

  @override
  String get crownThird => 'Трэці слой';

  @override
  String get crownFirstGoal => 'Белая грань і першы слой';

  @override
  String get crownSecondGoal => 'Сярэдні слой';

  @override
  String get crownThirdGoal => 'Жоўтая грань і апошні слой';

  @override
  String get subStepGoal11 =>
      'Складзіце белы крыж, дзе кожнае белае рабро супадае яшчэ і з колерам суседняга цэнтра.';

  @override
  String get subStepGoal12 =>
      'Устаўце 4 белыя вуглы на іх месцы, каб завяршыць белую грань і ўвесь першы слой.';

  @override
  String get subStepGoal21 =>
      'Устаўце 4 рэбры сярэдняга слоя, не зачапіўшы першы слой.';

  @override
  String get subStepGoal31 => 'Складзіце жоўты крыж на апошнім слоі.';

  @override
  String get subStepGoal32 =>
      'Мяняйце месцамі рэбры жоўтага крыжа, пакуль кожнае не супадзе са сваім бакавым цэнтрам.';

  @override
  String get subStepGoal33 =>
      'Перамясціце 4 жоўтыя вуглы на правільныя месцы, нават калі яны яшчэ павернутыя.';

  @override
  String get subStepGoal34 =>
      'Разгортвайце кожны жоўты вугал на месцы, пакуль усе наклейкі не супадуць і кубік не будзе сабраны.';

  @override
  String get explainOptimal2x2 =>
      'Самае кароткае магчымае рашэнне, знойдзенае пераборам усіх становішчаў 2×2.';

  @override
  String get explainKociemba1 =>
      'Зарыентуйце ўсе дэталі і збярыце рэбры сярэдняга слоя ў сярэднім слоі.';

  @override
  String get explainKociemba2 =>
      'Завяршыце толькі хадамі U, D і паўабаротамі, якія захоўваюць гэту арыентацыю.';

  @override
  String get explainLblOrient =>
      'Павярніце ўвесь кубік так, каб белы цэнтр глядзеў уніз.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Апусціце рабро «$piece» да белага цэнтра так, каб супаў яго бакавы колер.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Рамонак: падыміце рабро «$piece» да жоўтага цэнтра, белым угору, як пялёстак.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Круціце верхні слой, пакуль пялёстак «$piece» не стане дакладна над цэнтрам свайго бакавога колеру.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Павярніце гэту грань двойчы (180°), каб апусціць рабро «$piece» да белага цэнтра: яшчэ адзін прамень белага крыжа.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'Вугал «$piece» затрымаўся не на сваім месцы. Падыміце яго наверх з дапамогай R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Круціце верхні слой, пакуль вугал «$piece» не стане над сваім месцам.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Паўтарайце R U R\' U\', пакуль вугал «$piece» не стане на месца.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'Рабро «$piece» стаіць у сярэднім слоі, але няправільна. Выведзіце яго наверх.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Павярніце верхні слой так, каб бакавы колер рабра «$piece» супаў з яго цэнтрам.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Устаўце рабро «$piece» направа: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Устаўце рабро «$piece» налева: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Павярніце верхні слой, каб падрыхтаваць жоўтую фігуру да наступнага алгарытму.';

  @override
  String get explainLblYellowCrossAlg =>
      'Складзіце жоўты крыж з дапамогай F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Павярніце верхні слой, каб сумясціць жоўтыя рэбры з іх цэнтрамі.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Памяняйце жоўтыя рэбры месцамі з дапамогай R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Перастаўце жоўтыя вуглы па крузе на іх месцы з дапамогай U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Павярніце верхні слой, каб падвесці наступны несабраны жоўты вугал наперад справа.';

  @override
  String get explainLblCornerTwist =>
      'Паўтарайце R\' D\' R D, пакуль жоўты не паглядзіць угору. Ніз у канцы адновіцца сам.';

  @override
  String get explainLblFinalAlign =>
      'Павярніце верхні слой, каб завяршыць кубік.';

  @override
  String scanTitle(int size) {
    return 'Сканаванне $size×$size';
  }

  @override
  String get scanManualInput => 'Увесці колеры ўручную';

  @override
  String get scanUseCamera => 'Сканаваць камерай';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Грань $current з $total';
  }

  @override
  String get faceUp => 'Верхняя грань';

  @override
  String get faceRight => 'Правая грань';

  @override
  String get faceFront => 'Пярэдняя грань';

  @override
  String get faceDown => 'Ніжняя грань';

  @override
  String get faceLeft => 'Левая грань';

  @override
  String get faceBack => 'Задняя грань';

  @override
  String get scanHintFront =>
      'Трымайце кубік любой гранню да сябе. Гэта ваш перад: падчас сканавання няхай угары застаецца тая самая грань.';

  @override
  String get scanHintRight =>
      'Ад пярэдняй грані павярніце ўвесь кубік налева адзін раз, каб на вас глядзела правая грань.';

  @override
  String get scanHintBack =>
      'Ад пярэдняй грані павярніце ўвесь кубік налева двойчы.';

  @override
  String get scanHintLeft =>
      'Ад пярэдняй грані павярніце ўвесь кубік направа адзін раз.';

  @override
  String get scanHintUp =>
      'Ад пярэдняй грані нахіліце верх да сябе, каб ён глядзеў у камеру.';

  @override
  String get scanHintDown =>
      'Ад пярэдняй грані нахіліце ніз да сябе, каб ён глядзеў у камеру.';

  @override
  String get scanAlignHint => 'Пакажыце грань цалкам: здымак зробіцца сам';

  @override
  String get scanCapture => 'Зняць грань';

  @override
  String get scanGlareTip =>
      'Заўважаны водбліск: крыху нахіліце кубік або трымайце тэлефон над ім, каб закрыць святло зверху.';

  @override
  String get scanDimTip =>
      'Занадта цёмна: перайдзіце да ярчэйшага святла або ўключыце ліхтарык.';

  @override
  String get scanTorch => 'Ліхтарык';

  @override
  String get scanGuideLabel =>
      'Падказка сканавання: адсканаваныя грані каляровыя. Націсніце на адсканаваную грань, каб зняць яе зноў.';

  @override
  String get scanTapToRescan =>
      'Націсніце на адсканаваную грань, каб зняць яе зноў.';

  @override
  String get scanCameraMissing => 'На гэтай прыладзе не знойдзена камеры.';

  @override
  String get scanCameraDenied =>
      'Доступ да камеры забаронены. Вы ўсё роўна можаце ўвесці колеры ўручную.';

  @override
  String get scanCameraFailed => 'Не ўдалося запусціць камеру.';

  @override
  String get scanAllGood => 'Усе наклейкі выглядаюць правільна.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count наклейкі выглядаюць няправільна',
      many: '$count наклеек выглядаюць няправільна',
      few: '$count наклейкі выглядаюць няправільна',
      one: '$count наклейка выглядае няправільна',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Нешта не сыходзіцца';

  @override
  String scanIssueColors(int count) {
    return 'Кожны колер павінен сустракацца роўна $count разоў.';
  }

  @override
  String get scanIssueCenters => 'Два цэнтры маюць аднолькавы колер.';

  @override
  String get scanIssuePieces =>
      'Праверце наклейкі, якія мігцяць: іх колеры не спалучаюцца.';

  @override
  String get scanIssueTwist =>
      'Праверце наклейкі, якія мігцяць: адзін вугал, здаецца, павернуты.';

  @override
  String get scanIssueFlip =>
      'Праверце наклейкі, якія мігцяць: адно рабро, здаецца, перавернутае.';

  @override
  String get scanIssueParity =>
      'Праверце наклейкі, якія мігцяць: дзве дэталі, здаецца, памяняліся месцамі.';

  @override
  String get scanIssueUnavailable =>
      'Праверка колераў недаступная на гэтай прыладзе.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count наклейкі было цяжка распазнаць: зірніце на іх.',
      many: '$count наклеек было цяжка распазнаць: зірніце на іх.',
      few: '$count наклейкі было цяжка распазнаць: зірніце на іх.',
      one: '$count наклейку было цяжка распазнаць: зірніце на яе.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Націсніце на наклейку, каб змяніць яе колер · Утрымлівайце, каб адкрыць палітру';

  @override
  String get scanRescanFace => 'Сканаваць грань зноў';

  @override
  String get scanCancelRescan => 'Назад да колераў';

  @override
  String get scanPaletteTitle => 'Выберыце колер';

  @override
  String get scanOpen3d => 'Адкрыць у 3D';

  @override
  String get scanRestart => 'Пачаць спачатку';

  @override
  String get modeTimer => 'Хуткасны таймер';

  @override
  String get modeTimerDesc =>
      'Скрамблы, агляд, сярэднія вынікі і асабістыя рэкорды.';

  @override
  String get modeDaily => 'Штодзённы выклік';

  @override
  String get modeDailyDesc => 'Новы скрамбл кожны дзень. Не перарывайце серыю.';

  @override
  String get modePatterns => 'Бібліятэка ўзораў';

  @override
  String get modePatternsDesc => 'Шахматніцы, суперфліп і іншае, усё ў 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серыя: $count дня',
      many: 'Серыя: $count дзён',
      few: 'Серыя: $count дні',
      one: 'Серыя: $count дзень',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Акадэмія';

  @override
  String academyProgress(int done, int total) {
    return 'Завершана ўрокаў: $done з $total';
  }

  @override
  String get lessonAdvanced => 'Прасунуты';

  @override
  String get lessonNext => 'Далей';

  @override
  String get lessonPrevious => 'Назад';

  @override
  String get lessonFinish => 'Завяршыць урок';

  @override
  String get lessonComplete => 'Урок завершаны!';

  @override
  String get lessonNextLesson => 'Наступны ўрок';

  @override
  String get lessonBackToAcademy => 'Назад у Акадэмію';

  @override
  String get lessonTryIt =>
      'Ваша чарга: правядзіце па слоі, які паказвае стрэлка, або націсніце «Далей».';

  @override
  String get lessonLookAround =>
      'Пацягніце фон, каб разгледзець кубік з усіх бакоў.';

  @override
  String holdPrompt(String top, String front) {
    return 'Трымайце кубік так: цэнтр «$top» угары, цэнтр «$front» да вас.';
  }

  @override
  String get trackBeginner => '3×3 для пачаткоўцаў: слой за слоем';

  @override
  String get trackCfop => 'Знаёмства з CFOP';

  @override
  String get trackTwoByTwo => '2×2 для пачаткоўцаў';

  @override
  String get trackBigCubes => 'Вялікія кубікі: рэдукцыя і парытэт';

  @override
  String moveSentence(String layer, String direction) {
    return 'Павярніце $layer $direction';
  }

  @override
  String get moveFaceR => 'правую грань';

  @override
  String get moveFaceL => 'левую грань';

  @override
  String get moveFaceU => 'верхнюю грань';

  @override
  String get moveFaceD => 'ніжнюю грань';

  @override
  String get moveFaceF => 'пярэднюю грань';

  @override
  String get moveFaceB => 'заднюю грань';

  @override
  String moveLayerInner(int depth, String face) {
    return 'слой $depth, лічачы ад грані: $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face (на глыбіню $depth слаёў)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'слаі $near–$far, лічачы ад грані: $face';
  }

  @override
  String get moveLayerMiddle => 'сярэдні слой';

  @override
  String get moveDirUp => 'угору';

  @override
  String get moveDirDown => 'уніз';

  @override
  String get moveDirLeft => 'налева';

  @override
  String get moveDirRight => 'направа';

  @override
  String get moveDirClockwise => 'па гадзіннікавай стрэлцы';

  @override
  String get moveDirCounter => 'супраць гадзіннікавай стрэлкі';

  @override
  String get moveDirBackClockwise =>
      'па гадзіннікавай стрэлцы, калі глядзець ззаду';

  @override
  String get moveDirBackCounter =>
      'супраць гадзіннікавай стрэлкі, калі глядзець ззаду';

  @override
  String get moveDirHalf => 'на паўабарота (двойчы)';

  @override
  String get moveRotateX => 'Нахіліце ўвесь кубік: перад ідзе ўгору';

  @override
  String get moveRotateXPrime => 'Нахіліце ўвесь кубік: перад ідзе ўніз';

  @override
  String get moveRotateX2 => 'Перавярніце ўвесь кубік: перад ідзе назад';

  @override
  String get moveRotateY => 'Павярніце ўвесь кубік: перад ідзе налева';

  @override
  String get moveRotateYPrime => 'Павярніце ўвесь кубік: перад ідзе направа';

  @override
  String get moveRotateY2 =>
      'Павярніце ўвесь кубік на паўабарота: зад становіцца спераду';

  @override
  String get moveRotateZ =>
      'Перакаціце ўвесь кубік па гадзіннікавай стрэлцы: верх ідзе направа';

  @override
  String get moveRotateZPrime =>
      'Перакаціце ўвесь кубік супраць гадзіннікавай стрэлкі: верх ідзе налева';

  @override
  String get moveRotateZ2 =>
      'Перавярніце ўвесь кубік дагары нагамі: верх ідзе ўніз';

  @override
  String get phaseReductionCenters => 'Цэнтры';

  @override
  String get phaseReductionEdges => 'Спарванне рэбраў';

  @override
  String get phaseReductionEdgeParity => 'Парытэт рэбраў';

  @override
  String get phaseReductionOllParity => 'Парытэт OLL';

  @override
  String get phaseReductionPllParity => 'Парытэт PLL';

  @override
  String get explainReductionCenterBlock =>
      'Павароты ўнутраных слаёў, якія ставяць на месца адразу некалькі цэнтраў.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Вярніце цэнтральную дэталь «$piece» на яе грань 3-цыклам, які не чапае гатовых цэнтраў.';
  }

  @override
  String get explainReductionParityCenters =>
      'Аднавіце цэнтры, зрушаныя паваротам для парытэту.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Злучыце рэберныя дэталі «$piece» 3-цыклам; цэнтры застаюцца сабранымі.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Апошнія рэбры нельга спарыць толькі 3-цыкламі (парытэт рэбраў). Адзін паварот унутранага слоя гэта выпраўляе.';

  @override
  String get explainReductionOllParity =>
      'Парытэт OLL: адно рабро перавернутае, чаго на 3×3 не бывае. Гэты алгарытм пераварочвае яго назад.';

  @override
  String get explainReductionPllParity =>
      'Парытэт PLL: два рэбры памяняліся месцамі, на 3×3 гэта немагчыма. Гэты алгарытм вяртае іх.';

  @override
  String get patternsTitle => 'Бібліятэка ўзораў';

  @override
  String get patternsHint =>
      'Націсніце на ўзор, каб паглядзець яго, а потым паўтарыце на сваім кубіку.';

  @override
  String get patternCheckerboard => 'Шахматніца';

  @override
  String get patternCubeInCube => 'Кубік у кубіку';

  @override
  String get patternSuperflip => 'Суперфліп';

  @override
  String get patternDots => 'Кропкі';

  @override
  String get patternCross => 'Крыж';

  @override
  String get patternPython => 'Пітон';

  @override
  String get phasePattern => 'Складзіце ўзор';

  @override
  String get explainPatternStep =>
      'Паўтарайце кожны ход на сваім кубіку. Націсніце «Сабраць», каб вярнуць яго да звычайнага выгляду.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Хуткасны таймер';

  @override
  String get timerHoldToStart => 'Утрымлівайце, потым адпусціце, каб пачаць';

  @override
  String get timerReleaseToStart => 'Адпусціце, каб пачаць';

  @override
  String get timerTapToStop => 'Націсніце дзе заўгодна, каб спыніць';

  @override
  String get timerInspectionToggle => 'Агляд 15 с';

  @override
  String get timerLoadingScramble => 'Ствараю скрамбл…';

  @override
  String get timerPb => 'Лепшы';

  @override
  String get timerSolves => 'Зборкі';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Выдаліць';

  @override
  String get timerHistory => 'Гісторыя';

  @override
  String get timerNoSolves => 'Зборак яшчэ няма. Перамяшайце кубік і наперад!';

  @override
  String get timerNewPb => 'Новы асабісты рэкорд!';

  @override
  String get timerClearHistory => 'Ачысціць гісторыю';

  @override
  String get timerScrambleHint =>
      'Трымайце белы ўгары, зялёны спераду і перамяшайце:';

  @override
  String get dailyTitle => 'Штодзённы выклік';

  @override
  String dailyFor(String date) {
    return 'Выклік на $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Лепшая серыя: $count';
  }

  @override
  String get dailyDone => 'На сёння ўсё! Вяртайцеся заўтра.';

  @override
  String get dailyNotDone =>
      'Збярыце сённяшні скрамбл, каб не перарваць серыю.';

  @override
  String get dailySolveVirtual => 'Сабраць на 3D-кубіку';

  @override
  String get dailyTimeIt => 'Засекчы час на сваім кубіку';

  @override
  String get dailyHint => 'Падказка';

  @override
  String dailyHintText(String moves) {
    return 'Пачніце з белага крыжа: $moves';
  }

  @override
  String get dailyHintFailed => 'Зараз падказка недаступная.';

  @override
  String get lessonBasics => 'Знаёмства з кубікам';

  @override
  String get lessonBasicsDesc => 'Дэталі, грані і назвы хадоў.';

  @override
  String get stepBasicsPieces => 'Тры віды дэталяў';

  @override
  String get stepBasicsPiecesBody =>
      'Цэнтры ніколі не рухаюцца і задаюць колер кожнай грані. Рэбры маюць два колеры, вуглы — тры. Сабраць кубік азначае паставіць кожнае рабро і кожны вугал побач з цэнтрамі іх колераў.';

  @override
  String get stepBasicsFaces => 'Шэсць літар граняў';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F і B — гэта правая, левая, верхняя, ніжняя, пярэдняя і задняя грані. Сама літара азначае чвэрць абароту па гадзіннікавай стрэлцы, калі глядзець прама на гэту грань.';

  @override
  String get stepBasicsPrime => 'Штрых і падвойныя павароты';

  @override
  String get stepBasicsPrimeBody =>
      'Апостраф (R\') азначае паварот у іншы бок, супраць гадзіннікавай стрэлкі. Двойка (U2) — гэта паўабарота: два чвэрцьабароты.';

  @override
  String get stepCrossGoal => 'Мэта';

  @override
  String get stepCrossGoalBody =>
      'Трымайце жоўты ўгары, а зялёны да сябе. Спачатку збярыце чатыры белыя рэбры вакол жоўтага цэнтра, белым угору, як пялёсткі кветкі. Потым кожнае апускаецца да белага цэнтра так, каб яго бакавы колер супадаў з суседнім цэнтрам.';

  @override
  String get stepCrossTop => 'Рабро ўгары';

  @override
  String get stepCrossTopBody =>
      'Белае рабро ўгары, белым угору, — гэта пялёстак рамонка. Круціце верх, пакуль яго бакавы колер не стане дакладна над цэнтрам таго самага колеру, а потым павярніце гэту грань двойчы (180°), каб апусціць яго да белага цэнтра.';

  @override
  String get stepCrossMiddle => 'Рабро пасярэдзіне';

  @override
  String get stepCrossMiddleBody =>
      'Рабро, якое затрымалася ў сярэднім слоі, спачатку ідзе ўгору: павярніце яго бок угору, адвядзіце верх убок і павярніце бок назад, каб ужо пастаўленыя дэталі засталіся на месцы. Цяпер гэта пялёстак угары: выраўнуйце яго і павярніце грань двойчы.';

  @override
  String get stepCornersInsert => 'Над сваім месцам';

  @override
  String get stepCornersInsertBody =>
      'Круціце верх, пакуль белы вугал не стане дакладна над сваім месцам, паміж двума цэнтрамі яго бакавых колераў. Тут хопіць аднаго павароту верху і R U\' R\': U ставіць вугал над месцам, а R U\' R\' заводзіць яго ўнутр, белым уніз.';

  @override
  String get stepCornersRepeat => 'Белы глядзіць угору';

  @override
  String get stepCornersRepeatBody =>
      'Трымайце месца спераду справа і паўтарайце R U R\' U\', пакуль белы не паглядзіць уніз: адзін раз, калі белы глядзіць направа, тройчы, калі ўгору, пяць разоў, калі на вас. Верх тым часам выглядае бязладна, але потым усё стане на месца.';

  @override
  String get stepMiddleRight => 'Рабро направа';

  @override
  String get stepMiddleRightBody =>
      'Знайдзіце ўгары рабро без жоўтага. Круціце верх, пакуль яго пярэдні колер не супадзе з цэнтрам, які глядзіць на вас. Калі верхні колер супадае з правым цэнтрам, адпраўце рабро направа: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Рабро налева';

  @override
  String get stepMiddleLeftBody =>
      'Калі ж верхні колер супадае з левым цэнтрам, скарыстайцеся люстраным варыянтам: U\' L\' U L U F U\' F\'. Белы слой кожны раз вяртаецца цэлым.';

  @override
  String get stepYellowCross => 'Адзін алгарытм';

  @override
  String get stepYellowCrossBody =>
      'Глядзіце толькі на жоўтыя рэбры ўгары. Трымайце L ззаду злева, а лінію злева направа, і выканайце F R U R\' U\' F\'. Лініі патрэбны адзін раз, літары L — два, кропцы — да трох.';

  @override
  String get stepYellowEdges => 'Сумясціце рэбры';

  @override
  String get stepYellowEdgesBody =>
      'Круціце верх, пакуль два рэбры не супадуць са сваімі бакавымі цэнтрамі. Калі адно ззаду, а другое справа, R U R\' U R U2 R\' U мяняе месцамі пярэдняе і левае рэбры.';

  @override
  String get stepPlaceCorners => 'Адзін цыкл';

  @override
  String get stepPlaceCornersBody =>
      'Вугал дома, калі яго колеры супадаюць з трыма цэнтрамі вакол, нават калі ён павернуты. Трымайце такі вугал спераду справа: U R U\' L\' U R\' U\' L перасоўвае астатнія тры па крузе. Паўтарайце, пакуль усе чатыры не стануць дома.';

  @override
  String get stepTwistCorners => 'Два вуглы павернутыя';

  @override
  String get stepTwistCornersBody =>
      'Трымаючы несабраны вугал спераду справа, паўтарайце R\' D\' R D парамі, пакуль жоўты не будзе ўгары, а потым круціце толькі верх, каб падвесці наступны. Ніз выглядае разабраным аж да апошняга вугла: не спыняйцеся.';

  @override
  String get lessonCfopIntro => 'Што такое CFOP?';

  @override
  String get lessonCfopIntroDesc => 'Крыж, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Чатыры этапы';

  @override
  String get stepCfopOverviewBody =>
      'Спідкуберы збіраюць крыж, потым аб’ядноўваюць кожны вугал першага слоя з яго сярэднім рабром (F2L), арыентуюць апошні слой (OLL) і нарэшце перастаўляюць яго дэталі (PLL).';

  @override
  String get stepCfopCross => 'Сплануйце крыж на тры хады';

  @override
  String get stepCfopCrossTwo => 'Сплануйце крыж на два хады';

  @override
  String get stepCfopCrossBody =>
      'У CFOP крыж плануюць падчас агляду і складаюць знізу прыкладна за восем хадоў.';

  @override
  String get lessonF2l => 'Асновы F2L';

  @override
  String get lessonF2lDesc => 'Аб’яднайце вугал з яго рабром.';

  @override
  String get stepF2lRight => 'Устаўце пару';

  @override
  String get stepF2lRightBody =>
      'Калі вугал і яго рабро стаяць побач угары, падвядзіце іх над іх месца і ўстаўце разам.';

  @override
  String get stepF2lLeft => 'Пара для левай рукі';

  @override
  String get stepF2lLeftBody =>
      'Той самы выпадак з іншага боку — люстраны: U\' L\' U L. Паварот кубіка (y) дазваляе працаваць зручнейшай рукой.';

  @override
  String get lessonOll => 'OLL у два крокі';

  @override
  String get lessonOllDesc => 'Зрабіце верх жоўтым.';

  @override
  String get stepOllSune => 'Адзін жоўты вугал угары';

  @override
  String get stepOllSuneBody =>
      'Калі адзін жоўты вугал глядзіць угору спераду злева, Sune (R U R\' U R U2 R\') арыентуе астатнія тры. Большасць іншых выпадкаў рашаюць Sune і яго люстэрка.';

  @override
  String get lessonPll => 'PLL у два крокі';

  @override
  String get lessonPllDesc => 'Завяршыце кубік.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm мяняе месцамі два вуглы і два рэбры. Ён ставіць вуглы на месца: трымайце два вуглы, якія трэба памяняць, справа.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Калі вуглы гатовыя, U-perm перастаўляе па крузе тры рэбры. Трымайце сабраны бок ззаду.';

  @override
  String get lessonTwoFirst => 'Складзіце белы бок';

  @override
  String get lessonTwoFirstDesc => 'Складзіце адзін бок з узгодненымі вугламі.';

  @override
  String get stepTwoIntro => 'Толькі вуглы';

  @override
  String get stepTwoIntroBody =>
      '2×2 — гэта толькі восем вуглоў: ні рэбраў, ні цэнтраў. Складзіце белы слой знізу так, каб суседнія бакавыя колеры супадалі, а потым завяршыце адным шляхам: Sune для жоўтага верху, далей T-perm або Y-perm.';

  @override
  String get lessonTwoOll => 'Зрабіце верх жоўтым';

  @override
  String get lessonTwoOllDesc =>
      'Перавярніце кубік, а потым адзін вясёлы ход, пакуль увесь верх не стане жоўтым.';

  @override
  String get lessonTwoPbl => 'Памяняйце апошнія вуглы';

  @override
  String get lessonTwoPblDesc => 'Адзін абмен завяршае ўвесь кубік.';

  @override
  String get stepTwoAdjacent => 'Абмен суседніх';

  @override
  String get stepTwoAdjacentBody =>
      'Фары — гэта дзве аднолькавыя верхнія наклейкі на адным баку. Круціце верх, пакуль фары не апынуцца злева, каб два вуглы для абмену былі справа, а потым выканайце T-perm.';

  @override
  String get stepTwoDiagonal => 'Абмен па дыяганалі';

  @override
  String get stepTwoDiagonalBody =>
      'Калі фар няма нідзе, трэба памяняць два вуглы па дыяганалі: выканайце Y-perm з любога боку, а потым павярніце верх, каб усё выраўнаваць.';

  @override
  String get lessonBigIntro => 'Дэталі вялікіх кубікаў';

  @override
  String get lessonBigIntroDesc => 'Цэнтры, крылы і ўнутраныя слаі.';

  @override
  String get stepBigPieces => 'Няма нерухомых цэнтраў';

  @override
  String get stepBigPiecesBody =>
      'На 4×4 кожная грань мае чатыры цэнтральныя дэталі, якія рухаюцца, а кожнае рабро складаецца з двух крылаў. Ніводзін цэнтр не замацаваны, таму звярайце парадак колераў па вугле: белы насупраць жоўтага, сіні насупраць зялёнага, чырвоны насупраць аранжавага.';

  @override
  String get stepBigSlices => 'Шырокія і ўнутраныя павароты';

  @override
  String get stepSlicesInner => 'Унутраныя павароты на дзвюх гранях';

  @override
  String get stepBigSlicesBody =>
      'Rw паварочвае два правыя слаі разам. 2R паварочвае толькі другі слой справа. Гэтыя павароты рухаюць цэнтры і крылы.';

  @override
  String get lessonBigCenters => 'Цэнтры';

  @override
  String get lessonBigCentersDesc => 'Згрупуйце цэнтральныя дэталі.';

  @override
  String get stepBigCenterCycle => '3-цыкл цэнтраў';

  @override
  String get stepBigCenterCycleBody =>
      'Гэты камутатар перамяшчае роўна тры цэнтральныя дэталі і не чапае астатніх, таму гатовыя цэнтры застаюцца гатовымі. Выкарыстоўвайце яго, калі адна заблукалая дэталь не становіцца ў палоску.';

  @override
  String get lessonBigEdges => 'Спарванне рэбраў';

  @override
  String get lessonBigEdgesDesc => 'Злучыце крылы ў цэлыя рэбры.';

  @override
  String get lessonBigSolve => 'Збярыце 4×4 як 3×3';

  @override
  String get lessonBigSolveDesc => 'Завяршыце слой за слоем, як 3×3.';

  @override
  String get introGoalBigSolve =>
      'Збярыце рэдукаваны 4×4 як 3×3, слой за слоем, толькі вонкавымі паваротамі.';

  @override
  String get introHowBigSolve =>
      'Адгэтуль толькі вонкавыя павароты, інакш спараныя рэбры раз’яднаюцца.\nБелы крыж і вуглы, сярэдні слой, потым жоўты.\nУ канцы адно рабро перавернутае або дзве дэталі памяняліся? Гэта парытэт: яго выпраўляе наступны ўрок.';

  @override
  String get introHoldBigSolve =>
      'Колер першага слоя знізу, дакладна як на 3×3; вугал, які трэба ўставіць, спераду справа.';

  @override
  String get introWhyBigSolve =>
      'Унутраныя павароты зноў раз’ядналі б цэнтры і рэбры; вонкавыя рухаюць кожны блок як адну дэталь 3×3.';

  @override
  String get stepBigAsThree => 'Цяпер гэта 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Калі цэнтры і рэбры гатовыя, 4×4 паводзіць сябе як вялікі 3×3. Выкарыстоўвайце толькі вонкавыя павароты і ідзіце слой за слоем: белы крыж і вуглы, сярэдні слой, потым жоўты. На 4×4 няма нерухомага цэнтра: колер кожнай грані паказваюць сабраныя вамі блокі 2×2.';

  @override
  String get stepBigEdgePair => 'Спарыць і аднавіць';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' сумяшчае два аднолькавыя крылы, R U R\' F R\' F\' R падстаўляе няспаранае рабро, а Uw вяртае цэнтры. Заўсёды закрывайце адкрыты слой.';

  @override
  String get lessonBigParity => 'Парытэт';

  @override
  String get lessonBigParityDesc => 'Парытэт OLL і PLL на цотных кубіках.';

  @override
  String get stepBigOllParity => 'Парытэт OLL';

  @override
  String get stepBigOllParityBody =>
      'Адно перавернутае рабро немагчымае на 3×3: гэта парытэт OLL, а не памылка. Трымайце яго спераду верхняга слоя і выканайце доўгі алгарытм. Ён таксама мяняе месцамі левае і правае верхнія рэбры і два вуглы; гэта выправяць апошнія крокі 3×3.';

  @override
  String get stepBigPllParity => 'Парытэт PLL';

  @override
  String get stepBigPllParityBody =>
      'У канцы два рэбры памяняліся месцамі, і ніводзін алгарытм 3×3 не падыходзіць? Гэта парытэт PLL. Трымайце іх спераду і ззаду верхняга слоя: 2R2 U2 2R2 Uw2 2R2 2U2 мяняе іх.';

  @override
  String get introGoalHeading => 'Якая мэта?';

  @override
  String get introHowHeading => 'Як гэта зрабіць?';

  @override
  String get introHoldHeading => 'Як трымаць';

  @override
  String get introWhyHeading => 'Чаму гэта працуе';

  @override
  String get introStart => 'Зразумела, пачаць крок за крокам';

  @override
  String get introDontShowAgain => 'Больш не паказваць аўтаматычна';

  @override
  String get introShowGoal => 'Паказаць мэту';

  @override
  String get introStateStart => 'Пачатак';

  @override
  String get introStateGoal => 'Мэта';

  @override
  String get introPlayMorph => 'Паказаць шлях ад пачатку да мэты';

  @override
  String get introGoalBasics =>
      'Навучыцеся чытаць кубік: яго дэталі, шэсць граняў і тое, як літары хадоў іх паварочваюць.';

  @override
  String get introGoalCross =>
      'Складзіце знізу белы плюс, дзе кожнае белае рабро супадае яшчэ і з колерам суседняга цэнтра.';

  @override
  String get introGoalCorners =>
      'Устаўце чатыры белыя вуглы, каб завяршыць увесь першы слой: белая грань і ўзгодненыя бакавыя колеры.';

  @override
  String get introGoalMiddle =>
      'Пастаўце чатыры рэбры сярэдняга слоя, каб былі сабраныя першыя два слаі.';

  @override
  String get introGoalYellowCross =>
      'Складзіце ўгары жоўты плюс; бакавым колерам яшчэ не абавязкова супадаць.';

  @override
  String get introGoalYellowEdges =>
      'Сумясціце кожнае рабро жоўтага крыжа з колерам цэнтра на яго баку.';

  @override
  String get introGoalYellowCorners =>
      'Перамясціце кожны жоўты вугал на яго месца, нават калі ён яшчэ павернуты.';

  @override
  String get introGoalTwistCorners =>
      'Разгарніце жоўтыя вуглы правільна, каб увесь кубік быў сабраны.';

  @override
  String get introGoalCfopIntro =>
      'Паглядзіце на план спідкубераў: крыж, першыя два слаі, потым апошні слой у два крокі.';

  @override
  String get introGoalF2l =>
      'Устаўляйце кожны белы вугал разам з яго сярэднім рабром, збіраючы два слаі адначасова.';

  @override
  String get introGoalOll =>
      'Зрабіце ўсю верхнюю грань жоўтай за адзін-два алгарытмы.';

  @override
  String get introGoalPll =>
      'Расстаўце дэталі апошняга слоя па месцах, каб завяршыць кубік.';

  @override
  String get introGoalTwoFirst => 'Складзіце адзін поўны белы слой на 2×2.';

  @override
  String get introGoalTwoOll => 'Зрабіце верхнюю грань 2×2 цалкам жоўтай.';

  @override
  String get introGoalTwoPbl =>
      'Пастаўце апошнія вуглы на месца адным T-perm або Y-perm, а потым выраўнуйце верх, каб сабраць 2×2.';

  @override
  String get introGoalBigIntro =>
      'Пазнаёмцеся з 4×4: цэнтры, пары рэбраў і вуглы і хады, якія іх паварочваюць.';

  @override
  String get introGoalBigCenters =>
      'Збярыце цэнтральныя дэталі кожнай грані ў адзін суцэльны блок колеру.';

  @override
  String get introGoalBigEdges =>
      'Спарце аднолькавыя рэберныя дэталі, каб кожнае рабро выглядала як адно рабро 3×3.';

  @override
  String get introGoalBigParity =>
      'Выпраўце два выпадкі 4×4, якіх на 3×3 не бывае: адно перавернутае рабро (парытэт OLL) або два перастаўленыя рэбры (парытэт PLL).';

  @override
  String get introHowBasics =>
      'Цэнтры ніколі не рухаюцца, таму яны паказваюць колер кожнай грані.\nКожная літара паварочвае адну грань на чвэрць абароту па гадзіннікавай стрэлцы.\nАпостраф (\') паварочвае яе назад, а 2 — двойчы.';

  @override
  String get introHoldBasics =>
      'Як вам зручна: цэнтры застаюцца на месцы, таму колеры заўсёды падкажуць, дзе якая грань.';

  @override
  String get introWhyBasics =>
      'Кожны алгарытм — гэта проста рад такіх літар, таму ўмець іх чытаць — першы навык.';

  @override
  String get introHowCross =>
      'Падыміце кожнае белае рабро наверх, белым угору, вакол жоўтага цэнтра, як пялёсткі кветкі.\nКруціце верх, пакуль бакавы колер пялёстка не стане над сваім цэнтрам.\nПавярніце гэту грань двойчы, каб апусціць пялёстак; паўтарыце для ўсіх чатырох.';

  @override
  String get introHoldCross =>
      'Жоўты цэнтр угары, белы знізу, на працягу ўсяго этапу. Каб выраўнаваць пялёстак, круціце верхні слой, а не кубік.';

  @override
  String get introWhyCross =>
      'Калі белы глядзіць угору, два павароты пярэдняй грані ставяць рабро да белага цэнтра, белым уніз і ўжо ў колер свайго боку.';

  @override
  String get introHowCorners =>
      'Круціце верх, пакуль белы вугал не стане над сваім пустым месцам, і трымайце гэта месца спераду справа.\nПаўтарайце R U R\' U\': адзін раз, калі белы глядзіць направа, тройчы, калі ўгору, пяць, калі на вас.\nЗрабіце тое самае з астатнімі трыма вугламі.';

  @override
  String get introHoldCorners =>
      'Белы знізу, жоўты ўгары. Вугал спераду справа, дакладна над сваім месцам.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' падымае месца і вяртае яго: кожны раз вугал крыху разгортваецца, пакуль белы не паглядзіць уніз, а крыж застаецца цэлым.';

  @override
  String get introHowMiddle =>
      'Знайдзіце ўгары рабро без жоўтага і сумясціце яго пярэдні колер з цэнтрам пад ім.\nВерхні колер падкажа, куды яно ідзе: направа ці налева.\nАдпраўце яго ўстаўкай на 8 хадоў; белы слой кожны раз вяртаецца.';

  @override
  String get introHoldMiddle =>
      'Белы знізу, жоўты ўгары. Рабро спераду, яго пярэдні колер супадае з цэнтрам пад ім.';

  @override
  String get introWhyMiddle =>
      'Устаўка адводзіць месца ўбок, заводзіць рабро і вяртае белы слой. Рабро з жоўтым павінна быць угары, а не пасярэдзіне.';

  @override
  String get introHowYellowCross =>
      'Глядзіце толькі на жоўтыя рэбры ўгары: кропка, L або лінія.\nТрымайце L ззаду злева, лінію злева направа, і выканайце F R U R\' U\' F\'.\nЛініі патрэбны адзін раз, літары L — два, кропцы — да трох.';

  @override
  String get introHoldYellowCross =>
      'Белы знізу, жоўты ўгары. L ззаду злева, лінія злева направа; кропка як заўгодна.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' кожны раз пераварочвае два верхнія рэбры, не чапаючы першых двух слаёў.';

  @override
  String get introHowYellowEdges =>
      'Круціце верх, пакуль два рэбры не супадуць са сваімі бакавымі цэнтрамі.\nТрымайце іх ззаду і справа і выканайце R U R\' U R U2 R\' U.\nКалі ўзгодненыя рэбры насупраць адно аднаго, спачатку выканайце гэта адзін раз з любога боку.';

  @override
  String get introHoldYellowEdges =>
      'Жоўты ўгары. Адно ўзгодненае рабро ззаду, другое справа.';

  @override
  String get introWhyYellowEdges =>
      'Гэты алгарытм рухае толькі верхнія дэталі, таму першыя два слаі заўсёды вяртаюцца.';

  @override
  String get introHowYellowCorners =>
      'Вугал дома, калі яго колеры супадаюць з трыма цэнтрамі вакол, нават калі ён павернуты.\nТрымайце такі вугал спераду справа.\nU R U\' L\' U R\' U\' L перастаўляе астатнія тры па крузе; паўтарайце, пакуль усе чатыры не стануць на месцы.';

  @override
  String get introHoldYellowCorners =>
      'Жоўты ўгары. Вугал, які ўжо дома, спераду справа; калі такога няма — любы.';

  @override
  String get introWhyYellowCorners =>
      'Алгарытм рухае тры вуглы па крузе і пакідае на месцы той, што спераду справа, таму кожнае паўтарэнне вяртае дадому больш вуглоў.';

  @override
  String get introHowTwistCorners =>
      'Трымайце несабраны вугал спераду справа.\nПаўтарайце R\' D\' R D парамі, пакуль яго жоўты не паглядзіць угору.\nДля наступнага круціце толькі верх; ніз адновіцца з апошнім вуглом.';

  @override
  String get introHoldTwistCorners =>
      'Жоўты ўгары, вугал, які разгортваеце, спераду справа. Паміж вугламі круціце толькі верх, а не ўвесь кубік.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D разгортвае вугал і перамешвае ніз, але ніз вернецца, калі ўсе вуглы будуць разгорнутыя. Калі спыніцца на паўдарозе, ён застанецца разабраным.';

  @override
  String get introHowCfopIntro =>
      'Крыж: чатыры рэбры, спланаваныя падчас агляду.\nF2L: кожны вугал ідзе на месца разам са сваім рабром.\nOLL робіць верх жоўтым, а PLL расстаўляе дэталі па месцах.';

  @override
  String get introHoldCfopIntro =>
      'Спідкуберы складаюць крыж знізу, каб падчас паваротаў бачыць наступныя дэталі.';

  @override
  String get introWhyCfopIntro =>
      'Збіраць вугал разам з рабром — вялікая эканомія хадоў, а распазнаванне выпадкаў замяняе спробы наўздагад.';

  @override
  String get introHowF2l =>
      'Знайдзіце ў верхнім слоі вугал і адпаведнае яму рабро.\nАб’яднайце іх у пару над іх месцам.\nУстаўце пару за тры-чатыры хады.';

  @override
  String get introHoldF2l =>
      'Крыж знізу. Месца пары спераду справа або спераду злева для люстранога выпадку.';

  @override
  String get introWhyF2l =>
      'Спараныя вугал і рабро становяцца на месца разам, таму растуць адразу два слаі, а не па адной дэталі.';

  @override
  String get introHowOll =>
      'Спачатку жоўты крыж: F R U R\' U\' F\'.\nПотым зарыентуйце вуглы, напрыклад з дапамогай Sune.\nРаспазнавайце выпадак па жоўтым, які бачыце.';

  @override
  String get introHoldOll =>
      'Жоўты ўгары. Для Sune адзіны вугал, які глядзіць жоўтым угору, павінен быць спераду злева.';

  @override
  String get introWhyOll =>
      'Калі спачатку зарыентаваць апошні слой, а потым пераставіць яго дэталі, алгарытмаў трэба зусім няшмат.';

  @override
  String get introHowPll =>
      'Верх ужо цалкам жоўты.\nT-perm мяняе вуглы; U-perm перастаўляе па крузе тры рэбры.\nВыберыце алгарытм па бакавых колерах.';

  @override
  String get introHoldPll =>
      'Жоўты ўгары. T-perm: фары злева. U-perm: сабраны бок ззаду.';

  @override
  String get introWhyPll =>
      'Калі верх цалкам жоўты, няправільнымі застаюцца толькі месцы дэталяў, і некалькі абменаў завяршаюць кубік.';

  @override
  String get introHowTwoFirst =>
      'Выберыце белы вугал як апорны, белым уніз.\nПадводзьце кожны наступны вугал над яго месца спераду справа.\nПаўтарайце R U R\' U\', пакуль ён не стане на месца з узгодненымі бакавымі колерамі.';

  @override
  String get introHoldTwoFirst =>
      'Белы знізу. Пустое месца спераду справа, яго вугал дакладна над ім у верхнім слоі.';

  @override
  String get introWhyTwoFirst =>
      'На 2×2 няма цэнтраў: першы пастаўлены вугал задае колеры суседзяў, таму важныя і бакавыя колеры, а не толькі белы.';

  @override
  String get introHowTwoOll =>
      'Палічыце вуглы, якія глядзяць жоўтым угору.\nКалі такі адзін, трымайце яго спераду злева і выканайце Sune: R U R\' U R U2 R\'.\nПалічыце зноў і паўтарыце; не больш за тры Sune.';

  @override
  String get introHoldTwoOll =>
      'Белы знізу, жоўты ўгары. Перад кожным Sune вугал з жоўтым угары трымайце спераду злева.';

  @override
  String get introWhyTwoOll =>
      'Sune разгортвае верхнія вуглы, не ламаючы белага слоя; кожны раз лічачы зноў, вы будзеце ведаць, як трымаць кубік далей.';

  @override
  String get introHowTwoPbl =>
      'Шукайце фары: дзве аднолькавыя верхнія наклейкі на адным баку.\nФары ёсць на адным баку: трымайце іх злева і выканайце T-perm.\nФар няма: выканайце Y-perm з любога боку, а потым выраўнуйце верх.';

  @override
  String get introHoldTwoPbl =>
      'Белы знізу, жоўты ўгары. T-perm: фары злева. Y-perm: любым бокам да вас.';

  @override
  String get introWhyTwoPbl =>
      'Калі верх жоўты, няправільныя толькі месцы вуглоў: T-perm мяняе двух суседзяў, Y-perm — два вуглы па дыяганалі.';

  @override
  String get introHowBigIntro =>
      'Ніводзін цэнтр не замацаваны: колер грані складаюць чатыры цэнтральныя дэталі.\nШырокія хады, як Rw, паварочваюць два слаі адразу.\nУнутраныя хады, як 2R, паварочваюць толькі адзін унутраны слой.';

  @override
  String get introHoldBigIntro =>
      'Спачатку як заўгодна: на 4×4 ніводзін цэнтр не замацаваны, таму вы самі выбіраеце, дзе будзе які колер.';

  @override
  String get introWhyBigIntro =>
      'Рэдукцыя групуе цэнтры і рэберныя дэталі, каб вялікі кубік можна было сабраць як 3×3.';

  @override
  String get introHowBigCenters =>
      'Спачатку зверце парадак колераў па вугле.\nСкладзіце два процілеглыя цэнтры, потым астатнія чатыры.\nУнутраныя слаі рухаюць цэнтральныя дэталі; заўсёды вяртайце адкрыты слой.';

  @override
  String get introHoldBigCenters =>
      'Грань, якую складаеце, спераду; гатовыя цэнтры ўбаку, злева і справа.';

  @override
  String get introWhyBigCenters =>
      'Паварот слоя зрушвае цэнтры, а адваротны паварот аднаўляе гатовыя, таму мяняецца толькі патрэбная дэталь.';

  @override
  String get introHowBigEdges =>
      'Знайдзіце два крылы з аднолькавымі двума колерамі.\nВыраўнуйце іх спераду і злучыце з дапамогай Uw\'.\nПадстаўце няспаранае рабро, і Uw верне цэнтры.';

  @override
  String get introHoldBigEdges =>
      'Рабро, якое спарваеце, у пярэдніх слаях; гатовыя рэбры схаваныя ў верхнім і ніжнім слаях.';

  @override
  String get introWhyBigEdges =>
      'Uw\' адсоўвае цэнтры, каб два крылы сустрэліся; Uw вяртае цэнтры, захоўваючы зробленае.';

  @override
  String get introHowBigParity =>
      'Збірайце 4×4 як 3×3, пакуль не затрымаецеся.\nАдно перавернутае рабро: доўгі алгарытм парытэту OLL.\nДва перастаўленыя рэбры: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'Апошні слой угары. Парытэт OLL: перавернутае рабро спераду. Парытэт PLL: перастаўленыя рэбры спераду і ззаду.';

  @override
  String get introWhyBigParity =>
      'Крылы рэбраў могуць апынуцца ў станах, недасягальных для 3×3; гэтыя алгарытмы круцяць унутраныя слаі, каб выправіць менавіта гэта.';

  @override
  String get dirFaceR => 'Правы бок';

  @override
  String get dirFaceL => 'Левы бок';

  @override
  String get dirFaceU => 'Верхні рад';

  @override
  String get dirFaceD => 'Ніжні рад';

  @override
  String get dirFaceF => 'Пярэдняя грань';

  @override
  String get dirFaceB => 'Задняя грань';

  @override
  String get dirMiddle => 'Сярэдні слой';

  @override
  String get dirWholeCube => 'Увесь кубік';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, слой $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, глыбіня $depth';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, слаі $near–$far';
  }

  @override
  String get dirUp => 'Угору';

  @override
  String get dirDown => 'Уніз';

  @override
  String get dirLeft => 'Налева';

  @override
  String get dirRight => 'Направа';

  @override
  String get dirClockwise => 'Па гадзіннікавай стрэлцы';

  @override
  String get dirCounter => 'Супраць гадзіннікавай стрэлкі';

  @override
  String get dirBackClockwise => 'Па гадзіннікавай, калі глядзець ззаду';

  @override
  String get dirBackCounter => 'Супраць гадзіннікавай, калі глядзець ззаду';

  @override
  String get dirHalf => 'Падвойны паварот (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Перамешваць крок за крокам';

  @override
  String get dailyScrambleGuide => '3D-падказка скрамбла';

  @override
  String get dailyShowMoves => 'Паказаць хады тэкстам';

  @override
  String get dailyHideMoves => 'Схаваць хады тэкстам';

  @override
  String get dailyScrambleGuideTitle => 'Падказка скрамбла';

  @override
  String get phaseDailyScramble => 'Перамяшайце сённяшні кубік';

  @override
  String get explainDailyScramble =>
      'Пачніце з сабранага кубіка, белы ўгары, зялёны спераду, і паўтарайце кожны паварот на сапраўдным кубіку.';

  @override
  String get stageCenters => 'Складанне цэнтраў';

  @override
  String get stageEdges => 'Спарванне вонкавых і ўнутраных рэбраў';

  @override
  String get stageParity => 'Выпраўленне парытэту';

  @override
  String get stageCrown1 => 'Першы слой (белы)';

  @override
  String get stageCrown2 => 'Другі слой';

  @override
  String get stageCrown3 => 'Трэці слой (жоўты)';

  @override
  String get stageOrient => 'Арыентацыя дэталяў';

  @override
  String get stageFinish => 'Завяршэнне кубіка';

  @override
  String get stageAsThree => 'Зборка як 3×3';

  @override
  String get stageTwoByTwo => 'Зборка 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Этап $number з $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Усе этапы пройдзеныя. Малайчына!';

  @override
  String get trackFiveByFive => 'Прафесарскі кубік 5×5';

  @override
  String get trackSixBySix => 'Кубік 6×6';

  @override
  String get lessonFiveIntro => 'Знаёмства з 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Нерухомыя сярэдзіны, палоскі цэнтраў, сярэднія рэбры і крылы.';

  @override
  String get introGoalFiveIntro =>
      'Пазнаёмцеся з 5×5: нерухомыя сярэдзіны, палоскі цэнтраў, сярэднія рэбры і крылы.';

  @override
  String get introHowFiveIntro =>
      'Сама сярэдзіна кожнай грані ніколі не рухаецца.\nКожнае рабро — гэта сярэдняя дэталь з двума крыламі.\nУнутраныя слаі рухаюць дэталі, не чапаючы вонкавых.';

  @override
  String get introHoldFiveIntro =>
      'Як заўгодна: на 5×5 сама сярэдзіна кожнай грані ніколі не рухаецца, таму паказвае яе колер.';

  @override
  String get introWhyFiveIntro =>
      'Нерухомыя сярэдзіны задаюць схему колераў, таму цэнтры немагчыма скласці ў няправільным парадку.';

  @override
  String get lessonFiveCenters => 'Цэнтры 5×5';

  @override
  String get lessonFiveCentersDesc => 'Складайце кожны цэнтр з палосак па тры.';

  @override
  String get introGoalFiveCenters =>
      'Складзіце на кожнай грані блок цэнтраў 3×3 аднаго колеру.';

  @override
  String get introHowFiveCenters =>
      'Пачніце з нерухомай сярэдзіны: яна задае колер.\nСкладайце палоскі па тры і заводзьце іх унутраным слоем.\nХод, які заводзіць палоску, таксама аднаўляе гатовы цэнтр.';

  @override
  String get introHoldFiveCenters =>
      'Цэнтр, які складаеце, спераду або ўгары; гатовыя цэнтры знізу, злева ці справа, каб не заміналі.';

  @override
  String get introWhyFiveCenters =>
      'Слой туды, паварот верху, слой назад: той самы слой, што заводзіць палоску, аднаўляе і гатовыя цэнтры.';

  @override
  String get lessonFiveEdges => 'Рэбры 5×5';

  @override
  String get lessonFiveEdgesDesc => 'Далучыце два крылы да іх сярэдняга рабра.';

  @override
  String get introGoalFiveEdges =>
      'Злучыце кожнае сярэдняе рабро з двума яго крыламі, каб усе 12 рэбраў выглядалі як цэлыя дэталі.';

  @override
  String get introHowFiveEdges =>
      'Падбярыце да сярэдняга рабра спераду кожнае яго крыло.\nПавярніце ўнутраны слой, падстаўце несабранае рабро, павярніце назад.\nДля апошніх рэбраў: слой, пераварот, слой.';

  @override
  String get introHoldFiveEdges =>
      'Рабро, якое складаеце, спераду; гатовыя рэбры захоўваюцца ў верхнім і ніжнім слаях.';

  @override
  String get introWhyFiveEdges =>
      'Адкрыццё і закрыццё ўнутранага слоя злучае крылы, а цэнтры і схаваныя рэбры вяртаюцца.';

  @override
  String get lessonFiveSolve => 'Збярыце 5×5 як 3×3';

  @override
  String get lessonFiveSolveDesc => 'Завяршыце слой за слоем, як 3×3.';

  @override
  String get introGoalFiveSolve =>
      'Збярыце рэдукаваны 5×5 як 3×3, слой за слоем, толькі вонкавымі паваротамі.';

  @override
  String get introHowFiveSolve =>
      'Адгэтуль толькі вонкавыя павароты, інакш спараныя рэбры раз’яднаюцца.\nБелы крыж і вуглы, сярэдні слой, потым жоўты.\nКолер кожнай грані паказваюць нерухомыя сярэдзіны.';

  @override
  String get introHoldFiveSolve =>
      'Колер першага слоя знізу, дакладна як на 3×3; вугал, які трэба ўставіць, спераду справа.';

  @override
  String get introWhyFiveSolve =>
      'Унутраныя павароты зноў раз’ядналі б цэнтры і рэбры; вонкавыя рухаюць кожны блок як адну дэталь 3×3.';

  @override
  String get lessonFiveParity => 'Парытэт рэбраў 5×5';

  @override
  String get lessonFiveParityDesc =>
      'Выпраўце рабро, крылы якога памяняліся месцамі.';

  @override
  String get introGoalFiveParity =>
      'Выпраўце адзінае рабро, у якога памяняліся два вонкавыя крылы: гэта адзіны парытэт 5×5.';

  @override
  String get introHowFiveParity =>
      'Ён выглядае як адно апошняе перавернутае рабро.\nВыканайце доўгі алгарытм унутранымі слаямі адзін раз.\nПарытэту PLL на 5×5 няма.';

  @override
  String get introHoldFiveParity =>
      'Апошні слой угары, рабро з перастаўленымі крыламі спераду верхняга слоя.';

  @override
  String get introWhyFiveParity =>
      'На 5×5 могуць памяняцца толькі два вонкавыя крылы аднаго рабра, таму хапае аднаго алгарытму.';

  @override
  String get lessonSixIntro => 'Знаёмства з 6×6';

  @override
  String get lessonSixIntroDesc =>
      'Няма нерухомых цэнтраў і па чатыры дэталі ў кожным рабры.';

  @override
  String get introGoalSixIntro =>
      'Пазнаёмцеся з 6×6: шаснаццаць цэнтральных дэталяў на грані і чатыры дэталі ў рабры.';

  @override
  String get introHowSixIntro =>
      'Ніводзін цэнтр не замацаваны: вы выбіраеце колеры падчас складання.\nКожнае рабро мае вонкавыя і ўнутраныя крылы.\nШырокія павароты могуць рухаць да трох слаёў.';

  @override
  String get introHoldSixIntro =>
      'Спачатку як заўгодна: як і на 4×4, на 6×6 няма нерухомага цэнтра.';

  @override
  String get introWhySixIntro =>
      'Калі вы ўмееце збіраць 4×4 і 5×5, то 6×6 — гэта тая самая рэдукцыя з большымі блокамі.';

  @override
  String get lessonSixCenters => 'Цэнтры 6×6';

  @override
  String get lessonSixCentersDesc =>
      'Складайце цэнтры 4×4 з палосак па чатыры.';

  @override
  String get introGoalSixCenters =>
      'Складзіце на кожнай грані блок цэнтраў 4×4 аднаго колеру.';

  @override
  String get introHowSixCenters =>
      'Спачатку зверце парадак колераў па вугле: ніводзін цэнтр не замацаваны.\nСкладайце палоскі па чатыры і ссоўвайце іх разам.\nДля двух апошніх цэнтраў рухайце дэталі па адной: слой, верх, назад.';

  @override
  String get introHoldSixCenters =>
      'Грань, якую складаеце, спераду; гатовыя цэнтры злева, справа або знізу.';

  @override
  String get introWhySixCenters =>
      'Палоскі злучаюцца ўнутранымі слаямі, і кожны слой вяртаецца назад, таму гатовыя цэнтры застаюцца цэлымі.';

  @override
  String get lessonSixEdges => 'Рэбры 6×6';

  @override
  String get lessonSixEdgesDesc => 'Збярыце чатыры дэталі кожнага рабра.';

  @override
  String get introGoalSixEdges =>
      'Збярыце чатыры дэталі кожнага рабра, каб 6×6 меў 12 цэлых рэбраў.';

  @override
  String get introHowSixEdges =>
      'Выраўнуйце спераду вонкавыя і ўнутраныя крылы аднаго рабра.\nГлыбокі шырокі слой заводзіць і выводзіць рабро.\nНіколі не разбірайце гатовае рабро, каб вызваліць дэталь.';

  @override
  String get introHoldSixEdges =>
      'Рабро, якое складаеце, спераду; гатовыя рэбры схаваныя ў верхнім і ніжнім слаях.';

  @override
  String get introWhySixEdges =>
      'Глыбокі шырокі паварот адсоўвае цэнтры, каб крылы сустрэліся, а потым вяртае іх.';

  @override
  String get lessonSixSolve => 'Збярыце 6×6 як 3×3';

  @override
  String get lessonSixSolveDesc => 'Завяршыце слой за слоем, як 3×3.';

  @override
  String get introGoalSixSolve =>
      'Збярыце рэдукаваны 6×6 як 3×3, слой за слоем, толькі вонкавымі паваротамі.';

  @override
  String get introHowSixSolve =>
      'Адгэтуль толькі вонкавыя павароты: унутраны раз’яднаў бы цэнтр або рабро.\nКолер кожнай грані паказваюць складзеныя вамі цэнтры.\nБелы крыж і вуглы, сярэдні слой, потым жоўты.';

  @override
  String get introHoldSixSolve =>
      'Колер першага слоя знізу, дакладна як на 3×3; вугал, які трэба ўставіць, спераду справа.';

  @override
  String get introWhySixSolve =>
      'Вонкавыя павароты рухаюць кожны цэнтр 4×4 і кожнае рабро як адну дэталь, дакладна як на 3×3.';

  @override
  String get lessonSixParity => 'Парытэт 6×6';

  @override
  String get lessonSixParityDesc =>
      'Адно перавернутае або два перастаўленыя рэбры.';

  @override
  String get introGoalSixParity =>
      'Выпраўце два выпадкі 6×6, якіх на 3×3 не бывае: адно перавернутае або два перастаўленыя рэбры.';

  @override
  String get introHowSixParity =>
      'Збірайце як 3×3, пакуль не затрымаецеся.\nАдно перавернутае рабро: доўгі алгарытм парытэту з 3Rw.\nДва перастаўленыя рэбры: кароткі алгарытм з унутраных падвойных паваротаў.';

  @override
  String get introHoldSixParity =>
      'Апошні слой угары. Перавернутае рабро спераду; калі перастаўленыя два рэбры — спераду і ззаду.';

  @override
  String get introWhySixParity =>
      'Як і 4×4, 6×6 можа скончыцца адным перавернутым або двума перастаўленымі рэбрамі; алгарытмы ўнутраных слаёў выпраўляюць іх і не чапаюць астатняга.';

  @override
  String get stepFivePieces => 'Дэталі 5×5';

  @override
  String get stepFivePiecesBody =>
      'Сама сярэдзіна кожнай грані ніколі не рухаецца, таму схема колераў не можа выйсці няправільнай. Вакол яе восем цэнтральных дэталяў: вуглавыя і рэберныя цэнтры ніколі не мяняюцца тыпамі. Кожнае рабро — гэта сярэдняя дэталь з двума крыламі.';

  @override
  String get stepFiveSlices => 'Тры віды паваротаў';

  @override
  String get stepFiveSlicesBody =>
      'Вонкавыя павароты рухаюць адну грань. Шырокія — грань разам са слоем за ёй. Унутраныя рухаюць толькі слой усярэдзіне: менавіта так дэталі мяняюцца месцамі, не зачапляючы вонкавых.';

  @override
  String get stepFiveCenterBar => 'Палоскі цэнтраў';

  @override
  String get stepFiveCenterBarBody =>
      'Складзіце рад з трох аднолькавых цэнтральных дэталяў, завядзіце яго ўнутраным слоем, павярніце верх і вярніце слой назад: ход, які заводзіць палоску, таксама аднаўляе гатовы цэнтр. Тры палоскі ўтвараюць цэнтр.';

  @override
  String get stepFiveCenterSwap => 'Абмен без разбурэння';

  @override
  String get stepFiveCenterSwapBody =>
      'Каб перамясціць адну цэнтральную дэталь: павярніце ўнутраны слой, павярніце верх, вярніце слой назад, вярніце верх назад. Гатовыя цэнтры кожны раз аднаўляюцца.';

  @override
  String get stepFiveEdgePair => 'Спарце крылы з сярэднім рабром';

  @override
  String get stepFiveEdgePairBody =>
      'Пастаўце крыло побач з адпаведным сярэднім рабром спераду, павярніце ўнутраны слой уніз, падстаўце несабранае рабро кароткім трыгерам і вярніце ўнутраны слой назад.';

  @override
  String get stepFiveEdgeLast => 'Апошнія рэбры';

  @override
  String get stepFiveEdgeLastBody =>
      'Калі свабодных рэбраў для падстаноўкі ўжо няма, выкарыстоўвайце «слой, пераварот, слой»: шырокі паварот, кароткі трыгер і шырокі паварот назад спарваюць апошнія рэбры, не ламаючы гатовых.';

  @override
  String get stepFiveAsThree => 'Цяпер гэта 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Калі цэнтры і рэбры гатовыя, 5×5 паводзіць сябе як вялікі 3×3. Выкарыстоўвайце толькі вонкавыя павароты і ідзіце слой за слоем: белы крыж і вуглы, сярэдні слой, потым жоўты. На 5×5 няма парытэту PLL.';

  @override
  String get stepFiveEdgeParity => 'Памяняйце крылы апошняга рабра';

  @override
  String get stepFiveEdgeParityBack => 'Зламанае рабро ззаду';

  @override
  String get stepFiveEdgeParityBody =>
      'Часам у апошнім рабры памяняліся месцамі два вонкавыя крылы, таму яно выглядае перавернутым: гэта адзіны парытэт 5×5. Трымайце яго спераду верхняга слоя і выканайце алгарытм унутранымі слаямі адзін раз; усё астатняе вернецца на месца.';

  @override
  String get stepSixPieces => 'Дэталі 6×6';

  @override
  String get stepSixPiecesBody =>
      'Як і 4×4, 6×6 не мае нерухомага цэнтра: колер кожнай грані складаюць шаснаццаць цэнтральных дэталяў, таму спачатку зверце парадак колераў па вугле. Кожнае рабро мае чатыры крылы: два вонкавыя і два ўнутраныя.';

  @override
  String get stepSixSlices => 'Павароты глыбейшых слаёў';

  @override
  String get stepSixSlicesBody =>
      'Шырокія павароты могуць рухаць два або тры слаі ад грані. Унутраныя павароты другога ці трэцяга слоя — інструменты для цэнтраў і рэбраў.';

  @override
  String get stepSixCenterBar => 'Палоскі па чатыры';

  @override
  String get stepSixCenterBarBody =>
      'Складайце рады з чатырох аднолькавых цэнтральных дэталяў і ссоўвайце іх адзін да аднаго ўнутранымі паваротамі, кожны раз вяртаючы слой, пакуль грань не стане суцэльным блокам 4×4.';

  @override
  String get stepSixCenterSwap => 'Рухайце па адной дэталі';

  @override
  String get stepSixCenterSwapBody =>
      'Павярніце трэці слой, павярніце верх, вярніце слой назад, верх назад: перамяшчаецца адна цэнтральная дэталь, а гатовыя цэнтры вяртаюцца. Выкарыстоўвайце гэта для двух апошніх цэнтраў, калі ніводная палоска не падыходзіць.';

  @override
  String get stepSixEdgePair => 'Чатыры дэталі, адно рабро';

  @override
  String get stepSixEdgePairBody =>
      'Збярыце чатыры крылы рабра спераду глыбокім шырокім слоем, падстаўце несабранае рабро кароткім трыгерам і вярніце шырокі слой назад.';

  @override
  String get stepSixEdgeLast => 'Апошнія рэбры';

  @override
  String get stepSixEdgeLastBody =>
      'Спарвайце апошнія рэбры кароткім трыгерам паміж глыбокім шырокім паваротам і адваротным да яго, каб гатовыя рэбры заставаліся спаранымі. Ніколі не разбірайце гатовае рабро, каб вызваліць дэталь.';

  @override
  String get stepSixAsThree => 'Цяпер гэта 3×3';

  @override
  String get stepSixAsThreeBody =>
      'Калі цэнтры 4×4 і рэбры гатовыя, збірайце 6×6 як 3×3, слой за слоем, толькі вонкавымі паваротамі. Адно перавернутае або два перастаўленыя рэбры ў канцы — гэта парытэт, а не памылка.';

  @override
  String get stepSixOllParity => 'Адно перавернутае рабро';

  @override
  String get stepSixOllParityBody =>
      'Адно рабро апошняга слоя, якое выглядае перавернутым, — гэта парытэт. Трымайце яго спераду верхняга слоя і выканайце доўгі алгарытм: ён пераварочвае ўсе чатыры крылы, а таксама мяняе месцамі левае і правае верхнія рэбры, не чапаючы першых двух слаёў.';

  @override
  String get stepSixPllParity => 'Два перастаўленыя рэбры';

  @override
  String get stepSixPllParityBody =>
      'Калі ў канцы два рэбры выглядаюць перастаўленымі, трымайце іх спераду і ззаду верхняга слоя і выканайце кароткі алгарытм з унутраных падвойных паваротаў: усе чатыры крылы абодвух рэбраў памяняюцца месцамі.';

  @override
  String get stepSixWingRule => 'Чатыры крылы ці два?';

  @override
  String get stepSixWingRuleBody =>
      'Рабро 6×6 складаецца з 4 крылаў. Перш чым выпраўляць рабро, якое выглядае перавернутым, прыгледзьцеся: калі перавернутыя ўсе 4 крылы, выкарыстоўвайце звычайны парытэт OLL на 3 слаі; калі толькі 2 унутраныя — парытэт унутраных крылаў. Кубік паказвае выпадак з унутранымі крыламі.';

  @override
  String get stepSixInnerWingParity => 'Перавернутыя два ўнутраныя крылы';

  @override
  String get stepSixInnerWingParityBody =>
      'Тут вонкавыя крылы пярэдняга верхняга рабра ў парадку, а перавернутыя толькі 2 унутраныя. Трымайце гэта рабро спераду верхняга слоя і круціце толькі трэція слаі (3R, 3L): унутраныя крылы перавернуцца назад, а астатні кубік застанецца сабраным.';

  @override
  String get stageTwoFirstLayer => 'Складзіце ніжні слой';

  @override
  String get stageTwoTopColor => 'Зрабіце верх аднаколерным';

  @override
  String get stageTwoFinish => 'Завяршыце вуглы';

  @override
  String get explainTwoFirstLayer =>
      'Завяршыце ніжні слой: чатыры яго вуглы ўзгодненыя паміж сабой і з бакавымі колерамі.';

  @override
  String get explainTwoTopColor =>
      'Круціце верх, пакуль усе чатыры верхнія наклейкі не будуць аднаго колеру, захоўваючы ніжні слой.';

  @override
  String get explainTwoFinish =>
      'Пастаўце апошнія вуглы на месца, каб завяршыць кубік.';

  @override
  String get tabSolve => 'Сабраць';

  @override
  String get tabScan => 'Скан';

  @override
  String get tabAcademy => 'Акадэмія';

  @override
  String get tabTrain => 'Трэніроўка';

  @override
  String get openCubeSolver => 'Адкрыць 3D-кубік і зборшчык';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Трэніроўка';

  @override
  String get trainSubtitle => 'Удасканальвайце навыкі кожны дзень.';

  @override
  String get settings => 'Налады';

  @override
  String get settingsSoundHaptics => 'Гук і вібрацыя';

  @override
  String get settingsSoundHapticsDesc =>
      'Пстрычкі і вібрацыя падчас паваротаў кубіка.';

  @override
  String get settingsAnimationSpeed => 'Прадвызначаная хуткасць анімацыі';

  @override
  String get settingsAnimationSpeedDesc =>
      'Як хутка круціцца кубік падчас прайгравання хадоў.';

  @override
  String get settingsResetProgress => 'Скінуць прагрэс';

  @override
  String get settingsResetProgressDesc =>
      'Сцерці завершаныя ўрокі Акадэміі і штодзённую серыю.';

  @override
  String get resetProgressTitle => 'Скінуць увесь прагрэс?';

  @override
  String get resetProgressBody =>
      'Завершаныя ўрокі і штодзённая серыя будуць сцёртыя. Гэта дзеянне нельга адрабіць.';

  @override
  String get resetProgressDone => 'Прагрэс скінуты.';

  @override
  String get cancel => 'Скасаваць';

  @override
  String get settingsPrivacyAds => 'Прыватнасць і рэклама';

  @override
  String get settingsPrivacyAdsDesc =>
      'Праглядзець або змяніць згоду на рэкламу.';

  @override
  String get playbackPrevious => 'Назад';

  @override
  String get playbackNext => 'Далей';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сабрана за $count хода!',
      many: 'Сабрана за $count хадоў!',
      few: 'Сабрана за $count хады!',
      one: 'Сабрана за $count ход!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Паўплывайце на наступную версію';

  @override
  String get feedbackBody =>
      'Хочаце прапанаваць функцыю або паўплываць на наступную версію CubeMentor? Пішыце нам:';

  @override
  String get feedbackEmailCopied =>
      'Паштовая праграма не знойдзена, таму мы скапіравалі адрас у буфер абмену.';

  @override
  String get adWatchToUnlock => 'Глядзець рэкламу';

  @override
  String get adLoading => 'Загружаю кароткае відэа…';

  @override
  String get adRewardNotEarned =>
      'Прагледзьце відэа цалкам, каб разблакіраваць.';

  @override
  String get adUnavailableFreePass =>
      'Зараз няма даступнага відэа — на гэты раз разблакіравана бясплатна.';

  @override
  String get settingsPrivacyAdsError =>
      'Не ўдалося адкрыць параметры прыватнасці. Паспрабуйце пазней.';

  @override
  String get celebrateAnon => 'Так трымаць!';

  @override
  String get celebrateCubeSolved => 'Кубік сабраны!';

  @override
  String get celebrateDailyDone => 'Штодзённы выклік выкананы!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit хода',
      many: '$count / $limit хадоў',
      few: '$count / $limit хады',
      one: '$count / $limit ход',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Любы скрамбл можна сабраць не больш чым за $limit хода',
      many: 'Любы скрамбл можна сабраць не больш чым за $limit хадоў',
      few: 'Любы скрамбл можна сабраць не больш чым за $limit хады',
      one: 'Любы скрамбл можна сабраць не больш чым за $limit ход',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Не цяпер';

  @override
  String get settingsColorScheme => 'Схема колераў кубіка';

  @override
  String get colorSchemeWestern => 'Заходняя';

  @override
  String get colorSchemeJapanese => 'Японская';

  @override
  String get colorSchemeWesternDesc =>
      'Белы насупраць жоўтага, сіні насупраць зялёнага';

  @override
  String get colorSchemeJapaneseDesc =>
      'Белы насупраць сіняга, жоўты насупраць зялёнага';

  @override
  String dailyYourTime(String time) {
    return 'Ваш час: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'У вас $seconds секунд, каб агледзець кубік. Націсніце, каб пачаць адлік.';
  }

  @override
  String get timerInspectTapReady => 'Націсніце, калі будзеце гатовыя збіраць';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Агляд цягнуўся больш за $seconds с, таму таймер запусціўся сам: штраф +2 с';
  }

  @override
  String timerAvgOf(int count) {
    return 'Сярэдняе з $count';
  }

  @override
  String get timerAvgNote => 'Сярэдняе не ўлічвае найлепшы і найгоршы час';

  @override
  String get timerPbSub => 'Лепшая спроба';

  @override
  String get timerPlus2Caption => 'Штраф +2 с';

  @override
  String get timerDnfCaption => 'Не завершана';

  @override
  String get timerDeleteCaption => 'Выдаліць гэту зборку';

  @override
  String get patternBullsEye => 'Яблычак';

  @override
  String get patternFramedCenter => 'Цэнтр у рамцы';

  @override
  String get patternBlockCheckerboard => 'Блокавая шахматніца';

  @override
  String get patternCubeInCubeInCube => 'Кубік у кубіку ў кубіку';

  @override
  String get patternUnionJack => 'Брытанскі сцяг';

  @override
  String get patternKilt => 'Кілт';

  @override
  String get patternSixTs => 'Шэсць літар T';

  @override
  String get patternTwinPeaks => 'Дзве вяршыні';

  @override
  String get patternSpiral => 'Спіраль';

  @override
  String get patternTetris => 'Тэтрыс';

  @override
  String get patternSpots => 'Кропкі ў цэнтрах';

  @override
  String get patternStripes => 'Палосы';

  @override
  String get patternAnaconda => 'Анаконда';

  @override
  String get patternZigzag => 'Зігзаг';

  @override
  String get patternFourSpots => 'Чатыры кропкі';

  @override
  String get patternGreenMamba => 'Зялёная мамба';

  @override
  String get patternPlusMinus => 'Плюс-мінус';

  @override
  String guideStepCounter(int current, int total) {
    return 'Крок $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Ход $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Ход $current / $total';
  }

  @override
  String get dailyStep1Title => 'Крок 1: перамяшайце кубік';

  @override
  String get dailyStep2Title => 'Крок 2: збярыце кубік';

  @override
  String dailyPersonalBest(String time) {
    return 'Асабісты рэкорд: $time';
  }

  @override
  String get dailyRecentDays => 'Апошнія дні';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серыя: $count дня! Вы ў агні!',
      many: 'Серыя: $count дзён! Вы ў агні!',
      few: 'Серыя: $count дні! Вы ў агні!',
      one: 'Серыя: $count дзень! Вы ў агні!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Кубік перамяшаны! Цяпер збярыце яго';

  @override
  String get dailyCongratsTitle => 'Віншуем!';

  @override
  String dailyCongratsBody(String time) {
    return 'Вы выканалі сённяшні выклік за $time.';
  }

  @override
  String get dailyCongratsDone => 'Назад да выкліку';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count узору',
      many: '$count узораў',
      few: '$count узоры',
      one: '$count узор',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'Падвойны паварот · 180°';

  @override
  String get homeAcademy => 'Акадэмія';

  @override
  String get homePatterns => 'Крутыя ўзоры';

  @override
  String get homePractice => 'Таймер і штодзённы выклік';

  @override
  String get homeTapToPlay => 'Націсніце на кубік, каб гуляць у 3D';

  @override
  String get homeScanSolveDesc => 'Камера або ўвод уручную';

  @override
  String get homeAcademyDesc => 'Урокі крок за крокам';

  @override
  String get homePatternsDesc => 'Уражлівыя 3D-узоры';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дзён',
      few: '$count дні',
      one: '$count дзень',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'Вас чакае сённяшні выклік';

  @override
  String get scanChoiceSubtitle => 'З чаго пачнём?';

  @override
  String get scanChoiceCamera => 'Сканаваць камерай';

  @override
  String get scanChoiceCameraDesc =>
      'Пакажыце камеры кожную грань і атрымайце рашэнне.';

  @override
  String get academyAllSizes => 'Усе памеры';

  @override
  String homeAcademyProgress(int done, int total) {
    return 'Урокаў завершана: $done / $total';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • завершана $done / $total';
  }

  @override
  String get lessonStageConcept => 'Ідэя';

  @override
  String get lessonStageExamples => 'Прыклады';

  @override
  String get lessonStagePractice => 'Практыка';

  @override
  String get lessonStageNext => 'Атрымалася!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Этап $index з $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Прыклад $index з $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Практыка $index з $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Перайсці адразу да ўрока «$lesson».';
  }

  @override
  String get lessonFreePractice => 'Вольная практыка';

  @override
  String freePracticeBanner(String topic) {
    return 'Трэніруйцеся вольна: збярыце кубік ад пачатку да этапу «$topic»!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Павярніце грань «$face», як паказвае стрэлка. Яе цэнтр застаецца на месцы; рухаюцца толькі дэталі вакол.';
  }

  @override
  String cueTrigger(String front) {
    return 'Правы трыгер, цэнтр «$front» да вас: правая грань угору, верх налева, правая грань уніз, верх назад направа.';
  }

  @override
  String get cueTriggerBack =>
      'Шосты трыгер запар вяртае кубік дакладна ў пачатковы стан. Шэсць — чарадзейны лік!';

  @override
  String cueSliceInner(String face) {
    return 'Павярніце толькі ўнутраны слой побач з гранню «$face». Сама грань «$face» не рухаецца, таму цэнтры раз’ядноўваюцца.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Шырокі паварот: грань «$face» і суседні слой паварочваюцца разам, як адзін тоўсты слой.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Павярніце ўвесь кубік так, каб цэнтр «$top» быў угары, а цэнтр «$front» глядзеў на вас.';
  }

  @override
  String get cueTurnTop =>
      'Павярніце толькі верхні слой, як паказвае стрэлка, каб падрыхтаваць наступны алгарытм.';

  @override
  String get cueAlignTop =>
      'Апошні ход: павярніце верхні слой, каб колеры супалі. Гатова!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'Рабро «$piece» у верхнім слоі. Круціце верх, пакуль яно не стане дакладна над цэнтрам «$center», а потым павярніце гэту грань двойчы, каб яго апусціць.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'Рабро «$piece» затрымалася ў сярэднім слоі. Падыміце яго наверх, пастаўце над цэнтрам «$center» і апусціце.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'Рабро «$piece» на сваім месцы, але перавернутае: белы глядзіць убок. Выміце яго наверх, белым угору, а потым апусціце побач з цэнтрам «$center».';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'У стылі CFOP ніз таксама можа круціцца. Апусціце рабро «$piece» і павярніце ніз так, каб яно стала да цэнтра «$center».';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Круціце верх, каб вугал «$piece» стаў дакладна над сваім месцам, паміж бакамі «$a» і «$b». Паўтарайце правы трыгер, пакуль ён не стане правільна.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'Вугал «$piece» на сваім месцы, але павернуты. Адзін трыгер выводзіць яго наверх (на яго месца становіцца жоўты вугал); паўтарайце над тым самым месцам, пакуль ён не вернецца белым уніз. Не круціце кубік услед за ім.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Круціце верх, пакуль рабро «$piece» не стане над цэнтрам «$a», а потым адпраўце яго ўніз направа, на месца паміж «$a» і «$b».';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Круціце верх, пакуль рабро «$piece» не стане над цэнтрам «$a», а потым адпраўце яго ўніз налева, на месца паміж «$a» і «$b».';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'Рабро «$piece» на сваім месцы, але перавернутае. Устаўце туды жоўтае рабро, каб выштурхнуць яго наверх, а потым устаўце зноў паміж «$a» і «$b».';
  }

  @override
  String cueYellowLine(String front) {
    return 'Жоўтая лінія: павярніце верх так, каб яна ішла злева направа, трымайце цэнтр «$front» да сябе і выканайце алгарытм жоўтага крыжа.';
  }

  @override
  String cueYellowL(String front) {
    return 'Жоўтая L: павярніце верх так, каб L глядзела назад налева, трымайце цэнтр «$front» да сябе і выканайце алгарытм. Яна ператворыцца ў лінію.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Жоўты толькі цэнтр: кропка. Выканайце алгарытм адзін раз, цэнтр «$front» да вас, каб атрымаць L. Кропцы могуць спатрэбіцца тры кругі, таму працягвайце.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Круціце верх, пакуль рабро «$piece» не супадзе з цэнтрам «$center».';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Два ўзгодненыя рэбры стаяць ззаду і справа. Трымаючы цэнтр «$front» да сябе, выканайце абмен: пярэдняе і левае рэбры памяняюцца месцамі.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Узгодненыя рэбры стаяць адно насупраць аднаго. Выканайце абмен адзін раз, цэнтр «$front» да вас; пасля гэтага супадуць два суседнія.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'Вугал «$piece» ужо на сваім месцы. Трымайце яго спераду справа, цэнтр «$front» да вас, і перастаўце астатнія тры вуглы па крузе.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Ніводзін жоўты вугал яшчэ не на месцы. Выканайце цыкл адзін раз, цэнтр «$front» да вас; пасля гэтага адзін вугал будзе дома.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Разгарніце вугал «$piece» спераду справа: паўтарайце ніжні трыгер парамі, пакуль яго жоўты не паглядзіць угору. Ніжнія слаі пакуль бязладныя; яны вернуцца з апошнім вуглом!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Вуглу «$piece» на гэты раз трэба чатыры трыгеры. Працягвайце: жоўты заўсёды з’яўляецца ўгары пасля двух або чатырох.';
  }

  @override
  String get cueTwistNext =>
      'Павярніце толькі верхні слой, каб падвесці наступны павернуты вугал наперад справа. Увесь кубік зараз не круціце!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Аб’яднайце вугал «$piece» з рабром «$edge» угары, а потым устаўце пару на месца паміж «$a» і «$b».';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'Вугал «$piece» затрымаўся на месцы з чужым рабром. Спачатку выведзіце яго наверх, потым складзіце пару і ўстаўце.';
  }

  @override
  String cueOllSune(String front) {
    return 'Трымаючы цэнтр «$front» да сябе, выканайце Sune, каб разгарнуць жоўтыя вуглы ўгору.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'На гэты раз аднаго Sune мала. Павярніце верх і выканайце Sune яшчэ раз, цэнтр «$front» да вас.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Два вуглы трэба памяняць. Трымайце аднолькавую пару (фары) злева, цэнтр «$front» да вас, і выканайце T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Вуглы гатовыя. Трымайце рабро «$piece» ззаду і перастаўце астатнія тры рэбры па крузе з дапамогай U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'Ніводнае верхняе рабро яшчэ не супадае са сваім цэнтрам. Выканайце U-perm адзін раз з любога боку; пасля гэтага адно супадзе.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Два суседнія верхнія вуглы трэба памяняць. Трымайце аднолькавую пару злева, колер «$front» да вас, і выканайце абмен.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Два вуглы для абмену стаяць па дыяганалі. Выканайце дыяганальны абмен, колер «$front» да вас.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Вярніце заблукалую цэнтральную дэталь колеру «$color» дадому 3-цыклам цэнтраў: слой, верх, слой, а потым усё назад.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Цэлая палоска цэнтраў колеру «$color» стаіць не на той грані. Падыміце яе ўнутраным слоем, павярніце верх і вярніце яе дадому.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Спарце абедзве дэталі рабра «$piece»: выраўнуйце іх, павярніце слой, падстаўце няспаранае рабро правымі хадамі і вярніце слой назад.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Апошнія рэбры: спарце рабро «$piece» алгарытмам двух апошніх рэбраў, які захоўвае ўсе гатовыя рэбры.';
  }

  @override
  String cueParityOll(String front) {
    return 'Парытэт OLL: адно верхняе рабро перавернутае, чаго на 3×3 не бывае. Трымайце яго спераду, цэнтр «$front» да вас, і выканайце алгарытм парытэту перад звычайным OLL.';
  }

  @override
  String get cueParityPll =>
      'Парытэт PLL: два верхнія рэбры памяняліся месцамі, чаго на 3×3 не бывае. Трымайце іх спераду і ззаду, выканайце абмен для парытэту, а потым выраўнуйце верх.';

  @override
  String cueParityFive(String front) {
    return 'Парытэт рэбраў: два вонкавыя крылы аднаго рабра памяняліся — адзіны парытэт 5×5. Трымайце гэта рабро спераду, цэнтр «$front» да вас, і выканайце алгарытм адзін раз.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Парытэт унутраных крылаў: перавернутыя толькі 2 унутраныя крылы верхняга рабра. Трымайце яго спераду, цэнтр «$front» да вас, і круціце толькі трэція слаі.';
  }

  @override
  String get wingRuleAllFour => 'Перавернутыя ўсе 4 крылы';

  @override
  String get wingRuleAllFourFix => 'Парытэт OLL на 3 слаі (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Перавернутыя толькі 2 унутраныя крылы';

  @override
  String get wingRuleInnerTwoFix => 'Парытэт унутраных крылаў (3R)';

  @override
  String get onboardingSkip => 'Прапусціць';

  @override
  String get onboardingNext => 'Далей';

  @override
  String get onboardingStart => 'Пачаць';

  @override
  String get onboardingWhatTitle => 'Ваш кубік, сабраны за секунды.';

  @override
  String get onboardingWhatBody =>
      'Збірайце, вучыцеся і гуляйце з кубікамі ад 2×2 да 6×6.';

  @override
  String get onboardingScanTitle => 'Навялі, адсканавалі, гатова!';

  @override
  String get onboardingScanBody => 'Навядзіце камеру і сачыце за 3D-рашэннем.';

  @override
  String get onboardingLearnTitle => 'Вучыцеся ў Акадэміі';

  @override
  String get onboardingLearnBody =>
      'Кароткія ўрокі правядуць вас ад нуля да сабранага кубіка.';

  @override
  String get scanChoiceManualDesc =>
      'Пазначце колеры кожнай грані, наклейка за наклейкай.';

  @override
  String get scanChoiceManual => 'Увесці колеры ўручную';

  @override
  String get scanTryAgain => 'Паспрабаваць яшчэ раз';

  @override
  String get scanEditManually => 'Выправіць колеры ўручную';

  @override
  String get crownExplain =>
      'Слой — гэта адзін гарызантальны зрэз кубіка: першы — белы слой знізу, другі — сярэдні, трэці — жоўты ўгары.';

  @override
  String get lessonObjectiveHeading => 'Ваша мэта';

  @override
  String get dirRowTop => 'Верхні рад пярэдняй грані';

  @override
  String get dirRowBottom => 'Ніжні рад пярэдняй грані';

  @override
  String get dirColumnRight => 'Правы слупок пярэдняй грані';

  @override
  String get dirColumnLeft => 'Левы слупок пярэдняй грані';

  @override
  String get solveChoiceTitle => 'Як хочаце яго сабраць?';

  @override
  String get solveChoiceFastDesc => 'Самае кароткае рашэнне, ход за ходам.';

  @override
  String get solveChoiceGuidedDesc =>
      'Вывучыце метад «слой за слоем» крок за крокам.';

  @override
  String get guidedSolvedTitle => 'Сабрана!';

  @override
  String get guidedSolvedBody => 'Вы прайшлі ўсе крокі і сабралі кубік.';

  @override
  String get solveAgain => 'Сабраць яшчэ раз';

  @override
  String get backToHome => 'На галоўную';

  @override
  String get dailyStatTime => 'Сённяшні час';

  @override
  String get dailyStatBest => 'Асабісты рэкорд';

  @override
  String get dailyStatStreak => 'Бягучая серыя';

  @override
  String get dailyStatBestStreak => 'Лепшая серыя';

  @override
  String get privacyPolicyTitle => 'Палітыка прыватнасці';

  @override
  String get settingsPrivacyPolicyDesc =>
      'Што захоўвае CubeMentor і што выкарыстоўвае рэклама.';

  @override
  String get privacyIntro =>
      'CubeMentor працуе без уліковага запісу і без уласных сервераў. Гэта старонка тлумачыць, што застаецца на вашай прыладзе і што выкарыстоўвае наш рэкламны партнёр.';

  @override
  String get privacyDataTitle => 'Вашы даныя застаюцца на вашай прыладзе';

  @override
  String get privacyDataBody =>
      'Мова, налады, прагрэс урокаў, час зборак і штодзённая серыя захоўваюцца толькі на гэтай прыладзе. У нас няма сервераў, таму мы ніколі іх не атрымліваем. Выдаленне праграмы сцірае гэтыя даныя.';

  @override
  String get privacyCameraTitle => 'Камера';

  @override
  String get privacyCameraBody =>
      'Камера працуе толькі падчас сканавання кубіка. Кадры аналізуюцца на вашай прыладзе, каб распазнаць колеры наклеек; ніякія фота ці відэа не захоўваюцца і нікуды не адпраўляюцца.';

  @override
  String get privacyAdsTitle => 'Рэклама';

  @override
  String get privacyAdsBody =>
      'Праграма паказвае рэкламу Google AdMob. Google можа выкарыстоўваць ідэнтыфікатары прылады і даныя пра ўзаемадзеянне з рэкламай, каб паказваць і вымяраць яе, як апісана ў палітыцы прыватнасці Google. Дзе гэтага патрабуе закон, спачатку запытваецца ваша згода, і яе можна змяніць у Наладах.';

  @override
  String get privacyContactTitle => 'Кантакты';

  @override
  String privacyContactBody(String email) {
    return 'Маеце пытанні пра прыватнасць? Пішыце нам: $email.';
  }

  @override
  String get scanTurnLeftShort => 'Павярніце налева';

  @override
  String get scanTurnRightShort => 'Павярніце направа';

  @override
  String get scanTurnDownShort => 'Павярніце ўніз';

  @override
  String get scanTurnUpShort => 'Павярніце ўгору';

  @override
  String get scanFlipCube => 'Перавярніце кубік (180°)';

  @override
  String get scanHoldStill => 'Не рухайце…';

  @override
  String get scanCaptured => 'Знята!';

  @override
  String get scanSameFace => 'Гэтая грань ужо адсканавана';

  @override
  String get scanPreviewBadge =>
      'Папярэдні прагляд · колеры правяраюцца пасля 6 граняў';

  @override
  String get scanRescanThisFace => 'Сканаваць гэту грань зноў';

  @override
  String get scanStartOverTitle => 'Пачаць спачатку?';

  @override
  String get scanStartOverBody =>
      'Гэта сатрэ ўсе 6 адсканаваных граняў. Каб выправіць адну грань, адскануйце толькі яе.';

  @override
  String get scanZoomHint =>
      'Націсніце на грань, каб павялічыць яе і выправіць колеры';

  @override
  String get scanFaceEditorDone => 'Гатова';

  @override
  String get scanReportInaccurate => 'Паведаміць пра недакладны скан';

  @override
  String get scanReportSaved =>
      'Скан захаваны на гэтай прыладзе, каб палепшыць сканер.';

  @override
  String get scanReportCopy => 'Капіраваць';

  @override
  String get scanReportCopied => 'Даныя скана скапіраваныя';

  @override
  String get scanReportFailed => 'Не ўдалося захаваць скан.';

  @override
  String get scanIssueInnerCenters =>
      'Некаторыя цэнтральныя наклейкі выглядаюць няправільна: кожнаму колеру патрэбна аднолькавая колькасць цэнтраў.';

  @override
  String get scanIssueEdges =>
      'Праверце рэберныя наклейкі, якія мігцяць: іх колеры не падыходзяць.';

  @override
  String solveTitle(int size) {
    return 'Зборка $size×$size';
  }

  @override
  String get resetView => 'Скінуць выгляд';

  @override
  String get holdTitle => 'Трымайце кубік вось так';

  @override
  String get holdFlipBack =>
      'Апошняй вы сканавалі ніжнюю грань. Адзін раз нахіліце верх да сябе, каб першая адсканаваная грань зноў глядзела на вас.';

  @override
  String get holdPromptScanned =>
      'Трымайце кубік так, як падчас сканавання першай грані: тая грань да вас, тая самая грань угары.';

  @override
  String get holdReady => 'Гатова, збіраем';

  @override
  String get timerNewScramble => 'Новы скрамбл';

  @override
  String get introDetailsToggle => 'Як гэта працуе';

  @override
  String get glossaryDaisy =>
      'Рамонак = жоўты цэнтр з чатырма белымі рэбрамі вакол, як кветка.';

  @override
  String get glossaryPetal =>
      'Пялёстак = адно з гэтых белых рэбраў, белай наклейкай угору.';

  @override
  String get glossarySune =>
      'Sune = назва кароткага алгарытму на 7 хадоў, які разгортвае верхнія вуглы, пакуль верх не стане цалкам жоўтым.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = алгарытмы, якія мяняюць месцамі верхнія дэталі; літара нагадвае форму абмену.';

  @override
  String get glossaryHeadlights =>
      'Фары = дзве наклейкі аднаго колеру на адным баку верхняга слоя, як дзве фары аўтамабіля.';

  @override
  String get glossaryParity =>
      'Парытэт = выпадак, якога ніколі не бывае на 3×3, напрыклад адно перавернутае рабро. Гэта не ваша памылка: яго выпраўляе адмысловы алгарытм.';

  @override
  String get glossaryOllPll =>
      'OLL = зрабіць верхнюю грань цалкам жоўтай. PLL = потым расставіць верхнія дэталі па месцах.';

  @override
  String get glossaryF2l =>
      'F2L = першыя два слаі: кожны белы вугал становіцца на месца разам са сваім сярэднім рабром.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Ход $current / $total';
  }

  @override
  String get patternSuperflipSub => 'Усе рэбры перавернутыя';

  @override
  String get settingsDailyReminder => 'Штодзённы напамін';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Напамін а $time, калі сённяшні выклік яшчэ не выкананы';
  }

  @override
  String reminderEnabled(String time) {
    return 'Напамін усталяваны на $time кожны дзень';
  }

  @override
  String get reminderPermissionDenied =>
      'Апавяшчэнні заблакіраваныя. Дазвольце іх для CubeMentor у наладах тэлефона, каб атрымліваць напамін.';

  @override
  String get reminderChannelName => 'Напамін пра штодзённы выклік';

  @override
  String get reminderNotificationTitle => 'Ваш штодзённы выклік чакае';

  @override
  String get reminderNotificationBody =>
      'Новы скрамбл гатовы. Некалькі хвілін — і серыя працягваецца!';

  @override
  String dailyReminderOffer(String time) {
    return 'Нагадаць а $time пра заўтрашні выклік?';
  }

  @override
  String get dailyReminderOfferAction => 'Нагадаць';

  @override
  String get privacyRemindersTitle => 'Напаміны';

  @override
  String get privacyRemindersBody =>
      'Штодзённы напамін выключаны, пакуль вы яго не ўключыце. Яго плануе сістэма на вашай прыладзе; ні нам, ні камусьці іншаму нічога не адпраўляецца. Выключыць яго можна ў любы час у Наладах.';

  @override
  String get privacyDiagnosticsTitle => 'Справаздачы пра збоі';

  @override
  String get privacyDiagnosticsBody =>
      'Праграма не мае ўласнай службы справаздач пра збоі. Калі вы дазволілі тэлефону дзяліцца з Google данымі пра выкарыстанне і дыягностыку, Google Play можа атрымліваць справаздачы пра збоі і прадукцыйнасць паводле ўласнай палітыкі; мы бачым іх толькі як абагульненую статыстыку.';

  @override
  String get patternPlaySteps => 'Прайграць крок за крокам';

  @override
  String get patternPreviewHint =>
      'Пацягніце, каб пакруціць узор і ўбачыць усе бакі';

  @override
  String get scanPaintHint =>
      'Выберыце колер унізе і націскайце на наклейкі, каб іх зафарбаваць · Утрымлівайце грань, каб рэдагаваць яе зблізку';

  @override
  String get scanFaceEditorHint =>
      'Націсніце на наклейку, каб яе зафарбаваць · Палоскі вакол паказваюць суседнія грані';

  @override
  String get scanFriendlyRetry =>
      'Выйшла не так? Нічога страшнага, паспрабуйце адсканаваць яшчэ раз';

  @override
  String get scanScanAgain => 'Сканаваць яшчэ раз';

  @override
  String get solveSomethingWrong => 'Нешта пайшло не так?';

  @override
  String get solveRescanBody =>
      'Пачалі, і нешта пераблыталася? Адскануйце зараз, і рашэнне будзе яшчэ карацейшым!';

  @override
  String get solveRescanNow => 'Сканаваць зараз';

  @override
  String get solveKeepGoing => 'Працягнуць';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сабрана за $count хода!',
      many: 'Сабрана за $count хадоў!',
      few: 'Сабрана за $count хады!',
      one: 'Сабрана за $count ход!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Узор гатовы за $count хода!',
      many: 'Узор гатовы за $count хадоў!',
      few: 'Узор гатовы за $count хады!',
      one: 'Узор гатовы за $count ход!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'Прыгажосць! Пакруціце кубік і палюбуйцеся ім з усіх бакоў.';

  @override
  String get solvedCelebrationBody =>
      'Выдатная праца! Кожная грань зноў аднаго колеру.';

  @override
  String get celebrationContinue => 'Супер!';

  @override
  String get homePlay3d => 'Гуляць у 3D';

  @override
  String get infoMore => 'Падрабязней';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Адкрываем яшчэ $count бясплатнага ўрока ці ўзору…',
      many: 'Адкрываем яшчэ $count бясплатных урокаў і ўзораў…',
      few: 'Адкрываем яшчэ $count бясплатныя ўрокі і ўзоры…',
      one: 'Адкрываем яшчэ $count бясплатны ўрок або ўзор…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Угары: «$top» · Спераду: «$front»';
  }

  @override
  String get chunkTopTurn => 'Паварот верху';

  @override
  String get chunkCubeTurn => 'Паварот усяго кубіка';

  @override
  String get chunkRightTrigger => 'Правы кручок';

  @override
  String get chunkLeftTrigger => 'Левы кручок';

  @override
  String get chunkDownTrigger => 'Круцёлка вуглоў';

  @override
  String get chunkTuckIn => 'Запраўка';

  @override
  String get chunkHalfTurn => 'Падвойны паварот';

  @override
  String get chunkYellowCross => 'Майстар крыжа';

  @override
  String get chunkSune => 'Рыбка';

  @override
  String get chunkEdgeSwap => 'Абмен рэбраў';

  @override
  String get chunkCornerCycle => 'Карусель вуглоў';

  @override
  String get chunkEdgeRight => 'Слізганне направа';

  @override
  String get chunkEdgeLeft => 'Слізганне налева';

  @override
  String get chunkTPerm => 'T-абмен';

  @override
  String get chunkUPerm => 'Карусель рэбраў';

  @override
  String get chunkYPerm => 'Дыяганальны скачок';

  @override
  String get chunkCenterCycle => 'Тасаванне цэнтраў';

  @override
  String get chunkCenterBar => 'Зрух палоскі';

  @override
  String get chunkEdgePair => 'Маланка рэбраў';

  @override
  String get chunkEdgeLast => 'Апошняя маланка';

  @override
  String get chunkParity => 'Рамонт перавернутага рабра';

  @override
  String get chunkPllParity => 'Рамонт перастаўленых рэбраў';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index з $count';
  }

  @override
  String get capCubeTurn =>
      'Павярніце ўвесь кубік, як паказвае стрэлка: слаі застаюцца як ёсць.';

  @override
  String get capTopTurn =>
      'Павярніце толькі верхні слой, каб падрыхтаваць наступны ход.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Круціце толькі верх, пакуль рабро «$piece» не стане дакладна над цэнтрам «$center».';
  }

  @override
  String capCrossDrop(String center) {
    return 'Павярніце бок «$center» двойчы: рабро апусціцца побач з белым цэнтрам.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Не тое месца! Павярніце гэты бок двойчы, каб падняць рабро «$piece» наверх.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Падыміце рабро «$piece» наверх: бок угору, паварот верху, бок уніз.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'Рабро «$piece» перавернутае. Павярніце пярэднюю грань адзін раз, каб яго выняць.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Круціце толькі верх, пакуль рабро «$piece» не будзе ўгары справа, белай наклейкай направа.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Павярніце правы бок уніз: рабро становіцца побач з цэнтрам «$center».';
  }

  @override
  String get capCrossSideIn =>
      'Павярніце пярэднюю грань адзін раз: рабро становіцца на месца, белым уніз.';

  @override
  String get capCrossSideRestore =>
      'Павярніце правы бок назад угору, каб ужо пастаўленыя дэталі вярнуліся дадому.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Круціце толькі верх, пакуль вугал «$piece» не стане над сваім месцам, паміж «$a» і «$b».';
  }

  @override
  String get capCornerTuck =>
      'Запраўце яго: правы бок угору, верх убок, правы бок уніз. Белы апынецца знізу.';

  @override
  String get capCornerRepeat =>
      'Той самы трыгер яшчэ раз: кожны крыху разгортвае вугал. Трымайце месца спераду справа.';

  @override
  String capCornerPop(String piece) {
    return 'Вугал «$piece» затрымаўся на сваім месцы. Гэты першы трыгер выводзіць яго наверх.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Апошні трыгер: вугал «$piece» становіцца на месца белым уніз!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Круціце толькі верх, пакуль пярэдні колер рабра «$piece» не супадзе з цэнтрам «$center».';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Частка 1: адвядзіце рабро «$piece» убок і падыміце вугал гэтага месца наверх.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Частка 2: апусціце вугал назад, і рабро стане на месца «$a»–«$b».';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'Рабро «$piece» затрымалася на сваім месцы. Устаўце туды любое верхняе рабро, каб яго выштурхнуць.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Цяпер рабро «$piece» угары: выраўнуйце яго і ўстаўце, як раней.';
  }

  @override
  String get capYellowAimL =>
      'Круціце толькі верх, каб жоўтая L глядзела назад налева.';

  @override
  String get capYellowAimLine =>
      'Круціце толькі верх, каб жоўтая лінія ішла злева направа.';

  @override
  String get capYellowDot =>
      'Кропка: толькі жоўты цэнтр. Адзін круг ператворыць яе ў L.';

  @override
  String get capYellowL => 'Форма L: гэты круг ператворыць яе ў лінію.';

  @override
  String get capYellowLine => 'Лінія: яшчэ адзін круг — і жоўты крыж гатовы!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Круціце толькі верх, пакуль два рэбры не супадуць, як рабро «$piece» з цэнтрам «$center». Два супалі, так!';
  }

  @override
  String get capEdgesSwap =>
      'Задняе і правае рэбры ўжо супадаюць: абмен мяняе месцамі пярэдняе і левае.';

  @override
  String get capEdgesOpposite =>
      'Супадаюць толькі процілеглыя рэбры. Выканайце абмен адзін раз адсюль, і супадуць два суседнія.';

  @override
  String capCornersHome(String piece) {
    return 'Вугал «$piece» ужо дома. Трымайце яго спераду справа, пакуль астатнія тры рухаюцца.';
  }

  @override
  String get capCornersNone =>
      'Ніводзін жоўты вугал яшчэ не дома. Адзін цыкл адсюль верне адзін дадому.';

  @override
  String capTwist(String piece) {
    return 'Ніжні трыгер двойчы: вугал «$piece» разгортваецца на крок. Паўтарайце парамі, пакуль жоўты не будзе ўгары.';
  }

  @override
  String get capTwistKeepGoing =>
      'Працягвайце! Ніз зараз бязладны; ён адновіцца сам з апошнім вуглом.';

  @override
  String get capTwistDone => 'Жоўты ўгары: гэты вугал гатовы!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'Рабро «$piece» знізу, але не на сваім месцы. Падыміце яго наверх, пастаўце над цэнтрам «$center» і апусціце.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'Рабро «$piece» угары, але белы глядзіць убок. Падвядзіце яго ўгару направа, далей правы бок уніз, пярэдняя, правы ўгору: яно стане побач з цэнтрам «$center».';
  }

  @override
  String get stepCrossWrongSlot => 'Рабро не на сваім месцы';

  @override
  String get stepCrossFlipped => 'Рабро перавернутае на месцы';

  @override
  String get stepCrossTopSide => 'Белы глядзіць убок';

  @override
  String get stepCrossTopSideBody =>
      'Белае рабро ўгары, белая наклейка якога глядзіць убок, пасля падвойнага павароту стала б перавернутым. Замест гэтага трымайце спераду цэнтр яго другога колеру і круціце верх, пакуль рабро не будзе ўгары справа, белым направа. Потым павярніце правы бок уніз, пярэднюю грань адзін раз, а правы бок зноў угору.';

  @override
  String get stepCornersFacing => 'Белы глядзіць на вас';

  @override
  String get stepCornersStuck => 'Вугал затрымаўся ўнізе';

  @override
  String get stepMiddleStuck => 'Рабро затрымалася на месцы';

  @override
  String get stepYellowLine => 'Выпадак: лінія';

  @override
  String get stepYellowL => 'Выпадак: форма L';

  @override
  String get stepYellowDot => 'Выпадак: кропка';

  @override
  String get stepEdgesAdjacent => 'Супадаюць два суседнія';

  @override
  String get stepEdgesOpposite => 'Супадаюць процілеглыя рэбры';

  @override
  String get stepCornersTwice => 'Два цыклы';

  @override
  String get stepCornersNoneHome => 'Ніводзін вугал яшчэ не дома';

  @override
  String get stepTwistMore => 'Вугал, якому трэба чатыры';

  @override
  String get stepTwoSuneTwice => 'Адзін вугал угары, люстрана';

  @override
  String get lessonChallengeTitle => 'Выклік з сапраўдным кубікам';

  @override
  String lessonChallenge(String stage) {
    return 'Перамяшайце свой кубік і збярыце яго да этапу «$stage» 5 разоў перад наступным урокам!';
  }

  @override
  String get lessonChallengeIntro =>
      'Вазьміце кубік і паўтарыце кожны ход гэтага ўрока 5 разоў, пакуль рукі не запомняць.';

  @override
  String get lessonChallengeScan => 'Сканаваць мой сапраўдны кубік';

  @override
  String get lessonChallengeOnScreen => 'Перамяшаны кубік на экране';

  @override
  String get lessonShowWord => 'Паказаць новыя словы';

  @override
  String get introAlgorithmsHeading => 'Алгарытмы гэтага ўрока';

  @override
  String get lessonReplay => 'Паўтарыць урок';

  @override
  String get cubeSecretsTitle => 'Таямніцы кубіка';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Адкрыта: $count',
      many: 'Адкрыта: $count',
      few: 'Адкрыта: $count',
      one: 'Адкрыта: $count',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Кожнае відэа, прагледжанае ў CubeMentor да канца, адкрывае новую таямніцу кубіка. Колькі адкрыеце вы?';

  @override
  String get cubeSecretsCompare =>
      'Параўнайце з сябрамі — можа, яны ўжо адкрылі больш таямніц, чым вы, і вы зможаце падгледзець іх!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Таямніца №$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Наступная таямніца: №$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'Тут хаваецца новая таямніца і чакае, пакуль яе адкрыюць.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Прагледзьце відэа, каб адкрыць таямніцу №$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Таямніца адкрыта! (№$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Выдатна! Дзякуючы прагляду вы толькі што адкрылі новую таямніцу кубіка!';

  @override
  String get cubeSecretsAwesome => 'Супер!';

  @override
  String get cubeSecretsNoVideo =>
      'Зараз няма даступнага відэа. Паспрабуйце крыху пазней!';

  @override
  String get cubeSecretsAllFound =>
      'Пакуль што вы адкрылі ўсе таямніцы. Круціце кубік далей!';

  @override
  String get cubeSecret1 =>
      'Кубік 3×3 можна перамяшаць 43 252 003 274 489 856 000 рознымі спосабамі. Калі глядзець па адным за секунду, спатрэбіцца каля 1,4 трыльёна гадоў: гэта прыкладна ў 100 разоў больш за ўзрост Сусвету!';

  @override
  String get cubeSecret2 =>
      'Любы перамяшаны 3×3 можна сабраць не больш чым за 20 хадоў. Каб даказаць гэта ў 2010 годзе, камп’ютары, якія даў Google, патрацілі каля 35 гадоў машыннага часу!';

  @override
  String get cubeSecret3 =>
      'У 2024 годзе робат інжынераў Mitsubishi Electric сабраў кубік за 0,305 секунды: прыкладна столькі вы міргаеце!';

  @override
  String get cubeSecret4 =>
      'Эрнё Рубік, вынаходнік кубіка, патраціў больш за месяц, каб упершыню сабраць уласную галаваломку.';

  @override
  String get cubeSecret5 =>
      'Паўтарайце любую паслядоўнасць хадоў зноў і зноў, і кубік заўсёды вернецца ў сабраны стан. Самай доўгай трэба не больш за 1260 паўтораў!';

  @override
  String get cubeSecret6 =>
      'Лепшыя майстры зборкі ўсляпую запамінаюць больш за 60 перамяшаных кубікаў, надзяваюць павязку і збіраюць усе менш чым за гадзіну.';

  @override
  String get cubeSecret7 =>
      'Разбярыце кубік і складзіце дэталі наўздагад: толькі ў 1 выпадку з 12 яго яшчэ можна будзе сабраць.';

  @override
  String get cubeSecret8 =>
      'Толькі каля 490 мільёнаў становішчаў сапраўды патрабуюць усіх 20 хадоў. З 43 квінтыльёнаў гэта прыкладна 1 на 90 мільярдаў!';

  @override
  String get cubeSecret9 =>
      'У 2019 годзе рука-робат, якую навучыла OpenAI, асвоіла зборку кубіка адной рукой, нават у гумовай пальчатцы і калі яе штурхалі цацачнай жырафай!';

  @override
  String get cubeSecret10 =>
      'У 1981 годзе 12-гадовы Патрык Босерт напісаў кнігу пра тое, як сабраць кубік, і яна разышлася накладам больш за мільён асобнікаў!';

  @override
  String get cubeSecret11 =>
      'Зрабіце R U R\' U\' шэсць разоў запар, і кубік вернецца дакладна туды, адкуль пачаў. Паспрабуйце проста цяпер!';

  @override
  String get cubeSecret12 =>
      'У 2019 годзе штучны інтэлект DeepCubeA сам навучыўся збіраць кубік без ніякіх чалавечых падказак і часта знаходзіў найкарацейшае рашэнне.';

  @override
  String get cubeSecret13 =>
      'У 2023 годзе Макс Парк сабраў 3×3 за 3,13 секунды на афіцыйных спаборніцтвах. Лепшым цяпер хапае каля 3 секунд!';

  @override
  String get cubeSecret14 =>
      'У «суперфліпе» ўсе рэбры перавернутыя, а астатняе выглядае сабраным. У 1995 годзе гэта стала першым становішчам, для якога даказалі, што патрэбныя ўсе 20 хадоў.';

  @override
  String get cubeSecret15 =>
      'У 2015 годзе 14-гадовы Лукас Этэр першым у свеце сабраў кубік на спаборніцтвах хутчэй чым за 5 секунд: 4,90!';

  @override
  String get cubeSecret16 =>
      'Masterpiece Cube, зроблены ў 1995 годзе з сапраўднага золата і каштоўных камянёў на 185 каратаў, ацанілі ў 1,5 мільёна долараў.';

  @override
  String get cubeSecret17 =>
      'У 1981 годзе матэматыкі маглі даказаць толькі тое, што любы кубік збіраецца за 52 хады. Каб зменшыць гэты лік да 20, спатрэбілася яшчэ амаль 30 гадоў.';

  @override
  String get cubeSecret18 =>
      'У 2014 годзе CubeStormer 3, робат з дэталяў LEGO і смартфона, сабраў кубік за 3,253 секунды.';

  @override
  String get cubeSecret19 =>
      'У 2017 годзе французскі майстар галаваломак Грэгуар Пфеніг пабудаваў рабочы кубік 33×33×33 з больш чым 6000 дэталяў!';

  @override
  String get cubeSecret20 =>
      'Эрнё Рубік зрабіў першы кубік у 1974 годзе з дрэва, каб дапамагчы студэнтам-дызайнерам зразумець, як прадметы рухаюцца ў 3D.';

  @override
  String get cubeSecret21 =>
      'Першы чэмпіянат свету, у Будапешце ў 1982 годзе, выйгралі з часам 22,95 секунды. Сёння тысячы дзяцей збіраюць хутчэй.';

  @override
  String get cubeSecret22 =>
      'Кубікі збіралі нават пад вадой на адным удыху, а Кніга рэкордаў Гінеса адзначае, хто сабраў найбольш.';

  @override
  String get cubeSecret23 =>
      'Кітайскі спідкубер Цюэ Цзяньюй устанавіў рэкорд Гінеса: сабраў тры кубікі, жангліруючы імі!';

  @override
  String get cubeSecret24 =>
      'Тоні Фішэр пабудаваў гіганцкі 3×3 са стараной больш за 1,5 метра, і ён сапраўды круціцца!';

  @override
  String get cubeSecret25 =>
      'Зборка нагамі была афіцыйнай дысцыплінай да 2019 года, і лепшыя ўкладваліся менш чым у 20 секунд!';

  @override
  String get cubeSecret26 =>
      'Калі хтосьці пракруціць на месцы толькі адзін вугал, кубік ужо не сабраць, колькі хадоў ні рабі.';

  @override
  String get cubeSecret27 =>
      'На 3×3 нельга памяняць месцамі толькі дзве дэталі, не зачапіўшы астатніх: абмены заўсёды ідуць парамі.';

  @override
  String get cubeSecret28 =>
      'У фільме 2006 года «У пошуках шчасця» герой Уіла Сміта ўражвае будучага начальніка, сабраўшы кубік у таксі.';

  @override
  String get cubeSecret29 =>
      'У мультфільме Pixar «ВАЛЛ·І» (2008) маленькі робат паказвае Еве кубік, і яна імгненна яго збірае.';

  @override
  String get cubeSecret30 =>
      'У 2014 годзе Google адсвяткаваў 40-годдзе кубіка дудлам, які можна было сапраўды круціць і збіраць.';

  @override
  String get cubeSecret31 =>
      'Джэсіка Фрыдрых, якая праславіла самы папулярны хуткасны метад, — прафесарка ўніверсітэта, што даследуе схаваныя паведамленні ў лічбавых выявах.';

  @override
  String get cubeSecret32 =>
      'У 1976 годзе Тэрутосі Ісігэ запатэнтаваў у Японіі амаль такі самы кубік, прыдумаўшы яго цалкам самастойна.';

  @override
  String get cubeSecret33 =>
      'Яшчэ ў 1972 годзе, да з’яўлення 3×3, Лары Нікалс запатэнтаваў галаваломку 2×2, дэталі якой трымаліся на магнітах.';

  @override
  String get cubeSecret34 =>
      'У дысцыпліне «Найменшая колькасць хадоў» даюць гадзіну, ручку і паперу, каб знайсці найкарацейшае рашэнне. Рэкорд — толькі 16 хадоў!';

  @override
  String get cubeSecret35 =>
      'Для большасці выпадкова перамяшаных кубікаў найкарацейшае рашэнне мае роўна 18 хадоў.';

  @override
  String get cubeSecret36 =>
      'Калі лічыць толькі чвэрці абароту, гэта значыць паўабарота за два хады, любы кубік збіраецца за 26 хадоў. Гэта даказалі ў 2014 годзе.';

  @override
  String get cubeSecret37 =>
      'Кубік 4×4 мае каля 7,4 × 10^45 становішчаў: гэта лік з 46 лічбаў!';

  @override
  String get cubeSecret38 =>
      'У 7×7, найбольшага кубіка афіцыйных спаборніцтваў, столькі становішчаў, што іх лік складаецца са 161 лічбы.';

  @override
  String get cubeSecret39 =>
      'У 2013 годзе Матс Валк першым пераадолеў мяжу ў 6 секунд на спаборніцтвах з вынікам 5,55.';

  @override
  String get cubeSecret40 =>
      'У 2018 годзе Юйшэн Ду сабраў кубік за 3,47 секунды, і гэты сусветны рэкорд пратрымаўся амаль пяць гадоў.';

  @override
  String get cubeSecret41 =>
      'Сусветны рэкорд для 2×2 ужо меншы за паўсекунды. Міргнеш — і прапусціш!';

  @override
  String get cubeSecret42 =>
      'Лепшыя майстры ўсляпую запамінаюць і збіраюць 3×3 разам менш чым за 15 секунд, уключаючы запамінанне!';

  @override
  String get cubeSecret43 =>
      'Тыя, хто збірае ўсляпую, ператвараюць дэталі ў літары, а літары ў смешныя словы і гісторыі, каб запомніць увесь скрамбл.';

  @override
  String get cubeSecret44 =>
      'У 2016 годзе робат Sub1 Reloaded першым сярод машын сабраў кубік хутчэй чым за секунду: 0,637!';

  @override
  String get cubeSecret45 =>
      'У 2018 годзе два студэнты MIT пабудавалі робата, які сабраў кубік за 0,38 секунды.';

  @override
  String get cubeSecret46 =>
      'У 2011 годзе Оскар ван Дэвентэр стварыў рабочы кубік 17×17×17, надрукаваны дэталь за дэталлю на 3D-прынтары.';

  @override
  String get cubeSecret47 =>
      'Калі важны і паварот малюнка на цэнтрах, у 3×3 у 2048 разоў больш становішчаў, чым у звычайнага.';

  @override
  String get cubeSecret48 =>
      'Мегамінкс мае 12 граняў і каля 10^68 становішчаў: гэта лік з 69 лічбаў.';

  @override
  String get cubeSecret49 =>
      'Кубік 2×2 мае 3 674 160 становішчаў, і кожнае з іх можна сабраць не больш чым за 11 хадоў.';

  @override
  String get cubeSecret50 =>
      'З дапамогай кубіка матэматыкі выкладаюць «тэорыю груп»: раздзел матэматыкі пра дзеянні, якія можна спалучаць і адмяняць.';

  @override
  String get cubeSecret51 =>
      'Са сабранага кубіка можна зрабіць 18 розных хадоў, а ўжо пасля двух хадоў ёсць 243 розныя становішчы.';

  @override
  String get cubeSecret52 =>
      'Калі перавярнуць на месцы адно рабро, 3×3 таксама немагчыма сабраць, пакуль не перавернеш яго назад.';

  @override
  String get cubeSecret53 =>
      'У 4×4 няма нерухомых цэнтраў. Таму ў вялікіх кубікаў бывае «парытэт»: дзіўныя выпадкі, немагчымыя на 3×3.';

  @override
  String get cubeSecret54 =>
      'На 3×3 цэнтры ніколі не мяняюцца месцамі. Таму на стандартным кубіку белы заўсёды насупраць жоўтага.';

  @override
  String get cubeSecret55 =>
      'Дакументальны фільм Netflix «The Speed Cubers» (2020) расказвае пра сяброўства чэмпіёнаў Фелікса Земдэгса і Макса Парка.';

  @override
  String get cubeSecret56 =>
      'Аўстраліец Фелікс Земдэгс раз за разам біў сусветныя рэкорды на 3×3 на працягу 2010-х.';

  @override
  String get cubeSecret57 =>
      'Упершыню кубік з’явіўся ў продажы ў Венгрыі ў 1977 годзе пад назвай «Магічны кубік».';

  @override
  String get cubeSecret58 =>
      'Па ўсім свеце кубік прадаюць з 1980 года, і з таго часу разышліся сотні мільёнаў: гэта адна з самых папулярных цацак у гісторыі.';

  @override
  String get cubeSecret59 =>
      'У 1983 годзе кубік нават стаў героем уласнага суботняга мультсерыяла: чароўным кубікам з тварам.';

  @override
  String get cubeSecret60 =>
      'Кубік уваходзіць у калекцыю дызайну Музея сучаснага мастацтва ў Нью-Ёрку.';

  @override
  String get cubeSecret61 =>
      'Сусветную асацыяцыю кубіка (WCA), якая праводзіць афіцыйныя спаборніцтвы, заснавалі ў 2004 годзе. З таго часу ў іх удзельнічалі сотні тысяч людзей.';

  @override
  String get cubeSecret62 =>
      'Афіцыйныя спаборніцтвы па зборцы кубіка праходзяць больш чым у 100 краінах.';

  @override
  String get cubeSecret63 =>
      'Самыя хуткія спідкуберы робяць больш за 10 паваротаў кожную секунду.';

  @override
  String get cubeSecret64 =>
      'Лепшыя збіраюць 3×3 адной рукой менш чым за 7 секунд.';

  @override
  String get cubeSecret65 =>
      'Папулярныя хуткасныя метады названыя ў гонар вынаходнікаў: Roux — Жыля Ру, а ZZ — Збігнева Збароўскага.';

  @override
  String get cubeSecret66 =>
      'Хуткасны метад CFOP мае 78 алгарытмаў толькі для апошняга слоя: 57 для OLL і 21 для PLL.';

  @override
  String get cubeSecret67 =>
      'Метад для пачаткоўцаў патрабуе каля 100 хадоў. Спідкуберы з CFOP робяць у сярэднім толькі 55–60.';

  @override
  String get cubeSecret68 =>
      'Джэсіка Фрыдрых выклала свой хуткасны метад у інтэрнэт яшчэ ў 1997 годзе, і ён дагэтуль самы папулярны.';

  @override
  String get cubeSecret69 =>
      'Двухфазны алгарытм Герберта Кацэмбы 1992 года за долю секунды знаходзіць рашэнне прыкладна на 20 хадоў для любога кубіка.';

  @override
  String get cubeSecret70 =>
      'Літары для абазначэння хадоў, як R, U і F, увёў матэматык Дэвід Сінгмастэр каля 1980 года.';

  @override
  String get cubeSecret71 =>
      'Для шахматнага ўзору хопіць трох хадоў: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Куберы даюць любімым алгарытмам смешныя назвы, як Sune, Niklas ці T-perm.';

  @override
  String get cubeSecret73 =>
      'На спаборніцтвах даюць 15 секунд, каб разгледзець кубік да старту таймера, але круціць грані нельга.';

  @override
  String get cubeSecret74 =>
      'Таймер на спаборніцтвах стартуе, калі вы падымаеце рукі з панэляў, і спыняецца, калі кладзяце абедзве назад.';

  @override
  String get cubeSecret75 =>
      'У «сярэднім з 5» лепшы і горшы вынікі адкідаюць, а з трох астатніх бяруць сярэдняе.';

  @override
  String get cubeSecret76 =>
      'Прыкладна з 2016 года ў большасці хуткасных кубікаў ёсць магніты. Яны дапамагаюць слаям роўна станавіцца на месца.';

  @override
  String get cubeSecret77 =>
      'Пад кожнай накрыўкай цэнтра хуткаснага кубіка хаваюцца шруба і спружына, таму яго можна зацягнуць або аслабіць.';

  @override
  String get cubeSecret78 =>
      'Спідкуберы змазваюць кубікі спецыяльнай сіліконавай змазкай, каб яны круціліся хутчэй і плаўней.';

  @override
  String get cubeSecret79 =>
      'Разумныя кубікі з Bluetooth перадаюць кожны ваш паварот у праграму на тэлефоне.';

  @override
  String get cubeSecret80 =>
      'Хуткія куберы амаль не паварочваюць увесь кубік. Яны штурхаюць слаі хуткімі «фінгертрыксамі».';

  @override
  String get cubeSecret81 =>
      'Square-1 мяняе форму, калі яго круціш, таму спачатку трэба зноў зрабіць з яго куб.';

  @override
  String get cubeSecret82 =>
      'Clock — афіцыйная дысцыпліна зусім без рухомых граняў: вы круціце цыферблаты і націскаеце штыфты.';

  @override
  String get cubeSecret83 =>
      'Пірамінкс — галаваломка ў форме піраміды з 933 120 становішчамі, не лічачы простых вяршынек.';

  @override
  String get cubeSecret84 =>
      'Люстраны кубік — гэта 3×3, у якога ўсе бакі аднаго колеру. Яго збіраюць па форме і памеры дэталяў.';

  @override
  String get cubeSecret85 =>
      'Void Cube — гэта 3×3 зусім без цэнтраў: праз адтуліну ў кожнай грані відаць наскрозь.';

  @override
  String get cubeSecret86 =>
      'У Gear Cube паварот адной грані круціць маленькія шасцярні вакол усёй галаваломкі.';

  @override
  String get cubeSecret87 =>
      'Floppy Cube — гэта 3×3, сплюшчаны да аднаго слоя, таму ён выдатна падыходзіць як першая галаваломка.';

  @override
  String get cubeSecret88 =>
      'У Японіі шмат кубікаў маюць іншую схему колераў: белы насупраць сіняга, а не жоўтага.';

  @override
  String get cubeSecret89 =>
      'Мастакі ствараюць велізарныя партрэты з соцень кубікаў: кожны складаюць так, каб яго грань стала некалькімі пікселямі карціны.';

  @override
  String get cubeSecret90 =>
      'Шмат сусветных рэкордаў у спідкубінгу ўстанавілі падлеткі.';

  @override
  String get cubeSecret91 =>
      'У 2×2 зусім няма цэнтраў, таму любы вугал можна лічыць тым, што стаіць на месцы.';

  @override
  String get cubeSecret92 =>
      'У 3×3 відаць 26 дэталяў: 8 вуглоў, 12 рэбраў і 6 цэнтраў.';

  @override
  String get cubeSecret93 =>
      'На вугле 3 наклейкі, на рабры 2, а на цэнтры толькі 1: разам 54 наклейкі на 3×3.';

  @override
  String get cubeSecret94 =>
      'Першы кубік у Венгрыі называўся «Bűvös kocka», што па-венгерску азначае «Магічны кубік».';

  @override
  String get cubeSecret95 =>
      'У 2020 годзе Эрнё Рубік напісаў кнігу «Cubed» пра гісторыю свайго вынаходства.';

  @override
  String get cubeSecret96 =>
      'Пірамінкс, мегамінкс, Square-1 і Clock — афіцыйныя галаваломкі спаборніцтваў побач з кубікамі ад 2×2 да 7×7.';

  @override
  String get cubeSecret97 =>
      'На афіцыйных спаборніцтвах кожны скрамбл стварае камп’ютар, таму ніхто не можа патрэніравацца на такім самым кубіку загадзя.';

  @override
  String get cubeSecret98 =>
      'У 3×3 ёсць 6 колераў, і кожны мае свой процілеглы бок, які ніколі не мяняецца.';

  @override
  String get cubeSecret99 =>
      'Свой лепшы час куберы называюць «PB», ад personal best: асабісты рэкорд.';

  @override
  String get cubeSecret100 =>
      'Збіраць кубік можна з любога боку: колеры цэнтраў заўсёды падкажуць, дзе месца кожнай дэталі.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count з $total';
  }

  @override
  String get coachMessyBottom =>
      'Ніз выглядае бязладна — працягвайце, ён адновіцца сам!';

  @override
  String get coachYellowDone => 'Жоўтая грань гатовая!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Сапраўдная зборка $number з $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Адзначайце зорку пасля кожнай сапраўднай зборкі: $count/$total';
  }

  @override
  String get challengeAllDone => 'Усе 5 гатовыя! Вы сапраўдны кубер!';

  @override
  String get holdFlipYellowTitle => 'Перавярніце жоўтым угору';

  @override
  String get holdFlipYellowBody =>
      'Павярніце ўвесь кубік так, каб жоўты цэнтр быў угары, а белы знізу. Трымайце яго так да канца зборкі, як у Акадэміі.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Адкрытыя таямніцы';

  @override
  String get stepTwoFlip => 'Перавярніце кубік';

  @override
  String get stepTwoFlipBody =>
      'Белы бок гатовы! Перавярніце кубік: белы знізу, жоўты ўгары. Цяпер палічыце вуглы, якія глядзяць жоўтым угору: ніводнага, адзін або два. Далей адзін вясёлы ход, які зробіць іх усе жоўтымі.';

  @override
  String get stepCornersRight => 'Белы глядзіць направа';

  @override
  String get stepMiddleWrongSlot => 'Рабро на чужым месцы';

  @override
  String get stepMiddleWrongSlotBody =>
      'Рабро без жоўтага можа стаяць на месцы іншага рабра. Адпраўце туды любое верхняе рабро, каб выштурхнуць яго наверх, а потым выраўнуйце і ўстаўце туды, дзе яму належыць быць.';

  @override
  String get stepTwistThree => 'Тры вуглы павернутыя';

  @override
  String get stepTwistAll => 'Усе чатыры павернутыя';

  @override
  String get stepF2lWhiteUp => 'Белы глядзіць угору';

  @override
  String get stepF2lWhiteUpBody =>
      'Вугал, які глядзіць белым угору, яшчэ нельга ўставіць. Падыміце месца, павярніце верх двойчы і вярніце месца назад: цяпер белы глядзіць убок, а вугал і рабро ўтвараюць пару. Потым устаўце пару.';

  @override
  String get stepF2lSplit => 'Вугал і рабро асобна';

  @override
  String get stepF2lSplitBody =>
      'Калі вугал і яго рабро стаяць угары асобна, спачатку злучыце іх. Скарыстайцеся пустым месцам: падыміце яго, павярніце верх, каб звесці дзве дэталі, і вярніце назад. Калі яны стануць побач як пара, устаўце іх.';

  @override
  String get stepF2lStuck => 'Дэталь затрымалася на месцы';

  @override
  String get stepF2lStuckBody =>
      'Вугал або рабро, якія затрымаліся на месцы ці стаяць у пары з чужой дэталлю, спачатку трэба выняць. Падыміце дэталь наверх кароткай устаўкай, а потым складзіце пару і ўстаўце, як любую іншую.';

  @override
  String get stepOllNoneUp => 'Ніводнага жоўтага вугла ўгары';

  @override
  String get stepOllNoneUpBody =>
      'Ніводзін вугал не паказвае жоўты ўгары? Круціце верх, пакуль пярэдні левы вугал не паглядзіць жоўтым налева, а потым выканайце Sune. Палічыце зноў і падрыхтуйцеся да наступнага Sune: адзіны вугал з жоўтым угары павінен быць спераду злева.';

  @override
  String get stepOllTwoUp => 'Два жоўтыя вуглы ўгары';

  @override
  String get stepOllTwoUpBody =>
      'Два вуглы паказваюць жоўты ўгары? Круціце верх, пакуль пярэдні левы вугал не паглядзіць жоўтым на вас, а потым выканайце Sune. Палічыце зноў і паўтарыце; не больш за тры Sune.';

  @override
  String get stepPllDiagonal => 'Фар няма';

  @override
  String get stepPllDiagonalBody =>
      'Калі фар няма ні на адным баку, трэба памяняць два вуглы па дыяганалі: выканайце Y-perm з любога боку. Потым праверце рэбры: калі яны яшчэ не гатовыя, завяршыце іх з дапамогай U-perm.';

  @override
  String get stepPllUTwice => 'Рэбры не ў той бок';

  @override
  String get stepPllNoEdge => 'Ніводнае рабро не супадае';

  @override
  String get stepBigCenterBar => 'Складзіце цэнтр';

  @override
  String get stepBigCenterBarBody =>
      'Злучыце дзве аднолькавыя цэнтральныя дэталі ў палоску, завядзіце яе на сваю грань унутраным слоем, павярніце верх і вярніце слой назад. Складзіце адзін цэнтр, потым процілеглы, а тады чатыры па крузе.';

  @override
  String get stepLastTwoCenters => 'Два апошнія цэнтры';

  @override
  String get stepLastTwoCentersBody =>
      'Калі застаюцца толькі два цэнтры, мяняйце паміж імі цэлыя палоскі: падыміце палоску ўнутраным слоем, павярніце верх на паўабарота і апусціце назад. Астатнія чатыры цэнтры застаюцца гатовымі.';

  @override
  String get stepEdgeFlipped => 'Перавернутае крыло';

  @override
  String get stepEdgeFlippedBody =>
      'Часам патрэбнае крыло стаіць перавернутым, таму яго колеры глядзяць не туды і два крылы не злучаюцца. Спачатку перавярніце гэта рабро на месцы «Пераваротам крыла», а потым спарце як заўсёды: слой, падстаноўка, слой назад.';

  @override
  String get stepParityCorners => 'Перастаўленыя два вуглы';

  @override
  String get stepParityCornersBody =>
      'Толькі два верхнія вуглы здаюцца перастаўленымі, і больш нічога? Гэта таксама парытэт PLL. Трымайце іх спераду, выканайце рамонт перастаўленых рэбраў, павярніце верх, каб яны перайшлі направа, і завяршыце з дапамогай T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'Рабро «$piece» стаіць на чужым месцы ў сярэднім слоі. Адпраўце туды любое верхняе рабро, каб яго выштурхнуць, а потым выраўнуйце і ўстаўце паміж «$a» і «$b».';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Ніводзін жоўты вугал не глядзіць угору. Павярніце верх так, каб пярэдні левы вугал меў жоўты злева, цэнтр «$front» да вас, і выканайце Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Два жоўтыя вуглы глядзяць угору. Павярніце верх так, каб пярэдні левы вугал меў жоўты да вас, цэнтр «$front» да вас, і выканайце Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Тры рэбры пайшлі па крузе не ў той бок. Трымайце сабраны бок ззаду і выканайце U-perm яшчэ раз.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'Крыло «$piece» перавернутае і яшчэ не можа спарыцца. Перавярніце рабро на месцы «Пераваротам крыла», а потым спарце: слой, падстаноўка, слой назад.';
  }

  @override
  String get cueParityCorners =>
      'Прыхаваны парытэт PLL: толькі два вуглы здаюцца перастаўленымі. Трымайце іх спераду, выканайце рамонт перастаўленых рэбраў, а потым завяршыце паваротам верху і T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'Рабро «$piece» на чужым месцы. Устаўце туды любое верхняе рабро, каб яго выштурхнуць.';
  }

  @override
  String get chunkEdgeFlip => 'Пераварот крыла';

  @override
  String get holdPillHint =>
      'Націсніце, каб вярнуць 3D-кубік да гэтага выгляду';

  @override
  String get algorithmPractice => 'Трэніраваць алгарытм';

  @override
  String get algorithmPracticeAgain => 'Трэніраваць яшчэ раз';

  @override
  String lessonExampleDone(int index) {
    return 'Прыклад $index гатовы — выдатная праца!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Практыка $index гатовая — вы справіліся!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Вымае пярэдні правы вугал і ставіць яго назад: чатыры хады, на якіх пабудаваная большасць алгарытмаў.';

  @override
  String get algoPurposeRightTrigger =>
      'Апускае вугал над пярэднім правым месцам у ніжні слой; паўтарайце, пакуль ён не стане сабраным.';

  @override
  String get algoPurposeLeftTrigger =>
      'Апускае вугал над пярэднім левым месцам у ніжні слой; паўтарайце, пакуль ён не стане сабраным.';

  @override
  String get algoPurposeDownTrigger =>
      'Разгортвае пярэдні правы верхні вугал на месцы; паўтарайце, пакуль жоўты не паглядзіць угору.';

  @override
  String get algoPurposeEdgeRight =>
      'Устаўляе пярэдняе верхняе рабро на правае месца сярэдняга слоя.';

  @override
  String get algoPurposeEdgeLeft =>
      'Устаўляе пярэдняе верхняе рабро на левае месца сярэдняга слоя.';

  @override
  String get algoPurposeYellowCross =>
      'Пераварочвае верхнія рэбры, ператвараючы жоўтую кропку, L або лінію ў жоўты крыж.';

  @override
  String get algoPurposeSune =>
      'Разгортвае тры верхнія вуглы адразу, каб завяршыць жоўты верх, не зламаўшы слаёў пад ім.';

  @override
  String get algoPurposeEdgeSwap =>
      'Мяняе месцамі пярэдняе і левае верхнія рэбры, а астатні жоўты крыж застаецца на месцы.';

  @override
  String get algoPurposeCornerCycle =>
      'Рухае тры верхнія вуглы па крузе, а пярэдні правы вугал застаецца на месцы.';

  @override
  String get algoPurposeTPerm =>
      'Мяняе месцамі два суседнія верхнія вуглы (і два верхнія рэбры), не чапаючы слаёў пад імі.';

  @override
  String get algoPurposeTPermTwo =>
      'Мяняе месцамі два суседнія верхнія вуглы, не чапаючы ніжняга слоя.';

  @override
  String get algoPurposeYPerm =>
      'Мяняе месцамі два верхнія вуглы па дыяганалі (і два верхнія рэбры), не чапаючы слаёў пад імі.';

  @override
  String get algoPurposeYPermTwo =>
      'Мяняе месцамі два верхнія вуглы па дыяганалі, не чапаючы ніжняга слоя.';

  @override
  String get algoPurposeUPerm =>
      'Перастаўляе тры верхнія рэбры па крузе, а ўсе чатыры вуглы застаюцца на месцы.';

  @override
  String get algoPurposeCenterBar =>
      'Заводзіць палоску цэнтраў зверху ў пярэдні цэнтр, а потым вяртае слой на месца.';

  @override
  String get algoPurposeCenterCycle =>
      'Перастаўляе тры цэнтральныя дэталі па крузе, каб завесці патрэбную, не ламаючы гатовых цэнтраў.';

  @override
  String get algoPurposeEdgePair =>
      'Злучае дзве аднолькавыя рэберныя дэталі ў адно рабро і хавае яго, захоўваючы цэнтры.';

  @override
  String get algoPurposeEdgeLast =>
      'Спарвае два апошнія рэбры адначасова, а цэнтры застаюцца сабранымі.';

  @override
  String get algoPurposeEdgeFlip =>
      'Пераварочвае пярэдняе правае рабро на месцы, каб яго дэталі маглі спарыцца.';

  @override
  String get algoPurposeOllParity =>
      'Пераварочвае адно-адзінае верхняе рабро — выпадак, немагчымы на 3×3 (парытэт OLL).';

  @override
  String get algoPurposeFiveParity =>
      'Выпраўляе апошняе рабро 5×5, якое не спарваецца, мяняючы месцамі дзве яго вонкавыя дэталі.';

  @override
  String get algoPurposePllParity =>
      'Мяняе месцамі пярэдняе і задняе верхнія рэбры — абмен, немагчымы на 3×3 (парытэт PLL).';
}
