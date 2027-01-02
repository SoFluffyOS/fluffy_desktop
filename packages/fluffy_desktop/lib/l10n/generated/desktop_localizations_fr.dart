// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class DesktopLocalizationsFr extends DesktopLocalizations {
  DesktopLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appOpen => 'Ouvrir';

  @override
  String get appOpenNewWindow => 'Ouvrir une nouvelle fenêtre';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Fenêtre $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Agrandir';

  @override
  String get windowClose => 'Fermer';

  @override
  String get windowMenu => 'Menu de la fenêtre';

  @override
  String get windowSnapLeft => 'Ancrer à gauche';

  @override
  String get windowSnapRight => 'Ancrer à droite';

  @override
  String windowOpening(String app) {
    return 'Ouverture de $app';
  }

  @override
  String get windowAccessDenied => 'Accès refusé';

  @override
  String get windowDisconnected => 'Déconnecté';

  @override
  String get windowLaunchFailed => 'Impossible de lancer l’app';

  @override
  String get retry => 'Réessayer';

  @override
  String get snapLeftHalf => 'Moitié gauche';

  @override
  String get snapRightHalf => 'Moitié droite';

  @override
  String get snapTopLeft => 'En haut à gauche';

  @override
  String get snapTopRight => 'En haut à droite';

  @override
  String get snapBottomLeft => 'En bas à gauche';

  @override
  String get snapBottomRight => 'En bas à droite';

  @override
  String get snapLeftThird => 'Tiers gauche';

  @override
  String get snapMiddleThird => 'Tiers central';

  @override
  String get snapRightThird => 'Tiers droit';

  @override
  String get dockShow => 'Afficher le Dock';

  @override
  String get dockPin => 'Épingler au Dock';

  @override
  String get dockUnpin => 'Désépingler du Dock';

  @override
  String get launcherShow => 'Afficher le lanceur';

  @override
  String get launcherClose => 'Fermer le lanceur';

  @override
  String get desktop => 'Bureau';

  @override
  String get desktopMenu => 'Menu du bureau';

  @override
  String get desktopSettings => 'Réglages';

  @override
  String get desktopLightTheme => 'Utiliser le thème clair';

  @override
  String get desktopDarkTheme => 'Utiliser le thème sombre';

  @override
  String get desktopSideBySide => 'Disposer côte à côte';

  @override
  String get desktopMinimizeAll => 'Tout réduire';

  @override
  String desktopNumber(int number) {
    return 'Bureau $number';
  }

  @override
  String get desktopIconAdd => 'Ajouter au bureau';

  @override
  String get desktopIconRemove => 'Retirer du bureau';

  @override
  String get desktopIconsSmall => 'Petites icônes';

  @override
  String get desktopIconsMedium => 'Icônes moyennes';

  @override
  String get desktopIconsLarge => 'Grandes icônes';

  @override
  String get desktopRefresh => 'Actualiser';

  @override
  String get desktopView => 'Affichage';

  @override
  String get desktopArrange => 'Organiser';

  @override
  String get desktops => 'Bureaux';

  @override
  String desktopPosition(int number, int total) {
    return 'Bureau $number sur $total';
  }

  @override
  String get desktopNew => 'Nouveau bureau';

  @override
  String desktopClose(int number) {
    return 'Fermer le bureau $number';
  }

  @override
  String get windowMoveToNewDesktop => 'Déplacer vers un nouveau bureau';

  @override
  String get windowSnap => 'Ancrer';

  @override
  String get windowKeepOnTop => 'Garder au premier plan';

  @override
  String get windowMoveTo => 'Déplacer vers';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Système';

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => 'Standard';

  @override
  String get shortcutsProfileNavigation => 'Navigation';

  @override
  String get shortcutsShowLauncher => 'Afficher le lanceur';

  @override
  String get shortcutsShowNotifications => 'Afficher les notifications';

  @override
  String get clipboardHistory => 'Historique du presse-papiers';

  @override
  String get clipboardEmpty => 'Rien de copié pour l’instant';

  @override
  String get clipboardRemove => 'Retirer un texte';

  @override
  String get clipboardClear => 'Effacer l’historique';

  @override
  String get shortcutsScreenshot => 'Faire une capture d’écran';

  @override
  String get shortcutsNextWindow => 'Fenêtre suivante';

  @override
  String get shortcutsPreviousWindow => 'Fenêtre précédente';

  @override
  String get shortcutsCloseWindow => 'Fermer la fenêtre';

  @override
  String get shortcutsMinimizeWindow => 'Réduire la fenêtre';

  @override
  String get shortcutsToggleMaximize => 'Agrandir ou restaurer';

  @override
  String get shortcutsRestoreWindow => 'Restaurer la fenêtre';

  @override
  String get shortcutsSnapLeft => 'Ancrer à gauche';

  @override
  String get shortcutsSnapRight => 'Ancrer à droite';

  @override
  String get shortcutsSnapTopLeft => 'Ancrer en haut à gauche';

  @override
  String get shortcutsSnapTopRight => 'Ancrer en haut à droite';

  @override
  String get shortcutsSnapBottomLeft => 'Ancrer en bas à gauche';

  @override
  String get shortcutsSnapBottomRight => 'Ancrer en bas à droite';

  @override
  String get shortcutsOpenSettings => 'Ouvrir les Réglages';

  @override
  String get shortcutsPreviousDesktop => 'Bureau précédent';

  @override
  String get shortcutsNextDesktop => 'Bureau suivant';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Déplacer la fenêtre vers le bureau précédent';

  @override
  String get shortcutsMoveToNextDesktop =>
      'Déplacer la fenêtre vers le bureau suivant';

  @override
  String get shortcutsUnassigned => 'Non attribué';

  @override
  String get shortcutsReserved =>
      'Raccourci réservé. Choisissez une autre combinaison.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Déjà utilisé par $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app : $command';
  }

  @override
  String get prefsDockShrink => 'Réduire contre le bord';

  @override
  String get prefsDockHide =>
      'Masquer jusqu’à ce que le pointeur atteigne le bord';

  @override
  String get prefsDockOverlap => 'Laisser les fenêtres passer dessus';

  @override
  String get prefsDockDocked => 'Le garder ancré';

  @override
  String get prefsEdgeBottom => 'En bas';

  @override
  String get prefsEdgeLeft => 'À gauche';

  @override
  String get prefsEdgeRight => 'À droite';

  @override
  String get prefsDockedFit => 'Ajusté aux icônes';

  @override
  String get prefsDockedFull => 'Toute la longueur du bord';

  @override
  String get prefsWallpaperFill => 'Remplir';

  @override
  String get prefsWallpaperFit => 'Ajuster';

  @override
  String get cancel => 'Annuler';

  @override
  String get editorQuickNote => 'Note rapide';

  @override
  String get editorUndo => 'Annuler';

  @override
  String get editorRedo => 'Rétablir';

  @override
  String get editorFind => 'Rechercher';

  @override
  String get editorFindNext => 'Résultat suivant';

  @override
  String get editorFindPrevious => 'Résultat précédent';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString sur $totalString';
  }

  @override
  String get editorFindNone => 'Aucun résultat';

  @override
  String get editorFindClose => 'Fermer la recherche';

  @override
  String get editorFindReplace => 'Rechercher et remplacer';

  @override
  String get editorReplaceWith => 'Remplacer par';

  @override
  String get editorReplace => 'Remplacer';

  @override
  String get editorReplaceAll => 'Tout remplacer';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString remplacés',
      one: '1 remplacé',
    );
    return '$_temp0';
  }

  @override
  String get editorTextSize => 'Taille du texte';

  @override
  String get editorSizeSmall => 'Petite';

  @override
  String get editorSizeDefault => 'Par défaut';

  @override
  String get editorSizeLarge => 'Grande';

  @override
  String get editorSizeExtraLarge => 'Très grande';

  @override
  String get editorNewNote => 'Nouvelle note';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots',
      one: '1 mot',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caractères',
      one: '1 caractère',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'En mémoire';

  @override
  String get editorInMemoryHint => 'Fermer cette fenêtre efface le brouillon.';

  @override
  String get editorHint => 'Commencez à écrire…';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsDockWindows => 'Dock et fenêtres';

  @override
  String get settingsShortcuts => 'Raccourcis';

  @override
  String get settingsLanguageKeywords => 'traduire traduction';

  @override
  String get settingsModifiedKeyword => 'modifié';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get settingsThemeKeywords =>
      'sombre clair mode couleur apparence automatique système';

  @override
  String get prefsThemeAutomatic => 'Automatique';

  @override
  String get prefsThemeLight => 'Clair';

  @override
  String get prefsThemeDark => 'Sombre';

  @override
  String get settingsAccentColor => 'Couleur d’accentuation';

  @override
  String get settingsAccentColorKeywords => 'surbrillance';

  @override
  String get settingsWallpaper => 'Fond d’écran';

  @override
  String get settingsWallpaperKeywords =>
      'arrière-plan image photo personnalisé remplir ajuster';

  @override
  String get settingsTransparency => 'Transparence';

  @override
  String get settingsTransparencyKeywords => 'flou verre dépoli';

  @override
  String get settingsGlassWindows => 'Fenêtres en verre';

  @override
  String get settingsGlassWindowsKeywords =>
      'verre liquide transparent barre de titre flou';

  @override
  String get settingsIslands => 'Îlots';

  @override
  String get settingsIslandsKeywords =>
      'arrondi panneaux cartes espaces disposition';

  @override
  String get settingsCornerRadius => 'Rayon des coins';

  @override
  String get settingsCornerRadiusKeywords => 'coins arrondis fenêtres';

  @override
  String get settingsSpacing => 'Espacement';

  @override
  String get settingsSpacingKeywords => 'écart entre îlots marge';

  @override
  String get settingsReduceMotion => 'Réduire les animations';

  @override
  String get settingsReduceMotionKeywords =>
      'désactiver animations accessibilité mouvement';

  @override
  String get shortcutsSectionDesktop => 'Bureau';

  @override
  String get shortcutsSectionWindows => 'Fenêtres';

  @override
  String get shortcutsSectionSnap => 'Ancrage';

  @override
  String get shortcutsSectionDesktops => 'Bureaux virtuels';

  @override
  String get shortcutsShowOverview => 'Afficher la vue des tâches';

  @override
  String get overview => 'Vue des tâches';

  @override
  String get overviewClose => 'Fermer la vue des tâches';

  @override
  String get overviewEmpty => 'Aucune fenêtre sur ce bureau';

  @override
  String get settingsTouchMode => 'Mode tactile';

  @override
  String get settingsTouchModeKeywords =>
      'écran tactile doigt tablette gros boutons barre de titre';

  @override
  String get settingsShowClock => 'Afficher l’horloge';

  @override
  String get settingsShowClockKeywords => 'date heure';

  @override
  String get settingsDesktopBadge => 'Afficher le nom du bureau en changeant';

  @override
  String get settingsDesktopBadgeKeywords => 'bureaux virtuels indicateur';

  @override
  String get settingsDesktopIcons => 'Afficher les icônes du bureau';

  @override
  String get settingsDesktopIconsKeywords => 'apps raccourcis icônes';

  @override
  String get desktopWidgets => 'Widgets';

  @override
  String get widgetMediaControls => 'Commandes multimédia';

  @override
  String get widgetClock => 'Horloge';

  @override
  String get widgetCalendar => 'Calendrier';

  @override
  String get widgetBattery => 'Batterie';

  @override
  String get widgetNothingPlaying => 'Aucune lecture en cours';

  @override
  String get widgetRemove => 'Retirer le widget';

  @override
  String get settingsMediaWidget => 'Afficher les commandes multimédia';

  @override
  String get settingsMediaWidgetKeywords => 'musique chanson lecteur lecture';

  @override
  String get settingsDesktopIconSize => 'Taille des icônes du bureau';

  @override
  String get settingsDesktopIconSizeKeywords => 'plus grand plus petit';

  @override
  String get settingsDockBehavior => 'Quand des fenêtres recouvrent le Dock';

  @override
  String get settingsDockBehaviorKeywords =>
      'masquer automatiquement barre des tâches';

  @override
  String get settingsDockActiveOnly => 'Seulement pour la fenêtre active';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock recouvrir active';

  @override
  String get settingsDockEdge => 'Bord du Dock';

  @override
  String get settingsDockEdgeKeywords => 'position';

  @override
  String get settingsDockSize => 'Taille du Dock';

  @override
  String get settingsDockSizeKeywords => 'icônes plus grandes plus petites';

  @override
  String get settingsIndicator => 'Marque des apps ouvertes';

  @override
  String get settingsIndicatorKeywords =>
      'indicateur point barre en cours active app largeur longueur';

  @override
  String get settingsIndicatorDot => 'Point';

  @override
  String get settingsDockedSize => 'Taille des icônes ancré';

  @override
  String get settingsDockedSizeKeywords => 'bande petit';

  @override
  String get settingsDockedStyle => 'Style ancré';

  @override
  String get settingsDockedStyleKeywords => 'bande longueur';

  @override
  String get settingsMagnify => 'Agrandir au survol';

  @override
  String get settingsMagnifyKeywords => 'dock zoom agrandissement icônes';

  @override
  String get settingsSingleClick => 'Ouvrir les fichiers d’un seul clic';

  @override
  String get settingsSingleClickKeywords =>
      'simple clic double clic explorateur dossiers toucher';

  @override
  String get settingsExpandOnGo =>
      'Déplier les dossiers dans la barre latérale en naviguant';

  @override
  String get settingsExpandOnGoKeywords =>
      'déplier arborescence barre latérale dossiers clic naviguer';

  @override
  String get settingsEdgeSnap => 'Ancrer aux bords de l’écran';

  @override
  String get settingsEdgeSnapKeywords => 'mosaïque glisser coins';

  @override
  String get settingsLayout => 'Disposition';

  @override
  String get settingsLayoutKeywords =>
      'enregistrer restaurer positions des fenêtres';

  @override
  String get settingsRestoreOnStart =>
      'Ouvrir la disposition enregistrée au démarrage';

  @override
  String get settingsRestoreOnStartKeywords =>
      'restaurer au démarrage reprendre';

  @override
  String get settingsPinnedApps => 'Apps épinglées';

  @override
  String get settingsPinnedAppsKeywords =>
      'épingler désépingler barre des tâches';

  @override
  String get settingsChooseSection => 'Choisir une section';

  @override
  String get settingsSearch => 'Rechercher dans les réglages';

  @override
  String get settingsNoMatches => 'Aucun réglage correspondant';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats',
      one: '1 résultat',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip =>
      'Modifié · Sélectionnez pour réinitialiser';

  @override
  String settingsResetToDefault(String setting) {
    return 'Rétablir la valeur par défaut de $setting';
  }

  @override
  String get settingsReset => 'Réinitialiser';

  @override
  String settingsResetPage(String page) {
    return 'Réinitialiser $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return 'Réinitialiser $page ?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Rétablit la valeur par défaut de $setting.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Rétablit les valeurs par défaut des $count réglages modifiés sur cette page.',
      one: 'Rétablit la valeur par défaut du réglage modifié sur cette page.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Disposition enregistrée';

  @override
  String get settingsLayoutNotSaved =>
      'Impossible d’enregistrer la disposition';

  @override
  String get settingsLayoutRestored => 'Disposition restaurée';

  @override
  String get settingsLayoutNotRestored =>
      'Impossible de restaurer la disposition';

  @override
  String get settingsLayoutUnreadable =>
      'Impossible de lire la disposition. Sélectionnez Restaurer la disposition pour réessayer.';

  @override
  String get settingsWindowLayout => 'Disposition des fenêtres';

  @override
  String get settingsLayoutHint =>
      'Enregistre les apps ouvertes et la position des fenêtres. Les brouillons restent en mémoire.';

  @override
  String get settingsSaveLayout => 'Enregistrer la disposition';

  @override
  String get settingsRestoreLayout => 'Restaurer la disposition';

  @override
  String get settingsPictureUnusable =>
      'Cette image ne peut pas être utilisée.';

  @override
  String get settingsChooseAnother => 'En choisir une autre';

  @override
  String get settingsRemovePicture => 'Supprimer l’image';

  @override
  String get settingsPictureHint =>
      'Pour utiliser une image, ouvrez-la dans Fichiers et choisissez Définir comme fond d’écran.';

  @override
  String get settingsChoosePicture => 'Choisir une image';

  @override
  String get settingsPicture => 'Image';

  @override
  String get settingsPictureMore => 'Image…';

  @override
  String get shortcutsConflicts => 'Conflits';

  @override
  String get shortcutsConflictsKeywords =>
      'raccourcis clavier touches conflit conflits';

  @override
  String get shortcutsKeyboard => 'Clavier';

  @override
  String get shortcutsKeyboardKeywords =>
      'touches profil standard navigation préréglage';

  @override
  String get shortcutsCommandKeywords => 'clavier touches';

  @override
  String get shortcutsCustomKeyword => 'personnalisé';

  @override
  String get shortcutsReset => 'Réinitialiser les raccourcis';

  @override
  String get shortcutsResetKeywords => 'clavier touches par défaut';

  @override
  String get shortcutsProfile => 'Profil de raccourcis';

  @override
  String get shortcutsStandardHint =>
      'Utilisez des lettres et des chiffres. Sélectionnez une commande pour la modifier.';

  @override
  String get shortcutsNavigationHint =>
      'Utilisez les flèches pour ancrer et Pg préc ou Pg suiv pour changer.';

  @override
  String get shortcutsPromptDesktop =>
      'Appuyez sur un raccourci avec Ctrl ou Alt, ou sur une touche de fonction, ou choisissez-en un ci-dessous.';

  @override
  String get shortcutsPromptApp =>
      'Appuyez sur un raccourci ou choisissez-en un ci-dessous.';

  @override
  String get shortcutsPromptMany =>
      'Appuyez sur un raccourci. Appliquer en fait le seul, Ajouter garde les autres.';

  @override
  String get shortcutsEditCustom => 'Modifier le raccourci personnalisé';

  @override
  String get shortcutsEdit => 'Modifier le raccourci';

  @override
  String get shortcutsResetTitle => 'Réinitialiser les raccourcis ?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Supprime vos modifications du profil $profile et des raccourcis des apps. Les autres profils gardent leurs raccourcis.';
  }

  @override
  String get shortcutsAdd => 'Ajouter';

  @override
  String get shortcutsApply => 'Appliquer';

  @override
  String get shortcutsMoveHere => 'Le déplacer ici';

  @override
  String get shortcutsChoose => 'Choisir un raccourci';

  @override
  String get shortcutsUnassign => 'Retirer';

  @override
  String get shortcutsUseDefault => 'Utiliser la valeur par défaut';

  @override
  String shortcutsRemove(String keys) {
    return 'Retirer $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raccourcis lancent plusieurs commandes',
      one: 'Un raccourci lance deux commandes',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys : $commands';
  }

  @override
  String get shortcutsChange => 'Modifier';
}
