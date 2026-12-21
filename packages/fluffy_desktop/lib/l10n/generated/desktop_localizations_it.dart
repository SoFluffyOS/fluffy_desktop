// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class DesktopLocalizationsIt extends DesktopLocalizations {
  DesktopLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appOpen => 'Apri';

  @override
  String get appOpenNewWindow => 'Apri nuova finestra';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Finestra $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Ingrandisci';

  @override
  String get windowClose => 'Chiudi';

  @override
  String get windowMenu => 'Menu finestra';

  @override
  String get windowSnapLeft => 'Ancora a sinistra';

  @override
  String get windowSnapRight => 'Ancora a destra';

  @override
  String windowOpening(String app) {
    return 'Apertura di $app';
  }

  @override
  String get windowAccessDenied => 'Accesso negato';

  @override
  String get windowDisconnected => 'Disconnesso';

  @override
  String get windowLaunchFailed => 'Impossibile avviare l’app';

  @override
  String get retry => 'Riprova';

  @override
  String get snapLeftHalf => 'Metà sinistra';

  @override
  String get snapRightHalf => 'Metà destra';

  @override
  String get snapTopLeft => 'In alto a sinistra';

  @override
  String get snapTopRight => 'In alto a destra';

  @override
  String get snapBottomLeft => 'In basso a sinistra';

  @override
  String get snapBottomRight => 'In basso a destra';

  @override
  String get dockShow => 'Mostra il Dock';

  @override
  String get dockPin => 'Fissa nel Dock';

  @override
  String get dockUnpin => 'Rimuovi dal Dock';

  @override
  String get launcherShow => 'Mostra Avvio app';

  @override
  String get launcherClose => 'Chiudi Avvio app';

  @override
  String get desktop => 'Desktop';

  @override
  String get desktopMenu => 'Menu desktop';

  @override
  String get desktopSettings => 'Impostazioni';

  @override
  String get desktopLightTheme => 'Usa tema chiaro';

  @override
  String get desktopDarkTheme => 'Usa tema scuro';

  @override
  String get desktopSideBySide => 'Affianca';

  @override
  String get desktopMinimizeAll => 'Riduci tutto a icona';

  @override
  String desktopNumber(int number) {
    return 'Desktop $number';
  }

  @override
  String get desktopIconAdd => 'Aggiungi al desktop';

  @override
  String get desktopIconRemove => 'Rimuovi dal desktop';

  @override
  String get desktopIconsSmall => 'Icone piccole';

  @override
  String get desktopIconsMedium => 'Icone medie';

  @override
  String get desktopIconsLarge => 'Icone grandi';

  @override
  String get desktopRefresh => 'Aggiorna';

  @override
  String get desktopView => 'Visualizza';

  @override
  String get desktopArrange => 'Disponi';

  @override
  String get desktops => 'Desktop';

  @override
  String desktopPosition(int number, int total) {
    return 'Desktop $number di $total';
  }

  @override
  String get desktopNew => 'Nuovo desktop';

  @override
  String desktopClose(int number) {
    return 'Chiudi desktop $number';
  }

  @override
  String get windowMoveToNewDesktop => 'Sposta su un nuovo desktop';

  @override
  String get windowSnap => 'Aggancia';

  @override
  String get windowMoveTo => 'Sposta in';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageSystem => 'Sistema';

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
  String get shortcutsProfileNavigation => 'Navigazione';

  @override
  String get shortcutsShowLauncher => 'Mostra Avvio app';

  @override
  String get shortcutsShowNotifications => 'Mostra notifiche';

  @override
  String get shortcutsNextWindow => 'Finestra successiva';

  @override
  String get shortcutsPreviousWindow => 'Finestra precedente';

  @override
  String get shortcutsCloseWindow => 'Chiudi finestra';

  @override
  String get shortcutsMinimizeWindow => 'Riduci finestra a icona';

  @override
  String get shortcutsToggleMaximize => 'Ingrandisci o ripristina';

  @override
  String get shortcutsRestoreWindow => 'Ripristina finestra';

  @override
  String get shortcutsSnapLeft => 'Ancora a sinistra';

  @override
  String get shortcutsSnapRight => 'Ancora a destra';

  @override
  String get shortcutsSnapTopLeft => 'Ancora in alto a sinistra';

  @override
  String get shortcutsSnapTopRight => 'Ancora in alto a destra';

  @override
  String get shortcutsSnapBottomLeft => 'Ancora in basso a sinistra';

  @override
  String get shortcutsSnapBottomRight => 'Ancora in basso a destra';

  @override
  String get shortcutsOpenSettings => 'Apri Impostazioni';

  @override
  String get shortcutsPreviousDesktop => 'Desktop precedente';

  @override
  String get shortcutsNextDesktop => 'Desktop successivo';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Sposta finestra sul desktop precedente';

  @override
  String get shortcutsMoveToNextDesktop =>
      'Sposta finestra sul desktop successivo';

  @override
  String get shortcutsUnassigned => 'Non assegnata';

  @override
  String get shortcutsReserved =>
      'Scorciatoia riservata. Scegli un’altra combinazione.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Già usata da $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Riduci verso il bordo';

  @override
  String get prefsDockHide =>
      'Nascondi finché il puntatore non raggiunge il bordo';

  @override
  String get prefsDockOverlap => 'Lascia che le finestre lo coprano';

  @override
  String get prefsDockDocked => 'Mantienilo ancorato';

  @override
  String get prefsEdgeBottom => 'In basso';

  @override
  String get prefsEdgeLeft => 'A sinistra';

  @override
  String get prefsEdgeRight => 'A destra';

  @override
  String get prefsDockedFit => 'Adatta alle icone';

  @override
  String get prefsDockedFull => 'Tutta la lunghezza del bordo';

  @override
  String get prefsWallpaperFill => 'Riempi';

  @override
  String get prefsWallpaperFit => 'Adatta';

  @override
  String get filesTitle => 'File';

  @override
  String get filesNewTab => 'Nuova scheda';

  @override
  String get filesCloseTab => 'Chiudi scheda';

  @override
  String get filesReopenTab => 'Riapri scheda chiusa';

  @override
  String get filesNextTab => 'Scheda successiva';

  @override
  String get filesPreviousTab => 'Scheda precedente';

  @override
  String get filesOpenFolderInNewTab => 'Apri cartella in una nuova scheda';

  @override
  String get filesFilterFolder => 'Filtra questa cartella';

  @override
  String get filesTypeLocation => 'Digita un percorso';

  @override
  String get filesBack => 'Indietro';

  @override
  String get filesForward => 'Avanti';

  @override
  String get filesUpOneLevel => 'Livello superiore';

  @override
  String get filesOpen => 'Apri';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apri in nuove schede',
      one: 'Apri in una nuova scheda',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Anteprima';

  @override
  String get filesSetAsWallpaper => 'Imposta come sfondo';

  @override
  String get filesCut => 'Taglia';

  @override
  String get filesCopy => 'Copia';

  @override
  String get filesPaste => 'Incolla';

  @override
  String filesPasteNamed(String name) {
    return 'Incolla «$name»';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Incolla $count elementi',
      one: 'Incolla 1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Incolla nella cartella';

  @override
  String get filesRename => 'Rinomina';

  @override
  String get filesMoveToTrash => 'Sposta nel cestino';

  @override
  String get filesMoveToRecycleBin => 'Sposta nel Cestino';

  @override
  String get filesDeletePermanently => 'Elimina definitivamente';

  @override
  String get filesDelete => 'Elimina';

  @override
  String get filesPinToSidebar => 'Fissa nella barra laterale';

  @override
  String get filesUnpinFromSidebar => 'Rimuovi dalla barra laterale';

  @override
  String get filesCopyPath => 'Copia percorso';

  @override
  String get filesRestore => 'Ripristina';

  @override
  String get filesEmptyTrash => 'Svuota cestino';

  @override
  String get filesRefresh => 'Aggiorna';

  @override
  String get filesNewFolder => 'Nuova cartella';

  @override
  String get filesNewFolderName => 'Nuova cartella';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Nuova cartella ($number)';
  }

  @override
  String get filesUndo => 'Annulla';

  @override
  String get filesUndoNewFolder => 'Annulla nuova cartella';

  @override
  String get filesUndoRename => 'Annulla rinomina';

  @override
  String get filesUndoTrash => 'Annulla spostamento nel cestino';

  @override
  String get filesUndoMove => 'Annulla spostamento';

  @override
  String get filesUndoCopy => 'Annulla copia';

  @override
  String filesUndoFailed(String problem) {
    return 'Non è più possibile annullare questa modifica. $problem';
  }

  @override
  String get filesSelectAll => 'Seleziona tutto';

  @override
  String get filesViewList => 'Elenco';

  @override
  String get filesViewGrid => 'Griglia';

  @override
  String get filesViewDetails => 'Dettagli';

  @override
  String get filesSortByName => 'Ordina per nome';

  @override
  String get filesSortByModified => 'Ordina per data di modifica';

  @override
  String get filesSortBySize => 'Ordina per dimensione';

  @override
  String get filesSortByType => 'Ordina per tipo';

  @override
  String get filesShowHidden => 'Mostra file nascosti';

  @override
  String get filesHideHidden => 'Nascondi file nascosti';

  @override
  String get filesMoreActions => 'Altre azioni';

  @override
  String get filesActions => 'Azioni';

  @override
  String get filesSort => 'Ordina';

  @override
  String get filesView => 'Visualizza';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Nome';

  @override
  String get filesDateModified => 'Data di modifica';

  @override
  String get filesSize => 'Dimensione';

  @override
  String get filesType => 'Tipo';

  @override
  String get filesClearSelection => 'Deseleziona';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selezionati',
      one: '1 selezionato',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Consenti accesso';

  @override
  String get filesReconnect => 'Riconnetti';

  @override
  String filesRecycleOneTitle(String name) {
    return 'Spostare «$name» nel Cestino?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spostare $count elementi nel Cestino?',
      one: 'Spostare 1 elemento nel Cestino?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Puoi ripristinarli dal Cestino, ma non con Annulla.';

  @override
  String filesDeleteOneTitle(String name) {
    return 'Eliminare definitivamente «$name»?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminare definitivamente $count elementi?',
      one: 'Eliminare definitivamente 1 elemento?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'L’operazione non può essere annullata.';

  @override
  String get filesDeleteForeverBody =>
      'Non finiranno nel cestino e l’operazione non può essere annullata.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Svuotare il cestino di $place?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementi verranno eliminati definitivamente. L’operazione non può essere annullata.',
      one: '1 elemento verrà eliminato definitivamente. L’operazione non può essere annullata.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name è troppo grande per essere usato come sfondo.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name non può essere usato come sfondo.';
  }

  @override
  String filesNotFound(String location) {
    return 'Impossibile trovare $location';
  }

  @override
  String get filesNoSources => 'Nessun file da mostrare';

  @override
  String get filesNoSourcesBody => 'Questo desktop non ha sorgenti di file.';

  @override
  String filesToday(String time) {
    return 'Oggi $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Ieri $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '«$name» non esiste più.';
  }

  @override
  String get filesProblemNotFoundItem => 'Questo elemento non esiste più.';

  @override
  String filesProblemExists(String name) {
    return 'Esiste già un elemento chiamato «$name».';
  }

  @override
  String get filesProblemExistsItem =>
      'Esiste già un elemento con questo nome.';

  @override
  String get filesProblemDenied => 'Non hai l’autorizzazione per farlo qui.';

  @override
  String get filesProblemNoSpace => 'Spazio insufficiente.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'Spazio insufficiente su $place.';
  }

  @override
  String get filesProblemInvalidName => 'Questo nome non può essere usato.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '«$name» non può essere usato come nome. Evita \\ / : * ? \" < > | e un punto o uno spazio alla fine.';
  }

  @override
  String filesProblemBusy(String name) {
    return '«$name» è in uso. Chiudilo e riprova.';
  }

  @override
  String get filesProblemBusyItem =>
      'Questo elemento è in uso. Chiudilo e riprova.';

  @override
  String get filesProblemUnsupported => 'Questa posizione non lo supporta.';

  @override
  String filesProblemDisconnected(String place) {
    return '$place non è connesso.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'Il dispositivo non è connesso.';

  @override
  String get filesProblemCancelled => 'Interrotto.';

  @override
  String get filesProblemFailed => 'Si è verificato un problema. Riprova.';

  @override
  String get cancel => 'Annulla';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Impossibile copiare «$name»',
      'move': 'Impossibile spostare «$name»',
      'trash': 'Impossibile spostare «$name» nel cestino',
      'delete': 'Impossibile eliminare «$name»',
      'restore': 'Impossibile ripristinare «$name»',
      'other': 'Impossibile completare l’operazione su «$name»',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Impossibile copiare gli elementi',
      'move': 'Impossibile spostare gli elementi',
      'trash': 'Impossibile spostare gli elementi nel cestino',
      'delete': 'Impossibile eliminare gli elementi',
      'restore': 'Impossibile ripristinare gli elementi',
      'other': 'Impossibile completare l’operazione sugli elementi',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile copiare $count elementi',
      one: 'Impossibile copiare 1 elemento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile spostare $count elementi',
      one: 'Impossibile spostare 1 elemento',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile spostare $count elementi nel cestino',
      one: 'Impossibile spostare 1 elemento nel cestino',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile eliminare $count elementi',
      one: 'Impossibile eliminare 1 elemento',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile ripristinare $count elementi',
      one: 'Impossibile ripristinare 1 elemento',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi non riusciti',
      one: '1 elemento non riuscito',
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
    return 'Qui esiste già una cartella chiamata «$name»';
  }

  @override
  String filesConflictItem(String name) {
    return 'Qui esiste già un elemento chiamato «$name»';
  }

  @override
  String get filesConflictForAll => 'Fai lo stesso per tutti i conflitti';

  @override
  String get filesSkip => 'Salta';

  @override
  String get filesKeepBoth => 'Mantieni entrambi';

  @override
  String get filesMerge => 'Unisci';

  @override
  String get filesReplace => 'Sostituisci';

  @override
  String get filesMergeHint =>
      'Unire mette insieme gli elementi delle due cartelle. Per i file con lo stesso nome ti viene chiesto uno per uno.';

  @override
  String get filesReplaceHint =>
      'Sostituire sposta nel cestino l’elemento presente, quando possibile.';

  @override
  String get filesIncoming => 'In arrivo';

  @override
  String get filesIncomingNewer => 'In arrivo · più recente';

  @override
  String get filesAlreadyHere => 'Già presente';

  @override
  String get filesAlreadyHereNewer => 'Già presente · più recente';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Copia di «$name»',
      'copied': '«$name» copiato',
      'moving': 'Spostamento di «$name»',
      'moved': '«$name» spostato',
      'trashing': 'Spostamento di «$name» nel cestino',
      'trashed': '«$name» spostato nel cestino',
      'deleting': 'Eliminazione di «$name»',
      'deleted': '«$name» eliminato',
      'restoring': 'Ripristino di «$name»',
      'restored': '«$name» ripristinato',
      'other': '«$name»',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Copia di «$name» in $target',
      'copied': '«$name» copiato in $target',
      'moving': 'Spostamento di «$name» in $target',
      'moved': '«$name» spostato in $target',
      'other': '«$name» → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copia di $count elementi',
      one: 'Copia di 1 elemento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi copiati',
      one: '1 elemento copiato',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spostamento di $count elementi',
      one: 'Spostamento di 1 elemento',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi spostati',
      one: '1 elemento spostato',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spostamento di $count elementi nel cestino',
      one: 'Spostamento di 1 elemento nel cestino',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi spostati nel cestino',
      one: '1 elemento spostato nel cestino',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminazione di $count elementi',
      one: 'Eliminazione di 1 elemento',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi eliminati',
      one: '1 elemento eliminato',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ripristino di $count elementi',
      one: 'Ripristino di 1 elemento',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi ripristinati',
      one: '1 elemento ripristinato',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi',
      one: '1 elemento',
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
      other: 'Copia di $count elementi in $target',
      one: 'Copia di 1 elemento in $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi copiati in $target',
      one: '1 elemento copiato in $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spostamento di $count elementi in $target',
      one: 'Spostamento di 1 elemento in $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi spostati in $target',
      one: '1 elemento spostato in $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi',
      one: '1 elemento',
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
      other: '$selected di $count elementi selezionati',
      one: '$selected di 1 elemento selezionato',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nascosti',
      one: '1 nascosto',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'filtrato';

  @override
  String get filesReadOnly => 'Sola lettura';

  @override
  String get filesSomeFailed => 'Alcuni elementi non sono riusciti';

  @override
  String get filesOperationsDone => 'Fatto';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operazioni',
      one: '1 operazione',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Operazioni sui file: $status';
  }

  @override
  String get filesOperations => 'Operazioni sui file';

  @override
  String get filesOperationsHeading => 'Operazioni';

  @override
  String get filesClearFinished => 'Rimuovi completate';

  @override
  String filesProgressItems(int done, int total) {
    return '$done di $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done di $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Interrotto dopo $count elementi',
      one: 'Interrotto dopo 1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Completato';

  @override
  String get filesStop => 'Interrompi';

  @override
  String get filesShowDetails => 'Dettagli';

  @override
  String get filesKindFolder => 'Cartella';

  @override
  String get filesKindFile => 'File';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'Testo $ext',
      'code': 'File sorgente $ext',
      'image': 'Immagine $ext',
      'audio': 'Audio $ext',
      'video': 'Video $ext',
      'archive': 'Archivio $ext',
      'document': 'Documento $ext',
      'other': 'File $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Azioni sull’elemento';

  @override
  String get filesFolderActions => 'Azioni sulla cartella';

  @override
  String filesNeedsPermission(String place) {
    return '$place richiede la tua autorizzazione';
  }

  @override
  String filesNotConnected(String place) {
    return '$place non è connesso';
  }

  @override
  String get filesAllowAccessHint =>
      'Consenti l’accesso perché File possa mostrare e modificare i file qui.';

  @override
  String get filesReconnectHint =>
      'Riconnettiti per vedere di nuovo i suoi file.';

  @override
  String get filesFix => 'Risolvi';

  @override
  String get filesTryAgain => 'Riprova';

  @override
  String get filesNoPermissionFolder =>
      'Non hai l’autorizzazione per aprire questa cartella';

  @override
  String get filesFolderGone => 'Questa cartella non esiste più';

  @override
  String get filesFolderGoneHint =>
      'Potrebbe essere stata spostata, rinominata o eliminata.';

  @override
  String get filesCantBrowse => 'Impossibile sfogliare questa posizione';

  @override
  String get filesCantOpenFolder => 'Impossibile aprire questa cartella';

  @override
  String get filesCantOpenFolderHint =>
      'Controlla che sia ancora disponibile, poi riprova.';

  @override
  String get filesGoBack => 'Torna indietro';

  @override
  String filesGoTo(String place) {
    return 'Vai a $place';
  }

  @override
  String get filesTrashEmpty => 'Il cestino è vuoto';

  @override
  String get filesTrashEmptyHint =>
      'Gli elementi che sposti nel cestino restano qui finché non lo svuoti.';

  @override
  String filesNoMatches(String filter) {
    return 'Nessun risultato per «$filter»';
  }

  @override
  String get filesFolderEmpty => 'Questa cartella è vuota';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi nascosti non mostrati.',
      one: '1 elemento nascosto non mostrato.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, ordine crescente';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, ordine decrescente';
  }

  @override
  String get filesColumnFrom => 'Posizione originale';

  @override
  String get filesColumnDeleted => 'Eliminato';

  @override
  String get filesItemCut => 'tagliato';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, eliminato da $place';
  }

  @override
  String get filesTrash => 'Cestino';

  @override
  String filesFilterNamed(String folder) {
    return 'Filtra $folder';
  }

  @override
  String get filesCloseFilter => 'Chiudi filtro';

  @override
  String get filesHideSidebar => 'Nascondi barra laterale';

  @override
  String get filesShowSidebar => 'Mostra barra laterale';

  @override
  String get filesLocation => 'Percorso';

  @override
  String get filesEditLocation => 'Modifica percorso';

  @override
  String filesFoldersIn(String folder) {
    return 'Cartelle in $folder';
  }

  @override
  String get filesCantList =>
      'Impossibile leggere il contenuto di questa cartella';

  @override
  String get filesNoFoldersInside => 'Nessuna sottocartella';

  @override
  String get filesNoMatchingFolders => 'Nessuna cartella corrispondente';

  @override
  String get filesFilterFolders => 'Filtra cartelle';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Chiudi le altre';

  @override
  String get filesCloseTabsRight => 'Chiudi le schede a destra';

  @override
  String get filesCloseAllTabs => 'Chiudi tutte';

  @override
  String get filesCloseThisTab => 'Chiudi questa scheda';

  @override
  String get filesTab => 'Scheda';

  @override
  String get filesTabs => 'Schede';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count schede',
      one: '1 scheda',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, scheda $number di $total';
  }

  @override
  String get filesPlaces => 'Posizioni';

  @override
  String filesPreviewOf(String name) {
    return 'Anteprima di $name';
  }

  @override
  String get filesClosePreview => 'Chiudi anteprima';

  @override
  String filesModifiedAt(String date) {
    return 'Modificato $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Vengono mostrati i primi $size.';
  }

  @override
  String get filesEditCopy => 'Modifica una copia';

  @override
  String get filesCantPreview =>
      'Impossibile mostrare l’anteprima di questo file';

  @override
  String get filesCantShowImage => 'Impossibile mostrare questa immagine';

  @override
  String get filesPlaceHome => 'Cartella home';

  @override
  String get filesPlaceDesktop => 'Desktop';

  @override
  String get filesPlaceDocuments => 'Documenti';

  @override
  String get filesPlaceDownloads => 'Download';

  @override
  String get filesPlacePictures => 'Immagini';

  @override
  String get filesPlaceMusic => 'Musica';

  @override
  String get filesPlaceVideos => 'Video';

  @override
  String get filesPlace => 'Posizione';

  @override
  String get filesMoveUp => 'Sposta su';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, compresso';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, espanso';
  }

  @override
  String get filesClosePlaces => 'Chiudi posizioni';

  @override
  String get filesPinned => 'Fissate';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place richiede la tua autorizzazione prima che File possa mostrarlo.';
  }

  @override
  String get filesAllFiles => 'Tutti i file';

  @override
  String get filesCantOpenRetry =>
      'Impossibile aprire questa cartella. Riprova';

  @override
  String get filesCantOpenShort => 'Apertura non riuscita';

  @override
  String get editorQuickNote => 'Nota rapida';

  @override
  String get editorUndo => 'Annulla';

  @override
  String get editorRedo => 'Ripeti';

  @override
  String get editorTextSize => 'Dimensione testo';

  @override
  String get editorSizeSmall => 'Piccola';

  @override
  String get editorSizeDefault => 'Predefinita';

  @override
  String get editorSizeLarge => 'Grande';

  @override
  String get editorSizeExtraLarge => 'Molto grande';

  @override
  String get editorNewNote => 'Nuova nota';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parole',
      one: '1 parola',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caratteri',
      one: '1 carattere',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'In memoria';

  @override
  String get editorInMemoryHint =>
      'Chiudendo questa finestra la bozza viene cancellata.';

  @override
  String get editorHint => 'Inizia a scrivere…';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsDockWindows => 'Dock e finestre';

  @override
  String get settingsShortcuts => 'Scorciatoie';

  @override
  String get settingsLanguageKeywords => 'tradurre traduzione';

  @override
  String get settingsModifiedKeyword => 'modificato';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeKeywords =>
      'scuro chiaro modalità colore aspetto automatico sistema';

  @override
  String get prefsThemeAutomatic => 'Automatico';

  @override
  String get prefsThemeLight => 'Chiaro';

  @override
  String get prefsThemeDark => 'Scuro';

  @override
  String get settingsAccentColor => 'Colore principale';

  @override
  String get settingsAccentColorKeywords => 'evidenziazione';

  @override
  String get settingsWallpaper => 'Sfondo';

  @override
  String get settingsWallpaperKeywords =>
      'sfondo immagine foto personalizzato riempi adatta';

  @override
  String get settingsTransparency => 'Trasparenza';

  @override
  String get settingsTransparencyKeywords => 'sfocatura vetro smerigliato';

  @override
  String get settingsGlassWindows => 'Finestre in vetro';

  @override
  String get settingsGlassWindowsKeywords =>
      'vetro liquido trasparente barra del titolo sfocatura';

  @override
  String get settingsIslands => 'Isole';

  @override
  String get settingsIslandsKeywords =>
      'arrotondato pannelli schede spazi layout';

  @override
  String get settingsCornerRadius => 'Raggio degli angoli';

  @override
  String get settingsCornerRadiusKeywords => 'angoli arrotondati finestre';

  @override
  String get settingsSpacing => 'Spaziatura';

  @override
  String get settingsSpacingKeywords => 'spazio tra isole margine';

  @override
  String get settingsReduceMotion => 'Riduci movimento';

  @override
  String get settingsReduceMotionKeywords =>
      'disattiva animazioni accessibilità';

  @override
  String get shortcutsSectionDesktop => 'Desktop';

  @override
  String get shortcutsSectionWindows => 'Finestre';

  @override
  String get shortcutsSectionSnap => 'Aggancio';

  @override
  String get shortcutsSectionDesktops => 'Desktop virtuali';

  @override
  String get shortcutsShowOverview => 'Mostra visualizzazione attività';

  @override
  String get overview => 'Visualizzazione attività';

  @override
  String get overviewClose => 'Chiudi visualizzazione attività';

  @override
  String get overviewEmpty => 'Nessuna finestra su questo desktop';

  @override
  String get settingsTouchMode => 'Modalità touch';

  @override
  String get settingsTouchModeKeywords =>
      'touchscreen dito tablet pulsanti grandi barra del titolo';

  @override
  String get settingsShowClock => 'Mostra orologio';

  @override
  String get settingsShowClockKeywords => 'data ora';

  @override
  String get settingsDesktopBadge => 'Mostra il nome del desktop al cambio';

  @override
  String get settingsDesktopBadgeKeywords => 'desktop virtuali indicatore';

  @override
  String get settingsDesktopIcons => 'Mostra icone del desktop';

  @override
  String get settingsDesktopIconsKeywords => 'app collegamenti';

  @override
  String get desktopWidgets => 'Widget';

  @override
  String get widgetMediaControls => 'Controlli multimediali';

  @override
  String get widgetClock => 'Orologio';

  @override
  String get widgetCalendar => 'Calendario';

  @override
  String get widgetBattery => 'Batteria';

  @override
  String get widgetNothingPlaying => 'Niente in riproduzione';

  @override
  String get widgetRemove => 'Rimuovi widget';

  @override
  String get settingsMediaWidget => 'Mostra controlli multimediali';

  @override
  String get settingsMediaWidgetKeywords => 'musica brano lettore riproduzione';

  @override
  String get settingsDesktopIconSize => 'Dimensione delle icone del desktop';

  @override
  String get settingsDesktopIconSizeKeywords => 'più grande più piccolo';

  @override
  String get settingsDockBehavior => 'Quando le finestre coprono il Dock';

  @override
  String get settingsDockBehaviorKeywords =>
      'nascondi automaticamente barra delle applicazioni';

  @override
  String get settingsDockActiveOnly => 'Solo per la finestra attiva';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock copre attiva';

  @override
  String get settingsDockEdge => 'Bordo del Dock';

  @override
  String get settingsDockEdgeKeywords => 'posizione';

  @override
  String get settingsDockSize => 'Dimensione del Dock';

  @override
  String get settingsDockSizeKeywords => 'icone più grandi più piccole';

  @override
  String get settingsIndicator => 'Segno app aperta';

  @override
  String get settingsIndicatorKeywords =>
      'indicatore punto barra in esecuzione attiva app larghezza lunghezza';

  @override
  String get settingsIndicatorDot => 'Punto';

  @override
  String get settingsDockedSize => 'Dimensione icone ancorato';

  @override
  String get settingsDockedSizeKeywords => 'striscia piccolo';

  @override
  String get settingsDockedStyle => 'Stile ancorato';

  @override
  String get settingsDockedStyleKeywords => 'striscia lunghezza';

  @override
  String get settingsMagnify => 'Ingrandisci al passaggio del puntatore';

  @override
  String get settingsMagnifyKeywords => 'dock zoom ingrandimento icone';

  @override
  String get settingsSingleClick => 'Apri i file con un clic';

  @override
  String get settingsSingleClickKeywords =>
      'clic singolo doppio clic esplora cartelle tocco';

  @override
  String get settingsExpandOnGo =>
      'Espandi le cartelle nella barra laterale mentre navighi';

  @override
  String get settingsExpandOnGoKeywords =>
      'espandi albero barra laterale cartelle clic naviga';

  @override
  String get settingsEdgeSnap => 'Ancora ai bordi dello schermo';

  @override
  String get settingsEdgeSnapKeywords => 'affianca trascina angoli';

  @override
  String get settingsLayout => 'Layout';

  @override
  String get settingsLayoutKeywords => 'salva ripristina posizioni finestre';

  @override
  String get settingsRestoreOnStart => 'Apri il layout salvato all’avvio';

  @override
  String get settingsRestoreOnStartKeywords => 'ripristina all’avvio riprendi';

  @override
  String get settingsPinnedApps => 'App fissate';

  @override
  String get settingsPinnedAppsKeywords =>
      'fissa rimuovi barra delle applicazioni';

  @override
  String get settingsChooseSection => 'Scegli sezione';

  @override
  String get settingsSearch => 'Cerca nelle impostazioni';

  @override
  String get settingsNoMatches => 'Nessuna impostazione corrispondente';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risultati',
      one: '1 risultato',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip =>
      'Modificata · Seleziona per reimpostare';

  @override
  String settingsResetToDefault(String setting) {
    return 'Reimposta $setting al valore predefinito';
  }

  @override
  String get settingsReset => 'Reimposta';

  @override
  String settingsResetPage(String page) {
    return 'Reimposta $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return 'Reimpostare $page?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Ripristina il valore predefinito di $setting.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ripristina i valori predefiniti delle $count impostazioni che hai modificato in questa pagina.',
      one: 'Ripristina il valore predefinito dell’impostazione che hai modificato in questa pagina.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Layout salvato';

  @override
  String get settingsLayoutNotSaved => 'Impossibile salvare il layout';

  @override
  String get settingsLayoutRestored => 'Layout ripristinato';

  @override
  String get settingsLayoutNotRestored => 'Impossibile ripristinare il layout';

  @override
  String get settingsLayoutUnreadable =>
      'Impossibile leggere il layout. Seleziona Ripristina layout per riprovare.';

  @override
  String get settingsWindowLayout => 'Layout finestre';

  @override
  String get settingsLayoutHint =>
      'Salva le app aperte e la posizione delle finestre. Le bozze restano in memoria.';

  @override
  String get settingsSaveLayout => 'Salva layout';

  @override
  String get settingsRestoreLayout => 'Ripristina layout';

  @override
  String get settingsPictureUnusable => 'Questa immagine non può essere usata.';

  @override
  String get settingsChooseAnother => 'Scegline un’altra';

  @override
  String get settingsRemovePicture => 'Rimuovi immagine';

  @override
  String get settingsPictureHint =>
      'Per usare un’immagine, aprila in File e scegli Imposta come sfondo.';

  @override
  String get settingsChoosePicture => 'Scegli un’immagine';

  @override
  String get settingsPicture => 'Immagine';

  @override
  String get settingsPictureMore => 'Immagine…';

  @override
  String get shortcutsConflicts => 'Conflitti';

  @override
  String get shortcutsConflictsKeywords =>
      'scorciatoie tastiera tasti conflitto conflitti';

  @override
  String get shortcutsKeyboard => 'Tastiera';

  @override
  String get shortcutsKeyboardKeywords =>
      'tasti profilo standard navigazione predefinito';

  @override
  String get shortcutsCommandKeywords => 'tastiera tasti';

  @override
  String get shortcutsCustomKeyword => 'personalizzata';

  @override
  String get shortcutsReset => 'Reimposta scorciatoie';

  @override
  String get shortcutsResetKeywords => 'tastiera tasti predefinite';

  @override
  String get shortcutsProfile => 'Profilo scorciatoie';

  @override
  String get shortcutsStandardHint =>
      'Usa lettere e numeri. Seleziona un comando per modificarlo.';

  @override
  String get shortcutsNavigationHint =>
      'Usa i tasti freccia per ancorare e Pag su o Pag giù per passare.';

  @override
  String get shortcutsPromptDesktop =>
      'Premi una scorciatoia con Ctrl o Alt, o un tasto funzione, oppure scegline una qui sotto.';

  @override
  String get shortcutsPromptApp =>
      'Premi una scorciatoia o scegline una qui sotto.';

  @override
  String get shortcutsPromptMany =>
      'Premi una scorciatoia. Applica la rende l’unica, Aggiungi mantiene le altre.';

  @override
  String get shortcutsEditCustom => 'Modifica scorciatoia personalizzata';

  @override
  String get shortcutsEdit => 'Modifica scorciatoia';

  @override
  String get shortcutsResetTitle => 'Reimpostare le scorciatoie?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Rimuove le tue modifiche al profilo $profile e alle scorciatoie delle app. Gli altri profili mantengono le loro scorciatoie.';
  }

  @override
  String get shortcutsAdd => 'Aggiungi';

  @override
  String get shortcutsApply => 'Applica';

  @override
  String get shortcutsMoveHere => 'Spostala qui';

  @override
  String get shortcutsChoose => 'Scegli scorciatoia';

  @override
  String get shortcutsUnassign => 'Rimuovi assegnazione';

  @override
  String get shortcutsUseDefault => 'Usa predefinita';

  @override
  String shortcutsRemove(String keys) {
    return 'Rimuovi $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scorciatoie eseguono più di un comando',
      one: 'Una scorciatoia esegue due comandi',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Cambia';

  @override
  String get filesDriveLocal => 'Disco locale';

  @override
  String get filesDriveUsb => 'Unità USB';

  @override
  String get filesDriveNetwork => 'Unità di rete';

  @override
  String get filesDriveDisc => 'Unità disco ottico';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
