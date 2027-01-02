// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ShellLocalizationsEn extends ShellLocalizations {
  ShellLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get switcherCancel => 'Cancel switching';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsClose => 'Close notifications';

  @override
  String get notificationsClearAll => 'Clear all';

  @override
  String get notificationsOpenHere =>
      'Select a notification to open its app here';

  @override
  String get notificationsEmpty => 'No notifications';

  @override
  String get notificationsEmptyHint => 'New ones appear here.';

  @override
  String get notificationDismiss => 'Dismiss';

  @override
  String notificationReplyTo(String app) {
    return 'Reply to $app';
  }

  @override
  String get notificationSend => 'Send';

  @override
  String get doNotDisturb => 'Do Not Disturb';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Silencing $device';
  }

  @override
  String get doNotDisturbOn => 'On';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Off on $device';
  }

  @override
  String get doNotDisturbOff => 'Off';

  @override
  String get battery => 'Battery';

  @override
  String batteryLevel(int level) {
    return '$level %';
  }

  @override
  String get batteryOnBattery => 'On battery';

  @override
  String get batteryCharging => 'Charging';

  @override
  String get batteryChargingUsb => 'Charging over USB';

  @override
  String get batteryChargingWireless => 'Charging wirelessly';

  @override
  String get notificationAgeNow => 'now';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
      one: '1 h',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Yesterday';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d',
      one: '1 d',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => 'Couldn\'t send. Try again.';

  @override
  String get launcherSearch => 'Search apps';

  @override
  String get launcherPinned => 'Pinned to dock';

  @override
  String get launcherNotPinned => 'Not pinned';

  @override
  String get launcherOpenWindows => 'Open windows';

  @override
  String get launcherRecent => 'Recent';

  @override
  String get launcherNoApps => 'No apps available';

  @override
  String get launcherNoMatches => 'No matching apps';

  @override
  String get launcherAllApps => 'All apps';

  @override
  String get launcherResults => 'Search results';

  @override
  String get launcherKeys => 'Enter to open   ·   Esc to close';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'Launch';

  @override
  String appOpenNamed(String app) {
    return 'Open $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Activate';

  @override
  String get windowRestore => 'Restore';

  @override
  String get windowMinimize => 'Minimize';

  @override
  String get dockLauncher => 'Launcher';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Hide dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $count new',
      one: 'Notifications, 1 new',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Battery $level %, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more from $app',
      one: '1 more from $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Show less';

  @override
  String get notificationsOngoing => 'Ongoing';

  @override
  String get mediaNowPlaying => 'Now playing';

  @override
  String get mediaPlay => 'Play';

  @override
  String get mediaPause => 'Pause';

  @override
  String get mediaNext => 'Next';

  @override
  String get mediaPrevious => 'Previous';

  @override
  String mediaPosition(String position, String duration) {
    return '$position of $duration';
  }

  @override
  String get mediaPositionLabel => 'Position';

  @override
  String notificationProgress(int percent) {
    return '$percent% done';
  }

  @override
  String get notificationInProgress => 'In progress';

  @override
  String get mediaUnknownTitle => 'Unknown title';

  @override
  String get takeScreenshot => 'Take a screenshot';

  @override
  String get soundVolume => 'Volume';

  @override
  String get soundMute => 'Mute';

  @override
  String get soundChooseOutput => 'Choose where sound plays';

  @override
  String get soundPlayHere => 'Play sound here';

  @override
  String get panelSettings => 'Settings';
}
