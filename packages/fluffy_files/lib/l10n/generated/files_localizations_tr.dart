// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class FilesLocalizationsTr extends FilesLocalizations {
  FilesLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get filesTitle => 'Dosyalar';

  @override
  String get filesNewTab => 'Yeni sekme';

  @override
  String get filesCloseTab => 'Sekmeyi kapat';

  @override
  String get filesReopenTab => 'Kapatılan sekmeyi yeniden aç';

  @override
  String get filesNextTab => 'Sonraki sekme';

  @override
  String get filesPreviousTab => 'Önceki sekme';

  @override
  String get filesOpenFolderInNewTab => 'Klasörü yeni sekmede aç';

  @override
  String get filesOpenItsFolder => 'Bulunduğu klasörü aç';

  @override
  String get filesFilterFolder => 'Bu klasörde ara';

  @override
  String get filesTypeLocation => 'Konum yaz';

  @override
  String get filesBack => 'Geri';

  @override
  String get filesForward => 'İleri';

  @override
  String get filesUpOneLevel => 'Bir üst düzey';

  @override
  String get filesOpen => 'Aç';

  @override
  String get filesOpenWith => 'Birlikte aç';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yeni sekmelerde aç',
      one: 'Yeni sekmede aç',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Önizle';

  @override
  String get filesShare => 'Paylaş…';

  @override
  String get filesSetAsWallpaper => 'Duvar kağıdı yap';

  @override
  String get filesCut => 'Kes';

  @override
  String get filesCopy => 'Kopyala';

  @override
  String get filesPaste => 'Yapıştır';

  @override
  String filesPasteNamed(String name) {
    return '“$name” öğesini yapıştır';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe yapıştır',
      one: '1 öğe yapıştır',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Klasöre yapıştır';

  @override
  String get filesRename => 'Yeniden adlandır';

  @override
  String get filesExtract => 'Ayıkla';

  @override
  String get filesCompress => 'ZIP dosyasına sıkıştır';

  @override
  String get filesArchiveName => 'Arşiv';

  @override
  String get filesMoveToTrash => 'Çöp Kutusu’na taşı';

  @override
  String get filesMoveToRecycleBin => 'Geri Dönüşüm Kutusu’na taşı';

  @override
  String get filesDeletePermanently => 'Kalıcı olarak sil';

  @override
  String get filesDelete => 'Sil';

  @override
  String get filesPinToSidebar => 'Kenar çubuğuna sabitle';

  @override
  String get filesUnpinFromSidebar => 'Kenar çubuğundan kaldır';

  @override
  String get filesCopyPath => 'Yolu kopyala';

  @override
  String get filesProperties => 'Özellikler';

  @override
  String get filesContains => 'İçerik';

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
      other: '$filesString dosya',
      one: '1 dosya',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString klasör',
      one: '1 klasör',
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
      other: '$size ($bytesString bayt)',
      one: '$size (1 bayt)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside =>
      'Bazı klasörler okunamadı, bu yüzden daha fazlası olabilir.';

  @override
  String get filesRestore => 'Geri yükle';

  @override
  String get filesEmptyTrash => 'Çöp Kutusu’nu boşalt';

  @override
  String get filesRefresh => 'Yenile';

  @override
  String get filesNewFolder => 'Yeni klasör';

  @override
  String get filesNewFolderName => 'Yeni klasör';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Yeni klasör ($number)';
  }

  @override
  String get filesUndo => 'Geri al';

  @override
  String get filesUndoNewFolder => 'Yeni klasörü geri al';

  @override
  String get filesUndoRename => 'Yeniden adlandırmayı geri al';

  @override
  String get filesUndoTrash => 'Çöp Kutusu’na taşımayı geri al';

  @override
  String get filesUndoMove => 'Taşımayı geri al';

  @override
  String get filesUndoCopy => 'Kopyalamayı geri al';

  @override
  String get filesUndoExtract => 'Ayıklamayı geri al';

  @override
  String get filesUndoCompress => 'Sıkıştırmayı geri al';

  @override
  String filesUndoFailed(String problem) {
    return 'Bu değişiklik artık geri alınamaz. $problem';
  }

  @override
  String get filesSelectAll => 'Tümünü seç';

  @override
  String get filesViewList => 'Liste';

  @override
  String get filesViewGrid => 'Izgara';

  @override
  String get filesViewDetails => 'Ayrıntılar';

  @override
  String get filesSortByName => 'Ada göre sırala';

  @override
  String get filesSortByModified => 'Değiştirilme tarihine göre sırala';

  @override
  String get filesSortBySize => 'Boyuta göre sırala';

  @override
  String get filesSortByType => 'Türe göre sırala';

  @override
  String get filesShowHidden => 'Gizli dosyaları göster';

  @override
  String get filesHideHidden => 'Gizli dosyaları gizle';

  @override
  String get filesMoreActions => 'Diğer işlemler';

  @override
  String get filesActions => 'İşlemler';

  @override
  String get filesSort => 'Sırala';

  @override
  String get filesView => 'Görünüm';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Ad';

  @override
  String get filesDateModified => 'Değiştirilme tarihi';

  @override
  String get filesSize => 'Boyut';

  @override
  String get filesType => 'Tür';

  @override
  String get filesClearSelection => 'Seçimi temizle';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seçili',
      one: '1 seçili',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Erişime izin ver';

  @override
  String get filesReconnect => 'Yeniden bağlan';

  @override
  String filesRecycleOneTitle(String name) {
    return '“$name” Geri Dönüşüm Kutusu’na taşınsın mı?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe Geri Dönüşüm Kutusu’na taşınsın mı?',
      one: '1 öğe Geri Dönüşüm Kutusu’na taşınsın mı?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Bunları Geri Dönüşüm Kutusu’ndan geri yükleyebilirsin ama Geri al ile geri alamazsın.';

  @override
  String filesDeleteOneTitle(String name) {
    return '“$name” kalıcı olarak silinsin mi?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe kalıcı olarak silinsin mi?',
      one: '1 öğe kalıcı olarak silinsin mi?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Bu işlem geri alınamaz.';

  @override
  String get filesDeleteForeverBody =>
      'Bunlar Çöp Kutusu’na gitmez ve bu işlem geri alınamaz.';

  @override
  String filesEmptyTrashTitle(String place) {
    return '$place içindeki Çöp Kutusu boşaltılsın mı?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe kalıcı olarak silinecek. Bu işlem geri alınamaz.',
      one: '1 öğe kalıcı olarak silinecek. Bu işlem geri alınamaz.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name duvar kağıdı için çok büyük.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name duvar kağıdı olarak kullanılamaz.';
  }

  @override
  String filesNotFound(String location) {
    return 'Bulunamadı: $location';
  }

  @override
  String get filesNoSources => 'Gösterilecek dosya yok';

  @override
  String get filesNoSourcesBody => 'Bu masaüstünde dosya kaynağı yok.';

  @override
  String filesToday(String time) {
    return 'Bugün $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Dün $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '“$name” artık yok.';
  }

  @override
  String get filesProblemNotFoundItem => 'Bu öğe artık yok.';

  @override
  String filesProblemExists(String name) {
    return 'Orada “$name” adlı bir öğe zaten var.';
  }

  @override
  String get filesProblemExistsItem => 'Orada bu adda bir öğe zaten var.';

  @override
  String get filesProblemDenied => 'Burada bunu yapma iznin yok.';

  @override
  String get filesProblemNoSpace => 'Yeterli alan yok.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return '$place üzerinde yeterli alan yok.';
  }

  @override
  String get filesProblemInvalidName => 'Bu ad kullanılamaz.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '“$name” ad olarak kullanılamaz. \\ / : * ? \" < > | karakterlerinden ve sonda nokta ya da boşluktan kaçın.';
  }

  @override
  String filesProblemBusy(String name) {
    return '“$name” kullanımda. Kapatıp tekrar dene.';
  }

  @override
  String get filesProblemBusyItem => 'Bu öğe kullanımda. Kapatıp tekrar dene.';

  @override
  String get filesProblemUnsupported => 'Bu konum bunu desteklemiyor.';

  @override
  String get filesProblemUnreadable =>
      'Bu dosya bozuk ya da burada açılamayan bir biçimde sıkıştırılmış.';

  @override
  String get filesProblemLocked => 'Bu ZIP dosyası parolalı.';

  @override
  String get filesProblemWrongPassword => 'Parola doğru değil.';

  @override
  String filesPasswordTitle(String name) {
    return '\"$name\" için parola';
  }

  @override
  String get filesPassword => 'Parola';

  @override
  String get filesPasswordShow => 'Parolayı göster';

  @override
  String get filesPasswordHide => 'Parolayı gizle';

  @override
  String filesProblemDisconnected(String place) {
    return '$place bağlı değil.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'Cihaz bağlı değil.';

  @override
  String get filesProblemCancelled => 'Durduruldu.';

  @override
  String get filesProblemFailed => 'Bir sorun oluştu. Tekrar dene.';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get ok => 'Tamam';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': '“$name” kopyalanamadı',
      'move': '“$name” taşınamadı',
      'trash': '“$name” Çöp Kutusu’na taşınamadı',
      'delete': '“$name” silinemedi',
      'restore': '“$name” geri yüklenemedi',
      'extract': '“$name” ayıklanamadı',
      'compress': '“$name” sıkıştırılamadı',
      'other': '“$name” için işlem tamamlanamadı',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Öğeler kopyalanamadı',
      'move': 'Öğeler taşınamadı',
      'trash': 'Öğeler Çöp Kutusu’na taşınamadı',
      'delete': 'Öğeler silinemedi',
      'restore': 'Öğeler geri yüklenemedi',
      'extract': 'Öğeler ayıklanamadı',
      'compress': 'Öğeler sıkıştırılamadı',
      'other': 'Öğeler için işlem tamamlanamadı',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe kopyalanamadı',
      one: '1 öğe kopyalanamadı',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe taşınamadı',
      one: '1 öğe taşınamadı',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe Çöp Kutusu’na taşınamadı',
      one: '1 öğe Çöp Kutusu’na taşınamadı',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe silinemedi',
      one: '1 öğe silinemedi',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe geri yüklenemedi',
      one: '1 öğe geri yüklenemedi',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe ayıklanamadı',
      one: '1 öğe ayıklanamadı',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe sıkıştırılamadı',
      one: '1 öğe sıkıştırılamadı',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe başarısız oldu',
      one: '1 öğe başarısız oldu',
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
    return 'Burada “$name” adlı bir klasör zaten var';
  }

  @override
  String filesConflictItem(String name) {
    return 'Burada “$name” adlı bir öğe zaten var';
  }

  @override
  String get filesConflictForAll => 'Tüm çakışmalar için bunu yap';

  @override
  String get filesSkip => 'Atla';

  @override
  String get filesKeepBoth => 'İkisini de tut';

  @override
  String get filesMerge => 'Birleştir';

  @override
  String get filesReplace => 'Değiştir';

  @override
  String get filesMergeHint =>
      'Birleştirme, iki klasörün öğelerini bir araya getirir. Aynı adlı dosyalar tek tek sorulur.';

  @override
  String get filesReplaceHint =>
      'Değiştirme, şu an orada olan öğeyi mümkünse Çöp Kutusu’na taşır.';

  @override
  String get filesIncoming => 'Gelen';

  @override
  String get filesIncomingNewer => 'Gelen · daha yeni';

  @override
  String get filesAlreadyHere => 'Zaten burada';

  @override
  String get filesAlreadyHereNewer => 'Zaten burada · daha yeni';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '“$name” kopyalanıyor',
      'copied': '“$name” kopyalandı',
      'moving': '“$name” taşınıyor',
      'moved': '“$name” taşındı',
      'trashing': '“$name” Çöp Kutusu’na taşınıyor',
      'trashed': '“$name” Çöp Kutusu’na taşındı',
      'deleting': '“$name” siliniyor',
      'deleted': '“$name” silindi',
      'restoring': '“$name” geri yükleniyor',
      'restored': '“$name” geri yüklendi',
      'extracting': '“$name” ayıklanıyor',
      'extracted': '“$name” ayıklandı',
      'compressing': '“$name” sıkıştırılıyor',
      'compressed': '“$name” sıkıştırıldı',
      'other': '“$name”',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '“$name” şuraya kopyalanıyor: $target',
      'copied': '“$name” şuraya kopyalandı: $target',
      'moving': '“$name” şuraya taşınıyor: $target',
      'moved': '“$name” şuraya taşındı: $target',
      'other': '“$name” → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe kopyalanıyor',
      one: '1 öğe kopyalanıyor',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe kopyalandı',
      one: '1 öğe kopyalandı',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe taşınıyor',
      one: '1 öğe taşınıyor',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe taşındı',
      one: '1 öğe taşındı',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe Çöp Kutusu’na taşınıyor',
      one: '1 öğe Çöp Kutusu’na taşınıyor',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe Çöp Kutusu’na taşındı',
      one: '1 öğe Çöp Kutusu’na taşındı',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe siliniyor',
      one: '1 öğe siliniyor',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe silindi',
      one: '1 öğe silindi',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe geri yükleniyor',
      one: '1 öğe geri yükleniyor',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe geri yüklendi',
      one: '1 öğe geri yüklendi',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe ayıklanıyor',
      one: '1 öğe ayıklanıyor',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe ayıklandı',
      one: '1 öğe ayıklandı',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe sıkıştırılıyor',
      one: '1 öğe sıkıştırılıyor',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe sıkıştırıldı',
      one: '1 öğe sıkıştırıldı',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe',
      one: '1 öğe',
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
      other: '$count öğe şuraya kopyalanıyor: $target',
      one: '1 öğe şuraya kopyalanıyor: $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe şuraya kopyalandı: $target',
      one: '1 öğe şuraya kopyalandı: $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe şuraya taşınıyor: $target',
      one: '1 öğe şuraya taşınıyor: $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe şuraya taşındı: $target',
      one: '1 öğe şuraya taşındı: $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe',
      one: '1 öğe',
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
      other: '$count öğeden $selected tanesi seçili',
      one: '1 öğeden $selected tanesi seçili',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe',
      one: '1 öğe',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gizli',
      one: '1 gizli',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'filtrelendi';

  @override
  String get filesSearching => 'Alt klasörlerde aranıyor…';

  @override
  String get filesSearchingStill => 'alt klasörlerde aranıyor…';

  @override
  String get filesFoundMore => 'yalnızca ilk sonuçlar gösteriliyor';

  @override
  String get filesReadOnly => 'Salt okunur';

  @override
  String get filesSomeFailed => 'Bazı öğeler başarısız oldu';

  @override
  String get filesOperationsDone => 'Bitti';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count işlem',
      one: '1 işlem',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Dosya işlemleri: $status';
  }

  @override
  String get filesOperations => 'Dosya işlemleri';

  @override
  String get filesOperationsHeading => 'İşlemler';

  @override
  String get filesClearFinished => 'Bitenleri temizle';

  @override
  String filesProgressItems(int done, int total) {
    return '$done/$total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done/$total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğeden sonra durduruldu',
      one: '1 öğeden sonra durduruldu',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Bitti';

  @override
  String get filesStop => 'Durdur';

  @override
  String get filesShowDetails => 'Ayrıntılar';

  @override
  String get filesKindFolder => 'Klasör';

  @override
  String get filesKindFile => 'Dosya';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': '$ext metni',
      'code': '$ext kaynak dosyası',
      'image': '$ext görüntüsü',
      'audio': '$ext sesi',
      'video': '$ext videosu',
      'archive': '$ext arşivi',
      'document': '$ext belgesi',
      'other': '$ext dosyası',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Öğe işlemleri';

  @override
  String get filesFolderActions => 'Klasör işlemleri';

  @override
  String filesNeedsPermission(String place) {
    return '$place için iznin gerekiyor';
  }

  @override
  String filesNotConnected(String place) {
    return '$place bağlı değil';
  }

  @override
  String get filesAllowAccessHint =>
      'Dosyalar’ın buradaki dosyaları gösterip değiştirebilmesi için erişime izin ver.';

  @override
  String get filesReconnectHint =>
      'Dosyalarını yeniden görmek için yeniden bağlan.';

  @override
  String get filesFix => 'Düzelt';

  @override
  String get filesTryAgain => 'Tekrar dene';

  @override
  String get filesNoPermissionFolder => 'Bu klasörü açma iznin yok';

  @override
  String get filesFolderGone => 'Bu klasör artık yok';

  @override
  String get filesFolderGoneHint =>
      'Taşınmış, yeniden adlandırılmış ya da silinmiş olabilir.';

  @override
  String get filesCantBrowse => 'Bu konuma göz atılamaz';

  @override
  String get filesCantOpenFolder => 'Bu klasör açılamadı';

  @override
  String get filesCantOpenFolderHint =>
      'Hâlâ kullanılabilir olduğunu kontrol et, sonra tekrar dene.';

  @override
  String get filesGoBack => 'Geri dön';

  @override
  String filesGoTo(String place) {
    return '$place konumuna git';
  }

  @override
  String get filesTrashEmpty => 'Çöp Kutusu boş';

  @override
  String get filesTrashEmptyHint =>
      'Çöp Kutusu’na taşıdığın öğeler, sen boşaltana kadar burada kalır.';

  @override
  String filesNoMatches(String filter) {
    return '“$filter” ile eşleşen bir şey yok';
  }

  @override
  String get filesFolderEmpty => 'Bu klasör boş';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gizli öğe gösterilmiyor.',
      one: '1 gizli öğe gösterilmiyor.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, artan sırada';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, azalan sırada';
  }

  @override
  String get filesColumnFrom => 'Konum';

  @override
  String get filesColumnDeleted => 'Silinme';

  @override
  String get filesItemCut => 'kesildi';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, $place konumundan silindi';
  }

  @override
  String get filesTrash => 'Çöp Kutusu';

  @override
  String filesFilterNamed(String folder) {
    return '$folder içinde ara';
  }

  @override
  String get filesCloseFilter => 'Aramayı kapat';

  @override
  String get filesHideSidebar => 'Kenar çubuğunu gizle';

  @override
  String get filesShowSidebar => 'Kenar çubuğunu göster';

  @override
  String get filesLocation => 'Konum';

  @override
  String get filesEditLocation => 'Konumu düzenle';

  @override
  String filesFoldersIn(String folder) {
    return '$folder içindeki klasörler';
  }

  @override
  String get filesCantList => 'Bu klasörün içeriği listelenemedi';

  @override
  String get filesNoFoldersInside => 'İçinde klasör yok';

  @override
  String get filesNoMatchingFolders => 'Eşleşen klasör yok';

  @override
  String get filesFilterFolders => 'Klasörleri filtrele';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Diğerlerini kapat';

  @override
  String get filesCloseTabsRight => 'Sağdaki sekmeleri kapat';

  @override
  String get filesCloseAllTabs => 'Tümünü kapat';

  @override
  String get filesCloseThisTab => 'Bu sekmeyi kapat';

  @override
  String get filesTab => 'Sekme';

  @override
  String get filesTabs => 'Sekmeler';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekme',
      one: '1 sekme',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, sekme $number/$total';
  }

  @override
  String get filesPlaces => 'Konumlar';

  @override
  String filesPreviewOf(String name) {
    return '$name önizlemesi';
  }

  @override
  String get filesClosePreview => 'Önizlemeyi kapat';

  @override
  String filesModifiedAt(String date) {
    return 'Değiştirilme: $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'İlk $size gösteriliyor.';
  }

  @override
  String get filesEditCopy => 'Kopyasını düzenle';

  @override
  String get filesCantPreview => 'Bu dosya önizlenemiyor';

  @override
  String get filesCantShowImage => 'Bu görüntü gösterilemiyor';

  @override
  String get filesPlaceHome => 'Ana klasör';

  @override
  String get filesPlaceDesktop => 'Masaüstü';

  @override
  String get filesPlaceDocuments => 'Belgeler';

  @override
  String get filesPlaceDownloads => 'İndirilenler';

  @override
  String get filesPlacePictures => 'Resimler';

  @override
  String get filesPlaceMusic => 'Müzik';

  @override
  String get filesPlaceVideos => 'Videolar';

  @override
  String get filesPlace => 'Konum';

  @override
  String get filesMoveUp => 'Yukarı taşı';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, daraltıldı';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, genişletildi';
  }

  @override
  String get filesClosePlaces => 'Konumları kapat';

  @override
  String get filesPinned => 'Sabitlenenler';

  @override
  String filesNeedsPermissionLong(String place) {
    return 'Dosyalar’ın $place konumunu gösterebilmesi için iznin gerekiyor.';
  }

  @override
  String get filesAllFiles => 'Tüm dosyalar';

  @override
  String get filesCantOpenRetry => 'Bu klasör açılamadı. Tekrar dene';

  @override
  String get filesCantOpenShort => 'Açılamadı';

  @override
  String get filesDriveLocal => 'Yerel disk';

  @override
  String get filesDriveUsb => 'USB sürücü';

  @override
  String get filesDriveNetwork => 'Ağ sürücüsü';

  @override
  String get filesDriveDisc => 'Disk sürücüsü';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
