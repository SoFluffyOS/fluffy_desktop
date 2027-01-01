import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'game_controls_localizations_en.dart';
import 'game_controls_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of GameControlsLocalizations
/// returned by `GameControlsLocalizations.of(context)`.
///
/// Applications need to include `GameControlsLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/game_controls_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: GameControlsLocalizations.localizationsDelegates,
///   supportedLocales: GameControlsLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the GameControlsLocalizations.supportedLocales
/// property.
abstract class GameControlsLocalizations {
  GameControlsLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static GameControlsLocalizations of(BuildContext context) {
    return Localizations.of<GameControlsLocalizations>(
      context,
      GameControlsLocalizations,
    )!;
  }

  static const LocalizationsDelegate<GameControlsLocalizations> delegate =
      _GameControlsLocalizationsDelegate();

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
    Locale('en'),
    Locale('vi'),
  ];

  /// In the window menu of a phone's game: puts keys over the game's buttons, to play it with a keyboard
  ///
  /// In en, this message translates to:
  /// **'Game controls'**
  String get gameControls;

  /// Title bar button while keys play the game: turns that off, so keys type again
  ///
  /// In en, this message translates to:
  /// **'Turn off game controls (F12)'**
  String get gameControlsOff;

  /// No description provided for @gameControlsOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on game controls (F12)'**
  String get gameControlsOn;

  /// Heading when a game has no controls yet
  ///
  /// In en, this message translates to:
  /// **'Play with a keyboard'**
  String get gameStart;

  /// No description provided for @gameStartAbout.
  ///
  /// In en, this message translates to:
  /// **'Give the game\'s buttons keys. Some online games don\'t allow this and may ban your account, so check the game\'s rules first.'**
  String get gameStartAbout;

  /// Button: starts with a movement stick on the keys W, A, S and D
  ///
  /// In en, this message translates to:
  /// **'Start with W A S D'**
  String get gameStartMove;

  /// Button: starts with what a shooting game has, a movement stick, the mouse for looking around, and the left mouse button for firing
  ///
  /// In en, this message translates to:
  /// **'Start for a shooter'**
  String get gameStartShooter;

  /// Button: starts without any control
  ///
  /// In en, this message translates to:
  /// **'Start empty'**
  String get gameStartEmpty;

  /// No description provided for @gameHint.
  ///
  /// In en, this message translates to:
  /// **'Click a button in the game to give it a key.'**
  String get gameHint;

  /// No description provided for @gameTapHint.
  ///
  /// In en, this message translates to:
  /// **'Drag it onto the game\'s button.'**
  String get gameTapHint;

  /// Enter and Esc are the names of keys
  ///
  /// In en, this message translates to:
  /// **'{key} opens the game\'s chat. Keys write then, until Enter or Esc.'**
  String gameChatHint(String key);

  /// Button: says that the chosen button of the game opens its chat
  ///
  /// In en, this message translates to:
  /// **'This opens the chat: keys write until Enter'**
  String get gameChatOn;

  /// No description provided for @gameChatOff.
  ///
  /// In en, this message translates to:
  /// **'This doesn\'t open the chat'**
  String get gameChatOff;

  /// Over the game while keys write in its chat
  ///
  /// In en, this message translates to:
  /// **'Typing. Enter or Esc goes back to playing.'**
  String get gameTyping;

  /// No description provided for @gameMoveHint.
  ///
  /// In en, this message translates to:
  /// **'Drag it onto the game\'s stick, and its corner to the stick\'s edge.'**
  String get gameMoveHint;

  /// Esc is the name of the key
  ///
  /// In en, this message translates to:
  /// **'Drag it to an empty place where the game turns the view. {key} takes the mouse for it, and Esc gives it back. Speed: {speed}'**
  String gameLookHint(String key, double speed);

  /// No description provided for @gamePressKey.
  ///
  /// In en, this message translates to:
  /// **'Press a key on the keyboard.'**
  String get gamePressKey;

  /// No description provided for @gamePressKeyOrMouse.
  ///
  /// In en, this message translates to:
  /// **'Press a key on the keyboard, or choose a mouse button here. Mouse buttons work while the mouse turns the view.'**
  String get gamePressKeyOrMouse;

  /// No description provided for @gameKeyUsed.
  ///
  /// In en, this message translates to:
  /// **'{key} is already on another control. Press another key.'**
  String gameKeyUsed(String key);

  /// No description provided for @gameKeyReserved.
  ///
  /// In en, this message translates to:
  /// **'{key} can\'t be used here. Press another key.'**
  String gameKeyReserved(String key);

  /// No description provided for @gameKeyUnknown.
  ///
  /// In en, this message translates to:
  /// **'That key can\'t be used here. Press another key.'**
  String get gameKeyUnknown;

  /// Button: adds a movement stick on four keys
  ///
  /// In en, this message translates to:
  /// **'Add movement keys'**
  String get gameAddMove;

  /// Button: adds a circle where the mouse turns the game's view
  ///
  /// In en, this message translates to:
  /// **'Look around with the mouse'**
  String get gameAddLook;

  /// No description provided for @gameSlower.
  ///
  /// In en, this message translates to:
  /// **'Turn slower'**
  String get gameSlower;

  /// No description provided for @gameFaster.
  ///
  /// In en, this message translates to:
  /// **'Turn faster'**
  String get gameFaster;

  /// No description provided for @gameMouseLeft.
  ///
  /// In en, this message translates to:
  /// **'Left mouse button'**
  String get gameMouseLeft;

  /// No description provided for @gameMouseRight.
  ///
  /// In en, this message translates to:
  /// **'Right mouse button'**
  String get gameMouseRight;

  /// No description provided for @gameMouseMiddle.
  ///
  /// In en, this message translates to:
  /// **'Middle mouse button'**
  String get gameMouseMiddle;

  /// No description provided for @gameChangeKey.
  ///
  /// In en, this message translates to:
  /// **'Change the key'**
  String get gameChangeKey;

  /// Button: chooses a key that makes the movement stick go half as far while held, so the character walks and doesn't run
  ///
  /// In en, this message translates to:
  /// **'Set a walking key'**
  String get gameSetWalk;

  /// No description provided for @gameClearWalk.
  ///
  /// In en, this message translates to:
  /// **'Remove the walking key {key}'**
  String gameClearWalk(String key);

  /// No description provided for @gameRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove this control'**
  String get gameRemove;

  /// Button: takes the last change back
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get gameUndo;

  /// Button: opens a menu with more to do
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get gameMore;

  /// No description provided for @gameLabels.
  ///
  /// In en, this message translates to:
  /// **'Key names while playing'**
  String get gameLabels;

  /// How the key names show: easy to see
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get gameLabelsClear;

  /// No description provided for @gameLabelsFaint.
  ///
  /// In en, this message translates to:
  /// **'Faint'**
  String get gameLabelsFaint;

  /// No description provided for @gameLabelsHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get gameLabelsHidden;

  /// Button and menu entry: takes the controls from a file someone gave
  ///
  /// In en, this message translates to:
  /// **'Open a controls file'**
  String get gameOpenFile;

  /// No description provided for @gameSaveFile.
  ///
  /// In en, this message translates to:
  /// **'Save as a file'**
  String get gameSaveFile;

  /// No description provided for @gameSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved. The file only has the keys and their places in it.'**
  String get gameSaved;

  /// No description provided for @gameNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the file there.'**
  String get gameNotSaved;

  /// No description provided for @gameNotRead.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that file.'**
  String get gameNotRead;

  /// No description provided for @gameNotLayout.
  ///
  /// In en, this message translates to:
  /// **'There are no game controls in that file.'**
  String get gameNotLayout;

  /// No description provided for @gameBarDown.
  ///
  /// In en, this message translates to:
  /// **'Move this bar to the bottom'**
  String get gameBarDown;

  /// No description provided for @gameBarUp.
  ///
  /// In en, this message translates to:
  /// **'Move this bar to the top'**
  String get gameBarUp;

  /// Read by a screen reader: a control that taps the game, and its key
  ///
  /// In en, this message translates to:
  /// **'Tap: {key}'**
  String gameTapControl(String key);

  /// No description provided for @gameTapNoKey.
  ///
  /// In en, this message translates to:
  /// **'Tap without a key'**
  String get gameTapNoKey;

  /// Read by a screen reader: the circle where the mouse turns the view, and the key that takes the mouse for it
  ///
  /// In en, this message translates to:
  /// **'Looking around: {key}'**
  String gameLookControl(String key);

  /// Read by a screen reader: the movement stick, and its keys
  ///
  /// In en, this message translates to:
  /// **'Movement: {keys}'**
  String gameMoveControl(String keys);

  /// No description provided for @gameSetUp.
  ///
  /// In en, this message translates to:
  /// **'Set the key for up'**
  String get gameSetUp;

  /// No description provided for @gameSetLeft.
  ///
  /// In en, this message translates to:
  /// **'Set the key for left'**
  String get gameSetLeft;

  /// No description provided for @gameSetDown.
  ///
  /// In en, this message translates to:
  /// **'Set the key for down'**
  String get gameSetDown;

  /// No description provided for @gameSetRight.
  ///
  /// In en, this message translates to:
  /// **'Set the key for right'**
  String get gameSetRight;

  /// No description provided for @gameSetLook.
  ///
  /// In en, this message translates to:
  /// **'Set the key that takes the mouse'**
  String get gameSetLook;

  /// Button: closes the panel without starting
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get gameClose;

  /// No description provided for @gameDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get gameDone;
}

class _GameControlsLocalizationsDelegate
    extends LocalizationsDelegate<GameControlsLocalizations> {
  const _GameControlsLocalizationsDelegate();

  @override
  Future<GameControlsLocalizations> load(Locale locale) {
    return SynchronousFuture<GameControlsLocalizations>(
      lookupGameControlsLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_GameControlsLocalizationsDelegate old) => false;
}

GameControlsLocalizations lookupGameControlsLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return GameControlsLocalizationsEn();
    case 'vi':
      return GameControlsLocalizationsVi();
  }

  throw FlutterError(
    'GameControlsLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
