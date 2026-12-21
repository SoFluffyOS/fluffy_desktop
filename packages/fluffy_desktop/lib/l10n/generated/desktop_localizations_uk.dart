// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class DesktopLocalizationsUk extends DesktopLocalizations {
  DesktopLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appOpen => 'Відкрити';

  @override
  String get appOpenNewWindow => 'Відкрити нове вікно';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Вікно $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Розгорнути';

  @override
  String get windowClose => 'Закрити';

  @override
  String get windowMenu => 'Меню вікна';

  @override
  String get windowSnapLeft => 'Прикріпити ліворуч';

  @override
  String get windowSnapRight => 'Прикріпити праворуч';

  @override
  String windowOpening(String app) {
    return 'Відкриття $app';
  }

  @override
  String get windowAccessDenied => 'Доступ заборонено';

  @override
  String get windowDisconnected => 'Зʼєднання розірвано';

  @override
  String get windowLaunchFailed => 'Не вдалося запустити застосунок';

  @override
  String get retry => 'Повторити';

  @override
  String get snapLeftHalf => 'Ліва половина';

  @override
  String get snapRightHalf => 'Права половина';

  @override
  String get snapTopLeft => 'Угорі ліворуч';

  @override
  String get snapTopRight => 'Угорі праворуч';

  @override
  String get snapBottomLeft => 'Унизу ліворуч';

  @override
  String get snapBottomRight => 'Унизу праворуч';

  @override
  String get dockShow => 'Показати Dock';

  @override
  String get dockPin => 'Закріпити в Dock';

  @override
  String get dockUnpin => 'Відкріпити від Dock';

  @override
  String get launcherShow => 'Показати меню застосунків';

  @override
  String get launcherClose => 'Закрити меню застосунків';

  @override
  String get desktop => 'Робочий стіл';

  @override
  String get desktopMenu => 'Меню робочого столу';

  @override
  String get desktopSettings => 'Налаштування';

  @override
  String get desktopLightTheme => 'Увімкнути світлу тему';

  @override
  String get desktopDarkTheme => 'Увімкнути темну тему';

  @override
  String get desktopSideBySide => 'Розташувати поруч';

  @override
  String get desktopMinimizeAll => 'Згорнути все';

  @override
  String desktopNumber(int number) {
    return 'Робочий стіл $number';
  }

  @override
  String get desktopIconAdd => 'Додати на робочий стіл';

  @override
  String get desktopIconRemove => 'Прибрати з робочого столу';

  @override
  String get desktopIconsSmall => 'Дрібні значки';

  @override
  String get desktopIconsMedium => 'Звичайні значки';

  @override
  String get desktopIconsLarge => 'Великі значки';

  @override
  String get desktopRefresh => 'Оновити';

  @override
  String get desktopView => 'Вигляд';

  @override
  String get desktopArrange => 'Упорядкувати';

  @override
  String get desktops => 'Робочі столи';

  @override
  String desktopPosition(int number, int total) {
    return 'Робочий стіл $number з $total';
  }

  @override
  String get desktopNew => 'Новий робочий стіл';

  @override
  String desktopClose(int number) {
    return 'Закрити робочий стіл $number';
  }

  @override
  String get windowMoveToNewDesktop => 'Перемістити на новий робочий стіл';

  @override
  String get windowSnap => 'Прикріпити';

  @override
  String get windowMoveTo => 'Перемістити на';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsLanguageSystem => 'Системна';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String pixels(int value) {
    return '$value пікс.';
  }

  @override
  String get shortcutsProfileStandard => 'Стандартний';

  @override
  String get shortcutsProfileNavigation => 'Навігаційний';

  @override
  String get shortcutsShowLauncher => 'Показати меню застосунків';

  @override
  String get shortcutsShowNotifications => 'Показати сповіщення';

  @override
  String get shortcutsNextWindow => 'Наступне вікно';

  @override
  String get shortcutsPreviousWindow => 'Попереднє вікно';

  @override
  String get shortcutsCloseWindow => 'Закрити вікно';

  @override
  String get shortcutsMinimizeWindow => 'Згорнути вікно';

  @override
  String get shortcutsToggleMaximize => 'Розгорнути або відновити';

  @override
  String get shortcutsRestoreWindow => 'Відновити вікно';

  @override
  String get shortcutsSnapLeft => 'Прикріпити ліворуч';

  @override
  String get shortcutsSnapRight => 'Прикріпити праворуч';

  @override
  String get shortcutsSnapTopLeft => 'Прикріпити вгорі ліворуч';

  @override
  String get shortcutsSnapTopRight => 'Прикріпити вгорі праворуч';

  @override
  String get shortcutsSnapBottomLeft => 'Прикріпити внизу ліворуч';

  @override
  String get shortcutsSnapBottomRight => 'Прикріпити внизу праворуч';

  @override
  String get shortcutsOpenSettings => 'Відкрити налаштування';

  @override
  String get shortcutsPreviousDesktop => 'Попередній робочий стіл';

  @override
  String get shortcutsNextDesktop => 'Наступний робочий стіл';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Перемістити вікно на попередній робочий стіл';

  @override
  String get shortcutsMoveToNextDesktop =>
      'Перемістити вікно на наступний робочий стіл';

  @override
  String get shortcutsUnassigned => 'Не призначено';

  @override
  String get shortcutsReserved => 'Це сполучення зарезервоване. Виберіть інше.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Уже використовується: $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Зменшуватися до краю';

  @override
  String get prefsDockHide => 'Ховатися, доки вказівник не досягне краю';

  @override
  String get prefsDockOverlap => 'Дозволити вікнам перекривати його';

  @override
  String get prefsDockDocked => 'Залишатися прикріпленим до краю';

  @override
  String get prefsEdgeBottom => 'Унизу';

  @override
  String get prefsEdgeLeft => 'Ліворуч';

  @override
  String get prefsEdgeRight => 'Праворуч';

  @override
  String get prefsDockedFit => 'За розміром значків';

  @override
  String get prefsDockedFull => 'На всю довжину краю';

  @override
  String get prefsWallpaperFill => 'Заповнити';

  @override
  String get prefsWallpaperFit => 'Умістити';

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
  String get filesFilterFolder => 'Фільтрувати цю папку';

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
      other: 'Не вдалося обробити $count елемента',
      many: 'Не вдалося обробити $count елементів',
      few: 'Не вдалося обробити $count елементи',
      one: 'Не вдалося обробити $count елемент',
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
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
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
    return 'Фільтр: $folder';
  }

  @override
  String get filesCloseFilter => 'Закрити фільтр';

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
  String get editorQuickNote => 'Швидка нотатка';

  @override
  String get editorUndo => 'Відмінити';

  @override
  String get editorRedo => 'Повторити';

  @override
  String get editorTextSize => 'Розмір тексту';

  @override
  String get editorSizeSmall => 'Малий';

  @override
  String get editorSizeDefault => 'Типовий';

  @override
  String get editorSizeLarge => 'Великий';

  @override
  String get editorSizeExtraLarge => 'Дуже великий';

  @override
  String get editorNewNote => 'Нова нотатка';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count слова',
      many: '$count слів',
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
      other: '$count символу',
      many: '$count символів',
      few: '$count символи',
      one: '$count символ',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'У памʼяті';

  @override
  String get editorInMemoryHint =>
      'Якщо закрити це вікно, чернетку буде стерто.';

  @override
  String get editorHint => 'Почніть писати…';

  @override
  String get settingsAppearance => 'Вигляд';

  @override
  String get settingsDockWindows => 'Dock і вікна';

  @override
  String get settingsShortcuts => 'Сполучення клавіш';

  @override
  String get settingsLanguageKeywords => 'переклад перекласти';

  @override
  String get settingsModifiedKeyword => 'змінено';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get settingsThemeKeywords =>
      'темна світла режим колір вигляд автоматично система';

  @override
  String get prefsThemeAutomatic => 'Автоматично';

  @override
  String get prefsThemeLight => 'Світла';

  @override
  String get prefsThemeDark => 'Темна';

  @override
  String get settingsAccentColor => 'Колір акценту';

  @override
  String get settingsAccentColorKeywords => 'виділення підсвічування';

  @override
  String get settingsWallpaper => 'Шпалери';

  @override
  String get settingsWallpaperKeywords =>
      'фон зображення фото картинка власне заповнити умістити';

  @override
  String get settingsTransparency => 'Прозорість';

  @override
  String get settingsTransparencyKeywords => 'розмиття матове скло';

  @override
  String get settingsGlassWindows => 'Скляні вікна';

  @override
  String get settingsGlassWindowsKeywords =>
      'рідке скло прозорий заголовок розмиття';

  @override
  String get settingsIslands => 'Острівці';

  @override
  String get settingsIslandsKeywords =>
      'заокруглені панелі картки проміжки макет';

  @override
  String get settingsCornerRadius => 'Радіус кутів';

  @override
  String get settingsCornerRadiusKeywords => 'заокруглені кути вікна';

  @override
  String get settingsSpacing => 'Проміжки';

  @override
  String get settingsSpacingKeywords => 'відстань між острівцями відступ';

  @override
  String get settingsReduceMotion => 'Зменшити рух';

  @override
  String get settingsReduceMotionKeywords =>
      'вимкнути анімацію спеціальні можливості';

  @override
  String get shortcutsSectionDesktop => 'Робочий стіл';

  @override
  String get shortcutsSectionWindows => 'Вікна';

  @override
  String get shortcutsSectionSnap => 'Прикріплення';

  @override
  String get shortcutsSectionDesktops => 'Віртуальні робочі столи';

  @override
  String get shortcutsShowOverview => 'Показати подання завдань';

  @override
  String get overview => 'Подання завдань';

  @override
  String get overviewClose => 'Закрити подання завдань';

  @override
  String get overviewEmpty => 'На цьому робочому столі немає вікон';

  @override
  String get settingsTouchMode => 'Сенсорний режим';

  @override
  String get settingsTouchModeKeywords =>
      'сенсорний екран палець планшет більші кнопки рядок заголовка';

  @override
  String get settingsShowClock => 'Показувати годинник';

  @override
  String get settingsShowClockKeywords => 'дата час';

  @override
  String get settingsDesktopBadge =>
      'Показувати назву робочого столу під час перемикання';

  @override
  String get settingsDesktopBadgeKeywords =>
      'віртуальні робочі столи індикатор';

  @override
  String get settingsDesktopIcons => 'Показувати значки на робочому столі';

  @override
  String get settingsDesktopIconsKeywords => 'застосунки ярлики';

  @override
  String get desktopWidgets => 'Віджети';

  @override
  String get widgetMediaControls => 'Керування медіа';

  @override
  String get widgetClock => 'Годинник';

  @override
  String get widgetCalendar => 'Календар';

  @override
  String get widgetBattery => 'Акумулятор';

  @override
  String get widgetNothingPlaying => 'Нічого не відтворюється';

  @override
  String get widgetRemove => 'Вилучити віджет';

  @override
  String get settingsMediaWidget => 'Показувати керування медіа';

  @override
  String get settingsMediaWidgetKeywords => 'музика пісня плеєр відтворення';

  @override
  String get settingsDesktopIconSize => 'Розмір значків робочого столу';

  @override
  String get settingsDesktopIconSizeKeywords => 'більше менше';

  @override
  String get settingsDockBehavior => 'Коли вікна закривають Dock';

  @override
  String get settingsDockBehaviorKeywords =>
      'автоматично ховати панель завдань';

  @override
  String get settingsDockActiveOnly => 'Лише для активного вікна';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock перекриття фокус';

  @override
  String get settingsDockEdge => 'Край для Dock';

  @override
  String get settingsDockEdgeKeywords => 'розташування положення';

  @override
  String get settingsDockSize => 'Розмір Dock';

  @override
  String get settingsDockSizeKeywords => 'значки більші менші';

  @override
  String get settingsIndicator => 'Позначка відкритого застосунку';

  @override
  String get settingsIndicatorKeywords =>
      'індикатор крапка смужка запущений активний застосунок ширина довжина';

  @override
  String get settingsIndicatorDot => 'Крапка';

  @override
  String get settingsDockedSize => 'Розмір значків біля краю';

  @override
  String get settingsDockedSizeKeywords => 'смужка малий';

  @override
  String get settingsDockedStyle => 'Стиль біля краю';

  @override
  String get settingsDockedStyleKeywords => 'смужка довжина';

  @override
  String get settingsMagnify => 'Збільшувати під вказівником';

  @override
  String get settingsMagnifyKeywords => 'dock масштаб збільшення значки';

  @override
  String get settingsSingleClick => 'Відкривати файли одним клацанням';

  @override
  String get settingsSingleClickKeywords =>
      'одне клацання подвійне клацання провідник папки дотик';

  @override
  String get settingsExpandOnGo =>
      'Розгортати папки на бічній панелі під час переходу';

  @override
  String get settingsExpandOnGoKeywords =>
      'розгорнути дерево бічна панель папки клацання навігація';

  @override
  String get settingsEdgeSnap => 'Прикріплення біля країв екрана';

  @override
  String get settingsEdgeSnapKeywords => 'плитки перетягування кути';

  @override
  String get settingsLayout => 'Макет';

  @override
  String get settingsLayoutKeywords => 'зберегти відновити розташування вікон';

  @override
  String get settingsRestoreOnStart =>
      'Відкривати збережений макет під час запуску';

  @override
  String get settingsRestoreOnStartKeywords => 'відновлення запуск продовжити';

  @override
  String get settingsPinnedApps => 'Закріплені застосунки';

  @override
  String get settingsPinnedAppsKeywords =>
      'закріпити відкріпити панель завдань';

  @override
  String get settingsChooseSection => 'Виберіть розділ';

  @override
  String get settingsSearch => 'Пошук у налаштуваннях';

  @override
  String get settingsNoMatches => 'Немає відповідних налаштувань';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результату',
      many: '$count результатів',
      few: '$count результати',
      one: '$count результат',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => 'Змінено · Виберіть, щоб скинути';

  @override
  String settingsResetToDefault(String setting) {
    return 'Скинути «$setting» до типового значення';
  }

  @override
  String get settingsReset => 'Скинути';

  @override
  String settingsResetPage(String page) {
    return 'Скинути «$page»';
  }

  @override
  String settingsResetPageTitle(String page) {
    return 'Скинути «$page»?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Буде відновлено типове значення для «$setting».';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Буде відновлено типові значення $count параметра, змінених на цій сторінці.',
      many:
          'Буде відновлено типові значення $count параметрів, змінених на цій сторінці.',
      few:
          'Буде відновлено типові значення $count параметрів, змінених на цій сторінці.',
      one:
          'Буде відновлено типові значення $count параметра, змінених на цій сторінці.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Макет збережено';

  @override
  String get settingsLayoutNotSaved => 'Не вдалося зберегти макет';

  @override
  String get settingsLayoutRestored => 'Макет відновлено';

  @override
  String get settingsLayoutNotRestored => 'Не вдалося відновити макет';

  @override
  String get settingsLayoutUnreadable =>
      'Не вдалося прочитати макет. Виберіть «Відновити макет», щоб спробувати ще раз.';

  @override
  String get settingsWindowLayout => 'Макет вікон';

  @override
  String get settingsLayoutHint =>
      'Зберігає відкриті застосунки й розташування вікон. Чернетки залишаються в памʼяті.';

  @override
  String get settingsSaveLayout => 'Зберегти макет';

  @override
  String get settingsRestoreLayout => 'Відновити макет';

  @override
  String get settingsPictureUnusable => 'Це зображення не можна використати.';

  @override
  String get settingsChooseAnother => 'Вибрати інше';

  @override
  String get settingsRemovePicture => 'Видалити зображення';

  @override
  String get settingsPictureHint =>
      'Щоб використати зображення, відкрийте його у Файлах і виберіть «Зробити шпалерами».';

  @override
  String get settingsChoosePicture => 'Вибрати зображення';

  @override
  String get settingsPicture => 'Зображення';

  @override
  String get settingsPictureMore => 'Зображення…';

  @override
  String get shortcutsConflicts => 'Конфлікти';

  @override
  String get shortcutsConflictsKeywords =>
      'сполучення клавіші клавіатура розкладка конфлікт конфлікти';

  @override
  String get shortcutsKeyboard => 'Клавіатура';

  @override
  String get shortcutsKeyboardKeywords =>
      'розкладка профіль стандартний навігаційний набір';

  @override
  String get shortcutsCommandKeywords => 'клавіатура клавіші';

  @override
  String get shortcutsCustomKeyword => 'власні';

  @override
  String get shortcutsReset => 'Скинути сполучення клавіш';

  @override
  String get shortcutsResetKeywords => 'клавіатура клавіші типові';

  @override
  String get shortcutsProfile => 'Профіль клавіш';

  @override
  String get shortcutsStandardHint =>
      'Використовуються літери й цифри. Виберіть будь-яку команду, щоб змінити її.';

  @override
  String get shortcutsNavigationHint =>
      'Клавіші зі стрілками прикріплюють вікна, Page Up і Page Down перемикають.';

  @override
  String get shortcutsPromptDesktop =>
      'Натисніть сполучення з Ctrl або Alt чи функціональну клавішу або виберіть варіант нижче.';

  @override
  String get shortcutsPromptApp =>
      'Натисніть сполучення клавіш або виберіть варіант нижче.';

  @override
  String get shortcutsPromptMany =>
      'Натисніть сполучення клавіш. «Застосувати» робить його єдиним, «Додати» зберігає інші.';

  @override
  String get shortcutsEditCustom => 'Змінити власне сполучення клавіш';

  @override
  String get shortcutsEdit => 'Змінити сполучення клавіш';

  @override
  String get shortcutsResetTitle => 'Скинути сполучення клавіш?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Буде видалено ваші зміни в профілі «$profile» і в сполученнях клавіш застосунків. Інші профілі збережуть свої сполучення.';
  }

  @override
  String get shortcutsAdd => 'Додати';

  @override
  String get shortcutsApply => 'Застосувати';

  @override
  String get shortcutsMoveHere => 'Перемістити сюди';

  @override
  String get shortcutsChoose => 'Вибрати сполучення клавіш';

  @override
  String get shortcutsUnassign => 'Зняти призначення';

  @override
  String get shortcutsUseDefault => 'Використати типове';

  @override
  String shortcutsRemove(String keys) {
    return 'Видалити $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сполучення клавіш запускають кілька команд',
      many: '$count сполучень клавіш запускають кілька команд',
      few: '$count сполучення клавіш запускають кілька команд',
      one: '$count сполучення клавіш запускає кілька команд',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Змінити';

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
