import 'dart:ui' as ui;

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'wallpaper shader, typeface and license are available to a facade consumer',
    (tester) async {
      final asset = await rootBundle.load(
        'packages/fluffy_design/fonts/InterLatin.ttf',
      );
      expect(asset.lengthInBytes, greaterThan(1000));
      final license = await rootBundle.loadString(
        'packages/fluffy_design/fonts/OFL.txt',
      );
      expect(license, contains('SIL OPEN FONT LICENSE'));
      final program = await ui.FragmentProgram.fromAsset(Aurora.asset);
      final shader = program.fragmentShader();
      shader.dispose();
      for (final background in DesktopWallpaper.values) {
        await tester.pumpWidget(
          MaterialApp(home: Aurora(wallpaper: background)),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    },
  );
}
