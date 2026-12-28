// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Skanuj, układaj i opanuj każdą kostkę od 2×2 do 6×6.';

  @override
  String get chooseCubeSize => 'Wybierz kostkę';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Początkujący';

  @override
  String get cubeLevel3 => 'Klasyka';

  @override
  String get cubeLevel4 => 'Zaawansowany';

  @override
  String get cubeLevel5 => 'Ekspert';

  @override
  String get cubeLevel6 => 'Mistrz';

  @override
  String get carouselPrevious => 'Poprzednia kostka';

  @override
  String get carouselNext => 'Następna kostka';

  @override
  String get chooseMode => 'Co chcesz zrobić?';

  @override
  String get modePlayground => 'Plac zabaw 3D';

  @override
  String get modePlaygroundDesc =>
      'Obracaj warstwy, mieszaj i odtwarzaj ruchy w 3D.';

  @override
  String get modeScanSolve => 'Skanuj i ułóż';

  @override
  String get modeScanSolveDesc =>
      'Zeskanuj kostkę aparatem i otrzymaj rozwiązanie.';

  @override
  String get modeAcademy => 'Akademia';

  @override
  String get modeAcademyDesc =>
      'Ucz się krok po kroku dzięki interaktywnym lekcjom.';

  @override
  String get language => 'Język';

  @override
  String get languageSearch => 'Szukaj języka';

  @override
  String get languageNoResults => 'Żaden język nie pasuje do wyszukiwania.';

  @override
  String playgroundTitle(int size) {
    return 'Plac zabaw $size×$size';
  }

  @override
  String get scramble => 'Pomieszaj';

  @override
  String get reset => 'Resetuj';

  @override
  String get undo => 'Cofnij';

  @override
  String get speed => 'Prędkość';

  @override
  String get xray => 'Prześwietlenie: zobacz wnętrze kostki';

  @override
  String get prime => 'Odwrotny';

  @override
  String get wide => 'Szeroki';

  @override
  String layer(int index) {
    return 'Warstwa $index';
  }

  @override
  String get cubeRotations => 'Obroty kostki';

  @override
  String get play => 'Odtwórz';

  @override
  String get pause => 'Pauza';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruchu',
      many: '$count ruchów',
      few: '$count ruchy',
      one: '1 ruch',
      zero: 'Brak ruchów',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Ułożona';

  @override
  String get scrambled => 'Pomieszana';

  @override
  String get orbitHint =>
      'Przeciągnij rząd, aby go obrócić · Przeciągnij tło, aby obrócić widok';

  @override
  String get notationPad => 'Przyciski ruchów';

  @override
  String get solve => 'Ułóż';

  @override
  String get solving => 'Układanie…';

  @override
  String get solveFast => 'Szybkie układanie';

  @override
  String get solveLearn => 'Ucz się krok po kroku';

  @override
  String get solveModeGuided => 'Z podpowiedziami (3 warstwy)';

  @override
  String get solveModeFast => 'Szybko (optymalnie)';

  @override
  String solveUnavailable(int size) {
    return 'Solver $size×$size pojawi się w kolejnej aktualizacji.';
  }

  @override
  String get solveAlreadySolved => 'Kostka jest już ułożona.';

  @override
  String solveFailed(String reason) {
    return 'Tej kostki nie da się ułożyć ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'Silnik układania nie jest dostępny na tym urządzeniu.';

  @override
  String get solveComplete => 'Ułożona! Świetna robota.';

  @override
  String solveSummary(int count) {
    return '$count ruchów';
  }

  @override
  String get nextMove => 'Następny ruch';

  @override
  String get previousMove => 'Poprzedni ruch';

  @override
  String get halfTurnHalfway =>
      'Dobrze, połowa za tobą! Obróć jeszcze raz, aby wykonać podwójny ruch (180°).';

  @override
  String get wideTurnInner =>
      'Świetnie! Teraz przesuń sąsiednią wewnętrzną warstwę, aby dokończyć szeroki ruch.';

  @override
  String get wideTurnOuter =>
      'Świetnie! Teraz przesuń sąsiednią zewnętrzną warstwę, aby dokończyć szeroki ruch.';

  @override
  String get wideTurnMore =>
      'Świetnie! Przesuwaj warstwy po kolei, zgodnie ze strzałką, aby dokończyć szeroki ruch.';

  @override
  String get guideSwipeHint =>
      'Przesuń warstwę wskazaną strzałką w jej kierunku albo stuknij Dalej.';

  @override
  String get guideRotateHint =>
      'Obróć całą kostkę tak, jak pokazuje strzałka: stuknij Dalej.';

  @override
  String get guideWrongMove =>
      'Nie ten ruch, nic się nie stało! Podążaj za podświetloną strzałką.';

  @override
  String get guideExit => 'Zakończ przewodnik';

  @override
  String get colorWhite => 'biały';

  @override
  String get colorYellow => 'żółty';

  @override
  String get colorGreen => 'zielony';

  @override
  String get colorBlue => 'niebieski';

  @override
  String get colorRed => 'czerwony';

  @override
  String get colorOrange => 'pomarańczowy';

  @override
  String get phaseOptimal2x2 => 'Optymalne rozwiązanie';

  @override
  String get phaseKociemba1 => 'Faza 1 · Orientacja elementów';

  @override
  String get phaseKociemba2 => 'Faza 2 · Dokończenie kostki';

  @override
  String get phaseLblCross => 'Biały krzyż';

  @override
  String get phaseLblCorners => 'Rogi pierwszej warstwy';

  @override
  String get phaseLblMiddle => 'Krawędzie środkowej warstwy';

  @override
  String get phaseLblYellowCross => 'Żółty krzyż';

  @override
  String get phaseLblYellowEdges => 'Dopasuj krawędzie żółtego krzyża';

  @override
  String get phaseLblYellowCorners => 'Ustaw żółte rogi na miejscach';

  @override
  String get phaseLblYellowCornersOrient => 'Zorientuj żółte rogi';

  @override
  String get crownFirst => 'Pierwsza warstwa';

  @override
  String get crownSecond => 'Druga warstwa';

  @override
  String get crownThird => 'Trzecia warstwa';

  @override
  String get crownFirstGoal => 'Biała ściana i pierwsza warstwa';

  @override
  String get crownSecondGoal => 'Środkowa warstwa';

  @override
  String get crownThirdGoal => 'Żółta ściana i ostatnia warstwa';

  @override
  String get subStepGoal11 =>
      'Ułóż biały krzyż, w którym każda biała krawędź pasuje też kolorem do sąsiedniego środka.';

  @override
  String get subStepGoal12 =>
      'Wstaw 4 białe rogi na ich miejsca i dokończ białą ścianę oraz całą pierwszą warstwę.';

  @override
  String get subStepGoal21 =>
      'Wstaw 4 krawędzie środkowej warstwy, nie psując pierwszej warstwy.';

  @override
  String get subStepGoal31 => 'Ułóż żółty krzyż na ostatniej warstwie.';

  @override
  String get subStepGoal32 =>
      'Zamieniaj krawędzie żółtego krzyża, aż każda będzie pasować do środka swojej ściany.';

  @override
  String get subStepGoal33 =>
      'Przenieś 4 żółte rogi na właściwe miejsca, nawet jeśli są jeszcze skręcone.';

  @override
  String get subStepGoal34 =>
      'Skręcaj każdy żółty róg w miejscu, aż wszystkie naklejki będą pasować i kostka będzie ułożona.';

  @override
  String get explainOptimal2x2 =>
      'Najkrótsze możliwe rozwiązanie, znalezione przez przeszukanie wszystkich pozycji kostki 2×2.';

  @override
  String get explainKociemba1 =>
      'Zorientuj wszystkie elementy i zbierz krawędzie środkowej warstwy w środkowej warstwie.';

  @override
  String get explainKociemba2 =>
      'Dokończ wyłącznie ruchami U, D i półobrotami, które zachowują tę orientację.';

  @override
  String get explainLblOrient =>
      'Obróć całą kostkę tak, aby biały środek był na dole.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Sprowadź krawędź $piece na dół obok białego środka, dopasowując kolor boczny.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Wynieś krawędź $piece na górę wokół żółtego środka, białym do góry, jak płatek.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Kręć górną warstwą, aż płatek $piece stanie dokładnie nad środkiem swojego koloru bocznego.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Obróć tę ścianę o 180°, by położyć krawędź $piece na białym środku: kolejne ramię białego krzyża.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'Róg $piece utknął w złym miejscu. Wyciągnij go na górę ruchami R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Obracaj górną warstwę, aż róg $piece znajdzie się nad swoim miejscem.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Powtarzaj R U R\' U\', aż róg $piece wskoczy na miejsce.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'Krawędź $piece jest w środkowej warstwie, ale źle. Wyciągnij ją na górę.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Obróć górną warstwę, aby boczny kolor krawędzi $piece pasował do środka.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Wstaw krawędź $piece w prawo: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Wstaw krawędź $piece w lewo: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Obróć górną warstwę, aby ustawić żółty kształt do następnego algorytmu.';

  @override
  String get explainLblYellowCrossAlg =>
      'Ułóż żółty krzyż algorytmem F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Obróć górną warstwę, aby wyrównać żółte krawędzie ze środkami.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Zamień żółte krawędzie algorytmem R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Przestaw żółte rogi na ich miejsca algorytmem U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Obróć górną warstwę, aby następny nieułożony żółty róg znalazł się z przodu po prawej.';

  @override
  String get explainLblCornerTwist =>
      'Powtarzaj R\' D\' R D, aż żółty kolor będzie u góry. Dolna warstwa naprawi się sama na końcu.';

  @override
  String get explainLblFinalAlign =>
      'Obróć górną warstwę, aby dokończyć kostkę.';

  @override
  String scanTitle(int size) {
    return 'Skanowanie $size×$size';
  }

  @override
  String get scanManualInput => 'Wprowadź kolory ręcznie';

  @override
  String get scanUseCamera => 'Skanuj aparatem';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Ściana $current z $total';
  }

  @override
  String get faceUp => 'Górna ściana';

  @override
  String get faceRight => 'Prawa ściana';

  @override
  String get faceFront => 'Przednia ściana';

  @override
  String get faceDown => 'Dolna ściana';

  @override
  String get faceLeft => 'Lewa ściana';

  @override
  String get faceBack => 'Tylna ściana';

  @override
  String get scanHintFront =>
      'Trzymaj kostkę dowolną ścianą do siebie. To jest przód: podczas skanowania zachowaj tę samą ścianę u góry.';

  @override
  String get scanHintRight =>
      'Z pozycji przodem obróć całą kostkę raz w lewo, aby prawa ściana była zwrócona do ciebie.';

  @override
  String get scanHintBack =>
      'Z pozycji przodem obróć całą kostkę dwa razy w lewo.';

  @override
  String get scanHintLeft => 'Z pozycji przodem obróć całą kostkę raz w prawo.';

  @override
  String get scanHintUp =>
      'Z pozycji przodem przechyl górę do siebie, aby była zwrócona do aparatu.';

  @override
  String get scanHintDown =>
      'Z pozycji przodem przechyl spód do siebie, aby był zwrócony do aparatu.';

  @override
  String get scanAlignHint => 'Pokaż całą ścianę, zdjęcie zrobi się samo';

  @override
  String get scanCapture => 'Zrób zdjęcie ściany';

  @override
  String get scanGlareTip =>
      'Wykryto odblask: lekko przechyl kostkę albo zasłoń telefonem światło z góry.';

  @override
  String get scanDimTip =>
      'Za ciemno: przejdź do jaśniejszego miejsca lub włącz latarkę.';

  @override
  String get scanTorch => 'Latarka';

  @override
  String get scanGuideLabel =>
      'Przewodnik skanowania: zeskanowane ściany w kolorze. Stuknij zeskanowaną ścianę, aby zeskanować ją ponownie.';

  @override
  String get scanTapToRescan =>
      'Stuknij zeskanowaną ścianę, aby zeskanować ją ponownie.';

  @override
  String get scanCameraMissing => 'Na tym urządzeniu nie znaleziono aparatu.';

  @override
  String get scanCameraDenied =>
      'Odmówiono dostępu do aparatu. Nadal możesz wprowadzić kolory ręcznie.';

  @override
  String get scanCameraFailed => 'Nie udało się uruchomić aparatu.';

  @override
  String get scanAllGood => 'Wszystkie naklejki wyglądają dobrze.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naklejki wygląda źle',
      many: '$count naklejek wygląda źle',
      few: '$count naklejki wyglądają źle',
      one: '1 naklejka wygląda źle',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Coś się nie zgadza';

  @override
  String scanIssueColors(int count) {
    return 'Każdy kolor musi wystąpić dokładnie $count razy.';
  }

  @override
  String get scanIssueCenters => 'Dwa środki mają ten sam kolor.';

  @override
  String get scanIssuePieces =>
      'Sprawdź migające naklejki: ich kolory do siebie nie pasują.';

  @override
  String get scanIssueTwist =>
      'Sprawdź migające naklejki: jeden róg wygląda na skręcony.';

  @override
  String get scanIssueFlip =>
      'Sprawdź migające naklejki: jedna krawędź wygląda na odwróconą.';

  @override
  String get scanIssueParity =>
      'Sprawdź migające naklejki: dwa elementy wyglądają na zamienione.';

  @override
  String get scanIssueUnavailable =>
      'Sprawdzanie kolorów nie jest dostępne na tym urządzeniu.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naklejki były trudne do odczytania: rzuć na nie okiem.',
      many: '$count naklejek było trudnych do odczytania: rzuć na nie okiem.',
      few: '$count naklejki były trudne do odczytania: rzuć na nie okiem.',
      one: '1 naklejka była trudna do odczytania: rzuć na nią okiem.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Stuknij naklejkę, aby zmienić jej kolor · Przytrzymaj, aby otworzyć paletę';

  @override
  String get scanRescanFace => 'Zeskanuj ścianę ponownie';

  @override
  String get scanCancelRescan => 'Wróć do kolorów';

  @override
  String get scanPaletteTitle => 'Wybierz kolor';

  @override
  String get scanOpen3d => 'Otwórz w 3D';

  @override
  String get scanRestart => 'Zacznij od nowa';

  @override
  String get modeTimer => 'Stoper speedcubingowy';

  @override
  String get modeTimerDesc =>
      'Scramble, inspekcja, średnie i rekordy osobiste.';

  @override
  String get modeDaily => 'Wyzwanie dnia';

  @override
  String get modeDailyDesc =>
      'Codziennie nowy scramble. Nie przerywaj swojej serii.';

  @override
  String get modePatterns => 'Biblioteka wzorów';

  @override
  String get modePatternsDesc =>
      'Szachownica, superflip i inne, odtwarzane w 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seria $count dni',
      one: 'Seria 1 dnia',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Akademia';

  @override
  String academyProgress(int done, int total) {
    return 'Ukończono $done z $total lekcji';
  }

  @override
  String get lessonAdvanced => 'Zaawansowane';

  @override
  String get lessonNext => 'Dalej';

  @override
  String get lessonPrevious => 'Wstecz';

  @override
  String get lessonFinish => 'Zakończ lekcję';

  @override
  String get lessonComplete => 'Lekcja ukończona!';

  @override
  String get lessonNextLesson => 'Następna lekcja';

  @override
  String get lessonBackToAcademy => 'Wróć do Akademii';

  @override
  String get lessonTryIt =>
      'Twoja kolej: przesuń warstwę wskazaną strzałką albo stuknij Dalej.';

  @override
  String get lessonLookAround =>
      'Przeciągnij tło, aby obejrzeć kostkę z każdej strony.';

  @override
  String holdPrompt(String top, String front) {
    return 'Trzymaj kostkę tak, aby środek w kolorze: $top był u góry, a środek w kolorze: $front był zwrócony do ciebie.';
  }

  @override
  String get trackBeginner => '3×3 dla początkujących: warstwa po warstwie';

  @override
  String get trackCfop => 'Wprowadzenie do CFOP';

  @override
  String get trackTwoByTwo => '2×2 dla początkujących';

  @override
  String get trackBigCubes => 'Duże kostki: redukcja i parity';

  @override
  String moveSentence(String layer, String direction) {
    return 'Obróć $layer $direction';
  }

  @override
  String get moveFaceR => 'prawą ścianę';

  @override
  String get moveFaceL => 'lewą ścianę';

  @override
  String get moveFaceU => 'górną ścianę';

  @override
  String get moveFaceD => 'dolną ścianę';

  @override
  String get moveFaceF => 'przednią ścianę';

  @override
  String get moveFaceB => 'tylną ścianę';

  @override
  String moveLayerInner(int depth, String face) {
    return 'warstwę $depth, licząc od ściany: $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth warstwy w głąb)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'warstwy $near–$far, licząc od ściany: $face';
  }

  @override
  String get moveLayerMiddle => 'środkową warstwę';

  @override
  String get moveDirUp => 'w górę';

  @override
  String get moveDirDown => 'w dół';

  @override
  String get moveDirLeft => 'w lewo';

  @override
  String get moveDirRight => 'w prawo';

  @override
  String get moveDirClockwise => 'zgodnie z ruchem wskazówek zegara';

  @override
  String get moveDirCounter => 'przeciwnie do ruchu wskazówek zegara';

  @override
  String get moveDirBackClockwise =>
      'zgodnie z ruchem wskazówek zegara, patrząc od tyłu';

  @override
  String get moveDirBackCounter =>
      'przeciwnie do ruchu wskazówek zegara, patrząc od tyłu';

  @override
  String get moveDirHalf => 'o pół obrotu (dwa razy)';

  @override
  String get moveRotateX => 'Przechyl całą kostkę: przód idzie do góry';

  @override
  String get moveRotateXPrime => 'Przechyl całą kostkę: przód idzie na dół';

  @override
  String get moveRotateX2 => 'Przewróć całą kostkę: przód idzie do tyłu';

  @override
  String get moveRotateY => 'Obróć całą kostkę: przód idzie w lewo';

  @override
  String get moveRotateYPrime => 'Obróć całą kostkę: przód idzie w prawo';

  @override
  String get moveRotateY2 =>
      'Obróć całą kostkę o pół obrotu: tył przechodzi do przodu';

  @override
  String get moveRotateZ =>
      'Przetocz całą kostkę zgodnie z ruchem wskazówek zegara: góra idzie w prawo';

  @override
  String get moveRotateZPrime =>
      'Przetocz całą kostkę przeciwnie do ruchu wskazówek zegara: góra idzie w lewo';

  @override
  String get moveRotateZ2 =>
      'Odwróć całą kostkę do góry nogami: góra idzie na dół';

  @override
  String get phaseReductionCenters => 'Środki';

  @override
  String get phaseReductionEdges => 'Parowanie krawędzi';

  @override
  String get phaseReductionEdgeParity => 'Parity krawędzi';

  @override
  String get phaseReductionOllParity => 'OLL parity';

  @override
  String get phaseReductionPllParity => 'PLL parity';

  @override
  String get explainReductionCenterBlock =>
      'Ruchy warstw wewnętrznych, które przenoszą kilka elementów środka na miejsce naraz.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Przenieś element środka $piece na jego ścianę 3-cyklem, który nie rusza ułożonych środków.';
  }

  @override
  String get explainReductionParityCenters =>
      'Odbuduj środki przesunięte przez ruch naprawiający parity.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Połącz elementy krawędzi $piece 3-cyklem; środki pozostają ułożone.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Ostatnich krawędzi nie da się sparować samymi 3-cyklami (parity krawędzi). Naprawia to jeden ruch warstwy wewnętrznej.';

  @override
  String get explainReductionOllParity =>
      'OLL parity: jedna krawędź jest odwrócona, co na 3×3 jest niemożliwe. Ten algorytm odwraca ją z powrotem.';

  @override
  String get explainReductionPllParity =>
      'PLL parity: dwie krawędzie są zamienione, co na 3×3 jest niemożliwe. Ten algorytm zamienia je z powrotem.';

  @override
  String get patternsTitle => 'Biblioteka wzorów';

  @override
  String get patternsHint =>
      'Stuknij wzór, aby go obejrzeć, a potem powtórz go na swojej kostce.';

  @override
  String get patternCheckerboard => 'Szachownica';

  @override
  String get patternCubeInCube => 'Kostka w kostce';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Kropki';

  @override
  String get patternCross => 'Krzyż';

  @override
  String get patternPython => 'Pyton';

  @override
  String get phasePattern => 'Ułóż wzór';

  @override
  String get explainPatternStep =>
      'Powtarzaj każdy ruch na swojej kostce. Stuknij Ułóż, aby przywrócić ją do normy.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Stoper speedcubingowy';

  @override
  String get timerHoldToStart => 'Przytrzymaj, a potem puść, aby zacząć';

  @override
  String get timerReleaseToStart => 'Puść, aby zacząć';

  @override
  String get timerTapToStop => 'Stuknij w dowolnym miejscu, aby zatrzymać';

  @override
  String get timerInspectionToggle => 'Inspekcja 15 s';

  @override
  String get timerLoadingScramble => 'Generowanie scramble\'a…';

  @override
  String get timerPb => 'Rekord';

  @override
  String get timerSolves => 'Ułożenia';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Usuń';

  @override
  String get timerHistory => 'Historia';

  @override
  String get timerNoSolves => 'Brak ułożeń. Pomieszaj kostkę i do dzieła!';

  @override
  String get timerNewPb => 'Nowy rekord osobisty!';

  @override
  String get timerClearHistory => 'Wyczyść historię';

  @override
  String get timerScrambleHint =>
      'Trzymaj biały u góry i zielony z przodu, a potem pomieszaj:';

  @override
  String get dailyTitle => 'Wyzwanie dnia';

  @override
  String dailyFor(String date) {
    return 'Wyzwanie na $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Najdłuższa seria: $count';
  }

  @override
  String get dailyDone => 'Na dziś gotowe! Wróć jutro.';

  @override
  String get dailyNotDone => 'Ułóż dzisiejszy scramble, aby utrzymać serię.';

  @override
  String get dailySolveVirtual => 'Ułóż na kostce 3D';

  @override
  String get dailyTimeIt => 'Zmierz czas na swojej kostce';

  @override
  String get dailyHint => 'Podpowiedź';

  @override
  String dailyHintText(String moves) {
    return 'Zacznij od białego krzyża: $moves';
  }

  @override
  String get dailyHintFailed => 'Podpowiedź nie jest teraz dostępna.';

  @override
  String get lessonBasics => 'Poznaj kostkę';

  @override
  String get lessonBasicsDesc => 'Elementy, ściany i nazwy ruchów.';

  @override
  String get stepBasicsPieces => 'Trzy rodzaje elementów';

  @override
  String get stepBasicsPiecesBody =>
      'Środki nigdy się nie ruszają i nadają każdej ścianie kolor. Krawędzie mają dwa kolory, rogi trzy. Ułożenie kostki to przeniesienie każdej krawędzi i każdego rogu obok pasujących środków.';

  @override
  String get stepBasicsFaces => 'Sześć liter ścian';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F i B to ściany prawa, lewa, górna, dolna, przednia i tylna. Sama litera oznacza obrót o ćwierć obrotu zgodnie z ruchem wskazówek zegara, tak jakbyś patrzył prosto na tę ścianę.';

  @override
  String get stepBasicsPrime => 'Ruchy odwrotne i podwójne';

  @override
  String get stepBasicsPrimeBody =>
      'Apostrof (R\') oznacza obrót w drugą stronę, przeciwnie do ruchu wskazówek zegara. Dwójka (U2) to pół obrotu: dwa ćwierćobroty.';

  @override
  String get stepCrossGoal => 'Cel';

  @override
  String get stepCrossGoalBody =>
      'Trzymaj żółty na górze i zielony do siebie. Najpierw zbierz cztery białe krawędzie wokół żółtego środka, białym do góry, jak płatki kwiatu. Potem każda schodzi do białego środka, a jej kolor boczny pasuje do środka obok.';

  @override
  String get stepCrossTop => 'Krawędź na górze';

  @override
  String get stepCrossTopBody =>
      'Biała krawędź na górze, białym do góry, jest gotowa do zejścia. Kręć górną warstwą, aż jej kolor boczny stanie dokładnie nad środkiem tego samego koloru, a potem obróć tę ścianę o 180°, by położyć ją na białym środku.';

  @override
  String get stepCrossMiddle => 'Krawędź w środku';

  @override
  String get stepCrossMiddleBody =>
      'Krawędź utknięta w środkowej warstwie najpierw idzie w górę: jej bok w górę, góra na bok, bok z powrotem, żeby ułożone elementy zostały. Teraz jest na górze: ustaw ją i obróć ścianę o 180°.';

  @override
  String get stepCornersInsert => 'Nad swoim miejscem';

  @override
  String get stepCornersInsertBody =>
      'Kręć górą, aż biały róg stanie dokładnie nad swoim miejscem, między dwoma środkami jego kolorów bocznych. Tu wystarczy jeden ruch górą i R U\' R\': U stawia róg nad miejscem, a R U\' R\' wsuwa go białym w dół.';

  @override
  String get stepCornersRepeat => 'Biały do góry';

  @override
  String get stepCornersRepeatBody =>
      'Trzymaj miejsce z przodu po prawej i powtarzaj R U R\' U\', aż biały będzie na dole: raz, gdy patrzy w prawo, trzy razy, gdy w górę, pięć, gdy na ciebie. Góra wygląda wtedy na pomieszaną; sama się ułoży.';

  @override
  String get stepMiddleRight => 'Krawędź w prawo';

  @override
  String get stepMiddleRightBody =>
      'Znajdź górną krawędź bez żółtego. Kręć górą, aż jej przedni kolor pasuje do środka przed tobą. Jeśli jej górny kolor pasuje do prawego środka, wyślij ją w prawo: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Krawędź w lewo';

  @override
  String get stepMiddleLeftBody =>
      'Jeśli jej górny kolor pasuje do lewego środka, użyj lustrzanego: U\' L\' U L U F U\' F\'. Biała warstwa za każdym razem wraca cała.';

  @override
  String get stepYellowCross => 'Jeden algorytm';

  @override
  String get stepYellowCrossBody =>
      'Patrz tylko na żółte krawędzie na górze. Trzymaj L z tyłu po lewej, a linię od lewej do prawej, i zrób F R U R\' U\' F\'. Linia potrzebuje go raz, L dwa razy, kropka do trzech.';

  @override
  String get stepYellowEdges => 'Dopasuj krawędzie';

  @override
  String get stepYellowEdgesBody =>
      'Kręć górą, aż dwie krawędzie pasują do swoich środków. Gdy jedna jest z tyłu, a druga po prawej, R U R\' U R U2 R\' U zamienia przednią i lewą.';

  @override
  String get stepPlaceCorners => 'Cykl raz';

  @override
  String get stepPlaceCornersBody =>
      'Róg jest na miejscu, gdy jego kolory pasują do trzech środków wokół, nawet jeśli jest obrócony. Trzymaj taki róg z przodu po prawej: U R U\' L\' U R\' U\' L przesuwa pozostałe trzy. Powtarzaj, aż wszystkie cztery będą na miejscu.';

  @override
  String get stepTwistCorners => 'Dwa rogi skręcone';

  @override
  String get stepTwistCornersBody =>
      'Z nieułożonym rogiem z przodu po prawej powtarzaj R\' D\' R D parami, aż żółty będzie na górze, potem kręć tylko górą, by przynieść następny. Dół wygląda na zepsuty aż do ostatniego rogu: nie przerywaj.';

  @override
  String get lessonCfopIntro => 'Czym jest CFOP?';

  @override
  String get lessonCfopIntroDesc => 'Cross, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Cztery etapy';

  @override
  String get stepCfopOverviewBody =>
      'Speedcuberzy układają krzyż, potem parują każdy róg pierwszej warstwy z krawędzią środkowej warstwy (F2L), orientują ostatnią warstwę (OLL) i na koniec ją permutują (PLL).';

  @override
  String get stepCfopCross => 'Zaplanuj krzyż w trzech ruchach';

  @override
  String get stepCfopCrossTwo => 'Zaplanuj krzyż w dwóch ruchach';

  @override
  String get stepCfopCrossBody =>
      'W CFOP krzyż planuje się podczas inspekcji i układa na dole w około ośmiu ruchach.';

  @override
  String get lessonF2l => 'Podstawy F2L';

  @override
  String get lessonF2lDesc => 'Sparuj róg z jego krawędzią.';

  @override
  String get stepF2lRight => 'Wstaw parę';

  @override
  String get stepF2lRightBody =>
      'Gdy róg i jego krawędź leżą obok siebie na górze, przenieś je nad ich slot i wstaw razem.';

  @override
  String get stepF2lLeft => 'Para lewą ręką';

  @override
  String get stepF2lLeftBody =>
      'Ten sam przypadek po drugiej stronie to odbicie lustrzane, U\' L\' U L. Obrót kostki (y) pozwala użyć wygodniejszej ręki.';

  @override
  String get lessonOll => 'Dwuetapowy OLL';

  @override
  String get lessonOllDesc => 'Zrób żółtą górę.';

  @override
  String get stepOllSune => 'Jeden żółty róg u góry';

  @override
  String get stepOllSuneBody =>
      'Gdy jeden żółty róg patrzy w górę z przodu po lewej, Sune (R U R\' U R U2 R\') orientuje pozostałe trzy. Większość innych przypadków wykorzystuje Sune i jego lustrzane odbicie.';

  @override
  String get lessonPll => 'Dwuetapowy PLL';

  @override
  String get lessonPllDesc => 'Dokończ kostkę.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm zamienia dwa rogi i dwie krawędzie. Użyj go do ustawienia rogów: trzymaj dwa rogi do zamiany po prawej.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Gdy rogi są gotowe, U-perm przestawia cyklicznie trzy krawędzie. Trzymaj ułożoną stronę z tyłu.';

  @override
  String get lessonTwoFirst => 'Ułóż białą stronę';

  @override
  String get lessonTwoFirstDesc => 'Ułóż jedną ścianę z pasującymi rogami.';

  @override
  String get stepTwoIntro => 'Same rogi';

  @override
  String get stepTwoIntroBody =>
      'Kostka 2×2 to tylko osiem rogów: bez krawędzi i środków. Ułóż białą warstwę na dole z pasującymi kolorami sąsiadów i skończ jedną drogą: Sune dla żółtej góry, potem T-perm albo Y-perm.';

  @override
  String get lessonTwoOll => 'Żółta góra';

  @override
  String get lessonTwoOllDesc =>
      'Odwróć kostkę i powtarzaj jeden fajny ruch, aż góra będzie cała żółta.';

  @override
  String get lessonTwoPbl => 'Zamień ostatnie rogi';

  @override
  String get lessonTwoPblDesc => 'Jeden ruch zamiany kończy całą kostkę.';

  @override
  String get stepTwoAdjacent => 'Zamiana sąsiednich';

  @override
  String get stepTwoAdjacentBody =>
      'Światła to dwie takie same górne naklejki po jednej stronie. Kręć górą, aż światła będą po lewej, wtedy dwa rogi do zamiany są po prawej, i zrób T-perm.';

  @override
  String get stepTwoDiagonal => 'Zamiana po przekątnej';

  @override
  String get stepTwoDiagonalBody =>
      'Brak świateł z każdej strony oznacza, że zamieniają się dwa rogi po przekątnej: zrób Y-perm z dowolnej strony i obróć górę, by wszystko wyrównać.';

  @override
  String get lessonBigIntro => 'Elementy dużych kostek';

  @override
  String get lessonBigIntroDesc => 'Środki, skrzydełka i warstwy wewnętrzne.';

  @override
  String get stepBigPieces => 'Brak stałych środków';

  @override
  String get stepBigPiecesBody =>
      'W 4×4 każda ściana ma cztery ruchome elementy środka, a każda krawędź to dwa skrzydełka. Żaden środek nie jest stały, więc sprawdź kolejność kolorów na rogu: biały naprzeciw żółtego, niebieski zielonego, czerwony pomarańczowego.';

  @override
  String get stepBigSlices => 'Ruchy szerokie i wewnętrzne';

  @override
  String get stepSlicesInner => 'Ruchy wewnętrzne na dwóch ścianach';

  @override
  String get stepBigSlicesBody =>
      'Rw obraca razem dwie prawe warstwy. 2R obraca tylko drugą warstwę od prawej. Te ruchy przesuwają środki i skrzydełka.';

  @override
  String get lessonBigCenters => 'Środki';

  @override
  String get lessonBigCentersDesc => 'Zbierz elementy środków.';

  @override
  String get stepBigCenterCycle => '3-cykl środków';

  @override
  String get stepBigCenterCycleBody =>
      'Ten komutator przesuwa dokładnie trzy elementy środka i nie rusza reszty, więc gotowe środki zostają gotowe. Użyj go, gdy jeden zbłąkany element nie chce dołączyć do paska.';

  @override
  String get lessonBigEdges => 'Parowanie krawędzi';

  @override
  String get lessonBigEdgesDesc => 'Połącz skrzydełka w pełne krawędzie.';

  @override
  String get lessonBigSolve => 'Ułóż 4×4 jak 3×3';

  @override
  String get lessonBigSolveDesc => 'Dokończ warstwa po warstwie, jak 3×3.';

  @override
  String get introGoalBigSolve =>
      'Ułóż zredukowaną 4×4 jak 3×3, warstwa po warstwie, tylko zewnętrznymi ruchami.';

  @override
  String get introHowBigSolve =>
      'Od teraz tylko zewnętrzne ruchy, inaczej sparowane krawędzie się rozejdą.\nBiały krzyż i rogi, środkowa warstwa, potem żółta warstwa.\nNa końcu jedna obrócona krawędź albo dwa zamienione elementy? To parzystość: naprawi ją następna lekcja.';

  @override
  String get introHoldBigSolve =>
      'Kolor pierwszej warstwy na dole, jak w 3×3; wstawiany róg z przodu po prawej.';

  @override
  String get introWhyBigSolve =>
      'Wewnętrzne ruchy znów rozdzieliłyby środki i krawędzie; zewnętrzne traktują każdy blok jak jeden element 3×3.';

  @override
  String get stepBigAsThree => 'Teraz to 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Gdy środki i krawędzie są gotowe, 4×4 zachowuje się jak duża 3×3. Tylko zewnętrzne ruchy, warstwa po warstwie: biały krzyż i rogi, środkowa warstwa, potem żółta. Kostka 4×4 nie ma stałego środka: zbudowane bloki środków 2×2 pokazują kolor każdej ściany.';

  @override
  String get stepBigEdgePair => 'Sparuj i przywróć';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' ustawia dwa pasujące skrzydełka, R U R\' F R\' F\' R wstawia niesparowaną krawędź, a Uw przywraca środki. Zawsze zamykaj warstwę, którą otworzysz.';

  @override
  String get lessonBigParity => 'Parity';

  @override
  String get lessonBigParityDesc =>
      'OLL parity i PLL parity na parzystych kostkach.';

  @override
  String get stepBigOllParity => 'OLL parity';

  @override
  String get stepBigOllParityBody =>
      'Pojedyncza odwrócona krawędź nie zdarza się w 3×3: to OLL parity, nie błąd. Trzymaj ją z przodu górnej warstwy i zrób długi algorytm. Zamienia on też lewą i prawą górną krawędź oraz dwa rogi; ostatnie kroki 3×3 to naprawią.';

  @override
  String get stepBigPllParity => 'PLL parity';

  @override
  String get stepBigPllParityBody =>
      'Na samym końcu dwie krawędzie są zamienione i żaden algorytm 3×3 nie pasuje? To PLL parity. Trzymaj je z przodu i z tyłu górnej warstwy: 2R2 U2 2R2 Uw2 2R2 2U2 je zamienia.';

  @override
  String get introGoalHeading => 'Jaki jest cel?';

  @override
  String get introHowHeading => 'Jak to zrobić?';

  @override
  String get introHoldHeading => 'Jak trzymać';

  @override
  String get introWhyHeading => 'Dlaczego to działa';

  @override
  String get introStart => 'Rozumiem, zaczynam krok po kroku';

  @override
  String get introDontShowAgain => 'Nie pokazuj więcej automatycznie';

  @override
  String get introShowGoal => 'Pokaż cel';

  @override
  String get introStateStart => 'Start';

  @override
  String get introStateGoal => 'Cel';

  @override
  String get introPlayMorph => 'Odtwórz od startu do celu';

  @override
  String get introGoalBasics =>
      'Naucz się czytać kostkę: jej elementy, sześć ścian i to, jak litery ruchów je obracają.';

  @override
  String get introGoalCross =>
      'Ułóż na dole biały krzyż, w którym każda biała krawędź pasuje też do środka obok.';

  @override
  String get introGoalCorners =>
      'Wstaw cztery białe rogi, by skończyć całą pierwszą warstwę: biała ściana i pasujące kolory boczne.';

  @override
  String get introGoalMiddle =>
      'Wstaw cztery krawędzie środkowej warstwy, aby pierwsze dwie warstwy były ułożone.';

  @override
  String get introGoalYellowCross =>
      'Ułóż żółty plus na górze; boczne kolory nie muszą jeszcze pasować.';

  @override
  String get introGoalYellowEdges =>
      'Wyrównaj każdą krawędź żółtego krzyża ze środkiem po jej stronie.';

  @override
  String get introGoalYellowCorners =>
      'Przenieś każdy żółty róg na jego miejsce, nawet jeśli jest jeszcze skręcony.';

  @override
  String get introGoalTwistCorners =>
      'Skręć żółte rogi we właściwą stronę, aby cała kostka była ułożona.';

  @override
  String get introGoalCfopIntro =>
      'Poznaj plan speedcuberów: krzyż, pierwsze dwie warstwy, a potem ostatnia warstwa w dwóch spojrzeniach.';

  @override
  String get introGoalF2l =>
      'Wstaw każdy biały róg razem z jego krawędzią środkową, kończąc dwie warstwy naraz.';

  @override
  String get introGoalOll =>
      'Zrób całą górną ścianę żółtą jednym lub dwoma algorytmami.';

  @override
  String get introGoalPll =>
      'Przenieś elementy ostatniej warstwy na ich miejsca, aby dokończyć kostkę.';

  @override
  String get introGoalTwoFirst => 'Ułóż jedną pełną białą warstwę na 2×2.';

  @override
  String get introGoalTwoOll => 'Zrób górną ścianę 2×2 całą żółtą.';

  @override
  String get introGoalTwoPbl =>
      'Ustaw ostatnie rogi jedną T-perm albo Y-perm i wyrównaj górną warstwę, by ułożyć 2×2.';

  @override
  String get introGoalBigIntro =>
      'Poznaj 4×4: środki, pary krawędzi i rogi oraz ruchy, które je obracają.';

  @override
  String get introGoalBigCenters =>
      'Zbierz elementy środka każdej ściany w jeden jednolity blok koloru.';

  @override
  String get introGoalBigEdges =>
      'Sparuj pasujące elementy krawędzi, aby każda krawędź wyglądała jak pojedyncza krawędź 3×3.';

  @override
  String get introGoalBigParity =>
      'Napraw dwa przypadki 4×4, których 3×3 nigdy nie ma: jedną odwróconą krawędź (OLL parity) albo dwie zamienione krawędzie (PLL parity).';

  @override
  String get introHowBasics =>
      'Środki nigdy się nie ruszają, więc pokazują kolor każdej ściany.\nKażda litera obraca jedną ścianę o ćwierć obrotu zgodnie z ruchem wskazówek zegara.\nApostrof (\') obraca ją z powrotem; 2 obraca ją dwa razy.';

  @override
  String get introHoldBasics =>
      'Jak chcesz: środki się nie ruszają, więc kolory zawsze mówią, która ściana jest która.';

  @override
  String get introWhyBasics =>
      'Każdy algorytm to po prostu rząd tych liter, więc czytanie ich to pierwsza umiejętność.';

  @override
  String get introHowCross =>
      'Wynieś każdą białą krawędź na górę, białym do góry, wokół żółtego środka, jak płatki kwiatu.\nKręć górną warstwą, aż kolor boczny krawędzi stanie nad pasującym środkiem.\nObróć tę ścianę o 180°, by sprowadzić ją w dół; tak ze wszystkimi czterema.';

  @override
  String get introHoldCross =>
      'Żółty środek na górze, biały na dole przez cały krok. By ustawić krawędź, kręć górną warstwą, nie kostką.';

  @override
  String get introWhyCross =>
      'Gdy biały patrzy w górę, dwa obroty przedniej ściany kładą krawędź na białym środku, białym w dół i z pasującym bokiem.';

  @override
  String get introHowCorners =>
      'Kręć górą, aż biały róg stanie nad pustym miejscem z przodu po prawej.\nPowtarzaj R U R\' U\': raz, gdy biały patrzy w prawo, trzy razy, gdy w górę, pięć, gdy na ciebie.\nTo samo zrób z pozostałymi trzema rogami.';

  @override
  String get introHoldCorners =>
      'Biały na dole, żółty na górze. Róg z przodu po prawej, dokładnie nad swoim miejscem.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' podnosi miejsce i je odkłada: każda runda trochę obraca róg, aż biały będzie na dole, a krzyż nigdy się nie psuje.';

  @override
  String get introHowMiddle =>
      'Znajdź górną krawędź bez żółtego i dopasuj jej przedni kolor do środka pod nią.\nJej górny kolor mówi, dokąd idzie: w prawo czy w lewo.\nWstaw ją algorytmem z 8 ruchów; biała warstwa za każdym razem wraca.';

  @override
  String get introHoldMiddle =>
      'Biały na dole, żółty na górze. Krawędź z przodu, jej przedni kolor pasuje do środka pod nią.';

  @override
  String get introWhyMiddle =>
      'Algorytm odsuwa miejsce, wsuwa krawędź i przywraca białą warstwę. Krawędź z żółtym należy na górę, nigdy do środka.';

  @override
  String get introHowYellowCross =>
      'Patrz tylko na żółte krawędzie na górze: kropka, L albo linia.\nTrzymaj L z tyłu po lewej, a linię od lewej do prawej, i zrób F R U R\' U\' F\'.\nLinia potrzebuje go raz, L dwa razy, kropka do trzech.';

  @override
  String get introHoldYellowCross =>
      'Biały na dole, żółty na górze. L z tyłu po lewej, linia od lewej do prawej; kropka dowolnie.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' odwraca po dwie górne krawędzie, nie ruszając dwóch pierwszych warstw.';

  @override
  String get introHowYellowEdges =>
      'Kręć górą, aż dwie krawędzie pasują do swoich środków.\nTrzymaj je z tyłu i po prawej i zrób R U R\' U R U2 R\' U.\nJeśli pasujące krawędzie są naprzeciw siebie, najpierw zrób to raz z dowolnej strony.';

  @override
  String get introHoldYellowEdges =>
      'Żółty na górze. Jedna pasująca krawędź z tyłu, druga po prawej.';

  @override
  String get introWhyYellowEdges =>
      'Ten algorytm rusza tylko górne elementy, więc dwie pierwsze warstwy zawsze wracają.';

  @override
  String get introHowYellowCorners =>
      'Róg jest na miejscu, gdy jego kolory pasują do trzech środków wokół, nawet jeśli jest obrócony.\nTrzymaj taki róg z przodu po prawej.\nU R U\' L\' U R\' U\' L zamienia pozostałe trzy w kółko; powtarzaj, aż wszystkie pasują.';

  @override
  String get introHoldYellowCorners =>
      'Żółty na górze. Róg, który już jest na miejscu, z przodu po prawej; jeśli nie ma, dowolny.';

  @override
  String get introWhyYellowCorners =>
      'Zamienia trzy rogi w kółko, a róg z przodu po prawej zostawia, więc każde powtórzenie ustawia więcej rogów.';

  @override
  String get introHowTwistCorners =>
      'Trzymaj nieułożony róg z przodu po prawej.\nPowtarzaj R\' D\' R D parami, aż jego żółty będzie u góry.\nDo następnego kręć tylko górą; dół wróci z ostatnim rogiem.';

  @override
  String get introHoldTwistCorners =>
      'Żółty na górze, obracany róg z przodu po prawej. Między rogami kręć tylko górą, nigdy całą kostką.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D obraca róg i miesza dół, ale dół wraca, gdy wszystkie rogi są obrócone. Przerwanie w połowie zostawia go zepsutym.';

  @override
  String get introHowCfopIntro =>
      'Cross: cztery krawędzie zaplanowane podczas inspekcji.\nF2L: każdy róg wchodzi razem ze swoją krawędzią.\nOLL robi żółtą górę, a potem PLL przenosi elementy na miejsca.';

  @override
  String get introHoldCfopIntro =>
      'Speedcuberzy układają krzyż na dole, żeby widzieć kolejne elementy już podczas kręcenia.';

  @override
  String get introWhyCfopIntro =>
      'Róg z krawędzią naraz to dużo mniej ruchów, a rozpoznawanie przypadków zastępuje próby i błędy.';

  @override
  String get introHowF2l =>
      'Znajdź w górnej warstwie róg i pasującą do niego krawędź.\nSparuj je nad ich slotem.\nWstaw parę trzema lub czterema ruchami.';

  @override
  String get introHoldF2l =>
      'Krzyż na dole. Miejsce pary z przodu po prawej, w lustrzanym przypadku z przodu po lewej.';

  @override
  String get introWhyF2l =>
      'Sparowany róg z krawędzią wchodzą razem, więc dwie warstwy rosną jednocześnie zamiast element po elemencie.';

  @override
  String get introHowOll =>
      'Najpierw żółty krzyż algorytmem F R U R\' U\' F\'.\nPotem zorientuj rogi, na przykład algorytmem Sune.\nRozpoznaj przypadek po widocznym żółtym kolorze.';

  @override
  String get introHoldOll =>
      'Żółty na górze. Przy Sune jedyny róg z żółtym do góry trzymaj z przodu po lewej.';

  @override
  String get introWhyOll =>
      'Podział ostatniej warstwy na orientację, a potem permutację, utrzymuje mało algorytmów.';

  @override
  String get introHowPll =>
      'Góra jest już cała żółta.\nT-perm zamienia rogi; U-perm przestawia cyklicznie trzy krawędzie.\nOdczytaj boczne kolory, aby wybrać algorytm.';

  @override
  String get introHoldPll =>
      'Żółty na górze. T-perm: światła po lewej. U-perm: gotowa strona z tyłu.';

  @override
  String get introWhyPll =>
      'Gdy góra jest cała żółta, złe są tylko miejsca elementów, a kilka zamian kończy kostkę.';

  @override
  String get introHowTwoFirst =>
      'Wybierz biały róg jako kotwicę, białym w dół.\nKażdy kolejny róg przenieś nad jego miejsce z przodu po prawej.\nPowtarzaj R U R\' U\', aż wskoczy z pasującymi kolorami bocznymi.';

  @override
  String get introHoldTwoFirst =>
      'Biały na dole. Puste miejsce z przodu po prawej, jego róg tuż nad nim w górnej warstwie.';

  @override
  String get introWhyTwoFirst =>
      '2×2 nie ma środków: pierwszy ustawiony róg wyznacza kolory sąsiadów, więc liczą się kolory boczne, nie tylko biały.';

  @override
  String get introHowTwoOll =>
      'Policz rogi z żółtym do góry.\nGdy jest jeden, trzymaj go z przodu po lewej i zrób Sune: R U R\' U R U2 R\'.\nPolicz znowu i powtórz; najwyżej trzy Sune.';

  @override
  String get introHoldTwoOll =>
      'Biały na dole, żółty na górze. Przed każdym Sune róg z żółtym do góry z przodu po lewej.';

  @override
  String get introWhyTwoOll =>
      'Sune obraca górne rogi, nie psując białej warstwy; ponowne liczenie mówi, jak trzymać dalej.';

  @override
  String get introHowTwoPbl =>
      'Szukaj świateł: dwóch takich samych górnych naklejek po jednej stronie.\nŚwiatła z jednej strony: ustaw je po lewej i zrób T-perm.\nBrak świateł: zrób Y-perm z dowolnej strony i wyrównaj górę.';

  @override
  String get introHoldTwoPbl =>
      'Biały na dole, żółty na górze. T-perm: światła po lewej. Y-perm: dowolna strona do ciebie.';

  @override
  String get introWhyTwoPbl =>
      'Gdy góra jest żółta, złe są tylko miejsca rogów: T-perm zamienia dwa sąsiednie, Y-perm dwa po przekątnej.';

  @override
  String get introHowBigIntro =>
      'Żaden środek nie jest stały: cztery elementy środka tworzą kolor każdej ściany.\nRuchy szerokie, jak Rw, obracają dwie warstwy naraz.\nRuchy wewnętrzne, jak 2R, obracają tylko jedną wewnętrzną warstwę.';

  @override
  String get introHoldBigIntro =>
      'Na początku jak chcesz: w 4×4 żaden środek nie jest stały, więc sam wybierasz, gdzie jest który kolor.';

  @override
  String get introWhyBigIntro =>
      'Redukcja łączy środki i elementy krawędzi, by dużą kostkę ułożyć jak 3×3.';

  @override
  String get introHowBigCenters =>
      'Najpierw sprawdź kolejność kolorów na rogu.\nUłóż dwa przeciwległe środki, potem pozostałe cztery.\nWewnętrzne warstwy przesuwają elementy środka; zawsze cofaj otwartą warstwę.';

  @override
  String get introHoldBigCenters =>
      'Układana ściana z przodu, gotowe środki po lewej i prawej, z dala od pracy.';

  @override
  String get introWhyBigCenters =>
      'Warstwa przesuwa środki, a jej cofnięcie przywraca gotowe, więc zmienia się tylko wybrany element.';

  @override
  String get introHowBigEdges =>
      'Znajdź dwa skrzydełka o tych samych dwóch kolorach.\nUstaw je z przodu i połącz ruchem Uw\'.\nWstaw niesparowaną krawędź, a Uw przywróci środki.';

  @override
  String get introHoldBigEdges =>
      'Parowana krawędź w przednich warstwach; gotowe krawędzie odłożone na górze i na dole.';

  @override
  String get introWhyBigEdges =>
      'Uw\' odsuwa środki, by dwa skrzydełka się spotkały; Uw je przywraca i twoja praca zostaje.';

  @override
  String get introHowBigParity =>
      'Układaj 4×4 jak 3×3, aż utkniesz.\nJedna odwrócona krawędź: długi algorytm OLL parity.\nDwie zamienione krawędzie: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'Ostatnia warstwa na górze. OLL parity: odwrócona krawędź z przodu. PLL parity: zamienione krawędzie z przodu i z tyłu.';

  @override
  String get introWhyBigParity =>
      'Skrzydełka mogą trafić w stany niedostępne dla 3×3; te algorytmy kręcą wewnętrznymi warstwami, by cofnąć dokładnie to.';

  @override
  String get dirFaceR => 'Prawa strona';

  @override
  String get dirFaceL => 'Lewa strona';

  @override
  String get dirFaceU => 'Górny rząd';

  @override
  String get dirFaceD => 'Dolny rząd';

  @override
  String get dirFaceF => 'Przednia ściana';

  @override
  String get dirFaceB => 'Tylna ściana';

  @override
  String get dirMiddle => 'Środkowa warstwa';

  @override
  String get dirWholeCube => 'Cała kostka';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, warstwa $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, $depth warstwy w głąb';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, warstwy $near–$far';
  }

  @override
  String get dirUp => 'W górę';

  @override
  String get dirDown => 'W dół';

  @override
  String get dirLeft => 'W lewo';

  @override
  String get dirRight => 'W prawo';

  @override
  String get dirClockwise => 'Zgodnie z ruchem wskazówek zegara';

  @override
  String get dirCounter => 'Przeciwnie do ruchu wskazówek zegara';

  @override
  String get dirBackClockwise =>
      'Zgodnie z ruchem wskazówek zegara, patrząc od tyłu';

  @override
  String get dirBackCounter =>
      'Przeciwnie do ruchu wskazówek zegara, patrząc od tyłu';

  @override
  String get dirHalf => 'Podwójny obrót (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Scramble krok po kroku';

  @override
  String get dailyScrambleGuide => 'Przewodnik 3D po scramble\'u';

  @override
  String get dailyShowMoves => 'Pokaż ruchy w notacji';

  @override
  String get dailyHideMoves => 'Ukryj ruchy w notacji';

  @override
  String get dailyScrambleGuideTitle => 'Przewodnik po scramble\'u';

  @override
  String get phaseDailyScramble => 'Pomieszaj dzisiejszą kostkę';

  @override
  String get explainDailyScramble =>
      'Zacznij od ułożonej kostki, białym do góry i zielonym do przodu, i powtarzaj każdy ruch na prawdziwej kostce.';

  @override
  String get stageCenters => 'Ułóż bloki środków';

  @override
  String get stageEdges => 'Sparuj krawędzie zewnętrzne i wewnętrzne';

  @override
  String get stageParity => 'Naprawa parity';

  @override
  String get stageCrown1 => 'Pierwsza warstwa (biała)';

  @override
  String get stageCrown2 => 'Druga warstwa';

  @override
  String get stageCrown3 => 'Trzecia warstwa (żółta)';

  @override
  String get stageOrient => 'Orientacja elementów';

  @override
  String get stageFinish => 'Dokończ kostkę';

  @override
  String get stageAsThree => 'Ułóż jak 3×3';

  @override
  String get stageTwoByTwo => 'Ułóż 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Etap $number z $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Wszystkie etapy ukończone. Brawo!';

  @override
  String get trackFiveByFive => '5×5 Professor\'s Cube';

  @override
  String get trackSixBySix => 'Kostka 6×6';

  @override
  String get lessonFiveIntro => 'Poznaj 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Stałe środki, belki środków, krawędzie środkowe i skrzydełka.';

  @override
  String get introGoalFiveIntro =>
      'Poznaj 5×5: stałe środki, belki środków, krawędzie środkowe i skrzydełka.';

  @override
  String get introHowFiveIntro =>
      'Sam środek każdej ściany nigdy się nie rusza.\nKażda krawędź to element środkowy i dwa skrzydełka.\nWarstwy wewnętrzne przesuwają elementy bez ruszania zewnętrza.';

  @override
  String get introHoldFiveIntro =>
      'Jak chcesz: w 5×5 środek każdej ściany nigdy się nie rusza, więc pokazuje jej kolor.';

  @override
  String get introWhyFiveIntro =>
      'Nieruchome środki wyznaczają schemat kolorów, więc środków nie da się ułożyć w złej kolejności.';

  @override
  String get lessonFiveCenters => 'Środki 5×5';

  @override
  String get lessonFiveCentersDesc => 'Ułóż każdy środek z belek po trzy.';

  @override
  String get introGoalFiveCenters =>
      'Ułóż na każdej ścianie blok środków 3×3 w jednym kolorze.';

  @override
  String get introHowFiveCenters =>
      'Zacznij od nieruchomego środka: on wyznacza kolor.\nUkładaj paski po trzy i wsuwaj je wewnętrzną warstwą.\nRuch, który wprowadza pasek, przywraca też gotowy środek.';

  @override
  String get introHoldFiveCenters =>
      'Układany środek z przodu albo na górze; gotowe środki na dole, po lewej lub po prawej.';

  @override
  String get introWhyFiveCenters =>
      'Warstwa w środek, góra, warstwa z powrotem: warstwa, która wprowadza pasek, przywraca też gotowe środki.';

  @override
  String get lessonFiveEdges => 'Krawędzie 5×5';

  @override
  String get lessonFiveEdgesDesc =>
      'Połącz dwa skrzydełka z krawędzią środkową.';

  @override
  String get introGoalFiveEdges =>
      'Połącz każdą krawędź środkową z jej dwoma skrzydełkami, aby wszystkie 12 krawędzi wyglądało jak pojedyncze elementy.';

  @override
  String get introHowFiveEdges =>
      'Dopasuj z przodu każde skrzydełko do jego środkowej krawędzi.\nWarstwa wewnętrzna w dół, wstaw nieułożoną krawędź, warstwa z powrotem.\nOstatnie krawędzie: warstwa, odwrócenie, warstwa.';

  @override
  String get introHoldFiveEdges =>
      'Układana krawędź z przodu; gotowe krawędzie schowane w górnej i dolnej warstwie.';

  @override
  String get introWhyFiveEdges =>
      'Otwarcie i zamknięcie wewnętrznej warstwy łączy skrzydełka, a środki i odłożone krawędzie wracają.';

  @override
  String get lessonFiveSolve => 'Ułóż 5×5 jak 3×3';

  @override
  String get lessonFiveSolveDesc => 'Dokończ warstwa po warstwie, jak 3×3.';

  @override
  String get introGoalFiveSolve =>
      'Ułóż zredukowaną 5×5 jak 3×3, warstwa po warstwie, tylko ruchami zewnętrznymi.';

  @override
  String get introHowFiveSolve =>
      'Od teraz tylko ruchy zewnętrzne, inaczej sparowane krawędzie się rozpadną.\nBiały krzyż i rogi, środkowa warstwa, potem żółta.\nNieruchome środki pokazują kolor każdej ściany.';

  @override
  String get introHoldFiveSolve =>
      'Kolor pierwszej warstwy na dole, jak w 3×3; wstawiany róg z przodu po prawej.';

  @override
  String get introWhyFiveSolve =>
      'Ruchy wewnętrzne znów rozdzieliłyby środki i krawędzie; zewnętrzne traktują każdy blok jak element 3×3.';

  @override
  String get lessonFiveParity => 'Parity krawędzi 5×5';

  @override
  String get lessonFiveParityDesc =>
      'Napraw krawędź z zamienionymi skrzydełkami.';

  @override
  String get introGoalFiveParity =>
      'Napraw jedyną krawędź z zamienionymi dwoma zewnętrznymi skrzydełkami: to jedyne parity na 5×5.';

  @override
  String get introHowFiveParity =>
      'Wygląda jak ostatnia krawędź, która wydaje się odwrócona.\nZrób raz długą poprawkę wewnętrznymi warstwami.\nNa 5×5 nie ma PLL parity.';

  @override
  String get introHoldFiveParity =>
      'Ostatnia warstwa na górze, krawędź z zamienionymi skrzydełkami z przodu górnej warstwy.';

  @override
  String get introWhyFiveParity =>
      'W 5×5 zamienić się mogą tylko dwa zewnętrzne skrzydełka jednej krawędzi, więc wystarczy jeden algorytm.';

  @override
  String get lessonSixIntro => 'Poznaj 6×6';

  @override
  String get lessonSixIntroDesc =>
      'Brak stałych środków i cztery elementy w każdej krawędzi.';

  @override
  String get introGoalSixIntro =>
      'Poznaj 6×6: szesnaście elementów środka na ścianę i cztery elementy na krawędź.';

  @override
  String get introHowSixIntro =>
      'Żaden środek nie jest stały: kolory wybierasz podczas układania.\nKażda krawędź ma skrzydełka zewnętrzne i wewnętrzne.\nRuchy szerokie mogą przesuwać do trzech warstw.';

  @override
  String get introHoldSixIntro =>
      'Na początku jak chcesz: jak 4×4, kostka 6×6 nie ma stałego środka.';

  @override
  String get introWhySixIntro =>
      'Jeśli układasz 4×4 i 5×5, to 6×6 jest tą samą redukcją z większymi blokami.';

  @override
  String get lessonSixCenters => 'Środki 6×6';

  @override
  String get lessonSixCentersDesc => 'Ułóż środki 4×4 z belek po cztery.';

  @override
  String get introGoalSixCenters =>
      'Ułóż na każdej ścianie blok środków 4×4 w jednolitym kolorze.';

  @override
  String get introHowSixCenters =>
      'Najpierw sprawdź kolejność kolorów na rogu: żaden środek nie jest stały.\nUkładaj paski po cztery i łącz je.\nW dwóch ostatnich środkach przesuwaj pojedyncze elementy: warstwa, góra, cofnij.';

  @override
  String get introHoldSixCenters =>
      'Układana ściana z przodu, gotowe środki po lewej, po prawej albo na dole.';

  @override
  String get introWhySixCenters =>
      'Paski łączą się wewnętrznymi warstwami, a każda jest cofana, więc gotowe środki zostają całe.';

  @override
  String get lessonSixEdges => 'Krawędzie 6×6';

  @override
  String get lessonSixEdgesDesc => 'Zbierz cztery elementy każdej krawędzi.';

  @override
  String get introGoalSixEdges =>
      'Zbierz cztery elementy każdej krawędzi, aby 6×6 miała 12 czystych krawędzi.';

  @override
  String get introHowSixEdges =>
      'Ustaw z przodu zewnętrzne i wewnętrzne skrzydełka jednej krawędzi.\nGłęboka szeroka warstwa wprowadza i wyprowadza krawędź.\nNigdy nie psuj gotowej krawędzi, by uwolnić element.';

  @override
  String get introHoldSixEdges =>
      'Układana krawędź z przodu; gotowe krawędzie odłożone na górze i na dole.';

  @override
  String get introWhySixEdges =>
      'Głęboki szeroki ruch odsuwa środki, by skrzydełka się spotkały, a potem je przywraca.';

  @override
  String get lessonSixSolve => 'Ułóż 6×6 jak 3×3';

  @override
  String get lessonSixSolveDesc => 'Dokończ warstwa po warstwie, jak 3×3.';

  @override
  String get introGoalSixSolve =>
      'Ułóż zredukowaną 6×6 jak 3×3, warstwa po warstwie, tylko ruchami zewnętrznymi.';

  @override
  String get introHowSixSolve =>
      'Od teraz tylko ruchy zewnętrzne: warstwa wewnętrzna rozbiłaby środek albo krawędź.\nUłożone środki pokazują kolor każdej ściany.\nBiały krzyż i rogi, środkowa warstwa, potem żółta.';

  @override
  String get introHoldSixSolve =>
      'Kolor pierwszej warstwy na dole, jak w 3×3; wstawiany róg z przodu po prawej.';

  @override
  String get introWhySixSolve =>
      'Ruchy zewnętrzne przesuwają każdy środek 4×4 i każdą krawędź jak jeden element, tak jak w 3×3.';

  @override
  String get lessonSixParity => 'Parity 6×6';

  @override
  String get lessonSixParityDesc =>
      'Jedna odwrócona krawędź lub dwie zamienione krawędzie.';

  @override
  String get introGoalSixParity =>
      'Napraw dwa przypadki 6×6, których 3×3 nigdy nie ma: jedną odwróconą krawędź lub dwie zamienione krawędzie.';

  @override
  String get introHowSixParity =>
      'Układaj jak 3×3, aż utkniesz.\nJedna odwrócona krawędź: długa poprawka z 3Rw.\nDwie zamienione krawędzie: krótka poprawka podwójnymi ruchami wewnętrznymi.';

  @override
  String get introHoldSixParity =>
      'Ostatnia warstwa na górze. Odwrócona krawędź z przodu; dwie zamienione z przodu i z tyłu.';

  @override
  String get introWhySixParity =>
      'Jak 4×4, kostka 6×6 może skończyć z jedną odwróconą albo dwiema zamienionymi krawędziami; algorytmy wewnętrznych warstw to naprawiają i zostawiają resztę.';

  @override
  String get stepFivePieces => 'Elementy 5×5';

  @override
  String get stepFivePiecesBody =>
      'Środkowy element każdej ściany nigdy się nie rusza, więc schemat kolorów nie może wyjść źle. Wokół niego jest osiem elementów środka: środki narożne i krawędziowe nigdy nie zamieniają się typami. Każda krawędź to element środkowy z dwoma skrzydełkami.';

  @override
  String get stepFiveSlices => 'Trzy rodzaje ruchów';

  @override
  String get stepFiveSlicesBody =>
      'Ruchy zewnętrzne obracają jedną ścianę. Ruchy szerokie obracają ścianę razem z warstwą za nią. Ruchy wewnętrzne obracają tylko warstwę w środku: tak elementy zmieniają miejsce bez ruszania zewnętrza.';

  @override
  String get stepFiveCenterBar => 'Belki środków';

  @override
  String get stepFiveCenterBarBody =>
      'Ułóż rząd trzech pasujących elementów środka, wsuń go wewnętrzną warstwą, obróć górę i cofnij warstwę: ruch, który wprowadza pasek, przywraca też gotowy środek. Trzy paski to cały środek.';

  @override
  String get stepFiveCenterSwap => 'Zamiana bez psucia';

  @override
  String get stepFiveCenterSwapBody =>
      'Aby przenieść pojedynczy element środka: obróć warstwę wewnętrzną, obróć górę, cofnij warstwę, obróć górę z powrotem. Ułożone środki za każdym razem wracają.';

  @override
  String get stepFiveEdgePair => 'Sparuj skrzydełka z krawędzią środkową';

  @override
  String get stepFiveEdgePairBody =>
      'Ustaw z przodu skrzydełko obok jego środkowej krawędzi, opuść wewnętrzną warstwę, wstaw nieułożoną krawędź krótkim triggerem i podnieś warstwę z powrotem.';

  @override
  String get stepFiveEdgeLast => 'Ostatnie krawędzie';

  @override
  String get stepFiveEdgeLastBody =>
      'Gdy nie zostaje żadna wolna krawędź do wstawienia, użyj schematu warstwa, odwrócenie, warstwa: szeroki ruch, krótki trigger i szeroki ruch z powrotem parują ostatnie krawędzie bez psucia gotowych.';

  @override
  String get stepFiveAsThree => 'Teraz to 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Z gotowymi środkami i krawędziami 5×5 zachowuje się jak duża 3×3. Tylko ruchy zewnętrzne, warstwa po warstwie: biały krzyż i rogi, środkowa warstwa, potem żółta. 5×5 nie ma PLL parity.';

  @override
  String get stepFiveEdgeParity => 'Zamień skrzydełka ostatniej krawędzi';

  @override
  String get stepFiveEdgeParityBack => 'Zepsuta krawędź z tyłu';

  @override
  String get stepFiveEdgeParityBody =>
      'Czasem ostatnia krawędź ma zamienione dwa zewnętrzne skrzydełka i wygląda na odwróconą: to jedyne parity 5×5. Trzymaj ją z przodu górnej warstwy i raz zrób algorytm wewnętrznych warstw; reszta wraca na miejsce.';

  @override
  String get stepSixPieces => 'Elementy 6×6';

  @override
  String get stepSixPiecesBody =>
      'Jak 4×4, kostka 6×6 nie ma stałego środka: szesnaście elementów tworzy kolor każdej ściany, więc najpierw sprawdź kolejność kolorów na rogu. Każda krawędź ma cztery skrzydełka: dwa zewnętrzne i dwa wewnętrzne.';

  @override
  String get stepSixSlices => 'Obracanie głębszych warstw';

  @override
  String get stepSixSlicesBody =>
      'Ruchy szerokie mogą obracać dwie lub trzy warstwy od ściany. Warstwy wewnętrzne na drugim lub trzecim poziomie to narzędzia do środków i krawędzi.';

  @override
  String get stepSixCenterBar => 'Belki po cztery';

  @override
  String get stepSixCenterBarBody =>
      'Układaj rzędy czterech pasujących elementów środka i łącz je ruchami wewnętrznych warstw, cofając każdą warstwę, aż ściana będzie jednolitym blokiem 4×4.';

  @override
  String get stepSixCenterSwap => 'Przenoś po jednym elemencie';

  @override
  String get stepSixCenterSwapBody =>
      'Trzecia warstwa, góra, cofnij, góra z powrotem: jeden element środka się przesuwa, a gotowe środki wracają. Użyj tego przy dwóch ostatnich środkach, gdy żaden pasek nie pasuje.';

  @override
  String get stepSixEdgePair => 'Cztery elementy, jedna krawędź';

  @override
  String get stepSixEdgePairBody =>
      'Zbierz z przodu cztery skrzydełka krawędzi głęboką szeroką warstwą, wstaw nieułożoną krawędź krótkim triggerem i obróć szeroką warstwę z powrotem.';

  @override
  String get stepSixEdgeLast => 'Ostatnie krawędzie';

  @override
  String get stepSixEdgeLastBody =>
      'Paruj ostatnie krawędzie krótkim triggerem między głębokim szerokim ruchem a jego cofnięciem, żeby gotowe krawędzie zostały sparowane. Nigdy nie psuj gotowej krawędzi, by uwolnić element.';

  @override
  String get stepSixAsThree => 'Teraz to 3×3';

  @override
  String get stepSixAsThreeBody =>
      'Ze środkami 4×4 i sparowanymi krawędziami ułóż 6×6 jak 3×3, warstwa po warstwie, tylko ruchami zewnętrznymi. Jedna odwrócona albo dwie zamienione krawędzie na końcu to parity, nie błąd.';

  @override
  String get stepSixOllParity => 'Jedna odwrócona krawędź';

  @override
  String get stepSixOllParityBody =>
      'Pojedyncza krawędź, która wygląda na odwróconą w ostatniej warstwie, to parity. Trzymaj ją z przodu górnej warstwy i zrób długą poprawkę: odwraca wszystkie cztery skrzydełka, zamienia też lewą i prawą górną krawędź i nie rusza dwóch pierwszych warstw.';

  @override
  String get stepSixPllParity => 'Dwie zamienione krawędzie';

  @override
  String get stepSixPllParityBody =>
      'Jeśli na samym końcu dwie krawędzie wyglądają na zamienione, trzymaj je z przodu i z tyłu górnej warstwy i zrób krótką poprawkę podwójnymi ruchami wewnętrznymi: cztery skrzydełka obu krawędzi zamieniają się miejscami.';

  @override
  String get stepSixWingRule => 'Cztery skrzydełka czy dwa?';

  @override
  String get stepSixWingRuleBody =>
      'Krawędź 6×6 składa się z 4 skrzydełek. Zanim poprawisz krawędź, która wygląda na odwróconą, przyjrzyj się: jeśli odwrócone są wszystkie 4 skrzydełka, użyj zwykłego OLL parity na 3 warstwy; jeśli odwrócone są tylko 2 wewnętrzne skrzydełka, użyj parity wewnętrznych skrzydełek. Kostka pokazuje przypadek wewnętrznych skrzydełek.';

  @override
  String get stepSixInnerWingParity => 'Dwa wewnętrzne skrzydełka odwrócone';

  @override
  String get stepSixInnerWingParityBody =>
      'Tu zewnętrzne skrzydełka przedniej górnej krawędzi są dobre, a odwrócone są tylko 2 wewnętrzne. Trzymaj tę krawędź z przodu górnej warstwy i kręć tylko trzecimi warstwami (3R, 3L): wewnętrzne skrzydełka wracają na miejsce, a reszta kostki zostaje ułożona.';

  @override
  String get stageTwoFirstLayer => 'Ułóż dolną warstwę';

  @override
  String get stageTwoTopColor => 'Zrób górę w jednym kolorze';

  @override
  String get stageTwoFinish => 'Dokończ rogi';

  @override
  String get explainTwoFirstLayer =>
      'Dokończ dolną warstwę: jej cztery rogi pasują do siebie i do kolorów bocznych.';

  @override
  String get explainTwoTopColor =>
      'Obracaj górę, aż wszystkie cztery górne naklejki będą w tym samym kolorze, zachowując dolną warstwę.';

  @override
  String get explainTwoFinish =>
      'Przenieś ostatnie rogi na miejsca, aby dokończyć kostkę.';

  @override
  String get tabSolve => 'Układaj';

  @override
  String get tabScan => 'Skanuj';

  @override
  String get tabAcademy => 'Akademia';

  @override
  String get tabTrain => 'Trening';

  @override
  String get openCubeSolver => 'Otwórz kostkę 3D i solver';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Trening';

  @override
  String get trainSubtitle => 'Szlifuj umiejętności każdego dnia.';

  @override
  String get settings => 'Ustawienia';

  @override
  String get settingsSoundHaptics => 'Dźwięk i wibracje';

  @override
  String get settingsSoundHapticsDesc =>
      'Kliknięcia i wibracje przy obracaniu kostki.';

  @override
  String get settingsAnimationSpeed => 'Domyślna prędkość animacji';

  @override
  String get settingsAnimationSpeedDesc =>
      'Jak szybko kostka się obraca podczas odtwarzania ruchów.';

  @override
  String get settingsResetProgress => 'Resetuj postępy';

  @override
  String get settingsResetProgressDesc =>
      'Usuń ukończone lekcje Akademii i dzienną serię.';

  @override
  String get resetProgressTitle => 'Zresetować wszystkie postępy?';

  @override
  String get resetProgressBody =>
      'Ukończone lekcje i dzienna seria zostaną usunięte. Tej operacji nie można cofnąć.';

  @override
  String get resetProgressDone => 'Postępy zresetowane.';

  @override
  String get cancel => 'Anuluj';

  @override
  String get settingsPrivacyAds => 'Prywatność i reklamy';

  @override
  String get settingsPrivacyAdsDesc =>
      'Przejrzyj lub zmień zgody dotyczące reklam.';

  @override
  String get playbackPrevious => 'Wstecz';

  @override
  String get playbackNext => 'Dalej';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ułożona w $count ruchach!',
      one: 'Ułożona w 1 ruchu!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Współtwórz następną wersję';

  @override
  String get feedbackBody =>
      'Chcesz zaproponować funkcję lub mieć wpływ na następną wersję CubeMentor? Napisz do nas na adres:';

  @override
  String get feedbackEmailCopied =>
      'Nie znaleziono aplikacji pocztowej, więc skopiowaliśmy adres do schowka.';

  @override
  String get adWatchToUnlock => 'Obejrzyj reklamę';

  @override
  String get adLoading => 'Wczytywanie krótkiego filmu…';

  @override
  String get adRewardNotEarned => 'Obejrzyj cały film, aby odblokować.';

  @override
  String get adUnavailableFreePass =>
      'Brak dostępnego filmu — tym razem odblokowano za darmo.';

  @override
  String get settingsPrivacyAdsError =>
      'Nie udało się otworzyć opcji prywatności. Spróbuj ponownie później.';

  @override
  String get celebrateAnon => 'Brawo!';

  @override
  String get celebrateCubeSolved => 'Kostka ułożona!';

  @override
  String get celebrateDailyDone => 'Wyzwanie dnia ukończone!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit ruchu',
      many: '$count / $limit ruchów',
      few: '$count / $limit ruchy',
      one: '$count / 1 ruch',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Każdy scramble da się ułożyć w $limit ruchu lub mniej',
      many: 'Każdy scramble da się ułożyć w $limit ruchach lub mniej',
      few: 'Każdy scramble da się ułożyć w $limit ruchach lub mniej',
      one: 'Każdy scramble da się ułożyć w 1 ruchu lub mniej',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Nie teraz';

  @override
  String get settingsColorScheme => 'Schemat kolorów kostki';

  @override
  String get colorSchemeWestern => 'Zachodni';

  @override
  String get colorSchemeJapanese => 'Japoński';

  @override
  String get colorSchemeWesternDesc =>
      'Biały naprzeciw żółtego, niebieski naprzeciw zielonego';

  @override
  String get colorSchemeJapaneseDesc =>
      'Biały naprzeciw niebieskiego, żółty naprzeciw zielonego';

  @override
  String dailyYourTime(String time) {
    return 'Twój czas: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Masz $seconds sekund na obejrzenie kostki. Stuknij, aby rozpocząć odliczanie.';
  }

  @override
  String get timerInspectTapReady =>
      'Stuknij, gdy będziesz gotów zacząć układać';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Inspekcja przekroczyła $seconds s, więc zegar ruszył sam: kara +2 s';
  }

  @override
  String timerAvgOf(int count) {
    return 'Średnia z $count';
  }

  @override
  String get timerAvgNote => 'Średnie pomijają najlepszy i najgorszy czas';

  @override
  String get timerPbSub => 'Najlepszy czas';

  @override
  String get timerPlus2Caption => 'Kara +2 s';

  @override
  String get timerDnfCaption => 'Nieukończone (DNF)';

  @override
  String get timerDeleteCaption => 'Usuń to ułożenie';

  @override
  String get patternBullsEye => 'Tarcza';

  @override
  String get patternFramedCenter => 'Środek w ramce';

  @override
  String get patternBlockCheckerboard => 'Szachownica z bloków';

  @override
  String get patternCubeInCubeInCube => 'Kostka w kostce w kostce';

  @override
  String get patternUnionJack => 'Union Jack';

  @override
  String get patternKilt => 'Kilt';

  @override
  String get patternSixTs => 'Sześć liter T';

  @override
  String get patternTwinPeaks => 'Bliźniacze szczyty';

  @override
  String get patternSpiral => 'Spirala';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Kropki w środku';

  @override
  String get patternStripes => 'Paski';

  @override
  String get patternAnaconda => 'Anakonda';

  @override
  String get patternZigzag => 'Zygzak';

  @override
  String get patternFourSpots => 'Cztery kropki';

  @override
  String get patternGreenMamba => 'Zielona mamba';

  @override
  String get patternPlusMinus => 'Plus minus';

  @override
  String guideStepCounter(int current, int total) {
    return 'Krok $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Ruch $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Ruch $current / $total';
  }

  @override
  String get dailyStep1Title => 'Krok 1: Pomieszaj kostkę';

  @override
  String get dailyStep2Title => 'Krok 2: Ułóż kostkę';

  @override
  String dailyPersonalBest(String time) {
    return 'Rekord osobisty: $time';
  }

  @override
  String get dailyRecentDays => 'Ostatnie dni';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seria $count dnia! Jesteś w formie!',
      many: 'Seria $count dni! Jesteś w formie!',
      few: 'Seria $count dni! Jesteś w formie!',
      one: 'Seria $count dnia! Jesteś w formie!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Kostka pomieszana! Teraz ją ułóż';

  @override
  String get dailyCongratsTitle => 'Gratulacje!';

  @override
  String dailyCongratsBody(String time) {
    return 'Ułożono dzisiejsze wyzwanie w $time.';
  }

  @override
  String get dailyCongratsDone => 'Wróć do wyzwania';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wzoru',
      many: '$count wzorów',
      few: '$count wzory',
      one: '1 wzór',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'Podwójny obrót · 180°';

  @override
  String get homeAcademy => 'Akademia';

  @override
  String get homePatterns => 'Fajne wzory';

  @override
  String get homePractice => 'Stoper i wyzwanie dnia';

  @override
  String get homeTapToPlay => 'Dotknij kostki, by grać w 3D';

  @override
  String get homeScanSolveDesc => 'Aparat lub ręczne wpisanie';

  @override
  String get homeAcademyDesc => 'Lekcje krok po kroku';

  @override
  String get homePatternsDesc => 'Efektowne wzory 3D';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia',
      many: '$count dni',
      few: '$count dni',
      one: '$count dzień',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'Dzisiejsze wyzwanie czeka';

  @override
  String get scanChoiceSubtitle => 'Jak chcesz zacząć?';

  @override
  String get scanChoiceCamera => 'Skanuj aparatem';

  @override
  String get scanChoiceCameraDesc =>
      'Pokaż aparatowi każdą ścianę i otrzymaj rozwiązanie.';

  @override
  String get academyAllSizes => 'Wszystkie rozmiary';

  @override
  String homeAcademyProgress(int done, int total) {
    return 'Ukończone lekcje: $done / $total';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • ukończono $done / $total';
  }

  @override
  String get lessonStageConcept => 'Idea';

  @override
  String get lessonStageExamples => 'Przykłady';

  @override
  String get lessonStagePractice => 'Praktyka';

  @override
  String get lessonStageNext => 'Udało się!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Etap $index z $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Przykład $index z $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Ćwiczenie $index z $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Przejdź od razu do: $lesson.';
  }

  @override
  String get lessonFreePractice => 'Swobodny trening';

  @override
  String freePracticeBanner(String topic) {
    return 'Ćwicz swobodnie: ułóż kostkę od początku aż do kroku $topic!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Obróć ścianę ze środkiem w kolorze: $face, tak jak pokazuje strzałka. Środek zostaje na miejscu, ruszają się tylko elementy wokół niego.';
  }

  @override
  String cueTrigger(String front) {
    return 'Ruch prawej ręki, kolor $front przodem do ciebie: prawa ściana w górę, góra w lewo, prawa ściana w dół, góra z powrotem w prawo.';
  }

  @override
  String get cueTriggerBack =>
      'Szósty ruch z rzędu przywraca kostkę dokładnie do stanu wyjściowego. Sześć to magiczna liczba!';

  @override
  String cueSliceInner(String face) {
    return 'Obróć tylko wewnętrzną warstwę obok ściany w kolorze: $face. Sama ściana stoi w miejscu, więc środki się rozdzielają.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Szeroki obrót: ściana w kolorze $face i sąsiednia warstwa wewnętrzna obracają się razem, jak jedna gruba warstwa.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Obróć całą kostkę tak, aby środek w kolorze $top był na górze, a środek w kolorze $front przodem do ciebie.';
  }

  @override
  String get cueTurnTop =>
      'Obróć tylko górną warstwę, jak pokazuje strzałka, aby przygotować następny algorytm.';

  @override
  String get cueAlignTop =>
      'Ostatni ruch: obróć górną warstwę, aby wyrównać kolory. Gotowe!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'Krawędź w kolorach $piece jest w górnej warstwie. Obracaj górę, aż znajdzie się tuż nad środkiem w kolorze $center, potem obróć tę ścianę dwa razy, aby ją opuścić.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'Krawędź w kolorach $piece utknęła w środkowej warstwie. Podnieś ją na górę, ustaw nad środkiem w kolorze $center i opuść.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'Krawędź $piece jest na miejscu, ale odwrócona: jej biały patrzy w bok. Wyjmij ją i podnieś na górę białym do góry, potem sprowadź obok środka $center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'W stylu CFOP można obracać też dół. Wstaw krawędź w kolorach $piece i obróć dół, aby zgrała się ze środkiem w kolorze $center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Obracaj górę, aż róg w kolorach $piece będzie tuż nad swoim miejscem, między stronami w kolorach $a i $b. Powtarzaj ruch prawej ręki, aż wskoczy, prawidłowo obrócony.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'Róg $piece jest na swoim miejscu, ale obrócony. Jeden trigger go wyjmuje (na jego miejsce wchodzi żółty róg); powtarzaj nad tym samym miejscem, aż wróci białym w dół. Nie obracaj kostki, żeby go gonić.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Obracaj górę, aż krawędź w kolorach $piece zgra się ze środkiem w kolorze $a, potem wyślij ją w dół w prawo, do slotu między $a a $b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Obracaj górę, aż krawędź w kolorach $piece zgra się ze środkiem w kolorze $a, potem wyślij ją w dół w lewo, do slotu między $a a $b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'Krawędź $piece jest na swoim miejscu, ale odwrócona. Wstaw tam żółtą krawędź, by wypchnąć ją na górę, a potem wstaw ją ponownie między $a i $b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Żółta linia: obróć górę tak, aby biegła od lewej do prawej, trzymaj kolor $front przodem do siebie i wykonaj algorytm żółtego krzyża.';
  }

  @override
  String cueYellowL(String front) {
    return 'Żółte L: obróć górę tak, aby L wskazywało do tyłu w lewo, trzymaj kolor $front przodem do siebie i wykonaj algorytm. Powstanie linia.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Żółty jest tylko środek: kropka. Zastosuj algorytm raz, kolorem $front do siebie, żeby dostać L. Kropka może wymagać trzech rund, więc nie przerywaj.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Obracaj górę, aż krawędź w kolorach $piece zgra się ze środkiem w kolorze $center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Dwie pasujące krawędzie są z tyłu i po prawej. Z kolorem $front przodem do siebie wykonaj zamianę: przednia i lewa krawędź zamieniają się miejscami.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Pasujące krawędzie są naprzeciw siebie. Wykonaj zamianę raz, z kolorem $front przodem do siebie; potem będą pasować dwie sąsiednie.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'Róg w kolorach $piece jest już na swoim miejscu. Trzymaj go z przodu po prawej, kolor $front przodem do siebie, i przestaw cyklicznie pozostałe trzy rogi.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Żaden żółty róg nie jest jeszcze na miejscu. Wykonaj cykl raz, z kolorem $front przodem do siebie; potem jeden róg będzie na miejscu.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Obróć róg $piece z przodu po prawej: powtarzaj dolny trigger parami, aż jego żółty będzie u góry. Dolne warstwy na razie wyglądają na pomieszane; wrócą z ostatnim rogiem!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Róg w kolorach $piece potrzebuje tym razem czterech ruchów. Kontynuuj: żółty zawsze wychodzi na górę po dwóch lub czterech.';
  }

  @override
  String get cueTwistNext =>
      'Obróć tylko górną warstwę, aby przenieść następny skręcony róg na przód po prawej. Nie obracaj teraz całej kostki!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Połącz róg w kolorach $piece z krawędzią w kolorach $edge na górze, potem wstaw parę do slotu między $a a $b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'Róg w kolorach $piece utknął w swoim slocie z niewłaściwą krawędzią. Najpierw wyjmij go na górę, potem połącz w parę i wstaw.';
  }

  @override
  String cueOllSune(String front) {
    return 'Z kolorem $front przodem do siebie wykonaj Sune, aby obrócić żółte rogi do góry.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Tym razem jedno Sune nie wystarczyło. Obróć górę i wykonaj Sune jeszcze raz, z kolorem $front przodem do siebie.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Dwa rogi trzeba zamienić. Trzymaj pasującą parę („reflektory”) po lewej, kolor $front przodem do siebie, i wykonaj T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Rogi są gotowe. Trzymaj krawędź w kolorach $piece z tyłu i przestaw cyklicznie pozostałe trzy krawędzie za pomocą U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'Żadna górna krawędź nie pasuje jeszcze do swojego środka. Wykonaj U-perm raz z dowolnej strony; potem jedna będzie pasować.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Dwa sąsiednie górne rogi trzeba zamienić. Trzymaj pasującą parę po lewej, kolor $front przodem do siebie, i wykonaj zamianę.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Dwa rogi do zamiany są po przekątnej. Wykonaj zamianę po przekątnej z kolorem $front przodem do siebie.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Przenieś zabłąkany element środka w kolorze $color na miejsce 3-cyklem środków: warstwa, góra, warstwa, a potem wszystko z powrotem.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Cały pasek elementów środka w kolorze $color jest na złej ścianie. Podnieś go wewnętrzną warstwą, obróć górę i odstaw go na miejsce.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Połącz dwa elementy krawędzi w kolorach $piece: ustaw je w linii, obróć warstwę, wstaw niepołączoną krawędź ruchami prawej ręki i cofnij warstwę.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Ostatnie krawędzie: połącz krawędź w kolorach $piece algorytmem dwóch ostatnich krawędzi, który zachowuje wszystkie gotowe krawędzie.';
  }

  @override
  String cueParityOll(String front) {
    return 'OLL parity: jedna górna krawędź jest odwrócona, co nigdy nie zdarza się w 3×3. Trzymaj ją z przodu, kolorem $front do siebie, i zastosuj poprawkę parity przed zwykłym OLL.';
  }

  @override
  String get cueParityPll =>
      'PLL parity: dwie górne krawędzie są zamienione, co nigdy nie zdarza się w 3×3. Trzymaj je z przodu i z tyłu, zastosuj zamianę parity i wyrównaj górę.';

  @override
  String cueParityFive(String front) {
    return 'Parity krawędzi: dwa zewnętrzne skrzydełka jednej krawędzi są zamienione, to jedyne parity 5×5. Trzymaj tę krawędź z przodu, kolorem $front do siebie, i zastosuj poprawkę raz.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Parity wewnętrznych skrzydełek: odwrócone są tylko 2 wewnętrzne skrzydełka górnej krawędzi. Trzymaj ją z przodu, kolorem $front do siebie, i kręć tylko trzecimi warstwami.';
  }

  @override
  String get wingRuleAllFour => 'Odwrócone wszystkie 4 skrzydełka';

  @override
  String get wingRuleAllFourFix => 'OLL parity na 3 warstwy (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Odwrócone tylko 2 wewnętrzne skrzydełka';

  @override
  String get wingRuleInnerTwoFix => 'Parity wewnętrznych skrzydełek (3R)';

  @override
  String get onboardingSkip => 'Pomiń';

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get onboardingStart => 'Zaczynamy';

  @override
  String get onboardingWhatTitle => 'Twoja kostka ułożona w kilka sekund.';

  @override
  String get onboardingWhatBody =>
      'Układaj, ucz się i baw się kostkami od 2×2 do 6×6.';

  @override
  String get onboardingScanTitle => 'Wyceluj, zeskanuj, gotowe!';

  @override
  String get onboardingScanBody =>
      'Skieruj aparat i podążaj za rozwiązaniem 3D.';

  @override
  String get onboardingLearnTitle => 'Ucz się w Akademii';

  @override
  String get onboardingLearnBody =>
      'Krótkie lekcje: od zera do ułożonej kostki.';

  @override
  String get scanChoiceManualDesc =>
      'Wpisz kolory każdej ściany, naklejka po naklejce.';

  @override
  String get scanChoiceManual => 'Wprowadź kolory ręcznie';

  @override
  String get scanTryAgain => 'Spróbuj ponownie';

  @override
  String get scanEditManually => 'Popraw kolory ręcznie';

  @override
  String get crownExplain =>
      'Warstwa to jeden poziomy plaster kostki: pierwsza warstwa to biała na dole, druga to środkowa, a trzecia to żółta na górze.';

  @override
  String get lessonObjectiveHeading => 'Twoja misja';

  @override
  String get dirRowTop => 'Górny rząd przedniej ściany';

  @override
  String get dirRowBottom => 'Dolny rząd przedniej ściany';

  @override
  String get dirColumnRight => 'Prawa kolumna przedniej ściany';

  @override
  String get dirColumnLeft => 'Lewa kolumna przedniej ściany';

  @override
  String get solveChoiceTitle => 'Jak chcesz ją ułożyć?';

  @override
  String get solveChoiceFastDesc => 'Najkrótsze rozwiązanie, ruch po ruchu.';

  @override
  String get solveChoiceGuidedDesc =>
      'Ucz się metody warstwowej krok po kroku.';

  @override
  String get guidedSolvedTitle => 'Ułożona!';

  @override
  String get guidedSolvedBody => 'Wszystkie kroki za Tobą — kostka ułożona.';

  @override
  String get solveAgain => 'Ułóż ponownie';

  @override
  String get backToHome => 'Wróć do ekranu głównego';

  @override
  String get dailyStatTime => 'Dzisiejszy czas';

  @override
  String get dailyStatBest => 'Rekord osobisty';

  @override
  String get dailyStatStreak => 'Obecna seria';

  @override
  String get dailyStatBestStreak => 'Najdłuższa seria';

  @override
  String get privacyPolicyTitle => 'Polityka prywatności';

  @override
  String get settingsPrivacyPolicyDesc =>
      'Co zapisuje CubeMentor i z czego korzystają reklamy.';

  @override
  String get privacyIntro =>
      'CubeMentor działa bez konta i bez własnych serwerów. Ta strona wyjaśnia, co zostaje na Twoim urządzeniu i z czego korzysta nasz partner reklamowy.';

  @override
  String get privacyDataTitle => 'Twoje dane zostają na urządzeniu';

  @override
  String get privacyDataBody =>
      'Język, ustawienia, postępy w lekcjach, czasy ułożeń i dzienna seria są zapisywane tylko na tym urządzeniu. Nie mamy serwerów, więc nigdy ich nie otrzymujemy. Odinstalowanie aplikacji je usuwa.';

  @override
  String get privacyCameraTitle => 'Aparat';

  @override
  String get privacyCameraBody =>
      'Aparat jest używany tylko podczas skanowania kostki. Klatki są analizowane na urządzeniu, aby odczytać kolory naklejek; żadne zdjęcie ani film nie jest zapisywane ani wysyłane.';

  @override
  String get privacyAdsTitle => 'Reklamy';

  @override
  String get privacyAdsBody =>
      'Aplikacja wyświetla reklamy Google AdMob. Google może używać identyfikatorów urządzenia i danych o interakcjach z reklamami, aby je wyświetlać i mierzyć, zgodnie z polityką prywatności Google. Tam, gdzie wymaga tego prawo, najpierw prosimy o zgodę, którą możesz zmienić w Ustawieniach.';

  @override
  String get privacyContactTitle => 'Kontakt';

  @override
  String privacyContactBody(String email) {
    return 'Pytania o prywatność? Napisz do nas: $email.';
  }

  @override
  String get scanTurnLeftShort => 'Obróć w lewo';

  @override
  String get scanTurnRightShort => 'Obróć w prawo';

  @override
  String get scanTurnDownShort => 'Przechyl w dół';

  @override
  String get scanTurnUpShort => 'Przechyl w górę';

  @override
  String get scanFlipCube => 'Odwróć kostkę (180°)';

  @override
  String get scanHoldStill => 'Nie ruszaj…';

  @override
  String get scanCaptured => 'Gotowe!';

  @override
  String get scanSameFace => 'Ta ściana jest już zeskanowana';

  @override
  String get scanPreviewBadge =>
      'Podgląd · ostateczne kolory sprawdzimy po 6 ścianach';

  @override
  String get scanRescanThisFace => 'Zeskanuj tę ścianę ponownie';

  @override
  String get scanStartOverTitle => 'Zacząć od nowa?';

  @override
  String get scanStartOverBody =>
      'To usunie wszystkie 6 zeskanowanych ścian. Aby poprawić jedną ścianę, po prostu zeskanuj ją ponownie.';

  @override
  String get scanZoomHint =>
      'Stuknij ścianę, aby ją powiększyć i poprawić kolory';

  @override
  String get scanFaceEditorDone => 'Gotowe';

  @override
  String get scanReportInaccurate => 'Zgłoś niedokładne skanowanie';

  @override
  String get scanReportSaved =>
      'Skan zapisany na tym urządzeniu, aby pomóc ulepszyć skaner.';

  @override
  String get scanReportCopy => 'Kopiuj';

  @override
  String get scanReportCopied => 'Skopiowano dane skanu';

  @override
  String get scanReportFailed => 'Nie udało się zapisać skanu.';

  @override
  String get scanIssueInnerCenters =>
      'Niektóre naklejki centrów wyglądają na błędne: każdy kolor potrzebuje tej samej liczby centrów.';

  @override
  String get scanIssueEdges =>
      'Sprawdź migające naklejki krawędzi: ich kolory nie pasują.';

  @override
  String solveTitle(int size) {
    return 'Układanie $size×$size';
  }

  @override
  String get resetView => 'Resetuj widok';

  @override
  String get holdTitle => 'Trzymaj kostkę tak';

  @override
  String get holdFlipBack =>
      'Ostatnią zeskanowaną ścianą była dolna. Przechyl górę raz do siebie, aby pierwsza zeskanowana ściana znów była zwrócona do ciebie.';

  @override
  String get holdPromptScanned =>
      'Trzymaj kostkę tak jak przy skanowaniu pierwszej ściany: ta ściana do ciebie, ta sama ściana na górze.';

  @override
  String get holdReady => 'Gotowe, układamy';

  @override
  String get timerNewScramble => 'Nowy scramble';

  @override
  String get introDetailsToggle => 'Jak to działa';

  @override
  String get glossaryDaisy =>
      'Stokrotka = żółty środek z czterema białymi krawędziami wokół, jak kwiatek.';

  @override
  String get glossaryPetal =>
      'Płatek = jedna z tych białych krawędzi, białą naklejką do góry.';

  @override
  String get glossarySune =>
      'Sune = nazwa krótkiego algorytmu z 7 ruchów, który obraca górne rogi, aż cała góra będzie żółta.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = algorytmy, które zamieniają miejscami górne elementy; litera podpowiada kształt zamiany.';

  @override
  String get glossaryHeadlights =>
      'Światła = dwie naklejki tego samego koloru obok siebie na jednym boku górnej warstwy, jak dwa reflektory samochodu.';

  @override
  String get glossaryParity =>
      'Parzystość = przypadek, którego nigdy nie ma na 3×3, np. jedna odwrócona krawędź. To nie twój błąd: naprawia ją jeden specjalny algorytm.';

  @override
  String get glossaryOllPll =>
      'OLL = cała górna ściana na żółto. PLL = potem przestaw górne elementy na swoje miejsca.';

  @override
  String get glossaryF2l =>
      'F2L = dwie pierwsze warstwy: każdy biały róg wchodzi razem ze swoją środkową krawędzią.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Ruch $current z $total';
  }

  @override
  String get patternSuperflipSub => 'Wszystkie krawędzie odwrócone';

  @override
  String get settingsDailyReminder => 'Codzienne przypomnienie';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Przypomnienie o $time, jeśli dzisiejsze wyzwanie jest jeszcze otwarte';
  }

  @override
  String reminderEnabled(String time) {
    return 'Przypomnienie ustawione na $time codziennie';
  }

  @override
  String get reminderPermissionDenied =>
      'Powiadomienia są zablokowane. Zezwól na nie dla CubeMentor w ustawieniach telefonu, aby dostawać przypomnienie.';

  @override
  String get reminderChannelName => 'Przypomnienie o wyzwaniu dnia';

  @override
  String get reminderNotificationTitle => 'Twoje wyzwanie dnia czeka';

  @override
  String get reminderNotificationBody =>
      'Nowy scramble jest gotowy. Kilka minut i seria trwa dalej!';

  @override
  String dailyReminderOffer(String time) {
    return 'Przypomnieć o $time o jutrzejszym wyzwaniu?';
  }

  @override
  String get dailyReminderOfferAction => 'Przypomnij mi';

  @override
  String get privacyRemindersTitle => 'Przypomnienia';

  @override
  String get privacyRemindersBody =>
      'Codzienne przypomnienie jest wyłączone, dopóki go nie włączysz. Planuje je system na Twoim urządzeniu; nic nie jest wysyłane do nas ani nikogo innego. Możesz je wyłączyć w Ustawieniach w każdej chwili.';

  @override
  String get privacyDiagnosticsTitle => 'Raporty o awariach';

  @override
  String get privacyDiagnosticsBody =>
      'Aplikacja nie ma własnej usługi raportowania awarii. Jeśli zezwolisz telefonowi na udostępnianie Google danych o użytkowaniu i diagnostyce, Google Play może otrzymywać raporty o awariach i wydajności zgodnie z własną polityką; my widzimy je tylko jako zbiorcze statystyki.';

  @override
  String get patternPlaySteps => 'Odtwórz krok po kroku';

  @override
  String get patternPreviewHint =>
      'Przeciągnij, aby obrócić wzór i zobaczyć go z każdej strony';

  @override
  String get scanPaintHint =>
      'Wybierz kolor poniżej i stukaj naklejki, aby je pomalować · Przytrzymaj ścianę, aby zobaczyć ją z bliska';

  @override
  String get scanFaceEditorHint =>
      'Stuknij naklejkę, aby ją pomalować · Paski dookoła pokazują sąsiednie ściany';

  @override
  String get scanFriendlyRetry =>
      'Nie wyszło? Nic nie szkodzi, spróbuj zeskanować jeszcze raz';

  @override
  String get scanScanAgain => 'Skanuj ponownie';

  @override
  String get solveSomethingWrong => 'Coś poszło nie tak?';

  @override
  String get solveRescanBody =>
      'Zaczęło się i coś się pomieszało? Zeskanuj kostkę ponownie, a dostaniesz jeszcze krótsze rozwiązanie!';

  @override
  String get solveRescanNow => 'Skanuj teraz';

  @override
  String get solveKeepGoing => 'Kontynuuj';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ułożona w $count ruchu!',
      many: 'Ułożona w $count ruchach!',
      few: 'Ułożona w $count ruchach!',
      one: 'Ułożona w 1 ruchu!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wzór gotowy w $count ruchu!',
      many: 'Wzór gotowy w $count ruchach!',
      few: 'Wzór gotowy w $count ruchach!',
      one: 'Wzór gotowy w 1 ruchu!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'Pięknie! Obróć kostkę i podziwiaj ją z każdej strony.';

  @override
  String get solvedCelebrationBody =>
      'Świetna robota! Każda ściana znów ma jeden kolor.';

  @override
  String get celebrationContinue => 'Super!';

  @override
  String get homePlay3d => 'Graj w 3D';

  @override
  String get infoMore => 'Powiedz więcej';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odblokowujemy jeszcze $count darmowej lekcji lub wzoru…',
      many: 'Odblokowujemy jeszcze $count darmowych lekcji i wzorów…',
      few: 'Odblokowujemy jeszcze $count darmowe lekcje i wzory…',
      one: 'Odblokowujemy jeszcze $count darmową lekcję lub wzór…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Góra: $top · Przód: $front';
  }

  @override
  String get chunkTopTurn => 'Obrót góry';

  @override
  String get chunkCubeTurn => 'Obrót całej kostki';

  @override
  String get chunkRightTrigger => 'Prawy sierpowy';

  @override
  String get chunkLeftTrigger => 'Lewy sierpowy';

  @override
  String get chunkDownTrigger => 'Skręcacz rogów';

  @override
  String get chunkTuckIn => 'Wsunięcie';

  @override
  String get chunkHalfTurn => 'Podwójny obrót';

  @override
  String get chunkYellowCross => 'Robi-krzyż';

  @override
  String get chunkSune => 'Rybi obrót';

  @override
  String get chunkEdgeSwap => 'Zamieniacz krawędzi';

  @override
  String get chunkCornerCycle => 'Karuzela rogów';

  @override
  String get chunkEdgeRight => 'Ślizg w prawo';

  @override
  String get chunkEdgeLeft => 'Ślizg w lewo';

  @override
  String get chunkTPerm => 'Zwrotnica T';

  @override
  String get chunkUPerm => 'Karuzela krawędzi';

  @override
  String get chunkYPerm => 'Skok po skosie';

  @override
  String get chunkCenterCycle => 'Tasowanie środków';

  @override
  String get chunkCenterBar => 'Ślizg paska';

  @override
  String get chunkEdgePair => 'Suwak krawędzi';

  @override
  String get chunkEdgeLast => 'Ostatni suwak';

  @override
  String get chunkParity => 'Naprawa obróconej krawędzi';

  @override
  String get chunkPllParity => 'Naprawa zamiany krawędzi';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index z $count';
  }

  @override
  String get capCubeTurn =>
      'Obróć całą kostkę tak, jak pokazuje strzałka: warstwy zostają bez zmian.';

  @override
  String get capTopTurn =>
      'Obróć tylko górną warstwę, aby przygotować następny ruch.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Obracaj tylko górę, aż krawędź w kolorach $piece znajdzie się tuż nad środkiem w kolorze $center.';
  }

  @override
  String capCrossDrop(String center) {
    return 'Obróć stronę w kolorze $center dwa razy: krawędź opadnie obok białego środka.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Złe miejsce! Obróć tę stronę dwa razy, aby wynieść krawędź w kolorach $piece na górę.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Wynieś krawędź w kolorach $piece na górę: strona w górę, obrót góry, strona w dół.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'Krawędź w kolorach $piece jest odwrócona. Obróć przód raz, aby ją wyjąć.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Kręć tylko górą, aż krawędź $piece będzie u góry po prawej, białą naklejką w prawo.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Obróć prawą stronę w dół: krawędź trafia obok środka $center.';
  }

  @override
  String get capCrossSideIn =>
      'Obróć przód raz: krawędź wskakuje, białym w dół.';

  @override
  String get capCrossSideRestore =>
      'Obróć prawą stronę z powrotem w górę, by ułożone już elementy wróciły na miejsce.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Obracaj tylko górę, aż róg w kolorach $piece będzie nad swoim miejscem, między $a i $b.';
  }

  @override
  String get capCornerTuck =>
      'Wsuń go: prawa strona w górę, góra w bok, prawa strona w dół. Biały ląduje na dole.';

  @override
  String get capCornerRepeat =>
      'Znowu ten sam trigger: każdy trochę obraca róg. Miejsce zostaje z przodu po prawej.';

  @override
  String capCornerPop(String piece) {
    return 'Róg w kolorach $piece utknął na swoim miejscu. Ten pierwszy trigger wyjmuje go na górę.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Ostatni trigger: róg w kolorach $piece wskakuje białym w dół!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Obracaj tylko górę, aż przedni kolor krawędzi $piece zgra się ze środkiem w kolorze $center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Część 1: odsuń krawędź w kolorach $piece i wynieś róg miejsca na górę.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Część 2: sprowadź róg z powrotem, a krawędź wskoczy w miejsce $a-$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'Krawędź w kolorach $piece utknęła na swoim miejscu. Wsuń tam dowolną górną krawędź, aby ją wypchnąć.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Teraz krawędź w kolorach $piece jest na górze: ustaw ją i wsuń jak wcześniej.';
  }

  @override
  String get capYellowAimL =>
      'Obracaj tylko górę, aż żółte L wskaże do tyłu w lewo.';

  @override
  String get capYellowAimLine =>
      'Obracaj tylko górę, aż żółta linia będzie biec od lewej do prawej.';

  @override
  String get capYellowDot =>
      'Kropka: tylko żółty środek. Jedna runda zmienia ją w L.';

  @override
  String get capYellowL => 'Kształt L: ta runda zmienia go w linię.';

  @override
  String get capYellowLine =>
      'Linia: jeszcze jedna ostatnia runda i żółty krzyż gotowy!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Obracaj tylko górę, aż dwie krawędzie będą pasować, jak krawędź $piece do koloru $center. Dwie pasują, hura!';
  }

  @override
  String get capEdgesSwap =>
      'Tylna i prawa krawędź już pasują: zamiana zamienia przednią z lewą.';

  @override
  String get capEdgesOpposite =>
      'Pasują tylko przeciwległe krawędzie. Zrób zamianę raz stąd, a potem będą pasować dwie sąsiednie.';

  @override
  String capCornersHome(String piece) {
    return 'Róg w kolorach $piece jest już na miejscu. Trzymaj go z przodu po prawej, gdy pozostałe trzy się przesuwają.';
  }

  @override
  String get capCornersNone =>
      'Żaden żółty róg nie jest jeszcze na miejscu. Jeden cykl stąd ustawi jeden.';

  @override
  String capTwist(String piece) {
    return 'Dolny trigger dwa razy: róg w kolorach $piece obraca się o krok. Powtarzaj parami, aż żółty będzie na górze.';
  }

  @override
  String get capTwistKeepGoing =>
      'Dalej! Dół wygląda teraz na pomieszany; sam się ułoży przy ostatnim rogu.';

  @override
  String get capTwistDone => 'Żółty na górze: ten róg gotowy!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'Krawędź w kolorach $piece jest na dole, ale w złym miejscu. Wynieś ją na górę, ustaw nad środkiem w kolorze $center i opuść.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'Krawędź $piece jest na górze, ale białym w bok. Przenieś ją u góry na prawo, potem prawa w dół, przód, prawa w górę: wskoczy obok środka $center.';
  }

  @override
  String get stepCrossWrongSlot => 'Krawędź w złym miejscu';

  @override
  String get stepCrossFlipped => 'Krawędź odwrócona na miejscu';

  @override
  String get stepCrossTopSide => 'Biały patrzy w bok';

  @override
  String get stepCrossTopSideBody =>
      'Biała krawędź na górze, której biała naklejka patrzy w bok, po podwójnym ruchu wskoczy obrócona. Zamiast tego trzymaj środek jej drugiego koloru z przodu i kręć górą, aż krawędź będzie u góry po prawej, białym w prawo. Potem prawa strona w dół, przód raz i prawa strona z powrotem w górę.';

  @override
  String get stepCornersFacing => 'Biały patrzy na ciebie';

  @override
  String get stepCornersStuck => 'Róg utknął na dole';

  @override
  String get stepMiddleStuck => 'Krawędź utknęła na miejscu';

  @override
  String get stepYellowLine => 'Przypadek: linia';

  @override
  String get stepYellowL => 'Przypadek: kształt L';

  @override
  String get stepYellowDot => 'Przypadek: kropka';

  @override
  String get stepEdgesAdjacent => 'Pasują dwie sąsiednie';

  @override
  String get stepEdgesOpposite => 'Pasują przeciwległe';

  @override
  String get stepCornersTwice => 'Cykl dwa razy';

  @override
  String get stepCornersNoneHome => 'Żaden róg nie jest na miejscu';

  @override
  String get stepTwistMore => 'Róg potrzebuje czterech';

  @override
  String get stepTwoSuneTwice => 'Jeden róg u góry, odbicie lustrzane';

  @override
  String get lessonChallengeTitle => 'Wyzwanie na prawdziwej kostce';

  @override
  String lessonChallenge(String stage) {
    return 'Pomieszaj swoją kostkę i ułóż ją do etapu „$stage” 5 razy przed następną lekcją!';
  }

  @override
  String get lessonChallengeIntro =>
      'Weź kostkę i powtórz każdy ruch z tej lekcji 5 razy, aż ręce zapamiętają go na pamięć.';

  @override
  String get lessonChallengeScan => 'Zeskanuj moją kostkę';

  @override
  String get lessonChallengeOnScreen => 'Pomieszana kostka na ekranie';

  @override
  String get lessonShowWord => 'Pokaż nowe słowa';

  @override
  String get introAlgorithmsHeading => 'Algorytmy w tej lekcji';

  @override
  String get lessonReplay => 'Powtórz lekcję';

  @override
  String get cubeSecretsTitle => 'Sekrety kostki';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odkrytego',
      many: '$count odkrytych',
      few: '$count odkryte',
      one: '$count odkryty',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Każdy film obejrzany do końca w CubeMentor odkrywa nowy sekret kostki. Ile ich odkryjesz?';

  @override
  String get cubeSecretsCompare =>
      'Porównaj ze znajomymi — może odkryli już więcej sekretów niż Ty i podejrzysz ich!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Sekret #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Następny sekret: #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'Tu ukrywa się nowy sekret, który czeka na odkrycie.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Obejrzyj film, aby odkryć sekret #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Sekret odkryty! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Super! Dzięki obejrzeniu filmu właśnie odkrywasz zupełnie nowy sekret kostki!';

  @override
  String get cubeSecretsAwesome => 'Super!';

  @override
  String get cubeSecretsNoVideo =>
      'Teraz nie ma dostępnego filmu. Spróbuj ponownie za chwilę!';

  @override
  String get cubeSecretsAllFound =>
      'Na razie wszystkie sekrety są odkryte. Kręć dalej!';

  @override
  String get cubeSecret1 =>
      'Kostkę 3×3 można pomieszać na 43 252 003 274 489 856 000 różnych sposobów. Oglądanie jednego na sekundę zajęłoby około 1,4 biliona lat: mniej więcej 100 razy dłużej, niż istnieje wszechświat!';

  @override
  String get cubeSecret2 =>
      'Każdą pomieszaną kostkę 3×3 można ułożyć w najwyżej 20 ruchach. Żeby to udowodnić w 2010 roku, potrzeba było komputerów udostępnionych przez Google i około 35 lat obliczeń!';

  @override
  String get cubeSecret3 =>
      'W 2024 roku robot zbudowany przez inżynierów Mitsubishi Electric ułożył kostkę w 0,305 sekundy: mniej więcej tyle trwa mrugnięcie okiem!';

  @override
  String get cubeSecret4 =>
      'Ernő Rubik, wynalazca kostki, potrzebował ponad miesiąca, żeby po raz pierwszy ułożyć własną łamigłówkę.';

  @override
  String get cubeSecret5 =>
      'Powtarzaj w kółko dowolną sekwencję ruchów, a kostka zawsze wróci do ułożonego stanu. Najdłuższa potrzebuje najwyżej 1260 powtórzeń!';

  @override
  String get cubeSecret6 =>
      'Najlepsi w układaniu bez patrzenia zapamiętują ponad 60 pomieszanych kostek, zakładają opaskę i układają je wszystkie w mniej niż godzinę.';

  @override
  String get cubeSecret7 =>
      'Rozbierz kostkę i złóż ją z powrotem na chybił trafił: tylko w 1 przypadku na 12 da się ją jeszcze ułożyć.';

  @override
  String get cubeSecret8 =>
      'Tylko około 490 milionów pozycji wymaga wszystkich 20 ruchów. Na 43 tryliony to mniej więcej 1 na 90 miliardów!';

  @override
  String get cubeSecret9 =>
      'W 2019 roku robotyczna dłoń wytrenowana przez OpenAI nauczyła się układać kostkę jedną ręką, nawet w gumowej rękawiczce i szturchana zabawkową żyrafą!';

  @override
  String get cubeSecret10 =>
      'W 1981 roku 12-letni Patrick Bossert napisał książkę o układaniu kostki, która sprzedała się w ponad milionie egzemplarzy!';

  @override
  String get cubeSecret11 =>
      'Wykonaj R U R\' U\' sześć razy z rzędu, a kostka wróci dokładnie do punktu wyjścia. Wypróbuj to teraz!';

  @override
  String get cubeSecret12 =>
      'W 2019 roku sztuczna inteligencja DeepCubeA sama nauczyła się układać kostkę bez żadnych ludzkich podpowiedzi i często znajdowała najkrótsze możliwe rozwiązanie.';

  @override
  String get cubeSecret13 =>
      'W 2023 roku Max Park ułożył 3×3 w 3,13 sekundy na oficjalnych zawodach. Najlepsi potrzebują dziś tylko około 3 sekund!';

  @override
  String get cubeSecret14 =>
      'W „superflipie” wszystkie krawędzie są odwrócone, a cała reszta wygląda na ułożoną. W 1995 roku jako pierwsza pozycja doczekał się dowodu, że wymaga aż 20 ruchów.';

  @override
  String get cubeSecret15 =>
      'W 2015 roku 14-letni Lucas Etter jako pierwszy na świecie ułożył kostkę na zawodach w mniej niż 5 sekund: 4,90!';

  @override
  String get cubeSecret16 =>
      'Masterpiece Cube, wykonany w 1995 roku z prawdziwego złota i 185 karatów kamieni szlachetnych, wyceniono na 1,5 miliona dolarów.';

  @override
  String get cubeSecret17 =>
      'W 1981 roku matematycy potrafili udowodnić tylko tyle, że każdą kostkę da się ułożyć w 52 ruchach. Zejście do 20 zajęło jeszcze prawie 30 lat.';

  @override
  String get cubeSecret18 =>
      'W 2014 roku CubeStormer 3, robot z klocków LEGO i smartfona, ułożył kostkę w 3,253 sekundy.';

  @override
  String get cubeSecret19 =>
      'W 2017 roku francuski twórca łamigłówek Grégoire Pfennig zbudował działającą kostkę 33×33×33 z ponad 6000 części!';

  @override
  String get cubeSecret20 =>
      'Ernő Rubik zbudował pierwszą kostkę w 1974 roku z drewna, żeby pomóc swoim studentom projektowania zrozumieć, jak przedmioty poruszają się w 3D.';

  @override
  String get cubeSecret21 =>
      'Pierwsze mistrzostwa świata, w Budapeszcie w 1982 roku, wygrano z czasem 22,95 sekundy. Dziś tysiące dzieci są szybsze.';

  @override
  String get cubeSecret22 =>
      'Kostki układano już nawet pod wodą na jednym oddechu, a Księga rekordów Guinnessa zapisuje, kto ułoży ich najwięcej.';

  @override
  String get cubeSecret23 =>
      'Chiński speedcuber Que Jianyu ustanowił rekord Guinnessa, układając trzy kostki podczas żonglowania nimi!';

  @override
  String get cubeSecret24 =>
      'Tony Fisher zbudował ogromną kostkę 3×3 o boku ponad 1,5 metra, która naprawdę się obraca!';

  @override
  String get cubeSecret25 =>
      'Układanie stopami było oficjalną konkurencją do 2019 roku, a najlepsi kończyli w mniej niż 20 sekund!';

  @override
  String get cubeSecret26 =>
      'Jeśli ktoś przekręci w miejscu choć jeden róg, kostki nie da się już ułożyć, niezależnie od liczby ruchów.';

  @override
  String get cubeSecret27 =>
      'W 3×3 nigdy nie zamienisz miejscami tylko dwóch elementów, nie ruszając reszty: zamiany zawsze chodzą parami.';

  @override
  String get cubeSecret28 =>
      'W filmie „W pogoni za szczęściem” (2006) bohater grany przez Willa Smitha robi wrażenie na przyszłym szefie, układając kostkę podczas jazdy taksówką.';

  @override
  String get cubeSecret29 =>
      'W filmie Pixara „WALL·E” (2008) mały robot pokazuje kostkę Ewie, a ona układa ją w mgnieniu oka.';

  @override
  String get cubeSecret30 =>
      'W 2014 roku Google uczcił 40. urodziny kostki Doodlem, który naprawdę można było obracać i układać.';

  @override
  String get cubeSecret31 =>
      'Jessica Fridrich, która rozsławiła najpopularniejszą metodę szybkiego układania, jest profesorką i bada wiadomości ukryte w obrazach cyfrowych.';

  @override
  String get cubeSecret32 =>
      'W 1976 roku Terutoshi Ishige opatentował w Japonii niemal identyczną kostkę, którą wymyślił zupełnie niezależnie.';

  @override
  String get cubeSecret33 =>
      'Już w 1972 roku, zanim powstała kostka 3×3, Larry Nichols opatentował łamigłówkę 2×2, której części trzymały się razem dzięki magnesom.';

  @override
  String get cubeSecret34 =>
      'W konkurencji na najmniejszą liczbę ruchów ma się godzinę, kartkę i długopis, by znaleźć jak najkrótsze rozwiązanie. Rekord to zaledwie 16 ruchów!';

  @override
  String get cubeSecret35 =>
      'Dla większości losowo pomieszanych kostek najkrótsze rozwiązanie ma dokładnie 18 ruchów.';

  @override
  String get cubeSecret36 =>
      'Jeśli liczyć tylko ćwierćobroty, czyli pół obrotu jako dwa ruchy, każdą kostkę da się ułożyć w 26 ruchach. Udowodniono to w 2014 roku.';

  @override
  String get cubeSecret37 =>
      'Kostka 4×4 ma około 7,4 × 10^45 pozycji: to liczba mająca 46 cyfr!';

  @override
  String get cubeSecret38 =>
      '7×7, największa kostka na oficjalnych zawodach, ma tyle pozycji, że ich liczba ma 161 cyfr.';

  @override
  String get cubeSecret39 =>
      'W 2013 roku Mats Valk jako pierwszy zszedł na zawodach poniżej 6 sekund, z czasem 5,55.';

  @override
  String get cubeSecret40 =>
      'W 2018 roku Yusheng Du ułożył kostkę w 3,47 sekundy, a ten rekord świata przetrwał prawie pięć lat.';

  @override
  String get cubeSecret41 =>
      'Rekord świata na 2×2 spadł poniżej pół sekundy. Mrugniesz i przegapisz!';

  @override
  String get cubeSecret42 =>
      'Najlepsi w układaniu bez patrzenia zapamiętują i układają 3×3 łącznie w mniej niż 15 sekund, razem z zapamiętywaniem!';

  @override
  String get cubeSecret43 =>
      'Przy układaniu bez patrzenia zamienia się elementy na litery, a litery na zabawne słowa i historyjki, żeby zapamiętać cały scramble.';

  @override
  String get cubeSecret44 =>
      'W 2016 roku robot Sub1 Reloaded jako pierwsza maszyna ułożył kostkę w mniej niż sekundę: 0,637!';

  @override
  String get cubeSecret45 =>
      'W 2018 roku dwóch studentów MIT zbudowało robota, który ułożył kostkę w 0,38 sekundy.';

  @override
  String get cubeSecret46 =>
      'W 2011 roku Oskar van Deventer zaprojektował działającą kostkę 17×17×17, wydrukowaną część po części na drukarce 3D.';

  @override
  String get cubeSecret47 =>
      'Gdy liczy się też obrazek na środkach, kostka 3×3 ma 2048 razy więcej pozycji niż zwykła.';

  @override
  String get cubeSecret48 =>
      'Megaminx ma 12 ścian i około 10^68 pozycji: to liczba mająca 69 cyfr.';

  @override
  String get cubeSecret49 =>
      'Kostka 2×2 ma 3 674 160 pozycji i każdą z nich można ułożyć w najwyżej 11 ruchach.';

  @override
  String get cubeSecret50 =>
      'Matematycy uczą na kostce „teorii grup”, czyli działu matematyki o ruchach, które można łączyć i cofać.';

  @override
  String get cubeSecret51 =>
      'Z ułożonej kostki można wykonać 18 różnych ruchów, a już po dwóch ruchach są 243 różne pozycje.';

  @override
  String get cubeSecret52 =>
      'Odwrócenie w miejscu jednej krawędzi też sprawia, że 3×3 nie da się ułożyć, dopóki nie odwrócisz jej z powrotem.';

  @override
  String get cubeSecret53 =>
      'Kostka 4×4 nie ma stałych środków. Dlatego w dużych kostkach pojawia się „parity”: dziwne przypadki, które nie mogą się zdarzyć w 3×3.';

  @override
  String get cubeSecret54 =>
      'W 3×3 środki nigdy nie zamieniają się miejscami. Dlatego w standardowej kostce biały jest zawsze naprzeciwko żółtego.';

  @override
  String get cubeSecret55 =>
      'Dokument Netflixa „The Speed Cubers” (2020) opowiada o przyjaźni mistrzów Feliksa Zemdegsa i Maxa Parka.';

  @override
  String get cubeSecret56 =>
      'Australijski speedcuber Feliks Zemdegs przez całe lata 2010. raz po raz bił rekordy świata w 3×3.';

  @override
  String get cubeSecret57 =>
      'Kostka po raz pierwszy trafiła do sprzedaży na Węgrzech w 1977 roku pod nazwą „Magiczna kostka”.';

  @override
  String get cubeSecret58 =>
      'Od 1980 roku kostkę sprzedaje się na całym świecie. Kupiono już setki milionów sztuk: to jedna z najlepiej sprzedających się zabawek w historii.';

  @override
  String get cubeSecret59 =>
      'W 1983 roku kostka zagrała nawet główną rolę we własnej kreskówce na sobotnie poranki, jako magiczna kostka z twarzą.';

  @override
  String get cubeSecret60 =>
      'Kostka należy do kolekcji designu Museum of Modern Art w Nowym Jorku.';

  @override
  String get cubeSecret61 =>
      'World Cube Association, która czuwa nad oficjalnymi zawodami, powstała w 2004 roku. Od tego czasu wystartowały w nich setki tysięcy osób.';

  @override
  String get cubeSecret62 =>
      'Oficjalne zawody w układaniu kostek odbywają się w ponad 100 krajach.';

  @override
  String get cubeSecret63 =>
      'Najszybsi speedcuberzy wykonują podczas układania ponad 10 obrotów na sekundę.';

  @override
  String get cubeSecret64 =>
      'Najlepsi speedcuberzy układają 3×3 jedną ręką w mniej niż 7 sekund.';

  @override
  String get cubeSecret65 =>
      'Popularne metody szybkiego układania noszą nazwy od swoich twórców: Roux od Gilles’a Roux, a ZZ od Zbigniewa Zborowskiego.';

  @override
  String get cubeSecret66 =>
      'Metoda szybkiego układania CFOP ma 78 algorytmów na samą ostatnią warstwę: 57 na OLL i 21 na PLL.';

  @override
  String get cubeSecret67 =>
      'Metoda dla początkujących wymaga około 100 ruchów. Speedcuberom używającym CFOP wystarcza średnio 55–60.';

  @override
  String get cubeSecret68 =>
      'Jessica Fridrich udostępniła swoją metodę w internecie już w 1997 roku i do dziś jest ona najpopularniejsza.';

  @override
  String get cubeSecret69 =>
      'Dwufazowy algorytm Herberta Kociemby z 1992 roku w ułamku sekundy znajduje dla każdej kostki rozwiązanie w około 20 ruchach.';

  @override
  String get cubeSecret70 =>
      'Litery oznaczające ruchy, takie jak R, U i F, zawdzięczamy matematykowi Davidowi Singmasterowi, który wprowadził je około 1980 roku.';

  @override
  String get cubeSecret71 => 'Wzór szachownicy to tylko trzy ruchy: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Speedcuberzy nadają ulubionym algorytmom zabawne nazwy, na przykład Sune, Niklas czy T-perm.';

  @override
  String get cubeSecret73 =>
      'Na zawodach masz 15 sekund na obejrzenie kostki przed startem czasu, ale nie wolno nią kręcić.';

  @override
  String get cubeSecret74 =>
      'Timer na zawodach rusza, gdy podnosisz dłonie z czujników, i zatrzymuje się, gdy położysz z powrotem obie.';

  @override
  String get cubeSecret75 =>
      'W „średniej z 5” odrzuca się najlepszy i najgorszy czas, a z trzech środkowych liczy się średnią.';

  @override
  String get cubeSecret76 =>
      'Mniej więcej od 2016 roku większość kostek do speedcubingu ma w środku magnesy. Pomagają warstwom wskoczyć na miejsce.';

  @override
  String get cubeSecret77 =>
      'Pod zaślepką każdego środka szybkiej kostki kryją się śrubka i sprężyna, którymi można ją dokręcić lub poluzować.';

  @override
  String get cubeSecret78 =>
      'Speedcuberzy smarują kostki specjalnym smarem silikonowym, żeby obracały się szybciej i płynniej.';

  @override
  String get cubeSecret79 =>
      'Inteligentne kostki z Bluetooth wysyłają każdy twój ruch do aplikacji w telefonie.';

  @override
  String get cubeSecret80 =>
      'Szybcy speedcuberzy prawie nie obracają całej kostki. Zamiast tego pstrykają warstwami, używając szybkich „finger tricków”.';

  @override
  String get cubeSecret81 =>
      'Square-1 zmienia kształt podczas obracania, więc układanie zaczyna się od przywrócenia mu formy sześcianu.';

  @override
  String get cubeSecret82 =>
      'Clock to oficjalna konkurencja bez żadnych obracanych ścian: kręci się tarczami i wciska kołki.';

  @override
  String get cubeSecret83 =>
      'Pyraminx to łamigłówka w kształcie piramidy, która ma 933 120 pozycji, nie licząc łatwych czubków.';

  @override
  String get cubeSecret84 =>
      'Mirror Blocks to 3×3, w której wszystkie ściany mają ten sam kolor. Układa się ją według kształtu i wielkości części.';

  @override
  String get cubeSecret85 =>
      'Void Cube to 3×3 zupełnie bez środków: przez dziurę w każdej ścianie można patrzeć na wylot.';

  @override
  String get cubeSecret86 =>
      'W Gear Cube obrót jednej ściany wprawia w ruch małe zębatki na całej łamigłówce.';

  @override
  String get cubeSecret87 =>
      'Floppy Cube to 3×3 spłaszczona do jednej warstwy, więc świetnie nadaje się na pierwszą łamigłówkę.';

  @override
  String get cubeSecret88 =>
      'W Japonii wiele kostek ma inny układ kolorów: biały jest naprzeciwko niebieskiego zamiast żółtego.';

  @override
  String get cubeSecret89 =>
      'Artyści tworzą ogromne portrety z setek kostek, obracając każdą tak, by jej ściana stała się kilkoma pikselami obrazu.';

  @override
  String get cubeSecret90 =>
      'Wiele rekordów świata w układaniu kostek ustanowili nastolatkowie.';

  @override
  String get cubeSecret91 =>
      'Kostka 2×2 w ogóle nie ma środków, więc dowolny róg można uznać za ten nieruchomy.';

  @override
  String get cubeSecret92 =>
      'Kostka 3×3 ma 26 widocznych części: 8 rogów, 12 krawędzi i 6 środków.';

  @override
  String get cubeSecret93 =>
      'Rogi mają po 3 naklejki, krawędzie po 2, a środki tylko po 1: razem 54 naklejki na kostce 3×3.';

  @override
  String get cubeSecret94 =>
      'Pierwotna kostka na Węgrzech nazywała się „Bűvös kocka”, co po węgiersku znaczy „Magiczna kostka”.';

  @override
  String get cubeSecret95 =>
      'W 2020 roku Ernő Rubik napisał książkę „Cubed” o historii swojego wynalazku.';

  @override
  String get cubeSecret96 =>
      'Pyraminx, Megaminx, Square-1 i Clock to oficjalne konkurencje, obok kostek od 2×2 do 7×7.';

  @override
  String get cubeSecret97 =>
      'Na oficjalnych zawodach każdy scramble tworzy komputer, więc nikt nie może wcześniej poćwiczyć na takiej samej kostce.';

  @override
  String get cubeSecret98 =>
      'Kostka 3×3 ma 6 kolorów, a każdy kolor ma swoją przeciwną stronę, która nigdy się nie zmienia.';

  @override
  String get cubeSecret99 =>
      'Swój najlepszy czas speedcuberzy nazywają „PB”, od angielskiego „personal best”, czyli rekord życiowy.';

  @override
  String get cubeSecret100 =>
      'Kostkę można układać od dowolnej strony: kolory środków zawsze podpowiedzą, gdzie jest miejsce każdej części.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count z $total';
  }

  @override
  String get coachMessyBottom =>
      'Dół wygląda na pomieszany — kręć dalej, sam się naprawi!';

  @override
  String get coachYellowDone => 'Żółta ściana gotowa!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Prawdziwe ułożenie $number z $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Zaznacz gwiazdkę po każdym prawdziwym ułożeniu: $count/$total';
  }

  @override
  String get challengeAllDone =>
      'Wszystkie 5 zrobione! Jesteś prawdziwym kostkarzem!';

  @override
  String get holdFlipYellowTitle => 'Obróć: żółty na górę';

  @override
  String get holdFlipYellowBody =>
      'Obróć całą kostkę tak, by żółty środek był na górze, a biały na dole. Trzymaj ją tak przez całe układanie, tak jak w Akademii.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Odkryte sekrety';

  @override
  String get stepTwoFlip => 'Odwróć kostkę';

  @override
  String get stepTwoFlipBody =>
      'Biała strona gotowa! Odwróć kostkę: biały na dole, żółty na górze. Teraz policz rogi z żółtym do góry: zero, jeden lub dwa. Dalej poznasz jeden fajny ruch, który zrobi je wszystkie żółtymi.';

  @override
  String get stepCornersRight => 'Biały w prawo';

  @override
  String get stepMiddleWrongSlot => 'Krawędź w złym slocie';

  @override
  String get stepMiddleWrongSlotBody =>
      'Krawędź bez żółtego może siedzieć w slocie innej krawędzi. Wsuń tam dowolną górną krawędź, by wypchnąć ją na górę, potem ustaw ją i wstaw na swoje miejsce.';

  @override
  String get stepTwistThree => 'Trzy rogi skręcone';

  @override
  String get stepTwistAll => 'Wszystkie cztery skręcone';

  @override
  String get stepF2lWhiteUp => 'Biały do góry';

  @override
  String get stepF2lWhiteUpBody =>
      'Róg z białym do góry nie wejdzie od razu. Podnieś slot, obróć górę dwa razy i opuść slot: teraz biały patrzy w bok, a róg i krawędź tworzą parę. Potem wstaw parę.';

  @override
  String get stepF2lSplit => 'Róg i krawędź osobno';

  @override
  String get stepF2lSplitBody =>
      'Jeśli róg i jego krawędź leżą na górze osobno, połącz je przed wstawieniem. Użyj pustego slotu: podnieś go, obróć górę, by zbliżyć oba elementy, i opuść. Gdy leżą obok siebie jako para, wstaw je.';

  @override
  String get stepF2lStuck => 'Element utknął w slocie';

  @override
  String get stepF2lStuckBody =>
      'Róg lub krawędź, które utknęły w slocie albo są w parze z niewłaściwym elementem, trzeba najpierw wyjąć. Podnieś element na górę krótkim ruchem wstawiania, potem złóż parę i wstaw ją jak każdą inną.';

  @override
  String get stepOllNoneUp => 'Żaden żółty róg u góry';

  @override
  String get stepOllNoneUpBody =>
      'Żaden róg nie pokazuje żółtego na górze? Obracaj górę, aż przedni lewy róg będzie miał żółty skierowany w lewo, i wykonaj Sune. Policz ponownie i ustaw do następnego Sune: pojedynczy róg z żółtym na górze idzie z przodu po lewej.';

  @override
  String get stepOllTwoUp => 'Dwa żółte rogi u góry';

  @override
  String get stepOllTwoUpBody =>
      'Dwa rogi pokazują żółty na górze? Obracaj górę, aż przedni lewy róg będzie miał żółty skierowany do ciebie, i wykonaj Sune. Policz ponownie i powtórz; najwyżej trzy Sune.';

  @override
  String get stepPllDiagonal => 'Bez świateł';

  @override
  String get stepPllDiagonalBody =>
      'Brak świateł z każdej strony oznacza, że zamieniają się dwa rogi po przekątnej: zrób Y-perm z dowolnej strony. Potem sprawdź krawędzie: jeśli nie są gotowe, dokończ je U-perm.';

  @override
  String get stepPllUTwice => 'Krawędzie w złą stronę';

  @override
  String get stepPllNoEdge => 'Żadna krawędź nie pasuje';

  @override
  String get stepBigCenterBar => 'Zbuduj środek';

  @override
  String get stepBigCenterBarBody =>
      'Połącz dwa pasujące elementy środka w pasek, wsuń go na jego ścianę wewnętrzną warstwą, obróć górę i cofnij warstwę. Zbuduj jeden środek, potem przeciwny, a potem cztery dookoła.';

  @override
  String get stepLastTwoCenters => 'Dwa ostatnie środki';

  @override
  String get stepLastTwoCentersBody =>
      'Gdy zostały tylko dwa środki, zamieniaj między nimi całe paski: podnieś pasek wewnętrzną warstwą, obróć górę o pół obrotu i opuść go z powrotem. Pozostałe cztery środki zostają ułożone.';

  @override
  String get stepEdgeFlipped => 'Odwrócone skrzydełko';

  @override
  String get stepEdgeFlippedBody =>
      'Czasem pasujące skrzydełko jest odwrócone: jego kolory patrzą w złą stronę i elementy się nie łączą. Najpierw odwróć tę krawędź w miejscu Obracaczem skrzydełek, a potem łącz jak zwykle: warstwa, zamiana, warstwa z powrotem.';

  @override
  String get stepParityCorners => 'Dwa rogi zamienione';

  @override
  String get stepParityCornersBody =>
      'Tylko dwa górne rogi wyglądają na zamienione i nic więcej? To też PLL parity. Trzymaj je z przodu, wykonaj naprawę zamiany krawędzi, obróć górę, by przeszły w prawo, i dokończ T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'Krawędź w kolorach $piece siedzi w złym slocie środkowej warstwy. Wsuń tam dowolną górną krawędź, by ją wypchnąć, potem ustaw ją i wstaw między $a i $b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Żaden żółty róg nie patrzy w górę. Obróć górę tak, by przedni lewy róg pokazywał żółty po lewej, z kolorem $front przodem do siebie, i wykonaj Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Dwa żółte rogi patrzą w górę. Obróć górę tak, by przedni lewy róg pokazywał żółty w twoją stronę, z kolorem $front przodem do siebie, i wykonaj Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Trzy krawędzie obróciły się w złą stronę. Trzymaj gotową stronę z tyłu i wykonaj U-perm jeszcze raz.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'Skrzydełko w kolorach $piece jest odwrócone i jeszcze się nie połączy. Odwróć krawędź w miejscu Obracaczem skrzydełek, potem połącz: warstwa, zamiana, warstwa z powrotem.';
  }

  @override
  String get cueParityCorners =>
      'Zamaskowane PLL parity: tylko dwa rogi wyglądają na zamienione. Trzymaj je z przodu, wykonaj naprawę zamiany krawędzi i dokończ obrotem góry oraz T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'Krawędź w kolorach $piece jest w złym slocie. Wsuń tam dowolną górną krawędź, by ją wypchnąć.';
  }

  @override
  String get chunkEdgeFlip => 'Obracacz skrzydełek';

  @override
  String get holdPillHint =>
      'Stuknij, aby obrócić kostkę 3D z powrotem do tego widoku';

  @override
  String get algorithmPractice => 'Ćwicz algorytm';

  @override
  String get algorithmPracticeAgain => 'Ćwicz jeszcze raz';

  @override
  String lessonExampleDone(int index) {
    return 'Przykład $index gotowy — świetna robota!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Ćwiczenie $index gotowe — brawo!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Wyjmuje przedni prawy róg i wkłada go z powrotem: czteroruchowy wzór, na którym opiera się większość algorytmów.';

  @override
  String get algoPurposeRightTrigger =>
      'Sprowadza róg znad przedniego prawego miejsca do dolnej warstwy; powtarzaj, aż będzie ułożony.';

  @override
  String get algoPurposeLeftTrigger =>
      'Sprowadza róg znad przedniego lewego miejsca do dolnej warstwy; powtarzaj, aż będzie ułożony.';

  @override
  String get algoPurposeDownTrigger =>
      'Obraca w miejscu górny przedni prawy róg; powtarzaj, aż jego żółty kolor będzie u góry.';

  @override
  String get algoPurposeEdgeRight =>
      'Wstawia górną przednią krawędź w prawe miejsce środkowej warstwy.';

  @override
  String get algoPurposeEdgeLeft =>
      'Wstawia górną przednią krawędź w lewe miejsce środkowej warstwy.';

  @override
  String get algoPurposeYellowCross =>
      'Odwraca górne krawędzie, zmieniając żółtą kropkę, literę L lub linię w żółty krzyż.';

  @override
  String get algoPurposeSune =>
      'Obraca naraz trzy górne rogi i kończy żółtą ścianę, nie psując niższych warstw.';

  @override
  String get algoPurposeEdgeSwap =>
      'Zamienia przednią i lewą górną krawędź, a reszta żółtego krzyża zostaje na miejscu.';

  @override
  String get algoPurposeCornerCycle =>
      'Przesuwa trzy górne rogi po okręgu, a przedni prawy róg zostaje na miejscu.';

  @override
  String get algoPurposeTPerm =>
      'Zamienia dwa sąsiednie górne rogi (i dwie górne krawędzie), nie ruszając niższych warstw.';

  @override
  String get algoPurposeTPermTwo =>
      'Zamienia dwa sąsiednie górne rogi, nie ruszając dolnej warstwy.';

  @override
  String get algoPurposeYPerm =>
      'Zamienia dwa górne rogi leżące po przekątnej (i dwie górne krawędzie), nie ruszając niższych warstw.';

  @override
  String get algoPurposeYPermTwo =>
      'Zamienia dwa górne rogi leżące po przekątnej, nie ruszając dolnej warstwy.';

  @override
  String get algoPurposeUPerm =>
      'Przesuwa trzy górne krawędzie po okręgu, a wszystkie cztery rogi zostają na miejscu.';

  @override
  String get algoPurposeCenterBar =>
      'Wsuwa pasek elementów środka z góry do przedniego środka, a potem cofa warstwę na miejsce.';

  @override
  String get algoPurposeCenterCycle =>
      'Przestawia po okręgu trzy elementy środka, by wstawić brakujący bez psucia gotowych środków.';

  @override
  String get algoPurposeEdgePair =>
      'Łączy dwa pasujące kawałki krawędzi w jedną krawędź i odkłada ją, nie ruszając środków.';

  @override
  String get algoPurposeEdgeLast =>
      'Paruje dwie ostatnie krawędzie naraz, a środki pozostają ułożone.';

  @override
  String get algoPurposeEdgeFlip =>
      'Odwraca w miejscu przednią prawą krawędź, by jej kawałki mogły się sparować.';

  @override
  String get algoPurposeOllParity =>
      'Odwraca jedną jedyną górną krawędź, czego na 3×3 nigdy nie ma (parzystość OLL).';

  @override
  String get algoPurposeFiveParity =>
      'Naprawia ostatnią krawędź 5×5, która nie chce się sparować, zamieniając jej dwa zewnętrzne kawałki.';

  @override
  String get algoPurposePllParity =>
      'Zamienia przednią i tylną górną krawędź, czego na 3×3 nie da się zrobić (parzystość PLL).';
}
