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
  String get windowMoveTo => 'Déplacer vers';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Système';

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
  String get shortcutsShowLauncher => 'Afficher le lanceur';

  @override
  String get shortcutsShowNotifications => 'Afficher les notifications';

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
  String get filesTitle => 'Fichiers';

  @override
  String get filesNewTab => 'Nouvel onglet';

  @override
  String get filesCloseTab => 'Fermer l’onglet';

  @override
  String get filesReopenTab => 'Rouvrir l’onglet fermé';

  @override
  String get filesNextTab => 'Onglet suivant';

  @override
  String get filesPreviousTab => 'Onglet précédent';

  @override
  String get filesOpenFolderInNewTab =>
      'Ouvrir le dossier dans un nouvel onglet';

  @override
  String get filesFilterFolder => 'Filtrer ce dossier';

  @override
  String get filesTypeLocation => 'Saisir un emplacement';

  @override
  String get filesBack => 'Précédent';

  @override
  String get filesForward => 'Suivant';

  @override
  String get filesUpOneLevel => 'Dossier parent';

  @override
  String get filesOpen => 'Ouvrir';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ouvrir dans de nouveaux onglets',
      one: 'Ouvrir dans un nouvel onglet',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Aperçu';

  @override
  String get filesSetAsWallpaper => 'Définir comme fond d’écran';

  @override
  String get filesCut => 'Couper';

  @override
  String get filesCopy => 'Copier';

  @override
  String get filesPaste => 'Coller';

  @override
  String filesPasteNamed(String name) {
    return 'Coller « $name »';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Coller $count éléments',
      one: 'Coller 1 élément',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Coller dans le dossier';

  @override
  String get filesRename => 'Renommer';

  @override
  String get filesMoveToTrash => 'Mettre à la corbeille';

  @override
  String get filesMoveToRecycleBin => 'Déplacer vers la Corbeille';

  @override
  String get filesDeletePermanently => 'Supprimer définitivement';

  @override
  String get filesDelete => 'Supprimer';

  @override
  String get filesPinToSidebar => 'Épingler à la barre latérale';

  @override
  String get filesUnpinFromSidebar => 'Désépingler de la barre latérale';

  @override
  String get filesCopyPath => 'Copier le chemin';

  @override
  String get filesRestore => 'Restaurer';

  @override
  String get filesEmptyTrash => 'Vider la corbeille';

  @override
  String get filesRefresh => 'Actualiser';

  @override
  String get filesNewFolder => 'Nouveau dossier';

  @override
  String get filesNewFolderName => 'Nouveau dossier';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Nouveau dossier ($number)';
  }

  @override
  String get filesUndo => 'Annuler';

  @override
  String get filesUndoNewFolder => 'Annuler le nouveau dossier';

  @override
  String get filesUndoRename => 'Annuler le renommage';

  @override
  String get filesUndoTrash => 'Annuler la mise à la corbeille';

  @override
  String get filesUndoMove => 'Annuler le déplacement';

  @override
  String get filesUndoCopy => 'Annuler la copie';

  @override
  String filesUndoFailed(String problem) {
    return 'Cette modification ne peut plus être annulée. $problem';
  }

  @override
  String get filesSelectAll => 'Tout sélectionner';

  @override
  String get filesViewList => 'Liste';

  @override
  String get filesViewGrid => 'Grille';

  @override
  String get filesViewDetails => 'Détails';

  @override
  String get filesSortByName => 'Trier par nom';

  @override
  String get filesSortByModified => 'Trier par date de modification';

  @override
  String get filesSortBySize => 'Trier par taille';

  @override
  String get filesSortByType => 'Trier par type';

  @override
  String get filesShowHidden => 'Afficher les fichiers cachés';

  @override
  String get filesHideHidden => 'Masquer les fichiers cachés';

  @override
  String get filesMoreActions => 'Plus d’actions';

  @override
  String get filesActions => 'Actions';

  @override
  String get filesSort => 'Trier';

  @override
  String get filesView => 'Affichage';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu : $value';
  }

  @override
  String get filesName => 'Nom';

  @override
  String get filesDateModified => 'Date de modification';

  @override
  String get filesSize => 'Taille';

  @override
  String get filesType => 'Type';

  @override
  String get filesClearSelection => 'Effacer la sélection';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sélectionnés',
      one: '1 sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Autoriser l’accès';

  @override
  String get filesReconnect => 'Reconnecter';

  @override
  String filesRecycleOneTitle(String name) {
    return 'Déplacer « $name » vers la Corbeille ?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Déplacer $count éléments vers la Corbeille ?',
      one: 'Déplacer 1 élément vers la Corbeille ?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Vous pourrez les restaurer depuis la Corbeille, mais pas avec Annuler.';

  @override
  String filesDeleteOneTitle(String name) {
    return 'Supprimer définitivement « $name » ?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer définitivement $count éléments ?',
      one: 'Supprimer définitivement 1 élément ?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Cette action est irréversible.';

  @override
  String get filesDeleteForeverBody =>
      'Ils n’iront pas dans la corbeille, et cette action est irréversible.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Vider la corbeille de $place ?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments seront supprimés définitivement. Cette action est irréversible.',
      one: '1 élément sera supprimé définitivement. Cette action est irréversible.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name est trop grand pour servir de fond d’écran.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name ne peut pas servir de fond d’écran.';
  }

  @override
  String filesNotFound(String location) {
    return '$location introuvable';
  }

  @override
  String get filesNoSources => 'Aucun fichier à afficher';

  @override
  String get filesNoSourcesBody => 'Ce bureau n’a aucune source de fichiers.';

  @override
  String filesToday(String time) {
    return 'Aujourd’hui $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Hier $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '« $name » n’existe plus.';
  }

  @override
  String get filesProblemNotFoundItem => 'Cet élément n’existe plus.';

  @override
  String filesProblemExists(String name) {
    return 'Un élément nommé « $name » existe déjà ici.';
  }

  @override
  String get filesProblemExistsItem =>
      'Un élément portant ce nom existe déjà ici.';

  @override
  String get filesProblemDenied =>
      'Vous n’avez pas l’autorisation de faire cela ici.';

  @override
  String get filesProblemNoSpace => 'Espace insuffisant.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'Espace insuffisant sur $place.';
  }

  @override
  String get filesProblemInvalidName => 'Ce nom ne peut pas être utilisé.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '« $name » ne peut pas servir de nom. Évitez \\ / : * ? \" < > | ainsi qu’un point ou une espace à la fin.';
  }

  @override
  String filesProblemBusy(String name) {
    return '« $name » est en cours d’utilisation. Fermez-le et réessayez.';
  }

  @override
  String get filesProblemBusyItem =>
      'Cet élément est en cours d’utilisation. Fermez-le et réessayez.';

  @override
  String get filesProblemUnsupported => 'Cet emplacement ne permet pas cela.';

  @override
  String filesProblemDisconnected(String place) {
    return '$place n’est pas connecté.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'L’appareil n’est pas connecté.';

  @override
  String get filesProblemCancelled => 'Arrêté.';

  @override
  String get filesProblemFailed => 'Un problème est survenu. Réessayez.';

  @override
  String get cancel => 'Annuler';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Impossible de copier « $name »',
      'move': 'Impossible de déplacer « $name »',
      'trash': 'Impossible de mettre « $name » à la corbeille',
      'delete': 'Impossible de supprimer « $name »',
      'restore': 'Impossible de restaurer « $name »',
      'other': 'Impossible de terminer avec « $name »',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Impossible de copier les éléments',
      'move': 'Impossible de déplacer les éléments',
      'trash': 'Impossible de mettre les éléments à la corbeille',
      'delete': 'Impossible de supprimer les éléments',
      'restore': 'Impossible de restaurer les éléments',
      'other': 'Impossible de terminer avec les éléments',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n’ont pas pu être copiés',
      one: '1 élément n’a pas pu être copié',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n’ont pas pu être déplacés',
      one: '1 élément n’a pas pu être déplacé',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n’ont pas pu être mis à la corbeille',
      one: '1 élément n’a pas pu être mis à la corbeille',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n’ont pas pu être supprimés',
      one: '1 élément n’a pas pu être supprimé',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n’ont pas pu être restaurés',
      one: '1 élément n’a pas pu être restauré',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Échec pour $count éléments',
      one: 'Échec pour 1 élément',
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
    return 'Un dossier nommé « $name » existe déjà ici';
  }

  @override
  String filesConflictItem(String name) {
    return 'Un élément nommé « $name » existe déjà ici';
  }

  @override
  String get filesConflictForAll => 'Faire de même pour tous les conflits';

  @override
  String get filesSkip => 'Ignorer';

  @override
  String get filesKeepBoth => 'Garder les deux';

  @override
  String get filesMerge => 'Fusionner';

  @override
  String get filesReplace => 'Remplacer';

  @override
  String get filesMergeHint =>
      'Fusionner réunit les éléments des deux dossiers. Pour les fichiers de même nom, la question est posée un par un.';

  @override
  String get filesReplaceHint =>
      'Remplacer met l’élément actuel à la corbeille quand c’est possible.';

  @override
  String get filesIncoming => 'Entrant';

  @override
  String get filesIncomingNewer => 'Entrant · plus récent';

  @override
  String get filesAlreadyHere => 'Déjà ici';

  @override
  String get filesAlreadyHereNewer => 'Déjà ici · plus récent';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Copie de « $name »',
      'copied': '« $name » copié',
      'moving': 'Déplacement de « $name »',
      'moved': '« $name » déplacé',
      'trashing': 'Mise à la corbeille de « $name »',
      'trashed': '« $name » mis à la corbeille',
      'deleting': 'Suppression de « $name »',
      'deleted': '« $name » supprimé',
      'restoring': 'Restauration de « $name »',
      'restored': '« $name » restauré',
      'other': '« $name »',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Copie de « $name » vers $target',
      'copied': '« $name » copié vers $target',
      'moving': 'Déplacement de « $name » vers $target',
      'moved': '« $name » déplacé vers $target',
      'other': '« $name » → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copie de $count éléments',
      one: 'Copie de 1 élément',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments copiés',
      one: '1 élément copié',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Déplacement de $count éléments',
      one: 'Déplacement de 1 élément',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments déplacés',
      one: '1 élément déplacé',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mise à la corbeille de $count éléments',
      one: 'Mise à la corbeille de 1 élément',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments mis à la corbeille',
      one: '1 élément mis à la corbeille',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Suppression de $count éléments',
      one: 'Suppression de 1 élément',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments supprimés',
      one: '1 élément supprimé',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restauration de $count éléments',
      one: 'Restauration de 1 élément',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments restaurés',
      one: '1 élément restauré',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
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
      other: 'Copie de $count éléments vers $target',
      one: 'Copie de 1 élément vers $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments copiés vers $target',
      one: '1 élément copié vers $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Déplacement de $count éléments vers $target',
      one: 'Déplacement de 1 élément vers $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments déplacés vers $target',
      one: '1 élément déplacé vers $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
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
      other: '$selected sur $count éléments sélectionnés',
      one: '$selected sur 1 élément sélectionné',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cachés',
      one: '1 caché',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'filtré';

  @override
  String get filesReadOnly => 'Lecture seule';

  @override
  String get filesSomeFailed => 'Certains éléments ont échoué';

  @override
  String get filesOperationsDone => 'Terminé';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opérations',
      one: '1 opération',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Opérations sur les fichiers : $status';
  }

  @override
  String get filesOperations => 'Opérations sur les fichiers';

  @override
  String get filesOperationsHeading => 'Opérations';

  @override
  String get filesClearFinished => 'Effacer les terminées';

  @override
  String filesProgressItems(int done, int total) {
    return '$done sur $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done sur $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arrêté après $count éléments',
      one: 'Arrêté après 1 élément',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Terminé';

  @override
  String get filesStop => 'Arrêter';

  @override
  String get filesShowDetails => 'Détails';

  @override
  String get filesKindFolder => 'Dossier';

  @override
  String get filesKindFile => 'Fichier';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'Texte $ext',
      'code': 'Fichier source $ext',
      'image': 'Image $ext',
      'audio': 'Audio $ext',
      'video': 'Vidéo $ext',
      'archive': 'Archive $ext',
      'document': 'Document $ext',
      'other': 'Fichier $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Actions sur l’élément';

  @override
  String get filesFolderActions => 'Actions sur le dossier';

  @override
  String filesNeedsPermission(String place) {
    return '$place a besoin de votre autorisation';
  }

  @override
  String filesNotConnected(String place) {
    return '$place n’est pas connecté';
  }

  @override
  String get filesAllowAccessHint =>
      'Autorisez l’accès pour que Fichiers puisse afficher et modifier les fichiers ici.';

  @override
  String get filesReconnectHint => 'Reconnectez-vous pour revoir ses fichiers.';

  @override
  String get filesFix => 'Corriger';

  @override
  String get filesTryAgain => 'Réessayer';

  @override
  String get filesNoPermissionFolder =>
      'Vous n’avez pas l’autorisation d’ouvrir ce dossier';

  @override
  String get filesFolderGone => 'Ce dossier n’existe plus';

  @override
  String get filesFolderGoneHint =>
      'Il a peut-être été déplacé, renommé ou supprimé.';

  @override
  String get filesCantBrowse => 'Impossible de parcourir cet emplacement';

  @override
  String get filesCantOpenFolder => 'Impossible d’ouvrir ce dossier';

  @override
  String get filesCantOpenFolderHint =>
      'Vérifiez qu’il est toujours disponible, puis réessayez.';

  @override
  String get filesGoBack => 'Revenir';

  @override
  String filesGoTo(String place) {
    return 'Aller à $place';
  }

  @override
  String get filesTrashEmpty => 'La corbeille est vide';

  @override
  String get filesTrashEmptyHint =>
      'Les éléments mis à la corbeille restent ici jusqu’à ce que vous la vidiez.';

  @override
  String filesNoMatches(String filter) {
    return 'Aucun résultat pour « $filter »';
  }

  @override
  String get filesFolderEmpty => 'Ce dossier est vide';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments cachés non affichés.',
      one: '1 élément caché non affiché.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, tri croissant';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, tri décroissant';
  }

  @override
  String get filesColumnFrom => 'Emplacement d’origine';

  @override
  String get filesColumnDeleted => 'Supprimé le';

  @override
  String get filesItemCut => 'coupé';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, supprimé de $place';
  }

  @override
  String get filesTrash => 'Corbeille';

  @override
  String filesFilterNamed(String folder) {
    return 'Filtrer $folder';
  }

  @override
  String get filesCloseFilter => 'Fermer le filtre';

  @override
  String get filesHideSidebar => 'Masquer la barre latérale';

  @override
  String get filesShowSidebar => 'Afficher la barre latérale';

  @override
  String get filesLocation => 'Emplacement';

  @override
  String get filesEditLocation => 'Modifier l’emplacement';

  @override
  String filesFoldersIn(String folder) {
    return 'Dossiers dans $folder';
  }

  @override
  String get filesCantList => 'Impossible de lister ce dossier';

  @override
  String get filesNoFoldersInside => 'Aucun sous-dossier';

  @override
  String get filesNoMatchingFolders => 'Aucun dossier correspondant';

  @override
  String get filesFilterFolders => 'Filtrer les dossiers';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Fermer les autres';

  @override
  String get filesCloseTabsRight => 'Fermer les onglets à droite';

  @override
  String get filesCloseAllTabs => 'Tout fermer';

  @override
  String get filesCloseThisTab => 'Fermer cet onglet';

  @override
  String get filesTab => 'Onglet';

  @override
  String get filesTabs => 'Onglets';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count onglets',
      one: '1 onglet',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, onglet $number sur $total';
  }

  @override
  String get filesPlaces => 'Emplacements';

  @override
  String filesPreviewOf(String name) {
    return 'Aperçu de $name';
  }

  @override
  String get filesClosePreview => 'Fermer l’aperçu';

  @override
  String filesModifiedAt(String date) {
    return 'Modifié $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Affichage des $size premiers.';
  }

  @override
  String get filesEditCopy => 'Modifier une copie';

  @override
  String get filesCantPreview =>
      'Impossible d’afficher un aperçu de ce fichier';

  @override
  String get filesCantShowImage => 'Impossible d’afficher cette image';

  @override
  String get filesPlaceHome => 'Dossier personnel';

  @override
  String get filesPlaceDesktop => 'Bureau';

  @override
  String get filesPlaceDocuments => 'Documents';

  @override
  String get filesPlaceDownloads => 'Téléchargements';

  @override
  String get filesPlacePictures => 'Images';

  @override
  String get filesPlaceMusic => 'Musique';

  @override
  String get filesPlaceVideos => 'Vidéos';

  @override
  String get filesPlace => 'Emplacement';

  @override
  String get filesMoveUp => 'Monter';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, réduit';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, développé';
  }

  @override
  String get filesClosePlaces => 'Fermer les emplacements';

  @override
  String get filesPinned => 'Épinglés';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place a besoin de votre autorisation pour que Fichiers puisse l’afficher.';
  }

  @override
  String get filesAllFiles => 'Tous les fichiers';

  @override
  String get filesCantOpenRetry => 'Impossible d’ouvrir ce dossier. Réessayer';

  @override
  String get filesCantOpenShort => 'Ouverture impossible';

  @override
  String get editorQuickNote => 'Note rapide';

  @override
  String get editorUndo => 'Annuler';

  @override
  String get editorRedo => 'Rétablir';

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

  @override
  String get filesDriveLocal => 'Disque local';

  @override
  String get filesDriveUsb => 'Clé USB';

  @override
  String get filesDriveNetwork => 'Lecteur réseau';

  @override
  String get filesDriveDisc => 'Lecteur de disque';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
