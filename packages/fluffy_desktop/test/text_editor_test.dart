import 'dart:async';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'support.dart';

Future<void> tapFind(WidgetTester t) async {
  await t.tap(findTooltip('Find'));
  await t.pumpAndSettle();
}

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

  testWidgets('a text from elsewhere leaves the cursor by its words, and can '
      'be undone', (t) async {
    final texts = StreamController<String>.broadcast(sync: true);
    addTearDown(texts.close);
    final kept = <String>[];
    await t.pumpWidget(
      DesktopApp(
        home: DesktopTextEditor(
          title: 'list.txt',
          initialText: 'Milk\nBread\nEggs',
          onChanged: kept.add,
          replacements: texts.stream,
        ),
      ),
    );
    await t.pumpAndSettle();
    final field = find.byType(EditableText);
    await t.showKeyboard(field);
    final controller = t.widget<EditableText>(field).controller;
    String beforeCursor() => controller.selection.textBefore(controller.text);

    controller.selection = const TextSelection.collapsed(offset: 11);
    await t.pump(const Duration(seconds: 1));
    texts.add('Milk\nButter\nTea\nEggs');
    await t.pump(const Duration(seconds: 1));
    expect(beforeCursor(), 'Milk\nButter\nTea\n', reason: 'before Eggs');
    texts.add('Milk\nButter\nTea\nEggs\nSalt');
    expect(beforeCursor(), 'Milk\nButter\nTea\n');
    texts.add('Milk');
    expect(beforeCursor(), 'Milk', reason: 'its words are gone');
    expect(kept.last, 'Milk');
    await t.pump(const Duration(seconds: 1));

    await t.tap(find.bySemanticsLabel('Undo'));
    await t.pump();
    expect(controller.text, startsWith('Milk\nButter\nTea'));
  });

  testWidgets('a long first line names the window, its emoji whole', (t) async {
    final start = 'a' * 58;
    final editor = DesktopTextEditor(initialText: '$start🦦 and more');
    final surface = WindowSurface(editor);
    addTearDown(surface.dispose);
    await t.pumpWidget(
      DesktopApp(
        home: WindowSurfaceScope(surface: surface, child: editor),
      ),
    );
    await t.pumpAndSettle();
    expect(surface.title.value, '$start…');
  });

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

  testWidgets('finds words, and goes from one to the next', (t) async {
    final lines = [for (var i = 0; i < 200; i++) 'Line $i'];
    lines[150] = 'The Tide table';
    lines[3] = 'High tide';
    await mount(t, initial: lines.join('\n'));
    final field = find.byType(EditableText);
    final text = t.widget<EditableText>(field).controller;
    String selected() => text.selection.textInside(text.text);
    double scrolled() =>
        t.widget<EditableText>(field.last).scrollController!.offset;
    Future<void> key(
      LogicalKeyboardKey key, {
      LogicalKeyboardKey? with_,
    }) async {
      if (with_ != null) await t.sendKeyDownEvent(with_);
      await t.sendKeyEvent(key);
      if (with_ != null) await t.sendKeyUpEvent(with_);
      await t.pumpAndSettle();
    }

    await t.showKeyboard(field);
    text.selection = const TextSelection.collapsed(offset: 0);
    final before = t.getRect(field);
    await key(LogicalKeyboardKey.keyF, with_: LogicalKeyboardKey.controlLeft);
    expect(t.getRect(field.last), before, reason: 'the text stays in place');
    await t.enterText(field.first, 'tide');
    await t.pumpAndSettle();
    expect(find.text('1 of 2'), findsOneWidget);
    expect(selected(), 'tide');
    expect(scrolled(), 0);

    await key(LogicalKeyboardKey.enter);
    expect(find.text('2 of 2'), findsOneWidget);
    expect(selected(), 'Tide');
    expect(scrolled(), greaterThan(1000));
    await key(LogicalKeyboardKey.enter);
    expect(find.text('1 of 2'), findsOneWidget, reason: 'starts over');
    await key(LogicalKeyboardKey.enter, with_: LogicalKeyboardKey.shiftLeft);
    expect(find.text('2 of 2'), findsOneWidget);

    await t.enterText(field.first, 'tides');
    await t.pumpAndSettle();
    expect(find.text('No matches'), findsOneWidget);

    await t.enterText(field.first, 'high');
    await t.pumpAndSettle();
    await key(LogicalKeyboardKey.escape);
    expect(field, findsOneWidget);
    expect(selected(), 'High');
    expect(t.widget<EditableText>(field).focusNode.hasFocus, isTrue);

    // The selected word comes along, and the button does the same.
    await t.tap(findTooltip('Find'));
    await t.pumpAndSettle();
    expect(t.widget<EditableText>(field.first).controller.text, 'High');
    expect(find.text('1 of 1'), findsOneWidget);
  });

  testWidgets('puts other words in the place of those it finds', (t) async {
    await mount(t, initial: r'Port 80, port 81, PORT 82');
    final field = find.byType(EditableText);
    final text = t.widget<EditableText>(field).controller;
    String selected() => text.selection.textInside(text.text);
    bool focused(Finder finder) =>
        t.widget<EditableText>(finder).focusNode.hasFocus;
    Future<void> tap(String label) async {
      await t.tap(findTooltip(label));
      await t.pumpAndSettle();
    }

    await t.showKeyboard(field);
    text.selection = const TextSelection(baseOffset: 9, extentOffset: 13);
    await t.pump(const Duration(seconds: 1));
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.keyH);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
    expect(field, findsNWidgets(3));
    expect(find.text('2 of 3'), findsOneWidget);
    expect(focused(field.at(1)), isTrue, reason: 'the word is there already');

    // What means something in a pattern is only text here.
    await t.enterText(field.at(1), r'$1 port');
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    await t.pumpAndSettle();
    expect(text.text, r'Port 80, $1 port 81, PORT 82');
    expect(selected(), 'PORT', reason: 'not the one it just wrote');
    expect(find.text('3 of 3'), findsOneWidget);
    expect(focused(field.at(1)), isTrue);
    await t.pump(const Duration(seconds: 1));

    await t.enterText(field.at(1), 'x');
    await tap('Replace all');
    expect(text.text, r'x 80, $1 x 81, x 82');
    expect(find.text('3 replaced'), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
    await t.enterText(field.first, 'nothing');
    await t.pumpAndSettle();
    expect(find.text('No matches'), findsOneWidget);

    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(field, findsOneWidget);
    await tap('Undo');
    expect(text.text, r'Port 80, $1 port 81, PORT 82', reason: 'all at once');

    // The search opens without it, and a button brings it.
    await tap('Find');
    expect(field, findsNWidgets(2));
    await tap('Find and replace');
    expect(field, findsNWidgets(3));
    expect(focused(field.at(1)), isTrue);
    await tap('Find and replace');
    expect(field, findsNWidgets(2));
    expect(focused(field.first), isTrue);
  });

  testWidgets('replacing fits a small window', (t) async {
    addTearDown(() => t.binding.setSurfaceSize(null));
    await mount(t, initial: 'one two one');
    await tapFind(t);
    await t.tap(findTooltip('Find and replace'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText).first, 'one');
    for (final size in const [
      Size(700, 400),
      Size(340, 120),
      Size(339, 300),
      Size(400, 90),
    ]) {
      await t.binding.setSurfaceSize(size);
      await t.pumpAndSettle();
      expect(t.takeException(), isNull, reason: '$size');
      final room = size.width >= 340 && size.height >= 120;
      expect(
        find.byType(EditableText),
        findsNWidgets(room ? 3 : 2),
        reason: '$size',
      );
    }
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
