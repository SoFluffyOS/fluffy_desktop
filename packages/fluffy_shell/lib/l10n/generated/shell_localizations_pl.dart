// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class ShellLocalizationsPl extends ShellLocalizations {
  ShellLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get switcherCancel => 'Anuluj przełączanie';

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get notificationsClose => 'Zamknij powiadomienia';

  @override
  String get notificationsClearAll => 'Wyczyść wszystko';

  @override
  String get notificationsOpenHere =>
      'Wybierz powiadomienie, aby otworzyć tu jego aplikację';

  @override
  String get notificationsEmpty => 'Brak powiadomień';

  @override
  String get notificationsEmptyHint => 'Nowe pojawią się tutaj.';

  @override
  String get notificationDismiss => 'Odrzuć';

  @override
  String notificationReplyTo(String app) {
    return 'Odpowiedz w aplikacji $app';
  }

  @override
  String get notificationSend => 'Wyślij';

  @override
  String get doNotDisturb => 'Nie przeszkadzać';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Wycisza urządzenie $device';
  }

  @override
  String get doNotDisturbOn => 'Włączone';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Wyłączone na urządzeniu $device';
  }

  @override
  String get doNotDisturbOff => 'Wyłączone';

  @override
  String get battery => 'Bateria';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => 'Zasilanie z baterii';

  @override
  String get batteryCharging => 'Ładowanie';

  @override
  String get batteryChargingUsb => 'Ładowanie przez USB';

  @override
  String get batteryChargingWireless => 'Ładowanie bezprzewodowe';

  @override
  String get notificationAgeNow => 'teraz';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      many: '$count min',
      few: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godz.',
      many: '$count godz.',
      few: '$count godz.',
      one: '1 godz.',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Wczoraj';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia',
      many: '$count dni',
      few: '$count dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed =>
      'Nie udało się wysłać. Spróbuj ponownie.';

  @override
  String get launcherSearch => 'Szukaj aplikacji';

  @override
  String get launcherPinned => 'Przypięte do Docku';

  @override
  String get launcherNotPinned => 'Nieprzypięte';

  @override
  String get launcherOpenWindows => 'Otwarte okna';

  @override
  String get launcherRecent => 'Ostatnie';

  @override
  String get launcherNoApps => 'Brak dostępnych aplikacji';

  @override
  String get launcherNoMatches => 'Brak pasujących aplikacji';

  @override
  String get launcherAllApps => 'Wszystkie aplikacje';

  @override
  String get launcherResults => 'Wyniki wyszukiwania';

  @override
  String get launcherKeys => 'Enter, aby otworzyć   ·   Esc, aby zamknąć';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikacji',
      many: '$count aplikacji',
      few: '$count aplikacje',
      one: '1 aplikacja',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'Otwórz';

  @override
  String appOpenNamed(String app) {
    return 'Otwórz $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Aktywuj';

  @override
  String get windowRestore => 'Przywróć';

  @override
  String get windowMinimize => 'Minimalizuj';

  @override
  String get dockLauncher => 'Menu aplikacji';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Ukryj Dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Powiadomienia, $count nowego',
      many: 'Powiadomienia, $count nowych',
      few: 'Powiadomienia, $count nowe',
      one: 'Powiadomienia, 1 nowe',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Bateria $level%, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $count z $app',
      many: 'Jeszcze $count z $app',
      few: 'Jeszcze $count z $app',
      one: 'Jeszcze 1 z $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Pokaż mniej';

  @override
  String get notificationsOngoing => 'W toku';

  @override
  String get mediaNowPlaying => 'Teraz odtwarzane';

  @override
  String get mediaPlay => 'Odtwórz';

  @override
  String get mediaPause => 'Wstrzymaj';

  @override
  String get mediaNext => 'Następny';

  @override
  String get mediaPrevious => 'Poprzedni';

  @override
  String mediaPosition(String position, String duration) {
    return '$position z $duration';
  }

  @override
  String get mediaPositionLabel => 'Pozycja';

  @override
  String notificationProgress(int percent) {
    return 'Ukończono $percent%';
  }

  @override
  String get notificationInProgress => 'W toku';

  @override
  String get mediaUnknownTitle => 'Nieznany tytuł';

  @override
  String get takeScreenshot => 'Zrób zrzut ekranu';

  @override
  String get soundVolume => 'Głośność';

  @override
  String get soundMute => 'Wycisz';

  @override
  String get soundChooseOutput => 'Wybierz, gdzie odtwarzać dźwięk';

  @override
  String get soundPlayHere => 'Odtwarzaj dźwięk tutaj';

  @override
  String get panelSettings => 'Ustawienia';
}
