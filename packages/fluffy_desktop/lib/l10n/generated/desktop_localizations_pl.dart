// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class DesktopLocalizationsPl extends DesktopLocalizations {
  DesktopLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appOpen => 'Otwórz';

  @override
  String get appOpenNewWindow => 'Otwórz nowe okno';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Okno $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Maksymalizuj';

  @override
  String get windowClose => 'Zamknij';

  @override
  String get windowMenu => 'Menu okna';

  @override
  String get windowSnapLeft => 'Przyciągnij do lewej';

  @override
  String get windowSnapRight => 'Przyciągnij do prawej';

  @override
  String windowOpening(String app) {
    return 'Otwieranie: $app';
  }

  @override
  String get windowAccessDenied => 'Odmowa dostępu';

  @override
  String get windowDisconnected => 'Rozłączono';

  @override
  String get windowLaunchFailed => 'Nie udało się uruchomić aplikacji';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get snapLeftHalf => 'Lewa połowa';

  @override
  String get snapRightHalf => 'Prawa połowa';

  @override
  String get snapTopLeft => 'Lewy górny róg';

  @override
  String get snapTopRight => 'Prawy górny róg';

  @override
  String get snapBottomLeft => 'Lewy dolny róg';

  @override
  String get snapBottomRight => 'Prawy dolny róg';

  @override
  String get snapLeftThird => 'Lewa jedna trzecia';

  @override
  String get snapMiddleThird => 'Środkowa jedna trzecia';

  @override
  String get snapRightThird => 'Prawa jedna trzecia';

  @override
  String get dockShow => 'Pokaż Dock';

  @override
  String get dockPin => 'Przypnij do Docku';

  @override
  String get dockUnpin => 'Odepnij od Docku';

  @override
  String get launcherShow => 'Pokaż menu aplikacji';

  @override
  String get launcherClose => 'Zamknij menu aplikacji';

  @override
  String get desktop => 'Pulpit';

  @override
  String get desktopMenu => 'Menu pulpitu';

  @override
  String get desktopSettings => 'Ustawienia';

  @override
  String get desktopLightTheme => 'Użyj jasnego motywu';

  @override
  String get desktopDarkTheme => 'Użyj ciemnego motywu';

  @override
  String get desktopSideBySide => 'Ułóż obok siebie';

  @override
  String get desktopMinimizeAll => 'Minimalizuj wszystkie';

  @override
  String desktopNumber(int number) {
    return 'Pulpit $number';
  }

  @override
  String get desktopIconAdd => 'Dodaj do pulpitu';

  @override
  String get desktopIconRemove => 'Usuń z pulpitu';

  @override
  String get desktopIconsSmall => 'Małe ikony';

  @override
  String get desktopIconsMedium => 'Średnie ikony';

  @override
  String get desktopIconsLarge => 'Duże ikony';

  @override
  String get desktopRefresh => 'Odśwież';

  @override
  String get desktopView => 'Widok';

  @override
  String get desktopArrange => 'Rozmieść';

  @override
  String get desktops => 'Pulpity';

  @override
  String desktopPosition(int number, int total) {
    return 'Pulpit $number z $total';
  }

  @override
  String get desktopNew => 'Nowy pulpit';

  @override
  String desktopClose(int number) {
    return 'Zamknij pulpit $number';
  }

  @override
  String get windowMoveToNewDesktop => 'Przenieś na nowy pulpit';

  @override
  String get windowSnap => 'Przyciągnij';

  @override
  String get windowKeepOnTop => 'Trzymaj na wierzchu';

  @override
  String get windowMoveTo => 'Przenieś do';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsLanguageSystem => 'Systemowy';

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => 'Standardowy';

  @override
  String get shortcutsProfileNavigation => 'Nawigacja';

  @override
  String get shortcutsShowLauncher => 'Pokaż menu aplikacji';

  @override
  String get shortcutsShowNotifications => 'Pokaż powiadomienia';

  @override
  String get clipboardHistory => 'Historia schowka';

  @override
  String get clipboardEmpty => 'Nic jeszcze nie skopiowano';

  @override
  String get clipboardRemove => 'Usuń jeden tekst';

  @override
  String get clipboardClear => 'Wyczyść historię';

  @override
  String get shortcutsScreenshot => 'Zrób zrzut ekranu';

  @override
  String get shortcutsNextWindow => 'Następne okno';

  @override
  String get shortcutsPreviousWindow => 'Poprzednie okno';

  @override
  String get shortcutsCloseWindow => 'Zamknij okno';

  @override
  String get shortcutsMinimizeWindow => 'Minimalizuj okno';

  @override
  String get shortcutsToggleMaximize => 'Maksymalizuj lub przywróć';

  @override
  String get shortcutsRestoreWindow => 'Przywróć okno';

  @override
  String get shortcutsSnapLeft => 'Przyciągnij do lewej';

  @override
  String get shortcutsSnapRight => 'Przyciągnij do prawej';

  @override
  String get shortcutsSnapTopLeft => 'Przyciągnij do lewego górnego rogu';

  @override
  String get shortcutsSnapTopRight => 'Przyciągnij do prawego górnego rogu';

  @override
  String get shortcutsSnapBottomLeft => 'Przyciągnij do lewego dolnego rogu';

  @override
  String get shortcutsSnapBottomRight => 'Przyciągnij do prawego dolnego rogu';

  @override
  String get shortcutsOpenSettings => 'Otwórz Ustawienia';

  @override
  String get shortcutsPreviousDesktop => 'Poprzedni pulpit';

  @override
  String get shortcutsNextDesktop => 'Następny pulpit';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Przenieś okno na poprzedni pulpit';

  @override
  String get shortcutsMoveToNextDesktop => 'Przenieś okno na następny pulpit';

  @override
  String get shortcutsUnassigned => 'Nieprzypisany';

  @override
  String get shortcutsReserved =>
      'Skrót zarezerwowany. Wybierz inną kombinację.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Już używany przez: $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Zmniejsz do krawędzi';

  @override
  String get prefsDockHide => 'Ukryj, dopóki wskaźnik nie dotknie krawędzi';

  @override
  String get prefsDockOverlap => 'Pozwól oknom go zasłaniać';

  @override
  String get prefsDockDocked => 'Zostaw zadokowany';

  @override
  String get prefsEdgeBottom => 'Dół';

  @override
  String get prefsEdgeLeft => 'Lewa';

  @override
  String get prefsEdgeRight => 'Prawa';

  @override
  String get prefsDockedFit => 'Dopasuj do ikon';

  @override
  String get prefsDockedFull => 'Cała długość krawędzi';

  @override
  String get prefsWallpaperFill => 'Wypełnij';

  @override
  String get prefsWallpaperFit => 'Dopasuj';

  @override
  String get cancel => 'Anuluj';

  @override
  String get editorQuickNote => 'Szybka notatka';

  @override
  String get editorUndo => 'Cofnij';

  @override
  String get editorRedo => 'Ponów';

  @override
  String get editorFind => 'Znajdź';

  @override
  String get editorFindNext => 'Następny wynik';

  @override
  String get editorFindPrevious => 'Poprzedni wynik';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString z $totalString';
  }

  @override
  String get editorFindNone => 'Brak wyników';

  @override
  String get editorFindClose => 'Zamknij wyszukiwanie';

  @override
  String get editorFindReplace => 'Znajdź i zastąp';

  @override
  String get editorReplaceWith => 'Zastąp tekstem';

  @override
  String get editorReplace => 'Zastąp';

  @override
  String get editorReplaceAll => 'Zastąp wszystkie';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zastąpiono: $countString',
    );
    return '$_temp0';
  }

  @override
  String get editorTextSize => 'Rozmiar tekstu';

  @override
  String get editorSizeSmall => 'Mały';

  @override
  String get editorSizeDefault => 'Domyślny';

  @override
  String get editorSizeLarge => 'Duży';

  @override
  String get editorSizeExtraLarge => 'Bardzo duży';

  @override
  String get editorNewNote => 'Nowa notatka';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count słowa',
      many: '$count słów',
      few: '$count słowa',
      one: '$count słowo',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count znaku',
      many: '$count znaków',
      few: '$count znaki',
      one: '$count znak',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'W pamięci';

  @override
  String get editorInMemoryHint => 'Zamknięcie tego okna usuwa szkic.';

  @override
  String get editorHint => 'Zacznij pisać…';

  @override
  String get settingsAppearance => 'Wygląd';

  @override
  String get settingsDockWindows => 'Dock i okna';

  @override
  String get settingsShortcuts => 'Skróty';

  @override
  String get settingsLanguageKeywords => 'tłumaczenie przetłumacz';

  @override
  String get settingsModifiedKeyword => 'zmienione';

  @override
  String get settingsTheme => 'Motyw';

  @override
  String get settingsThemeKeywords =>
      'ciemny jasny tryb kolor wygląd automatyczny system';

  @override
  String get prefsThemeAutomatic => 'Automatyczny';

  @override
  String get prefsThemeLight => 'Jasny';

  @override
  String get prefsThemeDark => 'Ciemny';

  @override
  String get settingsAccentColor => 'Kolor akcentu';

  @override
  String get settingsAccentColorKeywords => 'wyróżnienie';

  @override
  String get settingsWallpaper => 'Tapeta';

  @override
  String get settingsWallpaperKeywords =>
      'tło obraz zdjęcie własne wypełnij dopasuj';

  @override
  String get settingsTransparency => 'Przezroczystość';

  @override
  String get settingsTransparencyKeywords => 'rozmycie matowe szkło';

  @override
  String get settingsGlassWindows => 'Szklane okna';

  @override
  String get settingsGlassWindowsKeywords =>
      'płynne szkło przezroczysty pasek tytułu rozmycie';

  @override
  String get settingsIslands => 'Wyspy';

  @override
  String get settingsIslandsKeywords =>
      'zaokrąglone panele karty odstępy układ';

  @override
  String get settingsCornerRadius => 'Promień narożników';

  @override
  String get settingsCornerRadiusKeywords => 'zaokrąglone rogi okna';

  @override
  String get settingsSpacing => 'Odstępy';

  @override
  String get settingsSpacingKeywords => 'odstęp między wyspami margines';

  @override
  String get settingsReduceMotion => 'Ogranicz ruch';

  @override
  String get settingsReduceMotionKeywords =>
      'wyłącz animacje ułatwienia dostępu';

  @override
  String get shortcutsSectionDesktop => 'Pulpit';

  @override
  String get shortcutsSectionWindows => 'Okna';

  @override
  String get shortcutsSectionSnap => 'Przyciąganie';

  @override
  String get shortcutsSectionDesktops => 'Pulpity wirtualne';

  @override
  String get shortcutsShowOverview => 'Pokaż widok zadań';

  @override
  String get overview => 'Widok zadań';

  @override
  String get overviewClose => 'Zamknij widok zadań';

  @override
  String get overviewEmpty => 'Brak okien na tym pulpicie';

  @override
  String get settingsTouchMode => 'Tryb dotykowy';

  @override
  String get settingsTouchModeKeywords =>
      'ekran dotykowy palec tablet większe przyciski pasek tytułu';

  @override
  String get settingsShowClock => 'Pokaż zegar';

  @override
  String get settingsShowClockKeywords => 'data godzina';

  @override
  String get settingsDesktopBadge => 'Pokazuj nazwę pulpitu przy przełączaniu';

  @override
  String get settingsDesktopBadgeKeywords => 'pulpity wirtualne wskaźnik';

  @override
  String get settingsDesktopIcons => 'Pokazuj ikony na pulpicie';

  @override
  String get settingsDesktopIconsKeywords => 'aplikacje skróty';

  @override
  String get desktopWidgets => 'Widżety';

  @override
  String get widgetMediaControls => 'Sterowanie multimediami';

  @override
  String get widgetClock => 'Zegar';

  @override
  String get widgetCalendar => 'Kalendarz';

  @override
  String get widgetBattery => 'Bateria';

  @override
  String get widgetNothingPlaying => 'Nic nie jest odtwarzane';

  @override
  String get widgetRemove => 'Usuń widżet';

  @override
  String get settingsMediaWidget => 'Pokaż sterowanie multimediami';

  @override
  String get settingsMediaWidgetKeywords =>
      'muzyka utwór odtwarzacz odtwarzanie';

  @override
  String get settingsDesktopIconSize => 'Rozmiar ikon na pulpicie';

  @override
  String get settingsDesktopIconSizeKeywords => 'większe mniejsze';

  @override
  String get settingsDockBehavior => 'Gdy okna zasłaniają Dock';

  @override
  String get settingsDockBehaviorKeywords =>
      'automatyczne ukrywanie pasek zadań';

  @override
  String get settingsDockActiveOnly => 'Tylko dla aktywnego okna';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock zasłanianie aktywne';

  @override
  String get settingsDockEdge => 'Krawędź Docku';

  @override
  String get settingsDockEdgeKeywords => 'położenie';

  @override
  String get settingsDockSize => 'Rozmiar Docku';

  @override
  String get settingsDockSizeKeywords => 'ikony większe mniejsze';

  @override
  String get settingsIndicator => 'Znacznik otwartej aplikacji';

  @override
  String get settingsIndicatorKeywords =>
      'wskaźnik kropka pasek uruchomiona aktywna aplikacja szerokość długość';

  @override
  String get settingsIndicatorDot => 'Kropka';

  @override
  String get settingsDockedSize => 'Rozmiar ikon po zadokowaniu';

  @override
  String get settingsDockedSizeKeywords => 'pasek mały';

  @override
  String get settingsDockedStyle => 'Styl po zadokowaniu';

  @override
  String get settingsDockedStyleKeywords => 'pasek długość';

  @override
  String get settingsMagnify => 'Powiększ po najechaniu';

  @override
  String get settingsMagnifyKeywords => 'dock zoom powiększenie ikony';

  @override
  String get settingsSingleClick => 'Otwieraj pliki jednym kliknięciem';

  @override
  String get settingsSingleClickKeywords =>
      'pojedyncze kliknięcie dwukrotne kliknięcie eksplorator foldery dotknięcie';

  @override
  String get settingsExpandOnGo =>
      'Rozwijaj foldery na pasku bocznym podczas przechodzenia';

  @override
  String get settingsExpandOnGoKeywords =>
      'rozwiń drzewo pasek boczny foldery kliknij nawigacja';

  @override
  String get settingsEdgeSnap => 'Przyciągaj do krawędzi ekranu';

  @override
  String get settingsEdgeSnapKeywords => 'kafelki przeciąganie rogi';

  @override
  String get settingsLayout => 'Układ';

  @override
  String get settingsLayoutKeywords => 'zapisz przywróć położenie okien';

  @override
  String get settingsRestoreOnStart => 'Otwieraj zapisany układ przy starcie';

  @override
  String get settingsRestoreOnStartKeywords => 'przywróć przy starcie wznów';

  @override
  String get settingsPinnedApps => 'Przypięte aplikacje';

  @override
  String get settingsPinnedAppsKeywords => 'przypnij odepnij pasek zadań';

  @override
  String get settingsChooseSection => 'Wybierz sekcję';

  @override
  String get settingsSearch => 'Szukaj w ustawieniach';

  @override
  String get settingsNoMatches => 'Brak pasujących ustawień';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyniku',
      many: '$count wyników',
      few: '$count wyniki',
      one: '$count wynik',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => 'Zmienione · Wybierz, aby zresetować';

  @override
  String settingsResetToDefault(String setting) {
    return 'Przywróć domyślne: $setting';
  }

  @override
  String get settingsReset => 'Resetuj';

  @override
  String settingsResetPage(String page) {
    return 'Resetuj: $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return 'Zresetować: $page?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Przywraca wartość domyślną ustawienia $setting.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Przywraca wartości domyślne $count ustawienia zmienionego na tej stronie.',
      many:
          'Przywraca wartości domyślne $count ustawień zmienionych na tej stronie.',
      few:
          'Przywraca wartości domyślne $count ustawień zmienionych na tej stronie.',
      one: 'Przywraca wartość domyślną ustawienia zmienionego na tej stronie.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Zapisano układ';

  @override
  String get settingsLayoutNotSaved => 'Nie udało się zapisać układu';

  @override
  String get settingsLayoutRestored => 'Przywrócono układ';

  @override
  String get settingsLayoutNotRestored => 'Nie udało się przywrócić układu';

  @override
  String get settingsLayoutUnreadable =>
      'Nie udało się odczytać układu. Wybierz Przywróć układ, aby spróbować ponownie.';

  @override
  String get settingsWindowLayout => 'Układ okien';

  @override
  String get settingsLayoutHint =>
      'Zapisuje otwarte aplikacje i położenie okien. Szkice zostają w pamięci.';

  @override
  String get settingsSaveLayout => 'Zapisz układ';

  @override
  String get settingsRestoreLayout => 'Przywróć układ';

  @override
  String get settingsPictureUnusable => 'Nie można użyć tego obrazu.';

  @override
  String get settingsChooseAnother => 'Wybierz inny';

  @override
  String get settingsRemovePicture => 'Usuń obraz';

  @override
  String get settingsPictureHint =>
      'Aby użyć obrazu, otwórz go w aplikacji Pliki i wybierz Ustaw jako tapetę.';

  @override
  String get settingsChoosePicture => 'Wybierz obraz';

  @override
  String get settingsPicture => 'Obraz';

  @override
  String get settingsPictureMore => 'Obraz…';

  @override
  String get shortcutsConflicts => 'Konflikty';

  @override
  String get shortcutsConflictsKeywords =>
      'skróty klawiatura mapa klawiszy konflikt konflikty';

  @override
  String get shortcutsKeyboard => 'Klawiatura';

  @override
  String get shortcutsKeyboardKeywords =>
      'mapa klawiszy profil standardowy nawigacja ustawienie wstępne';

  @override
  String get shortcutsCommandKeywords => 'klawiatura mapa klawiszy';

  @override
  String get shortcutsCustomKeyword => 'własne';

  @override
  String get shortcutsReset => 'Resetuj skróty';

  @override
  String get shortcutsResetKeywords => 'klawiatura mapa klawiszy domyślne';

  @override
  String get shortcutsProfile => 'Profil skrótów';

  @override
  String get shortcutsStandardHint =>
      'Używa liter i cyfr. Wybierz dowolne polecenie, aby je edytować.';

  @override
  String get shortcutsNavigationHint =>
      'Używa strzałek do przyciągania oraz Page Up lub Page Down do przełączania.';

  @override
  String get shortcutsPromptDesktop =>
      'Naciśnij skrót z Ctrl lub Alt albo klawisz funkcyjny, lub wybierz skrót poniżej.';

  @override
  String get shortcutsPromptApp => 'Naciśnij skrót lub wybierz go poniżej.';

  @override
  String get shortcutsPromptMany =>
      'Naciśnij skrót. Zastosuj zostawia tylko ten, Dodaj zachowuje pozostałe.';

  @override
  String get shortcutsEditCustom => 'Edytuj własny skrót';

  @override
  String get shortcutsEdit => 'Edytuj skrót';

  @override
  String get shortcutsResetTitle => 'Zresetować skróty?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Usuwa Twoje zmiany w profilu $profile i w skrótach aplikacji. Pozostałe profile zachowują swoje skróty.';
  }

  @override
  String get shortcutsAdd => 'Dodaj';

  @override
  String get shortcutsApply => 'Zastosuj';

  @override
  String get shortcutsMoveHere => 'Przenieś tutaj';

  @override
  String get shortcutsChoose => 'Wybierz skrót';

  @override
  String get shortcutsUnassign => 'Usuń przypisanie';

  @override
  String get shortcutsUseDefault => 'Użyj domyślnego';

  @override
  String shortcutsRemove(String keys) {
    return 'Usuń $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skrótu uruchamia więcej niż jedno polecenie',
      many: '$count skrótów uruchamia więcej niż jedno polecenie',
      few: '$count skróty uruchamiają więcej niż jedno polecenie',
      one: 'Skrót uruchamia dwa polecenia',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Zmień';
}
