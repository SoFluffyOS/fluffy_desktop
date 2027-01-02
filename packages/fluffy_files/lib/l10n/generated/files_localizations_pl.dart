// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class FilesLocalizationsPl extends FilesLocalizations {
  FilesLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesOpenItsFolder => 'Otwórz folder z tym elementem';

  @override
  String get filesFilterFolder => 'Szukaj w tym folderze';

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
  String get filesOpenWith => 'Otwórz za pomocą';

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
  String get filesShare => 'Udostępnij…';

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
  String get filesExtract => 'Rozpakuj';

  @override
  String get filesCompress => 'Spakuj do pliku ZIP';

  @override
  String get filesArchiveName => 'Archiwum';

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
  String get filesProperties => 'Właściwości';

  @override
  String get filesContains => 'Zawiera';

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
      other: '$filesString pliku',
      many: '$filesString plików',
      few: '$filesString pliki',
      one: '$filesString plik',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString folderu',
      many: '$foldersString folderów',
      few: '$foldersString foldery',
      one: '$foldersString folder',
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
      other: '$size ($bytesString bajtu)',
      many: '$size ($bytesString bajtów)',
      few: '$size ($bytesString bajty)',
      one: '$size ($bytesString bajt)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside =>
      'Niektórych folderów nie udało się odczytać, więc może być tego więcej.';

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
  String get filesUndoExtract => 'Cofnij rozpakowanie';

  @override
  String get filesUndoCompress => 'Cofnij pakowanie';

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
  String get filesProblemUnreadable =>
      'Ten plik jest uszkodzony albo spakowany w sposób, którego nie można tu otworzyć.';

  @override
  String get filesProblemLocked => 'Ten plik ZIP ma hasło.';

  @override
  String get filesProblemWrongPassword => 'To hasło jest nieprawidłowe.';

  @override
  String filesPasswordTitle(String name) {
    return 'Hasło do „$name”';
  }

  @override
  String get filesPassword => 'Hasło';

  @override
  String get filesPasswordShow => 'Pokaż hasło';

  @override
  String get filesPasswordHide => 'Ukryj hasło';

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
      'extract': 'Nie udało się rozpakować „$name”',
      'compress': 'Nie udało się spakować „$name”',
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
      'extract': 'Nie udało się rozpakować elementów',
      'compress': 'Nie udało się spakować elementów',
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
      other: 'Nie udało się rozpakować $count elementu',
      many: 'Nie udało się rozpakować $count elementów',
      few: 'Nie udało się rozpakować $count elementów',
      one: 'Nie udało się rozpakować $count elementu',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się spakować $count elementu',
      many: 'Nie udało się spakować $count elementów',
      few: 'Nie udało się spakować $count elementów',
      one: 'Nie udało się spakować $count elementu',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu z błędem',
      many: '$count elementów z błędem',
      few: '$count elementy z błędem',
      one: '$count element z błędem',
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
      'extracting': 'Rozpakowywanie „$name”',
      'extracted': 'Rozpakowano „$name”',
      'compressing': 'Pakowanie „$name”',
      'compressed': 'Spakowano „$name”',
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
      other: 'Rozpakowywanie $count elementu',
      many: 'Rozpakowywanie $count elementów',
      few: 'Rozpakowywanie $count elementów',
      one: 'Rozpakowywanie $count elementu',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozpakowano $count elementu',
      many: 'Rozpakowano $count elementów',
      few: 'Rozpakowano $count elementy',
      one: 'Rozpakowano $count element',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pakowanie $count elementu',
      many: 'Pakowanie $count elementów',
      few: 'Pakowanie $count elementów',
      one: 'Pakowanie $count elementu',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spakowano $count elementu',
      many: 'Spakowano $count elementów',
      few: 'Spakowano $count elementy',
      one: 'Spakowano $count element',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu',
      many: '$count elementów',
      few: '$count elementy',
      one: '$count element',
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
  String get filesSearching => 'Przeszukiwanie podfolderów…';

  @override
  String get filesSearchingStill => 'przeszukiwanie podfolderów…';

  @override
  String get filesFoundMore => 'pokazano tylko pierwsze wyniki';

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
    return 'Szukaj w: $folder';
  }

  @override
  String get filesCloseFilter => 'Zamknij wyszukiwanie';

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
