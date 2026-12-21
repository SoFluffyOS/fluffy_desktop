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
  String get windowMoveTo => 'Pindahkan ke';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageSystem => 'Sistem';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesTitle => 'File';

  @override
  String get filesNewTab => 'Tab baru';

  @override
  String get filesCloseTab => 'Tutup tab';

  @override
  String get filesReopenTab => 'Buka lagi tab yang ditutup';

  @override
  String get filesNextTab => 'Tab berikutnya';

  @override
  String get filesPreviousTab => 'Tab sebelumnya';

  @override
  String get filesOpenFolderInNewTab => 'Buka folder di tab baru';

  @override
  String get filesFilterFolder => 'Filter folder ini';

  @override
  String get filesTypeLocation => 'Ketik lokasi';

  @override
  String get filesBack => 'Kembali';

  @override
  String get filesForward => 'Maju';

  @override
  String get filesUpOneLevel => 'Naik satu tingkat';

  @override
  String get filesOpen => 'Buka';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buka di tab baru',
      one: 'Buka di tab baru',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Pratinjau';

  @override
  String get filesSetAsWallpaper => 'Jadikan wallpaper';

  @override
  String get filesCut => 'Potong';

  @override
  String get filesCopy => 'Salin';

  @override
  String get filesPaste => 'Tempel';

  @override
  String filesPasteNamed(String name) {
    return 'Tempel “$name”';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tempel $count item',
      one: 'Tempel 1 item',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Tempel ke folder';

  @override
  String get filesRename => 'Ganti nama';

  @override
  String get filesMoveToTrash => 'Pindahkan ke Sampah';

  @override
  String get filesMoveToRecycleBin => 'Pindahkan ke Recycle Bin';

  @override
  String get filesDeletePermanently => 'Hapus permanen';

  @override
  String get filesDelete => 'Hapus';

  @override
  String get filesPinToSidebar => 'Sematkan ke bilah samping';

  @override
  String get filesUnpinFromSidebar => 'Lepas sematan dari bilah samping';

  @override
  String get filesCopyPath => 'Salin jalur';

  @override
  String get filesRestore => 'Pulihkan';

  @override
  String get filesEmptyTrash => 'Kosongkan Sampah';

  @override
  String get filesRefresh => 'Muat ulang';

  @override
  String get filesNewFolder => 'Folder baru';

  @override
  String get filesNewFolderName => 'Folder baru';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Folder baru ($number)';
  }

  @override
  String get filesUndo => 'Urungkan';

  @override
  String get filesUndoNewFolder => 'Urungkan folder baru';

  @override
  String get filesUndoRename => 'Urungkan ganti nama';

  @override
  String get filesUndoTrash => 'Urungkan pindah ke Sampah';

  @override
  String get filesUndoMove => 'Urungkan pindah';

  @override
  String get filesUndoCopy => 'Urungkan salin';

  @override
  String filesUndoFailed(String problem) {
    return 'Perubahan itu tidak bisa diurungkan lagi. $problem';
  }

  @override
  String get filesSelectAll => 'Pilih semua';

  @override
  String get filesViewList => 'Daftar';

  @override
  String get filesViewGrid => 'Kisi';

  @override
  String get filesViewDetails => 'Detail';

  @override
  String get filesSortByName => 'Urutkan menurut nama';

  @override
  String get filesSortByModified => 'Urutkan menurut tanggal diubah';

  @override
  String get filesSortBySize => 'Urutkan menurut ukuran';

  @override
  String get filesSortByType => 'Urutkan menurut jenis';

  @override
  String get filesShowHidden => 'Tampilkan file tersembunyi';

  @override
  String get filesHideHidden => 'Sembunyikan file tersembunyi';

  @override
  String get filesMoreActions => 'Tindakan lainnya';

  @override
  String get filesActions => 'Tindakan';

  @override
  String get filesSort => 'Urutkan';

  @override
  String get filesView => 'Tampilan';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Nama';

  @override
  String get filesDateModified => 'Tanggal diubah';

  @override
  String get filesSize => 'Ukuran';

  @override
  String get filesType => 'Jenis';

  @override
  String get filesClearSelection => 'Hapus pilihan';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dipilih',
      one: '1 dipilih',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Izinkan akses';

  @override
  String get filesReconnect => 'Hubungkan lagi';

  @override
  String filesRecycleOneTitle(String name) {
    return 'Pindahkan “$name” ke Recycle Bin?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pindahkan $count item ke Recycle Bin?',
      one: 'Pindahkan 1 item ke Recycle Bin?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Anda bisa memulihkannya dari Recycle Bin, tetapi tidak dengan Urungkan.';

  @override
  String filesDeleteOneTitle(String name) {
    return 'Hapus “$name” secara permanen?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hapus $count item secara permanen?',
      one: 'Hapus 1 item secara permanen?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Tindakan ini tidak bisa diurungkan.';

  @override
  String get filesDeleteForeverBody =>
      'Item tidak akan masuk ke Sampah, dan tindakan ini tidak bisa diurungkan.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Kosongkan Sampah di $place?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count item akan dihapus permanen. Tindakan ini tidak bisa diurungkan.',
      one: '1 item akan dihapus permanen. Tindakan ini tidak bisa diurungkan.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name terlalu besar untuk wallpaper.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name tidak bisa dipakai sebagai wallpaper.';
  }

  @override
  String filesNotFound(String location) {
    return 'Tidak dapat menemukan $location';
  }

  @override
  String get filesNoSources => 'Tidak ada file untuk ditampilkan';

  @override
  String get filesNoSourcesBody => 'Desktop ini tidak punya sumber file.';

  @override
  String filesToday(String time) {
    return 'Hari ini $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Kemarin $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '“$name” sudah tidak ada.';
  }

  @override
  String get filesProblemNotFoundItem => 'Item ini sudah tidak ada.';

  @override
  String filesProblemExists(String name) {
    return 'Item bernama “$name” sudah ada di sana.';
  }

  @override
  String get filesProblemExistsItem =>
      'Item dengan nama yang sama sudah ada di sana.';

  @override
  String get filesProblemDenied =>
      'Anda tidak punya izin untuk melakukannya di sini.';

  @override
  String get filesProblemNoSpace => 'Ruang penyimpanan tidak cukup.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'Ruang penyimpanan di $place tidak cukup.';
  }

  @override
  String get filesProblemInvalidName => 'Nama itu tidak bisa dipakai.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '“$name” tidak bisa dipakai sebagai nama. Hindari \\ / : * ? \" < > | serta titik atau spasi di akhir.';
  }

  @override
  String filesProblemBusy(String name) {
    return '“$name” sedang dipakai. Tutup, lalu coba lagi.';
  }

  @override
  String get filesProblemBusyItem =>
      'Item ini sedang dipakai. Tutup, lalu coba lagi.';

  @override
  String get filesProblemUnsupported =>
      'Lokasi ini tidak mendukung tindakan itu.';

  @override
  String filesProblemDisconnected(String place) {
    return '$place tidak terhubung.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'Perangkat tidak terhubung.';

  @override
  String get filesProblemCancelled => 'Dihentikan.';

  @override
  String get filesProblemFailed => 'Terjadi masalah. Coba lagi.';

  @override
  String get cancel => 'Batal';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Tidak bisa menyalin “$name”',
      'move': 'Tidak bisa memindahkan “$name”',
      'trash': 'Tidak bisa memindahkan “$name” ke Sampah',
      'delete': 'Tidak bisa menghapus “$name”',
      'restore': 'Tidak bisa memulihkan “$name”',
      'other': 'Tidak bisa menyelesaikan “$name”',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Tidak bisa menyalin item',
      'move': 'Tidak bisa memindahkan item',
      'trash': 'Tidak bisa memindahkan item ke Sampah',
      'delete': 'Tidak bisa menghapus item',
      'restore': 'Tidak bisa memulihkan item',
      'other': 'Tidak bisa menyelesaikan item',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak bisa disalin',
      one: '1 item tidak bisa disalin',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak bisa dipindahkan',
      one: '1 item tidak bisa dipindahkan',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak bisa dipindahkan ke Sampah',
      one: '1 item tidak bisa dipindahkan ke Sampah',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak bisa dihapus',
      one: '1 item tidak bisa dihapus',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak bisa dipulihkan',
      one: '1 item tidak bisa dipulihkan',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item gagal',
      one: '1 item gagal',
    );
    String _temp6 = intl.Intl.selectLogic(kind, {
      'copy': '$_temp0',
      'move': '$_temp1',
      'trash': '$_temp2',
      'delete': '$_temp3',
      'restore': '$_temp4',
      'other': '$_temp5',
    });
    return '$_temp6';
  }

  @override
  String filesConflictFolder(String name) {
    return 'Folder bernama “$name” sudah ada di sini';
  }

  @override
  String filesConflictItem(String name) {
    return 'Item bernama “$name” sudah ada di sini';
  }

  @override
  String get filesConflictForAll => 'Lakukan ini untuk semua konflik';

  @override
  String get filesSkip => 'Lewati';

  @override
  String get filesKeepBoth => 'Simpan keduanya';

  @override
  String get filesMerge => 'Gabungkan';

  @override
  String get filesReplace => 'Ganti';

  @override
  String get filesMergeHint =>
      'Menggabungkan menyatukan item dari kedua folder. File dengan nama yang sama ditanyakan satu per satu.';

  @override
  String get filesReplaceHint =>
      'Mengganti memindahkan item yang ada sekarang ke Sampah jika bisa.';

  @override
  String get filesIncoming => 'Yang masuk';

  @override
  String get filesIncomingNewer => 'Yang masuk · lebih baru';

  @override
  String get filesAlreadyHere => 'Sudah ada di sini';

  @override
  String get filesAlreadyHereNewer => 'Sudah ada di sini · lebih baru';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Menyalin “$name”',
      'copied': '“$name” disalin',
      'moving': 'Memindahkan “$name”',
      'moved': '“$name” dipindahkan',
      'trashing': 'Memindahkan “$name” ke Sampah',
      'trashed': '“$name” dipindahkan ke Sampah',
      'deleting': 'Menghapus “$name”',
      'deleted': '“$name” dihapus',
      'restoring': 'Memulihkan “$name”',
      'restored': '“$name” dipulihkan',
      'other': '“$name”',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Menyalin “$name” ke $target',
      'copied': '“$name” disalin ke $target',
      'moving': 'Memindahkan “$name” ke $target',
      'moved': '“$name” dipindahkan ke $target',
      'other': '“$name” → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menyalin $count item',
      one: 'Menyalin 1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item disalin',
      one: '1 item disalin',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memindahkan $count item',
      one: 'Memindahkan 1 item',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipindahkan',
      one: '1 item dipindahkan',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memindahkan $count item ke Sampah',
      one: 'Memindahkan 1 item ke Sampah',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipindahkan ke Sampah',
      one: '1 item dipindahkan ke Sampah',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menghapus $count item',
      one: 'Menghapus 1 item',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dihapus',
      one: '1 item dihapus',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memulihkan $count item',
      one: 'Memulihkan 1 item',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipulihkan',
      one: '1 item dipulihkan',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    String _temp11 = intl.Intl.selectLogic(step, {
      'copying': '$_temp0',
      'copied': '$_temp1',
      'moving': '$_temp2',
      'moved': '$_temp3',
      'trashing': '$_temp4',
      'trashed': '$_temp5',
      'deleting': '$_temp6',
      'deleted': '$_temp7',
      'restoring': '$_temp8',
      'restored': '$_temp9',
      'other': '$_temp10',
    });
    return '$_temp11';
  }

  @override
  String filesOperationManyTo(String step, int count, String target) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menyalin $count item ke $target',
      one: 'Menyalin 1 item ke $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item disalin ke $target',
      one: '1 item disalin ke $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memindahkan $count item ke $target',
      one: 'Memindahkan 1 item ke $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipindahkan ke $target',
      one: '1 item dipindahkan ke $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    String _temp5 = intl.Intl.selectLogic(step, {
      'copying': '$_temp0',
      'copied': '$_temp1',
      'moving': '$_temp2',
      'moved': '$_temp3',
      'other': '$_temp4',
    });
    return '$_temp5';
  }

  @override
  String filesSelectedOf(int count, int selected) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$selected dari $count item dipilih',
      one: '$selected dari 1 item dipilih',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tersembunyi',
      one: '1 tersembunyi',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'difilter';

  @override
  String get filesReadOnly => 'Hanya baca';

  @override
  String get filesSomeFailed => 'Beberapa item gagal';

  @override
  String get filesOperationsDone => 'Selesai';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operasi',
      one: '1 operasi',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Operasi file: $status';
  }

  @override
  String get filesOperations => 'Operasi file';

  @override
  String get filesOperationsHeading => 'Operasi';

  @override
  String get filesClearFinished => 'Hapus yang selesai';

  @override
  String filesProgressItems(int done, int total) {
    return '$done dari $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done dari $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Berhenti setelah $count item',
      one: 'Berhenti setelah 1 item',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Selesai';

  @override
  String get filesStop => 'Hentikan';

  @override
  String get filesShowDetails => 'Detail';

  @override
  String get filesKindFolder => 'Folder';

  @override
  String get filesKindFile => 'File';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'Teks $ext',
      'code': 'File sumber $ext',
      'image': 'Gambar $ext',
      'audio': 'Audio $ext',
      'video': 'Video $ext',
      'archive': 'Arsip $ext',
      'document': 'Dokumen $ext',
      'other': 'File $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Tindakan item';

  @override
  String get filesFolderActions => 'Tindakan folder';

  @override
  String filesNeedsPermission(String place) {
    return '$place memerlukan izin Anda';
  }

  @override
  String filesNotConnected(String place) {
    return '$place tidak terhubung';
  }

  @override
  String get filesAllowAccessHint =>
      'Izinkan akses agar File bisa menampilkan dan mengubah file di sini.';

  @override
  String get filesReconnectHint =>
      'Hubungkan lagi untuk melihat file-nya lagi.';

  @override
  String get filesFix => 'Perbaiki';

  @override
  String get filesTryAgain => 'Coba lagi';

  @override
  String get filesNoPermissionFolder =>
      'Anda tidak punya izin untuk membuka folder ini';

  @override
  String get filesFolderGone => 'Folder ini sudah tidak ada';

  @override
  String get filesFolderGoneHint =>
      'Mungkin sudah dipindahkan, diganti namanya, atau dihapus.';

  @override
  String get filesCantBrowse => 'Lokasi ini tidak bisa dijelajahi';

  @override
  String get filesCantOpenFolder => 'Tidak dapat membuka folder ini';

  @override
  String get filesCantOpenFolderHint =>
      'Pastikan folder masih tersedia, lalu coba lagi.';

  @override
  String get filesGoBack => 'Kembali';

  @override
  String filesGoTo(String place) {
    return 'Buka $place';
  }

  @override
  String get filesTrashEmpty => 'Sampah kosong';

  @override
  String get filesTrashEmptyHint =>
      'Item yang Anda pindahkan ke Sampah tetap di sini sampai Anda mengosongkannya.';

  @override
  String filesNoMatches(String filter) {
    return 'Tidak ada yang cocok dengan “$filter”';
  }

  @override
  String get filesFolderEmpty => 'Folder ini kosong';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tersembunyi tidak ditampilkan.',
      one: '1 item tersembunyi tidak ditampilkan.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, urut naik';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, urut turun';
  }

  @override
  String get filesColumnFrom => 'Dari';

  @override
  String get filesColumnDeleted => 'Dihapus';

  @override
  String get filesItemCut => 'dipotong';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, dihapus dari $place';
  }

  @override
  String get filesTrash => 'Sampah';

  @override
  String filesFilterNamed(String folder) {
    return 'Filter $folder';
  }

  @override
  String get filesCloseFilter => 'Tutup filter';

  @override
  String get filesHideSidebar => 'Sembunyikan bilah samping';

  @override
  String get filesShowSidebar => 'Tampilkan bilah samping';

  @override
  String get filesLocation => 'Lokasi';

  @override
  String get filesEditLocation => 'Edit lokasi';

  @override
  String filesFoldersIn(String folder) {
    return 'Folder di $folder';
  }

  @override
  String get filesCantList => 'Tidak dapat menampilkan isi folder ini';

  @override
  String get filesNoFoldersInside => 'Tidak ada folder di dalamnya';

  @override
  String get filesNoMatchingFolders => 'Tidak ada folder yang cocok';

  @override
  String get filesFilterFolders => 'Filter folder';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Tutup yang lain';

  @override
  String get filesCloseTabsRight => 'Tutup tab di sebelah kanan';

  @override
  String get filesCloseAllTabs => 'Tutup semua';

  @override
  String get filesCloseThisTab => 'Tutup tab ini';

  @override
  String get filesTab => 'Tab';

  @override
  String get filesTabs => 'Tab';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tab',
      one: '1 tab',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, tab $number dari $total';
  }

  @override
  String get filesPlaces => 'Lokasi';

  @override
  String filesPreviewOf(String name) {
    return 'Pratinjau $name';
  }

  @override
  String get filesClosePreview => 'Tutup pratinjau';

  @override
  String filesModifiedAt(String date) {
    return 'Diubah $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Menampilkan $size pertama.';
  }

  @override
  String get filesEditCopy => 'Edit salinan';

  @override
  String get filesCantPreview => 'Tidak bisa menampilkan pratinjau file ini';

  @override
  String get filesCantShowImage => 'Gambar ini tidak bisa ditampilkan';

  @override
  String get filesPlaceHome => 'Beranda';

  @override
  String get filesPlaceDesktop => 'Desktop';

  @override
  String get filesPlaceDocuments => 'Dokumen';

  @override
  String get filesPlaceDownloads => 'Unduhan';

  @override
  String get filesPlacePictures => 'Gambar';

  @override
  String get filesPlaceMusic => 'Musik';

  @override
  String get filesPlaceVideos => 'Video';

  @override
  String get filesPlace => 'Lokasi';

  @override
  String get filesMoveUp => 'Pindahkan ke atas';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, diciutkan';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, diluaskan';
  }

  @override
  String get filesClosePlaces => 'Tutup daftar lokasi';

  @override
  String get filesPinned => 'Disematkan';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place memerlukan izin Anda sebelum File bisa menampilkannya.';
  }

  @override
  String get filesAllFiles => 'Semua file';

  @override
  String get filesCantOpenRetry => 'Tidak dapat membuka folder ini. Coba lagi';

  @override
  String get filesCantOpenShort => 'Tidak dapat dibuka';

  @override
  String get editorQuickNote => 'Catatan cepat';

  @override
  String get editorUndo => 'Urungkan';

  @override
  String get editorRedo => 'Ulangi';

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

  @override
  String get filesDriveLocal => 'Disk lokal';

  @override
  String get filesDriveUsb => 'Drive USB';

  @override
  String get filesDriveNetwork => 'Drive jaringan';

  @override
  String get filesDriveDisc => 'Drive disk';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
