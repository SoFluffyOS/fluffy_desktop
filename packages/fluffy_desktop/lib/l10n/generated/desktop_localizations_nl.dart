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
  String get snapLeftThird => 'Linker derde';

  @override
  String get snapMiddleThird => 'Middelste derde';

  @override
  String get snapRightThird => 'Rechter derde';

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
  String get windowKeepOnTop => 'Op voorgrond houden';

  @override
  String get windowMoveTo => 'Verplaatsen naar';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsLanguageSystem => 'Systeem';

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
  String get clipboardHistory => 'Klembordgeschiedenis';

  @override
  String get clipboardEmpty => 'Nog niets gekopieerd';

  @override
  String get clipboardRemove => 'Eén tekst verwijderen';

  @override
  String get clipboardClear => 'Geschiedenis wissen';

  @override
  String get shortcutsScreenshot => 'Schermafbeelding maken';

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
  String get cancel => 'Annuleren';

  @override
  String get editorQuickNote => 'Snelle notitie';

  @override
  String get editorUndo => 'Ongedaan maken';

  @override
  String get editorRedo => 'Opnieuw';

  @override
  String get editorFind => 'Zoeken';

  @override
  String get editorFindNext => 'Volgende resultaat';

  @override
  String get editorFindPrevious => 'Vorige resultaat';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString van $totalString';
  }

  @override
  String get editorFindNone => 'Geen resultaten';

  @override
  String get editorFindClose => 'Zoeken sluiten';

  @override
  String get editorFindReplace => 'Zoeken en vervangen';

  @override
  String get editorReplaceWith => 'Vervangen door';

  @override
  String get editorReplace => 'Vervangen';

  @override
  String get editorReplaceAll => 'Alles vervangen';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString vervangen',
    );
    return '$_temp0';
  }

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
}
