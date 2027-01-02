// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class DesktopLocalizationsTh extends DesktopLocalizations {
  DesktopLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appOpen => 'เปิด';

  @override
  String get appOpenNewWindow => 'เปิดหน้าต่างใหม่';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · หน้าต่าง $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'ขยายใหญ่สุด';

  @override
  String get windowClose => 'ปิด';

  @override
  String get windowMenu => 'เมนูหน้าต่าง';

  @override
  String get windowSnapLeft => 'สแนปไปทางซ้าย';

  @override
  String get windowSnapRight => 'สแนปไปทางขวา';

  @override
  String windowOpening(String app) {
    return 'กำลังเปิด $app';
  }

  @override
  String get windowAccessDenied => 'ปฏิเสธการเข้าถึง';

  @override
  String get windowDisconnected => 'ตัดการเชื่อมต่อแล้ว';

  @override
  String get windowLaunchFailed => 'เปิดแอปไม่ได้';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get snapLeftHalf => 'ครึ่งซ้าย';

  @override
  String get snapRightHalf => 'ครึ่งขวา';

  @override
  String get snapTopLeft => 'ซ้ายบน';

  @override
  String get snapTopRight => 'ขวาบน';

  @override
  String get snapBottomLeft => 'ซ้ายล่าง';

  @override
  String get snapBottomRight => 'ขวาล่าง';

  @override
  String get snapLeftThird => 'หนึ่งในสามด้านซ้าย';

  @override
  String get snapMiddleThird => 'หนึ่งในสามตรงกลาง';

  @override
  String get snapRightThird => 'หนึ่งในสามด้านขวา';

  @override
  String get dockShow => 'แสดง Dock';

  @override
  String get dockPin => 'ปักหมุดไว้ที่ Dock';

  @override
  String get dockUnpin => 'เลิกปักหมุดจาก Dock';

  @override
  String get launcherShow => 'แสดงตัวเปิดแอป';

  @override
  String get launcherClose => 'ปิดตัวเปิดแอป';

  @override
  String get desktop => 'เดสก์ท็อป';

  @override
  String get desktopMenu => 'เมนูเดสก์ท็อป';

  @override
  String get desktopSettings => 'การตั้งค่า';

  @override
  String get desktopLightTheme => 'ใช้ธีมสว่าง';

  @override
  String get desktopDarkTheme => 'ใช้ธีมมืด';

  @override
  String get desktopSideBySide => 'จัดเรียงเคียงข้างกัน';

  @override
  String get desktopMinimizeAll => 'ย่อเล็กสุดทั้งหมด';

  @override
  String desktopNumber(int number) {
    return 'เดสก์ท็อป $number';
  }

  @override
  String get desktopIconAdd => 'เพิ่มไปที่เดสก์ท็อป';

  @override
  String get desktopIconRemove => 'นำออกจากเดสก์ท็อป';

  @override
  String get desktopIconsSmall => 'ไอคอนขนาดเล็ก';

  @override
  String get desktopIconsMedium => 'ไอคอนขนาดกลาง';

  @override
  String get desktopIconsLarge => 'ไอคอนขนาดใหญ่';

  @override
  String get desktopRefresh => 'รีเฟรช';

  @override
  String get desktopView => 'มุมมอง';

  @override
  String get desktopArrange => 'จัดเรียง';

  @override
  String get desktops => 'เดสก์ท็อป';

  @override
  String desktopPosition(int number, int total) {
    return 'เดสก์ท็อป $number จาก $total';
  }

  @override
  String get desktopNew => 'เดสก์ท็อปใหม่';

  @override
  String desktopClose(int number) {
    return 'ปิดเดสก์ท็อป $number';
  }

  @override
  String get windowMoveToNewDesktop => 'ย้ายไปที่เดสก์ท็อปใหม่';

  @override
  String get windowSnap => 'สแนป';

  @override
  String get windowKeepOnTop => 'ให้อยู่หน้าสุดเสมอ';

  @override
  String get windowMoveTo => 'ย้ายไปที่';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get settingsLanguageSystem => 'ตามระบบ';

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => 'มาตรฐาน';

  @override
  String get shortcutsProfileNavigation => 'การนำทาง';

  @override
  String get shortcutsShowLauncher => 'แสดงตัวเปิดแอป';

  @override
  String get shortcutsShowNotifications => 'แสดงการแจ้งเตือน';

  @override
  String get clipboardHistory => 'ประวัติคลิปบอร์ด';

  @override
  String get clipboardEmpty => 'ยังไม่ได้คัดลอกอะไร';

  @override
  String get clipboardRemove => 'ลบข้อความเดียว';

  @override
  String get clipboardClear => 'ล้างประวัติ';

  @override
  String get shortcutsScreenshot => 'จับภาพหน้าจอ';

  @override
  String get shortcutsNextWindow => 'หน้าต่างถัดไป';

  @override
  String get shortcutsPreviousWindow => 'หน้าต่างก่อนหน้า';

  @override
  String get shortcutsCloseWindow => 'ปิดหน้าต่าง';

  @override
  String get shortcutsMinimizeWindow => 'ย่อหน้าต่างเล็กสุด';

  @override
  String get shortcutsToggleMaximize => 'สลับขยายใหญ่สุด';

  @override
  String get shortcutsRestoreWindow => 'คืนขนาดหน้าต่าง';

  @override
  String get shortcutsSnapLeft => 'สแนปไปทางซ้าย';

  @override
  String get shortcutsSnapRight => 'สแนปไปทางขวา';

  @override
  String get shortcutsSnapTopLeft => 'สแนปไปที่ซ้ายบน';

  @override
  String get shortcutsSnapTopRight => 'สแนปไปที่ขวาบน';

  @override
  String get shortcutsSnapBottomLeft => 'สแนปไปที่ซ้ายล่าง';

  @override
  String get shortcutsSnapBottomRight => 'สแนปไปที่ขวาล่าง';

  @override
  String get shortcutsOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get shortcutsPreviousDesktop => 'เดสก์ท็อปก่อนหน้า';

  @override
  String get shortcutsNextDesktop => 'เดสก์ท็อปถัดไป';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'ย้ายหน้าต่างไปที่เดสก์ท็อปก่อนหน้า';

  @override
  String get shortcutsMoveToNextDesktop => 'ย้ายหน้าต่างไปที่เดสก์ท็อปถัดไป';

  @override
  String get shortcutsUnassigned => 'ไม่ได้กำหนด';

  @override
  String get shortcutsReserved => 'แป้นพิมพ์ลัดนี้ถูกสงวนไว้ เลือกชุดปุ่มอื่น';

  @override
  String shortcutsTakenBy(String command) {
    return 'ใช้อยู่แล้วโดย “$command”';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'ย่อไปที่ขอบ';

  @override
  String get prefsDockHide => 'ซ่อนจนกว่าตัวชี้จะไปถึงขอบ';

  @override
  String get prefsDockOverlap => 'ให้หน้าต่างทับได้';

  @override
  String get prefsDockDocked => 'ติดไว้ที่ขอบ';

  @override
  String get prefsEdgeBottom => 'ด้านล่าง';

  @override
  String get prefsEdgeLeft => 'ด้านซ้าย';

  @override
  String get prefsEdgeRight => 'ด้านขวา';

  @override
  String get prefsDockedFit => 'พอดีกับไอคอน';

  @override
  String get prefsDockedFull => 'เต็มความยาวขอบ';

  @override
  String get prefsWallpaperFill => 'เติมเต็ม';

  @override
  String get prefsWallpaperFit => 'พอดี';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get editorQuickNote => 'โน้ตด่วน';

  @override
  String get editorUndo => 'เลิกทำ';

  @override
  String get editorRedo => 'ทำซ้ำ';

  @override
  String get editorFind => 'ค้นหา';

  @override
  String get editorFindNext => 'รายการที่ตรงกันถัดไป';

  @override
  String get editorFindPrevious => 'รายการที่ตรงกันก่อนหน้า';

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
  String get editorFindNone => 'ไม่พบ';

  @override
  String get editorFindClose => 'ปิดการค้นหา';

  @override
  String get editorFindReplace => 'ค้นหาและแทนที่';

  @override
  String get editorReplaceWith => 'แทนที่ด้วย';

  @override
  String get editorReplace => 'แทนที่';

  @override
  String get editorReplaceAll => 'แทนที่ทั้งหมด';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แทนที่แล้ว $countString รายการ',
    );
    return '$_temp0';
  }

  @override
  String get editorTextSize => 'ขนาดตัวอักษร';

  @override
  String get editorSizeSmall => 'เล็ก';

  @override
  String get editorSizeDefault => 'ค่าเริ่มต้น';

  @override
  String get editorSizeLarge => 'ใหญ่';

  @override
  String get editorSizeExtraLarge => 'ใหญ่มาก';

  @override
  String get editorNewNote => 'โน้ตใหม่';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คำ',
      one: '1 คำ',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ตัวอักษร',
      one: '1 ตัวอักษร',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'อยู่ในหน่วยความจำ';

  @override
  String get editorInMemoryHint => 'การปิดหน้าต่างนี้จะล้างฉบับร่าง';

  @override
  String get editorHint => 'เริ่มเขียน…';

  @override
  String get settingsAppearance => 'ลักษณะที่ปรากฏ';

  @override
  String get settingsDockWindows => 'Dock และหน้าต่าง';

  @override
  String get settingsShortcuts => 'แป้นพิมพ์ลัด';

  @override
  String get settingsLanguageKeywords => 'แปล';

  @override
  String get settingsModifiedKeyword => 'แก้ไขแล้ว';

  @override
  String get settingsTheme => 'ธีม';

  @override
  String get settingsThemeKeywords => 'มืด สว่าง โหมด สี ลักษณะ อัตโนมัติ ระบบ';

  @override
  String get prefsThemeAutomatic => 'อัตโนมัติ';

  @override
  String get prefsThemeLight => 'สว่าง';

  @override
  String get prefsThemeDark => 'มืด';

  @override
  String get settingsAccentColor => 'สีเน้น';

  @override
  String get settingsAccentColorKeywords => 'ไฮไลต์';

  @override
  String get settingsWallpaper => 'วอลเปเปอร์';

  @override
  String get settingsWallpaperKeywords =>
      'พื้นหลัง รูปภาพ ภาพถ่าย รูป กำหนดเอง เติมเต็ม พอดี';

  @override
  String get settingsTransparency => 'ความโปร่งใส';

  @override
  String get settingsTransparencyKeywords => 'เบลอ กระจกฝ้า กระจก';

  @override
  String get settingsGlassWindows => 'หน้าต่างกระจก';

  @override
  String get settingsGlassWindowsKeywords =>
      'กระจกเหลว โปร่งใส แถบชื่อเรื่อง เบลอ';

  @override
  String get settingsIslands => 'ไอส์แลนด์';

  @override
  String get settingsIslandsKeywords => 'มุมโค้ง แผง การ์ด ช่องว่าง เลย์เอาต์';

  @override
  String get settingsCornerRadius => 'รัศมีมุม';

  @override
  String get settingsCornerRadiusKeywords => 'มุมโค้ง หน้าต่าง';

  @override
  String get settingsSpacing => 'ระยะห่าง';

  @override
  String get settingsSpacingKeywords => 'ช่องว่าง ระหว่าง ไอส์แลนด์ ระยะขอบ';

  @override
  String get settingsReduceMotion => 'ลดการเคลื่อนไหว';

  @override
  String get settingsReduceMotionKeywords =>
      'ปิด ภาพเคลื่อนไหว การช่วยการเข้าถึง';

  @override
  String get shortcutsSectionDesktop => 'เดสก์ท็อป';

  @override
  String get shortcutsSectionWindows => 'หน้าต่าง';

  @override
  String get shortcutsSectionSnap => 'การจัดชิดขอบ';

  @override
  String get shortcutsSectionDesktops => 'เดสก์ท็อปเสมือน';

  @override
  String get shortcutsShowOverview => 'แสดงมุมมองงาน';

  @override
  String get overview => 'มุมมองงาน';

  @override
  String get overviewClose => 'ปิดมุมมองงาน';

  @override
  String get overviewEmpty => 'ไม่มีหน้าต่างบนเดสก์ท็อปนี้';

  @override
  String get settingsTouchMode => 'โหมดสัมผัส';

  @override
  String get settingsTouchModeKeywords =>
      'หน้าจอสัมผัส นิ้ว แท็บเล็ต ปุ่มใหญ่ แถบชื่อเรื่อง';

  @override
  String get settingsShowClock => 'แสดงนาฬิกา';

  @override
  String get settingsShowClockKeywords => 'วันที่ เวลา';

  @override
  String get settingsDesktopBadge => 'แสดงชื่อเดสก์ท็อปเมื่อสลับ';

  @override
  String get settingsDesktopBadgeKeywords => 'เดสก์ท็อปเสมือน ตัวบอก';

  @override
  String get settingsDesktopIcons => 'แสดงไอคอนบนเดสก์ท็อป';

  @override
  String get settingsDesktopIconsKeywords => 'แอป ทางลัด';

  @override
  String get desktopWidgets => 'วิดเจ็ต';

  @override
  String get widgetMediaControls => 'ตัวควบคุมสื่อ';

  @override
  String get widgetClock => 'นาฬิกา';

  @override
  String get widgetCalendar => 'ปฏิทิน';

  @override
  String get widgetBattery => 'แบตเตอรี่';

  @override
  String get widgetNothingPlaying => 'ไม่มีอะไรกำลังเล่น';

  @override
  String get widgetRemove => 'นำวิดเจ็ตออก';

  @override
  String get settingsMediaWidget => 'แสดงตัวควบคุมสื่อ';

  @override
  String get settingsMediaWidgetKeywords => 'เพลง เครื่องเล่น กำลังเล่น';

  @override
  String get settingsDesktopIconSize => 'ขนาดไอคอนบนเดสก์ท็อป';

  @override
  String get settingsDesktopIconSizeKeywords => 'ใหญ่ขึ้น เล็กลง';

  @override
  String get settingsDockBehavior => 'เมื่อหน้าต่างบัง Dock';

  @override
  String get settingsDockBehaviorKeywords => 'ซ่อนอัตโนมัติ แถบงาน';

  @override
  String get settingsDockActiveOnly => 'เฉพาะหน้าต่างที่ใช้งานอยู่';

  @override
  String get settingsDockActiveOnlyKeywords => 'Dock บัง โฟกัส';

  @override
  String get settingsDockEdge => 'ขอบที่วาง Dock';

  @override
  String get settingsDockEdgeKeywords => 'ตำแหน่ง';

  @override
  String get settingsDockSize => 'ขนาด Dock';

  @override
  String get settingsDockSizeKeywords => 'ไอคอน ใหญ่ขึ้น เล็กลง';

  @override
  String get settingsIndicator => 'เครื่องหมายแอปที่เปิดอยู่';

  @override
  String get settingsIndicatorKeywords =>
      'ตัวบ่งชี้ จุด แถบ กำลังทำงาน ใช้งานอยู่ แอป ความกว้าง ความยาว';

  @override
  String get settingsIndicatorDot => 'จุด';

  @override
  String get settingsDockedSize => 'ขนาดไอคอนเมื่อติดขอบ';

  @override
  String get settingsDockedSizeKeywords => 'แถบ เล็ก';

  @override
  String get settingsDockedStyle => 'รูปแบบเมื่อติดขอบ';

  @override
  String get settingsDockedStyleKeywords => 'แถบ ความยาว';

  @override
  String get settingsMagnify => 'ขยายเมื่อชี้';

  @override
  String get settingsMagnifyKeywords => 'Dock ซูม ขยาย ไอคอน';

  @override
  String get settingsSingleClick => 'เปิดไฟล์ด้วยการคลิกครั้งเดียว';

  @override
  String get settingsSingleClickKeywords =>
      'คลิกครั้งเดียว ดับเบิลคลิก explorer โฟลเดอร์ แตะ';

  @override
  String get settingsExpandOnGo => 'ขยายโฟลเดอร์ในแถบด้านข้างขณะไปที่โฟลเดอร์';

  @override
  String get settingsExpandOnGoKeywords =>
      'ขยาย ต้นไม้ แถบด้านข้าง โฟลเดอร์ คลิก นำทาง';

  @override
  String get settingsEdgeSnap => 'สแนปที่ขอบหน้าจอ';

  @override
  String get settingsEdgeSnapKeywords => 'เรียงต่อ ลาก มุม';

  @override
  String get settingsLayout => 'เลย์เอาต์';

  @override
  String get settingsLayoutKeywords => 'บันทึก กู้คืน ตำแหน่ง หน้าต่าง';

  @override
  String get settingsRestoreOnStart => 'เปิดเลย์เอาต์ที่บันทึกไว้เมื่อเริ่มต้น';

  @override
  String get settingsRestoreOnStartKeywords => 'กู้คืนเมื่อเริ่มต้น ทำต่อ';

  @override
  String get settingsPinnedApps => 'แอปที่ปักหมุด';

  @override
  String get settingsPinnedAppsKeywords => 'ปักหมุด เลิกปักหมุด แถบงาน';

  @override
  String get settingsChooseSection => 'เลือกหมวด';

  @override
  String get settingsSearch => 'ค้นหาการตั้งค่า';

  @override
  String get settingsNoMatches => 'ไม่มีการตั้งค่าที่ตรงกัน';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ผลลัพธ์',
      one: '1 ผลลัพธ์',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => 'แก้ไขแล้ว · เลือกเพื่อรีเซ็ต';

  @override
  String settingsResetToDefault(String setting) {
    return 'รีเซ็ต $setting เป็นค่าเริ่มต้น';
  }

  @override
  String get settingsReset => 'รีเซ็ต';

  @override
  String settingsResetPage(String page) {
    return 'รีเซ็ต $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return 'รีเซ็ต $page ไหม';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'คืนค่าเริ่มต้นของ $setting';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คืนค่าเริ่มต้นของการตั้งค่า $count รายการที่คุณเปลี่ยนในหน้านี้',
      one: 'คืนค่าเริ่มต้นของการตั้งค่าที่คุณเปลี่ยนในหน้านี้',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'บันทึกเลย์เอาต์แล้ว';

  @override
  String get settingsLayoutNotSaved => 'บันทึกเลย์เอาต์ไม่ได้';

  @override
  String get settingsLayoutRestored => 'กู้คืนเลย์เอาต์แล้ว';

  @override
  String get settingsLayoutNotRestored => 'กู้คืนเลย์เอาต์ไม่ได้';

  @override
  String get settingsLayoutUnreadable =>
      'อ่านเลย์เอาต์ไม่ได้ เลือก กู้คืนเลย์เอาต์ เพื่อลองอีกครั้ง';

  @override
  String get settingsWindowLayout => 'เลย์เอาต์หน้าต่าง';

  @override
  String get settingsLayoutHint =>
      'บันทึกแอปที่เปิดอยู่และตำแหน่งหน้าต่าง ฉบับร่างยังคงอยู่ในหน่วยความจำ';

  @override
  String get settingsSaveLayout => 'บันทึกเลย์เอาต์';

  @override
  String get settingsRestoreLayout => 'กู้คืนเลย์เอาต์';

  @override
  String get settingsPictureUnusable => 'ใช้รูปภาพนั้นไม่ได้';

  @override
  String get settingsChooseAnother => 'เลือกรูปอื่น';

  @override
  String get settingsRemovePicture => 'ลบรูปภาพ';

  @override
  String get settingsPictureHint =>
      'หากต้องการใช้รูปภาพ ให้เปิดใน ไฟล์ แล้วเลือก ตั้งเป็นวอลเปเปอร์';

  @override
  String get settingsChoosePicture => 'เลือกรูปภาพ';

  @override
  String get settingsPicture => 'รูปภาพ';

  @override
  String get settingsPictureMore => 'รูปภาพ…';

  @override
  String get shortcutsConflicts => 'การชนกัน';

  @override
  String get shortcutsConflictsKeywords =>
      'แป้นพิมพ์ลัด แป้นพิมพ์ คีย์แมป ชนกัน ซ้ำกัน';

  @override
  String get shortcutsKeyboard => 'แป้นพิมพ์';

  @override
  String get shortcutsKeyboardKeywords =>
      'คีย์แมป โปรไฟล์ มาตรฐาน การนำทาง ค่าที่กำหนดไว้';

  @override
  String get shortcutsCommandKeywords => 'แป้นพิมพ์ คีย์แมป';

  @override
  String get shortcutsCustomKeyword => 'กำหนดเอง';

  @override
  String get shortcutsReset => 'รีเซ็ตแป้นพิมพ์ลัด';

  @override
  String get shortcutsResetKeywords => 'แป้นพิมพ์ คีย์แมป ค่าเริ่มต้น';

  @override
  String get shortcutsProfile => 'โปรไฟล์คีย์แมป';

  @override
  String get shortcutsStandardHint =>
      'ใช้ตัวอักษรและตัวเลข เลือกคำสั่งใดก็ได้เพื่อแก้ไข';

  @override
  String get shortcutsNavigationHint =>
      'ใช้ปุ่มลูกศรเพื่อสแนป และ Page Up หรือ Page Down เพื่อสลับ';

  @override
  String get shortcutsPromptDesktop =>
      'กดแป้นพิมพ์ลัดที่มี Ctrl หรือ Alt หรือกดปุ่มฟังก์ชัน หรือเลือกจากด้านล่าง';

  @override
  String get shortcutsPromptApp => 'กดแป้นพิมพ์ลัดหรือเลือกจากด้านล่าง';

  @override
  String get shortcutsPromptMany =>
      'กดแป้นพิมพ์ลัด ใช้ จะทำให้เป็นแป้นพิมพ์ลัดเดียว ส่วน เพิ่ม จะเก็บแป้นพิมพ์ลัดอื่นไว้ด้วย';

  @override
  String get shortcutsEditCustom => 'แก้ไขแป้นพิมพ์ลัดที่กำหนดเอง';

  @override
  String get shortcutsEdit => 'แก้ไขแป้นพิมพ์ลัด';

  @override
  String get shortcutsResetTitle => 'รีเซ็ตแป้นพิมพ์ลัดไหม';

  @override
  String shortcutsResetBody(String profile) {
    return 'ลบการเปลี่ยนแปลงของคุณในโปรไฟล์ $profile และแป้นพิมพ์ลัดของแอป โปรไฟล์อื่นยังคงใช้แป้นพิมพ์ลัดเดิม';
  }

  @override
  String get shortcutsAdd => 'เพิ่ม';

  @override
  String get shortcutsApply => 'ใช้';

  @override
  String get shortcutsMoveHere => 'ย้ายมาที่นี่';

  @override
  String get shortcutsChoose => 'เลือกแป้นพิมพ์ลัด';

  @override
  String get shortcutsUnassign => 'เลิกกำหนด';

  @override
  String get shortcutsUseDefault => 'ใช้ค่าเริ่มต้น';

  @override
  String shortcutsRemove(String keys) {
    return 'ลบ $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แป้นพิมพ์ลัด $count รายการเรียกใช้มากกว่าหนึ่งคำสั่ง',
      one: 'แป้นพิมพ์ลัด 1 รายการเรียกใช้สองคำสั่ง',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'เปลี่ยน';
}
