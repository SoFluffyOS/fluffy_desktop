// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class FilesLocalizationsFr extends FilesLocalizations {
  FilesLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesOpenItsFolder => 'Ouvrir son dossier';

  @override
  String get filesFilterFolder => 'Rechercher dans ce dossier';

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
  String get filesOpenWith => 'Ouvrir avec';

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
  String get filesShare => 'Partager…';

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
  String get filesExtract => 'Extraire';

  @override
  String get filesCompress => 'Compresser en fichier ZIP';

  @override
  String get filesArchiveName => 'Archive';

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
  String get filesProperties => 'Propriétés';

  @override
  String get filesContains => 'Contient';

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
      other: '$filesString fichiers',
      one: '1 fichier',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString dossiers',
      one: '1 dossier',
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
      other: '$size ($bytesString octets)',
      one: '$size (1 octet)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside =>
      'Certains dossiers n’ont pas pu être lus, il peut donc y en avoir plus.';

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
  String get filesUndoExtract => 'Annuler l’extraction';

  @override
  String get filesUndoCompress => 'Annuler la compression';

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
  String get filesProblemUnreadable =>
      'Ce fichier est endommagé, ou compressé d’une façon qui ne peut pas être ouverte ici.';

  @override
  String get filesProblemLocked => 'Ce fichier ZIP a un mot de passe.';

  @override
  String get filesProblemWrongPassword => 'Ce mot de passe n’est pas le bon.';

  @override
  String filesPasswordTitle(String name) {
    return 'Mot de passe de « $name »';
  }

  @override
  String get filesPassword => 'Mot de passe';

  @override
  String get filesPasswordShow => 'Afficher le mot de passe';

  @override
  String get filesPasswordHide => 'Masquer le mot de passe';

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
      'extract': 'Impossible d’extraire « $name »',
      'compress': 'Impossible de compresser « $name »',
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
      'extract': 'Impossible d’extraire les éléments',
      'compress': 'Impossible de compresser les éléments',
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
      other: '$count éléments n’ont pas pu être extraits',
      one: '1 élément n’a pas pu être extrait',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n’ont pas pu être compressés',
      one: '1 élément n’a pas pu être compressé',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Échec pour $count éléments',
      one: 'Échec pour 1 élément',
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
      'extracting': 'Extraction de « $name »',
      'extracted': '« $name » extrait',
      'compressing': 'Compression de « $name »',
      'compressed': '« $name » compressé',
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
      other: 'Extraction de $count éléments',
      one: 'Extraction de 1 élément',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments extraits',
      one: '1 élément extrait',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compression de $count éléments',
      one: 'Compression de 1 élément',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments compressés',
      one: '1 élément compressé',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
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
  String get filesSearching => 'Recherche dans les sous-dossiers…';

  @override
  String get filesSearchingStill => 'recherche dans les sous-dossiers…';

  @override
  String get filesFoundMore => 'seuls les premiers résultats sont affichés';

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
    return 'Rechercher dans $folder';
  }

  @override
  String get filesCloseFilter => 'Fermer la recherche';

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
