// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'game_controls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class GameControlsLocalizationsVi extends GameControlsLocalizations {
  GameControlsLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get gameControls => 'Phím chơi game';

  @override
  String get gameControlsOff => 'Tắt phím chơi game (F12)';

  @override
  String get gameControlsOn => 'Bật phím chơi game (F12)';

  @override
  String get gameStart => 'Chơi bằng bàn phím';

  @override
  String get gameStartAbout =>
      'Gán phím cho các nút trong game. Một số game online không cho phép và có thể khóa tài khoản của bạn, nên hãy xem luật của game trước.';

  @override
  String get gameStartMove => 'Bắt đầu với W A S D';

  @override
  String get gameStartShooter => 'Bắt đầu cho game bắn súng';

  @override
  String get gameStartEmpty => 'Bắt đầu từ trống';

  @override
  String get gameHint => 'Bấm vào một nút trong game để gán phím.';

  @override
  String get gameTapHint => 'Kéo nó vào đúng nút của game.';

  @override
  String gameChatHint(String key) {
    return '$key mở khung chat của game. Lúc đó phím dùng để gõ chữ, đến khi nhấn Enter hoặc Esc.';
  }

  @override
  String get gameChatOn =>
      'Nút này mở khung chat: phím gõ chữ đến khi nhấn Enter';

  @override
  String get gameChatOff => 'Nút này không mở khung chat';

  @override
  String get gameTyping => 'Đang gõ chữ. Nhấn Enter hoặc Esc để chơi tiếp.';

  @override
  String get gameMoveHint =>
      'Kéo nó vào cần di chuyển của game, rồi kéo góc ra tới mép cần.';

  @override
  String gameLookHint(String key, double speed) {
    final intl.NumberFormat speedNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String speedString = speedNumberFormat.format(speed);

    return 'Kéo nó vào chỗ trống mà game dùng để xoay góc nhìn. Nhấn $key để xoay bằng chuột, nhấn Esc để lấy lại chuột. Tốc độ: $speedString';
  }

  @override
  String get gamePressKey => 'Nhấn một phím trên bàn phím.';

  @override
  String get gamePressKeyOrMouse =>
      'Nhấn một phím trên bàn phím, hoặc chọn nút chuột ở đây. Nút chuột chỉ dùng được khi chuột đang xoay góc nhìn.';

  @override
  String gameKeyUsed(String key) {
    return 'Phím $key đã được dùng. Hãy nhấn phím khác.';
  }

  @override
  String gameKeyReserved(String key) {
    return 'Không dùng được phím $key ở đây. Hãy nhấn phím khác.';
  }

  @override
  String get gameKeyUnknown =>
      'Không dùng được phím đó ở đây. Hãy nhấn phím khác.';

  @override
  String get gameAddMove => 'Thêm phím di chuyển';

  @override
  String get gameAddLook => 'Xoay góc nhìn bằng chuột';

  @override
  String get gameSlower => 'Xoay chậm hơn';

  @override
  String get gameFaster => 'Xoay nhanh hơn';

  @override
  String get gameMouseLeft => 'Nút chuột trái';

  @override
  String get gameMouseRight => 'Nút chuột phải';

  @override
  String get gameMouseMiddle => 'Nút chuột giữa';

  @override
  String get gameChangeKey => 'Đổi phím';

  @override
  String get gameSetWalk => 'Đặt phím đi bộ';

  @override
  String gameClearWalk(String key) {
    return 'Bỏ phím đi bộ $key';
  }

  @override
  String get gameRemove => 'Xóa điều khiển này';

  @override
  String get gameUndo => 'Hoàn tác';

  @override
  String get gameMore => 'Thêm';

  @override
  String get gameLabels => 'Tên phím khi chơi';

  @override
  String get gameLabelsClear => 'Rõ';

  @override
  String get gameLabelsFaint => 'Mờ';

  @override
  String get gameLabelsHidden => 'Ẩn';

  @override
  String get gameOpenFile => 'Mở tệp phím chơi game';

  @override
  String get gameSaveFile => 'Lưu thành tệp';

  @override
  String get gameSaved => 'Đã lưu. Tệp chỉ có các phím và vị trí của chúng.';

  @override
  String get gameNotSaved => 'Không lưu được tệp vào đó.';

  @override
  String get gameNotRead => 'Không đọc được tệp đó.';

  @override
  String get gameNotLayout => 'Tệp đó không có phím chơi game nào.';

  @override
  String get gameBarDown => 'Chuyển thanh này xuống dưới';

  @override
  String get gameBarUp => 'Chuyển thanh này lên trên';

  @override
  String gameTapControl(String key) {
    return 'Chạm: $key';
  }

  @override
  String get gameTapNoKey => 'Chạm, chưa có phím';

  @override
  String gameLookControl(String key) {
    return 'Xoay góc nhìn: $key';
  }

  @override
  String gameMoveControl(String keys) {
    return 'Di chuyển: $keys';
  }

  @override
  String get gameSetUp => 'Đặt phím lên';

  @override
  String get gameSetLeft => 'Đặt phím trái';

  @override
  String get gameSetDown => 'Đặt phím xuống';

  @override
  String get gameSetRight => 'Đặt phím phải';

  @override
  String get gameSetLook => 'Đặt phím để xoay bằng chuột';

  @override
  String get gameClose => 'Đóng';

  @override
  String get gameDone => 'Xong';
}
