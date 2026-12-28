// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Digitalize, resolva e domine qualquer cubo, do 2×2 ao 6×6.';

  @override
  String get chooseCubeSize => 'Escolha o seu cubo';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Iniciante';

  @override
  String get cubeLevel3 => 'Clássico';

  @override
  String get cubeLevel4 => 'Avançado';

  @override
  String get cubeLevel5 => 'Especialista';

  @override
  String get cubeLevel6 => 'Mestre';

  @override
  String get carouselPrevious => 'Cubo anterior';

  @override
  String get carouselNext => 'Cubo seguinte';

  @override
  String get chooseMode => 'O que pretende fazer?';

  @override
  String get modePlayground => 'Área 3D';

  @override
  String get modePlaygroundDesc =>
      'Rode camadas, baralhe e repita movimentos em 3D.';

  @override
  String get modeScanSolve => 'Digitalizar e resolver';

  @override
  String get modeScanSolveDesc =>
      'Digitalize o cubo com a câmara e obtenha uma solução.';

  @override
  String get modeAcademy => 'Academia';

  @override
  String get modeAcademyDesc => 'Aprenda passo a passo com lições interativas.';

  @override
  String get language => 'Idioma';

  @override
  String get languageSearch => 'Pesquisar idioma';

  @override
  String get languageNoResults => 'Nenhum idioma corresponde à pesquisa.';

  @override
  String playgroundTitle(int size) {
    return 'Área 3D $size×$size';
  }

  @override
  String get scramble => 'Baralhar';

  @override
  String get reset => 'Repor';

  @override
  String get undo => 'Anular';

  @override
  String get speed => 'Velocidade';

  @override
  String get xray => 'Raio X: ver através do cubo';

  @override
  String get prime => 'Anti-horário';

  @override
  String get wide => 'Dupla';

  @override
  String layer(int index) {
    return 'Camada $index';
  }

  @override
  String get cubeRotations => 'Rotações';

  @override
  String get play => 'Reproduzir';

  @override
  String get pause => 'Pausa';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimentos',
      one: '1 movimento',
      zero: 'Nenhum movimento',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Resolvido';

  @override
  String get scrambled => 'Baralhado';

  @override
  String get orbitHint =>
      'Arraste uma fila para a rodar · Arraste o fundo para rodar a vista';

  @override
  String get notationPad => 'Botões de movimentos';

  @override
  String get solve => 'Resolver';

  @override
  String get solving => 'A resolver…';

  @override
  String get solveFast => 'Solução rápida';

  @override
  String get solveLearn => 'Aprender passo a passo';

  @override
  String get solveModeGuided => 'Guiado (3 camadas)';

  @override
  String get solveModeFast => 'Rápido (ótimo)';

  @override
  String solveUnavailable(int size) {
    return 'O resolvedor de $size×$size chega numa atualização futura.';
  }

  @override
  String get solveAlreadySolved => 'O cubo já está resolvido.';

  @override
  String solveFailed(String reason) {
    return 'Este cubo não pode ser resolvido ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'O motor de resolução não está disponível neste dispositivo.';

  @override
  String get solveComplete => 'Resolvido! Muito bem.';

  @override
  String solveSummary(int count) {
    return '$count movimentos';
  }

  @override
  String get nextMove => 'Movimento seguinte';

  @override
  String get previousMove => 'Movimento anterior';

  @override
  String get halfTurnHalfway =>
      'Boa, já vai a meio! Rode-a mais uma vez no mesmo sentido para fazer a meia-volta (180°).';

  @override
  String get wideTurnInner =>
      'Ótimo! Agora deslize a camada interior ao lado para completar a rotação dupla.';

  @override
  String get wideTurnOuter =>
      'Ótimo! Agora deslize a camada exterior ao lado para completar a rotação dupla.';

  @override
  String get wideTurnMore =>
      'Ótimo! Continue a deslizar as camadas, uma de cada vez, seguindo a seta, para completar a rotação dupla.';

  @override
  String get guideSwipeHint =>
      'Deslize a camada indicada pela seta no sentido dela ou toque em Seguinte.';

  @override
  String get guideRotateHint =>
      'Rode o cubo inteiro como a seta indica: toque em Seguinte.';

  @override
  String get guideWrongMove =>
      'Não é esse movimento, não faz mal! Siga a seta destacada.';

  @override
  String get guideExit => 'Sair do guia';

  @override
  String get colorWhite => 'branco';

  @override
  String get colorYellow => 'amarelo';

  @override
  String get colorGreen => 'verde';

  @override
  String get colorBlue => 'azul';

  @override
  String get colorRed => 'vermelho';

  @override
  String get colorOrange => 'laranja';

  @override
  String get phaseOptimal2x2 => 'Solução ótima';

  @override
  String get phaseKociemba1 => 'Fase 1 · Orientar as peças';

  @override
  String get phaseKociemba2 => 'Fase 2 · Terminar o cubo';

  @override
  String get phaseLblCross => 'Cruz branca';

  @override
  String get phaseLblCorners => 'Cantos da primeira camada';

  @override
  String get phaseLblMiddle => 'Arestas da camada do meio';

  @override
  String get phaseLblYellowCross => 'Cruz amarela';

  @override
  String get phaseLblYellowEdges => 'Alinhar as arestas da cruz amarela';

  @override
  String get phaseLblYellowCorners => 'Posicionar os cantos amarelos';

  @override
  String get phaseLblYellowCornersOrient => 'Orientar os cantos amarelos';

  @override
  String get crownFirst => 'Primeira camada';

  @override
  String get crownSecond => 'Segunda camada';

  @override
  String get crownThird => 'Terceira camada';

  @override
  String get crownFirstGoal => 'Face branca e primeira camada';

  @override
  String get crownSecondGoal => 'Camada do meio';

  @override
  String get crownThirdGoal => 'Face amarela e última camada';

  @override
  String get subStepGoal11 =>
      'Forme uma cruz branca em que cada aresta branca também condiga com o centro ao lado.';

  @override
  String get subStepGoal12 =>
      'Encaixe os 4 cantos brancos nos seus lugares para terminar a face branca e toda a primeira camada.';

  @override
  String get subStepGoal21 =>
      'Encaixe as 4 arestas da camada do meio sem desfazer a primeira camada.';

  @override
  String get subStepGoal31 => 'Forme uma cruz amarela na última camada.';

  @override
  String get subStepGoal32 =>
      'Troque as arestas da cruz amarela até cada uma condizer com o centro do seu lado.';

  @override
  String get subStepGoal33 =>
      'Leve os 4 cantos amarelos para os lugares certos, mesmo que ainda estejam torcidos.';

  @override
  String get subStepGoal34 =>
      'Rode cada canto amarelo no lugar até todos os autocolantes condizerem e o cubo ficar resolvido.';

  @override
  String get explainOptimal2x2 =>
      'A solução mais curta possível, encontrada ao analisar todas as posições do 2×2.';

  @override
  String get explainKociemba1 =>
      'Oriente todas as peças e junte as arestas da camada do meio na camada do meio.';

  @override
  String get explainKociemba2 =>
      'Termine apenas com U, D e meias-voltas, que mantêm essa orientação.';

  @override
  String get explainLblOrient =>
      'Rode o cubo inteiro para que o centro branco fique para baixo.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Leve a aresta $piece para baixo, junto ao centro branco, com a cor lateral a condizer.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Margarida: suba a aresta $piece à volta do centro amarelo, com o branco para cima, como uma pétala.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Rode a camada de cima até a pétala $piece ficar mesmo por cima do centro da sua cor lateral.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Rode essa face duas vezes (180°) para descer a aresta $piece até ao centro branco: mais um braço da cruz branca.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'O canto $piece está preso no sítio errado. Suba-o com R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Rode a camada de cima até o canto $piece ficar por cima do seu lugar.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Repita R U R\' U\' até o canto $piece encaixar no lugar.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'A aresta $piece está na camada do meio, mas mal colocada. Tire-a para cima.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Rode a camada de cima para que a cor lateral da aresta $piece condiga com o seu centro.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Insira a aresta $piece à direita: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Insira a aresta $piece à esquerda: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Rode a camada de cima para posicionar a forma amarela para o algoritmo seguinte.';

  @override
  String get explainLblYellowCrossAlg =>
      'Forme a cruz amarela com F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Rode a camada de cima para alinhar as arestas amarelas com os seus centros.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Troque arestas amarelas com R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Leve os cantos amarelos para os seus lugares com U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Rode a camada de cima para trazer o canto amarelo seguinte por resolver para a frente à direita.';

  @override
  String get explainLblCornerTwist =>
      'Repita R\' D\' R D até o amarelo ficar para cima. A camada de baixo corrige-se sozinha no fim.';

  @override
  String get explainLblFinalAlign =>
      'Rode a camada de cima para terminar o cubo.';

  @override
  String scanTitle(int size) {
    return 'Digitalizar $size×$size';
  }

  @override
  String get scanManualInput => 'Introduzir cores manualmente';

  @override
  String get scanUseCamera => 'Digitalizar com a câmara';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Face $current de $total';
  }

  @override
  String get faceUp => 'Face de cima';

  @override
  String get faceRight => 'Face direita';

  @override
  String get faceFront => 'Face da frente';

  @override
  String get faceDown => 'Face de baixo';

  @override
  String get faceLeft => 'Face esquerda';

  @override
  String get faceBack => 'Face de trás';

  @override
  String get scanHintFront =>
      'Segure o cubo com qualquer face virada para si. Essa é a frente: mantenha a mesma face em cima enquanto digitaliza.';

  @override
  String get scanHintRight =>
      'A partir da frente, rode o cubo inteiro uma vez para a esquerda, para que a face direita fique virada para si.';

  @override
  String get scanHintBack =>
      'A partir da frente, rode o cubo inteiro duas vezes para a esquerda.';

  @override
  String get scanHintLeft =>
      'A partir da frente, rode o cubo inteiro uma vez para a direita.';

  @override
  String get scanHintUp =>
      'A partir da frente, incline o topo na sua direção para que fique virado para a câmara.';

  @override
  String get scanHintDown =>
      'A partir da frente, incline a base na sua direção para que fique virada para a câmara.';

  @override
  String get scanAlignHint => 'Mostra uma face inteira: a captura é automática';

  @override
  String get scanCapture => 'Capturar face';

  @override
  String get scanGlareTip =>
      'Reflexo detetado: incline ligeiramente o cubo ou segure o telemóvel por cima dele para tapar a luz do teto.';

  @override
  String get scanDimTip =>
      'Pouca luz: procure um sítio mais iluminado ou ligue a lanterna.';

  @override
  String get scanTorch => 'Lanterna';

  @override
  String get scanGuideLabel =>
      'Guia de digitalização: as faces digitalizadas aparecem a cores. Toque numa face digitalizada para a digitalizar de novo.';

  @override
  String get scanTapToRescan =>
      'Toque numa face digitalizada para a digitalizar de novo.';

  @override
  String get scanCameraMissing =>
      'Não foi encontrada nenhuma câmara neste dispositivo.';

  @override
  String get scanCameraDenied =>
      'O acesso à câmara foi recusado. Ainda pode introduzir as cores manualmente.';

  @override
  String get scanCameraFailed => 'Não foi possível iniciar a câmara.';

  @override
  String get scanAllGood => 'Todos os autocolantes parecem corretos.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autocolantes parecem errados',
      one: '1 autocolante parece errado',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Há algo que não bate certo';

  @override
  String scanIssueColors(int count) {
    return 'Cada cor tem de aparecer exatamente $count vezes.';
  }

  @override
  String get scanIssueCenters => 'Dois centros têm a mesma cor.';

  @override
  String get scanIssuePieces =>
      'Verifica os autocolantes a piscar: as cores não combinam.';

  @override
  String get scanIssueTwist =>
      'Verifica os autocolantes a piscar: um canto parece torcido.';

  @override
  String get scanIssueFlip =>
      'Verifica os autocolantes a piscar: uma aresta parece virada.';

  @override
  String get scanIssueParity =>
      'Verifica os autocolantes a piscar: duas peças parecem trocadas.';

  @override
  String get scanIssueUnavailable =>
      'A verificação de cores não está disponível neste dispositivo.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count autocolantes foram difíceis de ler: dê-lhes uma vista de olhos.',
      one: 'Um autocolante foi difícil de ler: dê-lhe uma vista de olhos.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Toque num autocolante para mudar a cor · Toque sem soltar para ver a paleta';

  @override
  String get scanRescanFace => 'Digitalizar uma face de novo';

  @override
  String get scanCancelRescan => 'Voltar às cores';

  @override
  String get scanPaletteTitle => 'Escolha uma cor';

  @override
  String get scanOpen3d => 'Abrir em 3D';

  @override
  String get scanRestart => 'Recomeçar';

  @override
  String get modeTimer => 'Cronómetro';

  @override
  String get modeTimerDesc =>
      'Baralhamentos, inspeção, médias e recordes pessoais.';

  @override
  String get modeDaily => 'Desafio diário';

  @override
  String get modeDailyDesc =>
      'Um baralhamento novo todos os dias. Mantenha a sua série.';

  @override
  String get modePatterns => 'Biblioteca de padrões';

  @override
  String get modePatternsDesc => 'Xadrez, superflip e muito mais, em 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count dias',
      one: 'Série de 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Academia';

  @override
  String academyProgress(int done, int total) {
    return '$done de $total lições concluídas';
  }

  @override
  String get lessonAdvanced => 'Avançado';

  @override
  String get lessonNext => 'Seguinte';

  @override
  String get lessonPrevious => 'Anterior';

  @override
  String get lessonFinish => 'Concluir lição';

  @override
  String get lessonComplete => 'Lição concluída!';

  @override
  String get lessonNextLesson => 'Lição seguinte';

  @override
  String get lessonBackToAcademy => 'Voltar à Academia';

  @override
  String get lessonTryIt =>
      'A sua vez: deslize a camada que a seta indica ou toque em Seguinte.';

  @override
  String get lessonLookAround =>
      'Arraste o fundo para ver o cubo de todos os lados.';

  @override
  String holdPrompt(String top, String front) {
    return 'Segure o cubo com o centro $top em cima e o centro $front virado para si.';
  }

  @override
  String get trackBeginner => '3×3 iniciante: camada a camada';

  @override
  String get trackCfop => 'Introdução ao CFOP';

  @override
  String get trackTwoByTwo => '2×2 para iniciantes';

  @override
  String get trackBigCubes => 'Cubos grandes: redução e paridade';

  @override
  String moveSentence(String layer, String direction) {
    return 'Rode $layer $direction';
  }

  @override
  String get moveFaceR => 'a face direita';

  @override
  String get moveFaceL => 'a face esquerda';

  @override
  String get moveFaceU => 'a face de cima';

  @override
  String get moveFaceD => 'a face de baixo';

  @override
  String get moveFaceF => 'a face da frente';

  @override
  String get moveFaceB => 'a face de trás';

  @override
  String moveLayerInner(int depth, String face) {
    return 'a camada $depth a contar de $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth camadas de profundidade)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'as camadas $near–$far a contar de $face';
  }

  @override
  String get moveLayerMiddle => 'a camada do meio';

  @override
  String get moveDirUp => 'para cima';

  @override
  String get moveDirDown => 'para baixo';

  @override
  String get moveDirLeft => 'para a esquerda';

  @override
  String get moveDirRight => 'para a direita';

  @override
  String get moveDirClockwise => 'no sentido dos ponteiros do relógio';

  @override
  String get moveDirCounter => 'no sentido contrário aos ponteiros do relógio';

  @override
  String get moveDirBackClockwise =>
      'no sentido dos ponteiros do relógio, visto de trás';

  @override
  String get moveDirBackCounter =>
      'no sentido contrário aos ponteiros do relógio, visto de trás';

  @override
  String get moveDirHalf => 'meia-volta (duas vezes)';

  @override
  String get moveRotateX => 'Incline o cubo inteiro: a frente sobe para o topo';

  @override
  String get moveRotateXPrime =>
      'Incline o cubo inteiro: a frente desce para a base';

  @override
  String get moveRotateX2 => 'Vire o cubo inteiro: a frente passa para trás';

  @override
  String get moveRotateY => 'Rode o cubo inteiro: a frente vai para a esquerda';

  @override
  String get moveRotateYPrime =>
      'Rode o cubo inteiro: a frente vai para a direita';

  @override
  String get moveRotateY2 =>
      'Rode o cubo inteiro meia-volta: a parte de trás passa para a frente';

  @override
  String get moveRotateZ =>
      'Tombe o cubo inteiro no sentido dos ponteiros do relógio: o topo vai para a direita';

  @override
  String get moveRotateZPrime =>
      'Tombe o cubo inteiro no sentido contrário aos ponteiros do relógio: o topo vai para a esquerda';

  @override
  String get moveRotateZ2 =>
      'Vire o cubo inteiro de pernas para o ar: o topo passa para a base';

  @override
  String get phaseReductionCenters => 'Centros';

  @override
  String get phaseReductionEdges => 'Emparelhar as arestas';

  @override
  String get phaseReductionEdgeParity => 'Paridade das arestas';

  @override
  String get phaseReductionOllParity => 'Paridade de OLL';

  @override
  String get phaseReductionPllParity => 'Paridade de PLL';

  @override
  String get explainReductionCenterBlock =>
      'Rotações de camadas interiores que levam várias peças de centro ao lugar de uma só vez.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Leve uma peça de centro $piece para a sua face com um 3-ciclo que não mexe nos centros já feitos.';
  }

  @override
  String get explainReductionParityCenters =>
      'Refaça os centros que a rotação de paridade desfez.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Junte as peças da aresta $piece com um 3-ciclo; os centros continuam resolvidos.';
  }

  @override
  String get explainReductionEdgeParity =>
      'As últimas arestas não se emparelham só com 3-ciclos (paridade das arestas). Uma rotação de camada interior resolve isso.';

  @override
  String get explainReductionOllParity =>
      'Paridade de OLL: uma aresta está virada, o que é impossível num 3×3. Este algoritmo volta a virá-la.';

  @override
  String get explainReductionPllParity =>
      'Paridade de PLL: duas arestas estão trocadas, o que é impossível num 3×3. Este algoritmo destroca-as.';

  @override
  String get patternsTitle => 'Biblioteca de padrões';

  @override
  String get patternsHint =>
      'Toque num padrão para o ver e depois repita-o no seu cubo.';

  @override
  String get patternCheckerboard => 'Xadrez';

  @override
  String get patternCubeInCube => 'Cubo dentro do cubo';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Pontos';

  @override
  String get patternCross => 'Cruz';

  @override
  String get patternPython => 'Pitão';

  @override
  String get phasePattern => 'Forme o padrão';

  @override
  String get explainPatternStep =>
      'Siga cada movimento no seu cubo. Toque em Resolver para o voltar ao normal.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Cronómetro';

  @override
  String get timerHoldToStart => 'Mantenha premido e solte para começar';

  @override
  String get timerReleaseToStart => 'Solte para começar';

  @override
  String get timerTapToStop => 'Toque em qualquer sítio para parar';

  @override
  String get timerInspectionToggle => 'Inspeção de 15 s';

  @override
  String get timerLoadingScramble => 'A gerar um baralhamento…';

  @override
  String get timerPb => 'Recorde';

  @override
  String get timerSolves => 'Resoluções';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Eliminar';

  @override
  String get timerHistory => 'Histórico';

  @override
  String get timerNoSolves =>
      'Ainda não há resoluções. Baralhe o cubo e comece!';

  @override
  String get timerNewPb => 'Novo recorde pessoal!';

  @override
  String get timerClearHistory => 'Limpar histórico';

  @override
  String get timerScrambleHint =>
      'Segure o branco em cima e o verde à frente e depois baralhe:';

  @override
  String get dailyTitle => 'Desafio diário';

  @override
  String dailyFor(String date) {
    return 'Desafio de $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Melhor série: $count';
  }

  @override
  String get dailyDone => 'Já está por hoje! Volte amanhã.';

  @override
  String get dailyNotDone =>
      'Resolva o baralhamento de hoje para manter a sua série.';

  @override
  String get dailySolveVirtual => 'Resolver no cubo 3D';

  @override
  String get dailyTimeIt => 'Cronometrar no seu cubo';

  @override
  String get dailyHint => 'Dica';

  @override
  String dailyHintText(String moves) {
    return 'Comece pela cruz branca: $moves';
  }

  @override
  String get dailyHintFailed => 'Não há nenhuma dica disponível de momento.';

  @override
  String get lessonBasics => 'Conheça o cubo';

  @override
  String get lessonBasicsDesc => 'Peças, faces e nomes dos movimentos.';

  @override
  String get stepBasicsPieces => 'Três tipos de peças';

  @override
  String get stepBasicsPiecesBody =>
      'Os centros nunca se movem e dão a cor a cada face. As arestas têm duas cores e os cantos têm três. Resolver é levar cada aresta e cada canto para junto dos centros das mesmas cores.';

  @override
  String get stepBasicsFaces => 'Seis letras de faces';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F e B são as faces direita, esquerda, de cima, de baixo, da frente e de trás. Uma letra sozinha significa um quarto de volta no sentido dos ponteiros do relógio, como se olhasse diretamente para essa face.';

  @override
  String get stepBasicsPrime => 'Rotações inversas e duplas';

  @override
  String get stepBasicsPrimeBody =>
      'Um apóstrofo (R\') roda no sentido inverso, contrário aos ponteiros do relógio. Um 2 (U2) é meia-volta: dois quartos de volta.';

  @override
  String get stepCrossGoal => 'O objetivo';

  @override
  String get stepCrossGoalBody =>
      'Segure o amarelo em cima e o verde virado para si. Primeiro junte as quatro arestas brancas à volta do centro amarelo, com o branco para cima, como pétalas de uma flor. Depois cada uma desce para o centro branco, com a cor lateral igual ao centro ao lado.';

  @override
  String get stepCrossTop => 'Aresta em cima';

  @override
  String get stepCrossTopBody =>
      'Uma aresta branca em cima com o branco para cima é uma pétala da margarida. Rode o topo até a cor lateral ficar mesmo por cima do centro da mesma cor e rode essa face duas vezes (180°) para a descer até ao centro branco.';

  @override
  String get stepCrossMiddle => 'Aresta no meio';

  @override
  String get stepCrossMiddleBody =>
      'Uma aresta presa na camada do meio sobe primeiro: suba o lado dela, afaste o topo e desça o lado, para as peças colocadas não saírem. Agora é uma pétala em cima: alinhe-a e rode essa face duas vezes.';

  @override
  String get stepCornersInsert => 'Por cima do seu lugar';

  @override
  String get stepCornersInsertBody =>
      'Rode o topo até o canto branco ficar mesmo por cima do seu lugar, entre os dois centros das suas cores laterais. Aqui basta um giro do topo e R U\' R\': U põe o canto sobre o lugar e R U\' R\' encaixa-o com o branco para baixo.';

  @override
  String get stepCornersRepeat => 'Branco virado para cima';

  @override
  String get stepCornersRepeatBody =>
      'Deixe o lugar à frente à direita e repita R U R\' U\' até o branco ficar para baixo: uma vez se olha para a direita, três se olha para cima, cinco se olha para si. Entretanto o topo parece baralhado; arruma-se sozinho.';

  @override
  String get stepMiddleRight => 'Aresta para a direita';

  @override
  String get stepMiddleRightBody =>
      'Procure uma aresta de cima sem amarelo. Rode o topo até a cor da frente combinar com o centro à sua frente. Se a cor de cima combinar com o centro da direita, envie-a para a direita: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Aresta para a esquerda';

  @override
  String get stepMiddleLeftBody =>
      'Se a cor de cima combinar com o centro da esquerda, use o espelho: U\' L\' U L U F U\' F\'. A camada branca volta inteira de cada vez.';

  @override
  String get stepYellowCross => 'Um só algoritmo';

  @override
  String get stepYellowCrossBody =>
      'Olhe só para as arestas amarelas em cima. Ponha o L atrás à esquerda e a linha da esquerda para a direita e faça F R U R\' U\' F\'. A linha precisa de uma vez, o L de duas, o ponto de até três.';

  @override
  String get stepYellowEdges => 'Alinhe as arestas';

  @override
  String get stepYellowEdgesBody =>
      'Rode o topo até duas arestas combinarem com os seus centros. Com uma atrás e outra à direita, R U R\' U R U2 R\' U troca a da frente com a da esquerda.';

  @override
  String get stepPlaceCorners => 'Ciclo uma vez';

  @override
  String get stepPlaceCornersBody =>
      'Um canto está em casa quando as suas cores combinam com os três centros à volta, mesmo rodado. Ponha um assim à frente à direita: U R U\' L\' U R\' U\' L move os outros três. Repita até estarem os quatro.';

  @override
  String get stepTwistCorners => 'Dois cantos rodados';

  @override
  String get stepTwistCornersBody =>
      'Com um canto por resolver à frente à direita, repita R\' D\' R D aos pares até o amarelo ficar em cima; depois rode só o topo para trazer o seguinte. A parte de baixo parece desfeita até ao último canto: continue.';

  @override
  String get lessonCfopIntro => 'O que é o CFOP?';

  @override
  String get lessonCfopIntroDesc => 'Cruz, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Quatro etapas';

  @override
  String get stepCfopOverviewBody =>
      'Os speedcubers resolvem a cruz, juntam cada canto da primeira camada à respetiva aresta do meio (F2L), orientam a última camada (OLL) e, por fim, permutam-na (PLL).';

  @override
  String get stepCfopCross => 'Planeie uma cruz em três movimentos';

  @override
  String get stepCfopCrossTwo => 'Planeie uma cruz em dois movimentos';

  @override
  String get stepCfopCrossBody =>
      'No CFOP, a cruz é planeada durante a inspeção e formada em baixo em cerca de oito movimentos.';

  @override
  String get lessonF2l => 'Bases do F2L';

  @override
  String get lessonF2lDesc => 'Junte um canto à sua aresta.';

  @override
  String get stepF2lRight => 'Insira um par';

  @override
  String get stepF2lRightBody =>
      'Quando um canto e a sua aresta estão lado a lado em cima, leve-os para cima do seu lugar e insira-os juntos.';

  @override
  String get stepF2lLeft => 'Par à esquerda';

  @override
  String get stepF2lLeftBody =>
      'O mesmo caso do outro lado é o espelho, U\' L\' U L. Rodar o cubo (y) permite usar a mão que for mais confortável.';

  @override
  String get lessonOll => 'OLL em dois passos';

  @override
  String get lessonOllDesc => 'Ponha o topo todo amarelo.';

  @override
  String get stepOllSune => 'Um canto amarelo em cima';

  @override
  String get stepOllSuneBody =>
      'Com um canto amarelo virado para cima à frente à esquerda, o Sune (R U R\' U R U2 R\') orienta os outros três. A maioria dos outros casos usa o Sune e o seu espelho.';

  @override
  String get lessonPll => 'PLL em dois passos';

  @override
  String get lessonPllDesc => 'Termine o cubo.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'A T-perm troca dois cantos e duas arestas. Use-a para posicionar os cantos: segure à direita os dois cantos que têm de trocar.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Com os cantos feitos, a U-perm roda três arestas. Mantenha o lado já feito atrás.';

  @override
  String get lessonTwoFirst => 'Faz o lado branco';

  @override
  String get lessonTwoFirstDesc => 'Forme uma face com cantos a condizer.';

  @override
  String get stepTwoIntro => 'Só cantos';

  @override
  String get stepTwoIntroBody =>
      'Um 2×2 são só oito cantos: sem arestas nem centros. Faça a camada branca em baixo com as cores laterais dos vizinhos iguais e termine por um só caminho: Sune para o topo amarelo e depois a T-perm ou a Y-perm.';

  @override
  String get lessonTwoOll => 'Põe o topo amarelo';

  @override
  String get lessonTwoOllDesc =>
      'Vira o cubo e repete um movimento divertido até o topo ficar todo amarelo.';

  @override
  String get lessonTwoPbl => 'Troca os últimos cantos';

  @override
  String get lessonTwoPblDesc => 'Um movimento de troca termina o cubo todo.';

  @override
  String get stepTwoAdjacent => 'Troca adjacente';

  @override
  String get stepTwoAdjacentBody =>
      'Faróis são dois autocolantes iguais em cima no mesmo lado. Rode o topo até os faróis ficarem à esquerda, assim os dois cantos a trocar ficam à direita, e faça a T-perm.';

  @override
  String get stepTwoDiagonal => 'Troca diagonal';

  @override
  String get stepTwoDiagonalBody =>
      'Sem faróis em lado nenhum, dois cantos em diagonal têm de trocar: faça a Y-perm de qualquer lado e rode o topo para alinhar tudo.';

  @override
  String get lessonBigIntro => 'Peças dos cubos grandes';

  @override
  String get lessonBigIntroDesc =>
      'Centros, meias-arestas e camadas interiores.';

  @override
  String get stepBigPieces => 'Sem centros fixos';

  @override
  String get stepBigPiecesBody =>
      'No 4×4 cada face tem quatro peças de centro que se movem e cada aresta são duas asas. Nenhum centro é fixo, por isso confirme a ordem das cores num canto: branco oposto ao amarelo, azul ao verde, vermelho ao laranja.';

  @override
  String get stepBigSlices => 'Rotações duplas e interiores';

  @override
  String get stepSlicesInner => 'Rotações interiores em duas faces';

  @override
  String get stepBigSlicesBody =>
      'Rw roda as duas camadas da direita em conjunto. 2R roda só a segunda camada a contar da direita. Estas rotações movem centros e meias-arestas.';

  @override
  String get lessonBigCenters => 'Centros';

  @override
  String get lessonBigCentersDesc => 'Agrupe as peças de centro.';

  @override
  String get stepBigCenterCycle => 'Um 3-ciclo de centros';

  @override
  String get stepBigCenterCycleBody =>
      'Este comutador move exatamente três peças de centro e deixa tudo o resto, por isso os centros acabados continuam acabados. Use-o quando uma peça solta não se junta a uma barra.';

  @override
  String get lessonBigEdges => 'Emparelhar as arestas';

  @override
  String get lessonBigEdgesDesc =>
      'Junte as meias-arestas em arestas completas.';

  @override
  String get lessonBigSolve => 'Resolver o 4×4 como um 3×3';

  @override
  String get lessonBigSolveDesc => 'Termine camada a camada, como um 3×3.';

  @override
  String get introGoalBigSolve =>
      'Resolva o 4×4 reduzido como um 3×3, camada a camada, só com rotações exteriores.';

  @override
  String get introHowBigSolve =>
      'A partir de agora só rotações exteriores, senão as arestas emparelhadas separam-se.\nCruz e cantos brancos, a camada do meio e depois a camada amarela.\nUma aresta virada ou duas peças trocadas no fim? É paridade: a próxima lição resolve.';

  @override
  String get introHoldBigSolve =>
      'A cor da primeira camada em baixo, tal como no 3×3; o canto a encaixar à frente à direita.';

  @override
  String get introWhyBigSolve =>
      'As rotações interiores voltariam a separar centros e arestas; as exteriores tratam cada bloco como uma peça de 3×3.';

  @override
  String get stepBigAsThree => 'Agora é um 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Com centros e arestas prontos, o 4×4 comporta-se como um 3×3 grande. Use só rotações exteriores e avance camada a camada: cruz e cantos brancos, a camada do meio e depois a amarela. O 4×4 não tem centro fixo: os blocos de centro 2×2 que montou mostram a cor de cada face.';

  @override
  String get stepBigEdgePair => 'Emparelhar e repor';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' alinha duas asas iguais, R U R\' F R\' F\' R troca por uma aresta por emparelhar e Uw repõe os centros. Feche sempre a camada que abriu.';

  @override
  String get lessonBigParity => 'Paridade';

  @override
  String get lessonBigParityDesc => 'Paridade de OLL e PLL em cubos pares.';

  @override
  String get stepBigOllParity => 'Paridade de OLL';

  @override
  String get stepBigOllParityBody =>
      'Uma única aresta virada não acontece num 3×3: é paridade de OLL, não um erro. Deixe-a à frente da camada de cima e faça o algoritmo longo. Ele também troca as arestas da esquerda e da direita em cima e dois cantos; os últimos passos do 3×3 corrigem isso.';

  @override
  String get stepBigPllParity => 'Paridade de PLL';

  @override
  String get stepBigPllParityBody =>
      'Duas arestas trocadas mesmo no fim e nenhum algoritmo de 3×3 serve? É paridade de PLL. Ponha-as à frente e atrás na camada de cima: 2R2 U2 2R2 Uw2 2R2 2U2 troca-as.';

  @override
  String get introGoalHeading => 'Qual é o objetivo?';

  @override
  String get introHowHeading => 'Como se faz?';

  @override
  String get introHoldHeading => 'Como segurar';

  @override
  String get introWhyHeading => 'Porque funciona';

  @override
  String get introStart => 'Percebi, começar passo a passo';

  @override
  String get introDontShowAgain => 'Não voltar a mostrar automaticamente';

  @override
  String get introShowGoal => 'Ver o objetivo';

  @override
  String get introStateStart => 'Início';

  @override
  String get introStateGoal => 'Objetivo';

  @override
  String get introPlayMorph => 'Reproduzir do início ao objetivo';

  @override
  String get introGoalBasics =>
      'Aprenda a ler o cubo: as peças, as seis faces e como as letras dos movimentos as rodam.';

  @override
  String get introGoalCross =>
      'Faça uma cruz branca em baixo em que cada aresta branca também combine com o centro ao lado.';

  @override
  String get introGoalCorners =>
      'Coloque os quatro cantos brancos para completar toda a primeira camada: face branca e cores laterais a condizer.';

  @override
  String get introGoalMiddle =>
      'Coloque as quatro arestas da camada do meio para resolver as duas primeiras camadas.';

  @override
  String get introGoalYellowCross =>
      'Forme uma cruz amarela em cima; as cores laterais ainda não precisam combinar.';

  @override
  String get introGoalYellowEdges =>
      'Alinhe cada aresta da cruz amarela com o centro do seu lado.';

  @override
  String get introGoalYellowCorners =>
      'Leve cada canto amarelo para o seu lugar, mesmo que ainda esteja torcido.';

  @override
  String get introGoalTwistCorners =>
      'Torça os cantos amarelos para a cor certa e o cubo fica resolvido.';

  @override
  String get introGoalCfopIntro =>
      'Conheça o plano do speedcubing: cruz, duas primeiras camadas e a última camada em dois passos.';

  @override
  String get introGoalF2l =>
      'Insira cada canto branco junto com a aresta do meio e termine duas camadas de uma vez.';

  @override
  String get introGoalOll =>
      'Deixe toda a face de cima amarela com um ou dois algoritmos.';

  @override
  String get introGoalPll =>
      'Leve as peças da última camada para o lugar e termine o cubo.';

  @override
  String get introGoalTwoFirst => 'Monte uma camada branca completa no 2×2.';

  @override
  String get introGoalTwoOll => 'Deixe toda a face de cima do 2×2 amarela.';

  @override
  String get introGoalTwoPbl =>
      'Leve os últimos cantos para casa com uma T-perm ou uma Y-perm e alinhe a camada de cima para resolver o 2×2.';

  @override
  String get introGoalBigIntro =>
      'Conheça o 4×4: centros, pares de arestas e cantos, e os movimentos que os mexem.';

  @override
  String get introGoalBigCenters =>
      'Junte as peças de centro de cada face num bloco de uma só cor.';

  @override
  String get introGoalBigEdges =>
      'Junte as peças de aresta iguais para cada aresta parecer uma aresta de 3×3.';

  @override
  String get introGoalBigParity =>
      'Corrija os dois casos do 4×4 que um 3×3 nunca tem: uma aresta virada (paridade de OLL) ou duas arestas trocadas (paridade de PLL).';

  @override
  String get introHowBasics =>
      'Os centros nunca se mexem: indicam a cor de cada face.\nCada letra roda uma face um quarto de volta no sentido horário.\nUm apóstrofo (\') roda para trás; um 2 roda duas vezes.';

  @override
  String get introHoldBasics =>
      'Como quiser: os centros não se movem, por isso as cores dizem sempre qual face é qual.';

  @override
  String get introWhyBasics =>
      'Cada algoritmo é só uma fila destas letras, por isso lê-las é a primeira competência.';

  @override
  String get introHowCross =>
      'Leve cada aresta branca para cima, com o branco para cima, à volta do centro amarelo, como pétalas de uma flor.\nRode o topo até a cor lateral de uma pétala ficar sobre o centro dessa cor.\nRode essa face duas vezes para a descer; repita com as quatro.';

  @override
  String get introHoldCross =>
      'Centro amarelo em cima e branco em baixo durante todo o passo. Rode o topo, não o cubo, para alinhar uma pétala.';

  @override
  String get introWhyCross =>
      'Com o branco virado para cima, duas rotações da face da frente põem a aresta no centro branco, com o branco para baixo e o lado já a condizer.';

  @override
  String get introHowCorners =>
      'Rode o topo até um canto branco ficar sobre o seu espaço vazio, à frente à direita.\nRepita R U R\' U\': uma vez se o branco olha para a direita, três se olha para cima, cinco se olha para si.\nFaça o mesmo com os outros três cantos.';

  @override
  String get introHoldCorners =>
      'Branco em baixo, amarelo em cima. O canto à frente à direita, mesmo por cima do seu lugar.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' levanta o lugar e repõe-no: cada volta roda um pouco o canto até o branco ficar para baixo, e a cruz nunca se desfaz.';

  @override
  String get introHowMiddle =>
      'Procure uma aresta de cima sem amarelo e combine a cor da frente com o centro por baixo.\nA cor de cima diz para onde vai: direita ou esquerda.\nEncaixe-a com o algoritmo de 8 movimentos; a camada branca volta inteira.';

  @override
  String get introHoldMiddle =>
      'Branco em baixo, amarelo em cima. A aresta à frente, com a cor da frente igual ao centro por baixo.';

  @override
  String get introWhyMiddle =>
      'O algoritmo afasta o lugar, encaixa a aresta e repõe a camada branca. Uma aresta com amarelo pertence ao topo, nunca ao meio.';

  @override
  String get introHowYellowCross =>
      'Olhe só para as arestas amarelas em cima: um ponto, um L ou uma linha.\nPonha o L atrás à esquerda e a linha da esquerda para a direita, e faça F R U R\' U\' F\'.\nA linha precisa de uma vez, o L de duas, o ponto de até três.';

  @override
  String get introHoldYellowCross =>
      'Branco em baixo, amarelo em cima. O L atrás à esquerda, a linha da esquerda para a direita; o ponto, de qualquer forma.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' vira duas arestas de cima de cada vez sem tocar nas duas primeiras camadas.';

  @override
  String get introHowYellowEdges =>
      'Rode o topo até duas arestas combinarem com os seus centros.\nPonha-as atrás e à direita e faça R U R\' U R U2 R\' U.\nSe as arestas certas estiverem opostas, faça-o primeiro uma vez de qualquer lado.';

  @override
  String get introHoldYellowEdges =>
      'Amarelo em cima. Uma aresta certa atrás e a outra à direita.';

  @override
  String get introWhyYellowEdges =>
      'Este algoritmo só move peças de cima, por isso as duas primeiras camadas voltam sempre.';

  @override
  String get introHowYellowCorners =>
      'Um canto está em casa quando as suas cores combinam com os três centros à volta, mesmo rodado.\nMantenha um canto em casa à frente à direita.\nU R U\' L\' U R\' U\' L roda os outros três; repita até encaixarem todos.';

  @override
  String get introHoldYellowCorners =>
      'Amarelo em cima. Um canto já em casa à frente à direita; se não houver, qualquer canto.';

  @override
  String get introWhyYellowCorners =>
      'Roda três cantos em círculo e deixa quieto o da frente à direita, por isso cada repetição põe mais cantos em casa.';

  @override
  String get introHowTwistCorners =>
      'Segure um canto por resolver à frente à direita.\nRepita R\' D\' R D aos pares até o amarelo dele ficar para cima.\nRode só o topo para o seguinte; a parte de baixo volta com o último canto.';

  @override
  String get introHoldTwistCorners =>
      'Amarelo em cima, o canto a rodar à frente à direita. Entre cantos rode só o topo, nunca o cubo inteiro.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D roda o canto e baralha a parte de baixo, mas esta volta quando todos os cantos estão rodados. Parar a meio deixa-a desfeita.';

  @override
  String get introHowCfopIntro =>
      'Cruz: quatro arestas planeadas durante a inspeção.\nF2L: cada canto entra junto com a sua aresta.\nA OLL põe o topo amarelo e a PLL leva as peças para o lugar.';

  @override
  String get introHoldCfopIntro =>
      'Os speedcubers fazem a cruz em baixo para verem as peças seguintes enquanto rodam.';

  @override
  String get introWhyCfopIntro =>
      'Resolver um canto com a sua aresta poupa muitos movimentos, e reconhecer casos substitui a tentativa e erro.';

  @override
  String get introHowF2l =>
      'Encontre um canto e a aresta dele na camada de cima.\nJunte-os em par por cima do seu espaço.\nEncaixe o par com três ou quatro movimentos.';

  @override
  String get introHoldF2l =>
      'Cruz em baixo. O lugar do par à frente à direita, ou à frente à esquerda no espelho.';

  @override
  String get introWhyF2l =>
      'Um canto e a sua aresta emparelhados entram juntos, por isso duas camadas crescem ao mesmo tempo em vez de peça a peça.';

  @override
  String get introHowOll =>
      'Primeiro a cruz amarela com F R U R\' U\' F\'.\nDepois oriente os cantos, por exemplo com o Sune.\nReconheça o caso pelo amarelo que vê.';

  @override
  String get introHoldOll =>
      'Amarelo em cima. No Sune, o único canto com amarelo para cima fica à frente à esquerda.';

  @override
  String get introWhyOll =>
      'Dividir a última camada em orientar e depois permutar mantém poucos algoritmos.';

  @override
  String get introHowPll =>
      'O topo já está todo amarelo.\nA T-perm troca cantos; a U-perm move três arestas.\nLeia as cores laterais para escolher o algoritmo.';

  @override
  String get introHoldPll =>
      'Amarelo em cima. T-perm: faróis à esquerda. U-perm: o lado acabado atrás.';

  @override
  String get introWhyPll =>
      'Com o topo todo amarelo, só os lugares das peças estão errados, e poucas trocas acabam o cubo.';

  @override
  String get introHowTwoFirst =>
      'Escolha um canto branco como âncora, com o branco para baixo.\nLeve cada canto seguinte para cima do seu lugar, à frente à direita.\nRepita R U R\' U\' até ele entrar com as cores laterais a condizer.';

  @override
  String get introHoldTwoFirst =>
      'Branco em baixo. O lugar vazio à frente à direita, com o seu canto mesmo por cima, na camada de cima.';

  @override
  String get introWhyTwoFirst =>
      'O 2×2 não tem centros: o primeiro canto que coloca define as cores dos vizinhos, por isso as cores laterais contam, não só o branco.';

  @override
  String get introHowTwoOll =>
      'Conte os cantos com o amarelo para cima.\nCom um, ponha-o à frente à esquerda e faça Sune: R U R\' U R U2 R\'.\nConte de novo e repita; no máximo três Sunes.';

  @override
  String get introHoldTwoOll =>
      'Branco em baixo, amarelo em cima. Antes de cada Sune, o canto com amarelo para cima à frente à esquerda.';

  @override
  String get introWhyTwoOll =>
      'O Sune roda os cantos de cima sem desfazer a camada branca; contar de novo diz como segurar a seguir.';

  @override
  String get introHowTwoPbl =>
      'Procure faróis: dois autocolantes iguais em cima no mesmo lado.\nFaróis num lado: ponha-os à esquerda e faça a T-perm.\nSem faróis: faça a Y-perm de qualquer lado e alinhe o topo.';

  @override
  String get introHoldTwoPbl =>
      'Branco em baixo, amarelo em cima. T-perm: faróis à esquerda. Y-perm: qualquer lado virado para si.';

  @override
  String get introWhyTwoPbl =>
      'Com o topo amarelo, só os lugares dos cantos estão errados: a T-perm troca dois vizinhos, a Y-perm dois na diagonal.';

  @override
  String get introHowBigIntro =>
      'Nenhum centro é fixo: quatro peças de centro formam a cor de cada face.\nRotações duplas como Rw rodam duas camadas de uma vez.\nRotações interiores como 2R rodam só uma camada interior.';

  @override
  String get introHoldBigIntro =>
      'Ao início, como quiser: no 4×4 nenhum centro é fixo, por isso escolhe onde vai cada cor.';

  @override
  String get introWhyBigIntro =>
      'A redução agrupa centros e peças de aresta para o cubo grande se resolver como um 3×3.';

  @override
  String get introHowBigCenters =>
      'Primeiro confirme a ordem das cores num canto.\nConstrua dois centros opostos e depois os outros quatro.\nAs camadas interiores movem peças de centro; desfaça sempre a camada que abriu.';

  @override
  String get introHoldBigCenters =>
      'A face que está a construir à frente; os centros acabados à esquerda e à direita, fora do caminho.';

  @override
  String get introWhyBigCenters =>
      'Uma camada interior move centros e desfazê-la repõe os acabados, por isso só muda a peça que quer.';

  @override
  String get introHowBigEdges =>
      'Procure as duas asas com as mesmas duas cores.\nAlinhe-as à frente e junte-as com Uw\'.\nTroque por uma aresta por emparelhar e Uw repõe os centros.';

  @override
  String get introHoldBigEdges =>
      'A aresta que está a emparelhar nas camadas da frente; as acabadas arrumadas em cima e em baixo.';

  @override
  String get introWhyBigEdges =>
      'Uw\' afasta os centros para duas asas se juntarem; Uw repõe-nos e o seu trabalho fica intacto.';

  @override
  String get introHowBigParity =>
      'Resolva o 4×4 como um 3×3 até encravar.\nUma aresta virada: o algoritmo longo de paridade de OLL.\nDuas arestas trocadas: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'A última camada em cima. Paridade de OLL: a aresta virada à frente. Paridade de PLL: as arestas trocadas à frente e atrás.';

  @override
  String get introWhyBigParity =>
      'As asas podem chegar a estados que um 3×3 não alcança; estes algoritmos rodam camadas interiores para desfazer exatamente isso.';

  @override
  String get dirFaceR => 'Lado direito';

  @override
  String get dirFaceL => 'Lado esquerdo';

  @override
  String get dirFaceU => 'Fila de cima';

  @override
  String get dirFaceD => 'Fila de baixo';

  @override
  String get dirFaceF => 'Face da frente';

  @override
  String get dirFaceB => 'Face de trás';

  @override
  String get dirMiddle => 'Camada do meio';

  @override
  String get dirWholeCube => 'Cubo inteiro';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, camada $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, $depth camadas de profundidade';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, camadas $near–$far';
  }

  @override
  String get dirUp => 'Para cima';

  @override
  String get dirDown => 'Para baixo';

  @override
  String get dirLeft => 'Para a esquerda';

  @override
  String get dirRight => 'Para a direita';

  @override
  String get dirClockwise => 'Sentido horário';

  @override
  String get dirCounter => 'Sentido anti-horário';

  @override
  String get dirBackClockwise => 'Sentido horário, visto de trás';

  @override
  String get dirBackCounter => 'Sentido anti-horário, visto de trás';

  @override
  String get dirHalf => 'Meia-volta (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Baralhar passo a passo';

  @override
  String get dailyScrambleGuide => 'Guia de baralhar em 3D';

  @override
  String get dailyShowMoves => 'Mostrar movimentos em texto';

  @override
  String get dailyHideMoves => 'Ocultar movimentos em texto';

  @override
  String get dailyScrambleGuideTitle => 'Guia de baralhar';

  @override
  String get phaseDailyScramble => 'Baralhe o cubo de hoje';

  @override
  String get explainDailyScramble =>
      'Comece com um cubo resolvido, branco em cima e verde à frente, e copie cada rotação no seu cubo real.';

  @override
  String get stageCenters => 'Construir os blocos de centro';

  @override
  String get stageEdges => 'Emparelhar arestas exteriores e interiores';

  @override
  String get stageParity => 'Resolver a paridade';

  @override
  String get stageCrown1 => 'Primeira camada (branca)';

  @override
  String get stageCrown2 => 'Segunda camada';

  @override
  String get stageCrown3 => 'Terceira camada (amarela)';

  @override
  String get stageOrient => 'Orientar as peças';

  @override
  String get stageFinish => 'Terminar o cubo';

  @override
  String get stageAsThree => 'Resolver como um 3×3';

  @override
  String get stageTwoByTwo => 'Resolver o 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Etapa $number de $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Todas as etapas concluídas. Muito bem!';

  @override
  String get trackFiveByFive => '5×5 Cubo do Professor';

  @override
  String get trackSixBySix => 'Cubo 6×6';

  @override
  String get lessonFiveIntro => 'Conheça o 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Centros fixos, barras de centro, arestas do meio e asas.';

  @override
  String get introGoalFiveIntro =>
      'Conheça o 5×5: centros fixos, barras de centro, arestas do meio e asas.';

  @override
  String get introHowFiveIntro =>
      'A peça do meio de cada face nunca se mexe.\nCada aresta é uma peça do meio com duas asas.\nAs camadas interiores mexem peças sem tocar no exterior.';

  @override
  String get introHoldFiveIntro =>
      'Como quiser: no 5×5 o meio de cada face nunca se move, por isso mostra a sua cor.';

  @override
  String get introWhyFiveIntro =>
      'Os centros fixos definem o esquema de cores, por isso os centros não podem ficar na ordem errada.';

  @override
  String get lessonFiveCenters => 'Centros do 5×5';

  @override
  String get lessonFiveCentersDesc => 'Monte cada centro com barras de três.';

  @override
  String get introGoalFiveCenters =>
      'Monte em cada face um bloco de centro 3×3 de uma só cor.';

  @override
  String get introHowFiveCenters =>
      'Comece pela peça central fixa: ela define a cor.\nFaça barras de três e encaixe-as com uma camada interior.\nO movimento que mete a barra também repõe o centro acabado.';

  @override
  String get introHoldFiveCenters =>
      'O centro que está a construir à frente ou em cima; os acabados em baixo, à esquerda ou à direita.';

  @override
  String get introWhyFiveCenters =>
      'Camada para dentro, topo, camada para fora: a camada que mete a barra também repõe os centros acabados.';

  @override
  String get lessonFiveEdges => 'Arestas do 5×5';

  @override
  String get lessonFiveEdgesDesc => 'Junte duas asas à aresta do meio.';

  @override
  String get introGoalFiveEdges =>
      'Junte cada aresta do meio às suas duas asas para as 12 arestas parecerem peças únicas.';

  @override
  String get introHowFiveEdges =>
      'Junte cada asa à sua aresta do meio, à frente.\nRode a camada interior, troque por uma aresta por resolver e volte a rodá-la.\nNas últimas arestas: camada, virar, camada.';

  @override
  String get introHoldFiveEdges =>
      'A aresta que está a construir à frente; as acabadas guardadas nas camadas de cima e de baixo.';

  @override
  String get introWhyFiveEdges =>
      'Abrir e fechar a camada interior junta asas enquanto centros e arestas guardadas voltam.';

  @override
  String get lessonFiveSolve => 'Resolva o 5×5 como um 3×3';

  @override
  String get lessonFiveSolveDesc => 'Termine camada a camada, como um 3×3.';

  @override
  String get introGoalFiveSolve =>
      'Resolva o 5×5 reduzido como um 3×3, camada a camada, só com rotações exteriores.';

  @override
  String get introHowFiveSolve =>
      'A partir de agora só rotações exteriores, ou as arestas emparelhadas separam-se.\nCruz e cantos brancos, a camada do meio e depois a amarela.\nOs centros fixos mostram a cor de cada face.';

  @override
  String get introHoldFiveSolve =>
      'A cor da primeira camada em baixo, tal como no 3×3; o canto a encaixar à frente à direita.';

  @override
  String get introWhyFiveSolve =>
      'Rotações interiores voltariam a separar centros e arestas; as exteriores tratam cada bloco como uma peça de 3×3.';

  @override
  String get lessonFiveParity => 'Paridade de arestas do 5×5';

  @override
  String get lessonFiveParityDesc => 'Corrija a aresta com as asas trocadas.';

  @override
  String get introGoalFiveParity =>
      'Corrija a única aresta com as duas asas exteriores trocadas: a única paridade do 5×5.';

  @override
  String get introHowFiveParity =>
      'Aparece como uma última aresta que parece virada.\nFaça uma vez a correção longa com camadas interiores.\nNo 5×5 não há paridade de PLL.';

  @override
  String get introHoldFiveParity =>
      'A última camada em cima e a aresta com as asas trocadas à frente da camada de cima.';

  @override
  String get introWhyFiveParity =>
      'No 5×5 só as duas asas exteriores de uma aresta se podem trocar, por isso basta um algoritmo.';

  @override
  String get lessonSixIntro => 'Conheça o 6×6';

  @override
  String get lessonSixIntroDesc =>
      'Sem centros fixos e quatro peças em cada aresta.';

  @override
  String get introGoalSixIntro =>
      'Conheça o 6×6: dezasseis peças de centro por face e quatro peças por aresta.';

  @override
  String get introHowSixIntro =>
      'Nenhum centro é fixo: você escolhe as cores ao montar.\nCada aresta tem asas exteriores e interiores.\nAs rotações duplas podem mexer até três camadas.';

  @override
  String get introHoldSixIntro =>
      'Ao início, como quiser: tal como o 4×4, o 6×6 não tem centros fixos.';

  @override
  String get introWhySixIntro =>
      'Se resolve um 4×4 e um 5×5, o 6×6 é a mesma redução com blocos maiores.';

  @override
  String get lessonSixCenters => 'Centros do 6×6';

  @override
  String get lessonSixCentersDesc => 'Monte centros 4×4 com barras de quatro.';

  @override
  String get introGoalSixCenters =>
      'Monte em cada face um bloco de centro 4×4 de uma só cor.';

  @override
  String get introHowSixCenters =>
      'Primeiro confirme a ordem das cores num canto: nenhum centro é fixo.\nFaça barras de quatro e junte-as.\nNos dois últimos centros mova peças soltas: camada, topo, desfazer.';

  @override
  String get introHoldSixCenters =>
      'A face que está a construir à frente; os centros acabados à esquerda, à direita ou em baixo.';

  @override
  String get introWhySixCenters =>
      'As barras juntam-se com camadas interiores e cada camada é desfeita, por isso os centros acabados ficam inteiros.';

  @override
  String get lessonSixEdges => 'Arestas do 6×6';

  @override
  String get lessonSixEdgesDesc => 'Junte as quatro peças de cada aresta.';

  @override
  String get introGoalSixEdges =>
      'Junte as quatro peças de cada aresta para o 6×6 ter 12 arestas limpas.';

  @override
  String get introHowSixEdges =>
      'Alinhe à frente as asas exteriores e interiores de uma aresta.\nA camada larga funda mete e tira uma aresta.\nNunca desfaça uma aresta acabada para libertar uma peça.';

  @override
  String get introHoldSixEdges =>
      'A aresta que está a construir à frente; as acabadas arrumadas em cima e em baixo.';

  @override
  String get introWhySixEdges =>
      'A rotação larga funda afasta os centros para as asas se juntarem e depois repõe-nos.';

  @override
  String get lessonSixSolve => 'Resolva o 6×6 como um 3×3';

  @override
  String get lessonSixSolveDesc => 'Termine camada a camada, como um 3×3.';

  @override
  String get introGoalSixSolve =>
      'Resolva o 6×6 reduzido como um 3×3, camada a camada, só com rotações exteriores.';

  @override
  String get introHowSixSolve =>
      'A partir de agora só rotações exteriores: uma camada interior partiria um centro ou uma aresta.\nOs centros que construiu mostram a cor de cada face.\nCruz e cantos brancos, a camada do meio e depois a amarela.';

  @override
  String get introHoldSixSolve =>
      'A cor da primeira camada em baixo, tal como no 3×3; o canto a encaixar à frente à direita.';

  @override
  String get introWhySixSolve =>
      'As rotações exteriores movem cada centro 4×4 e cada aresta como uma só peça, tal como no 3×3.';

  @override
  String get lessonSixParity => 'Paridade do 6×6';

  @override
  String get lessonSixParityDesc => 'Uma aresta virada ou duas trocadas.';

  @override
  String get introGoalSixParity =>
      'Corrija os dois casos do 6×6 que um 3×3 nunca tem: uma aresta virada ou duas arestas trocadas.';

  @override
  String get introHowSixParity =>
      'Resolva como um 3×3 até encravar.\nUma aresta virada: a correção longa com 3Rw.\nDuas arestas trocadas: a correção curta de rotações interiores duplas.';

  @override
  String get introHoldSixParity =>
      'A última camada em cima. A aresta virada à frente; se forem duas trocadas, à frente e atrás.';

  @override
  String get introWhySixParity =>
      'Tal como o 4×4, o 6×6 pode acabar com uma aresta virada ou duas trocadas; os algoritmos de camadas interiores corrigem-nas e deixam o resto.';

  @override
  String get stepFivePieces => 'As peças do 5×5';

  @override
  String get stepFivePiecesBody =>
      'A peça do meio de cada face nunca se move, por isso o esquema de cores não pode sair errado. À volta há oito peças de centro: centros de canto e de aresta nunca trocam de tipo. Cada aresta é uma peça do meio com duas asas.';

  @override
  String get stepFiveSlices => 'Três tipos de rotações';

  @override
  String get stepFiveSlicesBody =>
      'Uma rotação exterior mexe uma face. Uma rotação dupla mexe uma face com a camada de trás. Uma rotação de camada interior mexe só uma camada de dentro: é assim que as peças trocam de lugar sem tocar no exterior.';

  @override
  String get stepFiveCenterBar => 'Barras de centro';

  @override
  String get stepFiveCenterBarBody =>
      'Faça uma fila de três peças de centro iguais, meta-a com uma camada interior, rode o topo e desfaça a camada: o movimento que mete a barra também repõe o centro acabado. Três barras fazem um centro.';

  @override
  String get stepFiveCenterSwap => 'Trocar sem desfazer';

  @override
  String get stepFiveCenterSwapBody =>
      'Para mexer uma só peça de centro: rode uma camada interior, rode o topo, desfaça a camada e volte o topo. Os centros prontos voltam sempre.';

  @override
  String get stepFiveEdgePair => 'Emparelhar asas com a aresta do meio';

  @override
  String get stepFiveEdgePairBody =>
      'Alinhe uma asa ao lado da sua aresta do meio, à frente, desça a camada interior, troque por uma aresta por resolver com um gatilho curto e volte a subir a camada interior.';

  @override
  String get stepFiveEdgeLast => 'As últimas arestas';

  @override
  String get stepFiveEdgeLastBody =>
      'Sem nenhuma aresta livre para trocar, use camada, virar, camada: uma rotação larga, um gatilho curto e a rotação larga de volta emparelham as últimas arestas sem desfazer as acabadas.';

  @override
  String get stepFiveAsThree => 'Agora é um 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Com centros e arestas prontos, o 5×5 porta-se como um 3×3 grande. Use só rotações exteriores e avance camada a camada: cruz e cantos brancos, a camada do meio e depois a amarela. O 5×5 não tem paridade de PLL.';

  @override
  String get stepFiveEdgeParity => 'Trocar as asas da última aresta';

  @override
  String get stepFiveEdgeParityBack => 'Aresta partida atrás';

  @override
  String get stepFiveEdgeParityBody =>
      'Às vezes a última aresta tem as duas asas exteriores trocadas e parece virada: é a única paridade do 5×5. Ponha-a à frente da camada de cima e faça uma vez o algoritmo de camadas interiores; tudo o resto volta ao lugar.';

  @override
  String get stepSixPieces => 'As peças do 6×6';

  @override
  String get stepSixPiecesBody =>
      'Tal como o 4×4, o 6×6 não tem centros fixos: dezasseis peças de centro formam a cor de cada face, por isso confirme primeiro a ordem das cores num canto. Cada aresta tem quatro asas: duas exteriores e duas interiores.';

  @override
  String get stepSixSlices => 'Rodar camadas mais fundas';

  @override
  String get stepSixSlicesBody =>
      'As rotações duplas podem mexer duas ou três camadas a partir de uma face. As camadas interiores, segunda e terceira, são as ferramentas para centros e arestas.';

  @override
  String get stepSixCenterBar => 'Barras de quatro';

  @override
  String get stepSixCenterBarBody =>
      'Faça filas de quatro peças de centro iguais e junte-as com rotações de camadas interiores, desfazendo cada camada, até a face ser um bloco 4×4 de uma só cor.';

  @override
  String get stepSixCenterSwap => 'Uma peça de cada vez';

  @override
  String get stepSixCenterSwapBody =>
      'Rode a terceira camada, rode o topo, desfaça e volte: uma peça de centro move-se e os centros acabados voltam. Use isto nos dois últimos centros, quando nenhuma barra encaixa.';

  @override
  String get stepSixEdgePair => 'Quatro peças, uma aresta';

  @override
  String get stepSixEdgePairBody =>
      'Junte as quatro asas de uma aresta à frente com a camada larga funda, troque por uma aresta por resolver com um gatilho curto e volte a rodar a camada larga.';

  @override
  String get stepSixEdgeLast => 'As últimas arestas';

  @override
  String get stepSixEdgeLastBody =>
      'Emparelhe as últimas arestas com um gatilho curto entre uma rotação larga funda e o seu desfazer, assim as acabadas continuam juntas. Nunca desfaça uma aresta acabada para libertar uma peça.';

  @override
  String get stepSixAsThree => 'Agora é um 3×3';

  @override
  String get stepSixAsThreeBody =>
      'Com centros 4×4 e arestas emparelhadas, resolva o 6×6 como um 3×3, camada a camada, só com rotações exteriores. Uma aresta virada ou duas trocadas no fim é paridade, não um erro.';

  @override
  String get stepSixOllParity => 'Uma aresta virada';

  @override
  String get stepSixOllParityBody =>
      'Uma única aresta que parece virada na última camada é paridade. Ponha-a à frente da camada de cima e faça a correção longa: vira as quatro asas, troca também as arestas da esquerda e da direita em cima e não toca nas duas primeiras camadas.';

  @override
  String get stepSixPllParity => 'Duas arestas trocadas';

  @override
  String get stepSixPllParityBody =>
      'Se duas arestas parecerem trocadas mesmo no fim, ponha-as à frente e atrás na camada de cima e faça a correção curta de rotações interiores duplas: as quatro asas das duas arestas trocam de lugar.';

  @override
  String get stepSixWingRule => 'Quatro asas ou duas?';

  @override
  String get stepSixWingRuleBody =>
      'Uma aresta do 6×6 tem 4 asas. Antes de corrigir uma aresta que parece virada, observe bem: se as 4 asas estiverem viradas, use a paridade de OLL normal de 3 camadas; se só as 2 asas interiores estiverem viradas, use a paridade das asas interiores. O cubo mostra o caso das asas interiores.';

  @override
  String get stepSixInnerWingParity => 'Duas asas interiores viradas';

  @override
  String get stepSixInnerWingParityBody =>
      'Aqui as asas exteriores da aresta de cima à frente estão bem e só as 2 interiores estão viradas. Deixe essa aresta à frente da camada de cima e rode só as terceiras camadas (3R, 3L): as asas interiores voltam ao lugar e o resto do cubo continua resolvido.';

  @override
  String get stageTwoFirstLayer => 'Monte a camada de baixo';

  @override
  String get stageTwoTopColor => 'Deixe o topo de uma só cor';

  @override
  String get stageTwoFinish => 'Termine os cantos';

  @override
  String get explainTwoFirstLayer =>
      'Complete a camada de baixo: os quatro cantos combinam entre si e com as cores laterais.';

  @override
  String get explainTwoTopColor =>
      'Rode até os quatro autocolantes de cima ficarem da mesma cor, sem desfazer a camada de baixo.';

  @override
  String get explainTwoFinish =>
      'Leve os últimos cantos para o lugar e termine o cubo.';

  @override
  String get tabSolve => 'Resolver';

  @override
  String get tabScan => 'Digitalizar';

  @override
  String get tabAcademy => 'Academia';

  @override
  String get tabTrain => 'Treinar';

  @override
  String get openCubeSolver => 'Abrir cubo 3D e solucionador';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Treino';

  @override
  String get trainSubtitle => 'Aperfeiçoe as suas competências todos os dias.';

  @override
  String get settings => 'Definições';

  @override
  String get settingsSoundHaptics => 'Som e vibração';

  @override
  String get settingsSoundHapticsDesc => 'Cliques e vibrações ao rodar o cubo.';

  @override
  String get settingsAnimationSpeed => 'Velocidade de animação predefinida';

  @override
  String get settingsAnimationSpeedDesc =>
      'A rapidez com que o cubo roda ao reproduzir movimentos.';

  @override
  String get settingsResetProgress => 'Repor progresso';

  @override
  String get settingsResetProgressDesc =>
      'Apaga as lições concluídas da Academia e a sua sequência diária.';

  @override
  String get resetProgressTitle => 'Repor todo o progresso?';

  @override
  String get resetProgressBody =>
      'As lições concluídas e a sequência diária serão apagadas. Não é possível anular.';

  @override
  String get resetProgressDone => 'Progresso reposto.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get settingsPrivacyAds => 'Privacidade e anúncios';

  @override
  String get settingsPrivacyAdsDesc =>
      'Reveja ou altere as suas opções de consentimento de anúncios.';

  @override
  String get playbackPrevious => 'Anterior';

  @override
  String get playbackNext => 'Seguinte';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Resolvido em $count movimentos!',
      one: 'Resolvido em 1 movimento!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Ajude a criar a próxima versão';

  @override
  String get feedbackBody =>
      'Quer sugerir uma funcionalidade ou influenciar a próxima versão do CubeMentor? Escreva-nos para:';

  @override
  String get feedbackEmailCopied =>
      'Não encontrámos uma app de e-mail, por isso copiámos o endereço para a área de transferência.';

  @override
  String get adWatchToUnlock => 'Ver anúncio';

  @override
  String get adLoading => 'A carregar um vídeo curto…';

  @override
  String get adRewardNotEarned => 'Veja o vídeo até ao fim para desbloquear.';

  @override
  String get adUnavailableFreePass =>
      'Nenhum vídeo disponível agora — desbloqueado grátis desta vez.';

  @override
  String get settingsPrivacyAdsError =>
      'Não foi possível abrir as opções de privacidade. Tente mais tarde.';

  @override
  String get celebrateAnon => 'Muito bem!';

  @override
  String get celebrateCubeSolved => 'Cubo resolvido!';

  @override
  String get celebrateDailyDone => 'Desafio diário concluído!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit movimentos',
      one: '$count / 1 movimento',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Qualquer mistura pode ser resolvida em $limit movimentos ou menos',
      one: 'Qualquer mistura pode ser resolvida em 1 movimento ou menos',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Agora não';

  @override
  String get settingsColorScheme => 'Esquema de cores do cubo';

  @override
  String get colorSchemeWestern => 'Ocidental';

  @override
  String get colorSchemeJapanese => 'Japonês';

  @override
  String get colorSchemeWesternDesc =>
      'Branco oposto ao amarelo, azul oposto ao verde';

  @override
  String get colorSchemeJapaneseDesc =>
      'Branco oposto ao azul, amarelo oposto ao verde';

  @override
  String dailyYourTime(String time) {
    return 'O teu tempo: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Tens $seconds segundos para inspecionar o cubo. Toca para iniciar a contagem decrescente.';
  }

  @override
  String get timerInspectTapReady =>
      'Toca quando estiveres pronto para começar a resolver';

  @override
  String timerInspectPlus2(int seconds) {
    return 'A inspeção passou dos $seconds s e o relógio arrancou sozinho: penalização de +2 s';
  }

  @override
  String timerAvgOf(int count) {
    return 'Média de $count';
  }

  @override
  String get timerAvgNote => 'As médias descartam o melhor e o pior tempo';

  @override
  String get timerPbSub => 'Melhor tempo';

  @override
  String get timerPlus2Caption => 'Penalização de +2 s';

  @override
  String get timerDnfCaption => 'Não terminado (DNF)';

  @override
  String get timerDeleteCaption => 'Apagar esta resolução';

  @override
  String get patternBullsEye => 'Alvo';

  @override
  String get patternFramedCenter => 'Centro emoldurado';

  @override
  String get patternBlockCheckerboard => 'Xadrez em blocos';

  @override
  String get patternCubeInCubeInCube => 'Cubo num cubo num cubo';

  @override
  String get patternUnionJack => 'Union Jack';

  @override
  String get patternKilt => 'Kilt';

  @override
  String get patternSixTs => 'Seis T';

  @override
  String get patternTwinPeaks => 'Picos gémeos';

  @override
  String get patternSpiral => 'Espiral';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Pontos centrais';

  @override
  String get patternStripes => 'Riscas';

  @override
  String get patternAnaconda => 'Anaconda';

  @override
  String get patternZigzag => 'Ziguezague';

  @override
  String get patternFourSpots => 'Quatro pontos';

  @override
  String get patternGreenMamba => 'Mamba verde';

  @override
  String get patternPlusMinus => 'Mais e menos';

  @override
  String guideStepCounter(int current, int total) {
    return 'Passo $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Movimento $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Movimento $current / $total';
  }

  @override
  String get dailyStep1Title => 'Passo 1: Baralha o cubo';

  @override
  String get dailyStep2Title => 'Passo 2: Resolve o cubo';

  @override
  String dailyPersonalBest(String time) {
    return 'Melhor marca: $time';
  }

  @override
  String get dailyRecentDays => 'Dias recentes';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count dias! Estás imparável!',
      one: 'Série de 1 dia! Estás imparável!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Cubo baralhado! Agora vai resolvê-lo';

  @override
  String get dailyCongratsTitle => 'Parabéns!';

  @override
  String dailyCongratsBody(String time) {
    return 'Resolveste o desafio de hoje em $time.';
  }

  @override
  String get dailyCongratsDone => 'Voltar ao desafio';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count padrões',
      one: '1 padrão',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'Rotação dupla · 180°';

  @override
  String get homeAcademy => 'Academia';

  @override
  String get homePatterns => 'Padrões fixes';

  @override
  String get homePractice => 'Cronómetro e desafio diário';

  @override
  String get homeTapToPlay => 'Toca no cubo para jogar em 3D';

  @override
  String get homeScanSolveDesc => 'Câmara ou introdução manual';

  @override
  String get homeAcademyDesc => 'Lições passo a passo';

  @override
  String get homePatternsDesc => 'Padrões 3D incríveis';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'O desafio de hoje espera-te';

  @override
  String get scanChoiceSubtitle => 'Como queres começar?';

  @override
  String get scanChoiceCamera => 'Digitalizar com a câmara';

  @override
  String get scanChoiceCameraDesc =>
      'Mostra cada face à câmara e obtém a solução.';

  @override
  String get academyAllSizes => 'Todos os tamanhos';

  @override
  String homeAcademyProgress(int done, int total) {
    return '$done / $total lições concluídas';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total concluídas';
  }

  @override
  String get lessonStageConcept => 'Conceito';

  @override
  String get lessonStageExamples => 'Exemplos';

  @override
  String get lessonStagePractice => 'Prática';

  @override
  String get lessonStageNext => 'Conseguiste!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Etapa $index de $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Exemplo $index de $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Prática $index de $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Siga diretamente para $lesson.';
  }

  @override
  String get lessonFreePractice => 'Prática livre';

  @override
  String freePracticeBanner(String topic) {
    return 'Pratique à vontade: resolva o cubo do início até $topic!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Rode a face do centro $face como a seta indica. O centro fica no lugar; só as peças à volta viajam.';
  }

  @override
  String cueTrigger(String front) {
    return 'Gatilho da mão direita, com o $front virado para si: face direita para cima, topo para a esquerda, face direita para baixo, topo de volta para a direita.';
  }

  @override
  String get cueTriggerBack =>
      'O sexto gatilho seguido devolve o cubo exatamente ao estado inicial. Seis é o número mágico!';

  @override
  String cueSliceInner(String face) {
    return 'Rode só a camada interior junto à face $face. A face em si não se mexe, por isso os centros separam-se.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Um movimento largo: a face $face e a camada interior ao lado rodam juntas, como uma única camada grossa.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Rode o cubo todo para o centro $top ficar em cima e o centro $front virado para si.';
  }

  @override
  String get cueTurnTop =>
      'Rode só a camada de cima, como a seta indica, para preparar o algoritmo seguinte.';

  @override
  String get cueAlignTop =>
      'Último movimento: rode a camada de cima para alinhar as cores. Feito!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'A aresta $piece está na camada de cima. Rode o topo até ficar mesmo por cima do centro $center e depois rode essa face duas vezes para a descer.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'A aresta $piece está presa na camada do meio. Suba-a, alinhe-a por cima do centro $center e desça-a.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'A aresta $piece está no lugar mas virada: o branco olha para o lado. Tire-a e suba-a com o branco para cima; depois desça-a junto ao centro $center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'Ao estilo CFOP, a base também pode rodar. Desça a aresta $piece e rode a base para a alinhar com o centro $center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Rode o topo até o canto $piece ficar mesmo por cima do seu lugar, entre os lados $a e $b. Repita o gatilho da mão direita até ele entrar bem orientado.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'O canto $piece está no lugar mas rodado. Um gatilho tira-o (entra um canto amarelo no lugar dele); continue a repetir sobre o mesmo lugar até ele voltar com o branco para baixo. Não rode o cubo para o perseguir.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Rode o topo até a aresta $piece ficar alinhada com o centro $a e depois mande-a para baixo à direita, para o lugar entre $a e $b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Rode o topo até a aresta $piece ficar alinhada com o centro $a e depois mande-a para baixo à esquerda, para o lugar entre $a e $b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'A aresta $piece está no lugar mas virada. Encaixe ali uma aresta amarela para a empurrar para cima e depois encaixe-a de novo entre $a e $b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Uma linha amarela: rode o topo para ela ir da esquerda para a direita, mantenha o $front virado para si e faça o algoritmo da cruz amarela.';
  }

  @override
  String cueYellowL(String front) {
    return 'Um L amarelo: rode o topo para o L apontar para trás à esquerda, mantenha o $front virado para si e faça o algoritmo. Passa a ser uma linha.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Só o centro é amarelo: um ponto. Aplique o algoritmo uma vez com o $front virado para si para obter um L. Um ponto pode levar três voltas, por isso continue.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Rode o topo até a aresta $piece coincidir com o centro $center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Duas arestas certas estão atrás e à direita. Com o $front virado para si, faça a troca: as arestas da frente e da esquerda trocam de lugar.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'As arestas certas estão uma em frente à outra. Faça a troca uma vez com o $front virado para si; depois duas vizinhas ficam certas.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'O canto $piece já está no seu lugar. Mantenha-o à frente à direita, com o $front virado para si, e faça o ciclo dos outros três cantos.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Nenhum canto amarelo está ainda no lugar. Faça um ciclo com o $front virado para si; depois um canto fica no lugar.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Rode o canto $piece à frente à direita: repita o gatilho de baixo aos pares até o amarelo dele ficar para cima. As camadas de baixo parecem baralhadas; voltam com o último canto!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Desta vez o canto $piece precisa de quatro gatilhos. Continue: o amarelo sobe sempre após dois ou quatro.';
  }

  @override
  String get cueTwistNext =>
      'Rode só a camada de cima para trazer o próximo canto mal orientado para a frente à direita. Não rode agora o cubo todo!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Junte o canto $piece à aresta $edge em cima e depois insira o par no lugar entre $a e $b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'O canto $piece está preso no seu lugar com a aresta errada. Tire-o primeiro para cima, depois forme o par e insira-o.';
  }

  @override
  String cueOllSune(String front) {
    return 'Com o $front virado para si, faça o Sune para virar os cantos amarelos para cima.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Desta vez um Sune não chegou. Rode o topo e faça o Sune outra vez, com o $front virado para si.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Dois cantos têm de trocar. Mantenha o par igual (os «faróis») à esquerda, com o $front virado para si, e faça a T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Os cantos estão feitos. Mantenha a aresta $piece atrás e faça o ciclo das outras três arestas com a U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'Nenhuma aresta de cima coincide ainda com o seu centro. Faça a U-perm uma vez de qualquer lado; depois uma coincide.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Dois cantos vizinhos de cima têm de trocar. Mantenha o par igual à esquerda, com o $front virado para si, e faça a troca.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Os dois cantos a trocar estão na diagonal. Faça a troca diagonal com o $front virado para si.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Leve para casa a peça de centro $color perdida com o 3-ciclo de centros: camada, topo, camada e depois tudo de volta.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Uma barra inteira de peças de centro $color está na face errada. Levante-a com a camada, rode o topo e devolva-a ao lugar.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Junte as duas peças de aresta $piece: alinhe-as, rode a camada, troque uma aresta por emparelhar com os movimentos da mão direita e volte a camada.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'As últimas arestas: emparelhe a aresta $piece com o algoritmo das duas últimas arestas, que mantém intactas todas as arestas prontas.';
  }

  @override
  String cueParityOll(String front) {
    return 'Paridade de OLL: uma aresta de cima está virada, o que nunca acontece num 3×3. Deixe-a à frente, com o $front virado para si, e aplique a correção de paridade antes de qualquer OLL normal.';
  }

  @override
  String get cueParityPll =>
      'Paridade de PLL: duas arestas de cima estão trocadas, o que nunca acontece num 3×3. Deixe-as à frente e atrás, aplique a troca de paridade e alinhe o topo.';

  @override
  String cueParityFive(String front) {
    return 'Paridade de arestas: as duas asas exteriores de uma aresta estão trocadas, a única paridade do 5×5. Deixe essa aresta à frente, com o $front virado para si, e aplique a correção uma vez.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Paridade das asas interiores: só as 2 asas interiores da aresta de cima estão viradas. Deixe-a à frente, com o $front virado para si, e rode só as terceiras camadas.';
  }

  @override
  String get wingRuleAllFour => 'As 4 asas viradas';

  @override
  String get wingRuleAllFourFix => 'Paridade de OLL de 3 camadas (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Só as 2 asas interiores viradas';

  @override
  String get wingRuleInnerTwoFix => 'Paridade das asas interiores (3R)';

  @override
  String get onboardingSkip => 'Saltar';

  @override
  String get onboardingNext => 'Seguinte';

  @override
  String get onboardingStart => 'Começar';

  @override
  String get onboardingWhatTitle => 'O teu cubo, resolvido em segundos.';

  @override
  String get onboardingWhatBody =>
      'Resolve, aprende e joga com cubos de 2×2 a 6×6.';

  @override
  String get onboardingScanTitle => 'Aponta, digitaliza, já está!';

  @override
  String get onboardingScanBody => 'Aponta a câmara e segue a solução em 3D.';

  @override
  String get onboardingLearnTitle => 'Aprenda na Academia';

  @override
  String get onboardingLearnBody =>
      'Lições curtas levam-te do zero ao cubo resolvido.';

  @override
  String get scanChoiceManualDesc =>
      'Introduz as cores de cada face, autocolante a autocolante.';

  @override
  String get scanChoiceManual => 'Introduzir cores manualmente';

  @override
  String get scanTryAgain => 'Tentar novamente';

  @override
  String get scanEditManually => 'Corrigir cores à mão';

  @override
  String get crownExplain =>
      'Uma camada é uma fatia horizontal do cubo: a primeira camada é a branca em baixo, a segunda é a camada do meio e a terceira é a amarela em cima.';

  @override
  String get lessonObjectiveHeading => 'A tua missão';

  @override
  String get dirRowTop => 'Fila de cima da face da frente';

  @override
  String get dirRowBottom => 'Fila de baixo da face da frente';

  @override
  String get dirColumnRight => 'Coluna direita da face da frente';

  @override
  String get dirColumnLeft => 'Coluna esquerda da face da frente';

  @override
  String get solveChoiceTitle => 'Como queres resolvê-lo?';

  @override
  String get solveChoiceFastDesc =>
      'A solução mais curta, movimento a movimento.';

  @override
  String get solveChoiceGuidedDesc =>
      'Aprenda o método por camadas passo a passo.';

  @override
  String get guidedSolvedTitle => 'Resolvido!';

  @override
  String get guidedSolvedBody =>
      'Seguiste todos os passos e resolveste o cubo.';

  @override
  String get solveAgain => 'Resolver novamente';

  @override
  String get backToHome => 'Voltar ao início';

  @override
  String get dailyStatTime => 'Tempo de hoje';

  @override
  String get dailyStatBest => 'Recorde pessoal';

  @override
  String get dailyStatStreak => 'Série atual';

  @override
  String get dailyStatBestStreak => 'Melhor série';

  @override
  String get privacyPolicyTitle => 'Política de privacidade';

  @override
  String get settingsPrivacyPolicyDesc =>
      'O que o CubeMentor guarda e o que os anúncios usam.';

  @override
  String get privacyIntro =>
      'O CubeMentor funciona sem conta e sem servidores próprios. Esta página explica o que fica no teu dispositivo e o que o nosso parceiro de anúncios usa.';

  @override
  String get privacyDataTitle => 'Os teus dados ficam no teu dispositivo';

  @override
  String get privacyDataBody =>
      'O idioma, as definições, o progresso nas lições, os tempos e a série diária são guardados apenas neste dispositivo. Não temos servidores, por isso nunca os recebemos. Desinstalar a app apaga-os.';

  @override
  String get privacyCameraTitle => 'Câmara';

  @override
  String get privacyCameraBody =>
      'A câmara só é usada enquanto digitalizas um cubo. As imagens são analisadas no teu dispositivo para ler as cores dos autocolantes; nenhuma foto ou vídeo é guardado ou enviado.';

  @override
  String get privacyAdsTitle => 'Anúncios';

  @override
  String get privacyAdsBody =>
      'A app mostra anúncios do Google AdMob. A Google pode usar identificadores do dispositivo e dados de interação com anúncios para os mostrar e medir, conforme descrito na política de privacidade da Google. Onde a lei o exige, é-te pedido consentimento primeiro e podes alterá-lo nas Definições.';

  @override
  String get privacyContactTitle => 'Contacto';

  @override
  String privacyContactBody(String email) {
    return 'Dúvidas sobre privacidade? Escreve-nos para $email.';
  }

  @override
  String get scanTurnLeftShort => 'Rode para a esquerda';

  @override
  String get scanTurnRightShort => 'Rode para a direita';

  @override
  String get scanTurnDownShort => 'Rode para baixo';

  @override
  String get scanTurnUpShort => 'Rode para cima';

  @override
  String get scanFlipCube => 'Vire o cubo ao contrário (180°)';

  @override
  String get scanHoldStill => 'Não mexas…';

  @override
  String get scanCaptured => 'Capturada!';

  @override
  String get scanSameFace => 'Esta face já foi digitalizada';

  @override
  String get scanPreviewBadge =>
      'Pré-visualização · as cores finais são verificadas após as 6 faces';

  @override
  String get scanRescanThisFace => 'Digitalizar esta face de novo';

  @override
  String get scanStartOverTitle => 'Recomeçar?';

  @override
  String get scanStartOverBody =>
      'Isto apaga as 6 faces digitalizadas. Para corrigir uma face, basta digitalizá-la de novo.';

  @override
  String get scanZoomHint =>
      'Toque numa face para a ampliar e corrigir as cores';

  @override
  String get scanFaceEditorDone => 'Concluído';

  @override
  String get scanReportInaccurate => 'Comunicar digitalização incorreta';

  @override
  String get scanReportSaved =>
      'Digitalização guardada neste dispositivo para ajudar a melhorar o leitor.';

  @override
  String get scanReportCopy => 'Copiar';

  @override
  String get scanReportCopied => 'Dados da digitalização copiados';

  @override
  String get scanReportFailed => 'Não foi possível guardar a digitalização.';

  @override
  String get scanIssueInnerCenters =>
      'Alguns autocolantes de centro parecem errados: cada cor precisa do mesmo número de centros.';

  @override
  String get scanIssueEdges =>
      'Verifica os autocolantes de aresta a piscar: as cores não combinam.';

  @override
  String solveTitle(int size) {
    return 'Resolver $size×$size';
  }

  @override
  String get resetView => 'Repor vista';

  @override
  String get holdTitle => 'Segura o cubo assim';

  @override
  String get holdFlipBack =>
      'A última face que digitalizaste foi a de baixo. Inclina o topo na tua direção uma vez, para que a primeira face digitalizada volte a ficar virada para ti.';

  @override
  String get holdPromptScanned =>
      'Segura o cubo como quando digitalizaste a primeira face: essa face virada para ti e a mesma face em cima.';

  @override
  String get holdReady => 'Pronto, vamos resolver';

  @override
  String get timerNewScramble => 'Novo baralhamento';

  @override
  String get introDetailsToggle => 'Como funciona';

  @override
  String get glossaryDaisy =>
      'Margarida = o centro amarelo com as quatro arestas brancas à volta, como uma flor.';

  @override
  String get glossaryPetal =>
      'Pétala = uma dessas arestas brancas, com o autocolante branco virado para cima.';

  @override
  String get glossarySune =>
      'Sune = o nome de um algoritmo curto de 7 movimentos que roda os cantos de cima até a face de cima ficar toda amarela.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = algoritmos que trocam o lugar de peças de cima; a letra lembra a forma da troca.';

  @override
  String get glossaryHeadlights =>
      'Faróis = dois autocolantes da mesma cor lado a lado num lado da camada de cima, como os dois faróis de um carro.';

  @override
  String get glossaryParity =>
      'Paridade = um caso que um 3×3 nunca tem, como uma única aresta virada. Não é erro seu: um algoritmo especial resolve-o.';

  @override
  String get glossaryOllPll =>
      'OLL = deixar a face de cima toda amarela. PLL = depois levar as peças de cima para o seu lugar.';

  @override
  String get glossaryF2l =>
      'F2L = as duas primeiras camadas: cada canto branco entra junto com a sua aresta do meio.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Movimento $current de $total';
  }

  @override
  String get patternSuperflipSub => 'Todas as arestas viradas';

  @override
  String get settingsDailyReminder => 'Lembrete diário';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Um aviso às $time se o desafio de hoje ainda estiver por fazer';
  }

  @override
  String reminderEnabled(String time) {
    return 'Lembrete definido para as $time todos os dias';
  }

  @override
  String get reminderPermissionDenied =>
      'As notificações estão bloqueadas. Permita-as para o CubeMentor nas definições do telemóvel para receber o lembrete.';

  @override
  String get reminderChannelName => 'Lembrete do desafio diário';

  @override
  String get reminderNotificationTitle => 'O seu desafio diário está à espera';

  @override
  String get reminderNotificationBody =>
      'Há uma nova baralhação pronta. Uns minutos mantêm a sua série viva!';

  @override
  String dailyReminderOffer(String time) {
    return 'Quer um lembrete às $time para o desafio de amanhã?';
  }

  @override
  String get dailyReminderOfferAction => 'Lembrar-me';

  @override
  String get privacyRemindersTitle => 'Lembretes';

  @override
  String get privacyRemindersBody =>
      'O lembrete diário está desligado, a menos que o ative. É agendado pelo sistema no seu dispositivo; nada é enviado para nós nem para mais ninguém. Pode desligá-lo nas Definições a qualquer momento.';

  @override
  String get privacyDiagnosticsTitle => 'Relatórios de falhas';

  @override
  String get privacyDiagnosticsBody =>
      'A app não tem nenhum serviço próprio de relatórios de falhas. Se permitiu que o telemóvel partilhe dados de utilização e diagnóstico com a Google, o Google Play pode receber relatórios de falhas e desempenho segundo a sua própria política; nós só os vemos como estatísticas agregadas.';

  @override
  String get patternPlaySteps => 'Reproduzir passo a passo';

  @override
  String get patternPreviewHint =>
      'Arraste para rodar o padrão e vê-lo de todos os lados';

  @override
  String get scanPaintHint =>
      'Escolha uma cor em baixo e toque nos autocolantes para os pintar · Toque longo numa face para a ver de perto';

  @override
  String get scanFaceEditorHint =>
      'Toque num autocolante para o pintar · As faixas à volta mostram as faces vizinhas';

  @override
  String get scanFriendlyRetry =>
      'Não ficou bem? Não faz mal, tente digitalizar outra vez';

  @override
  String get scanScanAgain => 'Digitalizar outra vez';

  @override
  String get solveSomethingWrong => 'Algo correu mal?';

  @override
  String get solveRescanBody =>
      'Começou e algo se baralhou? Digitalize outra vez e terá uma solução ainda mais curta!';

  @override
  String get solveRescanNow => 'Digitalizar agora';

  @override
  String get solveKeepGoing => 'Continuar';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Resolvido em $count movimentos!',
      one: 'Resolvido em 1 movimento!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Padrão feito em $count movimentos!',
      one: 'Padrão feito em 1 movimento!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'Lindo! Rode o seu cubo e admire-o de todos os lados.';

  @override
  String get solvedCelebrationBody =>
      'Muito bem! Cada face voltou a ter uma só cor.';

  @override
  String get celebrationContinue => 'Fantástico!';

  @override
  String get homePlay3d => 'Jogar em 3D';

  @override
  String get infoMore => 'Saber mais';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A desbloquear mais $count lições e padrões grátis…',
      one: 'A desbloquear mais 1 lição ou padrão grátis…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Em cima: $top · Frente: $front';
  }

  @override
  String get chunkTopTurn => 'Roda a camada de cima';

  @override
  String get chunkCubeTurn => 'Roda o cubo inteiro';

  @override
  String get chunkRightTrigger => 'Gancho direito';

  @override
  String get chunkLeftTrigger => 'Gancho esquerdo';

  @override
  String get chunkDownTrigger => 'Torce-cantos';

  @override
  String get chunkTuckIn => 'Encaixar a peça';

  @override
  String get chunkHalfTurn => 'Rotação dupla';

  @override
  String get chunkYellowCross => 'Faz-cruz';

  @override
  String get chunkSune => 'Volta do peixe';

  @override
  String get chunkEdgeSwap => 'Troca-arestas';

  @override
  String get chunkCornerCycle => 'Carrossel de cantos';

  @override
  String get chunkEdgeRight => 'Deslizar à direita';

  @override
  String get chunkEdgeLeft => 'Deslizar à esquerda';

  @override
  String get chunkTPerm => 'Interruptor T';

  @override
  String get chunkUPerm => 'Carrossel de arestas';

  @override
  String get chunkYPerm => 'Salto na diagonal';

  @override
  String get chunkCenterCycle => 'Dança dos centros';

  @override
  String get chunkCenterBar => 'Desliza a barra';

  @override
  String get chunkEdgePair => 'Fecho das arestas';

  @override
  String get chunkEdgeLast => 'Fecho final';

  @override
  String get chunkParity => 'Correção de aresta virada';

  @override
  String get chunkPllParity => 'Correção da troca de arestas';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index de $count';
  }

  @override
  String get capCubeTurn =>
      'Roda o cubo inteiro como a seta indica: as camadas ficam como estão.';

  @override
  String get capTopTurn =>
      'Roda só a camada de cima para preparar o próximo movimento.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Roda só a camada de cima até a aresta $piece ficar mesmo por cima do centro $center.';
  }

  @override
  String capCrossDrop(String center) {
    return 'Roda o lado $center duas vezes: a aresta desce junto ao centro branco.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Sítio errado! Roda esse lado duas vezes para levar a aresta $piece para cima.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Leva a aresta $piece para cima: lado para cima, roda o topo, lado para baixo.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'A aresta $piece está ao contrário. Roda a frente uma vez para a tirar.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Rode só o topo até a aresta $piece ficar em cima à direita, com o autocolante branco virado para a direita.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Baixe o lado direito: a aresta passa para junto do centro $center.';
  }

  @override
  String get capCrossSideIn =>
      'Rode a frente uma vez: a aresta entra, com o branco virado para baixo.';

  @override
  String get capCrossSideRestore =>
      'Suba outra vez o lado direito para as peças já colocadas voltarem ao lugar.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Roda só a camada de cima até o canto $piece ficar por cima do seu lugar, entre $a e $b.';
  }

  @override
  String get capCornerTuck =>
      'Encaixa: lado direito para cima, topo para o lado, lado direito para baixo. O branco fica em baixo.';

  @override
  String get capCornerRepeat =>
      'O mesmo gatilho outra vez: cada um roda um pouco o canto. Mantém o lugar à frente à direita.';

  @override
  String capCornerPop(String piece) {
    return 'O canto $piece está preso no seu lugar. Este primeiro gatilho tira-o para cima.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Último gatilho: o canto $piece entra com o branco para baixo!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Roda só a camada de cima até a cor da frente da aresta $piece combinar com o centro $center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Parte 1: afasta a aresta $piece e leva o canto do lugar para cima.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Parte 2: traz o canto de volta e a aresta entra no lugar $a-$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'A aresta $piece está presa no seu lugar. Mete lá qualquer aresta de cima para a empurrar para fora.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Agora a aresta $piece está em cima: alinha-a e encaixa-a como antes.';
  }

  @override
  String get capYellowAimL =>
      'Roda só a camada de cima para o L amarelo apontar para trás à esquerda.';

  @override
  String get capYellowAimLine =>
      'Roda só a camada de cima para a linha amarela ir da esquerda para a direita.';

  @override
  String get capYellowDot =>
      'Ponto: só o centro amarelo. Uma ronda transforma-o num L.';

  @override
  String get capYellowL => 'Forma de L: esta ronda transforma-a numa linha.';

  @override
  String get capYellowLine =>
      'Linha: só mais uma ronda e a cruz amarela fica pronta!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Roda só a camada de cima até duas arestas combinarem, como a aresta $piece com $center. Duas combinam, boa!';
  }

  @override
  String get capEdgesSwap =>
      'As arestas de trás e da direita já combinam: a troca troca a da frente com a da esquerda.';

  @override
  String get capEdgesOpposite =>
      'Só arestas opostas combinam. Faz a troca uma vez daqui e depois duas vizinhas vão combinar.';

  @override
  String capCornersHome(String piece) {
    return 'O canto $piece já está no lugar. Mantém-no à frente à direita enquanto os outros três se movem.';
  }

  @override
  String get capCornersNone =>
      'Ainda nenhum canto amarelo está no lugar. Um ciclo daqui põe um no lugar.';

  @override
  String capTwist(String piece) {
    return 'Gatilho de baixo, duas vezes: o canto $piece roda um passo. Repete aos pares até o amarelo ficar em cima.';
  }

  @override
  String get capTwistKeepGoing =>
      'Continua! Em baixo parece desarrumado; arruma-se sozinho com o último canto.';

  @override
  String get capTwistDone => 'O amarelo está em cima: este canto está pronto!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'A aresta $piece está em baixo, mas no sítio errado. Leva-a para cima, alinha-a sobre o centro $center e desce-a.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'A aresta $piece está em cima, mas o branco está virado de lado. Leve-a para cima à direita e depois direita para baixo, frente, direita para cima: entra junto ao centro $center.';
  }

  @override
  String get stepCrossWrongSlot => 'Aresta no sítio errado';

  @override
  String get stepCrossFlipped => 'Aresta virada no lugar';

  @override
  String get stepCrossTopSide => 'Branco virado de lado';

  @override
  String get stepCrossTopSideBody =>
      'Uma aresta branca em cima com o autocolante branco virado de lado ficaria virada com uma rotação dupla. Em vez disso, ponha à frente o centro da sua outra cor e rode o topo até a aresta ficar em cima à direita, com o branco virado para a direita. Depois baixe o lado direito, rode a frente uma vez e volte a subir o lado direito.';

  @override
  String get stepCornersFacing => 'Branco virado para ti';

  @override
  String get stepCornersStuck => 'Canto preso em baixo';

  @override
  String get stepMiddleStuck => 'Aresta presa no lugar';

  @override
  String get stepYellowLine => 'Caso: linha';

  @override
  String get stepYellowL => 'Caso: forma de L';

  @override
  String get stepYellowDot => 'Caso: ponto';

  @override
  String get stepEdgesAdjacent => 'Duas vizinhas combinam';

  @override
  String get stepEdgesOpposite => 'Arestas opostas combinam';

  @override
  String get stepCornersTwice => 'Ciclo duas vezes';

  @override
  String get stepCornersNoneHome => 'Nenhum canto no lugar';

  @override
  String get stepTwistMore => 'Um canto que precisa de quatro';

  @override
  String get stepTwoSuneTwice => 'Um canto em cima, espelhado';

  @override
  String get lessonChallengeTitle => 'Desafio no cubo real';

  @override
  String lessonChallenge(String stage) {
    return 'Baralha o teu cubo e resolve-o até «$stage» 5 vezes antes da próxima lição!';
  }

  @override
  String get lessonChallengeIntro =>
      'Pega no teu cubo e experimenta cada movimento desta lição 5 vezes, até as tuas mãos os saberem de cor.';

  @override
  String get lessonChallengeScan => 'Digitalizar o meu cubo';

  @override
  String get lessonChallengeOnScreen => 'Cubo baralhado no ecrã';

  @override
  String get lessonShowWord => 'Mostrar as palavras novas';

  @override
  String get introAlgorithmsHeading => 'Algoritmos desta lição';

  @override
  String get lessonReplay => 'Repetir lição';

  @override
  String get cubeSecretsTitle => 'Segredos do cubo';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count descobertos',
      one: '1 descoberto',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Cada vídeo que vê até ao fim no CubeMentor revela um novo segredo do cubo. Quantos vai descobrir?';

  @override
  String get cubeSecretsCompare =>
      'Compare com os seus amigos: talvez já tenham descoberto mais segredos do que você e possa espreitar os deles!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Segredo #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Próximo segredo: #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'Há um segredo novo escondido aqui, à espera de ser revelado.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Veja um vídeo para revelar o segredo #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Segredo desbloqueado! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Fantástico! Graças a ter visto o vídeo, acabou de desbloquear um novo segredo do cubo!';

  @override
  String get cubeSecretsAwesome => 'Fantástico!';

  @override
  String get cubeSecretsNoVideo =>
      'De momento não há nenhum vídeo disponível. Tente novamente daqui a pouco!';

  @override
  String get cubeSecretsAllFound =>
      'Por agora já descobriu todos os segredos. Continue a rodar!';

  @override
  String get cubeSecret1 =>
      'Um cubo 3×3 pode ser baralhado de 43 252 003 274 489 856 000 maneiras diferentes. Ver uma por segundo demoraria cerca de 1,4 biliões de anos: umas 100 vezes a idade do universo!';

  @override
  String get cubeSecret2 =>
      'Qualquer 3×3 baralhado pode ser resolvido em 20 movimentos ou menos. Prová-lo, em 2010, exigiu computadores cedidos pela Google e cerca de 35 anos de tempo de cálculo!';

  @override
  String get cubeSecret3 =>
      'Em 2024, um robô construído por engenheiros da Mitsubishi Electric resolveu um cubo em 0,305 segundos: mais ou menos o tempo de um piscar de olhos!';

  @override
  String get cubeSecret4 =>
      'Ernő Rubik, o inventor do cubo, precisou de mais de um mês para resolver o seu próprio quebra-cabeças pela primeira vez.';

  @override
  String get cubeSecret5 =>
      'Repita qualquer sequência de movimentos vezes sem conta e o cubo volta sempre a ficar resolvido. A sequência mais longa precisa, no máximo, de 1260 repetições!';

  @override
  String get cubeSecret6 =>
      'Os melhores a resolver de olhos vendados memorizam mais de 60 cubos baralhados, põem a venda e resolvem-nos todos em menos de uma hora.';

  @override
  String get cubeSecret7 =>
      'Desmonte um cubo e volte a encaixar as peças ao acaso: só 1 vez em 12 é que ainda será possível resolvê-lo.';

  @override
  String get cubeSecret8 =>
      'Só cerca de 490 milhões de posições precisam mesmo dos 20 movimentos. Num total de 43 triliões, é mais ou menos 1 em cada 90 mil milhões!';

  @override
  String get cubeSecret9 =>
      'Em 2019, uma mão robótica treinada pela OpenAI aprendeu a resolver um cubo só com uma mão, mesmo com uma luva de borracha ou a ser empurrada por uma girafa de brincar!';

  @override
  String get cubeSecret10 =>
      'Em 1981, Patrick Bossert, de 12 anos, escreveu um livro sobre como resolver o cubo, que vendeu mais de um milhão de exemplares!';

  @override
  String get cubeSecret11 =>
      'Faça R U R\' U\' seis vezes seguidas e o cubo volta exatamente ao ponto de partida. Experimente já!';

  @override
  String get cubeSecret12 =>
      'Em 2019, uma IA chamada DeepCubeA aprendeu sozinha a resolver o cubo, sem nenhuma dica humana, e encontrava muitas vezes a solução mais curta possível.';

  @override
  String get cubeSecret13 =>
      'Em 2023, Max Park resolveu um 3×3 em 3,13 segundos numa competição oficial. Os melhores do mundo já só precisam de cerca de 3 segundos!';

  @override
  String get cubeSecret14 =>
      'No «superflip», todas as arestas estão viradas e tudo o resto parece resolvido. Em 1995, foi a primeira posição que se provou precisar dos 20 movimentos.';

  @override
  String get cubeSecret15 =>
      'Em 2015, Lucas Etter, de 14 anos, foi a primeira pessoa a resolver um cubo em menos de 5 segundos em competição: 4,90!';

  @override
  String get cubeSecret16 =>
      'O Masterpiece Cube, feito em 1995 com ouro verdadeiro e 185 quilates de pedras preciosas, foi avaliado em 1,5 milhões de dólares.';

  @override
  String get cubeSecret17 =>
      'Em 1981, os matemáticos só conseguiam provar que qualquer cubo se resolvia em 52 movimentos. Foram precisos quase mais 30 anos para baixar esse número para 20.';

  @override
  String get cubeSecret18 =>
      'Em 2014, o CubeStormer 3, um robô feito com peças LEGO e um smartphone, resolveu um cubo em 3,253 segundos.';

  @override
  String get cubeSecret19 =>
      'Em 2017, o criador de quebra-cabeças francês Grégoire Pfennig construiu um cubo 33×33×33 que funciona, com mais de 6000 peças!';

  @override
  String get cubeSecret20 =>
      'Ernő Rubik construiu o primeiro cubo em 1974, em madeira, para ajudar os seus alunos de design a perceber como os objetos se movem em 3D.';

  @override
  String get cubeSecret21 =>
      'O primeiro Campeonato do Mundo, em Budapeste, em 1982, foi ganho com um tempo de 22,95 segundos. Hoje, milhares de crianças fazem melhor.';

  @override
  String get cubeSecret22 =>
      'Já houve quem resolvesse cubos debaixo de água sem vir respirar, e o Guinness World Records regista quem resolve mais.';

  @override
  String get cubeSecret23 =>
      'O chinês Que Jianyu bateu um recorde do Guinness ao resolver três cubos enquanto fazia malabarismo com eles!';

  @override
  String get cubeSecret24 =>
      'Tony Fisher construiu um 3×3 gigante com mais de 1,5 metros de lado, e roda mesmo!';

  @override
  String get cubeSecret25 =>
      'Resolver com os pés foi uma prova oficial até 2019, e os melhores acabavam em menos de 20 segundos!';

  @override
  String get cubeSecret26 =>
      'Se alguém torcer um só canto no lugar, o cubo nunca mais pode ser resolvido, por muitos movimentos que tente.';

  @override
  String get cubeSecret27 =>
      'Num 3×3, nunca é possível trocar só duas peças e deixar tudo o resto igual: as trocas vêm sempre aos pares.';

  @override
  String get cubeSecret28 =>
      'No filme «Em Busca da Felicidade» (2006), a personagem de Will Smith impressiona o futuro chefe ao resolver um cubo durante uma viagem de táxi.';

  @override
  String get cubeSecret29 =>
      'No filme da Pixar WALL-E (2008), o pequeno robô mostra um cubo à EVA, e ela resolve-o num instante.';

  @override
  String get cubeSecret30 =>
      'Em 2014, a Google festejou os 40 anos do cubo com um Doodle que se podia mesmo rodar e jogar.';

  @override
  String get cubeSecret31 =>
      'Jessica Fridrich, que tornou famoso o método de velocidade mais popular, é professora universitária e estuda mensagens escondidas em imagens digitais.';

  @override
  String get cubeSecret32 =>
      'Em 1976, Terutoshi Ishige patenteou no Japão um cubo quase idêntico, inventado totalmente por si.';

  @override
  String get cubeSecret33 =>
      'Já em 1972, antes de o 3×3 existir, Larry Nichols patenteou um quebra-cabeças 2×2 cujas peças se mantinham juntas com ímanes.';

  @override
  String get cubeSecret34 =>
      'Na prova de menos movimentos, os participantes têm uma hora, papel e caneta para encontrar a solução mais curta que conseguirem. O recorde é de apenas 16 movimentos!';

  @override
  String get cubeSecret35 =>
      'A maioria dos cubos baralhados ao acaso tem uma solução mais curta de exatamente 18 movimentos.';

  @override
  String get cubeSecret36 =>
      'Se contar só quartos de volta, em que meia volta vale dois movimentos, qualquer cubo se resolve em 26 movimentos. Foi provado em 2014.';

  @override
  String get cubeSecret37 =>
      'Um cubo 4×4 tem cerca de 7,4 × 10^45 posições: um número com 46 algarismos!';

  @override
  String get cubeSecret38 =>
      'O 7×7, o maior cubo das competições oficiais, tem tantas posições que o número tem 161 algarismos.';

  @override
  String get cubeSecret39 =>
      'Em 2013, Mats Valk foi a primeira pessoa a baixar dos 6 segundos em competição, com 5,55.';

  @override
  String get cubeSecret40 =>
      'Em 2018, Yusheng Du resolveu um cubo em 3,47 segundos, e esse recorde mundial durou quase cinco anos.';

  @override
  String get cubeSecret41 =>
      'O recorde mundial do 2×2 já desceu abaixo de meio segundo. Se piscar os olhos, perde o momento!';

  @override
  String get cubeSecret42 =>
      'Os melhores de olhos vendados memorizam e resolvem um 3×3 em menos de 15 segundos no total, já com a memorização!';

  @override
  String get cubeSecret43 =>
      'Quem resolve de olhos vendados transforma as peças em letras e as letras em palavras e histórias divertidas, para se lembrar de tudo.';

  @override
  String get cubeSecret44 =>
      'Em 2016, o robô Sub1 Reloaded foi a primeira máquina a resolver um cubo em menos de um segundo: 0,637!';

  @override
  String get cubeSecret45 =>
      'Em 2018, dois estudantes do MIT construíram um robô que resolveu um cubo em 0,38 segundos.';

  @override
  String get cubeSecret46 =>
      'Oskar van Deventer criou em 2011 um cubo 17×17×17 que funciona, impresso peça a peça numa impressora 3D.';

  @override
  String get cubeSecret47 =>
      'Quando a imagem dos centros também conta, um 3×3 tem 2048 vezes mais posições do que um normal.';

  @override
  String get cubeSecret48 =>
      'O Megaminx tem 12 faces e cerca de 10^68 posições: um número com 69 algarismos.';

  @override
  String get cubeSecret49 =>
      'Um cubo 2×2 tem 3 674 160 posições, e todas podem ser resolvidas em 11 movimentos ou menos.';

  @override
  String get cubeSecret50 =>
      'Os matemáticos usam o cubo para ensinar «teoria de grupos», uma parte da matemática sobre movimentos que se podem combinar e desfazer.';

  @override
  String get cubeSecret51 =>
      'A partir de um cubo resolvido há 18 movimentos diferentes, e ao fim de apenas dois já há 243 posições diferentes.';

  @override
  String get cubeSecret52 =>
      'Virar uma só aresta no lugar também torna um 3×3 impossível de resolver, até a virar de volta.';

  @override
  String get cubeSecret53 =>
      'Um 4×4 não tem centros fixos. É por isso que os cubos grandes têm «paridade»: casos estranhos que nunca acontecem num 3×3.';

  @override
  String get cubeSecret54 =>
      'Num 3×3, os centros nunca trocam de lugar entre si. É por isso que o branco está sempre oposto ao amarelo num cubo padrão.';

  @override
  String get cubeSecret55 =>
      'O documentário da Netflix «The Speed Cubers» (2020) conta a história da amizade entre os campeões Feliks Zemdegs e Max Park.';

  @override
  String get cubeSecret56 =>
      'O australiano Feliks Zemdegs bateu recordes mundiais de 3×3 vezes sem conta ao longo da década de 2010.';

  @override
  String get cubeSecret57 =>
      'O cubo foi posto à venda pela primeira vez na Hungria, em 1977, com o nome «Cubo Mágico».';

  @override
  String get cubeSecret58 =>
      'O cubo chegou às lojas de todo o mundo em 1980 e, desde então, venderam-se centenas de milhões: é um dos brinquedos mais vendidos de sempre.';

  @override
  String get cubeSecret59 =>
      'Em 1983, o cubo foi até a estrela dos seus próprios desenhos animados de sábado de manhã, como um cubo mágico com cara.';

  @override
  String get cubeSecret60 =>
      'O cubo faz parte da coleção de design do Museu de Arte Moderna de Nova Iorque.';

  @override
  String get cubeSecret61 =>
      'A World Cube Association, que organiza as competições oficiais, foi fundada em 2004. Desde então, já competiram centenas de milhares de pessoas.';

  @override
  String get cubeSecret62 =>
      'Realizam-se competições oficiais de cubos em mais de 100 países.';

  @override
  String get cubeSecret63 =>
      'Os mais rápidos fazem mais de 10 rotações por segundo durante uma resolução.';

  @override
  String get cubeSecret64 =>
      'Os melhores conseguem resolver um 3×3 só com uma mão em menos de 7 segundos.';

  @override
  String get cubeSecret65 =>
      'Os métodos de velocidade mais conhecidos têm o nome dos seus inventores: Roux, de Gilles Roux, e ZZ, de Zbigniew Zborowski.';

  @override
  String get cubeSecret66 =>
      'O método de velocidade CFOP tem 78 algoritmos só para a última camada: 57 de OLL e 21 de PLL.';

  @override
  String get cubeSecret67 =>
      'Um método para principiantes precisa de cerca de 100 movimentos. Os speedcubers que usam CFOP fazem em média apenas 55 a 60.';

  @override
  String get cubeSecret68 =>
      'Jessica Fridrich partilhou o seu método de velocidade na Internet em 1997, e continua a ser o mais popular até hoje.';

  @override
  String get cubeSecret69 =>
      'O algoritmo de duas fases de Herbert Kociemba, de 1992, encontra uma solução de cerca de 20 movimentos para qualquer cubo numa fração de segundo.';

  @override
  String get cubeSecret70 =>
      'As letras usadas para os movimentos, como R, U e F, vêm do matemático David Singmaster, por volta de 1980.';

  @override
  String get cubeSecret71 =>
      'O padrão de xadrez faz-se com apenas três movimentos: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Os speedcubers dão nomes engraçados aos seus algoritmos favoritos, como Sune, Niklas e T-perm.';

  @override
  String get cubeSecret73 =>
      'Em competição, tem 15 segundos para observar o cubo antes de o cronómetro arrancar, mas não o pode rodar.';

  @override
  String get cubeSecret74 =>
      'O cronómetro de competição arranca quando levanta as mãos dos sensores e para quando volta a pousar as duas.';

  @override
  String get cubeSecret75 =>
      'Numa «média de 5», o melhor e o pior tempo são retirados e faz-se a média dos três do meio.';

  @override
  String get cubeSecret76 =>
      'A maioria dos cubos de velocidade tem ímanes no interior desde cerca de 2016. Ajudam as camadas a encaixar no sítio certo.';

  @override
  String get cubeSecret77 =>
      'Por baixo da tampa de cada centro de um cubo de velocidade há um parafuso e uma mola, para o poder apertar ou aliviar.';

  @override
  String get cubeSecret78 =>
      'Os speedcubers põem um lubrificante especial de silicone nos cubos para rodarem mais depressa e com mais suavidade.';

  @override
  String get cubeSecret79 =>
      'Os cubos inteligentes com Bluetooth enviam cada rotação que faz para uma app no telemóvel.';

  @override
  String get cubeSecret80 =>
      'Os mais rápidos quase nunca rodam o cubo inteiro. Em vez disso, empurram as camadas com toques rápidos dos dedos, os «finger tricks».';

  @override
  String get cubeSecret81 =>
      'O Square-1 muda de forma à medida que o roda, por isso, para o resolver, é preciso primeiro voltar a fazer dele um cubo.';

  @override
  String get cubeSecret82 =>
      'O Clock é uma prova oficial sem nenhuma face que rode: giram-se rodinhas e carrega-se em pinos.';

  @override
  String get cubeSecret83 =>
      'O Pyraminx é um quebra-cabeças em forma de pirâmide com 933 120 posições, sem contar as pontas, que são fáceis.';

  @override
  String get cubeSecret84 =>
      'O Mirror Blocks é um 3×3 com todas as faces da mesma cor. Resolve-se pela forma e pelo tamanho das peças.';

  @override
  String get cubeSecret85 =>
      'O Void Cube é um 3×3 sem nenhum centro: dá para ver através do buraco em cada face.';

  @override
  String get cubeSecret86 =>
      'Num Gear Cube, rodar uma face faz girar pequenas engrenagens por todo o quebra-cabeças.';

  @override
  String get cubeSecret87 =>
      'O Floppy Cube é um 3×3 achatado numa só camada, por isso é um ótimo primeiro quebra-cabeças giratório.';

  @override
  String get cubeSecret88 =>
      'No Japão, muitos cubos usam outro esquema de cores, com o branco oposto ao azul em vez do amarelo.';

  @override
  String get cubeSecret89 =>
      'Há artistas que fazem retratos gigantes com centenas de cubos, rodando cada um para a sua face formar alguns píxeis da imagem.';

  @override
  String get cubeSecret90 =>
      'Muitos recordes mundiais de cubos foram batidos por adolescentes.';

  @override
  String get cubeSecret91 =>
      'O 2×2 não tem nenhum centro, por isso qualquer canto pode servir como o que fica parado.';

  @override
  String get cubeSecret92 =>
      'Um 3×3 tem 26 peças visíveis: 8 cantos, 12 arestas e 6 centros.';

  @override
  String get cubeSecret93 =>
      'Os cantos têm 3 autocolantes, as arestas têm 2 e os centros só 1: ao todo, 54 autocolantes num 3×3.';

  @override
  String get cubeSecret94 =>
      'O cubo original da Hungria chamava-se «Bűvös kocka», que em húngaro significa «Cubo Mágico».';

  @override
  String get cubeSecret95 =>
      'Em 2020, Ernő Rubik escreveu um livro chamado «Cubed» sobre a história da sua invenção.';

  @override
  String get cubeSecret96 =>
      'O Pyraminx, o Megaminx, o Square-1 e o Clock são provas oficiais de competição, ao lado dos cubos do 2×2 ao 7×7.';

  @override
  String get cubeSecret97 =>
      'Nas competições oficiais, todos os baralhamentos são feitos por computador, para que ninguém possa treinar antes com o mesmo cubo.';

  @override
  String get cubeSecret98 =>
      'Um 3×3 tem 6 cores, e cada cor tem o seu próprio lado oposto, que nunca muda.';

  @override
  String get cubeSecret99 =>
      'Os speedcubers chamam «PB» ao seu melhor tempo de sempre, da expressão inglesa para «recorde pessoal».';

  @override
  String get cubeSecret100 =>
      'Pode resolver um cubo a partir do lado que quiser: as cores dos centros dizem-lhe sempre onde pertence cada peça.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count de $total';
  }

  @override
  String get coachMessyBottom =>
      'A base parece baralhada: continua, arruma-se sozinha!';

  @override
  String get coachYellowDone => 'Face amarela feita!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Resolução real $number de $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Marca uma estrela após cada resolução real: $count/$total';
  }

  @override
  String get challengeAllDone => 'As 5 feitas! És um cubista a sério!';

  @override
  String get holdFlipYellowTitle => 'Vira o amarelo para cima';

  @override
  String get holdFlipYellowBody =>
      'Roda o cubo inteiro para o centro amarelo ficar em cima e o branco em baixo. Mantém-no assim durante toda a resolução, tal como na Academia.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Segredos descobertos';

  @override
  String get stepTwoFlip => 'Vira o cubo';

  @override
  String get stepTwoFlipBody =>
      'O teu lado branco está feito! Vira o cubo: branco em baixo, amarelo em cima. Agora conta os cantos com o amarelo para cima: nenhum, um ou dois. A seguir vem um movimento divertido que os põe todos amarelos.';

  @override
  String get stepCornersRight => 'Branco virado para a direita';

  @override
  String get stepMiddleWrongSlot => 'Aresta no lugar errado';

  @override
  String get stepMiddleWrongSlotBody =>
      'Uma aresta sem amarelo pode estar no lugar de outra. Meta lá qualquer aresta de cima para a empurrar para cima; depois alinhe-a e encaixe-a onde pertence.';

  @override
  String get stepTwistThree => 'Três cantos rodados';

  @override
  String get stepTwistAll => 'Os quatro rodados';

  @override
  String get stepF2lWhiteUp => 'Branco virado para cima';

  @override
  String get stepF2lWhiteUpBody =>
      'Um canto com o branco virado para cima ainda não pode entrar. Levante o lugar, rode o topo duas vezes e volte a baixar: agora o branco fica de lado e o canto e a aresta formam um par. Depois encaixe o par.';

  @override
  String get stepF2lSplit => 'Canto e aresta separados';

  @override
  String get stepF2lSplitBody =>
      'Se o canto e a sua aresta estão separados em cima, junte-os antes de os encaixar. Use o lugar vazio: levante-o, rode o topo para aproximar as duas peças e volte a baixar. Quando estiverem lado a lado como par, encaixe-os.';

  @override
  String get stepF2lStuck => 'Peça presa num lugar';

  @override
  String get stepF2lStuckBody =>
      'Um canto ou aresta preso num lugar, ou junto à peça errada, tem de sair primeiro. Leve-o para cima com um encaixe curto; depois forme o par e encaixe-o como qualquer outro.';

  @override
  String get stepOllNoneUp => 'Nenhum canto amarelo em cima';

  @override
  String get stepOllNoneUpBody =>
      'Nenhum canto mostra amarelo em cima? Rode o topo até o canto da frente à esquerda ter o amarelo virado para a esquerda e faça o Sune. Conte outra vez e prepare o próximo Sune: um único canto com amarelo em cima vai para a frente à esquerda.';

  @override
  String get stepOllTwoUp => 'Dois cantos amarelos em cima';

  @override
  String get stepOllTwoUpBody =>
      'Dois cantos mostram amarelo em cima? Rode o topo até o canto da frente à esquerda ter o amarelo virado para si e faça o Sune. Conte outra vez e repita; três Sunes no máximo.';

  @override
  String get stepPllDiagonal => 'Sem faróis';

  @override
  String get stepPllDiagonalBody =>
      'Sem faróis em lado nenhum, dois cantos em diagonal têm de trocar: faça a Y-perm de qualquer lado. Depois veja as arestas: se ainda não estiverem, acabe-as com a U-perm.';

  @override
  String get stepPllUTwice => 'Arestas ao contrário';

  @override
  String get stepPllNoEdge => 'Nenhuma aresta coincide';

  @override
  String get stepBigCenterBar => 'Construa um centro';

  @override
  String get stepBigCenterBarBody =>
      'Junte duas peças de centro iguais numa barra, meta-a na sua face com uma camada interior, rode o topo e desfaça a camada. Faça um centro, depois o oposto e a seguir os quatro à volta.';

  @override
  String get stepLastTwoCenters => 'Os dois últimos centros';

  @override
  String get stepLastTwoCentersBody =>
      'Quando só faltam dois centros, troque barras inteiras entre eles: suba uma barra com uma camada interior, rode o topo meia volta e volte a descê-la. Os outros quatro centros ficam acabados.';

  @override
  String get stepEdgeFlipped => 'Asa virada';

  @override
  String get stepEdgeFlippedBody =>
      'Às vezes a asa que combina está virada: as cores ficam do lado errado e as duas não se juntam. Primeiro vire essa aresta no lugar com o Virador de asas e depois junte como sempre: camada, troca, camada de volta.';

  @override
  String get stepParityCorners => 'Dois cantos trocados';

  @override
  String get stepParityCornersBody =>
      'Só dois cantos de cima parecem trocados e mais nada? Também é paridade de PLL. Ponha-os à frente, faça a correção da troca de arestas, rode o topo para passarem para a direita e acabe com a T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'A aresta $piece está no lugar errado da camada do meio. Meta lá qualquer aresta de cima para a empurrar para fora; depois alinhe-a e encaixe-a entre $a e $b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Nenhum canto amarelo está virado para cima. Rode o topo para o canto da frente à esquerda mostrar o amarelo à esquerda, com o $front virado para si, e faça o Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Dois cantos amarelos estão virados para cima. Rode o topo para o canto da frente à esquerda mostrar o amarelo para si, com o $front virado para si, e faça o Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'As três arestas rodaram ao contrário. Mantenha o lado acabado atrás e faça a U-perm mais uma vez.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'A asa $piece está virada e ainda não pode emparelhar. Vire a aresta no lugar com o Virador de asas e depois junte: camada, troca, camada de volta.';
  }

  @override
  String get cueParityCorners =>
      'Paridade de PLL disfarçada: só dois cantos parecem trocados. Mantenha-os à frente, faça a correção da troca de arestas e acabe com uma volta do topo e a T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'A aresta $piece está no lugar errado. Meta lá qualquer aresta de cima para a empurrar para fora.';
  }

  @override
  String get chunkEdgeFlip => 'Virador de asas';

  @override
  String get holdPillHint =>
      'Toque para voltar a rodar o cubo 3D para esta vista';

  @override
  String get algorithmPractice => 'Praticar algoritmo';

  @override
  String get algorithmPracticeAgain => 'Praticar outra vez';

  @override
  String lessonExampleDone(int index) {
    return 'Exemplo $index concluído — bom trabalho!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Prática $index concluída — arrasaste!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Tira o canto da frente à direita e volta a pô-lo: o padrão de quatro movimentos em que assenta a maioria dos algoritmos.';

  @override
  String get algoPurposeRightTrigger =>
      'Desce o canto que está por cima do espaço da frente à direita para a camada de baixo; repita até ficar resolvido.';

  @override
  String get algoPurposeLeftTrigger =>
      'Desce o canto que está por cima do espaço da frente à esquerda para a camada de baixo; repita até ficar resolvido.';

  @override
  String get algoPurposeDownTrigger =>
      'Roda no lugar o canto de cima da frente à direita; repita até o amarelo ficar virado para cima.';

  @override
  String get algoPurposeEdgeRight =>
      'Insere a aresta de cima da frente no espaço direito da camada do meio.';

  @override
  String get algoPurposeEdgeLeft =>
      'Insere a aresta de cima da frente no espaço esquerdo da camada do meio.';

  @override
  String get algoPurposeYellowCross =>
      'Vira as arestas de cima para transformar o ponto, o L ou a linha amarela na cruz amarela.';

  @override
  String get algoPurposeSune =>
      'Roda três cantos de cima de uma só vez para completar a face amarela sem estragar as camadas de baixo.';

  @override
  String get algoPurposeEdgeSwap =>
      'Troca as arestas de cima da frente e da esquerda; o resto da cruz amarela fica no lugar.';

  @override
  String get algoPurposeCornerCycle =>
      'Move três cantos de cima em círculo enquanto o canto da frente à direita fica parado.';

  @override
  String get algoPurposeTPerm =>
      'Troca dois cantos de cima lado a lado (e duas arestas de cima) sem desfazer as camadas de baixo.';

  @override
  String get algoPurposeTPermTwo =>
      'Troca dois cantos de cima lado a lado sem desfazer a camada de baixo.';

  @override
  String get algoPurposeYPerm =>
      'Troca dois cantos de cima opostos na diagonal (e duas arestas de cima) sem desfazer as camadas de baixo.';

  @override
  String get algoPurposeYPermTwo =>
      'Troca dois cantos de cima opostos na diagonal sem desfazer a camada de baixo.';

  @override
  String get algoPurposeUPerm =>
      'Roda três arestas de cima em círculo enquanto os quatro cantos ficam no lugar.';

  @override
  String get algoPurposeCenterBar =>
      'Desliza uma barra de centros de cima para o centro da frente e depois volta a pôr a camada no lugar.';

  @override
  String get algoPurposeCenterCycle =>
      'Roda três peças de centro para encaixar a que falta sem estragar os centros já feitos.';

  @override
  String get algoPurposeEdgePair =>
      'Junta duas peças de aresta iguais numa só aresta e guarda-a, mantendo os centros intactos.';

  @override
  String get algoPurposeEdgeLast =>
      'Emparelha as duas últimas arestas ao mesmo tempo enquanto os centros continuam resolvidos.';

  @override
  String get algoPurposeEdgeFlip =>
      'Vira no lugar a aresta da frente à direita para que as suas peças possam emparelhar.';

  @override
  String get algoPurposeOllParity =>
      'Vira uma única aresta de cima, um caso que nunca acontece num 3×3 (paridade OLL).';

  @override
  String get algoPurposeFiveParity =>
      'Corrige a última aresta do 5×5 que não emparelha trocando as suas duas peças exteriores.';

  @override
  String get algoPurposePllParity =>
      'Troca as arestas de cima da frente e de trás, uma troca impossível num 3×3 (paridade PLL).';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Escaneie, resolva e domine qualquer cubo, do 2×2 ao 6×6.';

  @override
  String get chooseCubeSize => 'Escolha seu cubo';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Iniciante';

  @override
  String get cubeLevel3 => 'Clássico';

  @override
  String get cubeLevel4 => 'Avançado';

  @override
  String get cubeLevel5 => 'Especialista';

  @override
  String get cubeLevel6 => 'Mestre';

  @override
  String get carouselPrevious => 'Cubo anterior';

  @override
  String get carouselNext => 'Próximo cubo';

  @override
  String get chooseMode => 'O que você quer fazer?';

  @override
  String get modePlayground => 'Área 3D';

  @override
  String get modePlaygroundDesc =>
      'Gire camadas, embaralhe e repita movimentos em 3D.';

  @override
  String get modeScanSolve => 'Escanear e resolver';

  @override
  String get modeScanSolveDesc =>
      'Escaneie seu cubo com a câmera e receba uma solução.';

  @override
  String get modeAcademy => 'Academia';

  @override
  String get modeAcademyDesc => 'Aprenda passo a passo com aulas interativas.';

  @override
  String get language => 'Idioma';

  @override
  String get languageSearch => 'Buscar idioma';

  @override
  String get languageNoResults => 'Nenhum idioma corresponde à sua busca.';

  @override
  String playgroundTitle(int size) {
    return 'Área 3D $size×$size';
  }

  @override
  String get scramble => 'Embaralhar';

  @override
  String get reset => 'Reiniciar';

  @override
  String get undo => 'Desfazer';

  @override
  String get speed => 'Velocidade';

  @override
  String get xray => 'Raio X: ver através do cubo';

  @override
  String get prime => 'Anti-horário';

  @override
  String get wide => 'Dupla';

  @override
  String layer(int index) {
    return 'Camada $index';
  }

  @override
  String get cubeRotations => 'Rotações';

  @override
  String get play => 'Reproduzir';

  @override
  String get pause => 'Pausar';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimentos',
      one: '1 movimento',
      zero: 'Nenhum movimento',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Resolvido';

  @override
  String get scrambled => 'Embaralhado';

  @override
  String get orbitHint =>
      'Arraste uma fileira para girá-la · Arraste o fundo para girar a visão';

  @override
  String get notationPad => 'Botões de movimentos';

  @override
  String get solve => 'Resolver';

  @override
  String get solving => 'Resolvendo…';

  @override
  String get solveFast => 'Solução rápida';

  @override
  String get solveLearn => 'Aprender passo a passo';

  @override
  String get solveModeGuided => 'Guiado (3 camadas)';

  @override
  String get solveModeFast => 'Rápido (ótimo)';

  @override
  String solveUnavailable(int size) {
    return 'O resolvedor de $size×$size chega em uma atualização futura.';
  }

  @override
  String get solveAlreadySolved => 'O cubo já está resolvido.';

  @override
  String solveFailed(String reason) {
    return 'Este cubo não pode ser resolvido ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'O motor de resolução não está disponível neste aparelho.';

  @override
  String get solveComplete => 'Resolvido! Mandou bem.';

  @override
  String solveSummary(int count) {
    return '$count movimentos';
  }

  @override
  String get nextMove => 'Próximo movimento';

  @override
  String get previousMove => 'Movimento anterior';

  @override
  String get halfTurnHalfway =>
      'Boa, já está na metade! Gire mais uma vez no mesmo sentido para fazer a meia-volta (180°).';

  @override
  String get wideTurnInner =>
      'Ótimo! Agora deslize a camada interna vizinha para completar o giro duplo.';

  @override
  String get wideTurnOuter =>
      'Ótimo! Agora deslize a camada externa vizinha para completar o giro duplo.';

  @override
  String get wideTurnMore =>
      'Ótimo! Continue deslizando as camadas, uma de cada vez, seguindo a seta, para completar o giro duplo.';

  @override
  String get guideSwipeHint =>
      'Deslize a camada indicada pela seta na direção dela ou toque em Próximo.';

  @override
  String get guideRotateHint =>
      'Gire o cubo inteiro como a seta mostra: toque em Próximo.';

  @override
  String get guideWrongMove =>
      'Não é esse movimento, sem problema! Siga a seta destacada.';

  @override
  String get guideExit => 'Sair do guia';

  @override
  String get colorWhite => 'branco';

  @override
  String get colorYellow => 'amarelo';

  @override
  String get colorGreen => 'verde';

  @override
  String get colorBlue => 'azul';

  @override
  String get colorRed => 'vermelho';

  @override
  String get colorOrange => 'laranja';

  @override
  String get phaseOptimal2x2 => 'Solução ótima';

  @override
  String get phaseKociemba1 => 'Fase 1 · Orientar as peças';

  @override
  String get phaseKociemba2 => 'Fase 2 · Terminar o cubo';

  @override
  String get phaseLblCross => 'Cruz branca';

  @override
  String get phaseLblCorners => 'Quinas da primeira camada';

  @override
  String get phaseLblMiddle => 'Meios da camada do meio';

  @override
  String get phaseLblYellowCross => 'Cruz amarela';

  @override
  String get phaseLblYellowEdges => 'Alinhar os meios da cruz amarela';

  @override
  String get phaseLblYellowCorners => 'Posicionar as quinas amarelas';

  @override
  String get phaseLblYellowCornersOrient => 'Orientar as quinas amarelas';

  @override
  String get crownFirst => 'Primeira camada';

  @override
  String get crownSecond => 'Segunda camada';

  @override
  String get crownThird => 'Terceira camada';

  @override
  String get crownFirstGoal => 'Face branca e primeira camada';

  @override
  String get crownSecondGoal => 'Camada do meio';

  @override
  String get crownThirdGoal => 'Face amarela e última camada';

  @override
  String get subStepGoal11 =>
      'Monte uma cruz branca em que cada meio branco também combine com o centro ao lado.';

  @override
  String get subStepGoal12 =>
      'Encaixe as 4 quinas brancas nos lugares certos para terminar a face branca e toda a primeira camada.';

  @override
  String get subStepGoal21 =>
      'Encaixe os 4 meios da camada do meio sem desmontar a primeira camada.';

  @override
  String get subStepGoal31 => 'Monte uma cruz amarela na última camada.';

  @override
  String get subStepGoal32 =>
      'Troque os meios da cruz amarela até cada um combinar com o centro do seu lado.';

  @override
  String get subStepGoal33 =>
      'Leve as 4 quinas amarelas para os lugares certos, mesmo que ainda estejam torcidas.';

  @override
  String get subStepGoal34 =>
      'Gire cada quina amarela no lugar até todos os adesivos combinarem e o cubo ficar resolvido.';

  @override
  String get explainOptimal2x2 =>
      'A solução mais curta possível, encontrada analisando todas as posições do 2×2.';

  @override
  String get explainKociemba1 =>
      'Oriente todas as peças e leve os meios da camada do meio para a camada do meio.';

  @override
  String get explainKociemba2 =>
      'Termine só com U, D e meias-voltas, que mantêm essa orientação.';

  @override
  String get explainLblOrient =>
      'Gire o cubo inteiro para que o centro branco fique para baixo.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Leve o meio $piece para baixo, ao lado do centro branco, com a cor lateral combinando.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Margarida: suba o meio $piece em volta do centro amarelo, com o branco para cima, como uma pétala.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Gire a camada de cima até a pétala $piece ficar bem em cima do centro da sua cor lateral.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Gire essa face duas vezes (180°) para descer o meio $piece até o centro branco: mais um braço da cruz branca.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'A quina $piece está presa no lugar errado. Suba-a com R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Gire a camada de cima até a quina $piece ficar sobre o seu espaço.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Repita R U R\' U\' até a quina $piece encaixar no lugar.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'O meio $piece está na camada do meio, mas errado. Tire-o para cima.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Gire a camada de cima para a cor lateral do meio $piece combinar com o centro.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Insira o meio $piece à direita: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Insira o meio $piece à esquerda: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Gire a camada de cima para posicionar a forma amarela para o próximo algoritmo.';

  @override
  String get explainLblYellowCrossAlg =>
      'Monte a cruz amarela com F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Gire a camada de cima para alinhar os meios amarelos com seus centros.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Troque meios amarelos com R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Leve as quinas amarelas para seus lugares com U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Gire a camada de cima para trazer a próxima quina amarela não resolvida para a frente à direita.';

  @override
  String get explainLblCornerTwist =>
      'Repita R\' D\' R D até o amarelo ficar para cima. A camada de baixo se arruma sozinha no final.';

  @override
  String get explainLblFinalAlign =>
      'Gire a camada de cima para terminar o cubo.';

  @override
  String scanTitle(int size) {
    return 'Escanear $size×$size';
  }

  @override
  String get scanManualInput => 'Inserir cores manualmente';

  @override
  String get scanUseCamera => 'Escanear com a câmera';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Face $current de $total';
  }

  @override
  String get faceUp => 'Face de cima';

  @override
  String get faceRight => 'Face direita';

  @override
  String get faceFront => 'Face da frente';

  @override
  String get faceDown => 'Face de baixo';

  @override
  String get faceLeft => 'Face esquerda';

  @override
  String get faceBack => 'Face de trás';

  @override
  String get scanHintFront =>
      'Segure o cubo com qualquer face virada para você. Essa é a sua frente: mantenha a mesma face em cima enquanto escaneia.';

  @override
  String get scanHintRight =>
      'A partir da frente, gire o cubo inteiro uma vez para a esquerda, para que a face direita fique virada para você.';

  @override
  String get scanHintBack =>
      'A partir da frente, gire o cubo inteiro duas vezes para a esquerda.';

  @override
  String get scanHintLeft =>
      'A partir da frente, gire o cubo inteiro uma vez para a direita.';

  @override
  String get scanHintUp =>
      'A partir da frente, incline o topo na sua direção para que ele fique virado para a câmera.';

  @override
  String get scanHintDown =>
      'A partir da frente, incline a base na sua direção para que ela fique virada para a câmera.';

  @override
  String get scanAlignHint => 'Mostre uma face inteira: a captura é automática';

  @override
  String get scanCapture => 'Capturar face';

  @override
  String get scanGlareTip =>
      'Reflexo detectado: incline um pouco o cubo ou segure o celular acima dele para bloquear a luz do teto.';

  @override
  String get scanDimTip =>
      'Pouca luz: vá para um lugar mais iluminado ou ligue a lanterna.';

  @override
  String get scanTorch => 'Lanterna';

  @override
  String get scanGuideLabel =>
      'Guia de escaneamento: as faces escaneadas aparecem em cores. Toque em uma face escaneada para escaneá-la de novo.';

  @override
  String get scanTapToRescan =>
      'Toque em uma face escaneada para escaneá-la de novo.';

  @override
  String get scanCameraMissing => 'Nenhuma câmera encontrada neste aparelho.';

  @override
  String get scanCameraDenied =>
      'O acesso à câmera foi negado. Você ainda pode inserir as cores manualmente.';

  @override
  String get scanCameraFailed => 'Não foi possível iniciar a câmera.';

  @override
  String get scanAllGood => 'Todos os adesivos parecem corretos.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adesivos parecem errados',
      one: '1 adesivo parece errado',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Alguma coisa não bate';

  @override
  String scanIssueColors(int count) {
    return 'Cada cor deve aparecer exatamente $count vezes.';
  }

  @override
  String get scanIssueCenters => 'Dois centros têm a mesma cor.';

  @override
  String get scanIssuePieces =>
      'Confira os adesivos piscando: as cores não combinam.';

  @override
  String get scanIssueTwist =>
      'Confira os adesivos piscando: uma quina parece torcida.';

  @override
  String get scanIssueFlip =>
      'Confira os adesivos piscando: um meio parece virado.';

  @override
  String get scanIssueParity =>
      'Confira os adesivos piscando: duas peças parecem trocadas.';

  @override
  String get scanIssueUnavailable =>
      'A verificação de cores não está disponível neste aparelho.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adesivos foram difíceis de ler: dê uma olhada rápida.',
      one: 'Um adesivo foi difícil de ler: dê uma olhada rápida.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Toque em um adesivo para mudar a cor · Toque e segure para ver a paleta';

  @override
  String get scanRescanFace => 'Escanear uma face de novo';

  @override
  String get scanCancelRescan => 'Voltar às cores';

  @override
  String get scanPaletteTitle => 'Escolha uma cor';

  @override
  String get scanOpen3d => 'Abrir em 3D';

  @override
  String get scanRestart => 'Recomeçar';

  @override
  String get modeTimer => 'Cronômetro';

  @override
  String get modeTimerDesc =>
      'Embaralhamentos, inspeção, médias e recordes pessoais.';

  @override
  String get modeDaily => 'Desafio diário';

  @override
  String get modeDailyDesc =>
      'Um embaralhamento novo todo dia. Mantenha sua sequência.';

  @override
  String get modePatterns => 'Biblioteca de padrões';

  @override
  String get modePatternsDesc => 'Xadrez, superflip e muito mais, em 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count dias',
      one: 'Sequência de 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Academia';

  @override
  String academyProgress(int done, int total) {
    return '$done de $total aulas concluídas';
  }

  @override
  String get lessonAdvanced => 'Avançado';

  @override
  String get lessonNext => 'Próximo';

  @override
  String get lessonPrevious => 'Anterior';

  @override
  String get lessonFinish => 'Concluir aula';

  @override
  String get lessonComplete => 'Aula concluída!';

  @override
  String get lessonNextLesson => 'Próxima aula';

  @override
  String get lessonBackToAcademy => 'Voltar à Academia';

  @override
  String get lessonTryIt =>
      'Sua vez: deslize a camada que a seta mostra ou toque em Próximo.';

  @override
  String get lessonLookAround =>
      'Arraste o fundo para ver o cubo de todos os lados.';

  @override
  String holdPrompt(String top, String front) {
    return 'Segure o cubo com o centro $top em cima e o centro $front virado para você.';
  }

  @override
  String get trackBeginner => '3×3 iniciante: camada por camada';

  @override
  String get trackCfop => 'Introdução ao CFOP';

  @override
  String get trackTwoByTwo => '2×2 para iniciantes';

  @override
  String get trackBigCubes => 'Cubos grandes: redução e paridade';

  @override
  String moveSentence(String layer, String direction) {
    return 'Gire $layer $direction';
  }

  @override
  String get moveFaceR => 'a face direita';

  @override
  String get moveFaceL => 'a face esquerda';

  @override
  String get moveFaceU => 'a face de cima';

  @override
  String get moveFaceD => 'a face de baixo';

  @override
  String get moveFaceF => 'a face da frente';

  @override
  String get moveFaceB => 'a face de trás';

  @override
  String moveLayerInner(int depth, String face) {
    return 'a camada $depth a partir de $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face ($depth camadas de profundidade)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'as camadas $near–$far a partir de $face';
  }

  @override
  String get moveLayerMiddle => 'a camada do meio';

  @override
  String get moveDirUp => 'para cima';

  @override
  String get moveDirDown => 'para baixo';

  @override
  String get moveDirLeft => 'para a esquerda';

  @override
  String get moveDirRight => 'para a direita';

  @override
  String get moveDirClockwise => 'no sentido horário';

  @override
  String get moveDirCounter => 'no sentido anti-horário';

  @override
  String get moveDirBackClockwise => 'no sentido horário, visto de trás';

  @override
  String get moveDirBackCounter => 'no sentido anti-horário, visto de trás';

  @override
  String get moveDirHalf => 'meia-volta (duas vezes)';

  @override
  String get moveRotateX => 'Incline o cubo inteiro: a frente sobe para o topo';

  @override
  String get moveRotateXPrime =>
      'Incline o cubo inteiro: a frente desce para a base';

  @override
  String get moveRotateX2 => 'Vire o cubo inteiro: a frente vai para trás';

  @override
  String get moveRotateY => 'Gire o cubo inteiro: a frente vai para a esquerda';

  @override
  String get moveRotateYPrime =>
      'Gire o cubo inteiro: a frente vai para a direita';

  @override
  String get moveRotateY2 =>
      'Gire o cubo inteiro meia-volta: a parte de trás vem para a frente';

  @override
  String get moveRotateZ =>
      'Role o cubo inteiro no sentido horário: o topo vai para a direita';

  @override
  String get moveRotateZPrime =>
      'Role o cubo inteiro no sentido anti-horário: o topo vai para a esquerda';

  @override
  String get moveRotateZ2 =>
      'Vire o cubo inteiro de cabeça para baixo: o topo vai para a base';

  @override
  String get phaseReductionCenters => 'Centros';

  @override
  String get phaseReductionEdges => 'Parear os meios';

  @override
  String get phaseReductionEdgeParity => 'Paridade de meios';

  @override
  String get phaseReductionOllParity => 'Paridade de OLL';

  @override
  String get phaseReductionPllParity => 'Paridade de PLL';

  @override
  String get explainReductionCenterBlock =>
      'Giros de camadas internas que levam várias peças de centro para casa de uma vez.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Leve uma peça de centro $piece para a sua face com um 3-ciclo que não mexe nos centros prontos.';
  }

  @override
  String get explainReductionParityCenters =>
      'Refaça os centros que o giro de paridade mexeu.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Junte as peças do meio $piece com um 3-ciclo; os centros continuam resolvidos.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Os últimos meios não podem ser pareados só com 3-ciclos (paridade de meios). Um giro de camada interna resolve isso.';

  @override
  String get explainReductionOllParity =>
      'Paridade de OLL: um meio está invertido, o que é impossível em um 3×3. Este algoritmo o desvira.';

  @override
  String get explainReductionPllParity =>
      'Paridade de PLL: dois meios estão trocados, o que é impossível em um 3×3. Este algoritmo os destroca.';

  @override
  String get patternsTitle => 'Biblioteca de padrões';

  @override
  String get patternsHint =>
      'Toque em um padrão para assistir e depois repita no seu próprio cubo.';

  @override
  String get patternCheckerboard => 'Xadrez';

  @override
  String get patternCubeInCube => 'Cubo dentro do cubo';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Pontos';

  @override
  String get patternCross => 'Cruz';

  @override
  String get patternPython => 'Píton';

  @override
  String get phasePattern => 'Monte o padrão';

  @override
  String get explainPatternStep =>
      'Siga cada movimento no seu próprio cubo. Toque em Resolver para voltar ao normal.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Cronômetro';

  @override
  String get timerHoldToStart => 'Segure e solte para começar';

  @override
  String get timerReleaseToStart => 'Solte para começar';

  @override
  String get timerTapToStop => 'Toque em qualquer lugar para parar';

  @override
  String get timerInspectionToggle => 'Inspeção de 15 s';

  @override
  String get timerLoadingScramble => 'Gerando um embaralhamento…';

  @override
  String get timerPb => 'Recorde';

  @override
  String get timerSolves => 'Resoluções';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Excluir';

  @override
  String get timerHistory => 'Histórico';

  @override
  String get timerNoSolves =>
      'Nenhuma resolução ainda. Embaralhe seu cubo e vá!';

  @override
  String get timerNewPb => 'Novo recorde pessoal!';

  @override
  String get timerClearHistory => 'Limpar histórico';

  @override
  String get timerScrambleHint =>
      'Segure o branco em cima e o verde na frente e embaralhe:';

  @override
  String get dailyTitle => 'Desafio diário';

  @override
  String dailyFor(String date) {
    return 'Desafio de $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Melhor sequência: $count';
  }

  @override
  String get dailyDone => 'Feito por hoje! Volte amanhã.';

  @override
  String get dailyNotDone =>
      'Resolva o embaralhamento de hoje para manter sua sequência.';

  @override
  String get dailySolveVirtual => 'Resolver no cubo 3D';

  @override
  String get dailyTimeIt => 'Cronometrar no seu cubo';

  @override
  String get dailyHint => 'Dica';

  @override
  String dailyHintText(String moves) {
    return 'Comece pela cruz branca: $moves';
  }

  @override
  String get dailyHintFailed => 'Nenhuma dica disponível no momento.';

  @override
  String get lessonBasics => 'Conheça o cubo';

  @override
  String get lessonBasicsDesc => 'Peças, faces e nomes dos movimentos.';

  @override
  String get stepBasicsPieces => 'Três tipos de peças';

  @override
  String get stepBasicsPiecesBody =>
      'Os centros nunca se movem e dão a cor de cada face. Os meios têm duas cores e as quinas, três. Resolver é levar cada meio e cada quina para junto dos centros das mesmas cores.';

  @override
  String get stepBasicsFaces => 'Seis letras de faces';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F e B são as faces direita, esquerda, de cima, de baixo, da frente e de trás. Uma letra sozinha significa um quarto de volta no sentido horário, como se você olhasse direto para aquela face.';

  @override
  String get stepBasicsPrime => 'Giros anti-horários e duplos';

  @override
  String get stepBasicsPrimeBody =>
      'Um apóstrofo (R\') gira para o outro lado, no sentido anti-horário. Um 2 (U2) é meia-volta: dois quartos de volta.';

  @override
  String get stepCrossGoal => 'O objetivo';

  @override
  String get stepCrossGoalBody =>
      'Segure o amarelo em cima e o verde virado para você. Primeiro junte os quatro meios brancos em volta do centro amarelo, com o branco para cima, como pétalas de uma flor. Depois cada um desce para o centro branco, com a cor lateral igual ao centro do lado.';

  @override
  String get stepCrossTop => 'Meio em cima';

  @override
  String get stepCrossTopBody =>
      'Um meio branco em cima com o branco para cima é uma pétala da margarida. Gire o topo até a cor lateral dele ficar bem em cima do centro da mesma cor e gire essa face duas vezes (180°) para descê-lo até o centro branco.';

  @override
  String get stepCrossMiddle => 'Meio na camada do meio';

  @override
  String get stepCrossMiddleBody =>
      'Um meio preso na camada do meio sobe primeiro: suba o lado dele, tire o topo do caminho e desça o lado, para as peças já colocadas não saírem. Agora é uma pétala em cima: alinhe e gire essa face duas vezes.';

  @override
  String get stepCornersInsert => 'Sobre o seu lugar';

  @override
  String get stepCornersInsertBody =>
      'Gire o topo até a quina branca ficar bem em cima do seu lugar, entre os dois centros das cores laterais dela. Aqui basta um giro do topo e R U\' R\': U leva a quina para cima do lugar e R U\' R\' encaixa com o branco para baixo.';

  @override
  String get stepCornersRepeat => 'Branco virado para cima';

  @override
  String get stepCornersRepeatBody =>
      'Deixe o lugar na frente à direita e repita R U R\' U\' até o branco ficar para baixo: uma vez se ele olha para a direita, três se olha para cima, cinco se olha para você. Enquanto isso o topo fica bagunçado; ele se arruma sozinho.';

  @override
  String get stepMiddleRight => 'Meio para a direita';

  @override
  String get stepMiddleRightBody =>
      'Procure um meio de cima sem amarelo. Gire o topo até a cor da frente bater com o centro à sua frente. Se a cor de cima bater com o centro da direita, mande para a direita: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Meio para a esquerda';

  @override
  String get stepMiddleLeftBody =>
      'Se a cor de cima bater com o centro da esquerda, use o espelho: U\' L\' U L U F U\' F\'. A camada branca volta inteira toda vez.';

  @override
  String get stepYellowCross => 'Um só algoritmo';

  @override
  String get stepYellowCrossBody =>
      'Olhe só os meios amarelos em cima. Deixe o L atrás à esquerda e a linha da esquerda para a direita e faça F R U R\' U\' F\'. A linha precisa de uma vez, o L de duas, o ponto de até três.';

  @override
  String get stepYellowEdges => 'Alinhe os meios';

  @override
  String get stepYellowEdgesBody =>
      'Gire o topo até dois meios baterem com seus centros. Com um atrás e outro à direita, R U R\' U R U2 R\' U troca o da frente com o da esquerda.';

  @override
  String get stepPlaceCorners => 'Ciclo uma vez';

  @override
  String get stepPlaceCornersBody =>
      'Uma quina está no lugar quando suas cores batem com os três centros em volta, mesmo girada. Deixe uma assim na frente à direita: U R U\' L\' U R\' U\' L move as outras três. Repita até as quatro estarem no lugar.';

  @override
  String get stepTwistCorners => 'Duas quinas giradas';

  @override
  String get stepTwistCornersBody =>
      'Com uma quina não resolvida na frente à direita, repita R\' D\' R D de dois em dois até o amarelo ficar em cima; depois gire só o topo para trazer a próxima. A parte de baixo parece desmontada até a última quina: continue.';

  @override
  String get lessonCfopIntro => 'O que é CFOP?';

  @override
  String get lessonCfopIntroDesc => 'Cruz, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Quatro etapas';

  @override
  String get stepCfopOverviewBody =>
      'Os speedcubers resolvem a cruz, juntam cada quina da primeira camada com o meio correspondente (F2L), orientam a última camada (OLL) e por fim a permutam (PLL).';

  @override
  String get stepCfopCross => 'Planeje uma cruz em três movimentos';

  @override
  String get stepCfopCrossTwo => 'Planeje uma cruz em dois movimentos';

  @override
  String get stepCfopCrossBody =>
      'No CFOP a cruz é planejada durante a inspeção e montada embaixo em cerca de oito movimentos.';

  @override
  String get lessonF2l => 'Básico de F2L';

  @override
  String get lessonF2lDesc => 'Junte uma quina com seu meio.';

  @override
  String get stepF2lRight => 'Insira um par';

  @override
  String get stepF2lRightBody =>
      'Quando uma quina e seu meio estão lado a lado em cima, leve-os sobre o espaço deles e insira os dois juntos.';

  @override
  String get stepF2lLeft => 'Par à esquerda';

  @override
  String get stepF2lLeftBody =>
      'O mesmo caso do outro lado é o espelho, U\' L\' U L. Girar o cubo (y) deixa você usar a mão mais confortável.';

  @override
  String get lessonOll => 'OLL em duas etapas';

  @override
  String get lessonOllDesc => 'Deixe o topo todo amarelo.';

  @override
  String get stepOllSune => 'Uma quina amarela em cima';

  @override
  String get stepOllSuneBody =>
      'Com uma quina amarela virada para cima na frente à esquerda, o Sune (R U R\' U R U2 R\') orienta as outras três. A maioria dos outros casos usa o Sune e seu espelho.';

  @override
  String get lessonPll => 'PLL em duas etapas';

  @override
  String get lessonPllDesc => 'Termine o cubo.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'A T-perm troca duas quinas e dois meios. Use-a para posicionar as quinas: segure à direita as duas quinas que precisam trocar.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Com as quinas prontas, a U-perm gira três meios. Deixe o lado pronto atrás.';

  @override
  String get lessonTwoFirst => 'Monte o lado branco';

  @override
  String get lessonTwoFirstDesc => 'Monte uma face com quinas combinando.';

  @override
  String get stepTwoIntro => 'Só quinas';

  @override
  String get stepTwoIntroBody =>
      'Um 2×2 são só oito quinas: sem meios nem centros. Monte a camada branca embaixo com as cores laterais das vizinhas batendo e termine por um caminho só: Sune para o topo amarelo e depois a T-perm ou a Y-perm.';

  @override
  String get lessonTwoOll => 'Deixe o topo amarelo';

  @override
  String get lessonTwoOllDesc =>
      'Vire o cubo e repita um movimento divertido até o topo ficar todo amarelo.';

  @override
  String get lessonTwoPbl => 'Troque as últimas quinas';

  @override
  String get lessonTwoPblDesc =>
      'Um movimento de troca termina o cubo inteiro.';

  @override
  String get stepTwoAdjacent => 'Troca adjacente';

  @override
  String get stepTwoAdjacentBody =>
      'Faróis são dois adesivos iguais em cima no mesmo lado. Gire o topo até os faróis ficarem à esquerda, assim as duas quinas a trocar ficam à direita, e faça a T-perm.';

  @override
  String get stepTwoDiagonal => 'Troca diagonal';

  @override
  String get stepTwoDiagonalBody =>
      'Sem faróis em nenhum lado, duas quinas na diagonal precisam trocar: faça a Y-perm de qualquer lado e gire o topo para alinhar tudo.';

  @override
  String get lessonBigIntro => 'Peças dos cubos grandes';

  @override
  String get lessonBigIntroDesc => 'Centros, wings e camadas internas.';

  @override
  String get stepBigPieces => 'Sem centros fixos';

  @override
  String get stepBigPiecesBody =>
      'No 4×4 cada face tem quatro peças de centro que se movem e cada meio são duas wings. Nenhum centro é fixo, então confira a ordem das cores numa quina: branco oposto ao amarelo, azul ao verde, vermelho ao laranja.';

  @override
  String get stepBigSlices => 'Giros duplos e internos';

  @override
  String get stepSlicesInner => 'Giros internos em duas faces';

  @override
  String get stepBigSlicesBody =>
      'Rw gira juntas as duas camadas da direita. 2R gira só a segunda camada a partir da direita. Esses giros movem centros e wings.';

  @override
  String get lessonBigCenters => 'Centros';

  @override
  String get lessonBigCentersDesc => 'Agrupe as peças de centro.';

  @override
  String get stepBigCenterCycle => 'Um 3-ciclo de centros';

  @override
  String get stepBigCenterCycleBody =>
      'Esse comutador move exatamente três peças de centro e deixa todo o resto, então os centros prontos continuam prontos. Use quando uma peça solta não se junta a uma barra.';

  @override
  String get lessonBigEdges => 'Parear os meios';

  @override
  String get lessonBigEdgesDesc => 'Junte as wings em meios completos.';

  @override
  String get lessonBigSolve => 'Resolva o 4×4 como um 3×3';

  @override
  String get lessonBigSolveDesc => 'Termine camada por camada, como um 3×3.';

  @override
  String get introGoalBigSolve =>
      'Resolva o 4×4 reduzido como um 3×3, camada por camada, só com giros externos.';

  @override
  String get introHowBigSolve =>
      'A partir de agora só giros externos, senão os meios emparelhados se separam.\nCruz e quinas brancas, a camada do meio e depois a camada amarela.\nUm meio virado ou duas peças trocadas no fim? É paridade: a próxima lição resolve.';

  @override
  String get introHoldBigSolve =>
      'A cor da primeira camada embaixo, igual no 3×3; a quina a encaixar na frente à direita.';

  @override
  String get introWhyBigSolve =>
      'Giros internos separariam de novo centros e meios; os externos tratam cada bloco como uma peça de 3×3.';

  @override
  String get stepBigAsThree => 'Agora é um 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Com centros e meios prontos, o 4×4 se comporta como um 3×3 grande. Use só giros externos e avance camada por camada: cruz e quinas brancas, a camada do meio e depois a amarela. O 4×4 não tem centro fixo: os blocos de centro 2×2 que você montou mostram a cor de cada face.';

  @override
  String get stepBigEdgePair => 'Parear e restaurar';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' alinha duas wings iguais, R U R\' F R\' F\' R traz um meio não pareado e Uw devolve os centros. Sempre feche a camada que você abriu.';

  @override
  String get lessonBigParity => 'Paridade';

  @override
  String get lessonBigParityDesc => 'Paridade de OLL e PLL em cubos pares.';

  @override
  String get stepBigOllParity => 'Paridade de OLL';

  @override
  String get stepBigOllParityBody =>
      'Um meio invertido sozinho não acontece num 3×3: é paridade de OLL, não um erro. Deixe-o na frente da camada de cima e faça o algoritmo longo. Ele também troca os meios da esquerda e da direita em cima e duas quinas; os últimos passos do 3×3 corrigem isso.';

  @override
  String get stepBigPllParity => 'Paridade de PLL';

  @override
  String get stepBigPllParityBody =>
      'Dois meios trocados bem no final e nenhum algoritmo de 3×3 serve? É paridade de PLL. Deixe-os na frente e atrás na camada de cima: 2R2 U2 2R2 Uw2 2R2 2U2 troca os dois.';

  @override
  String get introGoalHeading => 'Qual é o objetivo?';

  @override
  String get introHowHeading => 'Como fazer?';

  @override
  String get introHoldHeading => 'Como segurar';

  @override
  String get introWhyHeading => 'Por que funciona';

  @override
  String get introStart => 'Entendi, começar passo a passo';

  @override
  String get introDontShowAgain => 'Não mostrar automaticamente de novo';

  @override
  String get introShowGoal => 'Ver o objetivo';

  @override
  String get introStateStart => 'Início';

  @override
  String get introStateGoal => 'Objetivo';

  @override
  String get introPlayMorph => 'Reproduzir do início ao objetivo';

  @override
  String get introGoalBasics =>
      'Aprenda a ler o cubo: as peças, as seis faces e como as letras dos movimentos as giram.';

  @override
  String get introGoalCross =>
      'Monte uma cruz branca embaixo em que cada meio branco também combine com o centro do lado.';

  @override
  String get introGoalCorners =>
      'Coloque as quatro quinas brancas para completar toda a primeira camada: face branca e cores laterais batendo.';

  @override
  String get introGoalMiddle =>
      'Coloque as quatro arestas da camada do meio para resolver as duas primeiras camadas.';

  @override
  String get introGoalYellowCross =>
      'Forme uma cruz amarela em cima; as cores laterais ainda não precisam combinar.';

  @override
  String get introGoalYellowEdges =>
      'Alinhe cada aresta da cruz amarela com o centro do seu lado.';

  @override
  String get introGoalYellowCorners =>
      'Leve cada canto amarelo para o seu lugar, mesmo que ainda esteja torcido.';

  @override
  String get introGoalTwistCorners =>
      'Torça os cantos amarelos para a cor certa e o cubo fica resolvido.';

  @override
  String get introGoalCfopIntro =>
      'Conheça o plano do speedcubing: cruz, duas primeiras camadas e a última camada em dois passos.';

  @override
  String get introGoalF2l =>
      'Insira cada canto branco junto com a aresta do meio e termine duas camadas de uma vez.';

  @override
  String get introGoalOll =>
      'Deixe toda a face de cima amarela com um ou dois algoritmos.';

  @override
  String get introGoalPll =>
      'Leve as peças da última camada para o lugar e termine o cubo.';

  @override
  String get introGoalTwoFirst => 'Monte uma camada branca completa no 2×2.';

  @override
  String get introGoalTwoOll => 'Deixe toda a face de cima do 2×2 amarela.';

  @override
  String get introGoalTwoPbl =>
      'Leve as últimas quinas para o lugar com uma T-perm ou uma Y-perm e alinhe a camada de cima para resolver o 2×2.';

  @override
  String get introGoalBigIntro =>
      'Conheça o 4×4: centros, pares de arestas e cantos, e os movimentos que os mexem.';

  @override
  String get introGoalBigCenters =>
      'Junte as peças de centro de cada face em um bloco de uma cor só.';

  @override
  String get introGoalBigEdges =>
      'Junte as peças de aresta iguais para cada aresta parecer uma aresta de 3×3.';

  @override
  String get introGoalBigParity =>
      'Corrija os dois casos do 4×4 que um 3×3 nunca tem: um meio invertido (paridade de OLL) ou dois meios trocados (paridade de PLL).';

  @override
  String get introHowBasics =>
      'Os centros nunca se mexem: indicam a cor de cada face.\nCada letra gira uma face um quarto de volta no sentido horário.\nUm apóstrofo (\') gira para trás; um 2 gira duas vezes.';

  @override
  String get introHoldBasics =>
      'Como quiser: os centros não se movem, então as cores sempre dizem qual face é qual.';

  @override
  String get introWhyBasics =>
      'Todo algoritmo é só uma sequência dessas letras, então saber lê-las é a primeira habilidade.';

  @override
  String get introHowCross =>
      'Leve cada meio branco para cima, com o branco para cima, em volta do centro amarelo, como pétalas de uma flor.\nGire o topo até a cor lateral de uma pétala ficar sobre o centro dessa cor.\nGire essa face duas vezes para descê-la; repita com as quatro.';

  @override
  String get introHoldCross =>
      'Centro amarelo em cima e branco embaixo durante todo o passo. Gire o topo, não o cubo, para alinhar uma pétala.';

  @override
  String get introWhyCross =>
      'Com o branco para cima, dois giros da face da frente colocam o meio no centro branco, com o branco para baixo e o lado já batendo.';

  @override
  String get introHowCorners =>
      'Gire o topo até uma quina branca ficar sobre o seu lugar vazio, na frente à direita.\nRepita R U R\' U\': uma vez se o branco olha para a direita, três se olha para cima, cinco se olha para você.\nFaça o mesmo com as outras três quinas.';

  @override
  String get introHoldCorners =>
      'Branco embaixo, amarelo em cima. A quina na frente à direita, bem em cima do seu lugar.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' levanta o lugar e devolve: cada volta gira um pouco a quina até o branco ficar para baixo, e a cruz nunca se desfaz.';

  @override
  String get introHowMiddle =>
      'Procure um meio de cima sem amarelo e combine a cor da frente com o centro embaixo.\nA cor de cima diz para onde ele vai: direita ou esquerda.\nEncaixe com o algoritmo de 8 movimentos; a camada branca volta inteira.';

  @override
  String get introHoldMiddle =>
      'Branco embaixo, amarelo em cima. O meio na frente, com a cor da frente igual ao centro embaixo.';

  @override
  String get introWhyMiddle =>
      'O algoritmo tira o lugar do caminho, encaixa o meio e devolve a camada branca. Meio com amarelo é do topo, nunca da camada do meio.';

  @override
  String get introHowYellowCross =>
      'Olhe só os meios amarelos em cima: um ponto, um L ou uma linha.\nDeixe o L atrás à esquerda e a linha da esquerda para a direita, e faça F R U R\' U\' F\'.\nA linha precisa de uma vez, o L de duas, o ponto de até três.';

  @override
  String get introHoldYellowCross =>
      'Branco embaixo, amarelo em cima. O L atrás à esquerda, a linha da esquerda para a direita; o ponto, de qualquer jeito.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' vira dois meios de cima por vez sem mexer nas duas primeiras camadas.';

  @override
  String get introHowYellowEdges =>
      'Gire o topo até dois meios baterem com seus centros.\nDeixe-os atrás e à direita e faça R U R\' U R U2 R\' U.\nSe os meios certos estiverem opostos, faça uma vez de qualquer lado antes.';

  @override
  String get introHoldYellowEdges =>
      'Amarelo em cima. Um meio certo atrás e o outro à direita.';

  @override
  String get introWhyYellowEdges =>
      'Esse algoritmo só move peças de cima, então as duas primeiras camadas sempre voltam.';

  @override
  String get introHowYellowCorners =>
      'Uma quina está no lugar quando suas cores batem com os três centros em volta, mesmo girada.\nMantenha uma quina no lugar na frente à direita.\nU R U\' L\' U R\' U\' L roda as outras três; repita até encaixarem todas.';

  @override
  String get introHoldYellowCorners =>
      'Amarelo em cima. Uma quina já no lugar na frente à direita; se não houver, qualquer quina.';

  @override
  String get introWhyYellowCorners =>
      'Ele roda três quinas em círculo e deixa parada a da frente à direita, então cada repetição coloca mais quinas no lugar.';

  @override
  String get introHowTwistCorners =>
      'Segure uma quina não resolvida na frente à direita.\nRepita R\' D\' R D de dois em dois até o amarelo dela ficar para cima.\nGire só o topo para a próxima; a parte de baixo volta com a última quina.';

  @override
  String get introHoldTwistCorners =>
      'Amarelo em cima, a quina a girar na frente à direita. Entre as quinas gire só o topo, nunca o cubo inteiro.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D gira a quina e bagunça a parte de baixo, mas ela volta quando todas as quinas estão giradas. Parar no meio deixa tudo desmontado.';

  @override
  String get introHowCfopIntro =>
      'Cruz: quatro arestas planejadas durante a inspeção.\nF2L: cada canto entra junto com a sua aresta.\nA OLL deixa o topo amarelo e a PLL leva as peças para o lugar.';

  @override
  String get introHoldCfopIntro =>
      'Speedcubers montam a cruz embaixo para enxergar as próximas peças enquanto giram.';

  @override
  String get introWhyCfopIntro =>
      'Resolver uma quina junto com seu meio economiza muitos movimentos, e reconhecer casos substitui a tentativa e erro.';

  @override
  String get introHowF2l =>
      'Encontre um canto e a aresta dele na camada de cima.\nJunte-os em par por cima do seu espaço.\nEncaixe o par com três ou quatro movimentos.';

  @override
  String get introHoldF2l =>
      'Cruz embaixo. O lugar do par na frente à direita, ou na frente à esquerda no espelho.';

  @override
  String get introWhyF2l =>
      'Uma quina e seu meio pareados entram juntos, então duas camadas crescem ao mesmo tempo em vez de peça por peça.';

  @override
  String get introHowOll =>
      'Primeiro a cruz amarela com F R U R\' U\' F\'.\nDepois oriente os cantos, por exemplo com o Sune.\nReconheça o caso pelo amarelo que vê.';

  @override
  String get introHoldOll =>
      'Amarelo em cima. No Sune, a única quina com amarelo para cima fica na frente à esquerda.';

  @override
  String get introWhyOll =>
      'Dividir a última camada em orientar e depois permutar mantém poucos algoritmos.';

  @override
  String get introHowPll =>
      'O topo já está todo amarelo.\nA T-perm troca cantos; a U-perm move três arestas.\nLeia as cores laterais para escolher o algoritmo.';

  @override
  String get introHoldPll =>
      'Amarelo em cima. T-perm: faróis à esquerda. U-perm: o lado pronto atrás.';

  @override
  String get introWhyPll =>
      'Com o topo todo amarelo, só os lugares das peças estão errados, e poucas trocas terminam o cubo.';

  @override
  String get introHowTwoFirst =>
      'Escolha uma quina branca como âncora, com o branco para baixo.\nLeve cada quina seguinte para cima do seu lugar, na frente à direita.\nRepita R U R\' U\' até ela entrar com as cores laterais batendo.';

  @override
  String get introHoldTwoFirst =>
      'Branco embaixo. O lugar vazio na frente à direita, com a quina dele bem em cima, na camada de cima.';

  @override
  String get introWhyTwoFirst =>
      'O 2×2 não tem centros: a primeira quina que você coloca define as cores das vizinhas, então as cores laterais contam, não só o branco.';

  @override
  String get introHowTwoOll =>
      'Conte as quinas com o amarelo para cima.\nCom uma, deixe-a na frente à esquerda e faça Sune: R U R\' U R U2 R\'.\nConte de novo e repita; no máximo três Sunes.';

  @override
  String get introHoldTwoOll =>
      'Branco embaixo, amarelo em cima. Antes de cada Sune, a quina com amarelo para cima na frente à esquerda.';

  @override
  String get introWhyTwoOll =>
      'O Sune gira as quinas de cima sem quebrar a camada branca; contar de novo diz como segurar na próxima vez.';

  @override
  String get introHowTwoPbl =>
      'Procure faróis: dois adesivos iguais em cima no mesmo lado.\nFaróis em um lado: deixe-os à esquerda e faça a T-perm.\nSem faróis: faça a Y-perm de qualquer lado e alinhe o topo.';

  @override
  String get introHoldTwoPbl =>
      'Branco embaixo, amarelo em cima. T-perm: faróis à esquerda. Y-perm: qualquer lado virado para você.';

  @override
  String get introWhyTwoPbl =>
      'Com o topo amarelo, só os lugares das quinas estão errados: a T-perm troca duas vizinhas, a Y-perm duas na diagonal.';

  @override
  String get introHowBigIntro =>
      'Nenhum centro é fixo: quatro peças de centro formam a cor de cada face.\nGiros duplos como Rw giram duas camadas de uma vez.\nGiros internos como 2R giram só uma camada interna.';

  @override
  String get introHoldBigIntro =>
      'No começo, como quiser: no 4×4 nenhum centro é fixo, então você escolhe onde fica cada cor.';

  @override
  String get introWhyBigIntro =>
      'A redução agrupa centros e peças de meio para o cubo grande ser resolvido como um 3×3.';

  @override
  String get introHowBigCenters =>
      'Primeiro confira a ordem das cores numa quina.\nMonte dois centros opostos e depois os outros quatro.\nAs camadas internas movem peças de centro; sempre desfaça a camada que abriu.';

  @override
  String get introHoldBigCenters =>
      'A face que você está montando na frente; os centros prontos à esquerda e à direita, fora do caminho.';

  @override
  String get introWhyBigCenters =>
      'Uma camada interna move centros e desfazê-la devolve os prontos, então só muda a peça que você quer.';

  @override
  String get introHowBigEdges =>
      'Procure as duas wings com as mesmas duas cores.\nAlinhe-as na frente e junte-as com Uw\'.\nTroque por um meio não pareado e Uw devolve os centros.';

  @override
  String get introHoldBigEdges =>
      'O meio que você está pareando nas camadas da frente; os prontos guardados em cima e embaixo.';

  @override
  String get introWhyBigEdges =>
      'Uw\' tira os centros do caminho para duas wings se juntarem; Uw devolve tudo e o seu trabalho fica intacto.';

  @override
  String get introHowBigParity =>
      'Resolva o 4×4 como um 3×3 até travar.\nUm meio invertido: o algoritmo longo de paridade de OLL.\nDois meios trocados: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'A última camada em cima. Paridade de OLL: o meio invertido na frente. Paridade de PLL: os meios trocados na frente e atrás.';

  @override
  String get introWhyBigParity =>
      'As wings podem chegar a estados que um 3×3 não alcança; esses algoritmos giram camadas internas para desfazer exatamente isso.';

  @override
  String get dirFaceR => 'Lado direito';

  @override
  String get dirFaceL => 'Lado esquerdo';

  @override
  String get dirFaceU => 'Fileira de cima';

  @override
  String get dirFaceD => 'Fileira de baixo';

  @override
  String get dirFaceF => 'Face da frente';

  @override
  String get dirFaceB => 'Face de trás';

  @override
  String get dirMiddle => 'Camada do meio';

  @override
  String get dirWholeCube => 'Cubo inteiro';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, camada $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, $depth camadas de profundidade';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, camadas $near–$far';
  }

  @override
  String get dirUp => 'Para cima';

  @override
  String get dirDown => 'Para baixo';

  @override
  String get dirLeft => 'Para a esquerda';

  @override
  String get dirRight => 'Para a direita';

  @override
  String get dirClockwise => 'Sentido horário';

  @override
  String get dirCounter => 'Sentido anti-horário';

  @override
  String get dirBackClockwise => 'Sentido horário, visto de trás';

  @override
  String get dirBackCounter => 'Sentido anti-horário, visto de trás';

  @override
  String get dirHalf => 'Meia-volta (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Embaralhar passo a passo';

  @override
  String get dailyScrambleGuide => 'Guia de embaralhamento em 3D';

  @override
  String get dailyShowMoves => 'Mostrar movimentos em texto';

  @override
  String get dailyHideMoves => 'Ocultar movimentos em texto';

  @override
  String get dailyScrambleGuideTitle => 'Guia de embaralhamento';

  @override
  String get phaseDailyScramble => 'Embaralhe o cubo de hoje';

  @override
  String get explainDailyScramble =>
      'Comece com um cubo resolvido, branco em cima e verde na frente, e copie cada giro no seu cubo real.';

  @override
  String get stageCenters => 'Construir os blocos de centro';

  @override
  String get stageEdges => 'Emparelhar arestas externas e internas';

  @override
  String get stageParity => 'Resolver a paridade';

  @override
  String get stageCrown1 => 'Primeira camada (branca)';

  @override
  String get stageCrown2 => 'Segunda camada';

  @override
  String get stageCrown3 => 'Terceira camada (amarela)';

  @override
  String get stageOrient => 'Orientar as peças';

  @override
  String get stageFinish => 'Terminar o cubo';

  @override
  String get stageAsThree => 'Resolver como um 3×3';

  @override
  String get stageTwoByTwo => 'Resolver o 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Etapa $number de $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Todas as etapas concluídas. Mandou bem!';

  @override
  String get trackFiveByFive => '5×5 Cubo do Professor';

  @override
  String get trackSixBySix => 'Cubo 6×6';

  @override
  String get lessonFiveIntro => 'Conheça o 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Centros fixos, barras de centro, arestas do meio e asas.';

  @override
  String get introGoalFiveIntro =>
      'Conheça o 5×5: centros fixos, barras de centro, arestas do meio e asas.';

  @override
  String get introHowFiveIntro =>
      'A peça do meio de cada face nunca se mexe.\nCada aresta é uma peça do meio com duas asas.\nAs camadas internas movem peças sem tocar no lado de fora.';

  @override
  String get introHoldFiveIntro =>
      'Como quiser: no 5×5 o meio de cada face nunca se move, então ele mostra a cor da face.';

  @override
  String get introWhyFiveIntro =>
      'Os centros fixos definem o esquema de cores, então os centros não podem ficar na ordem errada.';

  @override
  String get lessonFiveCenters => 'Centros do 5×5';

  @override
  String get lessonFiveCentersDesc => 'Monte cada centro com barras de três.';

  @override
  String get introGoalFiveCenters =>
      'Monte em cada face um bloco de centro 3×3 de uma só cor.';

  @override
  String get introHowFiveCenters =>
      'Comece pela peça central fixa: ela define a cor.\nFaça barras de três e encaixe-as com uma camada interna.\nO movimento que traz a barra também devolve o centro pronto.';

  @override
  String get introHoldFiveCenters =>
      'O centro que você está montando na frente ou em cima; os prontos embaixo, à esquerda ou à direita.';

  @override
  String get introWhyFiveCenters =>
      'Camada para dentro, topo, camada para fora: a camada que traz a barra também devolve os centros prontos.';

  @override
  String get lessonFiveEdges => 'Arestas do 5×5';

  @override
  String get lessonFiveEdgesDesc => 'Junte duas asas à aresta do meio.';

  @override
  String get introGoalFiveEdges =>
      'Junte cada aresta do meio às suas duas asas para as 12 arestas parecerem peças únicas.';

  @override
  String get introHowFiveEdges =>
      'Junte cada wing ao seu meio central na frente.\nGire a camada interna, troque por um meio não resolvido e gire de volta.\nNos últimos meios: camada, virar, camada.';

  @override
  String get introHoldFiveEdges =>
      'O meio que você está montando na frente; os prontos guardados nas camadas de cima e de baixo.';

  @override
  String get introWhyFiveEdges =>
      'Abrir e fechar a camada interna junta wings enquanto centros e meios guardados voltam.';

  @override
  String get lessonFiveSolve => 'Resolva o 5×5 como um 3×3';

  @override
  String get lessonFiveSolveDesc => 'Termine camada por camada, como um 3×3.';

  @override
  String get introGoalFiveSolve =>
      'Resolva o 5×5 reduzido como um 3×3, camada por camada, só com giros externos.';

  @override
  String get introHowFiveSolve =>
      'Daqui em diante só giros externos, senão os meios pareados se separam.\nCruz e quinas brancas, a camada do meio e depois a amarela.\nOs centros fixos mostram a cor de cada face.';

  @override
  String get introHoldFiveSolve =>
      'A cor da primeira camada embaixo, igual no 3×3; a quina a encaixar na frente à direita.';

  @override
  String get introWhyFiveSolve =>
      'Giros internos separariam de novo centros e meios; os externos tratam cada bloco como uma peça de 3×3.';

  @override
  String get lessonFiveParity => 'Paridade de arestas do 5×5';

  @override
  String get lessonFiveParityDesc => 'Corrija a aresta com as asas trocadas.';

  @override
  String get introGoalFiveParity =>
      'Corrija o único meio com as duas wings externas trocadas: a única paridade do 5×5.';

  @override
  String get introHowFiveParity =>
      'Aparece como um último meio que parece invertido.\nFaça uma vez a correção longa com camadas internas.\nNo 5×5 não existe paridade de PLL.';

  @override
  String get introHoldFiveParity =>
      'A última camada em cima e o meio com as wings trocadas na frente da camada de cima.';

  @override
  String get introWhyFiveParity =>
      'No 5×5 só as duas wings externas de um meio podem trocar, então um algoritmo resolve.';

  @override
  String get lessonSixIntro => 'Conheça o 6×6';

  @override
  String get lessonSixIntroDesc =>
      'Sem centros fixos e quatro peças em cada aresta.';

  @override
  String get introGoalSixIntro =>
      'Conheça o 6×6: dezesseis peças de centro por face e quatro peças por aresta.';

  @override
  String get introHowSixIntro =>
      'Nenhum centro é fixo: você escolhe as cores ao montar.\nCada aresta tem asas externas e internas.\nOs giros duplos podem mover até três camadas.';

  @override
  String get introHoldSixIntro =>
      'No começo, como quiser: como o 4×4, o 6×6 não tem centros fixos.';

  @override
  String get introWhySixIntro =>
      'Se você resolve um 4×4 e um 5×5, o 6×6 é a mesma redução com blocos maiores.';

  @override
  String get lessonSixCenters => 'Centros do 6×6';

  @override
  String get lessonSixCentersDesc => 'Monte centros 4×4 com barras de quatro.';

  @override
  String get introGoalSixCenters =>
      'Monte em cada face um bloco de centro 4×4 de uma só cor.';

  @override
  String get introHowSixCenters =>
      'Primeiro confira a ordem das cores numa quina: nenhum centro é fixo.\nFaça barras de quatro e junte-as.\nNos dois últimos centros mova peças soltas: camada, topo, desfazer.';

  @override
  String get introHoldSixCenters =>
      'A face que você está montando na frente; os centros prontos à esquerda, à direita ou embaixo.';

  @override
  String get introWhySixCenters =>
      'As barras se juntam com camadas internas e cada camada é desfeita, então os centros prontos continuam inteiros.';

  @override
  String get lessonSixEdges => 'Arestas do 6×6';

  @override
  String get lessonSixEdgesDesc => 'Junte as quatro peças de cada aresta.';

  @override
  String get introGoalSixEdges =>
      'Junte as quatro peças de cada aresta para o 6×6 ter 12 arestas limpas.';

  @override
  String get introHowSixEdges =>
      'Alinhe na frente as wings externas e internas de um meio.\nA camada larga funda leva um meio para dentro e para fora.\nNunca desmonte um meio pronto para liberar uma peça.';

  @override
  String get introHoldSixEdges =>
      'O meio que você está montando na frente; os prontos guardados em cima e embaixo.';

  @override
  String get introWhySixEdges =>
      'O giro largo fundo tira os centros do caminho para as wings se juntarem e depois devolve.';

  @override
  String get lessonSixSolve => 'Resolva o 6×6 como um 3×3';

  @override
  String get lessonSixSolveDesc => 'Termine camada por camada, como um 3×3.';

  @override
  String get introGoalSixSolve =>
      'Resolva o 6×6 reduzido como um 3×3, camada por camada, só com giros externos.';

  @override
  String get introHowSixSolve =>
      'Daqui em diante só giros externos: uma camada interna quebraria um centro ou um meio.\nOs centros que você montou mostram a cor de cada face.\nCruz e quinas brancas, a camada do meio e depois a amarela.';

  @override
  String get introHoldSixSolve =>
      'A cor da primeira camada embaixo, igual no 3×3; a quina a encaixar na frente à direita.';

  @override
  String get introWhySixSolve =>
      'Giros externos movem cada centro 4×4 e cada meio como uma peça só, igual no 3×3.';

  @override
  String get lessonSixParity => 'Paridade do 6×6';

  @override
  String get lessonSixParityDesc => 'Uma aresta virada ou duas trocadas.';

  @override
  String get introGoalSixParity =>
      'Corrija os dois casos do 6×6 que um 3×3 nunca tem: uma aresta virada ou duas arestas trocadas.';

  @override
  String get introHowSixParity =>
      'Resolva como um 3×3 até travar.\nUm meio invertido: a correção longa com 3Rw.\nDois meios trocados: a correção curta de giros internos duplos.';

  @override
  String get introHoldSixParity =>
      'A última camada em cima. O meio invertido na frente; se forem dois trocados, na frente e atrás.';

  @override
  String get introWhySixParity =>
      'Como no 4×4, o 6×6 pode terminar com um meio invertido ou dois trocados; algoritmos de camadas internas corrigem isso e deixam o resto.';

  @override
  String get stepFivePieces => 'As peças do 5×5';

  @override
  String get stepFivePiecesBody =>
      'A peça do meio de cada face nunca se move, então o esquema de cores não tem como sair errado. Em volta há oito peças de centro: centros de quina e de meio nunca trocam de tipo. Cada meio é uma peça central com duas wings.';

  @override
  String get stepFiveSlices => 'Três tipos de giros';

  @override
  String get stepFiveSlicesBody =>
      'Um giro externo move uma face. Um giro duplo move uma face junto com a camada de trás. Um giro de camada interna move só uma camada de dentro: é assim que as peças trocam de lugar sem mexer no lado de fora.';

  @override
  String get stepFiveCenterBar => 'Barras de centro';

  @override
  String get stepFiveCenterBarBody =>
      'Faça uma fileira de três peças de centro iguais, traga-a com uma camada interna, gire o topo e desfaça a camada: o movimento que traz a barra também devolve o centro pronto. Três barras fazem um centro.';

  @override
  String get stepFiveCenterSwap => 'Trocar sem desfazer';

  @override
  String get stepFiveCenterSwapBody =>
      'Para mover uma só peça de centro: gire uma camada interna, gire o topo, desfaça a camada e volte o topo. Os centros prontos sempre voltam.';

  @override
  String get stepFiveEdgePair => 'Emparelhar asas com a aresta do meio';

  @override
  String get stepFiveEdgePairBody =>
      'Alinhe uma wing ao lado do seu meio central na frente, desça a camada interna, troque por um meio não resolvido com um gatilho curto e suba a camada interna de volta.';

  @override
  String get stepFiveEdgeLast => 'As últimas arestas';

  @override
  String get stepFiveEdgeLastBody =>
      'Sem nenhum meio livre para trocar, use camada, virar, camada: um giro largo, um gatilho curto e o giro largo de volta pareiam os últimos meios sem desmontar os prontos.';

  @override
  String get stepFiveAsThree => 'Agora é um 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Com centros e meios prontos, o 5×5 se comporta como um 3×3 grande. Use só giros externos e vá camada por camada: cruz e quinas brancas, a camada do meio e depois a amarela. O 5×5 não tem paridade de PLL.';

  @override
  String get stepFiveEdgeParity => 'Trocar as asas da última aresta';

  @override
  String get stepFiveEdgeParityBack => 'Aresta quebrada atrás';

  @override
  String get stepFiveEdgeParityBody =>
      'Às vezes o último meio tem as duas wings externas trocadas e parece invertido: é a única paridade do 5×5. Deixe-o na frente da camada de cima e faça uma vez o algoritmo de camadas internas; todo o resto volta para o lugar.';

  @override
  String get stepSixPieces => 'As peças do 6×6';

  @override
  String get stepSixPiecesBody =>
      'Como o 4×4, o 6×6 não tem centros fixos: dezesseis peças de centro formam a cor de cada face, então confira antes a ordem das cores numa quina. Cada meio tem quatro wings: duas externas e duas internas.';

  @override
  String get stepSixSlices => 'Girar camadas mais fundas';

  @override
  String get stepSixSlicesBody =>
      'Os giros duplos podem mover duas ou três camadas a partir de uma face. As camadas internas, segunda e terceira, são as ferramentas para centros e arestas.';

  @override
  String get stepSixCenterBar => 'Barras de quatro';

  @override
  String get stepSixCenterBarBody =>
      'Faça fileiras de quatro peças de centro iguais e junte-as com giros de camadas internas, desfazendo cada camada, até a face virar um bloco 4×4 de uma cor só.';

  @override
  String get stepSixCenterSwap => 'Uma peça de cada vez';

  @override
  String get stepSixCenterSwapBody =>
      'Gire a terceira camada, gire o topo, desfaça e volte: uma peça de centro se move e os centros prontos voltam. Use isso nos dois últimos centros, quando nenhuma barra encaixa.';

  @override
  String get stepSixEdgePair => 'Quatro peças, uma aresta';

  @override
  String get stepSixEdgePairBody =>
      'Junte as quatro wings de um meio na frente com a camada larga funda, troque por um meio não resolvido com um gatilho curto e gire a camada larga de volta.';

  @override
  String get stepSixEdgeLast => 'As últimas arestas';

  @override
  String get stepSixEdgeLastBody =>
      'Pareie os últimos meios com um gatilho curto entre um giro largo fundo e o seu desfazer, assim os prontos continuam juntos. Nunca desmonte um meio pronto para liberar uma peça.';

  @override
  String get stepSixAsThree => 'Agora é um 3×3';

  @override
  String get stepSixAsThreeBody =>
      'Com centros 4×4 e meios pareados, resolva o 6×6 como um 3×3, camada por camada, só com giros externos. Um meio invertido ou dois trocados no final é paridade, não erro.';

  @override
  String get stepSixOllParity => 'Uma aresta virada';

  @override
  String get stepSixOllParityBody =>
      'Um único meio que parece invertido na última camada é paridade. Deixe-o na frente da camada de cima e faça a correção longa: ela vira as quatro wings, troca também os meios da esquerda e da direita em cima e não mexe nas duas primeiras camadas.';

  @override
  String get stepSixPllParity => 'Duas arestas trocadas';

  @override
  String get stepSixPllParityBody =>
      'Se dois meios parecerem trocados bem no final, deixe-os na frente e atrás na camada de cima e faça a correção curta de giros internos duplos: as quatro wings dos dois meios trocam de lugar.';

  @override
  String get stepSixWingRule => 'Quatro wings ou duas?';

  @override
  String get stepSixWingRuleBody =>
      'Um meio do 6×6 tem 4 wings. Antes de corrigir um meio que parece invertido, olhe com atenção: se as 4 wings estiverem invertidas, use a paridade de OLL normal de 3 camadas; se só as 2 wings internas estiverem invertidas, use a paridade das wings internas. O cubo mostra o caso das wings internas.';

  @override
  String get stepSixInnerWingParity => 'Duas wings internas invertidas';

  @override
  String get stepSixInnerWingParityBody =>
      'Aqui as wings externas do meio de cima da frente estão certas e só as 2 internas estão invertidas. Deixe esse meio na frente da camada de cima e gire só as terceiras camadas (3R, 3L): as wings internas voltam ao lugar e o resto do cubo continua resolvido.';

  @override
  String get stageTwoFirstLayer => 'Monte a camada de baixo';

  @override
  String get stageTwoTopColor => 'Deixe o topo de uma cor só';

  @override
  String get stageTwoFinish => 'Termine os cantos';

  @override
  String get explainTwoFirstLayer =>
      'Complete a camada de baixo: os quatro cantos combinam entre si e com as cores laterais.';

  @override
  String get explainTwoTopColor =>
      'Gire até os quatro adesivos de cima ficarem da mesma cor, sem desfazer a camada de baixo.';

  @override
  String get explainTwoFinish =>
      'Leve os últimos cantos para o lugar e termine o cubo.';

  @override
  String get tabSolve => 'Resolver';

  @override
  String get tabScan => 'Escanear';

  @override
  String get tabAcademy => 'Academia';

  @override
  String get tabTrain => 'Treinar';

  @override
  String get openCubeSolver => 'Abrir cubo 3D e solucionador';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Treino';

  @override
  String get trainSubtitle => 'Aprimore suas habilidades todos os dias.';

  @override
  String get settings => 'Configurações';

  @override
  String get settingsSoundHaptics => 'Som e vibração';

  @override
  String get settingsSoundHapticsDesc => 'Cliques e vibrações ao girar o cubo.';

  @override
  String get settingsAnimationSpeed => 'Velocidade de animação padrão';

  @override
  String get settingsAnimationSpeedDesc =>
      'A velocidade com que o cubo gira ao reproduzir movimentos.';

  @override
  String get settingsResetProgress => 'Redefinir progresso';

  @override
  String get settingsResetProgressDesc =>
      'Apaga as aulas concluídas da Academia e sua sequência diária.';

  @override
  String get resetProgressTitle => 'Redefinir todo o progresso?';

  @override
  String get resetProgressBody =>
      'Suas aulas concluídas e sua sequência diária serão apagadas. Não é possível desfazer.';

  @override
  String get resetProgressDone => 'Progresso redefinido.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get settingsPrivacyAds => 'Privacidade e anúncios';

  @override
  String get settingsPrivacyAdsDesc =>
      'Revise ou altere suas opções de consentimento de anúncios.';

  @override
  String get playbackPrevious => 'Anterior';

  @override
  String get playbackNext => 'Próximo';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Resolvido em $count movimentos!',
      one: 'Resolvido em 1 movimento!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Ajude a criar a próxima versão';

  @override
  String get feedbackBody =>
      'Quer sugerir um recurso ou influenciar a próxima versão do CubeMentor? Escreva para a gente em:';

  @override
  String get feedbackEmailCopied =>
      'Não encontramos um app de e-mail, então copiamos o endereço para a área de transferência.';

  @override
  String get adWatchToUnlock => 'Assistir anúncio';

  @override
  String get adLoading => 'Carregando um vídeo curto…';

  @override
  String get adRewardNotEarned => 'Assista ao vídeo inteiro para desbloquear.';

  @override
  String get adUnavailableFreePass =>
      'Nenhum vídeo disponível agora — desbloqueado de graça desta vez.';

  @override
  String get settingsPrivacyAdsError =>
      'Não foi possível abrir as opções de privacidade. Tente novamente mais tarde.';

  @override
  String get celebrateAnon => 'Mandou bem!';

  @override
  String get celebrateCubeSolved => 'Cubo resolvido!';

  @override
  String get celebrateDailyDone => 'Desafio diário concluído!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit movimentos',
      one: '$count / 1 movimento',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Qualquer embaralhamento pode ser resolvido em $limit movimentos ou menos',
      one: 'Qualquer embaralhamento pode ser resolvido em 1 movimento ou menos',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Agora não';

  @override
  String get settingsColorScheme => 'Esquema de cores do cubo';

  @override
  String get colorSchemeWestern => 'Ocidental';

  @override
  String get colorSchemeJapanese => 'Japonês';

  @override
  String get colorSchemeWesternDesc =>
      'Branco oposto ao amarelo, azul oposto ao verde';

  @override
  String get colorSchemeJapaneseDesc =>
      'Branco oposto ao azul, amarelo oposto ao verde';

  @override
  String dailyYourTime(String time) {
    return 'Seu tempo: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Você tem $seconds segundos para inspecionar o cubo. Toque para iniciar a contagem regressiva.';
  }

  @override
  String get timerInspectTapReady =>
      'Toque quando estiver pronto para começar a resolver';

  @override
  String timerInspectPlus2(int seconds) {
    return 'A inspeção passou de $seconds s e o cronômetro começou sozinho: penalidade de +2 s';
  }

  @override
  String timerAvgOf(int count) {
    return 'Média de $count';
  }

  @override
  String get timerAvgNote => 'As médias descartam o melhor e o pior tempo';

  @override
  String get timerPbSub => 'Melhor tempo';

  @override
  String get timerPlus2Caption => 'Penalidade de +2 s';

  @override
  String get timerDnfCaption => 'Não terminado (DNF)';

  @override
  String get timerDeleteCaption => 'Apagar esta resolução';

  @override
  String get patternBullsEye => 'Alvo';

  @override
  String get patternFramedCenter => 'Centro emoldurado';

  @override
  String get patternBlockCheckerboard => 'Xadrez em blocos';

  @override
  String get patternCubeInCubeInCube => 'Cubo dentro de cubo dentro de cubo';

  @override
  String get patternUnionJack => 'Union Jack';

  @override
  String get patternKilt => 'Kilt';

  @override
  String get patternSixTs => 'Seis T';

  @override
  String get patternTwinPeaks => 'Picos gêmeos';

  @override
  String get patternSpiral => 'Espiral';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Pontos centrais';

  @override
  String get patternStripes => 'Listras';

  @override
  String get patternAnaconda => 'Anaconda';

  @override
  String get patternZigzag => 'Zigue-zague';

  @override
  String get patternFourSpots => 'Quatro pontos';

  @override
  String get patternGreenMamba => 'Mamba verde';

  @override
  String get patternPlusMinus => 'Mais e menos';

  @override
  String guideStepCounter(int current, int total) {
    return 'Passo $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Movimento $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Movimento $current / $total';
  }

  @override
  String get dailyStep1Title => 'Passo 1: Embaralhe seu cubo';

  @override
  String get dailyStep2Title => 'Passo 2: Resolva o cubo';

  @override
  String dailyPersonalBest(String time) {
    return 'Recorde pessoal: $time';
  }

  @override
  String get dailyRecentDays => 'Dias recentes';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count dias! Você está pegando fogo!',
      one: 'Sequência de 1 dia! Você está pegando fogo!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Cubo embaralhado! Agora é só resolver';

  @override
  String get dailyCongratsTitle => 'Parabéns!';

  @override
  String dailyCongratsBody(String time) {
    return 'Você resolveu o desafio de hoje em $time.';
  }

  @override
  String get dailyCongratsDone => 'Voltar ao desafio';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count padrões',
      one: '1 padrão',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'Giro duplo · 180°';

  @override
  String get homeAcademy => 'Academia';

  @override
  String get homePatterns => 'Padrões incríveis';

  @override
  String get homePractice => 'Cronômetro e desafio diário';

  @override
  String get homeTapToPlay => 'Toque no cubo para jogar em 3D';

  @override
  String get homeScanSolveDesc => 'Câmera ou entrada manual';

  @override
  String get homeAcademyDesc => 'Aulas passo a passo';

  @override
  String get homePatternsDesc => 'Padrões 3D incríveis';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'O desafio de hoje te espera';

  @override
  String get scanChoiceSubtitle => 'Como você quer começar?';

  @override
  String get scanChoiceCamera => 'Escanear com a câmera';

  @override
  String get scanChoiceCameraDesc =>
      'Mostre cada face para a câmera e receba a solução.';

  @override
  String get academyAllSizes => 'Todos os tamanhos';

  @override
  String homeAcademyProgress(int done, int total) {
    return '$done / $total aulas concluídas';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total concluídas';
  }

  @override
  String get lessonStageConcept => 'Conceito';

  @override
  String get lessonStageExamples => 'Exemplos';

  @override
  String get lessonStagePractice => 'Prática';

  @override
  String get lessonStageNext => 'Você conseguiu!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Etapa $index de $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Exemplo $index de $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Prática $index de $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Siga direto para $lesson.';
  }

  @override
  String get lessonFreePractice => 'Prática livre';

  @override
  String freePracticeBanner(String topic) {
    return 'Pratique à vontade: resolva o cubo do começo até $topic!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Gire a face do centro $face como a seta mostra. O centro fica parado; só as peças em volta dele se movem.';
  }

  @override
  String cueTrigger(String front) {
    return 'Gatilho da mão direita, com o $front virado para você: face direita para cima, topo para a esquerda, face direita para baixo, topo de volta para a direita.';
  }

  @override
  String get cueTriggerBack =>
      'O sexto gatilho seguido devolve o cubo exatamente como estava. Seis é o número mágico!';

  @override
  String cueSliceInner(String face) {
    return 'Gire só a camada interna ao lado da face $face. A face em si fica parada, então os centros se separam.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Um giro duplo: a face $face e a camada interna ao lado giram juntas, como uma camada grossa só.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Gire o cubo inteiro para o centro $top ficar em cima e o centro $front virado para você.';
  }

  @override
  String get cueTurnTop =>
      'Gire só a camada de cima, como a seta mostra, para preparar o próximo algoritmo.';

  @override
  String get cueAlignTop =>
      'Último movimento: gire a camada de cima para alinhar as cores. Pronto!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'O meio $piece está na camada de cima. Gire o topo até ele ficar bem em cima do centro $center e depois gire essa face duas vezes para descê-lo.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'O meio $piece está preso na camada do meio. Suba-o, alinhe-o em cima do centro $center e desça-o.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'O meio $piece está no lugar, mas invertido: o branco olha para o lado. Tire-o e suba com o branco para cima; depois desça-o junto ao centro $center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'No estilo CFOP, a base também pode girar. Desça o meio $piece e gire a base para alinhá-lo com o centro $center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Gire o topo até a quina $piece ficar bem em cima do lugar dela, entre os lados $a e $b. Repita o gatilho da mão direita até ela entrar na posição certa.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'A quina $piece está no lugar, mas girada. Um gatilho tira ela (uma quina amarela entra no lugar); continue repetindo sobre o mesmo lugar até ela voltar com o branco para baixo. Não gire o cubo para correr atrás dela.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Gire o topo até o meio $piece ficar alinhado com o centro $a e depois mande-o para baixo à direita, no espaço entre $a e $b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Gire o topo até o meio $piece ficar alinhado com o centro $a e depois mande-o para baixo à esquerda, no espaço entre $a e $b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'O meio $piece está no lugar, mas invertido. Encaixe ali um meio amarelo para empurrá-lo para cima e depois encaixe-o de novo entre $a e $b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Uma linha amarela: gire o topo para ela ir da esquerda para a direita, mantenha o $front virado para você e faça o algoritmo da cruz amarela.';
  }

  @override
  String cueYellowL(String front) {
    return 'Um L amarelo: gire o topo para o L apontar para trás à esquerda, mantenha o $front virado para você e faça o algoritmo. Ele vira uma linha.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Só o centro é amarelo: um ponto. Aplique o algoritmo uma vez com o $front virado para você para obter um L. Um ponto pode levar três rodadas, então continue.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Gire o topo até o meio $piece combinar com o centro $center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Dois meios certos estão atrás e à direita. Com o $front virado para você, faça a troca: os meios da frente e da esquerda trocam de lugar.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Os meios certos estão um de frente para o outro. Faça a troca uma vez com o $front virado para você; depois dois vizinhos combinam.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'A quina $piece já está no lugar dela. Mantenha-a na frente à direita, com o $front virado para você, e faça o ciclo das outras três quinas.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Nenhuma quina amarela está no lugar ainda. Faça um ciclo com o $front virado para você; depois uma quina fica no lugar.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Gire a quina $piece na frente à direita: repita o gatilho de baixo de dois em dois até o amarelo dela ficar para cima. As camadas de baixo parecem bagunçadas; elas voltam com a última quina!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Desta vez a quina $piece precisa de quatro gatilhos. Continue: o amarelo sempre sobe depois de dois ou quatro.';
  }

  @override
  String get cueTwistNext =>
      'Gire só a camada de cima para trazer a próxima quina torcida para a frente à direita. Não gire o cubo inteiro agora!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Junte a quina $piece com o meio $edge em cima e depois insira o par no espaço entre $a e $b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'A quina $piece está presa no lugar dela com o meio errado. Tire-a para cima primeiro, depois forme o par e insira.';
  }

  @override
  String cueOllSune(String front) {
    return 'Com o $front virado para você, faça o Sune para virar as quinas amarelas para cima.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Desta vez um Sune não bastou. Gire o topo e faça o Sune de novo, com o $front virado para você.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Duas quinas precisam trocar. Deixe o par igual (os \"faróis\") à esquerda, com o $front virado para você, e faça a T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'As quinas estão prontas. Deixe o meio $piece atrás e faça o ciclo dos outros três meios com a U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'Nenhum meio de cima combina com o centro ainda. Faça a U-perm uma vez de qualquer lado; depois um combina.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Duas quinas vizinhas de cima precisam trocar. Deixe o par igual à esquerda, com o $front virado para você, e faça a troca.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'As duas quinas a trocar estão na diagonal. Faça a troca diagonal com o $front virado para você.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Leve para casa a peça de centro $color perdida com o 3-ciclo de centros: camada, topo, camada e depois tudo de volta.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Uma barra inteira de peças de centro $color está na face errada. Levante-a com a camada, gire o topo e leve-a de volta para casa.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Junte as duas peças do meio $piece: alinhe-as, gire a camada, troque um meio não pareado com os movimentos da mão direita e volte a camada.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Os últimos meios: pareie o meio $piece com o algoritmo dos dois últimos meios, que mantém todos os meios prontos intactos.';
  }

  @override
  String cueParityOll(String front) {
    return 'Paridade de OLL: um meio de cima está invertido, o que nunca acontece num 3×3. Deixe-o na frente, com o $front virado para você, e aplique a correção de paridade antes de qualquer OLL normal.';
  }

  @override
  String get cueParityPll =>
      'Paridade de PLL: dois meios de cima estão trocados, o que nunca acontece num 3×3. Deixe-os na frente e atrás, aplique a troca de paridade e alinhe o topo.';

  @override
  String cueParityFive(String front) {
    return 'Paridade de meios: as duas wings externas de um meio estão trocadas, a única paridade do 5×5. Deixe esse meio na frente, com o $front virado para você, e aplique a correção uma vez.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Paridade das wings internas: só as 2 wings internas do meio de cima estão invertidas. Deixe-o na frente, com o $front virado para você, e gire só as terceiras camadas.';
  }

  @override
  String get wingRuleAllFour => 'As 4 wings invertidas';

  @override
  String get wingRuleAllFourFix => 'Paridade de OLL de 3 camadas (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Só as 2 wings internas invertidas';

  @override
  String get wingRuleInnerTwoFix => 'Paridade das wings internas (3R)';

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingNext => 'Próximo';

  @override
  String get onboardingStart => 'Começar';

  @override
  String get onboardingWhatTitle => 'Seu cubo, resolvido em segundos.';

  @override
  String get onboardingWhatBody =>
      'Resolva, aprenda e jogue com cubos de 2×2 a 6×6.';

  @override
  String get onboardingScanTitle => 'Aponte, escaneie, pronto!';

  @override
  String get onboardingScanBody => 'Aponte a câmera e siga a solução em 3D.';

  @override
  String get onboardingLearnTitle => 'Aprenda na Academia';

  @override
  String get onboardingLearnBody =>
      'Aulas curtas levam você do zero ao cubo resolvido.';

  @override
  String get scanChoiceManualDesc =>
      'Insira as cores de cada face, adesivo por adesivo.';

  @override
  String get scanChoiceManual => 'Inserir cores manualmente';

  @override
  String get scanTryAgain => 'Tentar de novo';

  @override
  String get scanEditManually => 'Corrigir cores manualmente';

  @override
  String get crownExplain =>
      'Uma camada é uma fatia horizontal do cubo: a primeira camada é a branca embaixo, a segunda é a camada do meio e a terceira é a amarela em cima.';

  @override
  String get lessonObjectiveHeading => 'Sua missão';

  @override
  String get dirRowTop => 'Fileira de cima da face da frente';

  @override
  String get dirRowBottom => 'Fileira de baixo da face da frente';

  @override
  String get dirColumnRight => 'Coluna direita da face da frente';

  @override
  String get dirColumnLeft => 'Coluna esquerda da face da frente';

  @override
  String get solveChoiceTitle => 'Como você quer resolver?';

  @override
  String get solveChoiceFastDesc =>
      'A solução mais curta, movimento por movimento.';

  @override
  String get solveChoiceGuidedDesc =>
      'Aprenda o método de camadas passo a passo.';

  @override
  String get guidedSolvedTitle => 'Resolvido!';

  @override
  String get guidedSolvedBody =>
      'Você seguiu todos os passos e resolveu o cubo.';

  @override
  String get solveAgain => 'Resolver de novo';

  @override
  String get backToHome => 'Voltar ao início';

  @override
  String get dailyStatTime => 'Tempo de hoje';

  @override
  String get dailyStatBest => 'Recorde pessoal';

  @override
  String get dailyStatStreak => 'Sequência atual';

  @override
  String get dailyStatBestStreak => 'Melhor sequência';

  @override
  String get privacyPolicyTitle => 'Política de privacidade';

  @override
  String get settingsPrivacyPolicyDesc =>
      'O que o CubeMentor guarda e o que os anúncios usam.';

  @override
  String get privacyIntro =>
      'O CubeMentor funciona sem conta e sem servidores próprios. Esta página explica o que fica no seu dispositivo e o que nosso parceiro de anúncios usa.';

  @override
  String get privacyDataTitle => 'Seus dados ficam no seu dispositivo';

  @override
  String get privacyDataBody =>
      'Seu idioma, configurações, progresso nas lições, tempos e sequência diária ficam salvos apenas neste dispositivo. Não temos servidores, então nunca os recebemos. Desinstalar o app apaga tudo.';

  @override
  String get privacyCameraTitle => 'Câmera';

  @override
  String get privacyCameraBody =>
      'A câmera só é usada enquanto você escaneia um cubo. As imagens são analisadas no seu dispositivo para ler as cores dos adesivos; nenhuma foto ou vídeo é salvo ou enviado.';

  @override
  String get privacyAdsTitle => 'Anúncios';

  @override
  String get privacyAdsBody =>
      'O app mostra anúncios do Google AdMob. O Google pode usar identificadores do dispositivo e dados de interação com anúncios para exibi-los e medi-los, conforme descrito na política de privacidade do Google. Onde a lei exige, pedimos seu consentimento antes, e você pode alterá-lo nas Configurações.';

  @override
  String get privacyContactTitle => 'Contato';

  @override
  String privacyContactBody(String email) {
    return 'Dúvidas sobre privacidade? Escreva para $email.';
  }

  @override
  String get scanTurnLeftShort => 'Gire para a esquerda';

  @override
  String get scanTurnRightShort => 'Gire para a direita';

  @override
  String get scanTurnDownShort => 'Gire para baixo';

  @override
  String get scanTurnUpShort => 'Gire para cima';

  @override
  String get scanFlipCube => 'Vire o cubo de cabeça para baixo (180°)';

  @override
  String get scanHoldStill => 'Não mexa…';

  @override
  String get scanCaptured => 'Capturada!';

  @override
  String get scanSameFace => 'Esta face já foi escaneada';

  @override
  String get scanPreviewBadge =>
      'Prévia · as cores finais são conferidas após as 6 faces';

  @override
  String get scanRescanThisFace => 'Escanear esta face de novo';

  @override
  String get scanStartOverTitle => 'Recomeçar?';

  @override
  String get scanStartOverBody =>
      'Isso apaga as 6 faces escaneadas. Para corrigir uma face, é só escaneá-la de novo.';

  @override
  String get scanZoomHint =>
      'Toque em uma face para ampliá-la e corrigir as cores';

  @override
  String get scanFaceEditorDone => 'Concluído';

  @override
  String get scanReportInaccurate => 'Relatar escaneamento incorreto';

  @override
  String get scanReportSaved =>
      'Escaneamento salvo neste dispositivo para ajudar a melhorar o scanner.';

  @override
  String get scanReportCopy => 'Copiar';

  @override
  String get scanReportCopied => 'Dados do escaneamento copiados';

  @override
  String get scanReportFailed => 'Não foi possível salvar o escaneamento.';

  @override
  String get scanIssueInnerCenters =>
      'Alguns adesivos de centro parecem errados: cada cor precisa do mesmo número de centros.';

  @override
  String get scanIssueEdges =>
      'Confira os adesivos de meio piscando: as cores não combinam.';

  @override
  String solveTitle(int size) {
    return 'Resolver $size×$size';
  }

  @override
  String get resetView => 'Redefinir visão';

  @override
  String get holdTitle => 'Segure o cubo assim';

  @override
  String get holdFlipBack =>
      'A última face que você escaneou foi a de baixo. Incline o topo na sua direção uma vez, para que a primeira face escaneada fique de frente para você de novo.';

  @override
  String get holdPromptScanned =>
      'Segure o cubo como quando escaneou a primeira face: essa face de frente para você e a mesma face em cima.';

  @override
  String get holdReady => 'Pronto, vamos resolver';

  @override
  String get timerNewScramble => 'Novo embaralhamento';

  @override
  String get introDetailsToggle => 'Como funciona';

  @override
  String get glossaryDaisy =>
      'Margarida = o centro amarelo com os quatro meios brancos em volta, como uma flor.';

  @override
  String get glossaryPetal =>
      'Pétala = um desses meios brancos, com o adesivo branco virado para cima.';

  @override
  String get glossarySune =>
      'Sune = o nome de um algoritmo curto de 7 movimentos que gira os cantos de cima até a face de cima ficar toda amarela.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = algoritmos que trocam o lugar de peças de cima; a letra lembra o formato da troca.';

  @override
  String get glossaryHeadlights =>
      'Faróis = dois adesivos da mesma cor lado a lado em um lado da camada de cima, como os dois faróis de um carro.';

  @override
  String get glossaryParity =>
      'Paridade = um caso que um 3×3 nunca tem, como um único meio virado. Não é erro seu: um algoritmo especial resolve.';

  @override
  String get glossaryOllPll =>
      'OLL = deixar a face de cima toda amarela. PLL = depois levar as peças de cima para o lugar delas.';

  @override
  String get glossaryF2l =>
      'F2L = as duas primeiras camadas: cada canto branco entra junto com o seu meio.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Movimento $current de $total';
  }

  @override
  String get patternSuperflipSub => 'Todos os meios virados';

  @override
  String get settingsDailyReminder => 'Lembrete diário';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Um aviso às $time se o desafio de hoje ainda estiver pendente';
  }

  @override
  String reminderEnabled(String time) {
    return 'Lembrete definido para $time todos os dias';
  }

  @override
  String get reminderPermissionDenied =>
      'As notificações estão bloqueadas. Permita-as para o CubeMentor nas configurações do celular para receber o lembrete.';

  @override
  String get reminderChannelName => 'Lembrete do desafio diário';

  @override
  String get reminderNotificationTitle => 'Seu desafio diário está esperando';

  @override
  String get reminderNotificationBody =>
      'Um novo embaralhamento está pronto. Alguns minutos mantêm sua sequência!';

  @override
  String dailyReminderOffer(String time) {
    return 'Quer um lembrete às $time para o desafio de amanhã?';
  }

  @override
  String get dailyReminderOfferAction => 'Me lembre';

  @override
  String get privacyRemindersTitle => 'Lembretes';

  @override
  String get privacyRemindersBody =>
      'O lembrete diário fica desligado, a menos que você o ative. Ele é agendado pelo sistema no seu aparelho; nada é enviado para nós nem para ninguém. Você pode desligá-lo nas Configurações a qualquer momento.';

  @override
  String get privacyDiagnosticsTitle => 'Relatórios de falhas';

  @override
  String get privacyDiagnosticsBody =>
      'O app não tem nenhum serviço próprio de relatórios de falhas. Se você permitiu que o celular compartilhe dados de uso e diagnóstico com o Google, o Google Play pode receber relatórios de falhas e desempenho conforme a política dele; nós só os vemos como estatísticas agregadas.';

  @override
  String get patternPlaySteps => 'Reproduzir passo a passo';

  @override
  String get patternPreviewHint =>
      'Arraste para girar o padrão e ver todos os lados';

  @override
  String get scanPaintHint =>
      'Escolha uma cor abaixo e toque nos adesivos para pintá-los · Toque e segure uma face para vê-la de perto';

  @override
  String get scanFaceEditorHint =>
      'Toque em um adesivo para pintá-lo · As faixas ao redor mostram as faces vizinhas';

  @override
  String get scanFriendlyRetry =>
      'Não deu certo? Sem problemas, tente escanear de novo';

  @override
  String get scanScanAgain => 'Escanear de novo';

  @override
  String get solveSomethingWrong => 'Algo deu errado?';

  @override
  String get solveRescanBody =>
      'Começou e algo se embaralhou? Escaneie de novo e você terá uma solução ainda mais curta!';

  @override
  String get solveRescanNow => 'Escanear agora';

  @override
  String get solveKeepGoing => 'Continuar';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Resolvido em $count movimentos!',
      one: 'Resolvido em 1 movimento!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Padrão pronto em $count movimentos!',
      one: 'Padrão pronto em 1 movimento!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'Lindo! Gire seu cubo e admire de todos os lados.';

  @override
  String get solvedCelebrationBody =>
      'Mandou bem! Cada face voltou a ter uma só cor.';

  @override
  String get celebrationContinue => 'Demais!';

  @override
  String get homePlay3d => 'Jogar em 3D';

  @override
  String get infoMore => 'Saiba mais';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Liberando mais $count lições e padrões grátis…',
      one: 'Liberando mais 1 lição ou padrão grátis…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Em cima: $top · Frente: $front';
  }

  @override
  String get chunkTopTurn => 'Gire a camada de cima';

  @override
  String get chunkCubeTurn => 'Gire o cubo inteiro';

  @override
  String get chunkRightTrigger => 'Gancho direito';

  @override
  String get chunkLeftTrigger => 'Gancho esquerdo';

  @override
  String get chunkDownTrigger => 'Torce-quinas';

  @override
  String get chunkTuckIn => 'Encaixar a peça';

  @override
  String get chunkHalfTurn => 'Giro duplo';

  @override
  String get chunkYellowCross => 'Faz-cruz';

  @override
  String get chunkSune => 'Giro do peixe';

  @override
  String get chunkEdgeSwap => 'Troca-meios';

  @override
  String get chunkCornerCycle => 'Carrossel de quinas';

  @override
  String get chunkEdgeRight => 'Deslizar para a direita';

  @override
  String get chunkEdgeLeft => 'Deslizar para a esquerda';

  @override
  String get chunkTPerm => 'Interruptor T';

  @override
  String get chunkUPerm => 'Carrossel de meios';

  @override
  String get chunkYPerm => 'Salto na diagonal';

  @override
  String get chunkCenterCycle => 'Dança dos centros';

  @override
  String get chunkCenterBar => 'Desliza a barra';

  @override
  String get chunkEdgePair => 'Zíper dos meios';

  @override
  String get chunkEdgeLast => 'Zíper final';

  @override
  String get chunkParity => 'Correção de meio virado';

  @override
  String get chunkPllParity => 'Correção da troca de meios';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index de $count';
  }

  @override
  String get capCubeTurn =>
      'Gire o cubo inteiro como a seta mostra: as camadas ficam como estão.';

  @override
  String get capTopTurn =>
      'Gire só a camada de cima para preparar o próximo movimento.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Gire só a camada de cima até o meio $piece ficar bem em cima do centro $center.';
  }

  @override
  String capCrossDrop(String center) {
    return 'Gire o lado $center duas vezes: o meio desce ao lado do centro branco.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Lugar errado! Gire esse lado duas vezes para levar o meio $piece para cima.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Leve o meio $piece para cima: lado para cima, gira o topo, lado para baixo.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'O meio $piece está invertido. Gire a frente uma vez para tirá-lo.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Gire só o topo até o meio $piece ficar em cima à direita, com o adesivo branco virado para a direita.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Desça o lado direito: o meio vai para o lado do centro $center.';
  }

  @override
  String get capCrossSideIn =>
      'Gire a frente uma vez: o meio entra, com o branco virado para baixo.';

  @override
  String get capCrossSideRestore =>
      'Suba o lado direito de volta para as peças já colocadas voltarem ao lugar.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Gire só a camada de cima até a quina $piece ficar sobre o seu lugar, entre $a e $b.';
  }

  @override
  String get capCornerTuck =>
      'Encaixe: lado direito para cima, topo de lado, lado direito para baixo. O branco fica embaixo.';

  @override
  String get capCornerRepeat =>
      'O mesmo gatilho de novo: cada um gira um pouco a quina. Mantenha o lugar na frente à direita.';

  @override
  String capCornerPop(String piece) {
    return 'A quina $piece está presa no lugar. Este primeiro gatilho a leva para cima.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Último gatilho: a quina $piece entra com o branco para baixo!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Gire só a camada de cima até a cor da frente do meio $piece combinar com o centro $center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Parte 1: afaste o meio $piece e leve a quina do lugar para cima.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Parte 2: traga a quina de volta e o meio entra no lugar $a-$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'O meio $piece está preso no lugar. Coloque qualquer meio de cima ali para empurrá-lo para fora.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Agora o meio $piece está em cima: alinhe e encaixe como antes.';
  }

  @override
  String get capYellowAimL =>
      'Gire só a camada de cima para o L amarelo apontar para trás à esquerda.';

  @override
  String get capYellowAimLine =>
      'Gire só a camada de cima para a linha amarela ir da esquerda para a direita.';

  @override
  String get capYellowDot =>
      'Ponto: só o centro amarelo. Uma rodada vira um L.';

  @override
  String get capYellowL => 'Formato de L: esta rodada vira uma linha.';

  @override
  String get capYellowLine =>
      'Linha: mais uma rodada e a cruz amarela fica pronta!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Gire só a camada de cima até dois meios combinarem, como o meio $piece com $center. Dois combinam, isso!';
  }

  @override
  String get capEdgesSwap =>
      'Os meios de trás e da direita já combinam: a troca muda o da frente com o da esquerda.';

  @override
  String get capEdgesOpposite =>
      'Só meios opostos combinam. Troque uma vez daqui e depois dois vizinhos vão combinar.';

  @override
  String capCornersHome(String piece) {
    return 'A quina $piece já está no lugar. Mantenha-a na frente à direita enquanto as outras três se movem.';
  }

  @override
  String get capCornersNone =>
      'Nenhuma quina amarela está no lugar ainda. Um ciclo daqui coloca uma.';

  @override
  String capTwist(String piece) {
    return 'Gatilho de baixo, duas vezes: a quina $piece gira um passo. Repita em pares até o amarelo ficar em cima.';
  }

  @override
  String get capTwistKeepGoing =>
      'Continue! Embaixo parece bagunçado agora; se arruma sozinho com a última quina.';

  @override
  String get capTwistDone => 'O amarelo está em cima: esta quina está pronta!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'O meio $piece está embaixo, mas no lugar errado. Leve-o para cima, alinhe sobre o centro $center e desça-o.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'O meio $piece está em cima, mas o branco está virado de lado. Leve-o para cima à direita e depois direita para baixo, frente, direita para cima: ele entra ao lado do centro $center.';
  }

  @override
  String get stepCrossWrongSlot => 'Meio no lugar errado';

  @override
  String get stepCrossFlipped => 'Meio invertido no lugar';

  @override
  String get stepCrossTopSide => 'Branco virado de lado';

  @override
  String get stepCrossTopSideBody =>
      'Um meio branco em cima com o adesivo branco virado de lado ficaria invertido com um giro duplo. Em vez disso, deixe na frente o centro da outra cor dele e gire o topo até o meio ficar em cima à direita, com o branco virado para a direita. Depois desça o lado direito, gire a frente uma vez e suba o lado direito de volta.';

  @override
  String get stepCornersFacing => 'Branco virado para você';

  @override
  String get stepCornersStuck => 'Quina presa embaixo';

  @override
  String get stepMiddleStuck => 'Meio preso no lugar';

  @override
  String get stepYellowLine => 'Caso: linha';

  @override
  String get stepYellowL => 'Caso: formato de L';

  @override
  String get stepYellowDot => 'Caso: ponto';

  @override
  String get stepEdgesAdjacent => 'Dois vizinhos combinam';

  @override
  String get stepEdgesOpposite => 'Meios opostos combinam';

  @override
  String get stepCornersTwice => 'Ciclo duas vezes';

  @override
  String get stepCornersNoneHome => 'Nenhuma quina no lugar';

  @override
  String get stepTwistMore => 'Uma quina que precisa de quatro';

  @override
  String get stepTwoSuneTwice => 'Uma quina em cima, espelhada';

  @override
  String get lessonChallengeTitle => 'Desafio no cubo de verdade';

  @override
  String lessonChallenge(String stage) {
    return 'Embaralhe o seu cubo e resolva até “$stage” 5 vezes antes da próxima aula!';
  }

  @override
  String get lessonChallengeIntro =>
      'Pegue o seu cubo e faça cada movimento desta aula 5 vezes, até suas mãos decorarem.';

  @override
  String get lessonChallengeScan => 'Escanear meu cubo de verdade';

  @override
  String get lessonChallengeOnScreen => 'Cubo embaralhado na tela';

  @override
  String get lessonShowWord => 'Mostrar as palavras novas';

  @override
  String get introAlgorithmsHeading => 'Algoritmos desta lição';

  @override
  String get lessonReplay => 'Repetir aula';

  @override
  String get cubeSecretsTitle => 'Segredos do cubo';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count descobertos',
      one: '1 descoberto',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Cada vídeo que você assiste até o fim no CubeMentor revela um novo segredo do cubo. Quantos você vai descobrir?';

  @override
  String get cubeSecretsCompare =>
      'Compare com seus amigos: talvez eles já tenham descoberto mais segredos que você, e você pode espiar os deles!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Segredo #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Próximo segredo: #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'Tem um segredo novo escondido aqui, esperando para ser revelado.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Assista a um vídeo para revelar o segredo #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Segredo desbloqueado! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Que demais! Por ter assistido, você acabou de desbloquear um novo segredo do cubo!';

  @override
  String get cubeSecretsAwesome => 'Incrível!';

  @override
  String get cubeSecretsNoVideo =>
      'Nenhum vídeo disponível agora. Tente de novo daqui a pouco!';

  @override
  String get cubeSecretsAllFound =>
      'Por enquanto você descobriu todos os segredos. Continue girando!';

  @override
  String get cubeSecret1 =>
      'Um cubo 3×3 pode ser embaralhado de 43.252.003.274.489.856.000 maneiras diferentes. Ver uma por segundo levaria cerca de 1,4 trilhão de anos: umas 100 vezes a idade do universo!';

  @override
  String get cubeSecret2 =>
      'Qualquer 3×3 embaralhado pode ser resolvido em 20 movimentos ou menos. Provar isso, em 2010, exigiu computadores cedidos pelo Google e cerca de 35 anos de tempo de processamento!';

  @override
  String get cubeSecret3 =>
      'Em 2024, um robô construído por engenheiros da Mitsubishi Electric resolveu um cubo em 0,305 segundo: mais ou menos o tempo de um piscar de olhos!';

  @override
  String get cubeSecret4 =>
      'Ernő Rubik, o inventor do cubo, precisou de mais de um mês para resolver seu próprio quebra-cabeça pela primeira vez.';

  @override
  String get cubeSecret5 =>
      'Repita qualquer sequência de movimentos várias e várias vezes e o cubo sempre volta a ficar resolvido. A sequência mais longa precisa de no máximo 1.260 repetições!';

  @override
  String get cubeSecret6 =>
      'Os melhores cubistas de olhos vendados memorizam mais de 60 cubos embaralhados, colocam a venda e resolvem todos em menos de uma hora.';

  @override
  String get cubeSecret7 =>
      'Desmonte um cubo e encaixe as peças de volta ao acaso: só 1 vez em 12 ainda vai dar para resolver.';

  @override
  String get cubeSecret8 =>
      'Só cerca de 490 milhões de posições precisam mesmo dos 20 movimentos. De um total de 43 quintilhões, é mais ou menos 1 em cada 90 bilhões!';

  @override
  String get cubeSecret9 =>
      'Em 2019, uma mão robótica treinada pela OpenAI aprendeu a resolver um cubo com uma mão só, mesmo usando uma luva de borracha ou sendo cutucada por uma girafa de brinquedo!';

  @override
  String get cubeSecret10 =>
      'Em 1981, Patrick Bossert, de 12 anos, escreveu um livro sobre como resolver o cubo, que vendeu mais de um milhão de cópias!';

  @override
  String get cubeSecret11 =>
      'Faça R U R\' U\' seis vezes seguidas e o cubo volta exatamente para onde começou. Teste agora!';

  @override
  String get cubeSecret12 =>
      'Em 2019, uma IA chamada DeepCubeA aprendeu sozinha a resolver o cubo, sem nenhuma dica humana, e muitas vezes encontrava a solução mais curta possível.';

  @override
  String get cubeSecret13 =>
      'Em 2023, Max Park resolveu um 3×3 em 3,13 segundos em uma competição oficial. Os melhores do mundo já precisam de só uns 3 segundos!';

  @override
  String get cubeSecret14 =>
      'No \"superflip\", todas as arestas estão viradas e todo o resto parece resolvido. Em 1995, foi a primeira posição que se provou precisar dos 20 movimentos.';

  @override
  String get cubeSecret15 =>
      'Em 2015, Lucas Etter, de 14 anos, foi a primeira pessoa a resolver um cubo em menos de 5 segundos em competição: 4,90!';

  @override
  String get cubeSecret16 =>
      'O Masterpiece Cube, feito em 1995 com ouro de verdade e 185 quilates de pedras preciosas, foi avaliado em 1,5 milhão de dólares.';

  @override
  String get cubeSecret17 =>
      'Em 1981, os matemáticos só conseguiam provar que qualquer cubo podia ser resolvido em 52 movimentos. Foram precisos quase mais 30 anos para baixar esse número para 20.';

  @override
  String get cubeSecret18 =>
      'Em 2014, o CubeStormer 3, um robô feito com peças de LEGO e um smartphone, resolveu um cubo em 3,253 segundos.';

  @override
  String get cubeSecret19 =>
      'Em 2017, o criador de quebra-cabeças francês Grégoire Pfennig construiu um cubo 33×33×33 que funciona, com mais de 6 mil peças!';

  @override
  String get cubeSecret20 =>
      'Ernő Rubik construiu o primeiro cubo em 1974, de madeira, para ajudar seus alunos de design a entender como os objetos se movem em 3D.';

  @override
  String get cubeSecret21 =>
      'O primeiro Campeonato Mundial, em Budapeste, em 1982, foi vencido com um tempo de 22,95 segundos. Hoje milhares de crianças fazem melhor.';

  @override
  String get cubeSecret22 =>
      'Já teve cubista resolvendo cubos debaixo d\'água em um fôlego só, e o Guinness World Records registra quem resolve mais.';

  @override
  String get cubeSecret23 =>
      'O cubista chinês Que Jianyu bateu um recorde do Guinness ao resolver três cubos enquanto fazia malabarismo com eles!';

  @override
  String get cubeSecret24 =>
      'Tony Fisher construiu um 3×3 gigante com mais de 1,5 metro de lado, e ele gira de verdade!';

  @override
  String get cubeSecret25 =>
      'Resolver com os pés foi uma modalidade oficial até 2019, e os melhores terminavam em menos de 20 segundos!';

  @override
  String get cubeSecret26 =>
      'Se alguém torcer um único canto no lugar, o cubo nunca mais pode ser resolvido, não importa quantos movimentos você tente.';

  @override
  String get cubeSecret27 =>
      'Em um 3×3, nunca dá para trocar só duas peças e deixar todo o resto igual: as trocas sempre vêm em pares.';

  @override
  String get cubeSecret28 =>
      'No filme \"À Procura da Felicidade\" (2006), o personagem de Will Smith impressiona seu futuro chefe resolvendo um cubo durante uma corrida de táxi.';

  @override
  String get cubeSecret29 =>
      'No filme WALL-E (2008), da Pixar, o robozinho mostra um cubo para EVA, e ela resolve em um instante.';

  @override
  String get cubeSecret30 =>
      'Em 2014, o Google comemorou os 40 anos do cubo com um Doodle que dava para girar e jogar de verdade.';

  @override
  String get cubeSecret31 =>
      'Jessica Fridrich, que tornou famoso o método de velocidade mais popular, é professora universitária e estuda mensagens escondidas em imagens digitais.';

  @override
  String get cubeSecret32 =>
      'Em 1976, Terutoshi Ishige patenteou no Japão um cubo quase idêntico, inventado totalmente por conta própria.';

  @override
  String get cubeSecret33 =>
      'Já em 1972, antes de o 3×3 existir, Larry Nichols patenteou um quebra-cabeça 2×2 com peças presas por ímãs.';

  @override
  String get cubeSecret34 =>
      'Na modalidade de menos movimentos, os cubistas têm uma hora, papel e caneta para achar a solução mais curta que conseguirem. O recorde é de apenas 16 movimentos!';

  @override
  String get cubeSecret35 =>
      'A maioria dos cubos embaralhados ao acaso tem uma solução mais curta de exatamente 18 movimentos.';

  @override
  String get cubeSecret36 =>
      'Se você contar só quartos de volta, em que meia volta vale dois movimentos, qualquer cubo pode ser resolvido em 26 movimentos. Isso foi provado em 2014.';

  @override
  String get cubeSecret37 =>
      'Um cubo 4×4 tem cerca de 7,4 × 10^45 posições: um número com 46 dígitos!';

  @override
  String get cubeSecret38 =>
      'O 7×7, o maior cubo das competições oficiais, tem tantas posições que o número tem 161 dígitos.';

  @override
  String get cubeSecret39 =>
      'Em 2013, Mats Valk foi a primeira pessoa a baixar dos 6 segundos em competição, com 5,55.';

  @override
  String get cubeSecret40 =>
      'Em 2018, Yusheng Du resolveu um cubo em 3,47 segundos, e esse recorde mundial durou quase cinco anos.';

  @override
  String get cubeSecret41 =>
      'O recorde mundial do 2×2 já caiu para menos de meio segundo. Piscou, perdeu!';

  @override
  String get cubeSecret42 =>
      'Os melhores de olhos vendados memorizam e resolvem um 3×3 em menos de 15 segundos no total, contando a memorização!';

  @override
  String get cubeSecret43 =>
      'Quem resolve de olhos vendados transforma as peças em letras e as letras em palavras e histórias malucas, para lembrar do cubo inteiro.';

  @override
  String get cubeSecret44 =>
      'Em 2016, o robô Sub1 Reloaded foi a primeira máquina a resolver um cubo em menos de um segundo: 0,637!';

  @override
  String get cubeSecret45 =>
      'Em 2018, dois estudantes do MIT construíram um robô que resolveu um cubo em 0,38 segundo.';

  @override
  String get cubeSecret46 =>
      'Oskar van Deventer projetou em 2011 um cubo 17×17×17 que funciona, impresso peça por peça em uma impressora 3D.';

  @override
  String get cubeSecret47 =>
      'Quando a imagem dos centros também conta, um 3×3 tem 2.048 vezes mais posições do que um normal.';

  @override
  String get cubeSecret48 =>
      'O Megaminx tem 12 faces e cerca de 10^68 posições: um número com 69 dígitos.';

  @override
  String get cubeSecret49 =>
      'Um cubo 2×2 tem 3.674.160 posições, e todas podem ser resolvidas em 11 movimentos ou menos.';

  @override
  String get cubeSecret50 =>
      'Os matemáticos usam o cubo para ensinar \"teoria dos grupos\", uma parte da matemática sobre movimentos que podem ser combinados e desfeitos.';

  @override
  String get cubeSecret51 =>
      'A partir de um cubo resolvido há 18 movimentos diferentes, e depois de apenas dois já existem 243 posições diferentes.';

  @override
  String get cubeSecret52 =>
      'Virar uma única aresta no lugar também deixa um 3×3 impossível de resolver, até você virar de volta.';

  @override
  String get cubeSecret53 =>
      'Um 4×4 não tem centros fixos. É por isso que os cubos grandes têm \"paridade\": casos estranhos que nunca acontecem em um 3×3.';

  @override
  String get cubeSecret54 =>
      'Em um 3×3, os centros nunca trocam de lugar entre si. É por isso que o branco fica sempre oposto ao amarelo em um cubo padrão.';

  @override
  String get cubeSecret55 =>
      'O documentário da Netflix \"The Speed Cubers\" (2020) conta a história da amizade entre os campeões Feliks Zemdegs e Max Park.';

  @override
  String get cubeSecret56 =>
      'O cubista australiano Feliks Zemdegs bateu recordes mundiais de 3×3 várias e várias vezes durante a década de 2010.';

  @override
  String get cubeSecret57 =>
      'O cubo foi colocado à venda pela primeira vez na Hungria, em 1977, com o nome \"Cubo Mágico\".';

  @override
  String get cubeSecret58 =>
      'O cubo chegou às lojas do mundo todo em 1980 e, desde então, centenas de milhões foram vendidos: é um dos brinquedos mais vendidos de todos os tempos.';

  @override
  String get cubeSecret59 =>
      'Em 1983, o cubo até estrelou seu próprio desenho animado das manhãs de sábado, como um cubo mágico com rosto.';

  @override
  String get cubeSecret60 =>
      'O cubo faz parte da coleção de design do Museu de Arte Moderna de Nova York.';

  @override
  String get cubeSecret61 =>
      'A World Cube Association, que organiza as competições oficiais, foi fundada em 2004. Desde então, centenas de milhares de pessoas já competiram.';

  @override
  String get cubeSecret62 =>
      'Competições oficiais de cubo acontecem em mais de 100 países.';

  @override
  String get cubeSecret63 =>
      'Os cubistas mais rápidos fazem mais de 10 giros por segundo durante uma resolução.';

  @override
  String get cubeSecret64 =>
      'Os melhores cubistas resolvem um 3×3 com uma mão só em menos de 7 segundos.';

  @override
  String get cubeSecret65 =>
      'Os métodos de velocidade mais conhecidos levam o nome de seus inventores: Roux, de Gilles Roux, e ZZ, de Zbigniew Zborowski.';

  @override
  String get cubeSecret66 =>
      'O método de velocidade CFOP tem 78 algoritmos só para a última camada: 57 de OLL e 21 de PLL.';

  @override
  String get cubeSecret67 =>
      'Um método para iniciantes leva cerca de 100 movimentos. Speedcubers que usam CFOP fazem em média apenas 55 a 60.';

  @override
  String get cubeSecret68 =>
      'Jessica Fridrich publicou seu método de velocidade na internet em 1997, e ele continua sendo o mais popular até hoje.';

  @override
  String get cubeSecret69 =>
      'O algoritmo de duas fases de Herbert Kociemba, de 1992, encontra uma solução de cerca de 20 movimentos para qualquer cubo em uma fração de segundo.';

  @override
  String get cubeSecret70 =>
      'As letras que os cubistas usam para os movimentos, como R, U e F, vêm do matemático David Singmaster, por volta de 1980.';

  @override
  String get cubeSecret71 =>
      'O padrão de xadrez leva apenas três movimentos: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Os cubistas dão nomes engraçados aos seus algoritmos favoritos, como Sune, Niklas e T-perm.';

  @override
  String get cubeSecret73 =>
      'Em competição, você tem 15 segundos para inspecionar o cubo antes de o cronômetro começar, mas não pode girá-lo.';

  @override
  String get cubeSecret74 =>
      'O cronômetro de competição começa quando você tira as mãos dos sensores e para quando coloca as duas de volta.';

  @override
  String get cubeSecret75 =>
      'Em uma \"média de 5\", o melhor e o pior tempo são descartados e se faz a média dos três do meio.';

  @override
  String get cubeSecret76 =>
      'A maioria dos cubos de velocidade tem ímãs por dentro desde mais ou menos 2016. Eles ajudam as camadas a se encaixar no lugar.';

  @override
  String get cubeSecret77 =>
      'Embaixo da tampa de cada centro de um cubo de velocidade há um parafuso e uma mola, para você deixá-lo mais firme ou mais solto.';

  @override
  String get cubeSecret78 =>
      'Speedcubers passam um lubrificante especial de silicone nos cubos para eles girarem mais rápido e mais macio.';

  @override
  String get cubeSecret79 =>
      'Cubos inteligentes com Bluetooth enviam cada giro que você faz para um app no seu celular.';

  @override
  String get cubeSecret80 =>
      'Cubistas rápidos quase nunca giram o cubo inteiro. Em vez disso, movem as camadas com toques rápidos dos dedos, os \"finger tricks\".';

  @override
  String get cubeSecret81 =>
      'O Square-1 muda de forma conforme você gira, então, para resolver, primeiro é preciso fazê-lo voltar a ser um cubo.';

  @override
  String get cubeSecret82 =>
      'O Clock é uma modalidade oficial sem nenhuma face que gira: você gira disquinhos e aperta pinos.';

  @override
  String get cubeSecret83 =>
      'O Pyraminx é um quebra-cabeça em forma de pirâmide com 933.120 posições, sem contar as pontas, que são fáceis.';

  @override
  String get cubeSecret84 =>
      'O Mirror Blocks é um 3×3 com todas as faces da mesma cor. Você resolve pela forma e pelo tamanho das peças.';

  @override
  String get cubeSecret85 =>
      'O Void Cube é um 3×3 sem nenhum centro: dá para ver através do buraco em cada face.';

  @override
  String get cubeSecret86 =>
      'Em um Gear Cube, girar uma face faz rodar pequenas engrenagens por todo o quebra-cabeça.';

  @override
  String get cubeSecret87 =>
      'O Floppy Cube é um 3×3 achatado em uma única camada, por isso é um ótimo primeiro quebra-cabeça de girar.';

  @override
  String get cubeSecret88 =>
      'No Japão, muitos cubos usam outro esquema de cores, com o branco oposto ao azul em vez do amarelo.';

  @override
  String get cubeSecret89 =>
      'Artistas montam retratos gigantes com centenas de cubos, girando cada um para que sua face vire alguns pixels da imagem.';

  @override
  String get cubeSecret90 =>
      'Muitos recordes mundiais de cubo foram batidos por adolescentes.';

  @override
  String get cubeSecret91 =>
      'O 2×2 não tem nenhum centro, então qualquer canto pode ser tratado como o que fica parado.';

  @override
  String get cubeSecret92 =>
      'Um 3×3 tem 26 peças visíveis: 8 cantos, 12 arestas e 6 centros.';

  @override
  String get cubeSecret93 =>
      'Os cantos têm 3 adesivos, as arestas têm 2 e os centros só 1: ao todo, 54 adesivos em um 3×3.';

  @override
  String get cubeSecret94 =>
      'O cubo original da Hungria se chamava \"Bűvös kocka\", que em húngaro significa \"Cubo Mágico\".';

  @override
  String get cubeSecret95 =>
      'Em 2020, Ernő Rubik escreveu um livro chamado \"Cubed\" sobre a história da sua invenção.';

  @override
  String get cubeSecret96 =>
      'Pyraminx, Megaminx, Square-1 e Clock são modalidades oficiais de competição, ao lado dos cubos do 2×2 ao 7×7.';

  @override
  String get cubeSecret97 =>
      'Nas competições oficiais, todo embaralhamento é feito por computador, então ninguém pode treinar antes com o mesmo cubo.';

  @override
  String get cubeSecret98 =>
      'Um 3×3 tem 6 cores, e cada cor tem seu próprio lado oposto, que nunca muda.';

  @override
  String get cubeSecret99 =>
      'Os cubistas chamam seu melhor tempo de todos de \"PB\", da expressão em inglês para \"recorde pessoal\".';

  @override
  String get cubeSecret100 =>
      'Você pode resolver um cubo começando pelo lado que quiser: as cores dos centros sempre mostram onde cada peça deve ficar.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count de $total';
  }

  @override
  String get coachMessyBottom =>
      'A base parece bagunçada: continue, ela se arruma sozinha!';

  @override
  String get coachYellowDone => 'Face amarela pronta!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Resolução real $number de $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Marque uma estrela a cada resolução de verdade: $count/$total';
  }

  @override
  String get challengeAllDone => 'As 5 feitas! Você é cubista de verdade!';

  @override
  String get holdFlipYellowTitle => 'Vire o amarelo para cima';

  @override
  String get holdFlipYellowBody =>
      'Gire o cubo inteiro para o centro amarelo ficar em cima e o branco embaixo. Mantenha assim durante toda a resolução, igual na Academia.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Segredos descobertos';

  @override
  String get stepTwoFlip => 'Vire o cubo';

  @override
  String get stepTwoFlipBody =>
      'Seu lado branco está pronto! Vire o cubo: branco embaixo, amarelo em cima. Agora conte as quinas com o amarelo para cima: nenhuma, uma ou duas. Depois vem um movimento divertido que deixa todas amarelas.';

  @override
  String get stepCornersRight => 'Branco virado para a direita';

  @override
  String get stepMiddleWrongSlot => 'Meio no lugar errado';

  @override
  String get stepMiddleWrongSlotBody =>
      'Um meio sem amarelo pode estar no lugar de outro. Coloque qualquer meio de cima ali para empurrá-lo para cima; depois alinhe-o e encaixe-o onde ele vai.';

  @override
  String get stepTwistThree => 'Três quinas giradas';

  @override
  String get stepTwistAll => 'As quatro giradas';

  @override
  String get stepF2lWhiteUp => 'Branco virado para cima';

  @override
  String get stepF2lWhiteUpBody =>
      'Uma quina com o branco virado para cima ainda não pode entrar. Levante o espaço, gire o topo duas vezes e abaixe de volta: agora o branco fica de lado e a quina e o meio formam um par. Depois encaixe o par.';

  @override
  String get stepF2lSplit => 'Quina e meio separados';

  @override
  String get stepF2lSplitBody =>
      'Se a quina e o meio dela estão separados em cima, junte os dois antes de encaixar. Use o espaço vazio: levante-o, gire o topo para aproximar as duas peças e abaixe de volta. Quando estiverem lado a lado como par, encaixe.';

  @override
  String get stepF2lStuck => 'Peça presa num espaço';

  @override
  String get stepF2lStuckBody =>
      'Uma quina ou meio preso num espaço, ou junto da peça errada, precisa sair primeiro. Leve-o para cima com um encaixe curto; depois forme o par e encaixe como qualquer outro.';

  @override
  String get stepOllNoneUp => 'Nenhuma quina amarela em cima';

  @override
  String get stepOllNoneUpBody =>
      'Nenhuma quina mostra amarelo em cima? Gire o topo até a quina da frente à esquerda ficar com o amarelo virado para a esquerda e faça o Sune. Conte de novo e prepare o próximo Sune: uma única quina com amarelo em cima vai para a frente à esquerda.';

  @override
  String get stepOllTwoUp => 'Duas quinas amarelas em cima';

  @override
  String get stepOllTwoUpBody =>
      'Duas quinas mostram amarelo em cima? Gire o topo até a quina da frente à esquerda ficar com o amarelo virado para você e faça o Sune. Conte de novo e repita; três Sunes no máximo.';

  @override
  String get stepPllDiagonal => 'Sem faróis';

  @override
  String get stepPllDiagonalBody =>
      'Sem faróis em nenhum lado, duas quinas na diagonal precisam trocar: faça a Y-perm de qualquer lado. Depois olhe os meios: se ainda não estiverem certos, termine com a U-perm.';

  @override
  String get stepPllUTwice => 'Meios ao contrário';

  @override
  String get stepPllNoEdge => 'Nenhum meio combina';

  @override
  String get stepBigCenterBar => 'Monte um centro';

  @override
  String get stepBigCenterBarBody =>
      'Junte duas peças de centro iguais numa barra, leve-a para a face dela com uma camada interna, gire o topo e desfaça a camada. Faça um centro, depois o oposto e então os quatro em volta.';

  @override
  String get stepLastTwoCenters => 'Os dois últimos centros';

  @override
  String get stepLastTwoCentersBody =>
      'Quando só sobram dois centros, troque barras inteiras entre eles: suba uma barra com uma camada interna, gire o topo meia volta e desça de volta. Os outros quatro centros continuam prontos.';

  @override
  String get stepEdgeFlipped => 'Wing invertida';

  @override
  String get stepEdgeFlippedBody =>
      'Às vezes a wing que combina está invertida: as cores ficam do lado errado e as duas não se juntam. Primeiro inverta esse meio no lugar com o Virador de wings e depois junte como sempre: camada, troca, camada de volta.';

  @override
  String get stepParityCorners => 'Duas quinas trocadas';

  @override
  String get stepParityCornersBody =>
      'Só duas quinas de cima parecem trocadas e mais nada? Também é paridade de PLL. Deixe-as na frente, faça a correção da troca de meios, gire o topo para elas irem para a direita e termine com a T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'O meio $piece está no lugar errado da camada do meio. Coloque qualquer meio de cima ali para empurrá-lo para fora; depois alinhe-o e encaixe-o entre $a e $b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Nenhuma quina amarela está virada para cima. Gire o topo para a quina da frente à esquerda mostrar o amarelo à esquerda, com o $front virado para você, e faça o Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Duas quinas amarelas estão viradas para cima. Gire o topo para a quina da frente à esquerda mostrar o amarelo para você, com o $front virado para você, e faça o Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Os três meios giraram ao contrário. Mantenha o lado pronto atrás e faça a U-perm mais uma vez.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'A wing $piece está invertida e ainda não pode parear. Inverta o meio no lugar com o Virador de wings e depois junte: camada, troca, camada de volta.';
  }

  @override
  String get cueParityCorners =>
      'Paridade de PLL disfarçada: só duas quinas parecem trocadas. Deixe-as na frente, faça a correção da troca de meios e termine com um giro do topo e a T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'O meio $piece está no lugar errado. Coloque qualquer meio de cima ali para empurrá-lo para fora.';
  }

  @override
  String get chunkEdgeFlip => 'Virador de wings';

  @override
  String get holdPillHint =>
      'Toque para girar o cubo 3D de volta para esta visão';

  @override
  String get algorithmPractice => 'Praticar algoritmo';

  @override
  String get algorithmPracticeAgain => 'Praticar de novo';

  @override
  String lessonExampleDone(int index) {
    return 'Exemplo $index concluído — mandou bem!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Prática $index concluída — arrasou!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Tira a quina da frente à direita e coloca de volta: o padrão de quatro movimentos em que a maioria dos algoritmos se baseia.';

  @override
  String get algoPurposeRightTrigger =>
      'Desce a quina que está acima do espaço da frente à direita para a camada de baixo; repita até ela ficar resolvida.';

  @override
  String get algoPurposeLeftTrigger =>
      'Desce a quina que está acima do espaço da frente à esquerda para a camada de baixo; repita até ela ficar resolvida.';

  @override
  String get algoPurposeDownTrigger =>
      'Gira no lugar a quina de cima da frente à direita; repita até o amarelo dela ficar para cima.';

  @override
  String get algoPurposeEdgeRight =>
      'Coloca o meio de cima da frente no espaço direito da camada do meio.';

  @override
  String get algoPurposeEdgeLeft =>
      'Coloca o meio de cima da frente no espaço esquerdo da camada do meio.';

  @override
  String get algoPurposeYellowCross =>
      'Vira os meios de cima para transformar o ponto, o L ou a linha amarela na cruz amarela.';

  @override
  String get algoPurposeSune =>
      'Gira três quinas de cima de uma vez para completar a face amarela sem desmontar as camadas de baixo.';

  @override
  String get algoPurposeEdgeSwap =>
      'Troca os meios de cima da frente e da esquerda; o resto da cruz amarela fica no lugar.';

  @override
  String get algoPurposeCornerCycle =>
      'Move três quinas de cima em círculo enquanto a quina da frente à direita fica parada.';

  @override
  String get algoPurposeTPerm =>
      'Troca duas quinas de cima vizinhas (e dois meios de cima) sem desmontar as camadas de baixo.';

  @override
  String get algoPurposeTPermTwo =>
      'Troca duas quinas de cima vizinhas sem desmontar a camada de baixo.';

  @override
  String get algoPurposeYPerm =>
      'Troca duas quinas de cima opostas na diagonal (e dois meios de cima) sem desmontar as camadas de baixo.';

  @override
  String get algoPurposeYPermTwo =>
      'Troca duas quinas de cima opostas na diagonal sem desmontar a camada de baixo.';

  @override
  String get algoPurposeUPerm =>
      'Gira três meios de cima em círculo enquanto as quatro quinas ficam no lugar.';

  @override
  String get algoPurposeCenterBar =>
      'Desliza uma barra de centros de cima para o centro da frente e depois devolve a camada ao lugar.';

  @override
  String get algoPurposeCenterCycle =>
      'Gira três peças de centro para encaixar a que falta sem desmontar os centros prontos.';

  @override
  String get algoPurposeEdgePair =>
      'Junta duas peças de meio iguais em um único meio e guarda, mantendo os centros intactos.';

  @override
  String get algoPurposeEdgeLast =>
      'Emparelha os dois últimos meios ao mesmo tempo enquanto os centros continuam resolvidos.';

  @override
  String get algoPurposeEdgeFlip =>
      'Vira no lugar o meio da frente à direita para que suas peças possam formar par.';

  @override
  String get algoPurposeOllParity =>
      'Vira um único meio de cima, um caso que nunca acontece no 3×3 (paridade OLL).';

  @override
  String get algoPurposeFiveParity =>
      'Corrige o último meio do 5×5 que não emparelha trocando suas duas peças externas.';

  @override
  String get algoPurposePllParity =>
      'Troca os meios de cima da frente e de trás, uma troca impossível no 3×3 (paridade PLL).';
}
