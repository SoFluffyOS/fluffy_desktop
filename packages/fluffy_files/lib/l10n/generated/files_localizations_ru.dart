// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class FilesLocalizationsRu extends FilesLocalizations {
  FilesLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesOpenItsFolder => 'Открыть его папку';

  @override
  String get filesFilterFolder => 'Искать в этой папке';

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
  String get filesOpenWith => 'Открыть с помощью';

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
  String get filesShare => 'Поделиться…';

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
  String get filesExtract => 'Распаковать';

  @override
  String get filesCompress => 'Сжать в ZIP-файл';

  @override
  String get filesArchiveName => 'Архив';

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
  String get filesProperties => 'Свойства';

  @override
  String get filesContains => 'Содержит';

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
      other: '$filesString файла',
      many: '$filesString файлов',
      few: '$filesString файла',
      one: '$filesString файл',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString папки',
      many: '$foldersString папок',
      few: '$foldersString папки',
      one: '$foldersString папка',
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
      other: '$size ($bytesString байта)',
      many: '$size ($bytesString байт)',
      few: '$size ($bytesString байта)',
      one: '$size ($bytesString байт)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside =>
      'Некоторые папки не удалось прочитать, поэтому на деле может быть больше.';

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
  String get filesUndoExtract => 'Отменить распаковку';

  @override
  String get filesUndoCompress => 'Отменить сжатие';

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
  String get filesProblemUnreadable =>
      'Файл повреждён или упакован так, что здесь его не открыть.';

  @override
  String get filesProblemLocked => 'Этот ZIP-файл защищён паролем.';

  @override
  String get filesProblemWrongPassword => 'Пароль неверный.';

  @override
  String filesPasswordTitle(String name) {
    return 'Пароль для «$name»';
  }

  @override
  String get filesPassword => 'Пароль';

  @override
  String get filesPasswordShow => 'Показать пароль';

  @override
  String get filesPasswordHide => 'Скрыть пароль';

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
      'extract': 'Не удалось распаковать «$name»',
      'compress': 'Не удалось сжать «$name»',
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
      'extract': 'Не удалось распаковать элементы',
      'compress': 'Не удалось сжать элементы',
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
      other: 'Не удалось распаковать $count элемента',
      many: 'Не удалось распаковать $count элементов',
      few: 'Не удалось распаковать $count элемента',
      one: 'Не удалось распаковать $count элемент',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось сжать $count элемента',
      many: 'Не удалось сжать $count элементов',
      few: 'Не удалось сжать $count элемента',
      one: 'Не удалось сжать $count элемент',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось обработать $count элемента',
      many: 'Не удалось обработать $count элементов',
      few: 'Не удалось обработать $count элемента',
      one: 'Не удалось обработать $count элемент',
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
      'extracting': 'Распаковка «$name»',
      'extracted': 'Распаковано: «$name»',
      'compressing': 'Сжатие «$name»',
      'compressed': 'Сжато: «$name»',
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
      other: 'Распаковка $count элемента',
      many: 'Распаковка $count элементов',
      few: 'Распаковка $count элементов',
      one: 'Распаковка $count элемента',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Распаковано $count элемента',
      many: 'Распаковано $count элементов',
      few: 'Распаковано $count элемента',
      one: 'Распакован $count элемент',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сжатие $count элемента',
      many: 'Сжатие $count элементов',
      few: 'Сжатие $count элементов',
      one: 'Сжатие $count элемента',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сжато $count элемента',
      many: 'Сжато $count элементов',
      few: 'Сжато $count элемента',
      one: 'Сжат $count элемент',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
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
  String get filesSearching => 'Поиск во вложенных папках…';

  @override
  String get filesSearchingStill => 'поиск во вложенных папках…';

  @override
  String get filesFoundMore => 'показаны только первые результаты';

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
    return 'Поиск: $folder';
  }

  @override
  String get filesCloseFilter => 'Закрыть поиск';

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
