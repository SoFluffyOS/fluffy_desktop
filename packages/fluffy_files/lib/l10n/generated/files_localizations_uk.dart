// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class FilesLocalizationsUk extends FilesLocalizations {
  FilesLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get filesTitle => 'Файли';

  @override
  String get filesNewTab => 'Нова вкладка';

  @override
  String get filesCloseTab => 'Закрити вкладку';

  @override
  String get filesReopenTab => 'Знову відкрити закриту вкладку';

  @override
  String get filesNextTab => 'Наступна вкладка';

  @override
  String get filesPreviousTab => 'Попередня вкладка';

  @override
  String get filesOpenFolderInNewTab => 'Відкрити папку в новій вкладці';

  @override
  String get filesOpenItsFolder => 'Відкрити його папку';

  @override
  String get filesFilterFolder => 'Шукати в цій папці';

  @override
  String get filesTypeLocation => 'Ввести розташування';

  @override
  String get filesBack => 'Назад';

  @override
  String get filesForward => 'Уперед';

  @override
  String get filesUpOneLevel => 'На рівень вище';

  @override
  String get filesOpen => 'Відкрити';

  @override
  String get filesOpenWith => 'Відкрити за допомогою';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відкрити в нових вкладках',
      many: 'Відкрити в нових вкладках',
      few: 'Відкрити в нових вкладках',
      one: 'Відкрити в новій вкладці',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Переглянути';

  @override
  String get filesShare => 'Поділитися…';

  @override
  String get filesSetAsWallpaper => 'Зробити шпалерами';

  @override
  String get filesCut => 'Вирізати';

  @override
  String get filesCopy => 'Копіювати';

  @override
  String get filesPaste => 'Вставити';

  @override
  String filesPasteNamed(String name) {
    return 'Вставити «$name»';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вставити $count елемента',
      many: 'Вставити $count елементів',
      few: 'Вставити $count елементи',
      one: 'Вставити $count елемент',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Вставити в папку';

  @override
  String get filesRename => 'Перейменувати';

  @override
  String get filesExtract => 'Розпакувати';

  @override
  String get filesCompress => 'Стиснути в ZIP-файл';

  @override
  String get filesArchiveName => 'Архів';

  @override
  String get filesMoveToTrash => 'Перемістити в Смітник';

  @override
  String get filesMoveToRecycleBin => 'Перемістити в Кошик';

  @override
  String get filesDeletePermanently => 'Видалити назавжди';

  @override
  String get filesDelete => 'Видалити';

  @override
  String get filesPinToSidebar => 'Закріпити на бічній панелі';

  @override
  String get filesUnpinFromSidebar => 'Відкріпити від бічної панелі';

  @override
  String get filesCopyPath => 'Копіювати шлях';

  @override
  String get filesProperties => 'Властивості';

  @override
  String get filesContains => 'Містить';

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
      other: '$filesString файлу',
      many: '$filesString файлів',
      few: '$filesString файли',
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
      many: '$size ($bytesString байтів)',
      few: '$size ($bytesString байти)',
      one: '$size ($bytesString байт)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside =>
      'Деякі папки не вдалося прочитати, тож насправді може бути більше.';

  @override
  String get filesRestore => 'Відновити';

  @override
  String get filesEmptyTrash => 'Очистити Смітник';

  @override
  String get filesRefresh => 'Оновити';

  @override
  String get filesNewFolder => 'Нова папка';

  @override
  String get filesNewFolderName => 'Нова папка';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Нова папка ($number)';
  }

  @override
  String get filesUndo => 'Відмінити';

  @override
  String get filesUndoNewFolder => 'Відмінити створення папки';

  @override
  String get filesUndoRename => 'Відмінити перейменування';

  @override
  String get filesUndoTrash => 'Відмінити переміщення в Смітник';

  @override
  String get filesUndoMove => 'Відмінити переміщення';

  @override
  String get filesUndoCopy => 'Відмінити копіювання';

  @override
  String get filesUndoExtract => 'Відмінити розпакування';

  @override
  String get filesUndoCompress => 'Відмінити стиснення';

  @override
  String filesUndoFailed(String problem) {
    return 'Цю зміну вже не можна відмінити. $problem';
  }

  @override
  String get filesSelectAll => 'Вибрати все';

  @override
  String get filesViewList => 'Список';

  @override
  String get filesViewGrid => 'Сітка';

  @override
  String get filesViewDetails => 'Докладно';

  @override
  String get filesSortByName => 'Сортувати за назвою';

  @override
  String get filesSortByModified => 'Сортувати за датою змінення';

  @override
  String get filesSortBySize => 'Сортувати за розміром';

  @override
  String get filesSortByType => 'Сортувати за типом';

  @override
  String get filesShowHidden => 'Показати приховані файли';

  @override
  String get filesHideHidden => 'Сховати приховані файли';

  @override
  String get filesMoreActions => 'Інші дії';

  @override
  String get filesActions => 'Дії';

  @override
  String get filesSort => 'Сортування';

  @override
  String get filesView => 'Вигляд';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Назва';

  @override
  String get filesDateModified => 'Дата змінення';

  @override
  String get filesSize => 'Розмір';

  @override
  String get filesType => 'Тип';

  @override
  String get filesClearSelection => 'Скасувати вибір';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вибрано $count',
      many: 'Вибрано $count',
      few: 'Вибрано $count',
      one: 'Вибрано $count',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Дозволити доступ';

  @override
  String get filesReconnect => 'Підключити знову';

  @override
  String filesRecycleOneTitle(String name) {
    return 'Перемістити «$name» у Кошик?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перемістити $count елемента в Кошик?',
      many: 'Перемістити $count елементів у Кошик?',
      few: 'Перемістити $count елементи в Кошик?',
      one: 'Перемістити $count елемент у Кошик?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Їх можна відновити з Кошика, але не командою «Відмінити».';

  @override
  String filesDeleteOneTitle(String name) {
    return 'Видалити «$name» назавжди?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count елемента назавжди?',
      many: 'Видалити $count елементів назавжди?',
      few: 'Видалити $count елементи назавжди?',
      one: 'Видалити $count елемент назавжди?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Цю дію не можна відмінити.';

  @override
  String get filesDeleteForeverBody =>
      'Вони не потраплять у Смітник, і цю дію не можна відмінити.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Очистити Смітник на $place?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count елемента буде видалено назавжди. Цю дію не можна відмінити.',
      many:
          '$count елементів буде видалено назавжди. Цю дію не можна відмінити.',
      few: '$count елементи буде видалено назавжди. Цю дію не можна відмінити.',
      one: '$count елемент буде видалено назавжди. Цю дію не можна відмінити.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name завеликий для шпалер.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name не можна використати як шпалери.';
  }

  @override
  String filesNotFound(String location) {
    return 'Не вдалося знайти $location';
  }

  @override
  String get filesNoSources => 'Немає файлів для показу';

  @override
  String get filesNoSourcesBody =>
      'На цьому робочому столі немає джерел файлів.';

  @override
  String filesToday(String time) {
    return 'Сьогодні $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Учора $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '«$name» більше не існує.';
  }

  @override
  String get filesProblemNotFoundItem => 'Цей елемент більше не існує.';

  @override
  String filesProblemExists(String name) {
    return 'Там уже є елемент з назвою «$name».';
  }

  @override
  String get filesProblemExistsItem => 'Там уже є елемент з такою назвою.';

  @override
  String get filesProblemDenied => 'У вас немає дозволу робити це тут.';

  @override
  String get filesProblemNoSpace => 'Недостатньо місця.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'Недостатньо місця на $place.';
  }

  @override
  String get filesProblemInvalidName => 'Цю назву не можна використати.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '«$name» не можна використати як назву. Уникайте \\ / : * ? \" < > |, а також крапки чи пробілу в кінці.';
  }

  @override
  String filesProblemBusy(String name) {
    return '«$name» використовується. Закрийте його й спробуйте ще раз.';
  }

  @override
  String get filesProblemBusyItem =>
      'Цей елемент використовується. Закрийте його й спробуйте ще раз.';

  @override
  String get filesProblemUnsupported =>
      'Це розташування не підтримує цієї дії.';

  @override
  String get filesProblemUnreadable =>
      'Файл пошкоджено або запаковано так, що тут його не відкрити.';

  @override
  String get filesProblemLocked => 'Цей ZIP-файл захищено паролем.';

  @override
  String get filesProblemWrongPassword => 'Пароль неправильний.';

  @override
  String filesPasswordTitle(String name) {
    return 'Пароль для «$name»';
  }

  @override
  String get filesPassword => 'Пароль';

  @override
  String get filesPasswordShow => 'Показати пароль';

  @override
  String get filesPasswordHide => 'Сховати пароль';

  @override
  String filesProblemDisconnected(String place) {
    return '$place не підключено.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'Пристрій не підключено.';

  @override
  String get filesProblemCancelled => 'Зупинено.';

  @override
  String get filesProblemFailed => 'Щось пішло не так. Спробуйте ще раз.';

  @override
  String get cancel => 'Скасувати';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Не вдалося скопіювати «$name»',
      'move': 'Не вдалося перемістити «$name»',
      'trash': 'Не вдалося перемістити «$name» у Смітник',
      'delete': 'Не вдалося видалити «$name»',
      'restore': 'Не вдалося відновити «$name»',
      'extract': 'Не вдалося розпакувати «$name»',
      'compress': 'Не вдалося стиснути «$name»',
      'other': 'Не вдалося завершити дію з «$name»',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Не вдалося скопіювати елементи',
      'move': 'Не вдалося перемістити елементи',
      'trash': 'Не вдалося перемістити елементи в Смітник',
      'delete': 'Не вдалося видалити елементи',
      'restore': 'Не вдалося відновити елементи',
      'extract': 'Не вдалося розпакувати елементи',
      'compress': 'Не вдалося стиснути елементи',
      'other': 'Не вдалося завершити дію з елементами',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не вдалося скопіювати $count елемента',
      many: 'Не вдалося скопіювати $count елементів',
      few: 'Не вдалося скопіювати $count елементи',
      one: 'Не вдалося скопіювати $count елемент',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не вдалося перемістити $count елемента',
      many: 'Не вдалося перемістити $count елементів',
      few: 'Не вдалося перемістити $count елементи',
      one: 'Не вдалося перемістити $count елемент',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не вдалося перемістити в Смітник $count елемента',
      many: 'Не вдалося перемістити в Смітник $count елементів',
      few: 'Не вдалося перемістити в Смітник $count елементи',
      one: 'Не вдалося перемістити в Смітник $count елемент',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не вдалося видалити $count елемента',
      many: 'Не вдалося видалити $count елементів',
      few: 'Не вдалося видалити $count елементи',
      one: 'Не вдалося видалити $count елемент',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не вдалося відновити $count елемента',
      many: 'Не вдалося відновити $count елементів',
      few: 'Не вдалося відновити $count елементи',
      one: 'Не вдалося відновити $count елемент',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не вдалося розпакувати $count елемента',
      many: 'Не вдалося розпакувати $count елементів',
      few: 'Не вдалося розпакувати $count елементи',
      one: 'Не вдалося розпакувати $count елемент',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не вдалося стиснути $count елемента',
      many: 'Не вдалося стиснути $count елементів',
      few: 'Не вдалося стиснути $count елементи',
      one: 'Не вдалося стиснути $count елемент',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не вдалося обробити $count елемента',
      many: 'Не вдалося обробити $count елементів',
      few: 'Не вдалося обробити $count елементи',
      one: 'Не вдалося обробити $count елемент',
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
    return 'Тут уже є папка з назвою «$name»';
  }

  @override
  String filesConflictItem(String name) {
    return 'Тут уже є елемент з назвою «$name»';
  }

  @override
  String get filesConflictForAll => 'Зробити так для всіх конфліктів';

  @override
  String get filesSkip => 'Пропустити';

  @override
  String get filesKeepBoth => 'Зберегти обидва';

  @override
  String get filesMerge => 'Обʼєднати';

  @override
  String get filesReplace => 'Замінити';

  @override
  String get filesMergeHint =>
      'Обʼєднання зводить разом елементи обох папок. Про файли з однаковими назвами буде запитано по одному.';

  @override
  String get filesReplaceHint =>
      'Під час заміни наявний елемент переміщується в Смітник, якщо це можливо.';

  @override
  String get filesIncoming => 'Вхідний';

  @override
  String get filesIncomingNewer => 'Вхідний · новіший';

  @override
  String get filesAlreadyHere => 'Наявний';

  @override
  String get filesAlreadyHereNewer => 'Наявний · новіший';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Копіювання «$name»',
      'copied': 'Скопійовано «$name»',
      'moving': 'Переміщення «$name»',
      'moved': 'Переміщено «$name»',
      'trashing': 'Переміщення «$name» у Смітник',
      'trashed': '«$name» переміщено в Смітник',
      'deleting': 'Видалення «$name»',
      'deleted': 'Видалено «$name»',
      'restoring': 'Відновлення «$name»',
      'restored': 'Відновлено «$name»',
      'extracting': 'Розпакування «$name»',
      'extracted': 'Розпаковано «$name»',
      'compressing': 'Стиснення «$name»',
      'compressed': 'Стиснено «$name»',
      'other': '«$name»',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Копіювання «$name» у $target',
      'copied': '«$name» скопійовано в $target',
      'moving': 'Переміщення «$name» у $target',
      'moved': '«$name» переміщено в $target',
      'other': '«$name» → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Копіювання $count елемента',
      many: 'Копіювання $count елементів',
      few: 'Копіювання $count елементів',
      one: 'Копіювання $count елемента',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скопійовано $count елемента',
      many: 'Скопійовано $count елементів',
      few: 'Скопійовано $count елементи',
      one: 'Скопійовано $count елемент',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переміщення $count елемента',
      many: 'Переміщення $count елементів',
      few: 'Переміщення $count елементів',
      one: 'Переміщення $count елемента',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переміщено $count елемента',
      many: 'Переміщено $count елементів',
      few: 'Переміщено $count елементи',
      one: 'Переміщено $count елемент',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переміщення $count елемента в Смітник',
      many: 'Переміщення $count елементів у Смітник',
      few: 'Переміщення $count елементів у Смітник',
      one: 'Переміщення $count елемента в Смітник',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переміщено в Смітник $count елемента',
      many: 'Переміщено в Смітник $count елементів',
      few: 'Переміщено в Смітник $count елементи',
      one: 'Переміщено в Смітник $count елемент',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалення $count елемента',
      many: 'Видалення $count елементів',
      few: 'Видалення $count елементів',
      one: 'Видалення $count елемента',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалено $count елемента',
      many: 'Видалено $count елементів',
      few: 'Видалено $count елементи',
      one: 'Видалено $count елемент',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відновлення $count елемента',
      many: 'Відновлення $count елементів',
      few: 'Відновлення $count елементів',
      one: 'Відновлення $count елемента',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відновлено $count елемента',
      many: 'Відновлено $count елементів',
      few: 'Відновлено $count елементи',
      one: 'Відновлено $count елемент',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розпакування $count елемента',
      many: 'Розпакування $count елементів',
      few: 'Розпакування $count елементів',
      one: 'Розпакування $count елемента',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розпаковано $count елемента',
      many: 'Розпаковано $count елементів',
      few: 'Розпаковано $count елементи',
      one: 'Розпаковано $count елемент',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Стиснення $count елемента',
      many: 'Стиснення $count елементів',
      few: 'Стиснення $count елементів',
      one: 'Стиснення $count елемента',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Стиснено $count елемента',
      many: 'Стиснено $count елементів',
      few: 'Стиснено $count елементи',
      one: 'Стиснено $count елемент',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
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
      other: 'Копіювання $count елемента в $target',
      many: 'Копіювання $count елементів у $target',
      few: 'Копіювання $count елементів у $target',
      one: 'Копіювання $count елемента в $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скопійовано $count елемента в $target',
      many: 'Скопійовано $count елементів у $target',
      few: 'Скопійовано $count елементи в $target',
      one: 'Скопійовано $count елемент у $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переміщення $count елемента в $target',
      many: 'Переміщення $count елементів у $target',
      few: 'Переміщення $count елементів у $target',
      one: 'Переміщення $count елемента в $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переміщено $count елемента в $target',
      many: 'Переміщено $count елементів у $target',
      few: 'Переміщено $count елементи в $target',
      one: 'Переміщено $count елемент у $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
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
      other: 'Вибрано $selected з $count елемента',
      many: 'Вибрано $selected з $count елементів',
      few: 'Вибрано $selected з $count елементів',
      one: 'Вибрано $selected з $count елемента',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count прихованого',
      many: '$count прихованих',
      few: '$count приховані',
      one: '$count прихований',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'відфільтровано';

  @override
  String get filesSearching => 'Пошук у вкладених папках…';

  @override
  String get filesSearchingStill => 'пошук у вкладених папках…';

  @override
  String get filesFoundMore => 'показано лише перші результати';

  @override
  String get filesReadOnly => 'Лише читання';

  @override
  String get filesSomeFailed => 'Деякі елементи не оброблено';

  @override
  String get filesOperationsDone => 'Готово';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count операції',
      many: '$count операцій',
      few: '$count операції',
      one: '$count операція',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Файлові операції: $status';
  }

  @override
  String get filesOperations => 'Файлові операції';

  @override
  String get filesOperationsHeading => 'Операції';

  @override
  String get filesClearFinished => 'Прибрати завершені';

  @override
  String filesProgressItems(int done, int total) {
    return '$done з $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done з $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Зупинено після $count елемента',
      many: 'Зупинено після $count елементів',
      few: 'Зупинено після $count елементів',
      one: 'Зупинено після $count елемента',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Завершено';

  @override
  String get filesStop => 'Зупинити';

  @override
  String get filesShowDetails => 'Докладніше';

  @override
  String get filesKindFolder => 'Папка';

  @override
  String get filesKindFile => 'Файл';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'Текст $ext',
      'code': 'Вихідний код $ext',
      'image': 'Зображення $ext',
      'audio': 'Аудіо $ext',
      'video': 'Відео $ext',
      'archive': 'Архів $ext',
      'document': 'Документ $ext',
      'other': 'Файл $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Дії з елементом';

  @override
  String get filesFolderActions => 'Дії з папкою';

  @override
  String filesNeedsPermission(String place) {
    return '$place: потрібен ваш дозвіл';
  }

  @override
  String filesNotConnected(String place) {
    return '$place не підключено';
  }

  @override
  String get filesAllowAccessHint =>
      'Дозвольте доступ, щоб Файли могли показувати й змінювати тут файли.';

  @override
  String get filesReconnectHint => 'Підключіть знову, щоб знову бачити файли.';

  @override
  String get filesFix => 'Виправити';

  @override
  String get filesTryAgain => 'Спробувати ще раз';

  @override
  String get filesNoPermissionFolder => 'У вас немає дозволу відкрити цю папку';

  @override
  String get filesFolderGone => 'Цієї папки більше не існує';

  @override
  String get filesFolderGoneHint =>
      'Можливо, її переміщено, перейменовано чи видалено.';

  @override
  String get filesCantBrowse => 'Це розташування не можна переглянути';

  @override
  String get filesCantOpenFolder => 'Не вдалося відкрити цю папку';

  @override
  String get filesCantOpenFolderHint =>
      'Перевірте, чи вона ще доступна, і спробуйте ще раз.';

  @override
  String get filesGoBack => 'Повернутися';

  @override
  String filesGoTo(String place) {
    return 'Перейти до $place';
  }

  @override
  String get filesTrashEmpty => 'Смітник порожній';

  @override
  String get filesTrashEmptyHint =>
      'Елементи, які ви переміщуєте в Смітник, залишаються тут, доки ви його не очистите.';

  @override
  String filesNoMatches(String filter) {
    return 'Нічого не відповідає «$filter»';
  }

  @override
  String get filesFolderEmpty => 'Ця папка порожня';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count прихованого елемента не показано.',
      many: '$count прихованих елементів не показано.',
      few: '$count приховані елементи не показано.',
      one: '$count прихований елемент не показано.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, за зростанням';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, за спаданням';
  }

  @override
  String get filesColumnFrom => 'Звідки';

  @override
  String get filesColumnDeleted => 'Видалено';

  @override
  String get filesItemCut => 'вирізано';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, видалено з $place';
  }

  @override
  String get filesTrash => 'Смітник';

  @override
  String filesFilterNamed(String folder) {
    return 'Пошук: $folder';
  }

  @override
  String get filesCloseFilter => 'Закрити пошук';

  @override
  String get filesHideSidebar => 'Сховати бічну панель';

  @override
  String get filesShowSidebar => 'Показати бічну панель';

  @override
  String get filesLocation => 'Розташування';

  @override
  String get filesEditLocation => 'Змінити розташування';

  @override
  String filesFoldersIn(String folder) {
    return 'Папки в $folder';
  }

  @override
  String get filesCantList => 'Не вдалося показати вміст цієї папки';

  @override
  String get filesNoFoldersInside => 'Немає вкладених папок';

  @override
  String get filesNoMatchingFolders => 'Немає відповідних папок';

  @override
  String get filesFilterFolders => 'Фільтрувати папки';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Закрити інші';

  @override
  String get filesCloseTabsRight => 'Закрити вкладки праворуч';

  @override
  String get filesCloseAllTabs => 'Закрити всі';

  @override
  String get filesCloseThisTab => 'Закрити цю вкладку';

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
    return '$title, вкладка $number з $total';
  }

  @override
  String get filesPlaces => 'Місця';

  @override
  String filesPreviewOf(String name) {
    return 'Попередній перегляд: $name';
  }

  @override
  String get filesClosePreview => 'Закрити попередній перегляд';

  @override
  String filesModifiedAt(String date) {
    return 'Змінено $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Показано перші $size.';
  }

  @override
  String get filesEditCopy => 'Редагувати копію';

  @override
  String get filesCantPreview => 'Цей файл не вдається переглянути';

  @override
  String get filesCantShowImage => 'Це зображення не вдається показати';

  @override
  String get filesPlaceHome => 'Домашня папка';

  @override
  String get filesPlaceDesktop => 'Робочий стіл';

  @override
  String get filesPlaceDocuments => 'Документи';

  @override
  String get filesPlaceDownloads => 'Завантаження';

  @override
  String get filesPlacePictures => 'Зображення';

  @override
  String get filesPlaceMusic => 'Музика';

  @override
  String get filesPlaceVideos => 'Відео';

  @override
  String get filesPlace => 'Місце';

  @override
  String get filesMoveUp => 'Перемістити вгору';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, згорнуто';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, розгорнуто';
  }

  @override
  String get filesClosePlaces => 'Закрити місця';

  @override
  String get filesPinned => 'Закріплені';

  @override
  String filesNeedsPermissionLong(String place) {
    return 'Щоб Файли могли показати $place, потрібен ваш дозвіл.';
  }

  @override
  String get filesAllFiles => 'Усі файли';

  @override
  String get filesCantOpenRetry =>
      'Не вдалося відкрити цю папку. Спробувати ще раз';

  @override
  String get filesCantOpenShort => 'Не вдалося відкрити';

  @override
  String get filesDriveLocal => 'Локальний диск';

  @override
  String get filesDriveUsb => 'USB-накопичувач';

  @override
  String get filesDriveNetwork => 'Мережевий диск';

  @override
  String get filesDriveDisc => 'Дисковод';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
