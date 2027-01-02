import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'files_localizations_de.dart';
import 'files_localizations_en.dart';
import 'files_localizations_es.dart';
import 'files_localizations_fr.dart';
import 'files_localizations_id.dart';
import 'files_localizations_it.dart';
import 'files_localizations_ja.dart';
import 'files_localizations_ko.dart';
import 'files_localizations_nl.dart';
import 'files_localizations_pl.dart';
import 'files_localizations_pt.dart';
import 'files_localizations_ru.dart';
import 'files_localizations_th.dart';
import 'files_localizations_tr.dart';
import 'files_localizations_uk.dart';
import 'files_localizations_vi.dart';
import 'files_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of FilesLocalizations
/// returned by `FilesLocalizations.of(context)`.
///
/// Applications need to include `FilesLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/files_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: FilesLocalizations.localizationsDelegates,
///   supportedLocales: FilesLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the FilesLocalizations.supportedLocales
/// property.
abstract class FilesLocalizations {
  FilesLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static FilesLocalizations of(BuildContext context) {
    return Localizations.of<FilesLocalizations>(context, FilesLocalizations)!;
  }

  static const LocalizationsDelegate<FilesLocalizations> delegate =
      _FilesLocalizationsDelegate();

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

  /// A tooltip: a command's name, then its keyboard shortcut
  ///
  /// In en, this message translates to:
  /// **'{name} ({keys})'**
  String withKeys(String name, String keys);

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

  /// Action on an item a search found: goes to the folder that holds it
  ///
  /// In en, this message translates to:
  /// **'Open its folder'**
  String get filesOpenItsFolder;

  /// Action: finds items in this folder and the ones inside it
  ///
  /// In en, this message translates to:
  /// **'Search this folder'**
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

  /// Opens a list of programs to open the file with
  ///
  /// In en, this message translates to:
  /// **'Open with'**
  String get filesOpenWith;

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

  /// Action: hands the selected files to an app of the phone
  ///
  /// In en, this message translates to:
  /// **'Share…'**
  String get filesShare;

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

  /// Action: unpacks a ZIP file or another archive
  ///
  /// In en, this message translates to:
  /// **'Extract'**
  String get filesExtract;

  /// Action: packs the selected items into a ZIP file
  ///
  /// In en, this message translates to:
  /// **'Compress to ZIP file'**
  String get filesCompress;

  /// The name of a new ZIP file that holds several items, without its ending
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get filesArchiveName;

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

  /// Action, and the heading of the window it opens: what is known about an item, such as its size (noun)
  ///
  /// In en, this message translates to:
  /// **'Properties'**
  String get filesProperties;

  /// Label before how many files and folders are inside a folder
  ///
  /// In en, this message translates to:
  /// **'Contains'**
  String get filesContains;

  /// How much is inside a folder, such as 340 files, 12 folders
  ///
  /// In en, this message translates to:
  /// **'{files, plural, =1{1 file} other{{files} files}}, {folders, plural, =1{1 folder} other{{folders} folders}}'**
  String filesInside(int files, int folders);

  /// A size in short and to the byte
  ///
  /// In en, this message translates to:
  /// **'{bytes, plural, =1{{size} (1 byte)} other{{size} ({bytes} bytes)}}'**
  String filesSizeInFull(String size, int bytes);

  /// Under a folder's size and count
  ///
  /// In en, this message translates to:
  /// **'Some folders couldn\'t be read, so there may be more.'**
  String get filesUnreadInside;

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

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Undo extract'**
  String get filesUndoExtract;

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Undo compress'**
  String get filesUndoCompress;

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

  /// No description provided for @filesProblemUnreadable.
  ///
  /// In en, this message translates to:
  /// **'This file is damaged, or packed in a way Files can\'t open.'**
  String get filesProblemUnreadable;

  /// No description provided for @filesProblemLocked.
  ///
  /// In en, this message translates to:
  /// **'This ZIP file has a password.'**
  String get filesProblemLocked;

  /// No description provided for @filesProblemWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'That password isn\'t right.'**
  String get filesProblemWrongPassword;

  /// Asks for the password of an archive
  ///
  /// In en, this message translates to:
  /// **'Password for \"{name}\"'**
  String filesPasswordTitle(String name);

  /// No description provided for @filesPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get filesPassword;

  /// No description provided for @filesPasswordShow.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get filesPasswordShow;

  /// No description provided for @filesPasswordHide.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get filesPasswordHide;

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
  /// **'{kind, select, copy{Couldn\'t copy \"{name}\"} move{Couldn\'t move \"{name}\"} trash{Couldn\'t move \"{name}\" to the trash} delete{Couldn\'t delete \"{name}\"} restore{Couldn\'t restore \"{name}\"} extract{Couldn\'t extract \"{name}\"} compress{Couldn\'t compress \"{name}\"} other{Couldn\'t finish with \"{name}\"}}'**
  String filesFailedOne(String kind, String name);

  /// Heading when every item of a file operation failed
  ///
  /// In en, this message translates to:
  /// **'{kind, select, copy{Couldn\'t copy the items} move{Couldn\'t move the items} trash{Couldn\'t move the items to the trash} delete{Couldn\'t delete the items} restore{Couldn\'t restore the items} extract{Couldn\'t extract the items} compress{Couldn\'t compress the items} other{Couldn\'t finish with the items}}'**
  String filesFailedAll(String kind);

  /// Heading when some items of a file operation failed
  ///
  /// In en, this message translates to:
  /// **'{kind, select, copy{{count, plural, =1{1 item couldn\'t be copied} other{{count} items couldn\'t be copied}}} move{{count, plural, =1{1 item couldn\'t be moved} other{{count} items couldn\'t be moved}}} trash{{count, plural, =1{1 item couldn\'t be moved to the trash} other{{count} items couldn\'t be moved to the trash}}} delete{{count, plural, =1{1 item couldn\'t be deleted} other{{count} items couldn\'t be deleted}}} restore{{count, plural, =1{1 item couldn\'t be restored} other{{count} items couldn\'t be restored}}} extract{{count, plural, =1{1 item couldn\'t be extracted} other{{count} items couldn\'t be extracted}}} compress{{count, plural, =1{1 item couldn\'t be compressed} other{{count} items couldn\'t be compressed}}} other{{count, plural, =1{1 item failed} other{{count} items failed}}}}'**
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
  /// **'{step, select, copying{Copying \"{name}\"} copied{Copied \"{name}\"} moving{Moving \"{name}\"} moved{Moved \"{name}\"} trashing{Moving \"{name}\" to the trash} trashed{Moved \"{name}\" to the trash} deleting{Deleting \"{name}\"} deleted{Deleted \"{name}\"} restoring{Restoring \"{name}\"} restored{Restored \"{name}\"} extracting{Extracting \"{name}\"} extracted{Extracted \"{name}\"} compressing{Compressing \"{name}\"} compressed{Compressed \"{name}\"} other{\"{name}\"}}'**
  String filesOperationOne(String step, String name);

  /// A copy or move in the status bar. step is what it does and whether it still runs; target is where the items go
  ///
  /// In en, this message translates to:
  /// **'{step, select, copying{Copying \"{name}\" to {target}} copied{Copied \"{name}\" to {target}} moving{Moving \"{name}\" to {target}} moved{Moved \"{name}\" to {target}} other{\"{name}\" → {target}}}'**
  String filesOperationOneTo(String step, String name, String target);

  /// A file operation in the status bar. step is what it does and whether it still runs
  ///
  /// In en, this message translates to:
  /// **'{step, select, copying{{count, plural, =1{Copying 1 item} other{Copying {count} items}}} copied{{count, plural, =1{Copied 1 item} other{Copied {count} items}}} moving{{count, plural, =1{Moving 1 item} other{Moving {count} items}}} moved{{count, plural, =1{Moved 1 item} other{Moved {count} items}}} trashing{{count, plural, =1{Moving 1 item to the trash} other{Moving {count} items to the trash}}} trashed{{count, plural, =1{Moved 1 item to the trash} other{Moved {count} items to the trash}}} deleting{{count, plural, =1{Deleting 1 item} other{Deleting {count} items}}} deleted{{count, plural, =1{Deleted 1 item} other{Deleted {count} items}}} restoring{{count, plural, =1{Restoring 1 item} other{Restoring {count} items}}} restored{{count, plural, =1{Restored 1 item} other{Restored {count} items}}} extracting{{count, plural, =1{Extracting 1 item} other{Extracting {count} items}}} extracted{{count, plural, =1{Extracted 1 item} other{Extracted {count} items}}} compressing{{count, plural, =1{Compressing 1 item} other{Compressing {count} items}}} compressed{{count, plural, =1{Compressed 1 item} other{Compressed {count} items}}} other{{count, plural, =1{1 item} other{{count} items}}}}'**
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

  /// Shown while nothing is found yet
  ///
  /// In en, this message translates to:
  /// **'Searching the folders inside…'**
  String get filesSearching;

  /// Status bar, after the number of items: the search goes on
  ///
  /// In en, this message translates to:
  /// **'searching the folders inside…'**
  String get filesSearchingStill;

  /// Status bar, after the number of items: a search found more than it shows
  ///
  /// In en, this message translates to:
  /// **'only the first ones found are shown'**
  String get filesFoundMore;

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

  /// Hint in the search field: finds items in this folder and the ones inside it
  ///
  /// In en, this message translates to:
  /// **'Search {folder}'**
  String filesFilterNamed(String folder);

  /// No description provided for @filesCloseFilter.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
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

  /// For screen readers: the path bar, the folder shown and those above it. Also the label before the folder an item is in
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

class _FilesLocalizationsDelegate
    extends LocalizationsDelegate<FilesLocalizations> {
  const _FilesLocalizationsDelegate();

  @override
  Future<FilesLocalizations> load(Locale locale) {
    return SynchronousFuture<FilesLocalizations>(
      lookupFilesLocalizations(locale),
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
  bool shouldReload(_FilesLocalizationsDelegate old) => false;
}

FilesLocalizations lookupFilesLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return FilesLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return FilesLocalizationsDe();
    case 'en':
      return FilesLocalizationsEn();
    case 'es':
      return FilesLocalizationsEs();
    case 'fr':
      return FilesLocalizationsFr();
    case 'id':
      return FilesLocalizationsId();
    case 'it':
      return FilesLocalizationsIt();
    case 'ja':
      return FilesLocalizationsJa();
    case 'ko':
      return FilesLocalizationsKo();
    case 'nl':
      return FilesLocalizationsNl();
    case 'pl':
      return FilesLocalizationsPl();
    case 'pt':
      return FilesLocalizationsPt();
    case 'ru':
      return FilesLocalizationsRu();
    case 'th':
      return FilesLocalizationsTh();
    case 'tr':
      return FilesLocalizationsTr();
    case 'uk':
      return FilesLocalizationsUk();
    case 'vi':
      return FilesLocalizationsVi();
    case 'zh':
      return FilesLocalizationsZh();
  }

  throw FlutterError(
    'FilesLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
