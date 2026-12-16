import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:playground/demo.dart';
import 'package:playground/sessions.dart';

void main() {
  for (final paired in [false, true]) {
    testWidgets(
      'compact and large-text controls for the ${paired ? 'paired' : 'local'} host',
      (t) async {
        await t.binding.setSurfaceSize(const Size(1200, 750));
        addTearDown(() => t.binding.setSurfaceSize(null));
        await t.pumpWidget(
          MaterialApp(
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: const TextScaler.linear(2),
                highContrast: true,
              ),
              child: child!,
            ),
            home: paired ? const DemoHost.paired() : const DemoHost.local(),
          ),
        );
        await t.pumpAndSettle();
        final desktop = t
            .widget<FluffyDesktop>(find.byType(FluffyDesktop))
            .controller;
        expect(desktop.windows, hasLength(2));
        desktop.open(settings);
        await t.pumpAndSettle();
        for (final size in const [
          Size(844, 390),
          Size(412, 310),
          Size(320, 560),
          Size(256, 210),
          Size(190, 150),
        ]) {
          await t.binding.setSurfaceSize(size);
          await t.pumpAndSettle();
          expect(find.byTooltip('Close').hitTestable(), findsWidgets);
          await t.tap(find.byTooltip('Launcher'));
          await t.pumpAndSettle();
          expect(find.text('All apps'), findsOneWidget);
          await t.sendKeyEvent(LogicalKeyboardKey.escape);
          await t.pumpAndSettle();
          expect(find.text('All apps'), findsNothing);
          expect(t.takeException(), isNull);
        }
        await t.binding.setSurfaceSize(const Size(1200, 750));
        await t.pumpAndSettle();
        expect(desktop.windows, hasLength(3));
        expect(desktop.active?.app.id, settings);
      },
    );
  }
}
