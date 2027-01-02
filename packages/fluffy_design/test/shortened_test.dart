import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a long text ends between two letters', () {
    expect(shortened('Otter', 5), 'Otter');
    expect(shortened('Otters', 5), 'Otte…');
    // Each of these is several units long.
    expect(shortened('abc🦦def', 5), 'abc…');
    expect(shortened('abc🦦def', 6), 'abc🦦…');
    expect(shortened('ab👩‍👩‍👧cd', 6), 'ab…');
    expect(shortened('👩‍👩‍👧 and more', 4), '…');
  });
}
