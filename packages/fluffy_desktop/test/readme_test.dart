import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// The README's "Add it to your app" sample, word for word, with a small
/// provider in place of the reader's own. If this stops compiling, the
/// README is wrong too.
class MyDesktop extends StatefulWidget {
  const MyDesktop({super.key});

  @override
  State<MyDesktop> createState() => _MyDesktopState();
}

class _MyDesktopState extends State<MyDesktop> {
  final _controller = DesktopController(MyApps()); // your ApplicationProvider
  final _preferences = DesktopPreferences();

  @override
  void dispose() {
    _controller.dispose();
    _preferences.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FluffyDesktop(controller: _controller, preferences: _preferences);
}

class MyApps implements ApplicationProvider {
  static const _hello = AppId('hello');

  @override
  Iterable<Application> get applications => const [
    Application(_hello, 'Hello'),
  ];

  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(const Center(child: SizedBox.square(dimension: 40)));
}

void main() {
  testWidgets('the README sample shows a desktop with its app in the dock', (
    t,
  ) async {
    t.view.physicalSize = const Size(1280, 800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const DesktopApp(home: MyDesktop()));
    await t.pumpAndSettle();
    expect(find.byType(FluffyDesktop), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('Hello')), findsWidgets);
  });
}
