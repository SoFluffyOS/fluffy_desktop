import 'package:flutter/widgets.dart';

/// Where the widget at [context] sits on screen, at its centre: where a
/// menu opens for a screen reader's long press, which has no pointer.
Offset centreOf(BuildContext context) {
  final box = context.findRenderObject();
  if (box is! RenderBox || !box.hasSize) return Offset.zero;
  return box.localToGlobal(box.size.center(Offset.zero));
}
