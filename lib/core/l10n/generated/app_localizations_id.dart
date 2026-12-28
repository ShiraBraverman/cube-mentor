// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Pindai, selesaikan, dan kuasai setiap kubus dari 2×2 hingga 6×6.';

  @override
  String get chooseCubeSize => 'Pilih kubusmu';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Pemula';

  @override
  String get cubeLevel3 => 'Klasik';

  @override
  String get cubeLevel4 => 'Mahir';

  @override
  String get cubeLevel5 => 'Ahli';

  @override
  String get cubeLevel6 => 'Master';

  @override
  String get carouselPrevious => 'Kubus sebelumnya';

  @override
  String get carouselNext => 'Kubus berikutnya';

  @override
  String get chooseMode => 'Mau melakukan apa?';

  @override
  String get modePlayground => 'Arena 3D';

  @override
  String get modePlaygroundDesc =>
      'Putar lapisan, acak, dan ulangi gerakan dalam 3D.';

  @override
  String get modeScanSolve => 'Pindai & Selesaikan';

  @override
  String get modeScanSolveDesc =>
      'Pindai kubusmu dengan kamera dan dapatkan solusinya.';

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
      'Tidak ada bahasa yang cocok dengan pencarianmu.';

  @override
  String playgroundTitle(int size) {
    return 'Arena $size×$size';
  }

  @override
  String get scramble => 'Acak';

  @override
  String get reset => 'Atur ulang';

  @override
  String get undo => 'Urungkan';

  @override
  String get speed => 'Kecepatan';

  @override
  String get xray => 'Sinar-X: lihat tembus kubus';

  @override
  String get prime => 'Prime';

  @override
  String get wide => 'Lebar';

  @override
  String layer(int index) {
    return 'Lapisan $index';
  }

  @override
  String get cubeRotations => 'Rotasi';

  @override
  String get play => 'Putar';

  @override
  String get pause => 'Jeda';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gerakan',
      zero: 'Tidak ada gerakan',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Selesai';

  @override
  String get scrambled => 'Teracak';

  @override
  String get orbitHint =>
      'Geser satu baris untuk memutarnya · Geser latar untuk memutar tampilan';

  @override
  String get notationPad => 'Tombol gerakan';

  @override
  String get solve => 'Selesaikan';

  @override
  String get solving => 'Menyelesaikan…';

  @override
  String get solveFast => 'Selesaikan cepat';

  @override
  String get solveLearn => 'Belajar langkah demi langkah';

  @override
  String get solveModeGuided => 'Terpandu (3 lapisan)';

  @override
  String get solveModeFast => 'Cepat (optimal)';

  @override
  String solveUnavailable(int size) {
    return 'Pemecah $size×$size akan hadir di pembaruan berikutnya.';
  }

  @override
  String get solveAlreadySolved => 'Kubus sudah selesai.';

  @override
  String solveFailed(String reason) {
    return 'Kubus ini tidak bisa diselesaikan ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'Mesin pemecah tidak tersedia di perangkat ini.';

  @override
  String get solveComplete => 'Selesai! Kerja bagus.';

  @override
  String solveSummary(int count) {
    return '$count gerakan';
  }

  @override
  String get nextMove => 'Gerakan berikutnya';

  @override
  String get previousMove => 'Gerakan sebelumnya';

  @override
  String get halfTurnHalfway =>
      'Bagus, sudah setengah jalan! Putar sekali lagi ke arah yang sama untuk putaran ganda (180°).';

  @override
  String get wideTurnInner =>
      'Hebat! Sekarang geser lapisan dalam di sebelahnya untuk menyelesaikan putaran lebar.';

  @override
  String get wideTurnOuter =>
      'Hebat! Sekarang geser lapisan luar di sebelahnya untuk menyelesaikan putaran lebar.';

  @override
  String get wideTurnMore =>
      'Hebat! Terus geser lapisan satu per satu mengikuti panah untuk menyelesaikan putaran lebar.';

  @override
  String get guideSwipeHint =>
      'Geser lapisan yang ditunjuk panah sesuai arahnya, atau ketuk Berikutnya.';

  @override
  String get guideRotateHint =>
      'Putar seluruh kubus seperti yang ditunjukkan panah: ketuk Berikutnya.';

  @override
  String get guideWrongMove =>
      'Bukan putaran itu, tidak apa-apa! Ikuti panah yang disorot.';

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
  String get colorOrange => 'oranye';

  @override
  String get phaseOptimal2x2 => 'Solusi optimal';

  @override
  String get phaseKociemba1 => 'Fase 1 · Orientasikan kepingan';

  @override
  String get phaseKociemba2 => 'Fase 2 · Selesaikan kubus';

  @override
  String get phaseLblCross => 'Silang putih';

  @override
  String get phaseLblCorners => 'Sudut lapisan pertama';

  @override
  String get phaseLblMiddle => 'Rusuk lapisan tengah';

  @override
  String get phaseLblYellowCross => 'Silang kuning';

  @override
  String get phaseLblYellowEdges => 'Selaraskan rusuk silang kuning';

  @override
  String get phaseLblYellowCorners => 'Tempatkan sudut kuning';

  @override
  String get phaseLblYellowCornersOrient => 'Orientasikan sudut kuning';

  @override
  String get crownFirst => 'Lapisan pertama';

  @override
  String get crownSecond => 'Lapisan kedua';

  @override
  String get crownThird => 'Lapisan ketiga';

  @override
  String get crownFirstGoal => 'Sisi putih dan lapisan pertama';

  @override
  String get crownSecondGoal => 'Lapisan tengah';

  @override
  String get crownThirdGoal => 'Sisi kuning dan lapisan terakhir';

  @override
  String get subStepGoal11 =>
      'Bentuk silang putih yang setiap rusuk putihnya juga cocok dengan warna pusat di sebelahnya.';

  @override
  String get subStepGoal12 =>
      'Masukkan 4 sudut putih ke tempatnya untuk menyelesaikan sisi putih dan seluruh lapisan pertama.';

  @override
  String get subStepGoal21 =>
      'Masukkan 4 rusuk lapisan tengah tanpa merusak lapisan pertama.';

  @override
  String get subStepGoal31 => 'Bentuk silang kuning di lapisan terakhir.';

  @override
  String get subStepGoal32 =>
      'Tukar rusuk silang kuning sampai masing-masing cocok dengan pusat sisinya.';

  @override
  String get subStepGoal33 =>
      'Pindahkan 4 sudut kuning ke tempat yang benar, meskipun masih terpelintir.';

  @override
  String get subStepGoal34 =>
      'Putar setiap sudut kuning di tempatnya sampai semua stiker cocok dan kubus selesai.';

  @override
  String get explainOptimal2x2 =>
      'Solusi terpendek yang mungkin, ditemukan dengan menelusuri semua posisi 2×2.';

  @override
  String get explainKociemba1 =>
      'Orientasikan semua kepingan dan kumpulkan rusuk lapisan tengah ke lapisan tengah.';

  @override
  String get explainKociemba2 =>
      'Selesaikan hanya dengan U, D, dan putaran setengah, yang menjaga orientasi tersebut.';

  @override
  String get explainLblOrient =>
      'Putar seluruh kubus agar pusat putih menghadap ke bawah.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Turunkan rusuk $piece ke samping pusat putih, dengan warna sampingnya cocok.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Bunga (daisy): naikkan rusuk $piece ke sekeliling pusat kuning, putih menghadap atas, sebagai kelopak.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Putar lapisan atas sampai kelopak $piece tepat di atas pusat yang sewarna dengan warna sampingnya.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Putar sisi itu dua kali (180°) untuk menurunkan rusuk $piece ke pusat putih: satu lengan lagi dari silang putih.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'Sudut $piece tersangkut di tempat yang salah. Angkat ke atas dengan R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Putar lapisan atas sampai sudut $piece berada di atas tempatnya.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Ulangi R U R\' U\' sampai sudut $piece masuk ke tempatnya.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'Rusuk $piece ada di lapisan tengah tetapi salah. Keluarkan ke atas.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Putar lapisan atas agar warna samping rusuk $piece cocok dengan pusatnya.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Masukkan rusuk $piece ke kanan: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Masukkan rusuk $piece ke kiri: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Putar lapisan atas untuk menempatkan bentuk kuning sebelum algoritma berikutnya.';

  @override
  String get explainLblYellowCrossAlg =>
      'Bentuk silang kuning dengan F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Putar lapisan atas untuk menyejajarkan rusuk kuning dengan pusatnya.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Tukar rusuk kuning dengan R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Putar sudut kuning ke tempatnya dengan U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Putar lapisan atas untuk membawa sudut kuning berikutnya yang belum selesai ke depan kanan.';

  @override
  String get explainLblCornerTwist =>
      'Ulangi R\' D\' R D sampai kuning menghadap ke atas. Lapisan bawah akan beres sendiri di akhir.';

  @override
  String get explainLblFinalAlign =>
      'Putar lapisan atas untuk menyelesaikan kubus.';

  @override
  String scanTitle(int size) {
    return 'Pindai $size×$size';
  }

  @override
  String get scanManualInput => 'Masukkan warna secara manual';

  @override
  String get scanUseCamera => 'Pindai dengan kamera';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Sisi $current dari $total';
  }

  @override
  String get faceUp => 'Sisi atas';

  @override
  String get faceRight => 'Sisi kanan';

  @override
  String get faceFront => 'Sisi depan';

  @override
  String get faceDown => 'Sisi bawah';

  @override
  String get faceLeft => 'Sisi kiri';

  @override
  String get faceBack => 'Sisi belakang';

  @override
  String get scanHintFront =>
      'Pegang kubus dengan sisi mana pun menghadapmu. Itulah sisi depanmu: jaga sisi atas tetap sama selama memindai.';

  @override
  String get scanHintRight =>
      'Dari depan, putar seluruh kubus sekali ke kiri agar sisi kanan menghadapmu.';

  @override
  String get scanHintBack =>
      'Dari depan, putar seluruh kubus dua kali ke kiri.';

  @override
  String get scanHintLeft => 'Dari depan, putar seluruh kubus sekali ke kanan.';

  @override
  String get scanHintUp =>
      'Dari depan, miringkan bagian atas ke arahmu agar menghadap kamera.';

  @override
  String get scanHintDown =>
      'Dari depan, miringkan bagian bawah ke arahmu agar menghadap kamera.';

  @override
  String get scanAlignHint => 'Tunjukkan satu sisi utuh, foto diambil otomatis';

  @override
  String get scanCapture => 'Ambil sisi';

  @override
  String get scanGlareTip =>
      'Ada silau: miringkan kubus sedikit, atau pegang ponsel di atasnya untuk menghalangi lampu dari atas.';

  @override
  String get scanDimTip =>
      'Terlalu redup: pindah ke tempat yang lebih terang atau nyalakan senter.';

  @override
  String get scanTorch => 'Senter';

  @override
  String get scanGuideLabel =>
      'Panduan pindai: sisi yang sudah dipindai tampil berwarna. Ketuk sisi yang sudah dipindai untuk memindainya lagi.';

  @override
  String get scanTapToRescan =>
      'Ketuk sisi yang sudah dipindai untuk memindainya lagi.';

  @override
  String get scanCameraMissing => 'Tidak ada kamera di perangkat ini.';

  @override
  String get scanCameraDenied =>
      'Akses kamera ditolak. Kamu tetap bisa memasukkan warna secara manual.';

  @override
  String get scanCameraFailed => 'Kamera tidak dapat dimulai.';

  @override
  String get scanAllGood => 'Semua stiker terlihat benar.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stiker terlihat salah',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Ada yang tidak cocok';

  @override
  String scanIssueColors(int count) {
    return 'Setiap warna harus muncul tepat $count kali.';
  }

  @override
  String get scanIssueCenters => 'Dua pusat memiliki warna yang sama.';

  @override
  String get scanIssuePieces =>
      'Periksa stiker yang berkedip: warnanya tidak cocok.';

  @override
  String get scanIssueTwist =>
      'Periksa stiker yang berkedip: satu sudut tampak terpelintir.';

  @override
  String get scanIssueFlip =>
      'Periksa stiker yang berkedip: satu sisi tepi tampak terbalik.';

  @override
  String get scanIssueParity =>
      'Periksa stiker yang berkedip: dua kepingan tampak tertukar.';

  @override
  String get scanIssueUnavailable =>
      'Pemeriksaan warna tidak tersedia di perangkat ini.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stiker sulit dibaca: periksa sebentar.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Ketuk stiker untuk mengganti warnanya · Tekan lama untuk palet';

  @override
  String get scanRescanFace => 'Pindai ulang satu sisi';

  @override
  String get scanCancelRescan => 'Kembali ke warna';

  @override
  String get scanPaletteTitle => 'Pilih warna';

  @override
  String get scanOpen3d => 'Buka dalam 3D';

  @override
  String get scanRestart => 'Mulai dari awal';

  @override
  String get modeTimer => 'Timer kecepatan';

  @override
  String get modeTimerDesc => 'Acakan, inspeksi, rata-rata, dan rekor pribadi.';

  @override
  String get modeDaily => 'Tantangan harian';

  @override
  String get modeDailyDesc => 'Acakan baru setiap hari. Jaga runtutanmu.';

  @override
  String get modePatterns => 'Pustaka pola';

  @override
  String get modePatternsDesc =>
      'Papan catur, superflip, dan lainnya, dalam 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Runtutan $count hari',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Akademi';

  @override
  String academyProgress(int done, int total) {
    return '$done dari $total pelajaran selesai';
  }

  @override
  String get lessonAdvanced => 'Lanjutan';

  @override
  String get lessonNext => 'Lanjut';

  @override
  String get lessonPrevious => 'Sebelumnya';

  @override
  String get lessonFinish => 'Selesaikan pelajaran';

  @override
  String get lessonComplete => 'Pelajaran selesai!';

  @override
  String get lessonNextLesson => 'Pelajaran berikutnya';

  @override
  String get lessonBackToAcademy => 'Kembali ke Akademi';

  @override
  String get lessonTryIt =>
      'Giliranmu: geser lapisan yang ditunjuk panah, atau ketuk Lanjut.';

  @override
  String get lessonLookAround =>
      'Geser latar untuk melihat kubus dari segala sisi.';

  @override
  String holdPrompt(String top, String front) {
    return 'Pegang kubus dengan pusat $top di atas dan pusat $front menghadapmu.';
  }

  @override
  String get trackBeginner => '3×3 pemula: lapis demi lapis';

  @override
  String get trackCfop => 'Pengenalan CFOP';

  @override
  String get trackTwoByTwo => '2×2 untuk pemula';

  @override
  String get trackBigCubes => 'Kubus besar: reduksi & parity';

  @override
  String moveSentence(String layer, String direction) {
    return 'Putar $layer $direction';
  }

  @override
  String get moveFaceR => 'sisi kanan';

  @override
  String get moveFaceL => 'sisi kiri';

  @override
  String get moveFaceU => 'sisi atas';

  @override
  String get moveFaceD => 'sisi bawah';

  @override
  String get moveFaceF => 'sisi depan';

  @override
  String get moveFaceB => 'sisi belakang';

  @override
  String moveLayerInner(int depth, String face) {
    return 'lapisan ke-$depth dari $face';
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
  String get moveDirClockwise => 'searah jarum jam';

  @override
  String get moveDirCounter => 'berlawanan arah jarum jam';

  @override
  String get moveDirBackClockwise => 'searah jarum jam, dilihat dari belakang';

  @override
  String get moveDirBackCounter =>
      'berlawanan arah jarum jam, dilihat dari belakang';

  @override
  String get moveDirHalf => 'setengah putaran (dua kali)';

  @override
  String get moveRotateX => 'Miringkan seluruh kubus: sisi depan naik ke atas';

  @override
  String get moveRotateXPrime =>
      'Miringkan seluruh kubus: sisi depan turun ke bawah';

  @override
  String get moveRotateX2 =>
      'Balikkan seluruh kubus: sisi depan pindah ke belakang';

  @override
  String get moveRotateY => 'Putar seluruh kubus: sisi depan bergeser ke kiri';

  @override
  String get moveRotateYPrime =>
      'Putar seluruh kubus: sisi depan bergeser ke kanan';

  @override
  String get moveRotateY2 =>
      'Putar seluruh kubus setengah putaran: sisi belakang pindah ke depan';

  @override
  String get moveRotateZ =>
      'Gulingkan seluruh kubus searah jarum jam: sisi atas bergeser ke kanan';

  @override
  String get moveRotateZPrime =>
      'Gulingkan seluruh kubus berlawanan arah jarum jam: sisi atas bergeser ke kiri';

  @override
  String get moveRotateZ2 =>
      'Jungkirkan seluruh kubus: sisi atas pindah ke bawah';

  @override
  String get phaseReductionCenters => 'Pusat';

  @override
  String get phaseReductionEdges => 'Pasangkan rusuk';

  @override
  String get phaseReductionEdgeParity => 'Parity rusuk';

  @override
  String get phaseReductionOllParity => 'OLL parity';

  @override
  String get phaseReductionPllParity => 'PLL parity';

  @override
  String get explainReductionCenterBlock =>
      'Putaran irisan yang membawa beberapa kepingan pusat ke tempatnya sekaligus.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Bawa kepingan pusat $piece ke sisinya dengan siklus-3 yang tidak mengganggu pusat yang sudah jadi.';
  }

  @override
  String get explainReductionParityCenters =>
      'Susun ulang pusat yang bergeser karena putaran parity.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Gabungkan kepingan rusuk $piece dengan siklus-3; pusat tetap selesai.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Rusuk terakhir tidak bisa dipasangkan hanya dengan siklus-3 (parity rusuk). Satu putaran irisan dalam akan memperbaikinya.';

  @override
  String get explainReductionOllParity =>
      'OLL parity: satu rusuk terbalik, hal yang mustahil pada 3×3. Algoritma ini membaliknya kembali.';

  @override
  String get explainReductionPllParity =>
      'PLL parity: dua rusuk tertukar, hal yang mustahil pada 3×3. Algoritma ini menukarnya kembali.';

  @override
  String get patternsTitle => 'Pustaka pola';

  @override
  String get patternsHint =>
      'Ketuk sebuah pola untuk melihatnya, lalu ikuti di kubusmu sendiri.';

  @override
  String get patternCheckerboard => 'Papan catur';

  @override
  String get patternCubeInCube => 'Kubus dalam kubus';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Titik';

  @override
  String get patternCross => 'Silang';

  @override
  String get patternPython => 'Piton';

  @override
  String get phasePattern => 'Bentuk polanya';

  @override
  String get explainPatternStep =>
      'Ikuti setiap gerakan di kubusmu sendiri. Ketuk Selesaikan untuk mengembalikannya.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Timer kecepatan';

  @override
  String get timerHoldToStart => 'Tahan, lalu lepas untuk mulai';

  @override
  String get timerReleaseToStart => 'Lepas untuk mulai';

  @override
  String get timerTapToStop => 'Ketuk di mana saja untuk berhenti';

  @override
  String get timerInspectionToggle => 'Inspeksi 15 dtk';

  @override
  String get timerLoadingScramble => 'Membuat acakan…';

  @override
  String get timerPb => 'Terbaik';

  @override
  String get timerSolves => 'Penyelesaian';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Hapus';

  @override
  String get timerHistory => 'Riwayat';

  @override
  String get timerNoSolves => 'Belum ada penyelesaian. Acak kubusmu dan mulai!';

  @override
  String get timerNewPb => 'Rekor pribadi baru!';

  @override
  String get timerClearHistory => 'Hapus riwayat';

  @override
  String get timerScrambleHint =>
      'Pegang putih di atas dan hijau di depan, lalu acak:';

  @override
  String get dailyTitle => 'Tantangan harian';

  @override
  String dailyFor(String date) {
    return 'Tantangan untuk $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Runtutan terbaik: $count';
  }

  @override
  String get dailyDone => 'Selesai untuk hari ini! Kembali lagi besok.';

  @override
  String get dailyNotDone =>
      'Selesaikan acakan hari ini untuk menjaga runtutanmu.';

  @override
  String get dailySolveVirtual => 'Selesaikan di kubus 3D';

  @override
  String get dailyTimeIt => 'Catat waktunya di kubusmu';

  @override
  String get dailyHint => 'Petunjuk';

  @override
  String dailyHintText(String moves) {
    return 'Mulai dengan silang putih: $moves';
  }

  @override
  String get dailyHintFailed => 'Belum ada petunjuk saat ini.';

  @override
  String get lessonBasics => 'Kenali kubus';

  @override
  String get lessonBasicsDesc => 'Kepingan, sisi, dan nama gerakan.';

  @override
  String get stepBasicsPieces => 'Tiga jenis kepingan';

  @override
  String get stepBasicsPiecesBody =>
      'Pusat tidak pernah berpindah dan memberi warna pada setiap sisi. Rusuk punya dua warna, sudut punya tiga. Menyelesaikan kubus berarti memindahkan setiap rusuk dan sudut ke samping pusat yang warnanya cocok.';

  @override
  String get stepBasicsFaces => 'Enam huruf sisi';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F, dan B adalah sisi kanan, kiri, atas, bawah, depan, dan belakang. Huruf saja berarti seperempat putaran searah jarum jam, seolah kamu melihat langsung ke sisi itu.';

  @override
  String get stepBasicsPrime => 'Putaran prime dan ganda';

  @override
  String get stepBasicsPrimeBody =>
      'Tanda petik (R\') berarti putar ke arah sebaliknya, berlawanan arah jarum jam. Angka 2 (U2) berarti setengah putaran: dua kali seperempat putaran.';

  @override
  String get stepCrossGoal => 'Tujuannya';

  @override
  String get stepCrossGoalBody =>
      'Pegang kuning di atas dan hijau menghadapmu. Kumpulkan dulu empat rusuk putih di sekeliling pusat kuning, putih menghadap atas, seperti kelopak bunga. Lalu tiap rusuk turun ke pusat putih dengan warna samping cocok dengan pusat di sebelahnya.';

  @override
  String get stepCrossTop => 'Rusuk di atas';

  @override
  String get stepCrossTopBody =>
      'Rusuk putih di atas dengan putih menghadap atas adalah kelopak bunga. Putar lapisan atas sampai warna sampingnya tepat di atas pusat yang sewarna, lalu putar sisi itu dua kali (180°) untuk menurunkannya ke pusat putih.';

  @override
  String get stepCrossMiddle => 'Rusuk di tengah';

  @override
  String get stepCrossMiddleBody =>
      'Rusuk yang tersangkut di lapisan tengah naik dulu: putar sisinya ke atas, geser lapisan atas, lalu kembalikan sisinya agar keping yang sudah dipasang tetap. Sekarang ia kelopak di atas: sejajarkan dan putar sisi itu dua kali.';

  @override
  String get stepCornersInsert => 'Di atas tempatnya';

  @override
  String get stepCornersInsertBody =>
      'Putar lapisan atas sampai sudut putih tepat di atas slotnya, di antara dua pusat yang sewarna dengan warna sampingnya. Di sini cukup satu putaran atas dan R U\' R\': U membawa sudut ke atas slot, R U\' R\' memasukkannya dengan putih di bawah.';

  @override
  String get stepCornersRepeat => 'Putih menghadap atas';

  @override
  String get stepCornersRepeatBody =>
      'Pegang slot di depan kanan dan ulangi R U R\' U\' sampai putih di bawah: sekali jika putih menghadap kanan, tiga kali jika ke atas, lima kali jika menghadapmu. Bagian atas tampak berantakan sementara; nanti rapi sendiri.';

  @override
  String get stepMiddleRight => 'Rusuk ke kanan';

  @override
  String get stepMiddleRightBody =>
      'Cari rusuk atas tanpa kuning. Putar lapisan atas sampai warna depannya cocok dengan pusat di depanmu. Jika warna atasnya cocok dengan pusat kanan, kirim ke kanan: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Rusuk ke kiri';

  @override
  String get stepMiddleLeftBody =>
      'Jika warna atasnya cocok dengan pusat kiri, pakai cerminnya: U\' L\' U L U F U\' F\'. Lapisan putih selalu kembali utuh.';

  @override
  String get stepYellowCross => 'Satu algoritma';

  @override
  String get stepYellowCrossBody =>
      'Lihat hanya rusuk kuning di atas. Pegang L di belakang kiri dan garis dari kiri ke kanan, lalu lakukan F R U R\' U\' F\'. Garis butuh sekali, L dua kali, titik sampai tiga kali.';

  @override
  String get stepYellowEdges => 'Cocokkan rusuk';

  @override
  String get stepYellowEdgesBody =>
      'Putar lapisan atas sampai dua rusuk cocok dengan pusatnya. Dengan satu di belakang dan satu di kanan, R U R\' U R U2 R\' U menukar rusuk depan dan kiri.';

  @override
  String get stepPlaceCorners => 'Putar sudut sekali';

  @override
  String get stepPlaceCornersBody =>
      'Sudut sudah di tempatnya jika warnanya cocok dengan tiga pusat di sekitarnya, meski terpelintir. Pegang sudut seperti itu di depan kanan: U R U\' L\' U R\' U\' L memutar tiga lainnya. Ulangi sampai keempatnya di tempat.';

  @override
  String get stepTwistCorners => 'Dua sudut terpuntir';

  @override
  String get stepTwistCornersBody =>
      'Dengan sudut yang belum selesai di depan kanan, ulangi R\' D\' R D berpasangan sampai kuning di atas, lalu putar hanya lapisan atas untuk membawa sudut berikutnya. Bagian bawah tampak rusak sampai sudut terakhir: terus saja.';

  @override
  String get lessonCfopIntro => 'Apa itu CFOP?';

  @override
  String get lessonCfopIntroDesc => 'Cross, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Empat tahap';

  @override
  String get stepCfopOverviewBody =>
      'Speedcuber menyelesaikan silang, memasangkan setiap sudut lapisan pertama dengan rusuk tengahnya (F2L), mengorientasikan lapisan terakhir (OLL), lalu mempermutasikannya (PLL).';

  @override
  String get stepCfopCross => 'Rencanakan silang tiga langkah';

  @override
  String get stepCfopCrossTwo => 'Rencanakan silang dua langkah';

  @override
  String get stepCfopCrossBody =>
      'Dalam CFOP, silang direncanakan saat inspeksi dan dibentuk di bawah dalam sekitar delapan gerakan.';

  @override
  String get lessonF2l => 'Dasar F2L';

  @override
  String get lessonF2lDesc => 'Pasangkan sudut dengan rusuknya.';

  @override
  String get stepF2lRight => 'Masukkan sepasang';

  @override
  String get stepF2lRightBody =>
      'Saat sebuah sudut dan rusuknya bersebelahan di atas, bawa keduanya ke atas slotnya dan masukkan bersama-sama.';

  @override
  String get stepF2lLeft => 'Pasangan kiri';

  @override
  String get stepF2lLeftBody =>
      'Kasus yang sama di sisi lain adalah cerminnya, U\' L\' U L. Memutar kubus (y) memungkinkanmu memakai tangan yang lebih nyaman.';

  @override
  String get lessonOll => 'OLL dua tahap';

  @override
  String get lessonOllDesc => 'Buat bagian atas menjadi kuning.';

  @override
  String get stepOllSune => 'Satu sudut kuning di atas';

  @override
  String get stepOllSuneBody =>
      'Dengan satu sudut kuning menghadap ke atas di depan kiri, Sune (R U R\' U R U2 R\') mengorientasikan tiga sudut lainnya. Sebagian besar kasus lain memakai Sune dan cerminnya.';

  @override
  String get lessonPll => 'PLL dua tahap';

  @override
  String get lessonPllDesc => 'Selesaikan kubus.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm menukar dua sudut dan dua rusuk. Gunakan untuk menempatkan sudut: pegang dua sudut yang harus ditukar di sebelah kanan.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Setelah sudut selesai, U-perm memutar tiga rusuk. Letakkan sisi yang sudah selesai di belakang.';

  @override
  String get lessonTwoFirst => 'Susun sisi putih';

  @override
  String get lessonTwoFirstDesc => 'Bentuk satu sisi dengan sudut yang cocok.';

  @override
  String get stepTwoIntro => 'Hanya sudut';

  @override
  String get stepTwoIntroBody =>
      '2×2 hanyalah delapan sudut: tanpa rusuk dan tanpa pusat. Bangun lapisan putih di bawah dengan warna samping tetangga yang cocok, lalu selesaikan lewat satu jalur: Sune untuk atas kuning, kemudian T-perm atau Y-perm.';

  @override
  String get lessonTwoOll => 'Buat bagian atas kuning';

  @override
  String get lessonTwoOllDesc =>
      'Balik kubusnya, lalu satu gerakan seru sampai bagian atas kuning semua.';

  @override
  String get lessonTwoPbl => 'Tukar sudut terakhir';

  @override
  String get lessonTwoPblDesc =>
      'Satu gerakan tukar menyelesaikan seluruh kubus.';

  @override
  String get stepTwoAdjacent => 'Tukar berdampingan';

  @override
  String get stepTwoAdjacentBody =>
      'Lampu depan adalah dua stiker atas yang sama di satu sisi. Putar lapisan atas sampai lampu depan di kiri, sehingga dua sudut yang ditukar ada di kanan, lalu lakukan T-perm.';

  @override
  String get stepTwoDiagonal => 'Tukar diagonal';

  @override
  String get stepTwoDiagonalBody =>
      'Tidak ada lampu depan di sisi mana pun berarti dua sudut diagonal harus ditukar: lakukan Y-perm dari sisi mana saja, lalu putar lapisan atas untuk meluruskan semuanya.';

  @override
  String get lessonBigIntro => 'Kepingan kubus besar';

  @override
  String get lessonBigIntroDesc => 'Pusat, sayap, dan irisan.';

  @override
  String get stepBigPieces => 'Pusat tidak tetap';

  @override
  String get stepBigPiecesBody =>
      'Di 4×4 tiap sisi punya empat keping pusat yang bisa berpindah, dan tiap rusuk terdiri dari dua sayap. Tidak ada pusat tetap, jadi cek urutan warna pada sudut: putih seberang kuning, biru seberang hijau, merah seberang oranye.';

  @override
  String get stepBigSlices => 'Putaran lebar dan dalam';

  @override
  String get stepSlicesInner => 'Putaran dalam di dua sisi';

  @override
  String get stepBigSlicesBody =>
      'Rw memutar dua lapisan kanan bersama-sama. 2R hanya memutar lapisan kedua dari kanan. Putaran ini memindahkan pusat dan sayap.';

  @override
  String get lessonBigCenters => 'Pusat';

  @override
  String get lessonBigCentersDesc => 'Kelompokkan kepingan pusat.';

  @override
  String get stepBigCenterCycle => 'Siklus-3 pusat';

  @override
  String get stepBigCenterCycleBody =>
      'Komutator ini memindahkan tepat tiga keping pusat dan membiarkan sisanya, jadi pusat yang sudah jadi tetap jadi. Pakai ini saat satu keping nyasar tidak mau bergabung ke batang.';

  @override
  String get lessonBigEdges => 'Pasangkan rusuk';

  @override
  String get lessonBigEdgesDesc => 'Gabungkan sayap menjadi rusuk utuh.';

  @override
  String get lessonBigSolve => 'Selesaikan 4×4 seperti 3×3';

  @override
  String get lessonBigSolveDesc => 'Selesaikan lapis demi lapis, seperti 3×3.';

  @override
  String get introGoalBigSolve =>
      'Selesaikan 4×4 yang sudah direduksi seperti 3×3, lapis demi lapis, hanya dengan putaran luar.';

  @override
  String get introHowBigSolve =>
      'Mulai sekarang hanya putaran luar, kalau tidak rusuk yang sudah berpasangan terpisah.\nSilang dan sudut putih, lapisan tengah, lalu lapisan kuning.\nSatu rusuk terbalik atau dua keping tertukar di akhir? Itu parity: pelajaran berikutnya memperbaikinya.';

  @override
  String get introHoldBigSolve =>
      'Warna lapisan pertama di bawah, sama seperti 3×3; sudut yang akan dimasukkan di depan kanan.';

  @override
  String get introWhyBigSolve =>
      'Putaran dalam akan memisahkan center dan rusuk lagi; putaran luar memperlakukan tiap blok sebagai satu keping 3×3.';

  @override
  String get stepBigAsThree => 'Sekarang jadi 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Setelah center dan rusuk selesai, 4×4 bersikap seperti 3×3 besar. Gunakan hanya putaran luar dan maju lapis demi lapis: silang dan sudut putih, lapisan tengah, lalu lapisan kuning. 4×4 tidak punya center tetap: blok center 2×2 yang kamu buat menunjukkan warna tiap sisi.';

  @override
  String get stepBigEdgePair => 'Pasangkan & pulihkan';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' menyejajarkan dua sayap yang cocok, R U R\' F R\' F\' R menukar masuk rusuk yang belum berpasangan, dan Uw mengembalikan pusat. Selalu tutup lapisan yang kamu buka.';

  @override
  String get lessonBigParity => 'Parity';

  @override
  String get lessonBigParityDesc =>
      'OLL parity dan PLL parity pada kubus genap.';

  @override
  String get stepBigOllParity => 'OLL parity';

  @override
  String get stepBigOllParityBody =>
      'Satu rusuk terbalik sendirian tidak mungkin di 3×3: ini OLL parity, bukan kesalahan. Pegang di depan lapisan atas dan lakukan rumus panjangnya. Rumus ini juga menukar rusuk atas kiri dan kanan serta dua sudut; langkah 3×3 terakhir memperbaikinya.';

  @override
  String get stepBigPllParity => 'PLL parity';

  @override
  String get stepBigPllParityBody =>
      'Dua rusuk tertukar di akhir dan tidak ada rumus 3×3 yang cocok? Itu PLL parity. Pegang keduanya di depan dan belakang lapisan atas: 2R2 U2 2R2 Uw2 2R2 2U2 menukarnya.';

  @override
  String get introGoalHeading => 'Apa tujuannya?';

  @override
  String get introHowHeading => 'Bagaimana caranya?';

  @override
  String get introHoldHeading => 'Cara memegang';

  @override
  String get introWhyHeading => 'Kenapa ini berhasil';

  @override
  String get introStart => 'Paham, mulai langkah demi langkah';

  @override
  String get introDontShowAgain => 'Jangan tampilkan otomatis lagi';

  @override
  String get introShowGoal => 'Lihat tujuan';

  @override
  String get introStateStart => 'Awal';

  @override
  String get introStateGoal => 'Tujuan';

  @override
  String get introPlayMorph => 'Putar dari awal ke tujuan';

  @override
  String get introGoalBasics =>
      'Belajar membaca kubus: kepingnya, keenam sisinya, dan cara huruf gerakan memutarnya.';

  @override
  String get introGoalCross =>
      'Buat silang putih di bawah yang setiap rusuk putihnya juga cocok dengan warna pusat di sebelahnya.';

  @override
  String get introGoalCorners =>
      'Pasang keempat sudut putih agar seluruh lapisan pertama selesai: sisi putih dengan warna samping yang cocok.';

  @override
  String get introGoalMiddle =>
      'Tempatkan keempat rusuk lapisan tengah sehingga dua lapisan pertama selesai.';

  @override
  String get introGoalYellowCross =>
      'Buat silang kuning di atas; warna sampingnya belum perlu cocok.';

  @override
  String get introGoalYellowEdges =>
      'Cocokkan setiap rusuk silang kuning dengan warna pusat di sisinya.';

  @override
  String get introGoalYellowCorners =>
      'Pindahkan setiap sudut kuning ke tempatnya, meskipun masih terpelintir.';

  @override
  String get introGoalTwistCorners =>
      'Putar sudut kuning ke arah yang benar sehingga seluruh kubus selesai.';

  @override
  String get introGoalCfopIntro =>
      'Kenali rencana speedcubing: silang, dua lapisan pertama, lalu lapisan terakhir dalam dua tahap.';

  @override
  String get introGoalF2l =>
      'Masukkan setiap sudut putih bersama rusuk tengahnya dan selesaikan dua lapisan sekaligus.';

  @override
  String get introGoalOll =>
      'Buat seluruh sisi atas kuning dengan satu atau dua algoritma.';

  @override
  String get introGoalPll =>
      'Pindahkan keping lapisan terakhir ke tempatnya untuk menyelesaikan kubus.';

  @override
  String get introGoalTwoFirst =>
      'Buat satu lapisan putih yang lengkap pada 2×2.';

  @override
  String get introGoalTwoOll => 'Buat seluruh sisi atas 2×2 berwarna kuning.';

  @override
  String get introGoalTwoPbl =>
      'Bawa sudut terakhir ke tempatnya dengan satu T-perm atau Y-perm, lalu luruskan lapisan atas untuk menyelesaikan 2×2.';

  @override
  String get introGoalBigIntro =>
      'Kenali 4×4: pusat, pasangan rusuk, sudut, dan gerakan yang memutarnya.';

  @override
  String get introGoalBigCenters =>
      'Kumpulkan keping pusat tiap sisi menjadi satu blok berwarna sama.';

  @override
  String get introGoalBigEdges =>
      'Pasangkan keping rusuk yang cocok sehingga setiap rusuk tampak seperti satu rusuk 3×3.';

  @override
  String get introGoalBigParity =>
      'Perbaiki dua kasus 4×4 yang tidak pernah ada di 3×3: satu rusuk terbalik (OLL parity) atau dua rusuk tertukar (PLL parity).';

  @override
  String get introHowBasics =>
      'Pusat tidak pernah berpindah, jadi pusat menunjukkan warna tiap sisi.\nSetiap huruf memutar satu sisi seperempat putaran searah jarum jam.\nTanda petik (\') memutar balik; angka 2 memutar dua kali.';

  @override
  String get introHoldBasics =>
      'Bebas: pusat tidak bergerak, jadi warnanya selalu memberi tahu sisi mana adalah mana.';

  @override
  String get introWhyBasics =>
      'Setiap rumus hanyalah deretan huruf ini, jadi membacanya adalah keterampilan pertama.';

  @override
  String get introHowCross =>
      'Bawa setiap rusuk putih ke atas, putih menghadap atas, di sekeliling pusat kuning, seperti kelopak bunga.\nPutar lapisan atas sampai warna samping satu kelopak ada di atas pusat yang sewarna.\nPutar sisi itu dua kali untuk menurunkannya; ulangi untuk keempatnya.';

  @override
  String get introHoldCross =>
      'Pusat kuning di atas dan pusat putih di bawah selama langkah ini. Putar lapisan atas, bukan kubusnya, untuk menyejajarkan kelopak.';

  @override
  String get introWhyCross =>
      'Saat putih menghadap atas, dua putaran sisi depan menurunkan rusuk ke pusat putih, putih di bawah dan warna sampingnya sudah cocok.';

  @override
  String get introHowCorners =>
      'Putar lapisan atas sampai sudut putih ada di atas tempat kosongnya, di depan kanan.\nUlangi R U R\' U\': sekali jika putih menghadap kanan, tiga kali jika ke atas, lima kali jika menghadapmu.\nLakukan hal yang sama untuk tiga sudut lainnya.';

  @override
  String get introHoldCorners =>
      'Putih di bawah, kuning di atas. Sudut di depan kanan, tepat di atas tempatnya.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' mengangkat slot lalu mengembalikannya: tiap putaran memelintir sudut sedikit sampai putih di bawah, dan silang tidak pernah rusak.';

  @override
  String get introHowMiddle =>
      'Cari rusuk atas tanpa kuning dan cocokkan warna depannya dengan pusat di bawahnya.\nWarna atasnya menentukan arahnya: kanan atau kiri.\nMasukkan dengan rumus 8 gerakan; lapisan putih selalu kembali utuh.';

  @override
  String get introHoldMiddle =>
      'Putih di bawah, kuning di atas. Rusuk di depan, warna depannya sama dengan pusat di bawahnya.';

  @override
  String get introWhyMiddle =>
      'Rumusnya menyingkirkan slot, memasukkan rusuk, dan mengembalikan lapisan putih. Rusuk yang ada kuningnya milik bagian atas, bukan tengah.';

  @override
  String get introHowYellowCross =>
      'Lihat hanya rusuk kuning di atas: titik, huruf L, atau garis.\nPegang L di belakang kiri dan garis dari kiri ke kanan, lalu lakukan F R U R\' U\' F\'.\nGaris butuh sekali, L dua kali, titik sampai tiga kali.';

  @override
  String get introHoldYellowCross =>
      'Putih di bawah, kuning di atas. L di belakang kiri, garis dari kiri ke kanan; titik bebas.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' membalik dua rusuk atas setiap kali tanpa menyentuh dua lapisan pertama.';

  @override
  String get introHowYellowEdges =>
      'Putar lapisan atas sampai dua rusuk cocok dengan pusatnya.\nPegang keduanya di belakang dan kanan, lalu lakukan R U R\' U R U2 R\' U.\nJika rusuk yang cocok saling berhadapan, lakukan sekali dari sisi mana saja dulu.';

  @override
  String get introHoldYellowEdges =>
      'Kuning di atas. Satu rusuk yang cocok di belakang, yang lain di kanan.';

  @override
  String get introWhyYellowEdges =>
      'Rumus ini hanya menggerakkan keping atas, jadi dua lapisan pertama selalu kembali.';

  @override
  String get introHowYellowCorners =>
      'Sudut sudah di tempatnya jika warnanya cocok dengan tiga pusat di sekitarnya, meski masih terpelintir.\nPegang sudut yang sudah di tempatnya di depan kanan.\nU R U\' L\' U R\' U\' L memutar tiga sudut lain; ulangi sampai semuanya pas.';

  @override
  String get introHoldYellowCorners =>
      'Kuning di atas. Sudut yang sudah di tempatnya di depan kanan; kalau tidak ada, sudut mana saja.';

  @override
  String get introWhyYellowCorners =>
      'Rumus ini memutar tiga sudut melingkar dan membiarkan sudut depan kanan, jadi tiap pengulangan menempatkan lebih banyak sudut.';

  @override
  String get introHowTwistCorners =>
      'Pegang sudut yang belum selesai di depan kanan.\nUlangi R\' D\' R D berpasangan sampai kuningnya menghadap atas.\nPutar hanya lapisan atas untuk sudut berikutnya; bagian bawah kembali di sudut terakhir.';

  @override
  String get introHoldTwistCorners =>
      'Kuning di atas, sudut yang akan diputar di depan kanan. Di antara sudut putar hanya lapisan atas, jangan seluruh kubus.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D memelintir sudut dan mengacak bagian bawah, tapi bagian bawah kembali setelah semua sudut diputar. Berhenti di tengah membuatnya rusak.';

  @override
  String get introHowCfopIntro =>
      'Silang: empat rusuk yang direncanakan saat inspeksi.\nF2L: setiap sudut masuk bersama rusuknya.\nOLL membuat sisi atas kuning, lalu PLL memindahkan keping ke tempatnya.';

  @override
  String get introHoldCfopIntro =>
      'Speedcuber membuat silang di bawah agar bisa melihat keping berikutnya sambil memutar.';

  @override
  String get introWhyCfopIntro =>
      'Menyelesaikan sudut bersama rusuknya menghemat banyak gerakan, dan mengenali kasus menggantikan coba-coba.';

  @override
  String get introHowF2l =>
      'Cari sudut dan rusuk pasangannya di lapisan atas.\nPasangkan keduanya di atas slotnya.\nMasukkan pasangan itu dengan tiga atau empat gerakan.';

  @override
  String get introHoldF2l =>
      'Silang di bawah. Slot pasangan di depan kanan, atau depan kiri untuk versi cermin.';

  @override
  String get introWhyF2l =>
      'Sudut dan rusuk yang berpasangan masuk bersama, jadi dua lapisan tumbuh sekaligus, bukan keping demi keping.';

  @override
  String get introHowOll =>
      'Pertama silang kuning dengan F R U R\' U\' F\'.\nLalu orientasikan sudut, misalnya dengan Sune.\nKenali kasusnya dari pola kuning yang terlihat.';

  @override
  String get introHoldOll =>
      'Kuning di atas. Untuk Sune, satu-satunya sudut dengan kuning di atas berada di depan kiri.';

  @override
  String get introWhyOll =>
      'Membagi lapisan terakhir menjadi orientasi lalu permutasi membuat jumlah rumus tetap sedikit.';

  @override
  String get introHowPll =>
      'Sisi atas sudah kuning semua.\nT-perm menukar sudut; U-perm menggilir tiga rusuk.\nBaca warna samping untuk memilih algoritma.';

  @override
  String get introHoldPll =>
      'Kuning di atas. T-perm: lampu depan di kiri. U-perm: sisi yang sudah jadi di belakang.';

  @override
  String get introWhyPll =>
      'Saat atas sudah kuning semua, hanya posisi keping yang salah, dan beberapa tukaran menyelesaikan kubus.';

  @override
  String get introHowTwoFirst =>
      'Pilih satu sudut putih sebagai jangkar, putih menghadap bawah.\nBawa setiap sudut berikutnya ke atas tempatnya di depan kanan.\nUlangi R U R\' U\' sampai masuk dengan warna samping yang cocok.';

  @override
  String get introHoldTwoFirst =>
      'Putih di bawah. Tempat kosong di depan kanan, sudutnya tepat di atasnya di lapisan atas.';

  @override
  String get introWhyTwoFirst =>
      '2×2 tidak punya pusat: sudut pertama yang dipasang menentukan warna tetangganya, jadi warna samping penting, bukan hanya putih.';

  @override
  String get introHowTwoOll =>
      'Hitung sudut yang kuningnya menghadap atas.\nJika ada satu, pegang di depan kiri dan lakukan Sune: R U R\' U R U2 R\'.\nHitung lagi dan ulangi; paling banyak tiga Sune.';

  @override
  String get introHoldTwoOll =>
      'Putih di bawah, kuning di atas. Sebelum tiap Sune, sudut dengan kuning di atas di depan kiri.';

  @override
  String get introWhyTwoOll =>
      'Sune memelintir sudut atas tanpa merusak lapisan putih; menghitung ulang memberi tahu cara memegang berikutnya.';

  @override
  String get introHowTwoPbl =>
      'Cari lampu depan: dua stiker atas yang sama di satu sisi.\nLampu depan di satu sisi: taruh di kiri dan lakukan T-perm.\nTanpa lampu depan: lakukan Y-perm dari sisi mana saja, lalu luruskan atas.';

  @override
  String get introHoldTwoPbl =>
      'Putih di bawah, kuning di atas. T-perm: lampu depan di kiri. Y-perm: sisi mana saja menghadapmu.';

  @override
  String get introWhyTwoPbl =>
      'Saat atas kuning, hanya posisi sudut yang salah: T-perm menukar dua tetangga, Y-perm dua yang diagonal.';

  @override
  String get introHowBigIntro =>
      'Tidak ada pusat yang tetap: empat keping pusat membentuk warna tiap sisi.\nGerakan lebar seperti Rw memutar dua lapisan sekaligus.\nGerakan dalam seperti 2R hanya memutar satu irisan dalam.';

  @override
  String get introHoldBigIntro =>
      'Awalnya bebas: di 4×4 tidak ada pusat tetap, jadi kamu yang memilih letak tiap warna.';

  @override
  String get introWhyBigIntro =>
      'Reduksi mengelompokkan pusat dan keping rusuk agar kubus besar bisa diselesaikan seperti 3×3.';

  @override
  String get introHowBigCenters =>
      'Cek dulu urutan warna pada satu sudut.\nBangun dua pusat yang berseberangan, lalu empat lainnya.\nLapisan dalam memindahkan keping pusat; selalu kembalikan lapisan yang kamu buka.';

  @override
  String get introHoldBigCenters =>
      'Sisi yang sedang dibangun di depan; pusat yang sudah jadi di kiri dan kanan, tidak menghalangi.';

  @override
  String get introWhyBigCenters =>
      'Lapisan dalam memindahkan pusat, dan membatalkannya mengembalikan yang sudah jadi, jadi hanya keping incaranmu yang berubah.';

  @override
  String get introHowBigEdges =>
      'Cari dua sayap dengan dua warna yang sama.\nSejajarkan di depan dan satukan dengan Uw\'.\nTukar dengan rusuk yang belum berpasangan, lalu Uw mengembalikan pusat.';

  @override
  String get introHoldBigEdges =>
      'Rusuk yang dipasangkan di lapisan depan; rusuk jadi diparkir di lapisan atas dan bawah.';

  @override
  String get introWhyBigEdges =>
      'Uw\' menyingkirkan pusat agar dua sayap bertemu; Uw mengembalikannya sehingga hasil kerjamu tetap utuh.';

  @override
  String get introHowBigParity =>
      'Selesaikan 4×4 seperti 3×3 sampai macet.\nSatu rusuk terbalik: rumus panjang OLL parity.\nDua rusuk tertukar: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'Lapisan terakhir di atas. OLL parity: rusuk terbalik di depan. PLL parity: rusuk yang tertukar di depan dan belakang.';

  @override
  String get introWhyBigParity =>
      'Sayap bisa masuk ke keadaan yang tak bisa dicapai 3×3; rumus ini memutar lapisan dalam untuk membatalkan tepat itu.';

  @override
  String get dirFaceR => 'Sisi kanan';

  @override
  String get dirFaceL => 'Sisi kiri';

  @override
  String get dirFaceU => 'Baris atas';

  @override
  String get dirFaceD => 'Baris bawah';

  @override
  String get dirFaceF => 'Sisi depan';

  @override
  String get dirFaceB => 'Sisi belakang';

  @override
  String get dirMiddle => 'Irisan tengah';

  @override
  String get dirWholeCube => 'Seluruh kubus';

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
  String get dirUp => 'Ke atas';

  @override
  String get dirDown => 'Ke bawah';

  @override
  String get dirLeft => 'Ke kiri';

  @override
  String get dirRight => 'Ke kanan';

  @override
  String get dirClockwise => 'Searah jarum jam';

  @override
  String get dirCounter => 'Berlawanan arah jarum jam';

  @override
  String get dirBackClockwise => 'Searah jarum jam, dilihat dari belakang';

  @override
  String get dirBackCounter =>
      'Berlawanan arah jarum jam, dilihat dari belakang';

  @override
  String get dirHalf => 'Putar ganda (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Acak langkah demi langkah';

  @override
  String get dailyScrambleGuide => 'Panduan acak 3D';

  @override
  String get dailyShowMoves => 'Tampilkan gerakan dalam teks';

  @override
  String get dailyHideMoves => 'Sembunyikan gerakan teks';

  @override
  String get dailyScrambleGuideTitle => 'Panduan acak';

  @override
  String get phaseDailyScramble => 'Acak kubus hari ini';

  @override
  String get explainDailyScramble =>
      'Mulai dari kubus yang sudah selesai, putih di atas dan hijau di depan, lalu tiru setiap putaran di kubus aslimu.';

  @override
  String get stageCenters => 'Bangun blok pusat';

  @override
  String get stageEdges => 'Pasangkan rusuk luar & dalam';

  @override
  String get stageParity => 'Atasi parity';

  @override
  String get stageCrown1 => 'Lapisan pertama (putih)';

  @override
  String get stageCrown2 => 'Lapisan kedua';

  @override
  String get stageCrown3 => 'Lapisan ketiga (kuning)';

  @override
  String get stageOrient => 'Orientasikan keping';

  @override
  String get stageFinish => 'Selesaikan kubus';

  @override
  String get stageAsThree => 'Selesaikan seperti 3×3';

  @override
  String get stageTwoByTwo => 'Selesaikan 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Tahap $number dari $total: $title';
  }

  @override
  String get solveAllStagesDone => 'Semua tahap selesai. Hebat!';

  @override
  String get trackFiveByFive => '5×5 Kubus Profesor';

  @override
  String get trackSixBySix => 'Kubus 6×6';

  @override
  String get lessonFiveIntro => 'Kenali 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Pusat tetap, batang pusat, rusuk tengah, dan sayap.';

  @override
  String get introGoalFiveIntro =>
      'Kenali 5×5: pusat tetap, batang pusat, rusuk tengah, dan sayap.';

  @override
  String get introHowFiveIntro =>
      'Keping tengah setiap sisi tidak pernah berpindah.\nSetiap rusuk terdiri dari keping tengah dan dua sayap.\nIrisan dalam memindahkan keping tanpa menyentuh bagian luar.';

  @override
  String get introHoldFiveIntro =>
      'Bebas: di 5×5 bagian tengah tiap sisi tidak pernah bergerak, jadi ia menunjukkan warna sisinya.';

  @override
  String get introWhyFiveIntro =>
      'Pusat yang tetap menentukan skema warna, jadi pusat tidak mungkin tersusun salah urutan.';

  @override
  String get lessonFiveCenters => 'Pusat 5×5';

  @override
  String get lessonFiveCentersDesc =>
      'Bangun setiap pusat dari batang berisi tiga.';

  @override
  String get introGoalFiveCenters =>
      'Bangun blok pusat 3×3 berwarna sama di setiap sisi.';

  @override
  String get introHowFiveCenters =>
      'Mulai dari keping tengah yang tetap: dialah penentu warna.\nBuat batang berisi tiga lalu geser masuk dengan lapisan dalam.\nGerakan yang memasukkan batang juga mengembalikan pusat yang sudah jadi.';

  @override
  String get introHoldFiveCenters =>
      'Pusat yang sedang dibangun di depan atau atas; pusat jadi di bawah, kiri, atau kanan.';

  @override
  String get introWhyFiveCenters =>
      'Lapisan masuk, putar atas, lapisan kembali: lapisan yang membawa batang juga mengembalikan pusat yang sudah jadi.';

  @override
  String get lessonFiveEdges => 'Rusuk 5×5';

  @override
  String get lessonFiveEdgesDesc => 'Satukan dua sayap dengan rusuk tengahnya.';

  @override
  String get introGoalFiveEdges =>
      'Satukan setiap rusuk tengah dengan dua sayapnya agar 12 rusuk tampak utuh.';

  @override
  String get introHowFiveEdges =>
      'Pasangkan tiap sayap dengan rusuk tengahnya di depan.\nPutar lapisan dalam, tukar dengan rusuk yang belum selesai, putar kembali.\nUntuk rusuk terakhir: lapisan, balik, lapisan.';

  @override
  String get introHoldFiveEdges =>
      'Rusuk yang sedang dibangun di depan; rusuk jadi disimpan di lapisan atas dan bawah.';

  @override
  String get introWhyFiveEdges =>
      'Membuka dan menutup lapisan dalam menyatukan sayap, sementara pusat dan rusuk simpanan kembali.';

  @override
  String get lessonFiveSolve => 'Selesaikan 5×5 seperti 3×3';

  @override
  String get lessonFiveSolveDesc => 'Selesaikan lapis demi lapis, seperti 3×3.';

  @override
  String get introGoalFiveSolve =>
      'Selesaikan 5×5 yang sudah direduksi seperti 3×3, lapis demi lapis, hanya dengan putaran luar.';

  @override
  String get introHowFiveSolve =>
      'Mulai sekarang hanya putaran luar, kalau tidak rusuk yang berpasangan terpisah lagi.\nSilang dan sudut putih, lapisan tengah, lalu lapisan kuning.\nPusat yang tetap menunjukkan warna setiap sisi.';

  @override
  String get introHoldFiveSolve =>
      'Warna lapisan pertama di bawah, sama seperti 3×3; sudut yang akan dimasukkan di depan kanan.';

  @override
  String get introWhyFiveSolve =>
      'Putaran dalam akan memisahkan pusat dan rusuk lagi; putaran luar memperlakukan tiap blok sebagai satu keping 3×3.';

  @override
  String get lessonFiveParity => 'Parity rusuk 5×5';

  @override
  String get lessonFiveParityDesc => 'Perbaiki rusuk yang sayapnya tertukar.';

  @override
  String get introGoalFiveParity =>
      'Perbaiki satu rusuk yang dua sayap luarnya tertukar: satu-satunya parity di 5×5.';

  @override
  String get introHowFiveParity =>
      'Muncul sebagai satu rusuk terakhir yang tampak terbalik.\nLakukan sekali perbaikan panjang dengan lapisan dalam.\nTidak ada PLL parity di 5×5.';

  @override
  String get introHoldFiveParity =>
      'Lapisan terakhir di atas, rusuk dengan sayap tertukar di depan lapisan atas.';

  @override
  String get introWhyFiveParity =>
      'Di 5×5 hanya dua sayap luar dari satu rusuk yang bisa tertukar, jadi satu rumus sudah cukup.';

  @override
  String get lessonSixIntro => 'Kenali 6×6';

  @override
  String get lessonSixIntroDesc =>
      'Tanpa pusat tetap dan empat keping di setiap rusuk.';

  @override
  String get introGoalSixIntro =>
      'Kenali 6×6: enam belas keping pusat per sisi dan empat keping per rusuk.';

  @override
  String get introHowSixIntro =>
      'Tidak ada pusat tetap: kamu memilih warnanya saat membangun.\nSetiap rusuk punya sayap luar dan sayap dalam.\nPutaran lebar bisa memindahkan hingga tiga lapisan.';

  @override
  String get introHoldSixIntro =>
      'Awalnya bebas: seperti 4×4, 6×6 tidak punya pusat tetap.';

  @override
  String get introWhySixIntro =>
      'Kalau kamu bisa 4×4 dan 5×5, 6×6 adalah reduksi yang sama dengan blok lebih besar.';

  @override
  String get lessonSixCenters => 'Pusat 6×6';

  @override
  String get lessonSixCentersDesc =>
      'Bangun pusat 4×4 dari batang berisi empat.';

  @override
  String get introGoalSixCenters =>
      'Bangun blok pusat 4×4 berwarna sama di setiap sisi.';

  @override
  String get introHowSixCenters =>
      'Cek dulu urutan warna pada satu sudut: tidak ada pusat yang tetap.\nBuat batang berisi empat lalu satukan.\nDi dua pusat terakhir pindahkan keping satu per satu: lapisan, atas, batalkan.';

  @override
  String get introHoldSixCenters =>
      'Sisi yang sedang dibangun di depan; pusat jadi di kiri, kanan, atau bawah.';

  @override
  String get introWhySixCenters =>
      'Batang menyatu lewat lapisan dalam dan setiap lapisan dibatalkan, jadi pusat yang sudah jadi tetap utuh.';

  @override
  String get lessonSixEdges => 'Rusuk 6×6';

  @override
  String get lessonSixEdgesDesc => 'Kumpulkan empat keping setiap rusuk.';

  @override
  String get introGoalSixEdges =>
      'Kumpulkan empat keping setiap rusuk agar 6×6 punya 12 rusuk rapi.';

  @override
  String get introHowSixEdges =>
      'Sejajarkan sayap luar dan dalam dari satu rusuk di depan.\nLapisan lebar yang dalam membawa rusuk masuk dan keluar.\nJangan pernah merusak rusuk jadi untuk membebaskan keping.';

  @override
  String get introHoldSixEdges =>
      'Rusuk yang sedang dibangun di depan; rusuk jadi diparkir di atas dan bawah.';

  @override
  String get introWhySixEdges =>
      'Putaran lebar yang dalam menyingkirkan pusat agar sayap bertemu, lalu mengembalikannya.';

  @override
  String get lessonSixSolve => 'Selesaikan 6×6 seperti 3×3';

  @override
  String get lessonSixSolveDesc => 'Selesaikan lapis demi lapis, seperti 3×3.';

  @override
  String get introGoalSixSolve =>
      'Selesaikan 6×6 yang sudah direduksi seperti 3×3, lapis demi lapis, hanya dengan putaran luar.';

  @override
  String get introHowSixSolve =>
      'Mulai sekarang hanya putaran luar: lapisan dalam akan memecah pusat atau rusuk.\nPusat yang kamu bangun menunjukkan warna setiap sisi.\nSilang dan sudut putih, lapisan tengah, lalu lapisan kuning.';

  @override
  String get introHoldSixSolve =>
      'Warna lapisan pertama di bawah, sama seperti 3×3; sudut yang akan dimasukkan di depan kanan.';

  @override
  String get introWhySixSolve =>
      'Putaran luar menggerakkan tiap pusat 4×4 dan tiap rusuk sebagai satu keping, persis seperti 3×3.';

  @override
  String get lessonSixParity => 'Parity 6×6';

  @override
  String get lessonSixParityDesc =>
      'Satu rusuk terbalik atau dua rusuk tertukar.';

  @override
  String get introGoalSixParity =>
      'Atasi dua kasus 6×6 yang tidak ada di 3×3: satu rusuk terbalik atau dua rusuk tertukar.';

  @override
  String get introHowSixParity =>
      'Selesaikan seperti 3×3 sampai macet.\nSatu rusuk terbalik: perbaikan panjang dengan 3Rw.\nDua rusuk tertukar: perbaikan pendek dengan putaran ganda di dalam.';

  @override
  String get introHoldSixParity =>
      'Lapisan terakhir di atas. Rusuk terbalik di depan; dua rusuk tertukar di depan dan belakang.';

  @override
  String get introWhySixParity =>
      'Seperti 4×4, 6×6 bisa berakhir dengan satu rusuk terbalik atau dua rusuk tertukar; rumus lapisan dalam memperbaikinya dan membiarkan sisanya.';

  @override
  String get stepFivePieces => 'Keping 5×5';

  @override
  String get stepFivePiecesBody =>
      'Keping tengah tiap sisi tidak pernah bergerak, jadi skema warna tidak mungkin salah. Di sekitarnya ada delapan keping pusat: pusat sudut dan pusat rusuk tidak pernah bertukar jenis. Tiap rusuk adalah keping tengah dengan dua sayap.';

  @override
  String get stepFiveSlices => 'Tiga jenis putaran';

  @override
  String get stepFiveSlicesBody =>
      'Putaran luar memutar satu sisi. Putaran lebar memutar sisi bersama lapisan di belakangnya. Putaran irisan dalam hanya memutar lapisan di dalam: begitulah keping berpindah tanpa menyentuh bagian luar.';

  @override
  String get stepFiveCenterBar => 'Batang pusat';

  @override
  String get stepFiveCenterBarBody =>
      'Buat deret tiga keping pusat yang sama, geser masuk dengan lapisan dalam, putar atas, lalu kembalikan lapisannya: gerakan yang membawa batang juga mengembalikan pusat yang sudah jadi. Tiga batang membentuk satu pusat.';

  @override
  String get stepFiveCenterSwap => 'Tukar tanpa merusak';

  @override
  String get stepFiveCenterSwapBody =>
      'Untuk memindahkan satu keping pusat: putar irisan dalam, putar sisi atas, batalkan irisan, lalu kembalikan sisi atas. Pusat yang sudah jadi selalu kembali.';

  @override
  String get stepFiveEdgePair => 'Pasangkan sayap dengan rusuk tengah';

  @override
  String get stepFiveEdgePairBody =>
      'Sejajarkan satu sayap di samping rusuk tengahnya di depan, turunkan lapisan dalam, tukar masuk rusuk yang belum selesai dengan pemicu pendek, lalu kembalikan lapisan dalam.';

  @override
  String get stepFiveEdgeLast => 'Rusuk terakhir';

  @override
  String get stepFiveEdgeLastBody =>
      'Kalau tidak ada lagi rusuk bebas untuk ditukar, pakai lapisan, balik, lapisan: putaran lebar, pemicu pendek, dan putaran lebar kembali memasangkan rusuk terakhir tanpa merusak yang sudah jadi.';

  @override
  String get stepFiveAsThree => 'Sekarang menjadi 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Dengan pusat dan rusuk selesai, 5×5 berperilaku seperti 3×3 besar. Pakai hanya putaran luar dan maju lapis demi lapis: silang dan sudut putih, lapisan tengah, lalu lapisan kuning. 5×5 tidak punya PLL parity.';

  @override
  String get stepFiveEdgeParity => 'Tukar sayap rusuk terakhir';

  @override
  String get stepFiveEdgeParityBack => 'Rusuk rusak di belakang';

  @override
  String get stepFiveEdgeParityBody =>
      'Kadang rusuk terakhir punya dua sayap luar yang tertukar sehingga tampak terbalik: satu-satunya parity di 5×5. Pegang di depan lapisan atas dan lakukan sekali rumus lapisan dalam; semua yang lain kembali ke tempatnya.';

  @override
  String get stepSixPieces => 'Keping 6×6';

  @override
  String get stepSixPiecesBody =>
      'Seperti 4×4, 6×6 tidak punya pusat tetap: enam belas keping pusat membentuk warna tiap sisi, jadi cek dulu urutan warna pada sudut. Tiap rusuk punya empat sayap: dua luar dan dua dalam.';

  @override
  String get stepSixSlices => 'Memutar lapisan lebih dalam';

  @override
  String get stepSixSlicesBody =>
      'Putaran lebar bisa memindahkan dua atau tiga lapisan dari satu sisi. Irisan dalam di lapisan kedua atau ketiga adalah alat untuk pusat dan rusuk.';

  @override
  String get stepSixCenterBar => 'Batang berisi empat';

  @override
  String get stepSixCenterBarBody =>
      'Buat deret empat keping pusat yang sama dan geser berdampingan dengan putaran lapisan dalam, batalkan tiap lapisan, sampai sisi itu menjadi satu blok 4×4 berwarna sama.';

  @override
  String get stepSixCenterSwap => 'Satu keping setiap kali';

  @override
  String get stepSixCenterSwapBody =>
      'Putar lapisan ketiga, putar atas, batalkan, putar balik: satu keping pusat berpindah dan pusat yang sudah jadi kembali. Pakai ini untuk dua pusat terakhir saat tidak ada batang yang pas.';

  @override
  String get stepSixEdgePair => 'Empat keping, satu rusuk';

  @override
  String get stepSixEdgePairBody =>
      'Kumpulkan empat sayap satu rusuk di depan dengan lapisan lebar yang dalam, tukar masuk rusuk yang belum selesai dengan pemicu pendek, lalu putar lapisan lebar kembali.';

  @override
  String get stepSixEdgeLast => 'Rusuk terakhir';

  @override
  String get stepSixEdgeLastBody =>
      'Pasangkan rusuk terakhir dengan pemicu pendek di antara putaran lebar yang dalam dan pembatalannya, agar rusuk yang sudah jadi tetap berpasangan. Jangan pernah merusak rusuk jadi untuk membebaskan keping.';

  @override
  String get stepSixAsThree => 'Sekarang menjadi 3×3';

  @override
  String get stepSixAsThreeBody =>
      'Dengan pusat 4×4 dan rusuk berpasangan, selesaikan 6×6 seperti 3×3, lapis demi lapis, hanya dengan putaran luar. Satu rusuk terbalik atau dua tertukar di akhir adalah parity, bukan kesalahan.';

  @override
  String get stepSixOllParity => 'Satu rusuk terbalik';

  @override
  String get stepSixOllParityBody =>
      'Satu rusuk yang tampak terbalik di lapisan terakhir adalah parity. Pegang di depan lapisan atas dan lakukan perbaikan panjang: keempat sayapnya dibalik, rusuk atas kiri dan kanan ikut tertukar, dan dua lapisan pertama tidak tersentuh.';

  @override
  String get stepSixPllParity => 'Dua rusuk tertukar';

  @override
  String get stepSixPllParityBody =>
      'Jika di akhir dua rusuk tampak tertukar, pegang keduanya di depan dan belakang lapisan atas lalu lakukan perbaikan pendek dengan putaran ganda di dalam: keempat sayap kedua rusuk bertukar tempat.';

  @override
  String get stepSixWingRule => 'Empat sayap atau dua?';

  @override
  String get stepSixWingRuleBody =>
      'Rusuk 6×6 terdiri dari 4 sayap. Sebelum memperbaiki rusuk yang tampak terbalik, lihat baik-baik: jika keempat sayap terbalik, pakai OLL parity 3 lapisan yang biasa; jika hanya 2 sayap dalam yang terbalik, pakai parity sayap dalam. Kubus menunjukkan kasus sayap dalam.';

  @override
  String get stepSixInnerWingParity => 'Dua sayap dalam terbalik';

  @override
  String get stepSixInnerWingParityBody =>
      'Di sini sayap luar rusuk atas depan sudah benar dan hanya 2 sayap dalam yang terbalik. Pegang rusuk itu di depan lapisan atas dan putar hanya irisan ketiga (3R, 3L): sayap dalam kembali benar dan bagian kubus lainnya tetap terpecahkan.';

  @override
  String get stageTwoFirstLayer => 'Bangun lapisan bawah';

  @override
  String get stageTwoTopColor => 'Buat sisi atas satu warna';

  @override
  String get stageTwoFinish => 'Selesaikan sudut-sudutnya';

  @override
  String get explainTwoFirstLayer =>
      'Lengkapi lapisan bawah: keempat sudutnya cocok satu sama lain dan dengan warna sampingnya.';

  @override
  String get explainTwoTopColor =>
      'Putar sampai keempat stiker atas berwarna sama, tanpa merusak lapisan bawah.';

  @override
  String get explainTwoFinish =>
      'Pindahkan sudut terakhir ke tempatnya untuk menyelesaikan kubus.';

  @override
  String get tabSolve => 'Pecahkan';

  @override
  String get tabScan => 'Pindai';

  @override
  String get tabAcademy => 'Akademi';

  @override
  String get tabTrain => 'Latihan';

  @override
  String get openCubeSolver => 'Buka Kubus 3D & Pemecah';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Latihan';

  @override
  String get trainSubtitle => 'Asah kemampuanmu setiap hari.';

  @override
  String get settings => 'Pengaturan';

  @override
  String get settingsSoundHaptics => 'Suara & getaran';

  @override
  String get settingsSoundHapticsDesc =>
      'Klik dan getaran saat kamu memutar kubus.';

  @override
  String get settingsAnimationSpeed => 'Kecepatan animasi bawaan';

  @override
  String get settingsAnimationSpeedDesc =>
      'Seberapa cepat kubus berputar saat gerakan diputar.';

  @override
  String get settingsResetProgress => 'Atur ulang progres';

  @override
  String get settingsResetProgressDesc =>
      'Hapus pelajaran Akademi yang selesai dan streak harianmu.';

  @override
  String get resetProgressTitle => 'Atur ulang semua progres?';

  @override
  String get resetProgressBody =>
      'Pelajaran yang selesai dan streak harianmu akan dihapus. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get resetProgressDone => 'Progres diatur ulang.';

  @override
  String get cancel => 'Batal';

  @override
  String get settingsPrivacyAds => 'Privasi & iklan';

  @override
  String get settingsPrivacyAdsDesc =>
      'Tinjau atau ubah pilihan persetujuan iklan Anda.';

  @override
  String get playbackPrevious => 'Sebelumnya';

  @override
  String get playbackNext => 'Berikutnya';

  @override
  String fastSolveMoves(int count) {
    return 'Selesai dalam $count gerakan!';
  }

  @override
  String get feedbackTitle => 'Bentuk Versi Berikutnya';

  @override
  String get feedbackBody =>
      'Ingin menyarankan fitur atau ikut menentukan versi CubeMentor berikutnya? Kirim email ke:';

  @override
  String get feedbackEmailCopied =>
      'Aplikasi email tidak ditemukan, jadi alamatnya kami salin ke papan klip.';

  @override
  String get adWatchToUnlock => 'Tonton iklan';

  @override
  String get adLoading => 'Memuat video singkat…';

  @override
  String get adRewardNotEarned =>
      'Tonton video sampai selesai untuk membukanya.';

  @override
  String get adUnavailableFreePass =>
      'Tidak ada video saat ini — dibuka gratis kali ini.';

  @override
  String get settingsPrivacyAdsError =>
      'Tidak dapat membuka opsi privasi. Coba lagi nanti.';

  @override
  String get celebrateAnon => 'Hebat!';

  @override
  String get celebrateCubeSolved => 'Kubus selesai!';

  @override
  String get celebrateDailyDone => 'Tantangan harian selesai!';

  @override
  String fastSolveRatio(int count, int limit) {
    return '$count / $limit gerakan';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    return 'Setiap acakan bisa diselesaikan dalam $limit gerakan atau kurang';
  }

  @override
  String get patternsNotNow => 'Nanti saja';

  @override
  String get settingsColorScheme => 'Skema warna kubus';

  @override
  String get colorSchemeWestern => 'Barat';

  @override
  String get colorSchemeJapanese => 'Jepang';

  @override
  String get colorSchemeWesternDesc =>
      'Putih berseberangan dengan kuning, biru dengan hijau';

  @override
  String get colorSchemeJapaneseDesc =>
      'Putih berseberangan dengan biru, kuning dengan hijau';

  @override
  String dailyYourTime(String time) {
    return 'Waktumu: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Kamu punya $seconds detik untuk memeriksa kubus. Ketuk untuk memulai hitung mundur.';
  }

  @override
  String get timerInspectTapReady => 'Ketuk saat siap mulai memecahkan';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Inspeksi lewat $seconds detik, jadi jam mulai sendiri: penalti +2 detik';
  }

  @override
  String timerAvgOf(int count) {
    return 'Rata-rata $count';
  }

  @override
  String get timerAvgNote => 'Rata-rata membuang waktu terbaik dan terburuk';

  @override
  String get timerPbSub => 'Waktu terbaik';

  @override
  String get timerPlus2Caption => 'Penalti +2 detik';

  @override
  String get timerDnfCaption => 'Tidak selesai (DNF)';

  @override
  String get timerDeleteCaption => 'Hapus solve ini';

  @override
  String get patternBullsEye => 'Mata banteng';

  @override
  String get patternFramedCenter => 'Pusat berbingkai';

  @override
  String get patternBlockCheckerboard => 'Papan catur blok';

  @override
  String get patternCubeInCubeInCube => 'Kubus dalam kubus dalam kubus';

  @override
  String get patternUnionJack => 'Union Jack';

  @override
  String get patternKilt => 'Kilt';

  @override
  String get patternSixTs => 'Enam T';

  @override
  String get patternTwinPeaks => 'Puncak kembar';

  @override
  String get patternSpiral => 'Spiral';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Titik tengah';

  @override
  String get patternStripes => 'Garis-garis';

  @override
  String get patternAnaconda => 'Anakonda';

  @override
  String get patternZigzag => 'Zigzag';

  @override
  String get patternFourSpots => 'Empat titik';

  @override
  String get patternGreenMamba => 'Mamba hijau';

  @override
  String get patternPlusMinus => 'Plus minus';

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
  String get dailyStep1Title => 'Langkah 1: Acak kubusmu';

  @override
  String get dailyStep2Title => 'Langkah 2: Pecahkan kubusnya';

  @override
  String dailyPersonalBest(String time) {
    return 'Rekor pribadi: $time';
  }

  @override
  String get dailyRecentDays => 'Hari-hari terakhir';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Runtutan $count hari! Kamu luar biasa!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Kubus sudah teracak! Sekarang pecahkan';

  @override
  String get dailyCongratsTitle => 'Selamat!';

  @override
  String dailyCongratsBody(String time) {
    return 'Kamu memecahkan tantangan hari ini dalam $time.';
  }

  @override
  String get dailyCongratsDone => 'Kembali ke tantangan';

  @override
  String patternsSizeChip(String size, int count) {
    return '$size • $count pola';
  }

  @override
  String get doubleTurnBadge => 'Putaran ganda · 180°';

  @override
  String get homeAcademy => 'Akademi';

  @override
  String get homePatterns => 'Pola Keren';

  @override
  String get homePractice => 'Timer & Tantangan Harian';

  @override
  String get homeTapToPlay => 'Ketuk kubus untuk bermain 3D';

  @override
  String get homeScanSolveDesc => 'Kamera atau input manual';

  @override
  String get homeAcademyDesc => 'Pelajaran langkah demi langkah';

  @override
  String get homePatternsDesc => 'Pola 3D yang memukau';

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
  String get homeDailyAwaits => 'Tantangan hari ini menanti';

  @override
  String get scanChoiceSubtitle => 'Mau mulai dari mana?';

  @override
  String get scanChoiceCamera => 'Pindai dengan kamera';

  @override
  String get scanChoiceCameraDesc =>
      'Tunjukkan setiap sisi ke kamera dan dapatkan solusinya.';

  @override
  String get academyAllSizes => 'Semua ukuran';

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
  String get lessonStageNext => 'Berhasil!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Tahap $index dari $total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Contoh $index dari $total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Latihan $index dari $total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Langsung lanjut ke $lesson.';
  }

  @override
  String get lessonFreePractice => 'Latihan bebas';

  @override
  String freePracticeBanner(String topic) {
    return 'Berlatihlah bebas: selesaikan kubus dari awal sampai $topic!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Putar sisi berpusat $face sesuai arah panah. Pusatnya tetap di tempat; hanya kepingan di sekitarnya yang berpindah.';
  }

  @override
  String cueTrigger(String front) {
    return 'Gerakan tangan kanan, dengan $front menghadapmu: sisi kanan ke atas, atas ke kiri, sisi kanan ke bawah, atas kembali ke kanan.';
  }

  @override
  String get cueTriggerBack =>
      'Gerakan keenam berturut-turut mengembalikan kubus persis seperti semula. Enam adalah angka ajaib!';

  @override
  String cueSliceInner(String face) {
    return 'Putar hanya lapisan dalam di sebelah sisi $face. Sisi itu sendiri diam, jadi pusat-pusatnya terpisah.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Putaran lebar: sisi $face dan lapisan dalam di sebelahnya berputar bersama, seperti satu lapisan tebal.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Putar seluruh kubus sampai pusat $top di atas dan pusat $front menghadapmu.';
  }

  @override
  String get cueTurnTop =>
      'Putar hanya lapisan atas, sesuai panah, untuk menyiapkan algoritma berikutnya.';

  @override
  String get cueAlignTop =>
      'Gerakan terakhir: putar lapisan atas agar warnanya sejajar. Selesai!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'Rusuk $piece ada di lapisan atas. Putar bagian atas sampai rusuk itu tepat di atas pusat $center, lalu putar sisi itu dua kali untuk menurunkannya.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'Rusuk $piece tersangkut di lapisan tengah. Naikkan ke atas, sejajarkan di atas pusat $center, lalu turunkan.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'Rusuk $piece sudah di tempatnya tapi terbalik: putihnya menghadap samping. Keluarkan dan naikkan ke atas dengan putih menghadap atas, lalu turunkan di samping pusat $center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'Gaya CFOP: bagian bawah boleh diputar juga. Turunkan rusuk $piece dan putar bagian bawah agar sejajar dengan pusat $center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Putar bagian atas sampai sudut $piece tepat di atas tempatnya, di antara sisi $a dan $b. Ulangi gerakan tangan kanan sampai sudut itu masuk dengan arah yang benar.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'Sudut $piece ada di slotnya tapi terpelintir. Satu pemicu mengeluarkannya (sudut kuning masuk menggantikannya); terus ulangi di atas slot yang sama sampai ia masuk lagi dengan putih di bawah. Jangan memutar kubus untuk mengejarnya.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Putar bagian atas sampai rusuk $piece sejajar dengan pusat $a, lalu kirim ke bawah ke kanan, ke celah antara $a dan $b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Putar bagian atas sampai rusuk $piece sejajar dengan pusat $a, lalu kirim ke bawah ke kiri, ke celah antara $a dan $b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'Rusuk $piece ada di slotnya tapi terbalik. Masukkan rusuk kuning ke sana untuk mendorongnya ke atas, lalu masukkan lagi di antara $a dan $b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Garis kuning: putar bagian atas agar garisnya dari kiri ke kanan, tetap hadapkan $front kepadamu, lalu jalankan algoritma silang kuning.';
  }

  @override
  String cueYellowL(String front) {
    return 'Huruf L kuning: putar bagian atas agar L menunjuk ke belakang kiri, tetap hadapkan $front kepadamu, lalu jalankan algoritmanya. Ia menjadi garis.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Hanya pusatnya yang kuning: titik. Lakukan rumusnya sekali dengan $front menghadapmu untuk mendapat L. Titik bisa butuh tiga putaran, jadi lanjutkan.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Putar bagian atas sampai rusuk $piece cocok dengan pusat $center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Dua rusuk yang cocok ada di belakang dan di kanan. Dengan $front menghadapmu, jalankan penukaran: rusuk depan dan kiri bertukar tempat.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Rusuk yang cocok saling berseberangan. Jalankan penukaran sekali dengan $front menghadapmu; setelah itu dua rusuk bersebelahan cocok.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'Sudut $piece sudah di tempatnya. Biarkan di depan kanan, dengan $front menghadapmu, lalu putar-gilirkan tiga sudut lainnya.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Belum ada sudut kuning di tempatnya. Lakukan satu putaran giliran dengan $front menghadapmu; setelah itu satu sudut sudah di tempatnya.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Putar sudut $piece di depan kanan: ulangi pemicu bawah berpasangan sampai kuningnya menghadap atas. Lapisan bawah tampak berantakan dulu; semuanya kembali di sudut terakhir!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Kali ini sudut $piece butuh empat gerakan. Teruskan: kuning selalu naik setelah dua atau empat.';
  }

  @override
  String get cueTwistNext =>
      'Putar hanya lapisan atas untuk membawa sudut terpelintir berikutnya ke depan kanan. Jangan putar seluruh kubus sekarang!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Pasangkan sudut $piece dengan rusuk $edge di atas, lalu masukkan pasangan itu ke celah antara $a dan $b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'Sudut $piece tersangkut di celahnya bersama rusuk yang salah. Keluarkan dulu ke atas, lalu pasangkan dan masukkan.';
  }

  @override
  String cueOllSune(String front) {
    return 'Dengan $front menghadapmu, jalankan Sune untuk memutar sudut kuning ke atas.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Kali ini satu Sune belum cukup. Putar bagian atas dan jalankan Sune lagi, dengan $front menghadapmu.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Dua sudut perlu bertukar. Biarkan pasangan yang cocok (\"lampu depan\") di kiri, $front menghadapmu, lalu jalankan T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Sudut-sudutnya sudah beres. Biarkan rusuk $piece di belakang dan putar-gilirkan tiga rusuk lainnya dengan U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'Belum ada rusuk atas yang cocok dengan pusatnya. Jalankan U-perm sekali dari sisi mana pun; setelah itu satu rusuk cocok.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Dua sudut atas yang bersebelahan perlu bertukar. Biarkan pasangan yang cocok di kiri, $front menghadapmu, lalu jalankan penukaran.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Dua sudut yang harus ditukar letaknya diagonal. Jalankan penukaran diagonal dengan $front menghadapmu.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Kembalikan keping pusat $color yang nyasar dengan siklus-3 pusat: lapisan, atas, lapisan, lalu semuanya kembali.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Satu batang penuh keping pusat $color ada di sisi yang salah. Angkat dengan lapisan dalam, putar bagian atas, lalu kembalikan ke tempatnya.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Pasangkan dua keping rusuk $piece: sejajarkan, putar lapisan, tukar masuk rusuk yang belum berpasangan dengan gerakan tangan kanan, lalu kembalikan lapisannya.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Rusuk terakhir: pasangkan rusuk $piece dengan algoritma dua rusuk terakhir, yang menjaga semua rusuk yang sudah jadi tetap utuh.';
  }

  @override
  String cueParityOll(String front) {
    return 'OLL parity: satu rusuk atas terbalik, hal yang tak pernah terjadi di 3×3. Pegang di depan, dengan $front menghadapmu, dan lakukan perbaikan parity sebelum OLL biasa.';
  }

  @override
  String get cueParityPll =>
      'PLL parity: dua rusuk atas tertukar, hal yang tak pernah terjadi di 3×3. Pegang di depan dan belakang, lakukan tukaran parity, lalu luruskan lapisan atas.';

  @override
  String cueParityFive(String front) {
    return 'Parity rusuk: dua sayap luar dari satu rusuk tertukar, satu-satunya parity di 5×5. Pegang rusuk itu di depan, dengan $front menghadapmu, dan lakukan perbaikannya sekali.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Parity sayap dalam: hanya 2 sayap dalam dari rusuk atas yang terbalik. Pegang di depan, dengan $front menghadapmu, dan putar hanya irisan ketiga.';
  }

  @override
  String get wingRuleAllFour => 'Keempat sayap terbalik';

  @override
  String get wingRuleAllFourFix => 'OLL parity 3 lapisan (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Hanya 2 sayap dalam terbalik';

  @override
  String get wingRuleInnerTwoFix => 'Parity sayap dalam (3R)';

  @override
  String get onboardingSkip => 'Lewati';

  @override
  String get onboardingNext => 'Lanjut';

  @override
  String get onboardingStart => 'Mulai';

  @override
  String get onboardingWhatTitle => 'Kubusmu, beres dalam hitungan detik.';

  @override
  String get onboardingWhatBody =>
      'Selesaikan, pelajari, dan mainkan kubus 2×2 hingga 6×6.';

  @override
  String get onboardingScanTitle => 'Arahkan, pindai, beres!';

  @override
  String get onboardingScanBody => 'Arahkan kamera, ikuti solusi 3D-nya.';

  @override
  String get onboardingLearnTitle => 'Belajar di Akademi';

  @override
  String get onboardingLearnBody =>
      'Pelajaran singkat dari nol sampai kubus selesai.';

  @override
  String get scanChoiceManualDesc =>
      'Ketuk warna setiap sisi, stiker demi stiker.';

  @override
  String get scanChoiceManual => 'Masukkan warna secara manual';

  @override
  String get scanTryAgain => 'Coba lagi';

  @override
  String get scanEditManually => 'Perbaiki warna secara manual';

  @override
  String get crownExplain =>
      'Lapisan (layer) adalah satu irisan mendatar kubus: lapisan pertama adalah lapisan putih di bawah, yang kedua lapisan tengah, dan yang ketiga lapisan kuning di atas.';

  @override
  String get lessonObjectiveHeading => 'Misimu';

  @override
  String get dirRowTop => 'Baris atas sisi depan';

  @override
  String get dirRowBottom => 'Baris bawah sisi depan';

  @override
  String get dirColumnRight => 'Kolom kanan sisi depan';

  @override
  String get dirColumnLeft => 'Kolom kiri sisi depan';

  @override
  String get solveChoiceTitle => 'Bagaimana Anda ingin menyelesaikannya?';

  @override
  String get solveChoiceFastDesc => 'Solusi terpendek, gerakan demi gerakan.';

  @override
  String get solveChoiceGuidedDesc =>
      'Pelajari metode lapis demi lapis langkah demi langkah.';

  @override
  String get guidedSolvedTitle => 'Selesai!';

  @override
  String get guidedSolvedBody =>
      'Anda mengikuti setiap langkah dan menyelesaikan kubus.';

  @override
  String get solveAgain => 'Selesaikan lagi';

  @override
  String get backToHome => 'Kembali ke Beranda';

  @override
  String get dailyStatTime => 'Waktu hari ini';

  @override
  String get dailyStatBest => 'Rekor pribadi';

  @override
  String get dailyStatStreak => 'Runtutan saat ini';

  @override
  String get dailyStatBestStreak => 'Runtutan terbaik';

  @override
  String get privacyPolicyTitle => 'Kebijakan privasi';

  @override
  String get settingsPrivacyPolicyDesc =>
      'Apa yang disimpan CubeMentor dan apa yang digunakan iklan.';

  @override
  String get privacyIntro =>
      'CubeMentor bekerja tanpa akun dan tanpa server sendiri. Halaman ini menjelaskan apa yang tetap ada di perangkat Anda dan apa yang digunakan mitra iklan kami.';

  @override
  String get privacyDataTitle => 'Data Anda tetap di perangkat';

  @override
  String get privacyDataBody =>
      'Bahasa, pengaturan, kemajuan pelajaran, waktu penyelesaian, dan runtutan harian Anda hanya disimpan di perangkat ini. Kami tidak punya server, jadi kami tidak pernah menerimanya. Menghapus aplikasi akan menghapusnya.';

  @override
  String get privacyCameraTitle => 'Kamera';

  @override
  String get privacyCameraBody =>
      'Kamera hanya digunakan saat Anda memindai kubus. Gambar dianalisis di perangkat Anda untuk membaca warna stiker; tidak ada foto atau video yang disimpan atau dikirim.';

  @override
  String get privacyAdsTitle => 'Iklan';

  @override
  String get privacyAdsBody =>
      'Aplikasi ini menampilkan iklan dari Google AdMob. Google dapat menggunakan pengenal perangkat dan data interaksi iklan untuk menampilkan dan mengukur iklan, seperti dijelaskan dalam kebijakan privasi Google. Jika diwajibkan oleh hukum, Anda dimintai persetujuan terlebih dahulu dan dapat mengubahnya di Pengaturan.';

  @override
  String get privacyContactTitle => 'Kontak';

  @override
  String privacyContactBody(String email) {
    return 'Ada pertanyaan tentang privasi? Tulis kepada kami di $email.';
  }

  @override
  String get scanTurnLeftShort => 'Putar ke kiri';

  @override
  String get scanTurnRightShort => 'Putar ke kanan';

  @override
  String get scanTurnDownShort => 'Putar ke bawah';

  @override
  String get scanTurnUpShort => 'Putar ke atas';

  @override
  String get scanFlipCube => 'Balik kubusnya (180°)';

  @override
  String get scanHoldStill => 'Tahan, jangan bergerak…';

  @override
  String get scanCaptured => 'Terambil!';

  @override
  String get scanSameFace => 'Sisi ini sudah dipindai';

  @override
  String get scanPreviewBadge =>
      'Pratinjau · warna akhir diperiksa setelah 6 sisi';

  @override
  String get scanRescanThisFace => 'Pindai ulang sisi ini';

  @override
  String get scanStartOverTitle => 'Mulai dari awal?';

  @override
  String get scanStartOverBody =>
      'Ini menghapus ke-6 sisi yang sudah dipindai. Untuk memperbaiki satu sisi, cukup pindai ulang sisi itu.';

  @override
  String get scanZoomHint =>
      'Ketuk sisi untuk memperbesar dan memperbaiki warnanya';

  @override
  String get scanFaceEditorDone => 'Selesai';

  @override
  String get scanReportInaccurate => 'Laporkan pemindaian yang tidak akurat';

  @override
  String get scanReportSaved =>
      'Pemindaian disimpan di perangkat ini untuk membantu menyempurnakan pemindai.';

  @override
  String get scanReportCopy => 'Salin';

  @override
  String get scanReportCopied => 'Data pemindaian disalin';

  @override
  String get scanReportFailed => 'Pemindaian tidak bisa disimpan.';

  @override
  String get scanIssueInnerCenters =>
      'Beberapa stiker tengah tampak salah: setiap warna butuh jumlah tengah yang sama.';

  @override
  String get scanIssueEdges =>
      'Periksa stiker tepi yang berkedip: warnanya tidak cocok.';

  @override
  String solveTitle(int size) {
    return 'Selesaikan $size×$size';
  }

  @override
  String get resetView => 'Atur ulang tampilan';

  @override
  String get holdTitle => 'Pegang kubus seperti ini';

  @override
  String get holdFlipBack =>
      'Sisi terakhir yang kamu pindai adalah sisi bawah. Miringkan bagian atas ke arahmu sekali, agar sisi pertama yang kamu pindai menghadapmu lagi.';

  @override
  String get holdPromptScanned =>
      'Pegang kubus seperti saat memindai sisi pertama: sisi itu menghadapmu, dan sisi yang sama di atas.';

  @override
  String get holdReady => 'Siap, ayo selesaikan';

  @override
  String get timerNewScramble => 'Acakan baru';

  @override
  String get introDetailsToggle => 'Cara kerjanya';

  @override
  String get glossaryDaisy =>
      'Bunga = pusat kuning dengan empat rusuk putih di sekelilingnya, seperti bunga sungguhan.';

  @override
  String get glossaryPetal =>
      'Kelopak = salah satu rusuk putih itu, stiker putihnya menghadap atas.';

  @override
  String get glossarySune =>
      'Sune = nama algoritma pendek 7 gerakan yang memutar sudut atas sampai sisi atas kuning semua.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = algoritma yang menukar tempat kepingan atas; hurufnya memberi petunjuk bentuk pertukarannya.';

  @override
  String get glossaryHeadlights =>
      'Lampu depan = dua stiker sewarna berdampingan di satu sisi lapisan atas, seperti dua lampu mobil.';

  @override
  String get glossaryParity =>
      'Parity = kasus yang tidak pernah ada di 3×3, misalnya satu rusuk terbalik. Itu bukan kesalahanmu: satu algoritma khusus memperbaikinya.';

  @override
  String get glossaryOllPll =>
      'OLL = buat sisi atas kuning semua. PLL = lalu pindahkan kepingan atas ke tempatnya.';

  @override
  String get glossaryF2l =>
      'F2L = dua lapisan pertama: setiap sudut putih masuk bersama rusuk tengahnya.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Gerakan $current / $total';
  }

  @override
  String get patternSuperflipSub => 'Semua rusuk terbalik';

  @override
  String get settingsDailyReminder => 'Pengingat harian';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Pengingat pukul $time jika tantangan hari ini belum selesai';
  }

  @override
  String reminderEnabled(String time) {
    return 'Pengingat disetel pukul $time setiap hari';
  }

  @override
  String get reminderPermissionDenied =>
      'Notifikasi diblokir. Izinkan untuk CubeMentor di pengaturan ponsel agar pengingat bisa muncul.';

  @override
  String get reminderChannelName => 'Pengingat tantangan harian';

  @override
  String get reminderNotificationTitle => 'Tantangan harianmu sudah menunggu';

  @override
  String get reminderNotificationBody =>
      'Acakan baru sudah siap. Beberapa menit saja menjaga runtutanmu!';

  @override
  String dailyReminderOffer(String time) {
    return 'Mau diingatkan pukul $time untuk tantangan besok?';
  }

  @override
  String get dailyReminderOfferAction => 'Ingatkan saya';

  @override
  String get privacyRemindersTitle => 'Pengingat';

  @override
  String get privacyRemindersBody =>
      'Pengingat harian nonaktif kecuali kamu menyalakannya. Pengingat dijadwalkan oleh sistem di perangkatmu; tidak ada yang dikirim ke kami atau pihak lain. Kamu bisa mematikannya kapan saja di Pengaturan.';

  @override
  String get privacyDiagnosticsTitle => 'Laporan error';

  @override
  String get privacyDiagnosticsBody =>
      'Aplikasi ini tidak punya layanan pelaporan error sendiri. Jika kamu mengizinkan ponsel berbagi data penggunaan dan diagnostik dengan Google, Google Play dapat menerima laporan error dan kinerja sesuai kebijakannya sendiri; kami hanya melihatnya sebagai statistik gabungan.';

  @override
  String get patternPlaySteps => 'Putar langkah demi langkah';

  @override
  String get patternPreviewHint =>
      'Geser untuk memutar pola dan melihat semua sisinya';

  @override
  String get scanPaintHint =>
      'Pilih warna di bawah, lalu ketuk stiker untuk mewarnainya · Tekan lama sebuah sisi untuk melihatnya lebih dekat';

  @override
  String get scanFaceEditorHint =>
      'Ketuk stiker untuk mewarnainya · Strip di sekelilingnya menunjukkan sisi-sisi tetangga';

  @override
  String get scanFriendlyRetry =>
      'Hasilnya kurang tepat? Tidak apa-apa, coba pindai lagi';

  @override
  String get scanScanAgain => 'Pindai lagi';

  @override
  String get solveSomethingWrong => 'Ada yang salah?';

  @override
  String get solveRescanBody =>
      'Sudah mulai lalu ada yang teracak? Pindai ulang sekarang dan kamu akan mendapat solusi yang lebih pendek!';

  @override
  String get solveRescanNow => 'Pindai ulang sekarang';

  @override
  String get solveKeepGoing => 'Lanjutkan';

  @override
  String solvedInMoves(int count) {
    return 'Selesai dalam $count gerakan!';
  }

  @override
  String patternDoneInMoves(int count) {
    return 'Pola jadi dalam $count gerakan!';
  }

  @override
  String get patternDoneBody =>
      'Indah! Putar kubusmu dan kagumi dari setiap sisi.';

  @override
  String get solvedCelebrationBody =>
      'Kerja bagus! Setiap sisi kembali satu warna.';

  @override
  String get celebrationContinue => 'Keren!';

  @override
  String get homePlay3d => 'Main 3D';

  @override
  String get infoMore => 'Info lengkap';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membuka $count pelajaran & pola gratis lagi…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Atas: $top · Depan: $front';
  }

  @override
  String get chunkTopTurn => 'Putar lapisan atas';

  @override
  String get chunkCubeTurn => 'Putar seluruh kubus';

  @override
  String get chunkRightTrigger => 'Kait kanan';

  @override
  String get chunkLeftTrigger => 'Kait kiri';

  @override
  String get chunkDownTrigger => 'Pemutar sudut';

  @override
  String get chunkTuckIn => 'Masukkan';

  @override
  String get chunkHalfTurn => 'Putaran ganda';

  @override
  String get chunkYellowCross => 'Pembuat silang';

  @override
  String get chunkSune => 'Putaran ikan';

  @override
  String get chunkEdgeSwap => 'Penukar rusuk';

  @override
  String get chunkCornerCycle => 'Komidi sudut';

  @override
  String get chunkEdgeRight => 'Geser ke kanan';

  @override
  String get chunkEdgeLeft => 'Geser ke kiri';

  @override
  String get chunkTPerm => 'Saklar T';

  @override
  String get chunkUPerm => 'Komidi rusuk';

  @override
  String get chunkYPerm => 'Lompat diagonal';

  @override
  String get chunkCenterCycle => 'Acak center';

  @override
  String get chunkCenterBar => 'Geser batang';

  @override
  String get chunkEdgePair => 'Ritsleting rusuk';

  @override
  String get chunkEdgeLast => 'Ritsleting terakhir';

  @override
  String get chunkParity => 'Perbaikan rusuk terbalik';

  @override
  String get chunkPllParity => 'Perbaikan tukar rusuk';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index dari $count';
  }

  @override
  String get capCubeTurn =>
      'Putar seluruh kubus sesuai panah: lapisannya tetap seperti semula.';

  @override
  String get capTopTurn =>
      'Putar hanya lapisan atas untuk menyiapkan gerakan berikutnya.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Putar hanya bagian atas sampai edge $piece tepat di atas center $center.';
  }

  @override
  String capCrossDrop(String center) {
    return 'Putar sisi $center dua kali: edge turun di samping center putih.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Salah tempat! Putar sisi itu dua kali untuk mengangkat edge $piece ke atas.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Angkat edge $piece ke atas: sisi naik, atas berputar, sisi turun lagi.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'Edge $piece terbalik. Putar depan sekali untuk mengeluarkannya.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Putar hanya bagian atas sampai rusuk $piece ada di kanan atas, stiker putihnya menghadap kanan.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Putar sisi kanan ke bawah: rusuk pindah ke samping center $center.';
  }

  @override
  String get capCrossSideIn =>
      'Putar depan sekali: rusuk masuk, putih menghadap bawah.';

  @override
  String get capCrossSideRestore =>
      'Putar sisi kanan kembali ke atas agar keping yang sudah dipasang kembali ke tempatnya.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Putar hanya bagian atas sampai sudut $piece di atas slotnya, di antara $a dan $b.';
  }

  @override
  String get capCornerTuck =>
      'Masukkan: sisi kanan naik, atas menyingkir, sisi kanan turun. Putih berakhir di bawah.';

  @override
  String get capCornerRepeat =>
      'Trigger yang sama lagi: setiap kali sudutnya berputar sedikit. Biarkan slotnya di depan kanan.';

  @override
  String capCornerPop(String piece) {
    return 'Sudut $piece tersangkut di slotnya. Trigger pertama ini mengeluarkannya ke atas.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Trigger terakhir: sudut $piece masuk dengan putih menghadap ke bawah!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Putar hanya bagian atas sampai warna depan edge $piece cocok dengan center $center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Bagian 1: jauhkan edge $piece dan angkat sudut slot ke atas.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Bagian 2: turunkan lagi sudutnya, dan edge masuk ke slot $a-$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'Edge $piece tersangkut di slotnya. Masukkan edge mana saja dari atas untuk mendorongnya keluar.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Sekarang edge $piece di atas: sejajarkan dan masukkan seperti tadi.';
  }

  @override
  String get capYellowAimL =>
      'Putar hanya bagian atas agar L kuning menunjuk ke belakang kiri.';

  @override
  String get capYellowAimLine =>
      'Putar hanya bagian atas agar garis kuning membentang dari kiri ke kanan.';

  @override
  String get capYellowDot =>
      'Titik: hanya center kuning. Satu putaran mengubahnya jadi L.';

  @override
  String get capYellowL => 'Bentuk L: putaran ini mengubahnya jadi garis.';

  @override
  String get capYellowLine =>
      'Garis: satu putaran terakhir dan silang kuning selesai!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Putar hanya bagian atas sampai dua edge cocok, seperti edge $piece dengan $center. Dua cocok, hore!';
  }

  @override
  String get capEdgesSwap =>
      'Edge belakang dan kanan sudah cocok: tukar edge menukar yang depan dan kiri.';

  @override
  String get capEdgesOpposite =>
      'Hanya edge yang berseberangan yang cocok. Tukar sekali dari sini, lalu dua yang bersebelahan akan cocok.';

  @override
  String capCornersHome(String piece) {
    return 'Sudut $piece sudah di tempatnya. Biarkan di depan kanan selagi tiga lainnya berpindah.';
  }

  @override
  String get capCornersNone =>
      'Belum ada sudut kuning di tempatnya. Satu putaran dari sini menempatkan satu.';

  @override
  String capTwist(String piece) {
    return 'Trigger bawah, dua kali: sudut $piece berputar satu langkah. Ulangi berpasangan sampai kuning di atas.';
  }

  @override
  String get capTwistKeepGoing =>
      'Terus! Bagian bawah terlihat berantakan sekarang; nanti beres sendiri di sudut terakhir.';

  @override
  String get capTwistDone => 'Kuning di atas: sudut ini selesai!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'Edge $piece ada di bawah tapi di tempat yang salah. Angkat ke atas, sejajarkan di atas center $center, lalu turunkan.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'Rusuk $piece ada di atas, tapi putihnya menghadap samping. Bawa ke kanan atas, lalu kanan ke bawah, depan, kanan ke atas: ia masuk di samping center $center.';
  }

  @override
  String get stepCrossWrongSlot => 'Edge di tempat yang salah';

  @override
  String get stepCrossFlipped => 'Edge terbalik di tempatnya';

  @override
  String get stepCrossTopSide => 'Putih menghadap samping';

  @override
  String get stepCrossTopSideBody =>
      'Rusuk putih di atas yang stiker putihnya menghadap samping akan terbalik jika diputar dua kali. Sebagai gantinya, pegang center warna lainnya di depan dan putar atas sampai rusuk ada di kanan atas, putih menghadap kanan. Lalu putar sisi kanan ke bawah, putar depan sekali, dan putar sisi kanan kembali ke atas.';

  @override
  String get stepCornersFacing => 'Putih menghadap kamu';

  @override
  String get stepCornersStuck => 'Sudut tersangkut di bawah';

  @override
  String get stepMiddleStuck => 'Edge tersangkut di slotnya';

  @override
  String get stepYellowLine => 'Kasus: garis';

  @override
  String get stepYellowL => 'Kasus: bentuk L';

  @override
  String get stepYellowDot => 'Kasus: titik';

  @override
  String get stepEdgesAdjacent => 'Dua bersebelahan cocok';

  @override
  String get stepEdgesOpposite => 'Edge berseberangan cocok';

  @override
  String get stepCornersTwice => 'Putar sudut dua kali';

  @override
  String get stepCornersNoneHome => 'Belum ada sudut di tempat';

  @override
  String get stepTwistMore => 'Sudut yang butuh empat';

  @override
  String get stepTwoSuneTwice => 'Satu sudut di atas, versi cermin';

  @override
  String get lessonChallengeTitle => 'Tantangan kubus asli';

  @override
  String lessonChallenge(String stage) {
    return 'Acak kubusmu sendiri dan selesaikan sampai “$stage” 5 kali sebelum pelajaran berikutnya!';
  }

  @override
  String get lessonChallengeIntro =>
      'Ambil kubusmu dan coba setiap gerakan dari pelajaran ini 5 kali, sampai tanganmu hafal.';

  @override
  String get lessonChallengeScan => 'Pindai kubus asliku';

  @override
  String get lessonChallengeOnScreen => 'Kubus acak di layar';

  @override
  String get lessonShowWord => 'Tampilkan kata-kata baru';

  @override
  String get introAlgorithmsHeading => 'Algoritma di pelajaran ini';

  @override
  String get lessonReplay => 'Ulangi pelajaran';

  @override
  String get cubeSecretsTitle => 'Rahasia Kubus';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ditemukan',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Setiap video yang kamu tonton sampai habis di CubeMentor membuka satu rahasia kubus baru. Berapa banyak yang akan kamu temukan?';

  @override
  String get cubeSecretsCompare =>
      'Bandingkan dengan temanmu — mungkin mereka sudah menemukan lebih banyak rahasia, dan kamu bisa mengintip punya mereka!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Rahasia #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Rahasia berikutnya: #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'Ada rahasia baru yang tersembunyi di sini, menunggu untuk dibuka.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Tonton video untuk membuka Rahasia #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Rahasia Terbuka! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Keren! Berkat menonton, kamu baru saja membuka rahasia kubus yang baru!';

  @override
  String get cubeSecretsAwesome => 'Keren!';

  @override
  String get cubeSecretsNoVideo =>
      'Belum ada video yang tersedia. Coba lagi sebentar lagi!';

  @override
  String get cubeSecretsAllFound =>
      'Untuk saat ini kamu sudah menemukan semua rahasia. Terus putar kubusmu!';

  @override
  String get cubeSecret1 =>
      'Kubus 3×3 bisa diacak dengan 43.252.003.274.489.856.000 cara berbeda. Melihat satu acakan per detik akan butuh sekitar 1,4 triliun tahun: kira-kira 100 kali usia alam semesta!';

  @override
  String get cubeSecret2 =>
      'Setiap 3×3 yang teracak bisa diselesaikan dalam 20 gerakan atau kurang. Pembuktiannya pada 2010 butuh komputer sumbangan Google dan sekitar 35 tahun waktu komputasi!';

  @override
  String get cubeSecret3 =>
      'Pada 2024, robot buatan insinyur Mitsubishi Electric menyelesaikan kubus dalam 0,305 detik: kira-kira selama kamu berkedip!';

  @override
  String get cubeSecret4 =>
      'Ernő Rubik, penemu kubus ini, butuh lebih dari sebulan untuk menyelesaikan teka-tekinya sendiri pertama kali.';

  @override
  String get cubeSecret5 =>
      'Ulangi urutan gerakan apa pun terus-menerus, dan kubus pasti kembali ke keadaan selesai. Urutan terpanjang paling banyak butuh 1.260 pengulangan!';

  @override
  String get cubeSecret6 =>
      'Para cuber blindfold terbaik menghafal lebih dari 60 kubus teracak, memakai penutup mata, lalu menyelesaikan semuanya dalam waktu kurang dari satu jam.';

  @override
  String get cubeSecret7 =>
      'Bongkar sebuah kubus lalu pasang lagi kepingannya secara acak: hanya 1 dari 12 kemungkinan kubus itu masih bisa diselesaikan.';

  @override
  String get cubeSecret8 =>
      'Hanya sekitar 490 juta posisi yang benar-benar butuh 20 gerakan. Dari 43 kuintiliun, itu kira-kira 1 dari 90 miliar!';

  @override
  String get cubeSecret9 =>
      'Pada 2019, tangan robot yang dilatih OpenAI belajar menyelesaikan kubus dengan satu tangan, bahkan saat memakai sarung tangan karet atau disodok boneka jerapah!';

  @override
  String get cubeSecret10 =>
      'Pada 1981, Patrick Bossert yang berusia 12 tahun menulis buku cara menyelesaikan kubus, dan bukunya terjual lebih dari satu juta eksemplar!';

  @override
  String get cubeSecret11 =>
      'Lakukan R U R\' U\' enam kali berturut-turut, dan kubusmu kembali persis ke posisi awal. Coba sekarang!';

  @override
  String get cubeSecret12 =>
      'Pada 2019, AI bernama DeepCubeA belajar sendiri menyelesaikan kubus tanpa petunjuk manusia, dan sering menemukan solusi terpendek yang mungkin.';

  @override
  String get cubeSecret13 =>
      'Pada 2023, Max Park menyelesaikan 3×3 dalam 3,13 detik di kompetisi resmi. Para cuber terbaik kini hanya butuh sekitar 3 detik!';

  @override
  String get cubeSecret14 =>
      'Pada \"superflip\", semua rusuk terbalik sementara bagian lain tampak selesai. Pada 1995, inilah posisi pertama yang terbukti butuh 20 gerakan penuh.';

  @override
  String get cubeSecret15 =>
      'Pada 2015, Lucas Etter yang berusia 14 tahun menjadi orang pertama yang menyelesaikan kubus di bawah 5 detik dalam kompetisi: 4,90!';

  @override
  String get cubeSecret16 =>
      'Masterpiece Cube, dibuat pada 1995 dari emas asli dan batu permata 185 karat, ditaksir bernilai 1,5 juta dolar.';

  @override
  String get cubeSecret17 =>
      'Pada 1981, matematikawan baru bisa membuktikan bahwa setiap kubus dapat diselesaikan dalam 52 gerakan. Butuh hampir 30 tahun lagi untuk menurunkannya menjadi 20.';

  @override
  String get cubeSecret18 =>
      'Pada 2014, CubeStormer 3, robot dari balok LEGO dan sebuah ponsel pintar, menyelesaikan kubus dalam 3,253 detik.';

  @override
  String get cubeSecret19 =>
      'Pada 2017, pembuat puzzle asal Prancis Grégoire Pfennig membangun kubus 33×33×33 yang benar-benar berfungsi, dengan lebih dari 6.000 keping!';

  @override
  String get cubeSecret20 =>
      'Ernő Rubik membuat kubus pertama pada 1974 dari kayu, untuk membantu mahasiswa desainnya memahami gerak benda dalam 3D.';

  @override
  String get cubeSecret21 =>
      'Kejuaraan Dunia pertama, di Budapest pada 1982, dimenangkan dengan waktu 22,95 detik. Kini ribuan anak bisa lebih cepat dari itu.';

  @override
  String get cubeSecret22 =>
      'Ada cuber yang menyelesaikan kubus di dalam air dengan sekali tarikan napas, dan Guinness World Records mencatat siapa yang terbanyak.';

  @override
  String get cubeSecret23 =>
      'Cuber Tiongkok Que Jianyu mencetak rekor dunia Guinness dengan menyelesaikan tiga kubus sambil melakukan juggling dengan kubus-kubus itu!';

  @override
  String get cubeSecret24 =>
      'Tony Fisher membuat 3×3 raksasa yang setiap sisinya lebih dari 1,5 meter, dan kubus itu benar-benar bisa diputar!';

  @override
  String get cubeSecret25 =>
      'Menyelesaikan kubus dengan kaki adalah nomor lomba resmi hingga 2019, dan yang terbaik selesai dalam waktu kurang dari 20 detik!';

  @override
  String get cubeSecret26 =>
      'Jika seseorang memuntir satu sudut saja di tempatnya, kubus tidak akan pernah bisa diselesaikan, sebanyak apa pun gerakan yang kamu coba.';

  @override
  String get cubeSecret27 =>
      'Pada 3×3, kamu tidak bisa menukar hanya dua keping tanpa mengubah yang lain: pertukaran selalu terjadi berpasangan.';

  @override
  String get cubeSecret28 =>
      'Dalam film \"The Pursuit of Happyness\" (2006), tokoh yang diperankan Will Smith membuat calon bosnya kagum dengan menyelesaikan kubus di dalam taksi.';

  @override
  String get cubeSecret29 =>
      'Dalam film Pixar WALL-E (2008), si robot kecil menunjukkan kubus kepada EVE, dan EVE menyelesaikannya dalam sekejap.';

  @override
  String get cubeSecret30 =>
      'Pada 2014, Google merayakan ulang tahun ke-40 kubus dengan Doodle yang benar-benar bisa diputar dan dimainkan.';

  @override
  String get cubeSecret31 =>
      'Jessica Fridrich, yang memopulerkan metode cepat paling terkenal, adalah profesor universitas yang meneliti pesan tersembunyi dalam gambar digital.';

  @override
  String get cubeSecret32 =>
      'Pada 1976, Terutoshi Ishige mematenkan kubus yang hampir sama di Jepang, hasil penemuannya sendiri.';

  @override
  String get cubeSecret33 =>
      'Pada 1972, sebelum 3×3 ada, Larry Nichols sudah mematenkan puzzle 2×2 yang kepingannya disatukan dengan magnet.';

  @override
  String get cubeSecret34 =>
      'Di nomor Fewest Moves, cuber diberi waktu satu jam, kertas, dan pena untuk mencari solusi sependek mungkin. Rekornya hanya 16 gerakan!';

  @override
  String get cubeSecret35 =>
      'Sebagian besar kubus yang diacak sembarang punya solusi terpendek tepat 18 gerakan.';

  @override
  String get cubeSecret36 =>
      'Jika hanya seperempat putaran yang dihitung, sehingga setengah putaran bernilai dua gerakan, setiap kubus bisa diselesaikan dalam 26 gerakan. Ini dibuktikan pada 2014.';

  @override
  String get cubeSecret37 =>
      'Kubus 4×4 punya sekitar 7,4 × 10^45 posisi: angka dengan 46 digit!';

  @override
  String get cubeSecret38 =>
      '7×7, kubus terbesar di kompetisi resmi, punya begitu banyak posisi sampai angkanya terdiri dari 161 digit.';

  @override
  String get cubeSecret39 =>
      'Pada 2013, Mats Valk menjadi orang pertama yang menembus 6 detik dalam kompetisi, dengan waktu 5,55.';

  @override
  String get cubeSecret40 =>
      'Pada 2018, Yusheng Du menyelesaikan kubus dalam 3,47 detik, dan rekor dunia itu bertahan hampir lima tahun.';

  @override
  String get cubeSecret41 =>
      'Rekor dunia 2×2 sudah turun di bawah setengah detik. Berkedip sedikit saja, kamu ketinggalan!';

  @override
  String get cubeSecret42 =>
      'Cuber blindfold terbaik menghafal dan menyelesaikan 3×3 dalam total kurang dari 15 detik, sudah termasuk menghafal!';

  @override
  String get cubeSecret43 =>
      'Cuber blindfold mengubah keping menjadi huruf, lalu huruf menjadi kata dan cerita lucu, supaya bisa mengingat seluruh acakan.';

  @override
  String get cubeSecret44 =>
      'Pada 2016, robot Sub1 Reloaded menjadi mesin pertama yang menyelesaikan kubus di bawah satu detik: 0,637!';

  @override
  String get cubeSecret45 =>
      'Pada 2018, dua mahasiswa MIT membuat robot yang menyelesaikan kubus dalam 0,38 detik.';

  @override
  String get cubeSecret46 =>
      'Oskar van Deventer merancang kubus 17×17×17 yang berfungsi pada 2011, dicetak keping demi keping dengan printer 3D.';

  @override
  String get cubeSecret47 =>
      'Jika gambar pada pusat juga harus benar, 3×3 punya posisi 2.048 kali lebih banyak daripada yang biasa.';

  @override
  String get cubeSecret48 =>
      'Megaminx punya 12 sisi dan sekitar 10^68 posisi: angka dengan 69 digit.';

  @override
  String get cubeSecret49 =>
      'Kubus 2×2 punya 3.674.160 posisi, dan semuanya bisa diselesaikan dalam 11 gerakan atau kurang.';

  @override
  String get cubeSecret50 =>
      'Matematikawan memakai kubus untuk mengajarkan \"teori grup\", cabang matematika tentang gerakan yang bisa digabungkan dan dibatalkan.';

  @override
  String get cubeSecret51 =>
      'Dari kubus yang sudah selesai ada 18 gerakan berbeda, dan setelah dua gerakan saja sudah ada 243 posisi berbeda.';

  @override
  String get cubeSecret52 =>
      'Membalik satu rusuk saja di tempatnya juga membuat 3×3 mustahil diselesaikan, sampai kamu membaliknya lagi.';

  @override
  String get cubeSecret53 =>
      '4×4 tidak punya pusat yang tetap. Karena itu kubus besar punya \"parity\": kasus aneh yang tidak mungkin terjadi pada 3×3.';

  @override
  String get cubeSecret54 =>
      'Pada 3×3, pusat tidak pernah bertukar tempat. Karena itu putih selalu berseberangan dengan kuning pada kubus standar.';

  @override
  String get cubeSecret55 =>
      'Dokumenter Netflix \"The Speed Cubers\" (2020) menceritakan persahabatan dua juara, Feliks Zemdegs dan Max Park.';

  @override
  String get cubeSecret56 =>
      'Cuber Australia Feliks Zemdegs berkali-kali memecahkan rekor dunia 3×3 sepanjang tahun 2010-an.';

  @override
  String get cubeSecret57 =>
      'Kubus ini pertama kali dijual di Hungaria pada 1977, dengan nama \"Kubus Ajaib\".';

  @override
  String get cubeSecret58 =>
      'Kubus ini mulai dijual di seluruh dunia pada 1980, dan ratusan juta telah terjual sejak itu: salah satu mainan terlaris sepanjang masa.';

  @override
  String get cubeSecret59 =>
      'Pada 1983, kubus ini bahkan membintangi kartun Sabtu paginya sendiri, sebagai kubus ajaib yang punya wajah.';

  @override
  String get cubeSecret60 =>
      'Kubus ini termasuk koleksi desain Museum of Modern Art di New York.';

  @override
  String get cubeSecret61 =>
      'World Cube Association, penyelenggara kompetisi resmi, didirikan pada 2004. Sejak itu ratusan ribu orang telah ikut bertanding.';

  @override
  String get cubeSecret62 =>
      'Kompetisi kubus resmi diadakan di lebih dari 100 negara.';

  @override
  String get cubeSecret63 =>
      'Para cuber tercepat melakukan lebih dari 10 putaran setiap detik saat menyelesaikan kubus.';

  @override
  String get cubeSecret64 =>
      'Cuber terbaik bisa menyelesaikan 3×3 dengan satu tangan saja dalam waktu kurang dari 7 detik.';

  @override
  String get cubeSecret65 =>
      'Metode cepat yang populer dinamai menurut penemunya: Roux dari Gilles Roux, dan ZZ dari Zbigniew Zborowski.';

  @override
  String get cubeSecret66 =>
      'Metode cepat CFOP punya 78 algoritma hanya untuk lapisan terakhir: 57 untuk OLL dan 21 untuk PLL.';

  @override
  String get cubeSecret67 =>
      'Metode pemula butuh sekitar 100 gerakan. Speedcuber yang memakai CFOP rata-rata hanya sekitar 55 sampai 60.';

  @override
  String get cubeSecret68 =>
      'Jessica Fridrich membagikan metode cepatnya di internet sejak 1997, dan sampai sekarang masih yang paling populer.';

  @override
  String get cubeSecret69 =>
      'Algoritma Dua Fase karya Herbert Kociemba dari 1992 menemukan solusi sekitar 20 gerakan untuk kubus apa pun dalam sekejap.';

  @override
  String get cubeSecret70 =>
      'Huruf yang dipakai cuber untuk gerakan, seperti R, U, dan F, berasal dari matematikawan David Singmaster sekitar 1980.';

  @override
  String get cubeSecret71 =>
      'Pola papan catur hanya butuh tiga gerakan: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Cuber memberi nama lucu pada algoritma favorit mereka, seperti Sune, Niklas, dan T-perm.';

  @override
  String get cubeSecret73 =>
      'Dalam kompetisi, kamu punya 15 detik untuk mengamati kubus sebelum waktu berjalan, tetapi tidak boleh memutarnya.';

  @override
  String get cubeSecret74 =>
      'Timer kompetisi mulai saat kamu mengangkat tangan dari bantalannya dan berhenti saat kedua tanganmu diletakkan kembali.';

  @override
  String get cubeSecret75 =>
      'Dalam \"rata-rata dari 5\", waktu terbaik dan terburuk dibuang, lalu tiga waktu di tengah dirata-ratakan.';

  @override
  String get cubeSecret76 =>
      'Sejak sekitar 2016, kebanyakan speedcube berisi magnet. Magnet membantu lapisan masuk pas ke tempatnya.';

  @override
  String get cubeSecret77 =>
      'Di balik tutup setiap pusat speedcube tersembunyi sekrup dan pegas, jadi kamu bisa mengencangkan atau melonggarkannya.';

  @override
  String get cubeSecret78 =>
      'Speedcuber memberi pelumas silikon khusus pada kubus mereka agar berputar lebih cepat dan lebih mulus.';

  @override
  String get cubeSecret79 =>
      'Kubus pintar dengan Bluetooth mengirim setiap putaranmu ke aplikasi di ponsel.';

  @override
  String get cubeSecret80 =>
      'Cuber cepat hampir tidak pernah memutar seluruh kubus. Mereka menjentik lapisan dengan \"finger trick\" yang cepat.';

  @override
  String get cubeSecret81 =>
      'Square-1 berubah bentuk saat diputar, jadi menyelesaikannya dimulai dengan mengembalikannya ke bentuk kubus.';

  @override
  String get cubeSecret82 =>
      'Clock adalah nomor lomba resmi tanpa sisi yang berputar: kamu memutar piringan dan menekan pin.';

  @override
  String get cubeSecret83 =>
      'Pyraminx adalah puzzle berbentuk piramida dengan 933.120 posisi, belum termasuk ujung-ujungnya yang mudah.';

  @override
  String get cubeSecret84 =>
      'Mirror Blocks adalah 3×3 yang semua sisinya berwarna sama. Kamu menyelesaikannya berdasarkan bentuk dan ukuran kepingnya.';

  @override
  String get cubeSecret85 =>
      'Void Cube adalah 3×3 tanpa pusat sama sekali: kamu bisa melihat tembus lewat lubang di setiap sisi.';

  @override
  String get cubeSecret86 =>
      'Pada Gear Cube, memutar satu sisi membuat roda-roda gigi kecil di seluruh puzzle ikut berputar.';

  @override
  String get cubeSecret87 =>
      'Floppy Cube adalah 3×3 yang dipipihkan menjadi satu lapisan, jadi cocok sekali sebagai puzzle putar pertama.';

  @override
  String get cubeSecret88 =>
      'Di Jepang banyak kubus memakai susunan warna lain: putih berseberangan dengan biru, bukan kuning.';

  @override
  String get cubeSecret89 =>
      'Seniman membuat potret raksasa dari ratusan kubus, memutar setiap kubus agar satu sisinya menjadi beberapa piksel gambar.';

  @override
  String get cubeSecret90 => 'Banyak rekor dunia kubus dicetak oleh remaja.';

  @override
  String get cubeSecret91 =>
      '2×2 sama sekali tidak punya pusat, jadi sudut mana pun bisa dianggap sebagai sudut yang diam di tempat.';

  @override
  String get cubeSecret92 =>
      '3×3 punya 26 keping yang terlihat: 8 sudut, 12 rusuk, dan 6 pusat.';

  @override
  String get cubeSecret93 =>
      'Sudut punya 3 stiker, rusuk punya 2, dan pusat hanya 1: total 54 stiker pada 3×3.';

  @override
  String get cubeSecret94 =>
      'Kubus asli di Hungaria bernama \"Bűvös kocka\", yang berarti \"Kubus Ajaib\" dalam bahasa Hungaria.';

  @override
  String get cubeSecret95 =>
      'Pada 2020, Ernő Rubik menulis buku berjudul \"Cubed\" tentang kisah penemuannya.';

  @override
  String get cubeSecret96 =>
      'Pyraminx, Megaminx, Square-1, dan Clock semuanya nomor lomba resmi, bersama kubus dari 2×2 sampai 7×7.';

  @override
  String get cubeSecret97 =>
      'Dalam kompetisi resmi, setiap acakan dibuat oleh komputer, jadi tak ada yang bisa berlatih dengan kubus yang sama sebelumnya.';

  @override
  String get cubeSecret98 =>
      '3×3 punya 6 warna, dan setiap warna punya sisi lawannya sendiri yang tidak pernah berubah.';

  @override
  String get cubeSecret99 =>
      'Cuber menyebut waktu terbaik mereka \"PB\", singkatan dari \"personal best\" atau rekor pribadi.';

  @override
  String get cubeSecret100 =>
      'Kamu bisa menyelesaikan kubus mulai dari sisi mana pun: warna pusat selalu menunjukkan tempat setiap keping.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count dari $total';
  }

  @override
  String get coachMessyBottom =>
      'Bagian bawah terlihat berantakan — terus saja, nanti beres sendiri!';

  @override
  String get coachYellowDone => 'Sisi kuning selesai!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Penyelesaian nyata $number dari $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Centang satu bintang tiap selesai sungguhan: $count/$total';
  }

  @override
  String get challengeAllDone => 'Kelima selesai! Kamu cuber sejati!';

  @override
  String get holdFlipYellowTitle => 'Balik kuning ke atas';

  @override
  String get holdFlipYellowBody =>
      'Putar seluruh kubus agar pusat kuning di atas dan putih di bawah. Pegang begini selama penyelesaian, sama seperti di Akademi.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Rahasia yang ditemukan';

  @override
  String get stepTwoFlip => 'Balik kubusnya';

  @override
  String get stepTwoFlipBody =>
      'Sisi putihmu sudah jadi! Balik kubusnya: putih di bawah, kuning di atas. Sekarang hitung sudut yang kuningnya menghadap atas: nol, satu, atau dua. Berikutnya ada satu gerakan seru yang membuat semuanya kuning.';

  @override
  String get stepCornersRight => 'Putih menghadap kanan';

  @override
  String get stepMiddleWrongSlot => 'Rusuk di slot yang salah';

  @override
  String get stepMiddleWrongSlotBody =>
      'Rusuk tanpa kuning bisa duduk di slot rusuk lain. Masukkan rusuk mana pun dari atas ke slot itu untuk mendorongnya ke atas, lalu sejajarkan dan masukkan ke tempatnya.';

  @override
  String get stepTwistThree => 'Tiga sudut terpuntir';

  @override
  String get stepTwistAll => 'Keempatnya terpuntir';

  @override
  String get stepF2lWhiteUp => 'Putih menghadap atas';

  @override
  String get stepF2lWhiteUpBody =>
      'Sudut dengan putih menghadap atas belum bisa masuk. Angkat slotnya, putar atas dua kali, lalu turunkan lagi: kini putih menghadap samping dan sudut serta rusuk menjadi pasangan. Lalu masukkan pasangannya.';

  @override
  String get stepF2lSplit => 'Sudut dan rusuk terpisah';

  @override
  String get stepF2lSplitBody =>
      'Jika sudut dan rusuknya terpisah di atas, satukan dulu sebelum dimasukkan. Gunakan slot kosong: angkat, putar atas untuk mendekatkan kedua keping, lalu turunkan. Setelah bersebelahan sebagai pasangan, masukkan.';

  @override
  String get stepF2lStuck => 'Keping tersangkut di slot';

  @override
  String get stepF2lStuckBody =>
      'Sudut atau rusuk yang tersangkut di slot, atau berpasangan dengan keping yang salah, harus dikeluarkan dulu. Angkat ke atas dengan gerakan masuk yang pendek, lalu pasangkan dan masukkan seperti pasangan lain.';

  @override
  String get stepOllNoneUp => 'Tak ada sudut kuning di atas';

  @override
  String get stepOllNoneUpBody =>
      'Tak ada sudut yang menunjukkan kuning di atas? Putar atas sampai sudut depan-kiri punya kuning menghadap kiri, lalu jalankan Sune. Hitung lagi dan atur untuk Sune berikutnya: satu sudut kuning-atas ditaruh di depan-kiri.';

  @override
  String get stepOllTwoUp => 'Dua sudut kuning di atas';

  @override
  String get stepOllTwoUpBody =>
      'Dua sudut menunjukkan kuning di atas? Putar atas sampai sudut depan-kiri punya kuning menghadapmu, lalu jalankan Sune. Hitung lagi dan ulangi; paling banyak tiga Sune.';

  @override
  String get stepPllDiagonal => 'Tanpa lampu depan';

  @override
  String get stepPllDiagonalBody =>
      'Tak ada lampu depan di sisi mana pun berarti dua sudut diagonal harus ditukar: lakukan Y-perm dari sisi mana saja. Lalu periksa rusuknya: jika belum beres, selesaikan dengan U-perm.';

  @override
  String get stepPllUTwice => 'Rusuk berputar terbalik';

  @override
  String get stepPllNoEdge => 'Tak ada rusuk yang cocok';

  @override
  String get stepBigCenterBar => 'Bangun sebuah pusat';

  @override
  String get stepBigCenterBarBody =>
      'Gabungkan dua keping pusat yang sama menjadi batang, geser ke sisinya dengan lapisan dalam, putar atas, lalu kembalikan lapisannya. Bangun satu pusat, lalu yang berseberangan, lalu empat di sekelilingnya.';

  @override
  String get stepLastTwoCenters => 'Dua pusat terakhir';

  @override
  String get stepLastTwoCentersBody =>
      'Saat tinggal dua pusat, tukar batang utuh di antara keduanya: naikkan batang dengan lapisan dalam, putar atas setengah putaran, lalu turunkan lagi. Empat pusat lainnya tetap jadi.';

  @override
  String get stepEdgeFlipped => 'Sayap terbalik';

  @override
  String get stepEdgeFlippedBody =>
      'Kadang sayap yang cocok terbalik: warnanya menghadap arah yang salah sehingga keduanya tak bisa menyatu. Balik dulu rusuk itu di tempat dengan Pembalik Sayap, lalu pasangkan seperti biasa: lapisan, tukar, lapisan kembali.';

  @override
  String get stepParityCorners => 'Dua sudut tertukar';

  @override
  String get stepParityCornersBody =>
      'Hanya dua sudut atas yang tampak tertukar dan tak ada yang lain? Itu juga PLL parity. Pegang di depan, lakukan perbaikan tukar rusuk, putar atas agar keduanya pindah ke kanan, lalu selesaikan dengan T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'Rusuk $piece ada di slot lapisan tengah yang salah. Masukkan rusuk mana pun dari atas ke slot itu untuk mendorongnya keluar, lalu sejajarkan dan masukkan di antara $a dan $b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Tak ada sudut kuning yang menghadap atas. Putar atas agar sudut depan-kiri menunjukkan kuningnya di kiri, dengan $front menghadapmu, lalu jalankan Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Dua sudut kuning menghadap atas. Putar atas agar sudut depan-kiri menunjukkan kuningnya ke arahmu, dengan $front menghadapmu, lalu jalankan Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Ketiga rusuk berputar ke arah yang salah. Pertahankan sisi yang sudah jadi di belakang dan jalankan U-perm sekali lagi.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'Sayap $piece terbalik dan belum bisa dipasangkan. Balik rusuk itu di tempat dengan Pembalik Sayap, lalu pasangkan: lapisan, tukar, lapisan kembali.';
  }

  @override
  String get cueParityCorners =>
      'PLL parity yang menyamar: hanya dua sudut tampak tertukar. Pegang di depan, lakukan perbaikan tukar rusuk, lalu selesaikan dengan putaran atas dan T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'Rusuk $piece ada di slot yang salah. Masukkan rusuk mana pun dari atas untuk mendorongnya keluar.';
  }

  @override
  String get chunkEdgeFlip => 'Pembalik Sayap';

  @override
  String get holdPillHint =>
      'Ketuk untuk memutar kubus 3D kembali ke tampilan ini';

  @override
  String get algorithmPractice => 'Latih algoritma';

  @override
  String get algorithmPracticeAgain => 'Latih lagi';

  @override
  String lessonExampleDone(int index) {
    return 'Contoh $index selesai — kerja bagus!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Latihan $index selesai — keren sekali!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Mengangkat sudut depan kanan lalu memasukkannya kembali: pola empat langkah yang menjadi dasar sebagian besar algoritma.';

  @override
  String get algoPurposeRightTrigger =>
      'Menurunkan sudut di atas slot depan kanan ke lapisan bawah; ulangi sampai posisinya benar.';

  @override
  String get algoPurposeLeftTrigger =>
      'Menurunkan sudut di atas slot depan kiri ke lapisan bawah; ulangi sampai posisinya benar.';

  @override
  String get algoPurposeDownTrigger =>
      'Memutar sudut atas depan kanan di tempat; ulangi sampai warna kuningnya menghadap ke atas.';

  @override
  String get algoPurposeEdgeRight =>
      'Memasukkan rusuk atas depan ke slot kanan lapisan tengah.';

  @override
  String get algoPurposeEdgeLeft =>
      'Memasukkan rusuk atas depan ke slot kiri lapisan tengah.';

  @override
  String get algoPurposeYellowCross =>
      'Membalik rusuk atas untuk mengubah titik, bentuk L, atau garis kuning menjadi silang kuning.';

  @override
  String get algoPurposeSune =>
      'Memutar tiga sudut atas sekaligus untuk menyelesaikan sisi kuning tanpa merusak lapisan di bawahnya.';

  @override
  String get algoPurposeEdgeSwap =>
      'Menukar rusuk atas depan dan kiri, sementara sisa silang kuning tetap di tempatnya.';

  @override
  String get algoPurposeCornerCycle =>
      'Memindahkan tiga sudut atas secara melingkar, sementara sudut depan kanan tetap diam.';

  @override
  String get algoPurposeTPerm =>
      'Menukar dua sudut atas yang bersebelahan (dan dua rusuk atas) tanpa merusak lapisan di bawahnya.';

  @override
  String get algoPurposeTPermTwo =>
      'Menukar dua sudut atas yang bersebelahan tanpa merusak lapisan bawah.';

  @override
  String get algoPurposeYPerm =>
      'Menukar dua sudut atas yang berseberangan diagonal (dan dua rusuk atas) tanpa merusak lapisan di bawahnya.';

  @override
  String get algoPurposeYPermTwo =>
      'Menukar dua sudut atas yang berseberangan diagonal tanpa merusak lapisan bawah.';

  @override
  String get algoPurposeUPerm =>
      'Memutar tiga rusuk atas secara melingkar, sementara keempat sudut tetap di tempatnya.';

  @override
  String get algoPurposeCenterBar =>
      'Menggeser satu baris keping pusat dari atas ke pusat depan, lalu mengembalikan irisannya.';

  @override
  String get algoPurposeCenterCycle =>
      'Memutar tiga keping pusat untuk memasukkan yang belum ada tanpa merusak pusat yang sudah jadi.';

  @override
  String get algoPurposeEdgePair =>
      'Menyatukan dua keping rusuk yang cocok menjadi satu rusuk lalu menyimpannya, pusat tetap utuh.';

  @override
  String get algoPurposeEdgeLast =>
      'Memasangkan dua rusuk terakhir sekaligus, sementara bagian pusat tetap terselesaikan.';

  @override
  String get algoPurposeEdgeFlip =>
      'Membalik rusuk depan kanan di tempat agar kepingnya bisa dipasangkan.';

  @override
  String get algoPurposeOllParity =>
      'Membalik satu rusuk atas saja, kasus yang tidak pernah terjadi di 3×3 (paritas OLL).';

  @override
  String get algoPurposeFiveParity =>
      'Memperbaiki rusuk 5×5 terakhir yang tidak mau berpasangan dengan menukar dua keping luarnya.';

  @override
  String get algoPurposePllParity =>
      'Menukar rusuk atas depan dan belakang, pertukaran yang mustahil di 3×3 (paritas PLL).';
}
