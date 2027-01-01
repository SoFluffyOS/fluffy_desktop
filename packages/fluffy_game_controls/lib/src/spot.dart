import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The side a place is measured from.
enum SpotSide {
  start,
  middle,
  end;

  double _from(double length) => switch (this) {
    start => 0,
    middle => length / 2,
    end => length,
  };
}

/// A place on the game's picture, by how far it is from its nearest sides.
/// Games keep their buttons at the edges, and as big as the picture's
/// shorter side allows, so a place found in one window fits another.
@immutable
class Spot {
  const Spot(this.across, this.down, this.x, this.y);

  /// The place at [at] in a picture of [size].
  factory Spot.at(Offset at, Size size) {
    final unit = _unit(size);
    SpotSide side(double where, double length) => switch (where / length) {
      < 1 / 3 => SpotSide.start,
      > 2 / 3 => SpotSide.end,
      _ => SpotSide.middle,
    };
    final across = side(at.dx, size.width), down = side(at.dy, size.height);
    return Spot(
      across,
      down,
      (at.dx - across._from(size.width)) / unit,
      (at.dy - down._from(size.height)) / unit,
    );
  }

  static Spot? fromJson(Object? json) {
    if (json
        case {
          'across': final String across,
          'down': final String down,
          'x': final num x,
          'y': final num y,
        }
        when x.abs() <= _far && y.abs() <= _far) {
      final sides = SpotSide.values.asNameMap();
      if ((sides[across], sides[down]) case (final a?, final d?)) {
        return Spot(a, d, x.toDouble(), y.toDouble());
      }
    }
    return null;
  }

  /// Further than any screen is long, in its shorter side.
  static const _far = 10;

  static double _unit(Size size) => math.max(1, size.shortestSide);

  final SpotSide across, down;

  /// How far right and down of its sides, in the picture's shorter side.
  final double x, y;

  /// Where it is in a picture of [size], and never outside.
  Offset within(Size size) => keepInside(
    Offset(
      across._from(size.width) + x * _unit(size),
      down._from(size.height) + y * _unit(size),
    ),
    size,
  );

  static Offset keepInside(Offset at, Size size) => Offset(
    at.dx.clamp(0, math.max(0, size.width - 1)),
    at.dy.clamp(0, math.max(0, size.height - 1)),
  );

  Map<String, Object?> toJson() => {
    'across': across.name,
    'down': down.name,
    'x': _short(x),
    'y': _short(y),
  };

  static double _short(double value) => (value * 10000).round() / 10000;

  @override
  bool operator ==(Object other) =>
      other is Spot &&
      other.across == across &&
      other.down == down &&
      other.x == x &&
      other.y == y;

  @override
  int get hashCode => Object.hash(across, down, x, y);
}
