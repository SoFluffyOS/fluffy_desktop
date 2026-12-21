// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class DesktopLocalizationsNl extends DesktopLocalizations {
  DesktopLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appOpen => 'Openen';

  @override
  String get appOpenNewWindow => 'Nieuw venster openen';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Venster $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Maximaliseren';

  @override
  String get windowClose => 'Sluiten';

  @override
  String get windowMenu => 'Venstermenu';

  @override
  String get windowSnapLeft => 'Links uitlijnen';

  @override
  String get windowSnapRight => 'Rechts uitlijnen';

  @override
  String windowOpening(String app) {
    return '$app wordt geopend';
  }

  @override
  String get windowAccessDenied => 'Toegang geweigerd';

  @override
  String get windowDisconnected => 'Verbinding verbroken';

  @override
  String get windowLaunchFailed => 'Kan app niet starten';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get snapLeftHalf => 'Linkerhelft';

  @override
  String get snapRightHalf => 'Rechterhelft';

  @override
  String get snapTopLeft => 'Linksboven';

  @override
  String get snapTopRight => 'Rechtsboven';

  @override
  String get snapBottomLeft => 'Linksonder';

  @override
  String get snapBottomRight => 'Rechtsonder';

  @override
  String get dockShow => 'Dock tonen';

  @override
  String get dockPin => 'Vastzetten in het Dock';

  @override
  String get dockUnpin => 'Losmaken uit het Dock';

  @override
  String get launcherShow => 'App-starter tonen';

  @override
  String get launcherClose => 'App-starter sluiten';

  @override
  String get desktop => 'Bureaublad';

  @override
  String get desktopMenu => 'Bureaubladmenu';

  @override
  String get desktopSettings => 'Instellingen';

  @override
  String get desktopLightTheme => 'Licht thema gebruiken';

  @override
  String get desktopDarkTheme => 'Donker thema gebruiken';

  @override
  String get desktopSideBySide => 'Naast elkaar plaatsen';

  @override
  String get desktopMinimizeAll => 'Alles minimaliseren';

  @override
  String desktopNumber(int number) {
    return 'Bureaublad $number';
  }

  @override
  String get desktopIconAdd => 'Aan bureaublad toevoegen';

  @override
  String get desktopIconRemove => 'Van bureaublad verwijderen';

  @override
  String get desktopIconsSmall => 'Kleine pictogrammen';

  @override
  String get desktopIconsMedium => 'Middelgrote pictogrammen';

  @override
  String get desktopIconsLarge => 'Grote pictogrammen';

  @override
  String get desktopRefresh => 'Vernieuwen';

  @override
  String get desktopView => 'Beeld';

  @override
  String get desktopArrange => 'Schikken';

  @override
  String get desktops => 'Bureaubladen';

  @override
  String desktopPosition(int number, int total) {
    return 'Bureaublad $number van $total';
  }

  @override
  String get desktopNew => 'Nieuw bureaublad';

  @override
  String desktopClose(int number) {
    return 'Bureaublad $number sluiten';
  }

  @override
  String get windowMoveToNewDesktop => 'Verplaatsen naar een nieuw bureaublad';

  @override
  String get windowSnap => 'Uitlijnen';

  @override
  String get windowMoveTo => 'Verplaatsen naar';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsLanguageSystem => 'Systeem';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => 'Standaard';

  @override
  String get shortcutsProfileNavigation => 'Navigatie';

  @override
  String get shortcutsShowLauncher => 'App-starter tonen';

  @override
  String get shortcutsShowNotifications => 'Meldingen tonen';

  @override
  String get shortcutsNextWindow => 'Volgend venster';

  @override
  String get shortcutsPreviousWindow => 'Vorig venster';

  @override
  String get shortcutsCloseWindow => 'Venster sluiten';

  @override
  String get shortcutsMinimizeWindow => 'Venster minimaliseren';

  @override
  String get shortcutsToggleMaximize => 'Maximaliseren aan/uit';

  @override
  String get shortcutsRestoreWindow => 'Venster herstellen';

  @override
  String get shortcutsSnapLeft => 'Links uitlijnen';

  @override
  String get shortcutsSnapRight => 'Rechts uitlijnen';

  @override
  String get shortcutsSnapTopLeft => 'Linksboven uitlijnen';

  @override
  String get shortcutsSnapTopRight => 'Rechtsboven uitlijnen';

  @override
  String get shortcutsSnapBottomLeft => 'Linksonder uitlijnen';

  @override
  String get shortcutsSnapBottomRight => 'Rechtsonder uitlijnen';

  @override
  String get shortcutsOpenSettings => 'Instellingen openen';

  @override
  String get shortcutsPreviousDesktop => 'Vorig bureaublad';

  @override
  String get shortcutsNextDesktop => 'Volgend bureaublad';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Venster naar vorig bureaublad verplaatsen';

  @override
  String get shortcutsMoveToNextDesktop =>
      'Venster naar volgend bureaublad verplaatsen';

  @override
  String get shortcutsUnassigned => 'Niet toegewezen';

  @override
  String get shortcutsReserved =>
      'Gereserveerde sneltoets. Kies een andere combinatie.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Al in gebruik door $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Verkleinen tot de rand';

  @override
  String get prefsDockHide => 'Verbergen tot de aanwijzer de rand raakt';

  @override
  String get prefsDockOverlap => 'Vensters eroverheen laten gaan';

  @override
  String get prefsDockDocked => 'Vastgemaakt houden';

  @override
  String get prefsEdgeBottom => 'Onder';

  @override
  String get prefsEdgeLeft => 'Links';

  @override
  String get prefsEdgeRight => 'Rechts';

  @override
  String get prefsDockedFit => 'Passend om de pictogrammen';

  @override
  String get prefsDockedFull => 'Volledige lengte van de rand';

  @override
  String get prefsWallpaperFill => 'Vullen';

  @override
  String get prefsWallpaperFit => 'Passend maken';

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
  String get filesFilterFolder => 'Deze map filteren';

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
      other: '$count items mislukt',
      one: '1 item mislukt',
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
      other: '$count items',
      one: '1 item',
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
    return '$folder filteren';
  }

  @override
  String get filesCloseFilter => 'Filter sluiten';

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
  String get editorQuickNote => 'Snelle notitie';

  @override
  String get editorUndo => 'Ongedaan maken';

  @override
  String get editorRedo => 'Opnieuw';

  @override
  String get editorTextSize => 'Tekstgrootte';

  @override
  String get editorSizeSmall => 'Klein';

  @override
  String get editorSizeDefault => 'Standaard';

  @override
  String get editorSizeLarge => 'Groot';

  @override
  String get editorSizeExtraLarge => 'Extra groot';

  @override
  String get editorNewNote => 'Nieuwe notitie';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count woorden',
      one: '1 woord',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tekens',
      one: '1 teken',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'In het geheugen';

  @override
  String get editorInMemoryHint =>
      'Als je dit venster sluit, wordt het concept gewist.';

  @override
  String get editorHint => 'Begin met schrijven…';

  @override
  String get settingsAppearance => 'Weergave';

  @override
  String get settingsDockWindows => 'Dock en vensters';

  @override
  String get settingsShortcuts => 'Sneltoetsen';

  @override
  String get settingsLanguageKeywords => 'vertalen vertaling';

  @override
  String get settingsModifiedKeyword => 'gewijzigd';

  @override
  String get settingsTheme => 'Thema';

  @override
  String get settingsThemeKeywords =>
      'donker licht modus kleur weergave automatisch systeem';

  @override
  String get prefsThemeAutomatic => 'Automatisch';

  @override
  String get prefsThemeLight => 'Licht';

  @override
  String get prefsThemeDark => 'Donker';

  @override
  String get settingsAccentColor => 'Accentkleur';

  @override
  String get settingsAccentColorKeywords => 'markering';

  @override
  String get settingsWallpaper => 'Achtergrond';

  @override
  String get settingsWallpaperKeywords =>
      'achtergrond afbeelding foto plaatje aangepast vullen passend';

  @override
  String get settingsTransparency => 'Transparantie';

  @override
  String get settingsTransparencyKeywords => 'vervaging matglas glas';

  @override
  String get settingsGlassWindows => 'Glazen vensters';

  @override
  String get settingsGlassWindowsKeywords =>
      'vloeibaar glas transparant titelbalk vervaging';

  @override
  String get settingsIslands => 'Eilanden';

  @override
  String get settingsIslandsKeywords =>
      'afgerond panelen kaarten tussenruimte indeling';

  @override
  String get settingsCornerRadius => 'Hoekradius';

  @override
  String get settingsCornerRadiusKeywords => 'afgeronde hoeken vensters';

  @override
  String get settingsSpacing => 'Tussenruimte';

  @override
  String get settingsSpacingKeywords => 'ruimte tussen eilanden opvulling';

  @override
  String get settingsReduceMotion => 'Beweging beperken';

  @override
  String get settingsReduceMotionKeywords =>
      'animaties uitschakelen toegankelijkheid';

  @override
  String get shortcutsSectionDesktop => 'Bureaublad';

  @override
  String get shortcutsSectionWindows => 'Vensters';

  @override
  String get shortcutsSectionSnap => 'Vastzetten';

  @override
  String get shortcutsSectionDesktops => 'Virtuele bureaubladen';

  @override
  String get shortcutsShowOverview => 'Taakweergave tonen';

  @override
  String get overview => 'Taakweergave';

  @override
  String get overviewClose => 'Taakweergave sluiten';

  @override
  String get overviewEmpty => 'Geen vensters op dit bureaublad';

  @override
  String get settingsTouchMode => 'Aanraakmodus';

  @override
  String get settingsTouchModeKeywords =>
      'touchscreen vinger tablet grotere knoppen titelbalk';

  @override
  String get settingsShowClock => 'Klok tonen';

  @override
  String get settingsShowClockKeywords => 'datum tijd';

  @override
  String get settingsDesktopBadge => 'Naam van bureaublad tonen bij wisselen';

  @override
  String get settingsDesktopBadgeKeywords => 'virtuele bureaubladen indicator';

  @override
  String get settingsDesktopIcons => 'Bureaubladpictogrammen tonen';

  @override
  String get settingsDesktopIconsKeywords => 'apps snelkoppelingen';

  @override
  String get desktopWidgets => 'Widgets';

  @override
  String get widgetMediaControls => 'Mediabediening';

  @override
  String get widgetClock => 'Klok';

  @override
  String get widgetCalendar => 'Agenda';

  @override
  String get widgetBattery => 'Batterij';

  @override
  String get widgetNothingPlaying => 'Er wordt niets afgespeeld';

  @override
  String get widgetRemove => 'Widget verwijderen';

  @override
  String get settingsMediaWidget => 'Mediabediening tonen';

  @override
  String get settingsMediaWidgetKeywords => 'muziek nummer speler afspelen';

  @override
  String get settingsDesktopIconSize => 'Grootte van bureaubladpictogrammen';

  @override
  String get settingsDesktopIconSizeKeywords => 'groter kleiner';

  @override
  String get settingsDockBehavior => 'Als vensters het Dock bedekken';

  @override
  String get settingsDockBehaviorKeywords => 'automatisch verbergen taakbalk';

  @override
  String get settingsDockActiveOnly => 'Alleen voor het actieve venster';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock bedekken focus';

  @override
  String get settingsDockEdge => 'Rand voor het Dock';

  @override
  String get settingsDockEdgeKeywords => 'positie';

  @override
  String get settingsDockSize => 'Grootte van het Dock';

  @override
  String get settingsDockSizeKeywords => 'pictogrammen groter kleiner';

  @override
  String get settingsIndicator => 'Markering open apps';

  @override
  String get settingsIndicatorKeywords =>
      'indicator stip balk actief app breedte lengte';

  @override
  String get settingsIndicatorDot => 'Stip';

  @override
  String get settingsDockedSize => 'Pictogramgrootte vastgemaakt';

  @override
  String get settingsDockedSizeKeywords => 'strook klein';

  @override
  String get settingsDockedStyle => 'Stijl vastgemaakt';

  @override
  String get settingsDockedStyleKeywords => 'strook lengte';

  @override
  String get settingsMagnify => 'Vergroten bij aanwijzen';

  @override
  String get settingsMagnifyKeywords => 'dock zoom vergroten pictogrammen';

  @override
  String get settingsSingleClick => 'Bestanden met één klik openen';

  @override
  String get settingsSingleClickKeywords =>
      'enkele klik dubbelklik verkenner mappen tikken';

  @override
  String get settingsExpandOnGo =>
      'Mappen in de zijbalk openklappen tijdens het navigeren';

  @override
  String get settingsExpandOnGoKeywords =>
      'uitvouwen boom zijbalk mappen klikken navigeren';

  @override
  String get settingsEdgeSnap => 'Uitlijnen aan schermranden';

  @override
  String get settingsEdgeSnapKeywords => 'tegels slepen hoeken';

  @override
  String get settingsLayout => 'Indeling';

  @override
  String get settingsLayoutKeywords => 'opslaan herstellen vensterposities';

  @override
  String get settingsRestoreOnStart =>
      'Opgeslagen indeling openen bij opstarten';

  @override
  String get settingsRestoreOnStartKeywords =>
      'herstellen bij opstarten hervatten';

  @override
  String get settingsPinnedApps => 'Vastgezette apps';

  @override
  String get settingsPinnedAppsKeywords => 'vastzetten losmaken taakbalk';

  @override
  String get settingsChooseSection => 'Onderdeel kiezen';

  @override
  String get settingsSearch => 'Instellingen zoeken';

  @override
  String get settingsNoMatches => 'Geen passende instellingen';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultaten',
      one: '1 resultaat',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip =>
      'Gewijzigd · Selecteer om terug te zetten';

  @override
  String settingsResetToDefault(String setting) {
    return '$setting terugzetten naar standaard';
  }

  @override
  String get settingsReset => 'Terugzetten';

  @override
  String settingsResetPage(String page) {
    return '$page terugzetten';
  }

  @override
  String settingsResetPageTitle(String page) {
    return '$page terugzetten?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Zet $setting terug naar de standaardwaarde.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Zet de $count instellingen die je op deze pagina hebt gewijzigd terug naar de standaardwaarden.',
      one: 'Zet de instelling die je op deze pagina hebt gewijzigd terug naar de standaardwaarde.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Indeling opgeslagen';

  @override
  String get settingsLayoutNotSaved => 'Kan indeling niet opslaan';

  @override
  String get settingsLayoutRestored => 'Indeling hersteld';

  @override
  String get settingsLayoutNotRestored => 'Kan indeling niet herstellen';

  @override
  String get settingsLayoutUnreadable =>
      'Kan indeling niet lezen. Selecteer Indeling herstellen om het opnieuw te proberen.';

  @override
  String get settingsWindowLayout => 'Vensterindeling';

  @override
  String get settingsLayoutHint =>
      'Slaat open apps en vensterposities op. Concepten blijven in het geheugen.';

  @override
  String get settingsSaveLayout => 'Indeling opslaan';

  @override
  String get settingsRestoreLayout => 'Indeling herstellen';

  @override
  String get settingsPictureUnusable =>
      'Die afbeelding kan niet worden gebruikt.';

  @override
  String get settingsChooseAnother => 'Andere kiezen';

  @override
  String get settingsRemovePicture => 'Afbeelding verwijderen';

  @override
  String get settingsPictureHint =>
      'Om een afbeelding te gebruiken, open je die in Bestanden en kies je Instellen als achtergrond.';

  @override
  String get settingsChoosePicture => 'Afbeelding kiezen';

  @override
  String get settingsPicture => 'Afbeelding';

  @override
  String get settingsPictureMore => 'Afbeelding…';

  @override
  String get shortcutsConflicts => 'Conflicten';

  @override
  String get shortcutsConflictsKeywords =>
      'sneltoetsen toetsenbord toetsindeling conflict conflicten';

  @override
  String get shortcutsKeyboard => 'Toetsenbord';

  @override
  String get shortcutsKeyboardKeywords =>
      'toetsindeling profiel standaard navigatie voorinstelling';

  @override
  String get shortcutsCommandKeywords => 'toetsenbord toetsindeling';

  @override
  String get shortcutsCustomKeyword => 'aangepast';

  @override
  String get shortcutsReset => 'Sneltoetsen terugzetten';

  @override
  String get shortcutsResetKeywords => 'toetsenbord toetsindeling standaard';

  @override
  String get shortcutsProfile => 'Sneltoetsprofiel';

  @override
  String get shortcutsStandardHint =>
      'Gebruik letters en cijfers. Selecteer een opdracht om die te bewerken.';

  @override
  String get shortcutsNavigationHint =>
      'Gebruik de pijltoetsen om uit te lijnen en Page Up of Page Down om te wisselen.';

  @override
  String get shortcutsPromptDesktop =>
      'Druk op een sneltoets met Ctrl of Alt, of op een functietoets, of kies er hieronder een.';

  @override
  String get shortcutsPromptApp =>
      'Druk op een sneltoets of kies er hieronder een.';

  @override
  String get shortcutsPromptMany =>
      'Druk op een sneltoets. Toepassen maakt hem de enige, Toevoegen houdt de andere.';

  @override
  String get shortcutsEditCustom => 'Aangepaste sneltoets bewerken';

  @override
  String get shortcutsEdit => 'Sneltoets bewerken';

  @override
  String get shortcutsResetTitle => 'Sneltoetsen terugzetten?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Verwijdert je wijzigingen in het profiel $profile en in app-sneltoetsen. Andere profielen houden hun sneltoetsen.';
  }

  @override
  String get shortcutsAdd => 'Toevoegen';

  @override
  String get shortcutsApply => 'Toepassen';

  @override
  String get shortcutsMoveHere => 'Hierheen verplaatsen';

  @override
  String get shortcutsChoose => 'Sneltoets kiezen';

  @override
  String get shortcutsUnassign => 'Toewijzing opheffen';

  @override
  String get shortcutsUseDefault => 'Standaard gebruiken';

  @override
  String shortcutsRemove(String keys) {
    return '$keys verwijderen';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sneltoetsen voeren meer dan één opdracht uit',
      one: 'Een sneltoets voert twee opdrachten uit',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Wijzigen';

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
