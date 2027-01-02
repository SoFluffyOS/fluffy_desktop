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
  String get snapLeftThird => 'Terzo sinistro';

  @override
  String get snapMiddleThird => 'Terzo centrale';

  @override
  String get snapRightThird => 'Terzo destro';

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
  String get windowKeepOnTop => 'Tieni in primo piano';

  @override
  String get windowMoveTo => 'Sposta in';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageSystem => 'Sistema';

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
  String get clipboardHistory => 'Cronologia appunti';

  @override
  String get clipboardEmpty => 'Ancora nulla di copiato';

  @override
  String get clipboardRemove => 'Rimuovi un testo';

  @override
  String get clipboardClear => 'Cancella cronologia';

  @override
  String get shortcutsScreenshot => 'Acquisisci schermata';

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
  String get cancel => 'Annulla';

  @override
  String get editorQuickNote => 'Nota rapida';

  @override
  String get editorUndo => 'Annulla';

  @override
  String get editorRedo => 'Ripeti';

  @override
  String get editorFind => 'Cerca';

  @override
  String get editorFindNext => 'Risultato successivo';

  @override
  String get editorFindPrevious => 'Risultato precedente';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString di $totalString';
  }

  @override
  String get editorFindNone => 'Nessun risultato';

  @override
  String get editorFindClose => 'Chiudi ricerca';

  @override
  String get editorFindReplace => 'Cerca e sostituisci';

  @override
  String get editorReplaceWith => 'Sostituisci con';

  @override
  String get editorReplace => 'Sostituisci';

  @override
  String get editorReplaceAll => 'Sostituisci tutto';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sostituiti',
      one: '1 sostituito',
    );
    return '$_temp0';
  }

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
}
