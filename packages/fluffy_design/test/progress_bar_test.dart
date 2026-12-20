import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> show(
    WidgetTester t,
    double? value, {
    bool reduceMotion = false,
  }) async {
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: reduceMotion),
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 200,
              child: DesktopProgressBar(value: value, semanticValue: 'half'),
            ),
          ),
        ),
      ),
    );
    await t.pump();
  }

  final bar = find.byType(DesktopProgressBar);
  final fill = find.byKey(const ValueKey('progress fill'));

  testWidgets('fills as far as it has come, on a 4-point stadium', (t) async {
    await show(t, .5);
    expect(t.getSize(bar), const Size(200, 4));
    expect(t.getSize(fill), const Size(100, 4));
    expect(t.getTopLeft(fill), t.getTopLeft(bar));
    final track = t.widget<DecoratedBox>(
      find.descendant(of: bar, matching: find.byType(DecoratedBox)).first,
    );
    final shape = (track.decoration as ShapeDecoration).shape;
    expect(
      (shape as RoundedSuperellipseBorder).borderRadius,
      BorderRadius.circular(2),
    );
    expect(t.getSemantics(bar).value, 'half');
  });

  testWidgets('with no known end, a piece slides along, and stays still '
      'with Reduce motion', (t) async {
    await show(t, null);
    expect(t.getSize(fill).width, 200 * DesktopProgressBar.pieceFraction);
    final first = t.getTopLeft(fill).dx;
    await t.pump(DesktopProgressBar.sweep ~/ 2);
    expect(t.getTopLeft(fill).dx, isNot(first));

    await show(t, null, reduceMotion: true);
    final still = t.getTopLeft(fill).dx;
    await t.pump(DesktopProgressBar.sweep ~/ 2);
    expect(t.getTopLeft(fill).dx, still);
    expect(still, t.getTopLeft(bar).dx);
    expect(t.binding.hasScheduledFrame, isFalse);
  });
}
