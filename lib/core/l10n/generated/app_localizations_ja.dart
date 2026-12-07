// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline => '2×2から6×6まで、どのキューブもスキャンして解いてマスターしよう。';

  @override
  String get chooseCubeSize => 'キューブを選ぶ';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => '入門';

  @override
  String get cubeLevel3 => '定番';

  @override
  String get cubeLevel4 => '上級';

  @override
  String get cubeLevel5 => 'エキスパート';

  @override
  String get cubeLevel6 => 'マスター';

  @override
  String get carouselPrevious => '前のキューブ';

  @override
  String get carouselNext => '次のキューブ';

  @override
  String get chooseMode => '何をしますか？';

  @override
  String get modePlayground => '3Dプレイグラウンド';

  @override
  String get modePlaygroundDesc => '3Dで面を回したり、崩したり、手順を再生したりできます。';

  @override
  String get modeScanSolve => 'スキャンして解く';

  @override
  String get modeScanSolveDesc => 'カメラでキューブをスキャンして解法を表示します。';

  @override
  String get modeAcademy => 'アカデミー';

  @override
  String get modeAcademyDesc => 'インタラクティブなレッスンで一歩ずつ学べます。';

  @override
  String get language => '言語';

  @override
  String get languageSearch => '言語を検索';

  @override
  String get languageNoResults => '一致する言語がありません。';

  @override
  String playgroundTitle(int size) {
    return '$size×$size プレイグラウンド';
  }

  @override
  String get scramble => 'スクランブル';

  @override
  String get reset => 'リセット';

  @override
  String get undo => '元に戻す';

  @override
  String get speed => '速度';

  @override
  String get xray => '透視：キューブの裏まで見る';

  @override
  String get prime => '逆回転';

  @override
  String get wide => 'ワイド';

  @override
  String layer(int index) {
    return '$index層目';
  }

  @override
  String get cubeRotations => '持ち替え';

  @override
  String get play => '再生';

  @override
  String get pause => '一時停止';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count手',
      zero: '手数なし',
    );
    return '$_temp0';
  }

  @override
  String get solved => '完成';

  @override
  String get scrambled => 'スクランブル済み';

  @override
  String get orbitHint => '列をドラッグして回転 · 背景をドラッグして視点を回転';

  @override
  String get notationPad => '回転ボタン';

  @override
  String get solve => '解く';

  @override
  String get solving => '解いています…';

  @override
  String get solveFast => '高速で解く';

  @override
  String get solveLearn => '一歩ずつ学ぶ';

  @override
  String get solveModeGuided => 'ガイド付き（3段）';

  @override
  String get solveModeFast => '高速（最適）';

  @override
  String solveUnavailable(int size) {
    return '$size×$sizeのソルバーは今後のアップデートで追加されます。';
  }

  @override
  String get solveAlreadySolved => 'キューブはすでに完成しています。';

  @override
  String solveFailed(String reason) {
    return 'このキューブは解けません（$reason）。';
  }

  @override
  String get solveEngineMissing => 'このデバイスではソルバーエンジンを利用できません。';

  @override
  String get solveComplete => '完成！よくできました。';

  @override
  String solveSummary(int count) {
    return '$count手';
  }

  @override
  String get nextMove => '次の手';

  @override
  String get previousMove => '前の手';

  @override
  String get halfTurnHalfway => 'いいですね、半分できました！同じ向きにもう一度回すと180°回転の完成です。';

  @override
  String get wideTurnInner => 'いいですね！続けて隣の内側の層をスワイプすると、ワイド回転が完成します。';

  @override
  String get wideTurnOuter => 'いいですね！続けて隣の外側の層をスワイプすると、ワイド回転が完成します。';

  @override
  String get wideTurnMore => 'いいですね！矢印に沿って層を1つずつスワイプして、ワイド回転を完成させましょう。';

  @override
  String get guideSwipeHint => '矢印が示す層を矢印の方向にスワイプするか、「次へ」をタップしてください。';

  @override
  String get guideRotateHint => '矢印のとおりにキューブ全体を持ち替えて、「次へ」をタップしてください。';

  @override
  String get guideWrongMove => 'その回し方ではありません。大丈夫、何も崩れていません！ハイライトされた矢印に従ってください。';

  @override
  String get guideExit => 'ガイドを終了';

  @override
  String get colorWhite => '白';

  @override
  String get colorYellow => '黄';

  @override
  String get colorGreen => '緑';

  @override
  String get colorBlue => '青';

  @override
  String get colorRed => '赤';

  @override
  String get colorOrange => 'オレンジ';

  @override
  String get phaseOptimal2x2 => '最短解';

  @override
  String get phaseKociemba1 => 'フェーズ1 · パーツの向きをそろえる';

  @override
  String get phaseKociemba2 => 'フェーズ2 · キューブを完成させる';

  @override
  String get phaseLblCross => '白クロス';

  @override
  String get phaseLblCorners => '1段目のコーナー';

  @override
  String get phaseLblMiddle => '中段のエッジ';

  @override
  String get phaseLblYellowCross => '黄クロス';

  @override
  String get phaseLblYellowEdges => '黄クロスのエッジをそろえる';

  @override
  String get phaseLblYellowCorners => '黄コーナーの位置をそろえる';

  @override
  String get phaseLblYellowCornersOrient => '黄コーナーの向きをそろえる';

  @override
  String get crownFirst => '1段目';

  @override
  String get crownSecond => '2段目';

  @override
  String get crownThird => '3段目';

  @override
  String get crownFirstGoal => '白い面と1段目';

  @override
  String get crownSecondGoal => '中段';

  @override
  String get crownThirdGoal => '黄色い面と最終段';

  @override
  String get subStepGoal11 => '白いエッジが隣のセンターの色ともそろった白クロスを作ります。';

  @override
  String get subStepGoal12 => '4つの白いコーナーを正しい場所に入れて、白い面と1段目全体を完成させます。';

  @override
  String get subStepGoal21 => '1段目をくずさずに、中段の4つのエッジを入れます。';

  @override
  String get subStepGoal31 => '最終段に黄色の十字を作ります。';

  @override
  String get subStepGoal32 => '黄クロスのエッジを入れ替えて、それぞれ側面のセンターとそろえます。';

  @override
  String get subStepGoal33 => '4つの黄色いコーナーを正しい位置に移します。向きはまだそろっていなくてもかまいません。';

  @override
  String get subStepGoal34 => '黄色いコーナーをその場でひねり、すべてのステッカーをそろえてキューブを完成させます。';

  @override
  String get explainOptimal2x2 => '2×2のすべての状態を探索して見つけた、最短の解法です。';

  @override
  String get explainKociemba1 => 'すべてのパーツの向きをそろえ、中段のエッジを中段に集めます。';

  @override
  String get explainKociemba2 => 'その向きを崩さないU、Dと180度回転だけで完成させます。';

  @override
  String get explainLblOrient => '白のセンターが下に来るよう、キューブ全体を持ち替えます。';

  @override
  String explainLblCrossEdge(String piece) {
    return '$pieceのエッジを白センターの隣に下ろし、側面の色を合わせます。';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'デイジー：$pieceのエッジを白を上に向けて上の段に上げ、黄色いセンターのまわりの花びらにします。';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return '上の段を回して、$pieceの花びらを横の色と同じ色のセンターの真上に合わせます。';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'その面を2回（180°）まわして$pieceのエッジを白いセンターへ下ろします。白クロスの腕がもう1本できます。';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return '$pieceのコーナーが違う場所にはまっています。R U R\' U\'で上に出しましょう。';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return '$pieceのコーナーが入る場所の真上に来るまで、上の層を回します。';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return '$pieceのコーナーがはまるまでR U R\' U\'をくり返します。';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return '$pieceのエッジは中段にありますが、向きか位置が違います。上に出しましょう。';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return '$pieceのエッジの側面の色がセンターと合うように、上の層を回します。';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return '$pieceのエッジを右に入れます：U R U\' R\' U\' F\' U F。';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return '$pieceのエッジを左に入れます：U\' L\' U L U F U\' F\'。';
  }

  @override
  String get explainLblYellowCrossAlign => '次の手順に向けて、黄色の形の向きを上の層で合わせます。';

  @override
  String get explainLblYellowCrossAlg => 'F R U R\' U\' F\'で黄クロスを作ります。';

  @override
  String get explainLblYellowEdgesAlign => '黄色のエッジがセンターとそろうように上の層を回します。';

  @override
  String get explainLblYellowEdgesAlg => 'R U R\' U R U2 R\' Uで黄色のエッジを入れ替えます。';

  @override
  String get explainLblYellowCornersAlg =>
      'U R U\' L\' U R\' U\' Lで黄色のコーナーを正しい位置に回します。';

  @override
  String get explainLblNextCorner => '上の層を回して、次の未完成の黄コーナーを右手前に持ってきます。';

  @override
  String get explainLblCornerTwist =>
      '黄色が上を向くまでR\' D\' R Dをくり返します。下の層は最後に自然に元どおりになります。';

  @override
  String get explainLblFinalAlign => '上の層を回してキューブを完成させます。';

  @override
  String scanTitle(int size) {
    return '$size×$sizeをスキャン';
  }

  @override
  String get scanManualInput => '色を手動で入力';

  @override
  String get scanUseCamera => 'カメラでスキャン';

  @override
  String scanFaceProgress(int current, int total) {
    return '面 $current/$total';
  }

  @override
  String get faceUp => '上面';

  @override
  String get faceRight => '右面';

  @override
  String get faceFront => '前面';

  @override
  String get faceDown => '下面';

  @override
  String get faceLeft => '左面';

  @override
  String get faceBack => '背面';

  @override
  String get scanHintFront =>
      '好きな面を自分に向けてキューブを持ちます。それが前面です。スキャン中は上面を変えないでください。';

  @override
  String get scanHintRight => '前面の状態から、キューブ全体を左に1回回して右面をこちらに向けます。';

  @override
  String get scanHintBack => '前面の状態から、キューブ全体を左に2回回します。';

  @override
  String get scanHintLeft => '前面の状態から、キューブ全体を右に1回回します。';

  @override
  String get scanHintUp => '前面の状態から、上面を手前に倒してカメラに向けます。';

  @override
  String get scanHintDown => '前面の状態から、下面を手前に起こしてカメラに向けます。';

  @override
  String get scanAlignHint => 'グリッドに合わせて撮影';

  @override
  String get scanCapture => '面を撮影';

  @override
  String get scanGlareTip =>
      '反射を検出しました。キューブを少し傾けるか、スマホをキューブの上にかざして天井の光をさえぎってください。';

  @override
  String get scanDimTip => '暗すぎます。明るい場所に移動するか、ライトを点けてください。';

  @override
  String get scanTorch => 'ライト';

  @override
  String get scanGuideLabel =>
      'スキャンガイド：スキャン済みの面はカラーで表示されます。スキャン済みの面をタップすると撮り直せます。';

  @override
  String get scanTapToRescan => 'スキャン済みの面をタップすると撮り直せます。';

  @override
  String get scanCameraMissing => 'このデバイスにカメラが見つかりません。';

  @override
  String get scanCameraDenied => 'カメラへのアクセスが拒否されました。色は手動でも入力できます。';

  @override
  String get scanCameraFailed => 'カメラを起動できませんでした。';

  @override
  String get scanAllGood => 'すべてのステッカーが正しく見えます。';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚のステッカーが間違っているようです',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'どこかがおかしいようです';

  @override
  String scanIssueColors(int count) {
    return '各色はちょうど$count枚ずつ必要です。';
  }

  @override
  String get scanIssueCenters => '2つのセンターが同じ色になっています。';

  @override
  String get scanIssuePieces => '点滅しているステッカーを確認しよう：色の組み合わせが合わないよ。';

  @override
  String get scanIssueTwist => '点滅しているステッカーを確認しよう：コーナーが1つねじれているみたい。';

  @override
  String get scanIssueFlip => '点滅しているステッカーを確認しよう：エッジが1つ反転しているみたい。';

  @override
  String get scanIssueParity => '点滅しているステッカーを確認しよう：2つのパーツが入れ替わっているみたい。';

  @override
  String get scanIssueUnavailable => 'このデバイスでは色のチェックを利用できません。';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚のステッカーが読み取りにくかったので、確認してください。',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint => 'ステッカーをタップで色を変更 · 長押しでパレット';

  @override
  String get scanRescanFace => '面を撮り直す';

  @override
  String get scanCancelRescan => '色の確認に戻る';

  @override
  String get scanPaletteTitle => '色を選ぶ';

  @override
  String get scanOpen3d => '3Dで開く';

  @override
  String get scanRestart => '最初からやり直す';

  @override
  String get modeTimer => 'スピードタイマー';

  @override
  String get modeTimerDesc => 'スクランブル、インスペクション、平均、自己ベスト。';

  @override
  String get modeDaily => 'デイリーチャレンジ';

  @override
  String get modeDailyDesc => '毎日新しいスクランブル。連続記録を伸ばそう。';

  @override
  String get modePatterns => '模様ライブラリ';

  @override
  String get modePatternsDesc => '市松模様、スーパーフリップなどを3Dで。';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日連続',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'アカデミー';

  @override
  String academyProgress(int done, int total) {
    return '$totalレッスン中$done完了';
  }

  @override
  String get lessonAdvanced => '上級';

  @override
  String get lessonNext => '次へ';

  @override
  String get lessonPrevious => '前へ';

  @override
  String get lessonFinish => 'レッスンを終える';

  @override
  String get lessonComplete => 'レッスン完了！';

  @override
  String get lessonNextLesson => '次のレッスン';

  @override
  String get lessonBackToAcademy => 'アカデミーに戻る';

  @override
  String get lessonTryIt => 'あなたの番です。矢印の層をスワイプするか、「次へ」をタップしてください。';

  @override
  String get lessonLookAround => '背景をドラッグすると、キューブをいろいろな角度から見られます。';

  @override
  String holdPrompt(String top, String front) {
    return '$topのセンターを上、$frontのセンターを手前にしてキューブを持ちます。';
  }

  @override
  String get trackBeginner => '初心者向け3×3：1段ずつそろえる';

  @override
  String get trackCfop => 'CFOP入門';

  @override
  String get trackTwoByTwo => 'はじめての2×2';

  @override
  String get trackBigCubes => '大型キューブ：リダクションとパリティ';

  @override
  String moveSentence(String layer, String direction) {
    return '$layerを$direction回す';
  }

  @override
  String get moveFaceR => '右面';

  @override
  String get moveFaceL => '左面';

  @override
  String get moveFaceU => '上面';

  @override
  String get moveFaceD => '下面';

  @override
  String get moveFaceF => '前面';

  @override
  String get moveFaceB => '背面';

  @override
  String moveLayerInner(int depth, String face) {
    return '$faceから$depth層目';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face（$depth層分）';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return '$faceから$near〜$far層目';
  }

  @override
  String get moveLayerMiddle => '中層';

  @override
  String get moveDirUp => '上に';

  @override
  String get moveDirDown => '下に';

  @override
  String get moveDirLeft => '左に';

  @override
  String get moveDirRight => '右に';

  @override
  String get moveDirClockwise => '時計回りに';

  @override
  String get moveDirCounter => '反時計回りに';

  @override
  String get moveDirBackClockwise => '背面から見て時計回りに';

  @override
  String get moveDirBackCounter => '背面から見て反時計回りに';

  @override
  String get moveDirHalf => '180度（2回）';

  @override
  String get moveRotateX => 'キューブ全体を傾ける：前面が上へ';

  @override
  String get moveRotateXPrime => 'キューブ全体を傾ける：前面が下へ';

  @override
  String get moveRotateX2 => 'キューブ全体をひっくり返す：前面が背面へ';

  @override
  String get moveRotateY => 'キューブ全体を回す：前面が左へ';

  @override
  String get moveRotateYPrime => 'キューブ全体を回す：前面が右へ';

  @override
  String get moveRotateY2 => 'キューブ全体を半回転：背面が手前へ';

  @override
  String get moveRotateZ => 'キューブ全体を時計回りに転がす：上面が右へ';

  @override
  String get moveRotateZPrime => 'キューブ全体を反時計回りに転がす：上面が左へ';

  @override
  String get moveRotateZ2 => 'キューブ全体を上下逆さまに：上面が下へ';

  @override
  String get phaseReductionCenters => 'センター';

  @override
  String get phaseReductionEdges => 'エッジのペアリング';

  @override
  String get phaseReductionEdgeParity => 'エッジパリティ';

  @override
  String get phaseReductionOllParity => 'OLLパリティ';

  @override
  String get phaseReductionPllParity => 'PLLパリティ';

  @override
  String get explainReductionCenterBlock => '複数のセンターパーツを一度にそろえるスライス回転です。';

  @override
  String explainReductionCenterCycle(String piece) {
    return '完成済みのセンターを崩さない3-サイクルで、$pieceのセンターパーツを自分の面へ運びます。';
  }

  @override
  String get explainReductionParityCenters => 'パリティのスライス回転で動いたセンターを作り直します。';

  @override
  String explainReductionEdgeCycle(String piece) {
    return '3-サイクルで$pieceのエッジパーツをつなげます。センターは崩れません。';
  }

  @override
  String get explainReductionEdgeParity =>
      '最後のエッジは3-サイクルだけではペアにできません（エッジパリティ）。内側のスライスを1回回せば直ります。';

  @override
  String get explainReductionOllParity =>
      'OLLパリティ：エッジが1つだけ反転しています。3×3ではありえない状態です。この手順で元に戻します。';

  @override
  String get explainReductionPllParity =>
      'PLLパリティ：エッジが2つ入れ替わっています。3×3ではありえない状態です。この手順で元に戻します。';

  @override
  String get patternsTitle => '模様ライブラリ';

  @override
  String get patternsHint => '模様をタップして見てから、手元のキューブでまねしてみましょう。';

  @override
  String get patternCheckerboard => '市松模様';

  @override
  String get patternCubeInCube => 'キューブ・イン・キューブ';

  @override
  String get patternSuperflip => 'スーパーフリップ';

  @override
  String get patternDots => 'ドット';

  @override
  String get patternCross => 'クロス';

  @override
  String get patternPython => 'パイソン';

  @override
  String get phasePattern => '模様を作る';

  @override
  String get explainPatternStep => '手元のキューブで1手ずつまねしてください。「解く」をタップすると元に戻ります。';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'スピードタイマー';

  @override
  String get timerHoldToStart => '長押しして離すとスタート';

  @override
  String get timerReleaseToStart => '離すとスタート';

  @override
  String get timerTapToStop => 'どこかをタップしてストップ';

  @override
  String get timerInspectionToggle => '15秒インスペクション';

  @override
  String get timerLoadingScramble => 'スクランブルを生成中…';

  @override
  String get timerPb => 'ベスト';

  @override
  String get timerSolves => '記録数';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => '削除';

  @override
  String get timerHistory => '履歴';

  @override
  String get timerNoSolves => 'まだ記録がありません。キューブを崩してスタート！';

  @override
  String get timerNewPb => '自己ベスト更新！';

  @override
  String get timerClearHistory => '履歴を消去';

  @override
  String get timerScrambleHint => '白を上、緑を手前にしてスクランブル：';

  @override
  String get dailyTitle => 'デイリーチャレンジ';

  @override
  String dailyFor(String date) {
    return '$dateのチャレンジ';
  }

  @override
  String dailyBestStreak(int count) {
    return '最長連続記録：$count';
  }

  @override
  String get dailyDone => '今日はクリア！また明日。';

  @override
  String get dailyNotDone => '今日のスクランブルを解いて連続記録をキープしよう。';

  @override
  String get dailySolveVirtual => '3Dキューブで解く';

  @override
  String get dailyTimeIt => '手元のキューブで計測';

  @override
  String get dailyHint => 'ヒント';

  @override
  String dailyHintText(String moves) {
    return '白クロスから始めましょう：$moves';
  }

  @override
  String get dailyHintFailed => '現在ヒントはありません。';

  @override
  String get lessonBasics => 'キューブを知ろう';

  @override
  String get lessonBasicsDesc => 'パーツ、面、回転記号。';

  @override
  String get stepBasicsPieces => '3種類のパーツ';

  @override
  String get stepBasicsPiecesBody =>
      'センターは動かず、各面の色を決めます。エッジは2色、コーナーは3色です。キューブを解くとは、すべてのエッジとコーナーを同じ色のセンターの隣に運ぶことです。';

  @override
  String get stepBasicsFaces => '6つの面の記号';

  @override
  String get stepBasicsFacesBody =>
      'R、L、U、D、F、Bはそれぞれ右、左、上、下、前、後ろの面です。記号だけなら、その面を正面から見て時計回りに90度回すという意味です。';

  @override
  String get stepBasicsPrime => '逆回転と180度回転';

  @override
  String get stepBasicsPrimeBody =>
      'アポストロフィ（R\'）は反対方向、つまり反時計回りです。2（U2）は180度、つまり90度を2回です。';

  @override
  String get stepCrossGoal => 'ゴール';

  @override
  String get stepCrossGoalBody =>
      '黄色を上、緑を手前に持ちます。まず4つの白いエッジを、白を上にして黄色いセンターのまわりに花びらのように集めます。それから1つずつ白いセンターへ下ろし、横の色をとなりのセンターに合わせます。';

  @override
  String get stepCrossTop => '上にあるエッジ';

  @override
  String get stepCrossTopBody =>
      '白を上に向けた上の段の白いエッジは、デイジーの花びらです。上の段を回して横の色を同じ色のセンターの真上に合わせ、その面を2回（180°）まわして白いセンターへ下ろします。';

  @override
  String get stepCrossMiddle => '中段にあるエッジ';

  @override
  String get stepCrossMiddleBody =>
      '中段に引っかかったエッジは、まず上に出します。その側面を上げ、上の段をよけて、側面を戻せば、入れたピースは動きません。これで上の花びらになったので、合わせてその面を2回まわします。';

  @override
  String get stepCornersInsert => '入る場所の真上へ';

  @override
  String get stepCornersInsertBody =>
      '上の段を回して、白いコーナーを横の色と同じ2つのセンターの間、入る場所の真上に合わせます。ここでは上を1回とR U\' R\'で十分です。Uでコーナーを真上に運び、R U\' R\'で白を下にして入れます。';

  @override
  String get stepCornersRepeat => '白が上を向いている';

  @override
  String get stepCornersRepeatBody =>
      '場所を右手前にして、白が下を向くまでR U R\' U\'をくり返します。白が右向きなら1回、上向きなら3回、手前向きなら5回です。途中で上がくずれて見えても、自然に元に戻ります。';

  @override
  String get stepMiddleRight => '右に入れる';

  @override
  String get stepMiddleRightBody =>
      '黄色を含まない上のエッジを探します。上の段を回して、前の色を目の前のセンターに合わせます。上の色が右のセンターと同じなら右へ：U R U\' R\' U\' F\' U F。';

  @override
  String get stepMiddleLeft => '左に入れる';

  @override
  String get stepMiddleLeftBody =>
      '上の色が左のセンターと同じなら、鏡の手順を使います：U\' L\' U L U F U\' F\'。白い段は毎回きれいに戻ります。';

  @override
  String get stepYellowCross => 'ひとつの手順';

  @override
  String get stepYellowCrossBody =>
      '上の黄色いエッジだけを見ます。L字は左奥、線は左右に向けて持ち、F R U R\' U\' F\'をします。線は1回、L字は2回、点は最大3回です。';

  @override
  String get stepYellowEdges => 'エッジをそろえる';

  @override
  String get stepYellowEdgesBody =>
      '上の段を回して、2つのエッジを横のセンターに合わせます。1つが奥、1つが右にあれば、R U R\' U R U2 R\' Uで手前と左のエッジが入れ替わります。';

  @override
  String get stepPlaceCorners => '1回回す';

  @override
  String get stepPlaceCornersBody =>
      'コーナーの色がまわりの3つのセンターと合えば、ねじれていても正しい位置です。そのコーナーを右手前に持てば、U R U\' L\' U R\' U\' Lで残り3つが回ります。4つともそろうまでくり返します。';

  @override
  String get stepTwistCorners => '2つのコーナーがねじれている';

  @override
  String get stepTwistCornersBody =>
      'そろっていないコーナーを右手前にして、黄色が上を向くまでR\' D\' R Dを2回ずつくり返し、次のコーナーへは上の段だけを回します。最後のコーナーまで下はくずれて見えますが、続けてください。';

  @override
  String get lessonCfopIntro => 'CFOPとは？';

  @override
  String get lessonCfopIntroDesc => 'クロス、F2L、OLL、PLL。';

  @override
  String get stepCfopOverview => '4つのステップ';

  @override
  String get stepCfopOverviewBody =>
      'スピードキューバーはクロスを作り、1段目のコーナーと中段のエッジをペアにして入れ（F2L）、最終段の向きをそろえ（OLL）、最後に位置をそろえます（PLL）。';

  @override
  String get stepCfopCross => '3手でクロスを計画する';

  @override
  String get stepCfopCrossTwo => '2手でクロスを計画する';

  @override
  String get stepCfopCrossBody => 'CFOPでは、インスペクション中にクロスの手順を考え、下面に約8手で作ります。';

  @override
  String get lessonF2l => 'F2Lの基本';

  @override
  String get lessonF2lDesc => 'コーナーとエッジをペアにします。';

  @override
  String get stepF2lRight => 'ペアを入れる';

  @override
  String get stepF2lRightBody => 'コーナーとそのエッジが上で隣り合っていたら、入る場所の上に運んで一緒に入れます。';

  @override
  String get stepF2lLeft => '左側のペア';

  @override
  String get stepF2lLeftBody =>
      '反対側の同じケースは左右反転のU\' L\' U Lです。キューブを持ち替える（y）と、やりやすい手で回せます。';

  @override
  String get lessonOll => '2-Look OLL';

  @override
  String get lessonOllDesc => '上面を黄色にそろえます。';

  @override
  String get stepOllSune => '上が黄色のコーナー1つ';

  @override
  String get stepOllSuneBody =>
      '黄色のコーナーが1つだけ左手前で上を向いているとき、スーン（R U R\' U R U2 R\'）で残り3つの向きがそろいます。ほかの多くのケースもスーンとその反転で解けます。';

  @override
  String get lessonPll => '2-Look PLL';

  @override
  String get lessonPllDesc => 'キューブを完成させます。';

  @override
  String get stepPllT => 'Tパーム';

  @override
  String get stepPllTBody =>
      'Tパームはコーナー2つとエッジ2つを入れ替えます。コーナーをそろえるときに使い、入れ替えたい2つのコーナーを右側に持ちます。';

  @override
  String get stepPllU => 'Uパーム';

  @override
  String get stepPllUBody => 'コーナーがそろったら、Uパームで3つのエッジを回します。完成している面を奥にして持ちます。';

  @override
  String get lessonTwoFirst => '白い面を作ろう';

  @override
  String get lessonTwoFirstDesc => 'コーナーの色がそろった面を作ります。';

  @override
  String get stepTwoIntro => 'コーナーだけ';

  @override
  String get stepTwoIntroBody =>
      '2×2はコーナー8つだけで、エッジもセンターもありません。となりの横の色がそろうように白い段を下に作り、あとは1つのルートで仕上げます。Suneで上を黄色にして、T-permかY-permです。';

  @override
  String get lessonTwoOll => '上の面を黄色に';

  @override
  String get lessonTwoOllDesc => 'ひっくり返して、上が全部黄色になるまで楽しい手順をくり返そう。';

  @override
  String get lessonTwoPbl => '最後のコーナーを入れかえよう';

  @override
  String get lessonTwoPblDesc => '入れかえの手順ひとつでキューブが完成！';

  @override
  String get stepTwoAdjacent => '隣同士の入れ替え';

  @override
  String get stepTwoAdjacentBody =>
      'ヘッドライトとは、1つの側面に並ぶ同じ色の上のステッカー2枚です。上の段を回してヘッドライトを左にすると、入れ替える2つのコーナーが右に来るので、T-permをします。';

  @override
  String get stepTwoDiagonal => '対角の入れ替え';

  @override
  String get stepTwoDiagonalBody =>
      'どの側面にもヘッドライトがなければ、対角の2つのコーナーを入れ替えます。どこからでもY-permをして、上の段を回して全体を合わせます。';

  @override
  String get lessonBigIntro => '大型キューブのパーツ';

  @override
  String get lessonBigIntroDesc => 'センター、ウイング、スライス。';

  @override
  String get stepBigPieces => '固定センターがない';

  @override
  String get stepBigPiecesBody =>
      '4×4では各面に動くセンターピースが4つあり、エッジはそれぞれウイング2つでできています。固定のセンターがないので、コーナーで色の並びを確かめます：白の反対は黄色、青の反対は緑、赤の反対はオレンジ。';

  @override
  String get stepBigSlices => 'ワイド回転と内側の回転';

  @override
  String get stepSlicesInner => '2つの面で内側の回転';

  @override
  String get stepBigSlicesBody =>
      'Rwは右の2層を一緒に回します。2Rは右から2層目だけを回します。これらの回転でセンターやウイングが動きます。';

  @override
  String get lessonBigCenters => 'センター';

  @override
  String get lessonBigCentersDesc => 'センターパーツをまとめます。';

  @override
  String get stepBigCenterCycle => 'センターの3-サイクル';

  @override
  String get stepBigCenterCycleBody =>
      'このコミュテーターはセンターピースをちょうど3つだけ動かし、ほかは動かしません。完成したセンターはそのままです。はぐれたピースがバーに入らないときに使います。';

  @override
  String get lessonBigEdges => 'エッジのペアリング';

  @override
  String get lessonBigEdgesDesc => 'ウイングをつなげてエッジにします。';

  @override
  String get lessonBigSolve => '4×4を3×3として解く';

  @override
  String get lessonBigSolveDesc => '3×3のように1段ずつ仕上げます。';

  @override
  String get introGoalBigSolve => '準備できた4×4を、外側の回転だけで3×3のように1段ずつ解きます。';

  @override
  String get introHowBigSolve =>
      'ここからは外側の回転だけ。内側を回すとペアにしたエッジが離れます。\n白クロスとコーナー、中段、そして黄色の段。\n最後にエッジが1つ反転、または2つのパーツが入れ替わっていたら？パリティです。次のレッスンで直します。';

  @override
  String get introHoldBigSolve => '1段目の色を下に、3×3とまったく同じです。入れるコーナーは右手前。';

  @override
  String get introWhyBigSolve =>
      '内側を回すとセンターとエッジがまたばらけます。外側の回転なら各ブロックを3×3の1パーツとして扱えます。';

  @override
  String get stepBigAsThree => 'これで3×3';

  @override
  String get stepBigAsThreeBody =>
      'センターとエッジができれば、4×4は大きな3×3です。外側の回転だけで1段ずつ進めます：白クロスとコーナー、中段、黄色の段。4×4には固定されたセンターがありません。そろえた2×2のセンターブロックが各面の色を示します。';

  @override
  String get stepBigEdgePair => 'ペアにして戻す';

  @override
  String get stepBigEdgePairBody =>
      'Uw\'で同じ色のウイング2つを並べ、R U R\' F R\' F\' Rでペアになっていないエッジと入れ替え、Uwでセンターを戻します。開いた層は必ず閉じます。';

  @override
  String get lessonBigParity => 'パリティ';

  @override
  String get lessonBigParityDesc => '偶数キューブのOLLパリティとPLLパリティ。';

  @override
  String get stepBigOllParity => 'OLLパリティ';

  @override
  String get stepBigOllParityBody =>
      'エッジ1つだけの反転は3×3では起こりません。OLLパリティで、まちがいではありません。上の段の前に置いて長い手順をします。上の左右のエッジとコーナー2つも入れ替わりますが、3×3の最後のステップで直ります。';

  @override
  String get stepBigPllParity => 'PLLパリティ';

  @override
  String get stepBigPllParityBody =>
      '最後の最後でエッジ2つが入れ替わっていて、3×3の手順が合わない？それがPLLパリティです。上の段の前と奥に置き、2R2 U2 2R2 Uw2 2R2 2U2で入れ替えます。';

  @override
  String get introGoalHeading => '目標は？';

  @override
  String get introHowHeading => 'どうやるの？';

  @override
  String get introHoldHeading => '持ち方';

  @override
  String get introWhyHeading => 'なぜうまくいくのか';

  @override
  String get introStart => 'わかった、1手ずつ始める';

  @override
  String get introDontShowAgain => '今後は自動で表示しない';

  @override
  String get introShowGoal => '目標を見る';

  @override
  String get introStateStart => 'スタート';

  @override
  String get introStateGoal => 'ゴール';

  @override
  String get introPlayMorph => 'スタートからゴールまで再生';

  @override
  String get introGoalBasics => 'キューブの読み方を覚えましょう。パーツ、6つの面、そして回転記号の動きです。';

  @override
  String get introGoalCross => '下の面に白クロスを作り、白いエッジがそれぞれ横のセンターの色ともそろうようにします。';

  @override
  String get introGoalCorners => '4つの白いコーナーを入れて1段目全体を完成させます。白い面と、そろった横の色が目印です。';

  @override
  String get introGoalMiddle => '中段のエッジ4つを入れて、下の2層を完成させます。';

  @override
  String get introGoalYellowCross => '上面に黄色いクロスを作ります。側面の色はまだそろわなくて大丈夫です。';

  @override
  String get introGoalYellowEdges => '黄色いクロスの各エッジを、その側のセンターの色に合わせます。';

  @override
  String get introGoalYellowCorners => '黄色いコーナーを、ねじれていてもよいので正しい位置に移します。';

  @override
  String get introGoalTwistCorners => '黄色いコーナーを正しい向きにひねって、キューブを完成させます。';

  @override
  String get introGoalCfopIntro => 'スピードキュービングの流れを知りましょう：クロス、F2L、最後の層を2段階で。';

  @override
  String get introGoalF2l => '白いコーナーを中段のエッジと一緒に入れて、2層を同時に仕上げます。';

  @override
  String get introGoalOll => '1〜2個の手順で上面をすべて黄色にします。';

  @override
  String get introGoalPll => '最後の層のパーツを正しい位置に移して完成させます。';

  @override
  String get introGoalTwoFirst => '2×2で白い層を1つ完成させます。';

  @override
  String get introGoalTwoOll => '2×2の上面をすべて黄色にします。';

  @override
  String get introGoalTwoPbl =>
      'T-permかY-permを1回使って最後のコーナーを戻し、上の段を合わせて2×2を完成させます。';

  @override
  String get introGoalBigIntro => '4×4を知りましょう：センター、エッジのペア、コーナー、そしてそれらを回す記号です。';

  @override
  String get introGoalBigCenters => '各面のセンターパーツを1色のブロックにまとめます。';

  @override
  String get introGoalBigEdges => '同じ色のエッジパーツをペアにして、どのエッジも3×3のエッジ1つに見えるようにします。';

  @override
  String get introGoalBigParity =>
      '3×3では起こらない4×4の2つのケースを直します。エッジ1つが反転（OLLパリティ）か、エッジ2つが入れ替わり（PLLパリティ）です。';

  @override
  String get introHowBasics =>
      'センターは動かないので、各面の色を決めています。\n各記号は1つの面を時計回りに90°回します。\nアポストロフィ（\'）は逆回り、2は2回まわします。';

  @override
  String get introHoldBasics => '持ち方は自由です。センターは動かないので、色を見ればどの面かいつでもわかります。';

  @override
  String get introWhyBasics => 'どの手順もこの文字の並びなので、読めることが最初のスキルです。';

  @override
  String get introHowCross =>
      '白いエッジを白を上に向けて上の段に集め、花びらのように黄色いセンターを囲みます。\n上の段を回して、花びらの横の色を同じ色のセンターの上に合わせます。\nその面を2回まわして下ろし、4つとも同じようにします。';

  @override
  String get introHoldCross =>
      'このステップの間、黄色いセンターを上、白いセンターを下にします。花びらを合わせるときは、キューブではなく上の段を回します。';

  @override
  String get introWhyCross =>
      '白が上を向いていれば、前の面を2回まわすだけでエッジが白いセンターの上に、白を下にして横の色もそろった状態で入ります。';

  @override
  String get introHowCorners =>
      '上の段を回して、白いコーナーを右手前の空いた場所の真上に持ってきます。\nR U R\' U\'をくり返します。白が右向きなら1回、上向きなら3回、手前向きなら5回です。\n残り3つのコーナーも同じようにします。';

  @override
  String get introHoldCorners => '白を下、黄色を上。コーナーは右手前、入る場所の真上です。';

  @override
  String get introWhyCorners =>
      'R U R\' U\'は場所を持ち上げて戻す手順です。回すたびにコーナーが少しねじれ、白が下を向けば完成。クロスはくずれません。';

  @override
  String get introHowMiddle =>
      '黄色を含まない上の段のエッジを探し、前の色を下のセンターに合わせます。\n上の色で行き先がわかります：右か左か。\n8手の手順で入れれば、白い段は毎回元に戻ります。';

  @override
  String get introHoldMiddle => '白を下、黄色を上。エッジは前面にあり、前の色が下のセンターと同じです。';

  @override
  String get introWhyMiddle =>
      '手順で場所をどけてエッジを差し込み、白い段を戻します。黄色を含むエッジは上の段のもので、中段には入りません。';

  @override
  String get introHowYellowCross =>
      '上の黄色いエッジだけを見ます：点、L字、線のどれかです。\nL字は左奥、線は左右に向けて持ち、F R U R\' U\' F\'をします。\n線は1回、L字は2回、点は最大3回です。';

  @override
  String get introHoldYellowCross => '白を下、黄色を上。L字は左奥、線は左右に。点はどの向きでもかまいません。';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\'は、下の2段にふれずに上のエッジを2つずつ反転させます。';

  @override
  String get introHowYellowEdges =>
      '上の段を回して、2つのエッジを横のセンターに合わせます。\nその2つを奥と右に持ち、R U R\' U R U2 R\' Uをします。\nそろったエッジが向かい合っていたら、まずどこからでも1回します。';

  @override
  String get introHoldYellowEdges => '黄色を上。そろったエッジの1つを奥に、もう1つを右に。';

  @override
  String get introWhyYellowEdges => 'この手順は上のピースだけを動かすので、下の2段はいつも元に戻ります。';

  @override
  String get introHowYellowCorners =>
      'コーナーの色がまわりの3つのセンターと合えば、ねじれていても正しい位置です。\n正しい位置のコーナーを右手前に置きます。\nU R U\' L\' U R\' U\' Lで残り3つが回ります。全部そろうまでくり返します。';

  @override
  String get introHoldYellowCorners =>
      '黄色を上。すでに正しい位置にあるコーナーを右手前に。なければどれでもかまいません。';

  @override
  String get introWhyYellowCorners =>
      '3つのコーナーを回し、右手前のコーナーはそのままにするので、くり返すたびにそろうコーナーが増えます。';

  @override
  String get introHowTwistCorners =>
      'まだそろっていないコーナーを右手前に持ちます。\n黄色が上を向くまでR\' D\' R Dを2回ずつくり返します。\n次のコーナーへは上の段だけを回します。下は最後のコーナーで元に戻ります。';

  @override
  String get introHoldTwistCorners =>
      '黄色を上、回すコーナーを右手前に。コーナーの間は上の段だけを回し、キューブ全体は回しません。';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R Dはコーナーをねじり下をくずしますが、全部のコーナーを回し終えると下は元に戻ります。途中でやめるとくずれたままです。';

  @override
  String get introHowCfopIntro =>
      'クロス：インスペクション中に4つのエッジを計画します。\nF2L：コーナーとエッジをペアで入れます。\nOLLで上面を黄色にし、PLLでパーツを元の位置に戻します。';

  @override
  String get introHoldCfopIntro => 'スピードキューバーはクロスを下に作り、回しながら次のピースを先に見ます。';

  @override
  String get introWhyCfopIntro =>
      'コーナーとエッジを一緒に解けば手数が大きく減り、ケースを見分ければ試行錯誤がいらなくなります。';

  @override
  String get introHowF2l =>
      '上段でコーナーと対応するエッジを見つけます。\nスロットの上でペアにします。\n3〜4手でペアを入れます。';

  @override
  String get introHoldF2l => 'クロスを下に。ペアを入れる場所は右手前、鏡のケースなら左手前です。';

  @override
  String get introWhyF2l => 'ペアにしたコーナーとエッジが一緒に入るので、1つずつではなく2段が同時に進みます。';

  @override
  String get introHowOll =>
      'まずF R U R\' U\' F\'で黄色いクロス。\n次にSuneなどでコーナーの向きをそろえます。\n見えている黄色の形でケースを見分けます。';

  @override
  String get introHoldOll => '黄色を上。Suneでは、黄色が上を向いた唯一のコーナーを左手前に置きます。';

  @override
  String get introWhyOll => '最後の段を「向き」と「位置」に分けることで、覚える手順が少なくてすみます。';

  @override
  String get introHowPll =>
      '上面はすでに全部黄色です。\nT-permはコーナーを交換し、U-permは3つのエッジを回します。\n側面の色を見て手順を選びます。';

  @override
  String get introHoldPll => '黄色を上。T-perm：ヘッドライトを左に。U-perm：完成した側面を奥に。';

  @override
  String get introWhyPll => '上が全部黄色になれば、あとはピースの位置だけ。数回の入れ替えでキューブが完成します。';

  @override
  String get introHowTwoFirst =>
      '白を下にした白いコーナーを1つ、基準に選びます。\n次のコーナーを右手前の場所の真上に持ってきます。\n横の色がそろって入るまでR U R\' U\'をくり返します。';

  @override
  String get introHoldTwoFirst => '白を下。空いた場所を右手前に、そのコーナーを上の段の真上に。';

  @override
  String get introWhyTwoFirst =>
      '2×2にはセンターがありません。最初に置いたコーナーがとなりの色を決めるので、白だけでなく横の色も大切です。';

  @override
  String get introHowTwoOll =>
      '黄色が上を向いたコーナーを数えます。\n1つなら左手前に置いて、Sune（R U R\' U R U2 R\'）をします。\nもう一度数えてくり返します。Suneは最大3回です。';

  @override
  String get introHoldTwoOll => '白を下、黄色を上。毎回Suneの前に、黄色が上のコーナーを左手前に。';

  @override
  String get introWhyTwoOll => 'Suneは白い段をくずさずに上のコーナーをねじります。数え直すと次の持ち方がわかります。';

  @override
  String get introHowTwoPbl =>
      'ヘッドライトを探します：1つの側面に並ぶ同じ色の上のステッカー2枚です。\n1つの側面にあれば左に置いてT-permをします。\nなければどこからでもY-permをして、上の段を合わせます。';

  @override
  String get introHoldTwoPbl =>
      '白を下、黄色を上。T-perm：ヘッドライトを左に。Y-perm：どの面を手前にしてもかまいません。';

  @override
  String get introWhyTwoPbl =>
      '上が黄色なら、残るのはコーナーの位置だけ。T-permはとなり合う2つ、Y-permは対角の2つを入れ替えます。';

  @override
  String get introHowBigIntro =>
      '固定されたセンターはなく、4つのセンターパーツで面の色が決まります。\nRwのようなワイド回転は2層を同時に回します。\n2Rのような内側の回転は内側の1層だけを回します。';

  @override
  String get introHoldBigIntro =>
      '最初は自由に。4×4には固定のセンターがないので、どの色をどこにするかは自分で決めます。';

  @override
  String get introWhyBigIntro =>
      'リダクションでセンターとエッジのピースをまとめ、大きなキューブを3×3のように解けるようにします。';

  @override
  String get introHowBigCenters =>
      'まずコーナーで色の並びを確かめます。\n向かい合う2つのセンターを作り、残り4つを作ります。\n内側の層でセンターを動かし、開いた層は必ず戻します。';

  @override
  String get introHoldBigCenters => '作っている面を前に。完成したセンターは左右に置いて邪魔にならないようにします。';

  @override
  String get introWhyBigCenters =>
      '層を回すとセンターが動き、戻すと完成したセンターも戻るので、ねらったピースだけが変わります。';

  @override
  String get introHowBigEdges =>
      '同じ2色のウイングを2つ探します。\n前面に並べてUw\'でくっつけます。\nペアになっていないエッジと入れ替え、Uwでセンターを戻します。';

  @override
  String get introHoldBigEdges => 'ペアにするエッジは前の層に。完成したエッジは上下の段に置いておきます。';

  @override
  String get introWhyBigEdges =>
      'Uw\'でセンターをよけて2つのウイングを出会わせ、Uwでセンターを戻すので、作業がむだになりません。';

  @override
  String get introHowBigParity =>
      '行き詰まるまで4×4を3×3のように解きます。\nエッジ1つが反転：長いOLLパリティの手順。\nエッジ2つが入れ替わり：2R2 U2 2R2 Uw2 2R2 2U2。';

  @override
  String get introHoldBigParity =>
      '最後の段を上に。OLLパリティ：反転したエッジを前に。PLLパリティ：入れ替わったエッジを前と奥に。';

  @override
  String get introWhyBigParity =>
      'ウイングは3×3にはない状態になることがあります。この手順は内側の層を回して、ちょうどそれを元に戻します。';

  @override
  String get dirFaceR => '右側';

  @override
  String get dirFaceL => '左側';

  @override
  String get dirFaceU => '上の段';

  @override
  String get dirFaceD => '下の段';

  @override
  String get dirFaceF => '前面';

  @override
  String get dirFaceB => '背面';

  @override
  String get dirMiddle => '中央の層';

  @override
  String get dirWholeCube => 'キューブ全体';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face・$depth層目';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face・$depth層分';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face・$near〜$far層目';
  }

  @override
  String get dirUp => '上へ';

  @override
  String get dirDown => '下へ';

  @override
  String get dirLeft => '左へ';

  @override
  String get dirRight => '右へ';

  @override
  String get dirClockwise => '時計回り';

  @override
  String get dirCounter => '反時計回り';

  @override
  String get dirBackClockwise => '時計回り（後ろから見て）';

  @override
  String get dirBackCounter => '反時計回り（後ろから見て）';

  @override
  String get dirHalf => '2回転（180°）';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => '1手ずつスクランブル';

  @override
  String get dailyScrambleGuide => '3Dスクランブルガイド';

  @override
  String get dailyShowMoves => '手順をテキストで表示';

  @override
  String get dailyHideMoves => 'テキスト手順を隠す';

  @override
  String get dailyScrambleGuideTitle => 'スクランブルガイド';

  @override
  String get phaseDailyScramble => '今日のキューブを崩す';

  @override
  String get explainDailyScramble =>
      '白を上、緑を手前にした完成キューブから始めて、各回転を実物のキューブでまねしましょう。';

  @override
  String get stageCenters => 'センターブロックを作る';

  @override
  String get stageEdges => '外側と内側のエッジをペアにする';

  @override
  String get stageParity => 'パリティを解消';

  @override
  String get stageCrown1 => '1段目（白）';

  @override
  String get stageCrown2 => '2段目';

  @override
  String get stageCrown3 => '3段目（黄色）';

  @override
  String get stageOrient => 'パーツの向きをそろえる';

  @override
  String get stageFinish => 'キューブを仕上げる';

  @override
  String get stageAsThree => '3×3として解く';

  @override
  String get stageTwoByTwo => '2×2を解く';

  @override
  String stageHeader(int number, int total, String title) {
    return 'ステージ $number/$total：$title';
  }

  @override
  String get solveAllStagesDone => 'すべてのステージ完了。お見事！';

  @override
  String get trackFiveByFive => '5×5 プロフェッサーキューブ';

  @override
  String get trackSixBySix => '6×6 キューブ';

  @override
  String get lessonFiveIntro => '5×5を知ろう';

  @override
  String get lessonFiveIntroDesc => '固定センター、センターバー、中央エッジ、ウイング。';

  @override
  String get introGoalFiveIntro => '5×5を知ろう：固定センター、センターバー、中央エッジ、ウイング。';

  @override
  String get introHowFiveIntro =>
      '各面のいちばん真ん中のパーツは動きません。\nエッジは中央パーツと2つのウイングでできています。\n内側の層を回すと、外側を崩さずにパーツを動かせます。';

  @override
  String get introHoldFiveIntro => '持ち方は自由です。5×5では各面の真ん中が動かないので、それが面の色を示します。';

  @override
  String get introWhyFiveIntro => '動かないセンターが配色を決めるので、センターの順番をまちがえることはありません。';

  @override
  String get lessonFiveCenters => '5×5のセンター';

  @override
  String get lessonFiveCentersDesc => '3つ並びのバーでセンターを作ります。';

  @override
  String get introGoalFiveCenters => '各面に1色の3×3センターブロックを作ります。';

  @override
  String get introHowFiveCenters =>
      '動かない真ん中のピースから始めます。色はこれで決まります。\n3つ並びのバーを作り、内側の層で差し込みます。\nバーを入れる手が、完成したセンターも元に戻します。';

  @override
  String get introHoldFiveCenters => '作っているセンターを前か上に。完成したセンターは下、左、右に置きます。';

  @override
  String get introWhyFiveCenters => '層を入れる、上を回す、層を戻す。バーを入れる層が、完成したセンターも戻します。';

  @override
  String get lessonFiveEdges => '5×5のエッジ';

  @override
  String get lessonFiveEdgesDesc => '2つのウイングを中央エッジとつなげます。';

  @override
  String get introGoalFiveEdges => '中央エッジと2つのウイングをつなげ、12本のエッジを1つのパーツのようにします。';

  @override
  String get introHowFiveEdges =>
      '前面で各ウイングを真ん中のエッジに合わせます。\n内側の層を回し、未完成のエッジと入れ替え、戻します。\n最後のエッジは：層、反転、層。';

  @override
  String get introHoldFiveEdges => '作っているエッジを前に。完成したエッジは上下の段にしまっておきます。';

  @override
  String get introWhyFiveEdges => '内側の層を開いて閉じるとウイングがつながり、センターとしまったエッジは元に戻ります。';

  @override
  String get lessonFiveSolve => '5×5を3×3として解く';

  @override
  String get lessonFiveSolveDesc => '3×3と同じように1段ずつ仕上げます。';

  @override
  String get introGoalFiveSolve => 'リダクションした5×5を3×3と同じように、外側の回転だけで1段ずつ解きます。';

  @override
  String get introHowFiveSolve =>
      'ここからは外側の回転だけです。そうしないとペアにしたエッジが分かれます。\n白クロスとコーナー、中段、そして黄色の段。\n動かない真ん中のピースが各面の色を示します。';

  @override
  String get introHoldFiveSolve => '1段目の色を下に、3×3とまったく同じです。入れるコーナーは右手前に。';

  @override
  String get introWhyFiveSolve =>
      '内側を回すとセンターとエッジがまた分かれます。外側の回転なら、各ブロックを3×3の1ピースとして動かせます。';

  @override
  String get lessonFiveParity => '5×5のエッジパリティ';

  @override
  String get lessonFiveParityDesc => 'ウイングが入れ替わったエッジを直します。';

  @override
  String get introGoalFiveParity =>
      '外側のウイング2つが入れ替わったエッジ1つを直します。5×5にあるパリティはこれだけです。';

  @override
  String get introHowFiveParity =>
      '反転して見える最後のエッジとして現れます。\n内側の層を使う長い手順を1回します。\n5×5にPLLパリティはありません。';

  @override
  String get introHoldFiveParity => '最後の段を上に、ウイングが入れ替わったエッジを上の段の前に。';

  @override
  String get introWhyFiveParity =>
      '5×5で入れ替わるのは1つのエッジの外側のウイング2つだけなので、手順は1つで足ります。';

  @override
  String get lessonSixIntro => '6×6を知ろう';

  @override
  String get lessonSixIntroDesc => '固定センターなし、エッジは4パーツ。';

  @override
  String get introGoalSixIntro => '6×6を知ろう：各面16個のセンターパーツと、エッジごとに4つのパーツ。';

  @override
  String get introHowSixIntro =>
      '固定センターはありません。作りながら色を決めます。\nエッジには外側と内側のウイングがあります。\nワイド回転は最大3層を動かせます。';

  @override
  String get introHoldSixIntro => '最初は自由に。4×4と同じく、6×6にも固定のセンターはありません。';

  @override
  String get introWhySixIntro => '4×4と5×5が解ければ、6×6はブロックが大きいだけの同じリダクションです。';

  @override
  String get lessonSixCenters => '6×6のセンター';

  @override
  String get lessonSixCentersDesc => '4つ並びのバーで4×4センターを作ります。';

  @override
  String get introGoalSixCenters => '各面に1色の4×4センターブロックを作ります。';

  @override
  String get introHowSixCenters =>
      'まずコーナーで色の並びを確かめます。固定のセンターはありません。\n4つ並びのバーを作って合わせます。\n最後の2つのセンターは1つずつ動かします：層、上、戻す。';

  @override
  String get introHoldSixCenters => '作っている面を前に。完成したセンターは左、右、下に置きます。';

  @override
  String get introWhySixCenters => 'バーは内側の層でつながり、層は毎回戻すので、完成したセンターはくずれません。';

  @override
  String get lessonSixEdges => '6×6のエッジ';

  @override
  String get lessonSixEdgesDesc => '各エッジの4パーツを集めます。';

  @override
  String get introGoalSixEdges => '各エッジの4パーツを集め、6×6に12本のきれいなエッジを作ります。';

  @override
  String get introHowSixEdges =>
      '1つのエッジの外側と内側のウイングを前面にそろえます。\n深いワイド層でエッジを出し入れします。\nピースを取り出すために完成したエッジをくずさないこと。';

  @override
  String get introHoldSixEdges => '作っているエッジを前に。完成したエッジは上下に置いておきます。';

  @override
  String get introWhySixEdges => '深いワイド回転でセンターをよけてウイングを出会わせ、そのあと戻します。';

  @override
  String get lessonSixSolve => '6×6を3×3として解く';

  @override
  String get lessonSixSolveDesc => '3×3と同じように1段ずつ仕上げます。';

  @override
  String get introGoalSixSolve => 'リダクションした6×6を3×3と同じように、外側の回転だけで1段ずつ解きます。';

  @override
  String get introHowSixSolve =>
      'ここからは外側の回転だけです。内側の層を回すとセンターやエッジがくずれます。\n作ったセンターが各面の色を示します。\n白クロスとコーナー、中段、そして黄色の段。';

  @override
  String get introHoldSixSolve => '1段目の色を下に、3×3とまったく同じです。入れるコーナーは右手前に。';

  @override
  String get introWhySixSolve =>
      '外側の回転なら、4×4のセンターもエッジも1ピースとして動きます。3×3とまったく同じです。';

  @override
  String get lessonSixParity => '6×6のパリティ';

  @override
  String get lessonSixParityDesc => 'エッジ1本の反転か、2本の入れ替わり。';

  @override
  String get introGoalSixParity =>
      '3×3では起きない6×6の2つのケースを直します：エッジ1本の反転か、2本の入れ替わり。';

  @override
  String get introHowSixParity =>
      '行き詰まるまで3×3のように解きます。\nエッジ1つが反転：3Rwを使う長い手順。\nエッジ2つが入れ替わり：内側の2回転を使う短い手順。';

  @override
  String get introHoldSixParity => '最後の段を上に。反転したエッジを前に。2つ入れ替わっていれば前と奥に。';

  @override
  String get introWhySixParity =>
      '4×4と同じく、6×6もエッジ1つの反転か2つの入れ替わりで終わることがあります。内側の層の手順でそれだけを直せます。';

  @override
  String get stepFivePieces => '5×5のパーツ';

  @override
  String get stepFivePiecesBody =>
      '各面の真ん中のピースは動かないので、配色をまちがえることはありません。そのまわりにセンターピースが8つあり、コーナーセンターとエッジセンターが入れ替わることはありません。エッジは真ん中のピースとウイング2つです。';

  @override
  String get stepFiveSlices => '3種類の回転';

  @override
  String get stepFiveSlicesBody =>
      '外側の回転は1つの面を回します。ワイド回転は面とその奥の層をいっしょに回します。内側の層の回転は中の層だけを回すので、外側を崩さずにパーツが入れ替わります。';

  @override
  String get stepFiveCenterBar => 'センターバー';

  @override
  String get stepFiveCenterBarBody =>
      '同じ色のセンターピースを3つ並べ、内側の層で差し込み、上を回して層を戻します。バーを入れる手が、完成したセンターも戻します。バー3本でセンター1つです。';

  @override
  String get stepFiveCenterSwap => '崩さずに入れ替える';

  @override
  String get stepFiveCenterSwapBody =>
      'センターパーツを1つだけ動かすには、内側の層を回し、上面を回し、層を戻して上面も戻します。完成したセンターは毎回元に戻ります。';

  @override
  String get stepFiveEdgePair => 'ウイングを中央エッジにつなげる';

  @override
  String get stepFiveEdgePairBody =>
      '前面でウイングを真ん中のエッジのとなりに並べ、内側の層を下げ、短いトリガーで未完成のエッジと入れ替えて、内側の層を戻します。';

  @override
  String get stepFiveEdgeLast => '最後のエッジ';

  @override
  String get stepFiveEdgeLastBody =>
      '入れ替えに使える空きエッジがなくなったら、層、反転、層です。ワイド回転、短いトリガー、ワイド回転の戻しで、完成したエッジをくずさずに最後のエッジをペアにします。';

  @override
  String get stepFiveAsThree => 'これで3×3';

  @override
  String get stepFiveAsThreeBody =>
      'センターとエッジができれば、5×5は大きな3×3です。外側の回転だけで1段ずつ進めます：白クロスとコーナー、中段、黄色の段。5×5にPLLパリティはありません。';

  @override
  String get stepFiveEdgeParity => '最後のエッジのウイングを戻す';

  @override
  String get stepFiveEdgeParityBack => '崩れたエッジが奥にある';

  @override
  String get stepFiveEdgeParityBody =>
      '最後のエッジの外側のウイング2つが入れ替わって、反転して見えることがあります。5×5にある唯一のパリティです。上の段の前に置き、内側の層の手順を1回します。ほかはすべて元に戻ります。';

  @override
  String get stepSixPieces => '6×6のパーツ';

  @override
  String get stepSixPiecesBody =>
      '4×4と同じく6×6にも固定のセンターはなく、16個のセンターピースで各面の色ができます。まずコーナーで色の並びを確かめましょう。エッジにはウイングが4つ、外側2つと内側2つです。';

  @override
  String get stepSixSlices => '深い層を回す';

  @override
  String get stepSixSlicesBody =>
      'ワイド回転は面から2層または3層を動かせます。2層目や3層目の内側の層が、センターとエッジの道具です。';

  @override
  String get stepSixCenterBar => '4つ並びのバー';

  @override
  String get stepSixCenterBarBody =>
      '同じ色のセンターピースを4つ並べ、内側の層で横に並べていきます。層は毎回戻し、面が1色の4×4ブロックになるまで続けます。';

  @override
  String get stepSixCenterSwap => '1つずつ動かす';

  @override
  String get stepSixCenterSwapBody =>
      '3層目を回し、上を回し、戻し、上を戻す。センターピースが1つ動き、完成したセンターは戻ります。バーが入らない最後の2つのセンターで使います。';

  @override
  String get stepSixEdgePair => '4パーツで1本のエッジ';

  @override
  String get stepSixEdgePairBody =>
      '深いワイド層で1つのエッジのウイング4つを前面に集め、短いトリガーで未完成のエッジと入れ替えて、ワイド層を戻します。';

  @override
  String get stepSixEdgeLast => '最後のエッジ';

  @override
  String get stepSixEdgeLastBody =>
      '深いワイド回転とその戻しの間に短いトリガーを入れて最後のエッジをペアにします。完成したエッジはそのままです。ピースを取り出すために完成したエッジをくずさないこと。';

  @override
  String get stepSixAsThree => 'これで3×3';

  @override
  String get stepSixAsThreeBody =>
      '4×4のセンターとペアのエッジができたら、外側の回転だけで6×6を3×3のように1段ずつ解きます。最後にエッジ1つの反転や2つの入れ替わりがあれば、それはパリティでまちがいではありません。';

  @override
  String get stepSixOllParity => 'エッジ1本の反転';

  @override
  String get stepSixOllParityBody =>
      '最後の段でエッジが1つだけ反転して見えたらパリティです。上の段の前に置いて長い手順をします。ウイング4つすべてを反転させ、上の左右のエッジも入れ替えますが、下の2段にはふれません。';

  @override
  String get stepSixPllParity => 'エッジ2本の入れ替わり';

  @override
  String get stepSixPllParityBody =>
      '最後の最後でエッジ2つが入れ替わって見えたら、上の段の前と奥に置き、内側の2回転を使う短い手順をします。2つのエッジのウイング4つがすべて入れ替わります。';

  @override
  String get stepSixWingRule => 'ウイングは4つ？それとも2つ？';

  @override
  String get stepSixWingRuleBody =>
      '6×6のエッジは4つのウイングでできています。反転して見えるエッジを直す前によく見ましょう。4つのウイングすべてが反転していれば、通常の3層OLLパリティを使います。内側の2つのウイングだけが反転していれば、内側ウイングのパリティを使います。キューブは内側ウイングのケースを表示しています。';

  @override
  String get stepSixInnerWingParity => '内側のウイング2つが反転';

  @override
  String get stepSixInnerWingParityBody =>
      'ここでは前の上のエッジの外側ウイングは正しく、内側の2つだけが反転しています。そのエッジを上の段の前に置き、3番目のスライス（3R、3L）だけを回します。内側のウイングが元に戻り、ほかの部分はそろったままです。';

  @override
  String get stageTwoFirstLayer => '下の層を作る';

  @override
  String get stageTwoTopColor => '上面を1色にする';

  @override
  String get stageTwoFinish => 'コーナーを仕上げる';

  @override
  String get explainTwoFirstLayer => '下の層を完成させます。4つのコーナーがそろい、側面の色とも合います。';

  @override
  String get explainTwoTopColor => '下の層を崩さずに、上の4枚のシールが同じ色になるまで回します。';

  @override
  String get explainTwoFinish => '最後のコーナーを正しい位置に移して完成させます。';

  @override
  String get tabSolve => '解く';

  @override
  String get tabScan => 'スキャン';

  @override
  String get tabAcademy => 'アカデミー';

  @override
  String get tabTrain => 'トレーニング';

  @override
  String get openCubeSolver => '3Dキューブとソルバーを開く';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'トレーニング';

  @override
  String get trainSubtitle => '毎日スキルを磨こう。';

  @override
  String get settings => '設定';

  @override
  String get settingsSoundHaptics => 'サウンドと振動';

  @override
  String get settingsSoundHapticsDesc => 'キューブを回すときのクリック音と振動。';

  @override
  String get settingsAnimationSpeed => '標準のアニメーション速度';

  @override
  String get settingsAnimationSpeedDesc => '手順を再生するときにキューブが回る速さ。';

  @override
  String get settingsResetProgress => '進捗をリセット';

  @override
  String get settingsResetProgressDesc => 'アカデミーの完了したレッスンとデイリー連続記録を消去します。';

  @override
  String get resetProgressTitle => 'すべての進捗をリセットしますか？';

  @override
  String get resetProgressBody => '完了したレッスンとデイリー連続記録が消去されます。元に戻せません。';

  @override
  String get resetProgressDone => '進捗をリセットしました。';

  @override
  String get cancel => 'キャンセル';

  @override
  String get settingsPrivacyAds => 'プライバシーと広告';

  @override
  String get settingsPrivacyAdsDesc => '広告の同意設定を確認・変更できます。';

  @override
  String get playbackPrevious => '前へ';

  @override
  String get playbackNext => '次へ';

  @override
  String fastSolveMoves(int count) {
    return '$count手で完成！';
  }

  @override
  String get feedbackTitle => '次のバージョンを一緒に作ろう';

  @override
  String get feedbackBody => '機能の提案や、CubeMentor の次のバージョンへのご意見はこちらまで：';

  @override
  String get feedbackEmailCopied => 'メールアプリが見つからないため、アドレスをクリップボードにコピーしました。';

  @override
  String get adWatchToUnlock => '広告を見る';

  @override
  String get adLoading => '短い動画を読み込み中…';

  @override
  String get adRewardNotEarned => '最後まで視聴するとロックが解除されます。';

  @override
  String get adUnavailableFreePass => '現在視聴できる動画がありません。今回は無料で解除しました。';

  @override
  String get settingsPrivacyAdsError =>
      'プライバシー設定を開けませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get celebrateAnon => 'やったね！';

  @override
  String get celebrateCubeSolved => 'キューブ完成！';

  @override
  String get celebrateDailyDone => 'デイリーチャレンジ達成！';

  @override
  String fastSolveRatio(int count, int limit) {
    return '$count / $limit 手';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    return 'どんなスクランブルも$limit手以内で揃えられます';
  }

  @override
  String get patternsNotNow => '今はしない';

  @override
  String get settingsColorScheme => 'キューブの配色';

  @override
  String get colorSchemeWestern => '西洋配色';

  @override
  String get colorSchemeJapanese => '日本配色';

  @override
  String get colorSchemeWesternDesc => '白の反対が黄、青の反対が緑';

  @override
  String get colorSchemeJapaneseDesc => '白の反対が青、黄の反対が緑';

  @override
  String dailyYourTime(String time) {
    return 'あなたのタイム：$time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'キューブを観察できるのは$seconds秒です。タップでカウントダウン開始。';
  }

  @override
  String get timerInspectTapReady => '準備ができたらタップして解き始めよう';

  @override
  String timerInspectPlus2(int seconds) {
    return 'インスペクションが$seconds秒を超えたため自動でスタート：+2秒のペナルティ';
  }

  @override
  String timerAvgOf(int count) {
    return '$count回の平均';
  }

  @override
  String get timerAvgNote => '平均は最速と最遅のタイムを除いて計算';

  @override
  String get timerPbSub => 'ベストタイム';

  @override
  String get timerPlus2Caption => '+2秒のペナルティ';

  @override
  String get timerDnfCaption => '未完了（DNF）';

  @override
  String get timerDeleteCaption => 'このソルブを削除';

  @override
  String get patternBullsEye => 'ブルズアイ';

  @override
  String get patternFramedCenter => '額縁センター';

  @override
  String get patternBlockCheckerboard => 'ブロック市松模様';

  @override
  String get patternCubeInCubeInCube => 'キューブ・イン・キューブ・イン・キューブ';

  @override
  String get patternUnionJack => 'ユニオンジャック';

  @override
  String get patternKilt => 'キルト';

  @override
  String get patternSixTs => '6つのT';

  @override
  String get patternTwinPeaks => 'ツインピークス';

  @override
  String get patternSpiral => 'スパイラル';

  @override
  String get patternTetris => 'テトリス';

  @override
  String get patternSpots => 'センタードット';

  @override
  String get patternStripes => 'ストライプ';

  @override
  String get patternAnaconda => 'アナコンダ';

  @override
  String get patternZigzag => 'ジグザグ';

  @override
  String get patternFourSpots => '4つのドット';

  @override
  String get patternGreenMamba => 'グリーンマンバ';

  @override
  String get patternPlusMinus => 'プラスマイナス';

  @override
  String guideStepCounter(int current, int total) {
    return 'ステップ $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return '手順 $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return '$current / $total 手目';
  }

  @override
  String get dailyStep1Title => 'ステップ1：キューブを崩す';

  @override
  String get dailyStep2Title => 'ステップ2：キューブを解く';

  @override
  String dailyPersonalBest(String time) {
    return '自己ベスト：$time';
  }

  @override
  String get dailyRecentDays => '最近の記録';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日連続！絶好調！',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'スクランブル完了！さあ解いてみよう';

  @override
  String get dailyCongratsTitle => 'おめでとう！';

  @override
  String dailyCongratsBody(String time) {
    return '今日のチャレンジを$timeで解きました。';
  }

  @override
  String get dailyCongratsDone => 'チャレンジに戻る';

  @override
  String patternsSizeChip(String size, int count) {
    return '$size • $count種類';
  }

  @override
  String get doubleTurnBadge => '2回回す・180°';

  @override
  String get homeAcademy => 'アカデミー';

  @override
  String get homePatterns => 'クールな模様';

  @override
  String get homePractice => 'タイマー＆デイリー';

  @override
  String get homeTapToPlay => 'キューブをタップして3Dで遊ぶ';

  @override
  String get homeScanSolveDesc => 'カメラまたは手動入力';

  @override
  String get homeAcademyDesc => 'ステップごとのレッスン';

  @override
  String get homePatternsDesc => '美しい3Dパターン';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => '今日のチャレンジが待っています';

  @override
  String get scanChoiceSubtitle => 'どの方法で始めますか？';

  @override
  String get scanChoiceCamera => 'カメラでスキャン';

  @override
  String get scanChoiceCameraDesc => '各面をカメラに映すと解き方がわかります。';

  @override
  String get academyAllSizes => 'すべてのサイズ';

  @override
  String homeAcademyProgress(int done, int total) {
    return '$done / $total レッスン完了';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total 完了';
  }

  @override
  String get lessonStageConcept => '解説';

  @override
  String get lessonStageExamples => '例';

  @override
  String get lessonStagePractice => '実践';

  @override
  String get lessonStageNext => 'できた！';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'ステージ $index/$total：$name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return '例 $index/$total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return '練習 $index/$total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'そのまま「$lesson」へ進みます。';
  }

  @override
  String get lessonFreePractice => '自由練習';

  @override
  String freePracticeBanner(String topic) {
    return '自由に練習：最初から「$topic」までキューブをそろえよう！';
  }

  @override
  String get pieceColorSeparator => '・';

  @override
  String cueFaceTurn(String face) {
    return '$faceのセンターの面を矢印の向きに回します。センターは動かず、まわりのパーツだけが移動します。';
  }

  @override
  String cueTrigger(String front) {
    return '右手の手順、$frontを手前に：右面を上へ、上面を左へ、右面を下へ、上面を右へ戻します。';
  }

  @override
  String get cueTriggerBack => '6回続けると、キューブはぴったり元の状態に戻ります。6は魔法の数！';

  @override
  String cueSliceInner(String face) {
    return '$faceの面のとなりの内側の層だけを回します。面そのものは動かないので、センターが分かれます。';
  }

  @override
  String cueSliceWide(String face) {
    return 'ワイドムーブ：$faceの面ととなりの内側の層が、1枚の厚い層のように一緒に回ります。';
  }

  @override
  String cueTurnCube(String top, String front) {
    return '$topのセンターが上、$frontのセンターが手前になるよう、キューブ全体を持ち替えます。';
  }

  @override
  String get cueTurnTop => '次の手順の準備として、矢印のとおり上の層だけを回します。';

  @override
  String get cueAlignTop => '最後の一手：上の層を回して色をそろえます。完成！';

  @override
  String cueCrossTop(String piece, String center) {
    return '$pieceのエッジは上の層にあります。$centerのセンターの真上に来るまで上を回し、その面を2回回して下ろします。';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return '$pieceのエッジが中段にはまっています。上に出して$centerのセンターの上にそろえ、下ろします。';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return '$pieceのエッジは位置は合っていますが反転しています（白が横向き）。いったん外して白を上にして上の段に出し、$centerのセンターの横へ下ろします。';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'CFOPでは下の面も回してかまいません。$pieceのエッジを下ろし、下を回して$centerのセンターにそろえます。';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return '$pieceのコーナーが、$aと$bの面の間にある自分の場所の真上に来るまで上を回します。正しい向きで入るまで右手の手順をくり返します。';
  }

  @override
  String cueCornerTwisted(String piece) {
    return '$pieceのコーナーは位置は合っていますがねじれています。1回のトリガーで外に出し（代わりに黄色いコーナーが入ります）、白が下を向いて戻るまで同じ場所でくり返します。キューブを回して追いかけないこと。';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return '$pieceのエッジが$aのセンターとそろうまで上を回し、右下の$aと$bの間へ入れます。';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return '$pieceのエッジが$aのセンターとそろうまで上を回し、左下の$aと$bの間へ入れます。';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return '$pieceのエッジは位置は合っていますが反転しています。そこに黄色いエッジを入れて上に押し出し、$aと$bの間に入れ直します。';
  }

  @override
  String cueYellowLine(String front) {
    return '黄色の一直線：線が左右に伸びるよう上を回し、$frontを手前にしたまま黄色十字の手順を回します。';
  }

  @override
  String cueYellowL(String front) {
    return '黄色のL字：L字が左奥を向くよう上を回し、$frontを手前にしたまま手順を回します。一直線に変わります。';
  }

  @override
  String cueYellowDot(String front) {
    return '黄色はセンターだけ：点です。$frontを手前にして手順を1回するとL字になります。点は3回かかることもあるので、続けましょう。';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return '$pieceのエッジが$centerのセンターとそろうまで上を回します。';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'そろった2つのエッジが奥と右にあります。$frontを手前にして入れ替えの手順を回すと、手前と左のエッジが入れ替わります。';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'そろったエッジが向かい合っています。$frontを手前にして入れ替えを1回回すと、となり合う2つがそろいます。';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return '$pieceのコーナーはもう自分の場所にあります。右手前に置いたまま、$frontを手前にして残り3つのコーナーを入れ替えます。';
  }

  @override
  String cueCornersNone(String front) {
    return 'まだ黄色のコーナーがどれも自分の場所にありません。$frontを手前にして1回入れ替えると、1つが正しい場所に入ります。';
  }

  @override
  String cueTwistCorner(String piece) {
    return '右手前の$pieceのコーナーを回します。黄色が上を向くまで下のトリガーを2回ずつくり返します。下の段は今くずれて見えますが、最後のコーナーで元に戻ります！';
  }

  @override
  String cueTwistFour(String piece) {
    return '今回は$pieceのコーナーに4回必要です。続けましょう。黄色は必ず2回か4回で上を向きます。';
  }

  @override
  String get cueTwistNext =>
      '上の層だけを回して、次のねじれたコーナーを右手前へ持ってきます。今はキューブ全体を持ち替えないで！';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return '上で$pieceのコーナーと$edgeのエッジをペアにし、$aと$bの間のスロットに入れます。';
  }

  @override
  String cueF2lStuck(String piece) {
    return '$pieceのコーナーが違うエッジと一緒にスロットにはまっています。まず上に出してから、ペアを作って入れます。';
  }

  @override
  String cueOllSune(String front) {
    return '$frontを手前にしてSuneを回し、黄色のコーナーを上に向けます。';
  }

  @override
  String cueOllSuneAgain(String front) {
    return '今回はSune 1回では足りません。上を回して、$frontを手前にもう一度Suneを回します。';
  }

  @override
  String cuePllCorners(String front) {
    return '2つのコーナーを入れ替えます。そろったペア（ヘッドライト）を左に、$frontを手前にしてT-permを回します。';
  }

  @override
  String cuePllEdges(String piece) {
    return 'コーナーは完成です。$pieceのエッジを奥に置いたまま、残り3つのエッジをU-permで入れ替えます。';
  }

  @override
  String get cuePllNoEdge =>
      '上のエッジはまだどれもセンターとそろっていません。どの向きからでもU-permを1回回すと、1つがそろいます。';

  @override
  String cueTwoSwapAdjacent(String front) {
    return '上のとなり合う2つのコーナーを入れ替えます。そろったペアを左に、$frontを手前にして入れ替えの手順を回します。';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return '入れ替える2つのコーナーは対角にあります。$frontを手前にして対角入れ替えを回します。';
  }

  @override
  String cueCenterCycle(String color) {
    return 'はぐれた$colorのセンターパーツを、センターの3-サイクルで戻します：内側の層、上、内側の層、そしてすべて元へ。';
  }

  @override
  String cueCenterBar(String color) {
    return '$colorのセンターパーツが1列まるごと違う面にあります。内側の層で持ち上げ、上を回して、元の面へ戻します。';
  }

  @override
  String cueEdgePair(String piece) {
    return '$pieceのエッジの2つのパーツをペアにします：並べて内側の層を回し、右手の手順でペアでないエッジと入れ替え、層を戻します。';
  }

  @override
  String cueEdgeLast(String piece) {
    return '最後のエッジ：$pieceのエッジを最後の2エッジの手順でペアにします。完成したエッジはくずれません。';
  }

  @override
  String cueParityOll(String front) {
    return 'OLLパリティ：上のエッジが1つ反転しています。3×3では起こりません。$frontを手前にしてそのエッジを前に置き、通常のOLLの前にパリティの手順をします。';
  }

  @override
  String get cueParityPll =>
      'PLLパリティ：上のエッジが2つ入れ替わっています。3×3では起こりません。前と奥に置いてパリティの入れ替えをし、上の段を合わせます。';

  @override
  String cueParityFive(String front) {
    return 'エッジパリティ：1つのエッジの外側のウイング2つが入れ替わっています。5×5の唯一のパリティです。$frontを手前にしてそのエッジを前に置き、手順を1回します。';
  }

  @override
  String cueParityInnerWing(String front) {
    return '内側ウイングのパリティ：上のエッジの内側のウイング2つだけが反転しています。$frontを手前にしてそのエッジを前に置き、3番目のスライスだけを回します。';
  }

  @override
  String get wingRuleAllFour => '4つのウイングすべてが反転';

  @override
  String get wingRuleAllFourFix => '3層OLLパリティ（3Rw）';

  @override
  String get wingRuleInnerTwo => '内側の2つのウイングだけが反転';

  @override
  String get wingRuleInnerTwoFix => '内側ウイングのパリティ（3R）';

  @override
  String get onboardingSkip => 'スキップ';

  @override
  String get onboardingNext => '次へ';

  @override
  String get onboardingStart => 'はじめる';

  @override
  String get onboardingWhatTitle => 'キューブが数秒でそろう。';

  @override
  String get onboardingWhatBody => '2×2から6×6まで、解いて、学んで、遊ぼう。';

  @override
  String get onboardingScanTitle => 'かざして、スキャンして、完成！';

  @override
  String get onboardingScanBody => 'カメラを向けて、3Dの解法に従うだけ。';

  @override
  String get onboardingLearnTitle => 'アカデミーで学ぶ';

  @override
  String get onboardingLearnBody => '短いレッスンでゼロから完成まで。';

  @override
  String get scanChoiceManualDesc => '各面の色をステッカーごとにタップで入力します。';

  @override
  String get scanChoiceManual => '色を手動で入力';

  @override
  String get scanTryAgain => 'もう一度試す';

  @override
  String get scanEditManually => '色を手動で直す';

  @override
  String get crownExplain => '段とはキューブの横一層のことです。1段目は下の白い段、2段目は中段、3段目は上の黄色い段です。';

  @override
  String get lessonObjectiveHeading => 'きみのミッション';

  @override
  String get dirRowTop => '前面のいちばん上の列';

  @override
  String get dirRowBottom => '前面のいちばん下の列';

  @override
  String get dirColumnRight => '前面の右の列';

  @override
  String get dirColumnLeft => '前面の左の列';

  @override
  String get solveChoiceTitle => 'どの方法で解きますか？';

  @override
  String get solveChoiceFastDesc => 'いちばん短い解法を1手ずつ。';

  @override
  String get solveChoiceGuidedDesc => '段ごとにそろえる解法を一歩ずつ学びます。';

  @override
  String get guidedSolvedTitle => '完成！';

  @override
  String get guidedSolvedBody => 'すべてのステップをたどってキューブを完成させました。';

  @override
  String get solveAgain => 'もう一度解く';

  @override
  String get backToHome => 'ホームに戻る';

  @override
  String get dailyStatTime => '今日のタイム';

  @override
  String get dailyStatBest => '自己ベスト';

  @override
  String get dailyStatStreak => '現在の連続記録';

  @override
  String get dailyStatBestStreak => '最長連続記録';

  @override
  String get privacyPolicyTitle => 'プライバシーポリシー';

  @override
  String get settingsPrivacyPolicyDesc => 'CubeMentor が保存するものと広告が使うもの。';

  @override
  String get privacyIntro =>
      'CubeMentor はアカウントも独自のサーバーも使わずに動作します。このページでは、端末に残るものと広告パートナーが使うものを説明します。';

  @override
  String get privacyDataTitle => 'データは端末の中だけに';

  @override
  String get privacyDataBody =>
      '言語、設定、レッスンの進み具合、タイム、デイリーの連続記録はこの端末にだけ保存されます。サーバーがないため、私たちが受け取ることはありません。アプリを削除すると消去されます。';

  @override
  String get privacyCameraTitle => 'カメラ';

  @override
  String get privacyCameraBody =>
      'カメラはキューブをスキャンしている間だけ使われます。ステッカーの色を読み取るため映像は端末内で解析され、写真や動画が保存・送信されることはありません。';

  @override
  String get privacyAdsTitle => '広告';

  @override
  String get privacyAdsBody =>
      'このアプリは Google AdMob の広告を表示します。Google のプライバシーポリシーに記載のとおり、Google は広告の表示と効果測定のために端末の識別子や広告とのやり取りのデータを使うことがあります。法律で必要な地域では先に同意を求め、設定から変更できます。';

  @override
  String get privacyContactTitle => 'お問い合わせ';

  @override
  String privacyContactBody(String email) {
    return 'プライバシーについてのご質問は $email までお寄せください。';
  }

  @override
  String get scanTurnLeftShort => '左に回す';

  @override
  String get scanTurnRightShort => '右に回す';

  @override
  String get scanTurnDownShort => '下に倒す';

  @override
  String get scanTurnUpShort => '上に倒す';

  @override
  String get scanFlipCube => 'キューブをひっくり返す（180°）';

  @override
  String get scanPreviewBadge => 'プレビュー · 最終的な色は6面の後に確認';

  @override
  String get scanRescanThisFace => 'この面をスキャンし直す';

  @override
  String get scanStartOverTitle => '最初からやり直しますか？';

  @override
  String get scanStartOverBody =>
      'スキャンした6面がすべて消えます。1面だけ直すなら、その面だけをスキャンし直してください。';

  @override
  String get scanZoomHint => '面をタップすると拡大して色を直せます';

  @override
  String get scanFaceEditorDone => '完了';

  @override
  String get scanReportInaccurate => 'スキャンの誤りを報告';

  @override
  String get scanReportSaved => 'スキャナー改善のため、この端末にスキャンを保存しました。';

  @override
  String get scanReportCopy => 'コピー';

  @override
  String get scanReportCopied => 'スキャンデータをコピーしました';

  @override
  String get scanReportFailed => 'スキャンを保存できませんでした。';

  @override
  String get scanIssueInnerCenters =>
      'センターのステッカーに誤りがあるようです：各色のセンターは同じ数になるはずです。';

  @override
  String get scanIssueEdges => '点滅しているエッジのステッカーを確認しよう：色が合わないよ。';

  @override
  String solveTitle(int size) {
    return '$size×$size 解法';
  }

  @override
  String get resetView => '視点をリセット';

  @override
  String get holdTitle => 'キューブをこう持ちます';

  @override
  String get holdFlipBack =>
      '最後にスキャンしたのは下面です。上面を一度手前に倒して、最初にスキャンした面がまた手前を向くようにします。';

  @override
  String get holdPromptScanned => '最初の面をスキャンしたときと同じ持ち方にします：その面を手前、同じ面を上に。';

  @override
  String get holdReady => '準備OK、解こう';

  @override
  String get timerNewScramble => '新しいスクランブル';

  @override
  String get introDetailsToggle => 'しくみ';

  @override
  String get glossaryDaisy => 'デイジー＝黄色のセンターと、そのまわりの4つの白いエッジ。花のような形です。';

  @override
  String get glossaryPetal => '花びら＝その白いエッジのひとつ。白いシールが上を向いています。';

  @override
  String get glossarySune => 'Sune＝上の角をひねって、上の面を全部黄色にする7手の短い手順の名前。';

  @override
  String get glossaryPerms => 'Tパーム・Yパーム・Uパーム＝上のパーツの位置を入れ替える手順。文字は入れ替えの形を表します。';

  @override
  String get glossaryHeadlights =>
      'ヘッドライト＝上の段の1つの側面に並んだ同じ色の2枚のシール。車の2つのライトのようです。';

  @override
  String get glossaryParity =>
      'パリティ＝3×3では起きない状態（たとえばエッジが1つだけ反転）。あなたのミスではありません。専用の手順1つで直せます。';

  @override
  String get glossaryOllPll => 'OLL＝上の面を全部黄色にする。PLL＝そのあと上のパーツを正しい位置に動かす。';

  @override
  String get glossaryF2l => 'F2L＝最初の2段：白い角を、真ん中のエッジといっしょに入れます。';

  @override
  String lessonMoveOf(int current, int total) {
    return '$total手中 $current手目';
  }

  @override
  String get patternSuperflipSub => 'すべてのエッジが反転';

  @override
  String get settingsDailyReminder => '毎日のリマインダー';

  @override
  String settingsDailyReminderDesc(String time) {
    return '今日のチャレンジが未完了なら$timeにお知らせ';
  }

  @override
  String reminderEnabled(String time) {
    return '毎日$timeにリマインダーを設定しました';
  }

  @override
  String get reminderPermissionDenied =>
      '通知がブロックされています。リマインダーを受け取るには、端末の設定で CubeMentor の通知を許可してください。';

  @override
  String get reminderChannelName => 'デイリーチャレンジのリマインダー';

  @override
  String get reminderNotificationTitle => 'デイリーチャレンジが待っています';

  @override
  String get reminderNotificationBody => '新しいスクランブルの準備ができました。数分で連続記録をキープ！';

  @override
  String dailyReminderOffer(String time) {
    return '明日のチャレンジを$timeにお知らせしますか？';
  }

  @override
  String get dailyReminderOfferAction => 'お知らせする';

  @override
  String get privacyRemindersTitle => 'リマインダー';

  @override
  String get privacyRemindersBody =>
      '毎日のリマインダーは、オンにしない限りオフのままです。通知は端末上でシステムが予約し、私たちや他の誰にも何も送信されません。設定からいつでもオフにできます。';

  @override
  String get privacyDiagnosticsTitle => 'クラッシュレポート';

  @override
  String get privacyDiagnosticsBody =>
      'このアプリには独自のクラッシュレポート機能はありません。使用状況と診断情報を Google と共有することを端末で許可している場合、Google Play が独自のポリシーに基づいてクラッシュやパフォーマンスのレポートを受け取ることがあります。私たちが見るのは集計された統計のみです。';

  @override
  String get patternPlaySteps => 'ステップごとに再生';

  @override
  String get patternPreviewHint => 'ドラッグして模様を回し、すべての面を見てみよう';

  @override
  String get scanPaintHint => '下で色を選び、ステッカーをタップして塗ります・面を長押しすると大きく編集できます';

  @override
  String get scanFaceEditorHint => 'ステッカーをタップして塗ります・周りの帯は隣の面を示します';

  @override
  String get scanFriendlyRetry => 'うまくいかなかった？大丈夫、もう一度スキャンしてみよう';

  @override
  String get scanScanAgain => 'もう一度スキャン';

  @override
  String get solveSomethingWrong => '何かおかしい？';

  @override
  String get solveRescanBody => '始めたけど何かずれてしまった？今スキャンし直せば、さらに短い解法が手に入ります！';

  @override
  String get solveRescanNow => '今すぐスキャンし直す';

  @override
  String get solveKeepGoing => 'このまま続ける';

  @override
  String solvedInMoves(int count) {
    return '$count手で完成！';
  }

  @override
  String patternDoneInMoves(int count) {
    return '$count手で模様が完成！';
  }

  @override
  String get patternDoneBody => 'きれい！キューブを回して、いろいろな面から眺めてみよう。';

  @override
  String get solvedCelebrationBody => 'よくできました！すべての面がまた一色になりました。';

  @override
  String get celebrationContinue => 'やった！';

  @override
  String get homePlay3d => '3Dで遊ぶ';

  @override
  String get infoMore => 'くわしく';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '無料のレッスンと模様をあと$countつ開いています…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return '上：$top・手前：$front';
  }

  @override
  String get chunkTopTurn => '上の層を回す';

  @override
  String get chunkCubeTurn => 'キューブ全体を持ち替え';

  @override
  String get chunkRightTrigger => '右フック';

  @override
  String get chunkLeftTrigger => '左フック';

  @override
  String get chunkDownTrigger => 'コーナーひねり';

  @override
  String get chunkTuckIn => '差し込み';

  @override
  String get chunkHalfTurn => '2回転';

  @override
  String get chunkYellowCross => 'クロスメーカー';

  @override
  String get chunkSune => 'さかなスピン';

  @override
  String get chunkEdgeSwap => 'エッジ入れ替え';

  @override
  String get chunkCornerCycle => 'コーナー回転木馬';

  @override
  String get chunkEdgeRight => '右へスライド';

  @override
  String get chunkEdgeLeft => '左へスライド';

  @override
  String get chunkTPerm => 'Tスイッチ';

  @override
  String get chunkUPerm => 'エッジ回転木馬';

  @override
  String get chunkYPerm => 'ななめジャンプ';

  @override
  String get chunkCenterCycle => 'センターシャッフル';

  @override
  String get chunkCenterBar => 'バースライド';

  @override
  String get chunkEdgePair => 'エッジファスナー';

  @override
  String get chunkEdgeLast => 'ラストファスナー';

  @override
  String get chunkParity => 'エッジ反転直し';

  @override
  String get chunkPllParity => 'エッジ入れ替え直し';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name・$count回中$index回目';
  }

  @override
  String get capCubeTurn => '矢印のとおりにキューブ全体を持ち替えます。層はそのままです。';

  @override
  String get capTopTurn => '次の手順の準備として、上の層だけを回します。';

  @override
  String capCrossLineUp(String piece, String center) {
    return '$pieceのエッジが$centerのセンターの真上に来るまで、上だけを回します。';
  }

  @override
  String capCrossDrop(String center) {
    return '$centerの面を2回回します。エッジが白のセンターのとなりに下ります。';
  }

  @override
  String capCrossLift(String piece) {
    return '場所がちがいます！その面を2回回して、$pieceのエッジを上に上げます。';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return '$pieceのエッジを上に上げます：横の面を上へ、上を回し、横の面を下へ。';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return '$pieceのエッジが逆向きです。前の面を1回回して取り出します。';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return '$pieceのエッジが右上に来て、白いシールが右を向くまで、上だけを回します。';
  }

  @override
  String capCrossSideDown(String center) {
    return '右面を下へ：エッジが$centerのセンターの隣に来ます。';
  }

  @override
  String get capCrossSideIn => '前面を1回：エッジが白を下にして入ります。';

  @override
  String get capCrossSideRestore => '右面を上へ戻し、そろえたパーツを元の場所に戻します。';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return '$pieceのコーナーが$aと$bの間の場所の上に来るまで、上だけを回します。';
  }

  @override
  String get capCornerTuck => '差し込み：右の面を上へ、上をよけて、右の面を下へ。白が下になります。';

  @override
  String get capCornerRepeat => 'もう一度同じトリガー。1回ごとにコーナーが少し回ります。場所は右手前のまま。';

  @override
  String capCornerPop(String piece) {
    return '$pieceのコーナーが自分の場所にはまっています。最初のトリガーで上に取り出します。';
  }

  @override
  String capCornerLast(String piece) {
    return '最後のトリガー：$pieceのコーナーが白を下にして入ります！';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return '$pieceのエッジの手前の色が$centerのセンターとそろうまで、上だけを回します。';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'パート1：$pieceのエッジをよけて、場所のコーナーを上に上げます。';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'パート2：コーナーを下に戻すと、エッジが$aと$bの間に入ります。';
  }

  @override
  String capMiddlePopOut(String piece) {
    return '$pieceのエッジが自分の場所にはまっています。上のエッジをどれか入れて押し出します。';
  }

  @override
  String capMiddleAgain(String piece) {
    return '$pieceのエッジが上に来ました。そろえて、さっきと同じように入れます。';
  }

  @override
  String get capYellowAimL => '黄色のL字が左奥を向くように、上だけを回します。';

  @override
  String get capYellowAimLine => '黄色の線が左右に通るように、上だけを回します。';

  @override
  String get capYellowDot => '点：黄色のセンターだけ。1回でL字になります。';

  @override
  String get capYellowL => 'L字：この1回で一直線になります。';

  @override
  String get capYellowLine => '一直線：あと1回で黄色の十字が完成！';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return '$pieceのエッジと$centerのように、2つのエッジがそろうまで上だけを回します。2つそろった、やった！';
  }

  @override
  String get capEdgesSwap => '奥と右のエッジはもうそろっています。エッジ交換で手前と左を入れかえます。';

  @override
  String get capEdgesOpposite =>
      '向かい合うエッジだけがそろっています。ここから1回交換すると、となり合う2つがそろいます。';

  @override
  String capCornersHome(String piece) {
    return '$pieceのコーナーはもう正しい場所です。右手前に置いたまま、ほかの3つを動かします。';
  }

  @override
  String get capCornersNone => '正しい場所にある黄色のコーナーはまだありません。ここから1回回すと1つそろいます。';

  @override
  String capTwist(String piece) {
    return '下トリガーを2回：$pieceのコーナーが1段回ります。黄色が上になるまで2回ずつくり返します。';
  }

  @override
  String get capTwistKeepGoing => 'そのまま続けて！下がくずれて見えますが、最後のコーナーで元にもどります。';

  @override
  String get capTwistDone => '黄色が上に：このコーナーは完成！';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return '$pieceのエッジは下にありますが、場所がちがいます。上に上げて$centerのセンターの上にそろえ、下ろします。';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return '$pieceのエッジは上にありますが、白が横を向いています。右上に持ってきて、右を下、前、右を上：$centerのセンターの隣に入ります。';
  }

  @override
  String get stepCrossWrongSlot => '場所ちがいのエッジ';

  @override
  String get stepCrossFlipped => '向きが逆のエッジ';

  @override
  String get stepCrossTopSide => '白が横向き';

  @override
  String get stepCrossTopSideBody =>
      '上にある白エッジの白いシールが横を向いていると、180°回転では反転して入ってしまいます。かわりに、もう一方の色のセンターを手前にして、エッジが右上に来て白が右を向くまで上を回します。それから右面を下へ、前面を1回、右面を上へ戻します。';

  @override
  String get stepCornersFacing => '白が手前を向いている';

  @override
  String get stepCornersStuck => '下にはまったコーナー';

  @override
  String get stepMiddleStuck => '場所にはまったエッジ';

  @override
  String get stepYellowLine => 'ケース：一直線';

  @override
  String get stepYellowL => 'ケース：L字';

  @override
  String get stepYellowDot => 'ケース：点';

  @override
  String get stepEdgesAdjacent => 'となり合う2つがそろう';

  @override
  String get stepEdgesOpposite => '向かい合う2つがそろう';

  @override
  String get stepCornersTwice => '2回回す';

  @override
  String get stepCornersNoneHome => '正しいコーナーがない';

  @override
  String get stepTwistMore => '4回必要なコーナー';

  @override
  String get stepTwoSuneTwice => '上が黄色のコーナー1つ（鏡像）';

  @override
  String get lessonChallengeTitle => '本物のキューブでチャレンジ';

  @override
  String lessonChallenge(String stage) {
    return '自分のキューブをくずして、次のレッスンの前に「$stage」まで5回そろえてみよう！';
  }

  @override
  String get lessonChallengeIntro => 'キューブを持って、このレッスンの動きを手が覚えるまで5回ずつやってみよう。';

  @override
  String get lessonChallengeScan => '自分のキューブをスキャン';

  @override
  String get lessonChallengeOnScreen => '画面でスクランブルキューブ';

  @override
  String get lessonShowWord => '新しいことばを表示';

  @override
  String get introAlgorithmsHeading => 'このレッスンの手順';

  @override
  String get lessonReplay => 'もう一度レッスン';

  @override
  String get cubeSecretsTitle => 'キューブのひみつ';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個発見',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'CubeMentorで動画を最後まで見るたびに、キューブの新しいひみつがひとつ明らかになります。いくつ見つけられるかな？';

  @override
  String get cubeSecretsCompare =>
      '友だちと見比べよう。きみより多くの秘密を見つけているかも。友だちの秘密をのぞかせてもらおう！';

  @override
  String cubeSecretsNumber(int number) {
    return 'ひみつ #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return '次のひみつ：#$number';
  }

  @override
  String get cubeSecretsNextBody => '新しいひみつがここに隠れていて、明かされるのを待っています。';

  @override
  String cubeSecretsWatch(int number) {
    return '動画を見てひみつ #$number を明かす';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'ひみつ解放！（#$number）';
  }

  @override
  String get cubeSecretsThanks => 'やったね！動画を見てくれたおかげで、新しいキューブの秘密が解放されました！';

  @override
  String get cubeSecretsAwesome => 'すごい！';

  @override
  String get cubeSecretsNoVideo => '今は見られる動画がありません。少したってからもう一度試してね！';

  @override
  String get cubeSecretsAllFound => '今のところ、すべてのひみつを見つけました。どんどん回そう！';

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
    return '$count / $total';
  }

  @override
  String get coachMessyBottom => '下の段がくずれて見えても大丈夫。続ければ元にもどるよ！';

  @override
  String get coachYellowDone => '黄色い面が完成！';

  @override
  String challengeStarLabel(int number, int total) {
    return '本物のキューブで $number / $total 回目';
  }

  @override
  String challengeProgress(int count, int total) {
    return '本物のキューブで解けたら星をタップ：$count/$total';
  }

  @override
  String get challengeAllDone => '5回ぜんぶ達成！君は本物のキューバーだ！';

  @override
  String get holdFlipYellowTitle => '黄色を上にひっくり返そう';

  @override
  String get holdFlipYellowBody =>
      'キューブ全体を回して、黄色いセンターを上、白を下にします。アカデミーと同じように、最後までこの向きで持ちます。';

  @override
  String get cubeSecretsDiscoveredTitle => '見つけたひみつ';

  @override
  String get stepTwoFlip => 'ひっくり返そう';

  @override
  String get stepTwoFlipBody =>
      '白い面ができたね！キューブをひっくり返して、白を下、黄色を上にします。黄色が上を向いているコーナーを数えよう：0個、1個、2個のどれかです。次は、ぜんぶ黄色にする楽しい手順を覚えます。';

  @override
  String get stepCornersRight => '白が右を向いている';

  @override
  String get stepMiddleWrongSlot => '違うスロットのエッジ';

  @override
  String get stepMiddleWrongSlotBody =>
      '黄色のないエッジが別のエッジのスロットに入っていることがあります。そこに上のエッジをどれか入れて上に押し出し、そろえて正しい場所に入れます。';

  @override
  String get stepTwistThree => '3つのコーナーがねじれている';

  @override
  String get stepTwistAll => '4つともねじれている';

  @override
  String get stepF2lWhiteUp => '白が上を向いている';

  @override
  String get stepF2lWhiteUpBody =>
      '白が上を向いたコーナーはまだ入れられません。スロットを上げ、上を2回回してスロットを戻すと、白が横を向いてコーナーとエッジがペアになります。それからペアを入れます。';

  @override
  String get stepF2lSplit => 'コーナーとエッジが離れている';

  @override
  String get stepF2lSplitBody =>
      'コーナーとそのエッジが上で離れていたら、入れる前にくっつけます。空いたスロットを使います。上げて、上を回して2つを近づけ、戻します。ペアとして並んだら入れます。';

  @override
  String get stepF2lStuck => 'スロットにはまったピース';

  @override
  String get stepF2lStuckBody =>
      'スロットにはまったり、違うピースとペアになっているコーナーやエッジは、まず出します。短い入れる手で上に出し、ペアにしてほかのペアと同じように入れます。';

  @override
  String get stepOllNoneUp => '上が黄色のコーナーなし';

  @override
  String get stepOllNoneUpBody =>
      '上が黄色のコーナーがない？左手前のコーナーの黄色が左を向くまで上を回してSuneをします。もう一度数えて次のSuneに備えます。上が黄色のコーナーが1つなら左手前に置きます。';

  @override
  String get stepOllTwoUp => '上が黄色のコーナー2つ';

  @override
  String get stepOllTwoUpBody =>
      '上が黄色のコーナーが2つ？左手前のコーナーの黄色が手前を向くまで上を回してSuneをします。もう一度数えてくり返します。Suneは多くて3回です。';

  @override
  String get stepPllDiagonal => 'ヘッドライトなし';

  @override
  String get stepPllDiagonalBody =>
      'どの側面にもヘッドライトがなければ、対角の2つのコーナーを入れ替えます。どこからでもY-permをします。それからエッジを見て、まだならU-permで仕上げます。';

  @override
  String get stepPllUTwice => 'エッジが逆回り';

  @override
  String get stepPllNoEdge => 'そろったエッジなし';

  @override
  String get stepBigCenterBar => 'センターを作る';

  @override
  String get stepBigCenterBarBody =>
      '同じ色のセンターピースを2つ並べてバーにし、内側の層でその面に入れ、上を回して層を戻します。センターを1つ作り、次に反対側、最後にまわりの4つを作ります。';

  @override
  String get stepLastTwoCenters => '最後の2つのセンター';

  @override
  String get stepLastTwoCentersBody =>
      'センターが2つだけ残ったら、その間でバーごと入れ替えます。内側の層でバーを上げ、上を半回転して戻します。ほかの4つのセンターはそのままです。';

  @override
  String get stepEdgeFlipped => '反転したウイング';

  @override
  String get stepEdgeFlippedBody =>
      '合うウイングが反転していて、色が逆向きでくっつかないことがあります。まずウイングフリッパーでそのエッジをその場で反転させ、いつも通りペアにします。層、入れ替え、層を戻す。';

  @override
  String get stepParityCorners => '2つのコーナーが入れ替わっている';

  @override
  String get stepParityCornersBody =>
      '上のコーナーが2つだけ入れ替わって見え、ほかは何もない？それもPLLパリティです。2つを手前に置き、エッジ入れ替え直しをして、上を回して右側に移し、T-permで仕上げます。';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return '$pieceのエッジが中段の違うスロットに入っています。そこに上のエッジをどれか入れて押し出し、そろえて$aと$bの間に入れます。';
  }

  @override
  String cueOllNoneUp(String front) {
    return '上を向いた黄色のコーナーがありません。左手前のコーナーの黄色が左に見えるように上を回し、$frontを手前にしてSuneを回します。';
  }

  @override
  String cueOllTwoUp(String front) {
    return '黄色のコーナーが2つ上を向いています。左手前のコーナーの黄色が手前に見えるように上を回し、$frontを手前にしてSuneを回します。';
  }

  @override
  String get cuePllEdgesAgain =>
      '3つのエッジが逆向きに回りました。完成した面を奥にしたまま、もう一度U-permをします。';

  @override
  String cueEdgeFlipped(String piece) {
    return '$pieceのウイングが反転していて、まだペアにできません。ウイングフリッパーでエッジをその場で反転させ、ペアにします。層、入れ替え、層を戻す。';
  }

  @override
  String get cueParityCorners =>
      '隠れたPLLパリティ：コーナーが2つだけ入れ替わって見えます。手前に置いてエッジ入れ替え直しをし、上を回してT-permで仕上げます。';

  @override
  String capMiddlePopWrong(String piece) {
    return '$pieceのエッジが違うスロットにあります。上のエッジをどれか入れて押し出します。';
  }

  @override
  String get chunkEdgeFlip => 'ウイングフリッパー';

  @override
  String get holdPillHint => 'タップすると3Dキューブがこの向きに戻ります';

  @override
  String get algorithmPractice => '手順を練習';

  @override
  String get algorithmPracticeAgain => 'もう一度練習';

  @override
  String lessonExampleDone(int index) {
    return '例 $index クリア！よくできました！';
  }

  @override
  String lessonPracticeDone(int index) {
    return '練習 $index クリア！お見事！';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      '右前のコーナーを取り出してまた戻す、ほとんどの手順の土台になる4手のパターンです。';

  @override
  String get algoPurposeRightTrigger =>
      '右前スロットの上にあるコーナーを下の段に入れます。正しくそろうまでくり返します。';

  @override
  String get algoPurposeLeftTrigger =>
      '左前スロットの上にあるコーナーを下の段に入れます。正しくそろうまでくり返します。';

  @override
  String get algoPurposeDownTrigger => '上の右前コーナーをその場でひねります。黄色が上を向くまでくり返します。';

  @override
  String get algoPurposeEdgeRight => '上の前にあるエッジを中段の右スロットに入れます。';

  @override
  String get algoPurposeEdgeLeft => '上の前にあるエッジを中段の左スロットに入れます。';

  @override
  String get algoPurposeYellowCross => '上のエッジを反転させて、黄色の点・L字・線を黄色の十字にします。';

  @override
  String get algoPurposeSune => '上の3つのコーナーを一度にひねり、下の段をくずさずに黄色の面を完成させます。';

  @override
  String get algoPurposeEdgeSwap => '上の前と左のエッジを入れ替えます。黄色の十字の残りはそのままです。';

  @override
  String get algoPurposeCornerCycle => '上の3つのコーナーを円をえがくように回します。右前のコーナーは動きません。';

  @override
  String get algoPurposeTPerm => 'となり合う上の2つのコーナー（と上の2つのエッジ）を、下の段をくずさずに入れ替えます。';

  @override
  String get algoPurposeTPermTwo => 'となり合う上の2つのコーナーを、下の段をくずさずに入れ替えます。';

  @override
  String get algoPurposeYPerm => '対角にある上の2つのコーナー（と上の2つのエッジ）を、下の段をくずさずに入れ替えます。';

  @override
  String get algoPurposeYPermTwo => '対角にある上の2つのコーナーを、下の段をくずさずに入れ替えます。';

  @override
  String get algoPurposeUPerm => '上の3つのエッジを円をえがくように回します。4つのコーナーは動きません。';

  @override
  String get algoPurposeCenterBar => '上からセンターの列を前のセンターにすべりこませ、スライスを元に戻します。';

  @override
  String get algoPurposeCenterCycle =>
      '3つのセンターピースを回して足りないピースを入れます。完成したセンターはくずれません。';

  @override
  String get algoPurposeEdgePair =>
      '同じ色のエッジのかけら2つを1本のエッジにまとめてしまっておきます。センターはそのままです。';

  @override
  String get algoPurposeEdgeLast => '最後の2本のエッジを同時にペアにします。センターはそろったままです。';

  @override
  String get algoPurposeEdgeFlip => '右前のエッジをその場で反転させて、かけら同士がペアになれるようにします。';

  @override
  String get algoPurposeOllParity =>
      '上のエッジを1つだけ反転させます。3×3では決して起きない状態です（OLLパリティ）。';

  @override
  String get algoPurposeFiveParity => 'ペアにならない5×5の最後のエッジを、外側の2つのかけらを入れ替えて直します。';

  @override
  String get algoPurposePllParity =>
      '上の前と後ろのエッジを入れ替えます。3×3ではできない入れ替えです（PLLパリティ）。';
}
