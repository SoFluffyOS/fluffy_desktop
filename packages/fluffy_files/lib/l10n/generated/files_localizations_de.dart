// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class FilesLocalizationsDe extends FilesLocalizations {
  FilesLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get filesTitle => 'Dateien';

  @override
  String get filesNewTab => 'Neuer Tab';

  @override
  String get filesCloseTab => 'Tab schließen';

  @override
  String get filesReopenTab => 'Geschlossenen Tab wieder öffnen';

  @override
  String get filesNextTab => 'Nächster Tab';

  @override
  String get filesPreviousTab => 'Vorheriger Tab';

  @override
  String get filesOpenFolderInNewTab => 'Ordner in neuem Tab öffnen';

  @override
  String get filesOpenItsFolder => 'Übergeordneten Ordner öffnen';

  @override
  String get filesFilterFolder => 'Diesen Ordner durchsuchen';

  @override
  String get filesTypeLocation => 'Ort eingeben';

  @override
  String get filesBack => 'Zurück';

  @override
  String get filesForward => 'Vorwärts';

  @override
  String get filesUpOneLevel => 'Eine Ebene nach oben';

  @override
  String get filesOpen => 'Öffnen';

  @override
  String get filesOpenWith => 'Öffnen mit';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In neuen Tabs öffnen',
      one: 'In neuem Tab öffnen',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Vorschau';

  @override
  String get filesShare => 'Teilen …';

  @override
  String get filesSetAsWallpaper => 'Als Hintergrundbild festlegen';

  @override
  String get filesCut => 'Ausschneiden';

  @override
  String get filesCopy => 'Kopieren';

  @override
  String get filesPaste => 'Einfügen';

  @override
  String filesPasteNamed(String name) {
    return '„$name“ einfügen';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente einfügen',
      one: '1 Element einfügen',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'In Ordner einfügen';

  @override
  String get filesRename => 'Umbenennen';

  @override
  String get filesExtract => 'Entpacken';

  @override
  String get filesCompress => 'Als ZIP-Datei komprimieren';

  @override
  String get filesArchiveName => 'Archiv';

  @override
  String get filesMoveToTrash => 'In den Papierkorb verschieben';

  @override
  String get filesMoveToRecycleBin => 'In den Papierkorb verschieben';

  @override
  String get filesDeletePermanently => 'Endgültig löschen';

  @override
  String get filesDelete => 'Löschen';

  @override
  String get filesPinToSidebar => 'An Seitenleiste anheften';

  @override
  String get filesUnpinFromSidebar => 'Von Seitenleiste lösen';

  @override
  String get filesCopyPath => 'Pfad kopieren';

  @override
  String get filesProperties => 'Eigenschaften';

  @override
  String get filesContains => 'Inhalt';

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
      other: '$filesString Dateien',
      one: '1 Datei',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString Ordner',
      one: '1 Ordner',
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
      other: '$size ($bytesString Byte)',
      one: '$size (1 Byte)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside =>
      'Einige Ordner konnten nicht gelesen werden, es kann also mehr sein.';

  @override
  String get filesRestore => 'Wiederherstellen';

  @override
  String get filesEmptyTrash => 'Papierkorb leeren';

  @override
  String get filesRefresh => 'Aktualisieren';

  @override
  String get filesNewFolder => 'Neuer Ordner';

  @override
  String get filesNewFolderName => 'Neuer Ordner';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Neuer Ordner ($number)';
  }

  @override
  String get filesUndo => 'Rückgängig';

  @override
  String get filesUndoNewFolder => 'Neuen Ordner rückgängig machen';

  @override
  String get filesUndoRename => 'Umbenennen rückgängig machen';

  @override
  String get filesUndoTrash =>
      'Verschieben in den Papierkorb rückgängig machen';

  @override
  String get filesUndoMove => 'Verschieben rückgängig machen';

  @override
  String get filesUndoCopy => 'Kopieren rückgängig machen';

  @override
  String get filesUndoExtract => 'Entpacken rückgängig machen';

  @override
  String get filesUndoCompress => 'Komprimieren rückgängig machen';

  @override
  String filesUndoFailed(String problem) {
    return 'Diese Änderung lässt sich nicht mehr rückgängig machen. $problem';
  }

  @override
  String get filesSelectAll => 'Alle auswählen';

  @override
  String get filesViewList => 'Liste';

  @override
  String get filesViewGrid => 'Raster';

  @override
  String get filesViewDetails => 'Details';

  @override
  String get filesSortByName => 'Nach Name sortieren';

  @override
  String get filesSortByModified => 'Nach Änderungsdatum sortieren';

  @override
  String get filesSortBySize => 'Nach Größe sortieren';

  @override
  String get filesSortByType => 'Nach Typ sortieren';

  @override
  String get filesShowHidden => 'Versteckte Dateien anzeigen';

  @override
  String get filesHideHidden => 'Versteckte Dateien ausblenden';

  @override
  String get filesMoreActions => 'Weitere Aktionen';

  @override
  String get filesActions => 'Aktionen';

  @override
  String get filesSort => 'Sortieren';

  @override
  String get filesView => 'Ansicht';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Name';

  @override
  String get filesDateModified => 'Änderungsdatum';

  @override
  String get filesSize => 'Größe';

  @override
  String get filesType => 'Typ';

  @override
  String get filesClearSelection => 'Auswahl aufheben';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausgewählt',
      one: '1 ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Zugriff erlauben';

  @override
  String get filesReconnect => 'Neu verbinden';

  @override
  String filesRecycleOneTitle(String name) {
    return '„$name“ in den Papierkorb verschieben?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente in den Papierkorb verschieben?',
      one: '1 Element in den Papierkorb verschieben?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Du kannst sie aus dem Papierkorb wiederherstellen, aber nicht mit „Rückgängig“.';

  @override
  String filesDeleteOneTitle(String name) {
    return '„$name“ endgültig löschen?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente endgültig löschen?',
      one: '1 Element endgültig löschen?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Das kann nicht rückgängig gemacht werden.';

  @override
  String get filesDeleteForeverBody =>
      'Sie kommen nicht in den Papierkorb, und das kann nicht rückgängig gemacht werden.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Papierkorb von $place leeren?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Elemente werden endgültig gelöscht. Das kann nicht rückgängig gemacht werden.',
      one: '1 Element wird endgültig gelöscht. Das kann nicht rückgängig gemacht werden.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name ist zu groß für ein Hintergrundbild.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name kann nicht als Hintergrundbild verwendet werden.';
  }

  @override
  String filesNotFound(String location) {
    return '$location wurde nicht gefunden';
  }

  @override
  String get filesNoSources => 'Keine Dateien zum Anzeigen';

  @override
  String get filesNoSourcesBody => 'Dieser Desktop hat keine Dateiquellen.';

  @override
  String filesToday(String time) {
    return 'Heute $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Gestern $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '„$name“ existiert nicht mehr.';
  }

  @override
  String get filesProblemNotFoundItem => 'Dieses Element existiert nicht mehr.';

  @override
  String filesProblemExists(String name) {
    return 'Ein Element namens „$name“ ist bereits vorhanden.';
  }

  @override
  String get filesProblemExistsItem =>
      'Ein Element mit diesem Namen ist bereits vorhanden.';

  @override
  String get filesProblemDenied => 'Du hast hier keine Berechtigung dafür.';

  @override
  String get filesProblemNoSpace => 'Nicht genügend Speicherplatz.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'Nicht genügend Speicherplatz auf $place.';
  }

  @override
  String get filesProblemInvalidName =>
      'Dieser Name kann nicht verwendet werden.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '„$name“ kann nicht als Name verwendet werden. Vermeide \\ / : * ? \" < > | sowie einen Punkt oder ein Leerzeichen am Ende.';
  }

  @override
  String filesProblemBusy(String name) {
    return '„$name“ wird gerade verwendet. Schließe es und versuche es erneut.';
  }

  @override
  String get filesProblemBusyItem =>
      'Dieses Element wird gerade verwendet. Schließe es und versuche es erneut.';

  @override
  String get filesProblemUnsupported => 'Dieser Ort unterstützt das nicht.';

  @override
  String get filesProblemUnreadable =>
      'Diese Datei ist beschädigt oder so gepackt, dass sie sich hier nicht öffnen lässt.';

  @override
  String get filesProblemLocked => 'Diese ZIP-Datei hat ein Passwort.';

  @override
  String get filesProblemWrongPassword => 'Das Passwort stimmt nicht.';

  @override
  String filesPasswordTitle(String name) {
    return 'Passwort für „$name“';
  }

  @override
  String get filesPassword => 'Passwort';

  @override
  String get filesPasswordShow => 'Passwort anzeigen';

  @override
  String get filesPasswordHide => 'Passwort verbergen';

  @override
  String filesProblemDisconnected(String place) {
    return '$place ist nicht verbunden.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'Das Gerät ist nicht verbunden.';

  @override
  String get filesProblemCancelled => 'Angehalten.';

  @override
  String get filesProblemFailed =>
      'Etwas ist schiefgelaufen. Versuche es erneut.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': '„$name“ konnte nicht kopiert werden',
      'move': '„$name“ konnte nicht verschoben werden',
      'trash': '„$name“ konnte nicht in den Papierkorb verschoben werden',
      'delete': '„$name“ konnte nicht gelöscht werden',
      'restore': '„$name“ konnte nicht wiederhergestellt werden',
      'extract': '„$name“ konnte nicht entpackt werden',
      'compress': '„$name“ konnte nicht komprimiert werden',
      'other': '„$name“ konnte nicht abgeschlossen werden',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Die Elemente konnten nicht kopiert werden',
      'move': 'Die Elemente konnten nicht verschoben werden',
      'trash': 'Die Elemente konnten nicht in den Papierkorb verschoben werden',
      'delete': 'Die Elemente konnten nicht gelöscht werden',
      'restore': 'Die Elemente konnten nicht wiederhergestellt werden',
      'extract': 'Die Elemente konnten nicht entpackt werden',
      'compress': 'Die Elemente konnten nicht komprimiert werden',
      'other': 'Die Elemente konnten nicht abgeschlossen werden',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente konnten nicht kopiert werden',
      one: '1 Element konnte nicht kopiert werden',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente konnten nicht verschoben werden',
      one: '1 Element konnte nicht verschoben werden',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Elemente konnten nicht in den Papierkorb verschoben werden',
      one: '1 Element konnte nicht in den Papierkorb verschoben werden',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente konnten nicht gelöscht werden',
      one: '1 Element konnte nicht gelöscht werden',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente konnten nicht wiederhergestellt werden',
      one: '1 Element konnte nicht wiederhergestellt werden',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente konnten nicht entpackt werden',
      one: '1 Element konnte nicht entpackt werden',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente konnten nicht komprimiert werden',
      one: '1 Element konnte nicht komprimiert werden',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente fehlgeschlagen',
      one: '1 Element fehlgeschlagen',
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
    return 'Ein Ordner namens „$name“ ist hier bereits vorhanden';
  }

  @override
  String filesConflictItem(String name) {
    return 'Ein Element namens „$name“ ist hier bereits vorhanden';
  }

  @override
  String get filesConflictForAll => 'Für alle Konflikte übernehmen';

  @override
  String get filesSkip => 'Überspringen';

  @override
  String get filesKeepBoth => 'Beide behalten';

  @override
  String get filesMerge => 'Zusammenführen';

  @override
  String get filesReplace => 'Ersetzen';

  @override
  String get filesMergeHint =>
      'Beim Zusammenführen kommen die Elemente beider Ordner zusammen. Bei Dateien mit gleichem Namen wirst du einzeln gefragt.';

  @override
  String get filesReplaceHint =>
      'Beim Ersetzen wird das vorhandene Element nach Möglichkeit in den Papierkorb verschoben.';

  @override
  String get filesIncoming => 'Eingehend';

  @override
  String get filesIncomingNewer => 'Eingehend · neuer';

  @override
  String get filesAlreadyHere => 'Bereits hier';

  @override
  String get filesAlreadyHereNewer => 'Bereits hier · neuer';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '„$name“ wird kopiert',
      'copied': '„$name“ kopiert',
      'moving': '„$name“ wird verschoben',
      'moved': '„$name“ verschoben',
      'trashing': '„$name“ wird in den Papierkorb verschoben',
      'trashed': '„$name“ in den Papierkorb verschoben',
      'deleting': '„$name“ wird gelöscht',
      'deleted': '„$name“ gelöscht',
      'restoring': '„$name“ wird wiederhergestellt',
      'restored': '„$name“ wiederhergestellt',
      'extracting': '„$name“ wird entpackt',
      'extracted': '„$name“ entpackt',
      'compressing': '„$name“ wird komprimiert',
      'compressed': '„$name“ komprimiert',
      'other': '„$name“',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '„$name“ wird nach $target kopiert',
      'copied': '„$name“ nach $target kopiert',
      'moving': '„$name“ wird nach $target verschoben',
      'moved': '„$name“ nach $target verschoben',
      'other': '„$name“ → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente werden kopiert',
      one: '1 Element wird kopiert',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente kopiert',
      one: '1 Element kopiert',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente werden verschoben',
      one: '1 Element wird verschoben',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente verschoben',
      one: '1 Element verschoben',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente werden in den Papierkorb verschoben',
      one: '1 Element wird in den Papierkorb verschoben',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente in den Papierkorb verschoben',
      one: '1 Element in den Papierkorb verschoben',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente werden gelöscht',
      one: '1 Element wird gelöscht',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente gelöscht',
      one: '1 Element gelöscht',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente werden wiederhergestellt',
      one: '1 Element wird wiederhergestellt',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente wiederhergestellt',
      one: '1 Element wiederhergestellt',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente werden entpackt',
      one: '1 Element wird entpackt',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente entpackt',
      one: '1 Element entpackt',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente werden komprimiert',
      one: '1 Element wird komprimiert',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente komprimiert',
      one: '1 Element komprimiert',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente',
      one: '1 Element',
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
      other: '$count Elemente werden nach $target kopiert',
      one: '1 Element wird nach $target kopiert',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente nach $target kopiert',
      one: '1 Element nach $target kopiert',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente werden nach $target verschoben',
      one: '1 Element wird nach $target verschoben',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente nach $target verschoben',
      one: '1 Element nach $target verschoben',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente',
      one: '1 Element',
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
      other: '$selected von $count Elementen ausgewählt',
      one: '$selected von 1 Element ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente',
      one: '1 Element',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versteckt',
      one: '1 versteckt',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'gefiltert';

  @override
  String get filesSearching => 'Unterordner werden durchsucht …';

  @override
  String get filesSearchingStill => 'Unterordner werden durchsucht …';

  @override
  String get filesFoundMore => 'nur die ersten Treffer werden angezeigt';

  @override
  String get filesReadOnly => 'Schreibgeschützt';

  @override
  String get filesSomeFailed => 'Einige Elemente sind fehlgeschlagen';

  @override
  String get filesOperationsDone => 'Fertig';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Vorgänge',
      one: '1 Vorgang',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Dateivorgänge: $status';
  }

  @override
  String get filesOperations => 'Dateivorgänge';

  @override
  String get filesOperationsHeading => 'Vorgänge';

  @override
  String get filesClearFinished => 'Abgeschlossene entfernen';

  @override
  String filesProgressItems(int done, int total) {
    return '$done von $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done von $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nach $count Elementen angehalten',
      one: 'Nach 1 Element angehalten',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Abgeschlossen';

  @override
  String get filesStop => 'Stopp';

  @override
  String get filesShowDetails => 'Details';

  @override
  String get filesKindFolder => 'Ordner';

  @override
  String get filesKindFile => 'Datei';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': '$ext-Text',
      'code': '$ext-Quelldatei',
      'image': '$ext-Bild',
      'audio': '$ext-Audio',
      'video': '$ext-Video',
      'archive': '$ext-Archiv',
      'document': '$ext-Dokument',
      'other': '$ext-Datei',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Elementaktionen';

  @override
  String get filesFolderActions => 'Ordneraktionen';

  @override
  String filesNeedsPermission(String place) {
    return '$place braucht deine Erlaubnis';
  }

  @override
  String filesNotConnected(String place) {
    return '$place ist nicht verbunden';
  }

  @override
  String get filesAllowAccessHint =>
      'Erlaube den Zugriff, damit „Dateien“ die Dateien hier anzeigen und ändern kann.';

  @override
  String get filesReconnectHint =>
      'Verbinde neu, um die Dateien wieder zu sehen.';

  @override
  String get filesFix => 'Beheben';

  @override
  String get filesTryAgain => 'Erneut versuchen';

  @override
  String get filesNoPermissionFolder =>
      'Du hast keine Berechtigung, diesen Ordner zu öffnen';

  @override
  String get filesFolderGone => 'Dieser Ordner existiert nicht mehr';

  @override
  String get filesFolderGoneHint =>
      'Er wurde vielleicht verschoben, umbenannt oder gelöscht.';

  @override
  String get filesCantBrowse => 'Dieser Ort kann nicht durchsucht werden';

  @override
  String get filesCantOpenFolder =>
      'Dieser Ordner konnte nicht geöffnet werden';

  @override
  String get filesCantOpenFolderHint =>
      'Prüfe, ob er noch verfügbar ist, und versuche es dann erneut.';

  @override
  String get filesGoBack => 'Zurück';

  @override
  String filesGoTo(String place) {
    return 'Zu $place wechseln';
  }

  @override
  String get filesTrashEmpty => 'Der Papierkorb ist leer';

  @override
  String get filesTrashEmptyHint =>
      'Elemente, die du in den Papierkorb verschiebst, bleiben hier, bis du ihn leerst.';

  @override
  String filesNoMatches(String filter) {
    return 'Nichts passt zu „$filter“';
  }

  @override
  String get filesFolderEmpty => 'Dieser Ordner ist leer';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versteckte Elemente werden nicht angezeigt.',
      one: '1 verstecktes Element wird nicht angezeigt.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, aufsteigend sortiert';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, absteigend sortiert';
  }

  @override
  String get filesColumnFrom => 'Ursprung';

  @override
  String get filesColumnDeleted => 'Gelöscht';

  @override
  String get filesItemCut => 'ausgeschnitten';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, gelöscht aus $place';
  }

  @override
  String get filesTrash => 'Papierkorb';

  @override
  String filesFilterNamed(String folder) {
    return '$folder durchsuchen';
  }

  @override
  String get filesCloseFilter => 'Suche schließen';

  @override
  String get filesHideSidebar => 'Seitenleiste ausblenden';

  @override
  String get filesShowSidebar => 'Seitenleiste einblenden';

  @override
  String get filesLocation => 'Ort';

  @override
  String get filesEditLocation => 'Ort bearbeiten';

  @override
  String filesFoldersIn(String folder) {
    return 'Ordner in $folder';
  }

  @override
  String get filesCantList =>
      'Inhalt dieses Ordners konnte nicht gelesen werden';

  @override
  String get filesNoFoldersInside => 'Keine Unterordner';

  @override
  String get filesNoMatchingFolders => 'Keine passenden Ordner';

  @override
  String get filesFilterFolders => 'Ordner filtern';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Andere schließen';

  @override
  String get filesCloseTabsRight => 'Tabs rechts schließen';

  @override
  String get filesCloseAllTabs => 'Alle schließen';

  @override
  String get filesCloseThisTab => 'Diesen Tab schließen';

  @override
  String get filesTab => 'Tab';

  @override
  String get filesTabs => 'Tabs';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tabs',
      one: '1 Tab',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, Tab $number von $total';
  }

  @override
  String get filesPlaces => 'Orte';

  @override
  String filesPreviewOf(String name) {
    return 'Vorschau von $name';
  }

  @override
  String get filesClosePreview => 'Vorschau schließen';

  @override
  String filesModifiedAt(String date) {
    return 'Geändert $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Die ersten $size werden angezeigt.';
  }

  @override
  String get filesEditCopy => 'Kopie bearbeiten';

  @override
  String get filesCantPreview => 'Keine Vorschau für diese Datei';

  @override
  String get filesCantShowImage => 'Dieses Bild kann nicht angezeigt werden';

  @override
  String get filesPlaceHome => 'Persönlicher Ordner';

  @override
  String get filesPlaceDesktop => 'Desktop';

  @override
  String get filesPlaceDocuments => 'Dokumente';

  @override
  String get filesPlaceDownloads => 'Downloads';

  @override
  String get filesPlacePictures => 'Bilder';

  @override
  String get filesPlaceMusic => 'Musik';

  @override
  String get filesPlaceVideos => 'Videos';

  @override
  String get filesPlace => 'Ort';

  @override
  String get filesMoveUp => 'Nach oben';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, eingeklappt';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, ausgeklappt';
  }

  @override
  String get filesClosePlaces => 'Orte schließen';

  @override
  String get filesPinned => 'Angeheftet';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place braucht deine Erlaubnis, bevor „Dateien“ es anzeigen kann.';
  }

  @override
  String get filesAllFiles => 'Alle Dateien';

  @override
  String get filesCantOpenRetry =>
      'Dieser Ordner konnte nicht geöffnet werden. Erneut versuchen';

  @override
  String get filesCantOpenShort => 'Öffnen fehlgeschlagen';

  @override
  String get filesDriveLocal => 'Lokaler Datenträger';

  @override
  String get filesDriveUsb => 'USB-Laufwerk';

  @override
  String get filesDriveNetwork => 'Netzlaufwerk';

  @override
  String get filesDriveDisc => 'Optisches Laufwerk';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
