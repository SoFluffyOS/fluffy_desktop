import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:test/test.dart';

void main() {
  const area = (width: 800.0, height: 600.0);
  const b = Bounds(100, 100, 400, 250);
  test('all handles preserve valid bounds and opposite edges', () {
    for (final x in [-1, 0, 1]) {
      for (final y in [-1, 0, 1]) {
        for (final delta in [-10000.0, 10000.0]) {
          final r = b.resize(x, y, delta, delta, area);
          expect(r.width, greaterThanOrEqualTo(280));
          expect(r.height, greaterThanOrEqualTo(174));
          expect(r.x, inInclusiveRange(0, 800 - r.width));
          expect(r.y, inInclusiveRange(0, 600 - r.height));
          expect(x < 0 ? r.x + r.width : r.x, x < 0 ? 500 : 100);
          expect(y < 0 ? r.y + r.height : r.y, y < 0 ? 350 : 100);
        }
      }
    }
  });
  test('tiny area takes precedence over minimum sizes', () {
    final r = b.drag(5000, -5000, (width: 126, height: 90));
    expect([r.x, r.y, r.width, r.height], [0, 0, 126, 90]);
    expect(b.place(Placement.right, area).x, 400);
  });
  test('layout records accept valid metadata and skip incompatible data', () {
    final json = LayoutRecord.encode([
      const LayoutRecord(AppId('a'), b, Placement.left, true),
    ]);
    final r = LayoutRecord.decode(json).single;
    expect(r.minimized, isTrue);
    expect(r.placement, Placement.left);
    expect(r.bounds.width, 400);
    for (final bad in [
      '{',
      'null',
      json.replaceFirst('version":1', 'version":2'),
      json.replaceFirst('left', 'invalid'),
      json.replaceFirst('400.0', '-1'),
    ]) {
      expect(LayoutRecord.decode(bad), isEmpty);
    }
  });
}
