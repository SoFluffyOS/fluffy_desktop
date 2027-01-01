import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

const phone = AppId('phone');

/// The keys the phone's windows got as they went down.
final heard = <LogicalKeyboardKey>[];

/// The keys the phone's windows need even in a shortcut.
final claimed = <LogicalKeyboardKey>{};

/// A phone app's window, as Ferret draws one: it takes every key for the
/// phone, modifiers and their release too.
class _Phone extends StatefulWidget {
  const _Phone();

  @override
  State<_Phone> createState() => _PhoneState();
}

class _PhoneState extends State<_Phone> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.requestFocus();
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Focus(
    focusNode: _focus,
    onKeyEvent: (_, event) {
      if (event is! KeyUpEvent) heard.add(event.logicalKey);
      return KeyEventResult.handled;
    },
    child: const SizedBox.expand(),
  );
}

class Apps implements ApplicationProvider {
  @override
  Iterable<Application> applications = const [
    Application(phone, 'Phone app', multiple: true),
  ];
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(const _Phone())
        ..claimsKey = (event) => claimed.contains(event.logicalKey);
}

void main() {
  late DesktopPreferences prefs;
  late DesktopController controller;
  setUp(() {
    heard.clear();
    claimed.clear();
    controller = DesktopController(Apps());
    prefs = DesktopPreferences();
  });
  tearDown(() {
    controller.dispose();
    prefs.dispose();
  });

  testWidgets('the switch ends when Alt goes up, even where a window took '
      'the key-up for itself', (t) async {
    expect(prefs.keymap.assign(DesktopCommand.cycle, 'alt+f1'), isTrue);
    final back = controller.open(phone)!;
    final front = controller.open(phone)!;
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(800, 600)),
          child: FluffyDesktop(controller: controller, preferences: prefs),
        ),
      ),
    );
    await settleDock(t);
    expect(controller.active?.id, front);

    await t.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.f1);
    await t.pumpAndSettle();
    expect(switcher, findsOneWidget);

    await t.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await t.pumpAndSettle();
    expect(switcher, findsNothing);
    expect(controller.active?.id, back);
  });

  testWidgets('the desktop\'s shortcuts and the switcher\'s arrows work over '
      'a window that takes every key, which hears nothing of them', (t) async {
    final windows = [for (var i = 0; i < 3; i++) controller.open(phone)!];
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(800, 600)),
          child: FluffyDesktop(controller: controller, preferences: prefs),
        ),
      ),
    );
    await settleDock(t);
    Future<void> hold(Future<void> Function() then) async {
      await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await then();
      await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await t.pumpAndSettle();
    }

    await hold(() async {
      await t.sendKeyEvent(LogicalKeyboardKey.keyY);
      await t.pumpAndSettle();
      expect(switcher, findsOneWidget);
      await t.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      await t.sendKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
      await t.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    });
    expect(controller.active?.id, windows.first);

    await hold(() => t.sendKeyEvent(LogicalKeyboardKey.keyL));
    expect(find.byType(EditableText), findsOneWidget, reason: 'the launcher');
    expect(heard.toSet(), {
      LogicalKeyboardKey.controlLeft,
      LogicalKeyboardKey.shiftLeft,
    });
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    await t.sendKeyEvent(LogicalKeyboardKey.keyB);
    expect(heard.last, LogicalKeyboardKey.keyB);
  });

  testWidgets('the switcher goes on from the window in use, though its dialog '
      'is in front', (t) async {
    final other = controller.open(phone)!, window = controller.open(phone)!;
    final dialog = controller.open(phone)!;
    controller
      ..belong(dialog, to: window)
      ..activate(window);
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(800, 600)),
          child: FluffyDesktop(controller: controller, preferences: prefs),
        ),
      ),
    );
    await settleDock(t);
    for (final next in [dialog, window, dialog, other]) {
      await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.keyY);
      if (next == other) await t.sendKeyEvent(LogicalKeyboardKey.keyY);
      await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await t.pumpAndSettle();
      expect(controller.active?.id, next);
    }
  });

  testWidgets('a window gets the keys it claims, and only while it is the one '
      'in use', (t) async {
    expect(prefs.keymap.assign(DesktopCommand.close, 'alt+f1'), isTrue);
    final id = controller.open(phone)!;
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(800, 600)),
          child: FluffyDesktop(controller: controller, preferences: prefs),
        ),
      ),
    );
    await settleDock(t);
    Future<void> press(LogicalKeyboardKey key) async {
      await t.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      await t.sendKeyEvent(key);
      await t.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
      await t.pumpAndSettle();
    }

    // A game where F1 plays.
    claimed.add(LogicalKeyboardKey.f1);
    await press(LogicalKeyboardKey.f1);
    expect(controller.getWindow(id), isNotNull);
    expect(heard, contains(LogicalKeyboardKey.f1));

    claimed.clear();
    await press(LogicalKeyboardKey.f1);
    expect(controller.getWindow(id), isNull);
  });
}
