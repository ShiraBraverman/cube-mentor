// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Imbas, selesaikan dan kuasai setiap kiub dari 2×2 hingga 6×6.';

  @override
  String get chooseCubeSize => 'Pilih kiub anda';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Pemula';

  @override
  String get cubeLevel3 => 'Klasik';

  @override
  String get cubeLevel4 => 'Lanjutan';

  @override
  String get cubeLevel5 => 'Pakar';

  @override
  String get cubeLevel6 => 'Jaguh';

  @override
  String get carouselPrevious => 'Kiub sebelumnya';

  @override
  String get carouselNext => 'Kiub seterusnya';

  @override
  String get chooseMode => 'Apa yang anda mahu buat?';

  @override
  String get modePlayground => 'Ruang Main 3D';

  @override
  String get modePlaygroundDesc =>
      'Pusing lapisan, kacau kiub dan main semula gerakan dalam 3D.';

  @override
  String get modeScanSolve => 'Imbas & Selesaikan';

  @override
  String get modeScanSolveDesc =>
      'Imbas kiub anda dengan kamera dan dapatkan penyelesaiannya.';

  @override
  String get modeAcademy => 'Akademi';

  @override
  String get modeAcademyDesc =>
      'Belajar langkah demi langkah dengan pelajaran interaktif.';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSearch => 'Cari bahasa';

  @override
  String get languageNoResults =>
      'Tiada bahasa yang sepadan dengan carian anda.';

  @override
  String playgroundTitle(int size) {
    return 'Ruang Main $size×$size';
  }

  @override
  String get scramble => 'Kacau';

  @override
  String get reset => 'Set semula';

  @override
  String get undo => 'Buat asal';

  @override
  String get speed => 'Kelajuan';

  @override
  String get xray => 'X-ray: lihat menembusi kiub';

  @override
  String get prime => 'Songsang';

  @override
  String get wide => 'Lebar';

  @override
  String layer(int index) {
    return 'Lapisan $index';
  }

  @override
  String get cubeRotations => 'Putaran kiub';

  @override
  String get play => 'Main';

  @override
  String get pause => 'Jeda';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gerakan',
      zero: 'Tiada gerakan',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Selesai';

  @override
  String get scrambled => 'Dikacau';

  @override
  String get orbitHint =>
      'Seret satu baris untuk memusingnya · Seret latar untuk melihat sekeliling';

  @override
  String get notationPad => 'Butang gerakan';

  @override
  String get solve => 'Selesaikan';

  @override
  String get solving => 'Menyelesaikan…';

  @override
  String get solveFast => 'Penyelesaian pantas';

  @override
  String get solveLearn => 'Belajar langkah demi langkah';

  @override
  String get solveModeGuided => 'Berpandu (3 lapisan)';

  @override
  String get solveModeFast => 'Pantas (optimum)';

  @override
  String solveUnavailable(int size) {
    return 'Penyelesai $size×$size akan tiba dalam kemas kini nanti.';
  }

  @override
  String get solveAlreadySolved => 'Kiub ini sudah selesai.';

  @override
  String solveFailed(String reason) {
    return 'Kiub ini tidak dapat diselesaikan ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'Enjin penyelesaian tidak tersedia pada peranti ini.';

  @override
  String get solveComplete => 'Selesai! Syabas.';

  @override
  String solveSummary(int count) {
    return '$count gerakan';
  }

  @override
  String get nextMove => 'Gerakan seterusnya';

  @override
  String get previousMove => 'Gerakan sebelumnya';

  @override
  String get halfTurnHalfway =>
      'Bagus, sudah separuh jalan! Pusing sekali lagi untuk pusingan berganda (180°).';

  @override
  String get wideTurnInner =>
      'Hebat! Sekarang leret lapisan dalam di sebelahnya untuk melengkapkan pusingan lebar.';

  @override
  String get wideTurnOuter =>
      'Hebat! Sekarang leret lapisan luar di sebelahnya untuk melengkapkan pusingan lebar.';

  @override
  String get wideTurnMore =>
      'Hebat! Terus leret lapisan satu demi satu mengikut anak panah untuk melengkapkan pusingan lebar.';

  @override
  String get guideSwipeHint =>
      'Leret lapisan di bawah anak panah mengikut arahnya, atau ketik Seterusnya.';

  @override
  String get guideRotateHint =>
      'Pusing seluruh kiub seperti yang ditunjukkan anak panah: ketik Seterusnya.';

  @override
  String get guideWrongMove =>
      'Bukan pusingan itu, tidak mengapa! Ikut anak panah yang diserlahkan.';

  @override
  String get guideExit => 'Keluar dari panduan';

  @override
  String get colorWhite => 'putih';

  @override
  String get colorYellow => 'kuning';

  @override
  String get colorGreen => 'hijau';

  @override
  String get colorBlue => 'biru';

  @override
  String get colorRed => 'merah';

  @override
  String get colorOrange => 'jingga';

  @override
  String get phaseOptimal2x2 => 'Penyelesaian optimum';

  @override
  String get phaseKociemba1 => 'Fasa 1 · Orientasikan kepingan';

  @override
  String get phaseKociemba2 => 'Fasa 2 · Siapkan kiub';

  @override
  String get phaseLblCross => 'Salib putih';

  @override
  String get phaseLblCorners => 'Bucu lapisan pertama';

  @override
  String get phaseLblMiddle => 'Tepi lapisan tengah';

  @override
  String get phaseLblYellowCross => 'Salib kuning';

  @override
  String get phaseLblYellowEdges => 'Padankan tepi salib kuning';

  @override
  String get phaseLblYellowCorners => 'Letakkan bucu kuning';

  @override
  String get phaseLblYellowCornersOrient => 'Orientasikan bucu kuning';

  @override
  String get crownFirst => 'Lapisan pertama';

  @override
  String get crownSecond => 'Lapisan kedua';

  @override
  String get crownThird => 'Lapisan ketiga';

  @override
  String get crownFirstGoal => 'Muka putih dan lapisan pertama';

  @override
  String get crownSecondGoal => 'Lapisan tengah';

  @override
  String get crownThirdGoal => 'Muka kuning dan lapisan terakhir';

  @override
  String get subStepGoal11 =>
      'Bentuk salib putih dengan setiap tepi putih turut sepadan dengan warna pusat di sebelahnya.';

  @override
  String get subStepGoal12 =>
      'Masukkan 4 bucu putih ke slot yang sepadan untuk menyiapkan muka putih dan seluruh lapisan pertama.';

  @override
  String get subStepGoal21 =>
      'Masukkan 4 tepi lapisan tengah tanpa mengganggu lapisan pertama.';

  @override
  String get subStepGoal31 => 'Bentuk salib kuning pada lapisan terakhir.';

  @override
  String get subStepGoal32 =>
      'Tukar tepi salib kuning sehingga setiap satu sepadan dengan pusat sisinya.';

  @override
  String get subStepGoal33 =>
      'Gerakkan 4 bucu kuning ke tempat yang betul, walaupun masih terpiuh.';

  @override
  String get subStepGoal34 =>
      'Piuh setiap bucu kuning di tempatnya sehingga semua pelekat sepadan dan kiub selesai.';

  @override
  String get explainOptimal2x2 =>
      'Penyelesaian paling pendek yang mungkin, dijumpai dengan mencari semua kedudukan 2×2.';

  @override
  String get explainKociemba1 =>
      'Orientasikan setiap kepingan dan kumpulkan tepi lapisan tengah ke dalam lapisan tengah.';

  @override
  String get explainKociemba2 =>
      'Siapkan dengan U, D dan pusingan separuh sahaja, yang mengekalkan orientasi itu.';

  @override
  String get explainLblOrient =>
      'Pusing seluruh kiub supaya pusat putih menghadap ke bawah.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Bawa tepi $piece turun ke sebelah pusat putih dengan warna sisinya sepadan.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Bunga daisi: bawa tepi $piece naik ke sekeliling pusat kuning, putih menghadap atas, sebagai kelopak.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Pusing lapisan atas sehingga kelopak $piece berada tepat di atas pusat warna sisinya.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Pusing muka itu dua kali (180°) untuk menurunkan tepi $piece ke pusat putih: satu lagi lengan salib putih.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'Bucu $piece tersangkut di tempat yang salah. Angkat ke atas dengan R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Pusing lapisan atas sehingga bucu $piece berada di atas slotnya.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Ulang R U R\' U\' sehingga bucu $piece jatuh ke tempatnya.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'Tepi $piece berada di lapisan tengah tetapi salah. Keluarkan ke atas.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Pusing lapisan atas supaya warna sisi tepi $piece sepadan dengan pusatnya.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Masukkan tepi $piece ke kanan: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Masukkan tepi $piece ke kiri: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Pusing lapisan atas untuk meletakkan bentuk kuning bagi algoritma seterusnya.';

  @override
  String get explainLblYellowCrossAlg =>
      'Bina salib kuning dengan F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Pusing lapisan atas untuk menjajarkan tepi kuning dengan pusatnya.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Tukar tepi kuning dengan R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Kitarkan bucu kuning ke tempatnya dengan U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Pusing lapisan atas untuk membawa bucu kuning seterusnya yang belum selesai ke depan kanan.';

  @override
  String get explainLblCornerTwist =>
      'Ulang R\' D\' R D sehingga kuning menghadap atas. Bahagian bawah akan pulih sendiri pada akhirnya.';

  @override
  String get explainLblFinalAlign =>
      'Pusing lapisan atas untuk menyiapkan kiub.';

  @override
  String scanTitle(int size) {
    return 'Imbas $size×$size';
  }

  @override
  String get scanManualInput => 'Masukkan warna secara manual';

  @override
  String get scanUseCamera => 'Imbas dengan kamera';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Muka $current daripada $total';
  }

  @override
  String get faceUp => 'Muka atas';

  @override
  String get faceRight => 'Muka kanan';

  @override
  String get faceFront => 'Muka depan';

  @override
  String get faceDown => 'Muka bawah';

  @override
  String get faceLeft => 'Muka kiri';

  @override
  String get faceBack => 'Muka belakang';

  @override
  String get scanHintFront =>
      'Pegang kiub dengan mana-mana muka menghadap anda. Itulah bahagian depan: kekalkan muka yang sama di atas semasa mengimbas.';

  @override
  String get scanHintRight =>
      'Dari depan, pusing seluruh kiub ke kiri sekali supaya muka kanan menghadap anda.';

  @override
  String get scanHintBack =>
      'Dari depan, pusing seluruh kiub ke kiri dua kali.';

  @override
  String get scanHintLeft => 'Dari depan, pusing seluruh kiub ke kanan sekali.';

  @override
  String get scanHintUp =>
      'Dari depan, condongkan bahagian atas ke arah anda supaya menghadap kamera.';

  @override
  String get scanHintDown =>
      'Dari depan, condongkan bahagian bawah ke arah anda supaya menghadap kamera.';

  @override
  String get scanAlignHint =>
      'Tunjukkan seluruh muka, tangkapan dibuat automatik';

  @override
  String get scanCapture => 'Tangkap muka';

  @override
  String get scanGlareTip =>
      'Silau dikesan: senget sedikit kiub, atau pegang telefon di atasnya untuk menghalang cahaya dari atas.';

  @override
  String get scanDimTip =>
      'Terlalu malap: beralih ke tempat yang lebih terang atau hidupkan lampu suluh.';

  @override
  String get scanTorch => 'Lampu suluh';

  @override
  String get scanGuideLabel =>
      'Panduan imbasan: muka yang diimbas dipaparkan berwarna. Ketik muka yang sudah diimbas untuk mengimbasnya semula.';

  @override
  String get scanTapToRescan =>
      'Ketik muka yang sudah diimbas untuk mengimbasnya semula.';

  @override
  String get scanCameraMissing => 'Tiada kamera ditemui pada peranti ini.';

  @override
  String get scanCameraDenied =>
      'Akses kamera ditolak. Anda masih boleh memasukkan warna secara manual.';

  @override
  String get scanCameraFailed => 'Kamera tidak dapat dimulakan.';

  @override
  String get scanAllGood => 'Semua pelekat kelihatan betul.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelekat kelihatan salah',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Ada sesuatu yang tidak kena';

  @override
  String scanIssueColors(int count) {
    return 'Setiap warna mesti muncul tepat $count kali.';
  }

  @override
  String get scanIssueCenters => 'Dua pusat mempunyai warna yang sama.';

  @override
  String get scanIssuePieces =>
      'Semak pelekat yang berkelip: warnanya tidak serasi antara satu sama lain.';

  @override
  String get scanIssueTwist =>
      'Semak pelekat yang berkelip: satu bucu kelihatan terpiuh.';

  @override
  String get scanIssueFlip =>
      'Semak pelekat yang berkelip: satu tepi kelihatan terbalik.';

  @override
  String get scanIssueParity =>
      'Semak pelekat yang berkelip: dua kepingan kelihatan tertukar.';

  @override
  String get scanIssueUnavailable =>
      'Semakan warna tidak tersedia pada peranti ini.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelekat sukar dibaca: sila semak sekejap.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Ketik pelekat untuk menukar warnanya · Tekan lama untuk palet';

  @override
  String get scanRescanFace => 'Imbas semula satu muka';

  @override
  String get scanCancelRescan => 'Kembali ke warna';

  @override
  String get scanPaletteTitle => 'Pilih warna';

  @override
  String get scanOpen3d => 'Buka dalam 3D';

  @override
  String get scanRestart => 'Mula semula';

  @override
  String get modeTimer => 'Pemasa laju';

  @override
  String get modeTimerDesc =>
      'Kacauan, pemeriksaan, purata dan rekod peribadi.';

  @override
  String get modeDaily => 'Cabaran harian';

  @override
  String get modeDailyDesc =>
      'Kacauan baharu setiap hari. Kekalkan rentetan anda.';

  @override
  String get modePatterns => 'Pustaka corak';

  @override
  String get modePatternsDesc =>
      'Papan dam, superflip dan banyak lagi, dimainkan dalam 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rentetan $count hari',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Akademi';

  @override
  String academyProgress(int done, int total) {
    return '$done daripada $total pelajaran selesai';
  }

  @override
  String get lessonAdvanced => 'Lanjutan';

  @override
  String get lessonNext => 'Seterusnya';

  @override
  String get lessonPrevious => 'Sebelumnya';

  @override
  String get lessonFinish => 'Tamatkan pelajaran';

  @override
  String get lessonComplete => 'Pelajaran selesai!';

  @override
  String get lessonNextLesson => 'Pelajaran seterusnya';

  @override
  String get lessonBackToAcademy => 'Kembali ke Akademi';

  @override
  String get lessonTryIt =>
      'Giliran anda: leret lapisan yang ditunjukkan anak panah, atau ketik Seterusnya.';

  @override
  String get lessonLookAround =>
      'Seret latar untuk melihat kiub dari setiap sisi.';

  @override
  String holdPrompt(String top, String front) {
    return 'Pegang kiub dengan pusat $top di atas dan pusat $front menghadap anda.';
  }

  @override
  String get trackBeginner => '3×3 untuk pemula: lapisan demi lapisan';

  @override
  String get trackCfop => 'Pengenalan CFOP';

  @override
  String get trackTwoByTwo => '2×2 untuk pemula';

  @override
  String get trackBigCubes => 'Kiub besar: reduksi & pariti';

  @override
  String moveSentence(String layer, String direction) {
    return 'Pusing $layer $direction';
  }

  @override
  String get moveFaceR => 'muka kanan';

  @override
  String get moveFaceL => 'muka kiri';

  @override
  String get moveFaceU => 'muka atas';

  @override
  String get moveFaceD => 'muka bawah';

  @override
  String get moveFaceF => 'muka depan';

  @override
  String get moveFaceB => 'muka belakang';

  @override
  String moveLayerInner(int depth, String face) {
    return 'lapisan $depth dari $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face (sedalam $depth lapisan)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'lapisan $near–$far dari $face';
  }

  @override
  String get moveLayerMiddle => 'lapisan tengah';

  @override
  String get moveDirUp => 'ke atas';

  @override
  String get moveDirDown => 'ke bawah';

  @override
  String get moveDirLeft => 'ke kiri';

  @override
  String get moveDirRight => 'ke kanan';

  @override
  String get moveDirClockwise => 'ikut arah jam';

  @override
  String get moveDirCounter => 'lawan arah jam';

  @override
  String get moveDirBackClockwise => 'ikut arah jam, dilihat dari belakang';

  @override
  String get moveDirBackCounter => 'lawan arah jam, dilihat dari belakang';

  @override
  String get moveDirHalf => 'separuh pusingan (dua kali)';

  @override
  String get moveRotateX => 'Condongkan seluruh kiub: depan naik ke atas';

  @override
  String get moveRotateXPrime =>
      'Condongkan seluruh kiub: depan turun ke bawah';

  @override
  String get moveRotateX2 =>
      'Terbalikkan seluruh kiub: depan pergi ke belakang';

  @override
  String get moveRotateY => 'Putar seluruh kiub: depan pergi ke kiri';

  @override
  String get moveRotateYPrime => 'Putar seluruh kiub: depan pergi ke kanan';

  @override
  String get moveRotateY2 =>
      'Putar seluruh kiub separuh pusingan: belakang datang ke depan';

  @override
  String get moveRotateZ =>
      'Golekkan seluruh kiub ikut arah jam: atas pergi ke kanan';

  @override
  String get moveRotateZPrime =>
      'Golekkan seluruh kiub lawan arah jam: atas pergi ke kiri';

  @override
  String get moveRotateZ2 =>
      'Golekkan seluruh kiub hingga terbalik: atas pergi ke bawah';

  @override
  String get phaseReductionCenters => 'Pusat';

  @override
  String get phaseReductionEdges => 'Padankan tepi';

  @override
  String get phaseReductionEdgeParity => 'Pariti tepi';

  @override
  String get phaseReductionOllParity => 'Pariti OLL';

  @override
  String get phaseReductionPllParity => 'Pariti PLL';

  @override
  String get explainReductionCenterBlock =>
      'Pusingan lapisan dalam yang membawa beberapa kepingan pusat pulang serentak.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Bawa kepingan pusat $piece ke mukanya dengan kitaran-3 yang tidak mengusik pusat yang sudah siap.';
  }

  @override
  String get explainReductionParityCenters =>
      'Bina semula pusat yang digerakkan oleh pusingan pariti.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Cantumkan kepingan tepi $piece dengan kitaran-3; pusat kekal selesai.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Tepi terakhir tidak boleh dipadankan dengan kitaran-3 sahaja (pariti tepi). Satu pusingan lapisan dalam membetulkannya.';

  @override
  String get explainReductionOllParity =>
      'Pariti OLL: satu tepi terbalik, yang mustahil berlaku pada 3×3. Algoritma ini membalikkannya semula.';

  @override
  String get explainReductionPllParity =>
      'Pariti PLL: dua tepi tertukar, mustahil pada 3×3. Algoritma ini menukarnya kembali.';

  @override
  String get patternsTitle => 'Pustaka corak';

  @override
  String get patternsHint =>
      'Ketik corak untuk menontonnya, kemudian ikut pada kiub anda sendiri.';

  @override
  String get patternCheckerboard => 'Papan dam';

  @override
  String get patternCubeInCube => 'Kiub dalam kiub';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Titik';

  @override
  String get patternCross => 'Salib';

  @override
  String get patternPython => 'Ular sawa';

  @override
  String get phasePattern => 'Buat corak';

  @override
  String get explainPatternStep =>
      'Ikut setiap gerakan pada kiub anda sendiri. Ketik Selesaikan untuk mengembalikannya seperti biasa.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Pemasa laju';

  @override
  String get timerHoldToStart => 'Tahan, kemudian lepaskan untuk mula';

  @override
  String get timerReleaseToStart => 'Lepaskan untuk mula';

  @override
  String get timerTapToStop => 'Ketik di mana-mana untuk berhenti';

  @override
  String get timerInspectionToggle => 'Pemeriksaan 15 s';

  @override
  String get timerLoadingScramble => 'Menjana kacauan…';

  @override
  String get timerPb => 'Terbaik';

  @override
  String get timerSolves => 'Penyelesaian';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Padam';

  @override
  String get timerHistory => 'Sejarah';

  @override
  String get timerNoSolves =>
      'Belum ada penyelesaian. Kacau kiub anda dan mula!';

  @override
  String get timerNewPb => 'Rekod peribadi baharu!';

  @override
  String get timerClearHistory => 'Kosongkan sejarah';

  @override
  String get timerScrambleHint =>
      'Pegang putih di atas dan hijau di depan, kemudian kacau:';

  @override
  String get dailyTitle => 'Cabaran harian';

  @override
  String dailyFor(String date) {
    return 'Cabaran untuk $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Rentetan terbaik: $count';
  }

  @override
  String get dailyDone => 'Siap untuk hari ini! Datang lagi esok.';

  @override
  String get dailyNotDone =>
      'Selesaikan kacauan hari ini untuk mengekalkan rentetan anda.';

  @override
  String get dailySolveVirtual => 'Selesaikan pada kiub 3D';

  @override
  String get dailyTimeIt => 'Catat masa pada kiub anda';

  @override
  String get dailyHint => 'Petunjuk';

  @override
  String dailyHintText(String moves) {
    return 'Mulakan dengan salib putih: $moves';
  }

  @override
  String get dailyHintFailed => 'Tiada petunjuk tersedia sekarang.';

  @override
  String get lessonBasics => 'Kenali kiub';

  @override
  String get lessonBasicsDesc => 'Kepingan, muka dan nama gerakan.';

  @override
  String get stepBasicsPieces => 'Tiga jenis kepingan';

  @override
  String get stepBasicsPiecesBody =>
      'Pusat tidak pernah berpindah dan memberi warna kepada setiap muka. Tepi mempunyai dua warna, bucu mempunyai tiga. Menyelesaikan kiub bermaksud membawa setiap tepi dan bucu ke sebelah pusat yang sepadan.';

  @override
  String get stepBasicsFaces => 'Enam huruf muka';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F dan B ialah muka kanan, kiri, atas, bawah, depan dan belakang. Huruf sahaja bermaksud suku pusingan ikut arah jam, seolah-olah anda memandang terus ke muka itu.';

  @override
  String get stepBasicsPrime => 'Pusingan songsang dan berganda';

  @override
  String get stepBasicsPrimeBody =>
      'Tanda petik (R\') memusing ke arah sebaliknya, lawan arah jam. Angka 2 (U2) ialah separuh pusingan: dua suku pusingan.';

  @override
  String get stepCrossGoal => 'Matlamat';

  @override
  String get stepCrossGoalBody =>
      'Pegang kuning di atas dan hijau menghadap anda. Mula-mula kumpulkan empat tepi putih di sekeliling pusat kuning, putih menghadap atas, seperti kelopak bunga. Kemudian setiap satu turun ke pusat putih dengan warna sisinya sepadan dengan pusat di sebelahnya.';

  @override
  String get stepCrossTop => 'Tepi di atas';

  @override
  String get stepCrossTopBody =>
      'Tepi putih di atas dengan putih menghadap atas ialah kelopak daisi. Pusing bahagian atas sehingga warna sisinya berada tepat di atas pusat yang sama warna, kemudian pusing muka itu dua kali (180°) untuk menurunkannya ke pusat putih.';

  @override
  String get stepCrossMiddle => 'Tepi di tengah';

  @override
  String get stepCrossMiddleBody =>
      'Tepi yang tersangkut di lapisan tengah perlu naik dahulu: pusing sisinya ke atas, alihkan bahagian atas dan pusing sisi itu kembali, supaya kepingan yang sudah diletakkan tidak terusik. Kini ia kelopak di atas: jajarkan dan pusing muka itu dua kali.';

  @override
  String get stepCornersInsert => 'Di atas tempatnya';

  @override
  String get stepCornersInsertBody =>
      'Pusing bahagian atas sehingga bucu putih berada tepat di atas slotnya, di antara dua pusat yang sepadan dengan warna sisinya. Di sini satu pusingan atas dan R U\' R\' sudah cukup: U membawa bucu ke atas slotnya dan R U\' R\' menyelitkannya masuk, putih menghadap bawah.';

  @override
  String get stepCornersRepeat => 'Putih menghadap atas';

  @override
  String get stepCornersRepeatBody =>
      'Pegang slot di depan kanan dan ulang R U R\' U\' sehingga putih menghadap bawah: sekali jika putih menghadap kanan, tiga kali jika menghadap atas, lima kali jika menghadap anda. Bahagian atas nampak bersepah buat sementara; ia akan kemas sendiri.';

  @override
  String get stepMiddleRight => 'Tepi ke kanan';

  @override
  String get stepMiddleRightBody =>
      'Cari tepi atas yang tiada warna kuning. Pusing bahagian atas sehingga warna depannya sepadan dengan pusat yang menghadap anda. Jika warna atasnya sepadan dengan pusat kanan, hantar ke kanan: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Tepi ke kiri';

  @override
  String get stepMiddleLeftBody =>
      'Jika warna atasnya sepadan dengan pusat kiri pula, gunakan cerminnya: U\' L\' U L U F U\' F\'. Lapisan putih sentiasa kembali sempurna.';

  @override
  String get stepYellowCross => 'Satu algoritma';

  @override
  String get stepYellowCrossBody =>
      'Lihat hanya tepi kuning di atas. Pegang bentuk L di belakang kiri dan garis dari kiri ke kanan, kemudian buat F R U R\' U\' F\'. Garis perlu sekali, L dua kali, titik hingga tiga kali.';

  @override
  String get stepYellowEdges => 'Padankan tepi';

  @override
  String get stepYellowEdgesBody =>
      'Pusing bahagian atas sehingga dua tepi sepadan dengan pusat sisinya. Dengan satu di belakang dan satu di kanan, R U R\' U R U2 R\' U menukar tepi depan dan kiri.';

  @override
  String get stepPlaceCorners => 'Kitar sekali';

  @override
  String get stepPlaceCornersBody =>
      'Bucu sudah pulang apabila warnanya sepadan dengan tiga pusat di sekelilingnya, walaupun terpiuh. Pegang bucu yang sudah pulang di depan kanan: U R U\' L\' U R\' U\' L mengitarkan tiga yang lain. Ulang sehingga keempat-empatnya pulang.';

  @override
  String get stepTwistCorners => 'Dua bucu terpiuh';

  @override
  String get stepTwistCornersBody =>
      'Dengan bucu yang belum selesai di depan kanan, ulang R\' D\' R D secara berpasangan sehingga kuning di atas, kemudian pusing bahagian atas sahaja untuk membawa bucu seterusnya. Bahagian bawah nampak rosak sehingga bucu terakhir: teruskan.';

  @override
  String get lessonCfopIntro => 'Apa itu CFOP?';

  @override
  String get lessonCfopIntroDesc => 'Salib, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Empat peringkat';

  @override
  String get stepCfopOverviewBody =>
      'Speedcuber menyelesaikan salib, kemudian memasangkan setiap bucu lapisan pertama dengan tepi tengahnya (F2L), mengorientasikan lapisan terakhir (OLL) dan akhirnya menyusunnya (PLL).';

  @override
  String get stepCfopCross => 'Rancang salib tiga gerakan';

  @override
  String get stepCfopCrossTwo => 'Rancang salib dua gerakan';

  @override
  String get stepCfopCrossBody =>
      'Dalam CFOP, salib dirancang semasa pemeriksaan dan dibina di bahagian bawah dalam kira-kira lapan gerakan.';

  @override
  String get lessonF2l => 'Asas F2L';

  @override
  String get lessonF2lDesc => 'Pasangkan bucu dengan tepinya.';

  @override
  String get stepF2lRight => 'Masukkan pasangan';

  @override
  String get stepF2lRightBody =>
      'Apabila bucu dan tepinya bersebelahan di atas, bawa kedua-duanya ke atas slot dan masukkan bersama.';

  @override
  String get stepF2lLeft => 'Pasangan tangan kiri';

  @override
  String get stepF2lLeftBody =>
      'Kes yang sama di sebelah lain ialah cerminnya, U\' L\' U L. Memutar kiub (y) membolehkan anda menggunakan tangan yang lebih mudah.';

  @override
  String get lessonOll => 'OLL dua langkah';

  @override
  String get lessonOllDesc => 'Jadikan bahagian atas kuning.';

  @override
  String get stepOllSune => 'Satu bucu kuning di atas';

  @override
  String get stepOllSuneBody =>
      'Dengan satu bucu kuning menghadap atas di depan kiri, Sune (R U R\' U R U2 R\') mengorientasikan tiga yang lain. Kebanyakan kes lain menggunakan Sune dan cerminnya.';

  @override
  String get lessonPll => 'PLL dua langkah';

  @override
  String get lessonPllDesc => 'Siapkan kiub.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm menukar dua bucu dan dua tepi. Gunakannya untuk meletakkan bucu: pegang dua bucu yang perlu ditukar di sebelah kanan.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Setelah bucu siap, U-perm mengitarkan tiga tepi. Letakkan sisi yang sudah siap di belakang.';

  @override
  String get lessonTwoFirst => 'Bina sisi putih';

  @override
  String get lessonTwoFirstDesc => 'Bina satu sisi dengan bucu yang sepadan.';

  @override
  String get stepTwoIntro => 'Bucu sahaja';

  @override
  String get stepTwoIntroBody =>
      '2×2 hanya mempunyai lapan bucu: tiada tepi, tiada pusat. Bina lapisan putih di bawah supaya warna sisi yang bersebelahan sepadan, kemudian siapkan dengan satu laluan: Sune untuk bahagian atas kuning, kemudian T-perm atau Y-perm.';

  @override
  String get lessonTwoOll => 'Jadikan bahagian atas kuning';

  @override
  String get lessonTwoOllDesc =>
      'Terbalikkan, kemudian satu gerakan seronok sehingga bahagian atas kuning semuanya.';

  @override
  String get lessonTwoPbl => 'Tukar bucu terakhir';

  @override
  String get lessonTwoPblDesc => 'Satu gerakan tukar menyiapkan seluruh kiub.';

  @override
  String get stepTwoAdjacent => 'Pertukaran bersebelahan';

  @override
  String get stepTwoAdjacentBody =>
      'Lampu depan ialah dua pelekat atas yang sama warna pada satu sisi. Pusing bahagian atas sehingga lampu depan di sebelah kiri, supaya dua bucu yang perlu ditukar berada di kanan, kemudian buat T-perm.';

  @override
  String get stepTwoDiagonal => 'Pertukaran pepenjuru';

  @override
  String get stepTwoDiagonalBody =>
      'Tiada lampu depan di mana-mana bermaksud dua bucu pepenjuru perlu ditukar: buat Y-perm dari mana-mana sisi, kemudian pusing bahagian atas untuk menjajarkan semuanya.';

  @override
  String get lessonBigIntro => 'Kepingan kiub besar';

  @override
  String get lessonBigIntroDesc => 'Pusat, sayap dan lapisan dalam.';

  @override
  String get stepBigPieces => 'Tiada pusat tetap';

  @override
  String get stepBigPiecesBody =>
      'Pada 4×4 setiap muka mempunyai empat kepingan pusat yang boleh berpindah, dan setiap tepi terdiri daripada dua sayap. Tiada pusat yang tetap, jadi semak susunan warna pada satu bucu: putih bertentangan kuning, biru bertentangan hijau, merah bertentangan jingga.';

  @override
  String get stepBigSlices => 'Pusingan lebar dan dalam';

  @override
  String get stepSlicesInner => 'Pusingan dalam pada dua muka';

  @override
  String get stepBigSlicesBody =>
      'Rw memusing dua lapisan kanan bersama. 2R memusing hanya lapisan kedua dari kanan. Pusingan ini menggerakkan pusat dan sayap.';

  @override
  String get lessonBigCenters => 'Pusat';

  @override
  String get lessonBigCentersDesc => 'Kumpulkan kepingan pusat.';

  @override
  String get stepBigCenterCycle => 'Kitaran-3 pusat';

  @override
  String get stepBigCenterCycleBody =>
      'Komutator ini menggerakkan tepat tiga kepingan pusat dan tidak mengusik yang lain, jadi pusat yang siap kekal siap. Gunakannya apabila satu kepingan sesat tidak mahu bercantum dengan bar.';

  @override
  String get lessonBigEdges => 'Padankan tepi';

  @override
  String get lessonBigEdgesDesc => 'Cantumkan sayap menjadi tepi penuh.';

  @override
  String get lessonBigSolve => 'Selesaikan 4×4 seperti 3×3';

  @override
  String get lessonBigSolveDesc => 'Siapkan lapisan demi lapisan, seperti 3×3.';

  @override
  String get introGoalBigSolve =>
      'Selesaikan 4×4 yang telah direduksi seperti 3×3, lapisan demi lapisan, dengan pusingan luar sahaja.';

  @override
  String get introHowBigSolve =>
      'Mulai sekarang pusingan luar sahaja, jika tidak tepi yang dipasangkan akan terpisah.\nSalib dan bucu putih, lapisan tengah, kemudian lapisan kuning.\nSatu tepi terbalik atau dua kepingan tertukar pada akhirnya? Itu pariti: pelajaran seterusnya membetulkannya.';

  @override
  String get introHoldBigSolve =>
      'Warna lapisan pertama di bawah, sama seperti 3×3; bucu yang hendak dimasukkan di depan kanan.';

  @override
  String get introWhyBigSolve =>
      'Pusingan dalam akan memecahkan pusat dan tepi semula; pusingan luar menganggap setiap blok sebagai satu kepingan 3×3.';

  @override
  String get stepBigAsThree => 'Kini ia menjadi 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Setelah pusat dan tepi siap, 4×4 berkelakuan seperti 3×3 yang besar. Gunakan pusingan luar sahaja dan teruskan lapisan demi lapisan: salib dan bucu putih, lapisan tengah, kemudian lapisan kuning. 4×4 tiada kepingan pusat tetap: blok pusat 2×2 yang anda bina menunjukkan warna setiap muka.';

  @override
  String get stepBigEdgePair => 'Pasangkan dan pulihkan';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' menjajarkan dua sayap yang sepadan, R U R\' F R\' F\' R menukar masuk tepi yang belum berpasangan, dan Uw mengembalikan pusat. Sentiasa tutup lapisan yang anda buka.';

  @override
  String get lessonBigParity => 'Pariti';

  @override
  String get lessonBigParityDesc => 'Pariti OLL dan PLL pada kiub genap.';

  @override
  String get stepBigOllParity => 'Pariti OLL';

  @override
  String get stepBigOllParityBody =>
      'Satu tepi terbalik tidak boleh berlaku pada 3×3: itu pariti OLL, bukan kesilapan. Letakkannya di depan lapisan atas dan mainkan algoritma panjang. Ia juga menukar tepi atas kiri dan kanan serta dua bucu; langkah terakhir 3×3 akan membetulkannya.';

  @override
  String get stepBigPllParity => 'Pariti PLL';

  @override
  String get stepBigPllParityBody =>
      'Dua tepi tertukar pada saat akhir, dan tiada algoritma 3×3 yang sesuai? Itu pariti PLL. Pegang kedua-duanya di depan dan belakang lapisan atas: 2R2 U2 2R2 Uw2 2R2 2U2 menukarnya.';

  @override
  String get introGoalHeading => 'Apa matlamatnya?';

  @override
  String get introHowHeading => 'Bagaimana caranya?';

  @override
  String get introHoldHeading => 'Cara memegangnya';

  @override
  String get introWhyHeading => 'Mengapa ia berkesan';

  @override
  String get introStart => 'Faham, mula langkah demi langkah';

  @override
  String get introDontShowAgain => 'Jangan tunjukkan secara automatik lagi';

  @override
  String get introShowGoal => 'Tunjukkan matlamat';

  @override
  String get introStateStart => 'Mula';

  @override
  String get introStateGoal => 'Matlamat';

  @override
  String get introPlayMorph => 'Mainkan dari mula hingga matlamat';

  @override
  String get introGoalBasics =>
      'Belajar membaca kiub: kepingannya, enam mukanya dan cara huruf gerakan memusingnya.';

  @override
  String get introGoalCross =>
      'Buat tanda tambah putih di bawah dengan setiap tepi putih turut sepadan dengan warna pusat di sebelahnya.';

  @override
  String get introGoalCorners =>
      'Isikan empat bucu putih supaya seluruh lapisan pertama siap: muka putih dengan warna sisi yang sepadan.';

  @override
  String get introGoalMiddle =>
      'Letakkan empat tepi lapisan tengah supaya dua lapisan pertama selesai.';

  @override
  String get introGoalYellowCross =>
      'Buat tanda tambah kuning di atas; warna sisi belum perlu sepadan.';

  @override
  String get introGoalYellowEdges =>
      'Jajarkan setiap tepi salib kuning dengan warna pusat di sisinya.';

  @override
  String get introGoalYellowCorners =>
      'Gerakkan setiap bucu kuning ke tempatnya sendiri, walaupun masih terpiuh.';

  @override
  String get introGoalTwistCorners =>
      'Piuh bucu kuning ke arah yang betul supaya seluruh kiub selesai.';

  @override
  String get introGoalCfopIntro =>
      'Lihat pelan speedcubing: salib, dua lapisan pertama, kemudian lapisan terakhir dalam dua langkah.';

  @override
  String get introGoalF2l =>
      'Masukkan setiap bucu putih bersama tepi tengahnya, menyiapkan dua lapisan serentak.';

  @override
  String get introGoalOll =>
      'Jadikan seluruh muka atas kuning dengan satu atau dua algoritma.';

  @override
  String get introGoalPll =>
      'Gerakkan kepingan lapisan terakhir ke tempatnya untuk menyiapkan kiub.';

  @override
  String get introGoalTwoFirst =>
      'Bina satu lapisan putih yang lengkap pada 2×2.';

  @override
  String get introGoalTwoOll => 'Jadikan muka atas 2×2 kuning semuanya.';

  @override
  String get introGoalTwoPbl =>
      'Bawa pulang bucu terakhir dengan satu T-perm atau Y-perm, kemudian jajarkan bahagian atas untuk menyelesaikan 2×2.';

  @override
  String get introGoalBigIntro =>
      'Kenali 4×4: pusat, pasangan tepi dan bucu, serta gerakan yang memusingnya.';

  @override
  String get introGoalBigCenters =>
      'Kumpulkan kepingan pusat setiap muka menjadi satu blok warna yang padat.';

  @override
  String get introGoalBigEdges =>
      'Pasangkan kepingan tepi yang sepadan supaya setiap tepi kelihatan seperti satu tepi 3×3.';

  @override
  String get introGoalBigParity =>
      'Betulkan dua kes 4×4 yang tidak pernah ada pada 3×3: satu tepi terbalik (pariti OLL) atau dua tepi tertukar (pariti PLL).';

  @override
  String get introHowBasics =>
      'Pusat tidak pernah berpindah, jadi ia menunjukkan warna setiap muka.\nSetiap huruf memusing satu muka suku pusingan ikut arah jam.\nTanda petik (\') memusingnya kembali; angka 2 memusingnya dua kali.';

  @override
  String get introHoldBasics =>
      'Ikut suka anda: pusat kekal di tempatnya, jadi warna sentiasa memberitahu anda muka yang mana.';

  @override
  String get introWhyBasics =>
      'Setiap algoritma hanyalah huruf-huruf ini berturutan, jadi membacanya ialah kemahiran pertama.';

  @override
  String get introHowCross =>
      'Bawa setiap tepi putih ke atas, putih menghadap atas, di sekeliling pusat kuning, seperti kelopak bunga.\nPusing bahagian atas sehingga warna sisi kelopak berada di atas pusat yang sepadan.\nPusing muka itu dua kali untuk menurunkannya; ulang untuk keempat-empatnya.';

  @override
  String get introHoldCross =>
      'Pusat kuning di atas, pusat putih di bawah, sepanjang langkah ini. Pusing lapisan atas, bukan kiub, untuk menjajarkan kelopak.';

  @override
  String get introWhyCross =>
      'Dengan putih menghadap atas, dua pusingan muka depan mendaratkan tepi pada pusat putih, putih menghadap bawah, dan sudah sepadan dengan sisinya.';

  @override
  String get introHowCorners =>
      'Pusing bahagian atas sehingga bucu putih berada di atas slot kosongnya, dan pegang slot itu di depan kanan.\nUlang R U R\' U\': sekali jika putih menghadap kanan, tiga kali jika menghadap atas, lima kali jika menghadap anda.\nBuat perkara yang sama untuk tiga bucu yang lain.';

  @override
  String get introHoldCorners =>
      'Putih di bawah, kuning di atas. Bucu berada di depan kanan, tepat di atas slotnya.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' mengangkat slot dan meletakkannya kembali: setiap pusingan memiuh bucu sedikit sehingga putih menghadap bawah, dan salib tidak pernah rosak.';

  @override
  String get introHowMiddle =>
      'Cari tepi atas yang tiada warna kuning dan padankan warna depannya dengan pusat di bawah.\nWarna atasnya memberitahu arahnya: kanan atau kiri.\nHantar dengan sisipan 8 gerakan; lapisan putih sentiasa kembali.';

  @override
  String get introHoldMiddle =>
      'Putih di bawah, kuning di atas. Tepi berada di depan, warna depannya sepadan dengan pusat di bawahnya.';

  @override
  String get introWhyMiddle =>
      'Sisipan ini mengangkat slot ke tepi, menyelitkan tepi masuk dan mengembalikan lapisan putih. Tepi yang ada kuning tempatnya di atas, bukan di tengah.';

  @override
  String get introHowYellowCross =>
      'Lihat hanya tepi kuning di atas: titik, L atau garis.\nPegang L di belakang kiri, garis dari kiri ke kanan, dan buat F R U R\' U\' F\'.\nGaris perlu sekali, L dua kali, titik hingga tiga kali.';

  @override
  String get introHoldYellowCross =>
      'Putih di bawah, kuning di atas. L di belakang kiri, garis dari kiri ke kanan; titik ikut suka.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' membalikkan dua tepi atas pada satu masa tanpa menyentuh dua lapisan pertama.';

  @override
  String get introHowYellowEdges =>
      'Pusing bahagian atas sehingga dua tepi sepadan dengan pusat sisinya.\nPegang kedua-duanya di belakang dan di kanan, kemudian buat R U R\' U R U2 R\' U.\nJika tepi yang sepadan bertentangan, buat sekali dari mana-mana sisi dahulu.';

  @override
  String get introHoldYellowEdges =>
      'Kuning di atas. Satu tepi yang sepadan di belakang dan satu lagi di kanan.';

  @override
  String get introWhyYellowEdges =>
      'Algoritma ini hanya menggerakkan kepingan atas, jadi dua lapisan pertama sentiasa kembali.';

  @override
  String get introHowYellowCorners =>
      'Bucu sudah pulang apabila warnanya sepadan dengan tiga pusat di sekelilingnya, walaupun terpiuh.\nKekalkan bucu yang sudah pulang di depan kanan.\nU R U\' L\' U R\' U\' L mengitarkan tiga yang lain; ulang sehingga keempat-empatnya sesuai.';

  @override
  String get introHoldYellowCorners =>
      'Kuning di atas. Bucu yang sudah pulang di depan kanan; jika tiada, mana-mana bucu.';

  @override
  String get introWhyYellowCorners =>
      'Ia menggerakkan tiga bucu dalam bulatan dan membiarkan yang di depan kanan, jadi setiap ulangan membawa lebih banyak bucu pulang.';

  @override
  String get introHowTwistCorners =>
      'Pegang bucu yang belum selesai di depan kanan.\nUlang R\' D\' R D secara berpasangan sehingga kuningnya menghadap atas.\nPusing bahagian atas sahaja untuk yang seterusnya; bahagian bawah pulih bersama bucu terakhir.';

  @override
  String get introHoldTwistCorners =>
      'Kuning di atas, bucu yang hendak dipiuh di depan kanan. Antara bucu, pusing bahagian atas sahaja, jangan seluruh kiub.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D memiuh bucu dan mengacau bahagian bawah, tetapi bahagian bawah kembali apabila semua bucu sudah dipiuh. Berhenti separuh jalan akan membiarkannya rosak.';

  @override
  String get introHowCfopIntro =>
      'Salib: empat tepi, dirancang semasa pemeriksaan.\nF2L: setiap bucu masuk bersama tepinya.\nOLL menjadikan bahagian atas kuning, kemudian PLL membawa kepingan pulang.';

  @override
  String get introHoldCfopIntro =>
      'Speedcuber membina salib di bawah supaya mereka dapat melihat kepingan seterusnya sambil memusing.';

  @override
  String get introWhyCfopIntro =>
      'Menyelesaikan bucu dan tepinya bersama menjimatkan banyak gerakan, dan mengenal kes menggantikan cuba-cuba.';

  @override
  String get introHowF2l =>
      'Cari bucu dan tepi yang sepadan di lapisan atas.\nPasangkan kedua-duanya di atas slot.\nMasukkan pasangan itu dengan tiga atau empat gerakan.';

  @override
  String get introHoldF2l =>
      'Salib di bawah. Slot pasangan di depan kanan, atau depan kiri untuk cerminnya.';

  @override
  String get introWhyF2l =>
      'Bucu dan tepi yang berpasangan masuk bersama, jadi dua lapisan siap serentak dan bukannya satu kepingan pada satu masa.';

  @override
  String get introHowOll =>
      'Mula-mula salib kuning dengan F R U R\' U\' F\'.\nKemudian orientasikan bucu, contohnya dengan Sune.\nKenali kes melalui kuning yang anda nampak.';

  @override
  String get introHoldOll =>
      'Kuning di atas. Untuk Sune, satu-satunya bucu dengan kuning menghadap atas diletakkan di depan kiri.';

  @override
  String get introWhyOll =>
      'Membahagikan lapisan terakhir kepada orientasi dahulu, kemudian susun, mengurangkan jumlah algoritma.';

  @override
  String get introHowPll =>
      'Bahagian atas sudah kuning semuanya.\nT-perm menukar bucu; U-perm mengitarkan tiga tepi.\nBaca warna sisi untuk memilih algoritma.';

  @override
  String get introHoldPll =>
      'Kuning di atas. T-perm: lampu depan di kiri. U-perm: sisi yang siap di belakang.';

  @override
  String get introWhyPll =>
      'Apabila bahagian atas kuning semuanya, hanya tempat kepingan yang salah, dan beberapa pertukaran menyiapkan kiub.';

  @override
  String get introHowTwoFirst =>
      'Pilih satu bucu putih sebagai sauh, putih menghadap bawah.\nBawa setiap bucu seterusnya ke atas slotnya di depan kanan.\nUlang R U R\' U\' sehingga ia masuk dengan warna sisi yang sepadan.';

  @override
  String get introHoldTwoFirst =>
      'Putih di bawah. Slot kosong di depan kanan, bucunya tepat di atasnya pada lapisan atas.';

  @override
  String get introWhyTwoFirst =>
      '2×2 tiada pusat: bucu pertama yang anda letakkan menentukan warna jirannya, jadi warna sisi penting, bukan putih sahaja.';

  @override
  String get introHowTwoOll =>
      'Kira bucu yang kuningnya menghadap atas.\nJika ada satu, pegangnya di depan kiri dan buat Sune: R U R\' U R U2 R\'.\nKira lagi dan ulang; paling banyak tiga Sune.';

  @override
  String get introHoldTwoOll =>
      'Putih di bawah, kuning di atas. Bucu dengan kuning di atas berada di depan kiri sebelum setiap Sune.';

  @override
  String get introWhyTwoOll =>
      'Sune memiuh bucu atas tanpa merosakkan lapisan putih; mengira semula setiap kali memberitahu cara memegangnya seterusnya.';

  @override
  String get introHowTwoPbl =>
      'Cari lampu depan: dua pelekat atas yang sama warna pada satu sisi.\nLampu depan pada satu sisi: pegangnya di kiri dan buat T-perm.\nTiada lampu depan: buat Y-perm dari mana-mana sisi, kemudian jajarkan bahagian atas.';

  @override
  String get introHoldTwoPbl =>
      'Putih di bawah, kuning di atas. T-perm: lampu depan di kiri. Y-perm: mana-mana sisi menghadap anda.';

  @override
  String get introWhyTwoPbl =>
      'Apabila bahagian atas kuning, hanya tempat bucu yang salah: T-perm menukar dua jiran, Y-perm menukar dua yang berpepenjuru.';

  @override
  String get introHowBigIntro =>
      'Tiada pusat yang tetap: empat kepingan pusat membentuk warna setiap muka.\nGerakan lebar seperti Rw memusing dua lapisan serentak.\nGerakan dalam seperti 2R memusing satu lapisan dalam sahaja.';

  @override
  String get introHoldBigIntro =>
      'Ikut suka anda pada mulanya: pada 4×4 tiada pusat yang tetap, jadi anda memilih tempat setiap warna.';

  @override
  String get introWhyBigIntro =>
      'Reduksi mengumpulkan pusat dan kepingan tepi supaya kiub besar boleh diselesaikan seperti 3×3.';

  @override
  String get introHowBigCenters =>
      'Semak susunan warna daripada satu bucu dahulu.\nBina dua pusat yang bertentangan, kemudian empat yang lain.\nLapisan dalam menggerakkan kepingan pusat; sentiasa kembalikan lapisan yang anda buka.';

  @override
  String get introHoldBigCenters =>
      'Muka yang sedang dibina di depan, pusat yang siap diketepikan di kiri dan kanan.';

  @override
  String get introWhyBigCenters =>
      'Pusingan lapisan menggerakkan pusat, dan mengembalikannya memulihkan pusat yang siap, jadi hanya kepingan sasaran anda yang berubah.';

  @override
  String get introHowBigEdges =>
      'Cari dua sayap dengan dua warna yang sama.\nJajarkan kedua-duanya di depan dan cantumkan dengan Uw\'.\nTukar masuk tepi yang belum berpasangan, kemudian Uw mengembalikan pusat.';

  @override
  String get introHoldBigEdges =>
      'Tepi yang sedang dipasangkan di lapisan depan; tepi yang siap disimpan di lapisan atas dan bawah.';

  @override
  String get introWhyBigEdges =>
      'Uw\' mengalihkan pusat supaya dua sayap boleh bertemu; Uw meletakkan pusat kembali tanpa merosakkan hasil anda.';

  @override
  String get introHowBigParity =>
      'Selesaikan 4×4 seperti 3×3 sehingga tersangkut.\nSatu tepi terbalik: algoritma pariti OLL yang panjang.\nDua tepi tertukar: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'Lapisan terakhir di atas. Pariti OLL: tepi yang terbalik di depan. Pariti PLL: tepi yang tertukar di depan dan belakang.';

  @override
  String get introWhyBigParity =>
      'Sayap tepi boleh berakhir dalam keadaan yang tidak dapat dicapai oleh 3×3; algoritma ini memusing lapisan dalam untuk membetulkan tepat perkara itu.';

  @override
  String get dirFaceR => 'Sisi kanan';

  @override
  String get dirFaceL => 'Sisi kiri';

  @override
  String get dirFaceU => 'Baris atas';

  @override
  String get dirFaceD => 'Baris bawah';

  @override
  String get dirFaceF => 'Muka depan';

  @override
  String get dirFaceB => 'Muka belakang';

  @override
  String get dirMiddle => 'Lapisan tengah';

  @override
  String get dirWholeCube => 'Seluruh kiub';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, lapisan $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, sedalam $depth lapisan';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, lapisan $near–$far';
  }

  @override
  String get dirUp => 'Atas';

  @override
  String get dirDown => 'Bawah';

  @override
  String get dirLeft => 'Kiri';

  @override
  String get dirRight => 'Kanan';

  @override
  String get dirClockwise => 'Ikut arah jam';

  @override
  String get dirCounter => 'Lawan arah jam';

  @override
  String get dirBackClockwise => 'Ikut arah jam, dari belakang';

  @override
  String get dirBackCounter => 'Lawan arah jam, dari belakang';

  @override
  String get dirHalf => 'Pusingan berganda (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Kacau langkah demi langkah';

  @override
  String get dailyScrambleGuide => 'Panduan kacauan 3D';

  @override
  String get dailyShowMoves => 'Tunjukkan gerakan teks';

  @override
  String get dailyHideMoves => 'Sembunyikan gerakan teks';

  @override
  String get dailyScrambleGuideTitle => 'Panduan kacauan';

  @override
  String get phaseDailyScramble => 'Kacau kiub hari ini';

  @override
  String get explainDailyScramble =>
      'Mulakan dengan kiub yang selesai, putih di atas dan hijau di depan, dan tiru setiap pusingan pada kiub sebenar anda.';

  @override
  String get stageCenters => 'Bina blok pusat';

  @override
  String get stageEdges => 'Pasangkan tepi luar & dalam';

  @override
  String get stageParity => 'Penyelesaian pariti';

  @override
  String get stageCrown1 => 'Lapisan pertama (putih)';

  @override
  String get stageCrown2 => 'Lapisan kedua';

  @override
  String get stageCrown3 => 'Lapisan ketiga (kuning)';

  @override
  String get stageOrient => 'Orientasikan kepingan';

  @override
  String get stageFinish => 'Siapkan kiub';

  @override
  String get stageAsThree => 'Selesaikan seperti 3×3';

  @override
  String get stageTwoByTwo => 'Selesaikan 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Peringkat $number daripada $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Semua peringkat selesai. Syabas!';

  @override
  String get trackFiveByFive => 'Kiub Profesor 5×5';

  @override
  String get trackSixBySix => 'Kiub 6×6';

  @override
  String get lessonFiveIntro => 'Kenali 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Tengah yang tetap, bar pusat, tepi tengah dan sayap.';

  @override
  String get introGoalFiveIntro =>
      'Kenali 5×5: tengah yang tetap, bar pusat, tepi tengah dan sayap.';

  @override
  String get introHowFiveIntro =>
      'Bahagian paling tengah setiap muka tidak pernah berpindah.\nSetiap tepi ialah satu kepingan tengah dengan dua sayap.\nLapisan dalam menggerakkan kepingan tanpa menyentuh bahagian luar.';

  @override
  String get introHoldFiveIntro =>
      'Ikut suka anda: pada 5×5 bahagian paling tengah setiap muka tidak pernah berpindah, jadi ia menunjukkan warna muka itu.';

  @override
  String get introWhyFiveIntro =>
      'Tengah yang tetap menentukan skema warna, jadi pusat tidak boleh dibina dalam susunan yang salah.';

  @override
  String get lessonFiveCenters => 'Pusat 5×5';

  @override
  String get lessonFiveCentersDesc =>
      'Bina setiap pusat daripada bar tiga kepingan.';

  @override
  String get introGoalFiveCenters =>
      'Bina blok 3×3 kepingan pusat pada setiap muka dalam satu warna.';

  @override
  String get introHowFiveCenters =>
      'Mulakan dari kepingan tengah yang tetap: ia menentukan warna.\nBina bar tiga kepingan dan sorong masuk dengan lapisan dalam.\nGerakan yang membawa bar masuk juga memulihkan pusat yang siap.';

  @override
  String get introHoldFiveCenters =>
      'Pusat yang sedang dibina di depan atau di atas; pusat yang siap diketepikan di bawah, kiri atau kanan.';

  @override
  String get introWhyFiveCenters =>
      'Buka lapisan, pusing atas, tutup lapisan: lapisan yang membawa bar masuk juga memulihkan pusat yang siap.';

  @override
  String get lessonFiveEdges => 'Tepi 5×5';

  @override
  String get lessonFiveEdgesDesc =>
      'Cantumkan dua sayap dengan tepi tengahnya.';

  @override
  String get introGoalFiveEdges =>
      'Cantumkan setiap tepi tengah dengan dua sayapnya supaya semua 12 tepi kelihatan seperti satu kepingan.';

  @override
  String get introHowFiveEdges =>
      'Padankan setiap sayap dengan tepi tengahnya di depan.\nPusing lapisan dalam, tukar masuk tepi yang belum selesai, pusing kembali.\nUntuk tepi terakhir, gunakan lapisan, balik, lapisan.';

  @override
  String get introHoldFiveEdges =>
      'Tepi yang sedang dibina di depan; tepi yang siap disimpan di lapisan atas dan bawah.';

  @override
  String get introWhyFiveEdges =>
      'Membuka dan menutup lapisan dalam mencantumkan sayap, sementara pusat dan tepi yang disimpan kembali ke tempatnya.';

  @override
  String get lessonFiveSolve => 'Selesaikan 5×5 seperti 3×3';

  @override
  String get lessonFiveSolveDesc =>
      'Siapkan lapisan demi lapisan, seperti 3×3.';

  @override
  String get introGoalFiveSolve =>
      'Selesaikan 5×5 yang telah direduksi seperti 3×3, lapisan demi lapisan, dengan pusingan luar sahaja.';

  @override
  String get introHowFiveSolve =>
      'Mulai sekarang pusingan luar sahaja, jika tidak tepi yang dipasangkan akan terpisah.\nSalib dan bucu putih, lapisan tengah, kemudian lapisan kuning.\nTengah yang tetap menunjukkan warna setiap muka.';

  @override
  String get introHoldFiveSolve =>
      'Warna lapisan pertama di bawah, sama seperti 3×3; bucu yang hendak dimasukkan di depan kanan.';

  @override
  String get introWhyFiveSolve =>
      'Pusingan dalam akan memecahkan pusat dan tepi semula; pusingan luar menganggap setiap blok sebagai satu kepingan 3×3.';

  @override
  String get lessonFiveParity => 'Pariti tepi 5×5';

  @override
  String get lessonFiveParityDesc => 'Betulkan tepi yang sayapnya tertukar.';

  @override
  String get introGoalFiveParity =>
      'Betulkan satu tepi yang dua sayap luarnya tertukar: satu-satunya pariti pada 5×5.';

  @override
  String get introHowFiveParity =>
      'Ia muncul sebagai satu tepi terakhir yang kelihatan terbalik.\nMainkan pembetulan lapisan dalam yang panjang sekali.\nTiada pariti PLL pada 5×5.';

  @override
  String get introHoldFiveParity =>
      'Lapisan terakhir di atas, tepi dengan sayap yang tertukar di depan lapisan atas.';

  @override
  String get introWhyFiveParity =>
      'Hanya dua sayap luar pada satu tepi boleh tertukar pada 5×5, jadi satu algoritma sudah memadai.';

  @override
  String get lessonSixIntro => 'Kenali 6×6';

  @override
  String get lessonSixIntroDesc =>
      'Tiada pusat tetap dan empat kepingan pada setiap tepi.';

  @override
  String get introGoalSixIntro =>
      'Kenali 6×6: enam belas kepingan pusat setiap muka dan empat kepingan setiap tepi.';

  @override
  String get introHowSixIntro =>
      'Tiada pusat yang tetap: anda memilih warna semasa membina.\nSetiap tepi mempunyai sayap luar dan sayap dalam.\nPusingan lebar boleh menggerakkan hingga tiga lapisan.';

  @override
  String get introHoldSixIntro =>
      'Ikut suka anda pada mulanya: seperti 4×4, 6×6 tiada pusat yang tetap.';

  @override
  String get introWhySixIntro =>
      'Jika anda boleh menyelesaikan 4×4 dan 5×5, 6×6 ialah reduksi yang sama dengan blok yang lebih besar.';

  @override
  String get lessonSixCenters => 'Pusat 6×6';

  @override
  String get lessonSixCentersDesc =>
      'Bina pusat 4×4 daripada bar empat kepingan.';

  @override
  String get introGoalSixCenters =>
      'Bina blok pusat 4×4 pada setiap muka dalam satu warna penuh.';

  @override
  String get introHowSixCenters =>
      'Semak susunan warna daripada satu bucu dahulu: tiada pusat yang tetap.\nBina bar empat kepingan dan rapatkan bersama.\nUntuk dua pusat terakhir, gerakkan satu kepingan dengan lapisan, atas, kembalikan.';

  @override
  String get introHoldSixCenters =>
      'Muka yang sedang dibina di depan, pusat yang siap di kiri, kanan atau bawah.';

  @override
  String get introWhySixCenters =>
      'Bar bercantum dengan lapisan dalam, dan setiap lapisan dikembalikan, jadi pusat yang siap kekal utuh.';

  @override
  String get lessonSixEdges => 'Tepi 6×6';

  @override
  String get lessonSixEdgesDesc => 'Kumpulkan empat kepingan setiap tepi.';

  @override
  String get introGoalSixEdges =>
      'Kumpulkan empat kepingan setiap tepi supaya 6×6 mempunyai 12 tepi yang kemas.';

  @override
  String get introHowSixEdges =>
      'Jajarkan sayap luar dan dalam satu tepi di depan.\nLapisan lebar yang dalam membawa tepi masuk dan keluar.\nJangan sekali-kali pecahkan tepi yang siap untuk mengeluarkan satu kepingan.';

  @override
  String get introHoldSixEdges =>
      'Tepi yang sedang dibina di depan; tepi yang siap diletakkan di lapisan atas dan bawah.';

  @override
  String get introWhySixEdges =>
      'Pusingan lebar yang dalam mengalihkan pusat supaya sayap boleh bertemu, kemudian membawanya kembali.';

  @override
  String get lessonSixSolve => 'Selesaikan 6×6 seperti 3×3';

  @override
  String get lessonSixSolveDesc => 'Siapkan lapisan demi lapisan, seperti 3×3.';

  @override
  String get introGoalSixSolve =>
      'Selesaikan 6×6 yang telah direduksi seperti 3×3, lapisan demi lapisan, dengan pusingan luar sahaja.';

  @override
  String get introHowSixSolve =>
      'Mulai sekarang pusingan luar sahaja: pusingan dalam akan memecahkan pusat atau tepi.\nPusat yang anda bina menunjukkan warna setiap muka.\nSalib dan bucu putih, lapisan tengah, kemudian lapisan kuning.';

  @override
  String get introHoldSixSolve =>
      'Warna lapisan pertama di bawah, sama seperti 3×3; bucu yang hendak dimasukkan di depan kanan.';

  @override
  String get introWhySixSolve =>
      'Pusingan luar menggerakkan setiap pusat 4×4 dan setiap tepi sebagai satu kepingan, sama seperti 3×3.';

  @override
  String get lessonSixParity => 'Pariti 6×6';

  @override
  String get lessonSixParityDesc =>
      'Satu tepi terbalik atau dua tepi tertukar.';

  @override
  String get introGoalSixParity =>
      'Betulkan dua kes 6×6 yang tidak pernah ada pada 3×3: satu tepi terbalik atau dua tepi tertukar.';

  @override
  String get introHowSixParity =>
      'Selesaikan seperti 3×3 sehingga tersangkut.\nSatu tepi terbalik: pembetulan pariti panjang dengan 3Rw.\nDua tepi tertukar: pembetulan pendek dengan pusingan berganda dalam.';

  @override
  String get introHoldSixParity =>
      'Lapisan terakhir di atas. Tepi yang terbalik di depan; untuk dua tepi tertukar, di depan dan belakang.';

  @override
  String get introWhySixParity =>
      'Seperti 4×4, 6×6 boleh berakhir dengan satu tepi terbalik atau dua tepi tertukar; algoritma lapisan dalam membetulkannya tanpa mengusik yang lain.';

  @override
  String get stepFivePieces => 'Kepingan 5×5';

  @override
  String get stepFivePiecesBody =>
      'Kepingan paling tengah pada setiap muka tidak pernah berpindah, jadi skema warna tidak boleh tersalah. Di sekelilingnya ada lapan kepingan pusat: pusat bucu dan pusat tepi tidak pernah bertukar jenis. Setiap tepi ialah satu kepingan tengah dengan dua sayap.';

  @override
  String get stepFiveSlices => 'Tiga jenis pusingan';

  @override
  String get stepFiveSlicesBody =>
      'Pusingan luar menggerakkan satu muka. Pusingan lebar menggerakkan satu muka bersama lapisan di belakangnya. Pusingan lapisan dalam menggerakkan satu lapisan di dalam sahaja: begitulah kepingan bertukar tempat tanpa menyentuh bahagian luar.';

  @override
  String get stepFiveCenterBar => 'Bar pusat';

  @override
  String get stepFiveCenterBarBody =>
      'Bina satu baris tiga kepingan pusat yang sepadan, sorong masuk dengan lapisan dalam, pusing atas dan sorong kembali: gerakan yang membawa bar masuk juga memulihkan pusat yang siap. Tiga bar menjadi satu pusat.';

  @override
  String get stepFiveCenterSwap => 'Tukar tanpa merosakkan';

  @override
  String get stepFiveCenterSwapBody =>
      'Untuk menggerakkan satu kepingan pusat: pusing lapisan dalam, pusing atas, kembalikan lapisan, pusing atas kembali. Pusat yang siap dipulihkan setiap kali.';

  @override
  String get stepFiveEdgePair => 'Pasangkan sayap dengan tepi tengah';

  @override
  String get stepFiveEdgePairBody =>
      'Jajarkan sayap di sebelah tepi tengah yang sepadan di depan, pusing lapisan dalam ke bawah, tukar masuk tepi yang belum selesai dengan picu pendek, kemudian pusing lapisan dalam kembali.';

  @override
  String get stepFiveEdgeLast => 'Tepi terakhir';

  @override
  String get stepFiveEdgeLastBody =>
      'Apabila tiada lagi tepi bebas untuk ditukar masuk, gunakan lapisan, balik, lapisan: pusingan lebar, picu pendek dan pusingan lebar kembali memasangkan tepi terakhir tanpa memecahkan yang siap.';

  @override
  String get stepFiveAsThree => 'Kini ia menjadi 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Setelah pusat dan tepi siap, 5×5 berkelakuan seperti 3×3 yang besar. Gunakan pusingan luar sahaja dan teruskan lapisan demi lapisan: salib dan bucu putih, lapisan tengah, kemudian lapisan kuning. 5×5 tiada pariti PLL.';

  @override
  String get stepFiveEdgeParity => 'Tukar sayap tepi terakhir';

  @override
  String get stepFiveEdgeParityBack => 'Tepi rosak di belakang';

  @override
  String get stepFiveEdgeParityBody =>
      'Kadangkala dua sayap luar tepi terakhir tertukar, jadi ia kelihatan terbalik: satu-satunya pariti 5×5. Pegangnya di depan lapisan atas dan mainkan algoritma lapisan dalam sekali; semua yang lain kembali ke tempatnya.';

  @override
  String get stepSixPieces => 'Kepingan 6×6';

  @override
  String get stepSixPiecesBody =>
      'Seperti 4×4, 6×6 tiada pusat tetap: enam belas kepingan pusat membentuk warna setiap muka, jadi semak susunan warna pada satu bucu dahulu. Setiap tepi mempunyai empat sayap: dua luar dan dua dalam.';

  @override
  String get stepSixSlices => 'Memusing lapisan lebih dalam';

  @override
  String get stepSixSlicesBody =>
      'Pusingan lebar boleh menggerakkan dua atau tiga lapisan dari satu muka. Lapisan dalam kedua atau ketiga ialah alat untuk pusat dan tepi.';

  @override
  String get stepSixCenterBar => 'Bar empat kepingan';

  @override
  String get stepSixCenterBarBody =>
      'Bina baris empat kepingan pusat yang sepadan dan rapatkan antara satu sama lain dengan pusingan lapisan dalam, mengembalikan setiap lapisan, sehingga muka itu menjadi satu blok 4×4 yang padat.';

  @override
  String get stepSixCenterSwap => 'Gerakkan satu kepingan pada satu masa';

  @override
  String get stepSixCenterSwapBody =>
      'Pusing lapisan ketiga, pusing atas, kembalikan, pusing balik: satu kepingan pusat bergerak sementara pusat yang siap kembali. Gunakannya untuk dua pusat terakhir, apabila tiada bar yang sesuai.';

  @override
  String get stepSixEdgePair => 'Empat kepingan, satu tepi';

  @override
  String get stepSixEdgePairBody =>
      'Kumpulkan empat sayap satu tepi di depan dengan lapisan lebar yang dalam, tukar masuk tepi yang belum selesai dengan picu pendek, kemudian pusing lapisan lebar kembali.';

  @override
  String get stepSixEdgeLast => 'Tepi terakhir';

  @override
  String get stepSixEdgeLastBody =>
      'Pasangkan tepi terakhir dengan picu pendek di antara pusingan lebar yang dalam dan pengembaliannya, supaya tepi yang siap kekal berpasangan. Jangan sekali-kali pecahkan tepi yang siap untuk mengeluarkan satu kepingan.';

  @override
  String get stepSixAsThree => 'Kini ia menjadi 3×3';

  @override
  String get stepSixAsThreeBody =>
      'Dengan pusat 4×4 dan tepi yang berpasangan, selesaikan 6×6 seperti 3×3, lapisan demi lapisan, dengan pusingan luar sahaja. Satu tepi terbalik atau dua tepi tertukar pada akhirnya ialah pariti, bukan kesilapan.';

  @override
  String get stepSixOllParity => 'Satu tepi terbalik';

  @override
  String get stepSixOllParityBody =>
      'Satu tepi yang kelihatan terbalik di lapisan terakhir ialah pariti. Pegangnya di depan lapisan atas dan mainkan pembetulan panjang: ia membalikkan keempat-empat sayap, turut menukar tepi atas kiri dan kanan, dan tidak mengusik dua lapisan pertama.';

  @override
  String get stepSixPllParity => 'Dua tepi tertukar';

  @override
  String get stepSixPllParityBody =>
      'Jika dua tepi kelihatan tertukar pada saat akhir, pegang kedua-duanya di depan dan belakang lapisan atas dan mainkan pembetulan pendek dengan pusingan berganda dalam: keempat-empat sayap kedua-dua tepi bertukar tempat.';

  @override
  String get stepSixWingRule => 'Empat sayap atau dua?';

  @override
  String get stepSixWingRuleBody =>
      'Tepi 6×6 terdiri daripada 4 sayap. Sebelum membetulkan tepi yang kelihatan terbalik, perhatikan betul-betul: jika semua 4 sayap terbalik, gunakan pariti OLL 3 lapisan yang biasa; jika hanya 2 sayap dalam terbalik, gunakan pariti sayap dalam. Kiub ini menunjukkan kes sayap dalam.';

  @override
  String get stepSixInnerWingParity => 'Dua sayap dalam terbalik';

  @override
  String get stepSixInnerWingParityBody =>
      'Di sini sayap luar tepi atas depan sudah betul dan hanya 2 sayap dalam terbalik. Kekalkan tepi itu di depan lapisan atas dan pusing lapisan ketiga sahaja (3R, 3L): sayap dalam terbalik semula dan kiub yang lain kekal selesai.';

  @override
  String get stageTwoFirstLayer => 'Bina lapisan bawah';

  @override
  String get stageTwoTopColor => 'Jadikan bahagian atas satu warna';

  @override
  String get stageTwoFinish => 'Siapkan bucu';

  @override
  String get explainTwoFirstLayer =>
      'Lengkapkan lapisan bawah: empat bucunya sepadan antara satu sama lain dan dengan warna sisi.';

  @override
  String get explainTwoTopColor =>
      'Pusing bahagian atas sehingga keempat-empat pelekat atas menunjukkan warna yang sama, sambil mengekalkan lapisan bawah.';

  @override
  String get explainTwoFinish =>
      'Gerakkan bucu terakhir ke tempatnya untuk menyiapkan kiub.';

  @override
  String get tabSolve => 'Selesaikan';

  @override
  String get tabScan => 'Imbas';

  @override
  String get tabAcademy => 'Akademi';

  @override
  String get tabTrain => 'Latih';

  @override
  String get openCubeSolver => 'Buka Kiub 3D & Penyelesai';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Latihan';

  @override
  String get trainSubtitle => 'Asah kemahiran anda setiap hari.';

  @override
  String get settings => 'Tetapan';

  @override
  String get settingsSoundHaptics => 'Bunyi & getaran';

  @override
  String get settingsSoundHapticsDesc =>
      'Klik dan getaran apabila anda memusing kiub.';

  @override
  String get settingsAnimationSpeed => 'Kelajuan animasi lalai';

  @override
  String get settingsAnimationSpeedDesc =>
      'Sepantas mana kiub berpusing apabila gerakan dimainkan.';

  @override
  String get settingsResetProgress => 'Set semula kemajuan';

  @override
  String get settingsResetProgressDesc =>
      'Kosongkan pelajaran Akademi yang selesai dan rentetan harian anda.';

  @override
  String get resetProgressTitle => 'Set semula semua kemajuan?';

  @override
  String get resetProgressBody =>
      'Pelajaran yang selesai dan rentetan harian anda akan dipadamkan. Tindakan ini tidak boleh dibuat asal.';

  @override
  String get resetProgressDone => 'Kemajuan telah diset semula.';

  @override
  String get cancel => 'Batal';

  @override
  String get settingsPrivacyAds => 'Privasi & iklan';

  @override
  String get settingsPrivacyAdsDesc =>
      'Semak atau ubah pilihan persetujuan iklan anda.';

  @override
  String get playbackPrevious => 'Sebelumnya';

  @override
  String get playbackNext => 'Seterusnya';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Selesai dalam $count gerakan!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Bentuk Versi Seterusnya';

  @override
  String get feedbackBody =>
      'Mahu mencadangkan ciri atau mempengaruhi versi CubeMentor yang seterusnya? Tulis kepada kami di:';

  @override
  String get feedbackEmailCopied =>
      'Tiada apl e-mel ditemui, jadi kami menyalin alamat ke papan klip anda.';

  @override
  String get adWatchToUnlock => 'Tonton iklan';

  @override
  String get adLoading => 'Memuatkan video pendek…';

  @override
  String get adRewardNotEarned => 'Tonton keseluruhan video untuk membukanya.';

  @override
  String get adUnavailableFreePass =>
      'Tiada video tersedia sekarang — dibuka secara percuma kali ini.';

  @override
  String get settingsPrivacyAdsError =>
      'Tidak dapat membuka pilihan privasi. Cuba lagi nanti.';

  @override
  String get celebrateAnon => 'Syabas!';

  @override
  String get celebrateCubeSolved => 'Kiub selesai!';

  @override
  String get celebrateDailyDone => 'Cabaran harian selesai!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit gerakan',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Sebarang kacauan boleh diselesaikan dalam $limit gerakan atau kurang',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Bukan Sekarang';

  @override
  String get settingsColorScheme => 'Skema warna kiub';

  @override
  String get colorSchemeWestern => 'Barat';

  @override
  String get colorSchemeJapanese => 'Jepun';

  @override
  String get colorSchemeWesternDesc =>
      'Putih bertentangan kuning, biru bertentangan hijau';

  @override
  String get colorSchemeJapaneseDesc =>
      'Putih bertentangan biru, kuning bertentangan hijau';

  @override
  String dailyYourTime(String time) {
    return 'Masa anda: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Anda ada $seconds saat untuk memeriksa kiub. Ketik untuk memulakan kiraan detik.';
  }

  @override
  String get timerInspectTapReady =>
      'Ketik apabila sedia untuk mula menyelesaikan';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Pemeriksaan melebihi $seconds s, jadi jam bermula sendiri: penalti +2 s';
  }

  @override
  String timerAvgOf(int count) {
    return 'Purata $count';
  }

  @override
  String get timerAvgNote => 'Purata mengetepikan masa terbaik dan terburuk';

  @override
  String get timerPbSub => 'Masa tunggal terbaik';

  @override
  String get timerPlus2Caption => 'Penalti +2 s';

  @override
  String get timerDnfCaption => 'Tidak Tamat';

  @override
  String get timerDeleteCaption => 'Buang penyelesaian ini';

  @override
  String get patternBullsEye => 'Sasaran tepat';

  @override
  String get patternFramedCenter => 'Pusat berbingkai';

  @override
  String get patternBlockCheckerboard => 'Papan dam blok';

  @override
  String get patternCubeInCubeInCube => 'Kiub dalam kiub dalam kiub';

  @override
  String get patternUnionJack => 'Union Jack';

  @override
  String get patternKilt => 'Kilt';

  @override
  String get patternSixTs => 'Enam huruf T';

  @override
  String get patternTwinPeaks => 'Puncak kembar';

  @override
  String get patternSpiral => 'Lingkaran';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Titik pusat';

  @override
  String get patternStripes => 'Jalur';

  @override
  String get patternAnaconda => 'Anakonda';

  @override
  String get patternZigzag => 'Zigzag';

  @override
  String get patternFourSpots => 'Empat titik';

  @override
  String get patternGreenMamba => 'Mamba hijau';

  @override
  String get patternPlusMinus => 'Tambah tolak';

  @override
  String guideStepCounter(int current, int total) {
    return 'Langkah $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Gerakan $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Gerakan $current / $total';
  }

  @override
  String get dailyStep1Title => 'Langkah 1: Kacau kiub anda';

  @override
  String get dailyStep2Title => 'Langkah 2: Selesaikan kiub';

  @override
  String dailyPersonalBest(String time) {
    return 'Rekod peribadi: $time';
  }

  @override
  String get dailyRecentDays => 'Hari-hari terkini';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rentetan $count hari! Anda memang hebat!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle =>
      'Kiub sudah dikacau! Sekarang selesaikannya';

  @override
  String get dailyCongratsTitle => 'Tahniah!';

  @override
  String dailyCongratsBody(String time) {
    return 'Anda menyelesaikan cabaran hari ini dalam $time.';
  }

  @override
  String get dailyCongratsDone => 'Kembali ke cabaran';

  @override
  String patternsSizeChip(String size, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count corak',
    );
    return '$size • $_temp0';
  }

  @override
  String get doubleTurnBadge => 'Pusingan berganda · 180°';

  @override
  String get homeAcademy => 'Akademi';

  @override
  String get homePatterns => 'Corak Menarik';

  @override
  String get homePractice => 'Pemasa & Cabaran Harian';

  @override
  String get homeTapToPlay => 'Ketik kiub untuk bermain dalam 3D';

  @override
  String get homeScanSolveDesc => 'Kamera atau input manual';

  @override
  String get homeAcademyDesc => 'Pelajaran langkah demi langkah';

  @override
  String get homePatternsDesc => 'Reka bentuk 3D yang memukau';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'Cabaran hari ini menanti';

  @override
  String get scanChoiceSubtitle => 'Bagaimana anda mahu bermula?';

  @override
  String get scanChoiceCamera => 'Imbas dengan kamera';

  @override
  String get scanChoiceCameraDesc =>
      'Tunjukkan setiap muka kepada kamera dan dapatkan penyelesaiannya.';

  @override
  String get academyAllSizes => 'Semua saiz';

  @override
  String homeAcademyProgress(int done, int total) {
    return '$done / $total pelajaran selesai';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • $done / $total selesai';
  }

  @override
  String get lessonStageConcept => 'Konsep';

  @override
  String get lessonStageExamples => 'Contoh';

  @override
  String get lessonStagePractice => 'Latihan';

  @override
  String get lessonStageNext => 'Berjaya!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Peringkat $index daripada $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Contoh $index daripada $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Latihan $index daripada $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Terus ke $lesson.';
  }

  @override
  String get lessonFreePractice => 'Latihan bebas';

  @override
  String freePracticeBanner(String topic) {
    return 'Berlatih dengan bebas: selesaikan kiub dari mula hingga $topic!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Pusing muka $face mengikut anak panah. Pusatnya kekal di tempat; hanya kepingan di sekelilingnya yang bergerak.';
  }

  @override
  String cueTrigger(String front) {
    return 'Picu tangan kanan, $front menghadap anda: muka kanan naik, atas ke kiri, muka kanan turun, atas kembali ke kanan.';
  }

  @override
  String get cueTriggerBack =>
      'Picu keenam berturut-turut mengembalikan kiub tepat seperti asalnya. Enam ialah nombor ajaib!';

  @override
  String cueSliceInner(String face) {
    return 'Pusing hanya lapisan dalam di sebelah muka $face. Muka $face sendiri tidak bergerak, jadi pusat terpisah.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Pusingan lebar: muka $face dan lapisan di sebelahnya berpusing bersama, seperti satu lapisan tebal.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Pusing seluruh kiub supaya pusat $top di atas dan pusat $front menghadap anda.';
  }

  @override
  String get cueTurnTop =>
      'Pusing lapisan atas sahaja, seperti yang ditunjukkan anak panah, untuk menyediakan algoritma seterusnya.';

  @override
  String get cueAlignTop =>
      'Gerakan terakhir: pusing lapisan atas untuk memadankan warnanya. Siap!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'Tepi $piece berada di lapisan atas. Pusing bahagian atas sehingga ia tepat di atas pusat $center, kemudian pusing muka itu dua kali untuk menurunkannya.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'Tepi $piece tersangkut di lapisan tengah. Angkat ke atas, jajarkan di atas pusat $center, kemudian turunkan.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'Tepi $piece berada di tempatnya tetapi terbalik: putihnya menghadap sisi. Keluarkan dan angkat ke atas, putih menghadap atas, kemudian turunkan di sebelah pusat $center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'Gaya CFOP: bahagian bawah juga boleh berpusing. Masukkan tepi $piece dan pusing bahagian bawah supaya sejajar dengan pusat $center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Pusing bahagian atas supaya bucu $piece berada tepat di atas slotnya, antara sisi $a dan $b. Ulang picu tangan kanan sehingga ia masuk dengan arah yang betul.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'Bucu $piece berada dalam slotnya tetapi terpiuh. Satu picu mengeluarkannya (bucu kuning mengambil tempatnya); terus ulang di atas slot yang sama sehingga ia masuk semula dengan putih di bawah. Jangan pusing kiub untuk mengejarnya.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Pusing bahagian atas sehingga tepi $piece sejajar dengan pusat $a, kemudian hantar turun ke kanan, ke dalam slot antara $a dan $b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Pusing bahagian atas sehingga tepi $piece sejajar dengan pusat $a, kemudian hantar turun ke kiri, ke dalam slot antara $a dan $b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'Tepi $piece berada dalam slotnya tetapi terbalik. Masukkan tepi kuning di situ untuk menolaknya ke atas, kemudian masukkan semula antara $a dan $b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Garis kuning: pusing bahagian atas supaya ia merentang dari kiri ke kanan, kekalkan $front menghadap anda, kemudian gunakan algoritma salib kuning.';
  }

  @override
  String cueYellowL(String front) {
    return 'L kuning: pusing bahagian atas supaya L menghala ke belakang kiri, kekalkan $front menghadap anda, kemudian gunakan algoritma. Ia menjadi garis.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Hanya pusat kuning yang kuning: titik. Gunakan algoritma sekali dengan $front menghadap anda untuk mendapat L. Titik mungkin perlu tiga pusingan, jadi teruskan.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Pusing bahagian atas sehingga tepi $piece sepadan dengan pusat $center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Dua tepi yang sepadan berada di belakang dan di kanan. Dengan $front menghadap anda, lakukan pertukaran: tepi depan dan kiri bertukar tempat.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Tepi yang sepadan berada bertentangan. Lakukan pertukaran sekali dengan $front menghadap anda; selepas itu dua jiran akan sepadan.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'Bucu $piece sudah berada di tempatnya. Kekalkannya di depan kanan, $front menghadap anda, dan kitarkan tiga bucu yang lain.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Belum ada bucu kuning di tempatnya. Kitar sekali dengan $front menghadap anda; selepas itu satu bucu akan pulang.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Piuh bucu $piece di depan kanan: ulang picu bawah secara berpasangan sehingga kuningnya menghadap atas. Lapisan bawah nampak bersepah buat sementara; ia pulih bersama bucu terakhir!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Bucu $piece memerlukan empat picu kali ini. Teruskan: kuning sentiasa naik selepas dua atau empat.';
  }

  @override
  String get cueTwistNext =>
      'Pusing lapisan atas sahaja untuk membawa bucu terpiuh yang seterusnya ke depan kanan. Jangan pusing seluruh kiub sekarang!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Pasangkan bucu $piece dengan tepi $edge di atas, kemudian masukkan pasangan itu ke dalam slot antara $a dan $b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'Bucu $piece tersangkut dalam slotnya dengan tepi yang salah. Keluarkan ke atas dahulu, kemudian pasangkan dan masukkan.';
  }

  @override
  String cueOllSune(String front) {
    return 'Dengan $front menghadap anda, gunakan Sune untuk memusing bucu kuning menghadap atas.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Satu Sune tidak cukup kali ini. Pusing bahagian atas dan gunakan Sune sekali lagi, $front menghadap anda.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Dua bucu perlu ditukar. Kekalkan pasangan yang sepadan (lampu depan) di kiri, $front menghadap anda, dan gunakan T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Bucu sudah siap. Kekalkan tepi $piece di belakang dan kitarkan tiga tepi yang lain dengan U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'Belum ada tepi atas yang sepadan dengan pusatnya. Gunakan U-perm sekali dari mana-mana sisi; selepas itu satu tepi akan sepadan.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Dua bucu atas yang bersebelahan perlu ditukar. Kekalkan pasangan yang sepadan di kiri, $front menghadap anda, dan lakukan pertukaran.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Dua bucu yang perlu ditukar berada secara pepenjuru. Lakukan pertukaran pepenjuru dengan $front menghadap anda.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Bawa pulang kepingan pusat $color yang sesat dengan kitaran-3 pusat: lapisan, atas, lapisan, kemudian semuanya kembali.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Satu bar penuh kepingan pusat $color berada di muka yang salah. Angkat dengan lapisan, pusing atas, dan bawa pulang.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Pasangkan kedua-dua kepingan tepi $piece: jajarkan, pusing lapisan, tukar masuk tepi yang belum berpasangan dengan gerakan tangan kanan, kemudian pusing lapisan kembali.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Tepi terakhir: pasangkan tepi $piece dengan algoritma dua tepi terakhir, yang mengekalkan setiap tepi yang siap.';
  }

  @override
  String cueParityOll(String front) {
    return 'Pariti OLL: satu tepi atas terbalik, yang tidak pernah berlaku pada 3×3. Kekalkannya di depan, $front menghadap anda, dan gunakan pembetulan pariti sebelum OLL biasa.';
  }

  @override
  String get cueParityPll =>
      'Pariti PLL: dua tepi atas tertukar, yang tidak pernah berlaku pada 3×3. Kekalkan di depan dan belakang, gunakan pertukaran pariti, kemudian jajarkan bahagian atas.';

  @override
  String cueParityFive(String front) {
    return 'Pariti tepi: dua sayap luar satu tepi tertukar, satu-satunya pariti pada 5×5. Kekalkan tepi itu di depan, $front menghadap anda, dan gunakan pembetulan sekali.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Pariti sayap dalam: hanya 2 sayap dalam tepi atas yang terbalik. Kekalkannya di depan, $front menghadap anda, dan pusing lapisan ketiga sahaja.';
  }

  @override
  String get wingRuleAllFour => 'Semua 4 sayap terbalik';

  @override
  String get wingRuleAllFourFix => 'Pariti OLL 3 lapisan (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Hanya 2 sayap dalam terbalik';

  @override
  String get wingRuleInnerTwoFix => 'Pariti sayap dalam (3R)';

  @override
  String get onboardingSkip => 'Langkau';

  @override
  String get onboardingNext => 'Seterusnya';

  @override
  String get onboardingStart => 'Mula sekarang';

  @override
  String get onboardingWhatTitle => 'Kiub anda, selesai dalam beberapa saat.';

  @override
  String get onboardingWhatBody =>
      'Selesaikan, belajar dan mainkan setiap kiub dari 2×2 hingga 6×6.';

  @override
  String get onboardingScanTitle => 'Halakan, imbas, siap!';

  @override
  String get onboardingScanBody => 'Halakan kamera, ikut penyelesaian 3D.';

  @override
  String get onboardingLearnTitle => 'Belajar di Akademi';

  @override
  String get onboardingLearnBody =>
      'Pelajaran pendek membawa anda dari sifar hingga selesai.';

  @override
  String get scanChoiceManualDesc =>
      'Ketik untuk memasukkan warna setiap muka, pelekat demi pelekat.';

  @override
  String get scanChoiceManual => 'Masukkan warna secara manual';

  @override
  String get scanTryAgain => 'Cuba lagi';

  @override
  String get scanEditManually => 'Betulkan warna secara manual';

  @override
  String get crownExplain =>
      'Lapisan ialah satu hirisan mendatar kiub: lapisan pertama ialah lapisan putih di bawah, yang kedua lapisan tengah dan yang ketiga lapisan kuning di atas.';

  @override
  String get lessonObjectiveHeading => 'Matlamat Anda';

  @override
  String get dirRowTop => 'Baris atas muka depan';

  @override
  String get dirRowBottom => 'Baris bawah muka depan';

  @override
  String get dirColumnRight => 'Lajur kanan muka depan';

  @override
  String get dirColumnLeft => 'Lajur kiri muka depan';

  @override
  String get solveChoiceTitle => 'Bagaimana anda mahu menyelesaikannya?';

  @override
  String get solveChoiceFastDesc =>
      'Penyelesaian paling pendek, dimainkan gerakan demi gerakan.';

  @override
  String get solveChoiceGuidedDesc =>
      'Pelajari kaedah lapisan demi lapisan satu langkah pada satu masa.';

  @override
  String get guidedSolvedTitle => 'Selesai!';

  @override
  String get guidedSolvedBody =>
      'Anda mengikuti setiap langkah dan menyelesaikan kiub.';

  @override
  String get solveAgain => 'Selesaikan lagi';

  @override
  String get backToHome => 'Kembali ke Laman Utama';

  @override
  String get dailyStatTime => 'Masa hari ini';

  @override
  String get dailyStatBest => 'Rekod peribadi';

  @override
  String get dailyStatStreak => 'Rentetan semasa';

  @override
  String get dailyStatBestStreak => 'Rentetan terbaik';

  @override
  String get privacyPolicyTitle => 'Dasar privasi';

  @override
  String get settingsPrivacyPolicyDesc =>
      'Apa yang CubeMentor simpan dan apa yang digunakan oleh iklan.';

  @override
  String get privacyIntro =>
      'CubeMentor berfungsi tanpa akaun dan tanpa pelayan sendiri. Halaman ini menerangkan apa yang kekal pada peranti anda dan apa yang digunakan oleh rakan iklan kami.';

  @override
  String get privacyDataTitle => 'Data anda kekal pada peranti anda';

  @override
  String get privacyDataBody =>
      'Bahasa, tetapan, kemajuan pelajaran, masa penyelesaian dan rentetan harian anda disimpan pada peranti ini sahaja. Kami tidak mempunyai pelayan, jadi kami tidak pernah menerimanya. Menyahpasang apl akan memadamkannya.';

  @override
  String get privacyCameraTitle => 'Kamera';

  @override
  String get privacyCameraBody =>
      'Kamera digunakan hanya semasa anda mengimbas kiub. Bingkai dianalisis pada peranti anda untuk membaca warna pelekat; tiada foto atau video disimpan atau dihantar ke mana-mana.';

  @override
  String get privacyAdsTitle => 'Iklan';

  @override
  String get privacyAdsBody =>
      'Apl ini memaparkan iklan daripada Google AdMob. Google mungkin menggunakan pengecam peranti dan data interaksi iklan untuk memaparkan dan mengukur iklan, seperti yang diterangkan dalam dasar privasi Google. Jika undang-undang memerlukannya, persetujuan anda akan diminta dahulu dan anda boleh mengubahnya dalam Tetapan.';

  @override
  String get privacyContactTitle => 'Hubungi kami';

  @override
  String privacyContactBody(String email) {
    return 'Ada soalan tentang privasi? Tulis kepada kami di $email.';
  }

  @override
  String get scanTurnLeftShort => 'Pusing ke kiri';

  @override
  String get scanTurnRightShort => 'Pusing ke kanan';

  @override
  String get scanTurnDownShort => 'Pusing ke bawah';

  @override
  String get scanTurnUpShort => 'Pusing ke atas';

  @override
  String get scanFlipCube => 'Terbalikkan kiub (180°)';

  @override
  String get scanHoldStill => 'Jangan bergerak…';

  @override
  String get scanCaptured => 'Berjaya ditangkap!';

  @override
  String get scanSameFace => 'Muka ini sudah diimbas';

  @override
  String get scanPreviewBadge =>
      'Pratonton · warna akhir disemak selepas 6 muka';

  @override
  String get scanRescanThisFace => 'Imbas semula muka ini';

  @override
  String get scanStartOverTitle => 'Mula semula?';

  @override
  String get scanStartOverBody =>
      'Ini mengosongkan semua 6 muka yang diimbas. Untuk membetulkan satu muka, imbas semula muka itu sahaja.';

  @override
  String get scanZoomHint =>
      'Ketik satu muka untuk mengezum masuk dan membetulkan warnanya';

  @override
  String get scanFaceEditorDone => 'Selesai';

  @override
  String get scanReportInaccurate => 'Laporkan imbasan tidak tepat';

  @override
  String get scanReportSaved =>
      'Imbasan disimpan pada peranti ini untuk membantu menambah baik pengimbas.';

  @override
  String get scanReportCopy => 'Salin';

  @override
  String get scanReportCopied => 'Data imbasan disalin';

  @override
  String get scanReportFailed => 'Imbasan tidak dapat disimpan.';

  @override
  String get scanIssueInnerCenters =>
      'Beberapa pelekat pusat kelihatan salah: setiap warna memerlukan bilangan pusat yang sama.';

  @override
  String get scanIssueEdges =>
      'Semak pelekat tepi yang berkelip: warnanya tidak sepadan.';

  @override
  String solveTitle(int size) {
    return 'Penyelesaian $size×$size';
  }

  @override
  String get resetView => 'Set semula paparan';

  @override
  String get holdTitle => 'Pegang kiub anda seperti ini';

  @override
  String get holdFlipBack =>
      'Anda mengimbas muka bawah terakhir. Condongkan bahagian atas ke arah anda sekali, supaya muka pertama yang diimbas menghadap anda semula.';

  @override
  String get holdPromptScanned =>
      'Pegang kiub seperti semasa anda mengimbas muka pertama: muka itu menghadap anda, muka yang sama di atas.';

  @override
  String get holdReady => 'Sedia, mari selesaikan';

  @override
  String get timerNewScramble => 'Kacauan baharu';

  @override
  String get introDetailsToggle => 'Cara ia berfungsi';

  @override
  String get glossaryDaisy =>
      'Daisi = pusat kuning dengan empat tepi putih di sekelilingnya, seperti bunga.';

  @override
  String get glossaryPetal =>
      'Kelopak = salah satu tepi putih itu, dengan pelekat putihnya menghadap atas.';

  @override
  String get glossarySune =>
      'Sune = nama algoritma pendek 7 gerakan yang memiuh bucu atas sehingga bahagian atas kuning semuanya.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = algoritma yang menukar tempat kepingan atas; hurufnya membayangkan bentuk pertukaran.';

  @override
  String get glossaryHeadlights =>
      'Lampu depan = dua pelekat sama warna yang sebaris pada satu sisi lapisan atas, seperti dua lampu kereta.';

  @override
  String get glossaryParity =>
      'Pariti = kes yang tidak pernah ada pada 3×3, seperti satu tepi terbalik. Ia bukan kesilapan anda: satu algoritma khas membetulkannya.';

  @override
  String get glossaryOllPll =>
      'OLL = jadikan muka atas kuning semuanya. PLL = kemudian gerakkan kepingan atas ke tempatnya.';

  @override
  String get glossaryF2l =>
      'F2L = Dua Lapisan Pertama: setiap bucu putih masuk bersama tepi tengahnya.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Gerakan $current / $total';
  }

  @override
  String get patternSuperflipSub => 'Setiap tepi terbalik';

  @override
  String get settingsDailyReminder => 'Peringatan harian';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Peringatan pada $time apabila cabaran hari ini masih belum selesai';
  }

  @override
  String reminderEnabled(String time) {
    return 'Peringatan ditetapkan pada $time setiap hari';
  }

  @override
  String get reminderPermissionDenied =>
      'Pemberitahuan disekat. Benarkannya untuk CubeMentor dalam tetapan telefon anda untuk menerima peringatan.';

  @override
  String get reminderChannelName => 'Peringatan cabaran harian';

  @override
  String get reminderNotificationTitle => 'Cabaran harian anda sedang menunggu';

  @override
  String get reminderNotificationBody =>
      'Kacauan baharu sudah sedia. Beberapa minit sahaja untuk mengekalkan rentetan anda!';

  @override
  String dailyReminderOffer(String time) {
    return 'Mahu peringatan pada $time untuk cabaran esok?';
  }

  @override
  String get dailyReminderOfferAction => 'Ingatkan saya';

  @override
  String get privacyRemindersTitle => 'Peringatan';

  @override
  String get privacyRemindersBody =>
      'Peringatan harian dimatikan melainkan anda menghidupkannya. Ia dijadualkan pada peranti anda oleh sistem; tiada apa-apa dihantar kepada kami atau sesiapa. Anda boleh mematikannya dalam Tetapan pada bila-bila masa.';

  @override
  String get privacyDiagnosticsTitle => 'Laporan ranap';

  @override
  String get privacyDiagnosticsBody =>
      'Apl ini tidak mempunyai perkhidmatan pelaporan ranap sendiri. Jika anda membenarkan telefon berkongsi penggunaan dan diagnostik dengan Google, Google Play mungkin menerima laporan ranap dan prestasi di bawah dasarnya sendiri; kami hanya melihatnya sebagai statistik agregat.';

  @override
  String get patternPlaySteps => 'Main langkah demi langkah';

  @override
  String get patternPreviewHint =>
      'Seret untuk memusing corak dan melihat setiap sisi';

  @override
  String get scanPaintHint =>
      'Pilih warna di bawah, kemudian ketik pelekat untuk mewarnakannya · Tekan lama satu muka untuk menyuntingnya dari dekat';

  @override
  String get scanFaceEditorHint =>
      'Ketik pelekat untuk mewarnakannya · Jalur di sekelilingnya menunjukkan muka jiran';

  @override
  String get scanFriendlyRetry =>
      'Tidak menjadi? Jangan risau, cuba imbas sekali lagi';

  @override
  String get scanScanAgain => 'Imbas sekali lagi';

  @override
  String get solveSomethingWrong => 'Ada yang tidak kena?';

  @override
  String get solveRescanBody =>
      'Sudah mula tetapi ada yang tersilap? Imbas semula sekarang dan anda akan mendapat penyelesaian yang lebih pendek!';

  @override
  String get solveRescanNow => 'Imbas semula sekarang';

  @override
  String get solveKeepGoing => 'Teruskan';

  @override
  String solvedInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Selesai dalam $count gerakan!',
    );
    return '$_temp0';
  }

  @override
  String patternDoneInMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Corak siap dalam $count gerakan!',
    );
    return '$_temp0';
  }

  @override
  String get patternDoneBody =>
      'Cantik! Pusing kiub anda dan kagumi dari setiap sisi.';

  @override
  String get solvedCelebrationBody => 'Syabas! Setiap muka kembali satu warna.';

  @override
  String get celebrationContinue => 'Hebat!';

  @override
  String get homePlay3d => 'Main dalam 3D';

  @override
  String get infoMore => 'Beritahu saya lagi';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membuka $count lagi pelajaran & corak percuma…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Atas: $top · Depan: $front';
  }

  @override
  String get chunkTopTurn => 'Pusing atas';

  @override
  String get chunkCubeTurn => 'Pusing seluruh kiub';

  @override
  String get chunkRightTrigger => 'Cangkuk Kanan';

  @override
  String get chunkLeftTrigger => 'Cangkuk Kiri';

  @override
  String get chunkDownTrigger => 'Pemiuh Bucu';

  @override
  String get chunkTuckIn => 'Selit Masuk';

  @override
  String get chunkHalfTurn => 'Pusingan berganda';

  @override
  String get chunkYellowCross => 'Pembuat Salib';

  @override
  String get chunkSune => 'Pusingan Ikan';

  @override
  String get chunkEdgeSwap => 'Penukar Tepi';

  @override
  String get chunkCornerCycle => 'Karusel Bucu';

  @override
  String get chunkEdgeRight => 'Luncur Kanan';

  @override
  String get chunkEdgeLeft => 'Luncur Kiri';

  @override
  String get chunkTPerm => 'Pertukaran T';

  @override
  String get chunkUPerm => 'Karusel Tepi';

  @override
  String get chunkYPerm => 'Lompat Pepenjuru';

  @override
  String get chunkCenterCycle => 'Kocok Pusat';

  @override
  String get chunkCenterBar => 'Luncur Bar';

  @override
  String get chunkEdgePair => 'Zip Tepi';

  @override
  String get chunkEdgeLast => 'Zip Terakhir';

  @override
  String get chunkParity => 'Baiki Tepi Terbalik';

  @override
  String get chunkPllParity => 'Baiki Tepi Tertukar';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index daripada $count';
  }

  @override
  String get capCubeTurn =>
      'Pusing seluruh kiub mengikut anak panah: lapisannya kekal seperti sedia ada.';

  @override
  String get capTopTurn =>
      'Pusing lapisan atas sahaja untuk menyediakan gerakan seterusnya.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Pusing bahagian atas sahaja sehingga tepi $piece berada tepat di atas pusat $center.';
  }

  @override
  String capCrossDrop(String center) {
    return 'Pusing sisi $center dua kali: tepi itu turun ke sebelah pusat putih.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Tempat yang salah! Pusing sisi itu dua kali untuk mengangkat tepi $piece ke atas.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Angkat tepi $piece ke atas: sisi naik, atas berpusing, sisi turun kembali.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'Tepi $piece terbalik. Pusing depan sekali untuk mengeluarkannya.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Pusing bahagian atas sahaja sehingga tepi $piece berada di atas kanan, pelekat putihnya menghadap kanan.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Pusing sisi kanan ke bawah: tepi bergerak ke sebelah pusat $center.';
  }

  @override
  String get capCrossSideIn =>
      'Pusing depan sekali: tepi masuk ke tempatnya, putih menghadap bawah.';

  @override
  String get capCrossSideRestore =>
      'Pusing sisi kanan naik semula, supaya kepingan yang sudah diletakkan kembali pulang.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Pusing bahagian atas sahaja sehingga bucu $piece berada di atas slotnya, antara $a dan $b.';
  }

  @override
  String get capCornerTuck =>
      'Selitkan masuk: sisi kanan naik, atas ke tepi, sisi kanan turun. Putih akan berada di bawah.';

  @override
  String get capCornerRepeat =>
      'Picu yang sama sekali lagi: setiap satu memusing bucu sedikit. Kekalkan slot di depan kanan.';

  @override
  String capCornerPop(String piece) {
    return 'Bucu $piece tersangkut dalam slotnya. Picu pertama ini mengeluarkannya ke atas.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Picu terakhir: bucu $piece masuk dengan putih menghadap bawah!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Pusing bahagian atas sahaja sehingga warna depan tepi $piece sepadan dengan pusat $center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Bahagian 1: alihkan tepi $piece dan angkat bucu slot itu ke atas.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Bahagian 2: bawa bucu turun kembali, dan tepi masuk ke slot $a–$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'Tepi $piece tersangkut dalam slotnya. Masukkan mana-mana tepi atas untuk menolaknya keluar.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Tepi $piece kini di atas: jajarkan dan masukkan seperti sebelum ini.';
  }

  @override
  String get capYellowAimL =>
      'Pusing bahagian atas sahaja supaya L kuning menghala ke belakang kiri.';

  @override
  String get capYellowAimLine =>
      'Pusing bahagian atas sahaja supaya garis kuning merentang dari kiri ke kanan.';

  @override
  String get capYellowDot =>
      'Titik: hanya pusat kuning. Satu pusingan menjadikannya L.';

  @override
  String get capYellowL => 'Bentuk L: pusingan ini menjadikannya garis.';

  @override
  String get capYellowLine =>
      'Garis: satu pusingan terakhir dan salib kuning siap!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Pusing bahagian atas sahaja sehingga dua tepi sepadan, seperti tepi $piece pada $center. Dua sepadan, ya!';
  }

  @override
  String get capEdgesSwap =>
      'Tepi belakang dan kanan sudah sepadan: pertukaran tepi menukar yang depan dan kiri.';

  @override
  String get capEdgesOpposite =>
      'Hanya tepi bertentangan yang sepadan. Tukar sekali dari sini, kemudian dua jiran akan sepadan.';

  @override
  String capCornersHome(String piece) {
    return 'Bucu $piece sudah pulang. Kekalkannya di depan kanan sementara tiga yang lain berpusing.';
  }

  @override
  String get capCornersNone =>
      'Belum ada bucu kuning yang pulang. Satu kitaran dari sini membawa satu pulang.';

  @override
  String capTwist(String piece) {
    return 'Picu bawah, dua kali: bucu $piece terpiuh satu langkah. Ulang secara berpasangan sehingga kuning di atas.';
  }

  @override
  String get capTwistKeepGoing =>
      'Teruskan! Bahagian bawah nampak bersepah sekarang; ia pulih sendiri bersama bucu terakhir.';

  @override
  String get capTwistDone => 'Kuning di atas: bucu ini siap!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'Tepi $piece sudah di bawah tetapi di tempat yang salah. Angkat ke atas, jajarkan di atas pusat $center dan turunkan.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'Tepi $piece di atas, tetapi putihnya menghadap sisi. Bawa ke atas kanan, kemudian sisi kanan turun, depan, sisi kanan naik: ia masuk ke sebelah pusat $center.';
  }

  @override
  String get stepCrossWrongSlot => 'Tepi di tempat yang salah';

  @override
  String get stepCrossFlipped => 'Tepi terbalik di tempatnya';

  @override
  String get stepCrossTopSide => 'Putih menghadap sisi';

  @override
  String get stepCrossTopSideBody =>
      'Tepi putih di atas yang pelekat putihnya menghadap sisi akan mendarat terbalik jika menggunakan pusingan berganda. Sebaliknya, pegang pusat warna satu lagi di depan dan pusing bahagian atas sehingga tepi berada di atas kanan, putih menghadap kanan. Kemudian pusing sisi kanan ke bawah, pusing depan sekali dan pusing sisi kanan naik semula.';

  @override
  String get stepCornersFacing => 'Putih menghadap anda';

  @override
  String get stepCornersStuck => 'Bucu tersangkut di bawah';

  @override
  String get stepMiddleStuck => 'Tepi tersangkut dalam slotnya';

  @override
  String get stepYellowLine => 'Kes: garis';

  @override
  String get stepYellowL => 'Kes: bentuk L';

  @override
  String get stepYellowDot => 'Kes: titik';

  @override
  String get stepEdgesAdjacent => 'Dua jiran sepadan';

  @override
  String get stepEdgesOpposite => 'Tepi bertentangan sepadan';

  @override
  String get stepCornersTwice => 'Kitar dua kali';

  @override
  String get stepCornersNoneHome => 'Belum ada bucu yang pulang';

  @override
  String get stepTwistMore => 'Bucu yang perlu empat';

  @override
  String get stepTwoSuneTwice => 'Satu bucu di atas, cermin';

  @override
  String get lessonChallengeTitle => 'Cabaran kiub sebenar';

  @override
  String lessonChallenge(String stage) {
    return 'Kacau kiub anda sendiri dan selesaikan sehingga “$stage” 5 kali sebelum pelajaran seterusnya!';
  }

  @override
  String get lessonChallengeIntro =>
      'Ambil kiub anda dan cuba setiap gerakan daripada pelajaran ini 5 kali, sehingga tangan anda menghafalnya.';

  @override
  String get lessonChallengeScan => 'Imbas kiub sebenar saya';

  @override
  String get lessonChallengeOnScreen => 'Kiub dikacau pada skrin';

  @override
  String get lessonShowWord => 'Tunjukkan perkataan baharu';

  @override
  String get introAlgorithmsHeading => 'Algoritma dalam pelajaran ini';

  @override
  String get lessonReplay => 'Main semula pelajaran';

  @override
  String get cubeSecretsTitle => 'Rahsia Kiub';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ditemui',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Setiap video yang anda tonton hingga tamat dalam CubeMentor mendedahkan satu rahsia kiub baharu. Berapa banyak yang akan anda temui?';

  @override
  String get cubeSecretsCompare =>
      'Bandingkan dengan rakan-rakan anda — mungkin mereka sudah menemui lebih banyak rahsia, dan anda boleh mengintai rahsia mereka!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Rahsia #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Rahsia seterusnya: #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'Satu rahsia baharu bersembunyi di sini, menunggu untuk didedahkan.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Tonton video untuk mendedahkan Rahsia #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Rahsia Dibuka! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Hebat! Dengan menonton, anda baru sahaja membuka satu rahsia kiub baharu!';

  @override
  String get cubeSecretsAwesome => 'Hebat!';

  @override
  String get cubeSecretsNoVideo =>
      'Tiada video tersedia sekarang. Cuba lagi sebentar nanti!';

  @override
  String get cubeSecretsAllFound =>
      'Anda sudah menemui semua rahsia buat masa ini. Teruskan memusing kiub!';

  @override
  String get cubeSecret1 =>
      'Kiub 3×3 boleh dikacau dengan 43,252,003,274,489,856,000 cara berbeza. Kalau anda melihat satu kacauan setiap saat, anda perlukan kira-kira 1.4 trilion tahun: lebih kurang 100 kali usia alam semesta!';

  @override
  String get cubeSecret2 =>
      'Setiap kiub 3×3 yang dikacau boleh diselesaikan dalam 20 gerakan atau kurang. Untuk membuktikannya pada tahun 2010, komputer sumbangan Google bekerja selama kira-kira 35 tahun masa pengiraan!';

  @override
  String get cubeSecret3 =>
      'Pada tahun 2024, robot buatan jurutera Mitsubishi Electric menyelesaikan kiub dalam 0.305 saat: lebih kurang sekelip mata!';

  @override
  String get cubeSecret4 =>
      'Ernő Rubik, pencipta kiub ini, memerlukan lebih sebulan untuk menyelesaikan teka-tekinya sendiri buat kali pertama.';

  @override
  String get cubeSecret5 =>
      'Ulang mana-mana urutan gerakan berkali-kali dan kiub pasti kembali selesai. Urutan yang paling panjang hanya perlu 1,260 ulangan!';

  @override
  String get cubeSecret6 =>
      'Pemain kiub mata tertutup terhebat menghafal lebih 60 kiub yang dikacau, menutup mata, lalu menyelesaikan semuanya dalam masa kurang sejam.';

  @override
  String get cubeSecret7 =>
      'Leraikan kiub dan pasang semula kepingannya secara rawak: hanya 1 daripada 12 kali kiub itu masih boleh diselesaikan.';

  @override
  String get cubeSecret8 =>
      'Hanya kira-kira 490 juta kedudukan benar-benar memerlukan 20 gerakan penuh. Daripada 43 kuintilion, itu lebih kurang 1 dalam 90 bilion!';

  @override
  String get cubeSecret9 =>
      'Pada tahun 2019, tangan robot yang dilatih oleh OpenAI belajar menyelesaikan kiub dengan sebelah tangan, walaupun memakai sarung tangan getah atau dicucuk zirafah mainan!';

  @override
  String get cubeSecret10 =>
      'Pada tahun 1981, Patrick Bossert yang berumur 12 tahun menulis buku cara menyelesaikan kiub, dan buku itu terjual lebih sejuta naskhah!';

  @override
  String get cubeSecret11 =>
      'Buat R U R\' U\' enam kali berturut-turut dan kiub anda kembali tepat seperti asal. Cuba sekarang!';

  @override
  String get cubeSecret12 =>
      'Pada tahun 2019, AI bernama DeepCubeA mengajar dirinya sendiri menyelesaikan kiub tanpa sebarang petua manusia, dan ia sering menemui penyelesaian terpendek.';

  @override
  String get cubeSecret13 =>
      'Pada tahun 2023, Max Park menyelesaikan 3×3 dalam 3.13 saat di pertandingan rasmi. Pemain terbaik kini hanya perlu kira-kira 3 saat!';

  @override
  String get cubeSecret14 =>
      'Dalam corak “superflip”, setiap tepi terbalik sedangkan yang lain nampak siap. Pada tahun 1995, ia menjadi kedudukan pertama yang terbukti memerlukan 20 gerakan penuh.';

  @override
  String get cubeSecret15 =>
      'Pada tahun 2015, Lucas Etter yang berumur 14 tahun menjadi orang pertama menyelesaikan kiub bawah 5 saat dalam pertandingan: 4.90!';

  @override
  String get cubeSecret16 =>
      'Masterpiece Cube, yang dibuat pada tahun 1995 dengan emas tulen dan batu permata seberat 185 karat, bernilai 1.5 juta dolar.';

  @override
  String get cubeSecret17 =>
      'Pada tahun 1981, ahli matematik hanya dapat membuktikan bahawa setiap kiub boleh diselesaikan dalam 52 gerakan. Hampir 30 tahun lagi diperlukan untuk menurunkannya kepada 20.';

  @override
  String get cubeSecret18 =>
      'Pada tahun 2014, CubeStormer 3, robot daripada bongkah LEGO dan telefon pintar, menyelesaikan kiub dalam 3.253 saat.';

  @override
  String get cubeSecret19 =>
      'Pada tahun 2017, pembuat teka-teki Perancis Grégoire Pfennig membina kiub 33×33×33 yang benar-benar berfungsi dengan lebih 6,000 kepingan!';

  @override
  String get cubeSecret20 =>
      'Ernő Rubik membina kiub pertama daripada kayu pada tahun 1974 untuk membantu pelajar reka bentuknya memahami cara objek bergerak dalam 3D.';

  @override
  String get cubeSecret21 =>
      'Kejohanan Dunia pertama, di Budapest pada tahun 1982, dimenangi dengan masa 22.95 saat. Hari ini ribuan kanak-kanak lebih pantas daripada itu.';

  @override
  String get cubeSecret22 =>
      'Ada pemain yang menyelesaikan kiub di dalam air dengan sekali nafas, dan Guinness World Records merekodkan siapa yang paling banyak.';

  @override
  String get cubeSecret23 =>
      'Pemain kiub China, Que Jianyu, mencipta Guinness World Record dengan menyelesaikan tiga kiub sambil menjugelnya!';

  @override
  String get cubeSecret24 =>
      'Tony Fisher membina 3×3 gergasi dengan setiap sisi lebih 1.5 meter, dan ia benar-benar boleh dipusing!';

  @override
  String get cubeSecret25 =>
      'Menyelesaikan kiub dengan kaki pernah menjadi acara rasmi hingga tahun 2019, dan “pemain kaki” terbaik siap dalam masa kurang 20 saat!';

  @override
  String get cubeSecret26 =>
      'Kalau seseorang memulas satu bucu sahaja di tempatnya, kiub itu tidak akan dapat diselesaikan, tidak kira berapa banyak gerakan anda cuba.';

  @override
  String get cubeSecret27 =>
      'Pada 3×3, anda tidak boleh menukar dua kepingan sahaja tanpa mengusik yang lain: pertukaran sentiasa berlaku berpasangan.';

  @override
  String get cubeSecret28 =>
      'Dalam filem “The Pursuit of Happyness” (2006), watak Will Smith memikat hati bakal majikannya dengan menyelesaikan kiub di dalam teksi.';

  @override
  String get cubeSecret29 =>
      'Dalam filem Pixar WALL-E (2008), robot kecil itu menunjukkan kiub kepada EVE, dan EVE menyelesaikannya sekelip mata.';

  @override
  String get cubeSecret30 =>
      'Pada tahun 2014, Google meraikan ulang tahun ke-40 kiub dengan Doodle yang benar-benar boleh dipusing dan dimainkan.';

  @override
  String get cubeSecret31 =>
      'Jessica Fridrich, yang memasyhurkan kaedah pantas paling popular, ialah profesor universiti yang mengkaji mesej tersembunyi dalam imej digital.';

  @override
  String get cubeSecret32 =>
      'Pada tahun 1976, Terutoshi Ishige mempatenkan kiub yang hampir serupa di Jepun, hasil ciptaannya sendiri.';

  @override
  String get cubeSecret33 =>
      'Pada tahun 1972, sebelum 3×3 wujud, Larry Nichols mempatenkan teka-teki 2×2 yang kepingannya dicantum dengan magnet.';

  @override
  String get cubeSecret34 =>
      'Dalam acara Fewest Moves, peserta diberi sejam, pen dan kertas untuk mencari penyelesaian terpendek. Rekodnya cuma 16 gerakan!';

  @override
  String get cubeSecret35 =>
      'Kebanyakan kiub yang dikacau secara rawak mempunyai penyelesaian terpendek tepat 18 gerakan.';

  @override
  String get cubeSecret36 =>
      'Kalau dikira suku pusingan sahaja, jadi separuh pusingan dikira dua gerakan, setiap kiub boleh diselesaikan dalam 26 gerakan. Ini dibuktikan pada tahun 2014.';

  @override
  String get cubeSecret37 =>
      'Kiub 4×4 mempunyai kira-kira 7.4 × 10^45 kedudukan: nombor dengan 46 digit!';

  @override
  String get cubeSecret38 =>
      '7×7, kiub terbesar dalam pertandingan rasmi, mempunyai begitu banyak kedudukan sehingga nombornya ada 161 digit.';

  @override
  String get cubeSecret39 =>
      'Pada tahun 2013, Mats Valk menjadi orang pertama memecahkan 6 saat dalam pertandingan, dengan 5.55.';

  @override
  String get cubeSecret40 =>
      'Pada tahun 2018, Yusheng Du menyelesaikan kiub dalam 3.47 saat, dan rekod dunia itu bertahan hampir lima tahun.';

  @override
  String get cubeSecret41 =>
      'Rekod dunia 2×2 kini kurang daripada setengah saat. Sekelip mata, anda sudah terlepas!';

  @override
  String get cubeSecret42 =>
      'Pemain mata tertutup terbaik menghafal dan menyelesaikan 3×3 dalam masa kurang 15 saat, termasuk masa menghafal!';

  @override
  String get cubeSecret43 =>
      'Pemain mata tertutup menukar kepingan menjadi huruf, dan huruf menjadi perkataan serta cerita lucu, supaya mereka ingat seluruh kacauan.';

  @override
  String get cubeSecret44 =>
      'Pada tahun 2016, robot Sub1 Reloaded menjadi mesin pertama menyelesaikan kiub dalam masa kurang sesaat: 0.637!';

  @override
  String get cubeSecret45 =>
      'Pada tahun 2018, dua pelajar MIT membina robot yang menyelesaikan kiub dalam 0.38 saat.';

  @override
  String get cubeSecret46 =>
      'Oskar van Deventer mereka kiub 17×17×17 yang berfungsi pada tahun 2011, dicetak keping demi keping dengan pencetak 3D.';

  @override
  String get cubeSecret47 =>
      'Apabila arah gambar pada kepingan pusat turut dikira, 3×3 mempunyai 2,048 kali lebih banyak kedudukan daripada kiub biasa.';

  @override
  String get cubeSecret48 =>
      'Megaminx mempunyai 12 muka dan kira-kira 10^68 kedudukan: nombor dengan 69 digit.';

  @override
  String get cubeSecret49 =>
      'Kiub 2×2 mempunyai 3,674,160 kedudukan, dan setiap satunya boleh diselesaikan dalam 11 gerakan atau kurang.';

  @override
  String get cubeSecret50 =>
      'Ahli matematik menggunakan kiub untuk mengajar “teori kumpulan”, cabang matematik tentang gerakan yang boleh digabungkan dan dibatalkan.';

  @override
  String get cubeSecret51 =>
      'Dari kiub yang selesai, ada 18 gerakan tunggal berbeza, dan selepas dua gerakan sahaja sudah ada 243 kedudukan berbeza.';

  @override
  String get cubeSecret52 =>
      'Membalikkan satu tepi di tempatnya juga membuat 3×3 mustahil diselesaikan sehingga anda membalikkannya semula.';

  @override
  String get cubeSecret53 =>
      '4×4 tiada pusat tetap. Sebab itulah kiub besar ada “pariti”: kes pelik yang tidak mungkin berlaku pada 3×3.';

  @override
  String get cubeSecret54 =>
      'Pada 3×3, kepingan pusat tidak pernah bertukar tempat. Sebab itulah putih sentiasa bertentangan dengan kuning pada kiub standard.';

  @override
  String get cubeSecret55 =>
      'Dokumentari Netflix “The Speed Cubers” (2020) mengisahkan persahabatan antara juara Feliks Zemdegs dan Max Park.';

  @override
  String get cubeSecret56 =>
      'Pemain kiub Australia Feliks Zemdegs memecahkan rekod dunia 3×3 berulang kali sepanjang dekad 2010-an.';

  @override
  String get cubeSecret57 =>
      'Kiub ini mula dijual di Hungary pada tahun 1977 dengan nama “Kiub Ajaib”.';

  @override
  String get cubeSecret58 =>
      'Kiub ini mula dijual di seluruh dunia pada tahun 1980, dan ratusan juta telah terjual sejak itu: antara mainan paling laris dalam sejarah.';

  @override
  String get cubeSecret59 =>
      'Pada tahun 1983, kiub ini malah membintangi kartun pagi Sabtunya sendiri, sebagai kiub ajaib yang mempunyai wajah.';

  @override
  String get cubeSecret60 =>
      'Kiub ini termasuk dalam koleksi reka bentuk Museum of Modern Art di New York.';

  @override
  String get cubeSecret61 =>
      'World Cube Association, yang mengendalikan pertandingan rasmi, ditubuhkan pada tahun 2004. Ratusan ribu orang telah bertanding sejak itu.';

  @override
  String get cubeSecret62 =>
      'Pertandingan kiub rasmi diadakan di lebih 100 buah negara.';

  @override
  String get cubeSecret63 =>
      'Pemain kiub terpantas membuat lebih 10 pusingan setiap saat ketika menyelesaikan kiub.';

  @override
  String get cubeSecret64 =>
      'Pemain terbaik boleh menyelesaikan 3×3 dengan sebelah tangan dalam masa kurang 7 saat.';

  @override
  String get cubeSecret65 =>
      'Kaedah pantas yang popular dinamakan sempena penciptanya: Roux daripada Gilles Roux, dan ZZ daripada Zbigniew Zborowski.';

  @override
  String get cubeSecret66 =>
      'Kaedah pantas CFOP mempunyai 78 algoritma hanya untuk lapisan terakhir: 57 untuk OLL dan 21 untuk PLL.';

  @override
  String get cubeSecret67 =>
      'Kaedah pemula memerlukan sekitar 100 gerakan. Pemain pantas yang menggunakan CFOP hanya perlu purata 55 hingga 60.';

  @override
  String get cubeSecret68 =>
      'Jessica Fridrich berkongsi kaedah pantasnya di internet pada tahun 1997, dan ia masih yang paling popular hingga hari ini.';

  @override
  String get cubeSecret69 =>
      'Algoritma Dua Fasa Herbert Kociemba dari tahun 1992 mencari penyelesaian sekitar 20 gerakan bagi mana-mana kiub dalam sekelip mata.';

  @override
  String get cubeSecret70 =>
      'Huruf yang digunakan untuk gerakan, seperti R, U dan F, berasal daripada ahli matematik David Singmaster sekitar tahun 1980.';

  @override
  String get cubeSecret71 =>
      'Corak papan dam hanya memerlukan tiga gerakan: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Pemain kiub memberi nama lucu kepada algoritma kegemaran mereka, seperti Sune, Niklas dan T-perm.';

  @override
  String get cubeSecret73 =>
      'Dalam pertandingan, anda ada 15 saat untuk meneliti kiub sebelum masa bermula, tetapi anda tidak boleh memusingkannya.';

  @override
  String get cubeSecret74 =>
      'Pemasa pertandingan bermula apabila anda mengangkat tangan dari padnya dan berhenti apabila kedua-dua tangan diletakkan semula.';

  @override
  String get cubeSecret75 =>
      'Dalam “purata 5”, masa terbaik dan terburuk dibuang, dan tiga yang di tengah dipuratakan.';

  @override
  String get cubeSecret76 =>
      'Kebanyakan kiub pantas mempunyai magnet di dalamnya sejak sekitar tahun 2016. Magnet membantu lapisan berhenti kemas di tempatnya.';

  @override
  String get cubeSecret77 =>
      'Di bawah setiap penutup pusat kiub pantas tersembunyi skru dan spring, jadi anda boleh mengetatkan atau melonggarkannya.';

  @override
  String get cubeSecret78 =>
      'Pemain pantas menyapu pelincir silikon khas pada kiub supaya ia berpusing lebih laju dan licin.';

  @override
  String get cubeSecret79 =>
      'Kiub pintar dengan Bluetooth menghantar setiap pusingan anda ke aplikasi di telefon.';

  @override
  String get cubeSecret80 =>
      'Pemain pantas hampir tidak memusingkan seluruh kiub. Mereka menjentik lapisan dengan “helah jari” yang laju.';

  @override
  String get cubeSecret81 =>
      'Square-1 berubah bentuk apabila dipusing, jadi untuk menyelesaikannya anda perlu mengembalikannya menjadi kiub dahulu.';

  @override
  String get cubeSecret82 =>
      'Teka-teki Clock ialah acara rasmi tanpa sebarang sisi yang berpusing: anda memutar dail dan menekan pin.';

  @override
  String get cubeSecret83 =>
      'Pyraminx ialah teka-teki berbentuk piramid dengan 933,120 kedudukan, tidak termasuk hujungnya yang mudah.';

  @override
  String get cubeSecret84 =>
      'Mirror Blocks ialah 3×3 yang semua sisinya sama warna. Anda menyelesaikannya berdasarkan bentuk dan saiz kepingan.';

  @override
  String get cubeSecret85 =>
      'Void Cube ialah 3×3 tanpa pusat langsung: anda boleh melihat terus menembusi lubang di setiap muka.';

  @override
  String get cubeSecret86 =>
      'Pada Gear Cube, memusing satu muka turut memutarkan gear kecil di sekeliling teka-teki.';

  @override
  String get cubeSecret87 =>
      'Floppy Cube ialah 3×3 yang dileperkan menjadi satu lapisan, jadi ia sesuai sebagai teka-teki pusing pertama.';

  @override
  String get cubeSecret88 =>
      'Di Jepun, banyak kiub menggunakan skema warna lain: putih bertentangan dengan biru, bukan kuning.';

  @override
  String get cubeSecret89 =>
      'Artis membina potret gergasi daripada ratusan kiub, memusing setiap satunya supaya mukanya menjadi beberapa piksel gambar.';

  @override
  String get cubeSecret90 => 'Banyak rekod dunia kiub dicipta oleh remaja.';

  @override
  String get cubeSecret91 =>
      '2×2 tiada kepingan pusat langsung, jadi mana-mana bucu boleh dianggap sebagai bucu yang kekal di tempatnya.';

  @override
  String get cubeSecret92 =>
      '3×3 mempunyai 26 kepingan yang kelihatan: 8 bucu, 12 tepi dan 6 pusat.';

  @override
  String get cubeSecret93 =>
      'Bucu ada 3 pelekat, tepi ada 2 dan pusat hanya ada 1: semuanya 54 pelekat pada 3×3.';

  @override
  String get cubeSecret94 =>
      'Kiub asal di Hungary dipanggil “Bűvös kocka”, yang bermaksud “Kiub Ajaib” dalam bahasa Hungary.';

  @override
  String get cubeSecret95 =>
      'Pada tahun 2020, Ernő Rubik menulis buku berjudul “Cubed” tentang kisah ciptaannya.';

  @override
  String get cubeSecret96 =>
      'Pyraminx, Megaminx, Square-1 dan Clock semuanya teka-teki pertandingan rasmi, bersama kiub dari 2×2 hingga 7×7.';

  @override
  String get cubeSecret97 =>
      'Dalam pertandingan rasmi, setiap kacauan dijana oleh komputer, jadi tiada siapa dapat berlatih dengan kiub yang sama lebih awal.';

  @override
  String get cubeSecret98 =>
      '3×3 mempunyai 6 warna, dan setiap warna ada sisi bertentangan yang tidak pernah berubah.';

  @override
  String get cubeSecret99 =>
      'Pemain kiub memanggil masa terbaik mereka “PB”, singkatan bagi personal best (rekod peribadi).';

  @override
  String get cubeSecret100 =>
      'Anda boleh menyelesaikan kiub dari mana-mana sisi: warna kepingan pusat sentiasa menunjukkan tempat setiap kepingan.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count daripada $total';
  }

  @override
  String get coachMessyBottom =>
      'Bahagian bawah nampak bersepah — teruskan, ia pulih sendiri!';

  @override
  String get coachYellowDone => 'Muka kuning siap!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Penyelesaian sebenar $number daripada $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Tandakan satu bintang selepas setiap penyelesaian sebenar: $count/$total';
  }

  @override
  String get challengeAllDone => 'Kelima-limanya siap! Anda kini cuber sejati!';

  @override
  String get holdFlipYellowTitle => 'Terbalikkan kuning ke atas';

  @override
  String get holdFlipYellowBody =>
      'Pusing seluruh kiub supaya pusat kuning di atas dan putih di bawah. Kekalkan begini sepanjang penyelesaian, sama seperti di Akademi.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Rahsia yang ditemui';

  @override
  String get stepTwoFlip => 'Terbalikkan';

  @override
  String get stepTwoFlipBody =>
      'Sisi putih anda sudah siap! Terbalikkan kiub: putih di bawah, kuning di atas. Sekarang kira bucu yang kuningnya menghadap atas: tiada, satu atau dua. Seterusnya satu gerakan seronok yang menjadikan semuanya kuning.';

  @override
  String get stepCornersRight => 'Putih menghadap kanan';

  @override
  String get stepMiddleWrongSlot => 'Tepi dalam slot yang salah';

  @override
  String get stepMiddleWrongSlotBody =>
      'Tepi tanpa kuning boleh berada dalam slot tepi lain. Hantar mana-mana tepi atas ke slot itu untuk menolaknya ke atas, kemudian jajarkan dan masukkan ke tempatnya yang sebenar.';

  @override
  String get stepTwistThree => 'Tiga bucu terpiuh';

  @override
  String get stepTwistAll => 'Keempat-empatnya terpiuh';

  @override
  String get stepF2lWhiteUp => 'Putih menghadap atas';

  @override
  String get stepF2lWhiteUpBody =>
      'Bucu dengan putih menghadap atas belum boleh masuk. Angkat slot, pusing bahagian atas dua kali dan letakkan slot kembali: kini putih menghadap sisi dan bucu serta tepi menjadi pasangan. Kemudian masukkan pasangan itu.';

  @override
  String get stepF2lSplit => 'Bucu dan tepi terpisah';

  @override
  String get stepF2lSplitBody =>
      'Jika bucu dan tepinya terpisah di atas, cantumkan dahulu sebelum masuk. Gunakan slot kosong: angkat, pusing bahagian atas untuk merapatkan dua kepingan itu dan letakkan kembali. Apabila kedua-duanya bersebelahan sebagai pasangan, masukkan.';

  @override
  String get stepF2lStuck => 'Kepingan tersangkut dalam slot';

  @override
  String get stepF2lStuckBody =>
      'Bucu atau tepi yang tersangkut dalam slot, atau berpasangan dengan kepingan yang salah, perlu keluar dahulu. Angkat ke atas dengan gerakan sisipan pendek, kemudian pasangkan dan masukkan seperti pasangan lain.';

  @override
  String get stepOllNoneUp => 'Tiada bucu kuning di atas';

  @override
  String get stepOllNoneUpBody =>
      'Tiada bucu menunjukkan kuning di atas? Pusing bahagian atas sehingga bucu depan kiri kuningnya menghadap kiri, kemudian buat Sune. Kira lagi dan pegang untuk Sune seterusnya: satu bucu kuning di atas diletakkan di depan kiri.';

  @override
  String get stepOllTwoUp => 'Dua bucu kuning di atas';

  @override
  String get stepOllTwoUpBody =>
      'Dua bucu menunjukkan kuning di atas? Pusing bahagian atas sehingga bucu depan kiri kuningnya menghadap anda, kemudian buat Sune. Kira lagi dan ulang; paling banyak tiga Sune.';

  @override
  String get stepPllDiagonal => 'Tiada lampu depan';

  @override
  String get stepPllDiagonalBody =>
      'Tiada lampu depan pada mana-mana sisi bermaksud dua bucu pepenjuru perlu ditukar: buat Y-perm dari mana-mana sisi. Kemudian semak tepi: jika belum siap, selesaikan dengan U-perm.';

  @override
  String get stepPllUTwice => 'Tepi ke arah yang salah';

  @override
  String get stepPllNoEdge => 'Tiada tepi yang sepadan';

  @override
  String get stepBigCenterBar => 'Bina satu pusat';

  @override
  String get stepBigCenterBarBody =>
      'Cantumkan dua kepingan pusat yang sepadan menjadi bar, sorong ke mukanya dengan lapisan dalam, pusing atas dan sorong kembali. Bina satu pusat, kemudian yang bertentangan, kemudian empat di sekeliling.';

  @override
  String get stepLastTwoCenters => 'Dua pusat terakhir';

  @override
  String get stepLastTwoCentersBody =>
      'Apabila tinggal dua pusat sahaja, tukar bar penuh antara keduanya: sorong satu bar ke atas dengan lapisan dalam, pusing atas separuh pusingan dan sorong kembali. Empat pusat yang lain kekal siap.';

  @override
  String get stepEdgeFlipped => 'Sayap terbalik';

  @override
  String get stepEdgeFlippedBody =>
      'Kadangkala sayap yang sepadan berada terbalik, jadi warnanya menghadap arah yang salah dan kedua-duanya tidak boleh bercantum. Balikkan tepi itu di tempatnya dahulu dengan Pembalik Sayap, kemudian pasangkan seperti biasa: buka lapisan, tukar masuk, tutup lapisan.';

  @override
  String get stepParityCorners => 'Dua bucu tertukar';

  @override
  String get stepParityCornersBody =>
      'Hanya dua bucu atas kelihatan tertukar dan tiada yang lain? Itu juga pariti PLL. Pegang di depan, lakukan pembetulan tepi tertukar, pusing bahagian atas supaya ia berpindah ke kanan, kemudian siapkan dengan T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'Tepi $piece berada dalam slot tengah yang salah. Hantar mana-mana tepi atas ke slot itu untuk menolaknya keluar, kemudian jajarkan dan masukkan antara $a dan $b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Tiada bucu kuning menghadap atas. Pusing bahagian atas supaya bucu depan kiri menunjukkan kuningnya di kiri, $front menghadap anda, dan gunakan Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Dua bucu kuning menghadap atas. Pusing bahagian atas supaya bucu depan kiri menunjukkan kuningnya ke arah anda, $front menghadap anda, dan gunakan Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Tiga tepi itu berpusing ke arah yang salah. Kekalkan sisi yang siap di belakang dan gunakan U-perm sekali lagi.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'Sayap $piece terbalik dan belum boleh berpasangan. Balikkan tepi di tempatnya dengan Pembalik Sayap, kemudian pasangkan: buka lapisan, tukar masuk, tutup lapisan.';
  }

  @override
  String get cueParityCorners =>
      'Pariti PLL yang menyamar: hanya dua bucu kelihatan tertukar. Kekalkan di depan, gunakan pembetulan tepi tertukar, kemudian siapkan dengan satu pusingan atas dan T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'Tepi $piece berada dalam slot yang salah. Masukkan mana-mana tepi atas untuk menolaknya keluar.';
  }

  @override
  String get chunkEdgeFlip => 'Pembalik Sayap';

  @override
  String get holdPillHint =>
      'Ketik untuk memusing kiub 3D kembali ke paparan ini';

  @override
  String get algorithmPractice => 'Latih algoritma';

  @override
  String get algorithmPracticeAgain => 'Latih sekali lagi';

  @override
  String lessonExampleDone(int index) {
    return 'Contoh $index siap — syabas!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Latihan $index siap — anda memang cekap!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Mengangkat bucu depan kanan keluar dan meletakkannya kembali: corak empat gerakan yang menjadi asas kebanyakan algoritma.';

  @override
  String get algoPurposeRightTrigger =>
      'Membawa bucu di atas slot depan kanan turun ke lapisan bawah; ulang sehingga ia selesai.';

  @override
  String get algoPurposeLeftTrigger =>
      'Membawa bucu di atas slot depan kiri turun ke lapisan bawah; ulang sehingga ia selesai.';

  @override
  String get algoPurposeDownTrigger =>
      'Memiuh bucu atas depan kanan di tempatnya; ulang sehingga kuningnya menghadap atas.';

  @override
  String get algoPurposeEdgeRight =>
      'Memasukkan tepi atas depan ke dalam slot kanan lapisan tengah.';

  @override
  String get algoPurposeEdgeLeft =>
      'Memasukkan tepi atas depan ke dalam slot kiri lapisan tengah.';

  @override
  String get algoPurposeYellowCross =>
      'Membalikkan tepi atas untuk menukar titik, L atau garis kuning menjadi salib kuning.';

  @override
  String get algoPurposeSune =>
      'Memiuh tiga bucu atas serentak untuk menyiapkan bahagian atas kuning tanpa merosakkan lapisan di bawah.';

  @override
  String get algoPurposeEdgeSwap =>
      'Menukar tepi atas depan dan kiri sementara salib kuning yang lain kekal di tempatnya.';

  @override
  String get algoPurposeCornerCycle =>
      'Menggerakkan tiga bucu atas dalam bulatan sementara bucu depan kanan kekal di tempatnya.';

  @override
  String get algoPurposeTPerm =>
      'Menukar dua bucu atas yang bersebelahan (dan dua tepi atas) tanpa mengganggu lapisan di bawah.';

  @override
  String get algoPurposeTPermTwo =>
      'Menukar dua bucu atas yang bersebelahan tanpa mengganggu lapisan bawah.';

  @override
  String get algoPurposeYPerm =>
      'Menukar dua bucu atas yang berpepenjuru (dan dua tepi atas) tanpa mengganggu lapisan di bawah.';

  @override
  String get algoPurposeYPermTwo =>
      'Menukar dua bucu atas yang berpepenjuru tanpa mengganggu lapisan bawah.';

  @override
  String get algoPurposeUPerm =>
      'Mengitarkan tiga tepi atas sementara keempat-empat bucu kekal di tempatnya.';

  @override
  String get algoPurposeCenterBar =>
      'Meluncurkan satu bar kepingan pusat dari atas ke pusat depan, kemudian mengembalikan lapisan itu.';

  @override
  String get algoPurposeCenterCycle =>
      'Mengitarkan tiga kepingan pusat untuk membawa masuk yang hilang tanpa merosakkan pusat yang siap.';

  @override
  String get algoPurposeEdgePair =>
      'Mengezip dua kepingan tepi yang sepadan menjadi satu tepi dan menyimpannya, sambil mengekalkan pusat.';

  @override
  String get algoPurposeEdgeLast =>
      'Memasangkan dua tepi terakhir serentak sementara pusat kekal selesai.';

  @override
  String get algoPurposeEdgeFlip =>
      'Membalikkan tepi depan kanan di tempatnya supaya kepingannya boleh berpasangan.';

  @override
  String get algoPurposeOllParity =>
      'Membalikkan satu tepi atas sahaja, kes yang tidak mungkin ada pada 3×3 (pariti OLL).';

  @override
  String get algoPurposeFiveParity =>
      'Membetulkan tepi 5×5 terakhir yang tidak mahu berpasangan dengan menukar dua kepingan luarnya.';

  @override
  String get algoPurposePllParity =>
      'Menukar tepi atas depan dan belakang, pertukaran yang tidak mungkin dibuat oleh 3×3 (pariti PLL).';
}
