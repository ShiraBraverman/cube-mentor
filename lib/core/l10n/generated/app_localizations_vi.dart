// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'CubeMentor';

  @override
  String get homeTagline =>
      'Quét, giải và làm chủ mọi khối Rubik từ 2×2 đến 6×6.';

  @override
  String get chooseCubeSize => 'Chọn khối Rubik';

  @override
  String cubeSizeLabel(int size) {
    return '$size×$size';
  }

  @override
  String get cubeLevel2 => 'Nhập môn';

  @override
  String get cubeLevel3 => 'Cổ điển';

  @override
  String get cubeLevel4 => 'Nâng cao';

  @override
  String get cubeLevel5 => 'Chuyên gia';

  @override
  String get cubeLevel6 => 'Bậc thầy';

  @override
  String get carouselPrevious => 'Khối trước';

  @override
  String get carouselNext => 'Khối tiếp theo';

  @override
  String get chooseMode => 'Bạn muốn làm gì?';

  @override
  String get modePlayground => 'Sân chơi 3D';

  @override
  String get modePlaygroundDesc =>
      'Xoay các tầng, xáo trộn và phát lại nước xoay trong 3D.';

  @override
  String get modeScanSolve => 'Quét & Giải';

  @override
  String get modeScanSolveDesc =>
      'Quét khối Rubik bằng camera và nhận lời giải.';

  @override
  String get modeAcademy => 'Học viện';

  @override
  String get modeAcademyDesc => 'Học từng bước với các bài học tương tác.';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageSearch => 'Tìm ngôn ngữ';

  @override
  String get languageNoResults => 'Không có ngôn ngữ nào khớp với tìm kiếm.';

  @override
  String playgroundTitle(int size) {
    return 'Sân chơi $size×$size';
  }

  @override
  String get scramble => 'Xáo trộn';

  @override
  String get reset => 'Đặt lại';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get speed => 'Tốc độ';

  @override
  String get xray => 'Nhìn xuyên: thấy cả mặt khuất của khối';

  @override
  String get prime => 'Ngược';

  @override
  String get wide => 'Tầng kép';

  @override
  String layer(int index) {
    return 'Tầng $index';
  }

  @override
  String get cubeRotations => 'Xoay cả khối';

  @override
  String get play => 'Phát';

  @override
  String get pause => 'Tạm dừng';

  @override
  String moveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nước',
      zero: 'Chưa có nước nào',
    );
    return '$_temp0';
  }

  @override
  String get solved => 'Đã giải';

  @override
  String get scrambled => 'Đã xáo trộn';

  @override
  String get orbitHint => 'Kéo một hàng để xoay · Kéo nền để xoay góc nhìn';

  @override
  String get notationPad => 'Nút xoay';

  @override
  String get solve => 'Giải';

  @override
  String get solving => 'Đang giải…';

  @override
  String get solveFast => 'Giải nhanh';

  @override
  String get solveLearn => 'Học từng bước';

  @override
  String get solveModeGuided => 'Có hướng dẫn (3 tầng)';

  @override
  String get solveModeFast => 'Nhanh (tối ưu)';

  @override
  String solveUnavailable(int size) {
    return 'Bộ giải $size×$size sẽ có trong bản cập nhật sau.';
  }

  @override
  String get solveAlreadySolved => 'Khối Rubik đã được giải.';

  @override
  String solveFailed(String reason) {
    return 'Không thể giải khối này ($reason).';
  }

  @override
  String get solveEngineMissing =>
      'Bộ máy giải không khả dụng trên thiết bị này.';

  @override
  String get solveComplete => 'Đã giải xong! Làm tốt lắm.';

  @override
  String solveSummary(int count) {
    return '$count nước';
  }

  @override
  String get nextMove => 'Nước tiếp theo';

  @override
  String get previousMove => 'Nước trước';

  @override
  String get halfTurnHalfway =>
      'Tốt lắm, được nửa đường rồi! Xoay thêm một lần nữa để thành nước xoay kép (180°).';

  @override
  String get wideTurnInner =>
      'Tuyệt! Giờ vuốt tầng bên trong liền kề để hoàn thành nước xoay kép.';

  @override
  String get wideTurnOuter =>
      'Tuyệt! Giờ vuốt tầng ngoài bên cạnh để hoàn thành nước xoay kép.';

  @override
  String get wideTurnMore =>
      'Tuyệt! Tiếp tục vuốt từng tầng theo mũi tên để hoàn thành nước xoay kép.';

  @override
  String get guideSwipeHint =>
      'Vuốt tầng mà mũi tên chỉ theo hướng mũi tên, hoặc chạm Tiếp.';

  @override
  String get guideRotateHint => 'Xoay cả khối như mũi tên chỉ: chạm Tiếp.';

  @override
  String get guideWrongMove =>
      'Không phải lượt xoay đó, không sao cả! Làm theo mũi tên được tô sáng.';

  @override
  String get guideExit => 'Thoát hướng dẫn';

  @override
  String get colorWhite => 'trắng';

  @override
  String get colorYellow => 'vàng';

  @override
  String get colorGreen => 'xanh lá';

  @override
  String get colorBlue => 'xanh dương';

  @override
  String get colorRed => 'đỏ';

  @override
  String get colorOrange => 'cam';

  @override
  String get phaseOptimal2x2 => 'Lời giải tối ưu';

  @override
  String get phaseKociemba1 => 'Giai đoạn 1 · Định hướng các viên';

  @override
  String get phaseKociemba2 => 'Giai đoạn 2 · Hoàn thành khối';

  @override
  String get phaseLblCross => 'Dấu cộng trắng';

  @override
  String get phaseLblCorners => 'Các góc tầng 1';

  @override
  String get phaseLblMiddle => 'Các cạnh tầng giữa';

  @override
  String get phaseLblYellowCross => 'Dấu cộng vàng';

  @override
  String get phaseLblYellowEdges => 'Căn các cạnh của dấu cộng vàng';

  @override
  String get phaseLblYellowCorners => 'Đặt đúng vị trí các góc vàng';

  @override
  String get phaseLblYellowCornersOrient => 'Định hướng các góc vàng';

  @override
  String get crownFirst => 'Tầng 1';

  @override
  String get crownSecond => 'Tầng 2';

  @override
  String get crownThird => 'Tầng 3';

  @override
  String get crownFirstGoal => 'Mặt trắng và tầng thứ nhất';

  @override
  String get crownSecondGoal => 'Tầng giữa';

  @override
  String get crownThirdGoal => 'Mặt vàng và tầng cuối';

  @override
  String get subStepGoal11 =>
      'Tạo dấu cộng trắng sao cho mỗi cạnh trắng cũng khớp màu với tâm bên cạnh.';

  @override
  String get subStepGoal12 =>
      'Đưa 4 góc trắng vào đúng chỗ để hoàn thành mặt trắng và toàn bộ tầng 1.';

  @override
  String get subStepGoal21 =>
      'Đưa 4 cạnh tầng giữa vào chỗ mà không phá tầng 1.';

  @override
  String get subStepGoal31 => 'Tạo dấu cộng vàng ở tầng cuối.';

  @override
  String get subStepGoal32 =>
      'Đổi chỗ các cạnh của dấu cộng vàng cho đến khi mỗi cạnh khớp với tâm bên cạnh.';

  @override
  String get subStepGoal33 =>
      'Đưa 4 góc vàng về đúng vị trí, kể cả khi chúng vẫn còn bị xoắn.';

  @override
  String get subStepGoal34 =>
      'Xoắn từng góc vàng tại chỗ cho đến khi mọi miếng dán khớp và khối được giải.';

  @override
  String get explainOptimal2x2 =>
      'Lời giải ngắn nhất có thể, tìm được bằng cách duyệt mọi trạng thái của khối 2×2.';

  @override
  String get explainKociemba1 =>
      'Định hướng mọi viên và gom các cạnh tầng giữa vào tầng giữa.';

  @override
  String get explainKociemba2 =>
      'Hoàn thành chỉ bằng U, D và các nước xoay nửa vòng, giữ nguyên định hướng đó.';

  @override
  String get explainLblOrient => 'Xoay cả khối để tâm trắng hướng xuống dưới.';

  @override
  String explainLblCrossEdge(String piece) {
    return 'Đưa cạnh $piece xuống cạnh tâm trắng, khớp với màu mặt bên.';
  }

  @override
  String explainLblDaisyPetal(String piece) {
    return 'Bông hoa: đưa cạnh $piece lên quanh tâm vàng, màu trắng hướng lên, thành một cánh hoa.';
  }

  @override
  String explainLblDaisyAlign(String piece) {
    return 'Xoay tầng trên đến khi cánh hoa $piece nằm ngay trên tâm cùng màu với mặt bên của nó.';
  }

  @override
  String explainLblDaisyDrop(String piece) {
    return 'Xoay mặt đó hai lần (180°) để đưa cạnh $piece xuống tâm trắng: thêm một nhánh của dấu cộng trắng.';
  }

  @override
  String explainLblCornerExtract(String piece) {
    return 'Góc $piece đang kẹt sai chỗ. Đưa nó lên tầng trên bằng R U R\' U\'.';
  }

  @override
  String explainLblCornerAlign(String piece) {
    return 'Xoay tầng trên cho đến khi góc $piece nằm ngay trên ô của nó.';
  }

  @override
  String explainLblCornerInsert(String piece) {
    return 'Lặp lại R U R\' U\' cho đến khi góc $piece vào đúng chỗ.';
  }

  @override
  String explainLblMiddleExtract(String piece) {
    return 'Cạnh $piece nằm ở tầng giữa nhưng sai. Đẩy nó lên tầng trên.';
  }

  @override
  String explainLblMiddleAlign(String piece) {
    return 'Xoay tầng trên để màu mặt bên của cạnh $piece khớp với tâm.';
  }

  @override
  String explainLblMiddleRight(String piece) {
    return 'Đưa cạnh $piece sang phải: U R U\' R\' U\' F\' U F.';
  }

  @override
  String explainLblMiddleLeft(String piece) {
    return 'Đưa cạnh $piece sang trái: U\' L\' U L U F U\' F\'.';
  }

  @override
  String get explainLblYellowCrossAlign =>
      'Xoay tầng trên để đặt hình vàng đúng vị trí cho công thức tiếp theo.';

  @override
  String get explainLblYellowCrossAlg =>
      'Tạo dấu cộng vàng bằng F R U R\' U\' F\'.';

  @override
  String get explainLblYellowEdgesAlign =>
      'Xoay tầng trên để các cạnh vàng thẳng hàng với tâm của chúng.';

  @override
  String get explainLblYellowEdgesAlg =>
      'Đổi chỗ các cạnh vàng bằng R U R\' U R U2 R\' U.';

  @override
  String get explainLblYellowCornersAlg =>
      'Hoán vị vòng các góc vàng về đúng chỗ bằng U R U\' L\' U R\' U\' L.';

  @override
  String get explainLblNextCorner =>
      'Xoay tầng trên để đưa góc vàng chưa giải tiếp theo về phía trước bên phải.';

  @override
  String get explainLblCornerTwist =>
      'Lặp lại R\' D\' R D cho đến khi màu vàng hướng lên. Tầng dưới sẽ tự trở lại ở cuối.';

  @override
  String get explainLblFinalAlign => 'Xoay tầng trên để hoàn thành khối.';

  @override
  String scanTitle(int size) {
    return 'Quét $size×$size';
  }

  @override
  String get scanManualInput => 'Nhập màu thủ công';

  @override
  String get scanUseCamera => 'Quét bằng camera';

  @override
  String scanFaceProgress(int current, int total) {
    return 'Mặt $current/$total';
  }

  @override
  String get faceUp => 'Mặt trên';

  @override
  String get faceRight => 'Mặt phải';

  @override
  String get faceFront => 'Mặt trước';

  @override
  String get faceDown => 'Mặt dưới';

  @override
  String get faceLeft => 'Mặt trái';

  @override
  String get faceBack => 'Mặt sau';

  @override
  String get scanHintFront =>
      'Cầm khối với một mặt bất kỳ hướng về phía bạn. Đó là mặt trước: giữ nguyên mặt trên trong suốt quá trình quét.';

  @override
  String get scanHintRight =>
      'Từ mặt trước, xoay cả khối sang trái một lần để mặt phải hướng về bạn.';

  @override
  String get scanHintBack => 'Từ mặt trước, xoay cả khối sang trái hai lần.';

  @override
  String get scanHintLeft => 'Từ mặt trước, xoay cả khối sang phải một lần.';

  @override
  String get scanHintUp =>
      'Từ mặt trước, nghiêng mặt trên về phía bạn để nó hướng vào camera.';

  @override
  String get scanHintDown =>
      'Từ mặt trước, nghiêng mặt dưới về phía bạn để nó hướng vào camera.';

  @override
  String get scanAlignHint => 'Đưa trọn một mặt vào khung hình, máy sẽ tự chụp';

  @override
  String get scanCapture => 'Chụp mặt';

  @override
  String get scanGlareTip =>
      'Phát hiện lóa sáng: nghiêng khối một chút, hoặc giơ điện thoại che bớt đèn trên đầu.';

  @override
  String get scanDimTip => 'Quá tối: hãy ra chỗ sáng hơn hoặc bật đèn pin.';

  @override
  String get scanTorch => 'Đèn pin';

  @override
  String get scanGuideLabel =>
      'Hướng dẫn quét: các mặt đã quét hiển thị màu. Chạm vào mặt đã quét để quét lại.';

  @override
  String get scanTapToRescan => 'Chạm vào mặt đã quét để quét lại.';

  @override
  String get scanCameraMissing => 'Không tìm thấy camera trên thiết bị này.';

  @override
  String get scanCameraDenied =>
      'Quyền truy cập camera bị từ chối. Bạn vẫn có thể nhập màu thủ công.';

  @override
  String get scanCameraFailed => 'Không thể khởi động camera.';

  @override
  String get scanAllGood => 'Tất cả miếng dán đều có vẻ đúng.';

  @override
  String scanStickersWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miếng dán có vẻ sai',
    );
    return '$_temp0';
  }

  @override
  String get scanCheckCube => 'Có gì đó chưa khớp';

  @override
  String scanIssueColors(int count) {
    return 'Mỗi màu phải xuất hiện đúng $count lần.';
  }

  @override
  String get scanIssueCenters => 'Có hai tâm cùng màu.';

  @override
  String get scanIssuePieces =>
      'Kiểm tra các miếng dán nhấp nháy: màu của chúng không khớp nhau.';

  @override
  String get scanIssueTwist =>
      'Kiểm tra các miếng dán nhấp nháy: một góc có vẻ bị xoắn.';

  @override
  String get scanIssueFlip =>
      'Kiểm tra các miếng dán nhấp nháy: một cạnh có vẻ bị lật.';

  @override
  String get scanIssueParity =>
      'Kiểm tra các miếng dán nhấp nháy: hai viên có vẻ bị đổi chỗ.';

  @override
  String get scanIssueUnavailable =>
      'Không thể kiểm tra màu trên thiết bị này.';

  @override
  String scanUncertain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miếng dán khó nhận diện: hãy xem lại nhanh.',
    );
    return '$_temp0';
  }

  @override
  String get scanEditHint =>
      'Chạm vào miếng dán để đổi màu · Nhấn giữ để mở bảng màu';

  @override
  String get scanRescanFace => 'Quét lại một mặt';

  @override
  String get scanCancelRescan => 'Quay lại phần màu';

  @override
  String get scanPaletteTitle => 'Chọn màu';

  @override
  String get scanOpen3d => 'Mở trong 3D';

  @override
  String get scanRestart => 'Bắt đầu lại';

  @override
  String get modeTimer => 'Đồng hồ speedcube';

  @override
  String get modeTimerDesc =>
      'Xáo trộn, quan sát, trung bình và kỷ lục cá nhân.';

  @override
  String get modeDaily => 'Thử thách hằng ngày';

  @override
  String get modeDailyDesc =>
      'Mỗi ngày một bài xáo trộn mới. Giữ vững chuỗi ngày của bạn.';

  @override
  String get modePatterns => 'Thư viện hoa văn';

  @override
  String get modePatternsDesc =>
      'Bàn cờ, superflip và nhiều hơn nữa, trình diễn trong 3D.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuỗi $count ngày',
    );
    return '$_temp0';
  }

  @override
  String get academyTitle => 'Học viện';

  @override
  String academyProgress(int done, int total) {
    return 'Đã hoàn thành $done/$total bài học';
  }

  @override
  String get lessonAdvanced => 'Nâng cao';

  @override
  String get lessonNext => 'Tiếp';

  @override
  String get lessonPrevious => 'Trước';

  @override
  String get lessonFinish => 'Kết thúc bài học';

  @override
  String get lessonComplete => 'Hoàn thành bài học!';

  @override
  String get lessonNextLesson => 'Bài tiếp theo';

  @override
  String get lessonBackToAcademy => 'Về Học viện';

  @override
  String get lessonTryIt =>
      'Đến lượt bạn: vuốt tầng mà mũi tên chỉ, hoặc chạm Tiếp.';

  @override
  String get lessonLookAround => 'Kéo nền để nhìn khối từ mọi phía.';

  @override
  String holdPrompt(String top, String front) {
    return 'Cầm khối sao cho tâm $top ở trên và tâm $front hướng về phía bạn.';
  }

  @override
  String get trackBeginner => '3×3 cơ bản: giải theo từng tầng';

  @override
  String get trackCfop => 'Nhập môn CFOP';

  @override
  String get trackTwoByTwo => '2×2 cho người mới';

  @override
  String get trackBigCubes => 'Khối lớn: rút gọn & parity';

  @override
  String moveSentence(String layer, String direction) {
    return 'Xoay $layer $direction';
  }

  @override
  String get moveFaceR => 'mặt phải';

  @override
  String get moveFaceL => 'mặt trái';

  @override
  String get moveFaceU => 'mặt trên';

  @override
  String get moveFaceD => 'mặt dưới';

  @override
  String get moveFaceF => 'mặt trước';

  @override
  String get moveFaceB => 'mặt sau';

  @override
  String moveLayerInner(int depth, String face) {
    return 'tầng thứ $depth tính từ $face';
  }

  @override
  String moveLayerWide(int depth, String face) {
    return '$face (sâu $depth tầng)';
  }

  @override
  String moveLayerBlock(int near, int far, String face) {
    return 'các tầng $near–$far tính từ $face';
  }

  @override
  String get moveLayerMiddle => 'tầng giữa';

  @override
  String get moveDirUp => 'lên trên';

  @override
  String get moveDirDown => 'xuống dưới';

  @override
  String get moveDirLeft => 'sang trái';

  @override
  String get moveDirRight => 'sang phải';

  @override
  String get moveDirClockwise => 'theo chiều kim đồng hồ';

  @override
  String get moveDirCounter => 'ngược chiều kim đồng hồ';

  @override
  String get moveDirBackClockwise => 'theo chiều kim đồng hồ, nhìn từ phía sau';

  @override
  String get moveDirBackCounter => 'ngược chiều kim đồng hồ, nhìn từ phía sau';

  @override
  String get moveDirHalf => 'nửa vòng (hai lần)';

  @override
  String get moveRotateX => 'Nghiêng cả khối: mặt trước lên trên';

  @override
  String get moveRotateXPrime => 'Nghiêng cả khối: mặt trước xuống dưới';

  @override
  String get moveRotateX2 => 'Lật ngược cả khối: mặt trước ra phía sau';

  @override
  String get moveRotateY => 'Xoay cả khối: mặt trước sang trái';

  @override
  String get moveRotateYPrime => 'Xoay cả khối: mặt trước sang phải';

  @override
  String get moveRotateY2 => 'Xoay cả khối nửa vòng: mặt sau ra phía trước';

  @override
  String get moveRotateZ =>
      'Lăn cả khối theo chiều kim đồng hồ: mặt trên sang phải';

  @override
  String get moveRotateZPrime =>
      'Lăn cả khối ngược chiều kim đồng hồ: mặt trên sang trái';

  @override
  String get moveRotateZ2 => 'Lộn ngược cả khối: mặt trên xuống dưới';

  @override
  String get phaseReductionCenters => 'Tâm';

  @override
  String get phaseReductionEdges => 'Ghép cạnh';

  @override
  String get phaseReductionEdgeParity => 'Parity cạnh';

  @override
  String get phaseReductionOllParity => 'Parity OLL';

  @override
  String get phaseReductionPllParity => 'Parity PLL';

  @override
  String get explainReductionCenterBlock =>
      'Các nước xoay tầng giữa đưa nhiều viên tâm về chỗ cùng lúc.';

  @override
  String explainReductionCenterCycle(String piece) {
    return 'Đưa một viên tâm $piece về mặt của nó bằng hoán vị vòng 3 viên, không động đến các tâm đã xong.';
  }

  @override
  String get explainReductionParityCenters =>
      'Dựng lại các tâm bị nước xoay parity làm xê dịch.';

  @override
  String explainReductionEdgeCycle(String piece) {
    return 'Ghép các mảnh cạnh $piece bằng hoán vị vòng 3 viên; các tâm vẫn giữ nguyên.';
  }

  @override
  String get explainReductionEdgeParity =>
      'Các cạnh cuối không thể ghép chỉ bằng hoán vị vòng 3 viên (parity cạnh). Một nước xoay tầng trong sẽ khắc phục.';

  @override
  String get explainReductionOllParity =>
      'Parity OLL: một cạnh bị lật, điều không thể xảy ra trên 3×3. Công thức này lật nó lại.';

  @override
  String get explainReductionPllParity =>
      'Parity PLL: hai cạnh bị đổi chỗ, điều không thể có trên 3×3. Công thức này đổi chúng lại.';

  @override
  String get patternsTitle => 'Thư viện hoa văn';

  @override
  String get patternsHint =>
      'Chạm vào một hoa văn để xem, rồi làm theo trên khối của bạn.';

  @override
  String get patternCheckerboard => 'Bàn cờ';

  @override
  String get patternCubeInCube => 'Khối trong khối';

  @override
  String get patternSuperflip => 'Superflip';

  @override
  String get patternDots => 'Chấm tròn';

  @override
  String get patternCross => 'Chữ thập';

  @override
  String get patternPython => 'Con trăn';

  @override
  String get phasePattern => 'Tạo hoa văn';

  @override
  String get explainPatternStep =>
      'Làm theo từng nước trên khối của bạn. Chạm Giải để đưa khối về như cũ.';

  @override
  String patternTitle(String name, int size) {
    return '$name · $size×$size';
  }

  @override
  String get timerTitle => 'Đồng hồ speedcube';

  @override
  String get timerHoldToStart => 'Giữ, rồi thả ra để bắt đầu';

  @override
  String get timerReleaseToStart => 'Thả ra để bắt đầu';

  @override
  String get timerTapToStop => 'Chạm bất kỳ đâu để dừng';

  @override
  String get timerInspectionToggle => 'Quan sát 15 giây';

  @override
  String get timerLoadingScramble => 'Đang tạo bài xáo trộn…';

  @override
  String get timerPb => 'Tốt nhất';

  @override
  String get timerSolves => 'Lượt giải';

  @override
  String get timerPlus2 => '+2';

  @override
  String get timerDnf => 'DNF';

  @override
  String get timerDelete => 'Xóa';

  @override
  String get timerHistory => 'Lịch sử';

  @override
  String get timerNoSolves =>
      'Chưa có lượt giải nào. Xáo khối và bắt đầu thôi!';

  @override
  String get timerNewPb => 'Kỷ lục cá nhân mới!';

  @override
  String get timerClearHistory => 'Xóa lịch sử';

  @override
  String get timerScrambleHint =>
      'Cầm mặt trắng ở trên và mặt xanh lá ở trước, rồi xáo trộn:';

  @override
  String get dailyTitle => 'Thử thách hằng ngày';

  @override
  String dailyFor(String date) {
    return 'Thử thách ngày $date';
  }

  @override
  String dailyBestStreak(int count) {
    return 'Chuỗi dài nhất: $count';
  }

  @override
  String get dailyDone => 'Xong hôm nay rồi! Hẹn gặp lại ngày mai.';

  @override
  String get dailyNotDone => 'Giải bài xáo trộn hôm nay để giữ chuỗi ngày.';

  @override
  String get dailySolveVirtual => 'Giải trên khối 3D';

  @override
  String get dailyTimeIt => 'Bấm giờ trên khối của bạn';

  @override
  String get dailyHint => 'Gợi ý';

  @override
  String dailyHintText(String moves) {
    return 'Bắt đầu với dấu cộng trắng: $moves';
  }

  @override
  String get dailyHintFailed => 'Hiện chưa có gợi ý.';

  @override
  String get lessonBasics => 'Làm quen với khối Rubik';

  @override
  String get lessonBasicsDesc => 'Các viên, các mặt và tên nước xoay.';

  @override
  String get stepBasicsPieces => 'Ba loại viên';

  @override
  String get stepBasicsPiecesBody =>
      'Tâm không bao giờ di chuyển và quyết định màu của mỗi mặt. Cạnh có hai màu, góc có ba màu. Giải khối nghĩa là đưa mọi cạnh và góc về cạnh các tâm cùng màu.';

  @override
  String get stepBasicsFaces => 'Sáu chữ cái của các mặt';

  @override
  String get stepBasicsFacesBody =>
      'R, L, U, D, F và B là mặt phải, trái, trên, dưới, trước và sau. Một chữ cái đứng riêng nghĩa là xoay một phần tư vòng theo chiều kim đồng hồ, như khi bạn nhìn thẳng vào mặt đó.';

  @override
  String get stepBasicsPrime => 'Nước ngược và nước kép';

  @override
  String get stepBasicsPrimeBody =>
      'Dấu phẩy trên (R\') nghĩa là xoay ngược lại, ngược chiều kim đồng hồ. Số 2 (U2) là nửa vòng: hai lần một phần tư vòng.';

  @override
  String get stepCrossGoal => 'Mục tiêu';

  @override
  String get stepCrossGoalBody =>
      'Cầm vàng ở trên và xanh lá hướng về bạn. Trước tiên gom bốn cạnh trắng quanh tâm vàng, trắng hướng lên, như những cánh hoa. Sau đó từng cạnh đi xuống tâm trắng, màu bên khớp với tâm bên cạnh.';

  @override
  String get stepCrossTop => 'Cạnh ở tầng trên';

  @override
  String get stepCrossTopBody =>
      'Một cạnh trắng ở trên có màu trắng hướng lên là một cánh hoa. Xoay tầng trên đến khi màu bên của nó nằm ngay trên tâm cùng màu, rồi xoay mặt đó hai lần (180°) để đưa nó xuống tâm trắng.';

  @override
  String get stepCrossMiddle => 'Cạnh ở tầng giữa';

  @override
  String get stepCrossMiddleBody =>
      'Cạnh mắc ở tầng giữa phải lên trước: xoay mặt bên của nó lên, đẩy tầng trên sang bên rồi xoay mặt bên lại, để các mảnh đã đặt không bị xê dịch. Giờ nó là cánh hoa ở trên: căn rồi xoay mặt đó hai lần.';

  @override
  String get stepCornersInsert => 'Ngay trên vị trí';

  @override
  String get stepCornersInsertBody =>
      'Xoay tầng trên đến khi góc trắng nằm ngay trên ô của nó, giữa hai tâm cùng màu với các màu bên. Ở đây chỉ cần một lượt xoay trên và R U\' R\': U đưa góc lên trên ô, R U\' R\' đưa nó vào với màu trắng hướng xuống.';

  @override
  String get stepCornersRepeat => 'Trắng hướng lên trên';

  @override
  String get stepCornersRepeatBody =>
      'Giữ ô ở trước bên phải và lặp R U R\' U\' đến khi trắng hướng xuống: 1 lần nếu trắng quay sang phải, 3 lần nếu quay lên, 5 lần nếu quay về phía bạn. Tầng trên trông rối trong lúc đó; nó sẽ tự gọn lại.';

  @override
  String get stepMiddleRight => 'Cạnh sang phải';

  @override
  String get stepMiddleRightBody =>
      'Tìm một cạnh tầng trên không có màu vàng. Xoay tầng trên đến khi màu trước của nó khớp với tâm trước mặt bạn. Nếu màu trên của nó khớp với tâm bên phải, đưa sang phải: U R U\' R\' U\' F\' U F.';

  @override
  String get stepMiddleLeft => 'Cạnh sang trái';

  @override
  String get stepMiddleLeftBody =>
      'Nếu màu trên khớp với tâm bên trái, dùng công thức đối xứng: U\' L\' U L U F U\' F\'. Tầng trắng luôn trở lại nguyên vẹn.';

  @override
  String get stepYellowCross => 'Một công thức';

  @override
  String get stepYellowCrossBody =>
      'Chỉ nhìn các cạnh vàng ở trên. Giữ chữ L ở sau bên trái và đường thẳng nằm ngang, rồi làm F R U R\' U\' F\'. Đường thẳng cần 1 lần, chữ L 2 lần, chấm tối đa 3 lần.';

  @override
  String get stepYellowEdges => 'Khớp các cạnh';

  @override
  String get stepYellowEdgesBody =>
      'Xoay tầng trên đến khi hai cạnh khớp với tâm của chúng. Khi một cạnh ở sau và một ở bên phải, R U R\' U R U2 R\' U đổi chỗ cạnh trước và cạnh trái.';

  @override
  String get stepPlaceCorners => 'Xoay vòng một lần';

  @override
  String get stepPlaceCornersBody =>
      'Một góc đã đúng chỗ khi màu của nó khớp với ba tâm xung quanh, dù còn xoay lệch. Giữ góc như vậy ở trước bên phải: U R U\' L\' U R\' U\' L xoay vòng ba góc còn lại. Lặp đến khi cả bốn đều đúng chỗ.';

  @override
  String get stepTwistCorners => 'Hai góc bị xoắn';

  @override
  String get stepTwistCornersBody =>
      'Với một góc chưa xong ở trước bên phải, lặp R\' D\' R D theo từng cặp đến khi vàng ở trên, rồi chỉ xoay tầng trên để đưa góc tiếp theo tới. Phần dưới trông bị phá đến góc cuối cùng: cứ tiếp tục.';

  @override
  String get lessonCfopIntro => 'CFOP là gì?';

  @override
  String get lessonCfopIntroDesc => 'Cross, F2L, OLL, PLL.';

  @override
  String get stepCfopOverview => 'Bốn giai đoạn';

  @override
  String get stepCfopOverviewBody =>
      'Người chơi speedcube giải dấu cộng, rồi ghép mỗi góc tầng một với cạnh tầng giữa của nó (F2L), định hướng tầng cuối (OLL) và cuối cùng hoán vị nó (PLL).';

  @override
  String get stepCfopCross => 'Lên kế hoạch dấu cộng trong ba bước';

  @override
  String get stepCfopCrossTwo => 'Lên kế hoạch dấu cộng trong hai bước';

  @override
  String get stepCfopCrossBody =>
      'Trong CFOP, dấu cộng được lên kế hoạch trong lúc quan sát và dựng ở mặt dưới trong khoảng tám nước.';

  @override
  String get lessonF2l => 'F2L cơ bản';

  @override
  String get lessonF2lDesc => 'Ghép một góc với cạnh của nó.';

  @override
  String get stepF2lRight => 'Đưa một cặp vào';

  @override
  String get stepF2lRightBody =>
      'Khi một góc và cạnh của nó nằm cạnh nhau ở tầng trên, đưa chúng lên trên ô của chúng và đưa vào cùng lúc.';

  @override
  String get stepF2lLeft => 'Cặp bên trái';

  @override
  String get stepF2lLeftBody =>
      'Trường hợp tương tự ở phía bên kia là công thức đối xứng, U\' L\' U L. Xoay cả khối (y) giúp bạn dùng tay nào thuận hơn.';

  @override
  String get lessonOll => 'OLL hai bước';

  @override
  String get lessonOllDesc => 'Làm mặt trên thành màu vàng.';

  @override
  String get stepOllSune => 'Một góc vàng hướng lên';

  @override
  String get stepOllSuneBody =>
      'Với một góc vàng hướng lên ở phía trước bên trái, Sune (R U R\' U R U2 R\') định hướng ba góc còn lại. Hầu hết các trường hợp khác dùng Sune và bản đối xứng của nó.';

  @override
  String get lessonPll => 'PLL hai bước';

  @override
  String get lessonPllDesc => 'Hoàn thành khối.';

  @override
  String get stepPllT => 'T-perm';

  @override
  String get stepPllTBody =>
      'T-perm đổi chỗ hai góc và hai cạnh. Dùng nó để đặt các góc: giữ hai góc cần đổi chỗ ở bên phải.';

  @override
  String get stepPllU => 'U-perm';

  @override
  String get stepPllUBody =>
      'Khi các góc đã xong, U-perm hoán vị vòng ba cạnh. Giữ mặt đã hoàn chỉnh ở phía sau.';

  @override
  String get lessonTwoFirst => 'Xếp mặt trắng';

  @override
  String get lessonTwoFirstDesc => 'Dựng một mặt với các góc khớp nhau.';

  @override
  String get stepTwoIntro => 'Chỉ có góc';

  @override
  String get stepTwoIntroBody =>
      '2×2 chỉ có tám góc: không cạnh, không tâm. Ghép tầng trắng ở dưới với màu bên của các góc kề khớp nhau, rồi hoàn thành theo một lộ trình: Sune để mặt trên vàng, sau đó T-perm hoặc Y-perm.';

  @override
  String get lessonTwoOll => 'Làm mặt trên màu vàng';

  @override
  String get lessonTwoOllDesc =>
      'Lật khối lại, rồi một bước xoay vui đến khi mặt trên vàng hết.';

  @override
  String get lessonTwoPbl => 'Đổi chỗ các góc cuối';

  @override
  String get lessonTwoPblDesc => 'Một bước đổi chỗ là xong cả khối.';

  @override
  String get stepTwoAdjacent => 'Đổi chỗ kề nhau';

  @override
  String get stepTwoAdjacentBody =>
      'Headlights là hai miếng dán trên cùng màu ở một mặt bên. Xoay tầng trên đến khi headlights ở bên trái, để hai góc cần đổi nằm bên phải, rồi làm T-perm.';

  @override
  String get stepTwoDiagonal => 'Đổi chỗ chéo';

  @override
  String get stepTwoDiagonalBody =>
      'Không có headlights ở mặt nào nghĩa là hai góc chéo nhau cần đổi chỗ: làm Y-perm từ bất kỳ phía nào, rồi xoay tầng trên cho thẳng hàng.';

  @override
  String get lessonBigIntro => 'Các viên của khối lớn';

  @override
  String get lessonBigIntroDesc => 'Tâm, cánh và tầng giữa.';

  @override
  String get stepBigPieces => 'Không có tâm cố định';

  @override
  String get stepBigPiecesBody =>
      'Ở 4×4 mỗi mặt có bốn mảnh tâm di chuyển được, và mỗi cạnh gồm hai cánh. Không có tâm cố định, nên hãy kiểm tra thứ tự màu trên một góc: trắng đối vàng, xanh dương đối xanh lá, đỏ đối cam.';

  @override
  String get stepBigSlices => 'Xoay kép và xoay tầng trong';

  @override
  String get stepSlicesInner => 'Xoay tầng trong ở hai mặt';

  @override
  String get stepBigSlicesBody =>
      'Rw xoay cùng lúc hai tầng bên phải. 2R chỉ xoay tầng thứ hai tính từ bên phải. Các nước này di chuyển tâm và cánh.';

  @override
  String get lessonBigCenters => 'Tâm';

  @override
  String get lessonBigCentersDesc => 'Gom các viên tâm.';

  @override
  String get stepBigCenterCycle => 'Hoán vị vòng 3 viên tâm';

  @override
  String get stepBigCenterCycleBody =>
      'Commutator này di chuyển đúng ba mảnh tâm và giữ nguyên mọi thứ khác, nên tâm đã xong vẫn xong. Dùng nó khi một mảnh lạc không chịu vào thanh.';

  @override
  String get lessonBigEdges => 'Ghép cạnh';

  @override
  String get lessonBigEdgesDesc => 'Ghép các cánh thành cạnh hoàn chỉnh.';

  @override
  String get lessonBigSolve => 'Giải 4×4 như khối 3×3';

  @override
  String get lessonBigSolveDesc => 'Hoàn thành từng tầng, như khối 3×3.';

  @override
  String get introGoalBigSolve =>
      'Giải khối 4×4 đã rút gọn như 3×3, từng tầng, chỉ xoay các mặt ngoài.';

  @override
  String get introHowBigSolve =>
      'Từ giờ chỉ xoay mặt ngoài, nếu không các cạnh đã ghép sẽ tách ra.\nDấu cộng và góc trắng, tầng giữa, rồi tầng vàng.\nCuối cùng có một cạnh bị lật hay hai mảnh đổi chỗ? Đó là parity: bài tiếp theo sẽ sửa.';

  @override
  String get introHoldBigSolve =>
      'Màu của tầng 1 ở dưới, y như 3×3; góc cần đưa vào ở trước bên phải.';

  @override
  String get introWhyBigSolve =>
      'Xoay lớp trong sẽ tách tâm và cạnh ra lần nữa; xoay mặt ngoài coi mỗi khối như một mảnh của 3×3.';

  @override
  String get stepBigAsThree => 'Giờ nó là khối 3×3';

  @override
  String get stepBigAsThreeBody =>
      'Khi tâm và cạnh đã xong, 4×4 hoạt động như một khối 3×3 lớn. Chỉ xoay mặt ngoài và làm từng tầng: dấu cộng và góc trắng, tầng giữa, rồi tầng vàng. 4×4 không có tâm cố định: các khối tâm 2×2 bạn đã ghép cho biết màu của từng mặt.';

  @override
  String get stepBigEdgePair => 'Ghép và khôi phục';

  @override
  String get stepBigEdgePairBody =>
      'Uw\' xếp thẳng hai cánh cùng màu, R U R\' F R\' F\' R đổi vào một cạnh chưa ghép, và Uw trả các tâm về. Luôn đóng lát bạn đã mở.';

  @override
  String get lessonBigParity => 'Parity';

  @override
  String get lessonBigParityDesc => 'Parity OLL và PLL trên khối chẵn.';

  @override
  String get stepBigOllParity => 'Parity OLL';

  @override
  String get stepBigOllParityBody =>
      'Một cạnh bị lật đơn lẻ không thể xảy ra ở 3×3: đó là parity OLL, không phải lỗi. Giữ nó ở trước tầng trên và làm công thức dài. Nó cũng đổi chỗ cạnh trên trái và phải cùng hai góc; các bước 3×3 cuối sẽ sửa chúng.';

  @override
  String get stepBigPllParity => 'Parity PLL';

  @override
  String get stepBigPllParityBody =>
      'Hai cạnh bị đổi chỗ ở cuối và không công thức 3×3 nào hợp? Đó là parity PLL. Giữ chúng ở trước và sau tầng trên: 2R2 U2 2R2 Uw2 2R2 2U2 đổi chúng lại.';

  @override
  String get introGoalHeading => 'Mục tiêu là gì?';

  @override
  String get introHowHeading => 'Làm thế nào?';

  @override
  String get introHoldHeading => 'Cách cầm';

  @override
  String get introWhyHeading => 'Vì sao hiệu quả';

  @override
  String get introStart => 'Hiểu rồi, bắt đầu từng bước';

  @override
  String get introDontShowAgain => 'Không tự động hiển thị nữa';

  @override
  String get introShowGoal => 'Xem mục tiêu';

  @override
  String get introStateStart => 'Bắt đầu';

  @override
  String get introStateGoal => 'Mục tiêu';

  @override
  String get introPlayMorph => 'Phát từ đầu đến mục tiêu';

  @override
  String get introGoalBasics =>
      'Học cách đọc khối: các viên, sáu mặt và cách các chữ cái ký hiệu xoay chúng.';

  @override
  String get introGoalCross =>
      'Tạo dấu cộng trắng ở dưới, trong đó mỗi cạnh trắng cũng khớp với màu tâm bên cạnh.';

  @override
  String get introGoalCorners =>
      'Đặt bốn góc trắng để hoàn thành cả tầng 1: mặt trắng và các màu bên khớp nhau.';

  @override
  String get introGoalMiddle =>
      'Đặt bốn cạnh tầng giữa để hoàn thành hai tầng đầu.';

  @override
  String get introGoalYellowCross =>
      'Tạo dấu cộng vàng ở trên; màu mặt bên chưa cần khớp.';

  @override
  String get introGoalYellowEdges =>
      'Căn mỗi cạnh của dấu cộng vàng với màu tâm ở mặt bên của nó.';

  @override
  String get introGoalYellowCorners =>
      'Đưa mỗi góc vàng về đúng chỗ, kể cả khi nó vẫn còn bị xoắn.';

  @override
  String get introGoalTwistCorners =>
      'Xoắn các góc vàng đúng hướng để cả khối được giải.';

  @override
  String get introGoalCfopIntro =>
      'Xem kế hoạch của speedcube: dấu cộng, hai tầng đầu, rồi tầng cuối trong hai bước.';

  @override
  String get introGoalF2l =>
      'Đưa mỗi góc trắng vào cùng với cạnh tầng giữa của nó, hoàn thành hai tầng cùng lúc.';

  @override
  String get introGoalOll =>
      'Làm cả mặt trên thành màu vàng bằng một hoặc hai công thức.';

  @override
  String get introGoalPll =>
      'Đưa các viên tầng cuối về đúng chỗ để hoàn thành khối.';

  @override
  String get introGoalTwoFirst =>
      'Dựng một tầng trắng hoàn chỉnh trên khối 2×2.';

  @override
  String get introGoalTwoOll => 'Làm mặt trên của 2×2 thành toàn màu vàng.';

  @override
  String get introGoalTwoPbl =>
      'Đưa các góc cuối về chỗ bằng một T-perm hoặc Y-perm, rồi chỉnh tầng trên để giải xong khối 2×2.';

  @override
  String get introGoalBigIntro =>
      'Làm quen với 4×4: tâm, cặp cạnh và góc, cùng các nước xoay chúng.';

  @override
  String get introGoalBigCenters =>
      'Gom các viên tâm của mỗi mặt thành một khối màu liền.';

  @override
  String get introGoalBigEdges =>
      'Ghép các mảnh cạnh cùng màu để mỗi cạnh trông như một cạnh 3×3.';

  @override
  String get introGoalBigParity =>
      'Sửa hai trường hợp của 4×4 mà 3×3 không bao giờ có: một cạnh bị lật (parity OLL) hoặc hai cạnh bị đổi chỗ (parity PLL).';

  @override
  String get introHowBasics =>
      'Tâm không bao giờ di chuyển, nên chúng cho biết màu của mỗi mặt.\nMỗi chữ cái xoay một mặt một phần tư vòng theo chiều kim đồng hồ.\nDấu phẩy trên (\') xoay ngược lại; số 2 xoay hai lần.';

  @override
  String get introHoldBasics =>
      'Cầm tùy ý: các tâm không di chuyển, nên màu sắc luôn cho bạn biết mặt nào là mặt nào.';

  @override
  String get introWhyBasics =>
      'Mọi công thức chỉ là một dãy các chữ cái này, nên đọc được chúng là kỹ năng đầu tiên.';

  @override
  String get introHowCross =>
      'Đưa từng cạnh trắng lên trên, màu trắng hướng lên, quanh tâm vàng, như những cánh hoa.\nXoay tầng trên đến khi màu bên của một cánh hoa nằm trên tâm cùng màu.\nXoay mặt đó 180° để đưa nó xuống; làm vậy với cả bốn.';

  @override
  String get introHoldCross =>
      'Tâm vàng ở trên, tâm trắng ở dưới suốt bước này. Xoay tầng trên, không xoay cả khối, để căn một cánh hoa.';

  @override
  String get introWhyCross =>
      'Khi trắng hướng lên, hai lượt xoay mặt trước đặt cạnh xuống tâm trắng, trắng hướng xuống và màu bên đã khớp sẵn.';

  @override
  String get introHowCorners =>
      'Xoay tầng trên đến khi một góc trắng nằm trên ô trống của nó, ở trước bên phải.\nLặp R U R\' U\': 1 lần nếu trắng quay sang phải, 3 lần nếu quay lên, 5 lần nếu quay về phía bạn.\nLàm tương tự với ba góc còn lại.';

  @override
  String get introHoldCorners =>
      'Trắng dưới, vàng trên. Góc ở trước bên phải, ngay trên chỗ của nó.';

  @override
  String get introWhyCorners =>
      'R U R\' U\' nhấc ô lên rồi đặt lại: mỗi vòng xoay góc một chút đến khi trắng hướng xuống, và dấu cộng không bao giờ bị phá.';

  @override
  String get introHowMiddle =>
      'Tìm một cạnh tầng trên không có màu vàng và khớp màu trước của nó với tâm bên dưới.\nMàu trên của nó cho biết nó đi đâu: sang phải hay sang trái.\nĐưa vào bằng công thức 8 bước; tầng trắng luôn trở lại nguyên vẹn.';

  @override
  String get introHoldMiddle =>
      'Trắng dưới, vàng trên. Cạnh ở mặt trước, màu trước của nó khớp với tâm bên dưới.';

  @override
  String get introWhyMiddle =>
      'Công thức nhấc ô ra, đưa cạnh vào và trả lại tầng trắng. Cạnh có màu vàng thuộc tầng trên, không bao giờ ở giữa.';

  @override
  String get introHowYellowCross =>
      'Chỉ nhìn các cạnh vàng trên đỉnh: chấm, chữ L hoặc đường thẳng.\nGiữ chữ L ở sau bên trái, đường thẳng nằm ngang, rồi làm F R U R\' U\' F\'.\nĐường thẳng cần 1 lần, chữ L 2 lần, chấm tối đa 3 lần.';

  @override
  String get introHoldYellowCross =>
      'Trắng dưới, vàng trên. Chữ L ở sau bên trái, đường thẳng nằm ngang; chấm cầm sao cũng được.';

  @override
  String get introWhyYellowCross =>
      'F R U R\' U\' F\' lật hai cạnh trên mỗi lần mà không chạm vào hai tầng đầu.';

  @override
  String get introHowYellowEdges =>
      'Xoay tầng trên đến khi hai cạnh khớp với tâm của chúng.\nGiữ chúng ở phía sau và bên phải, rồi làm R U R\' U R U2 R\' U.\nNếu hai cạnh khớp nằm đối diện, làm một lần từ bất kỳ phía nào trước.';

  @override
  String get introHoldYellowEdges =>
      'Vàng ở trên. Một cạnh khớp ở phía sau, cạnh kia ở bên phải.';

  @override
  String get introWhyYellowEdges =>
      'Công thức này chỉ di chuyển mảnh ở tầng trên, nên hai tầng đầu luôn trở lại.';

  @override
  String get introHowYellowCorners =>
      'Một góc đã đúng chỗ khi màu của nó khớp với ba tâm xung quanh, dù còn bị xoay lệch.\nGiữ một góc đúng chỗ ở trước bên phải.\nU R U\' L\' U R\' U\' L xoay vòng ba góc còn lại; lặp đến khi tất cả vào chỗ.';

  @override
  String get introHoldYellowCorners =>
      'Vàng ở trên. Một góc đã đúng chỗ ở trước bên phải; nếu không có, góc nào cũng được.';

  @override
  String get introWhyYellowCorners =>
      'Nó xoay vòng ba góc và giữ nguyên góc trước bên phải, nên mỗi lần lặp lại đưa thêm góc về chỗ.';

  @override
  String get introHowTwistCorners =>
      'Giữ một góc chưa xong ở trước bên phải.\nLặp R\' D\' R D theo từng cặp đến khi màu vàng của nó hướng lên.\nChỉ xoay tầng trên cho góc tiếp theo; phần dưới sẽ trở lại ở góc cuối.';

  @override
  String get introHoldTwistCorners =>
      'Vàng ở trên, góc cần xoay ở trước bên phải. Giữa các góc chỉ xoay tầng trên, không bao giờ xoay cả khối.';

  @override
  String get introWhyTwistCorners =>
      'R\' D\' R D xoay góc và làm rối phần dưới, nhưng phần dưới trở lại khi mọi góc đã xoay xong. Dừng giữa chừng sẽ để nó bị rối.';

  @override
  String get introHowCfopIntro =>
      'Cross: bốn cạnh, lên kế hoạch trong lúc quan sát.\nF2L: mỗi góc được đưa vào cùng với cạnh của nó.\nOLL làm mặt trên thành màu vàng, rồi PLL đưa các viên về chỗ.';

  @override
  String get introHoldCfopIntro =>
      'Speedcuber làm dấu cộng ở dưới để nhìn trước các mảnh tiếp theo trong lúc xoay.';

  @override
  String get introWhyCfopIntro =>
      'Giải một góc cùng cạnh của nó tiết kiệm nhiều nước, và nhận diện trường hợp thay cho thử và sai.';

  @override
  String get introHowF2l =>
      'Tìm một góc và cạnh cùng màu với nó ở tầng trên.\nGhép chúng thành cặp ngay trên ô của chúng.\nĐưa cặp vào bằng ba hoặc bốn nước.';

  @override
  String get introHoldF2l =>
      'Dấu cộng ở dưới. Ô của cặp ở trước bên phải, hoặc trước bên trái với trường hợp đối xứng.';

  @override
  String get introWhyF2l =>
      'Góc và cạnh đã ghép cặp vào cùng nhau, nên hai tầng lớn lên cùng lúc thay vì từng mảnh.';

  @override
  String get introHowOll =>
      'Trước hết là dấu cộng vàng với F R U R\' U\' F\'.\nSau đó định hướng các góc, ví dụ bằng Sune.\nNhận diện trường hợp qua phần màu vàng bạn thấy.';

  @override
  String get introHoldOll =>
      'Vàng ở trên. Với Sune, góc duy nhất có vàng hướng lên đặt ở trước bên trái.';

  @override
  String get introWhyOll =>
      'Chia tầng cuối thành định hướng trước, hoán vị sau giúp số công thức ít.';

  @override
  String get introHowPll =>
      'Mặt trên đã toàn màu vàng.\nT-perm đổi chỗ góc; U-perm hoán vị vòng ba cạnh.\nĐọc màu các mặt bên để chọn công thức.';

  @override
  String get introHoldPll =>
      'Vàng ở trên. T-perm: headlights bên trái. U-perm: mặt đã xong ở phía sau.';

  @override
  String get introWhyPll =>
      'Khi tầng trên đã vàng hết, chỉ còn vị trí các mảnh sai, và vài lần hoán đổi là xong khối.';

  @override
  String get introHowTwoFirst =>
      'Chọn một góc trắng làm mốc, màu trắng hướng xuống.\nĐưa từng góc tiếp theo lên trên chỗ của nó, ở trước bên phải.\nLặp R U R\' U\' đến khi nó vào chỗ với các màu bên khớp nhau.';

  @override
  String get introHoldTwoFirst =>
      'Trắng ở dưới. Ô trống ở trước bên phải, góc của nó ngay phía trên ở tầng trên.';

  @override
  String get introWhyTwoFirst =>
      '2×2 không có tâm: góc đầu tiên bạn đặt quyết định màu của các góc bên cạnh, nên màu bên quan trọng, không chỉ màu trắng.';

  @override
  String get introHowTwoOll =>
      'Đếm số góc có màu vàng hướng lên.\nNếu có một, giữ nó ở trước bên trái và làm Sune: R U R\' U R U2 R\'.\nĐếm lại và lặp; tối đa ba lần Sune.';

  @override
  String get introHoldTwoOll =>
      'Trắng dưới, vàng trên. Trước mỗi lần Sune, góc có vàng hướng lên ở trước bên trái.';

  @override
  String get introWhyTwoOll =>
      'Sune xoay các góc trên mà không phá tầng trắng; đếm lại cho bạn biết cách cầm lần sau.';

  @override
  String get introHowTwoPbl =>
      'Tìm headlights: hai miếng dán trên cùng màu ở một mặt bên.\nCó headlights ở một mặt: đưa sang trái và làm T-perm.\nKhông có headlights: làm Y-perm từ bất kỳ phía nào, rồi chỉnh tầng trên.';

  @override
  String get introHoldTwoPbl =>
      'Trắng dưới, vàng trên. T-perm: headlights bên trái. Y-perm: mặt nào hướng về bạn cũng được.';

  @override
  String get introWhyTwoPbl =>
      'Khi tầng trên đã vàng, chỉ còn vị trí góc sai: T-perm đổi hai góc kề nhau, Y-perm đổi hai góc chéo.';

  @override
  String get introHowBigIntro =>
      'Không có tâm cố định: bốn viên tâm tạo nên màu của mỗi mặt.\nNước xoay kép như Rw xoay hai tầng cùng lúc.\nNước xoay tầng trong như 2R chỉ xoay một tầng bên trong.';

  @override
  String get introHoldBigIntro =>
      'Ban đầu cầm tùy ý: 4×4 không có tâm cố định, nên bạn tự chọn chỗ của mỗi màu.';

  @override
  String get introWhyBigIntro =>
      'Thu gọn gom tâm và mảnh cạnh để khối lớn được giải như 3×3.';

  @override
  String get introHowBigCenters =>
      'Trước hết kiểm tra thứ tự màu trên một góc.\nGhép hai tâm đối diện, rồi bốn tâm còn lại.\nCác lát trong di chuyển mảnh tâm; luôn trả lại lát bạn đã mở.';

  @override
  String get introHoldBigCenters =>
      'Mặt đang ghép ở phía trước; các tâm đã xong ở bên trái và phải, tránh vướng.';

  @override
  String get introWhyBigCenters =>
      'Một lát di chuyển tâm, và hoàn tác nó trả lại các tâm đã xong, nên chỉ mảnh bạn nhắm tới thay đổi.';

  @override
  String get introHowBigEdges =>
      'Tìm hai cánh có cùng hai màu.\nXếp chúng ở mặt trước và nối lại bằng Uw\'.\nĐổi vào một cạnh chưa ghép, rồi Uw trả các tâm về.';

  @override
  String get introHoldBigEdges =>
      'Cạnh đang ghép ở các lớp phía trước; cạnh đã xong cất ở tầng trên và tầng dưới.';

  @override
  String get introWhyBigEdges =>
      'Uw\' đẩy các tâm sang bên để hai cánh gặp nhau; Uw trả chúng về và công sức của bạn vẫn nguyên.';

  @override
  String get introHowBigParity =>
      'Giải 4×4 như 3×3 đến khi bị kẹt.\nMột cạnh bị lật: công thức dài parity OLL.\nHai cạnh đổi chỗ: 2R2 U2 2R2 Uw2 2R2 2U2.';

  @override
  String get introHoldBigParity =>
      'Tầng cuối ở trên. Parity OLL: cạnh bị lật ở phía trước. Parity PLL: hai cạnh đổi chỗ ở phía trước và phía sau.';

  @override
  String get introWhyBigParity =>
      'Các cánh có thể rơi vào trạng thái mà 3×3 không có; các công thức này xoay lát trong để hoàn tác đúng điều đó.';

  @override
  String get dirFaceR => 'Mặt phải';

  @override
  String get dirFaceL => 'Mặt trái';

  @override
  String get dirFaceU => 'Hàng trên';

  @override
  String get dirFaceD => 'Hàng dưới';

  @override
  String get dirFaceF => 'Mặt trước';

  @override
  String get dirFaceB => 'Mặt sau';

  @override
  String get dirMiddle => 'Tầng giữa';

  @override
  String get dirWholeCube => 'Cả khối';

  @override
  String dirLayerInner(int depth, String face) {
    return '$face, tầng $depth';
  }

  @override
  String dirLayerWide(int depth, String face) {
    return '$face, sâu $depth tầng';
  }

  @override
  String dirLayerBlock(int near, int far, String face) {
    return '$face, tầng $near–$far';
  }

  @override
  String get dirUp => 'Lên';

  @override
  String get dirDown => 'Xuống';

  @override
  String get dirLeft => 'Trái';

  @override
  String get dirRight => 'Phải';

  @override
  String get dirClockwise => 'Theo chiều kim đồng hồ';

  @override
  String get dirCounter => 'Ngược chiều kim đồng hồ';

  @override
  String get dirBackClockwise => 'Theo chiều kim đồng hồ, nhìn từ phía sau';

  @override
  String get dirBackCounter => 'Ngược chiều kim đồng hồ, nhìn từ phía sau';

  @override
  String get dirHalf => 'Xoay kép (180°)';

  @override
  String moveInstruction(String layer, String direction) {
    return '$layer — $direction';
  }

  @override
  String get dailyScrambleSteps => 'Xáo trộn từng bước';

  @override
  String get dailyScrambleGuide => 'Hướng dẫn xáo trộn 3D';

  @override
  String get dailyShowMoves => 'Hiện ký hiệu nước xoay';

  @override
  String get dailyHideMoves => 'Ẩn ký hiệu nước xoay';

  @override
  String get dailyScrambleGuideTitle => 'Hướng dẫn xáo trộn';

  @override
  String get phaseDailyScramble => 'Xáo khối của hôm nay';

  @override
  String get explainDailyScramble =>
      'Bắt đầu từ khối đã giải, mặt trắng ở trên và mặt xanh lá ở trước, rồi làm theo từng nước trên khối thật của bạn.';

  @override
  String get stageCenters => 'Dựng các khối tâm';

  @override
  String get stageEdges => 'Ghép cạnh ngoài & trong';

  @override
  String get stageParity => 'Xử lý parity';

  @override
  String get stageCrown1 => 'Tầng 1 (trắng)';

  @override
  String get stageCrown2 => 'Tầng 2';

  @override
  String get stageCrown3 => 'Tầng 3 (vàng)';

  @override
  String get stageOrient => 'Định hướng các viên';

  @override
  String get stageFinish => 'Hoàn thành khối';

  @override
  String get stageAsThree => 'Giải như 3×3';

  @override
  String get stageTwoByTwo => 'Giải khối 2×2';

  @override
  String stageHeader(int number, int total, String title) {
    return 'Giai đoạn $number/$total: $title';
  }

  @override
  String get solveAllStagesDone => 'Hoàn thành mọi giai đoạn. Làm tốt lắm!';

  @override
  String get trackFiveByFive => 'Professor\'s Cube 5×5';

  @override
  String get trackSixBySix => 'Khối 6×6';

  @override
  String get lessonFiveIntro => 'Làm quen với 5×5';

  @override
  String get lessonFiveIntroDesc =>
      'Tâm cố định, thanh tâm, cạnh giữa và cánh.';

  @override
  String get introGoalFiveIntro =>
      'Làm quen với 5×5: tâm cố định, thanh tâm, cạnh giữa và cánh.';

  @override
  String get introHowFiveIntro =>
      'Viên chính giữa mỗi mặt không bao giờ di chuyển.\nMỗi cạnh gồm một viên giữa và hai cánh.\nCác tầng trong di chuyển viên mà không động đến bên ngoài.';

  @override
  String get introHoldFiveIntro =>
      'Cầm tùy ý: ở 5×5 phần giữa mỗi mặt không bao giờ di chuyển, nên nó cho biết màu mặt đó.';

  @override
  String get introWhyFiveIntro =>
      'Các tâm cố định quyết định bảng màu, nên không thể ghép tâm sai thứ tự.';

  @override
  String get lessonFiveCenters => 'Tâm của 5×5';

  @override
  String get lessonFiveCentersDesc => 'Dựng mỗi tâm từ các thanh ba viên.';

  @override
  String get introGoalFiveCenters =>
      'Dựng khối tâm 3×3 cùng một màu trên mỗi mặt.';

  @override
  String get introHowFiveCenters =>
      'Bắt đầu từ mảnh giữa cố định: nó quyết định màu.\nGhép thanh 3 mảnh rồi trượt vào bằng một lát trong.\nNước đưa thanh vào cũng trả lại tâm đã xong.';

  @override
  String get introHoldFiveCenters =>
      'Tâm đang ghép ở phía trước hoặc phía trên; tâm đã xong ở dưới, bên trái hoặc bên phải.';

  @override
  String get introWhyFiveCenters =>
      'Lát vào, xoay trên, lát ra: lát đưa thanh vào cũng trả lại các tâm đã xong.';

  @override
  String get lessonFiveEdges => 'Cạnh của 5×5';

  @override
  String get lessonFiveEdgesDesc => 'Ghép hai cánh với cạnh giữa của chúng.';

  @override
  String get introGoalFiveEdges =>
      'Ghép mỗi cạnh giữa với hai cánh của nó để cả 12 cạnh trông như những viên liền.';

  @override
  String get introHowFiveEdges =>
      'Ghép mỗi cánh với cạnh giữa của nó ở mặt trước.\nXoay lát trong, đổi vào một cạnh chưa xong, xoay lại.\nVới các cạnh cuối: lát, lật, lát.';

  @override
  String get introHoldFiveEdges =>
      'Cạnh đang ghép ở phía trước; cạnh đã xong cất ở tầng trên và tầng dưới.';

  @override
  String get introWhyFiveEdges =>
      'Mở và đóng lát trong nối các cánh lại, trong khi tâm và cạnh đã cất trở về.';

  @override
  String get lessonFiveSolve => 'Giải 5×5 như 3×3';

  @override
  String get lessonFiveSolveDesc => 'Hoàn thành từng tầng, như khối 3×3.';

  @override
  String get introGoalFiveSolve =>
      'Giải khối 5×5 đã thu gọn như 3×3, từng tầng một, chỉ bằng các lượt xoay ngoài.';

  @override
  String get introHowFiveSolve =>
      'Từ giờ chỉ xoay lớp ngoài, nếu không các cạnh đã ghép sẽ tách ra.\nDấu cộng và góc trắng, tầng giữa, rồi tầng vàng.\nCác tâm cố định cho biết màu của mỗi mặt.';

  @override
  String get introHoldFiveSolve =>
      'Màu của tầng 1 ở dưới, y như 3×3; góc cần đưa vào ở trước bên phải.';

  @override
  String get introWhyFiveSolve =>
      'Xoay lát trong sẽ lại tách tâm và cạnh; xoay lớp ngoài coi mỗi khối như một mảnh của 3×3.';

  @override
  String get lessonFiveParity => 'Parity cạnh 5×5';

  @override
  String get lessonFiveParityDesc => 'Sửa cạnh có hai cánh bị đổi chỗ.';

  @override
  String get introGoalFiveParity =>
      'Sửa cạnh duy nhất có hai cánh ngoài bị đổi chỗ: parity duy nhất của 5×5.';

  @override
  String get introHowFiveParity =>
      'Nó hiện ra như một cạnh cuối trông như bị lật.\nLàm một lần công thức dài bằng lát trong.\n5×5 không có parity PLL.';

  @override
  String get introHoldFiveParity =>
      'Tầng cuối ở trên, cạnh có hai cánh đổi chỗ ở phía trước tầng trên.';

  @override
  String get introWhyFiveParity =>
      'Ở 5×5 chỉ hai cánh ngoài của một cạnh có thể đổi chỗ, nên một công thức là đủ.';

  @override
  String get lessonSixIntro => 'Làm quen với 6×6';

  @override
  String get lessonSixIntroDesc =>
      'Không có tâm cố định và mỗi cạnh có bốn viên.';

  @override
  String get introGoalSixIntro =>
      'Làm quen với 6×6: mười sáu viên tâm mỗi mặt và bốn viên mỗi cạnh.';

  @override
  String get introHowSixIntro =>
      'Không có tâm cố định: bạn chọn màu khi dựng.\nMỗi cạnh có cánh ngoài và cánh trong.\nNước xoay kép có thể di chuyển đến ba tầng.';

  @override
  String get introHoldSixIntro =>
      'Ban đầu cầm tùy ý: giống 4×4, khối 6×6 không có tâm cố định.';

  @override
  String get introWhySixIntro =>
      'Nếu bạn giải được 4×4 và 5×5, thì 6×6 là cùng cách thu gọn với khối lớn hơn.';

  @override
  String get lessonSixCenters => 'Tâm của 6×6';

  @override
  String get lessonSixCentersDesc => 'Dựng tâm 4×4 từ các thanh bốn viên.';

  @override
  String get introGoalSixCenters =>
      'Dựng khối tâm 4×4 cùng một màu liền trên mỗi mặt.';

  @override
  String get introHowSixCenters =>
      'Trước hết kiểm tra thứ tự màu trên một góc: không có tâm cố định.\nGhép thanh 4 mảnh rồi nối chúng lại.\nVới hai tâm cuối, di chuyển từng mảnh: lát, trên, hoàn tác.';

  @override
  String get introHoldSixCenters =>
      'Mặt đang ghép ở phía trước; tâm đã xong ở bên trái, bên phải hoặc ở dưới.';

  @override
  String get introWhySixCenters =>
      'Các thanh nối nhau bằng lát trong và mỗi lát đều được hoàn tác, nên tâm đã xong vẫn nguyên.';

  @override
  String get lessonSixEdges => 'Cạnh của 6×6';

  @override
  String get lessonSixEdgesDesc => 'Gom bốn viên của mỗi cạnh.';

  @override
  String get introGoalSixEdges =>
      'Gom bốn viên của mỗi cạnh để khối 6×6 có 12 cạnh hoàn chỉnh.';

  @override
  String get introHowSixEdges =>
      'Xếp các cánh ngoài và cánh trong của một cạnh ở mặt trước.\nTầng rộng sâu đưa cạnh vào và ra.\nĐừng bao giờ phá một cạnh đã xong để lấy một mảnh.';

  @override
  String get introHoldSixEdges =>
      'Cạnh đang ghép ở phía trước; cạnh đã xong cất ở trên và dưới.';

  @override
  String get introWhySixEdges =>
      'Lượt xoay rộng sâu đẩy tâm sang bên để các cánh gặp nhau, rồi trả chúng về.';

  @override
  String get lessonSixSolve => 'Giải 6×6 như 3×3';

  @override
  String get lessonSixSolveDesc => 'Hoàn thành từng tầng, như khối 3×3.';

  @override
  String get introGoalSixSolve =>
      'Giải khối 6×6 đã thu gọn như 3×3, từng tầng một, chỉ bằng các lượt xoay ngoài.';

  @override
  String get introHowSixSolve =>
      'Từ giờ chỉ xoay lớp ngoài: một lát trong sẽ làm vỡ tâm hoặc cạnh.\nCác tâm bạn đã ghép cho biết màu của mỗi mặt.\nDấu cộng và góc trắng, tầng giữa, rồi tầng vàng.';

  @override
  String get introHoldSixSolve =>
      'Màu của tầng 1 ở dưới, y như 3×3; góc cần đưa vào ở trước bên phải.';

  @override
  String get introWhySixSolve =>
      'Xoay lớp ngoài di chuyển mỗi tâm 4×4 và mỗi cạnh như một mảnh, y như 3×3.';

  @override
  String get lessonSixParity => 'Parity 6×6';

  @override
  String get lessonSixParityDesc => 'Một cạnh bị lật hoặc hai cạnh bị đổi chỗ.';

  @override
  String get introGoalSixParity =>
      'Sửa hai trường hợp của 6×6 mà 3×3 không bao giờ có: một cạnh bị lật hoặc hai cạnh bị đổi chỗ.';

  @override
  String get introHowSixParity =>
      'Giải như 3×3 đến khi bị kẹt.\nMột cạnh bị lật: công thức dài với 3Rw.\nHai cạnh đổi chỗ: công thức ngắn với các lượt xoay kép bên trong.';

  @override
  String get introHoldSixParity =>
      'Tầng cuối ở trên. Cạnh bị lật ở phía trước; hai cạnh đổi chỗ thì ở trước và sau.';

  @override
  String get introWhySixParity =>
      'Giống 4×4, khối 6×6 có thể kết thúc với một cạnh bị lật hoặc hai cạnh đổi chỗ; công thức lát trong sửa chúng và giữ nguyên phần còn lại.';

  @override
  String get stepFivePieces => 'Các viên của 5×5';

  @override
  String get stepFivePiecesBody =>
      'Mảnh giữa của mỗi mặt không bao giờ di chuyển, nên bảng màu không thể sai. Quanh nó có tám mảnh tâm: tâm góc và tâm cạnh không bao giờ đổi loại. Mỗi cạnh là một mảnh giữa với hai cánh.';

  @override
  String get stepFiveSlices => 'Ba kiểu xoay';

  @override
  String get stepFiveSlicesBody =>
      'Nước xoay ngoài di chuyển một mặt. Nước xoay kép di chuyển một mặt cùng tầng phía sau nó. Nước xoay tầng trong chỉ di chuyển một tầng bên trong: đó là cách các viên đổi chỗ mà không động đến bên ngoài.';

  @override
  String get stepFiveCenterBar => 'Thanh tâm';

  @override
  String get stepFiveCenterBarBody =>
      'Ghép một hàng ba mảnh tâm cùng màu, đưa vào bằng lát trong, xoay tầng trên rồi trả lát: nước đưa thanh vào cũng trả lại tâm đã xong. Ba thanh là một tâm.';

  @override
  String get stepFiveCenterSwap => 'Đổi chỗ mà không phá';

  @override
  String get stepFiveCenterSwapBody =>
      'Để di chuyển một viên tâm: xoay một tầng trong, xoay tầng trên, hoàn tác tầng trong, xoay tầng trên trở lại. Các tâm đã xong luôn được khôi phục.';

  @override
  String get stepFiveEdgePair => 'Ghép cánh với cạnh giữa';

  @override
  String get stepFiveEdgePairBody =>
      'Xếp một cánh cạnh cạnh giữa của nó ở mặt trước, hạ lát trong xuống, đổi vào một cạnh chưa xong bằng một trigger ngắn, rồi đưa lát trong trở lại.';

  @override
  String get stepFiveEdgeLast => 'Các cạnh cuối';

  @override
  String get stepFiveEdgeLastBody =>
      'Khi không còn cạnh trống để đổi, dùng lát, lật, lát: một lượt xoay rộng, một trigger ngắn và lượt xoay rộng trở lại ghép các cạnh cuối mà không phá cạnh đã xong.';

  @override
  String get stepFiveAsThree => 'Giờ nó là 3×3';

  @override
  String get stepFiveAsThreeBody =>
      'Khi tâm và cạnh đã xong, 5×5 hoạt động như một khối 3×3 lớn. Chỉ xoay lớp ngoài và đi từng tầng: dấu cộng và góc trắng, tầng giữa, rồi tầng vàng. 5×5 không có parity PLL.';

  @override
  String get stepFiveEdgeParity => 'Đổi chỗ hai cánh của cạnh cuối';

  @override
  String get stepFiveEdgeParityBack => 'Cạnh lỗi ở phía sau';

  @override
  String get stepFiveEdgeParityBody =>
      'Đôi khi cạnh cuối có hai cánh ngoài đổi chỗ nên trông như bị lật: parity duy nhất của 5×5. Giữ nó ở trước tầng trên và làm một lần công thức lát trong; mọi thứ khác trở về chỗ.';

  @override
  String get stepSixPieces => 'Các viên của 6×6';

  @override
  String get stepSixPiecesBody =>
      'Giống 4×4, khối 6×6 không có tâm cố định: mười sáu mảnh tâm tạo nên màu mỗi mặt, nên hãy kiểm tra thứ tự màu trên một góc trước. Mỗi cạnh có bốn cánh: hai ngoài và hai trong.';

  @override
  String get stepSixSlices => 'Xoay các tầng sâu hơn';

  @override
  String get stepSixSlicesBody =>
      'Nước xoay kép có thể di chuyển hai hoặc ba tầng tính từ một mặt. Các tầng trong ở tầng thứ hai hoặc thứ ba là công cụ cho tâm và cạnh.';

  @override
  String get stepSixCenterBar => 'Thanh bốn viên';

  @override
  String get stepSixCenterBarBody =>
      'Ghép các hàng bốn mảnh tâm cùng màu rồi trượt chúng cạnh nhau bằng các lát trong, hoàn tác mỗi lát, đến khi mặt thành một khối 4×4 một màu.';

  @override
  String get stepSixCenterSwap => 'Di chuyển từng viên một';

  @override
  String get stepSixCenterSwapBody =>
      'Xoay lát thứ ba, xoay tầng trên, hoàn tác, xoay lại: một mảnh tâm di chuyển và các tâm đã xong trở về. Dùng cho hai tâm cuối khi không thanh nào vừa.';

  @override
  String get stepSixEdgePair => 'Bốn viên, một cạnh';

  @override
  String get stepSixEdgePairBody =>
      'Gom bốn cánh của một cạnh ở mặt trước bằng tầng rộng sâu, đổi vào một cạnh chưa xong bằng một trigger ngắn, rồi xoay tầng rộng trở lại.';

  @override
  String get stepSixEdgeLast => 'Các cạnh cuối';

  @override
  String get stepSixEdgeLastBody =>
      'Ghép các cạnh cuối bằng một trigger ngắn giữa một lượt xoay rộng sâu và lượt hoàn tác của nó, để cạnh đã xong vẫn ghép nguyên. Đừng bao giờ phá cạnh đã xong để lấy một mảnh.';

  @override
  String get stepSixAsThree => 'Giờ nó là 3×3';

  @override
  String get stepSixAsThreeBody =>
      'Với tâm 4×4 và cạnh đã ghép, giải 6×6 như 3×3, từng tầng, chỉ xoay lớp ngoài. Một cạnh bị lật hoặc hai cạnh đổi chỗ ở cuối là parity, không phải lỗi.';

  @override
  String get stepSixOllParity => 'Một cạnh bị lật';

  @override
  String get stepSixOllParityBody =>
      'Một cạnh trông như bị lật ở tầng cuối là parity. Giữ nó ở trước tầng trên và làm công thức dài: nó lật cả bốn cánh, đổi chỗ cạnh trên trái và phải, và không chạm vào hai tầng đầu.';

  @override
  String get stepSixPllParity => 'Hai cạnh bị đổi chỗ';

  @override
  String get stepSixPllParityBody =>
      'Nếu ở cuối hai cạnh trông như đổi chỗ, giữ chúng ở trước và sau tầng trên và làm công thức ngắn bằng các lượt xoay kép bên trong: cả bốn cánh của hai cạnh đổi chỗ cho nhau.';

  @override
  String get stepSixWingRule => 'Bốn cánh hay hai?';

  @override
  String get stepSixWingRuleBody =>
      'Một cạnh 6×6 gồm 4 cánh. Trước khi sửa một cạnh trông như bị lật, hãy nhìn kỹ: nếu cả 4 cánh đều bị lật, dùng parity OLL 3 tầng thông thường; nếu chỉ 2 cánh trong bị lật, dùng parity cánh trong. Khối đang cho thấy trường hợp cánh trong.';

  @override
  String get stepSixInnerWingParity => 'Hai cánh trong bị lật';

  @override
  String get stepSixInnerWingParityBody =>
      'Ở đây các cánh ngoài của cạnh trên phía trước đều đúng, chỉ 2 cánh trong bị lật. Giữ cạnh đó ở trước tầng trên và chỉ xoay các lát thứ ba (3R, 3L): các cánh trong lật lại đúng và phần còn lại của khối vẫn được giải.';

  @override
  String get stageTwoFirstLayer => 'Dựng tầng dưới';

  @override
  String get stageTwoTopColor => 'Làm mặt trên một màu';

  @override
  String get stageTwoFinish => 'Hoàn thành các góc';

  @override
  String get explainTwoFirstLayer =>
      'Hoàn thành tầng dưới: bốn góc của nó khớp với nhau và với màu các mặt bên.';

  @override
  String get explainTwoTopColor =>
      'Xoay tầng trên cho đến khi cả bốn miếng dán ở trên cùng một màu, giữ nguyên tầng dưới.';

  @override
  String get explainTwoFinish =>
      'Đưa các góc cuối về đúng chỗ để hoàn thành khối.';

  @override
  String get tabSolve => 'Giải';

  @override
  String get tabScan => 'Quét';

  @override
  String get tabAcademy => 'Học viện';

  @override
  String get tabTrain => 'Luyện tập';

  @override
  String get openCubeSolver => 'Mở khối 3D & bộ giải';

  @override
  String progressFraction(int done, int total) {
    return '$done/$total';
  }

  @override
  String get trainTitle => 'Luyện tập';

  @override
  String get trainSubtitle => 'Mài giũa kỹ năng mỗi ngày.';

  @override
  String get settings => 'Cài đặt';

  @override
  String get settingsSoundHaptics => 'Âm thanh & rung';

  @override
  String get settingsSoundHapticsDesc =>
      'Tiếng click và rung khi bạn xoay khối.';

  @override
  String get settingsAnimationSpeed => 'Tốc độ hoạt ảnh mặc định';

  @override
  String get settingsAnimationSpeedDesc =>
      'Tốc độ xoay của khối khi phát các nước.';

  @override
  String get settingsResetProgress => 'Đặt lại tiến độ';

  @override
  String get settingsResetProgressDesc =>
      'Xóa các bài học đã hoàn thành và chuỗi ngày của bạn.';

  @override
  String get resetProgressTitle => 'Đặt lại toàn bộ tiến độ?';

  @override
  String get resetProgressBody =>
      'Các bài học đã hoàn thành và chuỗi ngày của bạn sẽ bị xóa. Không thể hoàn tác.';

  @override
  String get resetProgressDone => 'Đã đặt lại tiến độ.';

  @override
  String get cancel => 'Hủy';

  @override
  String get settingsPrivacyAds => 'Quyền riêng tư & quảng cáo';

  @override
  String get settingsPrivacyAdsDesc =>
      'Xem lại hoặc thay đổi lựa chọn đồng ý quảng cáo.';

  @override
  String get playbackPrevious => 'Trước';

  @override
  String get playbackNext => 'Tiếp';

  @override
  String fastSolveMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Giải xong trong $count nước!',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Cùng định hình phiên bản tiếp theo';

  @override
  String get feedbackBody =>
      'Bạn muốn đề xuất tính năng hay góp ý cho phiên bản tiếp theo của CubeMentor? Hãy viết cho chúng tôi tại:';

  @override
  String get feedbackEmailCopied =>
      'Không tìm thấy ứng dụng email, nên chúng tôi đã sao chép địa chỉ vào bộ nhớ tạm.';

  @override
  String get adWatchToUnlock => 'Xem quảng cáo';

  @override
  String get adLoading => 'Đang tải video ngắn…';

  @override
  String get adRewardNotEarned => 'Hãy xem hết video để mở khóa.';

  @override
  String get adUnavailableFreePass =>
      'Hiện không có video — lần này được mở khóa miễn phí.';

  @override
  String get settingsPrivacyAdsError =>
      'Không mở được tùy chọn quyền riêng tư. Hãy thử lại sau.';

  @override
  String get celebrateAnon => 'Giỏi lắm!';

  @override
  String get celebrateCubeSolved => 'Đã giải xong khối!';

  @override
  String get celebrateDailyDone => 'Hoàn thành thử thách hằng ngày!';

  @override
  String fastSolveRatio(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$count / $limit nước',
    );
    return '$_temp0';
  }

  @override
  String fastSolveRatioTooltip(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Mọi bài xáo trộn đều giải được trong tối đa $limit nước',
    );
    return '$_temp0';
  }

  @override
  String get patternsNotNow => 'Để sau';

  @override
  String get settingsColorScheme => 'Bảng màu khối Rubik';

  @override
  String get colorSchemeWestern => 'Phương Tây';

  @override
  String get colorSchemeJapanese => 'Nhật Bản';

  @override
  String get colorSchemeWesternDesc =>
      'Trắng đối diện vàng, xanh dương đối diện xanh lá';

  @override
  String get colorSchemeJapaneseDesc =>
      'Trắng đối diện xanh dương, vàng đối diện xanh lá';

  @override
  String dailyYourTime(String time) {
    return 'Thời gian của bạn: $time';
  }

  @override
  String timerInspectIntro(int seconds) {
    return 'Bạn có $seconds giây để quan sát khối. Chạm để bắt đầu đếm ngược.';
  }

  @override
  String get timerInspectTapReady => 'Chạm khi sẵn sàng bắt đầu giải';

  @override
  String timerInspectPlus2(int seconds) {
    return 'Quan sát quá $seconds giây nên đồng hồ tự chạy: phạt +2 giây';
  }

  @override
  String timerAvgOf(int count) {
    return 'Trung bình $count';
  }

  @override
  String get timerAvgNote => 'Trung bình bỏ thời gian tốt nhất và tệ nhất';

  @override
  String get timerPbSub => 'Lần tốt nhất';

  @override
  String get timerPlus2Caption => 'Phạt +2 giây';

  @override
  String get timerDnfCaption => 'Không hoàn thành (DNF)';

  @override
  String get timerDeleteCaption => 'Xóa lần giải này';

  @override
  String get patternBullsEye => 'Hồng tâm';

  @override
  String get patternFramedCenter => 'Tâm có khung';

  @override
  String get patternBlockCheckerboard => 'Bàn cờ khối';

  @override
  String get patternCubeInCubeInCube => 'Khối trong khối trong khối';

  @override
  String get patternUnionJack => 'Cờ Union Jack';

  @override
  String get patternKilt => 'Váy kilt';

  @override
  String get patternSixTs => 'Sáu chữ T';

  @override
  String get patternTwinPeaks => 'Đỉnh đôi';

  @override
  String get patternSpiral => 'Xoắn ốc';

  @override
  String get patternTetris => 'Tetris';

  @override
  String get patternSpots => 'Chấm giữa';

  @override
  String get patternStripes => 'Sọc';

  @override
  String get patternAnaconda => 'Trăn anaconda';

  @override
  String get patternZigzag => 'Ziczac';

  @override
  String get patternFourSpots => 'Bốn chấm';

  @override
  String get patternGreenMamba => 'Rắn mamba xanh';

  @override
  String get patternPlusMinus => 'Cộng trừ';

  @override
  String guideStepCounter(int current, int total) {
    return 'Bước $current / $total';
  }

  @override
  String guideMoveCounter(int current, int total) {
    return 'Nước $current / $total';
  }

  @override
  String fastMoveCounter(int current, int total) {
    return 'Nước $current / $total';
  }

  @override
  String get dailyStep1Title => 'Bước 1: Xáo trộn khối của bạn';

  @override
  String get dailyStep2Title => 'Bước 2: Giải khối';

  @override
  String dailyPersonalBest(String time) {
    return 'Kỷ lục cá nhân: $time';
  }

  @override
  String get dailyRecentDays => 'Những ngày gần đây';

  @override
  String dailyMilestone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuỗi $count ngày! Bạn đang rất phong độ!',
    );
    return '$_temp0';
  }

  @override
  String get dailyScrambledTitle => 'Đã xáo trộn xong! Giờ hãy giải nó';

  @override
  String get dailyCongratsTitle => 'Chúc mừng!';

  @override
  String dailyCongratsBody(String time) {
    return 'Bạn đã giải thử thách hôm nay trong $time.';
  }

  @override
  String get dailyCongratsDone => 'Quay lại thử thách';

  @override
  String patternsSizeChip(String size, int count) {
    return '$size • $count hoa văn';
  }

  @override
  String get doubleTurnBadge => 'Xoay hai lần · 180°';

  @override
  String get homeAcademy => 'Học viện';

  @override
  String get homePatterns => 'Hoa văn đẹp mắt';

  @override
  String get homePractice => 'Hẹn giờ & Thử thách ngày';

  @override
  String get homeTapToPlay => 'Chạm vào khối để chơi 3D';

  @override
  String get homeScanSolveDesc => 'Camera hoặc nhập tay';

  @override
  String get homeAcademyDesc => 'Bài học từng bước';

  @override
  String get homePatternsDesc => 'Họa tiết 3D ấn tượng';

  @override
  String homeAcademyCount(int done, int total) {
    return '$done / $total';
  }

  @override
  String homeDailyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
    );
    return '$_temp0';
  }

  @override
  String get homeDailyAwaits => 'Thử thách hôm nay đang chờ';

  @override
  String get scanChoiceSubtitle => 'Bạn muốn bắt đầu thế nào?';

  @override
  String get scanChoiceCamera => 'Quét bằng camera';

  @override
  String get scanChoiceCameraDesc =>
      'Đưa từng mặt vào camera và nhận lời giải.';

  @override
  String get academyAllSizes => 'Mọi kích thước';

  @override
  String homeAcademyProgress(int done, int total) {
    return 'Đã xong $done / $total bài học';
  }

  @override
  String academySizeProgress(String size, int done, int total) {
    return '$size • đã xong $done / $total';
  }

  @override
  String get lessonStageConcept => 'Khái niệm';

  @override
  String get lessonStageExamples => 'Ví dụ';

  @override
  String get lessonStagePractice => 'Thực hành';

  @override
  String get lessonStageNext => 'Bạn làm được rồi!';

  @override
  String lessonStageOf(int index, int total, String name) {
    return 'Giai đoạn $index/$total: $name';
  }

  @override
  String lessonExampleOf(int index, int total) {
    return 'Ví dụ $index/$total';
  }

  @override
  String lessonPracticeOf(int index, int total) {
    return 'Luyện tập $index/$total';
  }

  @override
  String lessonContinueDesc(String lesson) {
    return 'Đi thẳng tới $lesson.';
  }

  @override
  String get lessonFreePractice => 'Luyện tập tự do';

  @override
  String freePracticeBanner(String topic) {
    return 'Luyện tập tự do: giải khối từ đầu cho tới $topic!';
  }

  @override
  String get pieceColorSeparator => '-';

  @override
  String cueFaceTurn(String face) {
    return 'Xoay mặt có tâm $face theo hướng mũi tên. Tâm đứng yên; chỉ các viên xung quanh di chuyển.';
  }

  @override
  String cueTrigger(String front) {
    return 'Động tác tay phải, $front hướng về bạn: mặt phải lên, tầng trên sang trái, mặt phải xuống, tầng trên trở lại bên phải.';
  }

  @override
  String get cueTriggerBack =>
      'Lần thứ sáu liên tiếp đưa khối về đúng như lúc đầu. Sáu là con số kỳ diệu!';

  @override
  String cueSliceInner(String face) {
    return 'Chỉ xoay lớp bên trong cạnh mặt $face. Bản thân mặt đó đứng yên, nên các tâm bị tách ra.';
  }

  @override
  String cueSliceWide(String face) {
    return 'Xoay rộng: mặt $face và lớp bên trong cạnh nó xoay cùng nhau, như một lớp dày.';
  }

  @override
  String cueTurnCube(String top, String front) {
    return 'Xoay cả khối để tâm $top ở trên và tâm $front hướng về bạn.';
  }

  @override
  String get cueTurnTop =>
      'Chỉ xoay tầng trên theo mũi tên để chuẩn bị cho công thức tiếp theo.';

  @override
  String get cueAlignTop =>
      'Bước cuối: xoay tầng trên cho các màu thẳng hàng. Xong!';

  @override
  String cueCrossTop(String piece, String center) {
    return 'Cạnh $piece đang ở tầng trên. Xoay tầng trên đến khi nó nằm ngay trên tâm $center, rồi xoay mặt đó hai lần để đưa nó xuống.';
  }

  @override
  String cueCrossMiddle(String piece, String center) {
    return 'Cạnh $piece bị kẹt ở tầng giữa. Đưa nó lên trên, căn ngay trên tâm $center, rồi đưa xuống.';
  }

  @override
  String cueCrossFlipped(String piece, String center) {
    return 'Cạnh $piece đã đúng chỗ nhưng bị lật: màu trắng của nó quay sang bên. Lấy nó ra và đưa lên trên với trắng hướng lên, rồi đưa xuống cạnh tâm $center.';
  }

  @override
  String cueCrossBottom(String piece, String center) {
    return 'Kiểu CFOP: tầng dưới cũng được xoay. Đưa cạnh $piece xuống và xoay tầng dưới cho khớp với tâm $center.';
  }

  @override
  String cueCornerTop(String piece, String a, String b) {
    return 'Xoay tầng trên đến khi góc $piece nằm ngay trên chỗ của nó, giữa hai mặt $a và $b. Lặp lại động tác tay phải đến khi nó vào đúng chiều.';
  }

  @override
  String cueCornerTwisted(String piece) {
    return 'Góc $piece ở đúng ô nhưng bị xoay lệch. Một trigger đưa nó ra (một góc vàng vào thay); cứ lặp ở cùng ô đến khi nó vào lại với trắng hướng xuống. Đừng xoay cả khối để đuổi theo nó.';
  }

  @override
  String cueMiddleRight(String piece, String a, String b) {
    return 'Xoay tầng trên đến khi cạnh $piece khớp với tâm $a, rồi đưa nó xuống bên phải, vào khe giữa $a và $b.';
  }

  @override
  String cueMiddleLeft(String piece, String a, String b) {
    return 'Xoay tầng trên đến khi cạnh $piece khớp với tâm $a, rồi đưa nó xuống bên trái, vào khe giữa $a và $b.';
  }

  @override
  String cueMiddleFlipped(String piece, String a, String b) {
    return 'Cạnh $piece ở đúng ô nhưng bị lật. Đưa một cạnh vàng vào đó để đẩy nó lên trên, rồi đưa nó vào lại giữa $a và $b.';
  }

  @override
  String cueYellowLine(String front) {
    return 'Một đường vàng: xoay tầng trên để đường nằm ngang từ trái sang phải, giữ $front hướng về bạn, rồi làm công thức chữ thập vàng.';
  }

  @override
  String cueYellowL(String front) {
    return 'Một chữ L vàng: xoay tầng trên để chữ L chỉ về phía sau bên trái, giữ $front hướng về bạn, rồi làm công thức. Nó sẽ thành một đường.';
  }

  @override
  String cueYellowDot(String front) {
    return 'Chỉ có tâm là màu vàng: một chấm. Làm công thức một lần với $front hướng về bạn để được chữ L. Chấm có thể cần ba lượt, cứ tiếp tục.';
  }

  @override
  String cueEdgesMatch(String piece, String center) {
    return 'Xoay tầng trên đến khi cạnh $piece khớp với tâm $center.';
  }

  @override
  String cueEdgesSwap(String front) {
    return 'Hai cạnh đã khớp nằm ở phía sau và bên phải. Với $front hướng về bạn, làm phép đổi: cạnh trước và cạnh trái đổi chỗ cho nhau.';
  }

  @override
  String cueEdgesOpposite(String front) {
    return 'Các cạnh đã khớp nằm đối diện nhau. Làm phép đổi một lần với $front hướng về bạn; sau đó hai cạnh kề nhau sẽ khớp.';
  }

  @override
  String cueCornersCycle(String piece, String front) {
    return 'Góc $piece đã ở đúng chỗ. Giữ nó ở phía trước bên phải, $front hướng về bạn, rồi xoay vòng ba góc còn lại.';
  }

  @override
  String cueCornersNone(String front) {
    return 'Chưa có góc vàng nào đúng chỗ. Xoay vòng một lần với $front hướng về bạn; sau đó sẽ có một góc về đúng chỗ.';
  }

  @override
  String cueTwistCorner(String piece) {
    return 'Xoay góc $piece ở trước bên phải: lặp trigger dưới theo từng cặp đến khi màu vàng hướng lên. Các tầng dưới trông rối lúc này; chúng sẽ trở lại ở góc cuối!';
  }

  @override
  String cueTwistFour(String piece) {
    return 'Lần này góc $piece cần bốn lần động tác. Cứ tiếp tục: màu vàng luôn lên sau hai hoặc bốn lần.';
  }

  @override
  String get cueTwistNext =>
      'Chỉ xoay tầng trên để đưa góc bị xoắn tiếp theo ra phía trước bên phải. Đừng xoay cả khối lúc này!';

  @override
  String cueF2lPair(String piece, String edge, String a, String b) {
    return 'Ghép góc $piece với cạnh $edge ở tầng trên, rồi đưa cặp đó vào khe giữa $a và $b.';
  }

  @override
  String cueF2lStuck(String piece) {
    return 'Góc $piece bị kẹt trong khe cùng một cạnh sai. Trước hết đưa nó lên trên, rồi ghép cặp và đưa vào.';
  }

  @override
  String cueOllSune(String front) {
    return 'Với $front hướng về bạn, làm Sune để lật các góc vàng hướng lên.';
  }

  @override
  String cueOllSuneAgain(String front) {
    return 'Lần này một Sune chưa đủ. Xoay tầng trên và làm Sune thêm lần nữa, $front hướng về bạn.';
  }

  @override
  String cuePllCorners(String front) {
    return 'Hai góc cần đổi chỗ. Giữ cặp giống nhau (đèn pha) ở bên trái, $front hướng về bạn, rồi làm T-perm.';
  }

  @override
  String cuePllEdges(String piece) {
    return 'Các góc đã xong. Giữ cạnh $piece ở phía sau và xoay vòng ba cạnh còn lại bằng U-perm.';
  }

  @override
  String get cuePllNoEdge =>
      'Chưa có cạnh tầng trên nào khớp với tâm. Làm U-perm một lần từ phía nào cũng được; sau đó sẽ có một cạnh khớp.';

  @override
  String cueTwoSwapAdjacent(String front) {
    return 'Hai góc kề nhau ở tầng trên cần đổi chỗ. Giữ cặp giống nhau ở bên trái, $front hướng về bạn, rồi làm phép đổi.';
  }

  @override
  String cueTwoSwapDiagonal(String front) {
    return 'Hai góc cần đổi nằm chéo nhau. Làm phép đổi chéo với $front hướng về bạn.';
  }

  @override
  String cueCenterCycle(String color) {
    return 'Đưa viên tâm $color bị lạc về chỗ bằng hoán vị vòng 3 viên tâm: lớp trong, tầng trên, lớp trong, rồi trả lại tất cả.';
  }

  @override
  String cueCenterBar(String color) {
    return 'Cả một thanh viên tâm $color đang ở sai mặt. Nhấc nó lên bằng lớp trong, xoay tầng trên, rồi đưa nó về chỗ.';
  }

  @override
  String cueEdgePair(String piece) {
    return 'Ghép hai viên của cạnh $piece: căn chúng thẳng hàng, xoay lớp trong, đổi vào một cạnh chưa ghép bằng động tác tay phải, rồi xoay lớp trả lại.';
  }

  @override
  String cueEdgeLast(String piece) {
    return 'Các cạnh cuối: ghép cạnh $piece bằng công thức hai cạnh cuối, công thức giữ nguyên mọi cạnh đã xong.';
  }

  @override
  String cueParityOll(String front) {
    return 'Parity OLL: một cạnh trên bị lật, điều không bao giờ xảy ra ở 3×3. Giữ nó ở phía trước, $front hướng về bạn, và làm công thức parity trước mọi OLL thông thường.';
  }

  @override
  String get cueParityPll =>
      'Parity PLL: hai cạnh trên bị đổi chỗ, điều không bao giờ xảy ra ở 3×3. Giữ chúng ở trước và sau, làm công thức đổi parity, rồi chỉnh tầng trên.';

  @override
  String cueParityFive(String front) {
    return 'Parity cạnh: hai cánh ngoài của một cạnh bị đổi chỗ, parity duy nhất của 5×5. Giữ cạnh đó ở phía trước, $front hướng về bạn, và làm công thức sửa một lần.';
  }

  @override
  String cueParityInnerWing(String front) {
    return 'Parity cánh trong: chỉ 2 cánh trong của cạnh trên bị lật. Giữ nó ở phía trước, $front hướng về bạn, và chỉ xoay các lát thứ ba.';
  }

  @override
  String get wingRuleAllFour => 'Cả 4 cánh bị lật';

  @override
  String get wingRuleAllFourFix => 'Parity OLL 3 tầng (3Rw)';

  @override
  String get wingRuleInnerTwo => 'Chỉ 2 cánh trong bị lật';

  @override
  String get wingRuleInnerTwoFix => 'Parity cánh trong (3R)';

  @override
  String get onboardingSkip => 'Bỏ qua';

  @override
  String get onboardingNext => 'Tiếp';

  @override
  String get onboardingStart => 'Bắt đầu';

  @override
  String get onboardingWhatTitle => 'Khối của bạn, giải xong trong vài giây.';

  @override
  String get onboardingWhatBody => 'Giải, học và chơi mọi khối từ 2×2 đến 6×6.';

  @override
  String get onboardingScanTitle => 'Hướng camera, quét, xong!';

  @override
  String get onboardingScanBody => 'Hướng camera, làm theo lời giải 3D.';

  @override
  String get onboardingLearnTitle => 'Học trong Học viện';

  @override
  String get onboardingLearnBody =>
      'Bài học ngắn đưa bạn từ con số 0 đến khi giải xong.';

  @override
  String get scanChoiceManualDesc =>
      'Chạm nhập màu của từng mặt, từng nhãn dán một.';

  @override
  String get scanChoiceManual => 'Nhập màu thủ công';

  @override
  String get scanTryAgain => 'Thử lại';

  @override
  String get scanEditManually => 'Sửa màu thủ công';

  @override
  String get crownExplain =>
      'Tầng là một lát nằm ngang của khối: tầng 1 là tầng trắng ở dưới, tầng 2 là tầng giữa và tầng 3 là tầng vàng ở trên.';

  @override
  String get lessonObjectiveHeading => 'Nhiệm vụ của bạn';

  @override
  String get dirRowTop => 'Hàng trên của mặt trước';

  @override
  String get dirRowBottom => 'Hàng dưới của mặt trước';

  @override
  String get dirColumnRight => 'Cột phải của mặt trước';

  @override
  String get dirColumnLeft => 'Cột trái của mặt trước';

  @override
  String get solveChoiceTitle => 'Bạn muốn giải theo cách nào?';

  @override
  String get solveChoiceFastDesc => 'Lời giải ngắn nhất, từng bước xoay.';

  @override
  String get solveChoiceGuidedDesc => 'Học cách giải theo tầng từng bước một.';

  @override
  String get guidedSolvedTitle => 'Đã giải xong!';

  @override
  String get guidedSolvedBody => 'Bạn đã làm theo mọi bước và giải xong khối.';

  @override
  String get solveAgain => 'Giải lại';

  @override
  String get backToHome => 'Về trang chủ';

  @override
  String get dailyStatTime => 'Thời gian hôm nay';

  @override
  String get dailyStatBest => 'Kỷ lục cá nhân';

  @override
  String get dailyStatStreak => 'Chuỗi hiện tại';

  @override
  String get dailyStatBestStreak => 'Chuỗi dài nhất';

  @override
  String get privacyPolicyTitle => 'Chính sách quyền riêng tư';

  @override
  String get settingsPrivacyPolicyDesc =>
      'CubeMentor lưu gì và quảng cáo dùng gì.';

  @override
  String get privacyIntro =>
      'CubeMentor hoạt động không cần tài khoản và không có máy chủ riêng. Trang này giải thích những gì ở lại trên thiết bị của bạn và những gì đối tác quảng cáo của chúng tôi sử dụng.';

  @override
  String get privacyDataTitle => 'Dữ liệu của bạn ở lại trên thiết bị';

  @override
  String get privacyDataBody =>
      'Ngôn ngữ, cài đặt, tiến độ bài học, thời gian giải và chuỗi hằng ngày chỉ được lưu trên thiết bị này. Chúng tôi không có máy chủ nên không bao giờ nhận được chúng. Gỡ cài đặt ứng dụng sẽ xóa chúng.';

  @override
  String get privacyCameraTitle => 'Camera';

  @override
  String get privacyCameraBody =>
      'Camera chỉ được dùng khi bạn quét khối. Hình ảnh được phân tích ngay trên thiết bị để đọc màu nhãn dán; không ảnh hay video nào được lưu hoặc gửi đi.';

  @override
  String get privacyAdsTitle => 'Quảng cáo';

  @override
  String get privacyAdsBody =>
      'Ứng dụng hiển thị quảng cáo của Google AdMob. Google có thể dùng mã nhận dạng thiết bị và dữ liệu tương tác quảng cáo để hiển thị và đo lường quảng cáo, như mô tả trong chính sách quyền riêng tư của Google. Ở nơi pháp luật yêu cầu, bạn sẽ được hỏi ý kiến đồng ý trước và có thể thay đổi trong Cài đặt.';

  @override
  String get privacyContactTitle => 'Liên hệ';

  @override
  String privacyContactBody(String email) {
    return 'Có câu hỏi về quyền riêng tư? Hãy viết cho chúng tôi tại $email.';
  }

  @override
  String get scanTurnLeftShort => 'Xoay sang trái';

  @override
  String get scanTurnRightShort => 'Xoay sang phải';

  @override
  String get scanTurnDownShort => 'Lật xuống';

  @override
  String get scanTurnUpShort => 'Lật lên';

  @override
  String get scanFlipCube => 'Lật ngược khối (180°)';

  @override
  String get scanHoldStill => 'Giữ yên…';

  @override
  String get scanCaptured => 'Đã chụp!';

  @override
  String get scanSameFace => 'Mặt này đã được quét rồi';

  @override
  String get scanPreviewBadge =>
      'Xem trước · màu cuối cùng được kiểm tra sau 6 mặt';

  @override
  String get scanRescanThisFace => 'Quét lại mặt này';

  @override
  String get scanStartOverTitle => 'Bắt đầu lại?';

  @override
  String get scanStartOverBody =>
      'Thao tác này xóa cả 6 mặt đã quét. Để sửa một mặt, chỉ cần quét lại mặt đó.';

  @override
  String get scanZoomHint => 'Chạm vào một mặt để phóng to và sửa màu';

  @override
  String get scanFaceEditorDone => 'Xong';

  @override
  String get scanReportInaccurate => 'Báo cáo quét không chính xác';

  @override
  String get scanReportSaved =>
      'Đã lưu bản quét trên thiết bị này để giúp cải thiện trình quét.';

  @override
  String get scanReportCopy => 'Sao chép';

  @override
  String get scanReportCopied => 'Đã sao chép dữ liệu quét';

  @override
  String get scanReportFailed => 'Không lưu được bản quét.';

  @override
  String get scanIssueInnerCenters =>
      'Một số miếng dán tâm có vẻ sai: mỗi màu cần số tâm bằng nhau.';

  @override
  String get scanIssueEdges =>
      'Kiểm tra các miếng dán cạnh nhấp nháy: màu không khớp.';

  @override
  String solveTitle(int size) {
    return 'Giải $size×$size';
  }

  @override
  String get resetView => 'Đặt lại góc nhìn';

  @override
  String get holdTitle => 'Cầm khối như thế này';

  @override
  String get holdFlipBack =>
      'Mặt bạn quét cuối cùng là mặt dưới. Nghiêng phần trên về phía bạn một lần để mặt quét đầu tiên lại hướng về bạn.';

  @override
  String get holdPromptScanned =>
      'Cầm khối như khi quét mặt đầu tiên: mặt đó hướng về bạn, cùng mặt đó ở trên.';

  @override
  String get holdReady => 'Sẵn sàng, giải thôi';

  @override
  String get timerNewScramble => 'Xáo trộn mới';

  @override
  String get introDetailsToggle => 'Cách hoạt động';

  @override
  String get glossaryDaisy =>
      'Bông hoa = tâm vàng cùng bốn cạnh trắng xung quanh, giống một bông hoa.';

  @override
  String get glossaryPetal =>
      'Cánh hoa = một trong các cạnh trắng đó, nhãn trắng hướng lên.';

  @override
  String get glossarySune =>
      'Sune = tên một thuật toán ngắn 7 bước, xoay các góc trên cho đến khi mặt trên vàng hết.';

  @override
  String get glossaryPerms =>
      'T-perm, Y-perm, U-perm = các thuật toán đổi chỗ các mảnh ở tầng trên; chữ cái gợi ý hình dạng của lần đổi chỗ.';

  @override
  String get glossaryHeadlights =>
      'Headlights (đèn pha) = hai nhãn cùng màu nằm cạnh nhau ở một bên của tầng trên, như hai đèn pha ô tô.';

  @override
  String get glossaryParity =>
      'Parity = trường hợp không bao giờ có trên 3×3, ví dụ chỉ một cạnh bị lật. Đó không phải lỗi của bạn: một thuật toán đặc biệt sẽ sửa nó.';

  @override
  String get glossaryOllPll =>
      'OLL = làm cả mặt trên thành màu vàng. PLL = sau đó đưa các mảnh tầng trên về đúng chỗ.';

  @override
  String get glossaryF2l =>
      'F2L = hai tầng đầu: mỗi góc trắng vào chỗ cùng với cạnh giữa của nó.';

  @override
  String lessonMoveOf(int current, int total) {
    return 'Bước $current/$total';
  }

  @override
  String get patternSuperflipSub => 'Mọi cạnh đều bị lật';

  @override
  String get settingsDailyReminder => 'Nhắc nhở hằng ngày';

  @override
  String settingsDailyReminderDesc(String time) {
    return 'Nhắc lúc $time nếu thử thách hôm nay vẫn chưa xong';
  }

  @override
  String reminderEnabled(String time) {
    return 'Đã đặt nhắc nhở lúc $time mỗi ngày';
  }

  @override
  String get reminderPermissionDenied =>
      'Thông báo đang bị chặn. Hãy cho phép CubeMentor gửi thông báo trong cài đặt điện thoại để nhận nhắc nhở.';

  @override
  String get reminderChannelName => 'Nhắc nhở thử thách hằng ngày';

  @override
  String get reminderNotificationTitle => 'Thử thách hằng ngày đang chờ bạn';

  @override
  String get reminderNotificationBody =>
      'Một lượt xáo trộn mới đã sẵn sàng. Vài phút là giữ được chuỗi của bạn!';

  @override
  String dailyReminderOffer(String time) {
    return 'Bạn muốn được nhắc lúc $time cho thử thách ngày mai không?';
  }

  @override
  String get dailyReminderOfferAction => 'Nhắc tôi';

  @override
  String get privacyRemindersTitle => 'Nhắc nhở';

  @override
  String get privacyRemindersBody =>
      'Nhắc nhở hằng ngày luôn tắt trừ khi bạn bật nó. Hệ thống lên lịch nhắc nhở ngay trên thiết bị của bạn; không có gì được gửi cho chúng tôi hay bất kỳ ai. Bạn có thể tắt trong Cài đặt bất cứ lúc nào.';

  @override
  String get privacyDiagnosticsTitle => 'Báo cáo sự cố';

  @override
  String get privacyDiagnosticsBody =>
      'Ứng dụng không có dịch vụ báo cáo sự cố riêng. Nếu bạn cho phép điện thoại chia sẻ dữ liệu sử dụng và chẩn đoán với Google, Google Play có thể nhận báo cáo sự cố và hiệu năng theo chính sách riêng của họ; chúng tôi chỉ thấy chúng dưới dạng thống kê tổng hợp.';

  @override
  String get patternPlaySteps => 'Phát từng bước';

  @override
  String get patternPreviewHint => 'Kéo để xoay hoa văn và ngắm mọi mặt';

  @override
  String get scanPaintHint =>
      'Chọn một màu bên dưới rồi chạm vào ô màu để tô · Nhấn giữ một mặt để sửa phóng to';

  @override
  String get scanFaceEditorHint =>
      'Chạm vào ô màu để tô · Các dải xung quanh cho thấy các mặt kề bên';

  @override
  String get scanFriendlyRetry => 'Chưa đúng lắm? Không sao, hãy thử quét lại';

  @override
  String get scanScanAgain => 'Quét lại';

  @override
  String get solveSomethingWrong => 'Có gì đó không ổn?';

  @override
  String get solveRescanBody =>
      'Đã bắt đầu mà khối bị lẫn? Quét lại ngay và bạn sẽ có lời giải còn ngắn hơn!';

  @override
  String get solveRescanNow => 'Quét lại ngay';

  @override
  String get solveKeepGoing => 'Tiếp tục';

  @override
  String solvedInMoves(int count) {
    return 'Giải xong trong $count nước!';
  }

  @override
  String patternDoneInMoves(int count) {
    return 'Hoàn thành hoa văn trong $count nước!';
  }

  @override
  String get patternDoneBody =>
      'Đẹp quá! Xoay khối của bạn và ngắm từ mọi phía.';

  @override
  String get solvedCelebrationBody =>
      'Làm tốt lắm! Mỗi mặt lại chỉ còn một màu.';

  @override
  String get celebrationContinue => 'Tuyệt vời!';

  @override
  String get homePlay3d => 'Chơi 3D';

  @override
  String get infoMore => 'Tìm hiểu thêm';

  @override
  String freeEntriesUnlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang mở thêm $count bài học và hoa văn miễn phí…',
    );
    return '$_temp0';
  }

  @override
  String holdPill(String top, String front) {
    return 'Trên: $top · Trước: $front';
  }

  @override
  String get chunkTopTurn => 'Xoay tầng trên';

  @override
  String get chunkCubeTurn => 'Xoay cả khối';

  @override
  String get chunkRightTrigger => 'Móc phải';

  @override
  String get chunkLeftTrigger => 'Móc trái';

  @override
  String get chunkDownTrigger => 'Vặn góc';

  @override
  String get chunkTuckIn => 'Đưa vào';

  @override
  String get chunkHalfTurn => 'Xoay kép';

  @override
  String get chunkYellowCross => 'Máy tạo dấu cộng';

  @override
  String get chunkSune => 'Cá xoay';

  @override
  String get chunkEdgeSwap => 'Đổi cạnh';

  @override
  String get chunkCornerCycle => 'Đu quay góc';

  @override
  String get chunkEdgeRight => 'Trượt sang phải';

  @override
  String get chunkEdgeLeft => 'Trượt sang trái';

  @override
  String get chunkTPerm => 'Công tắc T';

  @override
  String get chunkUPerm => 'Đu quay cạnh';

  @override
  String get chunkYPerm => 'Nhảy chéo';

  @override
  String get chunkCenterCycle => 'Xáo tâm';

  @override
  String get chunkCenterBar => 'Trượt thanh';

  @override
  String get chunkEdgePair => 'Khóa kéo cạnh';

  @override
  String get chunkEdgeLast => 'Khóa kéo cuối';

  @override
  String get chunkParity => 'Sửa cạnh bị lật';

  @override
  String get chunkPllParity => 'Sửa đổi chỗ cạnh';

  @override
  String chunkRepeat(String name, int index, int count) {
    return '$name · $index/$count';
  }

  @override
  String get capCubeTurn =>
      'Xoay cả khối theo mũi tên: các tầng vẫn giữ nguyên.';

  @override
  String get capTopTurn => 'Chỉ xoay tầng trên để chuẩn bị bước tiếp theo.';

  @override
  String capCrossLineUp(String piece, String center) {
    return 'Chỉ xoay tầng trên đến khi cạnh $piece nằm ngay trên tâm $center.';
  }

  @override
  String capCrossDrop(String center) {
    return 'Xoay mặt $center hai lần: cạnh rơi xuống cạnh tâm trắng.';
  }

  @override
  String capCrossLift(String piece) {
    return 'Sai chỗ rồi! Xoay mặt đó hai lần để đưa cạnh $piece lên trên.';
  }

  @override
  String capCrossOutOfMiddle(String piece) {
    return 'Đưa cạnh $piece lên trên: mặt bên lên, xoay trên, mặt bên xuống.';
  }

  @override
  String capCrossPopFlipped(String piece) {
    return 'Cạnh $piece bị ngược. Xoay mặt trước một lần để lấy nó ra.';
  }

  @override
  String capCrossSideLineUp(String piece) {
    return 'Chỉ xoay mặt trên đến khi cạnh $piece ở trên bên phải, nhãn trắng quay sang phải.';
  }

  @override
  String capCrossSideDown(String center) {
    return 'Xoay mặt phải xuống: cạnh đến bên cạnh tâm $center.';
  }

  @override
  String get capCrossSideIn =>
      'Xoay mặt trước một lần: cạnh vào chỗ, màu trắng quay xuống.';

  @override
  String get capCrossSideRestore =>
      'Xoay mặt phải lên lại để các mảnh đã đặt trở về chỗ cũ.';

  @override
  String capCornerLineUp(String piece, String a, String b) {
    return 'Chỉ xoay tầng trên đến khi góc $piece nằm trên chỗ của nó, giữa $a và $b.';
  }

  @override
  String get capCornerTuck =>
      'Đưa vào: mặt phải lên, trên xoay đi, mặt phải xuống. Màu trắng nằm ở dưới.';

  @override
  String get capCornerRepeat =>
      'Lại trigger đó: mỗi lần góc xoay thêm một chút. Giữ chỗ ở trước bên phải.';

  @override
  String capCornerPop(String piece) {
    return 'Góc $piece bị kẹt ở chỗ của nó. Trigger đầu tiên này đẩy nó lên trên.';
  }

  @override
  String capCornerLast(String piece) {
    return 'Trigger cuối: góc $piece vào chỗ với màu trắng hướng xuống!';
  }

  @override
  String capMiddleLineUp(String piece, String center) {
    return 'Chỉ xoay tầng trên đến khi màu phía trước của cạnh $piece khớp với tâm $center.';
  }

  @override
  String capMiddleHalf1(String piece) {
    return 'Phần 1: đưa cạnh $piece ra xa và nâng góc của chỗ lên trên.';
  }

  @override
  String capMiddleHalf2(String a, String b) {
    return 'Phần 2: đưa góc xuống lại, cạnh rơi vào chỗ $a-$b.';
  }

  @override
  String capMiddlePopOut(String piece) {
    return 'Cạnh $piece bị kẹt ở chỗ của nó. Đưa một cạnh bất kỳ từ trên vào để đẩy nó ra.';
  }

  @override
  String capMiddleAgain(String piece) {
    return 'Giờ cạnh $piece ở trên: căn nó rồi đưa vào như trước.';
  }

  @override
  String get capYellowAimL =>
      'Chỉ xoay tầng trên để chữ L vàng chỉ về sau bên trái.';

  @override
  String get capYellowAimLine =>
      'Chỉ xoay tầng trên để đường vàng chạy từ trái sang phải.';

  @override
  String get capYellowDot =>
      'Chấm: chỉ có tâm vàng. Một lượt biến nó thành chữ L.';

  @override
  String get capYellowL => 'Hình chữ L: lượt này biến nó thành đường thẳng.';

  @override
  String get capYellowLine =>
      'Đường thẳng: thêm một lượt cuối là xong dấu cộng vàng!';

  @override
  String capEdgesTwoMatch(String piece, String center) {
    return 'Chỉ xoay tầng trên đến khi hai cạnh khớp, như cạnh $piece với $center. Hai cạnh khớp rồi, tuyệt!';
  }

  @override
  String get capEdgesSwap =>
      'Cạnh sau và cạnh phải đã khớp: bước đổi cạnh hoán đổi cạnh trước và cạnh trái.';

  @override
  String get capEdgesOpposite =>
      'Chỉ các cạnh đối diện khớp. Đổi một lần từ đây, rồi hai cạnh kề nhau sẽ khớp.';

  @override
  String capCornersHome(String piece) {
    return 'Góc $piece đã về đúng chỗ. Giữ nó ở trước bên phải trong khi ba góc kia di chuyển.';
  }

  @override
  String get capCornersNone =>
      'Chưa có góc vàng nào đúng chỗ. Một vòng từ đây sẽ đưa một góc về.';

  @override
  String capTwist(String piece) {
    return 'Trigger dưới, hai lần: góc $piece xoay một bước. Lặp theo cặp đến khi màu vàng ở trên.';
  }

  @override
  String get capTwistKeepGoing =>
      'Tiếp tục! Phía dưới trông lộn xộn; nó tự về khi xong góc cuối.';

  @override
  String get capTwistDone => 'Vàng đã ở trên: góc này xong rồi!';

  @override
  String cueCrossWrongSlot(String piece, String center) {
    return 'Cạnh $piece ở dưới nhưng sai chỗ. Đưa nó lên trên, căn trên tâm $center rồi đưa xuống.';
  }

  @override
  String cueCrossTopSide(String piece, String center) {
    return 'Cạnh $piece ở trên nhưng màu trắng quay ngang. Đưa nó lên trên bên phải, rồi phải xuống, trước, phải lên: nó vào cạnh tâm $center.';
  }

  @override
  String get stepCrossWrongSlot => 'Cạnh sai chỗ';

  @override
  String get stepCrossFlipped => 'Cạnh bị ngược tại chỗ';

  @override
  String get stepCrossTopSide => 'Màu trắng quay ngang';

  @override
  String get stepCrossTopSideBody =>
      'Một cạnh trắng ở trên có nhãn trắng quay ngang sẽ bị lật nếu xoay hai lần. Thay vào đó, đưa tâm màu còn lại của nó ra trước và xoay mặt trên đến khi cạnh nằm ở trên bên phải, màu trắng quay sang phải. Rồi xoay mặt phải xuống, xoay mặt trước một lần và xoay mặt phải lên lại.';

  @override
  String get stepCornersFacing => 'Màu trắng hướng về bạn';

  @override
  String get stepCornersStuck => 'Góc kẹt ở dưới';

  @override
  String get stepMiddleStuck => 'Cạnh kẹt tại chỗ';

  @override
  String get stepYellowLine => 'Trường hợp: đường thẳng';

  @override
  String get stepYellowL => 'Trường hợp: hình L';

  @override
  String get stepYellowDot => 'Trường hợp: chấm';

  @override
  String get stepEdgesAdjacent => 'Hai cạnh kề khớp';

  @override
  String get stepEdgesOpposite => 'Cạnh đối diện khớp';

  @override
  String get stepCornersTwice => 'Xoay vòng hai lần';

  @override
  String get stepCornersNoneHome => 'Chưa góc nào đúng chỗ';

  @override
  String get stepTwistMore => 'Góc cần bốn lần';

  @override
  String get stepTwoSuneTwice => 'Một góc hướng lên, kiểu đối xứng';

  @override
  String get lessonChallengeTitle => 'Thử thách với khối thật';

  @override
  String lessonChallenge(String stage) {
    return 'Hãy xáo khối của bạn và giải đến bước “$stage” 5 lần trước bài tiếp theo!';
  }

  @override
  String get lessonChallengeIntro =>
      'Cầm khối của bạn và thử mỗi bước trong bài này 5 lần, đến khi tay bạn thuộc lòng.';

  @override
  String get lessonChallengeScan => 'Quét khối lập phương của tôi';

  @override
  String get lessonChallengeOnScreen => 'Khối đã xáo trên màn hình';

  @override
  String get lessonShowWord => 'Hiện các từ mới';

  @override
  String get introAlgorithmsHeading => 'Công thức trong bài';

  @override
  String get lessonReplay => 'Học lại bài';

  @override
  String get cubeSecretsTitle => 'Bí mật khối lập phương';

  @override
  String cubeSecretsDiscovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã khám phá $count',
    );
    return '$_temp0';
  }

  @override
  String get cubeSecretsExplainer =>
      'Mỗi video bạn xem hết trong CubeMentor sẽ hé lộ một bí mật mới về khối lập phương. Bạn sẽ khám phá được bao nhiêu?';

  @override
  String get cubeSecretsCompare =>
      'So sánh với bạn bè — có khi họ đã khám phá nhiều bí mật hơn bạn, và bạn có thể ngó qua bí mật của họ!';

  @override
  String cubeSecretsNumber(int number) {
    return 'Bí mật #$number';
  }

  @override
  String cubeSecretsNextTitle(int number) {
    return 'Bí mật tiếp theo: #$number';
  }

  @override
  String get cubeSecretsNextBody =>
      'Một bí mật mới đang ẩn ở đây, chờ được hé lộ.';

  @override
  String cubeSecretsWatch(int number) {
    return 'Xem video để hé lộ Bí mật #$number';
  }

  @override
  String cubeSecretsUnlocked(int number) {
    return 'Đã mở khóa bí mật! (#$number)';
  }

  @override
  String get cubeSecretsThanks =>
      'Tuyệt quá! Nhờ xem video, bạn vừa mở khóa một bí mật khối lập phương hoàn toàn mới!';

  @override
  String get cubeSecretsAwesome => 'Tuyệt vời!';

  @override
  String get cubeSecretsNoVideo =>
      'Hiện chưa có video nào. Hãy thử lại sau ít phút nhé!';

  @override
  String get cubeSecretsAllFound =>
      'Bạn đã khám phá tất cả bí mật hiện có. Tiếp tục xoay nào!';

  @override
  String get cubeSecret1 =>
      'Khối 3×3 có thể bị xáo trộn theo 43.252.003.274.489.856.000 cách khác nhau. Nếu mỗi giây xem một cách thì mất khoảng 1,4 nghìn tỷ năm: gấp khoảng 100 lần tuổi của vũ trụ!';

  @override
  String get cubeSecret2 =>
      'Mọi khối 3×3 bị xáo trộn đều giải được trong 20 bước trở xuống. Để chứng minh điều đó vào năm 2010, người ta cần máy tính do Google tài trợ và khoảng 35 năm thời gian tính toán!';

  @override
  String get cubeSecret3 =>
      'Năm 2024, một robot do các kỹ sư Mitsubishi Electric chế tạo đã giải khối lập phương trong 0,305 giây: chỉ bằng một cái chớp mắt của bạn!';

  @override
  String get cubeSecret4 =>
      'Ernő Rubik, người phát minh ra khối lập phương này, mất hơn một tháng mới giải được câu đố của chính mình lần đầu tiên.';

  @override
  String get cubeSecret5 =>
      'Cứ lặp đi lặp lại một chuỗi bước bất kỳ, khối lập phương luôn trở về trạng thái đã giải. Chuỗi dài nhất cũng chỉ cần nhiều nhất 1.260 lần lặp!';

  @override
  String get cubeSecret6 =>
      'Những người giải bịt mắt giỏi nhất ghi nhớ hơn 60 khối bị xáo trộn, đeo bịt mắt rồi giải hết trong chưa đầy một giờ.';

  @override
  String get cubeSecret7 =>
      'Tháo rời khối lập phương rồi lắp lại các mảnh một cách ngẫu nhiên: chỉ 1 trong 12 lần là nó còn giải được.';

  @override
  String get cubeSecret8 =>
      'Chỉ khoảng 490 triệu trạng thái cần đủ 20 bước. Trong số 43 tỷ tỷ trạng thái, đó là khoảng 1 trên 90 tỷ!';

  @override
  String get cubeSecret9 =>
      'Năm 2019, một bàn tay robot do OpenAI huấn luyện đã học cách giải khối lập phương bằng một tay, kể cả khi đeo găng cao su hay bị một chú hươu cao cổ đồ chơi chọc vào!';

  @override
  String get cubeSecret10 =>
      'Năm 1981, cậu bé 12 tuổi Patrick Bossert viết một cuốn sách về cách giải khối lập phương, và sách bán được hơn một triệu bản!';

  @override
  String get cubeSecret11 =>
      'Làm R U R\' U\' sáu lần liên tiếp, khối của bạn sẽ về đúng trạng thái ban đầu. Thử ngay nhé!';

  @override
  String get cubeSecret12 =>
      'Năm 2019, một AI tên là DeepCubeA đã tự học cách giải khối lập phương mà không cần gợi ý nào của con người, và thường tìm ra lời giải ngắn nhất có thể.';

  @override
  String get cubeSecret13 =>
      'Năm 2023, Max Park giải khối 3×3 trong 3,13 giây tại một giải đấu chính thức. Những người giỏi nhất giờ chỉ cần khoảng 3 giây!';

  @override
  String get cubeSecret14 =>
      'Ở trạng thái \"superflip\", mọi cạnh đều bị lật còn mọi thứ khác trông như đã giải. Năm 1995, đây là trạng thái đầu tiên được chứng minh là cần đủ 20 bước.';

  @override
  String get cubeSecret15 =>
      'Năm 2015, Lucas Etter, 14 tuổi, trở thành người đầu tiên giải khối lập phương dưới 5 giây trong thi đấu: 4,90!';

  @override
  String get cubeSecret16 =>
      'Masterpiece Cube, làm năm 1995 bằng vàng thật và 185 carat đá quý, được định giá 1,5 triệu đô la.';

  @override
  String get cubeSecret17 =>
      'Năm 1981, các nhà toán học chỉ chứng minh được rằng mọi khối đều giải được trong 52 bước. Phải gần 30 năm nữa con số đó mới giảm xuống 20.';

  @override
  String get cubeSecret18 =>
      'Năm 2014, CubeStormer 3, một robot ghép từ gạch LEGO và một chiếc điện thoại, đã giải khối lập phương trong 3,253 giây.';

  @override
  String get cubeSecret19 =>
      'Năm 2017, nhà chế tạo câu đố người Pháp Grégoire Pfennig dựng một khối 33×33×33 hoạt động được với hơn 6.000 mảnh!';

  @override
  String get cubeSecret20 =>
      'Ernő Rubik làm khối lập phương đầu tiên năm 1974 bằng gỗ, để giúp sinh viên thiết kế của mình hiểu cách vật thể chuyển động trong không gian 3D.';

  @override
  String get cubeSecret21 =>
      'Giải vô địch thế giới đầu tiên, ở Budapest năm 1982, được thắng với thời gian 22,95 giây. Ngày nay hàng nghìn em nhỏ còn nhanh hơn thế.';

  @override
  String get cubeSecret22 =>
      'Có người đã giải khối lập phương dưới nước chỉ với một hơi thở, và Kỷ lục Guinness Thế giới ghi lại ai giải được nhiều nhất.';

  @override
  String get cubeSecret23 =>
      'Cuber Trung Quốc Que Jianyu lập Kỷ lục Guinness Thế giới khi giải ba khối lập phương trong lúc đang tung hứng chúng!';

  @override
  String get cubeSecret24 =>
      'Tony Fisher dựng một khối 3×3 khổng lồ có mỗi cạnh dài hơn 1,5 mét, và nó thật sự xoay được!';

  @override
  String get cubeSecret25 =>
      'Giải bằng chân từng là nội dung thi đấu chính thức đến năm 2019, và những người giỏi nhất hoàn thành trong chưa đầy 20 giây!';

  @override
  String get cubeSecret26 =>
      'Nếu ai đó chỉ xoắn một góc tại chỗ, khối lập phương sẽ không bao giờ giải được, dù bạn thử bao nhiêu bước.';

  @override
  String get cubeSecret27 =>
      'Trên khối 3×3, bạn không bao giờ có thể đổi chỗ chỉ hai mảnh mà giữ nguyên mọi thứ khác: việc đổi chỗ luôn đi theo cặp.';

  @override
  String get cubeSecret28 =>
      'Trong phim \"Mưu cầu hạnh phúc\" (2006), nhân vật của Will Smith gây ấn tượng với người sếp tương lai khi giải khối lập phương trên một chuyến taxi.';

  @override
  String get cubeSecret29 =>
      'Trong phim WALL-E (2008) của Pixar, chú robot nhỏ đưa cho EVE xem một khối lập phương, và cô giải xong trong nháy mắt.';

  @override
  String get cubeSecret30 =>
      'Năm 2014, Google mừng sinh nhật lần thứ 40 của khối lập phương bằng một Doodle mà bạn có thể xoay và chơi thật.';

  @override
  String get cubeSecret31 =>
      'Jessica Fridrich, người làm cho phương pháp giải nhanh phổ biến nhất trở nên nổi tiếng, là giáo sư đại học nghiên cứu các thông điệp ẩn trong ảnh kỹ thuật số.';

  @override
  String get cubeSecret32 =>
      'Năm 1976, Terutoshi Ishige nhận bằng sáng chế ở Nhật Bản cho một khối gần như y hệt, do ông tự mình nghĩ ra.';

  @override
  String get cubeSecret33 =>
      'Từ năm 1972, khi khối 3×3 còn chưa ra đời, Larry Nichols đã đăng ký sáng chế một câu đố 2×2 có các mảnh gắn với nhau bằng nam châm.';

  @override
  String get cubeSecret34 =>
      'Ở nội dung ít bước nhất, người chơi có một giờ cùng giấy bút để tìm lời giải ngắn nhất có thể. Kỷ lục chỉ là 16 bước!';

  @override
  String get cubeSecret35 =>
      'Hầu hết các khối bị xáo trộn ngẫu nhiên có lời giải ngắn nhất đúng 18 bước.';

  @override
  String get cubeSecret36 =>
      'Nếu chỉ tính các lần xoay một phần tư vòng, tức nửa vòng là hai bước, thì mọi khối đều giải được trong 26 bước. Điều này được chứng minh năm 2014.';

  @override
  String get cubeSecret37 =>
      'Khối 4×4 có khoảng 7,4 × 10^45 trạng thái: một số có 46 chữ số!';

  @override
  String get cubeSecret38 =>
      'Khối 7×7, khối lớn nhất trong các giải đấu chính thức, có nhiều trạng thái đến mức con số đó dài 161 chữ số.';

  @override
  String get cubeSecret39 =>
      'Năm 2013, Mats Valk trở thành người đầu tiên phá mốc 6 giây trong thi đấu, với 5,55.';

  @override
  String get cubeSecret40 =>
      'Năm 2018, Yusheng Du giải khối lập phương trong 3,47 giây, và kỷ lục thế giới đó đứng vững gần năm năm.';

  @override
  String get cubeSecret41 =>
      'Kỷ lục thế giới của khối 2×2 đã xuống dưới nửa giây. Chớp mắt một cái là bỏ lỡ!';

  @override
  String get cubeSecret42 =>
      'Những người giải bịt mắt giỏi nhất ghi nhớ và giải khối 3×3 trong tổng cộng chưa đến 15 giây, tính cả lúc ghi nhớ!';

  @override
  String get cubeSecret43 =>
      'Người giải bịt mắt biến các mảnh thành chữ cái, rồi biến chữ cái thành những từ và câu chuyện ngộ nghĩnh để nhớ toàn bộ khối.';

  @override
  String get cubeSecret44 =>
      'Năm 2016, robot Sub1 Reloaded trở thành cỗ máy đầu tiên giải khối lập phương trong chưa đầy một giây: 0,637!';

  @override
  String get cubeSecret45 =>
      'Năm 2018, hai sinh viên MIT chế tạo một robot giải khối lập phương trong 0,38 giây.';

  @override
  String get cubeSecret46 =>
      'Năm 2011, Oskar van Deventer thiết kế một khối 17×17×17 hoạt động được, in từng mảnh bằng máy in 3D.';

  @override
  String get cubeSecret47 =>
      'Khi hình trên các tâm cũng phải đúng, khối 3×3 có số trạng thái gấp 2.048 lần khối thường.';

  @override
  String get cubeSecret48 =>
      'Megaminx có 12 mặt và khoảng 10^68 trạng thái: một số có 69 chữ số.';

  @override
  String get cubeSecret49 =>
      'Khối 2×2 có 3.674.160 trạng thái, và trạng thái nào cũng giải được trong 11 bước trở xuống.';

  @override
  String get cubeSecret50 =>
      'Các nhà toán học dùng khối lập phương để dạy \"lý thuyết nhóm\", một nhánh toán học về những thao tác có thể kết hợp và đảo ngược.';

  @override
  String get cubeSecret51 =>
      'Từ khối đã giải có 18 bước xoay khác nhau, và chỉ sau hai bước đã có 243 trạng thái khác nhau.';

  @override
  String get cubeSecret52 =>
      'Chỉ cần lật một cạnh tại chỗ cũng khiến khối 3×3 không thể giải được, cho đến khi bạn lật nó lại.';

  @override
  String get cubeSecret53 =>
      'Khối 4×4 không có tâm cố định. Vì vậy các khối lớn có \"parity\": những trường hợp kỳ lạ không bao giờ xảy ra trên khối 3×3.';

  @override
  String get cubeSecret54 =>
      'Trên khối 3×3, các tâm không bao giờ đổi chỗ cho nhau. Vì vậy màu trắng luôn đối diện màu vàng trên khối tiêu chuẩn.';

  @override
  String get cubeSecret55 =>
      'Phim tài liệu \"The Speed Cubers\" (2020) của Netflix kể về tình bạn giữa hai nhà vô địch Feliks Zemdegs và Max Park.';

  @override
  String get cubeSecret56 =>
      'Cuber người Úc Feliks Zemdegs liên tục phá kỷ lục thế giới 3×3 trong suốt thập niên 2010.';

  @override
  String get cubeSecret57 =>
      'Khối lập phương lần đầu được bán ở Hungary năm 1977, với tên gọi \"Khối lập phương ma thuật\".';

  @override
  String get cubeSecret58 =>
      'Khối lập phương được bán trên toàn thế giới từ năm 1980, và hàng trăm triệu khối đã được bán ra: một trong những món đồ chơi bán chạy nhất mọi thời đại.';

  @override
  String get cubeSecret59 =>
      'Năm 1983, khối lập phương còn đóng vai chính trong phim hoạt hình sáng thứ Bảy của riêng mình, là một khối ma thuật có khuôn mặt.';

  @override
  String get cubeSecret60 =>
      'Khối lập phương nằm trong bộ sưu tập thiết kế của Bảo tàng Nghệ thuật Hiện đại ở New York.';

  @override
  String get cubeSecret61 =>
      'World Cube Association, tổ chức điều hành các giải đấu chính thức, được thành lập năm 2004. Từ đó đến nay hàng trăm nghìn người đã tham gia thi đấu.';

  @override
  String get cubeSecret62 =>
      'Các giải đấu khối lập phương chính thức được tổ chức ở hơn 100 quốc gia.';

  @override
  String get cubeSecret63 =>
      'Những cuber nhanh nhất xoay hơn 10 lần mỗi giây trong lúc giải.';

  @override
  String get cubeSecret64 =>
      'Các cuber hàng đầu có thể giải khối 3×3 chỉ bằng một tay trong chưa đầy 7 giây.';

  @override
  String get cubeSecret65 =>
      'Các phương pháp giải nhanh nổi tiếng được đặt theo tên người phát minh: Roux theo Gilles Roux, và ZZ theo Zbigniew Zborowski.';

  @override
  String get cubeSecret66 =>
      'Phương pháp giải nhanh CFOP có 78 công thức chỉ riêng cho tầng cuối: 57 cho OLL và 21 cho PLL.';

  @override
  String get cubeSecret67 =>
      'Phương pháp cho người mới cần khoảng 100 bước. Các speedcuber dùng CFOP trung bình chỉ mất khoảng 55 đến 60 bước.';

  @override
  String get cubeSecret68 =>
      'Jessica Fridrich chia sẻ phương pháp giải nhanh của mình trên internet từ năm 1997, và đến nay nó vẫn phổ biến nhất.';

  @override
  String get cubeSecret69 =>
      'Thuật toán hai giai đoạn của Herbert Kociemba, ra đời năm 1992, tìm được lời giải khoảng 20 bước cho bất kỳ khối nào trong tích tắc.';

  @override
  String get cubeSecret70 =>
      'Các chữ cái chỉ bước xoay như R, U và F bắt nguồn từ nhà toán học David Singmaster vào khoảng năm 1980.';

  @override
  String get cubeSecret71 => 'Mẫu bàn cờ chỉ cần ba bước: M2 E2 S2.';

  @override
  String get cubeSecret72 =>
      'Các cuber đặt tên vui cho những công thức yêu thích, như Sune, Niklas và T-perm.';

  @override
  String get cubeSecret73 =>
      'Khi thi đấu, bạn có 15 giây để quan sát khối trước khi đồng hồ chạy, nhưng không được xoay các tầng.';

  @override
  String get cubeSecret74 =>
      'Đồng hồ thi đấu bắt đầu chạy khi bạn nhấc tay khỏi tấm cảm ứng và dừng khi bạn đặt cả hai tay trở lại.';

  @override
  String get cubeSecret75 =>
      'Trong \"trung bình của 5\", lần nhanh nhất và chậm nhất bị loại, rồi lấy trung bình ba lần còn lại.';

  @override
  String get cubeSecret76 =>
      'Từ khoảng năm 2016, hầu hết khối tốc độ có nam châm bên trong. Chúng giúp các tầng khớp gọn vào vị trí.';

  @override
  String get cubeSecret77 =>
      'Dưới nắp mỗi tâm của khối tốc độ có giấu một con ốc và một lò xo, để bạn chỉnh cho chặt hơn hoặc lỏng hơn.';

  @override
  String get cubeSecret78 =>
      'Các speedcuber bôi dầu silicon chuyên dụng vào khối của mình để xoay nhanh và mượt hơn.';

  @override
  String get cubeSecret79 =>
      'Khối thông minh có Bluetooth gửi từng lần xoay của bạn đến một ứng dụng trên điện thoại.';

  @override
  String get cubeSecret80 =>
      'Các cuber nhanh hiếm khi xoay cả khối. Thay vào đó, họ gảy các tầng bằng những \"finger trick\" nhanh nhẹn.';

  @override
  String get cubeSecret81 =>
      'Square-1 đổi hình dạng khi bạn xoay, nên muốn giải thì trước hết phải đưa nó về lại hình lập phương.';

  @override
  String get cubeSecret82 =>
      'Clock là nội dung thi đấu chính thức không có mặt nào xoay cả: bạn vặn các mặt đồng hồ và ấn các chốt.';

  @override
  String get cubeSecret83 =>
      'Pyraminx là câu đố hình kim tự tháp có 933.120 trạng thái, chưa kể các đỉnh rất dễ.';

  @override
  String get cubeSecret84 =>
      'Mirror Blocks là khối 3×3 có mọi mặt cùng một màu. Bạn giải nó dựa vào hình dạng và kích thước của các mảnh.';

  @override
  String get cubeSecret85 =>
      'Void Cube là khối 3×3 hoàn toàn không có tâm: bạn có thể nhìn xuyên qua lỗ ở mỗi mặt.';

  @override
  String get cubeSecret86 =>
      'Trên Gear Cube, xoay một mặt sẽ làm các bánh răng nhỏ quanh cả khối quay theo.';

  @override
  String get cubeSecret87 =>
      'Floppy Cube là khối 3×3 được ép dẹt còn một tầng, nên rất hợp làm câu đố xoay đầu tiên.';

  @override
  String get cubeSecret88 =>
      'Ở Nhật Bản, nhiều khối dùng cách phối màu khác: màu trắng đối diện màu xanh dương thay vì màu vàng.';

  @override
  String get cubeSecret89 =>
      'Các nghệ sĩ ghép những bức chân dung khổng lồ từ hàng trăm khối, xoay từng khối để mặt của nó thành vài điểm ảnh của bức tranh.';

  @override
  String get cubeSecret90 =>
      'Nhiều kỷ lục thế giới về khối lập phương do các bạn tuổi teen lập nên.';

  @override
  String get cubeSecret91 =>
      'Khối 2×2 hoàn toàn không có tâm, nên bạn có thể coi góc nào cũng là góc đứng yên.';

  @override
  String get cubeSecret92 =>
      'Khối 3×3 có 26 mảnh nhìn thấy được: 8 góc, 12 cạnh và 6 tâm.';

  @override
  String get cubeSecret93 =>
      'Mỗi góc có 3 nhãn dán, mỗi cạnh có 2 và mỗi tâm chỉ có 1: tổng cộng 54 nhãn dán trên khối 3×3.';

  @override
  String get cubeSecret94 =>
      'Khối lập phương nguyên bản ở Hungary có tên \"Bűvös kocka\", tiếng Hungary nghĩa là \"Khối lập phương ma thuật\".';

  @override
  String get cubeSecret95 =>
      'Năm 2020, Ernő Rubik viết cuốn sách \"Cubed\" kể câu chuyện về phát minh của mình.';

  @override
  String get cubeSecret96 =>
      'Pyraminx, Megaminx, Square-1 và Clock đều là nội dung thi đấu chính thức, bên cạnh các khối từ 2×2 đến 7×7.';

  @override
  String get cubeSecret97 =>
      'Ở các giải đấu chính thức, máy tính tạo ra mọi lượt xáo trộn, nên không ai có thể luyện trước đúng khối đó.';

  @override
  String get cubeSecret98 =>
      'Khối 3×3 có 6 màu, và mỗi màu có mặt đối diện riêng không bao giờ thay đổi.';

  @override
  String get cubeSecret99 =>
      'Các cuber gọi thời gian tốt nhất của mình là \"PB\", viết tắt của \"personal best\", tức kỷ lục cá nhân.';

  @override
  String get cubeSecret100 =>
      'Bạn có thể giải khối lập phương bắt đầu từ mặt nào cũng được: màu của các tâm luôn cho biết mỗi mảnh thuộc về đâu.';

  @override
  String coachRepeatOf(int count, int total) {
    return '$count / $total';
  }

  @override
  String get coachMessyBottom =>
      'Tầng dưới trông lộn xộn — cứ tiếp tục, nó sẽ tự về chỗ!';

  @override
  String get coachYellowDone => 'Xong mặt vàng!';

  @override
  String challengeStarLabel(int number, int total) {
    return 'Lần giải thật $number / $total';
  }

  @override
  String challengeProgress(int count, int total) {
    return 'Đánh dấu một ngôi sao sau mỗi lần giải thật: $count/$total';
  }

  @override
  String get challengeAllDone => 'Xong cả 5! Bạn là cuber thật sự!';

  @override
  String get holdFlipYellowTitle => 'Lật màu vàng lên trên';

  @override
  String get holdFlipYellowBody =>
      'Xoay cả khối để tâm vàng ở trên và màu trắng ở dưới. Giữ nguyên như vậy suốt lúc giải, giống như trong Học viện.';

  @override
  String get cubeSecretsDiscoveredTitle => 'Bí mật đã khám phá';

  @override
  String get stepTwoFlip => 'Lật khối lại';

  @override
  String get stepTwoFlipBody =>
      'Mặt trắng đã xong! Lật khối lại: trắng ở dưới, vàng ở trên. Giờ đếm số góc có màu vàng hướng lên: không, một hoặc hai. Tiếp theo là một bước xoay vui giúp tất cả thành màu vàng.';

  @override
  String get stepCornersRight => 'Trắng hướng sang phải';

  @override
  String get stepMiddleWrongSlot => 'Cạnh nằm sai ô';

  @override
  String get stepMiddleWrongSlotBody =>
      'Một cạnh không có màu vàng có thể nằm trong ô của cạnh khác. Đưa một cạnh bất kỳ từ trên vào ô đó để đẩy nó lên trên, rồi căn thẳng và đưa nó vào đúng chỗ.';

  @override
  String get stepTwistThree => 'Ba góc bị xoắn';

  @override
  String get stepTwistAll => 'Cả bốn góc bị xoắn';

  @override
  String get stepF2lWhiteUp => 'Trắng hướng lên trên';

  @override
  String get stepF2lWhiteUpBody =>
      'Góc có màu trắng hướng lên chưa thể đưa vào. Nâng ô lên, xoay tầng trên hai lần rồi hạ ô xuống: giờ màu trắng quay sang bên và góc với cạnh thành một cặp. Sau đó đưa cặp vào.';

  @override
  String get stepF2lSplit => 'Góc và cạnh tách rời';

  @override
  String get stepF2lSplitBody =>
      'Nếu góc và cạnh của nó nằm tách rời ở tầng trên, hãy ghép chúng trước khi đưa vào. Dùng ô trống: nâng nó lên, xoay tầng trên để kéo hai viên lại gần rồi hạ xuống. Khi chúng nằm cạnh nhau thành cặp, đưa vào.';

  @override
  String get stepF2lStuck => 'Viên bị kẹt trong ô';

  @override
  String get stepF2lStuckBody =>
      'Góc hoặc cạnh bị kẹt trong ô, hoặc ghép nhầm viên, phải được lấy ra trước. Đưa nó lên trên bằng một động tác chèn ngắn, rồi ghép cặp và đưa vào như mọi cặp khác.';

  @override
  String get stepOllNoneUp => 'Không góc vàng nào hướng lên';

  @override
  String get stepOllNoneUpBody =>
      'Không góc nào có màu vàng ở trên? Xoay tầng trên đến khi màu vàng của góc trước-trái hướng sang trái, rồi làm Sune. Đếm lại và cầm cho lần Sune tiếp theo: một góc vàng-hướng-lên duy nhất đặt ở trước-trái.';

  @override
  String get stepOllTwoUp => 'Hai góc vàng hướng lên';

  @override
  String get stepOllTwoUpBody =>
      'Có hai góc có màu vàng ở trên? Xoay tầng trên đến khi màu vàng của góc trước-trái hướng về bạn, rồi làm Sune. Đếm lại và lặp lại; nhiều nhất ba lần Sune.';

  @override
  String get stepPllDiagonal => 'Không có headlights';

  @override
  String get stepPllDiagonalBody =>
      'Không có headlights ở mặt nào nghĩa là hai góc chéo nhau cần đổi chỗ: làm Y-perm từ bất kỳ phía nào. Sau đó xem các cạnh: nếu chưa xong, hoàn tất bằng U-perm.';

  @override
  String get stepPllUTwice => 'Cạnh xoay ngược chiều';

  @override
  String get stepPllNoEdge => 'Không cạnh nào khớp';

  @override
  String get stepBigCenterBar => 'Ghép một tâm';

  @override
  String get stepBigCenterBarBody =>
      'Ghép hai mảnh tâm cùng màu thành một thanh, trượt nó lên mặt của nó bằng lát trong, xoay tầng trên rồi trả lát. Ghép một tâm, rồi tâm đối diện, rồi bốn tâm xung quanh.';

  @override
  String get stepLastTwoCenters => 'Hai tâm cuối cùng';

  @override
  String get stepLastTwoCentersBody =>
      'Khi chỉ còn hai tâm, đổi nguyên thanh giữa chúng: nâng một thanh bằng lát trong, xoay tầng trên nửa vòng rồi trả lại. Bốn tâm còn lại vẫn hoàn chỉnh.';

  @override
  String get stepEdgeFlipped => 'Cánh bị lật';

  @override
  String get stepEdgeFlippedBody =>
      'Đôi khi cánh khớp màu bị lật: màu của nó quay sai hướng nên hai viên không ghép được. Trước tiên lật cạnh đó tại chỗ bằng Máy lật cánh, rồi ghép như thường lệ: lát, đổi vào, trả lát.';

  @override
  String get stepParityCorners => 'Hai góc bị đổi chỗ';

  @override
  String get stepParityCornersBody =>
      'Chỉ hai góc trên trông như bị đổi chỗ và không có gì khác? Đó cũng là parity PLL. Giữ chúng ở phía trước, làm công thức sửa đổi chỗ cạnh, xoay tầng trên để chúng sang bên phải, rồi kết thúc bằng T-perm.';

  @override
  String cueMiddleWrongSlot(String piece, String a, String b) {
    return 'Cạnh $piece nằm sai ô ở tầng giữa. Đưa một cạnh bất kỳ từ trên vào ô đó để đẩy nó ra, rồi căn thẳng và đưa nó vào giữa $a và $b.';
  }

  @override
  String cueOllNoneUp(String front) {
    return 'Không góc vàng nào hướng lên. Xoay tầng trên để góc trước-trái hiện màu vàng ở bên trái, với $front hướng về bạn, rồi làm Sune.';
  }

  @override
  String cueOllTwoUp(String front) {
    return 'Hai góc vàng hướng lên. Xoay tầng trên để góc trước-trái hiện màu vàng về phía bạn, với $front hướng về bạn, rồi làm Sune.';
  }

  @override
  String get cuePllEdgesAgain =>
      'Ba cạnh đã xoay ngược chiều. Giữ mặt đã xong ở phía sau và làm U-perm thêm một lần.';

  @override
  String cueEdgeFlipped(String piece) {
    return 'Cánh $piece bị lật nên chưa ghép được. Lật cạnh tại chỗ bằng Máy lật cánh, rồi ghép: lát, đổi vào, trả lát.';
  }

  @override
  String get cueParityCorners =>
      'Parity PLL trá hình: chỉ hai góc trông như bị đổi chỗ. Giữ chúng ở trước, làm công thức sửa đổi chỗ cạnh, rồi kết thúc bằng một lần xoay tầng trên và T-perm.';

  @override
  String capMiddlePopWrong(String piece) {
    return 'Cạnh $piece nằm sai ô. Đưa một cạnh bất kỳ từ trên vào để đẩy nó ra.';
  }

  @override
  String get chunkEdgeFlip => 'Máy lật cánh';

  @override
  String get holdPillHint => 'Chạm để xoay khối 3D về lại góc nhìn này';

  @override
  String get algorithmPractice => 'Luyện công thức';

  @override
  String get algorithmPracticeAgain => 'Luyện lại';

  @override
  String lessonExampleDone(int index) {
    return 'Xong ví dụ $index — giỏi lắm!';
  }

  @override
  String lessonPracticeDone(int index) {
    return 'Xong bài luyện tập $index — tuyệt vời!';
  }

  @override
  String get algoPurposeRightTriggerIntro =>
      'Nhấc góc trước-phải ra rồi đặt lại: mẫu bốn bước mà hầu hết các công thức đều dựa vào.';

  @override
  String get algoPurposeRightTrigger =>
      'Đưa góc nằm trên ô trước-phải xuống tầng dưới; lặp lại cho đến khi nó vào đúng chỗ.';

  @override
  String get algoPurposeLeftTrigger =>
      'Đưa góc nằm trên ô trước-trái xuống tầng dưới; lặp lại cho đến khi nó vào đúng chỗ.';

  @override
  String get algoPurposeDownTrigger =>
      'Xoay tại chỗ góc trên trước-phải; lặp lại cho đến khi mặt vàng của nó hướng lên.';

  @override
  String get algoPurposeEdgeRight =>
      'Đưa cạnh trên-trước vào ô bên phải của tầng giữa.';

  @override
  String get algoPurposeEdgeLeft =>
      'Đưa cạnh trên-trước vào ô bên trái của tầng giữa.';

  @override
  String get algoPurposeYellowCross =>
      'Lật các cạnh trên để biến chấm, hình L hoặc đường thẳng vàng thành dấu cộng vàng.';

  @override
  String get algoPurposeSune =>
      'Xoay ba góc trên cùng lúc để hoàn thành mặt vàng mà không phá các tầng bên dưới.';

  @override
  String get algoPurposeEdgeSwap =>
      'Đổi chỗ cạnh trên phía trước và phía trái, phần còn lại của dấu cộng vàng giữ nguyên.';

  @override
  String get algoPurposeCornerCycle =>
      'Đưa ba góc trên đi vòng tròn, còn góc trước-phải đứng yên.';

  @override
  String get algoPurposeTPerm =>
      'Đổi chỗ hai góc trên cạnh nhau (và hai cạnh trên) mà không làm xáo trộn các tầng bên dưới.';

  @override
  String get algoPurposeTPermTwo =>
      'Đổi chỗ hai góc trên cạnh nhau mà không làm xáo trộn tầng dưới.';

  @override
  String get algoPurposeYPerm =>
      'Đổi chỗ hai góc trên đối nhau theo đường chéo (và hai cạnh trên) mà không làm xáo trộn các tầng bên dưới.';

  @override
  String get algoPurposeYPermTwo =>
      'Đổi chỗ hai góc trên đối nhau theo đường chéo mà không làm xáo trộn tầng dưới.';

  @override
  String get algoPurposeUPerm =>
      'Đưa ba cạnh trên đi vòng tròn, còn cả bốn góc giữ nguyên chỗ.';

  @override
  String get algoPurposeCenterBar =>
      'Trượt một dải viên tâm từ trên xuống tâm mặt trước, rồi đưa lớp cắt về chỗ cũ.';

  @override
  String get algoPurposeCenterCycle =>
      'Xoay vòng ba viên tâm để đưa mảnh còn thiếu vào mà không phá các tâm đã xong.';

  @override
  String get algoPurposeEdgePair =>
      'Ghép hai viên cạnh giống nhau thành một cạnh rồi cất đi, các tâm vẫn nguyên vẹn.';

  @override
  String get algoPurposeEdgeLast =>
      'Ghép đôi hai cạnh cuối cùng cùng lúc, các tâm vẫn được giữ nguyên.';

  @override
  String get algoPurposeEdgeFlip =>
      'Lật tại chỗ cạnh trước-phải để các mảnh của nó có thể ghép đôi.';

  @override
  String get algoPurposeOllParity =>
      'Lật đúng một cạnh trên, trường hợp không bao giờ có trên 3×3 (parity OLL).';

  @override
  String get algoPurposeFiveParity =>
      'Sửa cạnh cuối cùng của 5×5 không ghép được bằng cách đổi chỗ hai mảnh ngoài của nó.';

  @override
  String get algoPurposePllParity =>
      'Đổi chỗ cạnh trên phía trước và phía sau, điều không thể làm trên 3×3 (parity PLL).';
}
