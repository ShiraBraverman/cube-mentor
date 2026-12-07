// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Scannez, résolvez et maîtrisez tous les cubes, du 2×2 au 6×6.';

  @override
  String get chooseCubeSize => 'Choisissez votre cube';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Débutant';

  @override
  String get cubeLevel3 => 'Classique';

  @override
  String get cubeLevel4 => 'Avancé';

  @override
  String get cubeLevel5 => 'Expert';

  @override
  String get cubeLevel6 => 'Maître';

  @override
  String get carouselPrevious => 'Cube précédent';

  @override
  String get carouselNext => 'Cube suivant';

  @override
  String get chooseMode => 'Que voulez-vous faire ?';

  @override
  String get modePlayground => 'Bac à sable 3D';

  @override
  String get modePlaygroundDesc =>
      'Tournez les couches, mélangez et rejouez les mouvements en 3D.';

  @override
  String get modeScanSolve => 'Scanner et résoudre';

  @override
  String get modeScanSolveDesc =>
      'Scannez votre cube avec l\'appareil photo et obtenez une solution.';

  @override
  String get modeAcademy => 'Académie';

  @override
  String get modeAcademyDesc =>
      'Apprenez pas à pas avec des leçons interactives.';

  @override
  String get language => 'Langue';

  @override
  String get languageSearch => 'Rechercher une langue';

  @override
  String get languageNoResults =>
      'Aucune langue ne correspond à votre recherche.';

  @override
  String playgroundTitle(int size) {
    return 'Bac à sable $size×$size';
  }

  @override
  String get scramble => 'Mélanger';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get undo => 'Annuler';

  @override
  String get speed => 'Vitesse';

  @override
  String get xray => 'Rayons X : voir à travers le cube';

  @override
  String get prime => 'Prime';

  @override
  String get wide => 'Large';

  @override
  String layer(int index) {
    return 'Couche $index';
  }

  @override
  String get cubeRotations => 'Rotations';

  @override
  String get play => 'Lecture';

  @override
  String get pause => 'Pause';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mouvements',
      one: '1 mouvement',
      zero: 'Aucun mouvement',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Résolu';

  @override
  String get scrambled => 'Mélangé';

  @override
  String get orbitHint =>
      'Faites glisser une rangée pour la tourner · Faites glisser le fond pour pivoter la vue';

  @override
  String get notationPad => 'Boutons des mouvements';

  @override
  String get solve => 'Résoudre';

  @override
  String get solving => 'Résolution…';

  @override
  String get solveFast => 'Résolution rapide';

  @override
  String get solveLearn => 'Apprendre pas à pas';

  @override
  String get solveModeGuided => 'Guidé (3 couronnes)';

  @override
  String get solveModeFast => 'Rapide (optimal)';

  @override
  String solveUnavailable(int size) {
    return 'Le solveur $size×$size arrivera dans une prochaine mise à jour.';
  }

  @override
  String get solveAlreadySolved => 'Le cube est déjà résolu.';

  @override
  String solveFailed(String reason) {
    return 'Ce cube ne peut pas être résolu ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'Le moteur de résolution n\'est pas disponible sur cet appareil.';

  @override
  String get solveComplete => 'Résolu ! Bravo.';

  @override
  String solveSummary(int count) {
    return '$count mouvements';
  }

  @override
  String get nextMove => 'Mouvement suivant';

  @override
  String get previousMove => 'Mouvement précédent';

  @override
  String get halfTurnHalfway =>
      'Bien, vous êtes à mi-chemin ! Tournez-la encore une fois dans le même sens pour faire un demi-tour (180°).';

  @override
  String get wideTurnInner =>
      'Super ! Faites maintenant glisser la couche intérieure voisine pour terminer le tour large.';

  @override
  String get wideTurnOuter =>
      'Super ! Faites maintenant glisser la couche extérieure voisine pour terminer le tour large.';

  @override
  String get wideTurnMore =>
      'Super ! Continuez à faire glisser les couches une par une en suivant la flèche pour terminer le tour large.';

  @override
  String get guideSwipeHint =>
      'Faites glisser la couche indiquée par la flèche dans son sens, ou touchez Suivant.';

  @override
  String get guideRotateHint =>
      'Tournez le cube entier comme l\'indique la flèche : touchez Suivant.';

  @override
  String get guideWrongMove =>
      'Pas ce mouvement, rien n\'est cassé ! Suivez la flèche en surbrillance.';

  @override
  String get guideExit => 'Quitter le guide';

  @override
  String get colorWhite => 'blanc';

  @override
  String get colorYellow => 'jaune';

  @override
  String get colorGreen => 'vert';

  @override
  String get colorBlue => 'bleu';

  @override
  String get colorRed => 'rouge';

  @override
  String get colorOrange => 'orange';

  @override
  String get phaseOptimal2x2 => 'Solution optimale';

  @override
  String get phaseKociemba1 => 'Phase 1 · Orienter les pièces';

  @override
  String get phaseKociemba2 => 'Phase 2 · Terminer le cube';

  @override
  String get phaseLblCross => 'Croix blanche';

  @override
  String get phaseLblCorners => 'Coins de la première couronne';

  @override
  String get phaseLblMiddle => 'Arêtes de la couche du milieu';

  @override
  String get phaseLblYellowCross => 'Croix jaune';

  @override
  String get phaseLblYellowEdges => 'Aligner les arêtes de la croix jaune';

  @override
  String get phaseLblYellowCorners => 'Placer les coins jaunes';

  @override
  String get phaseLblYellowCornersOrient => 'Orienter les coins jaunes';

  @override
  String get crownFirst => 'Première couronne';

  @override
  String get crownSecond => 'Deuxième couronne';

  @override
  String get crownThird => 'Troisième couronne';

  @override
  String get crownFirstGoal => 'Face blanche et première couche';

  @override
  String get crownSecondGoal => 'Couche du milieu';

  @override
  String get crownThirdGoal => 'Face jaune et dernière couche';

  @override
  String get subStepGoal11 =>
      'Formez une croix blanche dont chaque arête blanche correspond aussi au centre voisin.';

  @override
  String get subStepGoal12 =>
      'Insérez les 4 coins blancs à leur place pour terminer la face blanche et toute la première couronne.';

  @override
  String get subStepGoal21 =>
      'Insérez les 4 arêtes de la couche du milieu sans défaire la première couronne.';

  @override
  String get subStepGoal31 => 'Formez une croix jaune sur la dernière couche.';

  @override
  String get subStepGoal32 =>
      'Échangez les arêtes de la croix jaune jusqu\'à ce que chacune corresponde à son centre latéral.';

  @override
  String get subStepGoal33 =>
      'Amenez les 4 coins jaunes à leur place, même s’ils sont encore tournés.';

  @override
  String get subStepGoal34 =>
      'Tournez chaque coin jaune sur place jusqu\'à ce que tous les autocollants correspondent et que le cube soit résolu.';

  @override
  String get explainOptimal2x2 =>
      'La solution la plus courte possible, trouvée en explorant toutes les positions du 2×2.';

  @override
  String get explainKociemba1 =>
      'Orientez toutes les pièces et regroupez les arêtes de la couche du milieu dans cette couche.';

  @override
  String get explainKociemba2 =>
      'Terminez uniquement avec U, D et des demi-tours, qui conservent cette orientation.';

  @override
  String get explainLblOrient =>
      'Tournez le cube entier pour que le centre blanc soit en bas.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Descendez l\'arête $piece à côté du centre blanc, avec sa couleur latérale assortie.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Marguerite : montez l\'arête $piece autour du centre jaune, blanc vers le haut, comme un pétale.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Tournez la couronne du haut jusqu\'à ce que le pétale $piece soit juste au-dessus du centre de sa couleur latérale.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Faites un demi-tour (180°) de cette face pour poser l\'arête $piece sur le centre blanc : une branche de plus de la croix blanche.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'Le coin $piece est coincé au mauvais endroit. Remontez-le avec R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Tournez la couche du haut jusqu\'à ce que le coin $piece soit au-dessus de son emplacement.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Répétez R U R\' U\' jusqu\'à ce que le coin $piece se mette en place.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'L\'arête $piece est dans la couche du milieu mais mal placée. Sortez-la vers le haut.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Tournez la couche du haut pour que la couleur latérale de l\'arête $piece corresponde à son centre.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Insérez l\'arête $piece à droite : U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Insérez l\'arête $piece à gauche : U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Tournez la couche du haut pour placer la forme jaune avant l\'algorithme suivant.';

  @override
  String get explainLblYellowCrossAlg =>
      'Formez la croix jaune avec F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Tournez la couche du haut pour aligner les arêtes jaunes avec leurs centres.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Échangez des arêtes jaunes avec R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Faites tourner les coins jaunes vers leurs places avec U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Tournez la couche du haut pour amener le prochain coin jaune non résolu en avant à droite.';

  @override
  String get explainLblCornerTwist =>
      'Répétez R\' D\' R D jusqu\'à ce que le jaune soit vers le haut. Le bas se répare tout seul à la fin.';

  @override
  String get explainLblFinalAlign =>
      'Tournez la couche du haut pour terminer le cube.';

  @override
  String scanTitle(int size) {
    return 'Scanner $size×$size';
  }

  @override
  String get scanManualInput => 'Saisir les couleurs à la main';

  @override
  String get scanUseCamera => 'Scanner avec l\'appareil photo';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Face $current sur $total';
  }

  @override
  String get faceUp => 'Face du haut';

  @override
  String get faceRight => 'Face droite';

  @override
  String get faceFront => 'Face avant';

  @override
  String get faceDown => 'Face du bas';

  @override
  String get faceLeft => 'Face gauche';

  @override
  String get faceBack => 'Face arrière';

  @override
  String get scanHintFront =>
      'Tenez le cube avec n\'importe quelle face vers vous. C\'est votre face avant : gardez la même face en haut pendant le scan.';

  @override
  String get scanHintRight =>
      'Depuis l\'avant, tournez le cube entier une fois vers la gauche pour que la face droite vous regarde.';

  @override
  String get scanHintBack =>
      'Depuis l\'avant, tournez le cube entier deux fois vers la gauche.';

  @override
  String get scanHintLeft =>
      'Depuis l\'avant, tournez le cube entier une fois vers la droite.';

  @override
  String get scanHintUp =>
      'Depuis l\'avant, basculez le haut vers vous pour qu\'il fasse face à l\'appareil photo.';

  @override
  String get scanHintDown =>
      'Depuis l\'avant, basculez le bas vers vous pour qu\'il fasse face à l\'appareil photo.';

  @override
  String get scanAlignHint => 'Remplis la grille, puis capture';

  @override
  String get scanCapture => 'Capturer la face';

  @override
  String get scanGlareTip =>
      'Reflets détectés : inclinez légèrement le cube ou placez votre téléphone au-dessus pour masquer la lumière du plafond.';

  @override
  String get scanDimTip =>
      'Trop sombre : placez-vous à la lumière ou allumez la lampe torche.';

  @override
  String get scanTorch => 'Lampe torche';

  @override
  String get scanGuideLabel =>
      'Guide de scan : les faces scannées sont en couleur. Touchez une face scannée pour la scanner à nouveau.';

  @override
  String get scanTapToRescan =>
      'Touchez une face scannée pour la scanner à nouveau.';

  @override
  String get scanCameraMissing =>
      'Aucun appareil photo trouvé sur cet appareil.';

  @override
  String get scanCameraDenied =>
      'L\'accès à l\'appareil photo a été refusé. Vous pouvez toujours saisir les couleurs à la main.';

  @override
  String get scanCameraFailed => 'Impossible de démarrer l\'appareil photo.';

  @override
  String get scanAllGood => 'Tous les autocollants semblent corrects.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autocollants semblent incorrects',
      one: '1 autocollant semble incorrect',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Quelque chose cloche';

  @override
  String scanIssueColors(int count) {
    return 'Chaque couleur doit apparaître exactement $count fois.';
  }

  @override
  String get scanIssueCenters => 'Deux centres ont la même couleur.';

  @override
  String get scanIssuePieces =>
      'Vérifie les autocollants qui clignotent : leurs couleurs ne vont pas ensemble.';

  @override
  String get scanIssueTwist =>
      'Vérifie les autocollants qui clignotent : un coin semble tourné.';

  @override
  String get scanIssueFlip =>
      'Vérifie les autocollants qui clignotent : une arête semble retournée.';

  @override
  String get scanIssueParity =>
      'Vérifie les autocollants qui clignotent : deux pièces semblent inversées.';

  @override
  String get scanIssueUnavailable =>
      'La vérification des couleurs n\'est pas disponible sur cet appareil.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count autocollants étaient difficiles à lire : jetez-y un coup d\'œil.',
      one: 'Un autocollant était difficile à lire : jetez-y un coup d\'œil.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Touchez un autocollant pour changer sa couleur · Appui long pour la palette';

  @override
  String get scanRescanFace => 'Rescanner une face';

  @override
  String get scanCancelRescan => 'Retour aux couleurs';

  @override
  String get scanPaletteTitle => 'Choisissez une couleur';

  @override
  String get scanOpen3d => 'Ouvrir en 3D';

  @override
  String get scanRestart => 'Recommencer';

  @override
  String get modeTimer => 'Chronomètre';

  @override
  String get modeTimerDesc =>
      'Mélanges, inspection, moyennes et records personnels.';

  @override
  String get modeDaily => 'Défi du jour';

  @override
  String get modeDailyDesc =>
      'Un nouveau mélange chaque jour. Gardez votre série en vie.';

  @override
  String get modePatterns => 'Bibliothèque de motifs';

  @override
  String get modePatternsDesc => 'Damier, superflip et plus encore, en 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count jours',
      one: 'Série de 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Académie';

  @override
  String academyProgress(int done, int total) {
    return '$done leçons terminées sur $total';
  }

  @override
  String get lessonAdvanced => 'Avancé';

  @override
  String get lessonNext => 'Suivant';

  @override
  String get lessonPrevious => 'Précédent';

  @override
  String get lessonFinish => 'Terminer la leçon';

  @override
  String get lessonComplete => 'Leçon terminée !';

  @override
  String get lessonNextLesson => 'Leçon suivante';

  @override
  String get lessonBackToAcademy => 'Retour à l\'Académie';

  @override
  String get lessonTryIt =>
      'À vous : faites glisser la couche indiquée par la flèche, ou touchez Suivant.';

  @override
  String get lessonLookAround =>
      'Faites glisser le fond pour voir le cube sous tous les angles.';

  @override
  String holdPrompt(String top, String front) {
    return 'Tenez le cube avec le centre $top en haut et le centre $front face à vous.';
  }

  @override
  String get trackBeginner => '3×3 débutant : les 3 couronnes';

  @override
  String get trackCfop => 'Introduction au CFOP';

  @override
  String get trackTwoByTwo => '2×2 pour débutants';

  @override
  String get trackBigCubes => 'Grands cubes : réduction et parité';

  @override
  String moveSentence(String layer, String direction) {
    return 'Tournez $layer $direction';
  }

  @override
  String get moveFaceR => 'la face droite';

  @override
  String get moveFaceL => 'la face gauche';

  @override
  String get moveFaceU => 'la face du haut';

  @override
  String get moveFaceD => 'la face du bas';

  @override
  String get moveFaceF => 'la face avant';

  @override
  String get moveFaceB => 'la face arrière';

  @override
  String moveLayerInner(int depth, String face) {
    return 'la couche $depth depuis $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth couches d\'épaisseur)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'les couches $near à $far depuis $face';
  }

  @override
  String get moveLayerMiddle => 'la couche du milieu';

  @override
  String get moveDirUp => 'vers le haut';

  @override
  String get moveDirDown => 'vers le bas';

  @override
  String get moveDirLeft => 'vers la gauche';

  @override
  String get moveDirRight => 'vers la droite';

  @override
  String get moveDirClockwise => 'dans le sens horaire';

  @override
  String get moveDirCounter => 'dans le sens antihoraire';

  @override
  String get moveDirBackClockwise => 'dans le sens horaire, vu de l\'arrière';

  @override
  String get moveDirBackCounter => 'dans le sens antihoraire, vu de l\'arrière';

  @override
  String get moveDirHalf => 'd\'un demi-tour (deux fois)';

  @override
  String get moveRotateX =>
      'Basculez le cube entier : l\'avant monte vers le haut';

  @override
  String get moveRotateXPrime =>
      'Basculez le cube entier : l\'avant descend vers le bas';

  @override
  String get moveRotateX2 =>
      'Retournez le cube entier : l\'avant passe à l\'arrière';

  @override
  String get moveRotateY =>
      'Pivotez le cube entier : l\'avant va vers la gauche';

  @override
  String get moveRotateYPrime =>
      'Pivotez le cube entier : l\'avant va vers la droite';

  @override
  String get moveRotateY2 =>
      'Pivotez le cube entier d\'un demi-tour : l\'arrière vient devant';

  @override
  String get moveRotateZ =>
      'Roulez le cube entier dans le sens horaire : le haut va vers la droite';

  @override
  String get moveRotateZPrime =>
      'Roulez le cube entier dans le sens antihoraire : le haut va vers la gauche';

  @override
  String get moveRotateZ2 =>
      'Mettez le cube entier à l\'envers : le haut passe en bas';

  @override
  String get phaseReductionCenters => 'Centres';

  @override
  String get phaseReductionEdges => 'Apparier les arêtes';

  @override
  String get phaseReductionEdgeParity => 'Parité des arêtes';

  @override
  String get phaseReductionOllParity => 'Parité OLL';

  @override
  String get phaseReductionPllParity => 'Parité PLL';

  @override
  String get explainReductionCenterBlock =>
      'Des rotations de tranches qui ramènent plusieurs pièces de centre à la fois.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Amenez une pièce de centre $piece sur sa face avec un 3-cycle qui ne touche pas les centres terminés.';
  }

  @override
  String get explainReductionParityCenters =>
      'Reconstruisez les centres déplacés par la rotation de parité.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Assemblez les pièces de l\'arête $piece avec un 3-cycle ; les centres restent résolus.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Les dernières arêtes ne peuvent pas être appariées avec des 3-cycles seuls (parité des arêtes). Une rotation de tranche interne règle le problème.';

  @override
  String get explainReductionOllParity =>
      'Parité OLL : une arête est retournée, ce qui est impossible sur un 3×3. Cet algorithme la remet dans le bon sens.';

  @override
  String get explainReductionPllParity =>
      'Parité PLL : deux arêtes sont échangées, ce qui est impossible sur un 3×3. Cet algorithme les remet en place.';

  @override
  String get patternsTitle => 'Bibliothèque de motifs';

  @override
  String get patternsHint =>
      'Touchez un motif pour le regarder, puis reproduisez-le sur votre cube.';

  @override
  String get patternCheckerboard => 'Damier';

  @override
  String get patternCubeInCube => 'Cube dans le cube';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Points';

  @override
  String get patternCross => 'Croix';

  @override
  String get patternPython => 'Python';

  @override
  String get phasePattern => 'Former le motif';

  @override
  String get explainPatternStep =>
      'Suivez chaque mouvement sur votre cube. Touchez Résoudre pour revenir à l\'état normal.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Chronomètre';

  @override
  String get timerHoldToStart => 'Maintenez, puis relâchez pour démarrer';

  @override
  String get timerReleaseToStart => 'Relâchez pour démarrer';

  @override
  String get timerTapToStop => 'Touchez n\'importe où pour arrêter';

  @override
  String get timerInspectionToggle => 'Inspection de 15 s';

  @override
  String get timerLoadingScramble => 'Génération d\'un mélange…';

  @override
  String get timerPb => 'Record';

  @override
  String get timerSolves => 'Résolutions';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Supprimer';

  @override
  String get timerHistory => 'Historique';

  @override
  String get timerNoSolves =>
      'Aucune résolution pour l\'instant. Mélangez votre cube et c\'est parti !';

  @override
  String get timerNewPb => 'Nouveau record personnel !';

  @override
  String get timerClearHistory => 'Effacer l\'historique';

  @override
  String get timerScrambleHint => 'Blanc en haut, vert devant, puis mélangez :';

  @override
  String get dailyTitle => 'Défi du jour';

  @override
  String dailyFor(String date) {
    return 'Défi du $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Meilleure série : $count';
  }

  @override
  String get dailyDone => 'C\'est fait pour aujourd\'hui ! Revenez demain.';

  @override
  String get dailyNotDone =>
      'Résolvez le mélange du jour pour garder votre série.';

  @override
  String get dailySolveVirtual => 'Résoudre sur le cube 3D';

  @override
  String get dailyTimeIt => 'Chronométrer sur votre cube';

  @override
  String get dailyHint => 'Indice';

  @override
  String dailyHintText(String moves) {
    return 'Commencez par la croix blanche : $moves';
  }

  @override
  String get dailyHintFailed =>
      'Aucun indice n\'est disponible pour le moment.';

  @override
  String get lessonBasics => 'Découvrez le cube';

  @override
  String get lessonBasicsDesc => 'Pièces, faces et noms des mouvements.';

  @override
  String get stepBasicsPieces => 'Trois types de pièces';

  @override
  String get stepBasicsPiecesBody =>
      'Les centres ne bougent jamais et donnent sa couleur à chaque face. Les arêtes ont deux couleurs, les coins en ont trois. Résoudre, c\'est placer chaque arête et chaque coin à côté des centres de mêmes couleurs.';

  @override
  String get stepBasicsFaces => 'Six lettres de faces';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F et B désignent les faces droite, gauche, haut, bas, avant et arrière. Une lettre seule signifie un quart de tour dans le sens horaire, comme si vous regardiez cette face de face.';

  @override
  String get stepBasicsPrime => 'Tours prime et doubles';

  @override
  String get stepBasicsPrimeBody =>
      'Une apostrophe (R\') tourne dans l\'autre sens, antihoraire. Un 2 (U2) est un demi-tour : deux quarts de tour.';

  @override
  String get stepCrossGoal => 'L\'objectif';

  @override
  String get stepCrossGoalBody =>
      'Tenez le jaune en haut et le vert face à vous. Rassemblez d\'abord les quatre arêtes blanches autour du centre jaune, blanc vers le haut, comme les pétales d\'une fleur. Puis chacune descend sur le centre blanc, sa couleur latérale assortie au centre voisin.';

  @override
  String get stepCrossTop => 'Arête en haut';

  @override
  String get stepCrossTopBody =>
      'Une arête blanche en haut, blanc vers le haut, est un pétale de la marguerite. Tournez le dessus jusqu\'à ce que sa couleur latérale soit juste au-dessus du centre de même couleur, puis faites un demi-tour (180°) de cette face pour la poser sur le centre blanc.';

  @override
  String get stepCrossMiddle => 'Arête au milieu';

  @override
  String get stepCrossMiddleBody =>
      'Une arête coincée dans la couronne du milieu remonte d\'abord : montez son côté, écartez le dessus et redescendez le côté, ainsi les pièces placées ne bougent pas. C\'est maintenant un pétale en haut : alignez-le et faites un demi-tour de cette face.';

  @override
  String get stepCornersInsert => 'Au-dessus de sa place';

  @override
  String get stepCornersInsertBody =>
      'Tournez le dessus jusqu\'à ce que le coin blanc soit juste au-dessus de sa place, entre les deux centres de ses couleurs latérales. Ici, un tour du dessus et R U\' R\' suffisent : U amène le coin au-dessus et R U\' R\' l\'insère, blanc vers le bas.';

  @override
  String get stepCornersRepeat => 'Blanc vers le haut';

  @override
  String get stepCornersRepeatBody =>
      'Gardez la place devant à droite et répétez R U R\' U\' jusqu\'à ce que le blanc soit en bas : une fois s\'il regarde à droite, trois s\'il regarde en haut, cinq s\'il vous regarde. Le dessus semble en désordre ; il se remet tout seul.';

  @override
  String get stepMiddleRight => 'Arête vers la droite';

  @override
  String get stepMiddleRightBody =>
      'Cherchez une arête du haut sans jaune. Tournez le dessus jusqu\'à ce que sa couleur avant corresponde au centre face à vous. Si sa couleur du dessus correspond au centre de droite, envoyez-la à droite : U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Arête vers la gauche';

  @override
  String get stepMiddleLeftBody =>
      'Si sa couleur du dessus correspond plutôt au centre de gauche, utilisez le miroir : U\' L\' U L U F U\' F\'. La couronne blanche revient intacte à chaque fois.';

  @override
  String get stepYellowCross => 'Un seul algorithme';

  @override
  String get stepYellowCrossBody =>
      'Regardez seulement les arêtes jaunes du dessus. Tenez un L en arrière à gauche et une ligne de gauche à droite, puis faites F R U R\' U\' F\'. La ligne demande une fois, le L deux, le point jusqu\'à trois.';

  @override
  String get stepYellowEdges => 'Alignez les arêtes';

  @override
  String get stepYellowEdgesBody =>
      'Tournez le dessus jusqu\'à ce que deux arêtes correspondent à leurs centres. Avec l\'une derrière et l\'autre à droite, R U R\' U R U2 R\' U échange l\'arête avant et l\'arête gauche.';

  @override
  String get stepPlaceCorners => 'Cycle une fois';

  @override
  String get stepPlaceCornersBody =>
      'Un coin est placé quand ses couleurs correspondent aux trois centres autour, même mal orienté. Tenez un coin placé devant à droite : U R U\' L\' U R\' U\' L fait tourner les trois autres. Répétez jusqu\'à ce que les quatre soient placés.';

  @override
  String get stepTwistCorners => 'Deux coins tournés';

  @override
  String get stepTwistCornersBody =>
      'Avec un coin non résolu devant à droite, répétez R\' D\' R D par paires jusqu\'à ce que le jaune soit en haut, puis tournez seulement le dessus pour amener le suivant. Le bas semble cassé jusqu\'au dernier coin : continuez.';

  @override
  String get lessonCfopIntro => 'Qu\'est-ce que le CFOP ?';

  @override
  String get lessonCfopIntroDesc => 'Croix, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Quatre étapes';

  @override
  String get stepCfopOverviewBody =>
      'Les speedcubers résolvent la croix, associent chaque coin de la première couche à son arête du milieu (F2L), orientent la dernière couche (OLL) puis la permutent (PLL).';

  @override
  String get stepCfopCross => 'Planifiez une croix en trois mouvements';

  @override
  String get stepCfopCrossTwo => 'Planifiez une croix en deux mouvements';

  @override
  String get stepCfopCrossBody =>
      'En CFOP, la croix est planifiée pendant l\'inspection et construite en bas en huit mouvements environ.';

  @override
  String get lessonF2l => 'Bases du F2L';

  @override
  String get lessonF2lDesc => 'Associez un coin à son arête.';

  @override
  String get stepF2lRight => 'Insérez une paire';

  @override
  String get stepF2lRightBody =>
      'Quand un coin et son arête sont côte à côte en haut, amenez-les au-dessus de leur emplacement et insérez-les ensemble.';

  @override
  String get stepF2lLeft => 'Paire à gauche';

  @override
  String get stepF2lLeftBody =>
      'Le même cas de l\'autre côté est le miroir, U\' L\' U L. Une rotation du cube (y) vous permet d\'utiliser la main la plus pratique.';

  @override
  String get lessonOll => 'OLL en deux temps';

  @override
  String get lessonOllDesc => 'Rendez le dessus entièrement jaune.';

  @override
  String get stepOllSune => 'Un coin jaune en haut';

  @override
  String get stepOllSuneBody =>
      'Avec un coin jaune orienté vers le haut en avant à gauche, le Sune (R U R\' U R U2 R\') oriente les trois autres. La plupart des autres cas utilisent le Sune et son miroir.';

  @override
  String get lessonPll => 'PLL en deux temps';

  @override
  String get lessonPllDesc => 'Terminez le cube.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'La T-perm échange deux coins et deux arêtes. Utilisez-la pour placer les coins : tenez à droite les deux coins à échanger.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Une fois les coins placés, la U-perm fait tourner trois arêtes. Gardez le côté terminé à l\'arrière.';

  @override
  String get lessonTwoFirst => 'Construisez le côté blanc';

  @override
  String get lessonTwoFirstDesc => 'Formez une face avec des coins assortis.';

  @override
  String get stepTwoIntro => 'Seulement des coins';

  @override
  String get stepTwoIntroBody =>
      'Un 2×2, ce ne sont que huit coins : ni arêtes, ni centres. Construisez la couronne blanche en bas avec des côtés voisins assortis, puis finissez par une seule voie : Sune pour un dessus jaune, puis la T-perm ou la Y-perm.';

  @override
  String get lessonTwoOll => 'Le dessus tout jaune';

  @override
  String get lessonTwoOllDesc =>
      'Retournez-le, puis un mouvement amusant jusqu’à un dessus tout jaune.';

  @override
  String get lessonTwoPbl => 'Échangez les derniers coins';

  @override
  String get lessonTwoPblDesc => 'Un mouvement d’échange termine tout le cube.';

  @override
  String get stepTwoAdjacent => 'Échange adjacent';

  @override
  String get stepTwoAdjacentBody =>
      'Des phares, ce sont deux stickers identiques en haut d\'un même côté. Tournez le dessus jusqu\'à avoir les phares à gauche : les deux coins à échanger sont alors à droite. Faites la T-perm.';

  @override
  String get stepTwoDiagonal => 'Échange en diagonale';

  @override
  String get stepTwoDiagonalBody =>
      'Aucun phare nulle part : deux coins en diagonale doivent s\'échanger. Faites la Y-perm de n\'importe quel côté, puis tournez le dessus pour tout aligner.';

  @override
  String get lessonBigIntro => 'Les pièces des grands cubes';

  @override
  String get lessonBigIntroDesc => 'Centres, ailes et tranches.';

  @override
  String get stepBigPieces => 'Pas de centres fixes';

  @override
  String get stepBigPiecesBody =>
      'Sur un 4×4, chaque face a quatre pièces centrales mobiles et chaque arête est faite de deux ailes. Aucun centre n\'est fixe : vérifiez l\'ordre des couleurs sur un coin, blanc opposé au jaune, bleu au vert, rouge à l\'orange.';

  @override
  String get stepBigSlices => 'Tours larges et internes';

  @override
  String get stepSlicesInner => 'Tours internes sur deux faces';

  @override
  String get stepBigSlicesBody =>
      'Rw tourne ensemble les deux couches de droite. 2R ne tourne que la deuxième couche en partant de la droite. Ces tours déplacent les centres et les ailes.';

  @override
  String get lessonBigCenters => 'Centres';

  @override
  String get lessonBigCentersDesc => 'Regroupez les pièces de centre.';

  @override
  String get stepBigCenterCycle => 'Un 3-cycle de centres';

  @override
  String get stepBigCenterCycleBody =>
      'Ce commutateur déplace exactement trois pièces centrales et laisse tout le reste : les centres finis restent finis. Utilisez-le quand une pièce isolée refuse de rejoindre une barre.';

  @override
  String get lessonBigEdges => 'Apparier les arêtes';

  @override
  String get lessonBigEdgesDesc => 'Assemblez les ailes en arêtes complètes.';

  @override
  String get lessonBigSolve => 'Résoudre le 4×4 comme un 3×3';

  @override
  String get lessonBigSolveDesc =>
      'Finissez couronne par couronne, comme un 3×3.';

  @override
  String get introGoalBigSolve =>
      'Résolvez le 4×4 réduit comme un 3×3, couronne par couronne, avec des mouvements extérieurs uniquement.';

  @override
  String get introHowBigSolve =>
      'Désormais, uniquement des mouvements extérieurs, sinon les arêtes appairées se séparent.\nCroix et coins blancs, la couronne du milieu, puis la couronne jaune.\nUne arête retournée ou deux pièces échangées à la fin ? C’est la parité : la leçon suivante la corrige.';

  @override
  String get introHoldBigSolve =>
      'La couleur de la première couronne en bas, comme sur un 3×3 ; le coin à insérer devant à droite.';

  @override
  String get introWhyBigSolve =>
      'Les mouvements intérieurs sépareraient de nouveau centres et arêtes ; les extérieurs traitent chaque bloc comme une seule pièce de 3×3.';

  @override
  String get stepBigAsThree => 'C’est maintenant un 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Une fois centres et arêtes faits, le 4×4 se comporte comme un grand 3×3. Utilisez uniquement les mouvements extérieurs, couronne par couronne : croix et coins blancs, la couronne du milieu, puis la jaune. Le 4×4 n’a pas de centre fixe : les blocs de centre 2×2 que vous avez formés indiquent la couleur de chaque face.';

  @override
  String get stepBigEdgePair => 'Apparier et restaurer';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' aligne deux ailes assorties, R U R\' F R\' F\' R fait entrer une arête non appariée, et Uw remet les centres. Refermez toujours une tranche ouverte.';

  @override
  String get lessonBigParity => 'Parité';

  @override
  String get lessonBigParityDesc => 'Parités OLL et PLL sur les cubes pairs.';

  @override
  String get stepBigOllParity => 'Parité OLL';

  @override
  String get stepBigOllParityBody =>
      'Une seule arête retournée est impossible sur un 3×3 : c\'est la parité OLL, pas une erreur. Gardez-la devant, dans la couronne du haut, et jouez le long algorithme. Il échange aussi les arêtes gauche et droite du haut et deux coins ; les dernières étapes du 3×3 les corrigent.';

  @override
  String get stepBigPllParity => 'Parité PLL';

  @override
  String get stepBigPllParityBody =>
      'Deux arêtes échangées tout à la fin, et aucun algorithme de 3×3 ne convient ? C\'est la parité PLL. Tenez-les devant et derrière dans la couronne du haut : 2R2 U2 2R2 Uw2 2R2 2U2 les échange.';

  @override
  String get introGoalHeading => 'Quel est le but ?';

  @override
  String get introHowHeading => 'Comment fait-on ?';

  @override
  String get introHoldHeading => 'Comment le tenir';

  @override
  String get introWhyHeading => 'Pourquoi ça marche';

  @override
  String get introStart => 'Compris, commencer pas à pas';

  @override
  String get introDontShowAgain => 'Ne plus afficher automatiquement';

  @override
  String get introShowGoal => 'Voir l\'objectif';

  @override
  String get introStateStart => 'Départ';

  @override
  String get introStateGoal => 'Objectif';

  @override
  String get introPlayMorph => 'Lire du départ à l\'objectif';

  @override
  String get introGoalBasics =>
      'Apprenez à lire le cube : ses pièces, ses six faces et comment les lettres des mouvements les tournent.';

  @override
  String get introGoalCross =>
      'Formez une croix blanche en bas dont chaque arête blanche correspond aussi au centre voisin.';

  @override
  String get introGoalCorners =>
      'Placez les quatre coins blancs pour finir toute la première couronne : face blanche et couleurs latérales assorties.';

  @override
  String get introGoalMiddle =>
      'Placez les quatre arêtes de la couche du milieu pour résoudre les deux premières couches.';

  @override
  String get introGoalYellowCross =>
      'Formez une croix jaune en haut ; les couleurs des côtés n\'ont pas encore besoin de correspondre.';

  @override
  String get introGoalYellowEdges =>
      'Alignez chaque arête de la croix jaune avec le centre de son côté.';

  @override
  String get introGoalYellowCorners =>
      'Amenez chaque coin jaune à sa place, même s\'il est encore tourné.';

  @override
  String get introGoalTwistCorners =>
      'Tournez les coins jaunes dans le bon sens pour résoudre tout le cube.';

  @override
  String get introGoalCfopIntro =>
      'Découvrez le plan du speedcubing : croix, deux premières couches, puis dernière couche en deux étapes.';

  @override
  String get introGoalF2l =>
      'Insérez chaque coin blanc avec son arête du milieu et terminez deux couches à la fois.';

  @override
  String get introGoalOll =>
      'Rendez toute la face du haut jaune avec un ou deux algorithmes.';

  @override
  String get introGoalPll =>
      'Ramenez les pièces de la dernière couche à leur place pour finir le cube.';

  @override
  String get introGoalTwoFirst =>
      'Construisez une couche blanche complète sur le 2×2.';

  @override
  String get introGoalTwoOll => 'Rendez toute la face du haut du 2×2 jaune.';

  @override
  String get introGoalTwoPbl =>
      'Ramenez les derniers coins chez eux avec une T-perm ou une Y-perm, puis alignez le dessus pour résoudre le 2×2.';

  @override
  String get introGoalBigIntro =>
      'Découvrez le 4×4 : centres, paires d\'arêtes et coins, et les mouvements qui les tournent.';

  @override
  String get introGoalBigCenters =>
      'Rassemblez les pièces centrales de chaque face en un bloc d\'une seule couleur.';

  @override
  String get introGoalBigEdges =>
      'Appariez les pièces d\'arête identiques pour que chaque arête ressemble à une arête de 3×3.';

  @override
  String get introGoalBigParity =>
      'Corrigez les deux cas du 4×4 qu\'un 3×3 n\'a jamais : une arête retournée (parité OLL) ou deux arêtes échangées (parité PLL).';

  @override
  String get introHowBasics =>
      'Les centres ne bougent jamais : ils donnent la couleur de chaque face.\nChaque lettre tourne une face d\'un quart de tour dans le sens horaire.\nUne apostrophe (\') tourne dans l\'autre sens ; un 2 tourne deux fois.';

  @override
  String get introHoldBasics =>
      'Comme vous voulez : les centres ne bougent pas, les couleurs vous disent toujours quelle face est laquelle.';

  @override
  String get introWhyBasics =>
      'Chaque algorithme n\'est qu\'une suite de ces lettres : savoir les lire est la première compétence.';

  @override
  String get introHowCross =>
      'Montez chaque arête blanche en haut, blanc vers le haut, autour du centre jaune, comme les pétales d\'une fleur.\nTournez le dessus jusqu\'à ce que la couleur latérale d\'un pétale soit au-dessus de son centre.\nFaites un demi-tour de cette face pour le descendre ; répétez pour les quatre.';

  @override
  String get introHoldCross =>
      'Centre jaune en haut, centre blanc en bas pendant toute l\'étape. Tournez le dessus, pas le cube, pour aligner un pétale.';

  @override
  String get introWhyCross =>
      'Blanc vers le haut, un demi-tour de la face avant pose l\'arête sur le centre blanc, blanc vers le bas et côté déjà assorti.';

  @override
  String get introHowCorners =>
      'Tournez le dessus jusqu\'à ce qu\'un coin blanc soit au-dessus de sa place vide, devant à droite.\nRépétez R U R\' U\' : une fois si le blanc regarde à droite, trois s\'il regarde en haut, cinq s\'il vous regarde.\nFaites de même pour les trois autres coins.';

  @override
  String get introHoldCorners =>
      'Blanc en bas, jaune en haut. Le coin devant à droite, juste au-dessus de sa place.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' soulève l\'emplacement puis le remet : chaque tour oriente un peu le coin jusqu\'à ce que le blanc soit en bas, sans jamais casser la croix.';

  @override
  String get introHowMiddle =>
      'Cherchez une arête du haut sans jaune et faites correspondre sa couleur avant au centre en dessous.\nSa couleur du dessus dit où elle va : à droite ou à gauche.\nInsérez-la avec l\'algorithme de 8 mouvements ; la couronne blanche revient intacte.';

  @override
  String get introHoldMiddle =>
      'Blanc en bas, jaune en haut. L\'arête devant, sa couleur avant assortie au centre en dessous.';

  @override
  String get introWhyMiddle =>
      'L\'algorithme écarte l\'emplacement, glisse l\'arête et remet la couronne blanche. Une arête avec du jaune va en haut, jamais au milieu.';

  @override
  String get introHowYellowCross =>
      'Regardez seulement les arêtes jaunes du dessus : un point, un L ou une ligne.\nTenez le L en arrière à gauche, la ligne de gauche à droite, et faites F R U R\' U\' F\'.\nLa ligne demande une fois, le L deux, le point jusqu\'à trois.';

  @override
  String get introHoldYellowCross =>
      'Blanc en bas, jaune en haut. Le L en arrière à gauche, la ligne de gauche à droite ; le point, n\'importe comment.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' retourne deux arêtes du haut à la fois sans toucher aux deux premières couronnes.';

  @override
  String get introHowYellowEdges =>
      'Tournez le dessus jusqu\'à ce que deux arêtes correspondent à leurs centres.\nTenez-les derrière et à droite, puis faites R U R\' U R U2 R\' U.\nSi les deux bonnes arêtes sont opposées, faites-le d\'abord une fois de n\'importe quel côté.';

  @override
  String get introHoldYellowEdges =>
      'Jaune en haut. Une bonne arête derrière et l\'autre à droite.';

  @override
  String get introWhyYellowEdges =>
      'Cet algorithme ne bouge que des pièces du haut, donc les deux premières couronnes reviennent toujours.';

  @override
  String get introHowYellowCorners =>
      'Un coin est placé quand ses couleurs correspondent aux trois centres autour, même s\'il est mal orienté.\nGardez un coin placé devant à droite.\nU R U\' L\' U R\' U\' L fait tourner les trois autres ; répétez jusqu\'à ce qu\'ils soient tous placés.';

  @override
  String get introHoldYellowCorners =>
      'Jaune en haut. Un coin déjà placé devant à droite ; s\'il n\'y en a pas, n\'importe lequel.';

  @override
  String get introWhyYellowCorners =>
      'Il fait tourner trois coins en cercle et laisse en place celui de devant à droite : chaque répétition place davantage de coins.';

  @override
  String get introHowTwistCorners =>
      'Tenez un coin non résolu devant à droite.\nRépétez R\' D\' R D par paires jusqu\'à ce que son jaune soit en haut.\nTournez seulement le dessus pour le suivant ; le bas revient avec le dernier coin.';

  @override
  String get introHoldTwistCorners =>
      'Jaune en haut, le coin à orienter devant à droite. Entre deux coins, tournez seulement le dessus, jamais tout le cube.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D oriente le coin et mélange le bas, mais le bas revient une fois tous les coins orientés. S\'arrêter en route le laisse cassé.';

  @override
  String get introHowCfopIntro =>
      'Croix : quatre arêtes planifiées pendant l\'inspection.\nF2L : chaque coin entre avec son arête.\nL\'OLL rend le dessus jaune, puis la PLL remet les pièces en place.';

  @override
  String get introHoldCfopIntro =>
      'Les speedcubers font la croix en bas pour anticiper les pièces suivantes pendant qu\'ils tournent.';

  @override
  String get introWhyCfopIntro =>
      'Résoudre un coin avec son arête économise beaucoup de mouvements, et reconnaître les cas remplace les essais au hasard.';

  @override
  String get introHowF2l =>
      'Trouvez un coin et son arête dans la couche du haut.\nAssociez-les au-dessus de leur emplacement.\nInsérez la paire en trois ou quatre mouvements.';

  @override
  String get introHoldF2l =>
      'Croix en bas. L\'emplacement de la paire devant à droite, ou devant à gauche pour le miroir.';

  @override
  String get introWhyF2l =>
      'Un coin et son arête appariés entrent ensemble : deux couronnes avancent à la fois au lieu d\'une pièce à la fois.';

  @override
  String get introHowOll =>
      'D\'abord la croix jaune avec F R U R\' U\' F\'.\nPuis orientez les coins, par exemple avec le Sune.\nReconnaissez le cas au jaune que vous voyez.';

  @override
  String get introHoldOll =>
      'Jaune en haut. Pour Sune, le seul coin dont le jaune est en haut va devant à gauche.';

  @override
  String get introWhyOll =>
      'Séparer la dernière couronne en orientation puis permutation garde peu d\'algorithmes à apprendre.';

  @override
  String get introHowPll =>
      'Le dessus est déjà entièrement jaune.\nLa T-perm échange des coins ; la U-perm fait tourner trois arêtes.\nLisez les couleurs des côtés pour choisir l\'algorithme.';

  @override
  String get introHoldPll =>
      'Jaune en haut. T-perm : phares à gauche. U-perm : le côté fini derrière.';

  @override
  String get introWhyPll =>
      'Une fois le dessus tout jaune, seules les places des pièces sont fausses, et quelques échanges finissent le cube.';

  @override
  String get introHowTwoFirst =>
      'Choisissez un coin blanc comme repère, blanc vers le bas.\nAmenez chaque coin suivant au-dessus de sa place, devant à droite.\nRépétez R U R\' U\' jusqu\'à ce qu\'il entre avec les couleurs latérales assorties.';

  @override
  String get introHoldTwoFirst =>
      'Blanc en bas. La place vide devant à droite, son coin juste au-dessus dans la couronne du haut.';

  @override
  String get introWhyTwoFirst =>
      'Un 2×2 n\'a pas de centres : le premier coin placé fixe les couleurs de ses voisins, donc les côtés comptent, pas seulement le blanc.';

  @override
  String get introHowTwoOll =>
      'Comptez les coins dont le jaune est en haut.\nS\'il y en a un, placez-le devant à gauche et faites Sune : R U R\' U R U2 R\'.\nRecomptez et recommencez ; trois Sune au maximum.';

  @override
  String get introHoldTwoOll =>
      'Blanc en bas, jaune en haut. Avant chaque Sune, le coin dont le jaune est en haut devant à gauche.';

  @override
  String get introWhyTwoOll =>
      'Sune oriente les coins du haut sans casser la couronne blanche ; recompter vous dit comment le tenir ensuite.';

  @override
  String get introHowTwoPbl =>
      'Cherchez des phares : deux stickers identiques en haut d\'un même côté.\nDes phares d\'un côté : mettez-les à gauche et faites la T-perm.\nPas de phares : faites la Y-perm de n\'importe quel côté, puis alignez le dessus.';

  @override
  String get introHoldTwoPbl =>
      'Blanc en bas, jaune en haut. T-perm : phares à gauche. Y-perm : n\'importe quel côté face à vous.';

  @override
  String get introWhyTwoPbl =>
      'Avec le dessus jaune, seules les places des coins sont fausses : la T-perm échange deux voisins, la Y-perm deux en diagonale.';

  @override
  String get introHowBigIntro =>
      'Aucun centre n\'est fixe : quatre pièces centrales forment la couleur de chaque face.\nLes tours larges comme Rw tournent deux couches à la fois.\nLes tours internes comme 2R tournent une seule tranche intérieure.';

  @override
  String get introHoldBigIntro =>
      'Au début, comme vous voulez : sur un 4×4 aucun centre n\'est fixe, vous choisissez où va chaque couleur.';

  @override
  String get introWhyBigIntro =>
      'La réduction regroupe centres et pièces d\'arête pour résoudre le grand cube comme un 3×3.';

  @override
  String get introHowBigCenters =>
      'Vérifiez d\'abord l\'ordre des couleurs sur un coin.\nConstruisez deux centres opposés, puis les quatre autres.\nLes tranches intérieures déplacent les centres ; refermez toujours une tranche ouverte.';

  @override
  String get introHoldBigCenters =>
      'La face en construction devant, les centres finis à gauche et à droite, hors du chemin.';

  @override
  String get introWhyBigCenters =>
      'Une tranche déplace des centres et l\'annuler remet les centres finis : seule la pièce visée change.';

  @override
  String get introHowBigEdges =>
      'Trouvez les deux ailes aux deux mêmes couleurs.\nAlignez-les devant et réunissez-les avec Uw\'.\nÉchangez avec une arête non appariée, puis Uw remet les centres.';

  @override
  String get introHoldBigEdges =>
      'L\'arête à apparier dans les couches avant ; les arêtes finies rangées en haut et en bas.';

  @override
  String get introWhyBigEdges =>
      'Uw\' écarte les centres pour que deux ailes se rejoignent ; Uw les remet et votre travail reste intact.';

  @override
  String get introHowBigParity =>
      'Résolvez le 4×4 comme un 3×3 jusqu\'au blocage.\nUne arête retournée : le long algorithme de parité OLL.\nDeux arêtes échangées : 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'La dernière couronne en haut. Parité OLL : l\'arête retournée devant. Parité PLL : les arêtes échangées devant et derrière.';

  @override
  String get introWhyBigParity =>
      'Les ailes peuvent atteindre des états impossibles sur un 3×3 ; ces algorithmes tournent des tranches intérieures pour annuler exactement cela.';

  @override
  String get dirFaceR => 'Côté droit';

  @override
  String get dirFaceL => 'Côté gauche';

  @override
  String get dirFaceU => 'Rangée du haut';

  @override
  String get dirFaceD => 'Rangée du bas';

  @override
  String get dirFaceF => 'Face avant';

  @override
  String get dirFaceB => 'Face arrière';

  @override
  String get dirMiddle => 'Tranche du milieu';

  @override
  String get dirWholeCube => 'Cube entier';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, couche $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, $depth couches de profondeur';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, couches $near–$far';
  }

  @override
  String get dirUp => 'Vers le haut';

  @override
  String get dirDown => 'Vers le bas';

  @override
  String get dirLeft => 'Vers la gauche';

  @override
  String get dirRight => 'Vers la droite';

  @override
  String get dirClockwise => 'Sens horaire';

  @override
  String get dirCounter => 'Sens antihoraire';

  @override
  String get dirBackClockwise => 'Sens horaire, vu de l\'arrière';

  @override
  String get dirBackCounter => 'Sens antihoraire, vu de l\'arrière';

  @override
  String get dirHalf => 'Double tour (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Mélange pas à pas';

  @override
  String get dailyScrambleGuide => 'Guide de mélange en 3D';

  @override
  String get dailyShowMoves => 'Afficher les mouvements en texte';

  @override
  String get dailyHideMoves => 'Masquer les mouvements en texte';

  @override
  String get dailyScrambleGuideTitle => 'Guide de mélange';

  @override
  String get phaseDailyScramble => 'Mélangez le cube du jour';

  @override
  String get explainDailyScramble =>
      'Partez d\'un cube résolu, blanc en haut et vert devant, et reproduisez chaque rotation sur votre vrai cube.';

  @override
  String get stageCenters => 'Construire les blocs de centres';

  @override
  String get stageEdges => 'Apparier les arêtes extérieures et intérieures';

  @override
  String get stageParity => 'Résoudre la parité';

  @override
  String get stageCrown1 => 'Première couronne (blanche)';

  @override
  String get stageCrown2 => 'Deuxième couronne';

  @override
  String get stageCrown3 => 'Troisième couronne (jaune)';

  @override
  String get stageOrient => 'Orienter les pièces';

  @override
  String get stageFinish => 'Finir le cube';

  @override
  String get stageAsThree => 'Résoudre comme un 3×3';

  @override
  String get stageTwoByTwo => 'Résoudre le 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Étape $number sur $total : $title';
  }

  @override
  String get solveAllStagesDone => 'Toutes les étapes sont terminées. Bravo !';

  @override
  String get trackFiveByFive => '5×5 Professor’s Cube';

  @override
  String get trackSixBySix => 'Cube 6×6';

  @override
  String get lessonFiveIntro => 'Découvrir le 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Centres fixes, barres de centre, arêtes du milieu et ailes.';

  @override
  String get introGoalFiveIntro =>
      'Découvrez le 5×5 : centres fixes, barres de centre, arêtes du milieu et ailes.';

  @override
  String get introHowFiveIntro =>
      'La pièce du milieu de chaque face ne bouge jamais.\nChaque arête est une pièce du milieu avec deux ailes.\nLes tranches intérieures déplacent des pièces sans toucher l\'extérieur.';

  @override
  String get introHoldFiveIntro =>
      'Comme vous voulez : sur un 5×5 le milieu de chaque face ne bouge jamais, il montre sa couleur.';

  @override
  String get introWhyFiveIntro =>
      'Les centres fixes imposent le schéma de couleurs : impossible de construire les centres dans le mauvais ordre.';

  @override
  String get lessonFiveCenters => 'Centres du 5×5';

  @override
  String get lessonFiveCentersDesc =>
      'Construisez chaque centre avec des barres de trois.';

  @override
  String get introGoalFiveCenters =>
      'Construisez sur chaque face un bloc de centre 3×3 d\'une seule couleur.';

  @override
  String get introHowFiveCenters =>
      'Partez de la pièce centrale fixe : elle donne la couleur.\nFaites des barres de trois et glissez-les avec une tranche intérieure.\nLe mouvement qui fait entrer la barre remet aussi le centre fini.';

  @override
  String get introHoldFiveCenters =>
      'Le centre en construction devant ou en haut ; les centres finis en bas, à gauche ou à droite.';

  @override
  String get introWhyFiveCenters =>
      'Tranche, dessus, tranche retour : la tranche qui fait entrer la barre remet aussi les centres finis.';

  @override
  String get lessonFiveEdges => 'Arêtes du 5×5';

  @override
  String get lessonFiveEdgesDesc =>
      'Réunissez deux ailes et leur arête du milieu.';

  @override
  String get introGoalFiveEdges =>
      'Réunissez chaque arête du milieu et ses deux ailes pour que les 12 arêtes ressemblent à des pièces uniques.';

  @override
  String get introHowFiveEdges =>
      'Associez chaque aile à son arête du milieu, devant.\nTournez la tranche intérieure, échangez avec une arête non résolue, puis revenez.\nPour les dernières arêtes : tranche, retournement, tranche.';

  @override
  String get introHoldFiveEdges =>
      'L\'arête en construction devant ; les arêtes finies rangées dans les couches du haut et du bas.';

  @override
  String get introWhyFiveEdges =>
      'Ouvrir puis refermer la tranche intérieure réunit des ailes, et centres et arêtes rangées reviennent.';

  @override
  String get lessonFiveSolve => 'Résoudre le 5×5 comme un 3×3';

  @override
  String get lessonFiveSolveDesc => 'Finissez avec les trois couronnes.';

  @override
  String get introGoalFiveSolve =>
      'Résolvez le 5×5 réduit comme un 3×3, couronne par couronne, avec des tours extérieurs uniquement.';

  @override
  String get introHowFiveSolve =>
      'Désormais, tours extérieurs uniquement, sinon les arêtes appariées se séparent.\nCroix et coins blancs, la couronne du milieu, puis la couronne jaune.\nLes centres fixes montrent la couleur de chaque face.';

  @override
  String get introHoldFiveSolve =>
      'La couleur de la première couronne en bas, comme sur un 3×3 ; le coin à insérer devant à droite.';

  @override
  String get introWhyFiveSolve =>
      'Des tours intérieurs sépareraient à nouveau centres et arêtes ; les tours extérieurs traitent chaque bloc comme une pièce de 3×3.';

  @override
  String get lessonFiveParity => 'Parité des arêtes du 5×5';

  @override
  String get lessonFiveParityDesc =>
      'Réparez l\'arête dont les ailes sont échangées.';

  @override
  String get introGoalFiveParity =>
      'Corrigez la seule arête dont les deux ailes extérieures sont échangées : l\'unique parité du 5×5.';

  @override
  String get introHowFiveParity =>
      'Elle apparaît comme une dernière arête qui semble retournée.\nJouez une fois la longue correction en tranches intérieures.\nIl n\'y a pas de parité PLL sur un 5×5.';

  @override
  String get introHoldFiveParity =>
      'La dernière couronne en haut, l\'arête aux ailes échangées devant, dans la couronne du haut.';

  @override
  String get introWhyFiveParity =>
      'Sur un 5×5, seules les deux ailes extérieures d\'une arête peuvent s\'échanger : un seul algorithme suffit.';

  @override
  String get lessonSixIntro => 'Découvrir le 6×6';

  @override
  String get lessonSixIntroDesc =>
      'Pas de centre fixe et quatre pièces par arête.';

  @override
  String get introGoalSixIntro =>
      'Découvrez le 6×6 : seize pièces centrales par face et quatre pièces par arête.';

  @override
  String get introHowSixIntro =>
      'Aucun centre n\'est fixe : vous choisissez les couleurs en construisant.\nChaque arête a des ailes extérieures et intérieures.\nLes tours larges peuvent bouger jusqu\'à trois couches.';

  @override
  String get introHoldSixIntro =>
      'Au début, comme vous voulez : comme le 4×4, le 6×6 n\'a pas de centre fixe.';

  @override
  String get introWhySixIntro =>
      'Si vous résolvez un 4×4 et un 5×5, le 6×6 est la même réduction avec de plus gros blocs.';

  @override
  String get lessonSixCenters => 'Centres du 6×6';

  @override
  String get lessonSixCentersDesc =>
      'Construisez des centres 4×4 avec des barres de quatre.';

  @override
  String get introGoalSixCenters =>
      'Construisez sur chaque face un bloc de centre 4×4 d\'une seule couleur.';

  @override
  String get introHowSixCenters =>
      'Vérifiez d\'abord l\'ordre des couleurs sur un coin : aucun centre n\'est fixe.\nFaites des barres de quatre et réunissez-les.\nPour les deux derniers centres, déplacez les pièces une à une : tranche, dessus, annuler.';

  @override
  String get introHoldSixCenters =>
      'La face en construction devant, les centres finis à gauche, à droite ou en bas.';

  @override
  String get introWhySixCenters =>
      'Les barres se rejoignent par des tranches intérieures, chacune annulée : les centres finis restent entiers.';

  @override
  String get lessonSixEdges => 'Arêtes du 6×6';

  @override
  String get lessonSixEdgesDesc =>
      'Rassemblez les quatre pièces de chaque arête.';

  @override
  String get introGoalSixEdges =>
      'Rassemblez les quatre pièces de chaque arête pour que le 6×6 ait 12 arêtes nettes.';

  @override
  String get introHowSixEdges =>
      'Alignez devant les ailes extérieures et intérieures d\'une arête.\nLa couche large profonde fait entrer et sortir une arête.\nNe cassez jamais une arête finie pour libérer une pièce.';

  @override
  String get introHoldSixEdges =>
      'L\'arête en construction devant ; les arêtes finies rangées en haut et en bas.';

  @override
  String get introWhySixEdges =>
      'Le tour large profond écarte les centres pour que les ailes se rejoignent, puis les remet.';

  @override
  String get lessonSixSolve => 'Résoudre le 6×6 comme un 3×3';

  @override
  String get lessonSixSolveDesc => 'Finissez avec les trois couronnes.';

  @override
  String get introGoalSixSolve =>
      'Résolvez le 6×6 réduit comme un 3×3, couronne par couronne, avec des tours extérieurs uniquement.';

  @override
  String get introHowSixSolve =>
      'Désormais, tours extérieurs uniquement : une tranche casserait un centre ou une arête.\nLes centres construits montrent la couleur de chaque face.\nCroix et coins blancs, la couronne du milieu, puis la couronne jaune.';

  @override
  String get introHoldSixSolve =>
      'La couleur de la première couronne en bas, comme sur un 3×3 ; le coin à insérer devant à droite.';

  @override
  String get introWhySixSolve =>
      'Les tours extérieurs déplacent chaque centre 4×4 et chaque arête d\'un seul bloc, comme sur un 3×3.';

  @override
  String get lessonSixParity => 'Parité du 6×6';

  @override
  String get lessonSixParityDesc =>
      'Une arête retournée ou deux arêtes échangées.';

  @override
  String get introGoalSixParity =>
      'Corrigez les deux cas du 6×6 qu\'un 3×3 n\'a jamais : une arête retournée ou deux arêtes échangées.';

  @override
  String get introHowSixParity =>
      'Résolvez comme un 3×3 jusqu\'au blocage.\nUne arête retournée : la longue correction avec 3Rw.\nDeux arêtes échangées : la courte correction en doubles tours intérieurs.';

  @override
  String get introHoldSixParity =>
      'La dernière couronne en haut. L\'arête retournée devant ; pour deux arêtes échangées, devant et derrière.';

  @override
  String get introWhySixParity =>
      'Comme le 4×4, le 6×6 peut finir avec une arête retournée ou deux arêtes échangées ; des algorithmes en tranches intérieures les corrigent sans toucher au reste.';

  @override
  String get stepFivePieces => 'Les pièces du 5×5';

  @override
  String get stepFivePiecesBody =>
      'La pièce du milieu de chaque face ne bouge jamais, donc le schéma de couleurs ne peut pas être faux. Autour, huit pièces centrales : centres de coin et centres d\'arête ne changent jamais de type. Chaque arête est une pièce du milieu avec deux ailes.';

  @override
  String get stepFiveSlices => 'Trois sortes de tours';

  @override
  String get stepFiveSlicesBody =>
      'Un tour extérieur tourne une face. Un tour large tourne une face avec la couche derrière elle. Un tour de tranche intérieure ne tourne qu\'une couche intérieure : c\'est ainsi que les pièces changent de place sans toucher l\'extérieur.';

  @override
  String get stepFiveCenterBar => 'Barres de centre';

  @override
  String get stepFiveCenterBarBody =>
      'Formez une rangée de trois pièces centrales assorties, faites-la entrer avec une tranche intérieure, tournez le dessus et revenez : le mouvement qui fait entrer la barre remet aussi le centre fini. Trois barres font un centre.';

  @override
  String get stepFiveCenterSwap => 'Échanger sans casser';

  @override
  String get stepFiveCenterSwapBody =>
      'Pour déplacer une seule pièce de centre : tournez une tranche intérieure, tournez le haut, annulez la tranche et remettez le haut. Les centres finis reviennent à chaque fois.';

  @override
  String get stepFiveEdgePair => 'Apparier les ailes à l\'arête du milieu';

  @override
  String get stepFiveEdgePairBody =>
      'Alignez une aile à côté de son arête du milieu devant, descendez la tranche intérieure, échangez avec une arête non résolue grâce à une courte gâchette, puis remontez la tranche.';

  @override
  String get stepFiveEdgeLast => 'Les dernières arêtes';

  @override
  String get stepFiveEdgeLastBody =>
      'Plus d\'arête libre à faire entrer ? Utilisez tranche, retournement, tranche : un tour large, une courte gâchette et le tour large retour apparient les dernières arêtes sans casser les arêtes finies.';

  @override
  String get stepFiveAsThree => 'C\'est maintenant un 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Centres et arêtes faits, le 5×5 se comporte comme un grand 3×3. Utilisez seulement des tours extérieurs et avancez couronne par couronne : croix et coins blancs, la couronne du milieu, puis la jaune. Le 5×5 n\'a pas de parité PLL.';

  @override
  String get stepFiveEdgeParity => 'Échanger les ailes de la dernière arête';

  @override
  String get stepFiveEdgeParityBack => 'Arête cassée à l\'arrière';

  @override
  String get stepFiveEdgeParityBody =>
      'Parfois la dernière arête a ses deux ailes extérieures échangées et paraît retournée : c\'est l\'unique parité du 5×5. Tenez-la devant, dans la couronne du haut, et jouez une fois l\'algorithme en tranches intérieures ; tout le reste revient en place.';

  @override
  String get stepSixPieces => 'Les pièces du 6×6';

  @override
  String get stepSixPiecesBody =>
      'Comme un 4×4, un 6×6 n\'a pas de centre fixe : seize pièces centrales forment chaque couleur, vérifiez donc d\'abord l\'ordre des couleurs sur un coin. Chaque arête a quatre ailes : deux extérieures et deux intérieures.';

  @override
  String get stepSixSlices => 'Tourner des couches plus profondes';

  @override
  String get stepSixSlicesBody =>
      'Les tours larges peuvent bouger deux ou trois couches depuis une face. Les tranches intérieures de deuxième ou troisième couche sont les outils des centres et des arêtes.';

  @override
  String get stepSixCenterBar => 'Barres de quatre';

  @override
  String get stepSixCenterBarBody =>
      'Formez des rangées de quatre pièces centrales assorties et rapprochez-les avec des tranches intérieures, en annulant chaque tranche, jusqu\'à obtenir un bloc 4×4 d\'une seule couleur.';

  @override
  String get stepSixCenterSwap => 'Une pièce à la fois';

  @override
  String get stepSixCenterSwapBody =>
      'Tournez la troisième tranche, le dessus, annulez, revenez : une pièce centrale bouge et les centres finis reviennent. Utilisez-le pour les deux derniers centres, quand aucune barre ne rentre.';

  @override
  String get stepSixEdgePair => 'Quatre pièces, une arête';

  @override
  String get stepSixEdgePairBody =>
      'Rassemblez les quatre ailes d\'une arête devant avec la couche large profonde, échangez avec une arête non résolue grâce à une courte gâchette, puis ramenez la couche large.';

  @override
  String get stepSixEdgeLast => 'Les dernières arêtes';

  @override
  String get stepSixEdgeLastBody =>
      'Appariez les dernières arêtes avec une courte gâchette entre un tour large profond et son annulation : les arêtes finies restent appariées. Ne cassez jamais une arête finie pour libérer une pièce.';

  @override
  String get stepSixAsThree => 'C\'est maintenant un 3×3';

  @override
  String get stepSixAsThreeBody =>
      'Avec des centres 4×4 et des arêtes appariées, résolvez le 6×6 comme un 3×3, couronne par couronne, en tours extérieurs uniquement. Une arête retournée ou deux échangées à la fin, c\'est la parité, pas une erreur.';

  @override
  String get stepSixOllParity => 'Une arête retournée';

  @override
  String get stepSixOllParityBody =>
      'Une seule arête qui semble retournée dans la dernière couronne, c\'est la parité. Tenez-la devant, dans la couronne du haut, et jouez la longue correction : elle retourne ses quatre ailes, échange aussi les arêtes gauche et droite du haut et ne touche pas aux deux premières couronnes.';

  @override
  String get stepSixPllParity => 'Deux arêtes échangées';

  @override
  String get stepSixPllParityBody =>
      'Si deux arêtes semblent échangées tout à la fin, tenez-les devant et derrière dans la couronne du haut et jouez la courte correction en doubles tours intérieurs : les quatre ailes des deux arêtes s\'échangent.';

  @override
  String get stepSixWingRule => 'Quatre ailes ou deux ?';

  @override
  String get stepSixWingRuleBody =>
      'Une arête du 6×6 compte 4 ailes. Avant de corriger une arête qui semble retournée, regardez bien : si les 4 ailes sont retournées, utilisez la parité OLL classique sur 3 couches ; si seules les 2 ailes intérieures sont retournées, utilisez la parité des ailes intérieures. Le cube montre le cas des ailes intérieures.';

  @override
  String get stepSixInnerWingParity => 'Deux ailes intérieures retournées';

  @override
  String get stepSixInnerWingParityBody =>
      'Ici, les ailes extérieures de l\'arête avant du haut sont bonnes et seules les 2 ailes intérieures sont retournées. Gardez cette arête devant, dans la couronne du haut, et ne tournez que les troisièmes tranches (3R, 3L) : les ailes intérieures se remettent en place et le reste du cube reste résolu.';

  @override
  String get stageTwoFirstLayer => 'Construire la couche du bas';

  @override
  String get stageTwoTopColor => 'Rendre le dessus d\'une seule couleur';

  @override
  String get stageTwoFinish => 'Finir les coins';

  @override
  String get explainTwoFirstLayer =>
      'Complétez la couche du bas : ses quatre coins vont ensemble et avec les couleurs des côtés.';

  @override
  String get explainTwoTopColor =>
      'Tournez jusqu\'à ce que les quatre autocollants du dessus soient de la même couleur, sans casser la couche du bas.';

  @override
  String get explainTwoFinish =>
      'Placez les derniers coins pour finir le cube.';

  @override
  String get tabSolve => 'Résoudre';

  @override
  String get tabScan => 'Scanner';

  @override
  String get tabAcademy => 'Académie';

  @override
  String get tabTrain => 'S\'entraîner';

  @override
  String get openCubeSolver => 'Ouvrir le cube 3D et le solveur';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Entraînement';

  @override
  String get trainSubtitle => 'Affûtez vos compétences chaque jour.';

  @override
  String get settings => 'Paramètres';

  @override
  String get settingsSoundHaptics => 'Son et vibrations';

  @override
  String get settingsSoundHapticsDesc =>
      'Clics et vibrations quand vous tournez le cube.';

  @override
  String get settingsAnimationSpeed => 'Vitesse d\'animation par défaut';

  @override
  String get settingsAnimationSpeedDesc =>
      'La vitesse à laquelle le cube tourne quand les mouvements sont joués.';

  @override
  String get settingsResetProgress => 'Réinitialiser la progression';

  @override
  String get settingsResetProgressDesc =>
      'Efface les leçons terminées de l\'Académie et votre série quotidienne.';

  @override
  String get resetProgressTitle => 'Réinitialiser toute la progression ?';

  @override
  String get resetProgressBody =>
      'Vos leçons terminées et votre série quotidienne seront effacées. Action irréversible.';

  @override
  String get resetProgressDone => 'Progression réinitialisée.';

  @override
  String get cancel => 'Annuler';

  @override
  String get settingsPrivacyAds => 'Confidentialité et publicités';

  @override
  String get settingsPrivacyAdsDesc =>
      'Consultez ou modifiez vos choix de consentement publicitaire.';

  @override
  String get playbackPrevious => 'Précédent';

  @override
  String get playbackNext => 'Suivant';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Résolu en $count mouvements !',
      one: 'Résolu en $count mouvement !',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Façonnez la prochaine version';

  @override
  String get feedbackBody =>
      'Envie de proposer une fonctionnalité ou d\'influencer la prochaine version de CubeMentor ? Écrivez-nous à :';

  @override
  String get feedbackEmailCopied =>
      'Aucune app de messagerie trouvée : l\'adresse a été copiée dans le presse-papiers.';

  @override
  String get adWatchToUnlock => 'Voir une pub';

  @override
  String get adLoading => 'Chargement d\'une courte vidéo…';

  @override
  String get adRewardNotEarned => 'Regardez la vidéo en entier pour débloquer.';

  @override
  String get adUnavailableFreePass =>
      'Aucune vidéo disponible pour l\'instant — débloqué gratuitement cette fois.';

  @override
  String get settingsPrivacyAdsError =>
      'Impossible d\'ouvrir les options de confidentialité. Réessayez plus tard.';

  @override
  String get celebrateAnon => 'Bravo !';

  @override
  String get celebrateCubeSolved => 'Cube résolu !';

  @override
  String get celebrateDailyDone => 'Défi du jour réussi !';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit mouvements',
      one: '$count / $limit mouvement',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Tout mélange peut se résoudre en $limit mouvements ou moins',
      one: 'Tout mélange peut se résoudre en $limit mouvement ou moins',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Plus tard';

  @override
  String get settingsColorScheme => 'Schéma de couleurs du cube';

  @override
  String get colorSchemeWestern => 'Occidental';

  @override
  String get colorSchemeJapanese => 'Japonais';

  @override
  String get colorSchemeWesternDesc =>
      'Blanc opposé au jaune, bleu opposé au vert';

  @override
  String get colorSchemeJapaneseDesc =>
      'Blanc opposé au bleu, jaune opposé au vert';

  @override
  String dailyYourTime(String time) {
    return 'Votre temps : $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Vous avez $seconds secondes pour inspecter le cube. Touchez pour lancer le compte à rebours.';
  }

  @override
  String get timerInspectTapReady => 'Touchez quand vous êtes prêt à résoudre';

  @override
  String timerInspectPlus2(int seconds) {
    return 'L\'inspection a dépassé $seconds s, le chrono est parti tout seul : pénalité de +2 s';
  }

  @override
  String timerAvgOf(int count) {
    return 'Moyenne de $count';
  }

  @override
  String get timerAvgNote =>
      'Les moyennes écartent le meilleur et le pire temps';

  @override
  String get timerPbSub => 'Meilleur temps';

  @override
  String get timerPlus2Caption => 'Pénalité de +2 s';

  @override
  String get timerDnfCaption => 'Non terminé (DNF)';

  @override
  String get timerDeleteCaption => 'Supprimer cette résolution';

  @override
  String get patternBullsEye => 'Œil de bœuf';

  @override
  String get patternFramedCenter => 'Centre encadré';

  @override
  String get patternBlockCheckerboard => 'Damier de blocs';

  @override
  String get patternCubeInCubeInCube => 'Cube dans un cube dans un cube';

  @override
  String get patternUnionJack => 'Union Jack';

  @override
  String get patternKilt => 'Kilt';

  @override
  String get patternSixTs => 'Six T';

  @override
  String get patternTwinPeaks => 'Pics jumeaux';

  @override
  String get patternSpiral => 'Spirale';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Points centraux';

  @override
  String get patternStripes => 'Rayures';

  @override
  String get patternAnaconda => 'Anaconda';

  @override
  String get patternZigzag => 'Zigzag';

  @override
  String get patternFourSpots => 'Quatre points';

  @override
  String get patternGreenMamba => 'Mamba vert';

  @override
  String get patternPlusMinus => 'Plus moins';

  @override
  String guideStepCounter(int current, int total) {
    return 'Étape $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Mouvement $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Mouvement $current / $total';
  }

  @override
  String get dailyStep1Title => 'Étape 1 : mélangez votre cube';

  @override
  String get dailyStep2Title => 'Étape 2 : résolvez le cube';

  @override
  String dailyPersonalBest(String time) {
    return 'Record personnel : $time';
  }

  @override
  String get dailyRecentDays => 'Derniers jours';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count jours ! Vous êtes en feu !',
      one: 'Série de 1 jour ! Vous êtes en feu !',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Cube mélangé ! À vous de le résoudre';

  @override
  String get dailyCongratsTitle => 'Félicitations !';

  @override
  String dailyCongratsBody(String time) {
    return 'Vous avez résolu le défi du jour en $time.';
  }

  @override
  String get dailyCongratsDone => 'Retour au défi';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motifs',
      one: '$count motif',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'Demi-tour · 180°';

  @override
  String get homeAcademy => 'Académie';

  @override
  String get homePatterns => 'Motifs sympas';

  @override
  String get homePractice => 'Chrono et défi du jour';

  @override
  String get homeTapToPlay => 'Touchez le cube pour jouer en 3D';

  @override
  String get homeScanSolveDesc => 'Caméra ou saisie manuelle';

  @override
  String get homeAcademyDesc => 'Leçons pas à pas';

  @override
  String get homePatternsDesc => 'Motifs 3D spectaculaires';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'Le défi du jour vous attend';

  @override
  String get scanChoiceSubtitle => 'Comment veux-tu commencer ?';

  @override
  String get scanChoiceCamera => 'Scanner avec la caméra';

  @override
  String get scanChoiceCameraDesc =>
      'Montre chaque face à la caméra et obtiens la solution.';

  @override
  String get academyAllSizes => 'Toutes les tailles';

  @override
  String homeAcademyProgress(int done, int total) {
    return '$done / $total leçons terminées';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total terminées';
  }

  @override
  String get lessonStageConcept => 'Concept';

  @override
  String get lessonStageExamples => 'Exemples';

  @override
  String get lessonStagePractice => 'Pratique';

  @override
  String get lessonStageNext => 'Bravo !';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Étape $index sur $total : $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Exemple $index sur $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Pratique $index sur $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Passez directement à $lesson.';
  }

  @override
  String get lessonFreePractice => 'Entraînement libre';

  @override
  String freePracticeBanner(String topic) {
    return 'Entraînez-vous librement : résolvez le cube du début jusqu\'à $topic !';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Tournez la face du centre $face dans le sens de la flèche. Le centre ne bouge pas ; seules les pièces autour voyagent.';
  }

  @override
  String cueTrigger(String front) {
    return 'Gâchette main droite, $front face à vous : face droite vers le haut, haut vers la gauche, face droite vers le bas, haut de retour vers la droite.';
  }

  @override
  String get cueTriggerBack =>
      'La sixième gâchette d\'affilée ramène le cube exactement à son état de départ. Six est le chiffre magique !';

  @override
  String cueSliceInner(String face) {
    return 'Tournez seulement la tranche intérieure à côté de la face $face. La face elle-même ne bouge pas, donc les centres se séparent.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Un mouvement large : la face $face et la tranche voisine tournent ensemble, comme une seule couche épaisse.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Tournez tout le cube pour que le centre $top soit en haut et le centre $front face à vous.';
  }

  @override
  String get cueTurnTop =>
      'Tournez seulement la couche du haut, comme l\'indique la flèche, pour préparer l\'algorithme suivant.';

  @override
  String get cueAlignTop =>
      'Dernier mouvement : tournez la couche du haut pour aligner ses couleurs. Terminé !';

  @override
  String cueCrossTop(String piece, String center) {
    return 'L\'arête $piece est dans la couche du haut. Tournez le haut jusqu\'à ce qu\'elle soit juste au-dessus du centre $center, puis tournez cette face deux fois pour la descendre.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'L\'arête $piece est coincée dans la couche du milieu. Remontez-la, alignez-la au-dessus du centre $center, puis descendez-la.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'L\'arête $piece est à sa place mais retournée : son blanc regarde sur le côté. Sortez-la et montez-la, blanc vers le haut, puis redescendez-la à côté du centre $center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'Façon CFOP : le bas peut tourner aussi. Placez l\'arête $piece et tournez le bas pour l\'aligner avec le centre $center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Tournez le haut pour que le coin $piece soit juste au-dessus de son emplacement, entre les côtés $a et $b. Répétez la gâchette main droite jusqu\'à ce qu\'il tombe en place, bien orienté.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'Le coin $piece est à sa place mais mal orienté. Une gâchette le sort (un coin jaune prend sa place) ; continuez à répéter au même endroit jusqu\'à ce qu\'il revienne, blanc en bas. Ne tournez pas le cube pour le poursuivre.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Tournez le haut jusqu\'à aligner l\'arête $piece avec le centre $a, puis envoyez-la en bas à droite, dans l\'emplacement entre $a et $b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Tournez le haut jusqu\'à aligner l\'arête $piece avec le centre $a, puis envoyez-la en bas à gauche, dans l\'emplacement entre $a et $b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'L\'arête $piece est à sa place mais retournée. Insérez-y une arête jaune pour la faire remonter, puis réinsérez-la entre $a et $b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Une ligne jaune : tournez le haut pour qu\'elle aille de gauche à droite, gardez $front face à vous, puis faites l\'algorithme de la croix jaune.';
  }

  @override
  String cueYellowL(String front) {
    return 'Un L jaune : tournez le haut pour que le L pointe vers l\'arrière gauche, gardez $front face à vous, puis faites l\'algorithme. Il devient une ligne.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Seul le centre est jaune : un point. Appliquez l\'algorithme une fois, $front face à vous, pour obtenir un L. Un point peut demander trois tours, alors continuez.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Tournez le haut jusqu\'à ce que l\'arête $piece corresponde au centre $center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Deux arêtes correctes sont à l\'arrière et à droite. $front face à vous, faites l\'échange : les arêtes avant et gauche permutent.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Les arêtes correctes sont face à face. Faites l\'échange une fois, $front face à vous ; ensuite deux voisines correspondent.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'Le coin $piece est déjà à sa place. Gardez-le en avant à droite, $front face à vous, et permutez les trois autres coins.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Aucun coin jaune n\'est encore à sa place. Faites un cycle, $front face à vous ; ensuite un coin est bien placé.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Orientez le coin $piece devant à droite : répétez la gâchette du bas par paires jusqu\'à ce que son jaune soit en haut. Les couronnes du bas semblent en désordre ; elles reviennent avec le dernier coin !';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Le coin $piece a besoin de quatre gâchettes cette fois. Continuez : le jaune remonte toujours après deux ou quatre.';
  }

  @override
  String get cueTwistNext =>
      'Tournez seulement la couche du haut pour amener le coin mal orienté suivant en avant à droite. Ne tournez pas tout le cube maintenant !';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Associez le coin $piece à l\'arête $edge en haut, puis insérez la paire dans l\'emplacement entre $a et $b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'Le coin $piece est coincé dans son emplacement avec la mauvaise arête. Sortez-le d\'abord en haut, puis formez la paire et insérez-la.';
  }

  @override
  String cueOllSune(String front) {
    return '$front face à vous, faites le Sune pour orienter les coins jaunes vers le haut.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Un seul Sune ne suffisait pas cette fois. Tournez le haut et refaites le Sune, $front face à vous.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Deux coins doivent permuter. Gardez la paire assortie (les « phares ») à gauche, $front face à vous, et faites la T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Les coins sont faits. Gardez l\'arête $piece à l\'arrière et permutez les trois autres arêtes avec la U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'Aucune arête du haut ne correspond encore à son centre. Faites la U-perm une fois depuis n\'importe quel côté ; ensuite une arête correspond.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Deux coins voisins du haut doivent permuter. Gardez la paire assortie à gauche, $front face à vous, et faites l\'échange.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Les deux coins à échanger sont en diagonale. Faites l\'échange diagonal, $front face à vous.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Ramenez la pièce de centre $color égarée avec le 3-cycle de centres : tranche, haut, tranche, puis tout en arrière.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Toute une barre de pièces de centre $color est sur la mauvaise face. Soulevez-la avec la tranche, tournez le haut et ramenez-la chez elle.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Associez les deux pièces d\'arête $piece : alignez-les, tournez la tranche, échangez une arête non appariée avec les mouvements main droite, puis remettez la tranche.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Les dernières arêtes : appariez l\'arête $piece avec l\'algorithme des deux dernières arêtes, qui garde intactes toutes les arêtes finies.';
  }

  @override
  String cueParityOll(String front) {
    return 'Parité OLL : une arête du haut est retournée, ce qui n\'arrive jamais sur un 3×3. Gardez-la devant, $front face à vous, et appliquez la correction de parité avant tout OLL normal.';
  }

  @override
  String get cueParityPll =>
      'Parité PLL : deux arêtes du haut sont échangées, ce qui n\'arrive jamais sur un 3×3. Gardez-les devant et derrière, appliquez l\'échange de parité, puis alignez le dessus.';

  @override
  String cueParityFive(String front) {
    return 'Parité d\'arête : les deux ailes extérieures d\'une arête sont échangées, l\'unique parité du 5×5. Gardez cette arête devant, $front face à vous, et appliquez la correction une fois.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Parité des ailes intérieures : seules les 2 ailes intérieures de l\'arête du haut sont retournées. Gardez-la devant, $front face à vous, et ne tournez que les troisièmes tranches.';
  }

  @override
  String get wingRuleAllFour => 'Les 4 ailes retournées';

  @override
  String get wingRuleAllFourFix => 'Parité OLL sur 3 couches (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Seules les 2 ailes intérieures retournées';

  @override
  String get wingRuleInnerTwoFix => 'Parité des ailes intérieures (3R)';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingWhatTitle => 'Ton cube, résolu en quelques secondes.';

  @override
  String get onboardingWhatBody =>
      'Résolvez, apprenez et jouez avec tous les cubes du 2×2 au 6×6.';

  @override
  String get onboardingScanTitle => 'Vise, scanne, c’est fait !';

  @override
  String get onboardingScanBody =>
      'Visez avec la caméra, suivez la solution en 3D.';

  @override
  String get onboardingLearnTitle => 'Apprenez à l’Académie';

  @override
  String get onboardingLearnBody =>
      'De courtes leçons, de zéro au cube résolu.';

  @override
  String get scanChoiceManualDesc =>
      'Saisissez les couleurs de chaque face, autocollant par autocollant.';

  @override
  String get scanChoiceManual => 'Saisir les couleurs';

  @override
  String get scanTryAgain => 'Réessayer';

  @override
  String get scanEditManually => 'Corriger les couleurs à la main';

  @override
  String get crownExplain =>
      'Une couronne est une couche horizontale du cube : la première couronne est la couche blanche en bas, la deuxième est la couche du milieu et la troisième est la couche jaune en haut.';

  @override
  String get lessonObjectiveHeading => 'Ta mission';

  @override
  String get dirRowTop => 'Rangée du haut de la face avant';

  @override
  String get dirRowBottom => 'Rangée du bas de la face avant';

  @override
  String get dirColumnRight => 'Colonne de droite de la face avant';

  @override
  String get dirColumnLeft => 'Colonne de gauche de la face avant';

  @override
  String get solveChoiceTitle => 'Comment voulez-vous le résoudre ?';

  @override
  String get solveChoiceFastDesc =>
      'La solution la plus courte, mouvement par mouvement.';

  @override
  String get solveChoiceGuidedDesc =>
      'Apprenez la méthode des 3 couronnes étape par étape.';

  @override
  String get guidedSolvedTitle => 'Résolu !';

  @override
  String get guidedSolvedBody =>
      'Vous avez suivi chaque étape et résolu le cube.';

  @override
  String get solveAgain => 'Résoudre à nouveau';

  @override
  String get backToHome => 'Retour à l’accueil';

  @override
  String get dailyStatTime => 'Temps du jour';

  @override
  String get dailyStatBest => 'Record personnel';

  @override
  String get dailyStatStreak => 'Série actuelle';

  @override
  String get dailyStatBestStreak => 'Meilleure série';

  @override
  String get privacyPolicyTitle => 'Politique de confidentialité';

  @override
  String get settingsPrivacyPolicyDesc =>
      'Ce que CubeMentor enregistre et ce qu’utilisent les publicités.';

  @override
  String get privacyIntro =>
      'CubeMentor fonctionne sans compte et sans serveurs à lui. Cette page explique ce qui reste sur votre appareil et ce qu’utilise notre partenaire publicitaire.';

  @override
  String get privacyDataTitle => 'Vos données restent sur votre appareil';

  @override
  String get privacyDataBody =>
      'Votre langue, vos réglages, votre progression dans les leçons, vos temps et votre série quotidienne sont enregistrés uniquement sur cet appareil. Nous n’avons pas de serveurs, nous ne les recevons donc jamais. Désinstaller l’app les supprime.';

  @override
  String get privacyCameraTitle => 'Caméra';

  @override
  String get privacyCameraBody =>
      'La caméra n’est utilisée que pendant le scan d’un cube. Les images sont analysées sur votre appareil pour lire les couleurs des autocollants ; aucune photo ni vidéo n’est enregistrée ou envoyée.';

  @override
  String get privacyAdsTitle => 'Publicités';

  @override
  String get privacyAdsBody =>
      'L’app affiche des publicités Google AdMob. Google peut utiliser des identifiants de l’appareil et des données d’interaction publicitaire pour afficher et mesurer les annonces, comme décrit dans la politique de confidentialité de Google. Là où la loi l’exige, votre consentement est d’abord demandé et vous pouvez le modifier dans les Réglages.';

  @override
  String get privacyContactTitle => 'Contact';

  @override
  String privacyContactBody(String email) {
    return 'Des questions sur la confidentialité ? Écrivez-nous à $email.';
  }

  @override
  String get scanTurnLeftShort => 'Tournez à gauche';

  @override
  String get scanTurnRightShort => 'Tournez à droite';

  @override
  String get scanTurnDownShort => 'Basculez vers le bas';

  @override
  String get scanTurnUpShort => 'Basculez vers le haut';

  @override
  String get scanFlipCube => 'Retournez le cube (180°)';

  @override
  String get scanPreviewBadge =>
      'Aperçu · couleurs finales vérifiées après les 6 faces';

  @override
  String get scanRescanThisFace => 'Rescanner cette face';

  @override
  String get scanStartOverTitle => 'Recommencer ?';

  @override
  String get scanStartOverBody =>
      'Les 6 faces scannées seront effacées. Pour corriger une seule face, rescannez simplement celle-ci.';

  @override
  String get scanZoomHint =>
      'Touchez une face pour l\'agrandir et corriger ses couleurs';

  @override
  String get scanFaceEditorDone => 'Terminé';

  @override
  String get scanReportInaccurate => 'Signaler un scan inexact';

  @override
  String get scanReportSaved =>
      'Scan enregistré sur cet appareil pour aider à améliorer le scanner.';

  @override
  String get scanReportCopy => 'Copier';

  @override
  String get scanReportCopied => 'Données du scan copiées';

  @override
  String get scanReportFailed => 'Impossible d\'enregistrer le scan.';

  @override
  String get scanIssueInnerCenters =>
      'Certains autocollants de centre semblent faux : chaque couleur doit avoir le même nombre de centres.';

  @override
  String get scanIssueEdges =>
      'Vérifie les autocollants d’arête qui clignotent : leurs couleurs ne vont pas.';

  @override
  String solveTitle(int size) {
    return 'Résolution $size×$size';
  }

  @override
  String get resetView => 'Réinitialiser la vue';

  @override
  String get holdTitle => 'Tiens ton cube comme ceci';

  @override
  String get holdFlipBack =>
      'La dernière face scannée était celle du dessous. Bascule le haut vers toi une fois, pour que la première face scannée te fasse de nouveau face.';

  @override
  String get holdPromptScanned =>
      'Tiens le cube comme pour scanner la première face : cette face vers toi, et la même face en haut.';

  @override
  String get holdReady => 'Prêt, on résout';

  @override
  String get timerNewScramble => 'Nouveau mélange';

  @override
  String get introDetailsToggle => 'Comment ça marche';

  @override
  String get glossaryDaisy =>
      'Marguerite = le centre jaune avec les quatre arêtes blanches autour, comme une fleur.';

  @override
  String get glossaryPetal =>
      'Pétale = une de ces arêtes blanches, son autocollant blanc vers le haut.';

  @override
  String get glossarySune =>
      'Sune = le nom d\'un algorithme court de 7 mouvements qui tourne les coins du haut jusqu\'à ce que le dessus soit tout jaune.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = des algorithmes qui échangent la place de pièces du haut ; la lettre rappelle la forme de l\'échange.';

  @override
  String get glossaryHeadlights =>
      'Phares = deux autocollants de même couleur côte à côte sur un côté de la couche du haut, comme les deux phares d\'une voiture.';

  @override
  String get glossaryParity =>
      'Parité = un cas qui n\'existe jamais sur un 3×3, comme une seule arête retournée. Ce n\'est pas votre faute : un algorithme spécial la corrige.';

  @override
  String get glossaryOllPll =>
      'OLL = rendre toute la face du haut jaune. PLL = puis placer les pièces du haut au bon endroit.';

  @override
  String get glossaryF2l =>
      'F2L = les deux premières couches : chaque coin blanc entre en même temps que son arête du milieu.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Mouvement $current sur $total';
  }

  @override
  String get patternSuperflipSub => 'Toutes les arêtes retournées';

  @override
  String get settingsDailyReminder => 'Rappel quotidien';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Un rappel à $time si le défi du jour n\'est pas encore fait';
  }

  @override
  String reminderEnabled(String time) {
    return 'Rappel programmé à $time chaque jour';
  }

  @override
  String get reminderPermissionDenied =>
      'Les notifications sont bloquées. Autorisez-les pour CubeMentor dans les réglages du téléphone pour recevoir le rappel.';

  @override
  String get reminderChannelName => 'Rappel du défi du jour';

  @override
  String get reminderNotificationTitle => 'Votre défi du jour vous attend';

  @override
  String get reminderNotificationBody =>
      'Un nouveau mélange est prêt. Quelques minutes suffisent pour garder votre série !';

  @override
  String dailyReminderOffer(String time) {
    return 'Un rappel à $time pour le défi de demain ?';
  }

  @override
  String get dailyReminderOfferAction => 'Me le rappeler';

  @override
  String get privacyRemindersTitle => 'Rappels';

  @override
  String get privacyRemindersBody =>
      'Le rappel quotidien est désactivé sauf si vous l\'activez. Il est programmé par le système sur votre appareil ; rien ne nous est envoyé, ni à personne d\'autre. Vous pouvez le désactiver à tout moment dans les Réglages.';

  @override
  String get privacyDiagnosticsTitle => 'Rapports de plantage';

  @override
  String get privacyDiagnosticsBody =>
      'L\'application n\'a aucun service de rapport de plantage à elle. Si vous avez autorisé votre téléphone à partager les données d\'utilisation et de diagnostic avec Google, Google Play peut recevoir des rapports de plantage et de performances selon sa propre politique ; nous ne les voyons que sous forme de statistiques agrégées.';

  @override
  String get patternPlaySteps => 'Lire pas à pas';

  @override
  String get patternPreviewHint =>
      'Faites glisser pour tourner le motif et le voir sous tous les angles';

  @override
  String get scanPaintHint =>
      'Choisissez une couleur en bas, puis touchez les stickers pour les peindre · Appui long sur une face pour la voir de près';

  @override
  String get scanFaceEditorHint =>
      'Touchez un sticker pour le peindre · Les bandes autour montrent les faces voisines';

  @override
  String get scanFriendlyRetry =>
      'Pas tout à fait juste ? Pas de souci, réessayez le scan';

  @override
  String get scanScanAgain => 'Scanner à nouveau';

  @override
  String get solveSomethingWrong => 'Un problème ?';

  @override
  String get solveRescanBody =>
      'Vous avez commencé et tout s’est mélangé ? Scannez à nouveau et vous aurez une solution encore plus courte !';

  @override
  String get solveRescanNow => 'Scanner maintenant';

  @override
  String get solveKeepGoing => 'Continuer';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Résolu en $count mouvements !',
      one: 'Résolu en $count mouvement !',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Motif terminé en $count mouvements !',
      one: 'Motif terminé en $count mouvement !',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'Magnifique ! Tournez votre cube et admirez-le sous tous les angles.';

  @override
  String get solvedCelebrationBody =>
      'Bravo ! Chaque face est de nouveau d’une seule couleur.';

  @override
  String get celebrationContinue => 'Génial !';

  @override
  String get homePlay3d => 'Jouer en 3D';

  @override
  String get infoMore => 'En savoir plus';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Déblocage de $count leçons et motifs gratuits en plus…',
      one: 'Déblocage de $count leçon ou motif gratuit en plus…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Haut : $top · Face : $front';
  }

  @override
  String get chunkTopTurn => 'Tourne le haut';

  @override
  String get chunkCubeTurn => 'Tourne tout le cube';

  @override
  String get chunkRightTrigger => 'Crochet droit';

  @override
  String get chunkLeftTrigger => 'Crochet gauche';

  @override
  String get chunkDownTrigger => 'Tord-coin';

  @override
  String get chunkTuckIn => 'Rentrer la pièce';

  @override
  String get chunkHalfTurn => 'Double tour';

  @override
  String get chunkYellowCross => 'Fabrique-croix';

  @override
  String get chunkSune => 'Tourbillon poisson';

  @override
  String get chunkEdgeSwap => 'Échangeur d’arêtes';

  @override
  String get chunkCornerCycle => 'Manège de coins';

  @override
  String get chunkEdgeRight => 'Glisse à droite';

  @override
  String get chunkEdgeLeft => 'Glisse à gauche';

  @override
  String get chunkTPerm => 'Aiguillage T';

  @override
  String get chunkUPerm => 'Manège d’arêtes';

  @override
  String get chunkYPerm => 'Saut en diagonale';

  @override
  String get chunkCenterCycle => 'Danse des centres';

  @override
  String get chunkCenterBar => 'Glisse-barre';

  @override
  String get chunkEdgePair => 'Fermeture éclair d’arêtes';

  @override
  String get chunkEdgeLast => 'Zip final';

  @override
  String get chunkParity => 'Correctif d’arête retournée';

  @override
  String get chunkPllParity => 'Correctif d’échange d’arêtes';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index sur $count';
  }

  @override
  String get capCubeTurn =>
      'Tourne tout le cube comme la flèche l’indique : les couches restent telles quelles.';

  @override
  String get capTopTurn =>
      'Tourne seulement la couche du haut pour préparer le mouvement suivant.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Tourne seulement le haut jusqu’à ce que l’arête $piece soit juste au-dessus du centre $center.';
  }

  @override
  String capCrossDrop(String center) {
    return 'Tourne le côté $center deux fois : l’arête descend à côté du centre blanc.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Mauvaise place ! Tourne ce côté deux fois pour remonter l’arête $piece en haut.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Remonte l’arête $piece en haut : côté vers le haut, le haut tourne, côté vers le bas.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'L’arête $piece est à l’envers. Tourne la face avant une fois pour la sortir.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Tournez seulement le haut jusqu’à ce que l’arête $piece soit en haut à droite, autocollant blanc vers la droite.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Descendez le côté droit : l’arête vient à côté du centre $center.';
  }

  @override
  String get capCrossSideIn =>
      'Tournez la face avant une fois : l’arête descend, blanc vers le bas.';

  @override
  String get capCrossSideRestore =>
      'Remontez le côté droit pour que les pièces déjà placées reviennent en place.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Tourne seulement le haut jusqu’à ce que le coin $piece soit au-dessus de sa place, entre $a et $b.';
  }

  @override
  String get capCornerTuck =>
      'Rentre-le : côté droit en haut, le haut s’écarte, côté droit en bas. Le blanc finit en bas.';

  @override
  String get capCornerRepeat =>
      'Encore le même trigger : chacun tourne un peu le coin. Garde la place devant à droite.';

  @override
  String capCornerPop(String piece) {
    return 'Le coin $piece est coincé à sa place. Ce premier trigger le fait sortir en haut.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Dernier trigger : le coin $piece rentre avec le blanc en bas !';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Tourne seulement le haut jusqu’à ce que la couleur avant de l’arête $piece corresponde au centre $center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Partie 1 : écarte l’arête $piece et remonte le coin de la place en haut.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Partie 2 : redescends le coin, et l’arête rentre dans la place $a-$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'L’arête $piece est coincée à sa place. Envoies-y n’importe quelle arête du haut pour la pousser dehors.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'L’arête $piece est en haut maintenant : aligne-la et rentre-la comme avant.';
  }

  @override
  String get capYellowAimL =>
      'Tourne seulement le haut pour que le L jaune pointe en arrière à gauche.';

  @override
  String get capYellowAimLine =>
      'Tourne seulement le haut pour que la ligne jaune aille de gauche à droite.';

  @override
  String get capYellowDot =>
      'Point : seulement le centre jaune. Un tour le transforme en L.';

  @override
  String get capYellowL => 'Forme en L : ce tour la transforme en ligne.';

  @override
  String get capYellowLine =>
      'Ligne : un dernier tour et la croix jaune est finie !';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Tourne seulement le haut jusqu’à ce que deux arêtes correspondent, comme l’arête $piece sur $center. Deux qui vont, bravo !';
  }

  @override
  String get capEdgesSwap =>
      'Les arêtes de derrière et de droite vont déjà : l’échange permute celles de devant et de gauche.';

  @override
  String get capEdgesOpposite =>
      'Seules des arêtes opposées vont. Échange une fois d’ici, puis deux voisines iront.';

  @override
  String capCornersHome(String piece) {
    return 'Le coin $piece est déjà chez lui. Garde-le devant à droite pendant que les trois autres bougent.';
  }

  @override
  String get capCornersNone =>
      'Aucun coin jaune n’est encore chez lui. Un cycle d’ici en place un.';

  @override
  String capTwist(String piece) {
    return 'Trigger du bas, deux fois : le coin $piece tourne d’un cran. Répète par paires jusqu’au jaune en haut.';
  }

  @override
  String get capTwistKeepGoing =>
      'Continue ! Le bas a l’air en désordre ; il se répare tout seul avec le dernier coin.';

  @override
  String get capTwistDone => 'Le jaune est en haut : ce coin est fini !';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'L’arête $piece est en bas mais pas à sa place. Remonte-la, aligne-la au-dessus du centre $center et redescends-la.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'L’arête $piece est en haut, mais son blanc regarde sur le côté. Amenez-la en haut à droite, puis droite en bas, avant, droite en haut : elle se place à côté du centre $center.';
  }

  @override
  String get stepCrossWrongSlot => 'Arête à la mauvaise place';

  @override
  String get stepCrossFlipped => 'Arête retournée à sa place';

  @override
  String get stepCrossTopSide => 'Blanc sur le côté';

  @override
  String get stepCrossTopSideBody =>
      'Une arête blanche en haut dont l’autocollant blanc regarde sur le côté arriverait retournée avec un double mouvement. Placez plutôt le centre de son autre couleur devant et tournez le haut jusqu’à ce que l’arête soit en haut à droite, blanc vers la droite. Puis descendez le côté droit, tournez la face avant une fois et remontez le côté droit.';

  @override
  String get stepCornersFacing => 'Le blanc face à toi';

  @override
  String get stepCornersStuck => 'Coin coincé en bas';

  @override
  String get stepMiddleStuck => 'Arête coincée à sa place';

  @override
  String get stepYellowLine => 'Cas : ligne';

  @override
  String get stepYellowL => 'Cas : forme en L';

  @override
  String get stepYellowDot => 'Cas : point';

  @override
  String get stepEdgesAdjacent => 'Deux voisines vont';

  @override
  String get stepEdgesOpposite => 'Arêtes opposées qui vont';

  @override
  String get stepCornersTwice => 'Cycle deux fois';

  @override
  String get stepCornersNoneHome => 'Aucun coin chez lui';

  @override
  String get stepTwistMore => 'Un coin qui en demande quatre';

  @override
  String get stepTwoSuneTwice => 'Un coin en haut, en miroir';

  @override
  String get lessonChallengeTitle => 'Défi sur un vrai cube';

  @override
  String lessonChallenge(String stage) {
    return 'Mélange ton propre cube et résous-le jusqu’à « $stage » 5 fois avant la leçon suivante !';
  }

  @override
  String get lessonChallengeIntro =>
      'Prends ton cube et essaie chaque mouvement de cette leçon 5 fois, jusqu’à ce que tes mains les connaissent par cœur.';

  @override
  String get lessonChallengeScan => 'Scanner mon vrai cube';

  @override
  String get lessonChallengeOnScreen => 'Cube mélangé à l’écran';

  @override
  String get lessonShowWord => 'Afficher les nouveaux mots';

  @override
  String get introAlgorithmsHeading => 'Algorithmes de cette leçon';

  @override
  String get lessonReplay => 'Rejouer la leçon';

  @override
  String get cubeSecretsTitle => 'Secrets du cube';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count découverts',
      one: '1 découvert',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Chaque vidéo regardée jusqu’au bout dans CubeMentor révèle un nouveau secret du cube. Combien en découvrirez-vous ?';

  @override
  String get cubeSecretsCompare =>
      'Compare avec tes amis : ils ont peut-être déjà découvert plus de secrets que toi, et tu pourras jeter un œil aux leurs !';

  @override
  String cubeSecretsNumber(int number) {
    return 'Secret #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Prochain secret : #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'Un nouveau secret se cache ici, prêt à être révélé.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Regardez une vidéo pour révéler le secret #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Secret débloqué ! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Génial ! Grâce à la vidéo, tu viens de débloquer un tout nouveau secret du cube !';

  @override
  String get cubeSecretsAwesome => 'Génial !';

  @override
  String get cubeSecretsNoVideo =>
      'Aucune vidéo disponible pour le moment. Réessayez dans un petit moment !';

  @override
  String get cubeSecretsAllFound =>
      'Vous avez découvert tous les secrets pour l\'instant. Continuez à tourner !';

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
    return '$count sur $total';
  }

  @override
  String get coachMessyBottom =>
      'Le bas a l’air en désordre : continuez, il se répare tout seul !';

  @override
  String get coachYellowDone => 'Face jaune terminée !';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Vraie résolution $number sur $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Cochez une étoile après chaque vraie résolution : $count/$total';
  }

  @override
  String get challengeAllDone => 'Les 5 réussies ! Vous êtes un vrai cubeur !';

  @override
  String get holdFlipYellowTitle => 'Mettez le jaune en haut';

  @override
  String get holdFlipYellowBody =>
      'Tournez tout le cube pour que le centre jaune soit en haut et le blanc en bas. Gardez-le ainsi pendant toute la résolution, comme dans l’Académie.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Secrets découverts';

  @override
  String get stepTwoFlip => 'Retournez-le';

  @override
  String get stepTwoFlipBody =>
      'Votre côté blanc est fini ! Retournez le cube : blanc en bas, jaune en haut. Comptez maintenant les coins avec le jaune vers le haut : aucun, un ou deux. Ensuite vient un mouvement amusant qui les rend tous jaunes.';

  @override
  String get stepCornersRight => 'Blanc vers la droite';

  @override
  String get stepMiddleWrongSlot => 'Arête au mauvais emplacement';

  @override
  String get stepMiddleWrongSlotBody =>
      'Une arête sans jaune peut se loger à la place d\'une autre. Envoyez n\'importe quelle arête du haut dans cet emplacement pour la faire remonter, puis alignez-la et insérez-la à sa place.';

  @override
  String get stepTwistThree => 'Trois coins tournés';

  @override
  String get stepTwistAll => 'Les quatre tournés';

  @override
  String get stepF2lWhiteUp => 'Blanc vers le haut';

  @override
  String get stepF2lWhiteUpBody =>
      'Un coin avec le blanc vers le haut ne peut pas encore entrer. Levez l\'emplacement, tournez le dessus deux fois et redescendez : le blanc est maintenant sur le côté et le coin et l\'arête forment une paire. Insérez ensuite la paire.';

  @override
  String get stepF2lSplit => 'Coin et arête séparés';

  @override
  String get stepF2lSplitBody =>
      'Si le coin et son arête sont séparés en haut, réunissez-les avant de les insérer. Servez-vous de l\'emplacement vide : levez-le, tournez le dessus pour rapprocher les deux pièces et redescendez. Une fois côte à côte en paire, insérez-les.';

  @override
  String get stepF2lStuck => 'Pièce coincée dans un emplacement';

  @override
  String get stepF2lStuckBody =>
      'Un coin ou une arête coincé dans un emplacement, ou associé à la mauvaise pièce, doit d\'abord sortir. Remontez-le avec un court mouvement d\'insertion, puis formez la paire et insérez-la comme les autres.';

  @override
  String get stepOllNoneUp => 'Aucun coin jaune en haut';

  @override
  String get stepOllNoneUpBody =>
      'Aucun coin ne montre du jaune en haut ? Tournez le dessus jusqu\'à ce que le coin avant gauche ait son jaune vers la gauche, puis faites le Sune. Recomptez et placez-vous pour le Sune suivant : un seul coin jaune en haut va à l\'avant gauche.';

  @override
  String get stepOllTwoUp => 'Deux coins jaunes en haut';

  @override
  String get stepOllTwoUpBody =>
      'Deux coins montrent du jaune en haut ? Tournez le dessus jusqu\'à ce que le coin avant gauche ait son jaune vers vous, puis faites le Sune. Recomptez et recommencez ; trois Sunes au plus.';

  @override
  String get stepPllDiagonal => 'Pas de phares';

  @override
  String get stepPllDiagonalBody =>
      'Aucun phare nulle part : deux coins en diagonale doivent s\'échanger. Faites la Y-perm de n\'importe quel côté. Regardez ensuite les arêtes : si elles ne sont pas finies, terminez avec la U-perm.';

  @override
  String get stepPllUTwice => 'Arêtes dans le mauvais sens';

  @override
  String get stepPllNoEdge => 'Aucune arête ne correspond';

  @override
  String get stepBigCenterBar => 'Construire un centre';

  @override
  String get stepBigCenterBarBody =>
      'Associez deux pièces centrales assorties en une barre, faites-la glisser sur sa face avec une tranche intérieure, tournez le dessus et revenez. Faites un centre, puis l\'opposé, puis les quatre autour.';

  @override
  String get stepLastTwoCenters => 'Les deux derniers centres';

  @override
  String get stepLastTwoCentersBody =>
      'Quand il ne reste que deux centres, échangez des barres entières entre eux : montez une barre avec une tranche intérieure, faites un demi-tour du dessus et redescendez-la. Les quatre autres centres restent finis.';

  @override
  String get stepEdgeFlipped => 'Aile retournée';

  @override
  String get stepEdgeFlippedBody =>
      'Parfois l\'aile assortie est retournée : ses couleurs sont du mauvais côté et les deux ne s\'assemblent pas. Retournez d\'abord cette arête sur place avec le Retourne-ailes, puis appariez comme d\'habitude : tranche, échange, tranche retour.';

  @override
  String get stepParityCorners => 'Deux coins échangés';

  @override
  String get stepParityCornersBody =>
      'Seuls deux coins du haut semblent échangés, rien d\'autre ? C\'est aussi la parité PLL. Placez-les devant, faites le correctif d\'échange d\'arêtes, tournez le dessus pour qu\'ils passent à droite, puis terminez avec la T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'L\'arête $piece est au mauvais emplacement de la couronne du milieu. Envoyez n\'importe quelle arête du haut dans cet emplacement pour la faire sortir, puis alignez-la et insérez-la entre $a et $b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Aucun coin jaune vers le haut. Tournez le dessus pour que le coin avant gauche montre son jaune à gauche, $front face à vous, et faites le Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Deux coins jaunes vers le haut. Tournez le dessus pour que le coin avant gauche montre son jaune vers vous, $front face à vous, et faites le Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Les trois arêtes ont tourné dans le mauvais sens. Gardez le côté fini derrière et refaites la U-perm une fois.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'L\'aile $piece est retournée et ne peut pas encore s\'apparier. Retournez l\'arête sur place avec le Retourne-ailes, puis appariez : tranche, échange, tranche retour.';
  }

  @override
  String get cueParityCorners =>
      'Parité PLL déguisée : seuls deux coins semblent échangés. Gardez-les devant, faites le correctif d\'échange d\'arêtes, puis terminez par un tour du dessus et la T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'L\'arête $piece est au mauvais emplacement. Envoyez-y n\'importe quelle arête du haut pour la pousser dehors.';
  }

  @override
  String get chunkEdgeFlip => 'Retourne-ailes';

  @override
  String get holdPillHint => 'Touchez pour ramener le cube 3D à cette vue';

  @override
  String get algorithmPractice => 'S\'entraîner à l\'algorithme';

  @override
  String get algorithmPracticeAgain => 'Recommencer';

  @override
  String lessonExampleDone(int index) {
    return 'Exemple $index terminé — bravo !';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Pratique $index terminée — génial !';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Sort le coin avant droit puis le remet : le motif de quatre mouvements sur lequel reposent la plupart des algorithmes.';

  @override
  String get algoPurposeRightTrigger =>
      'Descend le coin situé au-dessus de l\'emplacement avant droit dans la couche du bas ; répétez jusqu\'à ce qu\'il soit résolu.';

  @override
  String get algoPurposeLeftTrigger =>
      'Descend le coin situé au-dessus de l\'emplacement avant gauche dans la couche du bas ; répétez jusqu\'à ce qu\'il soit résolu.';

  @override
  String get algoPurposeDownTrigger =>
      'Tourne sur place le coin du haut avant droit ; répétez jusqu\'à ce que son jaune soit vers le haut.';

  @override
  String get algoPurposeEdgeRight =>
      'Insère l\'arête du haut à l\'avant dans l\'emplacement droit de la couche du milieu.';

  @override
  String get algoPurposeEdgeLeft =>
      'Insère l\'arête du haut à l\'avant dans l\'emplacement gauche de la couche du milieu.';

  @override
  String get algoPurposeYellowCross =>
      'Retourne les arêtes du haut pour transformer le point, le L ou la ligne jaune en croix jaune.';

  @override
  String get algoPurposeSune =>
      'Tourne trois coins du haut d\'un coup pour finir la face jaune sans casser les couches du dessous.';

  @override
  String get algoPurposeEdgeSwap =>
      'Échange les arêtes du haut avant et gauche ; le reste de la croix jaune ne bouge pas.';

  @override
  String get algoPurposeCornerCycle =>
      'Fait tourner trois coins du haut en cercle pendant que le coin avant droit reste en place.';

  @override
  String get algoPurposeTPerm =>
      'Échange deux coins du haut voisins (et deux arêtes du haut) sans défaire les couches du dessous.';

  @override
  String get algoPurposeTPermTwo =>
      'Échange deux coins du haut voisins sans défaire la couche du bas.';

  @override
  String get algoPurposeYPerm =>
      'Échange deux coins du haut opposés en diagonale (et deux arêtes du haut) sans défaire les couches du dessous.';

  @override
  String get algoPurposeYPermTwo =>
      'Échange deux coins du haut opposés en diagonale sans défaire la couche du bas.';

  @override
  String get algoPurposeUPerm =>
      'Fait tourner trois arêtes du haut en cercle pendant que les quatre coins restent en place.';

  @override
  String get algoPurposeCenterBar =>
      'Fait glisser une barre de centres du haut vers le centre avant, puis remet la tranche en place.';

  @override
  String get algoPurposeCenterCycle =>
      'Fait tourner trois pièces de centre pour placer celle qui manque sans casser les centres terminés.';

  @override
  String get algoPurposeEdgePair =>
      'Assemble deux morceaux d\'arête identiques en une seule arête et la range, sans toucher aux centres.';

  @override
  String get algoPurposeEdgeLast =>
      'Apparie les deux dernières arêtes en même temps pendant que les centres restent résolus.';

  @override
  String get algoPurposeEdgeFlip =>
      'Retourne sur place l\'arête avant droite pour que ses morceaux puissent s\'apparier.';

  @override
  String get algoPurposeOllParity =>
      'Retourne une seule arête du haut, un cas impossible sur un 3×3 (parité OLL).';

  @override
  String get algoPurposeFiveParity =>
      'Répare la dernière arête du 5×5 qui ne s\'apparie pas en échangeant ses deux morceaux extérieurs.';

  @override
  String get algoPurposePllParity =>
      'Échange les arêtes du haut avant et arrière, un échange impossible sur un 3×3 (parité PLL).';
}
