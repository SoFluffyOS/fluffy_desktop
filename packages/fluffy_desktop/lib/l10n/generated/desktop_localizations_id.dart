// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class DesktopLocalizationsId extends DesktopLocalizations {
  DesktopLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appOpen => 'Buka';

  @override
  String get appOpenNewWindow => 'Buka jendela baru';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Jendela $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Maksimalkan';

  @override
  String get windowClose => 'Tutup';

  @override
  String get windowMenu => 'Menu jendela';

  @override
  String get windowSnapLeft => 'Snap ke kiri';

  @override
  String get windowSnapRight => 'Snap ke kanan';

  @override
  String windowOpening(String app) {
    return 'Membuka $app';
  }

  @override
  String get windowAccessDenied => 'Akses ditolak';

  @override
  String get windowDisconnected => 'Terputus';

  @override
  String get windowLaunchFailed => 'Tidak bisa membuka aplikasi';

  @override
  String get retry => 'Coba lagi';

  @override
  String get snapLeftHalf => 'Separuh kiri';

  @override
  String get snapRightHalf => 'Separuh kanan';

  @override
  String get snapTopLeft => 'Kiri atas';

  @override
  String get snapTopRight => 'Kanan atas';

  @override
  String get snapBottomLeft => 'Kiri bawah';

  @override
  String get snapBottomRight => 'Kanan bawah';

  @override
  String get snapLeftThird => 'Sepertiga kiri';

  @override
  String get snapMiddleThird => 'Sepertiga tengah';

  @override
  String get snapRightThird => 'Sepertiga kanan';

  @override
  String get dockShow => 'Tampilkan Dock';

  @override
  String get dockPin => 'Sematkan ke Dock';

  @override
  String get dockUnpin => 'Lepas sematan dari Dock';

  @override
  String get launcherShow => 'Tampilkan peluncur';

  @override
  String get launcherClose => 'Tutup peluncur';

  @override
  String get desktop => 'Desktop';

  @override
  String get desktopMenu => 'Menu desktop';

  @override
  String get desktopSettings => 'Pengaturan';

  @override
  String get desktopLightTheme => 'Gunakan tema terang';

  @override
  String get desktopDarkTheme => 'Gunakan tema gelap';

  @override
  String get desktopSideBySide => 'Atur berdampingan';

  @override
  String get desktopMinimizeAll => 'Minimalkan semua';

  @override
  String desktopNumber(int number) {
    return 'Desktop $number';
  }

  @override
  String get desktopIconAdd => 'Tambahkan ke desktop';

  @override
  String get desktopIconRemove => 'Hapus dari desktop';

  @override
  String get desktopIconsSmall => 'Ikon kecil';

  @override
  String get desktopIconsMedium => 'Ikon sedang';

  @override
  String get desktopIconsLarge => 'Ikon besar';

  @override
  String get desktopRefresh => 'Segarkan';

  @override
  String get desktopView => 'Tampilan';

  @override
  String get desktopArrange => 'Atur';

  @override
  String get desktops => 'Desktop';

  @override
  String desktopPosition(int number, int total) {
    return 'Desktop $number dari $total';
  }

  @override
  String get desktopNew => 'Desktop baru';

  @override
  String desktopClose(int number) {
    return 'Tutup desktop $number';
  }

  @override
  String get windowMoveToNewDesktop => 'Pindahkan ke desktop baru';

  @override
  String get windowSnap => 'Tempel';

  @override
  String get windowKeepOnTop => 'Selalu di depan';

  @override
  String get windowMoveTo => 'Pindahkan ke';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageSystem => 'Sistem';

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => 'Standar';

  @override
  String get shortcutsProfileNavigation => 'Navigasi';

  @override
  String get shortcutsShowLauncher => 'Tampilkan peluncur';

  @override
  String get shortcutsShowNotifications => 'Tampilkan notifikasi';

  @override
  String get clipboardHistory => 'Riwayat papan klip';

  @override
  String get clipboardEmpty => 'Belum ada yang disalin';

  @override
  String get clipboardRemove => 'Hapus satu teks';

  @override
  String get clipboardClear => 'Hapus riwayat';

  @override
  String get shortcutsScreenshot => 'Ambil tangkapan layar';

  @override
  String get shortcutsNextWindow => 'Jendela berikutnya';

  @override
  String get shortcutsPreviousWindow => 'Jendela sebelumnya';

  @override
  String get shortcutsCloseWindow => 'Tutup jendela';

  @override
  String get shortcutsMinimizeWindow => 'Minimalkan jendela';

  @override
  String get shortcutsToggleMaximize => 'Alihkan maksimalkan';

  @override
  String get shortcutsRestoreWindow => 'Pulihkan jendela';

  @override
  String get shortcutsSnapLeft => 'Snap ke kiri';

  @override
  String get shortcutsSnapRight => 'Snap ke kanan';

  @override
  String get shortcutsSnapTopLeft => 'Snap ke kiri atas';

  @override
  String get shortcutsSnapTopRight => 'Snap ke kanan atas';

  @override
  String get shortcutsSnapBottomLeft => 'Snap ke kiri bawah';

  @override
  String get shortcutsSnapBottomRight => 'Snap ke kanan bawah';

  @override
  String get shortcutsOpenSettings => 'Buka pengaturan';

  @override
  String get shortcutsPreviousDesktop => 'Desktop sebelumnya';

  @override
  String get shortcutsNextDesktop => 'Desktop berikutnya';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Pindahkan jendela ke desktop sebelumnya';

  @override
  String get shortcutsMoveToNextDesktop =>
      'Pindahkan jendela ke desktop berikutnya';

  @override
  String get shortcutsUnassigned => 'Belum ditetapkan';

  @override
  String get shortcutsReserved =>
      'Pintasan ini dicadangkan. Pilih kombinasi lain.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Sudah dipakai oleh $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Kecilkan ke tepi';

  @override
  String get prefsDockHide => 'Sembunyikan sampai penunjuk mencapai tepi';

  @override
  String get prefsDockOverlap => 'Biarkan jendela menutupinya';

  @override
  String get prefsDockDocked => 'Tetap menempel di tepi';

  @override
  String get prefsEdgeBottom => 'Bawah';

  @override
  String get prefsEdgeLeft => 'Kiri';

  @override
  String get prefsEdgeRight => 'Kanan';

  @override
  String get prefsDockedFit => 'Sesuaikan dengan ikon';

  @override
  String get prefsDockedFull => 'Sepanjang tepi';

  @override
  String get prefsWallpaperFill => 'Isi';

  @override
  String get prefsWallpaperFit => 'Pas';

  @override
  String get cancel => 'Batal';

  @override
  String get editorQuickNote => 'Catatan cepat';

  @override
  String get editorUndo => 'Urungkan';

  @override
  String get editorRedo => 'Ulangi';

  @override
  String get editorFind => 'Cari';

  @override
  String get editorFindNext => 'Hasil berikutnya';

  @override
  String get editorFindPrevious => 'Hasil sebelumnya';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString dari $totalString';
  }

  @override
  String get editorFindNone => 'Tidak ditemukan';

  @override
  String get editorFindClose => 'Tutup pencarian';

  @override
  String get editorFindReplace => 'Cari dan ganti';

  @override
  String get editorReplaceWith => 'Ganti dengan';

  @override
  String get editorReplace => 'Ganti';

  @override
  String get editorReplaceAll => 'Ganti semua';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString diganti',
    );
    return '$_temp0';
  }

  @override
  String get editorTextSize => 'Ukuran teks';

  @override
  String get editorSizeSmall => 'Kecil';

  @override
  String get editorSizeDefault => 'Default';

  @override
  String get editorSizeLarge => 'Besar';

  @override
  String get editorSizeExtraLarge => 'Sangat besar';

  @override
  String get editorNewNote => 'Catatan baru';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kata',
      one: '1 kata',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count karakter',
      one: '1 karakter',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'Di memori';

  @override
  String get editorInMemoryHint => 'Menutup jendela ini menghapus draf.';

  @override
  String get editorHint => 'Mulai menulis…';

  @override
  String get settingsAppearance => 'Tampilan';

  @override
  String get settingsDockWindows => 'Dock & jendela';

  @override
  String get settingsShortcuts => 'Pintasan';

  @override
  String get settingsLanguageKeywords => 'terjemahan terjemahkan';

  @override
  String get settingsModifiedKeyword => 'diubah';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeKeywords =>
      'gelap terang mode warna tampilan otomatis sistem';

  @override
  String get prefsThemeAutomatic => 'Otomatis';

  @override
  String get prefsThemeLight => 'Terang';

  @override
  String get prefsThemeDark => 'Gelap';

  @override
  String get settingsAccentColor => 'Warna aksen';

  @override
  String get settingsAccentColorKeywords => 'sorotan';

  @override
  String get settingsWallpaper => 'Wallpaper';

  @override
  String get settingsWallpaperKeywords =>
      'latar belakang gambar foto kustom isi pas';

  @override
  String get settingsTransparency => 'Transparansi';

  @override
  String get settingsTransparencyKeywords => 'buram kaca es kaca';

  @override
  String get settingsGlassWindows => 'Jendela kaca';

  @override
  String get settingsGlassWindowsKeywords =>
      'kaca cair transparan bilah judul buram';

  @override
  String get settingsIslands => 'Pulau';

  @override
  String get settingsIslandsKeywords => 'membulat panel kartu jarak tata letak';

  @override
  String get settingsCornerRadius => 'Radius sudut';

  @override
  String get settingsCornerRadiusKeywords => 'sudut membulat jendela';

  @override
  String get settingsSpacing => 'Jarak';

  @override
  String get settingsSpacingKeywords => 'jarak antar pulau padding';

  @override
  String get settingsReduceMotion => 'Kurangi gerakan';

  @override
  String get settingsReduceMotionKeywords =>
      'nonaktifkan animasi aksesibilitas';

  @override
  String get shortcutsSectionDesktop => 'Desktop';

  @override
  String get shortcutsSectionWindows => 'Jendela';

  @override
  String get shortcutsSectionSnap => 'Penempatan';

  @override
  String get shortcutsSectionDesktops => 'Desktop virtual';

  @override
  String get shortcutsShowOverview => 'Tampilkan tampilan tugas';

  @override
  String get overview => 'Tampilan tugas';

  @override
  String get overviewClose => 'Tutup tampilan tugas';

  @override
  String get overviewEmpty => 'Tidak ada jendela di desktop ini';

  @override
  String get settingsTouchMode => 'Mode sentuh';

  @override
  String get settingsTouchModeKeywords =>
      'layar sentuh jari tablet tombol besar bilah judul';

  @override
  String get settingsShowClock => 'Tampilkan jam';

  @override
  String get settingsShowClockKeywords => 'tanggal waktu';

  @override
  String get settingsDesktopBadge => 'Tampilkan nama desktop saat berpindah';

  @override
  String get settingsDesktopBadgeKeywords => 'desktop virtual indikator';

  @override
  String get settingsDesktopIcons => 'Tampilkan ikon desktop';

  @override
  String get settingsDesktopIconsKeywords => 'aplikasi pintasan';

  @override
  String get desktopWidgets => 'Widget';

  @override
  String get widgetMediaControls => 'Kontrol media';

  @override
  String get widgetClock => 'Jam';

  @override
  String get widgetCalendar => 'Kalender';

  @override
  String get widgetBattery => 'Baterai';

  @override
  String get widgetNothingPlaying => 'Tidak ada yang diputar';

  @override
  String get widgetRemove => 'Hapus widget';

  @override
  String get settingsMediaWidget => 'Tampilkan kontrol media';

  @override
  String get settingsMediaWidgetKeywords => 'musik lagu pemutar diputar';

  @override
  String get settingsDesktopIconSize => 'Ukuran ikon desktop';

  @override
  String get settingsDesktopIconSizeKeywords => 'lebih besar lebih kecil';

  @override
  String get settingsDockBehavior => 'Saat jendela menutupi Dock';

  @override
  String get settingsDockBehaviorKeywords =>
      'sembunyikan otomatis taskbar bilah tugas';

  @override
  String get settingsDockActiveOnly => 'Hanya untuk jendela aktif';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock tutupi fokus';

  @override
  String get settingsDockEdge => 'Tepi Dock';

  @override
  String get settingsDockEdgeKeywords => 'posisi';

  @override
  String get settingsDockSize => 'Ukuran Dock';

  @override
  String get settingsDockSizeKeywords => 'ikon lebih besar lebih kecil';

  @override
  String get settingsIndicator => 'Tanda aplikasi terbuka';

  @override
  String get settingsIndicatorKeywords =>
      'indikator titik bilah berjalan aktif aplikasi lebar panjang';

  @override
  String get settingsIndicatorDot => 'Titik';

  @override
  String get settingsDockedSize => 'Ukuran ikon saat menempel';

  @override
  String get settingsDockedSizeKeywords => 'strip kecil';

  @override
  String get settingsDockedStyle => 'Gaya saat menempel';

  @override
  String get settingsDockedStyleKeywords => 'strip panjang';

  @override
  String get settingsMagnify => 'Perbesar saat diarahkan';

  @override
  String get settingsMagnifyKeywords => 'dock zoom perbesar ikon';

  @override
  String get settingsSingleClick => 'Buka file dengan sekali klik';

  @override
  String get settingsSingleClickKeywords =>
      'sekali klik klik dua kali explorer folder ketuk';

  @override
  String get settingsExpandOnGo =>
      'Luaskan folder di bilah samping saat dibuka';

  @override
  String get settingsExpandOnGoKeywords =>
      'luaskan pohon bilah samping folder klik navigasi';

  @override
  String get settingsEdgeSnap => 'Snap di tepi layar';

  @override
  String get settingsEdgeSnapKeywords => 'ubin seret sudut';

  @override
  String get settingsLayout => 'Tata letak';

  @override
  String get settingsLayoutKeywords => 'simpan pulihkan posisi jendela';

  @override
  String get settingsRestoreOnStart => 'Buka tata letak tersimpan saat mulai';

  @override
  String get settingsRestoreOnStartKeywords => 'pulihkan saat mulai lanjutkan';

  @override
  String get settingsPinnedApps => 'Aplikasi yang disematkan';

  @override
  String get settingsPinnedAppsKeywords => 'sematkan lepas sematan taskbar';

  @override
  String get settingsChooseSection => 'Pilih bagian';

  @override
  String get settingsSearch => 'Cari pengaturan';

  @override
  String get settingsNoMatches => 'Tidak ada pengaturan yang cocok';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hasil',
      one: '1 hasil',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => 'Diubah · Pilih untuk mereset';

  @override
  String settingsResetToDefault(String setting) {
    return 'Reset $setting ke default';
  }

  @override
  String get settingsReset => 'Reset';

  @override
  String settingsResetPage(String page) {
    return 'Reset $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return 'Reset $page?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Kembalikan $setting ke default.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Kembalikan $count pengaturan yang Anda ubah di halaman ini ke default.',
      one: 'Kembalikan pengaturan yang Anda ubah di halaman ini ke default.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Tata letak disimpan';

  @override
  String get settingsLayoutNotSaved => 'Tidak dapat menyimpan tata letak';

  @override
  String get settingsLayoutRestored => 'Tata letak dipulihkan';

  @override
  String get settingsLayoutNotRestored => 'Tidak dapat memulihkan tata letak';

  @override
  String get settingsLayoutUnreadable =>
      'Tidak dapat membaca tata letak. Pilih Pulihkan tata letak untuk mencoba lagi.';

  @override
  String get settingsWindowLayout => 'Tata letak jendela';

  @override
  String get settingsLayoutHint =>
      'Simpan aplikasi yang terbuka dan posisi jendela. Draf tetap di memori.';

  @override
  String get settingsSaveLayout => 'Simpan tata letak';

  @override
  String get settingsRestoreLayout => 'Pulihkan tata letak';

  @override
  String get settingsPictureUnusable => 'Gambar itu tidak bisa dipakai.';

  @override
  String get settingsChooseAnother => 'Pilih yang lain';

  @override
  String get settingsRemovePicture => 'Hapus gambar';

  @override
  String get settingsPictureHint =>
      'Untuk memakai gambar, buka di File lalu pilih Jadikan wallpaper.';

  @override
  String get settingsChoosePicture => 'Pilih gambar';

  @override
  String get settingsPicture => 'Gambar';

  @override
  String get settingsPictureMore => 'Gambar…';

  @override
  String get shortcutsConflicts => 'Konflik';

  @override
  String get shortcutsConflictsKeywords =>
      'pintasan keyboard keymap konflik bentrok';

  @override
  String get shortcutsKeyboard => 'Keyboard';

  @override
  String get shortcutsKeyboardKeywords =>
      'keymap profil standar navigasi preset';

  @override
  String get shortcutsCommandKeywords => 'keyboard keymap';

  @override
  String get shortcutsCustomKeyword => 'kustom';

  @override
  String get shortcutsReset => 'Reset pintasan';

  @override
  String get shortcutsResetKeywords => 'keyboard keymap default';

  @override
  String get shortcutsProfile => 'Profil keymap';

  @override
  String get shortcutsStandardHint =>
      'Gunakan huruf dan angka. Pilih perintah mana pun untuk mengeditnya.';

  @override
  String get shortcutsNavigationHint =>
      'Gunakan tombol panah untuk snap dan Page Up atau Page Down untuk beralih.';

  @override
  String get shortcutsPromptDesktop =>
      'Tekan pintasan dengan Ctrl atau Alt, atau tombol fungsi, atau pilih salah satu di bawah.';

  @override
  String get shortcutsPromptApp =>
      'Tekan pintasan atau pilih salah satu di bawah.';

  @override
  String get shortcutsPromptMany =>
      'Tekan pintasan. Terapkan menjadikannya satu-satunya, Tambah mempertahankan yang lain.';

  @override
  String get shortcutsEditCustom => 'Edit pintasan kustom';

  @override
  String get shortcutsEdit => 'Edit pintasan';

  @override
  String get shortcutsResetTitle => 'Reset pintasan?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Hapus perubahan Anda pada profil $profile dan pada pintasan aplikasi. Profil lain tetap memakai pintasannya.';
  }

  @override
  String get shortcutsAdd => 'Tambah';

  @override
  String get shortcutsApply => 'Terapkan';

  @override
  String get shortcutsMoveHere => 'Pindahkan ke sini';

  @override
  String get shortcutsChoose => 'Pilih pintasan';

  @override
  String get shortcutsUnassign => 'Hapus penetapan';

  @override
  String get shortcutsUseDefault => 'Gunakan default';

  @override
  String shortcutsRemove(String keys) {
    return 'Hapus $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pintasan menjalankan lebih dari satu perintah',
      one: 'Satu pintasan menjalankan dua perintah',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Ubah';
}
