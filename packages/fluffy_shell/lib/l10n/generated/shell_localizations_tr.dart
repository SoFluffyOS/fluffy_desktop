// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class ShellLocalizationsTr extends ShellLocalizations {
  ShellLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get switcherCancel => 'Geçişten vazgeç';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get notificationsClose => 'Bildirim panelini kapat';

  @override
  String get notificationsClearAll => 'Tümünü temizle';

  @override
  String get notificationsOpenHere =>
      'Uygulamasını burada açmak için bir bildirim seç';

  @override
  String get notificationsEmpty => 'Bildirim yok';

  @override
  String get notificationsEmptyHint => 'Yenileri burada görünür.';

  @override
  String get notificationDismiss => 'Kapat';

  @override
  String notificationReplyTo(String app) {
    return '$app üzerinden yanıtla';
  }

  @override
  String get notificationSend => 'Gönder';

  @override
  String get doNotDisturb => 'Rahatsız Etmeyin';

  @override
  String doNotDisturbSilencing(String device) {
    return '$device sessize alındı';
  }

  @override
  String get doNotDisturbOn => 'Açık';

  @override
  String doNotDisturbOffOn(String device) {
    return '$device üzerinde kapalı';
  }

  @override
  String get doNotDisturbOff => 'Kapalı';

  @override
  String get battery => 'Pil';

  @override
  String batteryLevel(int level) {
    return '%$level';
  }

  @override
  String get batteryOnBattery => 'Pil gücüyle';

  @override
  String get batteryCharging => 'Şarj oluyor';

  @override
  String get batteryChargingUsb => 'USB ile şarj oluyor';

  @override
  String get batteryChargingWireless => 'Kablosuz şarj oluyor';

  @override
  String get notificationAgeNow => 'şimdi';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sa',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Dün';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => 'Gönderilemedi. Tekrar dene.';

  @override
  String get launcherSearch => 'Uygulama ara';

  @override
  String get launcherPinned => 'Dock’a sabitlendi';

  @override
  String get launcherNotPinned => 'Sabitlenmedi';

  @override
  String get launcherOpenWindows => 'Açık pencereler';

  @override
  String get launcherRecent => 'Son kullanılanlar';

  @override
  String get launcherNoApps => 'Kullanılabilir uygulama yok';

  @override
  String get launcherNoMatches => 'Eşleşen uygulama yok';

  @override
  String get launcherAllApps => 'Tüm uygulamalar';

  @override
  String get launcherResults => 'Arama sonuçları';

  @override
  String get launcherKeys => 'Açmak için Enter   ·   Kapatmak için Esc';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uygulama',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'Başlat';

  @override
  String appOpenNamed(String app) {
    return '$app uygulamasını aç';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Öne getir';

  @override
  String get windowRestore => 'Önceki boyut';

  @override
  String get windowMinimize => 'Küçült';

  @override
  String get dockLauncher => 'Başlatıcı';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Dock’u gizle';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bildirimler, $count yeni',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Pil %$level, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$app uygulamasından $count tane daha',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Daha az göster';

  @override
  String get notificationsOngoing => 'Devam eden';

  @override
  String get mediaNowPlaying => 'Şimdi çalıyor';

  @override
  String get mediaPlay => 'Oynat';

  @override
  String get mediaPause => 'Duraklat';

  @override
  String get mediaNext => 'Sonraki';

  @override
  String get mediaPrevious => 'Önceki';

  @override
  String mediaPosition(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get mediaPositionLabel => 'Konum';

  @override
  String notificationProgress(int percent) {
    return '%$percent tamamlandı';
  }

  @override
  String get notificationInProgress => 'Sürüyor';

  @override
  String get mediaUnknownTitle => 'Bilinmeyen başlık';

  @override
  String get takeScreenshot => 'Ekran görüntüsü al';

  @override
  String get soundVolume => 'Ses düzeyi';

  @override
  String get soundMute => 'Sessize al';

  @override
  String get soundChooseOutput => 'Sesin nerede çalacağını seç';

  @override
  String get soundPlayHere => 'Sesi burada çal';

  @override
  String get panelSettings => 'Ayarlar';
}
