import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('accent text remains readable on neutral chrome', () {
    for (final dark in [true, false]) {
      for (final accent in DesktopAccent.values) {
        final theme = DesktopStyle(
          dark: dark,
          accent: accent.color(dark),
        ).theme;
        final values = [
          theme.colorScheme.surface.computeLuminance(),
          theme.colorScheme.primary.computeLuminance(),
        ]..sort();
        final contrast = (values.last + .05) / (values.first + .05);
        expect(
          contrast,
          greaterThanOrEqualTo(4.5),
          reason: '${accent.label}, dark $dark',
        );
        final side = theme.iconButtonTheme.style!.side!.resolve({
          WidgetState.focused,
        });
        expect(side!.width, greaterThanOrEqualTo(1.5));
      }
    }
  });

  testWidgets(
    'the search control clears and returns focus without submitting',
    (tester) async {
      final text = TextEditingController();
      final node = FocusNode();
      addTearDown(text.dispose);
      addTearDown(node.dispose);
      await tester.pumpWidget(
        MaterialApp(
          theme: const DesktopStyle().theme,
          home: Scaffold(
            body: GlassPanel(
              child: DesktopSearch(
                controller: text,
                focusNode: node,
                hint: 'Find a file',
              ),
            ),
          ),
        ),
      );
      await tester.enterText(find.byType(TextField), 'draft');
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      expect(text.text, isEmpty);
      expect(node.hasFocus, isTrue);
    },
  );
}
