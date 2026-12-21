// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class DesktopLocalizationsRu extends DesktopLocalizations {
  DesktopLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appOpen => 'Открыть';

  @override
  String get appOpenNewWindow => 'Открыть новое окно';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Окно $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Развернуть';

  @override
  String get windowClose => 'Закрыть';

  @override
  String get windowMenu => 'Меню окна';

  @override
  String get windowSnapLeft => 'Прикрепить слева';

  @override
  String get windowSnapRight => 'Прикрепить справа';

  @override
  String windowOpening(String app) {
    return 'Открывается $app';
  }

  @override
  String get windowAccessDenied => 'Доступ запрещён';

  @override
  String get windowDisconnected => 'Соединение потеряно';

  @override
  String get windowLaunchFailed => 'Не удалось запустить приложение';

  @override
  String get retry => 'Повторить';

  @override
  String get snapLeftHalf => 'Левая половина';

  @override
  String get snapRightHalf => 'Правая половина';

  @override
  String get snapTopLeft => 'Вверху слева';

  @override
  String get snapTopRight => 'Вверху справа';

  @override
  String get snapBottomLeft => 'Внизу слева';

  @override
  String get snapBottomRight => 'Внизу справа';

  @override
  String get dockShow => 'Показать Dock';

  @override
  String get dockPin => 'Закрепить в Dock';

  @override
  String get dockUnpin => 'Открепить от Dock';

  @override
  String get launcherShow => 'Показать меню приложений';

  @override
  String get launcherClose => 'Закрыть меню приложений';

  @override
  String get desktop => 'Рабочий стол';

  @override
  String get desktopMenu => 'Меню рабочего стола';

  @override
  String get desktopSettings => 'Настройки';

  @override
  String get desktopLightTheme => 'Светлая тема';

  @override
  String get desktopDarkTheme => 'Тёмная тема';

  @override
  String get desktopSideBySide => 'Расположить рядом';

  @override
  String get desktopMinimizeAll => 'Свернуть все';

  @override
  String desktopNumber(int number) {
    return 'Рабочий стол $number';
  }

  @override
  String get desktopIconAdd => 'Добавить на рабочий стол';

  @override
  String get desktopIconRemove => 'Убрать с рабочего стола';

  @override
  String get desktopIconsSmall => 'Мелкие значки';

  @override
  String get desktopIconsMedium => 'Обычные значки';

  @override
  String get desktopIconsLarge => 'Крупные значки';

  @override
  String get desktopRefresh => 'Обновить';

  @override
  String get desktopView => 'Вид';

  @override
  String get desktopArrange => 'Упорядочить';

  @override
  String get desktops => 'Рабочие столы';

  @override
  String desktopPosition(int number, int total) {
    return 'Рабочий стол $number из $total';
  }

  @override
  String get desktopNew => 'Новый рабочий стол';

  @override
  String desktopClose(int number) {
    return 'Закрыть рабочий стол $number';
  }

  @override
  String get windowMoveToNewDesktop => 'Переместить на новый рабочий стол';

  @override
  String get windowSnap => 'Прикрепить';

  @override
  String get windowMoveTo => 'Переместить на';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageSystem => 'Системный';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String pixels(int value) {
    return '$value пкс';
  }

  @override
  String get shortcutsProfileStandard => 'Стандартный';

  @override
  String get shortcutsProfileNavigation => 'Навигация';

  @override
  String get shortcutsShowLauncher => 'Показать меню приложений';

  @override
  String get shortcutsShowNotifications => 'Показать уведомления';

  @override
  String get shortcutsNextWindow => 'Следующее окно';

  @override
  String get shortcutsPreviousWindow => 'Предыдущее окно';

  @override
  String get shortcutsCloseWindow => 'Закрыть окно';

  @override
  String get shortcutsMinimizeWindow => 'Свернуть окно';

  @override
  String get shortcutsToggleMaximize => 'Развернуть или восстановить';

  @override
  String get shortcutsRestoreWindow => 'Восстановить окно';

  @override
  String get shortcutsSnapLeft => 'Прикрепить слева';

  @override
  String get shortcutsSnapRight => 'Прикрепить справа';

  @override
  String get shortcutsSnapTopLeft => 'Прикрепить вверху слева';

  @override
  String get shortcutsSnapTopRight => 'Прикрепить вверху справа';

  @override
  String get shortcutsSnapBottomLeft => 'Прикрепить внизу слева';

  @override
  String get shortcutsSnapBottomRight => 'Прикрепить внизу справа';

  @override
  String get shortcutsOpenSettings => 'Открыть настройки';

  @override
  String get shortcutsPreviousDesktop => 'Предыдущий рабочий стол';

  @override
  String get shortcutsNextDesktop => 'Следующий рабочий стол';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Переместить окно на предыдущий рабочий стол';

  @override
  String get shortcutsMoveToNextDesktop =>
      'Переместить окно на следующий рабочий стол';

  @override
  String get shortcutsUnassigned => 'Не назначено';

  @override
  String get shortcutsReserved =>
      'Зарезервированное сочетание. Выберите другое.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Уже используется: $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Сжиматься к краю';

  @override
  String get prefsDockHide => 'Скрываться, пока указатель не дойдёт до края';

  @override
  String get prefsDockOverlap => 'Позволять окнам перекрывать его';

  @override
  String get prefsDockDocked => 'Оставаться пристыкованным';

  @override
  String get prefsEdgeBottom => 'Снизу';

  @override
  String get prefsEdgeLeft => 'Слева';

  @override
  String get prefsEdgeRight => 'Справа';

  @override
  String get prefsDockedFit => 'По размеру значков';

  @override
  String get prefsDockedFull => 'Во всю длину края';

  @override
  String get prefsWallpaperFill => 'Заполнение';

  @override
  String get prefsWallpaperFit => 'По размеру';

  @override
  String get filesTitle => 'Файлы';

  @override
  String get filesNewTab => 'Новая вкладка';

  @override
  String get filesCloseTab => 'Закрыть вкладку';

  @override
  String get filesReopenTab => 'Вернуть закрытую вкладку';

  @override
  String get filesNextTab => 'Следующая вкладка';

  @override
  String get filesPreviousTab => 'Предыдущая вкладка';

  @override
  String get filesOpenFolderInNewTab => 'Открыть папку в новой вкладке';

  @override
  String get filesFilterFolder => 'Фильтровать эту папку';

  @override
  String get filesTypeLocation => 'Ввести путь';

  @override
  String get filesBack => 'Назад';

  @override
  String get filesForward => 'Вперёд';

  @override
  String get filesUpOneLevel => 'На уровень выше';

  @override
  String get filesOpen => 'Открыть';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Открыть в новых вкладках',
      many: 'Открыть в новых вкладках',
      few: 'Открыть в новых вкладках',
      one: 'Открыть в новой вкладке',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Просмотр';

  @override
  String get filesSetAsWallpaper => 'Сделать обоями';

  @override
  String get filesCut => 'Вырезать';

  @override
  String get filesCopy => 'Копировать';

  @override
  String get filesPaste => 'Вставить';

  @override
  String filesPasteNamed(String name) {
    return 'Вставить «$name»';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вставить $count элемента',
      many: 'Вставить $count элементов',
      few: 'Вставить $count элемента',
      one: 'Вставить $count элемент',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Вставить в папку';

  @override
  String get filesRename => 'Переименовать';

  @override
  String get filesMoveToTrash => 'Переместить в корзину';

  @override
  String get filesMoveToRecycleBin => 'Переместить в Корзину';

  @override
  String get filesDeletePermanently => 'Удалить навсегда';

  @override
  String get filesDelete => 'Удалить';

  @override
  String get filesPinToSidebar => 'Закрепить на боковой панели';

  @override
  String get filesUnpinFromSidebar => 'Открепить от боковой панели';

  @override
  String get filesCopyPath => 'Копировать путь';

  @override
  String get filesRestore => 'Восстановить';

  @override
  String get filesEmptyTrash => 'Очистить корзину';

  @override
  String get filesRefresh => 'Обновить';

  @override
  String get filesNewFolder => 'Новая папка';

  @override
  String get filesNewFolderName => 'Новая папка';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Новая папка ($number)';
  }

  @override
  String get filesUndo => 'Отменить';

  @override
  String get filesUndoNewFolder => 'Отменить создание папки';

  @override
  String get filesUndoRename => 'Отменить переименование';

  @override
  String get filesUndoTrash => 'Отменить перемещение в корзину';

  @override
  String get filesUndoMove => 'Отменить перемещение';

  @override
  String get filesUndoCopy => 'Отменить копирование';

  @override
  String filesUndoFailed(String problem) {
    return 'Это изменение больше нельзя отменить. $problem';
  }

  @override
  String get filesSelectAll => 'Выбрать все';

  @override
  String get filesViewList => 'Список';

  @override
  String get filesViewGrid => 'Сетка';

  @override
  String get filesViewDetails => 'Таблица';

  @override
  String get filesSortByName => 'Сортировать по имени';

  @override
  String get filesSortByModified => 'Сортировать по дате изменения';

  @override
  String get filesSortBySize => 'Сортировать по размеру';

  @override
  String get filesSortByType => 'Сортировать по типу';

  @override
  String get filesShowHidden => 'Показать скрытые файлы';

  @override
  String get filesHideHidden => 'Скрыть скрытые файлы';

  @override
  String get filesMoreActions => 'Другие действия';

  @override
  String get filesActions => 'Действия';

  @override
  String get filesSort => 'Сортировка';

  @override
  String get filesView => 'Вид';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Имя';

  @override
  String get filesDateModified => 'Дата изменения';

  @override
  String get filesSize => 'Размер';

  @override
  String get filesType => 'Тип';

  @override
  String get filesClearSelection => 'Снять выделение';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано: $count',
      many: 'Выбрано: $count',
      few: 'Выбрано: $count',
      one: 'Выбрано: $count',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Разрешить доступ';

  @override
  String get filesReconnect => 'Переподключить';

  @override
  String filesRecycleOneTitle(String name) {
    return 'Переместить «$name» в Корзину?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переместить $count элемента в Корзину?',
      many: 'Переместить $count элементов в Корзину?',
      few: 'Переместить $count элемента в Корзину?',
      one: 'Переместить $count элемент в Корзину?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Их можно восстановить из Корзины, но не командой «Отменить».';

  @override
  String filesDeleteOneTitle(String name) {
    return 'Удалить «$name» навсегда?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить $count элемента навсегда?',
      many: 'Удалить $count элементов навсегда?',
      few: 'Удалить $count элемента навсегда?',
      one: 'Удалить $count элемент навсегда?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Это действие нельзя отменить.';

  @override
  String get filesDeleteForeverBody =>
      'Они не попадут в корзину, и это действие нельзя отменить.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Очистить корзину на $place?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count элемента будут удалены навсегда. Это действие нельзя отменить.',
      many:
          '$count элементов будут удалены навсегда. Это действие нельзя отменить.',
      few:
          '$count элемента будут удалены навсегда. Это действие нельзя отменить.',
      one:
          '$count элемент будет удалён навсегда. Это действие нельзя отменить.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name слишком большой для обоев.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name нельзя использовать как обои.';
  }

  @override
  String filesNotFound(String location) {
    return 'Не удалось найти $location';
  }

  @override
  String get filesNoSources => 'Нет файлов для показа';

  @override
  String get filesNoSourcesBody =>
      'У этого рабочего стола нет источников файлов.';

  @override
  String filesToday(String time) {
    return 'Сегодня $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Вчера $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '«$name» больше не существует.';
  }

  @override
  String get filesProblemNotFoundItem => 'Этот элемент больше не существует.';

  @override
  String filesProblemExists(String name) {
    return 'Здесь уже есть элемент с именем «$name».';
  }

  @override
  String get filesProblemExistsItem => 'Здесь уже есть элемент с таким именем.';

  @override
  String get filesProblemDenied => 'У вас нет разрешения делать это здесь.';

  @override
  String get filesProblemNoSpace => 'Недостаточно места.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'Недостаточно места на $place.';
  }

  @override
  String get filesProblemInvalidName => 'Это имя нельзя использовать.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '«$name» нельзя использовать как имя. Избегайте символов \\ / : * ? \" < > |, а также точки или пробела в конце.';
  }

  @override
  String filesProblemBusy(String name) {
    return '«$name» используется. Закройте его и повторите попытку.';
  }

  @override
  String get filesProblemBusyItem =>
      'Этот элемент используется. Закройте его и повторите попытку.';

  @override
  String get filesProblemUnsupported =>
      'Это расположение не поддерживает такое действие.';

  @override
  String filesProblemDisconnected(String place) {
    return '$place: нет подключения.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'Устройство не подключено.';

  @override
  String get filesProblemCancelled => 'Остановлено.';

  @override
  String get filesProblemFailed => 'Что-то пошло не так. Повторите попытку.';

  @override
  String get cancel => 'Отмена';

  @override
  String get ok => 'ОК';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Не удалось скопировать «$name»',
      'move': 'Не удалось переместить «$name»',
      'trash': 'Не удалось переместить «$name» в корзину',
      'delete': 'Не удалось удалить «$name»',
      'restore': 'Не удалось восстановить «$name»',
      'other': 'Не удалось обработать «$name»',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Не удалось скопировать элементы',
      'move': 'Не удалось переместить элементы',
      'trash': 'Не удалось переместить элементы в корзину',
      'delete': 'Не удалось удалить элементы',
      'restore': 'Не удалось восстановить элементы',
      'other': 'Не удалось обработать элементы',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось скопировать $count элемента',
      many: 'Не удалось скопировать $count элементов',
      few: 'Не удалось скопировать $count элемента',
      one: 'Не удалось скопировать $count элемент',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось переместить $count элемента',
      many: 'Не удалось переместить $count элементов',
      few: 'Не удалось переместить $count элемента',
      one: 'Не удалось переместить $count элемент',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось переместить в корзину $count элемента',
      many: 'Не удалось переместить в корзину $count элементов',
      few: 'Не удалось переместить в корзину $count элемента',
      one: 'Не удалось переместить в корзину $count элемент',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось удалить $count элемента',
      many: 'Не удалось удалить $count элементов',
      few: 'Не удалось удалить $count элемента',
      one: 'Не удалось удалить $count элемент',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось восстановить $count элемента',
      many: 'Не удалось восстановить $count элементов',
      few: 'Не удалось восстановить $count элемента',
      one: 'Не удалось восстановить $count элемент',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось обработать $count элемента',
      many: 'Не удалось обработать $count элементов',
      few: 'Не удалось обработать $count элемента',
      one: 'Не удалось обработать $count элемент',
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
    return 'Здесь уже есть папка «$name»';
  }

  @override
  String filesConflictItem(String name) {
    return 'Здесь уже есть элемент «$name»';
  }

  @override
  String get filesConflictForAll => 'Применить ко всем конфликтам';

  @override
  String get filesSkip => 'Пропустить';

  @override
  String get filesKeepBoth => 'Сохранить оба';

  @override
  String get filesMerge => 'Объединить';

  @override
  String get filesReplace => 'Заменить';

  @override
  String get filesMergeHint =>
      'При объединении элементы обеих папок собираются вместе. О файлах с одинаковыми именами будет задан вопрос по каждому.';

  @override
  String get filesReplaceHint =>
      'При замене текущий элемент по возможности перемещается в корзину.';

  @override
  String get filesIncoming => 'Входящий';

  @override
  String get filesIncomingNewer => 'Входящий · новее';

  @override
  String get filesAlreadyHere => 'Уже здесь';

  @override
  String get filesAlreadyHereNewer => 'Уже здесь · новее';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Копирование «$name»',
      'copied': '«$name» скопирован',
      'moving': 'Перемещение «$name»',
      'moved': '«$name» перемещён',
      'trashing': 'Перемещение «$name» в корзину',
      'trashed': '«$name» перемещён в корзину',
      'deleting': 'Удаление «$name»',
      'deleted': '«$name» удалён',
      'restoring': 'Восстановление «$name»',
      'restored': '«$name» восстановлен',
      'other': '«$name»',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Копирование «$name» в $target',
      'copied': '«$name» скопирован в $target',
      'moving': 'Перемещение «$name» в $target',
      'moved': '«$name» перемещён в $target',
      'other': '«$name» → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Копирование $count элемента',
      many: 'Копирование $count элементов',
      few: 'Копирование $count элементов',
      one: 'Копирование $count элемента',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скопировано $count элемента',
      many: 'Скопировано $count элементов',
      few: 'Скопировано $count элемента',
      one: 'Скопирован $count элемент',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перемещение $count элемента',
      many: 'Перемещение $count элементов',
      few: 'Перемещение $count элементов',
      one: 'Перемещение $count элемента',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перемещено $count элемента',
      many: 'Перемещено $count элементов',
      few: 'Перемещено $count элемента',
      one: 'Перемещён $count элемент',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перемещение $count элемента в корзину',
      many: 'Перемещение $count элементов в корзину',
      few: 'Перемещение $count элементов в корзину',
      one: 'Перемещение $count элемента в корзину',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В корзину перемещено $count элемента',
      many: 'В корзину перемещено $count элементов',
      few: 'В корзину перемещено $count элемента',
      one: 'В корзину перемещён $count элемент',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удаление $count элемента',
      many: 'Удаление $count элементов',
      few: 'Удаление $count элементов',
      one: 'Удаление $count элемента',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $count элемента',
      many: 'Удалено $count элементов',
      few: 'Удалено $count элемента',
      one: 'Удалён $count элемент',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Восстановление $count элемента',
      many: 'Восстановление $count элементов',
      few: 'Восстановление $count элементов',
      one: 'Восстановление $count элемента',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Восстановлено $count элемента',
      many: 'Восстановлено $count элементов',
      few: 'Восстановлено $count элемента',
      one: 'Восстановлен $count элемент',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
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
      other: 'Копирование $count элемента в $target',
      many: 'Копирование $count элементов в $target',
      few: 'Копирование $count элементов в $target',
      one: 'Копирование $count элемента в $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скопировано $count элемента в $target',
      many: 'Скопировано $count элементов в $target',
      few: 'Скопировано $count элемента в $target',
      one: 'Скопирован $count элемент в $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перемещение $count элемента в $target',
      many: 'Перемещение $count элементов в $target',
      few: 'Перемещение $count элементов в $target',
      one: 'Перемещение $count элемента в $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перемещено $count элемента в $target',
      many: 'Перемещено $count элементов в $target',
      few: 'Перемещено $count элемента в $target',
      one: 'Перемещён $count элемент в $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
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
      other: 'Выбрано $selected из $count элемента',
      many: 'Выбрано $selected из $count элементов',
      few: 'Выбрано $selected из $count элементов',
      one: 'Выбрано $selected из $count элемента',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скрытого',
      many: '$count скрытых',
      few: '$count скрытых',
      one: '$count скрытый',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'отфильтровано';

  @override
  String get filesReadOnly => 'Только чтение';

  @override
  String get filesSomeFailed => 'Не все элементы обработаны';

  @override
  String get filesOperationsDone => 'Готово';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count операции',
      many: '$count операций',
      few: '$count операции',
      one: '$count операция',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Операции с файлами: $status';
  }

  @override
  String get filesOperations => 'Операции с файлами';

  @override
  String get filesOperationsHeading => 'Операции';

  @override
  String get filesClearFinished => 'Убрать завершённые';

  @override
  String filesProgressItems(int done, int total) {
    return '$done из $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done из $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остановлено после $count элемента',
      many: 'Остановлено после $count элементов',
      few: 'Остановлено после $count элементов',
      one: 'Остановлено после $count элемента',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Завершено';

  @override
  String get filesStop => 'Остановить';

  @override
  String get filesShowDetails => 'Подробнее';

  @override
  String get filesKindFolder => 'Папка';

  @override
  String get filesKindFile => 'Файл';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'Текст $ext',
      'code': 'Исходный код $ext',
      'image': 'Изображение $ext',
      'audio': 'Аудио $ext',
      'video': 'Видео $ext',
      'archive': 'Архив $ext',
      'document': 'Документ $ext',
      'other': 'Файл $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Действия с элементом';

  @override
  String get filesFolderActions => 'Действия с папкой';

  @override
  String filesNeedsPermission(String place) {
    return '$place: нужно ваше разрешение';
  }

  @override
  String filesNotConnected(String place) {
    return '$place: нет подключения';
  }

  @override
  String get filesAllowAccessHint =>
      'Разрешите доступ, чтобы приложение «Файлы» могло показывать и изменять файлы здесь.';

  @override
  String get filesReconnectHint => 'Подключитесь снова, чтобы увидеть файлы.';

  @override
  String get filesFix => 'Исправить';

  @override
  String get filesTryAgain => 'Повторить';

  @override
  String get filesNoPermissionFolder =>
      'У вас нет разрешения открывать эту папку';

  @override
  String get filesFolderGone => 'Этой папки больше нет';

  @override
  String get filesFolderGoneHint =>
      'Возможно, её переместили, переименовали или удалили.';

  @override
  String get filesCantBrowse => 'Это расположение нельзя просматривать';

  @override
  String get filesCantOpenFolder => 'Не удалось открыть эту папку';

  @override
  String get filesCantOpenFolderHint =>
      'Проверьте, что она всё ещё доступна, и повторите попытку.';

  @override
  String get filesGoBack => 'Вернуться';

  @override
  String filesGoTo(String place) {
    return 'Перейти: $place';
  }

  @override
  String get filesTrashEmpty => 'Корзина пуста';

  @override
  String get filesTrashEmptyHint =>
      'Элементы, перемещённые в корзину, хранятся здесь, пока вы её не очистите.';

  @override
  String filesNoMatches(String filter) {
    return 'Ничего не найдено по запросу «$filter»';
  }

  @override
  String get filesFolderEmpty => 'Эта папка пуста';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скрытого элемента не показано.',
      many: '$count скрытых элементов не показано.',
      few: '$count скрытых элемента не показаны.',
      one: '$count скрытый элемент не показан.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, по возрастанию';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, по убыванию';
  }

  @override
  String get filesColumnFrom => 'Исходное расположение';

  @override
  String get filesColumnDeleted => 'Дата удаления';

  @override
  String get filesItemCut => 'вырезано';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, удалено из $place';
  }

  @override
  String get filesTrash => 'Корзина';

  @override
  String filesFilterNamed(String folder) {
    return 'Фильтр: $folder';
  }

  @override
  String get filesCloseFilter => 'Закрыть фильтр';

  @override
  String get filesHideSidebar => 'Скрыть боковую панель';

  @override
  String get filesShowSidebar => 'Показать боковую панель';

  @override
  String get filesLocation => 'Расположение';

  @override
  String get filesEditLocation => 'Изменить путь';

  @override
  String filesFoldersIn(String folder) {
    return 'Папки в $folder';
  }

  @override
  String get filesCantList => 'Не удалось прочитать содержимое папки';

  @override
  String get filesNoFoldersInside => 'Вложенных папок нет';

  @override
  String get filesNoMatchingFolders => 'Подходящих папок нет';

  @override
  String get filesFilterFolders => 'Фильтр папок';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Закрыть другие';

  @override
  String get filesCloseTabsRight => 'Закрыть вкладки справа';

  @override
  String get filesCloseAllTabs => 'Закрыть все';

  @override
  String get filesCloseThisTab => 'Закрыть эту вкладку';

  @override
  String get filesTab => 'Вкладка';

  @override
  String get filesTabs => 'Вкладки';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вкладки',
      many: '$count вкладок',
      few: '$count вкладки',
      one: '$count вкладка',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, вкладка $number из $total';
  }

  @override
  String get filesPlaces => 'Расположения';

  @override
  String filesPreviewOf(String name) {
    return 'Просмотр: $name';
  }

  @override
  String get filesClosePreview => 'Закрыть просмотр';

  @override
  String filesModifiedAt(String date) {
    return 'Изменён: $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Показаны первые $size.';
  }

  @override
  String get filesEditCopy => 'Изменить копию';

  @override
  String get filesCantPreview => 'Не удалось показать этот файл';

  @override
  String get filesCantShowImage => 'Не удалось показать это изображение';

  @override
  String get filesPlaceHome => 'Домашняя папка';

  @override
  String get filesPlaceDesktop => 'Рабочий стол';

  @override
  String get filesPlaceDocuments => 'Документы';

  @override
  String get filesPlaceDownloads => 'Загрузки';

  @override
  String get filesPlacePictures => 'Изображения';

  @override
  String get filesPlaceMusic => 'Музыка';

  @override
  String get filesPlaceVideos => 'Видео';

  @override
  String get filesPlace => 'Расположение';

  @override
  String get filesMoveUp => 'Переместить выше';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, свёрнуто';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, развёрнуто';
  }

  @override
  String get filesClosePlaces => 'Закрыть расположения';

  @override
  String get filesPinned => 'Закреплённые';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place: нужно ваше разрешение, чтобы приложение «Файлы» могло это показать.';
  }

  @override
  String get filesAllFiles => 'Все файлы';

  @override
  String get filesCantOpenRetry => 'Не удалось открыть эту папку. Повторить';

  @override
  String get filesCantOpenShort => 'Не удалось открыть';

  @override
  String get editorQuickNote => 'Быстрая заметка';

  @override
  String get editorUndo => 'Отменить';

  @override
  String get editorRedo => 'Повторить';

  @override
  String get editorTextSize => 'Размер текста';

  @override
  String get editorSizeSmall => 'Мелкий';

  @override
  String get editorSizeDefault => 'Стандартный';

  @override
  String get editorSizeLarge => 'Крупный';

  @override
  String get editorSizeExtraLarge => 'Очень крупный';

  @override
  String get editorNewNote => 'Новая заметка';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count слова',
      many: '$count слов',
      few: '$count слова',
      one: '$count слово',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count символа',
      many: '$count символов',
      few: '$count символа',
      one: '$count символ',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'В памяти';

  @override
  String get editorInMemoryHint => 'Если закрыть это окно, черновик пропадёт.';

  @override
  String get editorHint => 'Начните писать…';

  @override
  String get settingsAppearance => 'Оформление';

  @override
  String get settingsDockWindows => 'Dock и окна';

  @override
  String get settingsShortcuts => 'Сочетания клавиш';

  @override
  String get settingsLanguageKeywords => 'перевод перевести';

  @override
  String get settingsModifiedKeyword => 'изменено';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get settingsThemeKeywords =>
      'тёмная светлая режим цвет оформление автоматически система';

  @override
  String get prefsThemeAutomatic => 'Автоматически';

  @override
  String get prefsThemeLight => 'Светлая';

  @override
  String get prefsThemeDark => 'Тёмная';

  @override
  String get settingsAccentColor => 'Цвет акцента';

  @override
  String get settingsAccentColorKeywords => 'выделение подсветка';

  @override
  String get settingsWallpaper => 'Обои';

  @override
  String get settingsWallpaperKeywords =>
      'фон картинка фото изображение свои заполнение размер';

  @override
  String get settingsTransparency => 'Прозрачность';

  @override
  String get settingsTransparencyKeywords => 'размытие матовое стекло';

  @override
  String get settingsGlassWindows => 'Стеклянные окна';

  @override
  String get settingsGlassWindowsKeywords =>
      'жидкое стекло прозрачный заголовок размытие';

  @override
  String get settingsIslands => 'Островки';

  @override
  String get settingsIslandsKeywords =>
      'скруглённые панели карточки промежутки макет';

  @override
  String get settingsCornerRadius => 'Радиус углов';

  @override
  String get settingsCornerRadiusKeywords => 'скруглённые углы окна';

  @override
  String get settingsSpacing => 'Отступы';

  @override
  String get settingsSpacingKeywords => 'промежуток между островками поля';

  @override
  String get settingsReduceMotion => 'Уменьшить движение';

  @override
  String get settingsReduceMotionKeywords =>
      'отключить анимацию специальные возможности';

  @override
  String get shortcutsSectionDesktop => 'Рабочий стол';

  @override
  String get shortcutsSectionWindows => 'Окна';

  @override
  String get shortcutsSectionSnap => 'Прикрепление';

  @override
  String get shortcutsSectionDesktops => 'Виртуальные рабочие столы';

  @override
  String get shortcutsShowOverview => 'Показать представление задач';

  @override
  String get overview => 'Представление задач';

  @override
  String get overviewClose => 'Закрыть представление задач';

  @override
  String get overviewEmpty => 'На этом рабочем столе нет окон';

  @override
  String get settingsTouchMode => 'Сенсорный режим';

  @override
  String get settingsTouchModeKeywords =>
      'сенсорный экран палец планшет крупные кнопки строка заголовка';

  @override
  String get settingsShowClock => 'Показывать часы';

  @override
  String get settingsShowClockKeywords => 'дата время';

  @override
  String get settingsDesktopBadge =>
      'Показывать название рабочего стола при переключении';

  @override
  String get settingsDesktopBadgeKeywords =>
      'виртуальные рабочие столы индикатор';

  @override
  String get settingsDesktopIcons => 'Показывать значки на рабочем столе';

  @override
  String get settingsDesktopIconsKeywords => 'приложения ярлыки';

  @override
  String get desktopWidgets => 'Виджеты';

  @override
  String get widgetMediaControls => 'Управление медиа';

  @override
  String get widgetClock => 'Часы';

  @override
  String get widgetCalendar => 'Календарь';

  @override
  String get widgetBattery => 'Батарея';

  @override
  String get widgetNothingPlaying => 'Ничего не воспроизводится';

  @override
  String get widgetRemove => 'Удалить виджет';

  @override
  String get settingsMediaWidget => 'Показывать управление медиа';

  @override
  String get settingsMediaWidgetKeywords =>
      'музыка песня плеер воспроизведение';

  @override
  String get settingsDesktopIconSize => 'Размер значков рабочего стола';

  @override
  String get settingsDesktopIconSizeKeywords => 'больше меньше';

  @override
  String get settingsDockBehavior => 'Когда окна закрывают Dock';

  @override
  String get settingsDockBehaviorKeywords =>
      'автоматически скрывать панель задач';

  @override
  String get settingsDockActiveOnly => 'Только для активного окна';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock перекрытие активное';

  @override
  String get settingsDockEdge => 'Край для Dock';

  @override
  String get settingsDockEdgeKeywords => 'положение';

  @override
  String get settingsDockSize => 'Размер Dock';

  @override
  String get settingsDockSizeKeywords => 'значки больше меньше';

  @override
  String get settingsIndicator => 'Метка открытого приложения';

  @override
  String get settingsIndicatorKeywords =>
      'индикатор точка полоса запущено активное приложение ширина длина';

  @override
  String get settingsIndicatorDot => 'Точка';

  @override
  String get settingsDockedSize => 'Размер значков у края';

  @override
  String get settingsDockedSizeKeywords => 'полоса маленький';

  @override
  String get settingsDockedStyle => 'Вид у края';

  @override
  String get settingsDockedStyleKeywords => 'полоса длина';

  @override
  String get settingsMagnify => 'Увеличение при наведении';

  @override
  String get settingsMagnifyKeywords => 'dock масштаб увеличение значки';

  @override
  String get settingsSingleClick => 'Открывать файлы одним щелчком';

  @override
  String get settingsSingleClickKeywords =>
      'один щелчок двойной щелчок проводник папки касание';

  @override
  String get settingsExpandOnGo =>
      'Раскрывать папки на боковой панели при переходе';

  @override
  String get settingsExpandOnGoKeywords =>
      'раскрыть дерево боковая панель папки щелчок навигация';

  @override
  String get settingsEdgeSnap => 'Прикреплять к краям экрана';

  @override
  String get settingsEdgeSnapKeywords => 'плитки перетаскивание углы';

  @override
  String get settingsLayout => 'Расположение окон';

  @override
  String get settingsLayoutKeywords =>
      'сохранить восстановить положение окон макет';

  @override
  String get settingsRestoreOnStart =>
      'Открывать сохранённое расположение при запуске';

  @override
  String get settingsRestoreOnStartKeywords =>
      'восстановить при запуске продолжить';

  @override
  String get settingsPinnedApps => 'Закреплённые приложения';

  @override
  String get settingsPinnedAppsKeywords => 'закрепить открепить панель задач';

  @override
  String get settingsChooseSection => 'Выбрать раздел';

  @override
  String get settingsSearch => 'Поиск настроек';

  @override
  String get settingsNoMatches => 'Подходящих настроек нет';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результата',
      many: '$count результатов',
      few: '$count результата',
      one: '$count результат',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => 'Изменено · Выберите, чтобы сбросить';

  @override
  String settingsResetToDefault(String setting) {
    return 'Сбросить «$setting» к значению по умолчанию';
  }

  @override
  String get settingsReset => 'Сбросить';

  @override
  String settingsResetPage(String page) {
    return 'Сбросить «$page»';
  }

  @override
  String settingsResetPageTitle(String page) {
    return 'Сбросить «$page»?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Вернёт значение по умолчанию для «$setting».';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Вернёт значения по умолчанию для $count настройки, изменённой на этой странице.',
      many:
          'Вернёт значения по умолчанию для $count настроек, изменённых на этой странице.',
      few:
          'Вернёт значения по умолчанию для $count настроек, изменённых на этой странице.',
      one:
          'Вернёт значение по умолчанию для $count настройки, изменённой на этой странице.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Расположение сохранено';

  @override
  String get settingsLayoutNotSaved => 'Не удалось сохранить расположение';

  @override
  String get settingsLayoutRestored => 'Расположение восстановлено';

  @override
  String get settingsLayoutNotRestored =>
      'Не удалось восстановить расположение';

  @override
  String get settingsLayoutUnreadable =>
      'Не удалось прочитать расположение. Выберите «Восстановить расположение», чтобы повторить попытку.';

  @override
  String get settingsWindowLayout => 'Расположение окон';

  @override
  String get settingsLayoutHint =>
      'Сохраняет открытые приложения и положение окон. Черновики остаются в памяти.';

  @override
  String get settingsSaveLayout => 'Сохранить расположение';

  @override
  String get settingsRestoreLayout => 'Восстановить расположение';

  @override
  String get settingsPictureUnusable => 'Это изображение нельзя использовать.';

  @override
  String get settingsChooseAnother => 'Выбрать другое';

  @override
  String get settingsRemovePicture => 'Удалить изображение';

  @override
  String get settingsPictureHint =>
      'Чтобы использовать изображение, откройте его в приложении «Файлы» и выберите «Сделать обоями».';

  @override
  String get settingsChoosePicture => 'Выбрать изображение';

  @override
  String get settingsPicture => 'Изображение';

  @override
  String get settingsPictureMore => 'Изображение…';

  @override
  String get shortcutsConflicts => 'Конфликты';

  @override
  String get shortcutsConflictsKeywords =>
      'сочетания клавиатура раскладка конфликт конфликты';

  @override
  String get shortcutsKeyboard => 'Клавиатура';

  @override
  String get shortcutsKeyboardKeywords =>
      'раскладка профиль стандартный навигация набор';

  @override
  String get shortcutsCommandKeywords => 'клавиатура сочетания';

  @override
  String get shortcutsCustomKeyword => 'свои';

  @override
  String get shortcutsReset => 'Сбросить сочетания клавиш';

  @override
  String get shortcutsResetKeywords => 'клавиатура сочетания по умолчанию';

  @override
  String get shortcutsProfile => 'Профиль сочетаний клавиш';

  @override
  String get shortcutsStandardHint =>
      'Использует буквы и цифры. Выберите любую команду, чтобы изменить её.';

  @override
  String get shortcutsNavigationHint =>
      'Использует стрелки для прикрепления и Page Up или Page Down для переключения.';

  @override
  String get shortcutsPromptDesktop =>
      'Нажмите сочетание с Ctrl или Alt либо функциональную клавишу или выберите сочетание ниже.';

  @override
  String get shortcutsPromptApp =>
      'Нажмите сочетание клавиш или выберите его ниже.';

  @override
  String get shortcutsPromptMany =>
      'Нажмите сочетание клавиш. «Применить» оставит только его, «Добавить» сохранит остальные.';

  @override
  String get shortcutsEditCustom => 'Изменить своё сочетание клавиш';

  @override
  String get shortcutsEdit => 'Изменить сочетание клавиш';

  @override
  String get shortcutsResetTitle => 'Сбросить сочетания клавиш?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Удалит ваши изменения в профиле «$profile» и в сочетаниях клавиш приложений. Другие профили сохранят свои сочетания.';
  }

  @override
  String get shortcutsAdd => 'Добавить';

  @override
  String get shortcutsApply => 'Применить';

  @override
  String get shortcutsMoveHere => 'Перенести сюда';

  @override
  String get shortcutsChoose => 'Выбрать сочетание';

  @override
  String get shortcutsUnassign => 'Снять назначение';

  @override
  String get shortcutsUseDefault => 'По умолчанию';

  @override
  String shortcutsRemove(String keys) {
    return 'Удалить $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сочетания клавиш запускают несколько команд',
      many: '$count сочетаний клавиш запускают несколько команд',
      few: '$count сочетания клавиш запускают несколько команд',
      one: '$count сочетание клавиш запускает несколько команд',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Изменить';

  @override
  String get filesDriveLocal => 'Локальный диск';

  @override
  String get filesDriveUsb => 'USB-накопитель';

  @override
  String get filesDriveNetwork => 'Сетевой диск';

  @override
  String get filesDriveDisc => 'Дисковод';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
