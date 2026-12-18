// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class DesktopLocalizationsVi extends DesktopLocalizations {
  DesktopLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appLaunch => 'Mở';

  @override
  String get appOpen => 'Mở';

  @override
  String appOpenNamed(String app) {
    return 'Mở $app';
  }

  @override
  String get appOpenNewWindow => 'Mở cửa sổ mới';

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Cửa sổ $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowActivate => 'Chuyển đến';

  @override
  String get windowRestore => 'Khôi phục';

  @override
  String get windowMinimize => 'Thu nhỏ';

  @override
  String get windowMaximize => 'Phóng to';

  @override
  String get windowClose => 'Đóng';

  @override
  String get windowMenu => 'Menu cửa sổ';

  @override
  String get windowSnapLeft => 'Xếp sang trái';

  @override
  String get windowSnapRight => 'Xếp sang phải';

  @override
  String windowOpening(String app) {
    return 'Đang mở $app';
  }

  @override
  String get windowAccessDenied => 'Không có quyền truy cập';

  @override
  String get windowDisconnected => 'Mất kết nối';

  @override
  String get windowLaunchFailed => 'Không mở được ứng dụng';

  @override
  String get retry => 'Thử lại';

  @override
  String get snapLeftHalf => 'Nửa trái';

  @override
  String get snapRightHalf => 'Nửa phải';

  @override
  String get snapTopLeft => 'Góc trên bên trái';

  @override
  String get snapTopRight => 'Góc trên bên phải';

  @override
  String get snapBottomLeft => 'Góc dưới bên trái';

  @override
  String get snapBottomRight => 'Góc dưới bên phải';

  @override
  String get dockLauncher => 'Trình khởi chạy';

  @override
  String get dockHide => 'Ẩn dock';

  @override
  String get dockShow => 'Hiện dock';

  @override
  String get dockPin => 'Ghim vào dock';

  @override
  String get dockUnpin => 'Bỏ ghim khỏi dock';

  @override
  String get notifications => 'Thông báo';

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
  String batteryLabel(int level, String state) {
    return 'Pin $level%, $state';
  }

  @override
  String get launcherSearch => 'Tìm ứng dụng';

  @override
  String get launcherShow => 'Mở trình khởi chạy';

  @override
  String get launcherClose => 'Đóng trình khởi chạy';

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
  String get switcherCancel => 'Hủy chuyển cửa sổ';

  @override
  String get switcherKeys => 'Thả phím để chuyển   ·   Esc để hủy';

  @override
  String switcherHold(String keys, String key) {
    return 'Giữ $keys, nhấn $key để chọn tiếp';
  }

  @override
  String switcherBack(String keys) {
    return '$keys để quay lại';
  }

  @override
  String get switcherRelease => 'Thả phím để chuyển';

  @override
  String get desktop => 'Màn hình nền';

  @override
  String get desktopMenu => 'Menu màn hình nền';

  @override
  String get desktopSettings => 'Cài đặt';

  @override
  String get desktopLightTheme => 'Dùng giao diện sáng';

  @override
  String get desktopDarkTheme => 'Dùng giao diện tối';

  @override
  String get desktopSideBySide => 'Xếp cạnh nhau';

  @override
  String get desktopMinimizeAll => 'Thu nhỏ tất cả';

  @override
  String desktopNumber(int number) {
    return 'Màn hình nền $number';
  }

  @override
  String desktopPosition(int number, int total) {
    return 'Màn hình nền $number/$total';
  }

  @override
  String get desktopNew => 'Màn hình nền mới';

  @override
  String desktopClose(int number) {
    return 'Đóng màn hình nền $number';
  }

  @override
  String windowMoveToDesktop(int number) {
    return 'Chuyển sang màn hình nền $number';
  }

  @override
  String get windowMoveToNewDesktop => 'Chuyển sang màn hình nền mới';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsLanguageSystem => 'Theo hệ thống';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String pixels(int value) {
    return '$value px';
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
  String get shortcutsProfileStandard => 'Tiêu chuẩn';

  @override
  String get shortcutsProfileNavigation => 'Điều hướng';

  @override
  String get shortcutsShowLauncher => 'Mở trình khởi chạy';

  @override
  String get shortcutsShowNotifications => 'Hiện thông báo';

  @override
  String get shortcutsNextWindow => 'Cửa sổ tiếp theo';

  @override
  String get shortcutsPreviousWindow => 'Cửa sổ trước';

  @override
  String get shortcutsCloseWindow => 'Đóng cửa sổ';

  @override
  String get shortcutsMinimizeWindow => 'Thu nhỏ cửa sổ';

  @override
  String get shortcutsToggleMaximize => 'Phóng to hoặc thu về';

  @override
  String get shortcutsRestoreWindow => 'Khôi phục cửa sổ';

  @override
  String get shortcutsSnapLeft => 'Xếp sang trái';

  @override
  String get shortcutsSnapRight => 'Xếp sang phải';

  @override
  String get shortcutsSnapTopLeft => 'Xếp vào góc trên bên trái';

  @override
  String get shortcutsSnapTopRight => 'Xếp vào góc trên bên phải';

  @override
  String get shortcutsSnapBottomLeft => 'Xếp vào góc dưới bên trái';

  @override
  String get shortcutsSnapBottomRight => 'Xếp vào góc dưới bên phải';

  @override
  String get shortcutsOpenSettings => 'Mở Cài đặt';

  @override
  String get shortcutsPreviousDesktop => 'Màn hình nền trước';

  @override
  String get shortcutsNextDesktop => 'Màn hình nền sau';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Chuyển cửa sổ sang màn hình nền trước';

  @override
  String get shortcutsMoveToNextDesktop =>
      'Chuyển cửa sổ sang màn hình nền sau';

  @override
  String get shortcutsUnassigned => 'Chưa gán';

  @override
  String get shortcutsReserved =>
      'Phím tắt này dành cho việc khác. Hãy chọn tổ hợp phím khác.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Đã dùng cho $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Thu nhỏ vào cạnh màn hình';

  @override
  String get prefsDockHide => 'Ẩn đến khi con trỏ chạm cạnh màn hình';

  @override
  String get prefsDockOverlap => 'Để cửa sổ che lên';

  @override
  String get prefsDockDocked => 'Luôn gắn vào cạnh';

  @override
  String get prefsEdgeBottom => 'Dưới';

  @override
  String get prefsEdgeLeft => 'Trái';

  @override
  String get prefsEdgeRight => 'Phải';

  @override
  String get prefsDockedFit => 'Vừa các biểu tượng';

  @override
  String get prefsDockedFull => 'Hết chiều dài cạnh';

  @override
  String get prefsWallpaperFill => 'Lấp đầy';

  @override
  String get prefsWallpaperFit => 'Vừa màn hình';

  @override
  String get filesTitle => 'Tệp';

  @override
  String get filesNewTab => 'Thẻ mới';

  @override
  String get filesCloseTab => 'Đóng thẻ';

  @override
  String get filesReopenTab => 'Mở lại thẻ đã đóng';

  @override
  String get filesNextTab => 'Thẻ tiếp theo';

  @override
  String get filesPreviousTab => 'Thẻ trước';

  @override
  String get filesOpenFolderInNewTab => 'Mở thư mục trong thẻ mới';

  @override
  String get filesFilterFolder => 'Lọc thư mục này';

  @override
  String get filesTypeLocation => 'Nhập vị trí';

  @override
  String get filesBack => 'Quay lại';

  @override
  String get filesForward => 'Tiến tới';

  @override
  String get filesUpOneLevel => 'Lên một cấp';

  @override
  String get filesOpen => 'Mở';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mở trong thẻ mới',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Xem trước';

  @override
  String get filesSetAsWallpaper => 'Đặt làm hình nền';

  @override
  String get filesCut => 'Cắt';

  @override
  String get filesCopy => 'Sao chép';

  @override
  String get filesPaste => 'Dán';

  @override
  String filesPasteNamed(String name) {
    return 'Dán \"$name\"';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dán $count mục',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Dán vào thư mục';

  @override
  String get filesRename => 'Đổi tên';

  @override
  String get filesMoveToTrash => 'Chuyển vào thùng rác';

  @override
  String get filesMoveToRecycleBin => 'Chuyển vào Thùng rác';

  @override
  String get filesDeletePermanently => 'Xóa vĩnh viễn';

  @override
  String get filesDelete => 'Xóa';

  @override
  String get filesPinToSidebar => 'Ghim vào thanh bên';

  @override
  String get filesUnpinFromSidebar => 'Bỏ ghim khỏi thanh bên';

  @override
  String get filesCopyPath => 'Sao chép đường dẫn';

  @override
  String get filesRestore => 'Khôi phục';

  @override
  String get filesEmptyTrash => 'Dọn sạch thùng rác';

  @override
  String get filesRefresh => 'Làm mới';

  @override
  String get filesNewFolder => 'Thư mục mới';

  @override
  String get filesNewFolderName => 'Thư mục mới';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Thư mục mới ($number)';
  }

  @override
  String get filesUndo => 'Hoàn tác';

  @override
  String get filesUndoNewFolder => 'Hoàn tác tạo thư mục';

  @override
  String get filesUndoRename => 'Hoàn tác đổi tên';

  @override
  String get filesUndoTrash => 'Hoàn tác chuyển vào thùng rác';

  @override
  String get filesUndoMove => 'Hoàn tác di chuyển';

  @override
  String get filesUndoCopy => 'Hoàn tác sao chép';

  @override
  String filesUndoFailed(String problem) {
    return 'Không thể hoàn tác thay đổi đó nữa. $problem';
  }

  @override
  String get filesSelectAll => 'Chọn tất cả';

  @override
  String get filesViewList => 'Danh sách';

  @override
  String get filesViewGrid => 'Lưới';

  @override
  String get filesViewDetails => 'Chi tiết';

  @override
  String get filesSortByName => 'Sắp xếp theo tên';

  @override
  String get filesSortByModified => 'Sắp xếp theo ngày sửa đổi';

  @override
  String get filesSortBySize => 'Sắp xếp theo kích thước';

  @override
  String get filesSortByType => 'Sắp xếp theo loại';

  @override
  String get filesShowHidden => 'Hiện tệp ẩn';

  @override
  String get filesHideHidden => 'Ẩn tệp ẩn';

  @override
  String get filesMoreActions => 'Thao tác khác';

  @override
  String get filesActions => 'Thao tác';

  @override
  String get filesSort => 'Sắp xếp';

  @override
  String get filesView => 'Xem';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Tên';

  @override
  String get filesDateModified => 'Ngày sửa đổi';

  @override
  String get filesSize => 'Kích thước';

  @override
  String get filesType => 'Loại';

  @override
  String get filesClearSelection => 'Bỏ chọn';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $count',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Cho phép truy cập';

  @override
  String get filesReconnect => 'Kết nối lại';

  @override
  String filesRecycleOneTitle(String name) {
    return 'Chuyển \"$name\" vào Thùng rác?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuyển $count mục vào Thùng rác?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Bạn có thể khôi phục từ Thùng rác, nhưng không thể dùng Hoàn tác.';

  @override
  String filesDeleteOneTitle(String name) {
    return 'Xóa vĩnh viễn \"$name\"?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xóa vĩnh viễn $count mục?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Bạn không thể hoàn tác việc này.';

  @override
  String get filesDeleteForeverBody =>
      'Các mục sẽ không vào thùng rác, và bạn không thể hoàn tác việc này.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Dọn sạch thùng rác của $place?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục sẽ bị xóa vĩnh viễn. Bạn không thể hoàn tác việc này.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name quá lớn để làm hình nền.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return 'Không dùng được $name làm hình nền.';
  }

  @override
  String filesNotFound(String location) {
    return 'Không tìm thấy $location';
  }

  @override
  String get filesNoSources => 'Không có tệp nào để hiện';

  @override
  String get filesNoSourcesBody => 'Màn hình nền này không có nguồn tệp nào.';

  @override
  String filesToday(String time) {
    return 'Hôm nay $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Hôm qua $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '\"$name\" không còn tồn tại.';
  }

  @override
  String get filesProblemNotFoundItem => 'Mục này không còn tồn tại.';

  @override
  String filesProblemExists(String name) {
    return 'Ở đây đã có một mục tên \"$name\".';
  }

  @override
  String get filesProblemExistsItem => 'Ở đây đã có một mục trùng tên.';

  @override
  String get filesProblemDenied => 'Bạn không có quyền làm việc này ở đây.';

  @override
  String get filesProblemNoSpace => 'Không đủ dung lượng.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return '$place không đủ dung lượng.';
  }

  @override
  String get filesProblemInvalidName => 'Không dùng được tên này.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return 'Không dùng được \"$name\" làm tên. Tránh \\ / : * ? \" < > | và dấu chấm hoặc dấu cách ở cuối.';
  }

  @override
  String filesProblemBusy(String name) {
    return '\"$name\" đang được dùng. Hãy đóng nó rồi thử lại.';
  }

  @override
  String get filesProblemBusyItem =>
      'Mục này đang được dùng. Hãy đóng nó rồi thử lại.';

  @override
  String get filesProblemUnsupported => 'Nơi này không hỗ trợ việc đó.';

  @override
  String filesProblemDisconnected(String place) {
    return '$place chưa kết nối.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'Thiết bị chưa kết nối.';

  @override
  String get filesProblemCancelled => 'Đã dừng.';

  @override
  String get filesProblemFailed => 'Đã xảy ra lỗi. Hãy thử lại.';

  @override
  String get cancel => 'Hủy';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Không sao chép được \"$name\"',
      'move': 'Không di chuyển được \"$name\"',
      'trash': 'Không chuyển được \"$name\" vào thùng rác',
      'delete': 'Không xóa được \"$name\"',
      'restore': 'Không khôi phục được \"$name\"',
      'other': 'Không xử lý được \"$name\"',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Không sao chép được các mục',
      'move': 'Không di chuyển được các mục',
      'trash': 'Không chuyển được các mục vào thùng rác',
      'delete': 'Không xóa được các mục',
      'restore': 'Không khôi phục được các mục',
      'other': 'Không xử lý được các mục',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không sao chép được $count mục',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không di chuyển được $count mục',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không chuyển được $count mục vào thùng rác',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không xóa được $count mục',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không khôi phục được $count mục',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục bị lỗi',
    );
    String _temp6 = intl.Intl.selectLogic(kind, {
      'copy': '$_temp0',
      'move': '$_temp1',
      'trash': '$_temp2',
      'delete': '$_temp3',
      'restore': '$_temp4',
      'other': '$_temp5',
    });
    return '$_temp6';
  }

  @override
  String filesConflictFolder(String name) {
    return 'Ở đây đã có thư mục tên \"$name\"';
  }

  @override
  String filesConflictItem(String name) {
    return 'Ở đây đã có mục tên \"$name\"';
  }

  @override
  String get filesConflictForAll => 'Làm vậy với mọi mục trùng tên';

  @override
  String get filesSkip => 'Bỏ qua';

  @override
  String get filesKeepBoth => 'Giữ cả hai';

  @override
  String get filesMerge => 'Gộp';

  @override
  String get filesReplace => 'Thay thế';

  @override
  String get filesMergeHint =>
      'Gộp sẽ đặt các mục của cả hai thư mục vào chung. Các tệp trùng tên sẽ được hỏi từng tệp một.';

  @override
  String get filesReplaceHint =>
      'Thay thế sẽ chuyển mục đang có ở đây vào thùng rác nếu được.';

  @override
  String get filesIncoming => 'Mục chuyển đến';

  @override
  String get filesIncomingNewer => 'Mục chuyển đến · mới hơn';

  @override
  String get filesAlreadyHere => 'Mục đang có';

  @override
  String get filesAlreadyHereNewer => 'Mục đang có · mới hơn';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Đang sao chép \"$name\"',
      'copied': 'Đã sao chép \"$name\"',
      'moving': 'Đang di chuyển \"$name\"',
      'moved': 'Đã di chuyển \"$name\"',
      'trashing': 'Đang chuyển \"$name\" vào thùng rác',
      'trashed': 'Đã chuyển \"$name\" vào thùng rác',
      'deleting': 'Đang xóa \"$name\"',
      'deleted': 'Đã xóa \"$name\"',
      'restoring': 'Đang khôi phục \"$name\"',
      'restored': 'Đã khôi phục \"$name\"',
      'other': '\"$name\"',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Đang sao chép \"$name\" đến $target',
      'copied': 'Đã sao chép \"$name\" đến $target',
      'moving': 'Đang di chuyển \"$name\" đến $target',
      'moved': 'Đã di chuyển \"$name\" đến $target',
      'other': '\"$name\" → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang sao chép $count mục',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã sao chép $count mục',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang di chuyển $count mục',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã di chuyển $count mục',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang chuyển $count mục vào thùng rác',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chuyển $count mục vào thùng rác',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang xóa $count mục',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xóa $count mục',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang khôi phục $count mục',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã khôi phục $count mục',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
    );
    String _temp11 = intl.Intl.selectLogic(step, {
      'copying': '$_temp0',
      'copied': '$_temp1',
      'moving': '$_temp2',
      'moved': '$_temp3',
      'trashing': '$_temp4',
      'trashed': '$_temp5',
      'deleting': '$_temp6',
      'deleted': '$_temp7',
      'restoring': '$_temp8',
      'restored': '$_temp9',
      'other': '$_temp10',
    });
    return '$_temp11';
  }

  @override
  String filesOperationManyTo(String step, int count, String target) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang sao chép $count mục đến $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã sao chép $count mục đến $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang di chuyển $count mục đến $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã di chuyển $count mục đến $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
    );
    String _temp5 = intl.Intl.selectLogic(step, {
      'copying': '$_temp0',
      'copied': '$_temp1',
      'moving': '$_temp2',
      'moved': '$_temp3',
      'other': '$_temp4',
    });
    return '$_temp5';
  }

  @override
  String filesSelectedOf(int count, int selected) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $selected/$count mục',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục ẩn',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'đã lọc';

  @override
  String get filesReadOnly => 'Chỉ đọc';

  @override
  String get filesSomeFailed => 'Một số mục bị lỗi';

  @override
  String get filesOperationsDone => 'Xong';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thao tác',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Thao tác với tệp: $status';
  }

  @override
  String get filesOperations => 'Thao tác với tệp';

  @override
  String get filesOperationsHeading => 'Thao tác';

  @override
  String get filesClearFinished => 'Xóa mục đã xong';

  @override
  String filesProgressItems(int done, int total) {
    return '$done/$total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done/$total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã dừng sau $count mục',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Đã xong';

  @override
  String get filesStop => 'Dừng';

  @override
  String get filesShowDetails => 'Chi tiết';

  @override
  String get filesKindFolder => 'Thư mục';

  @override
  String get filesKindFile => 'Tệp';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'Văn bản $ext',
      'code': 'Tệp mã nguồn $ext',
      'image': 'Hình ảnh $ext',
      'audio': 'Âm thanh $ext',
      'video': 'Video $ext',
      'archive': 'Tệp nén $ext',
      'document': 'Tài liệu $ext',
      'other': 'Tệp $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Thao tác với mục';

  @override
  String get filesFolderActions => 'Thao tác với thư mục';

  @override
  String filesNeedsPermission(String place) {
    return '$place cần bạn cấp quyền';
  }

  @override
  String filesNotConnected(String place) {
    return '$place chưa kết nối';
  }

  @override
  String get filesAllowAccessHint =>
      'Hãy cho phép truy cập để Tệp có thể hiện và thay đổi các tệp ở đây.';

  @override
  String get filesReconnectHint => 'Hãy kết nối lại để xem các tệp.';

  @override
  String get filesFix => 'Sửa';

  @override
  String get filesTryAgain => 'Thử lại';

  @override
  String get filesNoPermissionFolder => 'Bạn không có quyền mở thư mục này';

  @override
  String get filesFolderGone => 'Thư mục này không còn tồn tại';

  @override
  String get filesFolderGoneHint =>
      'Có thể nó đã bị di chuyển, đổi tên hoặc xóa.';

  @override
  String get filesCantBrowse => 'Không thể duyệt nơi này';

  @override
  String get filesCantOpenFolder => 'Không mở được thư mục này';

  @override
  String get filesCantOpenFolderHint =>
      'Hãy kiểm tra xem nó còn dùng được không, rồi thử lại.';

  @override
  String get filesGoBack => 'Quay lại';

  @override
  String filesGoTo(String place) {
    return 'Đến $place';
  }

  @override
  String get filesTrashEmpty => 'Thùng rác trống';

  @override
  String get filesTrashEmptyHint =>
      'Các mục bạn chuyển vào thùng rác sẽ ở đây cho đến khi bạn dọn sạch.';

  @override
  String filesNoMatches(String filter) {
    return 'Không có mục nào khớp với \"$filter\"';
  }

  @override
  String get filesFolderEmpty => 'Thư mục này trống';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục ẩn không được hiện.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, sắp xếp tăng dần';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, sắp xếp giảm dần';
  }

  @override
  String get filesColumnFrom => 'Vị trí gốc';

  @override
  String get filesColumnDeleted => 'Ngày xóa';

  @override
  String get filesItemCut => 'đã cắt';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, đã xóa từ $place';
  }

  @override
  String get filesTrash => 'Thùng rác';

  @override
  String filesFilterNamed(String folder) {
    return 'Lọc $folder';
  }

  @override
  String get filesCloseFilter => 'Đóng bộ lọc';

  @override
  String get filesHideSidebar => 'Ẩn thanh bên';

  @override
  String get filesShowSidebar => 'Hiện thanh bên';

  @override
  String get filesLocation => 'Vị trí';

  @override
  String get filesEditLocation => 'Sửa vị trí';

  @override
  String filesFoldersIn(String folder) {
    return 'Các thư mục trong $folder';
  }

  @override
  String get filesCantList => 'Không đọc được thư mục này';

  @override
  String get filesNoFoldersInside => 'Không có thư mục con';

  @override
  String get filesNoMatchingFolders => 'Không có thư mục phù hợp';

  @override
  String get filesFilterFolders => 'Lọc thư mục';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Đóng các thẻ khác';

  @override
  String get filesCloseTabsRight => 'Đóng các thẻ bên phải';

  @override
  String get filesCloseAllTabs => 'Đóng tất cả';

  @override
  String get filesCloseThisTab => 'Đóng thẻ này';

  @override
  String get filesTab => 'Thẻ';

  @override
  String get filesTabs => 'Thẻ';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thẻ',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, thẻ $number/$total';
  }

  @override
  String get filesPlaces => 'Vị trí';

  @override
  String filesPreviewOf(String name) {
    return 'Xem trước $name';
  }

  @override
  String get filesClosePreview => 'Đóng xem trước';

  @override
  String filesModifiedAt(String date) {
    return 'Sửa đổi $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Đang hiện $size đầu tiên.';
  }

  @override
  String get filesEditCopy => 'Sửa bản sao';

  @override
  String get filesCantPreview => 'Không xem trước được tệp này';

  @override
  String get filesCantShowImage => 'Không hiện được hình ảnh này';

  @override
  String get filesPlaceHome => 'Thư mục chính';

  @override
  String get filesPlaceDesktop => 'Màn hình nền';

  @override
  String get filesPlaceDocuments => 'Tài liệu';

  @override
  String get filesPlaceDownloads => 'Tải xuống';

  @override
  String get filesPlacePictures => 'Ảnh';

  @override
  String get filesPlaceMusic => 'Nhạc';

  @override
  String get filesPlaceVideos => 'Video';

  @override
  String get filesPlace => 'Vị trí';

  @override
  String get filesMoveUp => 'Chuyển lên';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, đã thu gọn';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, đã mở rộng';
  }

  @override
  String get filesClosePlaces => 'Đóng danh sách vị trí';

  @override
  String get filesPinned => 'Đã ghim';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place cần bạn cấp quyền thì Tệp mới hiện được.';
  }

  @override
  String get filesAllFiles => 'Tất cả tệp';

  @override
  String get filesCantOpenRetry => 'Không mở được thư mục này. Thử lại';

  @override
  String get filesCantOpenShort => 'Không mở được';

  @override
  String get editorQuickNote => 'Ghi chú nhanh';

  @override
  String get editorUndo => 'Hoàn tác';

  @override
  String get editorRedo => 'Làm lại';

  @override
  String get editorTextSize => 'Cỡ chữ';

  @override
  String get editorSizeSmall => 'Nhỏ';

  @override
  String get editorSizeDefault => 'Mặc định';

  @override
  String get editorSizeLarge => 'Lớn';

  @override
  String get editorSizeExtraLarge => 'Rất lớn';

  @override
  String get editorNewNote => 'Ghi chú mới';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count từ',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ký tự',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'Chỉ trong bộ nhớ';

  @override
  String get editorInMemoryHint => 'Đóng cửa sổ này sẽ xóa bản nháp.';

  @override
  String get editorHint => 'Bắt đầu viết…';

  @override
  String get settingsAppearance => 'Giao diện';

  @override
  String get settingsDockWindows => 'Dock và cửa sổ';

  @override
  String get settingsShortcuts => 'Phím tắt';

  @override
  String get settingsLanguageKeywords => 'dịch';

  @override
  String get settingsModifiedKeyword => 'đã thay đổi';

  @override
  String get settingsDarkTheme => 'Giao diện tối';

  @override
  String get settingsDarkThemeKeywords => 'sáng chế độ màu';

  @override
  String get settingsAccentColor => 'Màu nhấn';

  @override
  String get settingsAccentColorKeywords => 'màu chủ đạo';

  @override
  String get settingsWallpaper => 'Hình nền';

  @override
  String get settingsWallpaperKeywords => 'nền ảnh hình tùy chỉnh lấp đầy vừa';

  @override
  String get settingsTransparency => 'Hiệu ứng trong suốt';

  @override
  String get settingsTransparencyKeywords => 'làm mờ kính mờ';

  @override
  String get settingsGlassWindows => 'Cửa sổ kính';

  @override
  String get settingsGlassWindowsKeywords =>
      'kính lỏng trong suốt thanh tiêu đề làm mờ';

  @override
  String get settingsIslands => 'Khối nổi';

  @override
  String get settingsIslandsKeywords => 'bo góc bảng thẻ khoảng cách bố cục';

  @override
  String get settingsCornerRadius => 'Bo góc';

  @override
  String get settingsCornerRadiusKeywords => 'góc tròn cửa sổ';

  @override
  String get settingsSpacing => 'Khoảng cách';

  @override
  String get settingsSpacingKeywords => 'khoảng trống giữa các khối lề';

  @override
  String get settingsReduceMotion => 'Giảm chuyển động';

  @override
  String get settingsReduceMotionKeywords => 'tắt hiệu ứng trợ năng';

  @override
  String get settingsShowClock => 'Hiện đồng hồ';

  @override
  String get settingsShowClockKeywords => 'ngày giờ';

  @override
  String get settingsDockBehavior => 'Khi cửa sổ che dock';

  @override
  String get settingsDockBehaviorKeywords => 'tự động ẩn thanh tác vụ';

  @override
  String get settingsDockActiveOnly => 'Chỉ với cửa sổ đang dùng';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock che cửa sổ đang chọn';

  @override
  String get settingsDockEdge => 'Cạnh đặt dock';

  @override
  String get settingsDockEdgeKeywords => 'vị trí';

  @override
  String get settingsDockSize => 'Kích thước dock';

  @override
  String get settingsDockSizeKeywords => 'biểu tượng lớn hơn nhỏ hơn';

  @override
  String get settingsIndicator => 'Dấu ứng dụng đang mở';

  @override
  String get settingsIndicatorKeywords =>
      'chỉ báo chấm thanh đang chạy ứng dụng độ rộng độ dài';

  @override
  String get settingsIndicatorDot => 'Chấm';

  @override
  String get settingsDockedSize => 'Cỡ biểu tượng khi gắn cạnh';

  @override
  String get settingsDockedSizeKeywords => 'dải nhỏ';

  @override
  String get settingsDockedStyle => 'Kiểu khi gắn cạnh';

  @override
  String get settingsDockedStyleKeywords => 'độ dài dải';

  @override
  String get settingsMagnify => 'Phóng to khi trỏ chuột';

  @override
  String get settingsMagnifyKeywords => 'dock thu phóng biểu tượng';

  @override
  String get settingsSingleClick => 'Mở tệp bằng một lần nhấp';

  @override
  String get settingsSingleClickKeywords =>
      'nhấp một lần nhấp đúp thư mục nhấn';

  @override
  String get settingsExpandOnGo => 'Mở thư mục ở thanh bên khi bạn duyệt';

  @override
  String get settingsExpandOnGoKeywords =>
      'mở rộng cây thanh bên thư mục nhấp điều hướng';

  @override
  String get settingsEdgeSnap => 'Xếp cửa sổ ở cạnh màn hình';

  @override
  String get settingsEdgeSnapKeywords => 'kéo góc xếp ô';

  @override
  String get settingsLayout => 'Bố cục';

  @override
  String get settingsLayoutKeywords => 'lưu khôi phục vị trí cửa sổ';

  @override
  String get settingsRestoreOnStart => 'Mở bố cục đã lưu khi khởi động';

  @override
  String get settingsRestoreOnStartKeywords =>
      'khôi phục khi khởi động tiếp tục';

  @override
  String get settingsPinnedApps => 'Ứng dụng đã ghim';

  @override
  String get settingsPinnedAppsKeywords => 'ghim bỏ ghim thanh tác vụ';

  @override
  String get settingsChooseSection => 'Chọn mục';

  @override
  String get settingsSearch => 'Tìm trong cài đặt';

  @override
  String get settingsNoMatches => 'Không có cài đặt phù hợp';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kết quả',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => 'Đã thay đổi · Chọn để đặt lại';

  @override
  String settingsResetToDefault(String setting) {
    return 'Đặt lại $setting về mặc định';
  }

  @override
  String get settingsReset => 'Đặt lại';

  @override
  String settingsResetPage(String page) {
    return 'Đặt lại $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return 'Đặt lại $page?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Đưa $setting về mặc định.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đưa $count cài đặt bạn đã thay đổi trên trang này về mặc định.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Đã lưu bố cục';

  @override
  String get settingsLayoutNotSaved => 'Không lưu được bố cục';

  @override
  String get settingsLayoutRestored => 'Đã khôi phục bố cục';

  @override
  String get settingsLayoutNotRestored => 'Không khôi phục được bố cục';

  @override
  String get settingsLayoutUnreadable =>
      'Không đọc được bố cục. Chọn Khôi phục bố cục để thử lại.';

  @override
  String get settingsWindowLayout => 'Bố cục cửa sổ';

  @override
  String get settingsLayoutHint =>
      'Lưu các ứng dụng đang mở và vị trí cửa sổ. Bản nháp chỉ giữ trong bộ nhớ.';

  @override
  String get settingsSaveLayout => 'Lưu bố cục';

  @override
  String get settingsRestoreLayout => 'Khôi phục bố cục';

  @override
  String get settingsPictureUnusable => 'Không dùng được ảnh đó.';

  @override
  String get settingsChooseAnother => 'Chọn ảnh khác';

  @override
  String get settingsPictureHint =>
      'Để dùng một ảnh, hãy mở ảnh trong Tệp rồi chọn Đặt làm hình nền.';

  @override
  String get settingsChoosePicture => 'Chọn ảnh';

  @override
  String get settingsPicture => 'Ảnh';

  @override
  String get settingsPictureMore => 'Ảnh…';

  @override
  String get shortcutsConflicts => 'Phím tắt trùng';

  @override
  String get shortcutsConflictsKeywords => 'phím tắt bàn phím trùng xung đột';

  @override
  String get shortcutsKeyboard => 'Bàn phím';

  @override
  String get shortcutsKeyboardKeywords => 'sơ đồ phím bộ tiêu chuẩn điều hướng';

  @override
  String get shortcutsCommandKeywords => 'bàn phím phím tắt';

  @override
  String get shortcutsCustomKeyword => 'tùy chỉnh';

  @override
  String get shortcutsReset => 'Đặt lại phím tắt';

  @override
  String get shortcutsResetKeywords => 'bàn phím mặc định';

  @override
  String get shortcutsProfile => 'Bộ phím tắt';

  @override
  String get shortcutsStandardHint =>
      'Dùng chữ cái và số. Chọn một lệnh bất kỳ để sửa.';

  @override
  String get shortcutsNavigationHint =>
      'Dùng phím mũi tên để xếp cửa sổ, Page Up hoặc Page Down để chuyển cửa sổ.';

  @override
  String get shortcutsPromptDesktop =>
      'Nhấn một phím tắt có Ctrl hoặc Alt, hoặc một phím chức năng, hoặc chọn bên dưới.';

  @override
  String get shortcutsPromptApp => 'Nhấn một phím tắt hoặc chọn bên dưới.';

  @override
  String get shortcutsPromptMany =>
      'Nhấn một phím tắt. Áp dụng sẽ chỉ giữ phím này, Thêm sẽ giữ cả các phím khác.';

  @override
  String get shortcutsEditCustom => 'Sửa phím tắt tùy chỉnh';

  @override
  String get shortcutsEdit => 'Sửa phím tắt';

  @override
  String get shortcutsResetTitle => 'Đặt lại phím tắt?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Xóa các thay đổi của bạn trong bộ $profile và phím tắt của ứng dụng. Các bộ khác vẫn giữ phím tắt.';
  }

  @override
  String get shortcutsAdd => 'Thêm';

  @override
  String get shortcutsApply => 'Áp dụng';

  @override
  String get shortcutsMoveHere => 'Chuyển về đây';

  @override
  String get shortcutsChoose => 'Chọn phím tắt';

  @override
  String get shortcutsUnassign => 'Bỏ gán';

  @override
  String get shortcutsUseDefault => 'Dùng mặc định';

  @override
  String shortcutsRemove(String keys) {
    return 'Gỡ $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phím tắt đang dùng cho nhiều lệnh',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Đổi';

  @override
  String get notificationSendFailed => 'Không gửi được. Hãy thử lại.';

  @override
  String get filesDriveLocal => 'Ổ đĩa cục bộ';

  @override
  String get filesDriveUsb => 'Ổ USB';

  @override
  String get filesDriveNetwork => 'Ổ mạng';

  @override
  String get filesDriveDisc => 'Ổ đĩa quang';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
