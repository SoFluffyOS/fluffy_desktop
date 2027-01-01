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
  String get gameStartEmpty => 'Bắt đầu từ trống';

  @override
  String get gameHint => 'Bấm vào một nút trong game để gán phím.';

  @override
  String get gameTapHint => 'Kéo nó vào đúng nút của game.';

  @override
  String get gameMoveHint =>
      'Kéo nó vào cần di chuyển của game, rồi kéo góc ra tới mép cần.';

  @override
  String get gamePressKey => 'Nhấn một phím trên bàn phím.';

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
  String get gameLabelsClear => 'Tên phím khi chơi: rõ';

  @override
  String get gameLabelsFaint => 'Tên phím khi chơi: mờ';

  @override
  String get gameLabelsHidden => 'Tên phím khi chơi: ẩn';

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
  String get gameClose => 'Đóng';

  @override
  String get gameDone => 'Xong';
}
