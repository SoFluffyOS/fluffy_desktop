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
  String get windowMoveTo => 'ย้ายไปที่';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get settingsLanguageSystem => 'ตามระบบ';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesTitle => 'ไฟล์';

  @override
  String get filesNewTab => 'แท็บใหม่';

  @override
  String get filesCloseTab => 'ปิดแท็บ';

  @override
  String get filesReopenTab => 'เปิดแท็บที่ปิดไปอีกครั้ง';

  @override
  String get filesNextTab => 'แท็บถัดไป';

  @override
  String get filesPreviousTab => 'แท็บก่อนหน้า';

  @override
  String get filesOpenFolderInNewTab => 'เปิดโฟลเดอร์ในแท็บใหม่';

  @override
  String get filesFilterFolder => 'กรองโฟลเดอร์นี้';

  @override
  String get filesTypeLocation => 'พิมพ์ตำแหน่ง';

  @override
  String get filesBack => 'ย้อนกลับ';

  @override
  String get filesForward => 'ไปข้างหน้า';

  @override
  String get filesUpOneLevel => 'ขึ้นไปหนึ่งระดับ';

  @override
  String get filesOpen => 'เปิด';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เปิดในแท็บใหม่',
      one: 'เปิดในแท็บใหม่',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'แสดงตัวอย่าง';

  @override
  String get filesSetAsWallpaper => 'ตั้งเป็นวอลเปเปอร์';

  @override
  String get filesCut => 'ตัด';

  @override
  String get filesCopy => 'คัดลอก';

  @override
  String get filesPaste => 'วาง';

  @override
  String filesPasteNamed(String name) {
    return 'วาง “$name”';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'วาง $count รายการ',
      one: 'วาง 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'วางลงในโฟลเดอร์';

  @override
  String get filesRename => 'เปลี่ยนชื่อ';

  @override
  String get filesMoveToTrash => 'ย้ายไปถังขยะ';

  @override
  String get filesMoveToRecycleBin => 'ย้ายไปถังรีไซเคิล';

  @override
  String get filesDeletePermanently => 'ลบอย่างถาวร';

  @override
  String get filesDelete => 'ลบ';

  @override
  String get filesPinToSidebar => 'ปักหมุดไว้ที่แถบด้านข้าง';

  @override
  String get filesUnpinFromSidebar => 'เลิกปักหมุดจากแถบด้านข้าง';

  @override
  String get filesCopyPath => 'คัดลอกพาธ';

  @override
  String get filesRestore => 'กู้คืน';

  @override
  String get filesEmptyTrash => 'ล้างถังขยะ';

  @override
  String get filesRefresh => 'รีเฟรช';

  @override
  String get filesNewFolder => 'โฟลเดอร์ใหม่';

  @override
  String get filesNewFolderName => 'โฟลเดอร์ใหม่';

  @override
  String filesNewFolderNumbered(int number) {
    return 'โฟลเดอร์ใหม่ ($number)';
  }

  @override
  String get filesUndo => 'เลิกทำ';

  @override
  String get filesUndoNewFolder => 'เลิกทำการสร้างโฟลเดอร์';

  @override
  String get filesUndoRename => 'เลิกทำการเปลี่ยนชื่อ';

  @override
  String get filesUndoTrash => 'เลิกทำการย้ายไปถังขยะ';

  @override
  String get filesUndoMove => 'เลิกทำการย้าย';

  @override
  String get filesUndoCopy => 'เลิกทำการคัดลอก';

  @override
  String filesUndoFailed(String problem) {
    return 'เลิกทำการเปลี่ยนแปลงนี้ไม่ได้แล้ว $problem';
  }

  @override
  String get filesSelectAll => 'เลือกทั้งหมด';

  @override
  String get filesViewList => 'รายการ';

  @override
  String get filesViewGrid => 'ตาราง';

  @override
  String get filesViewDetails => 'รายละเอียด';

  @override
  String get filesSortByName => 'เรียงตามชื่อ';

  @override
  String get filesSortByModified => 'เรียงตามวันที่แก้ไข';

  @override
  String get filesSortBySize => 'เรียงตามขนาด';

  @override
  String get filesSortByType => 'เรียงตามชนิด';

  @override
  String get filesShowHidden => 'แสดงไฟล์ที่ซ่อนอยู่';

  @override
  String get filesHideHidden => 'ซ่อนไฟล์ที่ซ่อนอยู่';

  @override
  String get filesMoreActions => 'การทำงานเพิ่มเติม';

  @override
  String get filesActions => 'การทำงาน';

  @override
  String get filesSort => 'เรียง';

  @override
  String get filesView => 'มุมมอง';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'ชื่อ';

  @override
  String get filesDateModified => 'วันที่แก้ไข';

  @override
  String get filesSize => 'ขนาด';

  @override
  String get filesType => 'ชนิด';

  @override
  String get filesClearSelection => 'ล้างการเลือก';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือก $count รายการ',
      one: 'เลือก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'อนุญาตการเข้าถึง';

  @override
  String get filesReconnect => 'เชื่อมต่ออีกครั้ง';

  @override
  String filesRecycleOneTitle(String name) {
    return 'ย้าย “$name” ไปถังรีไซเคิลไหม';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไปถังรีไซเคิลไหม',
      one: 'ย้าย 1 รายการไปถังรีไซเคิลไหม',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'คุณกู้คืนได้จากถังรีไซเคิล แต่ใช้เลิกทำไม่ได้';

  @override
  String filesDeleteOneTitle(String name) {
    return 'ลบ “$name” อย่างถาวรไหม';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการอย่างถาวรไหม',
      one: 'ลบ 1 รายการอย่างถาวรไหม',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'การดำเนินการนี้เลิกทำไม่ได้';

  @override
  String get filesDeleteForeverBody =>
      'รายการเหล่านี้จะไม่ไปที่ถังขยะ และเลิกทำไม่ได้';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'ล้างถังขยะของ $place ไหม';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการจะถูกลบอย่างถาวร การดำเนินการนี้เลิกทำไม่ได้',
      one: '1 รายการจะถูกลบอย่างถาวร การดำเนินการนี้เลิกทำไม่ได้',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name ใหญ่เกินไปสำหรับวอลเปเปอร์';
  }

  @override
  String filesNotAWallpaper(String name) {
    return 'ใช้ $name เป็นวอลเปเปอร์ไม่ได้';
  }

  @override
  String filesNotFound(String location) {
    return 'ไม่พบ $location';
  }

  @override
  String get filesNoSources => 'ไม่มีไฟล์ให้แสดง';

  @override
  String get filesNoSourcesBody => 'เดสก์ท็อปนี้ไม่มีแหล่งไฟล์';

  @override
  String filesToday(String time) {
    return 'วันนี้ $time';
  }

  @override
  String filesYesterday(String time) {
    return 'เมื่อวาน $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '“$name” ไม่มีอยู่แล้ว';
  }

  @override
  String get filesProblemNotFoundItem => 'รายการนี้ไม่มีอยู่แล้ว';

  @override
  String filesProblemExists(String name) {
    return 'มีรายการชื่อ “$name” อยู่ที่นี่แล้ว';
  }

  @override
  String get filesProblemExistsItem => 'มีรายการชื่อเดียวกันอยู่ที่นี่แล้ว';

  @override
  String get filesProblemDenied => 'คุณไม่มีสิทธิ์ทำสิ่งนั้นที่นี่';

  @override
  String get filesProblemNoSpace => 'พื้นที่ไม่พอ';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'พื้นที่บน $place ไม่พอ';
  }

  @override
  String get filesProblemInvalidName => 'ใช้ชื่อนั้นไม่ได้';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return 'ใช้ “$name” เป็นชื่อไม่ได้ หลีกเลี่ยง \\ / : * ? \" < > | และจุดหรือช่องว่างที่ท้ายชื่อ';
  }

  @override
  String filesProblemBusy(String name) {
    return '“$name” กำลังใช้งานอยู่ ปิดแล้วลองอีกครั้ง';
  }

  @override
  String get filesProblemBusyItem =>
      'รายการนี้กำลังใช้งานอยู่ ปิดแล้วลองอีกครั้ง';

  @override
  String get filesProblemUnsupported => 'ตำแหน่งนี้ไม่รองรับการทำงานนั้น';

  @override
  String filesProblemDisconnected(String place) {
    return '$place ไม่ได้เชื่อมต่อ';
  }

  @override
  String get filesProblemDisconnectedDevice => 'อุปกรณ์ไม่ได้เชื่อมต่อ';

  @override
  String get filesProblemCancelled => 'หยุดแล้ว';

  @override
  String get filesProblemFailed => 'เกิดข้อผิดพลาด ลองอีกครั้ง';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get ok => 'ตกลง';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'คัดลอก “$name” ไม่ได้',
      'move': 'ย้าย “$name” ไม่ได้',
      'trash': 'ย้าย “$name” ไปถังขยะไม่ได้',
      'delete': 'ลบ “$name” ไม่ได้',
      'restore': 'กู้คืน “$name” ไม่ได้',
      'other': 'ดำเนินการกับ “$name” ไม่สำเร็จ',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'คัดลอกรายการไม่ได้',
      'move': 'ย้ายรายการไม่ได้',
      'trash': 'ย้ายรายการไปถังขยะไม่ได้',
      'delete': 'ลบรายการไม่ได้',
      'restore': 'กู้คืนรายการไม่ได้',
      'other': 'ดำเนินการกับรายการไม่สำเร็จ',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คัดลอก $count รายการไม่ได้',
      one: 'คัดลอก 1 รายการไม่ได้',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไม่ได้',
      one: 'ย้าย 1 รายการไม่ได้',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไปถังขยะไม่ได้',
      one: 'ย้าย 1 รายการไปถังขยะไม่ได้',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการไม่ได้',
      one: 'ลบ 1 รายการไม่ได้',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กู้คืน $count รายการไม่ได้',
      one: 'กู้คืน 1 รายการไม่ได้',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ล้มเหลว $count รายการ',
      one: 'ล้มเหลว 1 รายการ',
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
    return 'มีโฟลเดอร์ชื่อ “$name” อยู่ที่นี่แล้ว';
  }

  @override
  String filesConflictItem(String name) {
    return 'มีรายการชื่อ “$name” อยู่ที่นี่แล้ว';
  }

  @override
  String get filesConflictForAll => 'ทำแบบนี้กับทุกรายการที่ชนกัน';

  @override
  String get filesSkip => 'ข้าม';

  @override
  String get filesKeepBoth => 'เก็บไว้ทั้งคู่';

  @override
  String get filesMerge => 'รวม';

  @override
  String get filesReplace => 'แทนที่';

  @override
  String get filesMergeHint =>
      'การรวมจะนำรายการของทั้งสองโฟลเดอร์มาไว้ด้วยกัน ไฟล์ที่ชื่อซ้ำกันจะถามทีละไฟล์';

  @override
  String get filesReplaceHint =>
      'การแทนที่จะย้ายรายการที่อยู่ตรงนั้นไปถังขยะเมื่อทำได้';

  @override
  String get filesIncoming => 'รายการที่เข้ามา';

  @override
  String get filesIncomingNewer => 'รายการที่เข้ามา · ใหม่กว่า';

  @override
  String get filesAlreadyHere => 'รายการที่มีอยู่';

  @override
  String get filesAlreadyHereNewer => 'รายการที่มีอยู่ · ใหม่กว่า';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'กำลังคัดลอก “$name”',
      'copied': 'คัดลอก “$name” แล้ว',
      'moving': 'กำลังย้าย “$name”',
      'moved': 'ย้าย “$name” แล้ว',
      'trashing': 'กำลังย้าย “$name” ไปถังขยะ',
      'trashed': 'ย้าย “$name” ไปถังขยะแล้ว',
      'deleting': 'กำลังลบ “$name”',
      'deleted': 'ลบ “$name” แล้ว',
      'restoring': 'กำลังกู้คืน “$name”',
      'restored': 'กู้คืน “$name” แล้ว',
      'other': '“$name”',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'กำลังคัดลอก “$name” ไปที่ $target',
      'copied': 'คัดลอก “$name” ไปที่ $target แล้ว',
      'moving': 'กำลังย้าย “$name” ไปที่ $target',
      'moved': 'ย้าย “$name” ไปที่ $target แล้ว',
      'other': '“$name” → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังคัดลอก $count รายการ',
      one: 'กำลังคัดลอก 1 รายการ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คัดลอก $count รายการแล้ว',
      one: 'คัดลอก 1 รายการแล้ว',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังย้าย $count รายการ',
      one: 'กำลังย้าย 1 รายการ',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการแล้ว',
      one: 'ย้าย 1 รายการแล้ว',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังย้าย $count รายการไปถังขยะ',
      one: 'กำลังย้าย 1 รายการไปถังขยะ',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไปถังขยะแล้ว',
      one: 'ย้าย 1 รายการไปถังขยะแล้ว',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังลบ $count รายการ',
      one: 'กำลังลบ 1 รายการ',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการแล้ว',
      one: 'ลบ 1 รายการแล้ว',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังกู้คืน $count รายการ',
      one: 'กำลังกู้คืน 1 รายการ',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กู้คืน $count รายการแล้ว',
      one: 'กู้คืน 1 รายการแล้ว',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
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
      other: 'กำลังคัดลอก $count รายการไปที่ $target',
      one: 'กำลังคัดลอก 1 รายการไปที่ $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คัดลอก $count รายการไปที่ $target แล้ว',
      one: 'คัดลอก 1 รายการไปที่ $target แล้ว',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังย้าย $count รายการไปที่ $target',
      one: 'กำลังย้าย 1 รายการไปที่ $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไปที่ $target แล้ว',
      one: 'ย้าย 1 รายการไปที่ $target แล้ว',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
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
      other: 'เลือก $selected จาก $count รายการ',
      one: 'เลือก $selected จาก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ซ่อนอยู่ $count รายการ',
      one: 'ซ่อนอยู่ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'กรองแล้ว';

  @override
  String get filesReadOnly => 'อ่านอย่างเดียว';

  @override
  String get filesSomeFailed => 'บางรายการล้มเหลว';

  @override
  String get filesOperationsDone => 'เสร็จสิ้น';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การดำเนินการ',
      one: '1 การดำเนินการ',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'การดำเนินการกับไฟล์: $status';
  }

  @override
  String get filesOperations => 'การดำเนินการกับไฟล์';

  @override
  String get filesOperationsHeading => 'การดำเนินการ';

  @override
  String get filesClearFinished => 'ล้างรายการที่เสร็จแล้ว';

  @override
  String filesProgressItems(int done, int total) {
    return '$done จาก $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done จาก $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'หยุดหลังจาก $count รายการ',
      one: 'หยุดหลังจาก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'เสร็จสิ้น';

  @override
  String get filesStop => 'หยุด';

  @override
  String get filesShowDetails => 'รายละเอียด';

  @override
  String get filesKindFolder => 'โฟลเดอร์';

  @override
  String get filesKindFile => 'ไฟล์';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'ข้อความ $ext',
      'code': 'ไฟล์ซอร์ส $ext',
      'image': 'รูปภาพ $ext',
      'audio': 'เสียง $ext',
      'video': 'วิดีโอ $ext',
      'archive': 'ไฟล์บีบอัด $ext',
      'document': 'เอกสาร $ext',
      'other': 'ไฟล์ $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'การทำงานกับรายการ';

  @override
  String get filesFolderActions => 'การทำงานกับโฟลเดอร์';

  @override
  String filesNeedsPermission(String place) {
    return '$place ต้องได้รับอนุญาตจากคุณ';
  }

  @override
  String filesNotConnected(String place) {
    return '$place ไม่ได้เชื่อมต่อ';
  }

  @override
  String get filesAllowAccessHint =>
      'อนุญาตการเข้าถึงเพื่อให้ ไฟล์ แสดงและเปลี่ยนแปลงไฟล์ที่นี่ได้';

  @override
  String get filesReconnectHint =>
      'เชื่อมต่ออีกครั้งเพื่อดูไฟล์ของอุปกรณ์นี้อีกครั้ง';

  @override
  String get filesFix => 'แก้ไข';

  @override
  String get filesTryAgain => 'ลองอีกครั้ง';

  @override
  String get filesNoPermissionFolder => 'คุณไม่มีสิทธิ์เปิดโฟลเดอร์นี้';

  @override
  String get filesFolderGone => 'โฟลเดอร์นี้ไม่มีอยู่แล้ว';

  @override
  String get filesFolderGoneHint => 'อาจถูกย้าย เปลี่ยนชื่อ หรือลบไปแล้ว';

  @override
  String get filesCantBrowse => 'เรียกดูตำแหน่งนี้ไม่ได้';

  @override
  String get filesCantOpenFolder => 'เปิดโฟลเดอร์นี้ไม่ได้';

  @override
  String get filesCantOpenFolderHint =>
      'ตรวจสอบว่ายังใช้งานได้อยู่ แล้วลองอีกครั้ง';

  @override
  String get filesGoBack => 'ย้อนกลับ';

  @override
  String filesGoTo(String place) {
    return 'ไปที่ $place';
  }

  @override
  String get filesTrashEmpty => 'ถังขยะว่างเปล่า';

  @override
  String get filesTrashEmptyHint =>
      'รายการที่คุณย้ายไปถังขยะจะอยู่ที่นี่จนกว่าคุณจะล้างถังขยะ';

  @override
  String filesNoMatches(String filter) {
    return 'ไม่มีรายการที่ตรงกับ “$filter”';
  }

  @override
  String get filesFolderEmpty => 'โฟลเดอร์นี้ว่างเปล่า';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ไม่ได้แสดงรายการที่ซ่อนอยู่ $count รายการ',
      one: 'ไม่ได้แสดงรายการที่ซ่อนอยู่ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column เรียงจากน้อยไปมาก';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column เรียงจากมากไปน้อย';
  }

  @override
  String get filesColumnFrom => 'ตำแหน่งเดิม';

  @override
  String get filesColumnDeleted => 'วันที่ลบ';

  @override
  String get filesItemCut => 'ตัดแล้ว';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name ลบจาก $place';
  }

  @override
  String get filesTrash => 'ถังขยะ';

  @override
  String filesFilterNamed(String folder) {
    return 'กรอง $folder';
  }

  @override
  String get filesCloseFilter => 'ปิดตัวกรอง';

  @override
  String get filesHideSidebar => 'ซ่อนแถบด้านข้าง';

  @override
  String get filesShowSidebar => 'แสดงแถบด้านข้าง';

  @override
  String get filesLocation => 'ตำแหน่ง';

  @override
  String get filesEditLocation => 'แก้ไขตำแหน่ง';

  @override
  String filesFoldersIn(String folder) {
    return 'โฟลเดอร์ใน $folder';
  }

  @override
  String get filesCantList => 'แสดงรายการในโฟลเดอร์นี้ไม่ได้';

  @override
  String get filesNoFoldersInside => 'ไม่มีโฟลเดอร์ข้างใน';

  @override
  String get filesNoMatchingFolders => 'ไม่มีโฟลเดอร์ที่ตรงกัน';

  @override
  String get filesFilterFolders => 'กรองโฟลเดอร์';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'ปิดแท็บอื่น';

  @override
  String get filesCloseTabsRight => 'ปิดแท็บทางขวา';

  @override
  String get filesCloseAllTabs => 'ปิดทั้งหมด';

  @override
  String get filesCloseThisTab => 'ปิดแท็บนี้';

  @override
  String get filesTab => 'แท็บ';

  @override
  String get filesTabs => 'แท็บ';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แท็บ',
      one: '1 แท็บ',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title แท็บ $number จาก $total';
  }

  @override
  String get filesPlaces => 'ตำแหน่ง';

  @override
  String filesPreviewOf(String name) {
    return 'ตัวอย่างของ $name';
  }

  @override
  String get filesClosePreview => 'ปิดตัวอย่าง';

  @override
  String filesModifiedAt(String date) {
    return 'แก้ไขเมื่อ $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'แสดงเฉพาะ $size แรก';
  }

  @override
  String get filesEditCopy => 'แก้ไขสำเนา';

  @override
  String get filesCantPreview => 'แสดงตัวอย่างไฟล์นี้ไม่ได้';

  @override
  String get filesCantShowImage => 'แสดงรูปภาพนี้ไม่ได้';

  @override
  String get filesPlaceHome => 'โฮม';

  @override
  String get filesPlaceDesktop => 'เดสก์ท็อป';

  @override
  String get filesPlaceDocuments => 'เอกสาร';

  @override
  String get filesPlaceDownloads => 'ดาวน์โหลด';

  @override
  String get filesPlacePictures => 'รูปภาพ';

  @override
  String get filesPlaceMusic => 'เพลง';

  @override
  String get filesPlaceVideos => 'วิดีโอ';

  @override
  String get filesPlace => 'ตำแหน่ง';

  @override
  String get filesMoveUp => 'เลื่อนขึ้น';

  @override
  String filesSectionCollapsed(String title) {
    return '$title ยุบอยู่';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title ขยายอยู่';
  }

  @override
  String get filesClosePlaces => 'ปิดรายการตำแหน่ง';

  @override
  String get filesPinned => 'ปักหมุดไว้';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place ต้องได้รับอนุญาตจากคุณก่อน ไฟล์ จึงจะแสดงได้';
  }

  @override
  String get filesAllFiles => 'ไฟล์ทั้งหมด';

  @override
  String get filesCantOpenRetry => 'เปิดโฟลเดอร์นี้ไม่ได้ ลองอีกครั้ง';

  @override
  String get filesCantOpenShort => 'เปิดไม่ได้';

  @override
  String get editorQuickNote => 'โน้ตด่วน';

  @override
  String get editorUndo => 'เลิกทำ';

  @override
  String get editorRedo => 'ทำซ้ำ';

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

  @override
  String get filesDriveLocal => 'ดิสก์ในเครื่อง';

  @override
  String get filesDriveUsb => 'ไดรฟ์ USB';

  @override
  String get filesDriveNetwork => 'ไดรฟ์เครือข่าย';

  @override
  String get filesDriveDisc => 'ไดรฟ์ดิสก์';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
