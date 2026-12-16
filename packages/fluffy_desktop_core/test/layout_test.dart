import 'dart:convert';
import 'dart:math';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:test/test.dart';

void main() {
  const app = AppId('draft');
  const normal = Bounds(48, 42, 620, 415);
  const record = LayoutRecord(app, normal, Placement.floating, false, slot: 3);
  const area = (width: 1200.0, height: 800.0);

  test('restore unwinds minimize, maximize and snapping across a save', () {
    final custom = record
        .place(Placement.right)
        .place(Placement.maximized)
        .place(Placement.maximized)
        .withVisibility(false);
    final restored = LayoutRecord.decode(LayoutRecord.encode([custom])).single;
    expect(restored.minimized, isTrue);
    expect(restored.slot, 3);
    final visible = restored.restore();
    expect(visible.minimized, isFalse);
    expect(visible.placement, Placement.maximized);
    expect(visible.restore().placement, Placement.right);
    expect(visible.restore().restore().placement, Placement.floating);
    expect(visible.restore().restore().bounds, normal);
  });

  test('unknown or duplicate entries do not poison other records', () {
    final encoded =
        jsonDecode(LayoutRecord.encode([record])) as Map<String, dynamic>;
    final item = (encoded['windows'] as List).single as Map<String, dynamic>;
    encoded['windows'] = [
      null,
      false,
      {'app': 123},
      {
        ...item,
        'bounds': [0, 0, 0, 12],
      },
      {
        ...item,
        'bounds': [0, 0, 42, -1],
      },
      {
        ...item,
        'bounds': [0, 0, 42, 1.2, 1.2],
      },
      {...item, 'slot': -1},
      {...item, 'slot': 'expired'},
      {...item, 'mode': 'obsolete'},
      {...item, 'previous': 'maximized'},
      item,
      {...item, 'app': 'other', 'unknown': true},
    ];
    final records = LayoutRecord.decode(jsonEncode(encoded));
    expect(records.map((r) => r.app.value), ['draft', 'other']);
    expect(records.first.beforeMaximize, Placement.floating);
    expect(
      LayoutRecord.decode(
        '{"version":1,"windows":[{"app":"a","bounds":[0,0,1e999,100],"mode":"left","minimized":false}]}',
      ),
      isEmpty,
    );
    expect(LayoutRecord.decode(null), isEmpty);
  });

  test('serialized metadata contains only the declared fields', () {
    final saved = jsonDecode(LayoutRecord.encode([record]));
    expect(saved.keys, unorderedEquals(['version', 'windows']));
    expect(
      saved['windows'].single.keys,
      unorderedEquals(['app', 'mode', 'bounds', 'slot', 'minimized']),
    );
  });

  test('preview and commit use the same edge and corner geometry', () {
    expect(Placement.target(2, 200, area), Placement.left);
    expect(Placement.target(1203, 0, area), Placement.topRight);
    expect(Placement.target(16, 809, area), Placement.bottomLeft);
    expect(Placement.target(600, -10, area), Placement.maximized);
    expect(Placement.target(270, 300, area), isNull);
    expect(Placement.target(2, 200, (width: 390, height: 710)), isNull);
    expect(
      normal.place(Placement.topRight, area),
      const Bounds(600, 0, 600, 400),
    );
    expect(
      normal.place(Placement.bottomLeft, area),
      const Bounds(0, 400, 600, 400),
    );
    expect(
      normal.place(Placement.bottomRight, (width: 900, height: 250)),
      const Bounds(450, 0, 450, 250),
    );
    expect(
      normal.anchor(600, 220, .25, 20, area),
      const Bounds(445, 200, 620, 415),
    );
  });

  test('every position remains reachable through fractional, stale and zero-sized work areas', () {
    final random = Random(19);
    for (var trial = 0; trial < 240; trial++) {
      final width = trial % 9 == 0 ? 0.0 : random.nextDouble() * 2000;
      final height = trial % 11 == 0 ? 0.0 : random.nextDouble() * 1400;
      final viewport = (width: width, height: height);
      final start = Bounds(
        random.nextDouble() * 5000 - 1500,
        random.nextDouble() * 5000 - 1500,
        random.nextDouble() * 3200,
        random.nextDouble() * 2000,
      );
      for (final bounds in [
        for (final mode in Placement.values) start.place(mode, viewport),
        start.drag(-3000, 2000, viewport),
        start.resize(-1, 1, 4000, -1000, viewport),
        start.anchor(width / 2, height / 2, .9, 18, viewport),
      ]) {
        expect(bounds.x, greaterThanOrEqualTo(0));
        expect(bounds.y, greaterThanOrEqualTo(0));
        expect(
          bounds.width,
          greaterThanOrEqualTo(min(Bounds.minimumWidth, width) - .00001),
        );
        expect(
          bounds.height,
          greaterThanOrEqualTo(min(Bounds.minimumHeight, height) - .00001),
        );
        expect(bounds.right, lessThanOrEqualTo(width + .00001));
        expect(bounds.bottom, lessThanOrEqualTo(height + .00001));
      }
    }
  });
}
