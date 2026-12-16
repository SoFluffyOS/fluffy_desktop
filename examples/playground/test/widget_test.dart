import 'package:flutter/services.dart';
import 'package:playground/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('local draft, remote files, disconnect and reconnect', (t) async {
    await t.pumpWidget(const Playground());
    await t.pumpAndSettle();
    Future<void> tap(Finder f) async {
      await t.tap(f);
      await t.pumpAndSettle();
    }

    await t.enterText(find.byType(TextField), 'Draft');
    await tap(find.byTooltip('Minimize'));
    await tap(find.byTooltip('Notes · 1'));
    expect(find.text('Draft'), findsOneWidget);
    await t.showKeyboard(find.byType(TextField));
    await t.pumpAndSettle();
    final editor = t.widget<EditableText>(find.byType(EditableText));
    expect(editor.focusNode.hasFocus, isTrue);
    await tap(find.byTooltip('Open Files'));
    expect(editor.focusNode.hasFocus, isFalse);
    expect(t.testTextInput.isVisible, isFalse);
    await tap(find.text('Documents'));
    expect(find.text('Ideas.txt'), findsOneWidget);
    await tap(find.text('Ideas.txt'));
    expect(find.textContaining('split view'), findsOneWidget);
    await tap(find.byTooltip('Switch to Ferret'));
    expect(find.textContaining('Simulated remote screen'), findsOneWidget);
    await tap(find.byTooltip('Open Paired files'));
    await tap(find.text('Downloads'));
    expect(find.text('Trip notes.txt'), findsOneWidget);
    await tap(find.byTooltip('Disconnect'));
    expect(find.text('Disconnected'), findsOneWidget);
    expect(find.text('Trip notes.txt'), findsNothing);
    await tap(find.byTooltip('Reconnect'));
    expect(find.text('Downloads'), findsOneWidget);
    await tap(find.byTooltip('Switch to Otter'));
    expect(find.text('Draft'), findsOneWidget);
    await tap(find.byTooltip('Notes · 1'));
    await t.enterText(find.byType(TextField), 'Resumed');
    expect(find.text('Resumed'), findsOneWidget);
  });
  testWidgets('compact settings filter and light mode', (t) async {
    await t.binding.setSurfaceSize(const Size(360, 600));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(const Playground());
    await t.pumpAndSettle();
    await t.tap(find.byTooltip('Open Settings'));
    await t.pumpAndSettle();
    await t.tap(find.text('Dark theme'));
    await t.pumpAndSettle();
    expect(
      Theme.of(t.element(find.text('Dark theme'))).brightness,
      Brightness.light,
    );
    await t.enterText(find.byType(TextField).last, 'Next');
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
