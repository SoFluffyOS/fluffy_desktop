import 'package:flutter/widgets.dart';

/// A rounded surface with continuous corners: the curve eases out of the
/// straight edge, as on Apple's platforms, instead of meeting it as a
/// circular arc. Every rounded surface on the desktop takes this shape;
/// clip such a surface with [ClipRSuperellipse].
ShapeDecoration roundedDecoration(
  BorderRadiusGeometry radius, {
  Color? color,
  Gradient? gradient,
  BorderSide side = BorderSide.none,
  List<BoxShadow>? shadows,
  DecorationImage? image,
}) => ShapeDecoration(
  color: color,
  gradient: gradient,
  image: image,
  shadows: shadows,
  shape: RoundedSuperellipseBorder(borderRadius: radius, side: side),
);
