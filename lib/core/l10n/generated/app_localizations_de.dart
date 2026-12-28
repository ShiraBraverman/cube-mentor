// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Scanne, löse und meistere jeden Würfel vom 2×2 bis zum 6×6.';

  @override
  String get chooseCubeSize => 'Wähle deinen Würfel';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Einsteiger';

  @override
  String get cubeLevel3 => 'Klassiker';

  @override
  String get cubeLevel4 => 'Fortgeschritten';

  @override
  String get cubeLevel5 => 'Experte';

  @override
  String get cubeLevel6 => 'Meister';

  @override
  String get carouselPrevious => 'Vorheriger Würfel';

  @override
  String get carouselNext => 'Nächster Würfel';

  @override
  String get chooseMode => 'Was möchtest du tun?';

  @override
  String get modePlayground => '3D-Spielwiese';

  @override
  String get modePlaygroundDesc =>
      'Drehe Ebenen, verdrehe den Würfel und spiele Züge in 3D ab.';

  @override
  String get modeScanSolve => 'Scannen & lösen';

  @override
  String get modeScanSolveDesc =>
      'Scanne deinen Würfel mit der Kamera und erhalte eine Lösung.';

  @override
  String get modeAcademy => 'Akademie';

  @override
  String get modeAcademyDesc =>
      'Lerne Schritt für Schritt mit interaktiven Lektionen.';

  @override
  String get language => 'Sprache';

  @override
  String get languageSearch => 'Sprache suchen';

  @override
  String get languageNoResults => 'Keine Sprache passt zu deiner Suche.';

  @override
  String playgroundTitle(int size) {
    return '$size×$size-Spielwiese';
  }

  @override
  String get scramble => 'Verdrehen';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get undo => 'Rückgängig';

  @override
  String get speed => 'Tempo';

  @override
  String get xray => 'Röntgen: durch den Würfel sehen';

  @override
  String get prime => 'Gegen';

  @override
  String get wide => 'Breit';

  @override
  String layer(int index) {
    return 'Ebene $index';
  }

  @override
  String get cubeRotations => 'Drehungen';

  @override
  String get play => 'Abspielen';

  @override
  String get pause => 'Pause';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Züge',
      one: '1 Zug',
      zero: 'Keine Züge',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Gelöst';

  @override
  String get scrambled => 'Verdreht';

  @override
  String get orbitHint =>
      'Ziehe an einer Reihe, um sie zu drehen · Ziehe am Hintergrund, um die Ansicht zu drehen';

  @override
  String get notationPad => 'Zugtasten';

  @override
  String get solve => 'Lösen';

  @override
  String get solving => 'Wird gelöst…';

  @override
  String get solveFast => 'Schnell lösen';

  @override
  String get solveLearn => 'Schritt für Schritt lernen';

  @override
  String get solveModeGuided => 'Geführt (3 Ebenen)';

  @override
  String get solveModeFast => 'Schnell (optimal)';

  @override
  String solveUnavailable(int size) {
    return 'Der $size×$size-Löser kommt mit einem späteren Update.';
  }

  @override
  String get solveAlreadySolved => 'Der Würfel ist bereits gelöst.';

  @override
  String solveFailed(String reason) {
    return 'Dieser Würfel lässt sich nicht lösen ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'Die Lösungs-Engine ist auf diesem Gerät nicht verfügbar.';

  @override
  String get solveComplete => 'Gelöst! Super gemacht.';

  @override
  String solveSummary(int count) {
    return '$count Züge';
  }

  @override
  String get nextMove => 'Nächster Zug';

  @override
  String get previousMove => 'Vorheriger Zug';

  @override
  String get halfTurnHalfway =>
      'Gut, schon halb geschafft! Dreh sie noch einmal in dieselbe Richtung für eine Doppeldrehung (180°).';

  @override
  String get wideTurnInner =>
      'Super! Wische jetzt die angrenzende innere Ebene, um die breite Drehung abzuschließen.';

  @override
  String get wideTurnOuter =>
      'Super! Wische jetzt die angrenzende äußere Ebene, um die breite Drehung abzuschließen.';

  @override
  String get wideTurnMore =>
      'Super! Wische die Ebenen weiter nacheinander dem Pfeil nach, um die breite Drehung abzuschließen.';

  @override
  String get guideSwipeHint =>
      'Wische die Ebene unter dem Pfeil in Pfeilrichtung oder tippe auf Weiter.';

  @override
  String get guideRotateHint =>
      'Drehe den ganzen Würfel wie vom Pfeil gezeigt: Tippe auf Weiter.';

  @override
  String get guideWrongMove =>
      'Nicht dieser Zug, nichts passiert! Folge dem markierten Pfeil.';

  @override
  String get guideExit => 'Anleitung beenden';

  @override
  String get colorWhite => 'weiß';

  @override
  String get colorYellow => 'gelb';

  @override
  String get colorGreen => 'grün';

  @override
  String get colorBlue => 'blau';

  @override
  String get colorRed => 'rot';

  @override
  String get colorOrange => 'orange';

  @override
  String get phaseOptimal2x2 => 'Optimale Lösung';

  @override
  String get phaseKociemba1 => 'Phase 1 · Steine orientieren';

  @override
  String get phaseKociemba2 => 'Phase 2 · Würfel fertigstellen';

  @override
  String get phaseLblCross => 'Weißes Kreuz';

  @override
  String get phaseLblCorners => 'Ecken der ersten Ebene';

  @override
  String get phaseLblMiddle => 'Kanten der mittleren Ebene';

  @override
  String get phaseLblYellowCross => 'Gelbes Kreuz';

  @override
  String get phaseLblYellowEdges => 'Kanten des gelben Kreuzes ausrichten';

  @override
  String get phaseLblYellowCorners => 'Gelbe Ecken platzieren';

  @override
  String get phaseLblYellowCornersOrient => 'Gelbe Ecken drehen';

  @override
  String get crownFirst => 'Erste Ebene';

  @override
  String get crownSecond => 'Zweite Ebene';

  @override
  String get crownThird => 'Dritte Ebene';

  @override
  String get crownFirstGoal => 'Weiße Seite und erste Ebene';

  @override
  String get crownSecondGoal => 'Mittlere Ebene';

  @override
  String get crownThirdGoal => 'Gelbe Seite und letzte Ebene';

  @override
  String get subStepGoal11 =>
      'Baue ein weißes Kreuz, bei dem jede weiße Kante auch zur benachbarten Mitte passt.';

  @override
  String get subStepGoal12 =>
      'Setze die 4 weißen Ecken in ihre passenden Plätze und mach so die weiße Seite und die ganze erste Ebene fertig.';

  @override
  String get subStepGoal21 =>
      'Setze die 4 Kanten der mittleren Ebene ein, ohne die erste Ebene zu zerstören.';

  @override
  String get subStepGoal31 => 'Baue ein gelbes Kreuz auf der letzten Ebene.';

  @override
  String get subStepGoal32 =>
      'Tausche die Kanten des gelben Kreuzes, bis jede zu ihrer seitlichen Mitte passt.';

  @override
  String get subStepGoal33 =>
      'Bringe die 4 gelben Ecken an ihre richtigen Plätze, auch wenn sie noch verdreht sind.';

  @override
  String get subStepGoal34 =>
      'Drehe jede gelbe Ecke an ihrem Platz, bis alle Aufkleber passen und der Würfel gelöst ist.';

  @override
  String get explainOptimal2x2 =>
      'Die kürzestmögliche Lösung, gefunden durch Durchsuchen aller 2×2-Stellungen.';

  @override
  String get explainKociemba1 =>
      'Orientiere alle Steine und bringe die Kanten der mittleren Ebene in die mittlere Ebene.';

  @override
  String get explainKociemba2 =>
      'Beende nur mit U, D und halben Drehungen, die diese Orientierung erhalten.';

  @override
  String get explainLblOrient =>
      'Drehe den ganzen Würfel so, dass die weiße Mitte nach unten zeigt.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Bringe die Kante $piece nach unten neben die weiße Mitte, passend zur Seitenfarbe.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Gänseblümchen: Bring die Kante $piece nach oben um die gelbe Mitte, Weiß nach oben, als Blütenblatt.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Dreh die obere Ebene, bis das Blütenblatt $piece genau über der Mitte seiner Seitenfarbe steht.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Dreh diese Seite zweimal (180°), um die Kante $piece auf die weiße Mitte zu bringen: ein weiterer Arm des weißen Kreuzes.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'Die Ecke $piece steckt an der falschen Stelle. Hole sie mit R U R\' U\' nach oben.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Drehe die obere Ebene, bis die Ecke $piece über ihrem Platz steht.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Wiederhole R U R\' U\', bis die Ecke $piece an ihrem Platz sitzt.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'Die Kante $piece ist in der mittleren Ebene, aber falsch. Hole sie nach oben heraus.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Drehe die obere Ebene, bis die Seitenfarbe der Kante $piece zu ihrer Mitte passt.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Setze die Kante $piece nach rechts ein: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Setze die Kante $piece nach links ein: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Drehe die obere Ebene, um die gelbe Form für den nächsten Algorithmus auszurichten.';

  @override
  String get explainLblYellowCrossAlg =>
      'Baue das gelbe Kreuz mit F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Drehe die obere Ebene, bis die gelben Kanten zu ihren Mitten passen.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Tausche gelbe Kanten mit R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Bringe die gelben Ecken mit U R U\' L\' U R\' U\' L an ihre Plätze.';

  @override
  String get explainLblNextCorner =>
      'Drehe die obere Ebene, um die nächste ungelöste gelbe Ecke nach vorne rechts zu bringen.';

  @override
  String get explainLblCornerTwist =>
      'Wiederhole R\' D\' R D, bis Gelb nach oben zeigt. Die untere Ebene ordnet sich am Ende von selbst.';

  @override
  String get explainLblFinalAlign =>
      'Drehe die obere Ebene, um den Würfel fertigzustellen.';

  @override
  String scanTitle(int size) {
    return '$size×$size scannen';
  }

  @override
  String get scanManualInput => 'Farben von Hand eingeben';

  @override
  String get scanUseCamera => 'Mit der Kamera scannen';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Seite $current von $total';
  }

  @override
  String get faceUp => 'Obere Seite';

  @override
  String get faceRight => 'Rechte Seite';

  @override
  String get faceFront => 'Vordere Seite';

  @override
  String get faceDown => 'Untere Seite';

  @override
  String get faceLeft => 'Linke Seite';

  @override
  String get faceBack => 'Hintere Seite';

  @override
  String get scanHintFront =>
      'Halte den Würfel mit einer beliebigen Seite zu dir. Das ist deine Vorderseite: Behalte beim Scannen dieselbe Seite oben.';

  @override
  String get scanHintRight =>
      'Drehe den ganzen Würfel von vorne aus einmal nach links, sodass dich die rechte Seite ansieht.';

  @override
  String get scanHintBack =>
      'Drehe den ganzen Würfel von vorne aus zweimal nach links.';

  @override
  String get scanHintLeft =>
      'Drehe den ganzen Würfel von vorne aus einmal nach rechts.';

  @override
  String get scanHintUp =>
      'Kippe von vorne aus die Oberseite zu dir, sodass sie zur Kamera zeigt.';

  @override
  String get scanHintDown =>
      'Kippe von vorne aus die Unterseite zu dir, sodass sie zur Kamera zeigt.';

  @override
  String get scanAlignHint =>
      'Zeig eine ganze Seite, Aufnahme erfolgt automatisch';

  @override
  String get scanCapture => 'Seite aufnehmen';

  @override
  String get scanGlareTip =>
      'Spiegelung erkannt: Neige den Würfel etwas oder halte dein Handy darüber, um das Deckenlicht abzuschirmen.';

  @override
  String get scanDimTip =>
      'Zu dunkel: Geh an einen helleren Ort oder schalte die Taschenlampe ein.';

  @override
  String get scanTorch => 'Taschenlampe';

  @override
  String get scanGuideLabel =>
      'Scan-Anleitung: Gescannte Seiten sind farbig. Tippe auf eine gescannte Seite, um sie neu zu scannen.';

  @override
  String get scanTapToRescan =>
      'Tippe auf eine gescannte Seite, um sie erneut zu scannen.';

  @override
  String get scanCameraMissing =>
      'Auf diesem Gerät wurde keine Kamera gefunden.';

  @override
  String get scanCameraDenied =>
      'Der Kamerazugriff wurde verweigert. Du kannst die Farben trotzdem von Hand eingeben.';

  @override
  String get scanCameraFailed => 'Die Kamera konnte nicht gestartet werden.';

  @override
  String get scanAllGood => 'Alle Aufkleber sehen richtig aus.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufkleber sehen falsch aus',
      one: '1 Aufkleber sieht falsch aus',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Irgendetwas stimmt nicht';

  @override
  String scanIssueColors(int count) {
    return 'Jede Farbe muss genau $count-mal vorkommen.';
  }

  @override
  String get scanIssueCenters => 'Zwei Mitten haben dieselbe Farbe.';

  @override
  String get scanIssuePieces =>
      'Prüfe die blinkenden Aufkleber: Ihre Farben passen nicht zusammen.';

  @override
  String get scanIssueTwist =>
      'Prüfe die blinkenden Aufkleber: Eine Ecke sieht verdreht aus.';

  @override
  String get scanIssueFlip =>
      'Prüfe die blinkenden Aufkleber: Eine Kante sieht gekippt aus.';

  @override
  String get scanIssueParity =>
      'Prüfe die blinkenden Aufkleber: Zwei Steine sehen vertauscht aus.';

  @override
  String get scanIssueUnavailable =>
      'Die Farbprüfung ist auf diesem Gerät nicht verfügbar.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Aufkleber waren schwer zu erkennen: Wirf kurz einen Blick darauf.',
      one:
          'Ein Aufkleber war schwer zu erkennen: Wirf kurz einen Blick darauf.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Tippe auf einen Aufkleber, um die Farbe zu ändern · Lange drücken für die Palette';

  @override
  String get scanRescanFace => 'Seite neu scannen';

  @override
  String get scanCancelRescan => 'Zurück zu den Farben';

  @override
  String get scanPaletteTitle => 'Farbe wählen';

  @override
  String get scanOpen3d => 'In 3D öffnen';

  @override
  String get scanRestart => 'Neu beginnen';

  @override
  String get modeTimer => 'Speed-Timer';

  @override
  String get modeTimerDesc =>
      'Scrambles, Inspektion, Durchschnitte und Bestzeiten.';

  @override
  String get modeDaily => 'Tägliche Herausforderung';

  @override
  String get modeDailyDesc =>
      'Jeden Tag ein neuer Scramble. Halte deine Serie am Leben.';

  @override
  String get modePatterns => 'Musterbibliothek';

  @override
  String get modePatternsDesc => 'Schachbrett, Superflip und mehr, in 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-Tage-Serie',
      one: '1-Tage-Serie',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Akademie';

  @override
  String academyProgress(int done, int total) {
    return '$done von $total Lektionen abgeschlossen';
  }

  @override
  String get lessonAdvanced => 'Fortgeschritten';

  @override
  String get lessonNext => 'Weiter';

  @override
  String get lessonPrevious => 'Zurück';

  @override
  String get lessonFinish => 'Lektion abschließen';

  @override
  String get lessonComplete => 'Lektion abgeschlossen!';

  @override
  String get lessonNextLesson => 'Nächste Lektion';

  @override
  String get lessonBackToAcademy => 'Zurück zur Akademie';

  @override
  String get lessonTryIt =>
      'Du bist dran: Wische die Ebene, die der Pfeil zeigt, oder tippe auf Weiter.';

  @override
  String get lessonLookAround =>
      'Ziehe am Hintergrund, um den Würfel von allen Seiten zu sehen.';

  @override
  String holdPrompt(String top, String front) {
    return 'Halte den Würfel mit der Mitte $top oben und der Mitte $front zu dir.';
  }

  @override
  String get trackBeginner => '3×3 für Einsteiger: Ebene für Ebene';

  @override
  String get trackCfop => 'Einführung in CFOP';

  @override
  String get trackTwoByTwo => '2×2 für Anfänger';

  @override
  String get trackBigCubes => 'Große Würfel: Reduktion & Parität';

  @override
  String moveSentence(String layer, String direction) {
    return 'Drehe $layer $direction';
  }

  @override
  String get moveFaceR => 'die rechte Seite';

  @override
  String get moveFaceL => 'die linke Seite';

  @override
  String get moveFaceU => 'die obere Seite';

  @override
  String get moveFaceD => 'die untere Seite';

  @override
  String get moveFaceF => 'die vordere Seite';

  @override
  String get moveFaceB => 'die hintere Seite';

  @override
  String moveLayerInner(int depth, String face) {
    return 'Ebene $depth von $face aus';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth Ebenen tief)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'die Ebenen $near–$far von $face aus';
  }

  @override
  String get moveLayerMiddle => 'die mittlere Ebene';

  @override
  String get moveDirUp => 'nach oben';

  @override
  String get moveDirDown => 'nach unten';

  @override
  String get moveDirLeft => 'nach links';

  @override
  String get moveDirRight => 'nach rechts';

  @override
  String get moveDirClockwise => 'im Uhrzeigersinn';

  @override
  String get moveDirCounter => 'gegen den Uhrzeigersinn';

  @override
  String get moveDirBackClockwise => 'im Uhrzeigersinn, von hinten gesehen';

  @override
  String get moveDirBackCounter =>
      'gegen den Uhrzeigersinn, von hinten gesehen';

  @override
  String get moveDirHalf => 'um eine halbe Drehung (zweimal)';

  @override
  String get moveRotateX => 'Kippe den ganzen Würfel: Vorne wandert nach oben';

  @override
  String get moveRotateXPrime =>
      'Kippe den ganzen Würfel: Vorne wandert nach unten';

  @override
  String get moveRotateX2 =>
      'Dreh den ganzen Würfel um: Vorne wandert nach hinten';

  @override
  String get moveRotateY => 'Drehe den ganzen Würfel: Vorne wandert nach links';

  @override
  String get moveRotateYPrime =>
      'Drehe den ganzen Würfel: Vorne wandert nach rechts';

  @override
  String get moveRotateY2 =>
      'Drehe den ganzen Würfel halb herum: Hinten kommt nach vorne';

  @override
  String get moveRotateZ =>
      'Rolle den ganzen Würfel im Uhrzeigersinn: Oben wandert nach rechts';

  @override
  String get moveRotateZPrime =>
      'Rolle den ganzen Würfel gegen den Uhrzeigersinn: Oben wandert nach links';

  @override
  String get moveRotateZ2 =>
      'Stell den ganzen Würfel auf den Kopf: Oben wandert nach unten';

  @override
  String get phaseReductionCenters => 'Mitten';

  @override
  String get phaseReductionEdges => 'Kanten paaren';

  @override
  String get phaseReductionEdgeParity => 'Kantenparität';

  @override
  String get phaseReductionOllParity => 'OLL-Parität';

  @override
  String get phaseReductionPllParity => 'PLL-Parität';

  @override
  String get explainReductionCenterBlock =>
      'Ebenendrehungen, die mehrere Mittelsteine auf einmal an ihren Platz bringen.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Bringe einen Mittelstein $piece mit einem 3-Zyklus auf seine Seite, ohne fertige Mitten zu stören.';
  }

  @override
  String get explainReductionParityCenters =>
      'Baue die Mitten wieder auf, die die Paritätsdrehung verschoben hat.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Füge die Teile der Kante $piece mit einem 3-Zyklus zusammen; die Mitten bleiben gelöst.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Die letzten Kanten lassen sich nicht allein mit 3-Zyklen paaren (Kantenparität). Eine Drehung einer inneren Ebene behebt das.';

  @override
  String get explainReductionOllParity =>
      'OLL-Parität: Eine Kante ist gekippt, was auf einem 3×3 unmöglich ist. Dieser Algorithmus kippt sie zurück.';

  @override
  String get explainReductionPllParity =>
      'PLL-Parität: Zwei Kanten sind vertauscht, was auf einem 3×3 unmöglich ist. Dieser Algorithmus tauscht sie zurück.';

  @override
  String get patternsTitle => 'Musterbibliothek';

  @override
  String get patternsHint =>
      'Tippe auf ein Muster, um es anzusehen, und mach es dann auf deinem eigenen Würfel nach.';

  @override
  String get patternCheckerboard => 'Schachbrett';

  @override
  String get patternCubeInCube => 'Würfel im Würfel';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Punkte';

  @override
  String get patternCross => 'Kreuz';

  @override
  String get patternPython => 'Python';

  @override
  String get phasePattern => 'Muster bauen';

  @override
  String get explainPatternStep =>
      'Mach jeden Zug auf deinem eigenen Würfel nach. Tippe auf Lösen, um ihn wiederherzustellen.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Speed-Timer';

  @override
  String get timerHoldToStart => 'Gedrückt halten, dann zum Start loslassen';

  @override
  String get timerReleaseToStart => 'Zum Start loslassen';

  @override
  String get timerTapToStop => 'Zum Stoppen irgendwo tippen';

  @override
  String get timerInspectionToggle => '15 s Inspektion';

  @override
  String get timerLoadingScramble => 'Scramble wird erstellt…';

  @override
  String get timerPb => 'Bestzeit';

  @override
  String get timerSolves => 'Lösungen';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Löschen';

  @override
  String get timerHistory => 'Verlauf';

  @override
  String get timerNoSolves =>
      'Noch keine Lösungen. Verdrehe deinen Würfel und los!';

  @override
  String get timerNewPb => 'Neue Bestzeit!';

  @override
  String get timerClearHistory => 'Verlauf löschen';

  @override
  String get timerScrambleHint =>
      'Weiß oben, Grün vorne halten, dann verdrehen:';

  @override
  String get dailyTitle => 'Tägliche Herausforderung';

  @override
  String dailyFor(String date) {
    return 'Herausforderung vom $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Beste Serie: $count';
  }

  @override
  String get dailyDone => 'Für heute geschafft! Komm morgen wieder.';

  @override
  String get dailyNotDone =>
      'Löse den heutigen Scramble, um deine Serie zu halten.';

  @override
  String get dailySolveVirtual => 'Am 3D-Würfel lösen';

  @override
  String get dailyTimeIt => 'Am eigenen Würfel stoppen';

  @override
  String get dailyHint => 'Tipp';

  @override
  String dailyHintText(String moves) {
    return 'Beginne mit dem weißen Kreuz: $moves';
  }

  @override
  String get dailyHintFailed => 'Gerade ist kein Tipp verfügbar.';

  @override
  String get lessonBasics => 'Lerne den Würfel kennen';

  @override
  String get lessonBasicsDesc => 'Steine, Seiten und Zugnamen.';

  @override
  String get stepBasicsPieces => 'Drei Arten von Steinen';

  @override
  String get stepBasicsPiecesBody =>
      'Mitten bewegen sich nie und geben jeder Seite ihre Farbe. Kanten haben zwei Farben, Ecken drei. Lösen heißt, jede Kante und jede Ecke neben die passenden Mitten zu bringen.';

  @override
  String get stepBasicsFaces => 'Sechs Seitenbuchstaben';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F und B stehen für die rechte, linke, obere, untere, vordere und hintere Seite. Ein Buchstabe allein bedeutet eine Vierteldrehung im Uhrzeigersinn, als würdest du direkt auf diese Seite schauen.';

  @override
  String get stepBasicsPrime => 'Gegen- und Doppeldrehungen';

  @override
  String get stepBasicsPrimeBody =>
      'Ein Apostroph (R\') dreht in die andere Richtung, gegen den Uhrzeigersinn. Eine 2 (U2) ist eine halbe Drehung: zwei Vierteldrehungen.';

  @override
  String get stepCrossGoal => 'Das Ziel';

  @override
  String get stepCrossGoalBody =>
      'Halte Gelb oben und Grün zu dir. Sammle zuerst die vier weißen Kanten um die gelbe Mitte, Weiß nach oben, wie Blütenblätter einer Blume. Dann kommt jede nach unten zur weißen Mitte, ihre Seitenfarbe passend zur Mitte daneben.';

  @override
  String get stepCrossTop => 'Kante oben';

  @override
  String get stepCrossTopBody =>
      'Eine weiße Kante oben mit Weiß nach oben ist ein Blütenblatt des Gänseblümchens. Dreh die obere Ebene, bis ihre Seitenfarbe genau über der gleichfarbigen Mitte steht, dann dreh diese Seite zweimal (180°), um sie auf die weiße Mitte zu bringen.';

  @override
  String get stepCrossMiddle => 'Kante in der Mitte';

  @override
  String get stepCrossMiddleBody =>
      'Eine Kante, die in der mittleren Ebene steckt, kommt zuerst hoch: ihre Seite hoch, die obere Ebene aus dem Weg, die Seite zurück, damit gesetzte Steine bleiben. Jetzt ist sie ein Blütenblatt oben: ausrichten und die Seite zweimal drehen.';

  @override
  String get stepCornersInsert => 'Über ihrem Platz';

  @override
  String get stepCornersInsertBody =>
      'Dreh die obere Ebene, bis die weiße Ecke genau über ihrem Platz steht, zwischen den zwei Mitten ihrer Seitenfarben. Hier reichen eine obere Drehung und R U\' R\': U bringt die Ecke über den Platz, R U\' R\' setzt sie mit Weiß nach unten ein.';

  @override
  String get stepCornersRepeat => 'Weiß zeigt nach oben';

  @override
  String get stepCornersRepeatBody =>
      'Halte den Platz vorne rechts und wiederhole R U R\' U\', bis Weiß unten ist: einmal, wenn Weiß nach rechts zeigt, dreimal nach oben, fünfmal zu dir. Oben sieht es dabei wild aus; das ordnet sich von selbst.';

  @override
  String get stepMiddleRight => 'Kante nach rechts';

  @override
  String get stepMiddleRightBody =>
      'Such eine obere Kante ohne Gelb. Dreh die obere Ebene, bis ihre Vorderfarbe zur Mitte vor dir passt. Passt ihre obere Farbe zur rechten Mitte, schick sie nach rechts: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Kante nach links';

  @override
  String get stepMiddleLeftBody =>
      'Passt ihre obere Farbe stattdessen zur linken Mitte, nimm die Spiegelung: U\' L\' U L U F U\' F\'. Die weiße Ebene kommt jedes Mal ganz zurück.';

  @override
  String get stepYellowCross => 'Ein Algorithmus';

  @override
  String get stepYellowCrossBody =>
      'Schau nur auf die gelben Kanten oben. Halte ein L hinten links und eine Linie von links nach rechts, dann F R U R\' U\' F\'. Die Linie braucht ihn einmal, das L zweimal, der Punkt bis zu dreimal.';

  @override
  String get stepYellowEdges => 'Kanten ausrichten';

  @override
  String get stepYellowEdgesBody =>
      'Dreh die obere Ebene, bis zwei Kanten zu ihren Mitten passen. Ist eine hinten und eine rechts, tauscht R U R\' U R U2 R\' U die vordere und die linke Kante.';

  @override
  String get stepPlaceCorners => 'Einmal kreiseln';

  @override
  String get stepPlaceCornersBody =>
      'Eine Ecke sitzt richtig, wenn ihre Farben zu den drei Mitten um sie passen, auch verdreht. Halte so eine Ecke vorne rechts: U R U\' L\' U R\' U\' L tauscht die anderen drei im Kreis. Wiederhole, bis alle vier sitzen.';

  @override
  String get stepTwistCorners => 'Zwei Ecken verdreht';

  @override
  String get stepTwistCornersBody =>
      'Mit einer ungelösten Ecke vorne rechts wiederholst du R\' D\' R D paarweise, bis Gelb oben ist; dann dreh nur die obere Ebene für die nächste. Unten sieht bis zur letzten Ecke kaputt aus: weitermachen.';

  @override
  String get lessonCfopIntro => 'Was ist CFOP?';

  @override
  String get lessonCfopIntroDesc => 'Cross, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Vier Phasen';

  @override
  String get stepCfopOverviewBody =>
      'Speedcuber lösen das Kreuz, paaren jede Ecke der ersten Ebene mit ihrer Mittelkante (F2L), orientieren die letzte Ebene (OLL) und permutieren sie schließlich (PLL).';

  @override
  String get stepCfopCross => 'Kreuz in drei Zügen planen';

  @override
  String get stepCfopCrossTwo => 'Kreuz in zwei Zügen planen';

  @override
  String get stepCfopCrossBody =>
      'Bei CFOP wird das Kreuz während der Inspektion geplant und unten in etwa acht Zügen gebaut.';

  @override
  String get lessonF2l => 'F2L-Grundlagen';

  @override
  String get lessonF2lDesc => 'Paare eine Ecke mit ihrer Kante.';

  @override
  String get stepF2lRight => 'Ein Paar einsetzen';

  @override
  String get stepF2lRightBody =>
      'Liegen eine Ecke und ihre Kante oben nebeneinander, bringe sie über ihren Slot und setze sie gemeinsam ein.';

  @override
  String get stepF2lLeft => 'Linkes Paar';

  @override
  String get stepF2lLeftBody =>
      'Derselbe Fall auf der anderen Seite ist die Spiegelung, U\' L\' U L. Mit einer Würfeldrehung (y) kannst du die bequemere Hand nutzen.';

  @override
  String get lessonOll => '2-Look-OLL';

  @override
  String get lessonOllDesc => 'Mach die Oberseite gelb.';

  @override
  String get stepOllSune => 'Eine gelbe Ecke oben';

  @override
  String get stepOllSuneBody =>
      'Mit einer gelben Ecke nach oben vorne links orientiert Sune (R U R\' U R U2 R\') die anderen drei. Die meisten anderen Fälle nutzen Sune und seine Spiegelung.';

  @override
  String get lessonPll => '2-Look-PLL';

  @override
  String get lessonPllDesc => 'Stelle den Würfel fertig.';

  @override
  String get stepPllT => 'T-Perm';

  @override
  String get stepPllTBody =>
      'Die T-Perm tauscht zwei Ecken und zwei Kanten. Nutze sie, um die Ecken zu platzieren: Halte die zwei zu tauschenden Ecken rechts.';

  @override
  String get stepPllU => 'U-Perm';

  @override
  String get stepPllUBody =>
      'Sind die Ecken fertig, verschiebt die U-Perm drei Kanten zyklisch. Halte die fertige Seite hinten.';

  @override
  String get lessonTwoFirst => 'Die weiße Seite bauen';

  @override
  String get lessonTwoFirstDesc => 'Baue eine Seite mit passenden Ecken.';

  @override
  String get stepTwoIntro => 'Nur Ecken';

  @override
  String get stepTwoIntroBody =>
      'Ein 2×2 besteht nur aus acht Ecken: keine Kanten, keine Mitten. Bau unten die weiße Ebene mit passenden Nachbarfarben und löse dann auf einem Weg: Sune für eine gelbe Oberseite, danach T-Perm oder Y-Perm.';

  @override
  String get lessonTwoOll => 'Oben alles gelb';

  @override
  String get lessonTwoOllDesc =>
      'Umdrehen, dann ein lustiger Zug, bis oben alles gelb ist.';

  @override
  String get lessonTwoPbl => 'Die letzten Ecken tauschen';

  @override
  String get lessonTwoPblDesc =>
      'Ein Tauschzug macht den ganzen Würfel fertig.';

  @override
  String get stepTwoAdjacent => 'Benachbarter Tausch';

  @override
  String get stepTwoAdjacentBody =>
      'Scheinwerfer sind zwei gleiche obere Sticker auf einer Seite. Dreh oben, bis die Scheinwerfer links sind, dann liegen die zwei zu tauschenden Ecken rechts, und mach die T-Perm.';

  @override
  String get stepTwoDiagonal => 'Diagonaler Tausch';

  @override
  String get stepTwoDiagonalBody =>
      'Nirgends Scheinwerfer? Dann müssen zwei diagonale Ecken tauschen: Mach die Y-Perm von beliebiger Seite und dreh oben, um alles auszurichten.';

  @override
  String get lessonBigIntro => 'Steine großer Würfel';

  @override
  String get lessonBigIntroDesc => 'Mitten, Flügel und Ebenen.';

  @override
  String get stepBigPieces => 'Keine festen Mitten';

  @override
  String get stepBigPiecesBody =>
      'Beim 4×4 hat jede Seite vier bewegliche Mittelsteine, und jede Kante besteht aus zwei Flügeln. Keine Mitte ist fest, also prüf die Farbreihenfolge an einer Ecke: Weiß gegenüber Gelb, Blau gegenüber Grün, Rot gegenüber Orange.';

  @override
  String get stepBigSlices => 'Breite und innere Drehungen';

  @override
  String get stepSlicesInner => 'Innere Drehungen an zwei Seiten';

  @override
  String get stepBigSlicesBody =>
      'Rw dreht die beiden rechten Ebenen zusammen. 2R dreht nur die zweite Ebene von rechts. Diese Drehungen bewegen Mitten und Flügel.';

  @override
  String get lessonBigCenters => 'Mitten';

  @override
  String get lessonBigCentersDesc => 'Gruppiere die Mittelsteine.';

  @override
  String get stepBigCenterCycle => 'Ein Mitten-3-Zyklus';

  @override
  String get stepBigCenterCycleBody =>
      'Dieser Kommutator bewegt genau drei Mittelsteine und lässt alles andere in Ruhe, also bleiben fertige Mitten fertig. Nimm ihn, wenn ein einzelner Stein nicht in einen Balken will.';

  @override
  String get lessonBigEdges => 'Kanten paaren';

  @override
  String get lessonBigEdgesDesc => 'Füge Flügel zu ganzen Kanten zusammen.';

  @override
  String get lessonBigSolve => 'Den 4×4 wie einen 3×3 lösen';

  @override
  String get lessonBigSolveDesc =>
      'Ebene für Ebene fertig lösen, wie einen 3×3.';

  @override
  String get introGoalBigSolve =>
      'Löse den reduzierten 4×4 wie einen 3×3, Ebene für Ebene, nur mit äußeren Drehungen.';

  @override
  String get introHowBigSolve =>
      'Ab jetzt nur äußere Drehungen, sonst fallen gepaarte Kanten auseinander.\nWeißes Kreuz und Ecken, die mittlere Ebene, dann die gelbe Ebene.\nAm Ende eine gekippte Kante oder zwei vertauschte Teile? Das ist Parität: Die nächste Lektion behebt sie.';

  @override
  String get introHoldBigSolve =>
      'Die Farbe der ersten Ebene unten, genau wie beim 3×3; die Ecke zum Einsetzen vorne rechts.';

  @override
  String get introWhyBigSolve =>
      'Innere Drehungen würden Mittelteile und Kanten wieder trennen; äußere behandeln jeden Block wie ein 3×3-Teil.';

  @override
  String get stepBigAsThree => 'Jetzt ist es ein 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Sind Mittelteile und Kanten fertig, verhält sich der 4×4 wie ein großer 3×3. Nur äußere Drehungen, Ebene für Ebene: weißes Kreuz und Ecken, die mittlere Ebene, dann die gelbe. Der 4×4 hat kein festes Mittelteil: Die 2×2-Mittelblöcke, die du gebaut hast, zeigen die Farbe jeder Seite.';

  @override
  String get stepBigEdgePair => 'Paaren & wiederherstellen';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' richtet zwei passende Flügel aus, R U R\' F R\' F\' R tauscht eine ungepaarte Kante ein, und Uw stellt die Mitten wieder her. Schließ jede Schicht, die du öffnest.';

  @override
  String get lessonBigParity => 'Parität';

  @override
  String get lessonBigParityDesc => 'OLL- und PLL-Parität bei geraden Würfeln.';

  @override
  String get stepBigOllParity => 'OLL-Parität';

  @override
  String get stepBigOllParityBody =>
      'Eine einzelne gekippte Kante gibt es beim 3×3 nicht: Das ist OLL-Parität, kein Fehler. Halte sie vorne in der oberen Ebene und spiel den langen Algorithmus. Er tauscht auch die linke und rechte obere Kante und zwei Ecken; das lösen die letzten 3×3-Schritte.';

  @override
  String get stepBigPllParity => 'PLL-Parität';

  @override
  String get stepBigPllParityBody =>
      'Ganz am Ende zwei vertauschte Kanten, und kein 3×3-Algorithmus passt? Das ist PLL-Parität. Halte sie vorne und hinten in der oberen Ebene: 2R2 U2 2R2 Uw2 2R2 2U2 tauscht sie.';

  @override
  String get introGoalHeading => 'Was ist das Ziel?';

  @override
  String get introHowHeading => 'Wie geht das?';

  @override
  String get introHoldHeading => 'So hältst du ihn';

  @override
  String get introWhyHeading => 'Warum es klappt';

  @override
  String get introStart => 'Verstanden, Schritt für Schritt starten';

  @override
  String get introDontShowAgain => 'Nicht mehr automatisch anzeigen';

  @override
  String get introShowGoal => 'Ziel anzeigen';

  @override
  String get introStateStart => 'Start';

  @override
  String get introStateGoal => 'Ziel';

  @override
  String get introPlayMorph => 'Vom Start bis zum Ziel abspielen';

  @override
  String get introGoalBasics =>
      'Lerne, den Würfel zu lesen: seine Teile, seine sechs Seiten und wie die Zugbuchstaben sie drehen.';

  @override
  String get introGoalCross =>
      'Bau unten ein weißes Kreuz, bei dem jede weiße Kante auch zur Farbe der Mitte daneben passt.';

  @override
  String get introGoalCorners =>
      'Setze die vier weißen Ecken ein, damit die ganze erste Ebene fertig ist: weiße Seite mit passenden Seitenfarben.';

  @override
  String get introGoalMiddle =>
      'Setze die vier Kanten der mittleren Ebene ein, damit die ersten zwei Ebenen gelöst sind.';

  @override
  String get introGoalYellowCross =>
      'Baue oben ein gelbes Kreuz; die Seitenfarben müssen noch nicht passen.';

  @override
  String get introGoalYellowEdges =>
      'Richte jede Kante des gelben Kreuzes an der Farbe des Mittelstücks auf ihrer Seite aus.';

  @override
  String get introGoalYellowCorners =>
      'Bring jede gelbe Ecke an ihren Platz, auch wenn sie noch verdreht ist.';

  @override
  String get introGoalTwistCorners =>
      'Dreh die gelben Ecken richtig herum, damit der ganze Würfel gelöst ist.';

  @override
  String get introGoalCfopIntro =>
      'Lerne den Speedcubing-Plan kennen: Kreuz, die ersten zwei Ebenen, dann die letzte Ebene in zwei Schritten.';

  @override
  String get introGoalF2l =>
      'Setze jede weiße Ecke zusammen mit ihrer Mittelkante ein und löse zwei Ebenen auf einmal.';

  @override
  String get introGoalOll =>
      'Mach die ganze Oberseite mit ein oder zwei Algorithmen gelb.';

  @override
  String get introGoalPll =>
      'Bring die Teile der letzten Ebene an ihren Platz, um den Würfel fertigzustellen.';

  @override
  String get introGoalTwoFirst =>
      'Baue auf dem 2×2 eine komplette weiße Ebene.';

  @override
  String get introGoalTwoOll => 'Mach die ganze Oberseite des 2×2 gelb.';

  @override
  String get introGoalTwoPbl =>
      'Bring die letzten Ecken mit einer T-Perm oder Y-Perm nach Hause und richte die obere Ebene aus, um den 2×2 zu lösen.';

  @override
  String get introGoalBigIntro =>
      'Lerne den 4×4 kennen: Mittelstücke, Kantenpaare und Ecken und die Züge, die sie drehen.';

  @override
  String get introGoalBigCenters =>
      'Sammle die Mittelteile jeder Seite zu einem einfarbigen Block.';

  @override
  String get introGoalBigEdges =>
      'Füge passende Kantenteile zusammen, sodass jede Kante wie eine einzige 3×3-Kante aussieht.';

  @override
  String get introGoalBigParity =>
      'Löse die zwei 4×4-Fälle, die ein 3×3 nie hat: eine gekippte Kante (OLL-Parität) oder zwei vertauschte Kanten (PLL-Parität).';

  @override
  String get introHowBasics =>
      'Mittelstücke bewegen sich nie, sie zeigen die Farbe jeder Seite.\nJeder Buchstabe dreht eine Seite eine Vierteldrehung im Uhrzeigersinn.\nEin Apostroph (\') dreht zurück, eine 2 dreht zweimal.';

  @override
  String get introHoldBasics =>
      'Wie du willst: Die Mitten bewegen sich nicht, also zeigen dir die Farben immer, welche Seite welche ist.';

  @override
  String get introWhyBasics =>
      'Jeder Algorithmus ist nur eine Reihe dieser Buchstaben, also ist das Lesen die erste Fähigkeit.';

  @override
  String get introHowCross =>
      'Bring jede weiße Kante nach oben, Weiß nach oben, rund um die gelbe Mitte, wie Blütenblätter.\nDreh die obere Ebene, bis die Seitenfarbe eines Blütenblatts über der passenden Mitte steht.\nDreh diese Seite zweimal, um es nach unten zu bringen; wiederhole das für alle vier.';

  @override
  String get introHoldCross =>
      'Gelbe Mitte oben, weiße Mitte unten, den ganzen Schritt lang. Dreh die obere Ebene, nicht den Würfel, um ein Blütenblatt auszurichten.';

  @override
  String get introWhyCross =>
      'Zeigt Weiß nach oben, setzen zwei Drehungen der Vorderseite die Kante auf die weiße Mitte, Weiß unten und die Seitenfarbe schon passend.';

  @override
  String get introHowCorners =>
      'Dreh die obere Ebene, bis eine weiße Ecke über ihrem leeren Platz vorne rechts steht.\nWiederhole R U R\' U\': einmal, wenn Weiß nach rechts zeigt, dreimal nach oben, fünfmal zu dir.\nMach dasselbe mit den anderen drei Ecken.';

  @override
  String get introHoldCorners =>
      'Weiß unten, Gelb oben. Die Ecke vorne rechts, direkt über ihrem Platz.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' hebt den Platz an und setzt ihn zurück: Jede Runde dreht die Ecke ein Stück, bis Weiß unten ist, und das Kreuz bleibt immer ganz.';

  @override
  String get introHowMiddle =>
      'Such eine obere Kante ohne Gelb und richte ihre Vorderfarbe an der Mitte darunter aus.\nIhre obere Farbe sagt, wohin sie gehört: rechts oder links.\nSetz sie mit dem 8-Zug-Algorithmus ein; die weiße Ebene kommt jedes Mal zurück.';

  @override
  String get introHoldMiddle =>
      'Weiß unten, Gelb oben. Die Kante vorne, ihre Vorderfarbe passend zur Mitte darunter.';

  @override
  String get introWhyMiddle =>
      'Der Algorithmus hebt den Platz aus dem Weg, schiebt die Kante hinein und bringt die weiße Ebene zurück. Eine Kante mit Gelb gehört nach oben, nie in die Mitte.';

  @override
  String get introHowYellowCross =>
      'Schau nur auf die gelben Kanten oben: Punkt, L oder Linie.\nHalte das L hinten links und die Linie von links nach rechts, dann F R U R\' U\' F\'.\nDie Linie braucht ihn einmal, das L zweimal, der Punkt bis zu dreimal.';

  @override
  String get introHoldYellowCross =>
      'Weiß unten, Gelb oben. Das L hinten links, die Linie von links nach rechts; der Punkt beliebig.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' kippt jedes Mal zwei obere Kanten, ohne die ersten zwei Ebenen anzurühren.';

  @override
  String get introHowYellowEdges =>
      'Dreh die obere Ebene, bis zwei Kanten zu ihren Mitten passen.\nHalte sie hinten und rechts, dann R U R\' U R U2 R\' U.\nLiegen die passenden Kanten gegenüber, mach es zuerst einmal von beliebiger Seite.';

  @override
  String get introHoldYellowEdges =>
      'Gelb oben. Eine passende Kante hinten, die andere rechts.';

  @override
  String get introWhyYellowEdges =>
      'Dieser Algorithmus bewegt nur obere Steine, also kommen die ersten zwei Ebenen immer zurück.';

  @override
  String get introHowYellowCorners =>
      'Eine Ecke sitzt richtig, wenn ihre Farben zu den drei Mitten passen, auch wenn sie verdreht ist.\nHalte eine richtig sitzende Ecke vorne rechts.\nU R U\' L\' U R\' U\' L tauscht die anderen drei im Kreis; wiederhole, bis alle passen.';

  @override
  String get introHoldYellowCorners =>
      'Gelb oben. Eine schon richtig sitzende Ecke vorne rechts; gibt es keine, irgendeine.';

  @override
  String get introWhyYellowCorners =>
      'Er tauscht drei Ecken im Kreis und lässt die vorne rechts stehen, also bringt jede Wiederholung mehr Ecken nach Hause.';

  @override
  String get introHowTwistCorners =>
      'Halte eine ungelöste Ecke vorne rechts.\nWiederhole R\' D\' R D paarweise, bis ihr Gelb nach oben zeigt.\nDreh für die nächste nur die obere Ebene; unten kommt mit der letzten Ecke zurück.';

  @override
  String get introHoldTwistCorners =>
      'Gelb oben, die zu drehende Ecke vorne rechts. Zwischen den Ecken nur die obere Ebene drehen, nie den ganzen Würfel.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D dreht die Ecke und bringt unten durcheinander, aber unten kommt zurück, sobald alle Ecken gedreht sind. Wer mittendrin aufhört, lässt es kaputt.';

  @override
  String get introHowCfopIntro =>
      'Kreuz: vier Kanten, geplant während der Inspektion.\nF2L: Jede Ecke geht zusammen mit ihrer Kante hinein.\nOLL macht die Oberseite gelb, dann bringt PLL die Teile an ihren Platz.';

  @override
  String get introHoldCfopIntro =>
      'Speedcuber bauen das Kreuz unten, damit sie beim Drehen schon die nächsten Steine sehen.';

  @override
  String get introWhyCfopIntro =>
      'Eine Ecke mit ihrer Kante zusammen zu lösen spart viele Züge, und Fälle zu erkennen ersetzt Ausprobieren.';

  @override
  String get introHowF2l =>
      'Suche eine Ecke und ihre passende Kante in der oberen Ebene.\nFüge sie über ihrem Slot zu einem Paar zusammen.\nSetz das Paar mit drei oder vier Zügen ein.';

  @override
  String get introHoldF2l =>
      'Kreuz unten. Der Platz des Paares vorne rechts, gespiegelt vorne links.';

  @override
  String get introWhyF2l =>
      'Ein gepaartes Ecke-Kante-Paar geht zusammen hinein, also wachsen zwei Ebenen gleichzeitig statt Stein für Stein.';

  @override
  String get introHowOll =>
      'Zuerst das gelbe Kreuz mit F R U R\' U\' F\'.\nDann die Ecken ausrichten, zum Beispiel mit dem Sune.\nErkenne den Fall am sichtbaren Gelb.';

  @override
  String get introHoldOll =>
      'Gelb oben. Beim Sune kommt die einzige Ecke mit Gelb oben nach vorne links.';

  @override
  String get introWhyOll =>
      'Die letzte Ebene in erst orientieren, dann permutieren zu teilen, hält die Zahl der Algorithmen klein.';

  @override
  String get introHowPll =>
      'Die Oberseite ist bereits ganz gelb.\nDie T-Perm tauscht Ecken, die U-Perm verschiebt drei Kanten.\nLies die Seitenfarben, um den Algorithmus zu wählen.';

  @override
  String get introHoldPll =>
      'Gelb oben. T-Perm: Scheinwerfer links. U-Perm: die fertige Seite hinten.';

  @override
  String get introWhyPll =>
      'Ist oben alles gelb, stimmen nur noch die Plätze der Steine nicht, und ein paar Tausche lösen den Würfel.';

  @override
  String get introHowTwoFirst =>
      'Wähle eine weiße Ecke als Anker, Weiß nach unten.\nBring jede weitere Ecke über ihren Platz vorne rechts.\nWiederhole R U R\' U\', bis sie mit passenden Seitenfarben einrastet.';

  @override
  String get introHoldTwoFirst =>
      'Weiß unten. Der leere Platz vorne rechts, seine Ecke direkt darüber in der oberen Ebene.';

  @override
  String get introWhyTwoFirst =>
      'Ein 2×2 hat keine Mitten: Die erste Ecke legt die Farben ihrer Nachbarn fest, also zählen die Seitenfarben, nicht nur Weiß.';

  @override
  String get introHowTwoOll =>
      'Zähle die Ecken, deren Gelb nach oben zeigt.\nBei einer: Halte sie vorne links und mach den Sune: R U R\' U R U2 R\'.\nZähle neu und wiederhole; höchstens drei Sunes.';

  @override
  String get introHoldTwoOll =>
      'Weiß unten, Gelb oben. Vor jedem Sune die Ecke mit Gelb oben vorne links.';

  @override
  String get introWhyTwoOll =>
      'Der Sune dreht die oberen Ecken, ohne die weiße Ebene zu zerstören; neu zählen sagt dir, wie du ihn als Nächstes hältst.';

  @override
  String get introHowTwoPbl =>
      'Such Scheinwerfer: zwei gleiche obere Sticker auf einer Seite.\nScheinwerfer auf einer Seite: nach links drehen und T-Perm.\nKeine Scheinwerfer: Y-Perm von beliebiger Seite, dann oben ausrichten.';

  @override
  String get introHoldTwoPbl =>
      'Weiß unten, Gelb oben. T-Perm: Scheinwerfer links. Y-Perm: beliebige Seite zu dir.';

  @override
  String get introWhyTwoPbl =>
      'Ist oben gelb, stimmen nur noch die Plätze der Ecken: Die T-Perm tauscht zwei Nachbarn, die Y-Perm zwei diagonale.';

  @override
  String get introHowBigIntro =>
      'Kein Mittelstück ist fest: Vier Mittelteile bilden die Farbe jeder Seite.\nBreite Züge wie Rw drehen zwei Ebenen auf einmal.\nInnere Züge wie 2R drehen nur eine innere Scheibe.';

  @override
  String get introHoldBigIntro =>
      'Anfangs wie du willst: Beim 4×4 ist keine Mitte fest, du entscheidest, wo jede Farbe hinkommt.';

  @override
  String get introWhyBigIntro =>
      'Die Reduktion fasst Mitten und Kantensteine zusammen, damit der große Würfel wie ein 3×3 lösbar wird.';

  @override
  String get introHowBigCenters =>
      'Prüfe zuerst die Farbreihenfolge an einer Ecke.\nBau zwei gegenüberliegende Mitten, dann die anderen vier.\nInnere Schichten verschieben Mittelsteine; mach jede geöffnete Schicht wieder zu.';

  @override
  String get introHoldBigCenters =>
      'Die Seite, die du baust, vorne; fertige Mitten links und rechts aus dem Weg.';

  @override
  String get introWhyBigCenters =>
      'Eine Schicht verschiebt Mitten, und das Zurückdrehen stellt die fertigen wieder her, also ändert sich nur der gewünschte Stein.';

  @override
  String get introHowBigEdges =>
      'Such die zwei Flügel mit denselben zwei Farben.\nRichte sie vorne aus und verbinde sie mit Uw\'.\nTausch eine ungepaarte Kante ein, dann bringt Uw die Mitten zurück.';

  @override
  String get introHoldBigEdges =>
      'Die Kante, die du paarst, in den vorderen Schichten; fertige Kanten oben und unten geparkt.';

  @override
  String get introWhyBigEdges =>
      'Uw\' schiebt die Mitten weg, damit zwei Flügel sich treffen; Uw bringt sie zurück, und deine Arbeit bleibt.';

  @override
  String get introHowBigParity =>
      'Löse den 4×4 wie einen 3×3, bis es hakt.\nEine gekippte Kante: der lange OLL-Paritätsalgorithmus.\nZwei vertauschte Kanten: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'Letzte Ebene oben. OLL-Parität: die gekippte Kante vorne. PLL-Parität: die vertauschten Kanten vorne und hinten.';

  @override
  String get introWhyBigParity =>
      'Flügel können in Lagen geraten, die ein 3×3 nie erreicht; diese Algorithmen drehen innere Schichten, um genau das rückgängig zu machen.';

  @override
  String get dirFaceR => 'Rechte Seite';

  @override
  String get dirFaceL => 'Linke Seite';

  @override
  String get dirFaceU => 'Obere Reihe';

  @override
  String get dirFaceD => 'Untere Reihe';

  @override
  String get dirFaceF => 'Vorderseite';

  @override
  String get dirFaceB => 'Rückseite';

  @override
  String get dirMiddle => 'Mittlere Scheibe';

  @override
  String get dirWholeCube => 'Ganzer Würfel';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, Ebene $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, $depth Ebenen tief';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, Ebenen $near–$far';
  }

  @override
  String get dirUp => 'Nach oben';

  @override
  String get dirDown => 'Nach unten';

  @override
  String get dirLeft => 'Nach links';

  @override
  String get dirRight => 'Nach rechts';

  @override
  String get dirClockwise => 'Im Uhrzeigersinn';

  @override
  String get dirCounter => 'Gegen den Uhrzeigersinn';

  @override
  String get dirBackClockwise => 'Im Uhrzeigersinn, von hinten gesehen';

  @override
  String get dirBackCounter => 'Gegen den Uhrzeigersinn, von hinten gesehen';

  @override
  String get dirHalf => 'Doppeldrehung (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Schritt für Schritt verdrehen';

  @override
  String get dailyScrambleGuide => '3D-Verdrehanleitung';

  @override
  String get dailyShowMoves => 'Züge als Text anzeigen';

  @override
  String get dailyHideMoves => 'Züge als Text ausblenden';

  @override
  String get dailyScrambleGuideTitle => 'Verdrehanleitung';

  @override
  String get phaseDailyScramble => 'Verdrehe den heutigen Würfel';

  @override
  String get explainDailyScramble =>
      'Starte mit einem gelösten Würfel, Weiß oben und Grün vorne, und mach jede Drehung an deinem echten Würfel nach.';

  @override
  String get stageCenters => 'Mittelblöcke bauen';

  @override
  String get stageEdges => 'Äußere & innere Kanten paaren';

  @override
  String get stageParity => 'Parität auflösen';

  @override
  String get stageCrown1 => 'Erste Ebene (weiß)';

  @override
  String get stageCrown2 => 'Zweite Ebene';

  @override
  String get stageCrown3 => 'Dritte Ebene (gelb)';

  @override
  String get stageOrient => 'Teile ausrichten';

  @override
  String get stageFinish => 'Würfel fertigstellen';

  @override
  String get stageAsThree => 'Wie einen 3×3 lösen';

  @override
  String get stageTwoByTwo => 'Den 2×2 lösen';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Stufe $number von $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Alle Stufen geschafft. Super!';

  @override
  String get trackFiveByFive => '5×5 Professor’s Cube';

  @override
  String get trackSixBySix => '6×6-Würfel';

  @override
  String get lessonFiveIntro => 'Lerne den 5×5 kennen';

  @override
  String get lessonFiveIntroDesc =>
      'Feste Mitten, Mittelbalken, Mittelkanten und Flügel.';

  @override
  String get introGoalFiveIntro =>
      'Lerne den 5×5 kennen: feste Mitten, Mittelbalken, Mittelkanten und Flügel.';

  @override
  String get introHowFiveIntro =>
      'Das mittlere Teil jeder Seite bewegt sich nie.\nJede Kante ist ein Mittelteil mit zwei Flügeln.\nInnere Scheiben bewegen Teile, ohne die Außenseite zu berühren.';

  @override
  String get introHoldFiveIntro =>
      'Wie du willst: Beim 5×5 bewegt sich die Mitte jeder Seite nie, sie zeigt also ihre Farbe.';

  @override
  String get introWhyFiveIntro =>
      'Die festen Mitten legen das Farbschema fest, also kann man die Mitten nicht falsch anordnen.';

  @override
  String get lessonFiveCenters => '5×5-Mitten';

  @override
  String get lessonFiveCentersDesc => 'Baue jede Mitte aus Dreierbalken.';

  @override
  String get introGoalFiveCenters =>
      'Baue auf jeder Seite einen einfarbigen 3×3-Mittelblock.';

  @override
  String get introHowFiveCenters =>
      'Fang beim festen Mittelstein an: Er gibt die Farbe vor.\nBau Dreierbalken und schieb sie mit einer inneren Schicht hinein.\nDer Zug, der den Balken bringt, stellt auch die fertige Mitte wieder her.';

  @override
  String get introHoldFiveCenters =>
      'Die Mitte, die du baust, vorne oder oben; fertige Mitten unten, links oder rechts aus dem Weg.';

  @override
  String get introWhyFiveCenters =>
      'Schicht rein, oben drehen, Schicht zurück: Die Schicht, die den Balken bringt, stellt auch die fertigen Mitten wieder her.';

  @override
  String get lessonFiveEdges => '5×5-Kanten';

  @override
  String get lessonFiveEdgesDesc =>
      'Verbinde zwei Flügel mit ihrer Mittelkante.';

  @override
  String get introGoalFiveEdges =>
      'Verbinde jede Mittelkante mit ihren zwei Flügeln, damit alle 12 Kanten wie ein Stück aussehen.';

  @override
  String get introHowFiveEdges =>
      'Setz vorne jeden Flügel an seine Mittelkante.\nInnere Schicht drehen, ungelöste Kante eintauschen, zurückdrehen.\nFür die letzten Kanten: Schicht, Kippen, Schicht.';

  @override
  String get introHoldFiveEdges =>
      'Die Kante, die du baust, vorne; fertige Kanten in der oberen und unteren Ebene verstaut.';

  @override
  String get introWhyFiveEdges =>
      'Die innere Schicht öffnen und schließen verbindet Flügel, während Mitten und verstaute Kanten zurückkommen.';

  @override
  String get lessonFiveSolve => 'Den 5×5 wie einen 3×3 lösen';

  @override
  String get lessonFiveSolveDesc =>
      'Ebene für Ebene fertig lösen, wie einen 3×3.';

  @override
  String get introGoalFiveSolve =>
      'Löse den reduzierten 5×5 wie einen 3×3, Ebene für Ebene, nur mit äußeren Drehungen.';

  @override
  String get introHowFiveSolve =>
      'Ab jetzt nur äußere Drehungen, sonst zerfallen gepaarte Kanten.\nWeißes Kreuz und Ecken, mittlere Ebene, dann die gelbe Ebene.\nDie festen Mittelsteine zeigen jede Seitenfarbe.';

  @override
  String get introHoldFiveSolve =>
      'Die Farbe der ersten Ebene unten, genau wie beim 3×3; die Ecke zum Einsetzen vorne rechts.';

  @override
  String get introWhyFiveSolve =>
      'Innere Drehungen würden Mitten und Kanten wieder trennen; äußere behandeln jeden Block wie einen 3×3-Stein.';

  @override
  String get lessonFiveParity => '5×5-Kantenparität';

  @override
  String get lessonFiveParityDesc =>
      'Repariere die Kante mit vertauschten Flügeln.';

  @override
  String get introGoalFiveParity =>
      'Korrigiere die eine Kante, deren zwei äußere Flügel vertauscht sind: die einzige Parität des 5×5.';

  @override
  String get introHowFiveParity =>
      'Sie zeigt sich als letzte Kante, die gekippt aussieht.\nSpiel einmal die lange Korrektur mit inneren Schichten.\nEin 5×5 hat keine PLL-Parität.';

  @override
  String get introHoldFiveParity =>
      'Letzte Ebene oben, die Kante mit vertauschten Flügeln vorne in der oberen Ebene.';

  @override
  String get introWhyFiveParity =>
      'Beim 5×5 können nur die zwei äußeren Flügel einer Kante tauschen, also reicht ein Algorithmus.';

  @override
  String get lessonSixIntro => 'Lerne den 6×6 kennen';

  @override
  String get lessonSixIntroDesc =>
      'Keine festen Mitten und vier Teile pro Kante.';

  @override
  String get introGoalSixIntro =>
      'Lerne den 6×6 kennen: sechzehn Mittelteile pro Seite und vier Teile pro Kante.';

  @override
  String get introHowSixIntro =>
      'Keine Mitte ist fest: Du wählst die Farben beim Bauen.\nJede Kante hat äußere und innere Flügel.\nBreite Drehungen bewegen bis zu drei Ebenen.';

  @override
  String get introHoldSixIntro =>
      'Anfangs wie du willst: Wie der 4×4 hat der 6×6 keine feste Mitte.';

  @override
  String get introWhySixIntro =>
      'Wenn du einen 4×4 und einen 5×5 löst, ist der 6×6 dieselbe Reduktion mit größeren Blöcken.';

  @override
  String get lessonSixCenters => '6×6-Mitten';

  @override
  String get lessonSixCentersDesc => 'Baue 4×4-Mitten aus Viererbalken.';

  @override
  String get introGoalSixCenters =>
      'Baue auf jeder Seite einen einfarbigen 4×4-Mittelblock.';

  @override
  String get introHowSixCenters =>
      'Prüfe zuerst die Farbreihenfolge an einer Ecke: Keine Mitte ist fest.\nBau Viererbalken und schieb sie zusammen.\nBei den letzten zwei Mitten einzelne Steine bewegen: Schicht, oben, zurück.';

  @override
  String get introHoldSixCenters =>
      'Die Seite, die du baust, vorne; fertige Mitten links, rechts oder unten.';

  @override
  String get introWhySixCenters =>
      'Balken verbinden sich über innere Schichten, und jede wird zurückgedreht, also bleiben fertige Mitten ganz.';

  @override
  String get lessonSixEdges => '6×6-Kanten';

  @override
  String get lessonSixEdgesDesc => 'Sammle die vier Teile jeder Kante.';

  @override
  String get introGoalSixEdges =>
      'Sammle die vier Teile jeder Kante, damit der 6×6 zwölf saubere Kanten hat.';

  @override
  String get introHowSixEdges =>
      'Richte vorne die äußeren und inneren Flügel einer Kante aus.\nDie tiefe breite Schicht bringt eine Kante hinein und hinaus.\nZerstöre nie eine fertige Kante, um einen Stein freizubekommen.';

  @override
  String get introHoldSixEdges =>
      'Die Kante, die du baust, vorne; fertige Kanten oben und unten geparkt.';

  @override
  String get introWhySixEdges =>
      'Die tiefe breite Drehung schiebt die Mitten weg, damit Flügel sich treffen, und bringt sie dann zurück.';

  @override
  String get lessonSixSolve => 'Den 6×6 wie einen 3×3 lösen';

  @override
  String get lessonSixSolveDesc =>
      'Ebene für Ebene fertig lösen, wie einen 3×3.';

  @override
  String get introGoalSixSolve =>
      'Löse den reduzierten 6×6 wie einen 3×3, Ebene für Ebene, nur mit äußeren Drehungen.';

  @override
  String get introHowSixSolve =>
      'Ab jetzt nur äußere Drehungen: Eine Schicht würde Mitte oder Kante trennen.\nDeine gebauten Mitten zeigen jede Seitenfarbe.\nWeißes Kreuz und Ecken, mittlere Ebene, dann die gelbe Ebene.';

  @override
  String get introHoldSixSolve =>
      'Die Farbe der ersten Ebene unten, genau wie beim 3×3; die Ecke zum Einsetzen vorne rechts.';

  @override
  String get introWhySixSolve =>
      'Äußere Drehungen bewegen jede 4×4-Mitte und jede Kante als einen Stein, genau wie beim 3×3.';

  @override
  String get lessonSixParity => '6×6-Parität';

  @override
  String get lessonSixParityDesc =>
      'Eine gekippte Kante oder zwei vertauschte Kanten.';

  @override
  String get introGoalSixParity =>
      'Behebe die zwei 6×6-Fälle, die ein 3×3 nie hat: eine gekippte Kante oder zwei vertauschte Kanten.';

  @override
  String get introHowSixParity =>
      'Löse wie einen 3×3, bis es hakt.\nEine gekippte Kante: die lange Korrektur mit 3Rw.\nZwei vertauschte Kanten: die kurze Korrektur mit inneren Doppeldrehungen.';

  @override
  String get introHoldSixParity =>
      'Letzte Ebene oben. Die gekippte Kante vorne; bei zwei vertauschten Kanten vorne und hinten.';

  @override
  String get introWhySixParity =>
      'Wie beim 4×4 kann ein 6×6 mit einer gekippten oder zwei vertauschten Kanten enden; Algorithmen mit inneren Schichten beheben das und lassen den Rest stehen.';

  @override
  String get stepFivePieces => 'Die Teile des 5×5';

  @override
  String get stepFivePiecesBody =>
      'Der mittlere Stein jeder Seite bewegt sich nie, also kann das Farbschema nicht falsch werden. Um ihn liegen acht Mittelsteine: Eck- und Kantenmitten tauschen nie die Art. Jede Kante ist ein Mittelstück mit zwei Flügeln.';

  @override
  String get stepFiveSlices => 'Drei Arten von Drehungen';

  @override
  String get stepFiveSlicesBody =>
      'Eine äußere Drehung dreht eine Seite. Eine breite Drehung dreht die Seite samt der Ebene dahinter. Eine innere Scheibendrehung dreht nur eine Ebene im Inneren: So tauschen Teile ihren Platz, ohne die Außenseite zu berühren.';

  @override
  String get stepFiveCenterBar => 'Mittelbalken';

  @override
  String get stepFiveCenterBarBody =>
      'Bau eine Reihe aus drei passenden Mittelsteinen, schieb sie mit einer inneren Schicht hinein, dreh oben und schieb zurück: Der Zug, der den Balken bringt, stellt auch die fertige Mitte wieder her. Drei Balken sind eine Mitte.';

  @override
  String get stepFiveCenterSwap => 'Tauschen ohne Zerstören';

  @override
  String get stepFiveCenterSwapBody =>
      'Um ein einzelnes Mittelteil zu bewegen: innere Scheibe drehen, oben drehen, Scheibe zurück, oben zurück. Fertige Mitten kehren jedes Mal zurück.';

  @override
  String get stepFiveEdgePair => 'Flügel an die Mittelkante';

  @override
  String get stepFiveEdgePairBody =>
      'Richte vorne einen Flügel neben seiner passenden Mittelkante aus, dreh die innere Schicht runter, tausch mit einem kurzen Trigger eine ungelöste Kante ein und dreh die innere Schicht zurück.';

  @override
  String get stepFiveEdgeLast => 'Die letzten Kanten';

  @override
  String get stepFiveEdgeLastBody =>
      'Keine freie Kante mehr zum Eintauschen? Dann Schicht, Kippen, Schicht: eine breite Drehung, ein kurzer Trigger und die breite Drehung zurück paaren die letzten Kanten, ohne fertige zu zerstören.';

  @override
  String get stepFiveAsThree => 'Jetzt ist es ein 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Mit fertigen Mitten und Kanten verhält sich der 5×5 wie ein großer 3×3. Nur äußere Drehungen, Ebene für Ebene: weißes Kreuz und Ecken, die mittlere Ebene, dann die gelbe Ebene. Ein 5×5 hat keine PLL-Parität.';

  @override
  String get stepFiveEdgeParity => 'Flügel der letzten Kante tauschen';

  @override
  String get stepFiveEdgeParityBack => 'Kaputte Kante hinten';

  @override
  String get stepFiveEdgeParityBody =>
      'Manchmal sind bei der letzten Kante die zwei äußeren Flügel vertauscht, sie sieht gekippt aus: die einzige Parität des 5×5. Halte sie vorne in der oberen Ebene und spiel einmal den Algorithmus mit inneren Schichten; alles andere kehrt zurück.';

  @override
  String get stepSixPieces => 'Die Teile des 6×6';

  @override
  String get stepSixPiecesBody =>
      'Wie der 4×4 hat der 6×6 keine feste Mitte: Sechzehn Mittelsteine bilden jede Seitenfarbe, also prüf zuerst die Farbreihenfolge an einer Ecke. Jede Kante hat vier Flügel: zwei äußere und zwei innere.';

  @override
  String get stepSixSlices => 'Tiefere Ebenen drehen';

  @override
  String get stepSixSlicesBody =>
      'Breite Drehungen bewegen zwei oder drei Ebenen von einer Seite. Innere Scheiben auf der zweiten oder dritten Ebene sind die Werkzeuge für Mitten und Kanten.';

  @override
  String get stepSixCenterBar => 'Viererbalken';

  @override
  String get stepSixCenterBarBody =>
      'Bau Reihen aus vier passenden Mittelsteinen und schieb sie mit inneren Schichten nebeneinander, jede Schicht wieder zurück, bis die Seite ein einfarbiger 4×4-Block ist.';

  @override
  String get stepSixCenterSwap => 'Ein Teil nach dem anderen';

  @override
  String get stepSixCenterSwapBody =>
      'Dritte Schicht drehen, oben drehen, zurück, oben zurück: Ein Mittelstein wandert, und fertige Mitten kommen zurück. Nimm das für die letzten zwei Mitten, wenn kein Balken passt.';

  @override
  String get stepSixEdgePair => 'Vier Teile, eine Kante';

  @override
  String get stepSixEdgePairBody =>
      'Sammle die vier Flügel einer Kante vorne mit der tiefen breiten Schicht, tausch mit einem kurzen Trigger eine ungelöste Kante ein und dreh die breite Schicht zurück.';

  @override
  String get stepSixEdgeLast => 'Die letzten Kanten';

  @override
  String get stepSixEdgeLastBody =>
      'Paare die letzten Kanten mit einem kurzen Trigger zwischen einer tiefen breiten Drehung und ihrer Umkehr, damit fertige Kanten gepaart bleiben. Zerstöre nie eine fertige Kante, um einen Stein freizubekommen.';

  @override
  String get stepSixAsThree => 'Jetzt ist es ein 3×3';

  @override
  String get stepSixAsThreeBody =>
      'Mit 4×4-Mitten und gepaarten Kanten löst du den 6×6 wie einen 3×3, Ebene für Ebene, nur mit äußeren Drehungen. Eine gekippte oder zwei vertauschte Kanten am Ende sind Parität, kein Fehler.';

  @override
  String get stepSixOllParity => 'Eine gekippte Kante';

  @override
  String get stepSixOllParityBody =>
      'Eine einzelne Kante, die in der letzten Ebene gekippt aussieht, ist Parität. Halte sie vorne in der oberen Ebene und spiel die lange Korrektur: Sie kippt alle vier Flügel, tauscht auch die linke und rechte obere Kante und lässt die ersten zwei Ebenen unberührt.';

  @override
  String get stepSixPllParity => 'Zwei vertauschte Kanten';

  @override
  String get stepSixPllParityBody =>
      'Sehen ganz am Ende zwei Kanten vertauscht aus, halte sie vorne und hinten in der oberen Ebene und spiel die kurze Korrektur mit inneren Doppeldrehungen: Alle vier Flügel beider Kanten tauschen.';

  @override
  String get stepSixWingRule => 'Vier Flügel oder zwei?';

  @override
  String get stepSixWingRuleBody =>
      'Eine 6×6-Kante besteht aus 4 Flügeln. Bevor du eine gekippt aussehende Kante korrigierst, schau genau hin: Sind alle 4 Flügel gekippt, nimm die normale 3-Ebenen-OLL-Parität; sind nur die 2 inneren Flügel gekippt, nimm die Innenflügel-Parität. Der Würfel zeigt den Innenflügel-Fall.';

  @override
  String get stepSixInnerWingParity => 'Zwei innere Flügel gekippt';

  @override
  String get stepSixInnerWingParityBody =>
      'Hier sind die äußeren Flügel der vorderen oberen Kante in Ordnung, nur die 2 inneren Flügel sind gekippt. Halte diese Kante vorne in der oberen Ebene und dreh nur die dritten Scheiben (3R, 3L): Die inneren Flügel kippen zurück, der Rest des Würfels bleibt gelöst.';

  @override
  String get stageTwoFirstLayer => 'Untere Ebene bauen';

  @override
  String get stageTwoTopColor => 'Oberseite einfarbig machen';

  @override
  String get stageTwoFinish => 'Ecken fertigstellen';

  @override
  String get explainTwoFirstLayer =>
      'Vervollständige die untere Ebene: Ihre vier Ecken passen zueinander und zu den Seitenfarben.';

  @override
  String get explainTwoTopColor =>
      'Dreh, bis alle vier Aufkleber oben dieselbe Farbe haben, ohne die untere Ebene zu zerstören.';

  @override
  String get explainTwoFinish =>
      'Bring die letzten Ecken an ihren Platz, um den Würfel fertigzustellen.';

  @override
  String get tabSolve => 'Lösen';

  @override
  String get tabScan => 'Scannen';

  @override
  String get tabAcademy => 'Akademie';

  @override
  String get tabTrain => 'Training';

  @override
  String get openCubeSolver => '3D-Würfel & Löser öffnen';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Training';

  @override
  String get trainSubtitle => 'Verbessere jeden Tag deine Fähigkeiten.';

  @override
  String get settings => 'Einstellungen';

  @override
  String get settingsSoundHaptics => 'Ton & Vibration';

  @override
  String get settingsSoundHapticsDesc =>
      'Klicks und Vibrationen beim Drehen des Würfels.';

  @override
  String get settingsAnimationSpeed => 'Standard-Animationstempo';

  @override
  String get settingsAnimationSpeedDesc =>
      'Wie schnell sich der Würfel dreht, wenn Züge abgespielt werden.';

  @override
  String get settingsResetProgress => 'Fortschritt zurücksetzen';

  @override
  String get settingsResetProgressDesc =>
      'Löscht abgeschlossene Akademie-Lektionen und deine Tagesserie.';

  @override
  String get resetProgressTitle => 'Gesamten Fortschritt zurücksetzen?';

  @override
  String get resetProgressBody =>
      'Deine abgeschlossenen Lektionen und deine Tagesserie werden gelöscht. Das lässt sich nicht rückgängig machen.';

  @override
  String get resetProgressDone => 'Fortschritt zurückgesetzt.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get settingsPrivacyAds => 'Datenschutz & Werbung';

  @override
  String get settingsPrivacyAdsDesc =>
      'Prüfe oder ändere deine Einwilligung zu Werbung.';

  @override
  String get playbackPrevious => 'Zurück';

  @override
  String get playbackNext => 'Weiter';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Zügen gelöst!',
      one: 'In 1 Zug gelöst!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Gestalte die nächste Version mit';

  @override
  String get feedbackBody =>
      'Du möchtest eine Funktion vorschlagen oder die nächste Version von CubeMentor mitgestalten? Schreib uns an:';

  @override
  String get feedbackEmailCopied =>
      'Keine E-Mail-App gefunden – die Adresse wurde in die Zwischenablage kopiert.';

  @override
  String get adWatchToUnlock => 'Werbung ansehen';

  @override
  String get adLoading => 'Kurzes Video wird geladen …';

  @override
  String get adRewardNotEarned =>
      'Sieh dir das ganze Video an, um freizuschalten.';

  @override
  String get adUnavailableFreePass =>
      'Gerade ist kein Video verfügbar – diesmal kostenlos freigeschaltet.';

  @override
  String get settingsPrivacyAdsError =>
      'Die Datenschutzoptionen konnten nicht geöffnet werden. Versuch es später noch einmal.';

  @override
  String get celebrateAnon => 'Stark!';

  @override
  String get celebrateCubeSolved => 'Würfel gelöst!';

  @override
  String get celebrateDailyDone => 'Tages-Challenge geschafft!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit Züge',
      one: '$count / 1 Zug',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Jede Verdrehung lässt sich in höchstens $limit Zügen lösen',
      one: 'Jede Verdrehung lässt sich in höchstens 1 Zug lösen',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Jetzt nicht';

  @override
  String get settingsColorScheme => 'Farbschema des Würfels';

  @override
  String get colorSchemeWestern => 'Westlich';

  @override
  String get colorSchemeJapanese => 'Japanisch';

  @override
  String get colorSchemeWesternDesc =>
      'Weiß gegenüber Gelb, Blau gegenüber Grün';

  @override
  String get colorSchemeJapaneseDesc =>
      'Weiß gegenüber Blau, Gelb gegenüber Grün';

  @override
  String dailyYourTime(String time) {
    return 'Deine Zeit: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Du hast $seconds Sekunden, um den Würfel anzusehen. Tippe, um den Countdown zu starten.';
  }

  @override
  String get timerInspectTapReady => 'Tippe, sobald du bereit bist zu lösen';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Die Inspektion lief über $seconds s, die Uhr startete von selbst: +2 s Strafe';
  }

  @override
  String timerAvgOf(int count) {
    return 'Schnitt aus $count';
  }

  @override
  String get timerAvgNote =>
      'Schnitte lassen die beste und schlechteste Zeit weg';

  @override
  String get timerPbSub => 'Beste Einzelzeit';

  @override
  String get timerPlus2Caption => '+2 s Strafe';

  @override
  String get timerDnfCaption => 'Nicht beendet (DNF)';

  @override
  String get timerDeleteCaption => 'Diesen Solve löschen';

  @override
  String get patternBullsEye => 'Zielscheibe';

  @override
  String get patternFramedCenter => 'Gerahmte Mitte';

  @override
  String get patternBlockCheckerboard => 'Block-Schachbrett';

  @override
  String get patternCubeInCubeInCube => 'Würfel im Würfel im Würfel';

  @override
  String get patternUnionJack => 'Union Jack';

  @override
  String get patternKilt => 'Kilt';

  @override
  String get patternSixTs => 'Sechs T';

  @override
  String get patternTwinPeaks => 'Zwillingsgipfel';

  @override
  String get patternSpiral => 'Spirale';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Mittelpunkte';

  @override
  String get patternStripes => 'Streifen';

  @override
  String get patternAnaconda => 'Anakonda';

  @override
  String get patternZigzag => 'Zickzack';

  @override
  String get patternFourSpots => 'Vier Punkte';

  @override
  String get patternGreenMamba => 'Grüne Mamba';

  @override
  String get patternPlusMinus => 'Plus minus';

  @override
  String guideStepCounter(int current, int total) {
    return 'Schritt $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Zug $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Zug $current / $total';
  }

  @override
  String get dailyStep1Title => 'Schritt 1: Würfel verdrehen';

  @override
  String get dailyStep2Title => 'Schritt 2: Würfel lösen';

  @override
  String dailyPersonalBest(String time) {
    return 'Persönliche Bestzeit: $time';
  }

  @override
  String get dailyRecentDays => 'Letzte Tage';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-Tage-Serie! Du bist on fire!',
      one: '1-Tage-Serie! Du bist on fire!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Würfel verdreht! Jetzt lös ihn';

  @override
  String get dailyCongratsTitle => 'Glückwunsch!';

  @override
  String dailyCongratsBody(String time) {
    return 'Du hast die heutige Herausforderung in $time gelöst.';
  }

  @override
  String get dailyCongratsDone => 'Zurück zur Herausforderung';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Muster',
      one: '1 Muster',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'Doppelte Drehung · 180°';

  @override
  String get homeAcademy => 'Akademie';

  @override
  String get homePatterns => 'Coole Muster';

  @override
  String get homePractice => 'Timer & Tages-Challenge';

  @override
  String get homeTapToPlay => 'Tippe auf den Würfel, um in 3D zu spielen';

  @override
  String get homeScanSolveDesc => 'Kamera oder manuelle Eingabe';

  @override
  String get homeAcademyDesc => 'Lektionen Schritt für Schritt';

  @override
  String get homePatternsDesc => 'Faszinierende 3D-Muster';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'Die Tages-Challenge wartet';

  @override
  String get scanChoiceSubtitle => 'Wie möchtest du starten?';

  @override
  String get scanChoiceCamera => 'Mit der Kamera scannen';

  @override
  String get scanChoiceCameraDesc =>
      'Zeig der Kamera jede Seite und erhalte die Lösung.';

  @override
  String get academyAllSizes => 'Alle Größen';

  @override
  String homeAcademyProgress(int done, int total) {
    return '$done / $total Lektionen abgeschlossen';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total abgeschlossen';
  }

  @override
  String get lessonStageConcept => 'Idee';

  @override
  String get lessonStageExamples => 'Beispiele';

  @override
  String get lessonStagePractice => 'Praxis';

  @override
  String get lessonStageNext => 'Geschafft!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Stufe $index von $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Beispiel $index von $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Übung $index von $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Direkt weiter mit $lesson.';
  }

  @override
  String get lessonFreePractice => 'Freies Üben';

  @override
  String freePracticeBanner(String topic) {
    return 'Übe frei: Löse den Würfel vom Anfang bis einschließlich $topic!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Drehe die Seite mit der Mitte $face so, wie der Pfeil zeigt. Die Mitte bleibt stehen; nur die Teile um sie herum wandern.';
  }

  @override
  String cueTrigger(String front) {
    return 'Rechte-Hand-Trigger, $front zu dir: rechte Seite hoch, oben nach links, rechte Seite runter, oben zurück nach rechts.';
  }

  @override
  String get cueTriggerBack =>
      'Der sechste Trigger in Folge bringt den Würfel genau in den Ausgangszustand zurück. Sechs ist die magische Zahl!';

  @override
  String cueSliceInner(String face) {
    return 'Drehe nur die innere Scheibe neben der Seite $face. Die Seite selbst bleibt stehen, also teilen sich die Mitten.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Eine breite Drehung: die Seite $face und die Scheibe daneben drehen sich zusammen, wie eine dicke Schicht.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Drehe den ganzen Würfel so, dass die Mitte $top oben ist und die Mitte $front zu dir zeigt.';
  }

  @override
  String get cueTurnTop =>
      'Drehe nur die obere Ebene, wie der Pfeil zeigt, um den nächsten Algorithmus vorzubereiten.';

  @override
  String get cueAlignTop =>
      'Letzter Zug: Drehe die obere Ebene, bis die Farben passen. Fertig!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'Die Kante $piece ist in der oberen Ebene. Drehe oben, bis sie genau über der Mitte $center steht, dann drehe diese Seite zweimal, um sie nach unten zu bringen.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'Die Kante $piece steckt in der mittleren Ebene. Hebe sie nach oben, richte sie über der Mitte $center aus und bring sie nach unten.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'Die Kante $piece sitzt richtig, ist aber gekippt: Ihr Weiß zeigt zur Seite. Nimm sie heraus und bring sie mit Weiß nach oben nach oben, dann setz sie neben der Mitte $center ein.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'Im CFOP-Stil darf auch die Unterseite drehen. Setze die Kante $piece ein und drehe unten, bis sie zur Mitte $center passt.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Drehe oben, bis die Ecke $piece genau über ihrem Platz steht, zwischen den Seiten $a und $b. Wiederhole den Rechte-Hand-Trigger, bis sie richtig gedreht hineinfällt.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'Die Ecke $piece sitzt in ihrem Platz, ist aber verdreht. Ein Trigger holt sie heraus (eine gelbe Ecke rückt nach); wiederhole über demselben Platz, bis sie mit Weiß unten zurückkommt. Dreh nicht den Würfel hinterher.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Drehe oben, bis die Kante $piece an der Mitte $a ausgerichtet ist, dann schicke sie nach rechts unten, in den Slot zwischen $a und $b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Drehe oben, bis die Kante $piece an der Mitte $a ausgerichtet ist, dann schicke sie nach links unten, in den Slot zwischen $a und $b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'Die Kante $piece sitzt in ihrem Platz, ist aber gekippt. Setz dort eine gelbe Kante ein, um sie nach oben zu drücken, und setz sie dann neu zwischen $a und $b ein.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Eine gelbe Linie: Drehe oben, bis sie von links nach rechts verläuft, halte $front zu dir und führe den Algorithmus für das gelbe Kreuz aus.';
  }

  @override
  String cueYellowL(String front) {
    return 'Ein gelbes L: Drehe oben, bis das L nach hinten links zeigt, halte $front zu dir und führe den Algorithmus aus. Es wird zur Linie.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Nur die Mitte ist gelb: ein Punkt. Wende den Algorithmus einmal mit $front zu dir an, dann entsteht ein L. Ein Punkt kann drei Runden brauchen, also weitermachen.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Drehe oben, bis die Kante $piece zur Mitte $center passt.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Zwei passende Kanten sind hinten und rechts. Mit $front zu dir führe den Tausch aus: Die vordere und die linke Kante wechseln den Platz.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Die passenden Kanten liegen sich gegenüber. Führe den Tausch einmal mit $front zu dir aus; danach passen zwei benachbarte.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'Die Ecke $piece ist schon an ihrem Platz. Halte sie vorne rechts, $front zu dir, und tausche die anderen drei Ecken im Kreis.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Noch keine gelbe Ecke ist an ihrem Platz. Tausche einmal im Kreis mit $front zu dir; danach sitzt eine Ecke richtig.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Dreh die Ecke $piece vorne rechts: Wiederhole den unteren Trigger paarweise, bis ihr Gelb oben ist. Die unteren Ebenen sehen vorerst durcheinander aus; mit der letzten Ecke kommen sie zurück!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Die Ecke $piece braucht diesmal vier Trigger. Mach weiter: Gelb kommt immer nach zwei oder vier nach oben.';
  }

  @override
  String get cueTwistNext =>
      'Drehe nur die obere Ebene, um die nächste verdrehte Ecke nach vorne rechts zu bringen. Jetzt nicht den ganzen Würfel drehen!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Verbinde oben die Ecke $piece mit der Kante $edge, dann setze das Paar in den Slot zwischen $a und $b ein.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'Die Ecke $piece steckt mit der falschen Kante in ihrem Slot. Hole sie zuerst nach oben, dann bilde das Paar und setze es ein.';
  }

  @override
  String cueOllSune(String front) {
    return 'Mit $front zu dir führe Sune aus, um die gelben Ecken nach oben zu drehen.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Ein Sune hat diesmal nicht gereicht. Drehe oben und führe Sune noch einmal aus, $front zu dir.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Zwei Ecken müssen tauschen. Halte das passende Paar („Scheinwerfer“) links, $front zu dir, und führe die T-Perm aus.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Die Ecken sind fertig. Halte die Kante $piece hinten und tausche die anderen drei Kanten mit der U-Perm im Kreis.';
  }

  @override
  String get cuePllNoEdge =>
      'Noch keine obere Kante passt zu ihrer Mitte. Führe die U-Perm einmal von einer beliebigen Seite aus; danach passt eine.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Zwei benachbarte obere Ecken müssen tauschen. Halte das passende Paar links, $front zu dir, und führe den Tausch aus.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Die zwei zu tauschenden Ecken liegen diagonal. Führe den Diagonaltausch mit $front zu dir aus.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Bring das verirrte Mittelteil $color mit dem Mitten-3-Zyklus nach Hause: Scheibe, oben, Scheibe, dann alles zurück.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Ein ganzer Streifen Mittelteile $color liegt auf der falschen Seite. Hebe ihn mit der Scheibe an, drehe oben und bring ihn nach Hause.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Verbinde die zwei Kantenteile $piece: richte sie aus, drehe die Scheibe, tausche mit den Rechte-Hand-Zügen eine ungepaarte Kante ein und drehe die Scheibe zurück.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Die letzten Kanten: Verbinde die Kante $piece mit dem Algorithmus für die letzten zwei Kanten, der alle fertigen Kanten intakt lässt.';
  }

  @override
  String cueParityOll(String front) {
    return 'OLL-Parität: Eine obere Kante ist gekippt, was beim 3×3 nie passiert. Halte sie vorne, $front zu dir, und wende die Paritätskorrektur vor jedem normalen OLL an.';
  }

  @override
  String get cueParityPll =>
      'PLL-Parität: Zwei obere Kanten sind vertauscht, was beim 3×3 nie passiert. Halte sie vorne und hinten, wende den Paritätstausch an und richte oben aus.';

  @override
  String cueParityFive(String front) {
    return 'Kantenparität: Die zwei äußeren Flügel einer Kante sind vertauscht, die einzige Parität des 5×5. Halte diese Kante vorne, $front zu dir, und wende die Korrektur einmal an.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Innenflügel-Parität: Nur die 2 inneren Flügel der oberen Kante sind gekippt. Halte sie vorne, $front zu dir, und dreh nur die dritten Scheiben.';
  }

  @override
  String get wingRuleAllFour => 'Alle 4 Flügel gekippt';

  @override
  String get wingRuleAllFourFix => '3-Ebenen-OLL-Parität (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Nur die 2 inneren Flügel gekippt';

  @override
  String get wingRuleInnerTwoFix => 'Innenflügel-Parität (3R)';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingStart => 'Los geht’s';

  @override
  String get onboardingWhatTitle => 'Dein Würfel, in Sekunden gelöst.';

  @override
  String get onboardingWhatBody =>
      'Löse, lerne und spiele jeden Würfel von 2×2 bis 6×6.';

  @override
  String get onboardingScanTitle => 'Zielen, scannen, fertig!';

  @override
  String get onboardingScanBody =>
      'Kamera drauf, der 3D-Lösung folgen, fertig.';

  @override
  String get onboardingLearnTitle => 'Lernen in der Akademie';

  @override
  String get onboardingLearnBody =>
      'Kurze Lektionen bringen dich von null zum gelösten Würfel.';

  @override
  String get scanChoiceManualDesc =>
      'Tippe die Farben jeder Seite ein, Aufkleber für Aufkleber.';

  @override
  String get scanChoiceManual => 'Farben manuell eingeben';

  @override
  String get scanTryAgain => 'Erneut versuchen';

  @override
  String get scanEditManually => 'Farben von Hand korrigieren';

  @override
  String get crownExplain =>
      'Eine Ebene ist eine waagerechte Schicht des Würfels: Die erste Ebene ist die weiße unten, die zweite die mittlere und die dritte die gelbe oben.';

  @override
  String get lessonObjectiveHeading => 'Deine Mission';

  @override
  String get dirRowTop => 'Obere Reihe der Vorderseite';

  @override
  String get dirRowBottom => 'Untere Reihe der Vorderseite';

  @override
  String get dirColumnRight => 'Rechte Spalte der Vorderseite';

  @override
  String get dirColumnLeft => 'Linke Spalte der Vorderseite';

  @override
  String get solveChoiceTitle => 'Wie möchtest du ihn lösen?';

  @override
  String get solveChoiceFastDesc => 'Die kürzeste Lösung, Zug für Zug.';

  @override
  String get solveChoiceGuidedDesc =>
      'Lerne die Ebene-für-Ebene-Methode Schritt für Schritt.';

  @override
  String get guidedSolvedTitle => 'Gelöst!';

  @override
  String get guidedSolvedBody =>
      'Du bist jedem Schritt gefolgt und hast den Würfel gelöst.';

  @override
  String get solveAgain => 'Nochmal lösen';

  @override
  String get backToHome => 'Zurück zum Start';

  @override
  String get dailyStatTime => 'Heutige Zeit';

  @override
  String get dailyStatBest => 'Bestzeit';

  @override
  String get dailyStatStreak => 'Aktuelle Serie';

  @override
  String get dailyStatBestStreak => 'Beste Serie';

  @override
  String get privacyPolicyTitle => 'Datenschutzerklärung';

  @override
  String get settingsPrivacyPolicyDesc =>
      'Was CubeMentor speichert und was die Werbung nutzt.';

  @override
  String get privacyIntro =>
      'CubeMentor funktioniert ohne Konto und ohne eigene Server. Diese Seite erklärt, was auf deinem Gerät bleibt und was unser Werbepartner nutzt.';

  @override
  String get privacyDataTitle => 'Deine Daten bleiben auf deinem Gerät';

  @override
  String get privacyDataBody =>
      'Deine Sprache, Einstellungen, dein Lektionsfortschritt, deine Lösungszeiten und deine tägliche Serie werden nur auf diesem Gerät gespeichert. Wir haben keine Server und erhalten sie daher nie. Beim Deinstallieren der App werden sie gelöscht.';

  @override
  String get privacyCameraTitle => 'Kamera';

  @override
  String get privacyCameraBody =>
      'Die Kamera wird nur verwendet, während du einen Würfel scannst. Die Bilder werden auf deinem Gerät ausgewertet, um die Aufkleberfarben zu erkennen; kein Foto oder Video wird gespeichert oder versendet.';

  @override
  String get privacyAdsTitle => 'Werbung';

  @override
  String get privacyAdsBody =>
      'Die App zeigt Werbung von Google AdMob. Google kann Gerätekennungen und Daten zur Interaktion mit Anzeigen nutzen, um Anzeigen auszuliefern und zu messen, wie in der Datenschutzerklärung von Google beschrieben. Wo es das Gesetz verlangt, wirst du zuerst um Einwilligung gebeten und kannst sie in den Einstellungen ändern.';

  @override
  String get privacyContactTitle => 'Kontakt';

  @override
  String privacyContactBody(String email) {
    return 'Fragen zum Datenschutz? Schreib uns an $email.';
  }

  @override
  String get scanTurnLeftShort => 'Nach links drehen';

  @override
  String get scanTurnRightShort => 'Nach rechts drehen';

  @override
  String get scanTurnDownShort => 'Nach unten kippen';

  @override
  String get scanTurnUpShort => 'Nach oben kippen';

  @override
  String get scanFlipCube => 'Würfel umdrehen (180°)';

  @override
  String get scanHoldStill => 'Stillhalten…';

  @override
  String get scanCaptured => 'Aufgenommen!';

  @override
  String get scanSameFace => 'Diese Seite ist schon gescannt';

  @override
  String get scanPreviewBadge =>
      'Vorschau · endgültige Farben werden nach 6 Seiten geprüft';

  @override
  String get scanRescanThisFace => 'Diese Seite neu scannen';

  @override
  String get scanStartOverTitle => 'Neu beginnen?';

  @override
  String get scanStartOverBody =>
      'Damit werden alle 6 gescannten Seiten gelöscht. Um eine Seite zu korrigieren, scanne einfach nur diese neu.';

  @override
  String get scanZoomHint =>
      'Tippe auf eine Seite, um sie zu vergrößern und ihre Farben zu korrigieren';

  @override
  String get scanFaceEditorDone => 'Fertig';

  @override
  String get scanReportInaccurate => 'Ungenauen Scan melden';

  @override
  String get scanReportSaved =>
      'Scan auf diesem Gerät gespeichert, um den Scanner zu verbessern.';

  @override
  String get scanReportCopy => 'Kopieren';

  @override
  String get scanReportCopied => 'Scandaten kopiert';

  @override
  String get scanReportFailed => 'Der Scan konnte nicht gespeichert werden.';

  @override
  String get scanIssueInnerCenters =>
      'Einige Mittelaufkleber scheinen falsch: Jede Farbe braucht gleich viele Mittelstücke.';

  @override
  String get scanIssueEdges =>
      'Prüfe die blinkenden Kantenaufkleber: Ihre Farben passen nicht.';

  @override
  String solveTitle(int size) {
    return '$size×$size lösen';
  }

  @override
  String get resetView => 'Ansicht zurücksetzen';

  @override
  String get holdTitle => 'Halte deinen Würfel so';

  @override
  String get holdFlipBack =>
      'Zuletzt hast du die Unterseite gescannt. Kippe die Oberseite einmal zu dir, damit die zuerst gescannte Seite wieder zu dir zeigt.';

  @override
  String get holdPromptScanned =>
      'Halte den Würfel wie beim Scannen der ersten Seite: diese Seite zu dir und dieselbe Seite oben.';

  @override
  String get holdReady => 'Bereit, los geht\'s';

  @override
  String get timerNewScramble => 'Neuer Scramble';

  @override
  String get introDetailsToggle => 'So funktioniert es';

  @override
  String get glossaryDaisy =>
      'Gänseblümchen = die gelbe Mitte mit den vier weißen Kanten drumherum, wie eine Blume.';

  @override
  String get glossaryPetal =>
      'Blütenblatt = eine dieser weißen Kanten, ihr weißer Sticker zeigt nach oben.';

  @override
  String get glossarySune =>
      'Sune = der Name eines kurzen Algorithmus mit 7 Zügen, der die oberen Ecken dreht, bis die Oberseite ganz gelb ist.';

  @override
  String get glossaryPerms =>
      'T-Perm, Y-Perm, U-Perm = Algorithmen, die obere Steine die Plätze tauschen lassen; der Buchstabe erinnert an die Form des Tauschs.';

  @override
  String get glossaryHeadlights =>
      'Scheinwerfer = zwei gleichfarbige Sticker nebeneinander an einer Seite der oberen Ebene, wie die zwei Lampen eines Autos.';

  @override
  String get glossaryParity =>
      'Parität = ein Fall, den ein 3×3 nie hat, z. B. eine einzelne gekippte Kante. Das ist nicht dein Fehler: Ein spezieller Algorithmus behebt ihn.';

  @override
  String get glossaryOllPll =>
      'OLL = die ganze Oberseite gelb machen. PLL = danach die oberen Steine an ihren Platz bringen.';

  @override
  String get glossaryF2l =>
      'F2L = die ersten zwei Ebenen: Jede weiße Ecke kommt zusammen mit ihrer mittleren Kante hinein.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Zug $current von $total';
  }

  @override
  String get patternSuperflipSub => 'Alle Kanten gekippt';

  @override
  String get settingsDailyReminder => 'Tägliche Erinnerung';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Ein Hinweis um $time, wenn die heutige Herausforderung noch offen ist';
  }

  @override
  String reminderEnabled(String time) {
    return 'Erinnerung täglich um $time eingestellt';
  }

  @override
  String get reminderPermissionDenied =>
      'Benachrichtigungen sind blockiert. Erlaube sie in den Telefoneinstellungen für CubeMentor, um die Erinnerung zu erhalten.';

  @override
  String get reminderChannelName =>
      'Erinnerung an die tägliche Herausforderung';

  @override
  String get reminderNotificationTitle =>
      'Deine tägliche Herausforderung wartet';

  @override
  String get reminderNotificationBody =>
      'Ein neues Verdrehmuster ist bereit. Ein paar Minuten halten deine Serie am Leben!';

  @override
  String dailyReminderOffer(String time) {
    return 'Möchtest du um $time an die Herausforderung von morgen erinnert werden?';
  }

  @override
  String get dailyReminderOfferAction => 'Erinnere mich';

  @override
  String get privacyRemindersTitle => 'Erinnerungen';

  @override
  String get privacyRemindersBody =>
      'Die tägliche Erinnerung ist aus, bis du sie einschaltest. Sie wird vom System auf deinem Gerät geplant; nichts wird an uns oder andere gesendet. Du kannst sie jederzeit in den Einstellungen ausschalten.';

  @override
  String get privacyDiagnosticsTitle => 'Absturzberichte';

  @override
  String get privacyDiagnosticsBody =>
      'Die App hat keinen eigenen Dienst für Absturzberichte. Wenn du deinem Telefon erlaubt hast, Nutzungs- und Diagnosedaten mit Google zu teilen, kann Google Play nach seinen eigenen Richtlinien Absturz- und Leistungsberichte erhalten; wir sehen sie nur als zusammengefasste Statistiken.';

  @override
  String get patternPlaySteps => 'Schritt für Schritt abspielen';

  @override
  String get patternPreviewHint =>
      'Ziehen, um das Muster zu drehen und von allen Seiten zu sehen';

  @override
  String get scanPaintHint =>
      'Wähle unten eine Farbe und tippe auf Sticker, um sie zu färben · Lange auf eine Seite drücken, um sie groß zu sehen';

  @override
  String get scanFaceEditorHint =>
      'Tippe auf einen Sticker, um ihn zu färben · Die Streifen ringsum zeigen die Nachbarseiten';

  @override
  String get scanFriendlyRetry =>
      'Nicht ganz richtig? Kein Problem, scanne einfach noch einmal';

  @override
  String get scanScanAgain => 'Erneut scannen';

  @override
  String get solveSomethingWrong => 'Etwas schiefgelaufen?';

  @override
  String get solveRescanBody =>
      'Angefangen und etwas ist durcheinandergeraten? Scanne jetzt neu und du bekommst eine noch kürzere Lösung!';

  @override
  String get solveRescanNow => 'Jetzt neu scannen';

  @override
  String get solveKeepGoing => 'Weitermachen';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Zügen gelöst!',
      one: 'In 1 Zug gelöst!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Muster in $count Zügen fertig!',
      one: 'Muster in 1 Zug fertig!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'Wunderschön! Dreh deinen Würfel und bewundere ihn von allen Seiten.';

  @override
  String get solvedCelebrationBody =>
      'Super gemacht! Jede Seite ist wieder einfarbig.';

  @override
  String get celebrationContinue => 'Klasse!';

  @override
  String get homePlay3d => 'In 3D spielen';

  @override
  String get infoMore => 'Mehr erfahren';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Gratis-Lektionen & Muster werden freigeschaltet…',
      one: '1 weitere Gratis-Lektion oder 1 Muster wird freigeschaltet…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Oben: $top · Vorne: $front';
  }

  @override
  String get chunkTopTurn => 'Obere Ebene drehen';

  @override
  String get chunkCubeTurn => 'Ganzen Würfel drehen';

  @override
  String get chunkRightTrigger => 'Rechter Haken';

  @override
  String get chunkLeftTrigger => 'Linker Haken';

  @override
  String get chunkDownTrigger => 'Eckendreher';

  @override
  String get chunkTuckIn => 'Einsetzen';

  @override
  String get chunkHalfTurn => 'Doppeldrehung';

  @override
  String get chunkYellowCross => 'Kreuzmacher';

  @override
  String get chunkSune => 'Fischdreh';

  @override
  String get chunkEdgeSwap => 'Kantentauscher';

  @override
  String get chunkCornerCycle => 'Eckenkarussell';

  @override
  String get chunkEdgeRight => 'Rechts reinrutschen';

  @override
  String get chunkEdgeLeft => 'Links reinrutschen';

  @override
  String get chunkTPerm => 'T-Weiche';

  @override
  String get chunkUPerm => 'Kantenkarussell';

  @override
  String get chunkYPerm => 'Diagonalsprung';

  @override
  String get chunkCenterCycle => 'Mittelteil-Mischer';

  @override
  String get chunkCenterBar => 'Balkenrutsche';

  @override
  String get chunkEdgePair => 'Kanten-Reißverschluss';

  @override
  String get chunkEdgeLast => 'Letzter Reißverschluss';

  @override
  String get chunkParity => 'Kantenkipp-Fix';

  @override
  String get chunkPllParity => 'Kantentausch-Fix';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index von $count';
  }

  @override
  String get capCubeTurn =>
      'Dreh den ganzen Würfel wie der Pfeil zeigt: Die Ebenen bleiben, wie sie sind.';

  @override
  String get capTopTurn =>
      'Dreh nur die obere Ebene, um den nächsten Zug vorzubereiten.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Dreh nur oben, bis die Kante $piece genau über dem Mittelteil $center steht.';
  }

  @override
  String capCrossDrop(String center) {
    return 'Dreh die Seite $center zweimal: Die Kante fällt neben das weiße Mittelteil.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Falscher Platz! Dreh diese Seite zweimal, um die Kante $piece nach oben zu holen.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Hol die Kante $piece nach oben: Seite hoch, oben drehen, Seite wieder runter.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'Die Kante $piece steht verkehrt herum. Dreh die Vorderseite einmal, um sie herauszuholen.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Drehe nur oben, bis die Kante $piece oben rechts ist, ihr weißer Sticker zeigt nach rechts.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Drehe die rechte Seite runter: Die Kante kommt neben das Mittelteil $center.';
  }

  @override
  String get capCrossSideIn =>
      'Drehe die Vorderseite einmal: Die Kante fällt ein, Weiß zeigt nach unten.';

  @override
  String get capCrossSideRestore =>
      'Drehe die rechte Seite wieder hoch, damit die schon gesetzten Teile zurückkommen.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Dreh nur oben, bis die Ecke $piece über ihrem Platz steht, zwischen $a und $b.';
  }

  @override
  String get capCornerTuck =>
      'Einsetzen: rechte Seite hoch, oben weg, rechte Seite runter. Weiß landet unten.';

  @override
  String get capCornerRepeat =>
      'Noch mal derselbe Trigger: Jeder dreht die Ecke ein Stück. Lass den Platz vorne rechts.';

  @override
  String capCornerPop(String piece) {
    return 'Die Ecke $piece steckt in ihrem Platz fest. Dieser erste Trigger holt sie nach oben.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Letzter Trigger: Die Ecke $piece rutscht mit Weiß nach unten rein!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Dreh nur oben, bis die vordere Farbe der Kante $piece zum Mittelteil $center passt.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Teil 1: Die Kante $piece wegdrehen und die Ecke des Platzes nach oben holen.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Teil 2: Die Ecke wieder runterbringen, und die Kante rutscht in den Platz $a-$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'Die Kante $piece steckt in ihrem Platz fest. Setz irgendeine obere Kante dort ein, um sie herauszudrücken.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Jetzt ist die Kante $piece oben: ausrichten und wie vorher einsetzen.';
  }

  @override
  String get capYellowAimL =>
      'Dreh nur oben, bis das gelbe L nach hinten links zeigt.';

  @override
  String get capYellowAimLine =>
      'Dreh nur oben, bis die gelbe Linie von links nach rechts läuft.';

  @override
  String get capYellowDot =>
      'Punkt: nur das gelbe Mittelteil. Eine Runde macht daraus ein L.';

  @override
  String get capYellowL => 'L-Form: Diese Runde macht daraus eine Linie.';

  @override
  String get capYellowLine =>
      'Linie: Noch eine letzte Runde, und das gelbe Kreuz ist fertig!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Dreh nur oben, bis zwei Kanten passen, wie die Kante $piece auf $center. Zwei passen, super!';
  }

  @override
  String get capEdgesSwap =>
      'Die hintere und die rechte Kante passen schon: Der Tausch tauscht vorne und links.';

  @override
  String get capEdgesOpposite =>
      'Nur gegenüberliegende Kanten passen. Tausch einmal von hier, dann passen zwei Nachbarn.';

  @override
  String capCornersHome(String piece) {
    return 'Die Ecke $piece ist schon zu Hause. Lass sie vorne rechts, während die anderen drei wandern.';
  }

  @override
  String get capCornersNone =>
      'Noch keine gelbe Ecke ist zu Hause. Ein Kreisel von hier bringt eine nach Hause.';

  @override
  String capTwist(String piece) {
    return 'Unterer Trigger, zweimal: Die Ecke $piece dreht sich einen Schritt. In Paaren wiederholen, bis Gelb oben ist.';
  }

  @override
  String get capTwistKeepGoing =>
      'Weiter so! Unten sieht es jetzt chaotisch aus; das richtet sich mit der letzten Ecke von selbst.';

  @override
  String get capTwistDone => 'Gelb ist oben: Diese Ecke ist fertig!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'Die Kante $piece ist unten, aber am falschen Platz. Hol sie nach oben, richte sie über dem Mittelteil $center aus und bring sie runter.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'Die Kante $piece ist oben, aber ihr Weiß zeigt zur Seite. Bring sie nach oben rechts, dann rechts runter, vorne, rechts hoch: Sie fällt neben dem Mittelteil $center ein.';
  }

  @override
  String get stepCrossWrongSlot => 'Kante am falschen Platz';

  @override
  String get stepCrossFlipped => 'Kante verkehrt am Platz';

  @override
  String get stepCrossTopSide => 'Weiß zeigt zur Seite';

  @override
  String get stepCrossTopSideBody =>
      'Eine weiße Kante oben, deren weißer Sticker zur Seite zeigt, käme mit einer Doppeldrehung gekippt an. Halte stattdessen das Mittelteil ihrer anderen Farbe vorne und drehe oben, bis die Kante oben rechts ist, Weiß nach rechts. Dann die rechte Seite runter, die Vorderseite einmal drehen und die rechte Seite wieder hoch.';

  @override
  String get stepCornersFacing => 'Weiß schaut zu dir';

  @override
  String get stepCornersStuck => 'Ecke steckt unten fest';

  @override
  String get stepMiddleStuck => 'Kante steckt im Platz fest';

  @override
  String get stepYellowLine => 'Fall: Linie';

  @override
  String get stepYellowL => 'Fall: L-Form';

  @override
  String get stepYellowDot => 'Fall: Punkt';

  @override
  String get stepEdgesAdjacent => 'Zwei Nachbarn passen';

  @override
  String get stepEdgesOpposite => 'Gegenüberliegende passen';

  @override
  String get stepCornersTwice => 'Zweimal kreiseln';

  @override
  String get stepCornersNoneHome => 'Noch keine Ecke zu Hause';

  @override
  String get stepTwistMore => 'Eine Ecke braucht vier';

  @override
  String get stepTwoSuneTwice => 'Eine Ecke oben, gespiegelt';

  @override
  String get lessonChallengeTitle => 'Echter-Würfel-Challenge';

  @override
  String lessonChallenge(String stage) {
    return 'Verdreh deinen eigenen Würfel und löse ihn 5-mal bis „$stage“, bevor du zur nächsten Lektion gehst!';
  }

  @override
  String get lessonChallengeIntro =>
      'Schnapp dir deinen Würfel und probier jeden Zug dieser Lektion 5-mal, bis deine Hände ihn auswendig können.';

  @override
  String get lessonChallengeScan => 'Meinen echten Würfel scannen';

  @override
  String get lessonChallengeOnScreen => 'Verdrehter Würfel am Bildschirm';

  @override
  String get lessonShowWord => 'Neue Wörter zeigen';

  @override
  String get introAlgorithmsHeading => 'Algorithmen dieser Lektion';

  @override
  String get lessonReplay => 'Lektion wiederholen';

  @override
  String get cubeSecretsTitle => 'Würfel-Geheimnisse';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entdeckt',
      one: '1 entdeckt',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Jedes Video, das du in CubeMentor bis zum Ende schaust, enthüllt ein neues Würfel-Geheimnis. Wie viele wirst du entdecken?';

  @override
  String get cubeSecretsCompare =>
      'Vergleiche mit deinen Freunden – vielleicht haben sie schon mehr Geheimnisse entdeckt als du, und du kannst bei ihnen reinschauen!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Geheimnis #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Nächstes Geheimnis: #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'Hier versteckt sich ein neues Geheimnis und wartet darauf, enthüllt zu werden.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Schau ein Video, um Geheimnis #$number zu enthüllen';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Geheimnis enthüllt! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Super! Dank des Videos hast du gerade ein brandneues Würfel-Geheimnis freigeschaltet!';

  @override
  String get cubeSecretsAwesome => 'Super!';

  @override
  String get cubeSecretsNoVideo =>
      'Gerade ist kein Video verfügbar. Versuch es gleich noch einmal!';

  @override
  String get cubeSecretsAllFound =>
      'Du hast vorerst alle Geheimnisse entdeckt. Dreh weiter!';

  @override
  String get cubeSecret1 =>
      'Ein 3×3-Würfel lässt sich auf 43.252.003.274.489.856.000 verschiedene Arten verdrehen. Bei einer pro Sekunde würde es etwa 1,4 Billionen Jahre dauern, alle zu sehen: rund 100-mal so lange, wie das Universum alt ist!';

  @override
  String get cubeSecret2 =>
      'Jeder verdrehte 3×3 lässt sich in höchstens 20 Zügen lösen. Der Beweis im Jahr 2010 brauchte von Google gespendete Computer und etwa 35 Jahre Rechenzeit!';

  @override
  String get cubeSecret3 =>
      '2024 löste ein Roboter von Ingenieuren von Mitsubishi Electric einen Würfel in 0,305 Sekunden: ungefähr so lange, wie du zum Blinzeln brauchst!';

  @override
  String get cubeSecret4 =>
      'Ernő Rubik, der Erfinder des Würfels, brauchte über einen Monat, um sein eigenes Rätsel zum allerersten Mal zu lösen.';

  @override
  String get cubeSecret5 =>
      'Wiederhole eine beliebige Zugfolge immer wieder, und der Würfel ist irgendwann wieder gelöst. Dafür braucht es höchstens 1.260 Wiederholungen!';

  @override
  String get cubeSecret6 =>
      'Die besten Blind-Cuber merken sich über 60 verdrehte Würfel, setzen eine Augenbinde auf und lösen alle in weniger als einer Stunde.';

  @override
  String get cubeSecret7 =>
      'Nimm einen Würfel auseinander und steck die Teile zufällig wieder zusammen: Nur in 1 von 12 Fällen ist er dann noch lösbar.';

  @override
  String get cubeSecret8 =>
      'Nur etwa 490 Millionen Stellungen brauchen wirklich alle 20 Züge. Bei 43 Trillionen ist das rund 1 von 90 Milliarden!';

  @override
  String get cubeSecret9 =>
      '2019 lernte eine von OpenAI trainierte Roboterhand, einen Würfel einhändig zu lösen, sogar mit Gummihandschuh oder wenn eine Spielzeuggiraffe sie anstupste!';

  @override
  String get cubeSecret10 =>
      '1981 schrieb der 12-jährige Patrick Bossert ein Buch darüber, wie man den Würfel löst, und es verkaufte sich über eine Million Mal!';

  @override
  String get cubeSecret11 =>
      'Mach R U R\' U\' sechsmal hintereinander, und dein Würfel ist genau wieder da, wo er angefangen hat. Probier es gleich aus!';

  @override
  String get cubeSecret12 =>
      '2019 brachte sich eine KI namens DeepCubeA das Lösen des Würfels ganz ohne menschliche Tipps selbst bei und fand oft die kürzestmögliche Lösung.';

  @override
  String get cubeSecret13 =>
      '2023 löste Max Park einen 3×3 bei einem offiziellen Wettbewerb in 3,13 Sekunden. Die Allerbesten brauchen heute nur noch etwa 3 Sekunden!';

  @override
  String get cubeSecret14 =>
      'Beim „Superflip“ sind alle Kanten gekippt, während alles andere gelöst aussieht. 1995 war er die erste Stellung, für die alle 20 Züge nachweislich nötig sind.';

  @override
  String get cubeSecret15 =>
      '2015 löste der 14-jährige Lucas Etter als erster Mensch einen Würfel im Wettbewerb in unter 5 Sekunden: 4,90!';

  @override
  String get cubeSecret16 =>
      'Der Masterpiece Cube von 1995 aus echtem Gold und mit Edelsteinen von 185 Karat wurde auf 1,5 Millionen Dollar geschätzt.';

  @override
  String get cubeSecret17 =>
      '1981 konnten Mathematiker nur beweisen, dass jeder Würfel in 52 Zügen lösbar ist. Es dauerte fast 30 weitere Jahre, bis die Zahl auf 20 sank.';

  @override
  String get cubeSecret18 =>
      '2014 löste CubeStormer 3, ein Roboter aus LEGO-Steinen und einem Smartphone, einen Würfel in 3,253 Sekunden.';

  @override
  String get cubeSecret19 =>
      '2017 baute der französische Puzzle-Erfinder Grégoire Pfennig einen funktionierenden 33×33×33-Würfel mit mehr als 6.000 Teilen!';

  @override
  String get cubeSecret20 =>
      'Ernő Rubik baute den ersten Würfel 1974 aus Holz, damit seine Design-Studierenden besser verstehen, wie sich Dinge in 3D bewegen.';

  @override
  String get cubeSecret21 =>
      'Die erste Weltmeisterschaft 1982 in Budapest wurde mit 22,95 Sekunden gewonnen. Heute sind Tausende Kinder schneller.';

  @override
  String get cubeSecret22 =>
      'Manche haben Würfel schon unter Wasser mit nur einem Atemzug gelöst, und Guinness World Records hält fest, wer die meisten schafft.';

  @override
  String get cubeSecret23 =>
      'Der chinesische Cuber Que Jianyu stellte einen Guinness-Weltrekord auf: Er löste drei Würfel, während er mit ihnen jonglierte!';

  @override
  String get cubeSecret24 =>
      'Tony Fisher baute einen riesigen 3×3 mit über 1,5 Metern Kantenlänge, und er lässt sich wirklich drehen!';

  @override
  String get cubeSecret25 =>
      'Lösen mit den Füßen war bis 2019 eine offizielle Disziplin, und die Besten waren in unter 20 Sekunden fertig!';

  @override
  String get cubeSecret26 =>
      'Wenn jemand nur eine einzige Ecke an ihrem Platz verdreht, ist der Würfel nicht mehr lösbar, egal wie viele Züge du versuchst.';

  @override
  String get cubeSecret27 =>
      'Bei einem 3×3 kannst du nie nur zwei Teile vertauschen und alles andere lassen, wie es ist: Tausche kommen immer paarweise.';

  @override
  String get cubeSecret28 =>
      'Im Film „Das Streben nach Glück“ (2006) beeindruckt Will Smiths Figur einen künftigen Chef, indem sie während einer Taxifahrt einen Würfel löst.';

  @override
  String get cubeSecret29 =>
      'Im Pixar-Film WALL·E (2008) zeigt der kleine Roboter EVE einen Würfel, und sie löst ihn blitzschnell.';

  @override
  String get cubeSecret30 =>
      '2014 feierte Google den 40. Geburtstag des Würfels mit einem Doodle, das man wirklich drehen und spielen konnte.';

  @override
  String get cubeSecret31 =>
      'Jessica Fridrich hat die beliebteste Speed-Methode bekannt gemacht. Sie ist Professorin und erforscht versteckte Botschaften in digitalen Bildern.';

  @override
  String get cubeSecret32 =>
      '1976 ließ Terutoshi Ishige in Japan einen fast identischen Würfel patentieren, den er ganz unabhängig erfunden hatte.';

  @override
  String get cubeSecret33 =>
      'Schon 1972, bevor es den 3×3 gab, ließ Larry Nichols ein 2×2-Puzzle patentieren, dessen Teile von Magneten zusammengehalten wurden.';

  @override
  String get cubeSecret34 =>
      'Bei der Disziplin „Fewest Moves“ hat man eine Stunde, Stift und Papier, um eine möglichst kurze Lösung zu finden. Der Rekord liegt bei nur 16 Zügen!';

  @override
  String get cubeSecret35 =>
      'Bei den meisten zufällig verdrehten Würfeln hat die kürzeste Lösung genau 18 Züge.';

  @override
  String get cubeSecret36 =>
      'Zählt man nur Vierteldrehungen, sodass eine halbe Drehung zwei Züge zählt, ist jeder Würfel in 26 Zügen lösbar. Das wurde 2014 bewiesen.';

  @override
  String get cubeSecret37 =>
      'Ein 4×4-Würfel hat etwa 7,4 × 10^45 Stellungen: eine Zahl mit 46 Stellen!';

  @override
  String get cubeSecret38 =>
      'Der 7×7, der größte Würfel bei offiziellen Wettbewerben, hat so viele Stellungen, dass die Zahl 161 Stellen lang ist.';

  @override
  String get cubeSecret39 =>
      '2013 knackte Mats Valk mit 5,55 als Erster im Wettbewerb die 6-Sekunden-Marke.';

  @override
  String get cubeSecret40 =>
      '2018 löste Yusheng Du einen Würfel in 3,47 Sekunden, und dieser Weltrekord hielt fast fünf Jahre.';

  @override
  String get cubeSecret41 =>
      'Der Weltrekord beim 2×2 liegt inzwischen unter einer halben Sekunde. Einmal blinzeln, und du hast es verpasst!';

  @override
  String get cubeSecret42 =>
      'Die besten Blind-Cuber merken sich und lösen einen 3×3 in insgesamt unter 15 Sekunden, das Einprägen mitgerechnet!';

  @override
  String get cubeSecret43 =>
      'Blind-Cuber machen aus den Teilen Buchstaben und aus den Buchstaben lustige Wörter und Geschichten, um sich einen ganzen Scramble zu merken.';

  @override
  String get cubeSecret44 =>
      '2016 löste der Roboter Sub1 Reloaded als erste Maschine einen Würfel in unter einer Sekunde: 0,637!';

  @override
  String get cubeSecret45 =>
      '2018 bauten zwei Studierende am MIT einen Roboter, der einen Würfel in 0,38 Sekunden löste.';

  @override
  String get cubeSecret46 =>
      'Oskar van Deventer entwarf 2011 einen funktionierenden 17×17×17-Würfel, Teil für Teil mit dem 3D-Drucker gedruckt.';

  @override
  String get cubeSecret47 =>
      'Wenn auch das Bild auf den Mitten stimmen muss, hat ein 3×3 2.048-mal so viele Stellungen wie ein normaler.';

  @override
  String get cubeSecret48 =>
      'Der Megaminx hat 12 Seiten und etwa 10^68 Stellungen: eine Zahl mit 69 Stellen.';

  @override
  String get cubeSecret49 =>
      'Ein 2×2-Würfel hat 3.674.160 Stellungen, und jede davon ist in höchstens 11 Zügen lösbar.';

  @override
  String get cubeSecret50 =>
      'In der Mathematik erklärt man mit dem Würfel die „Gruppentheorie“: Da geht es um Züge, die man kombinieren und rückgängig machen kann.';

  @override
  String get cubeSecret51 =>
      'Von einem gelösten Würfel aus gibt es 18 verschiedene Züge, und nach nur zwei Zügen sind es schon 243 verschiedene Stellungen.';

  @override
  String get cubeSecret52 =>
      'Auch eine einzige an ihrem Platz gekippte Kante macht einen 3×3 unlösbar, bis du sie zurückkippst.';

  @override
  String get cubeSecret53 =>
      'Ein 4×4 hat keine festen Mitten. Deshalb gibt es bei großen Würfeln „Parität“: seltsame Fälle, die beim 3×3 nie vorkommen.';

  @override
  String get cubeSecret54 =>
      'Bei einem 3×3 tauschen die Mitten nie die Plätze. Deshalb liegt Weiß bei einem Standardwürfel immer gegenüber von Gelb.';

  @override
  String get cubeSecret55 =>
      'Die Netflix-Doku „The Speed Cubers“ (2020) erzählt von der Freundschaft zwischen den Champions Feliks Zemdegs und Max Park.';

  @override
  String get cubeSecret56 =>
      'Der australische Cuber Feliks Zemdegs brach in den 2010er-Jahren immer wieder die 3×3-Weltrekorde.';

  @override
  String get cubeSecret57 =>
      'Der Würfel kam 1977 zuerst in Ungarn in den Handel, unter dem Namen „Zauberwürfel“.';

  @override
  String get cubeSecret58 =>
      'Seit 1980 gibt es den Würfel weltweit zu kaufen, und seitdem wurden Hunderte Millionen verkauft: eines der meistverkauften Spielzeuge aller Zeiten.';

  @override
  String get cubeSecret59 =>
      '1983 bekam der Würfel sogar seine eigene Zeichentrickserie am Samstagmorgen, als magischer Würfel mit Gesicht.';

  @override
  String get cubeSecret60 =>
      'Der Würfel gehört zur Designsammlung des Museum of Modern Art in New York.';

  @override
  String get cubeSecret61 =>
      'Die World Cube Association, die offizielle Wettbewerbe regelt, wurde 2004 gegründet. Seitdem haben Hunderttausende Menschen teilgenommen.';

  @override
  String get cubeSecret62 =>
      'Offizielle Würfel-Wettbewerbe finden in mehr als 100 Ländern statt.';

  @override
  String get cubeSecret63 =>
      'Die schnellsten Cuber schaffen beim Lösen mehr als 10 Drehungen pro Sekunde.';

  @override
  String get cubeSecret64 =>
      'Spitzen-Cuber lösen einen 3×3 mit nur einer Hand in unter 7 Sekunden.';

  @override
  String get cubeSecret65 =>
      'Bekannte Speed-Methoden sind nach ihren Erfindern benannt: Roux nach Gilles Roux und ZZ nach Zbigniew Zborowski.';

  @override
  String get cubeSecret66 =>
      'Die Speed-Methode CFOP hat allein für die letzte Ebene 78 Algorithmen: 57 für OLL und 21 für PLL.';

  @override
  String get cubeSecret67 =>
      'Eine Anfängermethode braucht rund 100 Züge. Speedcuber mit CFOP kommen im Schnitt mit nur etwa 55 bis 60 aus.';

  @override
  String get cubeSecret68 =>
      'Jessica Fridrich stellte ihre Speed-Methode schon 1997 ins Internet, und sie ist bis heute die beliebteste.';

  @override
  String get cubeSecret69 =>
      'Herbert Kociembas Zwei-Phasen-Algorithmus von 1992 findet für jeden Würfel im Bruchteil einer Sekunde eine Lösung mit etwa 20 Zügen.';

  @override
  String get cubeSecret70 =>
      'Die Buchstaben für die Züge, zum Beispiel R, U und F, gehen auf den Mathematiker David Singmaster um 1980 zurück.';

  @override
  String get cubeSecret71 =>
      'Das Schachbrettmuster braucht nur drei Züge: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Cuber geben ihren Lieblingsalgorithmen lustige Namen, zum Beispiel Sune, Niklas oder T-Perm.';

  @override
  String get cubeSecret73 =>
      'Im Wettbewerb darfst du dir den Würfel 15 Sekunden lang ansehen, bevor die Zeit läuft, aber nicht daran drehen.';

  @override
  String get cubeSecret74 =>
      'Der Wettkampf-Timer startet, wenn du die Hände von den Flächen hebst, und stoppt, wenn du beide wieder auflegst.';

  @override
  String get cubeSecret75 =>
      'Bei einem „Average of 5“ fallen die beste und die schlechteste Zeit weg, und aus den drei mittleren wird der Schnitt berechnet.';

  @override
  String get cubeSecret76 =>
      'Seit etwa 2016 stecken in den meisten Speedcubes Magnete. Sie helfen den Ebenen, sauber einzurasten.';

  @override
  String get cubeSecret77 =>
      'Unter jeder Mittenkappe eines Speedcubes stecken eine Schraube und eine Feder, mit denen du ihn fester oder lockerer einstellst.';

  @override
  String get cubeSecret78 =>
      'Speedcuber geben spezielles Silikonöl in ihre Würfel, damit sie schneller und geschmeidiger drehen.';

  @override
  String get cubeSecret79 =>
      'Smarte Würfel mit Bluetooth senden jede deiner Drehungen an eine App auf deinem Handy.';

  @override
  String get cubeSecret80 =>
      'Schnelle Cuber drehen fast nie den ganzen Würfel. Sie schnippen die Ebenen mit schnellen „Fingertricks“.';

  @override
  String get cubeSecret81 =>
      'Der Square-1 ändert beim Drehen seine Form. Zum Lösen muss man ihn also erst wieder zu einem Würfel machen.';

  @override
  String get cubeSecret82 =>
      'Die Clock ist eine offizielle Disziplin ganz ohne drehbare Seiten: Man dreht an Rädchen und drückt Stifte.';

  @override
  String get cubeSecret83 =>
      'Der Pyraminx ist ein Puzzle in Pyramidenform mit 933.120 Stellungen, die leichten Spitzen nicht mitgezählt.';

  @override
  String get cubeSecret84 =>
      'Der Mirror Blocks ist ein 3×3, bei dem alle Seiten dieselbe Farbe haben. Gelöst wird er nach Form und Größe der Teile.';

  @override
  String get cubeSecret85 =>
      'Der Void Cube ist ein 3×3 ganz ohne Mitten: Durch das Loch in jeder Seite kannst du hindurchschauen.';

  @override
  String get cubeSecret86 =>
      'Drehst du beim Gear Cube eine Seite, drehen sich rundherum kleine Zahnräder mit.';

  @override
  String get cubeSecret87 =>
      'Der Floppy Cube ist ein 3×3, der auf eine einzige Ebene geschrumpft ist: ein tolles erstes Drehpuzzle.';

  @override
  String get cubeSecret88 =>
      'In Japan haben viele Würfel ein anderes Farbschema: Weiß liegt gegenüber von Blau statt von Gelb.';

  @override
  String get cubeSecret89 =>
      'Künstler bauen riesige Porträts aus Hunderten Würfeln und drehen jeden so, dass seine Seite ein paar Pixel des Bildes zeigt.';

  @override
  String get cubeSecret90 =>
      'Viele Würfel-Weltrekorde wurden von Teenagern aufgestellt.';

  @override
  String get cubeSecret91 =>
      'Der 2×2 hat gar keine Mitten, also kannst du jede beliebige Ecke als die nehmen, die an ihrem Platz bleibt.';

  @override
  String get cubeSecret92 =>
      'Ein 3×3 hat 26 sichtbare Teile: 8 Ecken, 12 Kanten und 6 Mitten.';

  @override
  String get cubeSecret93 =>
      'Ecken haben 3 Aufkleber, Kanten 2 und Mitten nur 1: insgesamt 54 Aufkleber auf einem 3×3.';

  @override
  String get cubeSecret94 =>
      'Der ursprüngliche Würfel hieß in Ungarn „Bűvös kocka“, das ist Ungarisch für „Zauberwürfel“.';

  @override
  String get cubeSecret95 =>
      '2020 schrieb Ernő Rubik ein Buch mit dem Titel „Cubed“ über die Geschichte seiner Erfindung.';

  @override
  String get cubeSecret96 =>
      'Pyraminx, Megaminx, Square-1 und Clock sind offizielle Disziplinen, neben den Würfeln von 2×2 bis 7×7.';

  @override
  String get cubeSecret97 =>
      'Bei offiziellen Wettbewerben erstellt ein Computer jeden Scramble, damit niemand vorher genau denselben Würfel üben kann.';

  @override
  String get cubeSecret98 =>
      'Ein 3×3 hat 6 Farben, und jede Farbe hat ihre eigene Gegenseite, die sich nie ändert.';

  @override
  String get cubeSecret99 =>
      'Cuber nennen ihre beste Zeit „PB“, kurz für „personal best“, also persönliche Bestzeit.';

  @override
  String get cubeSecret100 =>
      'Du kannst einen Würfel von jeder Seite aus lösen: Die Farben der Mitten zeigen dir immer, wohin jedes Teil gehört.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count von $total';
  }

  @override
  String get coachMessyBottom =>
      'Unten sieht’s durcheinander aus – mach weiter, das richtet sich von selbst!';

  @override
  String get coachYellowDone => 'Gelbe Seite fertig!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Echte Lösung $number von $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Hak nach jeder echten Lösung einen Stern ab: $count/$total';
  }

  @override
  String get challengeAllDone => 'Alle 5 geschafft! Du bist ein echter Cuber!';

  @override
  String get holdFlipYellowTitle => 'Gelb nach oben drehen';

  @override
  String get holdFlipYellowBody =>
      'Dreh den ganzen Würfel, bis die gelbe Mitte oben und Weiß unten ist. Halte ihn die ganze Lösung über so, genau wie in der Akademie.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Entdeckte Geheimnisse';

  @override
  String get stepTwoFlip => 'Umdrehen';

  @override
  String get stepTwoFlipBody =>
      'Deine weiße Seite ist fertig! Dreh den Würfel um: Weiß unten, Gelb oben. Zähl jetzt die Ecken, bei denen Gelb nach oben zeigt: keine, eine oder zwei. Gleich kommt ein lustiger Zug, der sie alle gelb macht.';

  @override
  String get stepCornersRight => 'Weiß zeigt nach rechts';

  @override
  String get stepMiddleWrongSlot => 'Kante im falschen Slot';

  @override
  String get stepMiddleWrongSlotBody =>
      'Eine Kante ohne Gelb kann im Slot einer anderen sitzen. Setz irgendeine obere Kante dort ein, um sie nach oben zu drücken, richte sie dann aus und setz sie an ihren Platz.';

  @override
  String get stepTwistThree => 'Drei Ecken verdreht';

  @override
  String get stepTwistAll => 'Alle vier verdreht';

  @override
  String get stepF2lWhiteUp => 'Weiß zeigt nach oben';

  @override
  String get stepF2lWhiteUpBody =>
      'Eine Ecke mit Weiß nach oben kann noch nicht hinein. Heb den Slot an, dreh oben zweimal und senk den Slot wieder: Jetzt zeigt Weiß zur Seite und Ecke und Kante bilden ein Paar. Dann setz das Paar ein.';

  @override
  String get stepF2lSplit => 'Ecke und Kante getrennt';

  @override
  String get stepF2lSplitBody =>
      'Liegen Ecke und Kante oben getrennt, verbinde sie, bevor sie hineingehen. Nutze den leeren Slot: heb ihn an, dreh oben, damit die beiden Teile zusammenkommen, und senk ihn wieder. Liegen sie als Paar nebeneinander, setz sie ein.';

  @override
  String get stepF2lStuck => 'Teil steckt in einem Slot';

  @override
  String get stepF2lStuckBody =>
      'Eine Ecke oder Kante, die in einem Slot steckt oder mit dem falschen Teil gepaart ist, muss zuerst heraus. Hol sie mit einem kurzen Einsetzzug nach oben, bilde dann das Paar und setz es wie jedes andere ein.';

  @override
  String get stepOllNoneUp => 'Keine gelbe Ecke oben';

  @override
  String get stepOllNoneUpBody =>
      'Keine Ecke zeigt oben Gelb? Dreh oben, bis die vordere linke Ecke ihr Gelb nach links zeigt, und mach Sune. Zähl neu und halte für das nächste Sune: Eine einzelne Ecke mit Gelb oben kommt nach vorne links.';

  @override
  String get stepOllTwoUp => 'Zwei gelbe Ecken oben';

  @override
  String get stepOllTwoUpBody =>
      'Zwei Ecken zeigen oben Gelb? Dreh oben, bis die vordere linke Ecke ihr Gelb zu dir zeigt, und mach Sune. Zähl neu und wiederhole; höchstens dreimal Sune.';

  @override
  String get stepPllDiagonal => 'Keine Scheinwerfer';

  @override
  String get stepPllDiagonalBody =>
      'Nirgends Scheinwerfer? Dann müssen zwei diagonale Ecken tauschen: Mach die Y-Perm von beliebiger Seite. Schau dann auf die Kanten: Sind sie noch nicht fertig, beende sie mit der U-Perm.';

  @override
  String get stepPllUTwice => 'Kanten falsch herum';

  @override
  String get stepPllNoEdge => 'Keine Kante passt';

  @override
  String get stepBigCenterBar => 'Eine Mitte bauen';

  @override
  String get stepBigCenterBarBody =>
      'Füge zwei passende Mittelsteine zu einem Balken zusammen, schieb ihn mit einer inneren Schicht auf seine Seite, dreh oben und schieb zurück. Bau eine Mitte, dann die gegenüber und dann die vier rundherum.';

  @override
  String get stepLastTwoCenters => 'Die letzten zwei Mitten';

  @override
  String get stepLastTwoCentersBody =>
      'Sind nur noch zwei Mitten übrig, tausch ganze Balken zwischen ihnen: Schieb einen Balken mit einer inneren Schicht hoch, dreh oben halb herum und schieb ihn zurück. Die anderen vier Mitten bleiben fertig.';

  @override
  String get stepEdgeFlipped => 'Gekippter Flügel';

  @override
  String get stepEdgeFlippedBody =>
      'Manchmal liegt der passende Flügel gekippt: Seine Farben zeigen falsch herum und die beiden passen nicht zusammen. Kipp diese Kante zuerst an Ort und Stelle mit dem Flügelwender, dann paare wie gewohnt: Schicht, eintauschen, Schicht zurück.';

  @override
  String get stepParityCorners => 'Zwei Ecken vertauscht';

  @override
  String get stepParityCornersBody =>
      'Nur zwei obere Ecken wirken vertauscht und sonst nichts? Auch das ist PLL-Parität. Halte sie vorne, mach den Kantentausch-Fix, dreh oben, sodass sie nach rechts wandern, und beende mit der T-Perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'Die Kante $piece sitzt im falschen Slot der Mittelschicht. Setz irgendeine obere Kante dort ein, um sie herauszudrücken, richte sie dann aus und setz sie zwischen $a und $b ein.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Keine gelbe Ecke zeigt nach oben. Dreh oben, bis die vordere linke Ecke ihr Gelb links zeigt, mit $front zu dir, und führe Sune aus.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Zwei gelbe Ecken zeigen nach oben. Dreh oben, bis die vordere linke Ecke ihr Gelb zu dir zeigt, mit $front zu dir, und führe Sune aus.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Die drei Kanten sind falsch herum gewandert. Lass die fertige Seite hinten und führe die U-Perm noch einmal aus.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'Der Flügel $piece ist gekippt und kann noch nicht gepaart werden. Kipp die Kante mit dem Flügelwender an Ort und Stelle, dann paare sie: Schicht, eintauschen, Schicht zurück.';
  }

  @override
  String get cueParityCorners =>
      'Getarnte PLL-Parität: Nur zwei Ecken wirken vertauscht. Halte sie vorne, mach den Kantentausch-Fix und beende mit einer Drehung oben und der T-Perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'Die Kante $piece sitzt im falschen Slot. Setz irgendeine obere Kante dort ein, um sie herauszudrücken.';
  }

  @override
  String get chunkEdgeFlip => 'Flügelwender';

  @override
  String get holdPillHint =>
      'Tippen, um den 3D-Würfel zurück in diese Ansicht zu drehen';

  @override
  String get algorithmPractice => 'Algorithmus üben';

  @override
  String get algorithmPracticeAgain => 'Nochmal üben';

  @override
  String lessonExampleDone(int index) {
    return 'Beispiel $index geschafft – super!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Übung $index geschafft – klasse gemacht!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Hebt die vordere rechte Ecke heraus und setzt sie wieder ein: das Vier-Züge-Muster, auf dem die meisten Algorithmen aufbauen.';

  @override
  String get algoPurposeRightTrigger =>
      'Bringt die Ecke über dem vorderen rechten Platz in die untere Ebene; wiederhole, bis sie richtig sitzt.';

  @override
  String get algoPurposeLeftTrigger =>
      'Bringt die Ecke über dem vorderen linken Platz in die untere Ebene; wiederhole, bis sie richtig sitzt.';

  @override
  String get algoPurposeDownTrigger =>
      'Dreht die obere vordere rechte Ecke an Ort und Stelle; wiederhole, bis ihr Gelb nach oben zeigt.';

  @override
  String get algoPurposeEdgeRight =>
      'Setzt die obere vordere Kante in den rechten Platz der mittleren Ebene ein.';

  @override
  String get algoPurposeEdgeLeft =>
      'Setzt die obere vordere Kante in den linken Platz der mittleren Ebene ein.';

  @override
  String get algoPurposeYellowCross =>
      'Kippt die oberen Kanten, damit aus Punkt, L oder Linie das gelbe Kreuz wird.';

  @override
  String get algoPurposeSune =>
      'Dreht drei obere Ecken auf einmal und vollendet die gelbe Seite, ohne die unteren Ebenen zu zerstören.';

  @override
  String get algoPurposeEdgeSwap =>
      'Tauscht die vordere und die linke obere Kante; der Rest des gelben Kreuzes bleibt an seinem Platz.';

  @override
  String get algoPurposeCornerCycle =>
      'Bewegt drei obere Ecken im Kreis, während die vordere rechte Ecke stehen bleibt.';

  @override
  String get algoPurposeTPerm =>
      'Tauscht zwei benachbarte obere Ecken (und zwei obere Kanten), ohne die unteren Ebenen zu stören.';

  @override
  String get algoPurposeTPermTwo =>
      'Tauscht zwei benachbarte obere Ecken, ohne die untere Ebene zu stören.';

  @override
  String get algoPurposeYPerm =>
      'Tauscht zwei diagonal gegenüberliegende obere Ecken (und zwei obere Kanten), ohne die unteren Ebenen zu stören.';

  @override
  String get algoPurposeYPermTwo =>
      'Tauscht zwei diagonal gegenüberliegende obere Ecken, ohne die untere Ebene zu stören.';

  @override
  String get algoPurposeUPerm =>
      'Bewegt drei obere Kanten im Kreis, während alle vier Ecken an ihrem Platz bleiben.';

  @override
  String get algoPurposeCenterBar =>
      'Schiebt einen Balken aus Mittelsteinen von oben in die vordere Mitte und dreht die Scheibe dann zurück.';

  @override
  String get algoPurposeCenterCycle =>
      'Tauscht drei Mittelsteine im Kreis, um einen fehlenden einzusetzen, ohne fertige Mitten zu zerstören.';

  @override
  String get algoPurposeEdgePair =>
      'Verbindet zwei passende Kantenteile zu einer Kante und legt sie ab, ohne die Mitten zu stören.';

  @override
  String get algoPurposeEdgeLast =>
      'Paart die letzten beiden Kanten gleichzeitig, während die Mitten gelöst bleiben.';

  @override
  String get algoPurposeEdgeFlip =>
      'Kippt die vordere rechte Kante an Ort und Stelle, damit sich ihre Teile paaren lassen.';

  @override
  String get algoPurposeOllParity =>
      'Kippt eine einzelne obere Kante, ein Fall, den es auf einem 3×3 nie gibt (OLL-Parität).';

  @override
  String get algoPurposeFiveParity =>
      'Repariert die letzte 5×5-Kante, die sich nicht paaren lässt, indem ihre zwei äußeren Teile getauscht werden.';

  @override
  String get algoPurposePllParity =>
      'Tauscht die vordere und die hintere obere Kante, ein Tausch, der auf einem 3×3 unmöglich ist (PLL-Parität).';
}
