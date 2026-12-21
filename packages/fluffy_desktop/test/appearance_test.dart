import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the typeface and its license are available to a facade '
      'consumer, and every built-in wallpaper draws in light and dark', (
    tester,
  ) async {
    final asset = await rootBundle.load(
      'packages/fluffy_design/fonts/Inter.ttf',
    );
    expect(asset.lengthInBytes, greaterThan(1000));
    final license = await rootBundle.loadString(
      'packages/fluffy_design/fonts/OFL.txt',
    );
    expect(license, contains('SIL OPEN FONT LICENSE'));
    for (final wallpaper in DesktopWallpaper.builtIn) {
      for (final dark in [true, false]) {
        await tester.pumpWidget(
          DesktopApp(
            home: Builder(builder: (context) => wallpaper.draw(context, dark)),
          ),
        );
        expect(tester.takeException(), isNull);
        expect(wallpaper.label, isNotEmpty);
      }
    }
  });
}
