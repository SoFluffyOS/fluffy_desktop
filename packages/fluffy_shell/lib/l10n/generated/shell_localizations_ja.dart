// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class ShellLocalizationsJa extends ShellLocalizations {
  ShellLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get switcherCancel => '切り替えをキャンセル';

  @override
  String get notifications => '通知';

  @override
  String get notificationsClose => '通知を閉じる';

  @override
  String get notificationsClearAll => 'すべて消去';

  @override
  String get notificationsOpenHere => '通知を選択すると、そのアプリをここで開きます';

  @override
  String get notificationsEmpty => '通知はありません';

  @override
  String get notificationsEmptyHint => '新しい通知はここに表示されます。';

  @override
  String get notificationDismiss => '閉じる';

  @override
  String notificationReplyTo(String app) {
    return '$appに返信';
  }

  @override
  String get notificationSend => '送信';

  @override
  String get doNotDisturb => 'サイレント モード';

  @override
  String doNotDisturbSilencing(String device) {
    return '$deviceを消音中';
  }

  @override
  String get doNotDisturbOn => 'オン';

  @override
  String doNotDisturbOffOn(String device) {
    return '$deviceではオフ';
  }

  @override
  String get doNotDisturbOff => 'オフ';

  @override
  String get battery => 'バッテリー';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => 'バッテリー駆動';

  @override
  String get batteryCharging => '充電中';

  @override
  String get batteryChargingUsb => 'USB で充電中';

  @override
  String get batteryChargingWireless => 'ワイヤレス充電中';

  @override
  String get notificationAgeNow => 'たった今';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => '昨日';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => '送信できませんでした。もう一度お試しください。';

  @override
  String get launcherSearch => 'アプリを検索';

  @override
  String get launcherPinned => 'Dock に固定済み';

  @override
  String get launcherNotPinned => '未固定';

  @override
  String get launcherOpenWindows => '開いているウインドウ';

  @override
  String get launcherRecent => '最近';

  @override
  String get launcherNoApps => '利用できるアプリはありません';

  @override
  String get launcherNoMatches => '一致するアプリがありません';

  @override
  String get launcherAllApps => 'すべてのアプリ';

  @override
  String get launcherResults => '検索結果';

  @override
  String get launcherKeys => 'Enter で開く   ·   Esc で閉じる';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のアプリ',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => '起動';

  @override
  String appOpenNamed(String app) {
    return '$appを開く';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => '前面に表示';

  @override
  String get windowRestore => '元のサイズに戻す';

  @override
  String get windowMinimize => '最小化';

  @override
  String get dockLauncher => 'ランチャー';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Dock を隠す';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '通知、$count件の新着',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'バッテリー $level%、$state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$app からあと $count 件',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => '表示を減らす';

  @override
  String get notificationsOngoing => '進行中';

  @override
  String get mediaNowPlaying => '再生中';

  @override
  String get mediaPlay => '再生';

  @override
  String get mediaPause => '一時停止';

  @override
  String get mediaNext => '次へ';

  @override
  String get mediaPrevious => '前へ';

  @override
  String mediaPosition(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get mediaPositionLabel => '再生位置';

  @override
  String notificationProgress(int percent) {
    return '$percent% 完了';
  }

  @override
  String get notificationInProgress => '処理中';

  @override
  String get mediaUnknownTitle => '不明なタイトル';

  @override
  String get takeScreenshot => 'スクリーンショットを撮る';

  @override
  String get soundVolume => '音量';

  @override
  String get soundMute => 'ミュート';

  @override
  String get soundChooseOutput => '音の再生先を選ぶ';

  @override
  String get soundPlayHere => 'ここで音を再生';

  @override
  String get panelSettings => '設定';
}
