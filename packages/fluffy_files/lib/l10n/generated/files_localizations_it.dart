// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class FilesLocalizationsIt extends FilesLocalizations {
  FilesLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesOpenItsFolder => 'Apri la sua cartella';

  @override
  String get filesFilterFolder => 'Cerca in questa cartella';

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
  String get filesOpenWith => 'Apri con';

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
  String get filesShare => 'Condividi…';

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
  String get filesExtract => 'Estrai';

  @override
  String get filesCompress => 'Comprimi in un file ZIP';

  @override
  String get filesArchiveName => 'Archivio';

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
  String get filesProperties => 'Proprietà';

  @override
  String get filesContains => 'Contiene';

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
      other: '$foldersString cartelle',
      one: '1 cartella',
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
      'Non è stato possibile leggere alcune cartelle, quindi potrebbe esserci altro.';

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
  String get filesUndoExtract => 'Annulla estrazione';

  @override
  String get filesUndoCompress => 'Annulla compressione';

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
  String get filesProblemUnreadable =>
      'Questo file è danneggiato, o è compresso in un modo che qui non si può aprire.';

  @override
  String get filesProblemLocked => 'Questo archivio ha una password.';

  @override
  String get filesProblemWrongPassword => 'La password non è corretta.';

  @override
  String filesPasswordTitle(String name) {
    return 'Password di \"$name\"';
  }

  @override
  String get filesPassword => 'Password';

  @override
  String get filesPasswordShow => 'Mostra password';

  @override
  String get filesPasswordHide => 'Nascondi password';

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
      'extract': 'Impossibile estrarre «$name»',
      'compress': 'Impossibile comprimere «$name»',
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
      'extract': 'Impossibile estrarre gli elementi',
      'compress': 'Impossibile comprimere gli elementi',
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
      other: 'Impossibile estrarre $count elementi',
      one: 'Impossibile estrarre 1 elemento',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile comprimere $count elementi',
      one: 'Impossibile comprimere 1 elemento',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi non riusciti',
      one: '1 elemento non riuscito',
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
      'extracting': 'Estrazione di «$name»',
      'extracted': '«$name» estratto',
      'compressing': 'Compressione di «$name»',
      'compressed': '«$name» compresso',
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
      other: 'Estrazione di $count elementi',
      one: 'Estrazione di 1 elemento',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi estratti',
      one: '1 elemento estratto',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compressione di $count elementi',
      one: 'Compressione di 1 elemento',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi compressi',
      one: '1 elemento compresso',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi',
      one: '1 elemento',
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
  String get filesSearching => 'Ricerca nelle sottocartelle…';

  @override
  String get filesSearchingStill => 'ricerca nelle sottocartelle…';

  @override
  String get filesFoundMore => 'sono mostrati solo i primi risultati';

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
    return 'Cerca in $folder';
  }

  @override
  String get filesCloseFilter => 'Chiudi ricerca';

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
