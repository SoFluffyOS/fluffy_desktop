// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class DesktopLocalizationsEs extends DesktopLocalizations {
  DesktopLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appOpen => 'Abrir';

  @override
  String get appOpenNewWindow => 'Abrir ventana nueva';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Ventana $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Maximizar';

  @override
  String get windowClose => 'Cerrar';

  @override
  String get windowMenu => 'Menú de la ventana';

  @override
  String get windowSnapLeft => 'Acoplar a la izquierda';

  @override
  String get windowSnapRight => 'Acoplar a la derecha';

  @override
  String windowOpening(String app) {
    return 'Abriendo $app';
  }

  @override
  String get windowAccessDenied => 'Acceso denegado';

  @override
  String get windowDisconnected => 'Desconectado';

  @override
  String get windowLaunchFailed => 'No se pudo abrir la app';

  @override
  String get retry => 'Reintentar';

  @override
  String get snapLeftHalf => 'Mitad izquierda';

  @override
  String get snapRightHalf => 'Mitad derecha';

  @override
  String get snapTopLeft => 'Arriba a la izquierda';

  @override
  String get snapTopRight => 'Arriba a la derecha';

  @override
  String get snapBottomLeft => 'Abajo a la izquierda';

  @override
  String get snapBottomRight => 'Abajo a la derecha';

  @override
  String get dockShow => 'Mostrar el Dock';

  @override
  String get dockPin => 'Fijar en el Dock';

  @override
  String get dockUnpin => 'Quitar del Dock';

  @override
  String get launcherShow => 'Mostrar el menú de apps';

  @override
  String get launcherClose => 'Cerrar el menú de apps';

  @override
  String get desktop => 'Escritorio';

  @override
  String get desktopMenu => 'Menú del escritorio';

  @override
  String get desktopSettings => 'Ajustes';

  @override
  String get desktopLightTheme => 'Usar tema claro';

  @override
  String get desktopDarkTheme => 'Usar tema oscuro';

  @override
  String get desktopSideBySide => 'Organizar en paralelo';

  @override
  String get desktopMinimizeAll => 'Minimizar todo';

  @override
  String desktopNumber(int number) {
    return 'Escritorio $number';
  }

  @override
  String get desktopIconAdd => 'Añadir al escritorio';

  @override
  String get desktopIconRemove => 'Quitar del escritorio';

  @override
  String get desktopIconsSmall => 'Iconos pequeños';

  @override
  String get desktopIconsMedium => 'Iconos medianos';

  @override
  String get desktopIconsLarge => 'Iconos grandes';

  @override
  String get desktopRefresh => 'Actualizar';

  @override
  String get desktopView => 'Ver';

  @override
  String get desktopArrange => 'Organizar';

  @override
  String get desktops => 'Escritorios';

  @override
  String desktopPosition(int number, int total) {
    return 'Escritorio $number de $total';
  }

  @override
  String get desktopNew => 'Nuevo escritorio';

  @override
  String desktopClose(int number) {
    return 'Cerrar escritorio $number';
  }

  @override
  String get windowMoveToNewDesktop => 'Mover a un escritorio nuevo';

  @override
  String get windowSnap => 'Ajustar';

  @override
  String get windowMoveTo => 'Mover a';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => 'Estándar';

  @override
  String get shortcutsProfileNavigation => 'Navegación';

  @override
  String get shortcutsShowLauncher => 'Mostrar el menú de apps';

  @override
  String get shortcutsShowNotifications => 'Mostrar notificaciones';

  @override
  String get shortcutsNextWindow => 'Ventana siguiente';

  @override
  String get shortcutsPreviousWindow => 'Ventana anterior';

  @override
  String get shortcutsCloseWindow => 'Cerrar ventana';

  @override
  String get shortcutsMinimizeWindow => 'Minimizar ventana';

  @override
  String get shortcutsToggleMaximize => 'Maximizar o restaurar';

  @override
  String get shortcutsRestoreWindow => 'Restaurar ventana';

  @override
  String get shortcutsSnapLeft => 'Acoplar a la izquierda';

  @override
  String get shortcutsSnapRight => 'Acoplar a la derecha';

  @override
  String get shortcutsSnapTopLeft => 'Acoplar arriba a la izquierda';

  @override
  String get shortcutsSnapTopRight => 'Acoplar arriba a la derecha';

  @override
  String get shortcutsSnapBottomLeft => 'Acoplar abajo a la izquierda';

  @override
  String get shortcutsSnapBottomRight => 'Acoplar abajo a la derecha';

  @override
  String get shortcutsOpenSettings => 'Abrir Ajustes';

  @override
  String get shortcutsPreviousDesktop => 'Escritorio anterior';

  @override
  String get shortcutsNextDesktop => 'Escritorio siguiente';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Mover ventana al escritorio anterior';

  @override
  String get shortcutsMoveToNextDesktop =>
      'Mover ventana al escritorio siguiente';

  @override
  String get shortcutsUnassigned => 'Sin asignar';

  @override
  String get shortcutsReserved => 'Atajo reservado. Elige otra combinación.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Ya lo usa $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Reducir hasta el borde';

  @override
  String get prefsDockHide => 'Ocultar hasta que el puntero llegue al borde';

  @override
  String get prefsDockOverlap => 'Dejar que las ventanas lo tapen';

  @override
  String get prefsDockDocked => 'Mantenerlo acoplado';

  @override
  String get prefsEdgeBottom => 'Abajo';

  @override
  String get prefsEdgeLeft => 'Izquierda';

  @override
  String get prefsEdgeRight => 'Derecha';

  @override
  String get prefsDockedFit => 'Ajustar a los iconos';

  @override
  String get prefsDockedFull => 'Todo el borde';

  @override
  String get prefsWallpaperFill => 'Rellenar';

  @override
  String get prefsWallpaperFit => 'Ajustar';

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
  String get filesFilterFolder => 'Filtrar esta carpeta';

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
      other: 'Fallaron $count elementos',
      one: 'Falló 1 elemento',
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
      other: '$count elementos',
      one: '1 elemento',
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
    return 'Filtrar $folder';
  }

  @override
  String get filesCloseFilter => 'Cerrar filtro';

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
  String get editorQuickNote => 'Nota rápida';

  @override
  String get editorUndo => 'Deshacer';

  @override
  String get editorRedo => 'Rehacer';

  @override
  String get editorTextSize => 'Tamaño del texto';

  @override
  String get editorSizeSmall => 'Pequeño';

  @override
  String get editorSizeDefault => 'Predeterminado';

  @override
  String get editorSizeLarge => 'Grande';

  @override
  String get editorSizeExtraLarge => 'Muy grande';

  @override
  String get editorNewNote => 'Nueva nota';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count palabras',
      one: '1 palabra',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caracteres',
      one: '1 carácter',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'En memoria';

  @override
  String get editorInMemoryHint =>
      'Si cierras esta ventana, se borra el borrador.';

  @override
  String get editorHint => 'Empieza a escribir…';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsDockWindows => 'Dock y ventanas';

  @override
  String get settingsShortcuts => 'Atajos';

  @override
  String get settingsLanguageKeywords => 'traducir traducción';

  @override
  String get settingsModifiedKeyword => 'modificado';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeKeywords =>
      'oscuro claro modo color apariencia automático sistema';

  @override
  String get prefsThemeAutomatic => 'Automático';

  @override
  String get prefsThemeLight => 'Claro';

  @override
  String get prefsThemeDark => 'Oscuro';

  @override
  String get settingsAccentColor => 'Color de énfasis';

  @override
  String get settingsAccentColorKeywords => 'resaltado';

  @override
  String get settingsWallpaper => 'Fondo de pantalla';

  @override
  String get settingsWallpaperKeywords =>
      'fondo imagen foto personalizado rellenar ajustar';

  @override
  String get settingsTransparency => 'Transparencia';

  @override
  String get settingsTransparencyKeywords => 'desenfoque esmerilado cristal';

  @override
  String get settingsGlassWindows => 'Ventanas de cristal';

  @override
  String get settingsGlassWindowsKeywords =>
      'cristal líquido transparente barra de título desenfoque';

  @override
  String get settingsIslands => 'Islas';

  @override
  String get settingsIslandsKeywords =>
      'redondeado paneles tarjetas espacios diseño';

  @override
  String get settingsCornerRadius => 'Radio de las esquinas';

  @override
  String get settingsCornerRadiusKeywords => 'esquinas redondeadas ventanas';

  @override
  String get settingsSpacing => 'Espaciado';

  @override
  String get settingsSpacingKeywords => 'espacio entre islas margen';

  @override
  String get settingsReduceMotion => 'Reducir movimiento';

  @override
  String get settingsReduceMotionKeywords =>
      'desactivar animaciones accesibilidad';

  @override
  String get shortcutsSectionDesktop => 'Escritorio';

  @override
  String get shortcutsSectionWindows => 'Ventanas';

  @override
  String get shortcutsSectionSnap => 'Acoplar';

  @override
  String get shortcutsSectionDesktops => 'Escritorios virtuales';

  @override
  String get shortcutsShowOverview => 'Mostrar vista de tareas';

  @override
  String get overview => 'Vista de tareas';

  @override
  String get overviewClose => 'Cerrar vista de tareas';

  @override
  String get overviewEmpty => 'No hay ventanas en este escritorio';

  @override
  String get settingsTouchMode => 'Modo táctil';

  @override
  String get settingsTouchModeKeywords =>
      'pantalla táctil dedo tableta botones grandes barra de título';

  @override
  String get settingsShowClock => 'Mostrar reloj';

  @override
  String get settingsShowClockKeywords => 'fecha hora';

  @override
  String get settingsDesktopBadge =>
      'Mostrar el nombre del escritorio al cambiar';

  @override
  String get settingsDesktopBadgeKeywords => 'escritorios virtuales indicador';

  @override
  String get settingsDesktopIcons => 'Mostrar iconos del escritorio';

  @override
  String get settingsDesktopIconsKeywords => 'apps accesos directos';

  @override
  String get desktopWidgets => 'Widgets';

  @override
  String get widgetMediaControls => 'Controles multimedia';

  @override
  String get widgetClock => 'Reloj';

  @override
  String get widgetCalendar => 'Calendario';

  @override
  String get widgetBattery => 'Batería';

  @override
  String get widgetNothingPlaying => 'No se reproduce nada';

  @override
  String get widgetRemove => 'Quitar widget';

  @override
  String get settingsMediaWidget => 'Mostrar controles multimedia';

  @override
  String get settingsMediaWidgetKeywords =>
      'música canción reproductor reproduciendo';

  @override
  String get settingsDesktopIconSize => 'Tamaño de los iconos del escritorio';

  @override
  String get settingsDesktopIconSizeKeywords => 'más grande más pequeño';

  @override
  String get settingsDockBehavior => 'Cuando las ventanas tapan el Dock';

  @override
  String get settingsDockBehaviorKeywords =>
      'ocultar automáticamente barra de tareas';

  @override
  String get settingsDockActiveOnly => 'Solo con la ventana activa';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock tapar enfocada';

  @override
  String get settingsDockEdge => 'Borde del Dock';

  @override
  String get settingsDockEdgeKeywords => 'posición';

  @override
  String get settingsDockSize => 'Tamaño del Dock';

  @override
  String get settingsDockSizeKeywords => 'iconos más grandes más pequeños';

  @override
  String get settingsIndicator => 'Marca de app abierta';

  @override
  String get settingsIndicatorKeywords =>
      'indicador punto barra en ejecución activa app ancho longitud';

  @override
  String get settingsIndicatorDot => 'Punto';

  @override
  String get settingsDockedSize => 'Tamaño de iconos acoplado';

  @override
  String get settingsDockedSizeKeywords => 'franja pequeño';

  @override
  String get settingsDockedStyle => 'Estilo acoplado';

  @override
  String get settingsDockedStyleKeywords => 'franja longitud';

  @override
  String get settingsMagnify => 'Ampliar al pasar el puntero';

  @override
  String get settingsMagnifyKeywords => 'dock zoom ampliar iconos';

  @override
  String get settingsSingleClick => 'Abrir archivos con un clic';

  @override
  String get settingsSingleClickKeywords =>
      'un clic doble clic explorador carpetas tocar';

  @override
  String get settingsExpandOnGo =>
      'Desplegar carpetas en la barra lateral al navegar';

  @override
  String get settingsExpandOnGoKeywords =>
      'expandir árbol barra lateral carpetas clic navegar';

  @override
  String get settingsEdgeSnap => 'Acoplar en los bordes de la pantalla';

  @override
  String get settingsEdgeSnapKeywords => 'mosaico arrastrar esquinas';

  @override
  String get settingsLayout => 'Disposición';

  @override
  String get settingsLayoutKeywords =>
      'guardar restaurar posiciones de ventanas';

  @override
  String get settingsRestoreOnStart =>
      'Abrir la disposición guardada al iniciar';

  @override
  String get settingsRestoreOnStartKeywords => 'restaurar al iniciar reanudar';

  @override
  String get settingsPinnedApps => 'Apps fijadas';

  @override
  String get settingsPinnedAppsKeywords => 'fijar quitar barra de tareas';

  @override
  String get settingsChooseSection => 'Elegir sección';

  @override
  String get settingsSearch => 'Buscar en ajustes';

  @override
  String get settingsNoMatches => 'Ningún ajuste coincide';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip =>
      'Modificado · Selecciona para restablecer';

  @override
  String settingsResetToDefault(String setting) {
    return 'Restablecer $setting al valor predeterminado';
  }

  @override
  String get settingsReset => 'Restablecer';

  @override
  String settingsResetPage(String page) {
    return 'Restablecer $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return '¿Restablecer $page?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Vuelve al valor predeterminado de $setting.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vuelve a los valores predeterminados de los $count ajustes que cambiaste en esta página.',
      one: 'Vuelve al valor predeterminado del ajuste que cambiaste en esta página.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Disposición guardada';

  @override
  String get settingsLayoutNotSaved => 'No se pudo guardar la disposición';

  @override
  String get settingsLayoutRestored => 'Disposición restaurada';

  @override
  String get settingsLayoutNotRestored => 'No se pudo restaurar la disposición';

  @override
  String get settingsLayoutUnreadable =>
      'No se pudo leer la disposición. Selecciona Restaurar disposición para reintentarlo.';

  @override
  String get settingsWindowLayout => 'Disposición de ventanas';

  @override
  String get settingsLayoutHint =>
      'Guarda las apps abiertas y la posición de las ventanas. Los borradores se quedan en memoria.';

  @override
  String get settingsSaveLayout => 'Guardar disposición';

  @override
  String get settingsRestoreLayout => 'Restaurar disposición';

  @override
  String get settingsPictureUnusable => 'Esa imagen no se puede usar.';

  @override
  String get settingsChooseAnother => 'Elegir otra';

  @override
  String get settingsRemovePicture => 'Quitar imagen';

  @override
  String get settingsPictureHint =>
      'Para usar una imagen, ábrela en Archivos y elige Establecer como fondo de pantalla.';

  @override
  String get settingsChoosePicture => 'Elegir una imagen';

  @override
  String get settingsPicture => 'Imagen';

  @override
  String get settingsPictureMore => 'Imagen…';

  @override
  String get shortcutsConflicts => 'Conflictos';

  @override
  String get shortcutsConflictsKeywords =>
      'atajos teclado combinaciones conflicto conflictos';

  @override
  String get shortcutsKeyboard => 'Teclado';

  @override
  String get shortcutsKeyboardKeywords =>
      'combinaciones perfil estándar navegación predefinido';

  @override
  String get shortcutsCommandKeywords => 'teclado combinaciones';

  @override
  String get shortcutsCustomKeyword => 'personalizado';

  @override
  String get shortcutsReset => 'Restablecer atajos';

  @override
  String get shortcutsResetKeywords => 'teclado combinaciones predeterminados';

  @override
  String get shortcutsProfile => 'Perfil de atajos';

  @override
  String get shortcutsStandardHint =>
      'Usa letras y números. Selecciona cualquier comando para editarlo.';

  @override
  String get shortcutsNavigationHint =>
      'Usa las flechas para acoplar y Re Pág o Av Pág para cambiar.';

  @override
  String get shortcutsPromptDesktop =>
      'Pulsa un atajo con Ctrl o Alt, o una tecla de función, o elige uno abajo.';

  @override
  String get shortcutsPromptApp => 'Pulsa un atajo o elige uno abajo.';

  @override
  String get shortcutsPromptMany =>
      'Pulsa un atajo. Aplicar lo deja como único, Añadir conserva los demás.';

  @override
  String get shortcutsEditCustom => 'Editar atajo personalizado';

  @override
  String get shortcutsEdit => 'Editar atajo';

  @override
  String get shortcutsResetTitle => '¿Restablecer atajos?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Quita tus cambios en el perfil $profile y en los atajos de apps. Los demás perfiles conservan sus atajos.';
  }

  @override
  String get shortcutsAdd => 'Añadir';

  @override
  String get shortcutsApply => 'Aplicar';

  @override
  String get shortcutsMoveHere => 'Moverlo aquí';

  @override
  String get shortcutsChoose => 'Elegir atajo';

  @override
  String get shortcutsUnassign => 'Quitar asignación';

  @override
  String get shortcutsUseDefault => 'Usar predeterminado';

  @override
  String shortcutsRemove(String keys) {
    return 'Quitar $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atajos ejecutan más de un comando',
      one: 'Un atajo ejecuta dos comandos',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Cambiar';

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
