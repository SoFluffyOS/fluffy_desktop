import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

const phone = AppId('phone');

/// A phone app's window, as Ferret draws one: it takes every key for the
/// phone, modifiers and their release too, and passes on only the chords
/// the desktop asked for, such as Alt + F1.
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
      if (event.logicalKey == LogicalKeyboardKey.f1 && event is! KeyUpEvent) {
        return KeyEventResult.ignored;
      }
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
      WindowSurface(const _Phone());
}

void main() {
  late DesktopPreferences prefs;
  late DesktopController controller;
  setUp(() {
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
    expect(find.textContaining('Release to switch'), findsOneWidget);

    await t.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await t.pumpAndSettle();
    expect(find.textContaining('Release to switch'), findsNothing);
    expect(controller.active?.id, back);
  });
}
