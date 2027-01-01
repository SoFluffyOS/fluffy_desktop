import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'fingers.dart';
import 'key.dart';
import 'layout.dart';
import 'spot.dart';

/// Why a key wasn't taken for a control.
enum KeyProblem {
  /// Another control has it.
  used,

  /// The controls or the system need it, or it has no place on a keyboard.
  reserved,
}

/// The controls over one game: playing with them, and changing them.
///
/// The host shows a `GameControlsLayer` over the game's picture, gives every
/// key event to [keyEvent] before the game gets it, and calls [liftAll] when
/// the game loses the keyboard.
class GameControls extends ChangeNotifier {
  GameControls({required FingerSink onFinger, this.onSaved})
    : _fingers = GameFingers(onFinger);

  /// Told when the person is done changing the layout.
  final ValueChanged<GameLayout>? onSaved;

  final GameFingers _fingers;

  GameLayout get layout => _layout;
  GameLayout _layout = const GameLayout();

  /// Whether keys play the game now.
  bool get playing => _on && !_editing && !_layout.isEmpty;
  bool _on = true;

  /// Whether the person is changing the controls. The game gets no input.
  bool get editing => _editing;
  bool _editing = false;

  /// The control being changed.
  int? get selected => _selected;
  int? _selected;

  /// What the next key is for, while one is awaited.
  KeySlot? get waiting => _waiting;
  KeySlot? _waiting;

  /// Why the last key wasn't taken, and its name.
  (KeyProblem, String)? get problem => _problem;
  (KeyProblem, String)? _problem;

  /// Takes the layout the host kept for the game.
  void load(GameLayout layout) {
    if (_editing) return;
    _layout = layout;
    _play();
  }

  /// The size of the game's picture, in the points fingers come in.
  void resize(Size size) => _fingers.size = size;

  /// Whether the key at [usage] is down in a control.
  bool isDown(int usage) => _fingers.isDown(usage);

  /// Whether [event] belongs to the controls even where it is a shortcut of
  /// the host, as Ctrl+W may close a window.
  bool claims(KeyEvent event) {
    if (_editing) return _waiting != null;
    return playing && _layout.find(event.physicalKey.usbHidUsage) != null;
  }

  /// What the controls do with [event]. Null leaves it to the game.
  KeyEventResult? keyEvent(KeyEvent event) {
    if (_editing) return _editKey(event);
    final usage = event.physicalKey.usbHidUsage;
    if (event is KeyUpEvent) {
      if (!_fingers.release(usage)) return null;
      notifyListeners();
      return KeyEventResult.handled;
    }
    if (event.physicalKey == GameKey.toggle && !_layout.isEmpty) {
      if (event is KeyDownEvent) toggle();
      return KeyEventResult.handled;
    }
    if (!playing) return null;
    // A key held since before the controls had it repeats, and is no press.
    if (event is KeyRepeatEvent) {
      return _layout.find(usage) == null ? null : KeyEventResult.handled;
    }
    if (!_fingers.press(usage)) return null;
    notifyListeners();
    return KeyEventResult.handled;
  }

  /// Lifts every finger, as when the game loses the keyboard.
  ///
  /// A window may let go of the game after the host disposed these.
  void liftAll() {
    if (_disposed) return;
    _fingers.liftAll();
    notifyListeners();
  }

  /// Turns the controls off, so keys type again, and back on.
  void toggle() {
    _on = !_on;
    _play();
  }

  void _play() {
    _fingers.layout = playing ? _layout : const GameLayout();
    notifyListeners();
  }

  // Changing the controls.

  void edit() {
    if (_editing) return;
    _editing = true;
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
    _play();
    onSaved?.call(_layout);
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

  void _add(GameControl control) {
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
      _replace(index, _layout.controls[index].movedTo(to));

  void resizeMove(int index, double radius) {
    if (_layout.controls[index] case final MoveControl stick) {
      _replace(index, stick.sized(radius));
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
    _set([..._layout.controls]..removeAt(index));
    _selected = null;
    _waiting = null;
    _problem = null;
    notifyListeners();
  }

  /// Goes on to the next strength of the labels.
  void nextLabels() {
    final next = (_layout.labels.index + 1) % LabelStrength.values.length;
    _layout = GameLayout(
      controls: _layout.controls,
      labels: LabelStrength.values[next],
    );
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
    final slot = _waiting, index = _selected;
    if (slot == null || index == null) return KeyEventResult.ignored;
    final key = GameKey.of(event);
    if (key == null) {
      _problem = (KeyProblem.reserved, event.logicalKey.keyLabel);
    } else if (_layout.find(key.usage) case final found?
        when found != (index, slot)) {
      _problem = (KeyProblem.used, key.label);
    } else {
      _waiting = null;
      _problem = null;
      _replace(index, _layout.controls[index].withKey(slot, key));
    }
    notifyListeners();
    return KeyEventResult.handled;
  }

  /// A tap nobody gave a key has no use.
  void _dropKeyless({GameControl? but}) => _set([
    for (final control in _layout.controls)
      if (control.keys.isNotEmpty || identical(control, but)) control,
  ]);

  void _replace(int index, GameControl control) {
    _set([..._layout.controls]..[index] = control);
    notifyListeners();
  }

  void _set(List<GameControl> controls) =>
      _layout = GameLayout(controls: controls, labels: _layout.labels);

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    _fingers.liftAll();
    super.dispose();
  }
}
