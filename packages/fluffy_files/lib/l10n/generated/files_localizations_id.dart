// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class FilesLocalizationsId extends FilesLocalizations {
  FilesLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesOpenItsFolder => 'Buka foldernya';

  @override
  String get filesFilterFolder => 'Cari di folder ini';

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
  String get filesOpenWith => 'Buka dengan';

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
  String get filesShare => 'Bagikan…';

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
  String get filesExtract => 'Ekstrak';

  @override
  String get filesCompress => 'Kompres ke file ZIP';

  @override
  String get filesArchiveName => 'Arsip';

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
  String get filesProperties => 'Properti';

  @override
  String get filesContains => 'Berisi';

  @override
  String filesInside(int files, int folders) {
    final intl.NumberFormat filesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String filesString = filesNumberFormat.format(files);
    final intl.NumberFormat foldersNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String foldersString = foldersNumberFormat.format(folders);

    String _temp0 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$filesString file',
      one: '1 file',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString folder',
      one: '1 folder',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String filesSizeInFull(String size, int bytes) {
    final intl.NumberFormat bytesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String bytesString = bytesNumberFormat.format(bytes);

    String _temp0 = intl.Intl.pluralLogic(
      bytes,
      locale: localeName,
      other: '$size ($bytesString byte)',
      one: '$size (1 byte)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside =>
      'Beberapa folder tidak bisa dibaca, jadi mungkin masih ada lagi.';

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
  String get filesUndoExtract => 'Urungkan ekstrak';

  @override
  String get filesUndoCompress => 'Urungkan kompres';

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
  String get filesProblemUnreadable =>
      'File ini rusak, atau dikompres dengan cara yang tidak bisa dibuka di sini.';

  @override
  String get filesProblemLocked => 'File ZIP ini memakai kata sandi.';

  @override
  String get filesProblemWrongPassword => 'Kata sandi itu salah.';

  @override
  String filesPasswordTitle(String name) {
    return 'Kata sandi untuk \"$name\"';
  }

  @override
  String get filesPassword => 'Kata sandi';

  @override
  String get filesPasswordShow => 'Tampilkan kata sandi';

  @override
  String get filesPasswordHide => 'Sembunyikan kata sandi';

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
      'extract': 'Tidak bisa mengekstrak “$name”',
      'compress': 'Tidak bisa mengompres “$name”',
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
      'extract': 'Tidak bisa mengekstrak item',
      'compress': 'Tidak bisa mengompres item',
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
      other: '$count item tidak bisa diekstrak',
      one: '1 item tidak bisa diekstrak',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak bisa dikompres',
      one: '1 item tidak bisa dikompres',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item gagal',
      one: '1 item gagal',
    );
    String _temp8 = intl.Intl.selectLogic(kind, {
      'copy': '$_temp0',
      'move': '$_temp1',
      'trash': '$_temp2',
      'delete': '$_temp3',
      'restore': '$_temp4',
      'extract': '$_temp5',
      'compress': '$_temp6',
      'other': '$_temp7',
    });
    return '$_temp8';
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
      'extracting': 'Mengekstrak “$name”',
      'extracted': '“$name” diekstrak',
      'compressing': 'Mengompres “$name”',
      'compressed': '“$name” dikompres',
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
      other: 'Mengekstrak $count item',
      one: 'Mengekstrak 1 item',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item diekstrak',
      one: '1 item diekstrak',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mengompres $count item',
      one: 'Mengompres 1 item',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dikompres',
      one: '1 item dikompres',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    String _temp15 = intl.Intl.selectLogic(step, {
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
      'extracting': '$_temp10',
      'extracted': '$_temp11',
      'compressing': '$_temp12',
      'compressed': '$_temp13',
      'other': '$_temp14',
    });
    return '$_temp15';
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
  String get filesSearching => 'Mencari di subfolder…';

  @override
  String get filesSearchingStill => 'mencari di subfolder…';

  @override
  String get filesFoundMore => 'hanya hasil pertama yang ditampilkan';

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
    return 'Cari di $folder';
  }

  @override
  String get filesCloseFilter => 'Tutup pencarian';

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
