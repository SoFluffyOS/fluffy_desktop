// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class ShellLocalizationsRu extends ShellLocalizations {
  ShellLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get switcherCancel => 'Отменить переключение';

  @override
  String get notifications => 'Уведомления';

  @override
  String get notificationsClose => 'Закрыть уведомления';

  @override
  String get notificationsClearAll => 'Очистить все';

  @override
  String get notificationsOpenHere =>
      'Выберите уведомление, чтобы открыть его приложение здесь';

  @override
  String get notificationsEmpty => 'Нет уведомлений';

  @override
  String get notificationsEmptyHint => 'Новые появятся здесь.';

  @override
  String get notificationDismiss => 'Закрыть';

  @override
  String notificationReplyTo(String app) {
    return 'Ответить в $app';
  }

  @override
  String get notificationSend => 'Отправить';

  @override
  String get doNotDisturb => 'Не беспокоить';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Без звука на $device';
  }

  @override
  String get doNotDisturbOn => 'Вкл.';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Выключено на $device';
  }

  @override
  String get doNotDisturbOff => 'Выкл.';

  @override
  String get battery => 'Аккумулятор';

  @override
  String batteryLevel(int level) {
    return '$level %';
  }

  @override
  String get batteryOnBattery => 'От аккумулятора';

  @override
  String get batteryCharging => 'Идёт зарядка';

  @override
  String get batteryChargingUsb => 'Зарядка через USB';

  @override
  String get batteryChargingWireless => 'Беспроводная зарядка';

  @override
  String get notificationAgeNow => 'только что';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин',
      many: '$count мин',
      few: '$count мин',
      one: '$count мин',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ч',
      many: '$count ч',
      few: '$count ч',
      one: '$count ч',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Вчера';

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
      'Не удалось отправить. Повторите попытку.';

  @override
  String get launcherSearch => 'Поиск приложений';

  @override
  String get launcherPinned => 'Закреплено в Dock';

  @override
  String get launcherNotPinned => 'Не закреплено';

  @override
  String get launcherOpenWindows => 'Открытые окна';

  @override
  String get launcherRecent => 'Недавние';

  @override
  String get launcherNoApps => 'Нет доступных приложений';

  @override
  String get launcherNoMatches => 'Подходящих приложений нет';

  @override
  String get launcherAllApps => 'Все приложения';

  @override
  String get launcherResults => 'Результаты поиска';

  @override
  String get launcherKeys => 'Enter — открыть   ·   Esc — закрыть';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приложения',
      many: '$count приложений',
      few: '$count приложения',
      one: '$count приложение',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'Запустить';

  @override
  String appOpenNamed(String app) {
    return 'Открыть $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Перейти';

  @override
  String get windowRestore => 'Восстановить';

  @override
  String get windowMinimize => 'Свернуть';

  @override
  String get dockLauncher => 'Меню приложений';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Скрыть Dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уведомления: $count новых',
      many: 'Уведомления: $count новых',
      few: 'Уведомления: $count новых',
      one: 'Уведомления: $count новое',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Аккумулятор $level %, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count от $app',
      many: 'Ещё $count от $app',
      few: 'Ещё $count от $app',
      one: 'Ещё $count от $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Свернуть';

  @override
  String get notificationsOngoing => 'Текущие';

  @override
  String get mediaNowPlaying => 'Сейчас играет';

  @override
  String get mediaPlay => 'Воспроизвести';

  @override
  String get mediaPause => 'Пауза';

  @override
  String get mediaNext => 'Далее';

  @override
  String get mediaPrevious => 'Назад';

  @override
  String mediaPosition(String position, String duration) {
    return '$position из $duration';
  }

  @override
  String get mediaPositionLabel => 'Позиция';

  @override
  String notificationProgress(int percent) {
    return 'Выполнено $percent %';
  }

  @override
  String get notificationInProgress => 'Выполняется';

  @override
  String get mediaUnknownTitle => 'Неизвестное название';

  @override
  String get takeScreenshot => 'Сделать снимок экрана';

  @override
  String get soundVolume => 'Громкость';

  @override
  String get soundMute => 'Выключить звук';

  @override
  String get soundChooseOutput => 'Выбрать, где воспроизводить звук';

  @override
  String get soundPlayHere => 'Воспроизводить звук здесь';

  @override
  String get panelSettings => 'Настройки';
}
