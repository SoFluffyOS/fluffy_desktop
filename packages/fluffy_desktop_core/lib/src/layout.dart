import 'dart:convert';

import 'contracts.dart';
import 'geometry.dart';

/// Versioned metadata, the window used last at the end. The normal rectangle is retained
/// even while hidden, snapped, maximized or temporarily constrained by an IME.
class LayoutRecord {
  const LayoutRecord(
    this.app,
    this.bounds,
    this.placement,
    this.minimized, {
    this.slot,
    this.beforeMaximize = Placement.floating,
    this.desktop = 0,
    this.seams = const {},
    this.onTop = false,
  });

  /// How many desktops a layout can have.
  static const maxDesktops = 9;

  final AppId app;
  final Bounds bounds;
  final Placement placement;
  final bool minimized;
  final Placement beforeMaximize;

  /// Optional per-app layout position for matching multiple open instances.
  /// This ordinal carries no process, resource, window or device identity.
  final int? slot;

  /// The virtual desktop the window is on, from 0.
  final int desktop;

  /// Where the seams beside the window are that somebody moved. Windows that
  /// share a seam all have it at the same place.
  final Seams seams;

  /// Whether the window stays in front of the others.
  final bool onTop;

  /// The same window, of another [app].
  LayoutRecord givenTo(AppId app, {int? slot}) => LayoutRecord(
    app,
    bounds,
    placement,
    minimized,
    slot: slot,
    beforeMaximize: beforeMaximize,
    desktop: desktop,
    seams: seams,
    onTop: onTop,
  );

  LayoutRecord _with({
    Bounds? bounds,
    bool? minimized,
    int? desktop,
    Seams? seams,
    bool? onTop,
  }) => LayoutRecord(
    app,
    bounds ?? this.bounds,
    placement,
    minimized ?? this.minimized,
    slot: slot,
    beforeMaximize: beforeMaximize,
    desktop: desktop ?? this.desktop,
    seams: seams ?? this.seams,
    onTop: onTop ?? this.onTop,
  );

  LayoutRecord withBounds(Bounds normal) => _with(bounds: normal);

  LayoutRecord withVisibility(bool visible) => _with(minimized: !visible);

  /// The same window on virtual desktop [index].
  LayoutRecord onDesktop(int index) => _with(desktop: index);

  /// The same window between other [seams].
  LayoutRecord between(Seams seams) => _with(seams: seams);

  /// The same window, in front of the others from now on or not.
  LayoutRecord keptOnTop(bool on) => _with(onTop: on);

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
      desktop: desktop,
      seams: mode == Placement.floating ? const {} : seams,
      onTop: onTop,
    );
  }

  /// Restore in reverse order. A minimized maximized window first reappears
  /// maximized, then returns to its previous placement, then to floating.
  LayoutRecord restore() {
    if (minimized) return withVisibility(true);
    if (placement == Placement.maximized) return place(beforeMaximize);
    return place(Placement.floating);
  }

  /// [desktops] and [current] tell how many virtual desktops there are
  /// and which one shows; one desktop leaves them out.
  static String encode(
    Iterable<LayoutRecord> records, {
    int desktops = 1,
    int current = 0,
  }) => jsonEncode({
    'version': 1,
    if (desktops > 1) ...{'desktops': desktops, 'desktop': current},
    'windows': [
      for (final r in records)
        {
          'app': r.app.value,
          'bounds': [r.bounds.x, r.bounds.y, r.bounds.width, r.bounds.height],
          'mode': r.placement.name,
          'minimized': r.minimized,
          if (r.slot != null) 'slot': r.slot,
          if (r.desktop != 0) 'desktop': r.desktop,
          if (r.onTop) 'top': true,
          if (r.placement == Placement.maximized &&
              r.beforeMaximize != Placement.floating)
            'previous': r.beforeMaximize.name,
          if (r.seams.isNotEmpty)
            'seams': {
              for (final MapEntry(:key, :value) in r.seams.entries)
                key.name: value,
            },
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

  /// How many virtual desktops [source] has and which one showed, at
  /// least one and at most [maxDesktops].
  static ({int count, int current}) decodeDesktops(String? source) {
    const one = (count: 1, current: 0);
    if (source == null || source.length > 1024 * 1024) return one;
    try {
      if (jsonDecode(source)
          case {'version': 1} && final Map<String, Object?> map) {
        final count = switch (map['desktops']) {
          final int n when n >= 1 && n <= maxDesktops => n,
          _ => 1,
        };
        final current = switch (map['desktop']) {
          final int n when n >= 0 && n < count => n,
          _ => 0,
        };
        return (count: count, current: current);
      }
    } on FormatException {
      return one;
    }
    return one;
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
      final desktop = item['desktop'] ?? 0;
      if (desktop is! int || desktop < 0 || desktop >= maxDesktops) {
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
        desktop: desktop,
        seams: {
          if (item['seams'] case final Map<String, Object?> seams)
            for (final seam in Seam.values)
              if (seams[seam.name] case final num at when at > 0 && at < 1)
                seam: at.toDouble(),
        },
        onTop: item['top'] == true,
      );
    }
    return null;
  }
}
