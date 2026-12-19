import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// How windows are shaped: their corner radius, whether their parts sit
/// apart as rounded islands, how far apart, and whether glass shows behind
/// them.
///
/// Corners nest: an island's radius is the window's minus the gap around
/// it, so the curves stay parallel, as on Apple's platforms. Radii and gaps
/// keep to a 4-point grid.
@immutable
class DesktopLook {
  const DesktopLook({
    this.islands = true,
    this.radius = defaultRadius,
    this.spacing = defaultSpacing,
    this.glass = true,
  });

  /// One flat surface with square inner edges and no glass: the look
  /// outside a desktop, such as a widget on its own in a test.
  static const plain = DesktopLook(
    islands: false,
    radius: 12,
    spacing: 0,
    glass: false,
  );

  /// The window corner radii to choose from, in logical pixels.
  static const radii = [8.0, 12.0, 16.0, 20.0, 26.0];

  /// The gaps between islands to choose from, in logical pixels.
  static const spacings = [4.0, 8.0, 12.0];

  static const defaultRadius = 20.0;
  static const defaultSpacing = 8.0;

  /// The smallest radius an island takes, however tight the gap.
  static const _leastIsland = 6.0;

  /// Whether a window's parts sit apart as rounded islands.
  final bool islands;

  /// A window's corner radius.
  final double radius;

  /// The gap between islands and between an island and the window's edge.
  final double spacing;

  /// Whether windows show glass behind their title bars and between their
  /// islands.
  final bool glass;

  /// An island's corner radius: the window's, less the gap around it.
  double get islandRadius => math.max(radius - spacing, _leastIsland);

  /// The space between islands, or none without them.
  double get gap => islands ? spacing : 0;

  /// How much of a window's content colour stays over glass.
  static const contentOpacity = .72;

  /// How much of a sidebar's colour stays over glass: less than the
  /// content, so the sidebar reads as part of the window's frame.
  static const sidebarOpacity = .5;

  /// [color] for a window's content: see-through over glass, else as is.
  Color fill(Color color) =>
      glass ? color.withValues(alpha: color.a * contentOpacity) : color;

  /// [color] for a sidebar: more see-through than [fill] over glass.
  Color sidebarFill(Color color) =>
      glass ? color.withValues(alpha: color.a * sidebarOpacity) : color;

  DesktopLook copyWith({
    bool? islands,
    double? radius,
    double? spacing,
    bool? glass,
  }) => DesktopLook(
    islands: islands ?? this.islands,
    radius: radius ?? this.radius,
    spacing: spacing ?? this.spacing,
    glass: glass ?? this.glass,
  );

  /// The look of the desktop around [context], or [plain] outside one.
  static DesktopLook of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DesktopLookScope>()?.look ??
      plain;

  @override
  bool operator ==(Object other) =>
      other is DesktopLook &&
      other.islands == islands &&
      other.radius == radius &&
      other.spacing == spacing &&
      other.glass == glass;

  @override
  int get hashCode => Object.hash(islands, radius, spacing, glass);
}

/// Gives [look] to the windows below.
class DesktopLookScope extends InheritedWidget {
  const DesktopLookScope({super.key, required this.look, required super.child});

  final DesktopLook look;

  @override
  bool updateShouldNotify(DesktopLookScope oldWidget) => look != oldWidget.look;
}

/// A rounded island: [child] on [color], clipped to the island's corners.
class DesktopIsland extends StatelessWidget {
  const DesktopIsland({
    super.key,
    required this.color,
    required this.child,
    this.radius,
  });

  final Color color;
  final Widget child;

  /// The corner radius; null takes the look's island radius.
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final corners = BorderRadius.circular(
      radius ?? DesktopLook.of(context).islandRadius,
    );
    return ClipRSuperellipse(
      borderRadius: corners,
      child: ColoredBox(color: color, child: child),
    );
  }
}
