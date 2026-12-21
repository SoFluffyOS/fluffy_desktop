import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/gestures.dart' show kSecondaryButton;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

class Apps implements ApplicationProvider {
  @override
  Iterable<Application> applications = const [];
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(Text('Content ${window.value}'));
}

void main() {
  late DesktopPreferences prefs;
  late DesktopController controller;
  late MemoryMedia media;
  late List<MediaCommand> commands;
  final song = DesktopMedia(
    app: const AppId('music'),
    appName: 'Music',
    title: 'Song',
    artist: 'Band',
    playing: true,
    commands: const {MediaCommand.pause, MediaCommand.next},
  );
  setUp(() {
    controller = DesktopController(Apps());
    prefs = DesktopPreferences();
    commands = [];
    media = MemoryMedia(onCommand: commands.add);
  });
  tearDown(() {
    media.dispose();
    controller.dispose();
    prefs.dispose();
  });

  Future<void> start(WidgetTester t) async {
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(800, 600)),
          child: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            media: media,
          ),
        ),
      ),
    );
    await settleDock(t);
  }

  final card = find.byKey(const ValueKey('media widget'));

  test('whether it shows and its corner round-trip', () {
    expect(prefs.showMediaWidget, isFalse, reason: 'added, not given');
    expect(prefs.mediaWidgetCorner, DesktopCorner.topRight);
    prefs
      ..showMediaWidget = true
      ..mediaWidgetCorner = DesktopCorner.bottomLeft;
    final restored = DesktopPreferences(snapshot: prefs.encode());
    addTearDown(restored.dispose);
    expect(restored.showMediaWidget, isTrue);
    expect(restored.mediaWidgetCorner, DesktopCorner.bottomLeft);
    expect(
      DesktopCorner.nearest(const Alignment(-.2, .7)),
      DesktopCorner.bottomLeft,
    );
  });

  testWidgets('added, it sits on the wallpaper\'s top right, says when '
      'nothing plays, and its buttons control the player', (t) async {
    prefs.showMediaWidget = true;
    await start(t);
    expect(card, findsOneWidget, reason: 'it stays, to be found');
    expect(
      find.descendant(of: card, matching: find.text('Nothing playing')),
      findsOne,
    );

    media.nowPlaying = song;
    await t.pumpAndSettle();
    expect(card, findsOneWidget);
    expect(find.descendant(of: card, matching: find.text('Song')), findsOne);
    final box = t.getRect(card);
    expect(box.width, 340);
    expect(box.top, 16, reason: 'its margin from the top');
    expect(800 - box.right, 16, reason: 'and from the right');

    await t.tap(
      find.descendant(of: card, matching: find.bySemanticsLabel('Pause')),
    );
    await t.tap(
      find.descendant(of: card, matching: find.bySemanticsLabel('Next')),
    );
    expect(commands, [MediaCommand.pause, MediaCommand.next]);

    media.nowPlaying = null;
    await t.pumpAndSettle();
    expect(find.text('Nothing playing'), findsOne);
  });

  testWidgets('dragged, it settles in the nearest corner', (t) async {
    prefs.showMediaWidget = true;
    media.nowPlaying = song;
    await start(t);
    await t.pumpAndSettle();
    final from = t.getRect(card);
    await t.drag(
      find.descendant(of: card, matching: find.text('Band')),
      const Offset(-500, 300),
    );
    await t.pumpAndSettle();
    expect(prefs.mediaWidgetCorner, DesktopCorner.bottomLeft);
    final to = t.getRect(card);
    expect(to.left, 16);
    expect(to.height, from.height, reason: 'it keeps its size');
    expect(to.bottom, greaterThan(400));
  });

  testWidgets('Widgets in the wallpaper\'s menu adds it, and right-click '
      'removes it', (t) async {
    await start(t);
    expect(card, findsNothing);

    await t.tapAt(const Offset(40, 400), buttons: kSecondaryButton);
    await t.pumpAndSettle();
    await openSubmenu(t, 'Widgets');
    await t.tap(find.text('Media controls'));
    await t.pumpAndSettle();
    expect(prefs.showMediaWidget, isTrue);
    expect(card, findsOneWidget);

    await t.tapAt(
      t.getCenter(
        find.descendant(of: card, matching: find.text('Nothing playing')),
      ),
      buttons: kSecondaryButton,
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Remove widget'));
    await t.pumpAndSettle();
    expect(prefs.showMediaWidget, isFalse);
    expect(card, findsNothing);
  });
}
