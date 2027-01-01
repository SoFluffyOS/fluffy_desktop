import 'dart:async';

import 'package:flutter/widgets.dart';

import 'layout.dart';
import 'spot.dart';

enum FingerPhase { down, move, up }

/// Takes what [finger] does at [at], in the picture's own points. Each
/// finger goes down, moves and lifts in that order.
typedef FingerSink = void Function(int finger, FingerPhase phase, Offset at);

/// Turns the keys of a [GameLayout] into fingers, one for each control.
class GameFingers {
  GameFingers(this._send);

  final FingerSink _send;

  /// The keys that are down.
  final _keys = <int>{};

  /// Where each finger is, by its control.
  final _fingers = <int, Offset>{};
  final _glides = <int, _Glide>{};
  Timer? _timer;

  /// Some games take a finger that jumps to the edge of a stick for a tap,
  /// so it slides there.
  static const _steps = 6, _step = Duration(milliseconds: 8);

  GameLayout get layout => _layout;
  GameLayout _layout = const GameLayout();
  set layout(GameLayout value) {
    if (identical(value, _layout)) return;
    liftAll();
    _layout = value;
  }

  /// The picture's size.
  Size get size => _size;
  Size _size = Size.zero;
  set size(Size value) {
    if (value == _size) return;
    liftAll();
    _size = value;
  }

  bool isDown(int usage) => _keys.contains(usage);

  /// The key at [usage] went down. False when no control has it.
  bool press(int usage) {
    final found = _layout.find(usage);
    if (found == null) return false;
    if (_keys.add(usage) && !_size.isEmpty) _changed(found.$1);
    return true;
  }

  /// The key at [usage] came up. False when it wasn't down here.
  bool release(int usage) {
    if (!_keys.remove(usage)) return false;
    if (_layout.find(usage) case (final index, _)) _changed(index);
    return true;
  }

  void _changed(int index) {
    switch (_layout.controls[index]) {
      case TapControl(:final at, :final key):
        if (key != null && isDown(key.usage)) {
          _put(index, at.within(_size));
        } else {
          _lift(index);
        }
      case final MoveControl stick:
        _push(index, stick);
    }
  }

  void _push(int index, MoveControl stick) {
    double held(KeySlot slot) =>
        switch (stick.keys[slot]) {
          final key? => isDown(key.usage),
          null => false,
        }
        ? 1
        : 0;
    final way = Offset(
      held(KeySlot.right) - held(KeySlot.left),
      held(KeySlot.down) - held(KeySlot.up),
    );
    if (way == Offset.zero) return _lift(index);
    final middle = stick.at.within(_size);
    final reach =
        stick.radius * _size.shortestSide * (held(KeySlot.walk) == 1 ? .5 : 1);
    final to = Spot.keepInside(middle + way / way.distance * reach, _size);
    final from = _fingers[index] ?? middle;
    if (!_fingers.containsKey(index)) _put(index, middle);
    if (to == from) {
      _glides.remove(index);
      return;
    }
    _glides[index] = _Glide(from, to);
    _timer ??= Timer.periodic(_step, (_) => _slide());
  }

  void _slide() {
    for (final MapEntry(key: index, value: glide) in [..._glides.entries]) {
      glide.step++;
      final at = Offset.lerp(glide.from, glide.to, glide.step / _steps)!;
      _fingers[index] = at;
      if (glide.step == _steps) _glides.remove(index);
      _send(index, FingerPhase.move, at);
    }
    _rest();
  }

  void _rest() {
    if (_glides.isNotEmpty) return;
    _timer?.cancel();
    _timer = null;
  }

  void _put(int index, Offset at) {
    _fingers[index] = at;
    _send(index, FingerPhase.down, at);
  }

  void _lift(int index) {
    _glides.remove(index);
    _rest();
    final at = _fingers.remove(index);
    if (at != null) _send(index, FingerPhase.up, at);
  }

  /// Lifts every finger and forgets every key, as when the game loses the
  /// keyboard: what comes up later goes elsewhere.
  void liftAll() {
    _keys.clear();
    for (final index in [..._fingers.keys]) {
      _lift(index);
    }
  }
}

class _Glide {
  _Glide(this.from, this.to);

  final Offset from, to;
  int step = 0;
}
