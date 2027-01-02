import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations_de.dart';
import 'desktop_localizations_en.dart';
import 'desktop_localizations_es.dart';
import 'desktop_localizations_fr.dart';
import 'desktop_localizations_id.dart';
import 'desktop_localizations_it.dart';
import 'desktop_localizations_ja.dart';
import 'desktop_localizations_ko.dart';
import 'desktop_localizations_nl.dart';
import 'desktop_localizations_pl.dart';
import 'desktop_localizations_pt.dart';
import 'desktop_localizations_ru.dart';
import 'desktop_localizations_th.dart';
import 'desktop_localizations_tr.dart';
import 'desktop_localizations_uk.dart';
import 'desktop_localizations_vi.dart';
import 'desktop_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of DesktopLocalizations
/// returned by `DesktopLocalizations.of(context)`.
///
/// Applications need to include `DesktopLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/desktop_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: DesktopLocalizations.localizationsDelegates,
///   supportedLocales: DesktopLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the DesktopLocalizations.supportedLocales
/// property.
abstract class DesktopLocalizations {
  DesktopLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static DesktopLocalizations of(BuildContext context) {
    return Localizations.of<DesktopLocalizations>(
      context,
      DesktopLocalizations,
    )!;
  }

  static const LocalizationsDelegate<DesktopLocalizations> delegate =
      _DesktopLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// Menu item: open the app (verb)
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get appOpen;

  /// No description provided for @appOpenNewWindow.
  ///
  /// In en, this message translates to:
  /// **'Open new window'**
  String get appOpenNewWindow;

  /// The window switcher names one of an app's several windows
  ///
  /// In en, this message translates to:
  /// **'{app} · Window {number}'**
  String windowNumberedLong(String app, int number);

  /// The window switcher: an app and the title of what its window shows
  ///
  /// In en, this message translates to:
  /// **'{app} — {title}'**
  String windowTitled(String app, String title);

  /// No description provided for @windowMaximize.
  ///
  /// In en, this message translates to:
  /// **'Maximize'**
  String get windowMaximize;

  /// Close a window (verb)
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get windowClose;

  /// No description provided for @windowMenu.
  ///
  /// In en, this message translates to:
  /// **'Window menu'**
  String get windowMenu;

  /// No description provided for @windowSnapLeft.
  ///
  /// In en, this message translates to:
  /// **'Snap left'**
  String get windowSnapLeft;

  /// No description provided for @windowSnapRight.
  ///
  /// In en, this message translates to:
  /// **'Snap right'**
  String get windowSnapRight;

  /// Screen reader text while an app starts in its window
  ///
  /// In en, this message translates to:
  /// **'Opening {app}'**
  String windowOpening(String app);

  /// No description provided for @windowAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Access denied'**
  String get windowAccessDenied;

  /// No description provided for @windowDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get windowDisconnected;

  /// No description provided for @windowLaunchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not launch app'**
  String get windowLaunchFailed;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Where a dragged window will snap
  ///
  /// In en, this message translates to:
  /// **'Left half'**
  String get snapLeftHalf;

  /// Where a dragged window will snap
  ///
  /// In en, this message translates to:
  /// **'Right half'**
  String get snapRightHalf;

  /// Where a dragged window will snap
  ///
  /// In en, this message translates to:
  /// **'Top left'**
  String get snapTopLeft;

  /// Where a dragged window will snap
  ///
  /// In en, this message translates to:
  /// **'Top right'**
  String get snapTopRight;

  /// Where a dragged window will snap
  ///
  /// In en, this message translates to:
  /// **'Bottom left'**
  String get snapBottomLeft;

  /// Where a dragged window will snap
  ///
  /// In en, this message translates to:
  /// **'Bottom right'**
  String get snapBottomRight;

  /// Where a window snaps: a column as wide as a third of the screen. Also a desktop command
  ///
  /// In en, this message translates to:
  /// **'Left third'**
  String get snapLeftThird;

  /// Where a window snaps: a column as wide as a third of the screen. Also a desktop command
  ///
  /// In en, this message translates to:
  /// **'Middle third'**
  String get snapMiddleThird;

  /// Where a window snaps: a column as wide as a third of the screen. Also a desktop command
  ///
  /// In en, this message translates to:
  /// **'Right third'**
  String get snapRightThird;

  /// No description provided for @dockShow.
  ///
  /// In en, this message translates to:
  /// **'Show dock'**
  String get dockShow;

  /// No description provided for @dockPin.
  ///
  /// In en, this message translates to:
  /// **'Pin to dock'**
  String get dockPin;

  /// No description provided for @dockUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin from dock'**
  String get dockUnpin;

  /// No description provided for @launcherShow.
  ///
  /// In en, this message translates to:
  /// **'Show launcher'**
  String get launcherShow;

  /// No description provided for @launcherClose.
  ///
  /// In en, this message translates to:
  /// **'Close launcher'**
  String get launcherClose;

  /// Title of the menu on the wallpaper
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get desktop;

  /// No description provided for @desktopMenu.
  ///
  /// In en, this message translates to:
  /// **'Desktop menu'**
  String get desktopMenu;

  /// No description provided for @desktopSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get desktopSettings;

  /// No description provided for @desktopLightTheme.
  ///
  /// In en, this message translates to:
  /// **'Use light theme'**
  String get desktopLightTheme;

  /// No description provided for @desktopDarkTheme.
  ///
  /// In en, this message translates to:
  /// **'Use dark theme'**
  String get desktopDarkTheme;

  /// No description provided for @desktopSideBySide.
  ///
  /// In en, this message translates to:
  /// **'Arrange side by side'**
  String get desktopSideBySide;

  /// No description provided for @desktopMinimizeAll.
  ///
  /// In en, this message translates to:
  /// **'Minimize all'**
  String get desktopMinimizeAll;

  /// The name of a virtual desktop
  ///
  /// In en, this message translates to:
  /// **'Desktop {number}'**
  String desktopNumber(int number);

  /// Menu choice: put the app's icon on the wallpaper
  ///
  /// In en, this message translates to:
  /// **'Add to desktop'**
  String get desktopIconAdd;

  /// No description provided for @desktopIconRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from desktop'**
  String get desktopIconRemove;

  /// No description provided for @desktopIconsSmall.
  ///
  /// In en, this message translates to:
  /// **'Small icons'**
  String get desktopIconsSmall;

  /// No description provided for @desktopIconsMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium icons'**
  String get desktopIconsMedium;

  /// No description provided for @desktopIconsLarge.
  ///
  /// In en, this message translates to:
  /// **'Large icons'**
  String get desktopIconsLarge;

  /// Wallpaper menu choice, as in Windows: redraws the desktop
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get desktopRefresh;

  /// Wallpaper submenu, as Windows' View: the icons' size and whether they show
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get desktopView;

  /// Wallpaper submenu: arranging the windows (side by side, minimize all)
  ///
  /// In en, this message translates to:
  /// **'Arrange'**
  String get desktopArrange;

  /// No description provided for @desktops.
  ///
  /// In en, this message translates to:
  /// **'Desktops'**
  String get desktops;

  /// Which virtual desktop shows, for the dock's desktop button and screen readers
  ///
  /// In en, this message translates to:
  /// **'Desktop {number} of {total}'**
  String desktopPosition(int number, int total);

  /// Adds a virtual desktop and goes to it
  ///
  /// In en, this message translates to:
  /// **'New desktop'**
  String get desktopNew;

  /// Removes a virtual desktop; its windows move to another one
  ///
  /// In en, this message translates to:
  /// **'Close desktop {number}'**
  String desktopClose(int number);

  /// No description provided for @windowMoveToNewDesktop.
  ///
  /// In en, this message translates to:
  /// **'Move to a new desktop'**
  String get windowMoveToNewDesktop;

  /// Window submenu: snapping the window to a half or a quarter of the screen
  ///
  /// In en, this message translates to:
  /// **'Snap'**
  String get windowSnap;

  /// In a window's menu, with a check mark while on: the window stays in front of the others
  ///
  /// In en, this message translates to:
  /// **'Keep on top'**
  String get windowKeepOnTop;

  /// Window submenu: moving the window to another virtual desktop
  ///
  /// In en, this message translates to:
  /// **'Move to'**
  String get windowMoveTo;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// Language choice: use the system's language
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsLanguageSystem;

  /// A size in screen points
  ///
  /// In en, this message translates to:
  /// **'{value} px'**
  String pixels(int value);

  /// A set of keyboard shortcuts that needs no arrow keys
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get shortcutsProfileStandard;

  /// A set of keyboard shortcuts that uses the arrow keys and Page Up/Down
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get shortcutsProfileNavigation;

  /// A desktop command
  ///
  /// In en, this message translates to:
  /// **'Show launcher'**
  String get shortcutsShowLauncher;

  /// A desktop command
  ///
  /// In en, this message translates to:
  /// **'Show notifications'**
  String get shortcutsShowNotifications;

  /// A desktop command, and the list it opens: the texts copied last
  ///
  /// In en, this message translates to:
  /// **'Clipboard history'**
  String get clipboardHistory;

  /// In that list, when it is empty
  ///
  /// In en, this message translates to:
  /// **'Nothing copied yet'**
  String get clipboardEmpty;

  /// In that list: opens the same texts again, to forget the one chosen (verb)
  ///
  /// In en, this message translates to:
  /// **'Remove a text'**
  String get clipboardRemove;

  /// In that list: forget all of it (verb)
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get clipboardClear;

  /// A command: takes a picture of the whole desktop
  ///
  /// In en, this message translates to:
  /// **'Take a screenshot'**
  String get shortcutsScreenshot;

  /// A desktop command: switch to the next window
  ///
  /// In en, this message translates to:
  /// **'Next window'**
  String get shortcutsNextWindow;

  /// A desktop command: switch to the previous window
  ///
  /// In en, this message translates to:
  /// **'Previous window'**
  String get shortcutsPreviousWindow;

  /// A desktop command
  ///
  /// In en, this message translates to:
  /// **'Close window'**
  String get shortcutsCloseWindow;

  /// A desktop command
  ///
  /// In en, this message translates to:
  /// **'Minimize window'**
  String get shortcutsMinimizeWindow;

  /// A desktop command: maximize the window, or bring it back to its size
  ///
  /// In en, this message translates to:
  /// **'Toggle maximize'**
  String get shortcutsToggleMaximize;

  /// A desktop command: bring a window back to its size
  ///
  /// In en, this message translates to:
  /// **'Restore window'**
  String get shortcutsRestoreWindow;

  /// A desktop command: the window takes the left half
  ///
  /// In en, this message translates to:
  /// **'Snap left'**
  String get shortcutsSnapLeft;

  /// A desktop command: the window takes the right half
  ///
  /// In en, this message translates to:
  /// **'Snap right'**
  String get shortcutsSnapRight;

  /// A desktop command: the window takes the top left quarter
  ///
  /// In en, this message translates to:
  /// **'Snap top left'**
  String get shortcutsSnapTopLeft;

  /// A desktop command
  ///
  /// In en, this message translates to:
  /// **'Snap top right'**
  String get shortcutsSnapTopRight;

  /// A desktop command
  ///
  /// In en, this message translates to:
  /// **'Snap bottom left'**
  String get shortcutsSnapBottomLeft;

  /// A desktop command
  ///
  /// In en, this message translates to:
  /// **'Snap bottom right'**
  String get shortcutsSnapBottomRight;

  /// A desktop command
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get shortcutsOpenSettings;

  /// A desktop command: show the virtual desktop before this one
  ///
  /// In en, this message translates to:
  /// **'Previous desktop'**
  String get shortcutsPreviousDesktop;

  /// A desktop command: show the virtual desktop after this one
  ///
  /// In en, this message translates to:
  /// **'Next desktop'**
  String get shortcutsNextDesktop;

  /// A desktop command
  ///
  /// In en, this message translates to:
  /// **'Move window to previous desktop'**
  String get shortcutsMoveToPreviousDesktop;

  /// A desktop command
  ///
  /// In en, this message translates to:
  /// **'Move window to next desktop'**
  String get shortcutsMoveToNextDesktop;

  /// A command has no keyboard shortcut
  ///
  /// In en, this message translates to:
  /// **'Unassigned'**
  String get shortcutsUnassigned;

  /// No description provided for @shortcutsReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved shortcut. Choose another combination.'**
  String get shortcutsReserved;

  /// Another command has the shortcut just pressed
  ///
  /// In en, this message translates to:
  /// **'Already used by {command}'**
  String shortcutsTakenBy(String command);

  /// An app's command, named with its app
  ///
  /// In en, this message translates to:
  /// **'{app}: {command}'**
  String shortcutsAppCommand(String app, String command);

  /// What the dock does when a window covers it
  ///
  /// In en, this message translates to:
  /// **'Shrink to the edge'**
  String get prefsDockShrink;

  /// What the dock does when a window covers it
  ///
  /// In en, this message translates to:
  /// **'Hide until the pointer reaches the edge'**
  String get prefsDockHide;

  /// What the dock does when a window covers it
  ///
  /// In en, this message translates to:
  /// **'Let windows go over it'**
  String get prefsDockOverlap;

  /// What the dock does when a window covers it: stay a slim strip on its edge
  ///
  /// In en, this message translates to:
  /// **'Keep it docked'**
  String get prefsDockDocked;

  /// The screen edge the dock sits on
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get prefsEdgeBottom;

  /// The screen edge the dock sits on
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get prefsEdgeLeft;

  /// The screen edge the dock sits on
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get prefsEdgeRight;

  /// How long the dock's strip is while attached to its edge
  ///
  /// In en, this message translates to:
  /// **'Fit the icons'**
  String get prefsDockedFit;

  /// How long the dock's strip is while attached to its edge
  ///
  /// In en, this message translates to:
  /// **'Full length of the edge'**
  String get prefsDockedFull;

  /// A picture wallpaper covers the whole screen, cut off where it doesn't fit
  ///
  /// In en, this message translates to:
  /// **'Fill'**
  String get prefsWallpaperFill;

  /// A picture wallpaper shows whole, with colour beside it
  ///
  /// In en, this message translates to:
  /// **'Fit'**
  String get prefsWallpaperFit;

  /// Button that closes a dialog and changes nothing
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// The text editor's name for a new draft
  ///
  /// In en, this message translates to:
  /// **'Quick note'**
  String get editorQuickNote;

  /// Button (verb)
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get editorUndo;

  /// Button (verb)
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get editorRedo;

  /// Button and hint: look for words in the text (verb)
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get editorFind;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Next match'**
  String get editorFindNext;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Previous match'**
  String get editorFindPrevious;

  /// Which match is shown, and how many there are
  ///
  /// In en, this message translates to:
  /// **'{index} of {total}'**
  String editorFindCount(int index, int total);

  /// The words aren't in the text
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get editorFindNone;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get editorFindClose;

  /// Button: shows or hides the field for the words to put in place of those found
  ///
  /// In en, this message translates to:
  /// **'Find and replace'**
  String get editorFindReplace;

  /// Hint in the field for the new words
  ///
  /// In en, this message translates to:
  /// **'Replace with'**
  String get editorReplaceWith;

  /// Button (verb): puts the new words in place of the match that is shown
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get editorReplace;

  /// Button (verb): puts the new words in place of every match
  ///
  /// In en, this message translates to:
  /// **'Replace all'**
  String get editorReplaceAll;

  /// How many matches got the new words, where the number of matches stood
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 replaced} other{{count} replaced}}'**
  String editorReplaced(int count);

  /// No description provided for @editorTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get editorTextSize;

  /// A text size
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get editorSizeSmall;

  /// A text size
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get editorSizeDefault;

  /// A text size
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get editorSizeLarge;

  /// A text size
  ///
  /// In en, this message translates to:
  /// **'Extra large'**
  String get editorSizeExtraLarge;

  /// Button: open another draft
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get editorNewNote;

  /// No description provided for @editorWords.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 word} other{{count} words}}'**
  String editorWords(int count);

  /// No description provided for @editorCharacters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 character} other{{count} characters}}'**
  String editorCharacters(int count);

  /// The draft isn't saved to a file
  ///
  /// In en, this message translates to:
  /// **'In memory'**
  String get editorInMemory;

  /// No description provided for @editorInMemoryHint.
  ///
  /// In en, this message translates to:
  /// **'Closing this window clears the draft.'**
  String get editorInMemoryHint;

  /// Hint in the empty editor
  ///
  /// In en, this message translates to:
  /// **'Start writing…'**
  String get editorHint;

  /// A Settings page
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// A Settings page
  ///
  /// In en, this message translates to:
  /// **'Dock & windows'**
  String get settingsDockWindows;

  /// A Settings page: keyboard shortcuts
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get settingsShortcuts;

  /// Extra words, separated by spaces, that find the Language setting in a search
  ///
  /// In en, this message translates to:
  /// **'translate'**
  String get settingsLanguageKeywords;

  /// A search word that finds every setting you changed
  ///
  /// In en, this message translates to:
  /// **'modified'**
  String get settingsModifiedKeyword;

  /// Settings row: whether the desktop is light, dark or follows the system.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// Search words for the Theme setting, separated by spaces.
  ///
  /// In en, this message translates to:
  /// **'dark light mode night color appearance automatic system'**
  String get settingsThemeKeywords;

  /// Theme choice: light or dark as the system is.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get prefsThemeAutomatic;

  /// Theme choice: the light theme. An adjective.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get prefsThemeLight;

  /// Theme choice: the dark theme. An adjective.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get prefsThemeDark;

  /// The colour of buttons, selection and highlights
  ///
  /// In en, this message translates to:
  /// **'Accent color'**
  String get settingsAccentColor;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'highlight color colour tint'**
  String get settingsAccentColorKeywords;

  /// No description provided for @settingsWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper'**
  String get settingsWallpaper;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'background picture photo image custom fill fit'**
  String get settingsWallpaperKeywords;

  /// Setting: panels let the wallpaper show through, blurred
  ///
  /// In en, this message translates to:
  /// **'Transparency'**
  String get settingsTransparency;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'blur frosted glass'**
  String get settingsTransparencyKeywords;

  /// Setting: windows look like liquid glass
  ///
  /// In en, this message translates to:
  /// **'Glass windows'**
  String get settingsGlassWindows;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'liquid glass transparent title bar blur'**
  String get settingsGlassWindowsKeywords;

  /// Setting: a window's parts sit apart as rounded panels with gaps between
  ///
  /// In en, this message translates to:
  /// **'Islands'**
  String get settingsIslands;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'rounded panels cards gaps layout borders outlines'**
  String get settingsIslandsKeywords;

  /// How round windows' corners are
  ///
  /// In en, this message translates to:
  /// **'Corner radius'**
  String get settingsCornerRadius;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'rounded corners windows'**
  String get settingsCornerRadiusKeywords;

  /// The gap between a window's panels
  ///
  /// In en, this message translates to:
  /// **'Spacing'**
  String get settingsSpacing;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'gap between islands padding'**
  String get settingsSpacingKeywords;

  /// No description provided for @settingsReduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get settingsReduceMotion;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'disable animations accessibility'**
  String get settingsReduceMotionKeywords;

  /// A heading on the Shortcuts page: the launcher, notifications and Settings
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get shortcutsSectionDesktop;

  /// A heading on the Shortcuts page: switching, closing, minimizing and maximizing windows
  ///
  /// In en, this message translates to:
  /// **'Windows'**
  String get shortcutsSectionWindows;

  /// A heading on the Shortcuts page: placing a window on a half or a quarter of the screen
  ///
  /// In en, this message translates to:
  /// **'Snapping'**
  String get shortcutsSectionSnap;

  /// A heading on the Shortcuts page: going to and moving windows between virtual desktops
  ///
  /// In en, this message translates to:
  /// **'Virtual desktops'**
  String get shortcutsSectionDesktops;

  /// A shortcut's name: opens task view, every window of this desktop and the virtual desktops
  ///
  /// In en, this message translates to:
  /// **'Show task view'**
  String get shortcutsShowOverview;

  /// A view of every window of this desktop, with the virtual desktops above them, as Windows' Task View
  ///
  /// In en, this message translates to:
  /// **'Task view'**
  String get overview;

  /// Closes task view without choosing anything
  ///
  /// In en, this message translates to:
  /// **'Close task view'**
  String get overviewClose;

  /// Task view's text when the desktop it shows has no windows
  ///
  /// In en, this message translates to:
  /// **'No windows on this desktop'**
  String get overviewEmpty;

  /// A switch in Settings: sizes the desktop for a finger on any screen. Off, only a phone's small screen gets finger sizes
  ///
  /// In en, this message translates to:
  /// **'Touch mode'**
  String get settingsTouchMode;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'touch screen finger tablet bigger buttons title bar'**
  String get settingsTouchModeKeywords;

  /// No description provided for @settingsShowClock.
  ///
  /// In en, this message translates to:
  /// **'Show clock'**
  String get settingsShowClock;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'date time'**
  String get settingsShowClockKeywords;

  /// No description provided for @settingsDesktopBadge.
  ///
  /// In en, this message translates to:
  /// **'Name the desktop when switching'**
  String get settingsDesktopBadge;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'virtual desktops badge indicator'**
  String get settingsDesktopBadgeKeywords;

  /// No description provided for @settingsDesktopIcons.
  ///
  /// In en, this message translates to:
  /// **'Show desktop icons'**
  String get settingsDesktopIcons;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'apps shortcuts'**
  String get settingsDesktopIconsKeywords;

  /// No description provided for @desktopWidgets.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get desktopWidgets;

  /// No description provided for @widgetMediaControls.
  ///
  /// In en, this message translates to:
  /// **'Media controls'**
  String get widgetMediaControls;

  /// No description provided for @widgetClock.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get widgetClock;

  /// No description provided for @widgetCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get widgetCalendar;

  /// No description provided for @widgetBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get widgetBattery;

  /// No description provided for @widgetNothingPlaying.
  ///
  /// In en, this message translates to:
  /// **'Nothing playing'**
  String get widgetNothingPlaying;

  /// In the menu of a widget on the wallpaper: takes it off the wallpaper
  ///
  /// In en, this message translates to:
  /// **'Remove widget'**
  String get widgetRemove;

  /// No description provided for @settingsMediaWidget.
  ///
  /// In en, this message translates to:
  /// **'Show media controls'**
  String get settingsMediaWidget;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'music song player playing'**
  String get settingsMediaWidgetKeywords;

  /// No description provided for @settingsDesktopIconSize.
  ///
  /// In en, this message translates to:
  /// **'Desktop icon size'**
  String get settingsDesktopIconSize;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'bigger smaller'**
  String get settingsDesktopIconSizeKeywords;

  /// No description provided for @settingsDockBehavior.
  ///
  /// In en, this message translates to:
  /// **'When windows cover the dock'**
  String get settingsDockBehavior;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'auto hide taskbar'**
  String get settingsDockBehaviorKeywords;

  /// Setting: only the window in front makes the dock move aside
  ///
  /// In en, this message translates to:
  /// **'Only for the active window'**
  String get settingsDockActiveOnly;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'dock cover focused'**
  String get settingsDockActiveOnlyKeywords;

  /// The screen edge the dock sits on
  ///
  /// In en, this message translates to:
  /// **'Dock edge'**
  String get settingsDockEdge;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'position'**
  String get settingsDockEdgeKeywords;

  /// No description provided for @settingsDockSize.
  ///
  /// In en, this message translates to:
  /// **'Dock size'**
  String get settingsDockSize;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'icons bigger smaller'**
  String get settingsDockSizeKeywords;

  /// The dot or bar under the icon of an app with a window
  ///
  /// In en, this message translates to:
  /// **'Open app mark'**
  String get settingsIndicator;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'indicator dot bar running active app width length'**
  String get settingsIndicatorKeywords;

  /// The open app mark at its shortest: a dot
  ///
  /// In en, this message translates to:
  /// **'Dot'**
  String get settingsIndicatorDot;

  /// Icon size while the dock is a slim strip on its edge
  ///
  /// In en, this message translates to:
  /// **'Docked icon size'**
  String get settingsDockedSize;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'strip small'**
  String get settingsDockedSizeKeywords;

  /// How the dock looks while it is a slim strip on its edge
  ///
  /// In en, this message translates to:
  /// **'Docked style'**
  String get settingsDockedStyle;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'strip length'**
  String get settingsDockedStyleKeywords;

  /// Setting: dock icons grow under the pointer
  ///
  /// In en, this message translates to:
  /// **'Magnify on hover'**
  String get settingsMagnify;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'dock zoom enlarge icons'**
  String get settingsMagnifyKeywords;

  /// No description provided for @settingsSingleClick.
  ///
  /// In en, this message translates to:
  /// **'Open files with one click'**
  String get settingsSingleClick;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'single click double click explorer folders tap'**
  String get settingsSingleClickKeywords;

  /// Setting: going to a folder also opens it in the Files sidebar's tree
  ///
  /// In en, this message translates to:
  /// **'Open folders in the sidebar as you go'**
  String get settingsExpandOnGo;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'expand tree sidebar folders click navigate'**
  String get settingsExpandOnGoKeywords;

  /// Setting: a window dragged to an edge or corner fills that half or quarter
  ///
  /// In en, this message translates to:
  /// **'Snap at screen edges'**
  String get settingsEdgeSnap;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'tile tiling drag corners'**
  String get settingsEdgeSnapKeywords;

  /// Where the windows are (noun)
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get settingsLayout;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'save restore window positions'**
  String get settingsLayoutKeywords;

  /// No description provided for @settingsRestoreOnStart.
  ///
  /// In en, this message translates to:
  /// **'Open saved layout at startup'**
  String get settingsRestoreOnStart;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'restore on start resume'**
  String get settingsRestoreOnStartKeywords;

  /// The apps that stay in the dock
  ///
  /// In en, this message translates to:
  /// **'Pinned apps'**
  String get settingsPinnedApps;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'pin unpin taskbar'**
  String get settingsPinnedAppsKeywords;

  /// Menu of Settings pages, on a narrow window
  ///
  /// In en, this message translates to:
  /// **'Choose section'**
  String get settingsChooseSection;

  /// Hint in the Settings search field
  ///
  /// In en, this message translates to:
  /// **'Search settings'**
  String get settingsSearch;

  /// No description provided for @settingsNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching settings'**
  String get settingsNoMatches;

  /// How many settings a search found
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result} other{{count} results}}'**
  String settingsResults(int count);

  /// Tooltip of the mark beside a changed setting
  ///
  /// In en, this message translates to:
  /// **'Modified · Select to reset'**
  String get settingsModifiedTooltip;

  /// For screen readers: the mark beside a changed setting
  ///
  /// In en, this message translates to:
  /// **'Reset {setting} to default'**
  String settingsResetToDefault(String setting);

  /// Button that puts back the defaults (verb)
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get settingsReset;

  /// Button that puts back the defaults of a Settings page
  ///
  /// In en, this message translates to:
  /// **'Reset {page}'**
  String settingsResetPage(String page);

  /// No description provided for @settingsResetPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset {page}?'**
  String settingsResetPageTitle(String page);

  /// No description provided for @settingsResetPageOne.
  ///
  /// In en, this message translates to:
  /// **'Put back the default for {setting}.'**
  String settingsResetPageOne(String setting);

  /// No description provided for @settingsResetPageMany.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Put back the default for the setting you changed on this page.} other{Put back the defaults for the {count} settings you changed on this page.}}'**
  String settingsResetPageMany(int count);

  /// No description provided for @settingsLayoutSaved.
  ///
  /// In en, this message translates to:
  /// **'Layout saved'**
  String get settingsLayoutSaved;

  /// No description provided for @settingsLayoutNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Could not save layout'**
  String get settingsLayoutNotSaved;

  /// No description provided for @settingsLayoutRestored.
  ///
  /// In en, this message translates to:
  /// **'Layout restored'**
  String get settingsLayoutRestored;

  /// No description provided for @settingsLayoutNotRestored.
  ///
  /// In en, this message translates to:
  /// **'Could not restore layout'**
  String get settingsLayoutNotRestored;

  /// No description provided for @settingsLayoutUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not read layout. Select Restore layout to retry.'**
  String get settingsLayoutUnreadable;

  /// No description provided for @settingsWindowLayout.
  ///
  /// In en, this message translates to:
  /// **'Window layout'**
  String get settingsWindowLayout;

  /// No description provided for @settingsLayoutHint.
  ///
  /// In en, this message translates to:
  /// **'Save open apps and window positions. Drafts stay in memory.'**
  String get settingsLayoutHint;

  /// No description provided for @settingsSaveLayout.
  ///
  /// In en, this message translates to:
  /// **'Save layout'**
  String get settingsSaveLayout;

  /// No description provided for @settingsRestoreLayout.
  ///
  /// In en, this message translates to:
  /// **'Restore layout'**
  String get settingsRestoreLayout;

  /// No description provided for @settingsPictureUnusable.
  ///
  /// In en, this message translates to:
  /// **'That picture can\'t be used.'**
  String get settingsPictureUnusable;

  /// Button: pick another picture for the wallpaper
  ///
  /// In en, this message translates to:
  /// **'Choose another'**
  String get settingsChooseAnother;

  /// Under the wallpaper picture: deletes the stored copy and shows the built-in wallpaper again. A verb.
  ///
  /// In en, this message translates to:
  /// **'Remove picture'**
  String get settingsRemovePicture;

  /// No description provided for @settingsPictureHint.
  ///
  /// In en, this message translates to:
  /// **'To use a picture, open it in Files and choose Set as wallpaper.'**
  String get settingsPictureHint;

  /// No description provided for @settingsChoosePicture.
  ///
  /// In en, this message translates to:
  /// **'Choose a picture'**
  String get settingsChoosePicture;

  /// The wallpaper choice that shows your own picture
  ///
  /// In en, this message translates to:
  /// **'Picture'**
  String get settingsPicture;

  /// The wallpaper choice that asks for a picture first
  ///
  /// In en, this message translates to:
  /// **'Picture…'**
  String get settingsPictureMore;

  /// Shortcuts that more than one command has (noun)
  ///
  /// In en, this message translates to:
  /// **'Conflicts'**
  String get shortcutsConflicts;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'shortcuts keyboard keymap conflict conflicts'**
  String get shortcutsConflictsKeywords;

  /// No description provided for @shortcutsKeyboard.
  ///
  /// In en, this message translates to:
  /// **'Keyboard'**
  String get shortcutsKeyboard;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'keymap hotkeys profile standard navigation preset'**
  String get shortcutsKeyboardKeywords;

  /// Extra words, separated by spaces, that find every command's shortcut in a search
  ///
  /// In en, this message translates to:
  /// **'keyboard keymap hotkey keybinding'**
  String get shortcutsCommandKeywords;

  /// A search word that finds every shortcut you changed
  ///
  /// In en, this message translates to:
  /// **'custom'**
  String get shortcutsCustomKeyword;

  /// No description provided for @shortcutsReset.
  ///
  /// In en, this message translates to:
  /// **'Reset shortcuts'**
  String get shortcutsReset;

  /// Extra words, separated by spaces, that find the setting in a search
  ///
  /// In en, this message translates to:
  /// **'keyboard keymap defaults'**
  String get shortcutsResetKeywords;

  /// Which set of keyboard shortcuts the desktop uses
  ///
  /// In en, this message translates to:
  /// **'Keymap profile'**
  String get shortcutsProfile;

  /// No description provided for @shortcutsStandardHint.
  ///
  /// In en, this message translates to:
  /// **'Use letters and numbers. Select any command to edit it.'**
  String get shortcutsStandardHint;

  /// Page Up and Page Down are key names
  ///
  /// In en, this message translates to:
  /// **'Use the arrow keys for snapping and Page Up or Page Down for switching.'**
  String get shortcutsNavigationHint;

  /// Ctrl and Alt are key names
  ///
  /// In en, this message translates to:
  /// **'Press a shortcut with Ctrl or Alt, or a function key, or choose one below.'**
  String get shortcutsPromptDesktop;

  /// No description provided for @shortcutsPromptApp.
  ///
  /// In en, this message translates to:
  /// **'Press a shortcut or choose one below.'**
  String get shortcutsPromptApp;

  /// Apply and Add are the dialog's buttons
  ///
  /// In en, this message translates to:
  /// **'Press a shortcut. Apply makes it the only one, Add keeps the others.'**
  String get shortcutsPromptMany;

  /// For screen readers: a shortcut you changed
  ///
  /// In en, this message translates to:
  /// **'Edit custom shortcut'**
  String get shortcutsEditCustom;

  /// For screen readers
  ///
  /// In en, this message translates to:
  /// **'Edit shortcut'**
  String get shortcutsEdit;

  /// No description provided for @shortcutsResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset shortcuts?'**
  String get shortcutsResetTitle;

  /// No description provided for @shortcutsResetBody.
  ///
  /// In en, this message translates to:
  /// **'Remove your changes to the {profile} profile and to app shortcuts. Other profiles keep their shortcuts.'**
  String shortcutsResetBody(String profile);

  /// Button: add the shortcut beside the others (verb)
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get shortcutsAdd;

  /// Button: make it the shortcut (verb)
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get shortcutsApply;

  /// Button: take the shortcut from the other command
  ///
  /// In en, this message translates to:
  /// **'Move it here'**
  String get shortcutsMoveHere;

  /// No description provided for @shortcutsChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose shortcut'**
  String get shortcutsChoose;

  /// Button: leave the command without a shortcut (verb)
  ///
  /// In en, this message translates to:
  /// **'Unassign'**
  String get shortcutsUnassign;

  /// No description provided for @shortcutsUseDefault.
  ///
  /// In en, this message translates to:
  /// **'Use default'**
  String get shortcutsUseDefault;

  /// Button that takes one shortcut away from a command
  ///
  /// In en, this message translates to:
  /// **'Remove {keys}'**
  String shortcutsRemove(String keys);

  /// No description provided for @shortcutsConflictsTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{A shortcut runs two commands} other{{count} shortcuts run more than one command}}'**
  String shortcutsConflictsTitle(int count);

  /// A shortcut, then the commands that have it
  ///
  /// In en, this message translates to:
  /// **'{keys}: {commands}'**
  String shortcutsConflictLine(String keys, String commands);

  /// Button: change one of the conflicting shortcuts (verb)
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get shortcutsChange;
}

class _DesktopLocalizationsDelegate
    extends LocalizationsDelegate<DesktopLocalizations> {
  const _DesktopLocalizationsDelegate();

  @override
  Future<DesktopLocalizations> load(Locale locale) {
    return SynchronousFuture<DesktopLocalizations>(
      lookupDesktopLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'id',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'th',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_DesktopLocalizationsDelegate old) => false;
}

DesktopLocalizations lookupDesktopLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return DesktopLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return DesktopLocalizationsDe();
    case 'en':
      return DesktopLocalizationsEn();
    case 'es':
      return DesktopLocalizationsEs();
    case 'fr':
      return DesktopLocalizationsFr();
    case 'id':
      return DesktopLocalizationsId();
    case 'it':
      return DesktopLocalizationsIt();
    case 'ja':
      return DesktopLocalizationsJa();
    case 'ko':
      return DesktopLocalizationsKo();
    case 'nl':
      return DesktopLocalizationsNl();
    case 'pl':
      return DesktopLocalizationsPl();
    case 'pt':
      return DesktopLocalizationsPt();
    case 'ru':
      return DesktopLocalizationsRu();
    case 'th':
      return DesktopLocalizationsTh();
    case 'tr':
      return DesktopLocalizationsTr();
    case 'uk':
      return DesktopLocalizationsUk();
    case 'vi':
      return DesktopLocalizationsVi();
    case 'zh':
      return DesktopLocalizationsZh();
  }

  throw FlutterError(
    'DesktopLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
