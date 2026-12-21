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
  String get windowMoveTo => 'Przenieś do';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsLanguageSystem => 'Systemowy';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesTitle => 'Pliki';

  @override
  String get filesNewTab => 'Nowa karta';

  @override
  String get filesCloseTab => 'Zamknij kartę';

  @override
  String get filesReopenTab => 'Otwórz ponownie zamkniętą kartę';

  @override
  String get filesNextTab => 'Następna karta';

  @override
  String get filesPreviousTab => 'Poprzednia karta';

  @override
  String get filesOpenFolderInNewTab => 'Otwórz folder w nowej karcie';

  @override
  String get filesFilterFolder => 'Filtruj ten folder';

  @override
  String get filesTypeLocation => 'Wpisz lokalizację';

  @override
  String get filesBack => 'Wstecz';

  @override
  String get filesForward => 'Dalej';

  @override
  String get filesUpOneLevel => 'Poziom wyżej';

  @override
  String get filesOpen => 'Otwórz';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Otwórz w nowych kartach',
      many: 'Otwórz w nowych kartach',
      few: 'Otwórz w nowych kartach',
      one: 'Otwórz w nowej karcie',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Podgląd';

  @override
  String get filesSetAsWallpaper => 'Ustaw jako tapetę';

  @override
  String get filesCut => 'Wytnij';

  @override
  String get filesCopy => 'Kopiuj';

  @override
  String get filesPaste => 'Wklej';

  @override
  String filesPasteNamed(String name) {
    return 'Wklej „$name”';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wklej $count elementu',
      many: 'Wklej $count elementów',
      few: 'Wklej $count elementy',
      one: 'Wklej $count element',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Wklej do folderu';

  @override
  String get filesRename => 'Zmień nazwę';

  @override
  String get filesMoveToTrash => 'Przenieś do kosza';

  @override
  String get filesMoveToRecycleBin => 'Przenieś do Kosza';

  @override
  String get filesDeletePermanently => 'Usuń trwale';

  @override
  String get filesDelete => 'Usuń';

  @override
  String get filesPinToSidebar => 'Przypnij do paska bocznego';

  @override
  String get filesUnpinFromSidebar => 'Odepnij od paska bocznego';

  @override
  String get filesCopyPath => 'Kopiuj ścieżkę';

  @override
  String get filesRestore => 'Przywróć';

  @override
  String get filesEmptyTrash => 'Opróżnij kosz';

  @override
  String get filesRefresh => 'Odśwież';

  @override
  String get filesNewFolder => 'Nowy folder';

  @override
  String get filesNewFolderName => 'Nowy folder';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Nowy folder ($number)';
  }

  @override
  String get filesUndo => 'Cofnij';

  @override
  String get filesUndoNewFolder => 'Cofnij utworzenie folderu';

  @override
  String get filesUndoRename => 'Cofnij zmianę nazwy';

  @override
  String get filesUndoTrash => 'Cofnij przeniesienie do kosza';

  @override
  String get filesUndoMove => 'Cofnij przeniesienie';

  @override
  String get filesUndoCopy => 'Cofnij kopiowanie';

  @override
  String filesUndoFailed(String problem) {
    return 'Tej zmiany nie można już cofnąć. $problem';
  }

  @override
  String get filesSelectAll => 'Zaznacz wszystko';

  @override
  String get filesViewList => 'Lista';

  @override
  String get filesViewGrid => 'Siatka';

  @override
  String get filesViewDetails => 'Szczegóły';

  @override
  String get filesSortByName => 'Sortuj według nazwy';

  @override
  String get filesSortByModified => 'Sortuj według daty modyfikacji';

  @override
  String get filesSortBySize => 'Sortuj według rozmiaru';

  @override
  String get filesSortByType => 'Sortuj według typu';

  @override
  String get filesShowHidden => 'Pokaż ukryte pliki';

  @override
  String get filesHideHidden => 'Ukryj ukryte pliki';

  @override
  String get filesMoreActions => 'Więcej akcji';

  @override
  String get filesActions => 'Akcje';

  @override
  String get filesSort => 'Sortowanie';

  @override
  String get filesView => 'Widok';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Nazwa';

  @override
  String get filesDateModified => 'Data modyfikacji';

  @override
  String get filesSize => 'Rozmiar';

  @override
  String get filesType => 'Typ';

  @override
  String get filesClearSelection => 'Wyczyść zaznaczenie';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaznaczono: $count',
      many: 'Zaznaczono: $count',
      few: 'Zaznaczono: $count',
      one: 'Zaznaczono: $count',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Zezwól na dostęp';

  @override
  String get filesReconnect => 'Połącz ponownie';

  @override
  String filesRecycleOneTitle(String name) {
    return 'Przenieść „$name” do Kosza?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przenieść $count elementu do Kosza?',
      many: 'Przenieść $count elementów do Kosza?',
      few: 'Przenieść $count elementy do Kosza?',
      one: 'Przenieść $count element do Kosza?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Możesz je przywrócić z Kosza, ale nie przez Cofnij.';

  @override
  String filesDeleteOneTitle(String name) {
    return 'Trwale usunąć „$name”?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trwale usunąć $count elementu?',
      many: 'Trwale usunąć $count elementów?',
      few: 'Trwale usunąć $count elementy?',
      one: 'Trwale usunąć $count element?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Tej operacji nie można cofnąć.';

  @override
  String get filesDeleteForeverBody =>
      'Nie trafią do kosza, a tej operacji nie można cofnąć.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Opróżnić kosz na urządzeniu $place?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementu zostanie trwale usunięte. Tej operacji nie można cofnąć.',
      many:
          '$count elementów zostanie trwale usuniętych. Tej operacji nie można cofnąć.',
      few:
          '$count elementy zostaną trwale usunięte. Tej operacji nie można cofnąć.',
      one:
          '$count element zostanie trwale usunięty. Tej operacji nie można cofnąć.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return 'Plik $name jest za duży na tapetę.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return 'Pliku $name nie można użyć jako tapety.';
  }

  @override
  String filesNotFound(String location) {
    return 'Nie znaleziono: $location';
  }

  @override
  String get filesNoSources => 'Brak plików do pokazania';

  @override
  String get filesNoSourcesBody => 'Ten pulpit nie ma źródeł plików.';

  @override
  String filesToday(String time) {
    return 'Dziś $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Wczoraj $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '„$name” już nie istnieje.';
  }

  @override
  String get filesProblemNotFoundItem => 'Ten element już nie istnieje.';

  @override
  String filesProblemExists(String name) {
    return 'Element o nazwie „$name” już tu jest.';
  }

  @override
  String get filesProblemExistsItem => 'Element o takiej nazwie już tu jest.';

  @override
  String get filesProblemDenied => 'Nie masz uprawnień, aby zrobić to tutaj.';

  @override
  String get filesProblemNoSpace => 'Za mało miejsca.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'Za mało miejsca na urządzeniu $place.';
  }

  @override
  String get filesProblemInvalidName => 'Nie można użyć tej nazwy.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return 'Nie można użyć „$name” jako nazwy. Unikaj \\ / : * ? \" < > | oraz kropki lub spacji na końcu.';
  }

  @override
  String filesProblemBusy(String name) {
    return '„$name” jest w użyciu. Zamknij go i spróbuj ponownie.';
  }

  @override
  String get filesProblemBusyItem =>
      'Ten element jest w użyciu. Zamknij go i spróbuj ponownie.';

  @override
  String get filesProblemUnsupported => 'To miejsce tego nie obsługuje.';

  @override
  String filesProblemDisconnected(String place) {
    return 'Urządzenie $place nie jest połączone.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'Urządzenie nie jest połączone.';

  @override
  String get filesProblemCancelled => 'Zatrzymano.';

  @override
  String get filesProblemFailed => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get cancel => 'Anuluj';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Nie udało się skopiować „$name”',
      'move': 'Nie udało się przenieść „$name”',
      'trash': 'Nie udało się przenieść „$name” do kosza',
      'delete': 'Nie udało się usunąć „$name”',
      'restore': 'Nie udało się przywrócić „$name”',
      'other': 'Nie udało się dokończyć operacji na „$name”',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Nie udało się skopiować elementów',
      'move': 'Nie udało się przenieść elementów',
      'trash': 'Nie udało się przenieść elementów do kosza',
      'delete': 'Nie udało się usunąć elementów',
      'restore': 'Nie udało się przywrócić elementów',
      'other': 'Nie udało się dokończyć operacji na elementach',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się skopiować $count elementu',
      many: 'Nie udało się skopiować $count elementów',
      few: 'Nie udało się skopiować $count elementów',
      one: 'Nie udało się skopiować $count elementu',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się przenieść $count elementu',
      many: 'Nie udało się przenieść $count elementów',
      few: 'Nie udało się przenieść $count elementów',
      one: 'Nie udało się przenieść $count elementu',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się przenieść $count elementu do kosza',
      many: 'Nie udało się przenieść $count elementów do kosza',
      few: 'Nie udało się przenieść $count elementów do kosza',
      one: 'Nie udało się przenieść $count elementu do kosza',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się usunąć $count elementu',
      many: 'Nie udało się usunąć $count elementów',
      few: 'Nie udało się usunąć $count elementów',
      one: 'Nie udało się usunąć $count elementu',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się przywrócić $count elementu',
      many: 'Nie udało się przywrócić $count elementów',
      few: 'Nie udało się przywrócić $count elementów',
      one: 'Nie udało się przywrócić $count elementu',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu z błędem',
      many: '$count elementów z błędem',
      few: '$count elementy z błędem',
      one: '$count element z błędem',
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
    return 'Folder o nazwie „$name” już tu jest';
  }

  @override
  String filesConflictItem(String name) {
    return 'Element o nazwie „$name” już tu jest';
  }

  @override
  String get filesConflictForAll => 'Zrób tak przy wszystkich konfliktach';

  @override
  String get filesSkip => 'Pomiń';

  @override
  String get filesKeepBoth => 'Zachowaj oba';

  @override
  String get filesMerge => 'Scal';

  @override
  String get filesReplace => 'Zastąp';

  @override
  String get filesMergeHint =>
      'Scalanie łączy elementy obu folderów. O pliki o tej samej nazwie zapytamy po kolei.';

  @override
  String get filesReplaceHint =>
      'Zastąpienie przenosi obecny element do kosza, jeśli to możliwe.';

  @override
  String get filesIncoming => 'Przychodzący';

  @override
  String get filesIncomingNewer => 'Przychodzący · nowszy';

  @override
  String get filesAlreadyHere => 'Już tutaj';

  @override
  String get filesAlreadyHereNewer => 'Już tutaj · nowszy';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Kopiowanie „$name”',
      'copied': 'Skopiowano „$name”',
      'moving': 'Przenoszenie „$name”',
      'moved': 'Przeniesiono „$name”',
      'trashing': 'Przenoszenie „$name” do kosza',
      'trashed': 'Przeniesiono „$name” do kosza',
      'deleting': 'Usuwanie „$name”',
      'deleted': 'Usunięto „$name”',
      'restoring': 'Przywracanie „$name”',
      'restored': 'Przywrócono „$name”',
      'other': '„$name”',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Kopiowanie „$name” do lokalizacji $target',
      'copied': 'Skopiowano „$name” do lokalizacji $target',
      'moving': 'Przenoszenie „$name” do lokalizacji $target',
      'moved': 'Przeniesiono „$name” do lokalizacji $target',
      'other': '„$name” → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kopiowanie $count elementu',
      many: 'Kopiowanie $count elementów',
      few: 'Kopiowanie $count elementów',
      one: 'Kopiowanie $count elementu',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skopiowano $count elementu',
      many: 'Skopiowano $count elementów',
      few: 'Skopiowano $count elementy',
      one: 'Skopiowano $count element',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przenoszenie $count elementu',
      many: 'Przenoszenie $count elementów',
      few: 'Przenoszenie $count elementów',
      one: 'Przenoszenie $count elementu',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeniesiono $count elementu',
      many: 'Przeniesiono $count elementów',
      few: 'Przeniesiono $count elementy',
      one: 'Przeniesiono $count element',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przenoszenie $count elementu do kosza',
      many: 'Przenoszenie $count elementów do kosza',
      few: 'Przenoszenie $count elementów do kosza',
      one: 'Przenoszenie $count elementu do kosza',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeniesiono $count elementu do kosza',
      many: 'Przeniesiono $count elementów do kosza',
      few: 'Przeniesiono $count elementy do kosza',
      one: 'Przeniesiono $count element do kosza',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usuwanie $count elementu',
      many: 'Usuwanie $count elementów',
      few: 'Usuwanie $count elementów',
      one: 'Usuwanie $count elementu',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count elementu',
      many: 'Usunięto $count elementów',
      few: 'Usunięto $count elementy',
      one: 'Usunięto $count element',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przywracanie $count elementu',
      many: 'Przywracanie $count elementów',
      few: 'Przywracanie $count elementów',
      one: 'Przywracanie $count elementu',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przywrócono $count elementu',
      many: 'Przywrócono $count elementów',
      few: 'Przywrócono $count elementy',
      one: 'Przywrócono $count element',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu',
      many: '$count elementów',
      few: '$count elementy',
      one: '$count element',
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
      other: 'Kopiowanie $count elementu do lokalizacji $target',
      many: 'Kopiowanie $count elementów do lokalizacji $target',
      few: 'Kopiowanie $count elementów do lokalizacji $target',
      one: 'Kopiowanie $count elementu do lokalizacji $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skopiowano $count elementu do lokalizacji $target',
      many: 'Skopiowano $count elementów do lokalizacji $target',
      few: 'Skopiowano $count elementy do lokalizacji $target',
      one: 'Skopiowano $count element do lokalizacji $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przenoszenie $count elementu do lokalizacji $target',
      many: 'Przenoszenie $count elementów do lokalizacji $target',
      few: 'Przenoszenie $count elementów do lokalizacji $target',
      one: 'Przenoszenie $count elementu do lokalizacji $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeniesiono $count elementu do lokalizacji $target',
      many: 'Przeniesiono $count elementów do lokalizacji $target',
      few: 'Przeniesiono $count elementy do lokalizacji $target',
      one: 'Przeniesiono $count element do lokalizacji $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu',
      many: '$count elementów',
      few: '$count elementy',
      one: '$count element',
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
      other: 'Zaznaczono $selected z $count elementu',
      many: 'Zaznaczono $selected z $count elementów',
      few: 'Zaznaczono $selected z $count elementów',
      one: 'Zaznaczono $selected z $count elementu',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu',
      many: '$count elementów',
      few: '$count elementy',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ukrytego',
      many: '$count ukrytych',
      few: '$count ukryte',
      one: '$count ukryty',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'przefiltrowane';

  @override
  String get filesReadOnly => 'Tylko do odczytu';

  @override
  String get filesSomeFailed => 'Niektóre elementy się nie powiodły';

  @override
  String get filesOperationsDone => 'Gotowe';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operacji',
      many: '$count operacji',
      few: '$count operacje',
      one: '$count operacja',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Operacje na plikach: $status';
  }

  @override
  String get filesOperations => 'Operacje na plikach';

  @override
  String get filesOperationsHeading => 'Operacje';

  @override
  String get filesClearFinished => 'Wyczyść zakończone';

  @override
  String filesProgressItems(int done, int total) {
    return '$done z $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done z $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zatrzymano po $count elementu',
      many: 'Zatrzymano po $count elementach',
      few: 'Zatrzymano po $count elementach',
      one: 'Zatrzymano po $count elemencie',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Zakończono';

  @override
  String get filesStop => 'Zatrzymaj';

  @override
  String get filesShowDetails => 'Szczegóły';

  @override
  String get filesKindFolder => 'Folder';

  @override
  String get filesKindFile => 'Plik';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'Tekst $ext',
      'code': 'Plik źródłowy $ext',
      'image': 'Obraz $ext',
      'audio': 'Dźwięk $ext',
      'video': 'Wideo $ext',
      'archive': 'Archiwum $ext',
      'document': 'Dokument $ext',
      'other': 'Plik $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Akcje elementu';

  @override
  String get filesFolderActions => 'Akcje folderu';

  @override
  String filesNeedsPermission(String place) {
    return '$place potrzebuje Twojej zgody';
  }

  @override
  String filesNotConnected(String place) {
    return 'Urządzenie $place nie jest połączone';
  }

  @override
  String get filesAllowAccessHint =>
      'Zezwól na dostęp, aby aplikacja Pliki mogła pokazywać i zmieniać tutejsze pliki.';

  @override
  String get filesReconnectHint => 'Połącz ponownie, aby znów zobaczyć pliki.';

  @override
  String get filesFix => 'Napraw';

  @override
  String get filesTryAgain => 'Spróbuj ponownie';

  @override
  String get filesNoPermissionFolder =>
      'Nie masz uprawnień do otwarcia tego folderu';

  @override
  String get filesFolderGone => 'Ten folder już nie istnieje';

  @override
  String get filesFolderGoneHint =>
      'Mógł zostać przeniesiony, mieć zmienioną nazwę lub zostać usunięty.';

  @override
  String get filesCantBrowse => 'Nie można przeglądać tego miejsca';

  @override
  String get filesCantOpenFolder => 'Nie udało się otworzyć tego folderu';

  @override
  String get filesCantOpenFolderHint =>
      'Sprawdź, czy jest nadal dostępny, i spróbuj ponownie.';

  @override
  String get filesGoBack => 'Wróć';

  @override
  String filesGoTo(String place) {
    return 'Przejdź do: $place';
  }

  @override
  String get filesTrashEmpty => 'Kosz jest pusty';

  @override
  String get filesTrashEmptyHint =>
      'Elementy przeniesione do kosza zostają tu, dopóki go nie opróżnisz.';

  @override
  String filesNoMatches(String filter) {
    return 'Nic nie pasuje do „$filter”';
  }

  @override
  String get filesFolderEmpty => 'Ten folder jest pusty';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ukrytego elementu nie pokazano.',
      many: '$count ukrytych elementów nie jest pokazanych.',
      few: '$count ukryte elementy nie są pokazane.',
      one: '$count ukryty element nie jest pokazany.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, sortowanie rosnąco';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, sortowanie malejąco';
  }

  @override
  String get filesColumnFrom => 'Oryginalna lokalizacja';

  @override
  String get filesColumnDeleted => 'Data usunięcia';

  @override
  String get filesItemCut => 'wycięty';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, usunięto z: $place';
  }

  @override
  String get filesTrash => 'Kosz';

  @override
  String filesFilterNamed(String folder) {
    return 'Filtruj: $folder';
  }

  @override
  String get filesCloseFilter => 'Zamknij filtr';

  @override
  String get filesHideSidebar => 'Ukryj pasek boczny';

  @override
  String get filesShowSidebar => 'Pokaż pasek boczny';

  @override
  String get filesLocation => 'Lokalizacja';

  @override
  String get filesEditLocation => 'Edytuj lokalizację';

  @override
  String filesFoldersIn(String folder) {
    return 'Foldery w: $folder';
  }

  @override
  String get filesCantList => 'Nie udało się odczytać zawartości tego folderu';

  @override
  String get filesNoFoldersInside => 'Brak podfolderów';

  @override
  String get filesNoMatchingFolders => 'Brak pasujących folderów';

  @override
  String get filesFilterFolders => 'Filtruj foldery';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Zamknij pozostałe';

  @override
  String get filesCloseTabsRight => 'Zamknij karty po prawej';

  @override
  String get filesCloseAllTabs => 'Zamknij wszystkie';

  @override
  String get filesCloseThisTab => 'Zamknij tę kartę';

  @override
  String get filesTab => 'Karta';

  @override
  String get filesTabs => 'Karty';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count karty',
      many: '$count kart',
      few: '$count karty',
      one: '$count karta',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, karta $number z $total';
  }

  @override
  String get filesPlaces => 'Miejsca';

  @override
  String filesPreviewOf(String name) {
    return 'Podgląd: $name';
  }

  @override
  String get filesClosePreview => 'Zamknij podgląd';

  @override
  String filesModifiedAt(String date) {
    return 'Zmodyfikowano: $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Wyświetlane jest pierwsze $size.';
  }

  @override
  String get filesEditCopy => 'Edytuj kopię';

  @override
  String get filesCantPreview => 'Nie można wyświetlić podglądu tego pliku';

  @override
  String get filesCantShowImage => 'Nie można wyświetlić tego obrazu';

  @override
  String get filesPlaceHome => 'Folder domowy';

  @override
  String get filesPlaceDesktop => 'Pulpit';

  @override
  String get filesPlaceDocuments => 'Dokumenty';

  @override
  String get filesPlaceDownloads => 'Pobrane';

  @override
  String get filesPlacePictures => 'Obrazy';

  @override
  String get filesPlaceMusic => 'Muzyka';

  @override
  String get filesPlaceVideos => 'Wideo';

  @override
  String get filesPlace => 'Miejsce';

  @override
  String get filesMoveUp => 'Przenieś wyżej';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, zwinięte';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, rozwinięte';
  }

  @override
  String get filesClosePlaces => 'Zamknij miejsca';

  @override
  String get filesPinned => 'Przypięte';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place potrzebuje Twojej zgody, zanim aplikacja Pliki będzie mogła je pokazać.';
  }

  @override
  String get filesAllFiles => 'Wszystkie pliki';

  @override
  String get filesCantOpenRetry =>
      'Nie udało się otworzyć tego folderu. Spróbuj ponownie';

  @override
  String get filesCantOpenShort => 'Nie udało się otworzyć';

  @override
  String get editorQuickNote => 'Szybka notatka';

  @override
  String get editorUndo => 'Cofnij';

  @override
  String get editorRedo => 'Ponów';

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

  @override
  String get filesDriveLocal => 'Dysk lokalny';

  @override
  String get filesDriveUsb => 'Dysk USB';

  @override
  String get filesDriveNetwork => 'Dysk sieciowy';

  @override
  String get filesDriveDisc => 'Napęd optyczny';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
