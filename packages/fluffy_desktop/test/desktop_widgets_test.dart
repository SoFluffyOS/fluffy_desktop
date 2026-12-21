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

  test('widgets and where they were put round-trip, and an older media '
      'widget comes along', () {
    expect(prefs.desktopWidgets, isEmpty, reason: 'added, not given');
    prefs
      ..addWidget(DesktopWidgetKind.clock)
      ..addWidget(DesktopWidgetKind.media)
      ..addWidget(DesktopWidgetKind.clock);
    expect(prefs.desktopWidgets, hasLength(2), reason: 'one of each');
    prefs.placeWidget(
      DesktopWidgetKind.clock,
      const Rect.fromLTWH(40, 300, 420, 180),
    );

    final restored = DesktopPreferences(snapshot: prefs.encode());
    addTearDown(restored.dispose);
    expect(restored.desktopWidgets, [
      (
        kind: DesktopWidgetKind.clock,
        frame: const Rect.fromLTWH(40, 300, 420, 180),
      ),
      (kind: DesktopWidgetKind.media, frame: null),
    ]);

    final older = DesktopPreferences(
      snapshot:
          '{"version": 1, "media_widget": {"show": true, "corner": "topLeft"}}',
    );
    addTearDown(older.dispose);
    expect(older.desktopWidgets, [
      (kind: DesktopWidgetKind.media, frame: null),
    ]);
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
    expect(media.size, const Size(340, 96));
    expect(media.top, 16, reason: 'its margin from the top');
    expect(1200 - media.right, 16, reason: 'and from the right');
    expect(clock.top - media.bottom, 12, reason: 'the gap between them');
    expect(1200 - clock.right, 16);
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

  testWidgets('dragged, a widget goes where it is dropped; dragged by its '
      'corner, it resizes, its content with it; right-click removes it', (
    t,
  ) async {
    prefs.addWidget(DesktopWidgetKind.clock);
    await start(t);
    final widget = card(DesktopWidgetKind.clock);
    final from = t.getRect(widget);
    await t.drag(widget, const Offset(-500, 300));
    await t.pumpAndSettle();
    final moved = t.getRect(widget);
    expect(moved.topLeft, from.topLeft + const Offset(-500, 300));
    expect(prefs.desktopWidgets.single.frame, isNotNull, reason: 'kept');

    final text = find.descendant(of: widget, matching: find.byType(Text));
    final small = t.getRect(text.first);
    await t.drag(
      find.byKey(const ValueKey('resize clock')),
      const Offset(260, 120),
    );
    await t.pumpAndSettle();
    final resized = t.getRect(widget);
    expect(resized.topLeft, moved.topLeft, reason: 'its corner moves only');
    expect(resized.width, closeTo(moved.width + 260, .01));
    expect(resized.height, closeTo(moved.height + 120, .01));
    expect(t.getRect(text.first).width, greaterThan(small.width * 1.5));

    await t.drag(widget, const Offset(5000, 5000));
    await t.pumpAndSettle();
    expect(t.getRect(widget).bottomRight.dx, lessThanOrEqualTo(1200));

    await t.tapAt(t.getRect(widget).center, buttons: kSecondaryButton);
    await t.pumpAndSettle();
    await t.tap(find.text('Remove widget'));
    await t.pumpAndSettle();
    expect(prefs.desktopWidgets, isEmpty);
    expect(widget, findsNothing);
  });

  testWidgets('the wallpaper\'s icons keep clear of a widget', (t) async {
    prefs
      ..addDesktopIcon(const AppId('notes'))
      ..addWidget(DesktopWidgetKind.clock);
    controller.dispose();
    controller = DesktopController(_OneApp());
    await start(t);
    final icon = find.bySemanticsLabel('Notes');
    expect(icon, findsOne);
    expect(
      t.getRect(icon).overlaps(t.getRect(card(DesktopWidgetKind.clock))),
      isFalse,
    );

    prefs.placeWidget(
      DesktopWidgetKind.clock,
      const Rect.fromLTWH(0, 0, 300, 200),
    );
    await t.pumpAndSettle();
    final clear = t.getRect(icon);
    expect(
      clear.overlaps(t.getRect(card(DesktopWidgetKind.clock))),
      isFalse,
      reason: 'it moved out from under the widget',
    );
  });
}

class _OneApp implements ApplicationProvider {
  @override
  Iterable<Application> applications = const [
    Application(AppId('notes'), 'Notes'),
  ];
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(Text('Content ${window.value}'));
}
