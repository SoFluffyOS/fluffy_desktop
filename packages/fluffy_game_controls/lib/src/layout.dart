import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'key.dart';
import 'spot.dart';

/// What a key does in its control.
enum KeySlot { press, up, left, down, right, walk }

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
      TapControl._type => TapControl(at, keys[KeySlot.press]),
      MoveControl._type => MoveControl(
        at,
        keys,
        radius: switch (json['radius']) {
          final num radius => radius.toDouble(),
          _ => MoveControl.usualRadius,
        },
      ),
      // From a newer version.
      _ => null,
    };
  }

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
  TapControl(Spot at, [GameKey? key]) : super(at, {KeySlot.press: ?key});

  static const _type = 'tap';

  /// Null until the person presses one.
  GameKey? get key => keys[KeySlot.press];

  @override
  TapControl movedTo(Spot at) => TapControl(at, key);

  @override
  TapControl withKey(KeySlot slot, GameKey? key) => TapControl(at, key);

  @override
  Map<String, Object?> toJson() => _json(_type);
}

/// A stick: a finger that four keys push from its middle, in eight
/// directions.
class MoveControl extends GameControl {
  MoveControl(super.at, super.keys, {double radius = usualRadius})
    : radius = radius.clamp(leastRadius, mostRadius);

  /// With W, A, S and D, where most games have their stick.
  factory MoveControl.usual() =>
      MoveControl(const Spot(SpotSide.start, SpotSide.end, .28, -.28), const {
        KeySlot.up: GameKey(0x7001a, 'W'),
        KeySlot.left: GameKey(0x70004, 'A'),
        KeySlot.down: GameKey(0x70016, 'S'),
        KeySlot.right: GameKey(0x70007, 'D'),
      });

  static const _type = 'move';
  static const usualRadius = .14, leastRadius = .06, mostRadius = .4;

  static const directions = [
    KeySlot.up,
    KeySlot.left,
    KeySlot.down,
    KeySlot.right,
  ];

  /// How far the finger goes from the middle, in the picture's shorter side.
  final double radius;

  @override
  MoveControl movedTo(Spot at) => MoveControl(at, keys, radius: radius);

  @override
  MoveControl withKey(KeySlot slot, GameKey? key) =>
      MoveControl(at, _with(slot, key), radius: radius);

  MoveControl sized(double radius) => MoveControl(at, keys, radius: radius);

  @override
  Map<String, Object?> toJson() => {
    ..._json(_type),
    'radius': (radius * 10000).round() / 10000,
  };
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
