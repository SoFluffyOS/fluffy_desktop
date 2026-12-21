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
  late MemorySystemStatus system;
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
    system = MemorySystemStatus(
      battery: (level: 64, power: PowerSource.charger),
    );
  });
  tearDown(() {
    media.dispose();
    system.dispose();
    controller.dispose();
    prefs.dispose();
  });

  Future<void> start(WidgetTester t) async {
    t.view
      ..physicalSize = const Size(1200, 900)
      ..devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(1200, 900)),
          child: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            media: media,
            system: system,
          ),
        ),
      ),
    );
    await settleDock(t);
  }

  Finder card(DesktopWidgetKind kind) =>
      find.byKey(ValueKey('widget ${kind.name}'));

  test('widgets, each in its corner, round-trip, and an older media '
      'widget comes along', () {
    expect(prefs.desktopWidgets, isEmpty, reason: 'added, not given');
    prefs
      ..addWidget(DesktopWidgetKind.clock)
      ..addWidget(DesktopWidgetKind.media, corner: DesktopCorner.bottomLeft)
      ..addWidget(DesktopWidgetKind.clock);
    expect(prefs.desktopWidgets, hasLength(2), reason: 'one of each');
    prefs.moveWidget(DesktopWidgetKind.clock, DesktopCorner.bottomLeft);

    final restored = DesktopPreferences(snapshot: prefs.encode());
    addTearDown(restored.dispose);
    expect(restored.desktopWidgets, [
      (kind: DesktopWidgetKind.media, corner: DesktopCorner.bottomLeft),
      (kind: DesktopWidgetKind.clock, corner: DesktopCorner.bottomLeft),
    ]);

    final older = DesktopPreferences(
      snapshot:
          '{"version": 1, "media_widget": {"show": true, "corner": "topLeft"}}',
    );
    addTearDown(older.dispose);
    expect(older.desktopWidgets, [
      (kind: DesktopWidgetKind.media, corner: DesktopCorner.topLeft),
    ]);
    expect(
      DesktopCorner.nearest(const Alignment(-.2, .7)),
      DesktopCorner.bottomLeft,
    );
  });

  testWidgets('Widgets in the wallpaper\'s menu lists every kind, and adds '
      'them to the top right, one under the other', (t) async {
    await start(t);
    for (final label in ['Media controls', 'Clock', 'Calendar', 'Battery']) {
      await t.tapAt(const Offset(40, 500), buttons: kSecondaryButton);
      await t.pumpAndSettle();
      await openSubmenu(t, 'Widgets');
      await t.tap(find.text(label).last);
      await t.pumpAndSettle();
    }

    expect(prefs.desktopWidgets, hasLength(4));
    final media = t.getRect(card(DesktopWidgetKind.media));
    final clock = t.getRect(card(DesktopWidgetKind.clock));
    final calendar = t.getRect(card(DesktopWidgetKind.calendar));
    expect(media.width, 340);
    expect(media.top, 16, reason: 'its margin from the top');
    expect(1200 - media.right, 16, reason: 'and from the right');
    expect(clock.top - media.bottom, 12, reason: 'the gap between them');
    expect(calendar.top, greaterThan(clock.bottom));
    expect(
      find.descendant(
        of: card(DesktopWidgetKind.media),
        matching: find.text('Nothing playing'),
      ),
      findsOne,
    );
    expect(
      find.descendant(
        of: card(DesktopWidgetKind.battery),
        matching: find.text('64 %'),
      ),
      findsOne,
    );
  });

  testWidgets('the media widget\'s buttons control the player', (t) async {
    prefs.addWidget(DesktopWidgetKind.media);
    media.nowPlaying = song;
    await start(t);
    await t.pumpAndSettle();
    final widget = card(DesktopWidgetKind.media);
    expect(find.descendant(of: widget, matching: find.text('Song')), findsOne);
    await t.tap(
      find.descendant(of: widget, matching: find.bySemanticsLabel('Pause')),
    );
    await t.tap(
      find.descendant(of: widget, matching: find.bySemanticsLabel('Next')),
    );
    expect(commands, [MediaCommand.pause, MediaCommand.next]);
  });

  testWidgets('the calendar marks today, in this month', (t) async {
    prefs.addWidget(DesktopWidgetKind.calendar);
    await start(t);
    final today = DateTime.now();
    final widget = card(DesktopWidgetKind.calendar);
    expect(
      find.descendant(of: widget, matching: find.text('${today.day}')),
      findsOne,
    );
    final last = DateTime(today.year, today.month + 1, 0).day;
    expect(find.descendant(of: widget, matching: find.text('$last')), findsOne);
  });

  testWidgets('dragged, a widget goes to the nearest corner; right-click '
      'removes it', (t) async {
    prefs.addWidget(DesktopWidgetKind.clock);
    await start(t);
    final from = t.getRect(card(DesktopWidgetKind.clock));
    await t.drag(card(DesktopWidgetKind.clock), const Offset(-900, 600));
    await t.pumpAndSettle();
    expect(prefs.desktopWidgets.single.corner, DesktopCorner.bottomLeft);
    final to = t.getRect(card(DesktopWidgetKind.clock));
    expect(to.left, 16);
    expect(to.height, from.height);

    await t.tapAt(to.center, buttons: kSecondaryButton);
    await t.pumpAndSettle();
    await t.tap(find.text('Remove widget'));
    await t.pumpAndSettle();
    expect(prefs.desktopWidgets, isEmpty);
    expect(card(DesktopWidgetKind.clock), findsNothing);
  });
}
