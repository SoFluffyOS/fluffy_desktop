// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class FilesLocalizationsEs extends FilesLocalizations {
  FilesLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get filesTitle => 'Archivos';

  @override
  String get filesNewTab => 'Nueva pestaña';

  @override
  String get filesCloseTab => 'Cerrar pestaña';

  @override
  String get filesReopenTab => 'Reabrir pestaña cerrada';

  @override
  String get filesNextTab => 'Pestaña siguiente';

  @override
  String get filesPreviousTab => 'Pestaña anterior';

  @override
  String get filesOpenFolderInNewTab => 'Abrir carpeta en una pestaña nueva';

  @override
  String get filesOpenItsFolder => 'Abrir su carpeta';

  @override
  String get filesFilterFolder => 'Buscar en esta carpeta';

  @override
  String get filesTypeLocation => 'Escribir una ubicación';

  @override
  String get filesBack => 'Atrás';

  @override
  String get filesForward => 'Adelante';

  @override
  String get filesUpOneLevel => 'Subir un nivel';

  @override
  String get filesOpen => 'Abrir';

  @override
  String get filesOpenWith => 'Abrir con';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abrir en pestañas nuevas',
      one: 'Abrir en una pestaña nueva',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Vista previa';

  @override
  String get filesShare => 'Compartir…';

  @override
  String get filesSetAsWallpaper => 'Establecer como fondo de pantalla';

  @override
  String get filesCut => 'Cortar';

  @override
  String get filesCopy => 'Copiar';

  @override
  String get filesPaste => 'Pegar';

  @override
  String filesPasteNamed(String name) {
    return 'Pegar “$name”';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pegar $count elementos',
      one: 'Pegar 1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Pegar en la carpeta';

  @override
  String get filesRename => 'Cambiar nombre';

  @override
  String get filesExtract => 'Extraer';

  @override
  String get filesCompress => 'Comprimir en archivo ZIP';

  @override
  String get filesArchiveName => 'Archivo comprimido';

  @override
  String get filesMoveToTrash => 'Mover a la papelera';

  @override
  String get filesMoveToRecycleBin => 'Mover a la Papelera de reciclaje';

  @override
  String get filesDeletePermanently => 'Eliminar definitivamente';

  @override
  String get filesDelete => 'Eliminar';

  @override
  String get filesPinToSidebar => 'Fijar en la barra lateral';

  @override
  String get filesUnpinFromSidebar => 'Quitar de la barra lateral';

  @override
  String get filesCopyPath => 'Copiar ruta';

  @override
  String get filesProperties => 'Propiedades';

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
      other: '$filesString archivos',
      one: '1 archivo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString carpetas',
      one: '1 carpeta',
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
      'No se pudieron leer algunas carpetas, así que puede haber más.';

  @override
  String get filesRestore => 'Restaurar';

  @override
  String get filesEmptyTrash => 'Vaciar la papelera';

  @override
  String get filesRefresh => 'Actualizar';

  @override
  String get filesNewFolder => 'Nueva carpeta';

  @override
  String get filesNewFolderName => 'Nueva carpeta';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Nueva carpeta ($number)';
  }

  @override
  String get filesUndo => 'Deshacer';

  @override
  String get filesUndoNewFolder => 'Deshacer nueva carpeta';

  @override
  String get filesUndoRename => 'Deshacer cambio de nombre';

  @override
  String get filesUndoTrash => 'Deshacer mover a la papelera';

  @override
  String get filesUndoMove => 'Deshacer mover';

  @override
  String get filesUndoCopy => 'Deshacer copia';

  @override
  String get filesUndoExtract => 'Deshacer extracción';

  @override
  String get filesUndoCompress => 'Deshacer compresión';

  @override
  String filesUndoFailed(String problem) {
    return 'Ese cambio ya no se puede deshacer. $problem';
  }

  @override
  String get filesSelectAll => 'Seleccionar todo';

  @override
  String get filesViewList => 'Lista';

  @override
  String get filesViewGrid => 'Cuadrícula';

  @override
  String get filesViewDetails => 'Detalles';

  @override
  String get filesSortByName => 'Ordenar por nombre';

  @override
  String get filesSortByModified => 'Ordenar por fecha de modificación';

  @override
  String get filesSortBySize => 'Ordenar por tamaño';

  @override
  String get filesSortByType => 'Ordenar por tipo';

  @override
  String get filesShowHidden => 'Mostrar archivos ocultos';

  @override
  String get filesHideHidden => 'Ocultar archivos ocultos';

  @override
  String get filesMoreActions => 'Más acciones';

  @override
  String get filesActions => 'Acciones';

  @override
  String get filesSort => 'Ordenar';

  @override
  String get filesView => 'Vista';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Nombre';

  @override
  String get filesDateModified => 'Fecha de modificación';

  @override
  String get filesSize => 'Tamaño';

  @override
  String get filesType => 'Tipo';

  @override
  String get filesClearSelection => 'Borrar selección';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionados',
      one: '1 seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Permitir acceso';

  @override
  String get filesReconnect => 'Volver a conectar';

  @override
  String filesRecycleOneTitle(String name) {
    return '¿Mover “$name” a la Papelera de reciclaje?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Mover $count elementos a la Papelera de reciclaje?',
      one: '¿Mover 1 elemento a la Papelera de reciclaje?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Puedes restaurarlos desde la Papelera de reciclaje, pero no con Deshacer.';

  @override
  String filesDeleteOneTitle(String name) {
    return '¿Eliminar “$name” definitivamente?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count elementos definitivamente?',
      one: '¿Eliminar 1 elemento definitivamente?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Esto no se puede deshacer.';

  @override
  String get filesDeleteForeverBody =>
      'No irán a la papelera, y esto no se puede deshacer.';

  @override
  String filesEmptyTrashTitle(String place) {
    return '¿Vaciar la papelera de $place?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementos se eliminarán definitivamente. Esto no se puede deshacer.',
      one:
          '1 elemento se eliminará definitivamente. Esto no se puede deshacer.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name es demasiado grande para usarlo como fondo de pantalla.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name no se puede usar como fondo de pantalla.';
  }

  @override
  String filesNotFound(String location) {
    return 'No se encontró $location';
  }

  @override
  String get filesNoSources => 'No hay archivos que mostrar';

  @override
  String get filesNoSourcesBody =>
      'Este escritorio no tiene fuentes de archivos.';

  @override
  String filesToday(String time) {
    return 'Hoy $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Ayer $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '“$name” ya no existe.';
  }

  @override
  String get filesProblemNotFoundItem => 'Este elemento ya no existe.';

  @override
  String filesProblemExists(String name) {
    return 'Ya hay un elemento llamado “$name”.';
  }

  @override
  String get filesProblemExistsItem => 'Ya hay un elemento con ese nombre.';

  @override
  String get filesProblemDenied => 'No tienes permiso para hacer eso aquí.';

  @override
  String get filesProblemNoSpace => 'No hay suficiente espacio.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'No hay suficiente espacio en $place.';
  }

  @override
  String get filesProblemInvalidName => 'Ese nombre no se puede usar.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '“$name” no se puede usar como nombre. Evita \\ / : * ? \" < > | y un punto o espacio al final.';
  }

  @override
  String filesProblemBusy(String name) {
    return '“$name” está en uso. Ciérralo e inténtalo de nuevo.';
  }

  @override
  String get filesProblemBusyItem =>
      'Este elemento está en uso. Ciérralo e inténtalo de nuevo.';

  @override
  String get filesProblemUnsupported => 'Este lugar no admite esa acción.';

  @override
  String get filesProblemUnreadable =>
      'Este archivo está dañado o comprimido de una forma que no se puede abrir aquí.';

  @override
  String get filesProblemLocked => 'Este archivo comprimido tiene contraseña.';

  @override
  String get filesProblemWrongPassword => 'La contraseña no es correcta.';

  @override
  String filesPasswordTitle(String name) {
    return 'Contraseña de «$name»';
  }

  @override
  String get filesPassword => 'Contraseña';

  @override
  String get filesPasswordShow => 'Mostrar contraseña';

  @override
  String get filesPasswordHide => 'Ocultar contraseña';

  @override
  String filesProblemDisconnected(String place) {
    return '$place no está conectado.';
  }

  @override
  String get filesProblemDisconnectedDevice =>
      'El dispositivo no está conectado.';

  @override
  String get filesProblemCancelled => 'Detenido.';

  @override
  String get filesProblemFailed => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get ok => 'Aceptar';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'No se pudo copiar “$name”',
      'move': 'No se pudo mover “$name”',
      'trash': 'No se pudo mover “$name” a la papelera',
      'delete': 'No se pudo eliminar “$name”',
      'restore': 'No se pudo restaurar “$name”',
      'extract': 'No se pudo extraer “$name”',
      'compress': 'No se pudo comprimir “$name”',
      'other': 'No se pudo terminar con “$name”',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'No se pudieron copiar los elementos',
      'move': 'No se pudieron mover los elementos',
      'trash': 'No se pudieron mover los elementos a la papelera',
      'delete': 'No se pudieron eliminar los elementos',
      'restore': 'No se pudieron restaurar los elementos',
      'extract': 'No se pudieron extraer los elementos',
      'compress': 'No se pudieron comprimir los elementos',
      'other': 'No se pudo terminar con los elementos',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron copiar $count elementos',
      one: 'No se pudo copiar 1 elemento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron mover $count elementos',
      one: 'No se pudo mover 1 elemento',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron mover $count elementos a la papelera',
      one: 'No se pudo mover 1 elemento a la papelera',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron eliminar $count elementos',
      one: 'No se pudo eliminar 1 elemento',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron restaurar $count elementos',
      one: 'No se pudo restaurar 1 elemento',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron extraer $count elementos',
      one: 'No se pudo extraer 1 elemento',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron comprimir $count elementos',
      one: 'No se pudo comprimir 1 elemento',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fallaron $count elementos',
      one: 'Falló 1 elemento',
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
    return 'Ya hay una carpeta llamada “$name” aquí';
  }

  @override
  String filesConflictItem(String name) {
    return 'Ya hay un elemento llamado “$name” aquí';
  }

  @override
  String get filesConflictForAll => 'Hacer lo mismo con todos los conflictos';

  @override
  String get filesSkip => 'Omitir';

  @override
  String get filesKeepBoth => 'Conservar ambos';

  @override
  String get filesMerge => 'Combinar';

  @override
  String get filesReplace => 'Reemplazar';

  @override
  String get filesMergeHint =>
      'Combinar junta los elementos de ambas carpetas. Por los archivos con el mismo nombre se pregunta uno a uno.';

  @override
  String get filesReplaceHint =>
      'Reemplazar mueve a la papelera el elemento que hay ahora, si se puede.';

  @override
  String get filesIncoming => 'Entrante';

  @override
  String get filesIncomingNewer => 'Entrante · más reciente';

  @override
  String get filesAlreadyHere => 'Ya está aquí';

  @override
  String get filesAlreadyHereNewer => 'Ya está aquí · más reciente';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Copiando “$name”',
      'copied': 'Se copió “$name”',
      'moving': 'Moviendo “$name”',
      'moved': 'Se movió “$name”',
      'trashing': 'Moviendo “$name” a la papelera',
      'trashed': 'Se movió “$name” a la papelera',
      'deleting': 'Eliminando “$name”',
      'deleted': 'Se eliminó “$name”',
      'restoring': 'Restaurando “$name”',
      'restored': 'Se restauró “$name”',
      'extracting': 'Extrayendo “$name”',
      'extracted': 'Se extrajo “$name”',
      'compressing': 'Comprimiendo “$name”',
      'compressed': 'Se comprimió “$name”',
      'other': '“$name”',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Copiando “$name” a $target',
      'copied': 'Se copió “$name” a $target',
      'moving': 'Moviendo “$name” a $target',
      'moved': 'Se movió “$name” a $target',
      'other': '“$name” → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copiando $count elementos',
      one: 'Copiando 1 elemento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se copiaron $count elementos',
      one: 'Se copió 1 elemento',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moviendo $count elementos',
      one: 'Moviendo 1 elemento',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se movieron $count elementos',
      one: 'Se movió 1 elemento',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moviendo $count elementos a la papelera',
      one: 'Moviendo 1 elemento a la papelera',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se movieron $count elementos a la papelera',
      one: 'Se movió 1 elemento a la papelera',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminando $count elementos',
      one: 'Eliminando 1 elemento',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se eliminaron $count elementos',
      one: 'Se eliminó 1 elemento',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restaurando $count elementos',
      one: 'Restaurando 1 elemento',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se restauraron $count elementos',
      one: 'Se restauró 1 elemento',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Extrayendo $count elementos',
      one: 'Extrayendo 1 elemento',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se extrajeron $count elementos',
      one: 'Se extrajo 1 elemento',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comprimiendo $count elementos',
      one: 'Comprimiendo 1 elemento',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se comprimieron $count elementos',
      one: 'Se comprimió 1 elemento',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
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
      other: 'Copiando $count elementos a $target',
      one: 'Copiando 1 elemento a $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se copiaron $count elementos a $target',
      one: 'Se copió 1 elemento a $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moviendo $count elementos a $target',
      one: 'Moviendo 1 elemento a $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se movieron $count elementos a $target',
      one: 'Se movió 1 elemento a $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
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
      other: '$selected de $count elementos seleccionados',
      one: '$selected de 1 elemento seleccionado',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ocultos',
      one: '1 oculto',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'filtrado';

  @override
  String get filesSearching => 'Buscando en las subcarpetas…';

  @override
  String get filesSearchingStill => 'buscando en las subcarpetas…';

  @override
  String get filesFoundMore => 'solo se muestran los primeros resultados';

  @override
  String get filesReadOnly => 'Solo lectura';

  @override
  String get filesSomeFailed => 'Algunos elementos fallaron';

  @override
  String get filesOperationsDone => 'Listo';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operaciones',
      one: '1 operación',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Operaciones de archivos: $status';
  }

  @override
  String get filesOperations => 'Operaciones de archivos';

  @override
  String get filesOperationsHeading => 'Operaciones';

  @override
  String get filesClearFinished => 'Quitar las terminadas';

  @override
  String filesProgressItems(int done, int total) {
    return '$done de $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done de $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Detenido tras $count elementos',
      one: 'Detenido tras 1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Terminado';

  @override
  String get filesStop => 'Detener';

  @override
  String get filesShowDetails => 'Detalles';

  @override
  String get filesKindFolder => 'Carpeta';

  @override
  String get filesKindFile => 'Archivo';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'Texto $ext',
      'code': 'Código fuente $ext',
      'image': 'Imagen $ext',
      'audio': 'Audio $ext',
      'video': 'Vídeo $ext',
      'archive': 'Archivo comprimido $ext',
      'document': 'Documento $ext',
      'other': 'Archivo $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Acciones del elemento';

  @override
  String get filesFolderActions => 'Acciones de la carpeta';

  @override
  String filesNeedsPermission(String place) {
    return '$place necesita tu permiso';
  }

  @override
  String filesNotConnected(String place) {
    return '$place no está conectado';
  }

  @override
  String get filesAllowAccessHint =>
      'Permite el acceso para que Archivos pueda mostrar y cambiar los archivos de aquí.';

  @override
  String get filesReconnectHint =>
      'Vuelve a conectar para ver sus archivos de nuevo.';

  @override
  String get filesFix => 'Solucionar';

  @override
  String get filesTryAgain => 'Reintentar';

  @override
  String get filesNoPermissionFolder =>
      'No tienes permiso para abrir esta carpeta';

  @override
  String get filesFolderGone => 'Esta carpeta ya no existe';

  @override
  String get filesFolderGoneHint =>
      'Puede que se haya movido, cambiado de nombre o eliminado.';

  @override
  String get filesCantBrowse => 'No se puede explorar este lugar';

  @override
  String get filesCantOpenFolder => 'No se pudo abrir esta carpeta';

  @override
  String get filesCantOpenFolderHint =>
      'Comprueba que sigue disponible y vuelve a intentarlo.';

  @override
  String get filesGoBack => 'Volver';

  @override
  String filesGoTo(String place) {
    return 'Ir a $place';
  }

  @override
  String get filesTrashEmpty => 'La papelera está vacía';

  @override
  String get filesTrashEmptyHint =>
      'Los elementos que muevas a la papelera se quedan aquí hasta que la vacíes.';

  @override
  String filesNoMatches(String filter) {
    return 'Nada coincide con “$filter”';
  }

  @override
  String get filesFolderEmpty => 'Esta carpeta está vacía';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se muestran $count elementos ocultos.',
      one: 'No se muestra 1 elemento oculto.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, orden ascendente';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, orden descendente';
  }

  @override
  String get filesColumnFrom => 'Origen';

  @override
  String get filesColumnDeleted => 'Eliminado';

  @override
  String get filesItemCut => 'cortado';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, eliminado de $place';
  }

  @override
  String get filesTrash => 'Papelera';

  @override
  String filesFilterNamed(String folder) {
    return 'Buscar en $folder';
  }

  @override
  String get filesCloseFilter => 'Cerrar búsqueda';

  @override
  String get filesHideSidebar => 'Ocultar barra lateral';

  @override
  String get filesShowSidebar => 'Mostrar barra lateral';

  @override
  String get filesLocation => 'Ubicación';

  @override
  String get filesEditLocation => 'Editar ubicación';

  @override
  String filesFoldersIn(String folder) {
    return 'Carpetas en $folder';
  }

  @override
  String get filesCantList => 'No se pudo leer el contenido de esta carpeta';

  @override
  String get filesNoFoldersInside => 'No hay carpetas dentro';

  @override
  String get filesNoMatchingFolders => 'Ninguna carpeta coincide';

  @override
  String get filesFilterFolders => 'Filtrar carpetas';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Cerrar las demás';

  @override
  String get filesCloseTabsRight => 'Cerrar pestañas a la derecha';

  @override
  String get filesCloseAllTabs => 'Cerrar todas';

  @override
  String get filesCloseThisTab => 'Cerrar esta pestaña';

  @override
  String get filesTab => 'Pestaña';

  @override
  String get filesTabs => 'Pestañas';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pestañas',
      one: '1 pestaña',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, pestaña $number de $total';
  }

  @override
  String get filesPlaces => 'Lugares';

  @override
  String filesPreviewOf(String name) {
    return 'Vista previa de $name';
  }

  @override
  String get filesClosePreview => 'Cerrar vista previa';

  @override
  String filesModifiedAt(String date) {
    return 'Modificado: $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Se muestran los primeros $size.';
  }

  @override
  String get filesEditCopy => 'Editar una copia';

  @override
  String get filesCantPreview => 'No se puede previsualizar este archivo';

  @override
  String get filesCantShowImage => 'No se puede mostrar esta imagen';

  @override
  String get filesPlaceHome => 'Carpeta personal';

  @override
  String get filesPlaceDesktop => 'Escritorio';

  @override
  String get filesPlaceDocuments => 'Documentos';

  @override
  String get filesPlaceDownloads => 'Descargas';

  @override
  String get filesPlacePictures => 'Imágenes';

  @override
  String get filesPlaceMusic => 'Música';

  @override
  String get filesPlaceVideos => 'Vídeos';

  @override
  String get filesPlace => 'Lugar';

  @override
  String get filesMoveUp => 'Subir';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, contraído';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, expandido';
  }

  @override
  String get filesClosePlaces => 'Cerrar lugares';

  @override
  String get filesPinned => 'Fijadas';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place necesita tu permiso para que Archivos pueda mostrarlo.';
  }

  @override
  String get filesAllFiles => 'Todos los archivos';

  @override
  String get filesCantOpenRetry => 'No se pudo abrir esta carpeta. Reintentar';

  @override
  String get filesCantOpenShort => 'No se pudo abrir';

  @override
  String get filesDriveLocal => 'Disco local';

  @override
  String get filesDriveUsb => 'Unidad USB';

  @override
  String get filesDriveNetwork => 'Unidad de red';

  @override
  String get filesDriveDisc => 'Unidad de disco óptico';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
