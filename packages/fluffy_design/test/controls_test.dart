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

  testWidgets('a search lets the keyboard put letters together, as Telex '
      'does, and corrects nothing', (tester) async {
    final text = TextEditingController();
    addTearDown(text.dispose);
    await tester.pumpWidget(
      DesktopApp(
        home: Center(
          child: DesktopSearch(controller: text, hint: 'Find a file'),
        ),
      ),
    );
    final field = tester.widget<EditableText>(find.byType(EditableText));
    // Without suggestions, Android's keyboard leaves "ghi chus" as it is.
    expect(field.enableSuggestions, isTrue);
    expect(field.autocorrect, isFalse);
  });

  testWidgets(
    'a search stays enabled and named with a query and a clear action',
    (tester) async {
      final text = TextEditingController();
      addTearDown(text.dispose);
      await tester.pumpWidget(
        DesktopApp(
          home: Center(
            child: DesktopSearch(controller: text, hint: 'Find a file'),
          ),
        ),
      );
      final field = find.byType(EditableText);
      void checkField() {
        expect(
          tester.getSemantics(field),
          isSemantics(
            label: 'Find a file',
            isTextField: true,
            isEnabled: true,
            hasTapAction: true,
            hasEnabledState: true,
          ),
        );
      }

      checkField();
      tester.semantics.tap(find.semantics.byLabel('Find a file'));
      await tester.pump();
      expect(tester.testTextInput.isVisible, isTrue);
      await tester.enterText(field, 'draft');
      await tester.pumpAndSettle();
      checkField();
      final clear = find.semantics.byLabel('Clear search');
      expect(clear, findsOneWidget);
      tester.semantics.tap(clear);
      await tester.pumpAndSettle();
      expect(text.text, isEmpty);
      checkField();
    },
  );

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
    final before = tester.getSize(findTooltip('Refresh'));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    expect(tester.getSize(findTooltip('Refresh')), before);
    expect(
      tester.getSemantics(findTooltip('Refresh')),
      isSemantics(label: 'Refresh', tooltip: '', isButton: true),
    );
    final primary = DesktopPalette(const DesktopStyle().theme).primary;
    final ring = find.byWidgetPredicate((widget) {
      if (widget is! Container) return false;
      // Drawn over the face, so the ring adds no size.
      final decoration = widget.foregroundDecoration;
      return decoration is ShapeDecoration &&
          decoration.shape is RoundedSuperellipseBorder &&
          (decoration.shape as RoundedSuperellipseBorder).side ==
              BorderSide(color: primary, width: 2);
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

  testWidgets('a menu button at the bottom of the screen opens its menu '
      'above itself, not over it', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(800, 600);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      DesktopApp(
        home: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: DesktopMenuButton(
              label: 'On the phone',
              icon: const IconData(0xe000),
              entries: () => [
                for (final name in ['Maps', 'Chrome'])
                  MenuEntry(label: name, onSelected: () {}),
              ],
            ),
          ),
        ),
      ),
    );

    final button = tester.getRect(find.byType(DesktopMenuButton));
    await tester.tap(find.byType(DesktopMenuButton));
    await tester.pumpAndSettle();

    expect(tester.getRect(find.text('Chrome')).bottom, lessThan(button.top));
  });

  testWidgets('long menus keep keyboard focus between system insets', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(800, 600);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    tester.view.padding = const FakeViewPadding(top: 54, left: 36);
    tester.view.viewInsets = const FakeViewPadding(bottom: 204);
    addTearDown(tester.view.resetPadding);
    addTearDown(tester.view.resetViewInsets);
    late BuildContext host;
    int? picked;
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
    unawaited(
      showDesktopMenu(
        host,
        position: const Offset(1, 560),
        label: 'Commands',
        entries: [
          for (var i = 0; i < 30; i++)
            MenuEntry(label: 'Entry $i', onSelected: () => picked = i),
        ],
      ),
    );
    await tester.pumpAndSettle();
    final first = find.text('Entry 0');
    final last = find.text('Entry 29');
    expect(tester.getTopLeft(first).dy, greaterThan(54));
    expect(tester.getTopLeft(first).dx, greaterThan(36));
    expect(last.hitTestable(), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.end);
    await tester.pumpAndSettle();
    expect(tester.getBottomLeft(last).dy, lessThan(600 - 204));
    expect(last.hitTestable(), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.home);
    await tester.pumpAndSettle();
    expect(first.hitTestable(), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(picked, 0);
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
    expect(tester.testTextInput.isVisible, isFalse);
    expect(text.selection.textInside(text.text), 'Meet');
    expect(find.text('Copy'), findsOneWidget);
    expect(find.text('Paste'), findsNothing);
  });
}
