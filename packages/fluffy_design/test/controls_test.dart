import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'support.dart';

void main() {
  test('accent text remains readable on neutral chrome', () {
    for (final dark in [true, false]) {
      for (final accent in DesktopAccent.values) {
        final palette = DesktopPalette(
          DesktopStyle(dark: dark, accent: accent.color(dark)).theme,
        );
        final values = [
          palette.surface.computeLuminance(),
          palette.primary.computeLuminance(),
        ]..sort();
        final contrast = (values.last + .05) / (values.first + .05);
        expect(
          contrast,
          greaterThanOrEqualTo(4.5),
          reason: '${accent.label}, dark $dark',
        );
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
        DesktopApp(
          home: KeyedSubtree(
            child: GlassPanel(
              child: DesktopSearch(
                controller: text,
                focusNode: node,
                hint: 'Find a file',
              ),
            ),
          ),
        ),
      );
      await tester.enterText(find.byType(EditableText), 'draft');
      await tester.pumpAndSettle();
      await tester.tap(findTooltip('Clear search'));
      await tester.pumpAndSettle();
      expect(text.text, isEmpty);
      expect(node.hasFocus, isTrue);
    },
  );

  testWidgets('keyboard focus draws a ring and Enter presses the button', (
    tester,
  ) async {
    int presses = 0;
    await tester.pumpWidget(
      DesktopApp(
        home: Center(
          child: DesktopIconButton(
            label: 'Refresh',
            icon: LucideIcons.refreshCw,
            onPressed: () => presses++,
          ),
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    final primary = DesktopPalette(const DesktopStyle().theme).primary;
    final ring = find.byWidgetPredicate((widget) {
      if (widget is! Container) return false;
      final decoration = widget.decoration;
      return decoration is BoxDecoration &&
          decoration.border == Border.all(color: primary, width: 2);
    });
    expect(ring, findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(presses, 1);
  });

  testWidgets('a menu near the corner stays on screen and runs its entry', (
    tester,
  ) async {
    final picked = <String>[];
    late BuildContext host;
    await tester.pumpWidget(
      DesktopApp(
        home: Builder(
          builder: (context) {
            host = context;
            return const SizedBox.expand();
          },
        ),
      ),
    );
    Future<void> open() async {
      unawaited(
        showDesktopMenu(
          host,
          position: const Offset(795, 595),
          label: 'Window',
          entries: [
            for (final name in ['Minimize', 'Close'])
              MenuEntry(label: name, onSelected: () => picked.add(name)),
          ],
        ),
      );
      await tester.pumpAndSettle();
    }

    await open();
    final close = tester.getRect(find.text('Close'));
    expect(close.right, lessThan(800));
    expect(close.bottom, lessThan(600));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Close'), findsNothing);
    expect(picked, isEmpty);

    await open();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(picked, ['Close']);
    expect(find.text('Close'), findsNothing);
  });

  testWidgets('a long press selects read-only text and offers Copy', (
    tester,
  ) async {
    final text = TextEditingController(text: 'Meet at the station');
    addTearDown(text.dispose);
    await tester.pumpWidget(
      DesktopApp(
        home: Padding(
          padding: const EdgeInsets.all(100),
          child: DesktopTextArea(
            controller: text,
            readOnly: true,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
    await tester.longPressAt(
      tester.getTopLeft(find.byType(EditableText)) + const Offset(8, 8),
    );
    await tester.pumpAndSettle();
    expect(text.selection.textInside(text.text), 'Meet');
    expect(find.text('Copy'), findsOneWidget);
    expect(find.text('Paste'), findsNothing);
  });
}
