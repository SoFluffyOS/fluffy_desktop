import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'support.dart';

void main() {
  Future<void> mount(
    WidgetTester t, {
    String initial = '',
    VoidCallback? onNew,
  }) async {
    await t.pumpWidget(
      DesktopApp(
        home: KeyedSubtree(
          child: DesktopTextEditor(initialText: initial, onNew: onNew),
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  testWidgets(
    'a filled draft retains its accessible name and editing actions',
    (t) async {
      await mount(t, initial: 'A draft');
      final field = find.byType(EditableText);
      t.semantics.tap(find.semantics.byValue('A draft'));
      await t.pumpAndSettle();
      expect(t.widget<EditableText>(field).focusNode.hasFocus, isTrue);
      expect(t.testTextInput.isVisible, isTrue);
      expect(
        t.getSemantics(field),
        isSemantics(
          label: 'Quick note',
          value: 'A draft',
          isTextField: true,
          isEnabled: true,
          hasEnabledState: true,
          isMultiline: true,
          hasTapAction: true,
          hasSetTextAction: true,
        ),
      );
    },
  );

  testWidgets(
    'draft counts graphemes and preserves IME composition and plain text',
    (t) async {
      await mount(t);
      const text = 'One\nCafe\u0301 👩🏽‍💻';
      final field = find.byType(EditableText);
      await t.showKeyboard(field);
      const value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: 6),
        composing: TextRange(start: 1, end: 6),
      );
      t.testTextInput.updateEditingValue(value);
      await t.pump();
      final controller = t.widget<EditableText>(field).controller;
      expect(controller.value, value);
      final span = controller.buildTextSpan(
        context: t.element(field),
        withComposing: true,
      );
      expect(span.toPlainText(), text);
      final composing = span.children!
          .whereType<TextSpan>()
          .where((s) => s.style?.decoration == TextDecoration.underline)
          .map((s) => s.text)
          .join();
      expect(composing, 'ne\nCa');
      expect(find.text('3 words   ·   10 characters'), findsOneWidget);
    },
  );

  testWidgets('a file keeps its name, its look and its tabs', (t) async {
    final kept = <String>[];
    final editor = DesktopTextEditor(
      title: 'notes.yaml',
      code: true,
      initialText: 'on:\n  push:\n',
      onChanged: kept.add,
    );
    final surface = WindowSurface(editor);
    addTearDown(surface.dispose);
    await t.pumpWidget(
      DesktopApp(
        home: WindowSurfaceScope(surface: surface, child: editor),
      ),
    );
    await t.pumpAndSettle();
    expect(surface.title.value, 'notes.yaml');
    expect(find.text('notes.yaml'), findsOneWidget);
    expect(find.text('Quick note'), findsNothing);

    final field = t.widget<EditableText>(find.byType(EditableText));
    expect(field.style.fontFamily, 'monospace');
    expect(field.autocorrect, isFalse);
    expect(field.textCapitalization, TextCapitalization.none);
    final span = field.controller.buildTextSpan(
      context: t.element(find.byType(EditableText)),
      withComposing: false,
    );
    expect(span.children, isNull, reason: 'no heading');

    await t.showKeyboard(find.byType(EditableText));
    field.controller.selection = const TextSelection.collapsed(offset: 12);
    await t.sendKeyEvent(LogicalKeyboardKey.tab);
    expect(kept.last, 'on:\n  push:\n  ');
    expect(field.controller.selection.baseOffset, 14);
  });

  testWidgets('a host can keep the text, say so and add buttons', (t) async {
    final kept = <String>[];
    await t.pumpWidget(
      DesktopApp(
        home: DesktopTextEditor(
          initialText: 'Sample',
          onChanged: kept.add,
          actions: (_) => const [Text('Mine')],
          status: (_) => const Text('Kept'),
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(find.text('Mine'), findsOneWidget);
    expect(find.text('Kept'), findsOneWidget);
    expect(find.text('In memory'), findsNothing);
    expect(kept, isEmpty);

    final field = find.byType(EditableText);
    await t.enterText(field, 'More');
    // The cursor moves without changing the text.
    t.widget<EditableText>(field).controller.selection =
        const TextSelection.collapsed(offset: 1);
    await t.pump();
    expect(kept, ['More']);
  });

  testWidgets(
    'toolbar undo and redo restore edits, zoom preserves text and selection',
    (t) async {
      int newDrafts = 0;
      await mount(t, initial: 'Sample', onNew: () => newDrafts++);
      final field = find.byType(EditableText);
      Future<void> tap(Finder button) async {
        await t.tap(button);
        await t.pumpAndSettle();
      }

      final controller = t.widget<EditableText>(field).controller;
      await t.tap(field);
      await t.pump(const Duration(milliseconds: 650));
      await t.enterText(field, 'First');
      await t.pump(const Duration(milliseconds: 650));
      await t.enterText(field, 'First\nAnother line');
      await t.pump(const Duration(milliseconds: 650));
      await tap(findTooltip('Undo'));
      expect(controller.text, 'First');
      await tap(findTooltip('Redo'));
      expect(controller.text, 'First\nAnother line');
      const selection = TextSelection(baseOffset: 2, extentOffset: 8);
      controller.selection = selection;
      await t.pump();
      await tap(findTooltip('Text size'));
      await tap(find.text('Large'));
      expect(t.widget<EditableText>(field).style.fontSize, 19);
      expect(controller.selection, selection);
      await tap(findTooltip('New note'));
      expect(newDrafts, 1);
    },
  );

  testWidgets(
    'keyboard-height changes leave the same editable and undo stack mounted',
    (t) async {
      await mount(t);
      final field = find.byType(EditableText);
      await t.enterText(field, 'Draft');
      await t.pumpAndSettle();
      final state = t.state<EditableTextState>(find.byType(EditableText));
      final controller = state.widget.controller;
      const selection = TextSelection(baseOffset: 1, extentOffset: 4);
      controller.selection = selection;
      addTearDown(() => t.binding.setSurfaceSize(null));
      for (final size in [
        const Size(280, 260),
        const Size(220, 80),
        const Size(690, 400),
      ]) {
        await t.binding.setSurfaceSize(size);
        await t.pumpAndSettle();
        expect(
          t.state<EditableTextState>(find.byType(EditableText)),
          same(state),
        );
        expect(controller.selection, selection);
        expect(state.widget.focusNode.hasFocus, isTrue);
        expect(controller.text, 'Draft');
      }
    },
  );
}
