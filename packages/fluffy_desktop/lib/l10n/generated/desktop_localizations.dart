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

  /// A tooltip: a command's name, then its keyboard shortcut
  ///
  /// In en, this message translates to:
  /// **'{name} ({keys})'**
  String withKeys(String name, String keys);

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

  /// The file manager app's name
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get filesTitle;

  /// Command: open a new tab
  ///
  /// In en, this message translates to:
  /// **'New tab'**
  String get filesNewTab;

  /// Command
  ///
  /// In en, this message translates to:
  /// **'Close tab'**
  String get filesCloseTab;

  /// Command
  ///
  /// In en, this message translates to:
  /// **'Reopen closed tab'**
  String get filesReopenTab;

  /// Command: go to the next tab
  ///
  /// In en, this message translates to:
  /// **'Next tab'**
  String get filesNextTab;

  /// Command: go to the previous tab
  ///
  /// In en, this message translates to:
  /// **'Previous tab'**
  String get filesPreviousTab;

  /// Command
  ///
  /// In en, this message translates to:
  /// **'Open folder in new tab'**
  String get filesOpenFolderInNewTab;

  /// Command: show only the items whose names match what you type
  ///
  /// In en, this message translates to:
  /// **'Filter this folder'**
  String get filesFilterFolder;

  /// Command: type a folder's path to go there
  ///
  /// In en, this message translates to:
  /// **'Type a location'**
  String get filesTypeLocation;

  /// Go to the folder shown before
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get filesBack;

  /// Go to the folder shown after, once you went back
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get filesForward;

  /// Go to the folder that holds this one
  ///
  /// In en, this message translates to:
  /// **'Up one level'**
  String get filesUpOneLevel;

  /// Action on a file or folder (verb)
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get filesOpen;

  /// Action: open the selected folders, each in a tab of its own
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Open in new tab} other{Open in new tabs}}'**
  String filesOpenInNewTab(int count);

  /// Action: show the file's contents beside the list (verb)
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get filesPreview;

  /// Action on a picture
  ///
  /// In en, this message translates to:
  /// **'Set as wallpaper'**
  String get filesSetAsWallpaper;

  /// Action: copy the items and remove them once they're pasted (verb)
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get filesCut;

  /// Action (verb)
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get filesCopy;

  /// Action (verb)
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get filesPaste;

  /// Action: paste the one item copied
  ///
  /// In en, this message translates to:
  /// **'Paste \"{name}\"'**
  String filesPasteNamed(String name);

  /// Action: paste the items copied
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Paste 1 item} other{Paste {count} items}}'**
  String filesPasteCount(int count);

  /// Action on a folder
  ///
  /// In en, this message translates to:
  /// **'Paste into folder'**
  String get filesPasteIntoFolder;

  /// Action (verb)
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get filesRename;

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Move to trash'**
  String get filesMoveToTrash;

  /// Action: move to the Windows Recycle Bin, which Undo can't reach
  ///
  /// In en, this message translates to:
  /// **'Move to Recycle Bin'**
  String get filesMoveToRecycleBin;

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get filesDeletePermanently;

  /// Button that deletes for good (verb)
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get filesDelete;

  /// Action on a folder
  ///
  /// In en, this message translates to:
  /// **'Pin to sidebar'**
  String get filesPinToSidebar;

  /// Action on a folder
  ///
  /// In en, this message translates to:
  /// **'Unpin from sidebar'**
  String get filesUnpinFromSidebar;

  /// Action: copy where the item is on disk, such as C:\Users\Mai\Report.pdf
  ///
  /// In en, this message translates to:
  /// **'Copy path'**
  String get filesCopyPath;

  /// Action: put an item from the trash back where it was (verb)
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get filesRestore;

  /// Action: delete everything in the trash for good
  ///
  /// In en, this message translates to:
  /// **'Empty trash'**
  String get filesEmptyTrash;

  /// Action: read the folder again (verb)
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get filesRefresh;

  /// Action: make a folder
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get filesNewFolder;

  /// The name a new folder gets before you rename it
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get filesNewFolderName;

  /// The name a new folder gets when New folder is taken
  ///
  /// In en, this message translates to:
  /// **'New folder ({number})'**
  String filesNewFolderNumbered(int number);

  /// Action (verb)
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get filesUndo;

  /// Action: take back the folder just made
  ///
  /// In en, this message translates to:
  /// **'Undo new folder'**
  String get filesUndoNewFolder;

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Undo rename'**
  String get filesUndoRename;

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Undo move to trash'**
  String get filesUndoTrash;

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Undo move'**
  String get filesUndoMove;

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Undo copy'**
  String get filesUndoCopy;

  /// Undo failed; the second sentence says why
  ///
  /// In en, this message translates to:
  /// **'That change can\'t be undone anymore. {problem}'**
  String filesUndoFailed(String problem);

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get filesSelectAll;

  /// A way to show a folder: one item per line
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get filesViewList;

  /// A way to show a folder: large icons in rows
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get filesViewGrid;

  /// A way to show a folder: a table with size and date
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get filesViewDetails;

  /// No description provided for @filesSortByName.
  ///
  /// In en, this message translates to:
  /// **'Sort by name'**
  String get filesSortByName;

  /// No description provided for @filesSortByModified.
  ///
  /// In en, this message translates to:
  /// **'Sort by date modified'**
  String get filesSortByModified;

  /// No description provided for @filesSortBySize.
  ///
  /// In en, this message translates to:
  /// **'Sort by size'**
  String get filesSortBySize;

  /// No description provided for @filesSortByType.
  ///
  /// In en, this message translates to:
  /// **'Sort by type'**
  String get filesSortByType;

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Show hidden files'**
  String get filesShowHidden;

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Hide hidden files'**
  String get filesHideHidden;

  /// No description provided for @filesMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get filesMoreActions;

  /// Name of the menu of actions on the selected items
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get filesActions;

  /// Name of the menu that orders a folder's items
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get filesSort;

  /// Name of the menu that picks how a folder shows (noun)
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get filesView;

  /// For screen readers: a menu button and what it has chosen
  ///
  /// In en, this message translates to:
  /// **'{menu}: {value}'**
  String filesMenuValue(String menu, String value);

  /// An item's name; a column heading
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get filesName;

  /// When an item last changed; a column heading
  ///
  /// In en, this message translates to:
  /// **'Date modified'**
  String get filesDateModified;

  /// An item's size; a column heading
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get filesSize;

  /// An item's kind, such as Image; a column heading (noun)
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get filesType;

  /// No description provided for @filesClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get filesClearSelection;

  /// How many items are selected
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 selected} other{{count} selected}}'**
  String filesSelected(int count);

  /// Button: let Files read a place it needs permission for
  ///
  /// In en, this message translates to:
  /// **'Allow access'**
  String get filesAllowAccess;

  /// Button: connect to a device again
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get filesReconnect;

  /// No description provided for @filesRecycleOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Move \"{name}\" to the Recycle Bin?'**
  String filesRecycleOneTitle(String name);

  /// No description provided for @filesRecycleManyTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Move 1 item to the Recycle Bin?} other{Move {count} items to the Recycle Bin?}}'**
  String filesRecycleManyTitle(int count);

  /// No description provided for @filesRecycleBody.
  ///
  /// In en, this message translates to:
  /// **'You can restore them from the Recycle Bin, but not with Undo.'**
  String get filesRecycleBody;

  /// No description provided for @filesDeleteOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\" for good?'**
  String filesDeleteOneTitle(String name);

  /// No description provided for @filesDeleteManyTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 item for good?} other{Delete {count} items for good?}}'**
  String filesDeleteManyTitle(int count);

  /// No description provided for @filesCantUndo.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone.'**
  String get filesCantUndo;

  /// No description provided for @filesDeleteForeverBody.
  ///
  /// In en, this message translates to:
  /// **'They won\'t go to the trash, and this can\'t be undone.'**
  String get filesDeleteForeverBody;

  /// No description provided for @filesEmptyTrashTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty the trash of {place}?'**
  String filesEmptyTrashTitle(String place);

  /// No description provided for @filesEmptyTrashBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item will be deleted for good. This can\'t be undone.} other{{count} items will be deleted for good. This can\'t be undone.}}'**
  String filesEmptyTrashBody(int count);

  /// No description provided for @filesTooLargeForWallpaper.
  ///
  /// In en, this message translates to:
  /// **'{name} is too large for a wallpaper.'**
  String filesTooLargeForWallpaper(String name);

  /// No description provided for @filesNotAWallpaper.
  ///
  /// In en, this message translates to:
  /// **'{name} can\'t be used as a wallpaper.'**
  String filesNotAWallpaper(String name);

  /// A location typed into the path bar doesn't exist
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find {location}'**
  String filesNotFound(String location);

  /// No description provided for @filesNoSources.
  ///
  /// In en, this message translates to:
  /// **'No files to show'**
  String get filesNoSources;

  /// No description provided for @filesNoSourcesBody.
  ///
  /// In en, this message translates to:
  /// **'This desktop has no file sources.'**
  String get filesNoSourcesBody;

  /// When an item changed
  ///
  /// In en, this message translates to:
  /// **'Today {time}'**
  String filesToday(String time);

  /// When an item changed
  ///
  /// In en, this message translates to:
  /// **'Yesterday {time}'**
  String filesYesterday(String time);

  /// No description provided for @filesProblemNotFound.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" doesn\'t exist anymore.'**
  String filesProblemNotFound(String name);

  /// No description provided for @filesProblemNotFoundItem.
  ///
  /// In en, this message translates to:
  /// **'This item doesn\'t exist anymore.'**
  String get filesProblemNotFoundItem;

  /// No description provided for @filesProblemExists.
  ///
  /// In en, this message translates to:
  /// **'An item named \"{name}\" is already there.'**
  String filesProblemExists(String name);

  /// No description provided for @filesProblemExistsItem.
  ///
  /// In en, this message translates to:
  /// **'An item named like this is already there.'**
  String get filesProblemExistsItem;

  /// No description provided for @filesProblemDenied.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do that here.'**
  String get filesProblemDenied;

  /// No description provided for @filesProblemNoSpace.
  ///
  /// In en, this message translates to:
  /// **'There isn\'t enough space.'**
  String get filesProblemNoSpace;

  /// No description provided for @filesProblemNoSpaceOn.
  ///
  /// In en, this message translates to:
  /// **'There isn\'t enough space on {place}.'**
  String filesProblemNoSpaceOn(String place);

  /// No description provided for @filesProblemInvalidName.
  ///
  /// In en, this message translates to:
  /// **'That name can\'t be used.'**
  String get filesProblemInvalidName;

  /// No description provided for @filesProblemInvalidNameNamed.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" can\'t be used as a name. Avoid \\ / : * ? \" < > | and a dot or space at the end.'**
  String filesProblemInvalidNameNamed(String name);

  /// No description provided for @filesProblemBusy.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is in use. Close it and try again.'**
  String filesProblemBusy(String name);

  /// No description provided for @filesProblemBusyItem.
  ///
  /// In en, this message translates to:
  /// **'This item is in use. Close it and try again.'**
  String get filesProblemBusyItem;

  /// No description provided for @filesProblemUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This place doesn\'t support that.'**
  String get filesProblemUnsupported;

  /// No description provided for @filesProblemDisconnected.
  ///
  /// In en, this message translates to:
  /// **'{place} isn\'t connected.'**
  String filesProblemDisconnected(String place);

  /// No description provided for @filesProblemDisconnectedDevice.
  ///
  /// In en, this message translates to:
  /// **'The device isn\'t connected.'**
  String get filesProblemDisconnectedDevice;

  /// A file operation was stopped
  ///
  /// In en, this message translates to:
  /// **'Stopped.'**
  String get filesProblemCancelled;

  /// No description provided for @filesProblemFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get filesProblemFailed;

  /// Button that closes a dialog and changes nothing
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Button that closes a notice
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// Heading when the one item of a file operation failed. kind is what was being done
  ///
  /// In en, this message translates to:
  /// **'{kind, select, copy{Couldn\'t copy \"{name}\"} move{Couldn\'t move \"{name}\"} trash{Couldn\'t move \"{name}\" to the trash} delete{Couldn\'t delete \"{name}\"} restore{Couldn\'t restore \"{name}\"} other{Couldn\'t finish with \"{name}\"}}'**
  String filesFailedOne(String kind, String name);

  /// Heading when every item of a file operation failed
  ///
  /// In en, this message translates to:
  /// **'{kind, select, copy{Couldn\'t copy the items} move{Couldn\'t move the items} trash{Couldn\'t move the items to the trash} delete{Couldn\'t delete the items} restore{Couldn\'t restore the items} other{Couldn\'t finish with the items}}'**
  String filesFailedAll(String kind);

  /// Heading when some items of a file operation failed
  ///
  /// In en, this message translates to:
  /// **'{kind, select, copy{{count, plural, =1{1 item couldn\'t be copied} other{{count} items couldn\'t be copied}}} move{{count, plural, =1{1 item couldn\'t be moved} other{{count} items couldn\'t be moved}}} trash{{count, plural, =1{1 item couldn\'t be moved to the trash} other{{count} items couldn\'t be moved to the trash}}} delete{{count, plural, =1{1 item couldn\'t be deleted} other{{count} items couldn\'t be deleted}}} restore{{count, plural, =1{1 item couldn\'t be restored} other{{count} items couldn\'t be restored}}} other{{count, plural, =1{1 item failed} other{{count} items failed}}}}'**
  String filesFailedSome(String kind, int count);

  /// No description provided for @filesConflictFolder.
  ///
  /// In en, this message translates to:
  /// **'A folder named \"{name}\" is already here'**
  String filesConflictFolder(String name);

  /// No description provided for @filesConflictItem.
  ///
  /// In en, this message translates to:
  /// **'An item named \"{name}\" is already here'**
  String filesConflictItem(String name);

  /// No description provided for @filesConflictForAll.
  ///
  /// In en, this message translates to:
  /// **'Do this for all conflicts'**
  String get filesConflictForAll;

  /// Button: leave this item out (verb)
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get filesSkip;

  /// Button: keep the item there and the new one under another name
  ///
  /// In en, this message translates to:
  /// **'Keep both'**
  String get filesKeepBoth;

  /// Button: put the items of two folders together (verb)
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get filesMerge;

  /// Button (verb)
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get filesReplace;

  /// No description provided for @filesMergeHint.
  ///
  /// In en, this message translates to:
  /// **'Merging puts the items of both folders together. Files with the same name are asked about one by one.'**
  String get filesMergeHint;

  /// No description provided for @filesReplaceHint.
  ///
  /// In en, this message translates to:
  /// **'Replacing moves the item that is there now to the trash when it can.'**
  String get filesReplaceHint;

  /// The item being copied or moved here
  ///
  /// In en, this message translates to:
  /// **'Incoming'**
  String get filesIncoming;

  /// The item being copied or moved here, which changed more lately
  ///
  /// In en, this message translates to:
  /// **'Incoming · newer'**
  String get filesIncomingNewer;

  /// The item with the same name that is here now
  ///
  /// In en, this message translates to:
  /// **'Already here'**
  String get filesAlreadyHere;

  /// The item with the same name that is here now, which changed more lately
  ///
  /// In en, this message translates to:
  /// **'Already here · newer'**
  String get filesAlreadyHereNewer;

  /// A file operation in the status bar. step is what it does and whether it still runs
  ///
  /// In en, this message translates to:
  /// **'{step, select, copying{Copying \"{name}\"} copied{Copied \"{name}\"} moving{Moving \"{name}\"} moved{Moved \"{name}\"} trashing{Moving \"{name}\" to the trash} trashed{Moved \"{name}\" to the trash} deleting{Deleting \"{name}\"} deleted{Deleted \"{name}\"} restoring{Restoring \"{name}\"} restored{Restored \"{name}\"} other{\"{name}\"}}'**
  String filesOperationOne(String step, String name);

  /// A copy or move in the status bar. step is what it does and whether it still runs; target is where the items go
  ///
  /// In en, this message translates to:
  /// **'{step, select, copying{Copying \"{name}\" to {target}} copied{Copied \"{name}\" to {target}} moving{Moving \"{name}\" to {target}} moved{Moved \"{name}\" to {target}} other{\"{name}\" → {target}}}'**
  String filesOperationOneTo(String step, String name, String target);

  /// A file operation in the status bar. step is what it does and whether it still runs
  ///
  /// In en, this message translates to:
  /// **'{step, select, copying{{count, plural, =1{Copying 1 item} other{Copying {count} items}}} copied{{count, plural, =1{Copied 1 item} other{Copied {count} items}}} moving{{count, plural, =1{Moving 1 item} other{Moving {count} items}}} moved{{count, plural, =1{Moved 1 item} other{Moved {count} items}}} trashing{{count, plural, =1{Moving 1 item to the trash} other{Moving {count} items to the trash}}} trashed{{count, plural, =1{Moved 1 item to the trash} other{Moved {count} items to the trash}}} deleting{{count, plural, =1{Deleting 1 item} other{Deleting {count} items}}} deleted{{count, plural, =1{Deleted 1 item} other{Deleted {count} items}}} restoring{{count, plural, =1{Restoring 1 item} other{Restoring {count} items}}} restored{{count, plural, =1{Restored 1 item} other{Restored {count} items}}} other{{count, plural, =1{1 item} other{{count} items}}}}'**
  String filesOperationMany(String step, int count);

  /// A copy or move in the status bar. step is what it does and whether it still runs; target is where the items go
  ///
  /// In en, this message translates to:
  /// **'{step, select, copying{{count, plural, =1{Copying 1 item to {target}} other{Copying {count} items to {target}}}} copied{{count, plural, =1{Copied 1 item to {target}} other{Copied {count} items to {target}}}} moving{{count, plural, =1{Moving 1 item to {target}} other{Moving {count} items to {target}}}} moved{{count, plural, =1{Moved 1 item to {target}} other{Moved {count} items to {target}}}} other{{count, plural, =1{1 item} other{{count} items}}}}'**
  String filesOperationManyTo(String step, int count, String target);

  /// Status bar: how many of the folder's items are selected
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{selected} of 1 item selected} other{{selected} of {count} items selected}}'**
  String filesSelectedOf(int count, int selected);

  /// How many items a folder holds
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String filesItemCount(int count);

  /// Status bar: how many hidden items the folder has
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hidden} other{{count} hidden}}'**
  String filesHiddenCount(int count);

  /// Status bar: the folder shows only items matching a filter
  ///
  /// In en, this message translates to:
  /// **'filtered'**
  String get filesFiltered;

  /// Status bar: you can't change this place
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get filesReadOnly;

  /// No description provided for @filesSomeFailed.
  ///
  /// In en, this message translates to:
  /// **'Some items failed'**
  String get filesSomeFailed;

  /// Every file operation has finished
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get filesOperationsDone;

  /// How many file operations are running
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 operation} other{{count} operations}}'**
  String filesOperationsCount(int count);

  /// For screen readers: the status bar's operations button
  ///
  /// In en, this message translates to:
  /// **'File operations: {status}'**
  String filesOperationsStatus(String status);

  /// No description provided for @filesOperations.
  ///
  /// In en, this message translates to:
  /// **'File operations'**
  String get filesOperations;

  /// Heading of the list of file operations
  ///
  /// In en, this message translates to:
  /// **'Operations'**
  String get filesOperationsHeading;

  /// Button: remove finished operations from the list
  ///
  /// In en, this message translates to:
  /// **'Clear finished'**
  String get filesClearFinished;

  /// How many items an operation has handled so far
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String filesProgressItems(int done, int total);

  /// How much an operation has copied so far, such as 2.1 MB of 8 MB
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String filesProgressBytes(String done, String total);

  /// No description provided for @filesStoppedAfter.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Stopped after 1 item} other{Stopped after {count} items}}'**
  String filesStoppedAfter(int count);

  /// A file operation has finished
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get filesFinished;

  /// Button: stop a file operation (verb)
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get filesStop;

  /// Button: show which items failed and why
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get filesShowDetails;

  /// An item's type
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get filesKindFolder;

  /// An item's type, when it has no extension
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get filesKindFile;

  /// An item's type: its extension in capitals and what kind of file it is
  ///
  /// In en, this message translates to:
  /// **'{kind, select, text{{ext} text} code{{ext} source file} image{{ext} image} audio{{ext} audio} video{{ext} video} archive{{ext} archive} document{{ext} document} other{{ext} file}}'**
  String filesKindOf(String kind, String ext);

  /// Name of the menu of an item's actions
  ///
  /// In en, this message translates to:
  /// **'Item actions'**
  String get filesItemActions;

  /// Name of the menu of the folder's actions
  ///
  /// In en, this message translates to:
  /// **'Folder actions'**
  String get filesFolderActions;

  /// No description provided for @filesNeedsPermission.
  ///
  /// In en, this message translates to:
  /// **'{place} needs your permission'**
  String filesNeedsPermission(String place);

  /// No description provided for @filesNotConnected.
  ///
  /// In en, this message translates to:
  /// **'{place} isn\'t connected'**
  String filesNotConnected(String place);

  /// No description provided for @filesAllowAccessHint.
  ///
  /// In en, this message translates to:
  /// **'Allow access so Files can show and change the files here.'**
  String get filesAllowAccessHint;

  /// No description provided for @filesReconnectHint.
  ///
  /// In en, this message translates to:
  /// **'Reconnect to see its files again.'**
  String get filesReconnectHint;

  /// Button that fixes why a place can't be shown (verb)
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get filesFix;

  /// No description provided for @filesTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get filesTryAgain;

  /// No description provided for @filesNoPermissionFolder.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to open this folder'**
  String get filesNoPermissionFolder;

  /// No description provided for @filesFolderGone.
  ///
  /// In en, this message translates to:
  /// **'This folder no longer exists'**
  String get filesFolderGone;

  /// No description provided for @filesFolderGoneHint.
  ///
  /// In en, this message translates to:
  /// **'It may have been moved, renamed or deleted.'**
  String get filesFolderGoneHint;

  /// No description provided for @filesCantBrowse.
  ///
  /// In en, this message translates to:
  /// **'This place can\'t be browsed'**
  String get filesCantBrowse;

  /// No description provided for @filesCantOpenFolder.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open this folder'**
  String get filesCantOpenFolder;

  /// No description provided for @filesCantOpenFolderHint.
  ///
  /// In en, this message translates to:
  /// **'Check that it is still available, then try again.'**
  String get filesCantOpenFolderHint;

  /// No description provided for @filesGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get filesGoBack;

  /// Button: show the top folder of a place
  ///
  /// In en, this message translates to:
  /// **'Go to {place}'**
  String filesGoTo(String place);

  /// No description provided for @filesTrashEmpty.
  ///
  /// In en, this message translates to:
  /// **'The trash is empty'**
  String get filesTrashEmpty;

  /// No description provided for @filesTrashEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Items you move to the trash stay here until you empty it.'**
  String get filesTrashEmptyHint;

  /// No description provided for @filesNoMatches.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches \"{filter}\"'**
  String filesNoMatches(String filter);

  /// No description provided for @filesFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'This folder is empty'**
  String get filesFolderEmpty;

  /// No description provided for @filesHiddenNotShown.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hidden item not shown.} other{{count} hidden items not shown.}}'**
  String filesHiddenNotShown(int count);

  /// For screen readers: the column the folder is sorted by
  ///
  /// In en, this message translates to:
  /// **'{column}, sorted ascending'**
  String filesSortedAscending(String column);

  /// For screen readers: the column the folder is sorted by
  ///
  /// In en, this message translates to:
  /// **'{column}, sorted descending'**
  String filesSortedDescending(String column);

  /// Trash column heading: the folder an item was deleted from
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get filesColumnFrom;

  /// Trash column heading: when an item was deleted
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get filesColumnDeleted;

  /// For screen readers: the item was cut and moves once pasted (adjective)
  ///
  /// In en, this message translates to:
  /// **'cut'**
  String get filesItemCut;

  /// For screen readers: an item in the trash
  ///
  /// In en, this message translates to:
  /// **'{name}, deleted from {place}'**
  String filesTrashedFrom(String name, String place);

  /// The place deleted items wait in (noun)
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get filesTrash;

  /// Hint in the filter field: show only matching items of this folder
  ///
  /// In en, this message translates to:
  /// **'Filter {folder}'**
  String filesFilterNamed(String folder);

  /// No description provided for @filesCloseFilter.
  ///
  /// In en, this message translates to:
  /// **'Close filter'**
  String get filesCloseFilter;

  /// No description provided for @filesHideSidebar.
  ///
  /// In en, this message translates to:
  /// **'Hide sidebar'**
  String get filesHideSidebar;

  /// No description provided for @filesShowSidebar.
  ///
  /// In en, this message translates to:
  /// **'Show sidebar'**
  String get filesShowSidebar;

  /// For screen readers: the path bar, the folder shown and those above it
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get filesLocation;

  /// For screen readers: type a folder's path instead
  ///
  /// In en, this message translates to:
  /// **'Edit location'**
  String get filesEditLocation;

  /// No description provided for @filesFoldersIn.
  ///
  /// In en, this message translates to:
  /// **'Folders in {folder}'**
  String filesFoldersIn(String folder);

  /// No description provided for @filesCantList.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t list this folder'**
  String get filesCantList;

  /// No description provided for @filesNoFoldersInside.
  ///
  /// In en, this message translates to:
  /// **'No folders inside'**
  String get filesNoFoldersInside;

  /// No description provided for @filesNoMatchingFolders.
  ///
  /// In en, this message translates to:
  /// **'No matching folders'**
  String get filesNoMatchingFolders;

  /// Hint in a field that narrows a list of folders
  ///
  /// In en, this message translates to:
  /// **'Filter folders'**
  String get filesFilterFolders;

  /// A tab's title with the folder or place around it, when two tabs share a name
  ///
  /// In en, this message translates to:
  /// **'{title} — {parent}'**
  String filesTabIn(String title, String parent);

  /// Tab menu: close every other tab
  ///
  /// In en, this message translates to:
  /// **'Close others'**
  String get filesCloseOtherTabs;

  /// No description provided for @filesCloseTabsRight.
  ///
  /// In en, this message translates to:
  /// **'Close tabs to the right'**
  String get filesCloseTabsRight;

  /// Tab menu: close every tab
  ///
  /// In en, this message translates to:
  /// **'Close all'**
  String get filesCloseAllTabs;

  /// No description provided for @filesCloseThisTab.
  ///
  /// In en, this message translates to:
  /// **'Close this tab'**
  String get filesCloseThisTab;

  /// Name of a tab's menu (noun)
  ///
  /// In en, this message translates to:
  /// **'Tab'**
  String get filesTab;

  /// Button and menu listing the open tabs (noun)
  ///
  /// In en, this message translates to:
  /// **'Tabs'**
  String get filesTabs;

  /// For screen readers: how many tabs are open
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 tab} other{{count} tabs}}'**
  String filesTabCount(int count);

  /// For screen readers: a tab and where it sits
  ///
  /// In en, this message translates to:
  /// **'{title}, tab {number} of {total}'**
  String filesTabPosition(String title, int number, int total);

  /// The sidebar's list of drives, folders and devices
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get filesPlaces;

  /// For screen readers: the preview pane (noun)
  ///
  /// In en, this message translates to:
  /// **'Preview of {name}'**
  String filesPreviewOf(String name);

  /// No description provided for @filesClosePreview.
  ///
  /// In en, this message translates to:
  /// **'Close preview'**
  String get filesClosePreview;

  /// When the file last changed
  ///
  /// In en, this message translates to:
  /// **'Modified {date}'**
  String filesModifiedAt(String date);

  /// The preview shows only the start of a long text file
  ///
  /// In en, this message translates to:
  /// **'Showing the first {size}.'**
  String filesShowingFirst(String size);

  /// Button: open the text in an editor, leaving the file as it is
  ///
  /// In en, this message translates to:
  /// **'Edit a copy'**
  String get filesEditCopy;

  /// No description provided for @filesCantPreview.
  ///
  /// In en, this message translates to:
  /// **'Can\'t preview this file'**
  String get filesCantPreview;

  /// No description provided for @filesCantShowImage.
  ///
  /// In en, this message translates to:
  /// **'This image can\'t be shown'**
  String get filesCantShowImage;

  /// The person's own folder, in the sidebar
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get filesPlaceHome;

  /// The Desktop folder, in the sidebar
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get filesPlaceDesktop;

  /// The Documents folder, in the sidebar
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get filesPlaceDocuments;

  /// The Downloads folder, in the sidebar
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get filesPlaceDownloads;

  /// The Pictures folder, in the sidebar
  ///
  /// In en, this message translates to:
  /// **'Pictures'**
  String get filesPlacePictures;

  /// The Music folder, in the sidebar
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get filesPlaceMusic;

  /// The Videos folder, in the sidebar
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get filesPlaceVideos;

  /// Name of the menu of a sidebar place (noun)
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get filesPlace;

  /// Move a pinned folder higher in the list
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get filesMoveUp;

  /// For screen readers: a sidebar section whose places are hidden
  ///
  /// In en, this message translates to:
  /// **'{title}, collapsed'**
  String filesSectionCollapsed(String title);

  /// For screen readers: a sidebar section whose places show
  ///
  /// In en, this message translates to:
  /// **'{title}, expanded'**
  String filesSectionExpanded(String title);

  /// No description provided for @filesClosePlaces.
  ///
  /// In en, this message translates to:
  /// **'Close places'**
  String get filesClosePlaces;

  /// Sidebar heading: folders you pinned
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get filesPinned;

  /// No description provided for @filesNeedsPermissionLong.
  ///
  /// In en, this message translates to:
  /// **'{place} needs your permission before Files can show it.'**
  String filesNeedsPermissionLong(String place);

  /// A place's top folder, in the sidebar
  ///
  /// In en, this message translates to:
  /// **'All files'**
  String get filesAllFiles;

  /// For screen readers: a button that tries again
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open this folder. Try again'**
  String get filesCantOpenRetry;

  /// Beside a sidebar folder that failed to open
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open'**
  String get filesCantOpenShort;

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

  /// Name in Files of a computer's own drive that has no name
  ///
  /// In en, this message translates to:
  /// **'Local disk'**
  String get filesDriveLocal;

  /// Name in Files of a USB drive or memory card that has no name
  ///
  /// In en, this message translates to:
  /// **'USB drive'**
  String get filesDriveUsb;

  /// Name in Files of a network drive that has no name
  ///
  /// In en, this message translates to:
  /// **'Network drive'**
  String get filesDriveNetwork;

  /// Name in Files of a CD or DVD drive that has no name
  ///
  /// In en, this message translates to:
  /// **'Disc drive'**
  String get filesDriveDisc;

  /// A drive's name followed by its Windows drive letter, such as Local disk (C:)
  ///
  /// In en, this message translates to:
  /// **'{name} ({letter}:)'**
  String filesDriveLetter(String name, String letter);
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
