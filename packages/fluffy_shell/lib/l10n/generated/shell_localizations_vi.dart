// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class ShellLocalizationsVi extends ShellLocalizations {
  ShellLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get switcherCancel => 'Hủy chuyển cửa sổ';

  @override
  String get notifications => 'Thông báo';

  @override
  String get notificationsClose => 'Đóng thông báo';

  @override
  String get notificationsClearAll => 'Xóa tất cả';

  @override
  String get notificationsOpenHere =>
      'Chọn một thông báo để mở ứng dụng của nó ở đây';

  @override
  String get notificationsEmpty => 'Không có thông báo';

  @override
  String get notificationsEmptyHint => 'Thông báo mới sẽ hiện ở đây.';

  @override
  String get notificationDismiss => 'Đóng';

  @override
  String notificationReplyTo(String app) {
    return 'Trả lời $app';
  }

  @override
  String get notificationSend => 'Gửi';

  @override
  String get doNotDisturb => 'Không làm phiền';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Đang tắt tiếng $device';
  }

  @override
  String get doNotDisturbOn => 'Bật';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Tắt trên $device';
  }

  @override
  String get doNotDisturbOff => 'Tắt';

  @override
  String get battery => 'Pin';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => 'Đang dùng pin';

  @override
  String get batteryCharging => 'Đang sạc';

  @override
  String get batteryChargingUsb => 'Đang sạc qua USB';

  @override
  String get batteryChargingWireless => 'Đang sạc không dây';

  @override
  String get notificationAgeNow => 'vừa xong';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giờ',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Hôm qua';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => 'Không gửi được. Hãy thử lại.';

  @override
  String get launcherSearch => 'Tìm ứng dụng';

  @override
  String get launcherPinned => 'Đã ghim vào dock';

  @override
  String get launcherNotPinned => 'Chưa ghim';

  @override
  String get launcherOpenWindows => 'Cửa sổ đang mở';

  @override
  String get launcherRecent => 'Gần đây';

  @override
  String get launcherNoApps => 'Không có ứng dụng nào';

  @override
  String get launcherNoMatches => 'Không có ứng dụng phù hợp';

  @override
  String get launcherAllApps => 'Tất cả ứng dụng';

  @override
  String get launcherResults => 'Kết quả tìm kiếm';

  @override
  String get launcherKeys => 'Enter để mở   ·   Esc để đóng';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ứng dụng',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'Mở';

  @override
  String appOpenNamed(String app) {
    return 'Mở $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Chuyển đến';

  @override
  String get windowRestore => 'Khôi phục';

  @override
  String get windowMinimize => 'Thu nhỏ';

  @override
  String get dockLauncher => 'Trình khởi chạy';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Ẩn dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thông báo, $count mới',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Pin $level%, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thêm $count từ $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Thu gọn';

  @override
  String get notificationsOngoing => 'Đang diễn ra';

  @override
  String get mediaNowPlaying => 'Đang phát';

  @override
  String get mediaPlay => 'Phát';

  @override
  String get mediaPause => 'Tạm dừng';

  @override
  String get mediaNext => 'Tiếp theo';

  @override
  String get mediaPrevious => 'Trước đó';

  @override
  String mediaPosition(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get mediaPositionLabel => 'Vị trí';

  @override
  String notificationProgress(int percent) {
    return 'Đã xong $percent%';
  }

  @override
  String get notificationInProgress => 'Đang xử lý';

  @override
  String get mediaUnknownTitle => 'Không rõ tên';

  @override
  String get takeScreenshot => 'Chụp màn hình';

  @override
  String get soundVolume => 'Âm lượng';

  @override
  String get soundMute => 'Tắt tiếng';

  @override
  String get soundChooseOutput => 'Chọn nơi phát âm thanh';

  @override
  String get soundPlayHere => 'Phát âm thanh ở đây';

  @override
  String get panelSettings => 'Cài đặt';
}
