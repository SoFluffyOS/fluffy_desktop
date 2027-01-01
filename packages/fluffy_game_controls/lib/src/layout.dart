import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'key.dart';
import 'spot.dart';

/// What a key does in its control.
enum KeySlot { press, up, left, down, right, walk, look }

/// How much the labels show while playing.
enum LabelStrength { clear, faint, hidden }

/// One control over the game.
@immutable
sealed class GameControl {
  const GameControl(this.at, this.keys);

  static GameControl? fromJson(Object? json) {
    if (json is! Map) return null;
    final at = Spot.fromJson(json['at']);
    if (at == null) return null;
    final names = json['keys'];
    final keys = <KeySlot, GameKey>{
      if (names is Map)
        for (final slot in KeySlot.values)
          slot: ?GameKey.fromJson(names[slot.name]),
    };
    return switch (json['type']) {
      TapControl._type => TapControl._(
        at,
        keys[KeySlot.press],
        opensChat: json['chat'] == true,
      ),
      MoveControl._type => MoveControl(
        at,
        keys,
        radius: _number(json['radius']) ?? MoveControl.usualRadius,
      ),
      LookControl._type => LookControl(
        at,
        keys,
        radius: _number(json['radius']) ?? LookControl.usualRadius,
        speed: _number(json['speed']) ?? 1,
      ),
      // From a newer version.
      _ => null,
    };
  }

  static double? _number(Object? json) => switch (json) {
    final num number when number.isFinite => number.toDouble(),
    _ => null,
  };

  /// Its middle.
  final Spot at;

  final Map<KeySlot, GameKey> keys;

  GameControl movedTo(Spot at);

  /// The same with [key] in [slot], or nothing in it.
  GameControl withKey(KeySlot slot, GameKey? key);

  Map<String, Object?> toJson();

  Map<KeySlot, GameKey> _with(KeySlot slot, GameKey? key) => {
    for (final entry in keys.entries)
      if (entry.key != slot) entry.key: entry.value,
    slot: ?key,
  };

  Map<String, Object?> _json(String type) => {
    'type': type,
    'at': at.toJson(),
    'keys': {
      for (final MapEntry(key: slot, value: key) in keys.entries)
        slot.name: key.toJson(),
    },
  };
}

/// A finger that is down while its key is.
class TapControl extends GameControl {
  TapControl(Spot at, [GameKey? key]) : this._(at, key);

  TapControl._(Spot at, GameKey? key, {this.opensChat = false})
    : super(at, {KeySlot.press: ?key});

  static const _type = 'tap';

  /// Null until the person presses one.
  GameKey? get key => keys[KeySlot.press];

  /// Whether the game waits for text after this, so keys write until the
  /// person is done.
  final bool opensChat;

  @override
  TapControl movedTo(Spot at) => TapControl._(at, key, opensChat: opensChat);

  @override
  TapControl withKey(KeySlot slot, GameKey? key) =>
      TapControl._(at, key, opensChat: opensChat);

  TapControl withChat({required bool opens}) =>
      TapControl._(at, key, opensChat: opens);

  @override
  Map<String, Object?> toJson() => {
    ..._json(_type),
    if (opensChat) 'chat': true,
  };
}

/// A control with a size: how far its finger goes from the middle.
sealed class RoundControl extends GameControl {
  const RoundControl(super.at, super.keys, this.radius);

  static const leastRadius = .06, mostRadius = .4;

  /// In the picture's shorter side.
  final double radius;

  RoundControl sized(double radius);

  @override
  Map<String, Object?> _json(String type) => {
    ...super._json(type),
    'radius': _short(radius),
  };

  static double _short(double value) => (value * 10000).round() / 10000;
}

/// A stick: a finger that four keys push from its middle, in eight
/// directions.
class MoveControl extends RoundControl {
  MoveControl(
    Spot at,
    Map<KeySlot, GameKey> keys, {
    double radius = usualRadius,
  }) : super(
         at,
         keys,
         radius.clamp(RoundControl.leastRadius, RoundControl.mostRadius),
       );

  /// With W, A, S and D, where most games have their stick.
  factory MoveControl.usual() =>
      MoveControl(const Spot(SpotSide.start, SpotSide.end, .28, -.28), const {
        KeySlot.up: GameKey(0x7001a, 'W'),
        KeySlot.left: GameKey(0x70004, 'A'),
        KeySlot.down: GameKey(0x70016, 'S'),
        KeySlot.right: GameKey(0x70007, 'D'),
      });

  static const _type = 'move';
  static const usualRadius = .14;

  static const directions = [
    KeySlot.up,
    KeySlot.left,
    KeySlot.down,
    KeySlot.right,
  ];

  @override
  MoveControl movedTo(Spot at) => MoveControl(at, keys, radius: radius);

  @override
  MoveControl withKey(KeySlot slot, GameKey? key) =>
      MoveControl(at, _with(slot, key), radius: radius);

  @override
  MoveControl sized(double radius) => MoveControl(at, keys, radius: radius);

  @override
  Map<String, Object?> toJson() => _json(_type);
}

/// Where a finger turns the view as the mouse moves, after its key took the
/// mouse. It never leaves its circle, so it presses nothing else.
class LookControl extends RoundControl {
  LookControl(
    Spot at,
    Map<KeySlot, GameKey> keys, {
    double radius = usualRadius,
    double speed = 1,
  }) : speed = speed.clamp(speeds.first, speeds.last),
       super(
         at,
         keys,
         radius.clamp(RoundControl.leastRadius, RoundControl.mostRadius),
       );

  /// Right of the middle, where most games turn the view.
  factory LookControl.usual() => LookControl(
    const Spot(SpotSide.end, SpotSide.middle, -.55, -.08),
    const {KeySlot.look: GameKey(0x70035, '~')},
  );

  static const _type = 'look';
  static const usualRadius = .24;
  static const speeds = [.25, .5, .75, 1.0, 1.25, 1.5, 2.0, 2.5, 3.0, 4.0];

  /// How far the finger goes for the mouse, the same across and down.
  final double speed;

  @override
  LookControl movedTo(Spot at) => _copy(at: at);

  @override
  LookControl withKey(KeySlot slot, GameKey? key) =>
      _copy(keys: _with(slot, key));

  @override
  LookControl sized(double radius) => _copy(radius: radius);

  /// The next speed up, or down.
  LookControl paced({required bool faster}) => _copy(
    speed: faster
        ? speeds.firstWhere((s) => s > speed, orElse: () => speeds.last)
        : speeds.lastWhere((s) => s < speed, orElse: () => speeds.first),
  );

  LookControl _copy({
    Spot? at,
    Map<KeySlot, GameKey>? keys,
    double? radius,
    double? speed,
  }) => LookControl(
    at ?? this.at,
    keys ?? this.keys,
    radius: radius ?? this.radius,
    speed: speed ?? this.speed,
  );

  @override
  Map<String, Object?> toJson() => {..._json(_type), 'speed': speed};
}

/// A game's controls. Its file says nothing about the person or the phone,
/// so it can be given to anyone.
@immutable
class GameLayout {
  const GameLayout({
    this.controls = const [],
    this.labels = LabelStrength.clear,
  });

  /// What [text] holds, leaving out what this version doesn't know. Null
  /// when it isn't a layout.
  static GameLayout? decode(String text) {
    try {
      if (jsonDecode(text)
          case {
                'version': final int _,
                'controls': final List<Object?> controls,
              } &&
              final Map<String, Object?> json) {
        return GameLayout(
          controls: [
            for (final control in controls) ?GameControl.fromJson(control),
          ],
          labels:
              LabelStrength.values.asNameMap()[json['labels']] ??
              LabelStrength.clear,
        );
      }
    } on FormatException {
      // Not a layout.
    }
    return null;
  }

  static const version = 1;

  final List<GameControl> controls;
  final LabelStrength labels;

  bool get isEmpty => controls.isEmpty;

  /// The control that has the key at [usage], and what the key does there.
  (int, KeySlot)? find(int usage) {
    for (final (index, control) in controls.indexed) {
      for (final MapEntry(key: slot, value: key) in control.keys.entries) {
        if (key.usage == usage) return (index, slot);
      }
    }
    return null;
  }

  String encode() => const JsonEncoder.withIndent('  ').convert({
    'version': version,
    'labels': labels.name,
    'controls': [for (final control in controls) control.toJson()],
  });
}
