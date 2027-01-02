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
  String get snapLeftThird => 'Ліва третина';

  @override
  String get snapMiddleThird => 'Середня третина';

  @override
  String get snapRightThird => 'Права третина';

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
  String get windowKeepOnTop => 'Поверх інших вікон';

  @override
  String get windowMoveTo => 'Перемістити на';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsLanguageSystem => 'Системна';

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
  String get clipboardHistory => 'Історія буфера обміну';

  @override
  String get clipboardEmpty => 'Ще нічого не скопійовано';

  @override
  String get clipboardRemove => 'Вилучити один текст';

  @override
  String get clipboardClear => 'Очистити історію';

  @override
  String get shortcutsScreenshot => 'Зробити знімок екрана';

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
  String get cancel => 'Скасувати';

  @override
  String get editorQuickNote => 'Швидка нотатка';

  @override
  String get editorUndo => 'Відмінити';

  @override
  String get editorRedo => 'Повторити';

  @override
  String get editorFind => 'Знайти';

  @override
  String get editorFindNext => 'Наступний збіг';

  @override
  String get editorFindPrevious => 'Попередній збіг';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString з $totalString';
  }

  @override
  String get editorFindNone => 'Немає збігів';

  @override
  String get editorFindClose => 'Закрити пошук';

  @override
  String get editorFindReplace => 'Знайти й замінити';

  @override
  String get editorReplaceWith => 'Замінити на';

  @override
  String get editorReplace => 'Замінити';

  @override
  String get editorReplaceAll => 'Замінити все';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Замінено: $countString',
    );
    return '$_temp0';
  }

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
}
