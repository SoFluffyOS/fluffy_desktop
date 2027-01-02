// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class FilesLocalizationsNl extends FilesLocalizations {
  FilesLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get filesTitle => 'Bestanden';

  @override
  String get filesNewTab => 'Nieuw tabblad';

  @override
  String get filesCloseTab => 'Tabblad sluiten';

  @override
  String get filesReopenTab => 'Gesloten tabblad heropenen';

  @override
  String get filesNextTab => 'Volgend tabblad';

  @override
  String get filesPreviousTab => 'Vorig tabblad';

  @override
  String get filesOpenFolderInNewTab => 'Map openen in nieuw tabblad';

  @override
  String get filesOpenItsFolder => 'Bijbehorende map openen';

  @override
  String get filesFilterFolder => 'In deze map zoeken';

  @override
  String get filesTypeLocation => 'Locatie typen';

  @override
  String get filesBack => 'Terug';

  @override
  String get filesForward => 'Vooruit';

  @override
  String get filesUpOneLevel => 'Eén niveau omhoog';

  @override
  String get filesOpen => 'Openen';

  @override
  String get filesOpenWith => 'Openen met';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Openen in nieuwe tabbladen',
      one: 'Openen in nieuw tabblad',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Voorbeeld';

  @override
  String get filesShare => 'Delen…';

  @override
  String get filesSetAsWallpaper => 'Instellen als achtergrond';

  @override
  String get filesCut => 'Knippen';

  @override
  String get filesCopy => 'Kopiëren';

  @override
  String get filesPaste => 'Plakken';

  @override
  String filesPasteNamed(String name) {
    return '“$name” plakken';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items plakken',
      one: '1 item plakken',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Plakken in map';

  @override
  String get filesRename => 'Naam wijzigen';

  @override
  String get filesExtract => 'Uitpakken';

  @override
  String get filesCompress => 'Comprimeren naar zipbestand';

  @override
  String get filesArchiveName => 'Archief';

  @override
  String get filesMoveToTrash => 'Naar prullenbak verplaatsen';

  @override
  String get filesMoveToRecycleBin => 'Naar Prullenbak verplaatsen';

  @override
  String get filesDeletePermanently => 'Definitief verwijderen';

  @override
  String get filesDelete => 'Verwijderen';

  @override
  String get filesPinToSidebar => 'Vastzetten in zijbalk';

  @override
  String get filesUnpinFromSidebar => 'Losmaken uit zijbalk';

  @override
  String get filesCopyPath => 'Pad kopiëren';

  @override
  String get filesProperties => 'Eigenschappen';

  @override
  String get filesContains => 'Bevat';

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
      other: '$filesString bestanden',
      one: '1 bestand',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString mappen',
      one: '1 map',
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
      other: '$size ($bytesString bytes)',
      one: '$size (1 byte)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside =>
      'Sommige mappen konden niet worden gelezen, dus er kan meer zijn.';

  @override
  String get filesRestore => 'Terugzetten';

  @override
  String get filesEmptyTrash => 'Prullenbak legen';

  @override
  String get filesRefresh => 'Vernieuwen';

  @override
  String get filesNewFolder => 'Nieuwe map';

  @override
  String get filesNewFolderName => 'Nieuwe map';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Nieuwe map ($number)';
  }

  @override
  String get filesUndo => 'Ongedaan maken';

  @override
  String get filesUndoNewFolder => 'Nieuwe map ongedaan maken';

  @override
  String get filesUndoRename => 'Naamswijziging ongedaan maken';

  @override
  String get filesUndoTrash => 'Verplaatsen naar prullenbak ongedaan maken';

  @override
  String get filesUndoMove => 'Verplaatsen ongedaan maken';

  @override
  String get filesUndoCopy => 'Kopiëren ongedaan maken';

  @override
  String get filesUndoExtract => 'Uitpakken ongedaan maken';

  @override
  String get filesUndoCompress => 'Comprimeren ongedaan maken';

  @override
  String filesUndoFailed(String problem) {
    return 'Die wijziging kan niet meer ongedaan worden gemaakt. $problem';
  }

  @override
  String get filesSelectAll => 'Alles selecteren';

  @override
  String get filesViewList => 'Lijst';

  @override
  String get filesViewGrid => 'Raster';

  @override
  String get filesViewDetails => 'Details';

  @override
  String get filesSortByName => 'Sorteren op naam';

  @override
  String get filesSortByModified => 'Sorteren op wijzigingsdatum';

  @override
  String get filesSortBySize => 'Sorteren op grootte';

  @override
  String get filesSortByType => 'Sorteren op type';

  @override
  String get filesShowHidden => 'Verborgen bestanden tonen';

  @override
  String get filesHideHidden => 'Verborgen bestanden verbergen';

  @override
  String get filesMoreActions => 'Meer acties';

  @override
  String get filesActions => 'Acties';

  @override
  String get filesSort => 'Sorteren';

  @override
  String get filesView => 'Weergave';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Naam';

  @override
  String get filesDateModified => 'Gewijzigd op';

  @override
  String get filesSize => 'Grootte';

  @override
  String get filesType => 'Type';

  @override
  String get filesClearSelection => 'Selectie wissen';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geselecteerd',
      one: '1 geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Toegang toestaan';

  @override
  String get filesReconnect => 'Opnieuw verbinden';

  @override
  String filesRecycleOneTitle(String name) {
    return '“$name” naar de Prullenbak verplaatsen?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items naar de Prullenbak verplaatsen?',
      one: '1 item naar de Prullenbak verplaatsen?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Je kunt ze terugzetten vanuit de Prullenbak, maar niet met Ongedaan maken.';

  @override
  String filesDeleteOneTitle(String name) {
    return '“$name” definitief verwijderen?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items definitief verwijderen?',
      one: '1 item definitief verwijderen?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Dit kan niet ongedaan worden gemaakt.';

  @override
  String get filesDeleteForeverBody =>
      'Ze gaan niet naar de prullenbak, en dit kan niet ongedaan worden gemaakt.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Prullenbak van $place legen?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items worden definitief verwijderd. Dit kan niet ongedaan worden gemaakt.',
      one: '1 item wordt definitief verwijderd. Dit kan niet ongedaan worden gemaakt.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name is te groot voor een achtergrond.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name kan niet als achtergrond worden gebruikt.';
  }

  @override
  String filesNotFound(String location) {
    return '$location niet gevonden';
  }

  @override
  String get filesNoSources => 'Geen bestanden om te tonen';

  @override
  String get filesNoSourcesBody => 'Dit bureaublad heeft geen bestandsbronnen.';

  @override
  String filesToday(String time) {
    return 'Vandaag $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Gisteren $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '“$name” bestaat niet meer.';
  }

  @override
  String get filesProblemNotFoundItem => 'Dit item bestaat niet meer.';

  @override
  String filesProblemExists(String name) {
    return 'Er staat hier al een item met de naam “$name”.';
  }

  @override
  String get filesProblemExistsItem =>
      'Er staat hier al een item met deze naam.';

  @override
  String get filesProblemDenied =>
      'Je hebt geen toestemming om dat hier te doen.';

  @override
  String get filesProblemNoSpace => 'Er is niet genoeg ruimte.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'Er is niet genoeg ruimte op $place.';
  }

  @override
  String get filesProblemInvalidName => 'Die naam kan niet worden gebruikt.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '“$name” kan niet als naam worden gebruikt. Vermijd \\ / : * ? \" < > | en een punt of spatie aan het eind.';
  }

  @override
  String filesProblemBusy(String name) {
    return '“$name” is in gebruik. Sluit het en probeer het opnieuw.';
  }

  @override
  String get filesProblemBusyItem =>
      'Dit item is in gebruik. Sluit het en probeer het opnieuw.';

  @override
  String get filesProblemUnsupported => 'Deze locatie ondersteunt dat niet.';

  @override
  String get filesProblemUnreadable =>
      'Dit bestand is beschadigd, of ingepakt op een manier die hier niet geopend kan worden.';

  @override
  String get filesProblemLocked => 'Dit zipbestand heeft een wachtwoord.';

  @override
  String get filesProblemWrongPassword => 'Dat wachtwoord klopt niet.';

  @override
  String filesPasswordTitle(String name) {
    return 'Wachtwoord voor \"$name\"';
  }

  @override
  String get filesPassword => 'Wachtwoord';

  @override
  String get filesPasswordShow => 'Wachtwoord tonen';

  @override
  String get filesPasswordHide => 'Wachtwoord verbergen';

  @override
  String filesProblemDisconnected(String place) {
    return '$place is niet verbonden.';
  }

  @override
  String get filesProblemDisconnectedDevice =>
      'Het apparaat is niet verbonden.';

  @override
  String get filesProblemCancelled => 'Gestopt.';

  @override
  String get filesProblemFailed => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get cancel => 'Annuleren';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Kan “$name” niet kopiëren',
      'move': 'Kan “$name” niet verplaatsen',
      'trash': 'Kan “$name” niet naar de prullenbak verplaatsen',
      'delete': 'Kan “$name” niet verwijderen',
      'restore': 'Kan “$name” niet terugzetten',
      'extract': 'Kan “$name” niet uitpakken',
      'compress': 'Kan “$name” niet comprimeren',
      'other': 'Kan “$name” niet afronden',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Kan de items niet kopiëren',
      'move': 'Kan de items niet verplaatsen',
      'trash': 'Kan de items niet naar de prullenbak verplaatsen',
      'delete': 'Kan de items niet verwijderen',
      'restore': 'Kan de items niet terugzetten',
      'extract': 'Kan de items niet uitpakken',
      'compress': 'Kan de items niet comprimeren',
      'other': 'Kan de items niet afronden',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items konden niet worden gekopieerd',
      one: '1 item kon niet worden gekopieerd',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items konden niet worden verplaatst',
      one: '1 item kon niet worden verplaatst',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items konden niet naar de prullenbak worden verplaatst',
      one: '1 item kon niet naar de prullenbak worden verplaatst',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items konden niet worden verwijderd',
      one: '1 item kon niet worden verwijderd',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items konden niet worden teruggezet',
      one: '1 item kon niet worden teruggezet',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items konden niet worden uitgepakt',
      one: '1 item kon niet worden uitgepakt',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items konden niet worden gecomprimeerd',
      one: '1 item kon niet worden gecomprimeerd',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items mislukt',
      one: '1 item mislukt',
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
    return 'Er staat hier al een map met de naam “$name”';
  }

  @override
  String filesConflictItem(String name) {
    return 'Er staat hier al een item met de naam “$name”';
  }

  @override
  String get filesConflictForAll => 'Dit doen voor alle conflicten';

  @override
  String get filesSkip => 'Overslaan';

  @override
  String get filesKeepBoth => 'Beide behouden';

  @override
  String get filesMerge => 'Samenvoegen';

  @override
  String get filesReplace => 'Vervangen';

  @override
  String get filesMergeHint =>
      'Samenvoegen zet de items van beide mappen bij elkaar. Voor bestanden met dezelfde naam wordt het je één voor één gevraagd.';

  @override
  String get filesReplaceHint =>
      'Vervangen verplaatst het item dat er nu staat naar de prullenbak als dat kan.';

  @override
  String get filesIncoming => 'Inkomend';

  @override
  String get filesIncomingNewer => 'Inkomend · nieuwer';

  @override
  String get filesAlreadyHere => 'Staat er al';

  @override
  String get filesAlreadyHereNewer => 'Staat er al · nieuwer';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '“$name” kopiëren',
      'copied': '“$name” gekopieerd',
      'moving': '“$name” verplaatsen',
      'moved': '“$name” verplaatst',
      'trashing': '“$name” naar prullenbak verplaatsen',
      'trashed': '“$name” naar prullenbak verplaatst',
      'deleting': '“$name” verwijderen',
      'deleted': '“$name” verwijderd',
      'restoring': '“$name” terugzetten',
      'restored': '“$name” teruggezet',
      'extracting': '“$name” uitpakken',
      'extracted': '“$name” uitgepakt',
      'compressing': '“$name” comprimeren',
      'compressed': '“$name” gecomprimeerd',
      'other': '“$name”',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '“$name” kopiëren naar $target',
      'copied': '“$name” gekopieerd naar $target',
      'moving': '“$name” verplaatsen naar $target',
      'moved': '“$name” verplaatst naar $target',
      'other': '“$name” → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items kopiëren',
      one: '1 item kopiëren',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items gekopieerd',
      one: '1 item gekopieerd',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items verplaatsen',
      one: '1 item verplaatsen',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items verplaatst',
      one: '1 item verplaatst',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items naar prullenbak verplaatsen',
      one: '1 item naar prullenbak verplaatsen',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items naar prullenbak verplaatst',
      one: '1 item naar prullenbak verplaatst',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items verwijderen',
      one: '1 item verwijderen',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items verwijderd',
      one: '1 item verwijderd',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items terugzetten',
      one: '1 item terugzetten',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items teruggezet',
      one: '1 item teruggezet',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items uitpakken',
      one: '1 item uitpakken',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items uitgepakt',
      one: '1 item uitgepakt',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items comprimeren',
      one: '1 item comprimeren',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items gecomprimeerd',
      one: '1 item gecomprimeerd',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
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
      other: '$count items kopiëren naar $target',
      one: '1 item kopiëren naar $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items gekopieerd naar $target',
      one: '1 item gekopieerd naar $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items verplaatsen naar $target',
      one: '1 item verplaatsen naar $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items verplaatst naar $target',
      one: '1 item verplaatst naar $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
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
      other: '$selected van $count items geselecteerd',
      one: '$selected van 1 item geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verborgen',
      one: '1 verborgen',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'gefilterd';

  @override
  String get filesSearching => 'Zoeken in submappen…';

  @override
  String get filesSearchingStill => 'zoeken in submappen…';

  @override
  String get filesFoundMore => 'alleen de eerste resultaten worden getoond';

  @override
  String get filesReadOnly => 'Alleen-lezen';

  @override
  String get filesSomeFailed => 'Sommige items zijn mislukt';

  @override
  String get filesOperationsDone => 'Klaar';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bewerkingen',
      one: '1 bewerking',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Bestandsbewerkingen: $status';
  }

  @override
  String get filesOperations => 'Bestandsbewerkingen';

  @override
  String get filesOperationsHeading => 'Bewerkingen';

  @override
  String get filesClearFinished => 'Voltooide wissen';

  @override
  String filesProgressItems(int done, int total) {
    return '$done van $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done van $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gestopt na $count items',
      one: 'Gestopt na 1 item',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Voltooid';

  @override
  String get filesStop => 'Stoppen';

  @override
  String get filesShowDetails => 'Details';

  @override
  String get filesKindFolder => 'Map';

  @override
  String get filesKindFile => 'Bestand';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': '$ext-tekst',
      'code': '$ext-bronbestand',
      'image': '$ext-afbeelding',
      'audio': '$ext-audio',
      'video': '$ext-video',
      'archive': '$ext-archief',
      'document': '$ext-document',
      'other': '$ext-bestand',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Itemacties';

  @override
  String get filesFolderActions => 'Mapacties';

  @override
  String filesNeedsPermission(String place) {
    return '$place heeft je toestemming nodig';
  }

  @override
  String filesNotConnected(String place) {
    return '$place is niet verbonden';
  }

  @override
  String get filesAllowAccessHint =>
      'Sta toegang toe zodat Bestanden de bestanden hier kan tonen en wijzigen.';

  @override
  String get filesReconnectHint =>
      'Maak opnieuw verbinding om de bestanden weer te zien.';

  @override
  String get filesFix => 'Oplossen';

  @override
  String get filesTryAgain => 'Opnieuw proberen';

  @override
  String get filesNoPermissionFolder =>
      'Je hebt geen toestemming om deze map te openen';

  @override
  String get filesFolderGone => 'Deze map bestaat niet meer';

  @override
  String get filesFolderGoneHint =>
      'Misschien is hij verplaatst, hernoemd of verwijderd.';

  @override
  String get filesCantBrowse => 'Deze locatie kan niet worden doorzocht';

  @override
  String get filesCantOpenFolder => 'Kan deze map niet openen';

  @override
  String get filesCantOpenFolderHint =>
      'Controleer of hij nog beschikbaar is en probeer het opnieuw.';

  @override
  String get filesGoBack => 'Teruggaan';

  @override
  String filesGoTo(String place) {
    return 'Naar $place';
  }

  @override
  String get filesTrashEmpty => 'De prullenbak is leeg';

  @override
  String get filesTrashEmptyHint =>
      'Items die je naar de prullenbak verplaatst, blijven hier tot je hem leegt.';

  @override
  String filesNoMatches(String filter) {
    return 'Niets komt overeen met “$filter”';
  }

  @override
  String get filesFolderEmpty => 'Deze map is leeg';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verborgen items niet getoond.',
      one: '1 verborgen item niet getoond.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, oplopend gesorteerd';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, aflopend gesorteerd';
  }

  @override
  String get filesColumnFrom => 'Oorspronkelijke locatie';

  @override
  String get filesColumnDeleted => 'Verwijderd op';

  @override
  String get filesItemCut => 'geknipt';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, verwijderd uit $place';
  }

  @override
  String get filesTrash => 'Prullenbak';

  @override
  String filesFilterNamed(String folder) {
    return 'Zoeken in $folder';
  }

  @override
  String get filesCloseFilter => 'Zoeken sluiten';

  @override
  String get filesHideSidebar => 'Zijbalk verbergen';

  @override
  String get filesShowSidebar => 'Zijbalk tonen';

  @override
  String get filesLocation => 'Locatie';

  @override
  String get filesEditLocation => 'Locatie bewerken';

  @override
  String filesFoldersIn(String folder) {
    return 'Mappen in $folder';
  }

  @override
  String get filesCantList => 'Kan de inhoud van deze map niet ophalen';

  @override
  String get filesNoFoldersInside => 'Geen submappen';

  @override
  String get filesNoMatchingFolders => 'Geen passende mappen';

  @override
  String get filesFilterFolders => 'Mappen filteren';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Andere sluiten';

  @override
  String get filesCloseTabsRight => 'Tabbladen rechts sluiten';

  @override
  String get filesCloseAllTabs => 'Alles sluiten';

  @override
  String get filesCloseThisTab => 'Dit tabblad sluiten';

  @override
  String get filesTab => 'Tabblad';

  @override
  String get filesTabs => 'Tabbladen';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tabbladen',
      one: '1 tabblad',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, tabblad $number van $total';
  }

  @override
  String get filesPlaces => 'Locaties';

  @override
  String filesPreviewOf(String name) {
    return 'Voorbeeld van $name';
  }

  @override
  String get filesClosePreview => 'Voorbeeld sluiten';

  @override
  String filesModifiedAt(String date) {
    return 'Gewijzigd $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'De eerste $size worden getoond.';
  }

  @override
  String get filesEditCopy => 'Kopie bewerken';

  @override
  String get filesCantPreview => 'Geen voorbeeld beschikbaar voor dit bestand';

  @override
  String get filesCantShowImage => 'Deze afbeelding kan niet worden getoond';

  @override
  String get filesPlaceHome => 'Persoonlijke map';

  @override
  String get filesPlaceDesktop => 'Bureaublad';

  @override
  String get filesPlaceDocuments => 'Documenten';

  @override
  String get filesPlaceDownloads => 'Downloads';

  @override
  String get filesPlacePictures => 'Afbeeldingen';

  @override
  String get filesPlaceMusic => 'Muziek';

  @override
  String get filesPlaceVideos => 'Video’s';

  @override
  String get filesPlace => 'Locatie';

  @override
  String get filesMoveUp => 'Omhoog';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, samengevouwen';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, uitgevouwen';
  }

  @override
  String get filesClosePlaces => 'Locaties sluiten';

  @override
  String get filesPinned => 'Vastgezet';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place heeft je toestemming nodig voordat Bestanden het kan tonen.';
  }

  @override
  String get filesAllFiles => 'Alle bestanden';

  @override
  String get filesCantOpenRetry => 'Kan deze map niet openen. Opnieuw proberen';

  @override
  String get filesCantOpenShort => 'Kan niet openen';

  @override
  String get filesDriveLocal => 'Lokale schijf';

  @override
  String get filesDriveUsb => 'Usb-station';

  @override
  String get filesDriveNetwork => 'Netwerkstation';

  @override
  String get filesDriveDisc => 'Dvd-station';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
