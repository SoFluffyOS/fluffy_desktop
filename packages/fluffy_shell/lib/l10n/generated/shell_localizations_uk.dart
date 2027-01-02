// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class ShellLocalizationsUk extends ShellLocalizations {
  ShellLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get switcherCancel => 'Скасувати перемикання';

  @override
  String get notifications => 'Сповіщення';

  @override
  String get notificationsClose => 'Закрити сповіщення';

  @override
  String get notificationsClearAll => 'Очистити все';

  @override
  String get notificationsOpenHere =>
      'Виберіть сповіщення, щоб відкрити його застосунок тут';

  @override
  String get notificationsEmpty => 'Немає сповіщень';

  @override
  String get notificationsEmptyHint => 'Нові зʼявляться тут.';

  @override
  String get notificationDismiss => 'Закрити';

  @override
  String notificationReplyTo(String app) {
    return 'Відповісти в $app';
  }

  @override
  String get notificationSend => 'Надіслати';

  @override
  String get doNotDisturb => 'Не турбувати';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Без звуку на $device';
  }

  @override
  String get doNotDisturbOn => 'Увімкнено';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Вимкнено на $device';
  }

  @override
  String get doNotDisturbOff => 'Вимкнено';

  @override
  String get battery => 'Акумулятор';

  @override
  String batteryLevel(int level) {
    return '$level %';
  }

  @override
  String get batteryOnBattery => 'Від акумулятора';

  @override
  String get batteryCharging => 'Заряджається';

  @override
  String get batteryChargingUsb => 'Заряджання через USB';

  @override
  String get batteryChargingWireless => 'Бездротове заряджання';

  @override
  String get notificationAgeNow => 'щойно';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хв',
      many: '$count хв',
      few: '$count хв',
      one: '$count хв',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count год',
      many: '$count год',
      few: '$count год',
      one: '$count год',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Учора';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дн.',
      many: '$count дн.',
      few: '$count дн.',
      one: '$count дн.',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed =>
      'Не вдалося надіслати. Спробуйте ще раз.';

  @override
  String get launcherSearch => 'Пошук застосунків';

  @override
  String get launcherPinned => 'Закріплено в Dock';

  @override
  String get launcherNotPinned => 'Не закріплено';

  @override
  String get launcherOpenWindows => 'Відкриті вікна';

  @override
  String get launcherRecent => 'Нещодавні';

  @override
  String get launcherNoApps => 'Немає доступних застосунків';

  @override
  String get launcherNoMatches => 'Немає відповідних застосунків';

  @override
  String get launcherAllApps => 'Усі застосунки';

  @override
  String get launcherResults => 'Результати пошуку';

  @override
  String get launcherKeys => 'Enter — відкрити   ·   Esc — закрити';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count застосунку',
      many: '$count застосунків',
      few: '$count застосунки',
      one: '$count застосунок',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'Запустити';

  @override
  String appOpenNamed(String app) {
    return 'Відкрити $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Перейти';

  @override
  String get windowRestore => 'Відновити';

  @override
  String get windowMinimize => 'Згорнути';

  @override
  String get dockLauncher => 'Меню застосунків';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Сховати Dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сповіщення: $count нових',
      many: 'Сповіщення: $count нових',
      few: 'Сповіщення: $count нових',
      one: 'Сповіщення: $count нове',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Акумулятор $level %, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще $count від $app',
      many: 'Ще $count від $app',
      few: 'Ще $count від $app',
      one: 'Ще $count від $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Згорнути';

  @override
  String get notificationsOngoing => 'Поточні';

  @override
  String get mediaNowPlaying => 'Зараз грає';

  @override
  String get mediaPlay => 'Відтворити';

  @override
  String get mediaPause => 'Пауза';

  @override
  String get mediaNext => 'Далі';

  @override
  String get mediaPrevious => 'Назад';

  @override
  String mediaPosition(String position, String duration) {
    return '$position з $duration';
  }

  @override
  String get mediaPositionLabel => 'Позиція';

  @override
  String notificationProgress(int percent) {
    return 'Виконано $percent %';
  }

  @override
  String get notificationInProgress => 'Виконується';

  @override
  String get mediaUnknownTitle => 'Невідома назва';

  @override
  String get takeScreenshot => 'Зробити знімок екрана';

  @override
  String get soundVolume => 'Гучність';

  @override
  String get soundMute => 'Вимкнути звук';

  @override
  String get soundChooseOutput => 'Вибрати, де відтворювати звук';

  @override
  String get soundPlayHere => 'Відтворювати звук тут';

  @override
  String get panelSettings => 'Налаштування';
}
