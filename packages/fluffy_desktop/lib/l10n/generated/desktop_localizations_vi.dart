// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class DesktopLocalizationsVi extends DesktopLocalizations {
  DesktopLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appOpen => 'Mở';

  @override
  String get appOpenNewWindow => 'Mở cửa sổ mới';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Cửa sổ $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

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
  String get snapLeftThird => 'Một phần ba bên trái';

  @override
  String get snapMiddleThird => 'Một phần ba ở giữa';

  @override
  String get snapRightThird => 'Một phần ba bên phải';

  @override
  String get dockShow => 'Hiện dock';

  @override
  String get dockPin => 'Ghim vào dock';

  @override
  String get dockUnpin => 'Bỏ ghim khỏi dock';

  @override
  String get launcherShow => 'Mở trình khởi chạy';

  @override
  String get launcherClose => 'Đóng trình khởi chạy';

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
  String get desktopIconAdd => 'Thêm vào màn hình nền';

  @override
  String get desktopIconRemove => 'Gỡ khỏi màn hình nền';

  @override
  String get desktopIconsSmall => 'Biểu tượng nhỏ';

  @override
  String get desktopIconsMedium => 'Biểu tượng vừa';

  @override
  String get desktopIconsLarge => 'Biểu tượng lớn';

  @override
  String get desktopRefresh => 'Làm mới';

  @override
  String get desktopView => 'Xem';

  @override
  String get desktopArrange => 'Sắp xếp';

  @override
  String get desktops => 'Màn hình nền';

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
  String get windowMoveToNewDesktop => 'Chuyển sang màn hình nền mới';

  @override
  String get windowSnap => 'Ghim cạnh';

  @override
  String get windowKeepOnTop => 'Luôn ở trên cùng';

  @override
  String get windowMoveTo => 'Chuyển tới';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsLanguageSystem => 'Theo hệ thống';

  @override
  String pixels(int value) {
    return '$value px';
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
  String get clipboardHistory => 'Lịch sử bảng nhớ tạm';

  @override
  String get clipboardEmpty => 'Chưa sao chép gì';

  @override
  String get clipboardRemove => 'Xóa một mục';

  @override
  String get clipboardClear => 'Xóa lịch sử';

  @override
  String get shortcutsScreenshot => 'Chụp màn hình';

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
  String get cancel => 'Hủy';

  @override
  String get editorQuickNote => 'Ghi chú nhanh';

  @override
  String get editorUndo => 'Hoàn tác';

  @override
  String get editorRedo => 'Làm lại';

  @override
  String get editorFind => 'Tìm';

  @override
  String get editorFindNext => 'Kết quả tiếp theo';

  @override
  String get editorFindPrevious => 'Kết quả trước';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString/$totalString';
  }

  @override
  String get editorFindNone => 'Không tìm thấy';

  @override
  String get editorFindClose => 'Đóng tìm kiếm';

  @override
  String get editorFindReplace => 'Tìm và thay thế';

  @override
  String get editorReplaceWith => 'Thay bằng';

  @override
  String get editorReplace => 'Thay thế';

  @override
  String get editorReplaceAll => 'Thay thế tất cả';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã thay $countString chỗ',
    );
    return '$_temp0';
  }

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
  String get settingsTheme => 'Chủ đề';

  @override
  String get settingsThemeKeywords =>
      'giao diện tối sáng chế độ màu tự động hệ thống';

  @override
  String get prefsThemeAutomatic => 'Tự động';

  @override
  String get prefsThemeLight => 'Sáng';

  @override
  String get prefsThemeDark => 'Tối';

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
  String get shortcutsSectionDesktop => 'Màn hình nền';

  @override
  String get shortcutsSectionWindows => 'Cửa sổ';

  @override
  String get shortcutsSectionSnap => 'Ghim cửa sổ';

  @override
  String get shortcutsSectionDesktops => 'Màn hình ảo';

  @override
  String get shortcutsShowOverview => 'Mở chế độ xem tác vụ';

  @override
  String get overview => 'Xem tác vụ';

  @override
  String get overviewClose => 'Đóng chế độ xem tác vụ';

  @override
  String get overviewEmpty => 'Không có cửa sổ nào trên màn hình này';

  @override
  String get settingsTouchMode => 'Chế độ cảm ứng';

  @override
  String get settingsTouchModeKeywords =>
      'màn hình cảm ứng ngón tay máy tính bảng nút lớn thanh tiêu đề';

  @override
  String get settingsShowClock => 'Hiện đồng hồ';

  @override
  String get settingsShowClockKeywords => 'ngày giờ';

  @override
  String get settingsDesktopBadge => 'Hiện tên màn hình nền khi chuyển';

  @override
  String get settingsDesktopBadgeKeywords => 'màn hình nền ảo chỉ báo';

  @override
  String get settingsDesktopIcons => 'Hiện biểu tượng trên màn hình nền';

  @override
  String get settingsDesktopIconsKeywords => 'ứng dụng lối tắt biểu tượng';

  @override
  String get desktopWidgets => 'Tiện ích';

  @override
  String get widgetMediaControls => 'Điều khiển phương tiện';

  @override
  String get widgetClock => 'Đồng hồ';

  @override
  String get widgetCalendar => 'Lịch';

  @override
  String get widgetBattery => 'Pin';

  @override
  String get widgetNothingPlaying => 'Không có gì đang phát';

  @override
  String get widgetRemove => 'Gỡ tiện ích';

  @override
  String get settingsMediaWidget => 'Hiện điều khiển phương tiện';

  @override
  String get settingsMediaWidgetKeywords => 'nhạc bài hát trình phát đang phát';

  @override
  String get settingsDesktopIconSize => 'Cỡ biểu tượng trên màn hình nền';

  @override
  String get settingsDesktopIconSizeKeywords => 'to hơn nhỏ hơn';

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
  String get settingsRemovePicture => 'Xoá ảnh';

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
}
