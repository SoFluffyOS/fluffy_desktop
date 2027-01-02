// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class ShellLocalizationsZh extends ShellLocalizations {
  ShellLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get switcherCancel => '取消切换';

  @override
  String get notifications => '通知';

  @override
  String get notificationsClose => '收起通知';

  @override
  String get notificationsClearAll => '全部清除';

  @override
  String get notificationsOpenHere => '选择一条通知，即可在这里打开它的应用';

  @override
  String get notificationsEmpty => '没有通知';

  @override
  String get notificationsEmptyHint => '新通知会显示在这里。';

  @override
  String get notificationDismiss => '关闭';

  @override
  String notificationReplyTo(String app) {
    return '回复 $app';
  }

  @override
  String get notificationSend => '发送';

  @override
  String get doNotDisturb => '勿扰模式';

  @override
  String doNotDisturbSilencing(String device) {
    return '$device 已静音';
  }

  @override
  String get doNotDisturbOn => '已打开';

  @override
  String doNotDisturbOffOn(String device) {
    return '$device 上已关闭';
  }

  @override
  String get doNotDisturbOff => '已关闭';

  @override
  String get battery => '电池';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => '使用电池';

  @override
  String get batteryCharging => '正在充电';

  @override
  String get batteryChargingUsb => '正在通过 USB 充电';

  @override
  String get batteryChargingWireless => '正在无线充电';

  @override
  String get notificationAgeNow => '刚刚';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分钟',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小时',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => '昨天';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => '无法发送。请重试。';

  @override
  String get launcherSearch => '搜索应用';

  @override
  String get launcherPinned => '已固定到程序坞';

  @override
  String get launcherNotPinned => '未固定';

  @override
  String get launcherOpenWindows => '打开的窗口';

  @override
  String get launcherRecent => '最近';

  @override
  String get launcherNoApps => '没有可用的应用';

  @override
  String get launcherNoMatches => '没有匹配的应用';

  @override
  String get launcherAllApps => '所有应用';

  @override
  String get launcherResults => '搜索结果';

  @override
  String get launcherKeys => '按 Enter 打开   ·   按 Esc 关闭';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个应用',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => '启动';

  @override
  String appOpenNamed(String app) {
    return '打开 $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => '切换到此窗口';

  @override
  String get windowRestore => '还原';

  @override
  String get windowMinimize => '最小化';

  @override
  String get dockLauncher => '启动器';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => '隐藏程序坞';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '通知，$count 条新通知',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return '电量 $level%，$state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '另有 $count 条来自 $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => '收起';

  @override
  String get notificationsOngoing => '进行中';

  @override
  String get mediaNowPlaying => '正在播放';

  @override
  String get mediaPlay => '播放';

  @override
  String get mediaPause => '暂停';

  @override
  String get mediaNext => '下一首';

  @override
  String get mediaPrevious => '上一首';

  @override
  String mediaPosition(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get mediaPositionLabel => '播放位置';

  @override
  String notificationProgress(int percent) {
    return '已完成 $percent%';
  }

  @override
  String get notificationInProgress => '进行中';

  @override
  String get mediaUnknownTitle => '未知标题';

  @override
  String get takeScreenshot => '截屏';

  @override
  String get soundVolume => '音量';

  @override
  String get soundMute => '静音';

  @override
  String get soundChooseOutput => '选择声音播放位置';

  @override
  String get soundPlayHere => '在这里播放声音';

  @override
  String get panelSettings => '设置';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class ShellLocalizationsZhHant extends ShellLocalizationsZh {
  ShellLocalizationsZhHant() : super('zh_Hant');

  @override
  String get switcherCancel => '取消切換';

  @override
  String get notifications => '通知';

  @override
  String get notificationsClose => '收起通知';

  @override
  String get notificationsClearAll => '全部清除';

  @override
  String get notificationsOpenHere => '選取一則通知，即可在這裡開啟它的 App';

  @override
  String get notificationsEmpty => '沒有通知';

  @override
  String get notificationsEmptyHint => '新通知會顯示在這裡。';

  @override
  String get notificationDismiss => '關閉';

  @override
  String notificationReplyTo(String app) {
    return '回覆 $app';
  }

  @override
  String get notificationSend => '傳送';

  @override
  String get doNotDisturb => '零打擾';

  @override
  String doNotDisturbSilencing(String device) {
    return '「$device」已靜音';
  }

  @override
  String get doNotDisturbOn => '已開啟';

  @override
  String doNotDisturbOffOn(String device) {
    return '「$device」上已關閉';
  }

  @override
  String get doNotDisturbOff => '已關閉';

  @override
  String get battery => '電池';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => '使用電池';

  @override
  String get batteryCharging => '充電中';

  @override
  String get batteryChargingUsb => '透過 USB 充電中';

  @override
  String get batteryChargingWireless => '無線充電中';

  @override
  String get notificationAgeNow => '剛剛';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分鐘',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小時',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => '昨天';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => '無法傳送，請再試一次。';

  @override
  String get launcherSearch => '搜尋 App';

  @override
  String get launcherPinned => '已固定在 Dock';

  @override
  String get launcherNotPinned => '未固定';

  @override
  String get launcherOpenWindows => '開啟的視窗';

  @override
  String get launcherRecent => '最近';

  @override
  String get launcherNoApps => '沒有可用的 App';

  @override
  String get launcherNoMatches => '沒有符合的 App';

  @override
  String get launcherAllApps => '所有 App';

  @override
  String get launcherResults => '搜尋結果';

  @override
  String get launcherKeys => '按 Enter 開啟   ·   按 Esc 關閉';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個 App',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => '啟動';

  @override
  String appOpenNamed(String app) {
    return '開啟 $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => '切換到此視窗';

  @override
  String get windowRestore => '還原';

  @override
  String get windowMinimize => '最小化';

  @override
  String get dockLauncher => '啟動器';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => '隱藏 Dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '通知，$count 則新通知',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return '電量 $level%，$state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '另有 $count 則來自 $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => '收合';

  @override
  String get notificationsOngoing => '進行中';

  @override
  String get mediaNowPlaying => '正在播放';

  @override
  String get mediaPlay => '播放';

  @override
  String get mediaPause => '暫停';

  @override
  String get mediaNext => '下一首';

  @override
  String get mediaPrevious => '上一首';

  @override
  String mediaPosition(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get mediaPositionLabel => '播放位置';

  @override
  String notificationProgress(int percent) {
    return '已完成 $percent%';
  }

  @override
  String get notificationInProgress => '進行中';

  @override
  String get mediaUnknownTitle => '未知標題';

  @override
  String get takeScreenshot => '擷取螢幕畫面';

  @override
  String get soundVolume => '音量';

  @override
  String get soundMute => '靜音';

  @override
  String get soundChooseOutput => '選擇聲音播放位置';

  @override
  String get soundPlayHere => '在這裡播放聲音';

  @override
  String get panelSettings => '設定';
}
