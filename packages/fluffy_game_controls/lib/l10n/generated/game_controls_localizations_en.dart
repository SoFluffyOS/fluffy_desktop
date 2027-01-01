// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'game_controls_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class GameControlsLocalizationsEn extends GameControlsLocalizations {
  GameControlsLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get gameControls => 'Game controls';

  @override
  String get gameControlsOff => 'Turn off game controls (F12)';

  @override
  String get gameControlsOn => 'Turn on game controls (F12)';

  @override
  String get gameStart => 'Play with a keyboard';

  @override
  String get gameStartAbout =>
      'Give the game\'s buttons keys. Some online games don\'t allow this and may ban your account, so check the game\'s rules first.';

  @override
  String get gameStartMove => 'Start with W A S D';

  @override
  String get gameStartShooter => 'Start for a shooter';

  @override
  String get gameStartEmpty => 'Start empty';

  @override
  String get gameHint => 'Click a button in the game to give it a key.';

  @override
  String get gameTapHint => 'Drag it onto the game\'s button.';

  @override
  String gameChatHint(String key) {
    return '$key opens the game\'s chat. Keys write then, until Enter or Esc.';
  }

  @override
  String get gameChatOn => 'This opens the chat: keys write until Enter';

  @override
  String get gameChatOff => 'This doesn\'t open the chat';

  @override
  String get gameTyping => 'Typing. Enter or Esc goes back to playing.';

  @override
  String get gameMoveHint =>
      'Drag it onto the game\'s stick, and its corner to the stick\'s edge.';

  @override
  String gameLookHint(String key, double speed) {
    final intl.NumberFormat speedNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String speedString = speedNumberFormat.format(speed);

    return 'Drag it to an empty place where the game turns the view. $key takes the mouse for it, and Esc gives it back. Speed: $speedString';
  }

  @override
  String get gamePressKey => 'Press a key on the keyboard.';

  @override
  String get gamePressKeyOrMouse =>
      'Press a key on the keyboard, or choose a mouse button here. Mouse buttons work while the mouse turns the view.';

  @override
  String gameKeyUsed(String key) {
    return '$key is already on another control. Press another key.';
  }

  @override
  String gameKeyReserved(String key) {
    return '$key can\'t be used here. Press another key.';
  }

  @override
  String get gameKeyUnknown =>
      'That key can\'t be used here. Press another key.';

  @override
  String get gameAddMove => 'Add movement keys';

  @override
  String get gameAddLook => 'Look around with the mouse';

  @override
  String get gameSlower => 'Turn slower';

  @override
  String get gameFaster => 'Turn faster';

  @override
  String get gameMouseLeft => 'Left mouse button';

  @override
  String get gameMouseRight => 'Right mouse button';

  @override
  String get gameMouseMiddle => 'Middle mouse button';

  @override
  String get gameChangeKey => 'Change the key';

  @override
  String get gameSetWalk => 'Set a walking key';

  @override
  String gameClearWalk(String key) {
    return 'Remove the walking key $key';
  }

  @override
  String get gameRemove => 'Remove this control';

  @override
  String get gameUndo => 'Undo';

  @override
  String get gameMore => 'More';

  @override
  String get gameLabels => 'Key names while playing';

  @override
  String get gameLabelsClear => 'Clear';

  @override
  String get gameLabelsFaint => 'Faint';

  @override
  String get gameLabelsHidden => 'Hidden';

  @override
  String get gameOpenFile => 'Open a controls file';

  @override
  String get gameSaveFile => 'Save as a file';

  @override
  String get gameSaved =>
      'Saved. The file only has the keys and their places in it.';

  @override
  String get gameNotSaved => 'Couldn\'t save the file there.';

  @override
  String get gameNotRead => 'Couldn\'t read that file.';

  @override
  String get gameNotLayout => 'There are no game controls in that file.';

  @override
  String get gameBarDown => 'Move this bar to the bottom';

  @override
  String get gameBarUp => 'Move this bar to the top';

  @override
  String gameTapControl(String key) {
    return 'Tap: $key';
  }

  @override
  String get gameTapNoKey => 'Tap without a key';

  @override
  String gameLookControl(String key) {
    return 'Looking around: $key';
  }

  @override
  String gameMoveControl(String keys) {
    return 'Movement: $keys';
  }

  @override
  String get gameSetUp => 'Set the key for up';

  @override
  String get gameSetLeft => 'Set the key for left';

  @override
  String get gameSetDown => 'Set the key for down';

  @override
  String get gameSetRight => 'Set the key for right';

  @override
  String get gameSetLook => 'Set the key that takes the mouse';

  @override
  String get gameClose => 'Close';

  @override
  String get gameDone => 'Done';
}
