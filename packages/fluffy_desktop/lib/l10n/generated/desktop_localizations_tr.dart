// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class DesktopLocalizationsTr extends DesktopLocalizations {
  DesktopLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appOpen => 'Aç';

  @override
  String get appOpenNewWindow => 'Yeni pencere aç';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Pencere $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Ekranı kapla';

  @override
  String get windowClose => 'Kapat';

  @override
  String get windowMenu => 'Pencere menüsü';

  @override
  String get windowSnapLeft => 'Sola yasla';

  @override
  String get windowSnapRight => 'Sağa yasla';

  @override
  String windowOpening(String app) {
    return '$app açılıyor';
  }

  @override
  String get windowAccessDenied => 'Erişim reddedildi';

  @override
  String get windowDisconnected => 'Bağlantı kesildi';

  @override
  String get windowLaunchFailed => 'Uygulama başlatılamadı';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get snapLeftHalf => 'Sol yarı';

  @override
  String get snapRightHalf => 'Sağ yarı';

  @override
  String get snapTopLeft => 'Sol üst';

  @override
  String get snapTopRight => 'Sağ üst';

  @override
  String get snapBottomLeft => 'Sol alt';

  @override
  String get snapBottomRight => 'Sağ alt';

  @override
  String get dockShow => 'Dock’u göster';

  @override
  String get dockPin => 'Dock’a sabitle';

  @override
  String get dockUnpin => 'Dock’tan kaldır';

  @override
  String get launcherShow => 'Başlatıcıyı göster';

  @override
  String get launcherClose => 'Başlatıcıyı kapat';

  @override
  String get desktop => 'Masaüstü';

  @override
  String get desktopMenu => 'Masaüstü menüsü';

  @override
  String get desktopSettings => 'Ayarlar';

  @override
  String get desktopLightTheme => 'Açık temayı kullan';

  @override
  String get desktopDarkTheme => 'Koyu temayı kullan';

  @override
  String get desktopSideBySide => 'Yan yana diz';

  @override
  String get desktopMinimizeAll => 'Tümünü küçült';

  @override
  String desktopNumber(int number) {
    return 'Masaüstü $number';
  }

  @override
  String get desktopIconAdd => 'Masaüstüne ekle';

  @override
  String get desktopIconRemove => 'Masaüstünden kaldır';

  @override
  String get desktopIconsSmall => 'Küçük simgeler';

  @override
  String get desktopIconsMedium => 'Orta boy simgeler';

  @override
  String get desktopIconsLarge => 'Büyük simgeler';

  @override
  String get desktopRefresh => 'Yenile';

  @override
  String get desktopView => 'Görünüm';

  @override
  String get desktopArrange => 'Düzenle';

  @override
  String get desktops => 'Masaüstleri';

  @override
  String desktopPosition(int number, int total) {
    return 'Masaüstü $number/$total';
  }

  @override
  String get desktopNew => 'Yeni masaüstü';

  @override
  String desktopClose(int number) {
    return '$number. masaüstünü kapat';
  }

  @override
  String get windowMoveToNewDesktop => 'Yeni bir masaüstüne taşı';

  @override
  String get windowSnap => 'Yasla';

  @override
  String get windowMoveTo => 'Şuraya taşı';

  @override
  String get settingsLanguage => 'Dil';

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
  String get shortcutsProfileStandard => 'Standart';

  @override
  String get shortcutsProfileNavigation => 'Gezinme';

  @override
  String get shortcutsShowLauncher => 'Başlatıcıyı göster';

  @override
  String get shortcutsShowNotifications => 'Bildirimleri göster';

  @override
  String get shortcutsNextWindow => 'Sonraki pencere';

  @override
  String get shortcutsPreviousWindow => 'Önceki pencere';

  @override
  String get shortcutsCloseWindow => 'Pencereyi kapat';

  @override
  String get shortcutsMinimizeWindow => 'Pencereyi küçült';

  @override
  String get shortcutsToggleMaximize => 'Ekranı kaplamayı aç/kapat';

  @override
  String get shortcutsRestoreWindow => 'Pencereyi önceki boyutuna getir';

  @override
  String get shortcutsSnapLeft => 'Sola yasla';

  @override
  String get shortcutsSnapRight => 'Sağa yasla';

  @override
  String get shortcutsSnapTopLeft => 'Sol üste yasla';

  @override
  String get shortcutsSnapTopRight => 'Sağ üste yasla';

  @override
  String get shortcutsSnapBottomLeft => 'Sol alta yasla';

  @override
  String get shortcutsSnapBottomRight => 'Sağ alta yasla';

  @override
  String get shortcutsOpenSettings => 'Ayarlar’ı aç';

  @override
  String get shortcutsPreviousDesktop => 'Önceki masaüstü';

  @override
  String get shortcutsNextDesktop => 'Sonraki masaüstü';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Pencereyi önceki masaüstüne taşı';

  @override
  String get shortcutsMoveToNextDesktop => 'Pencereyi sonraki masaüstüne taşı';

  @override
  String get shortcutsUnassigned => 'Atanmamış';

  @override
  String get shortcutsReserved =>
      'Bu kısayol ayrılmış. Başka bir kombinasyon seç.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Zaten kullanılıyor: $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Kenara küçült';

  @override
  String get prefsDockHide => 'İşaretçi kenara gelene kadar gizle';

  @override
  String get prefsDockOverlap => 'Pencereler üstüne gelebilsin';

  @override
  String get prefsDockDocked => 'Kenara bağlı tut';

  @override
  String get prefsEdgeBottom => 'Alt';

  @override
  String get prefsEdgeLeft => 'Sol';

  @override
  String get prefsEdgeRight => 'Sağ';

  @override
  String get prefsDockedFit => 'Simgelere sığdır';

  @override
  String get prefsDockedFull => 'Kenarın tamamı';

  @override
  String get prefsWallpaperFill => 'Doldur';

  @override
  String get prefsWallpaperFit => 'Sığdır';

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
  String get filesFilterFolder => 'Bu klasörü filtrele';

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
      other: '$count öğe başarısız oldu',
      one: '1 öğe başarısız oldu',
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
      other: '$count öğe',
      one: '1 öğe',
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
    return '$folder klasörünü filtrele';
  }

  @override
  String get filesCloseFilter => 'Filtreyi kapat';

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
  String get editorQuickNote => 'Hızlı not';

  @override
  String get editorUndo => 'Geri al';

  @override
  String get editorRedo => 'Yinele';

  @override
  String get editorTextSize => 'Metin boyutu';

  @override
  String get editorSizeSmall => 'Küçük';

  @override
  String get editorSizeDefault => 'Varsayılan';

  @override
  String get editorSizeLarge => 'Büyük';

  @override
  String get editorSizeExtraLarge => 'Çok büyük';

  @override
  String get editorNewNote => 'Yeni not';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sözcük',
      one: '1 sözcük',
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
  String get editorInMemory => 'Bellekte';

  @override
  String get editorInMemoryHint => 'Bu pencereyi kapatmak taslağı siler.';

  @override
  String get editorHint => 'Yazmaya başla…';

  @override
  String get settingsAppearance => 'Görünüm';

  @override
  String get settingsDockWindows => 'Dock ve pencereler';

  @override
  String get settingsShortcuts => 'Kısayollar';

  @override
  String get settingsLanguageKeywords => 'çeviri çevir';

  @override
  String get settingsModifiedKeyword => 'değiştirildi';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeKeywords =>
      'koyu açık mod renk görünüm otomatik sistem';

  @override
  String get prefsThemeAutomatic => 'Otomatik';

  @override
  String get prefsThemeLight => 'Açık';

  @override
  String get prefsThemeDark => 'Koyu';

  @override
  String get settingsAccentColor => 'Vurgu rengi';

  @override
  String get settingsAccentColorKeywords => 'vurgu';

  @override
  String get settingsWallpaper => 'Duvar kağıdı';

  @override
  String get settingsWallpaperKeywords =>
      'arka plan resim fotoğraf görüntü özel doldur sığdır';

  @override
  String get settingsTransparency => 'Saydamlık';

  @override
  String get settingsTransparencyKeywords => 'bulanıklık buzlu cam';

  @override
  String get settingsGlassWindows => 'Cam pencereler';

  @override
  String get settingsGlassWindowsKeywords =>
      'sıvı cam saydam başlık çubuğu bulanıklık';

  @override
  String get settingsIslands => 'Adalar';

  @override
  String get settingsIslandsKeywords =>
      'yuvarlak paneller kartlar boşluklar düzen';

  @override
  String get settingsCornerRadius => 'Köşe yarıçapı';

  @override
  String get settingsCornerRadiusKeywords => 'yuvarlak köşeler pencereler';

  @override
  String get settingsSpacing => 'Aralık';

  @override
  String get settingsSpacingKeywords => 'adalar arası boşluk dolgu';

  @override
  String get settingsReduceMotion => 'Hareketi azalt';

  @override
  String get settingsReduceMotionKeywords =>
      'animasyonları kapat erişilebilirlik';

  @override
  String get shortcutsSectionDesktop => 'Masaüstü';

  @override
  String get shortcutsSectionWindows => 'Pencereler';

  @override
  String get shortcutsSectionSnap => 'Yaslama';

  @override
  String get shortcutsSectionDesktops => 'Sanal masaüstleri';

  @override
  String get shortcutsShowOverview => 'Görev görünümünü göster';

  @override
  String get overview => 'Görev görünümü';

  @override
  String get overviewClose => 'Görev görünümünü kapat';

  @override
  String get overviewEmpty => 'Bu masaüstünde pencere yok';

  @override
  String get settingsTouchMode => 'Dokunmatik mod';

  @override
  String get settingsTouchModeKeywords =>
      'dokunmatik ekran parmak tablet büyük düğmeler başlık çubuğu';

  @override
  String get settingsShowClock => 'Saati göster';

  @override
  String get settingsShowClockKeywords => 'tarih saat';

  @override
  String get settingsDesktopBadge => 'Geçerken masaüstünün adını göster';

  @override
  String get settingsDesktopBadgeKeywords => 'sanal masaüstleri gösterge';

  @override
  String get settingsDesktopIcons => 'Masaüstü simgelerini göster';

  @override
  String get settingsDesktopIconsKeywords => 'uygulamalar kısayollar';

  @override
  String get desktopWidgets => 'Widget\'lar';

  @override
  String get widgetMediaControls => 'Medya denetimleri';

  @override
  String get widgetClock => 'Saat';

  @override
  String get widgetCalendar => 'Takvim';

  @override
  String get widgetBattery => 'Pil';

  @override
  String get widgetNothingPlaying => 'Çalan bir şey yok';

  @override
  String get widgetRemove => 'Widget\'ı kaldır';

  @override
  String get settingsMediaWidget => 'Medya denetimlerini göster';

  @override
  String get settingsMediaWidgetKeywords => 'müzik şarkı oynatıcı çalan';

  @override
  String get settingsDesktopIconSize => 'Masaüstü simge boyutu';

  @override
  String get settingsDesktopIconSizeKeywords => 'büyüt küçült';

  @override
  String get settingsDockBehavior => 'Pencereler Dock’u kapattığında';

  @override
  String get settingsDockBehaviorKeywords => 'otomatik gizle görev çubuğu';

  @override
  String get settingsDockActiveOnly => 'Yalnızca etkin pencere için';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock kapatma odak';

  @override
  String get settingsDockEdge => 'Dock kenarı';

  @override
  String get settingsDockEdgeKeywords => 'konum';

  @override
  String get settingsDockSize => 'Dock boyutu';

  @override
  String get settingsDockSizeKeywords => 'simgeler daha büyük daha küçük';

  @override
  String get settingsIndicator => 'Açık uygulama işareti';

  @override
  String get settingsIndicatorKeywords =>
      'gösterge nokta çubuk çalışan etkin uygulama genişlik uzunluk';

  @override
  String get settingsIndicatorDot => 'Nokta';

  @override
  String get settingsDockedSize => 'Bağlıyken simge boyutu';

  @override
  String get settingsDockedSizeKeywords => 'şerit küçük';

  @override
  String get settingsDockedStyle => 'Bağlıyken stil';

  @override
  String get settingsDockedStyleKeywords => 'şerit uzunluk';

  @override
  String get settingsMagnify => 'Üzerine gelince büyüt';

  @override
  String get settingsMagnifyKeywords => 'dock yakınlaştır büyüt simgeler';

  @override
  String get settingsSingleClick => 'Dosyaları tek tıklamayla aç';

  @override
  String get settingsSingleClickKeywords =>
      'tek tıklama çift tıklama gezgin klasörler dokun';

  @override
  String get settingsExpandOnGo => 'Gittiğin klasörleri kenar çubuğunda aç';

  @override
  String get settingsExpandOnGoKeywords =>
      'genişlet ağaç kenar çubuğu klasörler tıkla gezin';

  @override
  String get settingsEdgeSnap => 'Ekran kenarlarına yasla';

  @override
  String get settingsEdgeSnapKeywords => 'döşe sürükle köşeler';

  @override
  String get settingsLayout => 'Düzen';

  @override
  String get settingsLayoutKeywords => 'kaydet geri yükle pencere konumları';

  @override
  String get settingsRestoreOnStart => 'Başlangıçta kayıtlı düzeni aç';

  @override
  String get settingsRestoreOnStartKeywords =>
      'başlangıçta geri yükle devam et';

  @override
  String get settingsPinnedApps => 'Sabitlenmiş uygulamalar';

  @override
  String get settingsPinnedAppsKeywords => 'sabitle kaldır görev çubuğu';

  @override
  String get settingsChooseSection => 'Bölüm seç';

  @override
  String get settingsSearch => 'Ayarlarda ara';

  @override
  String get settingsNoMatches => 'Eşleşen ayar yok';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonuç',
      one: '1 sonuç',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => 'Değiştirildi · Sıfırlamak için seç';

  @override
  String settingsResetToDefault(String setting) {
    return '$setting ayarını varsayılana sıfırla';
  }

  @override
  String get settingsReset => 'Sıfırla';

  @override
  String settingsResetPage(String page) {
    return '$page sayfasını sıfırla';
  }

  @override
  String settingsResetPageTitle(String page) {
    return '$page sıfırlansın mı?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return '$setting için varsayılan geri yüklenir.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu sayfada değiştirdiğin $count ayar varsayılana döner.',
      one: 'Bu sayfada değiştirdiğin ayar varsayılana döner.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Düzen kaydedildi';

  @override
  String get settingsLayoutNotSaved => 'Düzen kaydedilemedi';

  @override
  String get settingsLayoutRestored => 'Düzen geri yüklendi';

  @override
  String get settingsLayoutNotRestored => 'Düzen geri yüklenemedi';

  @override
  String get settingsLayoutUnreadable =>
      'Düzen okunamadı. Tekrar denemek için Düzeni geri yükle’yi seç.';

  @override
  String get settingsWindowLayout => 'Pencere düzeni';

  @override
  String get settingsLayoutHint =>
      'Açık uygulamaları ve pencere konumlarını kaydet. Taslaklar bellekte kalır.';

  @override
  String get settingsSaveLayout => 'Düzeni kaydet';

  @override
  String get settingsRestoreLayout => 'Düzeni geri yükle';

  @override
  String get settingsPictureUnusable => 'Bu resim kullanılamaz.';

  @override
  String get settingsChooseAnother => 'Başka birini seç';

  @override
  String get settingsRemovePicture => 'Resmi kaldır';

  @override
  String get settingsPictureHint =>
      'Bir resmi kullanmak için Dosyalar’da aç ve Duvar kağıdı yap’ı seç.';

  @override
  String get settingsChoosePicture => 'Resim seç';

  @override
  String get settingsPicture => 'Resim';

  @override
  String get settingsPictureMore => 'Resim…';

  @override
  String get shortcutsConflicts => 'Çakışmalar';

  @override
  String get shortcutsConflictsKeywords =>
      'kısayollar klavye tuş eşlemesi çakışma çakışmalar';

  @override
  String get shortcutsKeyboard => 'Klavye';

  @override
  String get shortcutsKeyboardKeywords =>
      'tuş eşlemesi profil standart gezinme hazır ayar';

  @override
  String get shortcutsCommandKeywords => 'klavye tuş eşlemesi';

  @override
  String get shortcutsCustomKeyword => 'özel';

  @override
  String get shortcutsReset => 'Kısayolları sıfırla';

  @override
  String get shortcutsResetKeywords => 'klavye tuş eşlemesi varsayılanlar';

  @override
  String get shortcutsProfile => 'Tuş eşlemesi profili';

  @override
  String get shortcutsStandardHint =>
      'Harfleri ve rakamları kullan. Düzenlemek için bir komut seç.';

  @override
  String get shortcutsNavigationHint =>
      'Yaslamak için ok tuşlarını, geçiş için Page Up veya Page Down tuşunu kullan.';

  @override
  String get shortcutsPromptDesktop =>
      'Ctrl veya Alt içeren bir kısayola ya da bir işlev tuşuna bas veya aşağıdan birini seç.';

  @override
  String get shortcutsPromptApp => 'Bir kısayola bas veya aşağıdan birini seç.';

  @override
  String get shortcutsPromptMany =>
      'Bir kısayola bas. Uygula onu tek kısayol yapar, Ekle diğerlerini de tutar.';

  @override
  String get shortcutsEditCustom => 'Özel kısayolu düzenle';

  @override
  String get shortcutsEdit => 'Kısayolu düzenle';

  @override
  String get shortcutsResetTitle => 'Kısayollar sıfırlansın mı?';

  @override
  String shortcutsResetBody(String profile) {
    return '$profile profilinde ve uygulama kısayollarında yaptığın değişiklikler kaldırılır. Diğer profiller kısayollarını korur.';
  }

  @override
  String get shortcutsAdd => 'Ekle';

  @override
  String get shortcutsApply => 'Uygula';

  @override
  String get shortcutsMoveHere => 'Buraya taşı';

  @override
  String get shortcutsChoose => 'Kısayol seç';

  @override
  String get shortcutsUnassign => 'Atamayı kaldır';

  @override
  String get shortcutsUseDefault => 'Varsayılanı kullan';

  @override
  String shortcutsRemove(String keys) {
    return '$keys kısayolunu kaldır';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kısayol birden fazla komutu çalıştırıyor',
      one: 'Bir kısayol iki komutu çalıştırıyor',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Değiştir';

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
