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
  String get snapLeftThird => 'Левая треть';

  @override
  String get snapMiddleThird => 'Средняя треть';

  @override
  String get snapRightThird => 'Правая треть';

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
  String get windowKeepOnTop => 'Поверх других окон';

  @override
  String get windowMoveTo => 'Переместить на';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageSystem => 'Системный';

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
  String get clipboardHistory => 'Журнал буфера обмена';

  @override
  String get clipboardEmpty => 'Пока ничего не скопировано';

  @override
  String get clipboardRemove => 'Удалить один текст';

  @override
  String get clipboardClear => 'Очистить журнал';

  @override
  String get shortcutsScreenshot => 'Сделать снимок экрана';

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
  String get cancel => 'Отмена';

  @override
  String get editorQuickNote => 'Быстрая заметка';

  @override
  String get editorUndo => 'Отменить';

  @override
  String get editorRedo => 'Повторить';

  @override
  String get editorFind => 'Найти';

  @override
  String get editorFindNext => 'Следующее совпадение';

  @override
  String get editorFindPrevious => 'Предыдущее совпадение';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString из $totalString';
  }

  @override
  String get editorFindNone => 'Нет совпадений';

  @override
  String get editorFindClose => 'Закрыть поиск';

  @override
  String get editorFindReplace => 'Найти и заменить';

  @override
  String get editorReplaceWith => 'Заменить на';

  @override
  String get editorReplace => 'Заменить';

  @override
  String get editorReplaceAll => 'Заменить все';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Заменено: $countString',
    );
    return '$_temp0';
  }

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
}
