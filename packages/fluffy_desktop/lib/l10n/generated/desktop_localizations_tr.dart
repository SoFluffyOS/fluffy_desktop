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
  String get snapLeftThird => 'Sol üçte bir';

  @override
  String get snapMiddleThird => 'Orta üçte bir';

  @override
  String get snapRightThird => 'Sağ üçte bir';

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
  String get windowKeepOnTop => 'Hep üstte tut';

  @override
  String get windowMoveTo => 'Şuraya taşı';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageSystem => 'Sistem';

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
  String get clipboardHistory => 'Pano geçmişi';

  @override
  String get clipboardEmpty => 'Henüz bir şey kopyalanmadı';

  @override
  String get clipboardRemove => 'Bir metni kaldır';

  @override
  String get clipboardClear => 'Geçmişi temizle';

  @override
  String get shortcutsScreenshot => 'Ekran görüntüsü al';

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
  String get cancel => 'Vazgeç';

  @override
  String get editorQuickNote => 'Hızlı not';

  @override
  String get editorUndo => 'Geri al';

  @override
  String get editorRedo => 'Yinele';

  @override
  String get editorFind => 'Bul';

  @override
  String get editorFindNext => 'Sonraki eşleşme';

  @override
  String get editorFindPrevious => 'Önceki eşleşme';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString/$totalString';
  }

  @override
  String get editorFindNone => 'Eşleşme yok';

  @override
  String get editorFindClose => 'Aramayı kapat';

  @override
  String get editorFindReplace => 'Bul ve değiştir';

  @override
  String get editorReplaceWith => 'Şununla değiştir';

  @override
  String get editorReplace => 'Değiştir';

  @override
  String get editorReplaceAll => 'Tümünü değiştir';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString değiştirildi',
    );
    return '$_temp0';
  }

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
}
