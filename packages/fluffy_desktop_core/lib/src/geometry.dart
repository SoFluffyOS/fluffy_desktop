import 'dart:math';

/// Logical pixels in the work area, excluding the reserved dock.
typedef WorkArea = ({double width, double height});

/// A line where snapped windows meet.
enum Seam {
  /// Between the left and the right half, corners included.
  middle(1 / 2),

  /// Between the two corners on the left.
  left(1 / 2),

  /// Between the two corners on the right.
  right(1 / 2),

  /// On either side of the middle third.
  first(1 / 3),
  second(2 / 3);

  const Seam(this.even);

  /// Where it is until somebody moves it, as a part of the work area.
  final double even;
}

/// Where seams are that somebody moved, as parts of the work area.
typedef Seams = Map<Seam, double>;

enum Placement {
  floating,
  left,
  right,
  maximized,
  topLeft,
  topRight,
  bottomLeft,
  bottomRight,
  leftThird,
  middleThird,
  rightThird;

  bool get isLeft => this == left || this == topLeft || this == bottomLeft;
  bool get isUpper => this == topLeft || this == topRight;
  bool get isLower => this == bottomLeft || this == bottomRight;
  bool get isThird =>
      this == leftThird || this == middleThird || this == rightThird;

  /// Whether [area] is wide enough for three windows side by side.
  static bool hasThirds(WorkArea area) => area.width >= 3 * Bounds.minimumWidth;

  /// The seams that decide where a window placed like this is.
  Set<Seam> get seams => switch (this) {
    floating || maximized => const {},
    left || right => const {Seam.middle},
    topLeft || bottomLeft => const {Seam.middle, Seam.left},
    topRight || bottomRight => const {Seam.middle, Seam.right},
    leftThird || middleThird || rightThird => const {Seam.first, Seam.second},
  };

  /// The seam at the window's left edge, with [side] -1, or its right one,
  /// with 1. Null at the work area's own edge, and where [area] is too narrow
  /// for windows side by side.
  Seam? seamBeside(int side, WorkArea area) {
    if (isThird) {
      if (!hasThirds(area)) return null;
      return switch ((this, side)) {
        (leftThird, 1) || (middleThird, -1) => Seam.first,
        (middleThird, 1) || (rightThird, -1) => Seam.second,
        _ => null,
      };
    }
    if (!seams.contains(Seam.middle)) return null;
    if (area.width < 2 * Bounds.minimumWidth) return null;
    return side == (isLeft ? 1 : -1) ? Seam.middle : null;
  }

  /// The seam at the window's top, with [side] -1, or its bottom, with 1.
  Seam? seamAbove(int side, WorkArea area) {
    if (!isUpper && !isLower) return null;
    if (area.width < 2 * Bounds.minimumWidth ||
        area.height < 2 * Bounds.minimumHeight) {
      return null;
    }
    if (side != (isUpper ? 1 : -1)) return null;
    return isLeft ? Seam.left : Seam.right;
  }

  /// Uses pointer position rather than clamped window bounds. This keeps a
  /// window that starts next to an edge from snapping on every small drag.
  static Placement? target(
    double x,
    double y,
    WorkArea area, {
    double edge = 16,
  }) {
    if (area.width <= 0 || area.height <= 0) return null;
    final leftEdge = x <= edge;
    final rightEdge = x >= area.width - edge;
    if (area.width >= 2 * Bounds.minimumWidth && (leftEdge || rightEdge)) {
      if (area.height >= 2 * Bounds.minimumHeight) {
        if (y <= edge) return leftEdge ? topLeft : topRight;
        if (y >= area.height - edge) return leftEdge ? bottomLeft : bottomRight;
      }
      return leftEdge ? left : right;
    }
    if (y <= edge) return maximized;
    if (y >= area.height - edge && hasThirds(area)) {
      if (x < area.width / 3) return leftThird;
      return x < area.width * 2 / 3 ? middleThird : rightThird;
    }
    return null;
  }
}

/// Immutable geometry relative to the top-left of a desktop's work area.
class Bounds {
  const Bounds(this.x, this.y, this.width, this.height);

  final double x, y, width, height;
  static const minimumWidth = 280.0, minimumHeight = 174.0;

  double get right => x + width;
  double get bottom => y + height;

  /// Whether these bounds hold all of [other].
  bool covers(Bounds other) =>
      x <= other.x &&
      y <= other.y &&
      right >= other.right &&
      bottom >= other.bottom;

  Bounds fit(WorkArea area) {
    final w = width.clamp(min(minimumWidth, area.width), area.width).toDouble();
    final h = height
        .clamp(min(minimumHeight, area.height), area.height)
        .toDouble();
    return Bounds(
      x.clamp(0.0, area.width - w).toDouble(),
      y.clamp(0.0, area.height - h).toDouble(),
      w,
      h,
    );
  }

  /// At least [width] × [height], around the same centre.
  Bounds atLeast(double width, double height) {
    final w = max(width, this.width), h = max(height, this.height);
    return Bounds(x - (w - this.width) / 2, y - (h - this.height) / 2, w, h);
  }

  /// Fits a window placed in [normal] into a shorter [area], such as the
  /// part an on-screen keyboard leaves. Rather than sliding up against the
  /// top, the window keeps the gaps it had above and below and gets
  /// shorter, down to its minimum height.
  Bounds squeeze(WorkArea normal, WorkArea area) {
    if (area.height >= normal.height ||
        area.width != normal.width ||
        y + height <= area.height) {
      return fit(area);
    }
    final above = max(0.0, y);
    final below = max(0.0, normal.height - y - height);
    final room = area.height - above - below;
    if (room < min(minimumHeight, height)) return fit(area);
    return Bounds(x, above, width, min(height, room)).fit(area);
  }

  /// Compact desktops fall back from a quarter or a third to a half or a full
  /// window. [seams] are those somebody moved: each window keeps its minimum
  /// size beside them.
  /// The original floating rectangle is unchanged when the viewport grows.
  /// A floating window in an area shorter than [normal] keeps its gaps: see
  /// [squeeze].
  Bounds place(
    Placement mode,
    WorkArea area, {
    WorkArea? normal,
    Seams seams = const {},
  }) {
    if (mode == Placement.floating) {
      return normal == null ? fit(area) : squeeze(normal, area);
    }
    final full = Bounds(0, 0, area.width, area.height);
    if (mode == Placement.maximized || area.width < 2 * minimumWidth) {
      return full;
    }
    double at(Seam seam, double size, double low, double high) =>
        (size * (seams[seam] ?? seam.even)).clamp(low, high).toDouble();
    if (mode.isThird) {
      if (!Placement.hasThirds(area)) {
        return switch (mode) {
          Placement.leftThird => place(Placement.left, area),
          Placement.rightThird => place(Placement.right, area),
          _ => full,
        };
      }
      final width = area.width;
      final first = at(
        Seam.first,
        width,
        minimumWidth,
        width - 2 * minimumWidth,
      );
      final second = at(
        Seam.second,
        width,
        first + minimumWidth,
        width - minimumWidth,
      );
      return switch (mode) {
        Placement.leftThird => Bounds(0, 0, first, area.height),
        Placement.middleThird => Bounds(first, 0, second - first, area.height),
        _ => Bounds(second, 0, width - second, area.height),
      };
    }
    final middle = at(
      Seam.middle,
      area.width,
      minimumWidth,
      area.width - minimumWidth,
    );
    final x = mode.isLeft ? 0.0 : middle;
    final width = mode.isLeft ? middle : area.width - middle;
    if ((mode.isUpper || mode.isLower) && area.height >= 2 * minimumHeight) {
      final h = at(
        mode.isLeft ? Seam.left : Seam.right,
        area.height,
        minimumHeight,
        area.height - minimumHeight,
      );
      return mode.isUpper
          ? Bounds(x, 0, width, h)
          : Bounds(x, h, width, area.height - h);
    }
    return Bounds(x, 0, width, area.height);
  }

  Bounds drag(double dx, double dy, WorkArea area) =>
      Bounds(x + dx, y + dy, width, height).fit(area);

  /// Restores a snapped window under the grab point on its caption.
  Bounds anchor(
    double pointerX,
    double pointerY,
    double fraction,
    double offsetY,
    WorkArea area,
  ) {
    final floating = fit(area);
    return Bounds(
      pointerX - floating.width * fraction.clamp(0.0, 1.0),
      pointerY - offsetY,
      floating.width,
      floating.height,
    ).fit(area);
  }

  /// A negative component moves the leading edge, positive the trailing edge.
  /// The other edge remains fixed even at the smallest size, [leastWidth] ×
  /// [leastHeight] or the minimum if that is bigger.
  Bounds resize(
    int horizontal,
    int vertical,
    double dx,
    double dy,
    WorkArea area, {
    double leastWidth = 0,
    double leastHeight = 0,
  }) {
    final minimumWidth = max(Bounds.minimumWidth, leastWidth);
    final minimumHeight = max(Bounds.minimumHeight, leastHeight);
    final initial = fit(area);
    final left = horizontal < 0
        ? (initial.x + dx)
              .clamp(0.0, max(0.0, initial.right - minimumWidth))
              .toDouble()
        : initial.x;
    final top = vertical < 0
        ? (initial.y + dy)
              .clamp(0.0, max(0.0, initial.bottom - minimumHeight))
              .toDouble()
        : initial.y;
    final end = horizontal > 0
        ? (initial.right + dx)
              .clamp(min(area.width, left + minimumWidth), area.width)
              .toDouble()
        : initial.right;
    final base = vertical > 0
        ? (initial.bottom + dy)
              .clamp(min(area.height, top + minimumHeight), area.height)
              .toDouble()
        : initial.bottom;
    return Bounds(left, top, end - left, base - top).fit(area);
  }

  @override
  bool operator ==(Object other) =>
      other is Bounds &&
      other.x == x &&
      other.y == y &&
      other.width == width &&
      other.height == height;

  @override
  int get hashCode => Object.hash(x, y, width, height);

  @override
  String toString() => 'Bounds($x, $y, $width, $height)';
}
