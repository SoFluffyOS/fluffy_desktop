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
  String get snapLeftThird => 'Linkes Drittel';

  @override
  String get snapMiddleThird => 'Mittleres Drittel';

  @override
  String get snapRightThird => 'Rechtes Drittel';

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
  String get windowKeepOnTop => 'Im Vordergrund halten';

  @override
  String get windowMoveTo => 'Verschieben nach';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'System';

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
  String get clipboardHistory => 'Zwischenablageverlauf';

  @override
  String get clipboardEmpty => 'Noch nichts kopiert';

  @override
  String get clipboardRemove => 'Einen Text entfernen';

  @override
  String get clipboardClear => 'Verlauf löschen';

  @override
  String get shortcutsScreenshot => 'Screenshot aufnehmen';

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
  String get cancel => 'Abbrechen';

  @override
  String get editorQuickNote => 'Schnelle Notiz';

  @override
  String get editorUndo => 'Rückgängig';

  @override
  String get editorRedo => 'Wiederholen';

  @override
  String get editorFind => 'Suchen';

  @override
  String get editorFindNext => 'Nächster Treffer';

  @override
  String get editorFindPrevious => 'Vorheriger Treffer';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString von $totalString';
  }

  @override
  String get editorFindNone => 'Keine Treffer';

  @override
  String get editorFindClose => 'Suche schließen';

  @override
  String get editorFindReplace => 'Suchen und ersetzen';

  @override
  String get editorReplaceWith => 'Ersetzen durch';

  @override
  String get editorReplace => 'Ersetzen';

  @override
  String get editorReplaceAll => 'Alle ersetzen';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ersetzt',
    );
    return '$_temp0';
  }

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
}
