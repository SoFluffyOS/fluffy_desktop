import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'fingers.dart';
import 'key.dart';
import 'layout.dart';
import 'spot.dart';
import 'store.dart';

/// Why a key wasn't taken for a control.
enum KeyProblem {
  /// Another control has it.
  used,

  /// The controls or the system need it, or it has no place on a keyboard.
  reserved,
}

/// How taking a layout out or in as a file went.
enum GameNotice { saved, notSaved, notRead, notLayout }

/// The controls over one game: playing with them, and changing them.
///
/// The host shows a `GameControlsLayer` over the game's picture, gives every
/// key event to [keyEvent] before the game gets it, and calls [liftAll] when
/// the game loses the keyboard.
///
/// While [looking], the mouse turns the view. The host should hold its
/// pointer then, so that no edge of the screen stops it.
class GameControls extends ChangeNotifier {
  GameControls({required FingerSink onFinger, this.onSaved, this.files})
    : _fingers = GameFingers(onFinger);

  /// Told when the person is done changing the layout.
  final ValueChanged<GameLayout>? onSaved;

  /// How layouts go out and in as files. Null leaves that out.
  final GameLayoutFiles? files;

  final GameFingers _fingers;

  GameLayout get layout => _layout;
  GameLayout _layout = const GameLayout();

  /// Whether keys play the game now.
  bool get playing => _on && !_typing && !_editing && !_layout.isEmpty;
  bool _on = true;

  /// Whether keys write in the game's chat, which a key of the controls
  /// opened, until Enter, Escape or F12.
  bool get typing => _typing;
  bool _typing = false;

  /// Whether the person is changing the controls. The game gets no input.
  bool get editing => _editing;
  bool _editing = false;

  /// The control being changed.
  int? get selected => _selected;
  int? _selected;

  /// What the next key is for, while one is awaited.
  KeySlot? get waiting => _waiting;
  KeySlot? _waiting;

  /// Whether the mouse turns the view now.
  bool get looking => _looking;
  bool _looking = false;

  int? get _look {
    final index = _layout.controls.indexWhere((c) => c is LookControl);
    return index < 0 ? null : index;
  }

  /// Why the last key wasn't taken, and its name.
  (KeyProblem, String)? get problem => _problem;
  (KeyProblem, String)? _problem;

  /// How the last file went, until the next change.
  GameNotice? get notice => _notice;
  GameNotice? _notice;

  /// Takes the layout the host kept for the game.
  void load(GameLayout layout) {
    if (_editing) return;
    _layout = layout;
    _play();
  }

  /// The size of the game's picture, in the points fingers come in.
  void resize(Size size) => _fingers.size = size;

  /// Whether [key] is down in a control, or has the mouse turn the view.
  bool isActive(KeySlot slot, GameKey key) =>
      slot == KeySlot.look ? _looking : _fingers.isDown(key.usage);

  /// Whether [event] belongs to the controls even where it is a shortcut of
  /// the host, as Ctrl+W may close a window.
  bool claims(KeyEvent event) {
    if (_editing) return _waiting != null;
    if (_looking && event.physicalKey == PhysicalKeyboardKey.escape) {
      return true;
    }
    return playing && _layout.find(event.physicalKey.usbHidUsage) != null;
  }

  /// What the controls do with [event]. Null leaves it to the game.
  KeyEventResult? keyEvent(KeyEvent event) {
    if (_editing) return _editKey(event);
    final usage = event.physicalKey.usbHidUsage;
    if (event is KeyUpEvent) {
      final found = _layout.find(usage);
      if (!_fingers.release(usage)) return null;
      if (found case (final index, _)) {
        if (_layout.controls[index] case TapControl(opensChat: true)) {
          final looking = _looking;
          _typing = true;
          _play();
          _lookAfter = looking;
        }
      }
      notifyListeners();
      return KeyEventResult.handled;
    }
    if (event.physicalKey == GameKey.toggle && !_layout.isEmpty) {
      if (event is KeyDownEvent) toggle();
      return KeyEventResult.handled;
    }
    if (_typing &&
        event is KeyDownEvent &&
        _endsTyping.contains(event.physicalKey)) {
      _playOn();
      // The chat sends or closes with it.
      return null;
    }
    if (!playing) return null;
    if (_looking && event.physicalKey == PhysicalKeyboardKey.escape) {
      if (event is KeyDownEvent) stopLooking();
      return KeyEventResult.handled;
    }
    // A key held since before the controls had it repeats, and is no press.
    if (event is KeyRepeatEvent) {
      return _layout.find(usage) == null ? null : KeyEventResult.handled;
    }
    if (_layout.find(usage) case (_, KeySlot.look)) {
      _looking ? stopLooking() : _startLooking();
      return KeyEventResult.handled;
    }
    if (!_fingers.press(usage)) return null;
    notifyListeners();
    return KeyEventResult.handled;
  }

  static final _endsTyping = {
    PhysicalKeyboardKey.enter,
    PhysicalKeyboardKey.numpadEnter,
    PhysicalKeyboardKey.escape,
  };

  /// Whether the mouse turned the view before the chat opened.
  bool _lookAfter = false;

  /// Plays again after typing, as before it.
  void _playOn() {
    final look = _lookAfter;
    _typing = false;
    _play();
    if (look) _startLooking();
  }

  // The mouse.

  int _buttons = 0;

  void _startLooking() {
    _looking = true;
    _buttons = 0;
    notifyListeners();
  }

  /// Gives the pointer back. Keys go on playing.
  void stopLooking() {
    if (_disposed || !_looking) return;
    _looking = false;
    _fingers.endTurn();
    notifyListeners();
  }

  /// The mouse went [by] while [looking].
  void turn(Offset by) {
    if (!_looking) return;
    if (_look case final index?) _fingers.turn(index, by);
  }

  /// The mouse's [buttons] that are down now, as in a [PointerEvent]. While
  /// [looking] they press the controls that have them.
  void mouseButtons(int buttons) {
    if (!_looking || buttons == _buttons) return;
    for (final (flag, key) in const [
      (kPrimaryMouseButton, GameKey.mouseLeft),
      (kSecondaryMouseButton, GameKey.mouseRight),
      (kMiddleMouseButton, GameKey.mouseMiddle),
    ]) {
      if ((buttons ^ _buttons) & flag == 0) continue;
      if (buttons & flag != 0) {
        _fingers.press(key.usage);
      } else {
        _fingers.release(key.usage);
      }
    }
    _buttons = buttons;
    notifyListeners();
  }

  /// Lifts every finger and gives the pointer back, as when the game loses
  /// the keyboard.
  ///
  /// A window may let go of the game after the host disposed these.
  void liftAll() {
    if (_disposed) return;
    _looking = false;
    _lookAfter = false;
    _fingers.liftAll();
    notifyListeners();
  }

  /// Turns the controls off, so keys type again, and back on.
  void toggle() {
    if (_typing) return _playOn();
    _on = !_on;
    _play();
  }

  void _play() {
    _looking = false;
    _lookAfter = false;
    _fingers.layout = playing ? _layout : const GameLayout();
    notifyListeners();
  }

  // Changing the controls.

  void edit() {
    if (_editing) return;
    _editing = true;
    _typing = false;
    _before.clear();
    _step = null;
    _play();
  }

  /// Ends the changes and keeps them. Controls without a key go.
  void done() {
    if (!_editing) return;
    _layout = GameLayout(
      controls: [
        for (final control in _layout.controls)
          if (control.keys.isNotEmpty) control,
      ],
      labels: _layout.labels,
    );
    _editing = false;
    _on = true;
    _selected = null;
    _waiting = null;
    _problem = null;
    _notice = null;
    _before.clear();
    _play();
    onSaved?.call(_layout);
  }

  /// The layouts before each change, the newest last.
  final _before = <GameLayout>[];

  /// What the last change was, so that a drag is one change.
  Object? _step;

  bool get canUndo => _before.isNotEmpty;

  void _remember([Object? step]) {
    _notice = null;
    if (step != null && step == _step) return;
    _step = step;
    _before.add(_layout);
  }

  /// Takes the last change back.
  void undo() {
    if (!_editing || _before.isEmpty) return;
    _layout = _before.removeLast();
    _step = null;
    _selected = null;
    _waiting = null;
    _problem = null;
    _notice = null;
    _dropKeyless();
    notifyListeners();
  }

  /// Puts the layout of a file the person picks in place of this one.
  Future<void> openFile() => _withFiles((files) async {
    final text = await files.open();
    if (text == null) return null;
    final layout = GameLayout.decode(text);
    if (layout == null || layout.isEmpty) return GameNotice.notLayout;
    if (_disposed || !_editing) return null;
    _remember();
    _selected = null;
    _waiting = null;
    _layout = layout;
    return null;
  }, GameNotice.notRead);

  /// Writes this layout to a file where the person wants it.
  Future<void> saveFile() => _withFiles(
    (files) async =>
        await files.save(_layout.encode()) ? GameNotice.saved : null,
    GameNotice.notSaved,
  );

  Future<void> _withFiles(
    Future<GameNotice?> Function(GameLayoutFiles files) run,
    GameNotice failed,
  ) async {
    final files = this.files;
    if (files == null || !_editing) return;
    GameNotice? notice;
    try {
      notice = await run(files);
    } on Exception {
      notice = failed;
    }
    if (_disposed || !_editing) return;
    _notice = notice;
    notifyListeners();
  }

  /// Puts a control on the game's button at [at], and waits for its key.
  void addTap(Spot at) {
    _dropKeyless();
    _add(TapControl(at));
    awaitKey(KeySlot.press);
  }

  /// Adds a stick with W, A, S and D, or what of them is free.
  void addMove() {
    _dropKeyless();
    var stick = MoveControl.usual() as GameControl;
    for (final MapEntry(key: slot, value: key) in [...stick.keys.entries]) {
      if (_layout.find(key.usage) != null) stick = stick.withKey(slot, null);
    }
    _add(stick);
    notifyListeners();
  }

  /// Adds the circle where the mouse turns the view.
  void addLook() {
    _dropKeyless();
    final look = LookControl.usual();
    final free = _layout.find(look.keys[KeySlot.look]!.usage) == null;
    _add(free ? look : look.withKey(KeySlot.look, null));
    free ? notifyListeners() : awaitKey(KeySlot.look);
  }

  /// What a shooter has: a stick, turning with the mouse, and the button
  /// that fires, on the left mouse button.
  void addShooter() {
    final changes = _before.length;
    addMove();
    addLook();
    _add(
      TapControl(
        const Spot(SpotSide.end, SpotSide.end, -.25, -.3),
        GameKey.mouseLeft,
      ),
    );
    // Taken back at once too.
    _before.length = changes + 1;
    notifyListeners();
  }

  void _add(GameControl control) {
    _remember();
    _set([..._layout.controls, control]);
    _selected = _layout.controls.length - 1;
    _waiting = null;
    _problem = null;
  }

  void select(int? index) {
    final chosen = index == null ? null : _layout.controls[index];
    _waiting = null;
    _dropKeyless(but: chosen);
    _selected = chosen == null ? null : _layout.controls.indexOf(chosen);
    _problem = null;
    _notice = null;
    _step = null;
    notifyListeners();
  }

  /// Waits for the key of [slot] in the selected control.
  void awaitKey(KeySlot slot) {
    if (_selected == null) return;
    _waiting = slot;
    _problem = null;
    notifyListeners();
  }

  void move(int index, Spot to) =>
      _replace(index, _layout.controls[index].movedTo(to), step: #move);

  void resizeControl(int index, double radius) {
    if (_layout.controls[index] case final RoundControl round) {
      _replace(index, round.sized(radius), step: #size);
    }
  }

  /// Makes the mouse turn the view a step faster or slower.
  void pace({required bool faster}) {
    final index = _look;
    if (index == null) return;
    if (_layout.controls[index] case final LookControl look) {
      _replace(index, look.paced(faster: faster));
    }
  }

  /// Says whether the selected button opens the game's chat.
  void setChat({required bool opens}) {
    final index = _selected;
    if (index == null) return;
    if (_layout.controls[index] case final TapControl tap) {
      _replace(index, tap.withChat(opens: opens));
    }
  }

  /// Takes the key of [slot] away from the selected control.
  void clearKey(KeySlot slot) {
    if (_selected case final index?) {
      _replace(index, _layout.controls[index].withKey(slot, null));
    }
  }

  void removeSelected() {
    final index = _selected;
    if (index == null) return;
    _remember();
    _set([..._layout.controls]..removeAt(index));
    _selected = null;
    _waiting = null;
    _problem = null;
    notifyListeners();
  }

  /// How much the keys' names show while playing.
  void showLabels(LabelStrength labels) {
    if (labels == _layout.labels) return;
    _remember();
    _layout = GameLayout(controls: _layout.controls, labels: labels);
    notifyListeners();
  }

  KeyEventResult _editKey(KeyEvent event) {
    if (event is! KeyDownEvent) {
      return _waiting == null ? KeyEventResult.ignored : KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      if (_selected != null) {
        select(null);
      } else {
        done();
      }
      return KeyEventResult.handled;
    }
    if (_waiting == null &&
        event.logicalKey == LogicalKeyboardKey.keyZ &&
        (HardwareKeyboard.instance.isControlPressed ||
            HardwareKeyboard.instance.isMetaPressed)) {
      undo();
      return KeyEventResult.handled;
    }
    if (_waiting == null || _selected == null) return KeyEventResult.ignored;
    if (GameKey.of(event) case final key?) {
      take(key);
    } else {
      _problem = (KeyProblem.reserved, event.logicalKey.keyLabel);
      notifyListeners();
    }
    return KeyEventResult.handled;
  }

  /// Gives the slot that waits for a key [key].
  void take(GameKey key) {
    final slot = _waiting, index = _selected;
    if (slot == null || index == null) return;
    if (_layout.find(key.usage) case final found? when found != (index, slot)) {
      _problem = (KeyProblem.used, key.label);
    } else {
      _waiting = null;
      _problem = null;
      final control = _layout.controls[index],
          next = control.withKey(slot, key);
      if (control.keys.isNotEmpty) return _replace(index, next);
      // Its first key belongs to the change that added it.
      _set([..._layout.controls]..[index] = next);
    }
    notifyListeners();
  }

  /// A tap nobody gave a key has no use.
  void _dropKeyless({GameControl? but}) => _set([
    for (final control in _layout.controls)
      if (control.keys.isNotEmpty || identical(control, but)) control,
  ]);

  void _replace(int index, GameControl control, {Symbol? step}) {
    _remember(step == null ? null : (step, index));
    _set([..._layout.controls]..[index] = control);
    notifyListeners();
  }

  void _set(List<GameControl> controls) =>
      _layout = GameLayout(controls: controls, labels: _layout.labels);

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    _looking = false;
    _fingers.liftAll();
    super.dispose();
  }
}
