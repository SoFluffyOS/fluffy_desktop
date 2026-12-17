import 'package:flutter/services.dart';
import 'package:playground/main.dart';
import 'package:playground/sessions.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';

import 'support.dart';

void main() {
  testWidgets('local draft, remote files, disconnect and reconnect', (t) async {
    await t.pumpWidget(const Playground());
    await t.pumpAndSettle();
    Future<void> tap(Finder f) async {
      await t.tap(f);
      await t.pumpAndSettle();
    }

    // A tap selects an item and a double tap opens it, as in Explorer.
    Future<void> open(Finder f) async {
      await tap(f);
      await tap(f);
    }

    await t.enterText(find.byType(EditableText), 'Draft');
    await tap(findTooltip('Minimize'));
    await tap(findTooltip('Notes · 1'));
    expect(find.text('Draft'), findsOneWidget);
    await t.showKeyboard(find.byType(EditableText));
    await t.pumpAndSettle();
    final editor = t.widget<EditableText>(find.byType(EditableText));
    expect(editor.focusNode.hasFocus, isTrue);
    await tap(findTooltip('Open Files'));
    expect(editor.focusNode.hasFocus, isFalse);
    expect(t.testTextInput.isVisible, isFalse);
    await open(fileItem('Documents'));
    expect(fileItem('Ideas.txt'), findsOneWidget);
    await open(fileItem('Ideas.txt'));
    expect(find.textContaining('split view'), findsOneWidget);
    await tap(findTooltip('Switch to Ferret'));
    expect(find.textContaining('Simulated remote screen'), findsOneWidget);
    await tap(findTooltip('Open Paired files'));
    await open(fileItem('Downloads'));
    expect(fileItem('Trip notes.txt'), findsOneWidget);
    await tap(findTooltip('Disconnect'));
    expect(find.text("Pixel 9 isn't connected anymore"), findsOneWidget);
    expect(find.text('Trip notes.txt'), findsNothing);
    await tap(findTooltip('Reconnect'));
    expect(find.text("Setting up Pixel 9's desktop…"), findsOneWidget);
    await t.pump(PairedSession.setupTime);
    await t.pumpAndSettle();
    expect(fileItem('Downloads'), findsOneWidget);
    await tap(findTooltip('Switch to Otter'));
    expect(find.text('Draft'), findsOneWidget);
    await tap(findTooltip('Notes · 1'));
    // The file preview behind the note is read-only text.
    final note = find.byWidgetPredicate(
      (widget) => widget is EditableText && !widget.readOnly,
    );
    await t.enterText(note, 'Resumed');
    expect(find.text('Resumed'), findsOneWidget);
  });
  testWidgets('compact settings filter and light mode', (t) async {
    await t.binding.setSurfaceSize(const Size(360, 600));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(const Playground());
    await t.pumpAndSettle();
    await t.tap(findTooltip('Open Settings'));
    await t.pumpAndSettle();
    await t.tap(find.text('Dark theme'));
    await t.pumpAndSettle();
    expect(
      FluffyTheme.of(t.element(find.text('Dark theme'))).brightness,
      Brightness.light,
    );
    await t.enterText(find.byType(EditableText).last, 'Next');
    await t.pumpAndSettle();
    expect(find.text('Next window'), findsOneWidget);
    expect(find.text('Dark theme'), findsNothing);
    await t.tap(find.text('Next window'));
    await t.pumpAndSettle();
    Future<void> chord(LogicalKeyboardKey key) async {
      await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyEvent(key);
      await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await t.pumpAndSettle();
    }

    await chord(LogicalKeyboardKey.keyK);
    expect(find.textContaining('Already used'), findsOneWidget);
    await chord(LogicalKeyboardKey.keyT);
    expect(find.textContaining('Reserved shortcut'), findsOneWidget);
    await chord(LogicalKeyboardKey.keyF);
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    await t.pumpAndSettle();
    expect(find.text('Ctrl + Shift + F'), findsOneWidget);
  });
}
