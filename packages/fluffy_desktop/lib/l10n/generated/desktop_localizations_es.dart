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
  String get snapLeftThird => 'Tercio izquierdo';

  @override
  String get snapMiddleThird => 'Tercio central';

  @override
  String get snapRightThird => 'Tercio derecho';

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
  String get windowKeepOnTop => 'Mantener encima';

  @override
  String get windowMoveTo => 'Mover a';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Sistema';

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
  String get clipboardHistory => 'Historial del portapapeles';

  @override
  String get clipboardEmpty => 'Aún no has copiado nada';

  @override
  String get clipboardRemove => 'Quitar un texto';

  @override
  String get clipboardClear => 'Borrar historial';

  @override
  String get shortcutsScreenshot => 'Hacer una captura de pantalla';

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
  String get cancel => 'Cancelar';

  @override
  String get editorQuickNote => 'Nota rápida';

  @override
  String get editorUndo => 'Deshacer';

  @override
  String get editorRedo => 'Rehacer';

  @override
  String get editorFind => 'Buscar';

  @override
  String get editorFindNext => 'Coincidencia siguiente';

  @override
  String get editorFindPrevious => 'Coincidencia anterior';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString de $totalString';
  }

  @override
  String get editorFindNone => 'Sin coincidencias';

  @override
  String get editorFindClose => 'Cerrar búsqueda';

  @override
  String get editorFindReplace => 'Buscar y reemplazar';

  @override
  String get editorReplaceWith => 'Reemplazar con';

  @override
  String get editorReplace => 'Reemplazar';

  @override
  String get editorReplaceAll => 'Reemplazar todo';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString reemplazos',
      one: '1 reemplazo',
    );
    return '$_temp0';
  }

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
}
