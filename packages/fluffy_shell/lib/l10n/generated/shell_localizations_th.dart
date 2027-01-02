// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class ShellLocalizationsTh extends ShellLocalizations {
  ShellLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get switcherCancel => 'ยกเลิกการสลับ';

  @override
  String get notifications => 'การแจ้งเตือน';

  @override
  String get notificationsClose => 'ปิดแผงการแจ้งเตือน';

  @override
  String get notificationsClearAll => 'ล้างทั้งหมด';

  @override
  String get notificationsOpenHere =>
      'เลือกการแจ้งเตือนเพื่อเปิดแอปของการแจ้งเตือนนั้นที่นี่';

  @override
  String get notificationsEmpty => 'ไม่มีการแจ้งเตือน';

  @override
  String get notificationsEmptyHint => 'การแจ้งเตือนใหม่จะแสดงที่นี่';

  @override
  String get notificationDismiss => 'ปิด';

  @override
  String notificationReplyTo(String app) {
    return 'ตอบกลับใน $app';
  }

  @override
  String get notificationSend => 'ส่ง';

  @override
  String get doNotDisturb => 'ห้ามรบกวน';

  @override
  String doNotDisturbSilencing(String device) {
    return 'กำลังปิดเสียง $device';
  }

  @override
  String get doNotDisturbOn => 'เปิด';

  @override
  String doNotDisturbOffOn(String device) {
    return 'ปิดอยู่บน $device';
  }

  @override
  String get doNotDisturbOff => 'ปิด';

  @override
  String get battery => 'แบตเตอรี่';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => 'ใช้แบตเตอรี่';

  @override
  String get batteryCharging => 'กำลังชาร์จ';

  @override
  String get batteryChargingUsb => 'กำลังชาร์จผ่าน USB';

  @override
  String get batteryChargingWireless => 'กำลังชาร์จแบบไร้สาย';

  @override
  String get notificationAgeNow => 'เมื่อสักครู่';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชม.',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'เมื่อวาน';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => 'ส่งไม่ได้ ลองอีกครั้ง';

  @override
  String get launcherSearch => 'ค้นหาแอป';

  @override
  String get launcherPinned => 'ปักหมุดไว้ที่ Dock';

  @override
  String get launcherNotPinned => 'ไม่ได้ปักหมุด';

  @override
  String get launcherOpenWindows => 'หน้าต่างที่เปิดอยู่';

  @override
  String get launcherRecent => 'ล่าสุด';

  @override
  String get launcherNoApps => 'ไม่มีแอปที่ใช้ได้';

  @override
  String get launcherNoMatches => 'ไม่มีแอปที่ตรงกัน';

  @override
  String get launcherAllApps => 'แอปทั้งหมด';

  @override
  String get launcherResults => 'ผลการค้นหา';

  @override
  String get launcherKeys => 'Enter เพื่อเปิด   ·   Esc เพื่อปิด';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แอป',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'เปิด';

  @override
  String appOpenNamed(String app) {
    return 'เปิด $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'สลับไปที่หน้าต่างนี้';

  @override
  String get windowRestore => 'คืนขนาดเดิม';

  @override
  String get windowMinimize => 'ย่อเล็กสุด';

  @override
  String get dockLauncher => 'ตัวเปิดแอป';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'ซ่อน Dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'การแจ้งเตือน ใหม่ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'แบตเตอรี่ $level% $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อีก $count รายการจาก $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'แสดงน้อยลง';

  @override
  String get notificationsOngoing => 'กำลังดำเนินอยู่';

  @override
  String get mediaNowPlaying => 'กำลังเล่น';

  @override
  String get mediaPlay => 'เล่น';

  @override
  String get mediaPause => 'หยุดชั่วคราว';

  @override
  String get mediaNext => 'ถัดไป';

  @override
  String get mediaPrevious => 'ก่อนหน้า';

  @override
  String mediaPosition(String position, String duration) {
    return '$position จาก $duration';
  }

  @override
  String get mediaPositionLabel => 'ตำแหน่ง';

  @override
  String notificationProgress(int percent) {
    return 'เสร็จแล้ว $percent%';
  }

  @override
  String get notificationInProgress => 'กำลังดำเนินการ';

  @override
  String get mediaUnknownTitle => 'ไม่ทราบชื่อ';

  @override
  String get takeScreenshot => 'จับภาพหน้าจอ';

  @override
  String get soundVolume => 'ระดับเสียง';

  @override
  String get soundMute => 'ปิดเสียง';

  @override
  String get soundChooseOutput => 'เลือกอุปกรณ์ที่จะเล่นเสียง';

  @override
  String get soundPlayHere => 'เล่นเสียงที่นี่';

  @override
  String get panelSettings => 'การตั้งค่า';
}
