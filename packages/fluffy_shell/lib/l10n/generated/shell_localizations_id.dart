// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class ShellLocalizationsId extends ShellLocalizations {
  ShellLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get switcherCancel => 'Batalkan peralihan';

  @override
  String get notifications => 'Notifikasi';

  @override
  String get notificationsClose => 'Tutup notifikasi';

  @override
  String get notificationsClearAll => 'Hapus semua';

  @override
  String get notificationsOpenHere =>
      'Pilih notifikasi untuk membuka aplikasinya di sini';

  @override
  String get notificationsEmpty => 'Tidak ada notifikasi';

  @override
  String get notificationsEmptyHint => 'Notifikasi baru muncul di sini.';

  @override
  String get notificationDismiss => 'Tutup';

  @override
  String notificationReplyTo(String app) {
    return 'Balas $app';
  }

  @override
  String get notificationSend => 'Kirim';

  @override
  String get doNotDisturb => 'Jangan Ganggu';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Membisukan $device';
  }

  @override
  String get doNotDisturbOn => 'Aktif';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Nonaktif di $device';
  }

  @override
  String get doNotDisturbOff => 'Nonaktif';

  @override
  String get battery => 'Baterai';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => 'Memakai baterai';

  @override
  String get batteryCharging => 'Mengisi daya';

  @override
  String get batteryChargingUsb => 'Mengisi daya via USB';

  @override
  String get batteryChargingWireless => 'Mengisi daya nirkabel';

  @override
  String get notificationAgeNow => 'sekarang';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Kemarin';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => 'Tidak bisa mengirim. Coba lagi.';

  @override
  String get launcherSearch => 'Cari aplikasi';

  @override
  String get launcherPinned => 'Disematkan ke Dock';

  @override
  String get launcherNotPinned => 'Tidak disematkan';

  @override
  String get launcherOpenWindows => 'Jendela terbuka';

  @override
  String get launcherRecent => 'Terbaru';

  @override
  String get launcherNoApps => 'Tidak ada aplikasi';

  @override
  String get launcherNoMatches => 'Tidak ada aplikasi yang cocok';

  @override
  String get launcherAllApps => 'Semua aplikasi';

  @override
  String get launcherResults => 'Hasil pencarian';

  @override
  String get launcherKeys => 'Enter untuk membuka   ·   Esc untuk menutup';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'Buka';

  @override
  String appOpenNamed(String app) {
    return 'Buka $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Aktifkan';

  @override
  String get windowRestore => 'Pulihkan';

  @override
  String get windowMinimize => 'Minimalkan';

  @override
  String get dockLauncher => 'Peluncur';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Sembunyikan Dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifikasi, $count baru',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Baterai $level%, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagi dari $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Tampilkan lebih sedikit';

  @override
  String get notificationsOngoing => 'Sedang berlangsung';

  @override
  String get mediaNowPlaying => 'Sedang diputar';

  @override
  String get mediaPlay => 'Putar';

  @override
  String get mediaPause => 'Jeda';

  @override
  String get mediaNext => 'Berikutnya';

  @override
  String get mediaPrevious => 'Sebelumnya';

  @override
  String mediaPosition(String position, String duration) {
    return '$position dari $duration';
  }

  @override
  String get mediaPositionLabel => 'Posisi';

  @override
  String notificationProgress(int percent) {
    return '$percent% selesai';
  }

  @override
  String get notificationInProgress => 'Sedang berjalan';

  @override
  String get mediaUnknownTitle => 'Judul tidak dikenal';

  @override
  String get takeScreenshot => 'Ambil tangkapan layar';

  @override
  String get soundVolume => 'Volume';

  @override
  String get soundMute => 'Bisukan';

  @override
  String get soundChooseOutput => 'Pilih tempat suara diputar';

  @override
  String get soundPlayHere => 'Putar suara di sini';

  @override
  String get panelSettings => 'Setelan';
}
