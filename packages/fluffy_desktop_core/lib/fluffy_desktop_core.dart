import 'dart:convert';
import 'dart:math';

extension type const AppId(String value) {}

extension type const WindowId(int value) {}

extension type const ResourceId(String value) {}

class Application {
  const Application(this.id, this.title, {this.multiple = false});
  final AppId id;
  final String title;
  final bool multiple;
}

enum WindowEventType { opened, ready, failed, closed }

typedef WindowEvent = ({WindowId window, AppId app, WindowEventType type});

enum Capability { browse, preview }

enum Placement { floating, left, right, maximized }

enum Access { available, denied, disconnected }

typedef Entry = ({ResourceId id, String name, bool folder});

abstract interface class FileProvider {
  Set<Capability> get capabilities;
  Future<List<Entry>> list(ResourceId? parent);
  Future<String> open(ResourceId id);
}

typedef WorkArea = ({double width, double height});

class Bounds {
  const Bounds(this.x, this.y, this.width, this.height);
  final double x, y, width, height;
  static const minimumWidth = 280.0, minimumHeight = 174.0;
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

  Bounds place(Placement mode, WorkArea area) {
    if (mode == Placement.floating) return fit(area);
    final half = area.width / 2;
    if (mode == Placement.maximized || half < minimumWidth) {
      return Bounds(0, 0, area.width, area.height);
    }
    return Bounds(mode == Placement.left ? 0 : half, 0, half, area.height);
  }

  Bounds drag(double dx, double dy, WorkArea area) =>
      Bounds(x + dx, y + dy, width, height).fit(area);
  // A negative component moves the leading edge, positive moves the trailing edge.
  Bounds resize(
    int horizontal,
    int vertical,
    double dx,
    double dy,
    WorkArea area,
  ) {
    final right = x + width, bottom = y + height;
    final left = horizontal < 0
        ? (x + dx).clamp(0.0, max(0.0, right - minimumWidth)).toDouble()
        : x;
    final top = vertical < 0
        ? (y + dy).clamp(0.0, max(0.0, bottom - minimumHeight)).toDouble()
        : y;
    final end = horizontal > 0
        ? (right + dx)
              .clamp(min(area.width, x + minimumWidth), area.width)
              .toDouble()
        : right;
    final base = vertical > 0
        ? (bottom + dy)
              .clamp(min(area.height, y + minimumHeight), area.height)
              .toDouble()
        : bottom;
    return Bounds(left, top, end - left, base - top).fit(area);
  }
}

class LayoutRecord {
  const LayoutRecord(this.app, this.bounds, this.placement, this.minimized);
  final AppId app;
  final Bounds bounds;
  final Placement placement;
  final bool minimized;
  static String encode(Iterable<LayoutRecord> records) => jsonEncode({
    'version': 1,
    'windows': [
      for (final r in records)
        {
          'app': r.app.value,
          'bounds': [r.bounds.x, r.bounds.y, r.bounds.width, r.bounds.height],
          'mode': r.placement.name,
          'minimized': r.minimized,
        },
    ],
  });
  static List<LayoutRecord> decode(String? source) {
    final result = <LayoutRecord>[];
    if (source == null) return result;
    try {
      if (jsonDecode(source) case {'version': 1, 'windows': List items}) {
        for (final item in items.take(64)) {
          if (item case {
            'app': String app,
            'bounds': [num x, num y, num w, num h],
            'mode': String mode,
            'minimized': bool hidden,
          }) {
            final placement = Placement.values
                .where((p) => p.name == mode)
                .firstOrNull;
            if (placement != null &&
                app.isNotEmpty &&
                w > 0 &&
                h > 0 &&
                [x, y, w, h].every((n) => n.isFinite)) {
              result.add(
                LayoutRecord(
                  AppId(app),
                  Bounds(
                    x.toDouble(),
                    y.toDouble(),
                    w.toDouble(),
                    h.toDouble(),
                  ),
                  placement,
                  hidden,
                ),
              );
            }
          }
        }
      }
    } on FormatException {
      return [];
    }
    return result;
  }
}

abstract interface class LayoutStore {
  String? read();
  void write(String layout);
}
