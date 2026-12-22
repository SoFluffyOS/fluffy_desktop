import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The gap after each tab.
const tabGap = 2.0;

/// Where the active tab is, for [TabSurfacePainter] to draw it and the
/// folder below as one surface. The strip says when tabs move.
class TabSurface extends ChangeNotifier {
  final viewportKey = GlobalKey(debugLabel: 'Tab strip');

  /// The active tab's chip, or the dragged copy while it is dragged.
  GlobalKey? activeKey;

  void moved() => notifyListeners();
}

/// How far the active tab's outer corners and the folder's top corners are
/// rounded, 0 to 1 on each side: fully at least [TabSurfacePainter.reach]
/// from the folder's edge, and not at all against it, so a first tab sits
/// flush.
(double, double) _tabMorph(Rect? tab, double width) {
  if (tab == null) {
    return (1, 1);
  }
  const reach = TabSurfacePainter.reach;
  return (
    (tab.left / reach).clamp(0.0, 1.0),
    ((width - tab.right) / reach).clamp(0.0, 1.0),
  );
}

/// Paints the strip's background, then the folder and the active tab as one
/// surface: the tab's top corners round like the rest of the window, and
/// concave fillets join its sides to the folder's top edge. Near the
/// folder's edge, the fillet and the folder's corner shrink together.
class TabSurfacePainter extends CustomPainter {
  TabSurfacePainter({
    required this.surface,
    required this.host,
    required this.background,
    required this.fill,
  }) : super(repaint: surface);

  static const canvasRadius = 10.0;
  static const tabRadius = 10.0;
  static const fillet = 8.0;
  static const reach = 20.0;

  final TabSurface surface;
  final GlobalKey host;
  final Color background;
  final Color fill;

  static Rect? _rectOf(GlobalKey? key, RenderBox host) {
    final box = key?.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) {
      return null;
    }
    return MatrixUtils.transformRect(
      box.getTransformTo(host),
      Offset.zero & box.size,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final hostBox = host.currentContext?.findRenderObject();
    if (hostBox is! RenderBox || !hostBox.attached) {
      return;
    }
    final viewport = _rectOf(surface.viewportKey, hostBox);
    if (viewport == null) {
      return;
    }
    final bottom = viewport.bottom;
    Rect? tab;
    final chip = _rectOf(surface.activeKey, hostBox);
    if (chip != null) {
      final shown = Rect.fromLTRB(
        math.max(chip.left, viewport.left),
        chip.top,
        math.min(chip.right - tabGap, viewport.right),
        bottom,
      );
      if (shown.width > 1) {
        tab = shown;
      }
    }
    final (left, right) = _tabMorph(tab, size.width);
    canvas.drawRect(
      Rect.fromLTRB(0, 0, size.width, bottom + canvasRadius),
      Paint()..color = background,
    );
    final paint = Paint()..color = fill;
    canvas.drawRSuperellipse(
      RSuperellipse.fromLTRBAndCorners(
        0,
        bottom,
        size.width,
        size.height,
        topLeft: Radius.circular(canvasRadius * left),
        topRight: Radius.circular(canvasRadius * right),
      ),
      paint,
    );
    if (tab == null) {
      return;
    }
    canvas
      ..save()
      ..clipRect(Rect.fromLTRB(viewport.left, 0, viewport.right, bottom + 1))
      // Reaches a point into the folder, so no seam shows where they meet.
      ..drawRSuperellipse(
        RSuperellipse.fromLTRBAndCorners(
          tab.left,
          tab.top,
          tab.right,
          bottom + 1,
          topLeft: const Radius.circular(tabRadius),
          topRight: const Radius.circular(tabRadius),
        ),
        paint,
      );
    final l = fillet * left;
    if (l > .5) {
      canvas.drawPath(
        Path()
          ..moveTo(tab.left - l, bottom)
          ..arcToPoint(
            Offset(tab.left, bottom - l),
            radius: Radius.circular(l),
            clockwise: false,
          )
          ..lineTo(tab.left + 1, bottom - l)
          ..lineTo(tab.left + 1, bottom + 1)
          ..lineTo(tab.left - l, bottom + 1)
          ..close(),
        paint,
      );
    }
    final r = fillet * right;
    if (r > .5) {
      canvas.drawPath(
        Path()
          ..moveTo(tab.right + r, bottom)
          ..arcToPoint(
            Offset(tab.right, bottom - r),
            radius: Radius.circular(r),
          )
          ..lineTo(tab.right - 1, bottom - r)
          ..lineTo(tab.right - 1, bottom + 1)
          ..lineTo(tab.right + r, bottom + 1)
          ..close(),
        paint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(TabSurfacePainter old) =>
      old.background != background || old.fill != fill;
}
