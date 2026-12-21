// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class DesktopLocalizationsDe extends DesktopLocalizations {
  DesktopLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appOpen => 'Öffnen';

  @override
  String get appOpenNewWindow => 'Neues Fenster öffnen';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Fenster $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Maximieren';

  @override
  String get windowClose => 'Schließen';

  @override
  String get windowMenu => 'Fenstermenü';

  @override
  String get windowSnapLeft => 'Links andocken';

  @override
  String get windowSnapRight => 'Rechts andocken';

  @override
  String windowOpening(String app) {
    return '$app wird geöffnet';
  }

  @override
  String get windowAccessDenied => 'Zugriff verweigert';

  @override
  String get windowDisconnected => 'Verbindung getrennt';

  @override
  String get windowLaunchFailed => 'App konnte nicht gestartet werden';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get snapLeftHalf => 'Linke Hälfte';

  @override
  String get snapRightHalf => 'Rechte Hälfte';

  @override
  String get snapTopLeft => 'Oben links';

  @override
  String get snapTopRight => 'Oben rechts';

  @override
  String get snapBottomLeft => 'Unten links';

  @override
  String get snapBottomRight => 'Unten rechts';

  @override
  String get dockShow => 'Dock einblenden';

  @override
  String get dockPin => 'Im Dock anheften';

  @override
  String get dockUnpin => 'Vom Dock lösen';

  @override
  String get launcherShow => 'App-Starter anzeigen';

  @override
  String get launcherClose => 'App-Starter schließen';

  @override
  String get desktop => 'Desktop';

  @override
  String get desktopMenu => 'Desktopmenü';

  @override
  String get desktopSettings => 'Einstellungen';

  @override
  String get desktopLightTheme => 'Helles Design verwenden';

  @override
  String get desktopDarkTheme => 'Dunkles Design verwenden';

  @override
  String get desktopSideBySide => 'Nebeneinander anordnen';

  @override
  String get desktopMinimizeAll => 'Alle minimieren';

  @override
  String desktopNumber(int number) {
    return 'Desktop $number';
  }

  @override
  String get desktopIconAdd => 'Zum Desktop hinzufügen';

  @override
  String get desktopIconRemove => 'Vom Desktop entfernen';

  @override
  String get desktopIconsSmall => 'Kleine Symbole';

  @override
  String get desktopIconsMedium => 'Mittelgroße Symbole';

  @override
  String get desktopIconsLarge => 'Große Symbole';

  @override
  String get desktopRefresh => 'Aktualisieren';

  @override
  String get desktopView => 'Ansicht';

  @override
  String get desktopArrange => 'Anordnen';

  @override
  String get desktops => 'Desktops';

  @override
  String desktopPosition(int number, int total) {
    return 'Desktop $number von $total';
  }

  @override
  String get desktopNew => 'Neuer Desktop';

  @override
  String desktopClose(int number) {
    return 'Desktop $number schließen';
  }

  @override
  String get windowMoveToNewDesktop => 'Auf einen neuen Desktop verschieben';

  @override
  String get windowSnap => 'Andocken';

  @override
  String get windowMoveTo => 'Verschieben nach';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => 'Standard';

  @override
  String get shortcutsProfileNavigation => 'Navigation';

  @override
  String get shortcutsShowLauncher => 'App-Starter anzeigen';

  @override
  String get shortcutsShowNotifications => 'Benachrichtigungen anzeigen';

  @override
  String get shortcutsNextWindow => 'Nächstes Fenster';

  @override
  String get shortcutsPreviousWindow => 'Vorheriges Fenster';

  @override
  String get shortcutsCloseWindow => 'Fenster schließen';

  @override
  String get shortcutsMinimizeWindow => 'Fenster minimieren';

  @override
  String get shortcutsToggleMaximize => 'Maximieren ein/aus';

  @override
  String get shortcutsRestoreWindow => 'Fenster wiederherstellen';

  @override
  String get shortcutsSnapLeft => 'Links andocken';

  @override
  String get shortcutsSnapRight => 'Rechts andocken';

  @override
  String get shortcutsSnapTopLeft => 'Oben links andocken';

  @override
  String get shortcutsSnapTopRight => 'Oben rechts andocken';

  @override
  String get shortcutsSnapBottomLeft => 'Unten links andocken';

  @override
  String get shortcutsSnapBottomRight => 'Unten rechts andocken';

  @override
  String get shortcutsOpenSettings => 'Einstellungen öffnen';

  @override
  String get shortcutsPreviousDesktop => 'Vorheriger Desktop';

  @override
  String get shortcutsNextDesktop => 'Nächster Desktop';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Fenster auf vorherigen Desktop verschieben';

  @override
  String get shortcutsMoveToNextDesktop =>
      'Fenster auf nächsten Desktop verschieben';

  @override
  String get shortcutsUnassigned => 'Nicht zugewiesen';

  @override
  String get shortcutsReserved =>
      'Reserviertes Tastenkürzel. Wähle eine andere Kombination.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Bereits belegt durch $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Zum Rand verkleinern';

  @override
  String get prefsDockHide => 'Ausblenden, bis der Zeiger den Rand erreicht';

  @override
  String get prefsDockOverlap => 'Fenster dürfen es überdecken';

  @override
  String get prefsDockDocked => 'Angedockt lassen';

  @override
  String get prefsEdgeBottom => 'Unten';

  @override
  String get prefsEdgeLeft => 'Links';

  @override
  String get prefsEdgeRight => 'Rechts';

  @override
  String get prefsDockedFit => 'An Symbole anpassen';

  @override
  String get prefsDockedFull => 'Ganze Länge des Rands';

  @override
  String get prefsWallpaperFill => 'Füllen';

  @override
  String get prefsWallpaperFit => 'Anpassen';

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
  String get filesFilterFolder => 'Diesen Ordner filtern';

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
      other: '$count Elemente fehlgeschlagen',
      one: '1 Element fehlgeschlagen',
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
      other: '$count Elemente',
      one: '1 Element',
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
    return '$folder filtern';
  }

  @override
  String get filesCloseFilter => 'Filter schließen';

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
  String get editorQuickNote => 'Schnelle Notiz';

  @override
  String get editorUndo => 'Rückgängig';

  @override
  String get editorRedo => 'Wiederholen';

  @override
  String get editorTextSize => 'Textgröße';

  @override
  String get editorSizeSmall => 'Klein';

  @override
  String get editorSizeDefault => 'Standard';

  @override
  String get editorSizeLarge => 'Groß';

  @override
  String get editorSizeExtraLarge => 'Sehr groß';

  @override
  String get editorNewNote => 'Neue Notiz';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wörter',
      one: '1 Wort',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeichen',
      one: '1 Zeichen',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'Nur im Speicher';

  @override
  String get editorInMemoryHint =>
      'Wenn du dieses Fenster schließt, wird der Entwurf verworfen.';

  @override
  String get editorHint => 'Schreib los…';

  @override
  String get settingsAppearance => 'Darstellung';

  @override
  String get settingsDockWindows => 'Dock & Fenster';

  @override
  String get settingsShortcuts => 'Tastenkürzel';

  @override
  String get settingsLanguageKeywords => 'übersetzen übersetzung';

  @override
  String get settingsModifiedKeyword => 'geändert';

  @override
  String get settingsTheme => 'Design';

  @override
  String get settingsThemeKeywords =>
      'dunkel hell modus farbe erscheinungsbild automatisch system';

  @override
  String get prefsThemeAutomatic => 'Automatisch';

  @override
  String get prefsThemeLight => 'Hell';

  @override
  String get prefsThemeDark => 'Dunkel';

  @override
  String get settingsAccentColor => 'Akzentfarbe';

  @override
  String get settingsAccentColorKeywords => 'hervorhebung';

  @override
  String get settingsWallpaper => 'Hintergrundbild';

  @override
  String get settingsWallpaperKeywords =>
      'hintergrund bild foto eigenes füllen anpassen';

  @override
  String get settingsTransparency => 'Transparenz';

  @override
  String get settingsTransparencyKeywords => 'unschärfe milchglas glas';

  @override
  String get settingsGlassWindows => 'Glasfenster';

  @override
  String get settingsGlassWindowsKeywords =>
      'flüssiges glas transparent titelleiste unschärfe';

  @override
  String get settingsIslands => 'Inseln';

  @override
  String get settingsIslandsKeywords =>
      'abgerundet bereiche karten abstände layout';

  @override
  String get settingsCornerRadius => 'Eckenradius';

  @override
  String get settingsCornerRadiusKeywords => 'abgerundete ecken fenster';

  @override
  String get settingsSpacing => 'Abstand';

  @override
  String get settingsSpacingKeywords => 'lücke zwischen inseln innenabstand';

  @override
  String get settingsReduceMotion => 'Bewegung reduzieren';

  @override
  String get settingsReduceMotionKeywords =>
      'animationen deaktivieren barrierefreiheit';

  @override
  String get shortcutsSectionDesktop => 'Desktop';

  @override
  String get shortcutsSectionWindows => 'Fenster';

  @override
  String get shortcutsSectionSnap => 'Andocken';

  @override
  String get shortcutsSectionDesktops => 'Virtuelle Desktops';

  @override
  String get shortcutsShowOverview => 'Aktive Anwendungen anzeigen';

  @override
  String get overview => 'Aktive Anwendungen';

  @override
  String get overviewClose => 'Aktive Anwendungen schließen';

  @override
  String get overviewEmpty => 'Keine Fenster auf diesem Desktop';

  @override
  String get settingsTouchMode => 'Touch-Modus';

  @override
  String get settingsTouchModeKeywords =>
      'touchscreen finger tablet größere tasten titelleiste';

  @override
  String get settingsShowClock => 'Uhr anzeigen';

  @override
  String get settingsShowClockKeywords => 'datum uhrzeit';

  @override
  String get settingsDesktopBadge => 'Desktopnamen beim Wechseln zeigen';

  @override
  String get settingsDesktopBadgeKeywords => 'virtuelle Desktops Anzeige';

  @override
  String get settingsDesktopIcons => 'Desktopsymbole zeigen';

  @override
  String get settingsDesktopIconsKeywords => 'Apps Verknüpfungen';

  @override
  String get desktopWidgets => 'Widgets';

  @override
  String get widgetMediaControls => 'Mediensteuerung';

  @override
  String get widgetClock => 'Uhr';

  @override
  String get widgetCalendar => 'Kalender';

  @override
  String get widgetBattery => 'Akku';

  @override
  String get widgetNothingPlaying => 'Es wird nichts abgespielt';

  @override
  String get widgetRemove => 'Widget entfernen';

  @override
  String get settingsMediaWidget => 'Mediensteuerung anzeigen';

  @override
  String get settingsMediaWidgetKeywords => 'Musik Lied Player Wiedergabe';

  @override
  String get settingsDesktopIconSize => 'Größe der Desktopsymbole';

  @override
  String get settingsDesktopIconSizeKeywords => 'größer kleiner';

  @override
  String get settingsDockBehavior => 'Wenn Fenster das Dock verdecken';

  @override
  String get settingsDockBehaviorKeywords =>
      'automatisch ausblenden taskleiste';

  @override
  String get settingsDockActiveOnly => 'Nur für das aktive Fenster';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock verdecken fokussiert';

  @override
  String get settingsDockEdge => 'Rand für das Dock';

  @override
  String get settingsDockEdgeKeywords => 'position';

  @override
  String get settingsDockSize => 'Dock-Größe';

  @override
  String get settingsDockSizeKeywords => 'symbole größer kleiner';

  @override
  String get settingsIndicator => 'Markierung geöffneter Apps';

  @override
  String get settingsIndicatorKeywords =>
      'indikator punkt balken laufend aktiv app breite länge';

  @override
  String get settingsIndicatorDot => 'Punkt';

  @override
  String get settingsDockedSize => 'Symbolgröße angedockt';

  @override
  String get settingsDockedSizeKeywords => 'leiste klein';

  @override
  String get settingsDockedStyle => 'Stil angedockt';

  @override
  String get settingsDockedStyleKeywords => 'leiste länge';

  @override
  String get settingsMagnify => 'Beim Darüberfahren vergrößern';

  @override
  String get settingsMagnifyKeywords => 'dock zoom vergrößern symbole';

  @override
  String get settingsSingleClick => 'Dateien mit einem Klick öffnen';

  @override
  String get settingsSingleClickKeywords =>
      'einfachklick doppelklick explorer ordner tippen';

  @override
  String get settingsExpandOnGo =>
      'Ordner beim Navigieren in der Seitenleiste aufklappen';

  @override
  String get settingsExpandOnGoKeywords =>
      'aufklappen baum seitenleiste ordner klicken navigieren';

  @override
  String get settingsEdgeSnap => 'An Bildschirmrändern andocken';

  @override
  String get settingsEdgeSnapKeywords => 'kacheln ziehen ecken';

  @override
  String get settingsLayout => 'Layout';

  @override
  String get settingsLayoutKeywords =>
      'speichern wiederherstellen fensterpositionen';

  @override
  String get settingsRestoreOnStart => 'Gespeichertes Layout beim Start öffnen';

  @override
  String get settingsRestoreOnStartKeywords =>
      'beim start wiederherstellen fortsetzen';

  @override
  String get settingsPinnedApps => 'Angeheftete Apps';

  @override
  String get settingsPinnedAppsKeywords => 'anheften lösen taskleiste';

  @override
  String get settingsChooseSection => 'Bereich wählen';

  @override
  String get settingsSearch => 'Einstellungen durchsuchen';

  @override
  String get settingsNoMatches => 'Keine passenden Einstellungen';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ergebnisse',
      one: '1 Ergebnis',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => 'Geändert · Zum Zurücksetzen auswählen';

  @override
  String settingsResetToDefault(String setting) {
    return '$setting auf Standard zurücksetzen';
  }

  @override
  String get settingsReset => 'Zurücksetzen';

  @override
  String settingsResetPage(String page) {
    return '$page zurücksetzen';
  }

  @override
  String settingsResetPageTitle(String page) {
    return '$page zurücksetzen?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Stellt den Standardwert für $setting wieder her.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Stellt die Standardwerte für die $count Einstellungen wieder her, die du auf dieser Seite geändert hast.',
      one: 'Stellt den Standardwert für die Einstellung wieder her, die du auf dieser Seite geändert hast.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Layout gespeichert';

  @override
  String get settingsLayoutNotSaved => 'Layout konnte nicht gespeichert werden';

  @override
  String get settingsLayoutRestored => 'Layout wiederhergestellt';

  @override
  String get settingsLayoutNotRestored =>
      'Layout konnte nicht wiederhergestellt werden';

  @override
  String get settingsLayoutUnreadable =>
      'Layout konnte nicht gelesen werden. Wähle „Layout wiederherstellen“, um es erneut zu versuchen.';

  @override
  String get settingsWindowLayout => 'Fensterlayout';

  @override
  String get settingsLayoutHint =>
      'Speichert geöffnete Apps und Fensterpositionen. Entwürfe bleiben im Speicher.';

  @override
  String get settingsSaveLayout => 'Layout speichern';

  @override
  String get settingsRestoreLayout => 'Layout wiederherstellen';

  @override
  String get settingsPictureUnusable =>
      'Dieses Bild kann nicht verwendet werden.';

  @override
  String get settingsChooseAnother => 'Anderes wählen';

  @override
  String get settingsRemovePicture => 'Bild entfernen';

  @override
  String get settingsPictureHint =>
      'Um ein Bild zu verwenden, öffne es in „Dateien“ und wähle „Als Hintergrundbild festlegen“.';

  @override
  String get settingsChoosePicture => 'Bild auswählen';

  @override
  String get settingsPicture => 'Bild';

  @override
  String get settingsPictureMore => 'Bild…';

  @override
  String get shortcutsConflicts => 'Konflikte';

  @override
  String get shortcutsConflictsKeywords =>
      'tastenkürzel tastatur tastenbelegung konflikt konflikte';

  @override
  String get shortcutsKeyboard => 'Tastatur';

  @override
  String get shortcutsKeyboardKeywords =>
      'tastenbelegung profil standard navigation vorlage';

  @override
  String get shortcutsCommandKeywords => 'tastatur tastenbelegung';

  @override
  String get shortcutsCustomKeyword => 'benutzerdefiniert';

  @override
  String get shortcutsReset => 'Tastenkürzel zurücksetzen';

  @override
  String get shortcutsResetKeywords => 'tastatur tastenbelegung standard';

  @override
  String get shortcutsProfile => 'Tastenbelegung';

  @override
  String get shortcutsStandardHint =>
      'Verwende Buchstaben und Zahlen. Wähle einen Befehl, um ihn zu bearbeiten.';

  @override
  String get shortcutsNavigationHint =>
      'Verwende die Pfeiltasten zum Andocken und Bild auf oder Bild ab zum Wechseln.';

  @override
  String get shortcutsPromptDesktop =>
      'Drücke ein Tastenkürzel mit Strg oder Alt oder eine Funktionstaste, oder wähle unten eines aus.';

  @override
  String get shortcutsPromptApp =>
      'Drücke ein Tastenkürzel oder wähle unten eines aus.';

  @override
  String get shortcutsPromptMany =>
      'Drücke ein Tastenkürzel. „Übernehmen“ macht es zum einzigen, „Hinzufügen“ behält die anderen.';

  @override
  String get shortcutsEditCustom => 'Eigenes Tastenkürzel bearbeiten';

  @override
  String get shortcutsEdit => 'Tastenkürzel bearbeiten';

  @override
  String get shortcutsResetTitle => 'Tastenkürzel zurücksetzen?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Entfernt deine Änderungen am Profil $profile und an den App-Tastenkürzeln. Andere Profile behalten ihre Tastenkürzel.';
  }

  @override
  String get shortcutsAdd => 'Hinzufügen';

  @override
  String get shortcutsApply => 'Übernehmen';

  @override
  String get shortcutsMoveHere => 'Hierher verschieben';

  @override
  String get shortcutsChoose => 'Tastenkürzel wählen';

  @override
  String get shortcutsUnassign => 'Zuweisung aufheben';

  @override
  String get shortcutsUseDefault => 'Standard verwenden';

  @override
  String shortcutsRemove(String keys) {
    return '$keys entfernen';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tastenkürzel lösen mehrere Befehle aus',
      one: 'Ein Tastenkürzel löst zwei Befehle aus',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Ändern';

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
