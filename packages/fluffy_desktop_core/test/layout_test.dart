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
    expect(Placement.target(300, 795, area), Placement.leftThird);
    expect(Placement.target(600, 795, area), Placement.middleThird);
    expect(Placement.target(900, 795, area), Placement.rightThird);
    expect(Placement.target(300, 795, (width: 800, height: 800)), isNull);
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

  test('windows meet where their seam is, and keep their minimum', () {
    Bounds at(Placement mode, [Seams seams = const {}]) =>
        normal.place(mode, area, seams: seams);
    expect(at(Placement.middleThird), const Bounds(400, 0, 400, 800));
    const moved = {Seam.middle: .7, Seam.left: .25, Seam.first: .01};
    expect(at(Placement.left, moved), const Bounds(0, 0, 840, 800));
    expect(at(Placement.topRight, moved), const Bounds(840, 0, 360, 400));
    expect(at(Placement.bottomLeft, moved), const Bounds(0, 200, 840, 600));
    expect(at(Placement.leftThird, moved), const Bounds(0, 0, 280, 800));
    expect(at(Placement.middleThird, moved), const Bounds(280, 0, 520, 800));
    expect(
      at(Placement.right, const {Seam.middle: .99}),
      const Bounds(920, 0, 280, 800),
    );
    // Too narrow for three: the nearest thing that fits.
    const narrow = (width: 800.0, height: 600.0);
    expect(
      normal.place(Placement.rightThird, narrow),
      const Bounds(400, 0, 400, 600),
    );
    expect(Placement.rightThird.seamBeside(-1, narrow), isNull);
  });

  test('moved seams are saved with the window, and bad ones left out', () {
    final saved = record.place(Placement.left).between({Seam.middle: .7});
    final [read] = LayoutRecord.decode(LayoutRecord.encode([saved]));
    expect(read.seams, {Seam.middle: .7});
    expect(read.place(Placement.maximized).restore().seams, read.seams);
    expect(read.place(Placement.floating).seams, isEmpty);
    final [bad] = LayoutRecord.decode(
      '{"version":1,"windows":[{"app":"a","bounds":[0,0,300,200],'
      '"mode":"left","minimized":false,'
      '"seams":{"middle":7,"left":"x","nowhere":0.5}}]}',
    );
    expect(bad.seams, isEmpty);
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

  test('a window keeps its desktop through every change, and the layout '
      'keeps the desktops', () {
    const record = LayoutRecord(
      AppId('notes'),
      Bounds(10, 20, 400, 300),
      Placement.floating,
      false,
      desktop: 2,
    );
    expect(record.withBounds(const Bounds(0, 0, 500, 300)).desktop, 2);
    expect(record.withVisibility(false).desktop, 2);
    expect(record.place(Placement.maximized).desktop, 2);
    expect(record.place(Placement.maximized).restore().desktop, 2);
    expect(record.onDesktop(0).desktop, 0);

    final text = LayoutRecord.encode(
      [record, record.onDesktop(0)],
      desktops: 3,
      current: 1,
    );
    expect(LayoutRecord.decode(text).map((r) => r.desktop), [2, 0]);
    expect(LayoutRecord.decodeDesktops(text), (count: 3, current: 1));

    // One desktop writes what older versions wrote.
    final plain = LayoutRecord.encode([record.onDesktop(0)]);
    expect(plain, isNot(contains('desktop')));
    expect(LayoutRecord.decodeDesktops(plain), (count: 1, current: 0));
    expect(LayoutRecord.decodeDesktops(null), (count: 1, current: 0));

    // Out of range values fall back, and a bad desktop skips its window.
    expect(
      LayoutRecord.decodeDesktops(
        '{"version":1,"desktops":40,"desktop":7,"windows":[]}',
      ),
      (count: 1, current: 0),
    );
    expect(
      LayoutRecord.decodeDesktops(
        '{"version":1,"desktops":2,"desktop":5,"windows":[]}',
      ),
      (count: 2, current: 0),
    );
    expect(
      LayoutRecord.decode(
        '{"version":1,"windows":[{"app":"a","bounds":[0,0,9,9],'
        '"mode":"floating","minimized":false,"desktop":9}]}',
      ),
      isEmpty,
    );
  });
}
