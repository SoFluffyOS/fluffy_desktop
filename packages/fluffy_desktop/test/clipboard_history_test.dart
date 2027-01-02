import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

class _Notes implements ApplicationProvider {
  static const app = AppId('notes');

  @override
  Iterable<Application> get applications => const [Application(app, 'Notes')];

  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(const DesktopTextEditor());
}

void main() {
  test('keeps the last texts, each once', () {
    final history = ClipboardHistory();
    for (var i = 0; i < 40; i++) {
      history.add('$i');
    }
    history
      ..add('30')
      ..add(' \n')
      ..add('x' * (2 << 20));
    expect(history.texts, hasLength(25));
    expect(history.texts.take(3), ['30', '39', '38']);
    history.add('y' * (1 << 20));
    expect(history.texts.single, startsWith('y'), reason: 'no room beside it');
    history.clear();
    expect(history.texts, isEmpty);
  });

  testWidgets('a text from before is pasted where one was typing', (t) async {
    String? device = 'newest';
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          device = (call.arguments as Map)['text'] as String?;
        }
        return switch (call.method) {
          'Clipboard.getData' => {'text': device},
          'Clipboard.hasStrings' => {'value': true},
          _ => null,
        };
      },
    );
    addTearDown(
      () => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );

    late final ClipboardHistory history;
    history = ClipboardHistory(look: () async => history.add(device!));
    history
      ..add('first')
      ..add('second\n   line');
    final controller = DesktopController(_Notes());
    addTearDown(controller.dispose);
    await t.pumpWidget(
      DesktopApp(
        language: 'en',
        home: FluffyDesktop(controller: controller, clipboard: history),
      ),
    );
    controller.open(_Notes.app);
    await settleDock(t);
    final field = find.byType(EditableText);
    await t.enterText(field, 'Say: ');
    Future<void> open() async {
      const keys = [
        LogicalKeyboardKey.controlLeft,
        LogicalKeyboardKey.altLeft,
        LogicalKeyboardKey.space,
      ];
      for (final key in keys) {
        await t.sendKeyDownEvent(key);
      }
      for (final key in keys.reversed) {
        await t.sendKeyUpEvent(key);
      }
      await t.pumpAndSettle();
    }

    await open();
    expect(find.text('newest'), findsOneWidget);
    expect(find.text('second line'), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    await t.pumpAndSettle();
    expect(find.text('second line'), findsNothing);
    expect(
      t.widget<EditableText>(field).controller.text,
      'Say: second\n   line',
    );

    await open();
    await openSubmenu(t, 'Remove a text');
    await t.tap(find.text('first').last);
    await t.pumpAndSettle();
    expect(history.texts, ['second\n   line', 'newest']);
    expect(
      t.widget<EditableText>(field).controller.text,
      'Say: second\n   line',
      reason: 'nothing is pasted',
    );

    await open();
    await t.tap(find.text('Clear history'));
    await t.pumpAndSettle();
    expect(history.texts, isEmpty);
  });
}
