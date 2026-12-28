// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Скануйте, збирайте й опановуйте всі кубики від 2×2 до 6×6.';

  @override
  String get chooseCubeSize => 'Оберіть свій кубик';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Новачок';

  @override
  String get cubeLevel3 => 'Класика';

  @override
  String get cubeLevel4 => 'Просунутий';

  @override
  String get cubeLevel5 => 'Експерт';

  @override
  String get cubeLevel6 => 'Майстер';

  @override
  String get carouselPrevious => 'Попередній кубик';

  @override
  String get carouselNext => 'Наступний кубик';

  @override
  String get chooseMode => 'Що хочете зробити?';

  @override
  String get modePlayground => '3D-майданчик';

  @override
  String get modePlaygroundDesc =>
      'Крутіть шари, перемішуйте й повторюйте ходи в 3D.';

  @override
  String get modeScanSolve => 'Скан і збирання';

  @override
  String get modeScanSolveDesc =>
      'Відскануйте кубик камерою та отримайте розв’язок.';

  @override
  String get modeAcademy => 'Академія';

  @override
  String get modeAcademyDesc =>
      'Навчайтеся крок за кроком на інтерактивних уроках.';

  @override
  String get language => 'Мова';

  @override
  String get languageSearch => 'Пошук мови';

  @override
  String get languageNoResults => 'Жодна мова не відповідає запиту.';

  @override
  String playgroundTitle(int size) {
    return 'Майданчик $size×$size';
  }

  @override
  String get scramble => 'Перемішати';

  @override
  String get reset => 'Скинути';

  @override
  String get undo => 'Скасувати';

  @override
  String get speed => 'Швидкість';

  @override
  String get xray => 'Рентген: бачити кубик наскрізь';

  @override
  String get prime => 'Штрих';

  @override
  String get wide => 'Широкий';

  @override
  String layer(int index) {
    return 'Шар $index';
  }

  @override
  String get cubeRotations => 'Обертання кубика';

  @override
  String get play => 'Пуск';

  @override
  String get pause => 'Пауза';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ходу',
      many: '$count ходів',
      few: '$count ходи',
      one: '$count хід',
      zero: 'Немає ходів',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Зібрано';

  @override
  String get scrambled => 'Перемішано';

  @override
  String get orbitHint =>
      'Потягніть ряд, щоб повернути його · Потягніть тло, щоб оглянути кубик';

  @override
  String get notationPad => 'Кнопки ходів';

  @override
  String get solve => 'Зібрати';

  @override
  String get solving => 'Збираю…';

  @override
  String get solveFast => 'Швидке збирання';

  @override
  String get solveLearn => 'Вчитися крок за кроком';

  @override
  String get solveModeGuided => 'З підказками (3 шари)';

  @override
  String get solveModeFast => 'Швидко (оптимально)';

  @override
  String solveUnavailable(int size) {
    return 'Збирач $size×$size з’явиться в наступному оновленні.';
  }

  @override
  String get solveAlreadySolved => 'Кубик уже зібрано.';

  @override
  String solveFailed(String reason) {
    return 'Цей кубик неможливо зібрати ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'Модуль розв’язання недоступний на цьому пристрої.';

  @override
  String get solveComplete => 'Зібрано! Чудова робота.';

  @override
  String solveSummary(int count) {
    return 'Ходів: $count';
  }

  @override
  String get nextMove => 'Наступний хід';

  @override
  String get previousMove => 'Попередній хід';

  @override
  String get halfTurnHalfway =>
      'Чудово, половина шляху! Поверніть ще раз, щоб завершити подвійний поворот (180°).';

  @override
  String get wideTurnInner =>
      'Чудово! Тепер проведіть по сусідньому внутрішньому шару, щоб завершити широкий поворот.';

  @override
  String get wideTurnOuter =>
      'Чудово! Тепер проведіть по сусідньому зовнішньому шару, щоб завершити широкий поворот.';

  @override
  String get wideTurnMore =>
      'Чудово! Проводьте по шарах один за одним за стрілкою, щоб завершити широкий поворот.';

  @override
  String get guideSwipeHint =>
      'Проведіть по шару під стрілкою в її напрямку або торкніться «Далі».';

  @override
  String get guideRotateHint =>
      'Поверніть увесь кубик, як показує стрілка: торкніться «Далі».';

  @override
  String get guideWrongMove =>
      'Не той поворот, нічого страшного! Рухайтеся за підсвіченою стрілкою.';

  @override
  String get guideExit => 'Вийти з підказок';

  @override
  String get colorWhite => 'білий';

  @override
  String get colorYellow => 'жовтий';

  @override
  String get colorGreen => 'зелений';

  @override
  String get colorBlue => 'синій';

  @override
  String get colorRed => 'червоний';

  @override
  String get colorOrange => 'помаранчевий';

  @override
  String get phaseOptimal2x2 => 'Оптимальний розв’язок';

  @override
  String get phaseKociemba1 => 'Фаза 1 · Орієнтація деталей';

  @override
  String get phaseKociemba2 => 'Фаза 2 · Завершення кубика';

  @override
  String get phaseLblCross => 'Білий хрест';

  @override
  String get phaseLblCorners => 'Кути першого шару';

  @override
  String get phaseLblMiddle => 'Ребра середнього шару';

  @override
  String get phaseLblYellowCross => 'Жовтий хрест';

  @override
  String get phaseLblYellowEdges => 'Вирівняти ребра жовтого хреста';

  @override
  String get phaseLblYellowCorners => 'Розставити жовті кути';

  @override
  String get phaseLblYellowCornersOrient => 'Розвернути жовті кути';

  @override
  String get crownFirst => 'Перший шар';

  @override
  String get crownSecond => 'Другий шар';

  @override
  String get crownThird => 'Третій шар';

  @override
  String get crownFirstGoal => 'Біла грань і перший шар';

  @override
  String get crownSecondGoal => 'Середній шар';

  @override
  String get crownThirdGoal => 'Жовта грань і останній шар';

  @override
  String get subStepGoal11 =>
      'Складіть білий хрест, де кожне біле ребро збігається ще й із кольором сусіднього центру.';

  @override
  String get subStepGoal12 =>
      'Вставте 4 білі кути на їхні місця, щоб завершити білу грань і весь перший шар.';

  @override
  String get subStepGoal21 =>
      'Вставте 4 ребра середнього шару, не зачепивши перший шар.';

  @override
  String get subStepGoal31 => 'Складіть жовтий хрест на останньому шарі.';

  @override
  String get subStepGoal32 =>
      'Міняйте місцями ребра жовтого хреста, доки кожне не збіжиться зі своїм бічним центром.';

  @override
  String get subStepGoal33 =>
      'Перемістіть 4 жовті кути на правильні місця, навіть якщо вони ще повернуті.';

  @override
  String get subStepGoal34 =>
      'Розвертайте кожен жовтий кут на місці, доки всі наліпки не збіжаться й кубик не буде зібрано.';

  @override
  String get explainOptimal2x2 =>
      'Найкоротший можливий розв’язок, знайдений перебором усіх положень 2×2.';

  @override
  String get explainKociemba1 =>
      'Зорієнтуйте всі деталі та зберіть ребра середнього шару в середньому шарі.';

  @override
  String get explainKociemba2 =>
      'Завершіть лише ходами U, D та півобертами, які зберігають цю орієнтацію.';

  @override
  String get explainLblOrient =>
      'Поверніть увесь кубик так, щоб білий центр дивився вниз.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Опустіть ребро «$piece» до білого центру так, щоб збігся його бічний колір.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Ромашка: підніміть ребро «$piece» до жовтого центру, білим догори, як пелюстку.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Крутіть верхній шар, доки пелюстка «$piece» не стане точно над центром свого бічного кольору.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Поверніть цю грань двічі (180°), щоб опустити ребро «$piece» до білого центру: ще один промінь білого хреста.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'Кут «$piece» застряг не на своєму місці. Підніміть його нагору за допомогою R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Крутіть верхній шар, доки кут «$piece» не стане над своїм місцем.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Повторюйте R U R\' U\', доки кут «$piece» не стане на місце.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'Ребро «$piece» стоїть у середньому шарі, але неправильно. Виведіть його нагору.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Поверніть верхній шар так, щоб бічний колір ребра «$piece» збігся з його центром.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Вставте ребро «$piece» праворуч: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Вставте ребро «$piece» ліворуч: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Поверніть верхній шар, щоб підготувати жовту фігуру до наступного алгоритму.';

  @override
  String get explainLblYellowCrossAlg =>
      'Складіть жовтий хрест за допомогою F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Поверніть верхній шар, щоб сумістити жовті ребра з їхніми центрами.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Поміняйте жовті ребра місцями за допомогою R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Переставте жовті кути по колу на їхні місця за допомогою U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Поверніть верхній шар, щоб підвести наступний незібраний жовтий кут уперед праворуч.';

  @override
  String get explainLblCornerTwist =>
      'Повторюйте R\' D\' R D, доки жовтий не подивиться вгору. Низ наприкінці відновиться сам.';

  @override
  String get explainLblFinalAlign =>
      'Поверніть верхній шар, щоб завершити кубик.';

  @override
  String scanTitle(int size) {
    return 'Сканування $size×$size';
  }

  @override
  String get scanManualInput => 'Ввести кольори вручну';

  @override
  String get scanUseCamera => 'Сканувати камерою';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Грань $current з $total';
  }

  @override
  String get faceUp => 'Верхня грань';

  @override
  String get faceRight => 'Права грань';

  @override
  String get faceFront => 'Передня грань';

  @override
  String get faceDown => 'Нижня грань';

  @override
  String get faceLeft => 'Ліва грань';

  @override
  String get faceBack => 'Задня грань';

  @override
  String get scanHintFront =>
      'Тримайте кубик будь-якою гранню до себе. Це ваш перед: під час сканування нехай угорі лишається та сама грань.';

  @override
  String get scanHintRight =>
      'Від передньої грані поверніть увесь кубик ліворуч один раз, щоб до вас дивилася права грань.';

  @override
  String get scanHintBack =>
      'Від передньої грані поверніть увесь кубик ліворуч двічі.';

  @override
  String get scanHintLeft =>
      'Від передньої грані поверніть увесь кубик праворуч один раз.';

  @override
  String get scanHintUp =>
      'Від передньої грані нахиліть верх до себе, щоб він дивився в камеру.';

  @override
  String get scanHintDown =>
      'Від передньої грані нахиліть низ до себе, щоб він дивився в камеру.';

  @override
  String get scanAlignHint => 'Покажіть грань повністю: знімок зробиться сам';

  @override
  String get scanCapture => 'Зняти грань';

  @override
  String get scanGlareTip =>
      'Помічено відблиск: трохи нахиліть кубик або тримайте телефон над ним, щоб затулити світло згори.';

  @override
  String get scanDimTip =>
      'Надто темно: перейдіть до яскравішого світла або ввімкніть ліхтарик.';

  @override
  String get scanTorch => 'Ліхтарик';

  @override
  String get scanGuideLabel =>
      'Підказка сканування: відскановані грані кольорові. Торкніться відсканованої грані, щоб зняти її знову.';

  @override
  String get scanTapToRescan =>
      'Торкніться відсканованої грані, щоб зняти її знову.';

  @override
  String get scanCameraMissing => 'На цьому пристрої не знайдено камери.';

  @override
  String get scanCameraDenied =>
      'Доступ до камери заборонено. Ви все одно можете ввести кольори вручну.';

  @override
  String get scanCameraFailed => 'Не вдалося запустити камеру.';

  @override
  String get scanAllGood => 'Усі наліпки виглядають правильно.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count наліпки виглядають неправильно',
      many: '$count наліпок виглядають неправильно',
      few: '$count наліпки виглядають неправильно',
      one: '$count наліпка виглядає неправильно',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Щось не сходиться';

  @override
  String scanIssueColors(int count) {
    return 'Кожен колір має траплятися рівно $count разів.';
  }

  @override
  String get scanIssueCenters => 'Два центри мають однаковий колір.';

  @override
  String get scanIssuePieces =>
      'Перевірте наліпки, що блимають: їхні кольори не поєднуються.';

  @override
  String get scanIssueTwist =>
      'Перевірте наліпки, що блимають: один кут, схоже, повернутий.';

  @override
  String get scanIssueFlip =>
      'Перевірте наліпки, що блимають: одне ребро, схоже, перевернуте.';

  @override
  String get scanIssueParity =>
      'Перевірте наліпки, що блимають: дві деталі, схоже, помінялися місцями.';

  @override
  String get scanIssueUnavailable =>
      'Перевірка кольорів недоступна на цьому пристрої.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count наліпки було важко розпізнати: погляньте на них.',
      many: '$count наліпок було важко розпізнати: погляньте на них.',
      few: '$count наліпки було важко розпізнати: погляньте на них.',
      one: '$count наліпку було важко розпізнати: погляньте на неї.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Торкніться наліпки, щоб змінити її колір · Утримуйте, щоб відкрити палітру';

  @override
  String get scanRescanFace => 'Сканувати грань знову';

  @override
  String get scanCancelRescan => 'Назад до кольорів';

  @override
  String get scanPaletteTitle => 'Оберіть колір';

  @override
  String get scanOpen3d => 'Відкрити в 3D';

  @override
  String get scanRestart => 'Почати спочатку';

  @override
  String get modeTimer => 'Швидкісний таймер';

  @override
  String get modeTimerDesc =>
      'Скрамбли, огляд, середні результати й особисті рекорди.';

  @override
  String get modeDaily => 'Щоденний виклик';

  @override
  String get modeDailyDesc => 'Новий скрамбл щодня. Не переривайте серію.';

  @override
  String get modePatterns => 'Бібліотека візерунків';

  @override
  String get modePatternsDesc => 'Шахівниці, суперфліп та інше, все у 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серія: $count дня',
      many: 'Серія: $count днів',
      few: 'Серія: $count дні',
      one: 'Серія: $count день',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Академія';

  @override
  String academyProgress(int done, int total) {
    return 'Завершено уроків: $done з $total';
  }

  @override
  String get lessonAdvanced => 'Просунутий';

  @override
  String get lessonNext => 'Далі';

  @override
  String get lessonPrevious => 'Назад';

  @override
  String get lessonFinish => 'Завершити урок';

  @override
  String get lessonComplete => 'Урок завершено!';

  @override
  String get lessonNextLesson => 'Наступний урок';

  @override
  String get lessonBackToAcademy => 'Назад до Академії';

  @override
  String get lessonTryIt =>
      'Ваша черга: проведіть по шару, який показує стрілка, або торкніться «Далі».';

  @override
  String get lessonLookAround =>
      'Потягніть тло, щоб роздивитися кубик з усіх боків.';

  @override
  String holdPrompt(String top, String front) {
    return 'Тримайте кубик так: центр «$top» угорі, центр «$front» до вас.';
  }

  @override
  String get trackBeginner => '3×3 для новачків: шар за шаром';

  @override
  String get trackCfop => 'Знайомство з CFOP';

  @override
  String get trackTwoByTwo => '2×2 для новачків';

  @override
  String get trackBigCubes => 'Великі кубики: редукція та паритет';

  @override
  String moveSentence(String layer, String direction) {
    return 'Поверніть $layer $direction';
  }

  @override
  String get moveFaceR => 'праву грань';

  @override
  String get moveFaceL => 'ліву грань';

  @override
  String get moveFaceU => 'верхню грань';

  @override
  String get moveFaceD => 'нижню грань';

  @override
  String get moveFaceF => 'передню грань';

  @override
  String get moveFaceB => 'задню грань';

  @override
  String moveLayerInner(int depth, String face) {
    return 'шар $depth, рахуючи від грані: $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face (на глибину $depth шарів)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'шари $near–$far, рахуючи від грані: $face';
  }

  @override
  String get moveLayerMiddle => 'середній шар';

  @override
  String get moveDirUp => 'вгору';

  @override
  String get moveDirDown => 'вниз';

  @override
  String get moveDirLeft => 'ліворуч';

  @override
  String get moveDirRight => 'праворуч';

  @override
  String get moveDirClockwise => 'за годинниковою стрілкою';

  @override
  String get moveDirCounter => 'проти годинникової стрілки';

  @override
  String get moveDirBackClockwise =>
      'за годинниковою стрілкою, якщо дивитися ззаду';

  @override
  String get moveDirBackCounter =>
      'проти годинникової стрілки, якщо дивитися ззаду';

  @override
  String get moveDirHalf => 'на пів оберта (двічі)';

  @override
  String get moveRotateX => 'Нахиліть увесь кубик: перед іде вгору';

  @override
  String get moveRotateXPrime => 'Нахиліть увесь кубик: перед іде вниз';

  @override
  String get moveRotateX2 => 'Переверніть увесь кубик: перед іде назад';

  @override
  String get moveRotateY => 'Поверніть увесь кубик: перед іде ліворуч';

  @override
  String get moveRotateYPrime => 'Поверніть увесь кубик: перед іде праворуч';

  @override
  String get moveRotateY2 =>
      'Поверніть увесь кубик на пів оберта: зад стає спереду';

  @override
  String get moveRotateZ =>
      'Перекотіть увесь кубик за годинниковою стрілкою: верх іде праворуч';

  @override
  String get moveRotateZPrime =>
      'Перекотіть увесь кубик проти годинникової стрілки: верх іде ліворуч';

  @override
  String get moveRotateZ2 =>
      'Переверніть увесь кубик догори дном: верх іде вниз';

  @override
  String get phaseReductionCenters => 'Центри';

  @override
  String get phaseReductionEdges => 'Спарювання ребер';

  @override
  String get phaseReductionEdgeParity => 'Паритет ребер';

  @override
  String get phaseReductionOllParity => 'Паритет OLL';

  @override
  String get phaseReductionPllParity => 'Паритет PLL';

  @override
  String get explainReductionCenterBlock =>
      'Повороти внутрішніх шарів, що ставлять на місце кілька центрів одразу.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Поверніть центральну деталь «$piece» на її грань 3-циклом, який не чіпає готових центрів.';
  }

  @override
  String get explainReductionParityCenters =>
      'Відновіть центри, зсунуті поворотом для паритету.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'З’єднайте реберні деталі «$piece» 3-циклом; центри лишаються зібраними.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Останні ребра не можна спарити лише 3-циклами (паритет ребер). Один поворот внутрішнього шару це виправляє.';

  @override
  String get explainReductionOllParity =>
      'Паритет OLL: одне ребро перевернуте, чого на 3×3 не буває. Цей алгоритм перевертає його назад.';

  @override
  String get explainReductionPllParity =>
      'Паритет PLL: два ребра помінялися місцями, на 3×3 це неможливо. Цей алгоритм повертає їх.';

  @override
  String get patternsTitle => 'Бібліотека візерунків';

  @override
  String get patternsHint =>
      'Торкніться візерунка, щоб його переглянути, а потім повторіть на своєму кубику.';

  @override
  String get patternCheckerboard => 'Шахівниця';

  @override
  String get patternCubeInCube => 'Кубик у кубику';

  @override
  String get patternSuperflip => 'Суперфліп';

  @override
  String get patternDots => 'Крапки';

  @override
  String get patternCross => 'Хрест';

  @override
  String get patternPython => 'Пітон';

  @override
  String get phasePattern => 'Складіть візерунок';

  @override
  String get explainPatternStep =>
      'Повторюйте кожен хід на своєму кубику. Торкніться «Зібрати», щоб повернути його до звичного вигляду.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Швидкісний таймер';

  @override
  String get timerHoldToStart => 'Утримуйте, потім відпустіть, щоб почати';

  @override
  String get timerReleaseToStart => 'Відпустіть, щоб почати';

  @override
  String get timerTapToStop => 'Торкніться будь-де, щоб зупинити';

  @override
  String get timerInspectionToggle => 'Огляд 15 с';

  @override
  String get timerLoadingScramble => 'Створюю скрамбл…';

  @override
  String get timerPb => 'Найкращий';

  @override
  String get timerSolves => 'Збирання';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Видалити';

  @override
  String get timerHistory => 'Історія';

  @override
  String get timerNoSolves => 'Збирань ще немає. Перемішайте кубик і вперед!';

  @override
  String get timerNewPb => 'Новий особистий рекорд!';

  @override
  String get timerClearHistory => 'Очистити історію';

  @override
  String get timerScrambleHint =>
      'Тримайте білий угорі, зелений спереду та перемішайте:';

  @override
  String get dailyTitle => 'Щоденний виклик';

  @override
  String dailyFor(String date) {
    return 'Виклик на $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Найкраща серія: $count';
  }

  @override
  String get dailyDone => 'На сьогодні все! Повертайтеся завтра.';

  @override
  String get dailyNotDone =>
      'Зберіть сьогоднішній скрамбл, щоб не перервати серію.';

  @override
  String get dailySolveVirtual => 'Зібрати на 3D-кубику';

  @override
  String get dailyTimeIt => 'Засікти час на своєму кубику';

  @override
  String get dailyHint => 'Підказка';

  @override
  String dailyHintText(String moves) {
    return 'Почніть із білого хреста: $moves';
  }

  @override
  String get dailyHintFailed => 'Зараз підказка недоступна.';

  @override
  String get lessonBasics => 'Знайомство з кубиком';

  @override
  String get lessonBasicsDesc => 'Деталі, грані та назви ходів.';

  @override
  String get stepBasicsPieces => 'Три види деталей';

  @override
  String get stepBasicsPiecesBody =>
      'Центри ніколи не рухаються й задають колір кожної грані. Ребра мають два кольори, кути — три. Зібрати кубик означає поставити кожне ребро й кожен кут поруч із центрами їхніх кольорів.';

  @override
  String get stepBasicsFaces => 'Шість літер граней';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F і B — це права, ліва, верхня, нижня, передня й задня грані. Сама літера означає чверть оберту за годинниковою стрілкою, якщо дивитися прямо на цю грань.';

  @override
  String get stepBasicsPrime => 'Штрих і подвійні повороти';

  @override
  String get stepBasicsPrimeBody =>
      'Апостроф (R\') означає поворот в інший бік, проти годинникової стрілки. Двійка (U2) — це пів оберту: два чвертьоберти.';

  @override
  String get stepCrossGoal => 'Мета';

  @override
  String get stepCrossGoalBody =>
      'Тримайте жовтий угорі, а зелений до себе. Спершу зберіть чотири білі ребра навколо жовтого центру, білим догори, як пелюстки квітки. Потім кожне опускається до білого центру так, щоб його бічний колір збігався із сусіднім центром.';

  @override
  String get stepCrossTop => 'Ребро вгорі';

  @override
  String get stepCrossTopBody =>
      'Біле ребро вгорі, білим догори, — це пелюстка ромашки. Крутіть верх, доки його бічний колір не стане точно над центром того самого кольору, а потім поверніть цю грань двічі (180°), щоб опустити його до білого центру.';

  @override
  String get stepCrossMiddle => 'Ребро посередині';

  @override
  String get stepCrossMiddleBody =>
      'Ребро, що застрягло в середньому шарі, спершу йде вгору: поверніть його бік угору, відведіть верх убік і поверніть бік назад, щоб уже поставлені деталі лишилися на місці. Тепер це пелюстка вгорі: вирівняйте її та поверніть грань двічі.';

  @override
  String get stepCornersInsert => 'Над своїм місцем';

  @override
  String get stepCornersInsertBody =>
      'Крутіть верх, доки білий кут не стане точно над своїм місцем, між двома центрами його бічних кольорів. Тут досить одного повороту верху та R U\' R\': U ставить кут над місцем, а R U\' R\' заводить його всередину, білим донизу.';

  @override
  String get stepCornersRepeat => 'Білий дивиться вгору';

  @override
  String get stepCornersRepeatBody =>
      'Тримайте місце спереду праворуч і повторюйте R U R\' U\', доки білий не подивиться вниз: один раз, якщо білий дивиться праворуч, тричі, якщо вгору, п’ять разів, якщо на вас. Верх тим часом виглядає безладно, але потім усе стане на місце.';

  @override
  String get stepMiddleRight => 'Ребро праворуч';

  @override
  String get stepMiddleRightBody =>
      'Знайдіть угорі ребро без жовтого. Крутіть верх, доки його передній колір не збіжиться з центром, що дивиться на вас. Якщо верхній колір збігається з правим центром, відправте ребро праворуч: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Ребро ліворуч';

  @override
  String get stepMiddleLeftBody =>
      'Якщо ж верхній колір збігається з лівим центром, скористайтеся дзеркальним варіантом: U\' L\' U L U F U\' F\'. Білий шар щоразу повертається цілим.';

  @override
  String get stepYellowCross => 'Один алгоритм';

  @override
  String get stepYellowCrossBody =>
      'Дивіться лише на жовті ребра вгорі. Тримайте L ззаду ліворуч, а лінію зліва направо, і виконайте F R U R\' U\' F\'. Лінії потрібен один раз, літері L — два, крапці — до трьох.';

  @override
  String get stepYellowEdges => 'Сумістіть ребра';

  @override
  String get stepYellowEdgesBody =>
      'Крутіть верх, доки два ребра не збіжаться зі своїми бічними центрами. Якщо одне ззаду, а друге праворуч, R U R\' U R U2 R\' U міняє місцями переднє й ліве ребра.';

  @override
  String get stepPlaceCorners => 'Один цикл';

  @override
  String get stepPlaceCornersBody =>
      'Кут удома, коли його кольори збігаються з трьома центрами навколо, навіть якщо він повернутий. Тримайте такий кут спереду праворуч: U R U\' L\' U R\' U\' L пересуває решту три по колу. Повторюйте, доки всі чотири не стануть удома.';

  @override
  String get stepTwistCorners => 'Два кути повернуті';

  @override
  String get stepTwistCornersBody =>
      'Тримаючи незібраний кут спереду праворуч, повторюйте R\' D\' R D парами, доки жовтий не буде вгорі, а потім крутіть лише верх, щоб підвести наступний. Низ виглядає розібраним аж до останнього кута: не зупиняйтеся.';

  @override
  String get lessonCfopIntro => 'Що таке CFOP?';

  @override
  String get lessonCfopIntroDesc => 'Хрест, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Чотири етапи';

  @override
  String get stepCfopOverviewBody =>
      'Спідкубери збирають хрест, потім об’єднують кожен кут першого шару з його середнім ребром (F2L), орієнтують останній шар (OLL) і нарешті переставляють його деталі (PLL).';

  @override
  String get stepCfopCross => 'Сплануйте хрест на три ходи';

  @override
  String get stepCfopCrossTwo => 'Сплануйте хрест на два ходи';

  @override
  String get stepCfopCrossBody =>
      'У CFOP хрест планують під час огляду й складають знизу приблизно за вісім ходів.';

  @override
  String get lessonF2l => 'Основи F2L';

  @override
  String get lessonF2lDesc => 'Об’єднайте кут із його ребром.';

  @override
  String get stepF2lRight => 'Вставте пару';

  @override
  String get stepF2lRightBody =>
      'Коли кут і його ребро стоять поруч угорі, підведіть їх над їхнє місце та вставте разом.';

  @override
  String get stepF2lLeft => 'Пара для лівої руки';

  @override
  String get stepF2lLeftBody =>
      'Той самий випадок з іншого боку — дзеркальний: U\' L\' U L. Обертання кубика (y) дає змогу працювати зручнішою рукою.';

  @override
  String get lessonOll => 'OLL у два кроки';

  @override
  String get lessonOllDesc => 'Зробіть верх жовтим.';

  @override
  String get stepOllSune => 'Один жовтий кут угорі';

  @override
  String get stepOllSuneBody =>
      'Якщо один жовтий кут дивиться вгору спереду ліворуч, Sune (R U R\' U R U2 R\') орієнтує решту три. Більшість інших випадків розв’язують Sune та його дзеркало.';

  @override
  String get lessonPll => 'PLL у два кроки';

  @override
  String get lessonPllDesc => 'Завершіть кубик.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm міняє місцями два кути й два ребра. Він ставить кути на місце: тримайте два кути, які треба поміняти, праворуч.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Коли кути готові, U-perm переставляє по колу три ребра. Тримайте зібраний бік ззаду.';

  @override
  String get lessonTwoFirst => 'Складіть білу сторону';

  @override
  String get lessonTwoFirstDesc =>
      'Складіть одну сторону з узгодженими кутами.';

  @override
  String get stepTwoIntro => 'Лише кути';

  @override
  String get stepTwoIntroBody =>
      '2×2 — це лише вісім кутів: ні ребер, ні центрів. Складіть білий шар знизу так, щоб сусідні бічні кольори збігалися, а потім завершіть одним шляхом: Sune для жовтого верху, далі T-perm або Y-perm.';

  @override
  String get lessonTwoOll => 'Зробіть верх жовтим';

  @override
  String get lessonTwoOllDesc =>
      'Переверніть кубик, а потім один веселий хід, доки весь верх не стане жовтим.';

  @override
  String get lessonTwoPbl => 'Поміняйте останні кути';

  @override
  String get lessonTwoPblDesc => 'Один обмін завершує весь кубик.';

  @override
  String get stepTwoAdjacent => 'Обмін сусідніх';

  @override
  String get stepTwoAdjacentBody =>
      'Фари — це дві однакові верхні наліпки на одному боці. Крутіть верх, доки фари не опиняться ліворуч, щоб два кути для обміну були праворуч, а потім виконайте T-perm.';

  @override
  String get stepTwoDiagonal => 'Обмін по діагоналі';

  @override
  String get stepTwoDiagonalBody =>
      'Якщо фар немає ніде, треба поміняти два кути по діагоналі: виконайте Y-perm з будь-якого боку, а потім поверніть верх, щоб усе вирівняти.';

  @override
  String get lessonBigIntro => 'Деталі великих кубиків';

  @override
  String get lessonBigIntroDesc => 'Центри, крила та внутрішні шари.';

  @override
  String get stepBigPieces => 'Немає нерухомих центрів';

  @override
  String get stepBigPiecesBody =>
      'На 4×4 кожна грань має чотири центральні деталі, які рухаються, а кожне ребро складається з двох крил. Жоден центр не закріплений, тож звіряйте порядок кольорів за кутом: білий навпроти жовтого, синій навпроти зеленого, червоний навпроти помаранчевого.';

  @override
  String get stepBigSlices => 'Широкі та внутрішні повороти';

  @override
  String get stepSlicesInner => 'Внутрішні повороти на двох гранях';

  @override
  String get stepBigSlicesBody =>
      'Rw повертає два праві шари разом. 2R повертає лише другий шар справа. Ці повороти рухають центри та крила.';

  @override
  String get lessonBigCenters => 'Центри';

  @override
  String get lessonBigCentersDesc => 'Згрупуйте центральні деталі.';

  @override
  String get stepBigCenterCycle => '3-цикл центрів';

  @override
  String get stepBigCenterCycleBody =>
      'Цей комутатор переміщує рівно три центральні деталі й не чіпає решти, тож готові центри лишаються готовими. Використовуйте його, коли одна заблукала деталь не стає в смужку.';

  @override
  String get lessonBigEdges => 'Спарювання ребер';

  @override
  String get lessonBigEdgesDesc => 'З’єднайте крила в цілі ребра.';

  @override
  String get lessonBigSolve => 'Зберіть 4×4 як 3×3';

  @override
  String get lessonBigSolveDesc => 'Завершіть шар за шаром, як 3×3.';

  @override
  String get introGoalBigSolve =>
      'Зберіть зредукований 4×4 як 3×3, шар за шаром, лише зовнішніми поворотами.';

  @override
  String get introHowBigSolve =>
      'Відтепер лише зовнішні повороти, інакше спарені ребра роз’єднаються.\nБілий хрест і кути, середній шар, потім жовтий.\nНаприкінці одне ребро перевернуте або дві деталі помінялися? Це паритет: його виправляє наступний урок.';

  @override
  String get introHoldBigSolve =>
      'Колір першого шару знизу, точно як на 3×3; кут, який треба вставити, спереду праворуч.';

  @override
  String get introWhyBigSolve =>
      'Внутрішні повороти знову роз’єднали б центри й ребра; зовнішні рухають кожен блок як одну деталь 3×3.';

  @override
  String get stepBigAsThree => 'Тепер це 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Коли центри й ребра готові, 4×4 поводиться як великий 3×3. Використовуйте лише зовнішні повороти та йдіть шар за шаром: білий хрест і кути, середній шар, потім жовтий. На 4×4 немає нерухомого центру: колір кожної грані показують зібрані вами блоки 2×2.';

  @override
  String get stepBigEdgePair => 'Спарити й відновити';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' суміщає два однакові крила, R U R\' F R\' F\' R підставляє неспарене ребро, а Uw повертає центри. Завжди закривайте відкритий шар.';

  @override
  String get lessonBigParity => 'Паритет';

  @override
  String get lessonBigParityDesc => 'Паритет OLL і PLL на парних кубиках.';

  @override
  String get stepBigOllParity => 'Паритет OLL';

  @override
  String get stepBigOllParityBody =>
      'Одне перевернуте ребро неможливе на 3×3: це паритет OLL, а не помилка. Тримайте його спереду верхнього шару та виконайте довгий алгоритм. Він також міняє місцями ліве й праве верхні ребра та два кути; це виправлять останні кроки 3×3.';

  @override
  String get stepBigPllParity => 'Паритет PLL';

  @override
  String get stepBigPllParityBody =>
      'Наприкінці два ребра помінялися місцями, і жоден алгоритм 3×3 не підходить? Це паритет PLL. Тримайте їх спереду й ззаду верхнього шару: 2R2 U2 2R2 Uw2 2R2 2U2 міняє їх.';

  @override
  String get introGoalHeading => 'Яка мета?';

  @override
  String get introHowHeading => 'Як це зробити?';

  @override
  String get introHoldHeading => 'Як тримати';

  @override
  String get introWhyHeading => 'Чому це працює';

  @override
  String get introStart => 'Зрозуміло, почати крок за кроком';

  @override
  String get introDontShowAgain => 'Більше не показувати автоматично';

  @override
  String get introShowGoal => 'Показати мету';

  @override
  String get introStateStart => 'Початок';

  @override
  String get introStateGoal => 'Мета';

  @override
  String get introPlayMorph => 'Показати шлях від початку до мети';

  @override
  String get introGoalBasics =>
      'Навчіться читати кубик: його деталі, шість граней і те, як літери ходів їх повертають.';

  @override
  String get introGoalCross =>
      'Складіть знизу білий плюс, де кожне біле ребро збігається ще й із кольором сусіднього центру.';

  @override
  String get introGoalCorners =>
      'Вставте чотири білі кути, щоб завершити весь перший шар: біла грань і узгоджені бічні кольори.';

  @override
  String get introGoalMiddle =>
      'Поставте чотири ребра середнього шару, щоб були зібрані перші два шари.';

  @override
  String get introGoalYellowCross =>
      'Складіть угорі жовтий плюс; бічним кольорам ще не обов’язково збігатися.';

  @override
  String get introGoalYellowEdges =>
      'Сумістіть кожне ребро жовтого хреста з кольором центру на його боці.';

  @override
  String get introGoalYellowCorners =>
      'Перемістіть кожен жовтий кут на його місце, навіть якщо він ще повернутий.';

  @override
  String get introGoalTwistCorners =>
      'Розверніть жовті кути правильно, щоб увесь кубик був зібраний.';

  @override
  String get introGoalCfopIntro =>
      'Погляньте на план спідкуберів: хрест, перші два шари, потім останній шар у два кроки.';

  @override
  String get introGoalF2l =>
      'Вставляйте кожен білий кут разом із його середнім ребром, збираючи два шари одночасно.';

  @override
  String get introGoalOll =>
      'Зробіть усю верхню грань жовтою за один-два алгоритми.';

  @override
  String get introGoalPll =>
      'Розставте деталі останнього шару по місцях, щоб завершити кубик.';

  @override
  String get introGoalTwoFirst => 'Складіть один повний білий шар на 2×2.';

  @override
  String get introGoalTwoOll => 'Зробіть верхню грань 2×2 повністю жовтою.';

  @override
  String get introGoalTwoPbl =>
      'Поставте останні кути на місце одним T-perm або Y-perm, а потім вирівняйте верх, щоб зібрати 2×2.';

  @override
  String get introGoalBigIntro =>
      'Познайомтеся з 4×4: центри, пари ребер і кути та ходи, які їх повертають.';

  @override
  String get introGoalBigCenters =>
      'Зберіть центральні деталі кожної грані в один суцільний блок кольору.';

  @override
  String get introGoalBigEdges =>
      'Спарте однакові реберні деталі, щоб кожне ребро виглядало як одне ребро 3×3.';

  @override
  String get introGoalBigParity =>
      'Виправте два випадки 4×4, яких на 3×3 не буває: одне перевернуте ребро (паритет OLL) або два переставлені ребра (паритет PLL).';

  @override
  String get introHowBasics =>
      'Центри ніколи не рухаються, тож вони показують колір кожної грані.\nКожна літера повертає одну грань на чверть оберту за годинниковою стрілкою.\nАпостроф (\') повертає її назад, а 2 — двічі.';

  @override
  String get introHoldBasics =>
      'Як вам зручно: центри лишаються на місці, тож кольори завжди підкажуть, де яка грань.';

  @override
  String get introWhyBasics =>
      'Кожен алгоритм — це просто ряд таких літер, тож уміти їх читати — перша навичка.';

  @override
  String get introHowCross =>
      'Підніміть кожне біле ребро нагору, білим догори, навколо жовтого центру, як пелюстки квітки.\nКрутіть верх, доки бічний колір пелюстки не стане над своїм центром.\nПоверніть цю грань двічі, щоб опустити пелюстку; повторіть для всіх чотирьох.';

  @override
  String get introHoldCross =>
      'Жовтий центр угорі, білий знизу, протягом усього етапу. Щоб вирівняти пелюстку, крутіть верхній шар, а не кубик.';

  @override
  String get introWhyCross =>
      'Коли білий дивиться вгору, два повороти передньої грані ставлять ребро до білого центру, білим донизу й уже в колір свого боку.';

  @override
  String get introHowCorners =>
      'Крутіть верх, доки білий кут не стане над своїм порожнім місцем, і тримайте це місце спереду праворуч.\nПовторюйте R U R\' U\': один раз, якщо білий дивиться праворуч, тричі, якщо вгору, п’ять, якщо на вас.\nЗробіть те саме з рештою трьома кутами.';

  @override
  String get introHoldCorners =>
      'Білий знизу, жовтий угорі. Кут спереду праворуч, точно над своїм місцем.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' піднімає місце й повертає його: щоразу кут трохи розвертається, доки білий не подивиться вниз, а хрест лишається цілим.';

  @override
  String get introHowMiddle =>
      'Знайдіть угорі ребро без жовтого та сумістіть його передній колір із центром під ним.\nВерхній колір підкаже, куди воно йде: праворуч чи ліворуч.\nВідправте його вставкою на 8 ходів; білий шар щоразу повертається.';

  @override
  String get introHoldMiddle =>
      'Білий знизу, жовтий угорі. Ребро спереду, його передній колір збігається з центром під ним.';

  @override
  String get introWhyMiddle =>
      'Вставка відводить місце вбік, заводить ребро й повертає білий шар. Ребро з жовтим має бути вгорі, а не посередині.';

  @override
  String get introHowYellowCross =>
      'Дивіться лише на жовті ребра вгорі: крапка, L або лінія.\nТримайте L ззаду ліворуч, лінію зліва направо, і виконайте F R U R\' U\' F\'.\nЛінії потрібен один раз, літері L — два, крапці — до трьох.';

  @override
  String get introHoldYellowCross =>
      'Білий знизу, жовтий угорі. L ззаду ліворуч, лінія зліва направо; крапка як завгодно.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' щоразу перевертає два верхні ребра, не чіпаючи перших двох шарів.';

  @override
  String get introHowYellowEdges =>
      'Крутіть верх, доки два ребра не збіжаться зі своїми бічними центрами.\nТримайте їх ззаду та праворуч і виконайте R U R\' U R U2 R\' U.\nЯкщо узгоджені ребра навпроти одне одного, спершу виконайте це один раз з будь-якого боку.';

  @override
  String get introHoldYellowEdges =>
      'Жовтий угорі. Одне узгоджене ребро ззаду, друге праворуч.';

  @override
  String get introWhyYellowEdges =>
      'Цей алгоритм рухає лише верхні деталі, тож перші два шари завжди повертаються.';

  @override
  String get introHowYellowCorners =>
      'Кут удома, коли його кольори збігаються з трьома центрами навколо, навіть якщо він повернутий.\nТримайте такий кут спереду праворуч.\nU R U\' L\' U R\' U\' L переставляє решту три по колу; повторюйте, доки всі чотири не стануть на місця.';

  @override
  String get introHoldYellowCorners =>
      'Жовтий угорі. Кут, що вже вдома, спереду праворуч; якщо такого немає — будь-який.';

  @override
  String get introWhyYellowCorners =>
      'Алгоритм рухає три кути по колу й лишає на місці той, що спереду праворуч, тож кожне повторення повертає додому більше кутів.';

  @override
  String get introHowTwistCorners =>
      'Тримайте незібраний кут спереду праворуч.\nПовторюйте R\' D\' R D парами, доки його жовтий не подивиться вгору.\nДля наступного крутіть лише верх; низ відновиться з останнім кутом.';

  @override
  String get introHoldTwistCorners =>
      'Жовтий угорі, кут, який розвертаєте, спереду праворуч. Між кутами крутіть лише верх, а не весь кубик.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D розвертає кут і перемішує низ, але низ повернеться, коли всі кути буде розвернуто. Якщо зупинитися на півдорозі, він лишиться розібраним.';

  @override
  String get introHowCfopIntro =>
      'Хрест: чотири ребра, сплановані під час огляду.\nF2L: кожен кут іде на місце разом зі своїм ребром.\nOLL робить верх жовтим, а PLL розставляє деталі по місцях.';

  @override
  String get introHoldCfopIntro =>
      'Спідкубери складають хрест знизу, щоб під час поворотів бачити наступні деталі.';

  @override
  String get introWhyCfopIntro =>
      'Збирати кут разом із ребром — значна економія ходів, а розпізнавання випадків замінює спроби навмання.';

  @override
  String get introHowF2l =>
      'Знайдіть у верхньому шарі кут і відповідне йому ребро.\nОб’єднайте їх у пару над їхнім місцем.\nВставте пару за три-чотири ходи.';

  @override
  String get introHoldF2l =>
      'Хрест знизу. Місце пари спереду праворуч або спереду ліворуч для дзеркального випадку.';

  @override
  String get introWhyF2l =>
      'Спарені кут і ребро стають на місце разом, тож ростуть одразу два шари, а не по одній деталі.';

  @override
  String get introHowOll =>
      'Спершу жовтий хрест: F R U R\' U\' F\'.\nПотім зорієнтуйте кути, наприклад за допомогою Sune.\nРозпізнавайте випадок за жовтим, який бачите.';

  @override
  String get introHoldOll =>
      'Жовтий угорі. Для Sune єдиний кут, що дивиться жовтим угору, має бути спереду ліворуч.';

  @override
  String get introWhyOll =>
      'Якщо спершу зорієнтувати останній шар, а потім переставити його деталі, алгоритмів потрібно зовсім небагато.';

  @override
  String get introHowPll =>
      'Верх уже повністю жовтий.\nT-perm міняє кути; U-perm переставляє по колу три ребра.\nОберіть алгоритм за бічними кольорами.';

  @override
  String get introHoldPll =>
      'Жовтий угорі. T-perm: фари ліворуч. U-perm: зібраний бік ззаду.';

  @override
  String get introWhyPll =>
      'Коли верх повністю жовтий, неправильними лишаються тільки місця деталей, і кілька обмінів завершують кубик.';

  @override
  String get introHowTwoFirst =>
      'Оберіть білий кут як опорний, білим донизу.\nПідводьте кожен наступний кут над його місце спереду праворуч.\nПовторюйте R U R\' U\', доки він не стане на місце з узгодженими бічними кольорами.';

  @override
  String get introHoldTwoFirst =>
      'Білий знизу. Порожнє місце спереду праворуч, його кут точно над ним у верхньому шарі.';

  @override
  String get introWhyTwoFirst =>
      'На 2×2 немає центрів: перший поставлений кут задає кольори сусідів, тож важливі й бічні кольори, а не лише білий.';

  @override
  String get introHowTwoOll =>
      'Порахуйте кути, що дивляться жовтим угору.\nЯкщо такий один, тримайте його спереду ліворуч і виконайте Sune: R U R\' U R U2 R\'.\nПорахуйте знову й повторіть; не більше трьох Sune.';

  @override
  String get introHoldTwoOll =>
      'Білий знизу, жовтий угорі. Перед кожним Sune кут із жовтим угорі тримайте спереду ліворуч.';

  @override
  String get introWhyTwoOll =>
      'Sune розвертає верхні кути, не ламаючи білого шару; щоразу рахуючи знову, ви знатимете, як тримати кубик далі.';

  @override
  String get introHowTwoPbl =>
      'Шукайте фари: дві однакові верхні наліпки на одному боці.\nФари є на одному боці: тримайте їх ліворуч і виконайте T-perm.\nФар немає: виконайте Y-perm з будь-якого боку, а потім вирівняйте верх.';

  @override
  String get introHoldTwoPbl =>
      'Білий знизу, жовтий угорі. T-perm: фари ліворуч. Y-perm: будь-яким боком до вас.';

  @override
  String get introWhyTwoPbl =>
      'Коли верх жовтий, неправильні лише місця кутів: T-perm міняє двох сусідів, Y-perm — два кути по діагоналі.';

  @override
  String get introHowBigIntro =>
      'Жоден центр не закріплений: колір грані складають чотири центральні деталі.\nШирокі ходи, як-от Rw, повертають два шари одразу.\nВнутрішні ходи, як-от 2R, повертають лише один внутрішній шар.';

  @override
  String get introHoldBigIntro =>
      'Спочатку як завгодно: на 4×4 жоден центр не закріплений, тож ви самі обираєте, де буде який колір.';

  @override
  String get introWhyBigIntro =>
      'Редукція групує центри та реберні деталі, щоб великий кубик можна було зібрати як 3×3.';

  @override
  String get introHowBigCenters =>
      'Спершу звірте порядок кольорів за кутом.\nСкладіть два протилежні центри, потім решту чотири.\nВнутрішні шари рухають центральні деталі; завжди повертайте відкритий шар.';

  @override
  String get introHoldBigCenters =>
      'Грань, яку складаєте, спереду; готові центри збоку, ліворуч і праворуч.';

  @override
  String get introWhyBigCenters =>
      'Поворот шару зсуває центри, а зворотний поворот відновлює готові, тож змінюється лише потрібна деталь.';

  @override
  String get introHowBigEdges =>
      'Знайдіть два крила з однаковими двома кольорами.\nВирівняйте їх спереду та з’єднайте за допомогою Uw\'.\nПідставте неспарене ребро, і Uw поверне центри.';

  @override
  String get introHoldBigEdges =>
      'Ребро, яке спарюєте, у передніх шарах; готові ребра сховані у верхньому й нижньому шарах.';

  @override
  String get introWhyBigEdges =>
      'Uw\' відсуває центри, щоб два крила зустрілися; Uw повертає центри, зберігаючи зроблене.';

  @override
  String get introHowBigParity =>
      'Збирайте 4×4 як 3×3, доки не застрягнете.\nОдне перевернуте ребро: довгий алгоритм паритету OLL.\nДва переставлені ребра: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'Останній шар угорі. Паритет OLL: перевернуте ребро спереду. Паритет PLL: переставлені ребра спереду й ззаду.';

  @override
  String get introWhyBigParity =>
      'Крила ребер можуть опинитися в станах, недосяжних для 3×3; ці алгоритми крутять внутрішні шари, щоб виправити саме це.';

  @override
  String get dirFaceR => 'Права сторона';

  @override
  String get dirFaceL => 'Ліва сторона';

  @override
  String get dirFaceU => 'Верхній ряд';

  @override
  String get dirFaceD => 'Нижній ряд';

  @override
  String get dirFaceF => 'Передня грань';

  @override
  String get dirFaceB => 'Задня грань';

  @override
  String get dirMiddle => 'Середній шар';

  @override
  String get dirWholeCube => 'Увесь кубик';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, шар $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, глибина $depth';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, шари $near–$far';
  }

  @override
  String get dirUp => 'Вгору';

  @override
  String get dirDown => 'Вниз';

  @override
  String get dirLeft => 'Ліворуч';

  @override
  String get dirRight => 'Праворуч';

  @override
  String get dirClockwise => 'За годинниковою стрілкою';

  @override
  String get dirCounter => 'Проти годинникової стрілки';

  @override
  String get dirBackClockwise => 'За годинниковою, якщо дивитися ззаду';

  @override
  String get dirBackCounter => 'Проти годинникової, якщо дивитися ззаду';

  @override
  String get dirHalf => 'Подвійний поворот (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Перемішувати крок за кроком';

  @override
  String get dailyScrambleGuide => '3D-підказка скрамблу';

  @override
  String get dailyShowMoves => 'Показати ходи текстом';

  @override
  String get dailyHideMoves => 'Сховати ходи текстом';

  @override
  String get dailyScrambleGuideTitle => 'Підказка скрамблу';

  @override
  String get phaseDailyScramble => 'Перемішайте сьогоднішній кубик';

  @override
  String get explainDailyScramble =>
      'Почніть із зібраного кубика, білий угорі, зелений спереду, і повторюйте кожен поворот на справжньому кубику.';

  @override
  String get stageCenters => 'Складання центрів';

  @override
  String get stageEdges => 'Спарювання зовнішніх і внутрішніх ребер';

  @override
  String get stageParity => 'Усунення паритету';

  @override
  String get stageCrown1 => 'Перший шар (білий)';

  @override
  String get stageCrown2 => 'Другий шар';

  @override
  String get stageCrown3 => 'Третій шар (жовтий)';

  @override
  String get stageOrient => 'Орієнтація деталей';

  @override
  String get stageFinish => 'Завершення кубика';

  @override
  String get stageAsThree => 'Збирання як 3×3';

  @override
  String get stageTwoByTwo => 'Збирання 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Етап $number з $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Усі етапи пройдено. Молодець!';

  @override
  String get trackFiveByFive => 'Професорський кубик 5×5';

  @override
  String get trackSixBySix => 'Кубик 6×6';

  @override
  String get lessonFiveIntro => 'Знайомство з 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Нерухомі середини, смужки центрів, середні ребра та крила.';

  @override
  String get introGoalFiveIntro =>
      'Познайомтеся з 5×5: нерухомі середини, смужки центрів, середні ребра та крила.';

  @override
  String get introHowFiveIntro =>
      'Сама середина кожної грані ніколи не рухається.\nКожне ребро — це середня деталь із двома крилами.\nВнутрішні шари рухають деталі, не чіпаючи зовнішніх.';

  @override
  String get introHoldFiveIntro =>
      'Як завгодно: на 5×5 сама середина кожної грані ніколи не рухається, тож показує її колір.';

  @override
  String get introWhyFiveIntro =>
      'Нерухомі середини задають схему кольорів, тож центри неможливо скласти в неправильному порядку.';

  @override
  String get lessonFiveCenters => 'Центри 5×5';

  @override
  String get lessonFiveCentersDesc => 'Складайте кожен центр зі смужок по три.';

  @override
  String get introGoalFiveCenters =>
      'Складіть на кожній грані блок центрів 3×3 одного кольору.';

  @override
  String get introHowFiveCenters =>
      'Почніть із нерухомої середини: вона задає колір.\nСкладайте смужки по три та заводьте їх внутрішнім шаром.\nХід, що заводить смужку, також відновлює готовий центр.';

  @override
  String get introHoldFiveCenters =>
      'Центр, який складаєте, спереду або вгорі; готові центри знизу, ліворуч чи праворуч, щоб не заважали.';

  @override
  String get introWhyFiveCenters =>
      'Шар туди, поворот верху, шар назад: той самий шар, що заводить смужку, відновлює й готові центри.';

  @override
  String get lessonFiveEdges => 'Ребра 5×5';

  @override
  String get lessonFiveEdgesDesc =>
      'Приєднайте два крила до їхнього середнього ребра.';

  @override
  String get introGoalFiveEdges =>
      'З’єднайте кожне середнє ребро з двома його крилами, щоб усі 12 ребер виглядали як цілі деталі.';

  @override
  String get introHowFiveEdges =>
      'Підберіть до середнього ребра спереду кожне його крило.\nПоверніть внутрішній шар, підставте незібране ребро, поверніть назад.\nДля останніх ребер: шар, переворот, шар.';

  @override
  String get introHoldFiveEdges =>
      'Ребро, яке складаєте, спереду; готові ребра зберігаються у верхньому й нижньому шарах.';

  @override
  String get introWhyFiveEdges =>
      'Відкривання й закривання внутрішнього шару з’єднує крила, а центри та сховані ребра повертаються.';

  @override
  String get lessonFiveSolve => 'Зберіть 5×5 як 3×3';

  @override
  String get lessonFiveSolveDesc => 'Завершіть шар за шаром, як 3×3.';

  @override
  String get introGoalFiveSolve =>
      'Зберіть зредукований 5×5 як 3×3, шар за шаром, лише зовнішніми поворотами.';

  @override
  String get introHowFiveSolve =>
      'Відтепер лише зовнішні повороти, інакше спарені ребра роз’єднаються.\nБілий хрест і кути, середній шар, потім жовтий.\nКолір кожної грані показують нерухомі середини.';

  @override
  String get introHoldFiveSolve =>
      'Колір першого шару знизу, точно як на 3×3; кут, який треба вставити, спереду праворуч.';

  @override
  String get introWhyFiveSolve =>
      'Внутрішні повороти знову роз’єднали б центри й ребра; зовнішні рухають кожен блок як одну деталь 3×3.';

  @override
  String get lessonFiveParity => 'Паритет ребер 5×5';

  @override
  String get lessonFiveParityDesc =>
      'Виправте ребро, крила якого помінялися місцями.';

  @override
  String get introGoalFiveParity =>
      'Виправте єдине ребро, у якого помінялися два зовнішні крила: це єдиний паритет 5×5.';

  @override
  String get introHowFiveParity =>
      'Він виглядає як одне останнє перевернуте ребро.\nВиконайте довгий алгоритм внутрішніми шарами один раз.\nПаритету PLL на 5×5 немає.';

  @override
  String get introHoldFiveParity =>
      'Останній шар угорі, ребро з переставленими крилами спереду верхнього шару.';

  @override
  String get introWhyFiveParity =>
      'На 5×5 можуть помінятися лише два зовнішні крила одного ребра, тож вистачає одного алгоритму.';

  @override
  String get lessonSixIntro => 'Знайомство з 6×6';

  @override
  String get lessonSixIntroDesc =>
      'Немає нерухомих центрів і по чотири деталі в кожному ребрі.';

  @override
  String get introGoalSixIntro =>
      'Познайомтеся з 6×6: шістнадцять центральних деталей на грані та чотири деталі в ребрі.';

  @override
  String get introHowSixIntro =>
      'Жоден центр не закріплений: ви обираєте кольори під час складання.\nКожне ребро має зовнішні та внутрішні крила.\nШирокі повороти можуть рухати до трьох шарів.';

  @override
  String get introHoldSixIntro =>
      'Спочатку як завгодно: як і на 4×4, на 6×6 немає нерухомого центру.';

  @override
  String get introWhySixIntro =>
      'Якщо ви вмієте збирати 4×4 і 5×5, то 6×6 — це та сама редукція з більшими блоками.';

  @override
  String get lessonSixCenters => 'Центри 6×6';

  @override
  String get lessonSixCentersDesc =>
      'Складайте центри 4×4 зі смужок по чотири.';

  @override
  String get introGoalSixCenters =>
      'Складіть на кожній грані блок центрів 4×4 одного кольору.';

  @override
  String get introHowSixCenters =>
      'Спершу звірте порядок кольорів за кутом: жоден центр не закріплений.\nСкладайте смужки по чотири та зсувайте їх разом.\nДля двох останніх центрів рухайте деталі по одній: шар, верх, назад.';

  @override
  String get introHoldSixCenters =>
      'Грань, яку складаєте, спереду; готові центри ліворуч, праворуч або знизу.';

  @override
  String get introWhySixCenters =>
      'Смужки з’єднуються внутрішніми шарами, і кожен шар повертається назад, тож готові центри лишаються цілими.';

  @override
  String get lessonSixEdges => 'Ребра 6×6';

  @override
  String get lessonSixEdgesDesc => 'Зберіть чотири деталі кожного ребра.';

  @override
  String get introGoalSixEdges =>
      'Зберіть чотири деталі кожного ребра, щоб 6×6 мав 12 цілих ребер.';

  @override
  String get introHowSixEdges =>
      'Вирівняйте спереду зовнішні та внутрішні крила одного ребра.\nГлибокий широкий шар заводить і виводить ребро.\nНіколи не розбирайте готове ребро, щоб звільнити деталь.';

  @override
  String get introHoldSixEdges =>
      'Ребро, яке складаєте, спереду; готові ребра сховані у верхньому й нижньому шарах.';

  @override
  String get introWhySixEdges =>
      'Глибокий широкий поворот відсуває центри, щоб крила зустрілися, а потім повертає їх.';

  @override
  String get lessonSixSolve => 'Зберіть 6×6 як 3×3';

  @override
  String get lessonSixSolveDesc => 'Завершіть шар за шаром, як 3×3.';

  @override
  String get introGoalSixSolve =>
      'Зберіть зредукований 6×6 як 3×3, шар за шаром, лише зовнішніми поворотами.';

  @override
  String get introHowSixSolve =>
      'Відтепер лише зовнішні повороти: внутрішній роз’єднав би центр або ребро.\nКолір кожної грані показують складені вами центри.\nБілий хрест і кути, середній шар, потім жовтий.';

  @override
  String get introHoldSixSolve =>
      'Колір першого шару знизу, точно як на 3×3; кут, який треба вставити, спереду праворуч.';

  @override
  String get introWhySixSolve =>
      'Зовнішні повороти рухають кожен центр 4×4 і кожне ребро як одну деталь, точно як на 3×3.';

  @override
  String get lessonSixParity => 'Паритет 6×6';

  @override
  String get lessonSixParityDesc =>
      'Одне перевернуте або два переставлені ребра.';

  @override
  String get introGoalSixParity =>
      'Виправте два випадки 6×6, яких на 3×3 не буває: одне перевернуте або два переставлені ребра.';

  @override
  String get introHowSixParity =>
      'Збирайте як 3×3, доки не застрягнете.\nОдне перевернуте ребро: довгий алгоритм паритету з 3Rw.\nДва переставлені ребра: короткий алгоритм із внутрішніх подвійних поворотів.';

  @override
  String get introHoldSixParity =>
      'Останній шар угорі. Перевернуте ребро спереду; якщо переставлені два ребра — спереду й ззаду.';

  @override
  String get introWhySixParity =>
      'Як і 4×4, 6×6 може закінчитися одним перевернутим або двома переставленими ребрами; алгоритми внутрішніх шарів виправляють їх і не чіпають решти.';

  @override
  String get stepFivePieces => 'Деталі 5×5';

  @override
  String get stepFivePiecesBody =>
      'Сама середина кожної грані ніколи не рухається, тож схема кольорів не може вийти неправильною. Навколо неї вісім центральних деталей: кутові та реберні центри ніколи не міняються типами. Кожне ребро — це середня деталь із двома крилами.';

  @override
  String get stepFiveSlices => 'Три види поворотів';

  @override
  String get stepFiveSlicesBody =>
      'Зовнішні повороти рухають одну грань. Широкі — грань разом із шаром за нею. Внутрішні рухають лише шар усередині: саме так деталі міняються місцями, не зачіпаючи зовнішніх.';

  @override
  String get stepFiveCenterBar => 'Смужки центрів';

  @override
  String get stepFiveCenterBarBody =>
      'Складіть ряд із трьох однакових центральних деталей, заведіть його внутрішнім шаром, поверніть верх і поверніть шар назад: хід, що заводить смужку, також відновлює готовий центр. Три смужки утворюють центр.';

  @override
  String get stepFiveCenterSwap => 'Обмін без руйнування';

  @override
  String get stepFiveCenterSwapBody =>
      'Щоб перемістити одну центральну деталь: поверніть внутрішній шар, поверніть верх, поверніть шар назад, поверніть верх назад. Готові центри щоразу відновлюються.';

  @override
  String get stepFiveEdgePair => 'Спарте крила із середнім ребром';

  @override
  String get stepFiveEdgePairBody =>
      'Поставте крило поруч із відповідним середнім ребром спереду, поверніть внутрішній шар униз, підставте незібране ребро коротким тригером і поверніть внутрішній шар назад.';

  @override
  String get stepFiveEdgeLast => 'Останні ребра';

  @override
  String get stepFiveEdgeLastBody =>
      'Коли вільних ребер для підстановки вже немає, використовуйте «шар, переворот, шар»: широкий поворот, короткий тригер і широкий поворот назад спарюють останні ребра, не ламаючи готових.';

  @override
  String get stepFiveAsThree => 'Тепер це 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Коли центри й ребра готові, 5×5 поводиться як великий 3×3. Використовуйте лише зовнішні повороти та йдіть шар за шаром: білий хрест і кути, середній шар, потім жовтий. На 5×5 немає паритету PLL.';

  @override
  String get stepFiveEdgeParity => 'Поміняйте крила останнього ребра';

  @override
  String get stepFiveEdgeParityBack => 'Зламане ребро ззаду';

  @override
  String get stepFiveEdgeParityBody =>
      'Іноді в останньому ребрі помінялися місцями два зовнішні крила, тож воно виглядає перевернутим: це єдиний паритет 5×5. Тримайте його спереду верхнього шару та виконайте алгоритм внутрішніми шарами один раз; усе інше повернеться на місце.';

  @override
  String get stepSixPieces => 'Деталі 6×6';

  @override
  String get stepSixPiecesBody =>
      'Як і 4×4, 6×6 не має нерухомого центру: колір кожної грані складають шістнадцять центральних деталей, тож спершу звірте порядок кольорів за кутом. Кожне ребро має чотири крила: два зовнішні й два внутрішні.';

  @override
  String get stepSixSlices => 'Повороти глибших шарів';

  @override
  String get stepSixSlicesBody =>
      'Широкі повороти можуть рухати два або три шари від грані. Внутрішні повороти другого чи третього шару — інструменти для центрів і ребер.';

  @override
  String get stepSixCenterBar => 'Смужки по чотири';

  @override
  String get stepSixCenterBarBody =>
      'Складайте ряди з чотирьох однакових центральних деталей і зсувайте їх один до одного внутрішніми поворотами, щоразу повертаючи шар, доки грань не стане суцільним блоком 4×4.';

  @override
  String get stepSixCenterSwap => 'Рухайте по одній деталі';

  @override
  String get stepSixCenterSwapBody =>
      'Поверніть третій шар, поверніть верх, поверніть шар назад, верх назад: переміщується одна центральна деталь, а готові центри повертаються. Використовуйте це для двох останніх центрів, коли жодна смужка не підходить.';

  @override
  String get stepSixEdgePair => 'Чотири деталі, одне ребро';

  @override
  String get stepSixEdgePairBody =>
      'Зберіть чотири крила ребра спереду глибоким широким шаром, підставте незібране ребро коротким тригером і поверніть широкий шар назад.';

  @override
  String get stepSixEdgeLast => 'Останні ребра';

  @override
  String get stepSixEdgeLastBody =>
      'Спарюйте останні ребра коротким тригером між глибоким широким поворотом і його зворотним, щоб готові ребра лишалися спареними. Ніколи не розбирайте готове ребро, щоб звільнити деталь.';

  @override
  String get stepSixAsThree => 'Тепер це 3×3';

  @override
  String get stepSixAsThreeBody =>
      'Коли центри 4×4 і ребра готові, збирайте 6×6 як 3×3, шар за шаром, лише зовнішніми поворотами. Одне перевернуте або два переставлені ребра наприкінці — це паритет, а не помилка.';

  @override
  String get stepSixOllParity => 'Одне перевернуте ребро';

  @override
  String get stepSixOllParityBody =>
      'Одне ребро останнього шару, що виглядає перевернутим, — це паритет. Тримайте його спереду верхнього шару та виконайте довгий алгоритм: він перевертає всі чотири крила, а також міняє місцями ліве й праве верхні ребра, не чіпаючи перших двох шарів.';

  @override
  String get stepSixPllParity => 'Два переставлені ребра';

  @override
  String get stepSixPllParityBody =>
      'Якщо наприкінці два ребра виглядають переставленими, тримайте їх спереду й ззаду верхнього шару та виконайте короткий алгоритм із внутрішніх подвійних поворотів: усі чотири крила обох ребер поміняються місцями.';

  @override
  String get stepSixWingRule => 'Чотири крила чи два?';

  @override
  String get stepSixWingRuleBody =>
      'Ребро 6×6 складається з 4 крил. Перш ніж виправляти ребро, що виглядає перевернутим, придивіться: якщо перевернуті всі 4 крила, використовуйте звичайний паритет OLL на 3 шари; якщо лише 2 внутрішні — паритет внутрішніх крил. Кубик показує випадок із внутрішніми крилами.';

  @override
  String get stepSixInnerWingParity => 'Перевернуті два внутрішні крила';

  @override
  String get stepSixInnerWingParityBody =>
      'Тут зовнішні крила переднього верхнього ребра в порядку, а перевернуті лише 2 внутрішні. Тримайте це ребро спереду верхнього шару та крутіть лише треті шари (3R, 3L): внутрішні крила перевернуться назад, а решта кубика лишиться зібраною.';

  @override
  String get stageTwoFirstLayer => 'Складіть нижній шар';

  @override
  String get stageTwoTopColor => 'Зробіть верх одноколірним';

  @override
  String get stageTwoFinish => 'Завершіть кути';

  @override
  String get explainTwoFirstLayer =>
      'Завершіть нижній шар: чотири його кути узгоджені між собою та з бічними кольорами.';

  @override
  String get explainTwoTopColor =>
      'Крутіть верх, доки всі чотири верхні наліпки не будуть одного кольору, зберігаючи нижній шар.';

  @override
  String get explainTwoFinish =>
      'Поставте останні кути на місце, щоб завершити кубик.';

  @override
  String get tabSolve => 'Зібрати';

  @override
  String get tabScan => 'Скан';

  @override
  String get tabAcademy => 'Академія';

  @override
  String get tabTrain => 'Тренування';

  @override
  String get openCubeSolver => 'Відкрити 3D-кубик і збирач';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Тренування';

  @override
  String get trainSubtitle => 'Вдосконалюйте навички щодня.';

  @override
  String get settings => 'Налаштування';

  @override
  String get settingsSoundHaptics => 'Звук і вібрація';

  @override
  String get settingsSoundHapticsDesc =>
      'Клацання та вібрація під час поворотів кубика.';

  @override
  String get settingsAnimationSpeed => 'Типова швидкість анімації';

  @override
  String get settingsAnimationSpeedDesc =>
      'Як швидко крутиться кубик під час відтворення ходів.';

  @override
  String get settingsResetProgress => 'Скинути прогрес';

  @override
  String get settingsResetProgressDesc =>
      'Стерти завершені уроки Академії та щоденну серію.';

  @override
  String get resetProgressTitle => 'Скинути весь прогрес?';

  @override
  String get resetProgressBody =>
      'Завершені уроки та щоденну серію буде стерто. Цю дію не можна скасувати.';

  @override
  String get resetProgressDone => 'Прогрес скинуто.';

  @override
  String get cancel => 'Скасувати';

  @override
  String get settingsPrivacyAds => 'Приватність і реклама';

  @override
  String get settingsPrivacyAdsDesc =>
      'Переглянути або змінити згоду на рекламу.';

  @override
  String get playbackPrevious => 'Назад';

  @override
  String get playbackNext => 'Далі';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Зібрано за $count ходу!',
      many: 'Зібрано за $count ходів!',
      few: 'Зібрано за $count ходи!',
      one: 'Зібрано за $count хід!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Вплиньте на наступну версію';

  @override
  String get feedbackBody =>
      'Хочете запропонувати функцію або вплинути на наступну версію CubeMentor? Пишіть нам:';

  @override
  String get feedbackEmailCopied =>
      'Поштову програму не знайдено, тож ми скопіювали адресу в буфер обміну.';

  @override
  String get adWatchToUnlock => 'Дивитися рекламу';

  @override
  String get adLoading => 'Завантажую коротке відео…';

  @override
  String get adRewardNotEarned =>
      'Перегляньте відео повністю, щоб розблокувати.';

  @override
  String get adUnavailableFreePass =>
      'Зараз немає доступного відео — цього разу розблоковано безкоштовно.';

  @override
  String get settingsPrivacyAdsError =>
      'Не вдалося відкрити параметри приватності. Спробуйте пізніше.';

  @override
  String get celebrateAnon => 'Так тримати!';

  @override
  String get celebrateCubeSolved => 'Кубик зібрано!';

  @override
  String get celebrateDailyDone => 'Щоденний виклик виконано!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit ходу',
      many: '$count / $limit ходів',
      few: '$count / $limit ходи',
      one: '$count / $limit хід',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Будь-який скрамбл можна зібрати щонайбільше за $limit ходу',
      many: 'Будь-який скрамбл можна зібрати щонайбільше за $limit ходів',
      few: 'Будь-який скрамбл можна зібрати щонайбільше за $limit ходи',
      one: 'Будь-який скрамбл можна зібрати щонайбільше за $limit хід',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Не зараз';

  @override
  String get settingsColorScheme => 'Схема кольорів кубика';

  @override
  String get colorSchemeWestern => 'Західна';

  @override
  String get colorSchemeJapanese => 'Японська';

  @override
  String get colorSchemeWesternDesc =>
      'Білий навпроти жовтого, синій навпроти зеленого';

  @override
  String get colorSchemeJapaneseDesc =>
      'Білий навпроти синього, жовтий навпроти зеленого';

  @override
  String dailyYourTime(String time) {
    return 'Ваш час: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Маєте $seconds секунд, щоб оглянути кубик. Торкніться, щоб почати відлік.';
  }

  @override
  String get timerInspectTapReady => 'Торкніться, коли будете готові збирати';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Огляд тривав понад $seconds с, тож таймер запустився сам: штраф +2 с';
  }

  @override
  String timerAvgOf(int count) {
    return 'Середнє з $count';
  }

  @override
  String get timerAvgNote => 'Середнє не враховує найкращий і найгірший час';

  @override
  String get timerPbSub => 'Найкраща спроба';

  @override
  String get timerPlus2Caption => 'Штраф +2 с';

  @override
  String get timerDnfCaption => 'Не завершено';

  @override
  String get timerDeleteCaption => 'Видалити це збирання';

  @override
  String get patternBullsEye => 'Яблучко';

  @override
  String get patternFramedCenter => 'Центр у рамці';

  @override
  String get patternBlockCheckerboard => 'Блокова шахівниця';

  @override
  String get patternCubeInCubeInCube => 'Кубик у кубику в кубику';

  @override
  String get patternUnionJack => 'Британський прапор';

  @override
  String get patternKilt => 'Кілт';

  @override
  String get patternSixTs => 'Шість літер T';

  @override
  String get patternTwinPeaks => 'Дві вершини';

  @override
  String get patternSpiral => 'Спіраль';

  @override
  String get patternTetris => 'Тетріс';

  @override
  String get patternSpots => 'Крапки в центрах';

  @override
  String get patternStripes => 'Смуги';

  @override
  String get patternAnaconda => 'Анаконда';

  @override
  String get patternZigzag => 'Зигзаг';

  @override
  String get patternFourSpots => 'Чотири крапки';

  @override
  String get patternGreenMamba => 'Зелена мамба';

  @override
  String get patternPlusMinus => 'Плюс-мінус';

  @override
  String guideStepCounter(int current, int total) {
    return 'Крок $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Хід $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Хід $current / $total';
  }

  @override
  String get dailyStep1Title => 'Крок 1: перемішайте кубик';

  @override
  String get dailyStep2Title => 'Крок 2: зберіть кубик';

  @override
  String dailyPersonalBest(String time) {
    return 'Особистий рекорд: $time';
  }

  @override
  String get dailyRecentDays => 'Останні дні';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серія: $count дня! Ви у вогні!',
      many: 'Серія: $count днів! Ви у вогні!',
      few: 'Серія: $count дні! Ви у вогні!',
      one: 'Серія: $count день! Ви у вогні!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Кубик перемішано! Тепер зберіть його';

  @override
  String get dailyCongratsTitle => 'Вітаємо!';

  @override
  String dailyCongratsBody(String time) {
    return 'Ви виконали сьогоднішній виклик за $time.';
  }

  @override
  String get dailyCongratsDone => 'Назад до виклику';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count візерунка',
      many: '$count візерунків',
      few: '$count візерунки',
      one: '$count візерунок',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'Подвійний поворот · 180°';

  @override
  String get homeAcademy => 'Академія';

  @override
  String get homePatterns => 'Круті візерунки';

  @override
  String get homePractice => 'Таймер і щоденний виклик';

  @override
  String get homeTapToPlay => 'Торкніться кубика, щоб грати в 3D';

  @override
  String get homeScanSolveDesc => 'Камера або введення вручну';

  @override
  String get homeAcademyDesc => 'Уроки крок за кроком';

  @override
  String get homePatternsDesc => 'Вражаючі 3D-візерунки';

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
      many: '$count днів',
      few: '$count дні',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'На вас чекає сьогоднішній виклик';

  @override
  String get scanChoiceSubtitle => 'З чого почнемо?';

  @override
  String get scanChoiceCamera => 'Сканувати камерою';

  @override
  String get scanChoiceCameraDesc =>
      'Покажіть камері кожну грань і отримайте розв’язок.';

  @override
  String get academyAllSizes => 'Усі розміри';

  @override
  String homeAcademyProgress(int done, int total) {
    return 'Уроків завершено: $done / $total';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • завершено $done / $total';
  }

  @override
  String get lessonStageConcept => 'Ідея';

  @override
  String get lessonStageExamples => 'Приклади';

  @override
  String get lessonStagePractice => 'Практика';

  @override
  String get lessonStageNext => 'Вийшло!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Етап $index з $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Приклад $index з $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Практика $index з $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Перейти одразу до уроку «$lesson».';
  }

  @override
  String get lessonFreePractice => 'Вільна практика';

  @override
  String freePracticeBanner(String topic) {
    return 'Тренуйтеся вільно: зберіть кубик від початку до етапу «$topic»!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Поверніть грань «$face», як показує стрілка. Її центр лишається на місці; рухаються тільки деталі навколо.';
  }

  @override
  String cueTrigger(String front) {
    return 'Правий тригер, центр «$front» до вас: права грань угору, верх ліворуч, права грань униз, верх назад праворуч.';
  }

  @override
  String get cueTriggerBack =>
      'Шостий тригер поспіль повертає кубик точно в початковий стан. Шість — чарівне число!';

  @override
  String cueSliceInner(String face) {
    return 'Поверніть лише внутрішній шар поруч із гранню «$face». Сама грань «$face» не рухається, тож центри роз’єднуються.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Широкий поворот: грань «$face» і сусідній шар повертаються разом, як один товстий шар.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Поверніть увесь кубик так, щоб центр «$top» був угорі, а центр «$front» дивився на вас.';
  }

  @override
  String get cueTurnTop =>
      'Поверніть лише верхній шар, як показує стрілка, щоб підготувати наступний алгоритм.';

  @override
  String get cueAlignTop =>
      'Останній хід: поверніть верхній шар, щоб кольори збіглися. Готово!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'Ребро «$piece» у верхньому шарі. Крутіть верх, доки воно не стане точно над центром «$center», а потім поверніть цю грань двічі, щоб його опустити.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'Ребро «$piece» застрягло в середньому шарі. Підніміть його нагору, поставте над центром «$center» і опустіть.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'Ребро «$piece» на своєму місці, але перевернуте: білий дивиться вбік. Вийміть його нагору, білим догори, а потім опустіть поруч із центром «$center».';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'У стилі CFOP низ теж може крутитися. Опустіть ребро «$piece» і поверніть низ так, щоб воно стало до центру «$center».';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Крутіть верх, щоб кут «$piece» став точно над своїм місцем, між сторонами «$a» і «$b». Повторюйте правий тригер, доки він не стане правильно.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'Кут «$piece» на своєму місці, але повернутий. Один тригер виводить його нагору (на його місце стає жовтий кут); повторюйте над тим самим місцем, доки він не повернеться білим донизу. Не крутіть кубик услід за ним.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Крутіть верх, доки ребро «$piece» не стане над центром «$a», а потім відправте його вниз праворуч, на місце між «$a» і «$b».';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Крутіть верх, доки ребро «$piece» не стане над центром «$a», а потім відправте його вниз ліворуч, на місце між «$a» і «$b».';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'Ребро «$piece» на своєму місці, але перевернуте. Вставте туди жовте ребро, щоб виштовхнути його нагору, а потім вставте знову між «$a» і «$b».';
  }

  @override
  String cueYellowLine(String front) {
    return 'Жовта лінія: поверніть верх так, щоб вона йшла зліва направо, тримайте центр «$front» до себе та виконайте алгоритм жовтого хреста.';
  }

  @override
  String cueYellowL(String front) {
    return 'Жовта L: поверніть верх так, щоб L дивилася назад ліворуч, тримайте центр «$front» до себе та виконайте алгоритм. Вона перетвориться на лінію.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Жовтий лише центр: крапка. Виконайте алгоритм один раз, центр «$front» до вас, щоб отримати L. Крапці можуть знадобитися три кола, тож продовжуйте.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Крутіть верх, доки ребро «$piece» не збіжиться з центром «$center».';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Два узгоджені ребра стоять ззаду та праворуч. Тримаючи центр «$front» до себе, виконайте обмін: переднє й ліве ребра поміняються місцями.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Узгоджені ребра стоять одне навпроти одного. Виконайте обмін один раз, центр «$front» до вас; після цього збіжаться два сусідні.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'Кут «$piece» уже на своєму місці. Тримайте його спереду праворуч, центр «$front» до вас, і переставте решту три кути по колу.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Жоден жовтий кут ще не на місці. Виконайте цикл один раз, центр «$front» до вас; після цього один кут буде вдома.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Розверніть кут «$piece» спереду праворуч: повторюйте нижній тригер парами, доки його жовтий не подивиться вгору. Нижні шари поки безладні; вони повернуться з останнім кутом!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Куту «$piece» цього разу потрібно чотири тригери. Продовжуйте: жовтий завжди з’являється вгорі після двох або чотирьох.';
  }

  @override
  String get cueTwistNext =>
      'Поверніть лише верхній шар, щоб підвести наступний повернутий кут уперед праворуч. Увесь кубик зараз не крутіть!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Об’єднайте кут «$piece» з ребром «$edge» угорі, а потім вставте пару на місце між «$a» і «$b».';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'Кут «$piece» застряг на місці з чужим ребром. Спершу виведіть його нагору, потім складіть пару та вставте.';
  }

  @override
  String cueOllSune(String front) {
    return 'Тримаючи центр «$front» до себе, виконайте Sune, щоб розвернути жовті кути вгору.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Цього разу одного Sune замало. Поверніть верх і виконайте Sune ще раз, центр «$front» до вас.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Два кути треба поміняти. Тримайте однакову пару (фари) ліворуч, центр «$front» до вас, і виконайте T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Кути готові. Тримайте ребро «$piece» ззаду та переставте решту три ребра по колу за допомогою U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'Жодне верхнє ребро ще не збігається зі своїм центром. Виконайте U-perm один раз з будь-якого боку; після цього одне збіжиться.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Два сусідні верхні кути треба поміняти. Тримайте однакову пару ліворуч, колір «$front» до вас, і виконайте обмін.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Два кути для обміну стоять по діагоналі. Виконайте діагональний обмін, колір «$front» до вас.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Поверніть заблукалу центральну деталь кольору «$color» додому 3-циклом центрів: шар, верх, шар, а потім усе назад.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Ціла смужка центрів кольору «$color» стоїть не на тій грані. Підніміть її внутрішнім шаром, поверніть верх і поверніть її додому.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Спарте обидві деталі ребра «$piece»: вирівняйте їх, поверніть шар, підставте неспарене ребро правими ходами та поверніть шар назад.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Останні ребра: спарте ребро «$piece» алгоритмом двох останніх ребер, який зберігає всі готові ребра.';
  }

  @override
  String cueParityOll(String front) {
    return 'Паритет OLL: одне верхнє ребро перевернуте, чого на 3×3 не буває. Тримайте його спереду, центр «$front» до вас, і виконайте алгоритм паритету перед звичайним OLL.';
  }

  @override
  String get cueParityPll =>
      'Паритет PLL: два верхні ребра помінялися місцями, чого на 3×3 не буває. Тримайте їх спереду й ззаду, виконайте обмін для паритету, а потім вирівняйте верх.';

  @override
  String cueParityFive(String front) {
    return 'Паритет ребер: два зовнішні крила одного ребра помінялися — єдиний паритет 5×5. Тримайте це ребро спереду, центр «$front» до вас, і виконайте алгоритм один раз.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Паритет внутрішніх крил: перевернуті лише 2 внутрішні крила верхнього ребра. Тримайте його спереду, центр «$front» до вас, і крутіть лише треті шари.';
  }

  @override
  String get wingRuleAllFour => 'Перевернуті всі 4 крила';

  @override
  String get wingRuleAllFourFix => 'Паритет OLL на 3 шари (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Перевернуті лише 2 внутрішні крила';

  @override
  String get wingRuleInnerTwoFix => 'Паритет внутрішніх крил (3R)';

  @override
  String get onboardingSkip => 'Пропустити';

  @override
  String get onboardingNext => 'Далі';

  @override
  String get onboardingStart => 'Почати';

  @override
  String get onboardingWhatTitle => 'Ваш кубик, зібраний за секунди.';

  @override
  String get onboardingWhatBody =>
      'Збирайте, вчіться й грайте з кубиками від 2×2 до 6×6.';

  @override
  String get onboardingScanTitle => 'Навели, відсканували, готово!';

  @override
  String get onboardingScanBody =>
      'Наведіть камеру та стежте за 3D-розв’язком.';

  @override
  String get onboardingLearnTitle => 'Навчайтеся в Академії';

  @override
  String get onboardingLearnBody =>
      'Короткі уроки проведуть вас від нуля до зібраного кубика.';

  @override
  String get scanChoiceManualDesc =>
      'Позначте кольори кожної грані, наліпка за наліпкою.';

  @override
  String get scanChoiceManual => 'Ввести кольори вручну';

  @override
  String get scanTryAgain => 'Спробувати ще раз';

  @override
  String get scanEditManually => 'Виправити кольори вручну';

  @override
  String get crownExplain =>
      'Шар — це один горизонтальний зріз кубика: перший — білий шар знизу, другий — середній, третій — жовтий угорі.';

  @override
  String get lessonObjectiveHeading => 'Ваша мета';

  @override
  String get dirRowTop => 'Верхній ряд передньої грані';

  @override
  String get dirRowBottom => 'Нижній ряд передньої грані';

  @override
  String get dirColumnRight => 'Правий стовпець передньої грані';

  @override
  String get dirColumnLeft => 'Лівий стовпець передньої грані';

  @override
  String get solveChoiceTitle => 'Як хочете його зібрати?';

  @override
  String get solveChoiceFastDesc => 'Найкоротший розв’язок, хід за ходом.';

  @override
  String get solveChoiceGuidedDesc =>
      'Вивчіть метод «шар за шаром» крок за кроком.';

  @override
  String get guidedSolvedTitle => 'Зібрано!';

  @override
  String get guidedSolvedBody => 'Ви пройшли всі кроки та зібрали кубик.';

  @override
  String get solveAgain => 'Зібрати ще раз';

  @override
  String get backToHome => 'На головну';

  @override
  String get dailyStatTime => 'Сьогоднішній час';

  @override
  String get dailyStatBest => 'Особистий рекорд';

  @override
  String get dailyStatStreak => 'Поточна серія';

  @override
  String get dailyStatBestStreak => 'Найкраща серія';

  @override
  String get privacyPolicyTitle => 'Політика приватності';

  @override
  String get settingsPrivacyPolicyDesc =>
      'Що зберігає CubeMentor і що використовує реклама.';

  @override
  String get privacyIntro =>
      'CubeMentor працює без облікового запису та без власних серверів. Ця сторінка пояснює, що лишається на вашому пристрої та що використовує наш рекламний партнер.';

  @override
  String get privacyDataTitle => 'Ваші дані лишаються на вашому пристрої';

  @override
  String get privacyDataBody =>
      'Мова, налаштування, прогрес уроків, час збирань і щоденна серія зберігаються лише на цьому пристрої. У нас немає серверів, тож ми ніколи їх не отримуємо. Видалення застосунку стирає ці дані.';

  @override
  String get privacyCameraTitle => 'Камера';

  @override
  String get privacyCameraBody =>
      'Камера працює лише під час сканування кубика. Кадри аналізуються на вашому пристрої, щоб розпізнати кольори наліпок; жодні фото чи відео не зберігаються й нікуди не надсилаються.';

  @override
  String get privacyAdsTitle => 'Реклама';

  @override
  String get privacyAdsBody =>
      'Застосунок показує рекламу Google AdMob. Google може використовувати ідентифікатори пристрою та дані про взаємодію з рекламою, щоб показувати й вимірювати її, як описано в політиці приватності Google. Де цього вимагає закон, спершу запитується ваша згода, і її можна змінити в Налаштуваннях.';

  @override
  String get privacyContactTitle => 'Контакти';

  @override
  String privacyContactBody(String email) {
    return 'Маєте запитання щодо приватності? Пишіть нам: $email.';
  }

  @override
  String get scanTurnLeftShort => 'Поверніть ліворуч';

  @override
  String get scanTurnRightShort => 'Поверніть праворуч';

  @override
  String get scanTurnDownShort => 'Поверніть униз';

  @override
  String get scanTurnUpShort => 'Поверніть угору';

  @override
  String get scanFlipCube => 'Переверніть кубик (180°)';

  @override
  String get scanHoldStill => 'Не рухайте…';

  @override
  String get scanCaptured => 'Знято!';

  @override
  String get scanSameFace => 'Цю грань уже відскановано';

  @override
  String get scanPreviewBadge =>
      'Попередній перегляд · кольори перевіряються після 6 граней';

  @override
  String get scanRescanThisFace => 'Сканувати цю грань знову';

  @override
  String get scanStartOverTitle => 'Почати спочатку?';

  @override
  String get scanStartOverBody =>
      'Це зітре всі 6 відсканованих граней. Щоб виправити одну грань, відскануйте лише її.';

  @override
  String get scanZoomHint =>
      'Торкніться грані, щоб збільшити її та виправити кольори';

  @override
  String get scanFaceEditorDone => 'Готово';

  @override
  String get scanReportInaccurate => 'Повідомити про неточний скан';

  @override
  String get scanReportSaved =>
      'Скан збережено на цьому пристрої, щоб покращити сканер.';

  @override
  String get scanReportCopy => 'Копіювати';

  @override
  String get scanReportCopied => 'Дані скану скопійовано';

  @override
  String get scanReportFailed => 'Не вдалося зберегти скан.';

  @override
  String get scanIssueInnerCenters =>
      'Деякі центральні наліпки виглядають неправильно: кожному кольору потрібна однакова кількість центрів.';

  @override
  String get scanIssueEdges =>
      'Перевірте реберні наліпки, що блимають: їхні кольори не підходять.';

  @override
  String solveTitle(int size) {
    return 'Збирання $size×$size';
  }

  @override
  String get resetView => 'Скинути вигляд';

  @override
  String get holdTitle => 'Тримайте кубик ось так';

  @override
  String get holdFlipBack =>
      'Останньою ви сканували нижню грань. Один раз нахиліть верх до себе, щоб перша відсканована грань знову дивилася на вас.';

  @override
  String get holdPromptScanned =>
      'Тримайте кубик так, як під час сканування першої грані: та грань до вас, та сама грань угорі.';

  @override
  String get holdReady => 'Готово, збираймо';

  @override
  String get timerNewScramble => 'Новий скрамбл';

  @override
  String get introDetailsToggle => 'Як це працює';

  @override
  String get glossaryDaisy =>
      'Ромашка = жовтий центр із чотирма білими ребрами навколо, як квітка.';

  @override
  String get glossaryPetal =>
      'Пелюстка = одне з цих білих ребер, білою наліпкою догори.';

  @override
  String get glossarySune =>
      'Sune = назва короткого алгоритму на 7 ходів, що розвертає верхні кути, доки верх не стане повністю жовтим.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = алгоритми, що міняють місцями верхні деталі; літера нагадує форму обміну.';

  @override
  String get glossaryHeadlights =>
      'Фари = дві наліпки одного кольору на одному боці верхнього шару, як дві фари автомобіля.';

  @override
  String get glossaryParity =>
      'Паритет = випадок, якого ніколи не буває на 3×3, наприклад одне перевернуте ребро. Це не ваша помилка: його виправляє спеціальний алгоритм.';

  @override
  String get glossaryOllPll =>
      'OLL = зробити верхню грань повністю жовтою. PLL = потім розставити верхні деталі по місцях.';

  @override
  String get glossaryF2l =>
      'F2L = перші два шари: кожен білий кут стає на місце разом зі своїм середнім ребром.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Хід $current / $total';
  }

  @override
  String get patternSuperflipSub => 'Усі ребра перевернуті';

  @override
  String get settingsDailyReminder => 'Щоденне нагадування';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Нагадування о $time, якщо сьогоднішній виклик ще не виконано';
  }

  @override
  String reminderEnabled(String time) {
    return 'Нагадування встановлено на $time щодня';
  }

  @override
  String get reminderPermissionDenied =>
      'Сповіщення заблоковані. Дозвольте їх для CubeMentor у налаштуваннях телефона, щоб отримувати нагадування.';

  @override
  String get reminderChannelName => 'Нагадування про щоденний виклик';

  @override
  String get reminderNotificationTitle => 'Ваш щоденний виклик чекає';

  @override
  String get reminderNotificationBody =>
      'Новий скрамбл готовий. Кілька хвилин — і серія триває!';

  @override
  String dailyReminderOffer(String time) {
    return 'Нагадати о $time про завтрашній виклик?';
  }

  @override
  String get dailyReminderOfferAction => 'Нагадати';

  @override
  String get privacyRemindersTitle => 'Нагадування';

  @override
  String get privacyRemindersBody =>
      'Щоденне нагадування вимкнене, доки ви його не ввімкнете. Його планує система на вашому пристрої; ні нам, ні комусь іншому нічого не надсилається. Вимкнути його можна будь-коли в Налаштуваннях.';

  @override
  String get privacyDiagnosticsTitle => 'Звіти про збої';

  @override
  String get privacyDiagnosticsBody =>
      'Застосунок не має власної служби звітів про збої. Якщо ви дозволили телефону ділитися з Google даними про використання та діагностику, Google Play може отримувати звіти про збої та продуктивність за власною політикою; ми бачимо їх лише як узагальнену статистику.';

  @override
  String get patternPlaySteps => 'Відтворити крок за кроком';

  @override
  String get patternPreviewHint =>
      'Потягніть, щоб покрутити візерунок і побачити всі боки';

  @override
  String get scanPaintHint =>
      'Оберіть колір унизу й торкайтеся наліпок, щоб їх зафарбувати · Утримуйте грань, щоб редагувати її зблизька';

  @override
  String get scanFaceEditorHint =>
      'Торкніться наліпки, щоб її зафарбувати · Смужки навколо показують сусідні грані';

  @override
  String get scanFriendlyRetry =>
      'Вийшло не так? Нічого страшного, спробуйте відсканувати ще раз';

  @override
  String get scanScanAgain => 'Сканувати ще раз';

  @override
  String get solveSomethingWrong => 'Щось пішло не так?';

  @override
  String get solveRescanBody =>
      'Почали, і щось переплуталося? Відскануйте зараз, і розв’язок буде ще коротшим!';

  @override
  String get solveRescanNow => 'Сканувати зараз';

  @override
  String get solveKeepGoing => 'Продовжити';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Зібрано за $count ходу!',
      many: 'Зібрано за $count ходів!',
      few: 'Зібрано за $count ходи!',
      one: 'Зібрано за $count хід!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Візерунок готовий за $count ходу!',
      many: 'Візерунок готовий за $count ходів!',
      few: 'Візерунок готовий за $count ходи!',
      one: 'Візерунок готовий за $count хід!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'Краса! Покрутіть кубик і помилуйтеся ним з усіх боків.';

  @override
  String get solvedCelebrationBody =>
      'Чудова робота! Кожна грань знову одного кольору.';

  @override
  String get celebrationContinue => 'Супер!';

  @override
  String get homePlay3d => 'Грати в 3D';

  @override
  String get infoMore => 'Докладніше';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відкриваємо ще $count безкоштовного уроку чи візерунка…',
      many: 'Відкриваємо ще $count безкоштовних уроків і візерунків…',
      few: 'Відкриваємо ще $count безкоштовні уроки та візерунки…',
      one: 'Відкриваємо ще $count безкоштовний урок або візерунок…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Угорі: «$top» · Спереду: «$front»';
  }

  @override
  String get chunkTopTurn => 'Поворот верху';

  @override
  String get chunkCubeTurn => 'Поворот усього кубика';

  @override
  String get chunkRightTrigger => 'Правий гачок';

  @override
  String get chunkLeftTrigger => 'Лівий гачок';

  @override
  String get chunkDownTrigger => 'Крутій кутів';

  @override
  String get chunkTuckIn => 'Заправка';

  @override
  String get chunkHalfTurn => 'Подвійний поворот';

  @override
  String get chunkYellowCross => 'Майстер хреста';

  @override
  String get chunkSune => 'Рибка';

  @override
  String get chunkEdgeSwap => 'Обмін ребер';

  @override
  String get chunkCornerCycle => 'Карусель кутів';

  @override
  String get chunkEdgeRight => 'Ковзання праворуч';

  @override
  String get chunkEdgeLeft => 'Ковзання ліворуч';

  @override
  String get chunkTPerm => 'T-обмін';

  @override
  String get chunkUPerm => 'Карусель ребер';

  @override
  String get chunkYPerm => 'Діагональний стрибок';

  @override
  String get chunkCenterCycle => 'Тасування центрів';

  @override
  String get chunkCenterBar => 'Зсув смужки';

  @override
  String get chunkEdgePair => 'Блискавка ребер';

  @override
  String get chunkEdgeLast => 'Остання блискавка';

  @override
  String get chunkParity => 'Ремонт перевернутого ребра';

  @override
  String get chunkPllParity => 'Ремонт переставлених ребер';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index з $count';
  }

  @override
  String get capCubeTurn =>
      'Поверніть увесь кубик, як показує стрілка: шари лишаються як є.';

  @override
  String get capTopTurn =>
      'Поверніть лише верхній шар, щоб підготувати наступний хід.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Крутіть лише верх, доки ребро «$piece» не стане точно над центром «$center».';
  }

  @override
  String capCrossDrop(String center) {
    return 'Поверніть сторону «$center» двічі: ребро опуститься поруч із білим центром.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Не те місце! Поверніть цю сторону двічі, щоб підняти ребро «$piece» нагору.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Підніміть ребро «$piece» нагору: сторона вгору, поворот верху, сторона вниз.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'Ребро «$piece» перевернуте. Поверніть передню грань один раз, щоб його вийняти.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Крутіть лише верх, доки ребро «$piece» не буде вгорі праворуч, білою наліпкою праворуч.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Поверніть праву сторону вниз: ребро стає поруч із центром «$center».';
  }

  @override
  String get capCrossSideIn =>
      'Поверніть передню грань один раз: ребро стає на місце, білим донизу.';

  @override
  String get capCrossSideRestore =>
      'Поверніть праву сторону назад угору, щоб уже поставлені деталі повернулися додому.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Крутіть лише верх, доки кут «$piece» не стане над своїм місцем, між «$a» і «$b».';
  }

  @override
  String get capCornerTuck =>
      'Заправте його: права сторона вгору, верх убік, права сторона вниз. Білий опиниться знизу.';

  @override
  String get capCornerRepeat =>
      'Той самий тригер ще раз: кожен трохи розвертає кут. Тримайте місце спереду праворуч.';

  @override
  String capCornerPop(String piece) {
    return 'Кут «$piece» застряг на своєму місці. Цей перший тригер виводить його нагору.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Останній тригер: кут «$piece» стає на місце білим донизу!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Крутіть лише верх, доки передній колір ребра «$piece» не збіжиться з центром «$center».';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Частина 1: відведіть ребро «$piece» убік і підніміть кут цього місця нагору.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Частина 2: опустіть кут назад, і ребро стане на місце «$a»–«$b».';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'Ребро «$piece» застрягло на своєму місці. Вставте туди будь-яке верхнє ребро, щоб його виштовхнути.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Тепер ребро «$piece» угорі: вирівняйте його та вставте, як раніше.';
  }

  @override
  String get capYellowAimL =>
      'Крутіть лише верх, щоб жовта L дивилася назад ліворуч.';

  @override
  String get capYellowAimLine =>
      'Крутіть лише верх, щоб жовта лінія йшла зліва направо.';

  @override
  String get capYellowDot =>
      'Крапка: лише жовтий центр. Одне коло перетворить її на L.';

  @override
  String get capYellowL => 'Форма L: це коло перетворить її на лінію.';

  @override
  String get capYellowLine => 'Лінія: ще одне коло — і жовтий хрест готовий!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Крутіть лише верх, доки два ребра не збіжаться, як ребро «$piece» із центром «$center». Два збіглися, так!';
  }

  @override
  String get capEdgesSwap =>
      'Заднє й праве ребра вже збігаються: обмін міняє місцями переднє й ліве.';

  @override
  String get capEdgesOpposite =>
      'Збігаються лише протилежні ребра. Виконайте обмін один раз звідси, і збіжаться два сусідні.';

  @override
  String capCornersHome(String piece) {
    return 'Кут «$piece» уже вдома. Тримайте його спереду праворуч, поки решта три рухаються.';
  }

  @override
  String get capCornersNone =>
      'Жоден жовтий кут ще не вдома. Один цикл звідси поверне один додому.';

  @override
  String capTwist(String piece) {
    return 'Нижній тригер двічі: кут «$piece» розвертається на крок. Повторюйте парами, доки жовтий не буде вгорі.';
  }

  @override
  String get capTwistKeepGoing =>
      'Продовжуйте! Низ зараз безладний; він відновиться сам з останнім кутом.';

  @override
  String get capTwistDone => 'Жовтий угорі: цей кут готовий!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'Ребро «$piece» знизу, але не на своєму місці. Підніміть його нагору, поставте над центром «$center» і опустіть.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'Ребро «$piece» угорі, але білий дивиться вбік. Підведіть його вгору праворуч, далі права сторона вниз, передня, права вгору: воно стане поруч із центром «$center».';
  }

  @override
  String get stepCrossWrongSlot => 'Ребро не на своєму місці';

  @override
  String get stepCrossFlipped => 'Ребро перевернуте на місці';

  @override
  String get stepCrossTopSide => 'Білий дивиться вбік';

  @override
  String get stepCrossTopSideBody =>
      'Біле ребро вгорі, біла наліпка якого дивиться вбік, після подвійного повороту стало б перевернутим. Натомість тримайте спереду центр його другого кольору та крутіть верх, доки ребро не буде вгорі праворуч, білим праворуч. Потім поверніть праву сторону вниз, передню один раз, а праву знову вгору.';

  @override
  String get stepCornersFacing => 'Білий дивиться на вас';

  @override
  String get stepCornersStuck => 'Кут застряг унизу';

  @override
  String get stepMiddleStuck => 'Ребро застрягло на місці';

  @override
  String get stepYellowLine => 'Випадок: лінія';

  @override
  String get stepYellowL => 'Випадок: форма L';

  @override
  String get stepYellowDot => 'Випадок: крапка';

  @override
  String get stepEdgesAdjacent => 'Збігаються два сусідні';

  @override
  String get stepEdgesOpposite => 'Збігаються протилежні ребра';

  @override
  String get stepCornersTwice => 'Два цикли';

  @override
  String get stepCornersNoneHome => 'Жоден кут ще не вдома';

  @override
  String get stepTwistMore => 'Кут, якому треба чотири';

  @override
  String get stepTwoSuneTwice => 'Один кут угорі, дзеркально';

  @override
  String get lessonChallengeTitle => 'Виклик зі справжнім кубиком';

  @override
  String lessonChallenge(String stage) {
    return 'Перемішайте свій кубик і зберіть його до етапу «$stage» 5 разів перед наступним уроком!';
  }

  @override
  String get lessonChallengeIntro =>
      'Візьміть кубик і повторіть кожен хід цього уроку 5 разів, доки руки не запам’ятають.';

  @override
  String get lessonChallengeScan => 'Сканувати мій справжній кубик';

  @override
  String get lessonChallengeOnScreen => 'Перемішаний кубик на екрані';

  @override
  String get lessonShowWord => 'Показати нові слова';

  @override
  String get introAlgorithmsHeading => 'Алгоритми цього уроку';

  @override
  String get lessonReplay => 'Повторити урок';

  @override
  String get cubeSecretsTitle => 'Таємниці кубика';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відкрито: $count',
      many: 'Відкрито: $count',
      few: 'Відкрито: $count',
      one: 'Відкрито: $count',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Кожне відео, переглянуте в CubeMentor до кінця, відкриває нову таємницю кубика. Скільки відкриєте ви?';

  @override
  String get cubeSecretsCompare =>
      'Порівняйте з друзями — може, вони вже відкрили більше таємниць, ніж ви, і ви зможете підглянути їхні!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Таємниця №$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Наступна таємниця: №$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'Тут ховається нова таємниця й чекає, доки її відкриють.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Перегляньте відео, щоб відкрити таємницю №$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Таємницю відкрито! (№$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Чудово! Завдяки перегляду ви щойно відкрили нову таємницю кубика!';

  @override
  String get cubeSecretsAwesome => 'Супер!';

  @override
  String get cubeSecretsNoVideo =>
      'Зараз немає доступного відео. Спробуйте трохи згодом!';

  @override
  String get cubeSecretsAllFound =>
      'Наразі ви відкрили всі таємниці. Крутіть кубик далі!';

  @override
  String get cubeSecret1 =>
      'Кубик 3×3 можна перемішати 43 252 003 274 489 856 000 різними способами. Якщо дивитися по одному за секунду, знадобиться близько 1,4 трильйона років: це приблизно у 100 разів більше за вік Всесвіту!';

  @override
  String get cubeSecret2 =>
      'Будь-який перемішаний 3×3 можна зібрати щонайбільше за 20 ходів. Щоб довести це 2010 року, комп’ютери, надані Google, витратили близько 35 років машинного часу!';

  @override
  String get cubeSecret3 =>
      '2024 року робот інженерів Mitsubishi Electric зібрав кубик за 0,305 секунди: приблизно стільки ви кліпаєте!';

  @override
  String get cubeSecret4 =>
      'Ерне Рубік, винахідник кубика, витратив понад місяць, щоб уперше зібрати власну головоломку.';

  @override
  String get cubeSecret5 =>
      'Повторюйте будь-яку послідовність ходів знову і знову, і кубик завжди повернеться у зібраний стан. Найдовшій потрібно не більше ніж 1260 повторів!';

  @override
  String get cubeSecret6 =>
      'Найкращі майстри збирання наосліп запам’ятовують понад 60 перемішаних кубиків, одягають пов’язку і збирають усі менш ніж за годину.';

  @override
  String get cubeSecret7 =>
      'Розберіть кубик і складіть деталі навмання: лише в 1 випадку з 12 його ще можна буде зібрати.';

  @override
  String get cubeSecret8 =>
      'Лише близько 490 мільйонів положень справді потребують усіх 20 ходів. Із 43 квінтильйонів це приблизно 1 на 90 мільярдів!';

  @override
  String get cubeSecret9 =>
      '2019 року роботизована рука, яку навчила OpenAI, опанувала збирання кубика однією рукою, навіть у гумовій рукавичці й коли її штовхали іграшковою жирафою!';

  @override
  String get cubeSecret10 =>
      '1981 року 12-річний Патрік Боссерт написав книжку про те, як зібрати кубик, і вона розійшлася накладом понад мільйон примірників!';

  @override
  String get cubeSecret11 =>
      'Виконайте R U R\' U\' шість разів поспіль, і кубик повернеться точно туди, звідки почав. Спробуйте просто зараз!';

  @override
  String get cubeSecret12 =>
      '2019 року штучний інтелект DeepCubeA сам навчився збирати кубик без жодних людських підказок і часто знаходив найкоротший розв’язок.';

  @override
  String get cubeSecret13 =>
      '2023 року Макс Парк зібрав 3×3 за 3,13 секунди на офіційних змаганнях. Найкращим тепер вистачає близько 3 секунд!';

  @override
  String get cubeSecret14 =>
      'У «суперфліпі» всі ребра перевернуті, а решта виглядає зібраною. 1995 року це стало першим положенням, для якого довели, що потрібні всі 20 ходів.';

  @override
  String get cubeSecret15 =>
      '2015 року 14-річний Лукас Еттер першим у світі зібрав кубик на змаганнях швидше ніж за 5 секунд: 4,90!';

  @override
  String get cubeSecret16 =>
      'Masterpiece Cube, створений 1995 року зі справжнього золота та коштовних каменів на 185 каратів, оцінили в 1,5 мільйона доларів.';

  @override
  String get cubeSecret17 =>
      '1981 року математики могли довести лише те, що будь-який кубик збирається за 52 ходи. Щоб зменшити це число до 20, знадобилося ще майже 30 років.';

  @override
  String get cubeSecret18 =>
      '2014 року CubeStormer 3, робот із деталей LEGO та смартфона, зібрав кубик за 3,253 секунди.';

  @override
  String get cubeSecret19 =>
      '2017 року французький майстер головоломок Грегуар Пфенніг збудував робочий кубик 33×33×33 із понад 6000 деталей!';

  @override
  String get cubeSecret20 =>
      'Ерне Рубік зробив перший кубик 1974 року з дерева, щоб допомогти студентам-дизайнерам зрозуміти, як предмети рухаються у 3D.';

  @override
  String get cubeSecret21 =>
      'Перший чемпіонат світу, у Будапешті 1982 року, виграли з часом 22,95 секунди. Сьогодні тисячі дітей збирають швидше.';

  @override
  String get cubeSecret22 =>
      'Кубики збирали навіть під водою на одному подиху, а Книга рекордів Гіннеса фіксує, хто зібрав найбільше.';

  @override
  String get cubeSecret23 =>
      'Китайський спідкубер Цюе Цзяньюй встановив рекорд Гіннеса: зібрав три кубики, жонглюючи ними!';

  @override
  String get cubeSecret24 =>
      'Тоні Фішер збудував гігантський 3×3 зі стороною понад 1,5 метра, і він справді обертається!';

  @override
  String get cubeSecret25 =>
      'Збирання ногами було офіційною дисципліною до 2019 року, і найкращі вкладалися менш ніж у 20 секунд!';

  @override
  String get cubeSecret26 =>
      'Якщо хтось прокрутить на місці лише один кут, кубик уже не зібрати, скільки ходів не роби.';

  @override
  String get cubeSecret27 =>
      'На 3×3 не можна поміняти місцями лише дві деталі, не зачепивши решти: обміни завжди йдуть парами.';

  @override
  String get cubeSecret28 =>
      'У фільмі 2006 року «У пошуках щастя» герой Вілла Сміта вражає майбутнього начальника, зібравши кубик у таксі.';

  @override
  String get cubeSecret29 =>
      'У мультфільмі Pixar «ВОЛЛ·І» (2008) маленький робот показує Єві кубик, і вона миттєво його збирає.';

  @override
  String get cubeSecret30 =>
      '2014 року Google відсвяткував 40-річчя кубика дудлом, який можна було справді крутити й збирати.';

  @override
  String get cubeSecret31 =>
      'Джессіка Фрідріх, яка прославила найпопулярніший швидкісний метод, — професорка університету, що досліджує приховані повідомлення в цифрових зображеннях.';

  @override
  String get cubeSecret32 =>
      '1976 року Терутоші Ішіге запатентував у Японії майже такий самий кубик, придумавши його цілком самостійно.';

  @override
  String get cubeSecret33 =>
      'Ще 1972 року, до появи 3×3, Ларрі Ніколс запатентував головоломку 2×2, деталі якої трималися на магнітах.';

  @override
  String get cubeSecret34 =>
      'У дисципліні «Найменша кількість ходів» дають годину, ручку й папір, щоб знайти найкоротший розв’язок. Рекорд — лише 16 ходів!';

  @override
  String get cubeSecret35 =>
      'Для більшості випадково перемішаних кубиків найкоротший розв’язок має рівно 18 ходів.';

  @override
  String get cubeSecret36 =>
      'Якщо рахувати лише чверті оберту, тобто пів оберту за два ходи, будь-який кубик збирається за 26 ходів. Це довели 2014 року.';

  @override
  String get cubeSecret37 =>
      'Кубик 4×4 має близько 7,4 × 10^45 положень: це число з 46 цифр!';

  @override
  String get cubeSecret38 =>
      'У 7×7, найбільшого кубика офіційних змагань, стільки положень, що їхнє число складається зі 161 цифри.';

  @override
  String get cubeSecret39 =>
      '2013 року Матс Валк першим подолав межу 6 секунд на змаганнях із результатом 5,55.';

  @override
  String get cubeSecret40 =>
      '2018 року Юйшен Ду зібрав кубик за 3,47 секунди, і цей світовий рекорд протримався майже п’ять років.';

  @override
  String get cubeSecret41 =>
      'Світовий рекорд для 2×2 уже менший за пів секунди. Кліпнеш — і проґавиш!';

  @override
  String get cubeSecret42 =>
      'Найкращі майстри наосліп запам’ятовують і збирають 3×3 загалом менш ніж за 15 секунд, разом із запам’ятовуванням!';

  @override
  String get cubeSecret43 =>
      'Ті, хто збирає наосліп, перетворюють деталі на літери, а літери на кумедні слова й історії, щоб запам’ятати весь скрамбл.';

  @override
  String get cubeSecret44 =>
      '2016 року робот Sub1 Reloaded першим серед машин зібрав кубик швидше ніж за секунду: 0,637!';

  @override
  String get cubeSecret45 =>
      '2018 року двоє студентів MIT збудували робота, який зібрав кубик за 0,38 секунди.';

  @override
  String get cubeSecret46 =>
      '2011 року Оскар ван Девентер створив робочий кубик 17×17×17, надрукований деталь за деталлю на 3D-принтері.';

  @override
  String get cubeSecret47 =>
      'Якщо важливий і поворот малюнка на центрах, у 3×3 у 2048 разів більше положень, ніж у звичайного.';

  @override
  String get cubeSecret48 =>
      'Мегамінкс має 12 граней і близько 10^68 положень: це число з 69 цифр.';

  @override
  String get cubeSecret49 =>
      'Кубик 2×2 має 3 674 160 положень, і кожне з них можна зібрати щонайбільше за 11 ходів.';

  @override
  String get cubeSecret50 =>
      'За допомогою кубика математики викладають «теорію груп»: розділ математики про дії, які можна поєднувати й скасовувати.';

  @override
  String get cubeSecret51 =>
      'Зі зібраного кубика можна зробити 18 різних ходів, а вже після двох ходів є 243 різні положення.';

  @override
  String get cubeSecret52 =>
      'Якщо перевернути на місці одне ребро, 3×3 теж неможливо зібрати, доки не перевернеш його назад.';

  @override
  String get cubeSecret53 =>
      'У 4×4 немає нерухомих центрів. Тому у великих кубиків буває «паритет»: дивні випадки, неможливі на 3×3.';

  @override
  String get cubeSecret54 =>
      'На 3×3 центри ніколи не міняються місцями. Тому на стандартному кубику білий завжди навпроти жовтого.';

  @override
  String get cubeSecret55 =>
      'Документальний фільм Netflix «The Speed Cubers» (2020) розповідає про дружбу чемпіонів Фелікса Земдегса й Макса Парка.';

  @override
  String get cubeSecret56 =>
      'Австралієць Фелікс Земдегс раз по раз бив світові рекорди на 3×3 протягом 2010-х.';

  @override
  String get cubeSecret57 =>
      'Уперше кубик з’явився у продажу в Угорщині 1977 року під назвою «Магічний кубик».';

  @override
  String get cubeSecret58 =>
      'У всьому світі кубик продають із 1980 року, і відтоді розійшлися сотні мільйонів: це одна з найпопулярніших іграшок в історії.';

  @override
  String get cubeSecret59 =>
      '1983 року кубик навіть став героєм власного суботнього мультсеріалу: чарівним кубиком з обличчям.';

  @override
  String get cubeSecret60 =>
      'Кубик входить до колекції дизайну Музею сучасного мистецтва в Нью-Йорку.';

  @override
  String get cubeSecret61 =>
      'Всесвітню асоціацію кубика (WCA), яка проводить офіційні змагання, заснували 2004 року. Відтоді в них узяли участь сотні тисяч людей.';

  @override
  String get cubeSecret62 =>
      'Офіційні змагання з кубика проводять у понад 100 країнах.';

  @override
  String get cubeSecret63 =>
      'Найшвидші спідкубери роблять понад 10 поворотів щосекунди.';

  @override
  String get cubeSecret64 =>
      'Найкращі збирають 3×3 однією рукою менш ніж за 7 секунд.';

  @override
  String get cubeSecret65 =>
      'Популярні швидкісні методи названо на честь винахідників: Roux — Жиля Ру, а ZZ — Збігнєва Зборовського.';

  @override
  String get cubeSecret66 =>
      'Швидкісний метод CFOP має 78 алгоритмів лише для останнього шару: 57 для OLL і 21 для PLL.';

  @override
  String get cubeSecret67 =>
      'Метод для початківців потребує близько 100 ходів. Спідкубери з CFOP витрачають у середньому лише 55–60.';

  @override
  String get cubeSecret68 =>
      'Джессіка Фрідріх виклала свій швидкісний метод в інтернет ще 1997 року, і він досі найпопулярніший.';

  @override
  String get cubeSecret69 =>
      'Двофазний алгоритм Герберта Коцемби 1992 року за частку секунди знаходить розв’язок приблизно на 20 ходів для будь-якого кубика.';

  @override
  String get cubeSecret70 =>
      'Літери для позначення ходів, як-от R, U та F, запровадив математик Девід Сінгмастер близько 1980 року.';

  @override
  String get cubeSecret71 =>
      'Для шахового візерунка досить трьох ходів: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Кубери дають улюбленим алгоритмам кумедні назви, як-от Sune, Niklas чи T-perm.';

  @override
  String get cubeSecret73 =>
      'На змаганнях дають 15 секунд, щоб роздивитися кубик до старту таймера, але повертати грані не можна.';

  @override
  String get cubeSecret74 =>
      'Таймер на змаганнях стартує, коли ви піднімаєте руки з панелей, і зупиняється, коли кладете обидві назад.';

  @override
  String get cubeSecret75 =>
      'У «середньому з 5» найкращий і найгірший результати відкидають, а з трьох решти беруть середнє.';

  @override
  String get cubeSecret76 =>
      'Приблизно з 2016 року в більшості швидкісних кубиків є магніти. Вони допомагають шарам рівно ставати на місце.';

  @override
  String get cubeSecret77 =>
      'Під кожною кришкою центру швидкісного кубика ховаються гвинт і пружина, тож його можна затягнути або послабити.';

  @override
  String get cubeSecret78 =>
      'Спідкубери змащують кубики спеціальним силіконовим мастилом, щоб вони крутилися швидше й плавніше.';

  @override
  String get cubeSecret79 =>
      'Розумні кубики з Bluetooth передають кожен ваш поворот у застосунок на телефоні.';

  @override
  String get cubeSecret80 =>
      'Швидкі кубери майже не обертають увесь кубик. Вони штовхають шари швидкими «фінгертріксами».';

  @override
  String get cubeSecret81 =>
      'Square-1 змінює форму під час обертання, тож спершу треба знову зробити з нього куб.';

  @override
  String get cubeSecret82 =>
      'Clock — офіційна дисципліна взагалі без рухомих граней: ви крутите циферблати й натискаєте штифти.';

  @override
  String get cubeSecret83 =>
      'Пірамінкс — головоломка у формі піраміди з 933 120 положеннями, не рахуючи простих вершинок.';

  @override
  String get cubeSecret84 =>
      'Дзеркальний кубик — це 3×3, у якого всі сторони одного кольору. Його збирають за формою і розміром деталей.';

  @override
  String get cubeSecret85 =>
      'Void Cube — це 3×3 зовсім без центрів: крізь отвір у кожній грані видно наскрізь.';

  @override
  String get cubeSecret86 =>
      'У Gear Cube поворот однієї грані крутить маленькі шестерні навколо всієї головоломки.';

  @override
  String get cubeSecret87 =>
      'Floppy Cube — це 3×3, сплющений до одного шару, тож він чудово підходить як перша головоломка.';

  @override
  String get cubeSecret88 =>
      'У Японії багато кубиків мають іншу схему кольорів: білий навпроти синього, а не жовтого.';

  @override
  String get cubeSecret89 =>
      'Художники створюють величезні портрети із сотень кубиків: кожен складають так, щоб його грань стала кількома пікселями картини.';

  @override
  String get cubeSecret90 =>
      'Багато світових рекордів у спідкубінгу встановили підлітки.';

  @override
  String get cubeSecret91 =>
      'У 2×2 зовсім немає центрів, тож будь-який кут можна вважати тим, що стоїть на місці.';

  @override
  String get cubeSecret92 =>
      'У 3×3 видно 26 деталей: 8 кутів, 12 ребер і 6 центрів.';

  @override
  String get cubeSecret93 =>
      'На куті 3 наліпки, на ребрі 2, а на центрі лише 1: разом 54 наліпки на 3×3.';

  @override
  String get cubeSecret94 =>
      'Перший кубик в Угорщині називався «Bűvös kocka», що угорською означає «Магічний кубик».';

  @override
  String get cubeSecret95 =>
      '2020 року Ерне Рубік написав книжку «Cubed» про історію свого винаходу.';

  @override
  String get cubeSecret96 =>
      'Пірамінкс, мегамінкс, Square-1 і Clock — офіційні головоломки змагань поруч із кубиками від 2×2 до 7×7.';

  @override
  String get cubeSecret97 =>
      'На офіційних змаганнях кожен скрамбл створює комп’ютер, тож ніхто не може потренуватися на такому самому кубику заздалегідь.';

  @override
  String get cubeSecret98 =>
      'У 3×3 є 6 кольорів, і кожен має свою протилежну сторону, яка ніколи не змінюється.';

  @override
  String get cubeSecret99 =>
      'Свій найкращий час кубери називають «PB», від personal best: особистий рекорд.';

  @override
  String get cubeSecret100 =>
      'Збирати кубик можна з будь-якої сторони: кольори центрів завжди підкажуть, де місце кожної деталі.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count з $total';
  }

  @override
  String get coachMessyBottom =>
      'Низ виглядає безладно — продовжуйте, він відновиться сам!';

  @override
  String get coachYellowDone => 'Жовта грань готова!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Справжнє збирання $number з $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Позначайте зірку після кожного справжнього збирання: $count/$total';
  }

  @override
  String get challengeAllDone => 'Усі 5 готово! Ви справжній кубер!';

  @override
  String get holdFlipYellowTitle => 'Переверніть жовтим догори';

  @override
  String get holdFlipYellowBody =>
      'Поверніть увесь кубик так, щоб жовтий центр був угорі, а білий знизу. Тримайте його так до кінця збирання, як в Академії.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Відкриті таємниці';

  @override
  String get stepTwoFlip => 'Переверніть кубик';

  @override
  String get stepTwoFlipBody =>
      'Біла сторона готова! Переверніть кубик: білий знизу, жовтий угорі. Тепер порахуйте кути, що дивляться жовтим угору: жодного, один або два. Далі один веселий хід, який зробить їх усі жовтими.';

  @override
  String get stepCornersRight => 'Білий дивиться праворуч';

  @override
  String get stepMiddleWrongSlot => 'Ребро на чужому місці';

  @override
  String get stepMiddleWrongSlotBody =>
      'Ребро без жовтого може стояти на місці іншого ребра. Відправте туди будь-яке верхнє ребро, щоб виштовхнути його нагору, а потім вирівняйте та вставте туди, де йому належить бути.';

  @override
  String get stepTwistThree => 'Три кути повернуті';

  @override
  String get stepTwistAll => 'Усі чотири повернуті';

  @override
  String get stepF2lWhiteUp => 'Білий дивиться вгору';

  @override
  String get stepF2lWhiteUpBody =>
      'Кут, що дивиться білим угору, ще не можна вставити. Підніміть місце, поверніть верх двічі та поверніть місце назад: тепер білий дивиться вбік, а кут і ребро утворюють пару. Потім вставте пару.';

  @override
  String get stepF2lSplit => 'Кут і ребро окремо';

  @override
  String get stepF2lSplitBody =>
      'Якщо кут і його ребро стоять угорі окремо, спершу з’єднайте їх. Скористайтеся порожнім місцем: підніміть його, поверніть верх, щоб звести дві деталі, і поверніть назад. Коли вони стануть поруч як пара, вставте їх.';

  @override
  String get stepF2lStuck => 'Деталь застрягла на місці';

  @override
  String get stepF2lStuckBody =>
      'Кут або ребро, що застрягли на місці чи стоять у парі з чужою деталлю, спершу треба вийняти. Підніміть деталь нагору короткою вставкою, а потім складіть пару та вставте, як будь-яку іншу.';

  @override
  String get stepOllNoneUp => 'Жодного жовтого кута вгорі';

  @override
  String get stepOllNoneUpBody =>
      'Жоден кут не показує жовтий угорі? Крутіть верх, доки передній лівий кут не подивиться жовтим ліворуч, а потім виконайте Sune. Порахуйте знову та приготуйтеся до наступного Sune: єдиний кут із жовтим угорі має бути спереду ліворуч.';

  @override
  String get stepOllTwoUp => 'Два жовті кути вгорі';

  @override
  String get stepOllTwoUpBody =>
      'Два кути показують жовтий угорі? Крутіть верх, доки передній лівий кут не подивиться жовтим на вас, а потім виконайте Sune. Порахуйте знову й повторіть; не більше трьох Sune.';

  @override
  String get stepPllDiagonal => 'Фар немає';

  @override
  String get stepPllDiagonalBody =>
      'Якщо фар немає на жодному боці, треба поміняти два кути по діагоналі: виконайте Y-perm з будь-якого боку. Потім перевірте ребра: якщо вони ще не готові, завершіть їх за допомогою U-perm.';

  @override
  String get stepPllUTwice => 'Ребра не в той бік';

  @override
  String get stepPllNoEdge => 'Жодне ребро не збігається';

  @override
  String get stepBigCenterBar => 'Складіть центр';

  @override
  String get stepBigCenterBarBody =>
      'З’єднайте дві однакові центральні деталі у смужку, заведіть її на свою грань внутрішнім шаром, поверніть верх і поверніть шар назад. Складіть один центр, потім протилежний, а тоді чотири по колу.';

  @override
  String get stepLastTwoCenters => 'Два останні центри';

  @override
  String get stepLastTwoCentersBody =>
      'Коли лишаються тільки два центри, міняйте між ними цілі смужки: підніміть смужку внутрішнім шаром, поверніть верх на пів оберту та опустіть назад. Решта чотири центри лишаються готовими.';

  @override
  String get stepEdgeFlipped => 'Перевернуте крило';

  @override
  String get stepEdgeFlippedBody =>
      'Іноді потрібне крило стоїть перевернутим, тож його кольори дивляться не туди й два крила не з’єднуються. Спершу переверніть це ребро на місці «Переворотом крила», а потім спарте як завжди: шар, підстановка, шар назад.';

  @override
  String get stepParityCorners => 'Переставлені два кути';

  @override
  String get stepParityCornersBody =>
      'Лише два верхні кути здаються переставленими, і більше нічого? Це теж паритет PLL. Тримайте їх спереду, виконайте ремонт переставлених ребер, поверніть верх, щоб вони перейшли праворуч, і завершіть за допомогою T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'Ребро «$piece» стоїть на чужому місці в середньому шарі. Відправте туди будь-яке верхнє ребро, щоб його виштовхнути, а потім вирівняйте та вставте між «$a» і «$b».';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Жоден жовтий кут не дивиться вгору. Поверніть верх так, щоб передній лівий кут мав жовтий ліворуч, центр «$front» до вас, і виконайте Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Два жовті кути дивляться вгору. Поверніть верх так, щоб передній лівий кут мав жовтий до вас, центр «$front» до вас, і виконайте Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Три ребра пішли по колу не в той бік. Тримайте зібраний бік ззаду та виконайте U-perm ще раз.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'Крило «$piece» перевернуте й ще не може спаритися. Переверніть ребро на місці «Переворотом крила», а потім спарте: шар, підстановка, шар назад.';
  }

  @override
  String get cueParityCorners =>
      'Прихований паритет PLL: лише два кути здаються переставленими. Тримайте їх спереду, виконайте ремонт переставлених ребер, а потім завершіть поворотом верху та T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'Ребро «$piece» на чужому місці. Вставте туди будь-яке верхнє ребро, щоб його виштовхнути.';
  }

  @override
  String get chunkEdgeFlip => 'Переворот крила';

  @override
  String get holdPillHint =>
      'Торкніться, щоб повернути 3D-кубик до цього вигляду';

  @override
  String get algorithmPractice => 'Тренувати алгоритм';

  @override
  String get algorithmPracticeAgain => 'Тренувати ще раз';

  @override
  String lessonExampleDone(int index) {
    return 'Приклад $index готовий — чудова робота!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Практика $index готова — ви впоралися!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Виймає передній правий кут і ставить його назад: чотири ходи, на яких побудовано більшість алгоритмів.';

  @override
  String get algoPurposeRightTrigger =>
      'Опускає кут над переднім правим місцем у нижній шар; повторюйте, доки він не стане зібраним.';

  @override
  String get algoPurposeLeftTrigger =>
      'Опускає кут над переднім лівим місцем у нижній шар; повторюйте, доки він не стане зібраним.';

  @override
  String get algoPurposeDownTrigger =>
      'Розвертає передній правий верхній кут на місці; повторюйте, доки жовтий не подивиться вгору.';

  @override
  String get algoPurposeEdgeRight =>
      'Вставляє переднє верхнє ребро на праве місце середнього шару.';

  @override
  String get algoPurposeEdgeLeft =>
      'Вставляє переднє верхнє ребро на ліве місце середнього шару.';

  @override
  String get algoPurposeYellowCross =>
      'Перевертає верхні ребра, перетворюючи жовту крапку, L або лінію на жовтий хрест.';

  @override
  String get algoPurposeSune =>
      'Розвертає три верхні кути одразу, щоб завершити жовтий верх, не зламавши шарів під ним.';

  @override
  String get algoPurposeEdgeSwap =>
      'Міняє місцями переднє й ліве верхні ребра, а решта жовтого хреста лишається на місці.';

  @override
  String get algoPurposeCornerCycle =>
      'Рухає три верхні кути по колу, а передній правий кут лишається на місці.';

  @override
  String get algoPurposeTPerm =>
      'Міняє місцями два сусідні верхні кути (і два верхні ребра), не чіпаючи шарів під ними.';

  @override
  String get algoPurposeTPermTwo =>
      'Міняє місцями два сусідні верхні кути, не чіпаючи нижнього шару.';

  @override
  String get algoPurposeYPerm =>
      'Міняє місцями два верхні кути по діагоналі (і два верхні ребра), не чіпаючи шарів під ними.';

  @override
  String get algoPurposeYPermTwo =>
      'Міняє місцями два верхні кути по діагоналі, не чіпаючи нижнього шару.';

  @override
  String get algoPurposeUPerm =>
      'Переставляє три верхні ребра по колу, а всі чотири кути лишаються на місці.';

  @override
  String get algoPurposeCenterBar =>
      'Заводить смужку центрів згори в передній центр, а потім повертає шар на місце.';

  @override
  String get algoPurposeCenterCycle =>
      'Переставляє три центральні деталі по колу, щоб завести потрібну, не ламаючи готових центрів.';

  @override
  String get algoPurposeEdgePair =>
      'З’єднує дві однакові реберні деталі в одне ребро та ховає його, зберігаючи центри.';

  @override
  String get algoPurposeEdgeLast =>
      'Спарює два останні ребра одночасно, а центри лишаються зібраними.';

  @override
  String get algoPurposeEdgeFlip =>
      'Перевертає переднє праве ребро на місці, щоб його деталі могли спаритися.';

  @override
  String get algoPurposeOllParity =>
      'Перевертає одне-єдине верхнє ребро — випадок, неможливий на 3×3 (паритет OLL).';

  @override
  String get algoPurposeFiveParity =>
      'Виправляє останнє ребро 5×5, яке не спарюється, міняючи місцями дві його зовнішні деталі.';

  @override
  String get algoPurposePllParity =>
      'Міняє місцями переднє й заднє верхні ребра — обмін, неможливий на 3×3 (паритет PLL).';
}
