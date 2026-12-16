import 'dart:convert';

import 'contracts.dart';
import 'geometry.dart';

/// Versioned metadata in back-to-front order. The normal rectangle is retained
/// even while hidden, snapped, maximized or temporarily constrained by an IME.
class LayoutRecord {
  const LayoutRecord(
    this.app,
    this.bounds,
    this.placement,
    this.minimized, {
    this.slot,
    this.beforeMaximize = Placement.floating,
  });

  final AppId app;
  final Bounds bounds;
  final Placement placement;
  final bool minimized;
  final Placement beforeMaximize;

  /// Optional per-app layout position for matching multiple open instances.
  /// This ordinal carries no process, resource, window or device identity.
  final int? slot;

  LayoutRecord withBounds(Bounds normal) => LayoutRecord(
    app,
    normal,
    placement,
    minimized,
    slot: slot,
    beforeMaximize: beforeMaximize,
  );

  LayoutRecord withVisibility(bool visible) => LayoutRecord(
    app,
    bounds,
    placement,
    !visible,
    slot: slot,
    beforeMaximize: beforeMaximize,
  );

  LayoutRecord place(Placement mode) {
    final previous = switch ((mode, placement)) {
      (Placement.maximized, Placement.maximized) => beforeMaximize,
      (Placement.maximized, _) => placement,
      _ => Placement.floating,
    };
    return LayoutRecord(
      app,
      bounds,
      mode,
      false,
      slot: slot,
      beforeMaximize: previous,
    );
  }

  /// Restore in reverse order. A minimized maximized window first reappears
  /// maximized, then returns to its previous placement, then to floating.
  LayoutRecord restore() {
    if (minimized) return withVisibility(true);
    if (placement == Placement.maximized) return place(beforeMaximize);
    return place(Placement.floating);
  }

  static String encode(Iterable<LayoutRecord> records) => jsonEncode({
    'version': 1,
    'windows': [
      for (final r in records)
        {
          'app': r.app.value,
          'bounds': [r.bounds.x, r.bounds.y, r.bounds.width, r.bounds.height],
          'mode': r.placement.name,
          'minimized': r.minimized,
          if (r.slot != null) 'slot': r.slot,
          if (r.placement == Placement.maximized &&
              r.beforeMaximize != Placement.floating)
            'previous': r.beforeMaximize.name,
        },
    ],
  });

  /// Accepts the original version-one records without slot or previous mode.
  /// Invalid windows are skipped individually. Bound work for malformed stores.
  static List<LayoutRecord> decode(String? source) {
    if (source == null || source.length > 1024 * 1024) return [];
    final result = <LayoutRecord>[];
    final seen = <(String, int)>{};
    try {
      if (jsonDecode(source) case {'version': 1, 'windows': List items}) {
        for (final item in items.take(256)) {
          final record = _parse(item);
          if (record == null) continue;
          final slot = record.slot;
          if (slot != null && !seen.add((record.app.value, slot))) continue;
          result.add(record);
        }
      }
    } on FormatException {
      return [];
    }
    return result;
  }

  static LayoutRecord? _parse(Object? item) {
    if (item case {
      'app': String app,
      'bounds': [num x, num y, num w, num h],
      'mode': String mode,
      'minimized': bool hidden,
    }) {
      final placement = Placement.values
          .where((p) => p.name == mode)
          .firstOrNull;
      if (placement == null ||
          app.trim().isEmpty ||
          w <= 0 ||
          h <= 0 ||
          ![x, y, w, h].every((n) => n.isFinite)) {
        return null;
      }
      final slot = item['slot'];
      if (slot != null && (slot is! int || slot < 0 || slot > 0x7fffffff)) {
        return null;
      }
      final previous = Placement.values
          .where((p) => p.name == item['previous'] && p != Placement.maximized)
          .firstOrNull;
      return LayoutRecord(
        AppId(app),
        Bounds(x.toDouble(), y.toDouble(), w.toDouble(), h.toDouble()),
        placement,
        hidden,
        slot: slot as int?,
        beforeMaximize: previous ?? Placement.floating,
      );
    }
    return null;
  }
}
