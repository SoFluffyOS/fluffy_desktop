import 'dart:typed_data';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/gestures.dart' show kSecondaryButton;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

class Apps implements ApplicationProvider {
  @override
  Iterable<Application> applications = const [
    Application(AppId('notes'), 'Notes'),
  ];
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
  // The grid's cell: as many whole ones as fit, stretched to the edges.
  late Size cell;
  DesktopMedia song({Uint8List? artwork}) => DesktopMedia(
    app: const AppId('music'),
    appName: 'Music',
    title: 'Song',
    artist: 'Band',
    playing: true,
    artwork: artwork,
    position: Duration.zero,
    duration: const Duration(minutes: 4),
    commands: const {
      MediaCommand.pause,
      MediaCommand.next,
      MediaCommand.previous,
      MediaCommand.seek,
    },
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
    final room = t.getSize(find.byKey(const ValueKey('home grid')));
    final natural = DesktopIconSize.medium.cell;
    final columns = ((room.width - 24) / natural.width).floor();
    final rows = ((room.height - 24) / natural.height).floor();
    cell = Size((room.width - 24) / columns, (room.height - 24) / rows);
  }

  Finder card(DesktopWidgetKind kind) =>
      find.byKey(ValueKey('widget ${kind.name}'));
  Finder inside(DesktopWidgetKind kind, Finder finder) =>
      find.descendant(of: card(kind), matching: finder);

  test('widgets keep their cells and sizes; older ones come along', () {
    expect(prefs.desktopWidgets, isEmpty, reason: 'added, not given');
    prefs
      ..addWidget(DesktopWidgetKind.clock)
      ..addWidget(DesktopWidgetKind.media)
      ..addWidget(DesktopWidgetKind.clock);
    expect(prefs.desktopWidgets, hasLength(2), reason: 'one of each');
    expect(prefs.desktopWidgets.first.columns, 2);
    prefs.placeWidget(
      DesktopWidgetKind.clock,
      column: 3,
      row: 1,
      columns: 2,
      rows: 2,
    );

    final restored = DesktopPreferences(snapshot: prefs.encode());
    addTearDown(restored.dispose);
    expect(restored.desktopWidgets, [
      (
        kind: DesktopWidgetKind.clock,
        cell: (column: 3, row: 1),
        columns: 2,
        rows: 2,
      ),
      (kind: DesktopWidgetKind.media, cell: null, columns: 4, rows: 1),
    ]);

    final older = DesktopPreferences(
      snapshot:
          '{"version": 1, "widgets": [{"kind": "clock", '
          '"frame": [40, 300, 420, 180]}], '
          '"media_widget": {"show": true}}',
    );
    addTearDown(older.dispose);
    expect(older.desktopWidgets, [
      (kind: DesktopWidgetKind.clock, cell: null, columns: 2, rows: 1),
    ]);
  });

  testWidgets('Widgets in the wallpaper\'s menu adds each kind to free '
      'cells from the top right, and the icons keep clear', (t) async {
    prefs.addDesktopIcon(const AppId('notes'));
    await start(t);
    for (final label in ['Media controls', 'Clock', 'Calendar', 'Battery']) {
      await t.tapAt(const Offset(40, 600), buttons: kSecondaryButton);
      await t.pumpAndSettle();
      await openSubmenu(t, 'Widgets');
      await t.tap(find.text(label).last);
      await t.pumpAndSettle();
    }

    final rects = [
      for (final kind in DesktopWidgetKind.values) t.getRect(card(kind)),
    ];
    for (final (i, a) in rects.indexed) {
      for (final b in rects.skip(i + 1)) {
        expect(a.overlaps(b), isFalse, reason: 'each its own cells');
      }
    }
    final media = t.getRect(card(DesktopWidgetKind.media));
    expect(media.width, closeTo(cell.width * 4 - 8, .01), reason: 'four cells');
    expect(media.height, closeTo(cell.height - 8, .01));
    expect(1200 - media.right, closeTo(12 + 4, .01), reason: 'to the edge');
    expect(
      inside(DesktopWidgetKind.media, find.text('Nothing playing')),
      findsOne,
    );
    final icon = t.getRect(find.bySemanticsLabel('Notes'));
    for (final rect in rects) {
      expect(icon.overlaps(rect), isFalse);
    }
  });

  testWidgets('dragged, a widget follows the pointer, shows where it will '
      'land, and snaps to those cells', (t) async {
    prefs.addWidget(DesktopWidgetKind.clock);
    await start(t);
    final widget = card(DesktopWidgetKind.clock);
    final from = t.getRect(widget);

    final gesture = await t.startGesture(from.center);
    await gesture.moveBy(Offset(-cell.width * 3 - 20, cell.height * 2 + 30));
    await t.pump();
    expect(find.byKey(const ValueKey('widget landing')), findsOne);
    final landing = t.getRect(find.byKey(const ValueKey('widget landing')));
    expect(
      landing.topLeft,
      from.topLeft + Offset(-cell.width * 3, cell.height * 2),
    );
    await gesture.up();
    await t.pumpAndSettle();

    expect(t.getRect(widget).topLeft, landing.topLeft);
    expect(find.byKey(const ValueKey('widget landing')), findsNothing);
    expect(prefs.desktopWidgets.single.cell, isNotNull);
  });

  testWidgets('dragged by its corner, a widget grows by whole cells, and '
      'lays itself out for them', (t) async {
    prefs
      ..addWidget(DesktopWidgetKind.battery)
      ..placeWidget(
        DesktopWidgetKind.battery,
        column: 2,
        row: 2,
        columns: 1,
        rows: 1,
      );
    await start(t);
    expect(
      inside(DesktopWidgetKind.battery, find.text('64')),
      findsOne,
      reason: 'a ring round its level',
    );
    final from = t.getRect(card(DesktopWidgetKind.battery));

    await t.drag(
      find.byKey(const ValueKey('resize battery bottom right')),
      Offset(cell.width * 1.2, 10),
    );
    await t.pumpAndSettle();

    final to = t.getRect(card(DesktopWidgetKind.battery));
    expect(to.width, from.width + cell.width, reason: 'one more cell');
    expect(to.height, from.height);
    expect(prefs.desktopWidgets.single.columns, 2);
    expect(
      inside(DesktopWidgetKind.battery, find.text('64 %')),
      findsOne,
      reason: 'wider, its level beside a bar',
    );
  });

  testWidgets('the calendar shows today when small and the month when '
      'large', (t) async {
    prefs
      ..addWidget(DesktopWidgetKind.calendar)
      ..placeWidget(
        DesktopWidgetKind.calendar,
        column: 1,
        row: 1,
        columns: 1,
        rows: 1,
      );
    await start(t);
    final today = DateTime.now();
    final last = DateTime(today.year, today.month + 1, 0).day;
    expect(
      inside(DesktopWidgetKind.calendar, find.text('$last')),
      last == today.day ? findsOne : findsNothing,
    );

    prefs.placeWidget(
      DesktopWidgetKind.calendar,
      column: 1,
      row: 1,
      columns: 3,
      rows: 3,
    );
    await t.pumpAndSettle();
    expect(inside(DesktopWidgetKind.calendar, find.text('$last')), findsOne);
  });

  testWidgets('the media widget lays out its cover, titles and buttons for '
      'its size; its bar seeks when dragged, and the widget stays', (t) async {
    prefs
      ..addWidget(DesktopWidgetKind.media)
      ..placeWidget(
        DesktopWidgetKind.media,
        column: 1,
        row: 1,
        columns: 4,
        rows: 1,
      );
    media.nowPlaying = song(artwork: onePixelPng);
    await start(t);
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('media short')), findsOne);
    await t.tap(
      inside(DesktopWidgetKind.media, find.bySemanticsLabel('Pause')),
    );
    expect(commands, [MediaCommand.pause]);

    prefs.placeWidget(
      DesktopWidgetKind.media,
      column: 1,
      row: 1,
      columns: 4,
      rows: 2,
    );
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('media large')), findsOne);
    final at = t.getRect(card(DesktopWidgetKind.media));
    final bar = t.getRect(find.byKey(const ValueKey('media seek')));
    await t.dragFrom(
      bar.centerLeft + const Offset(4, 0),
      Offset(bar.width / 2, 0),
    );
    await t.pumpAndSettle();
    expect(media.lastSeek?.inSeconds, inInclusiveRange(100, 140));
    expect(t.getRect(card(DesktopWidgetKind.media)), at);

    prefs.placeWidget(
      DesktopWidgetKind.media,
      column: 1,
      row: 1,
      columns: 2,
      rows: 2,
    );
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('media narrow')), findsOne);

    for (final columns in [1, 2, 3]) {
      prefs.placeWidget(
        DesktopWidgetKind.media,
        column: 1,
        row: 1,
        columns: columns,
        rows: 1,
      );
      await t.pumpAndSettle();
      expect(t.takeException(), isNull, reason: '$columns cells fit');
    }
    expect(find.byKey(const ValueKey('media short')), findsOne);
    prefs.placeWidget(
      DesktopWidgetKind.media,
      column: 1,
      row: 1,
      columns: 1,
      rows: 1,
    );
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('media tiny')), findsOne);
    expect(
      inside(DesktopWidgetKind.media, find.bySemanticsLabel('Pause')),
      findsOne,
    );
  });

  testWidgets('every widget lays itself out in every size, from one cell '
      'to many, with nothing cut off', (t) async {
    for (final kind in DesktopWidgetKind.values) {
      prefs.addWidget(kind);
    }
    media.nowPlaying = song(artwork: onePixelPng);
    await start(t);
    const spans = [
      (1, 1),
      (2, 1),
      (1, 2),
      (2, 2),
      (3, 1),
      (3, 2),
      (4, 1),
      (4, 2),
      (2, 4),
      (3, 5),
      (4, 4),
      (6, 3),
    ];
    for (final kind in DesktopWidgetKind.values) {
      for (final other in DesktopWidgetKind.values) {
        if (other != kind) prefs.removeWidget(other);
      }
      prefs.addWidget(kind);
      for (final (columns, rows) in spans) {
        prefs.placeWidget(
          kind,
          column: 0,
          row: 0,
          columns: columns,
          rows: rows,
        );
        await t.pumpAndSettle();
        expect(
          t.takeException(),
          isNull,
          reason: '${kind.name} at $columns×$rows',
        );
      }
    }
  });

  testWidgets('a tall media widget shows its cover large', (t) async {
    prefs
      ..addWidget(DesktopWidgetKind.media)
      ..placeWidget(
        DesktopWidgetKind.media,
        column: 0,
        row: 0,
        columns: 3,
        rows: 5,
      );
    media.nowPlaying = song(artwork: onePixelPng);
    await start(t);
    await t.pumpAndSettle();
    final widget = t.getRect(card(DesktopWidgetKind.media));
    final cover = t.getRect(
      inside(DesktopWidgetKind.media, find.byType(ClipRSuperellipse)).last,
    );
    expect(cover.width, greaterThan(widget.width * .7));
  });

  testWidgets('pulled by its left or top edge, a widget grows that way, '
      'its other edges staying', (t) async {
    prefs
      ..addWidget(DesktopWidgetKind.clock)
      ..placeWidget(
        DesktopWidgetKind.clock,
        column: 4,
        row: 3,
        columns: 2,
        rows: 1,
      );
    await start(t);
    final from = t.getRect(card(DesktopWidgetKind.clock));

    await t.drag(
      find.byKey(const ValueKey('resize clock left')),
      Offset(-cell.width * 2, 0),
    );
    await t.pumpAndSettle();
    await t.drag(
      find.byKey(const ValueKey('resize clock top')),
      Offset(0, -cell.height),
    );
    await t.pumpAndSettle();

    final to = t.getRect(card(DesktopWidgetKind.clock));
    expect(to.right, from.right);
    expect(to.bottom, from.bottom);
    expect(to.left, from.left - cell.width * 2);
    expect(to.top, from.top - cell.height);
    expect(prefs.desktopWidgets.single.columns, 4);
    expect(prefs.desktopWidgets.single.rows, 2);
  });

  testWidgets('resized over another widget, it pushes that one aside, live, '
      'and the icons too; where they went is kept', (t) async {
    prefs
      ..addDesktopIcon(const AppId('notes'))
      ..addWidget(DesktopWidgetKind.clock)
      ..addWidget(DesktopWidgetKind.battery)
      ..placeWidget(
        DesktopWidgetKind.clock,
        column: 0,
        row: 1,
        columns: 2,
        rows: 1,
      )
      ..placeWidget(
        DesktopWidgetKind.battery,
        column: 2,
        row: 1,
        columns: 1,
        rows: 1,
      );
    await start(t);
    final icon = find.bySemanticsLabel('Notes');
    final battery = t.getRect(card(DesktopWidgetKind.battery));

    final gesture = await t.startGesture(
      t.getRect(card(DesktopWidgetKind.clock)).bottomRight - const Offset(4, 4),
    );
    await gesture.moveBy(Offset(cell.width * 1.2, -cell.height * 1.1));
    await t.pumpAndSettle();
    final clock = t.getRect(card(DesktopWidgetKind.clock));
    expect(clock.width, greaterThan(cell.width * 2.5), reason: 'it grew');
    expect(
      t.getRect(card(DesktopWidgetKind.battery)),
      isNot(battery),
      reason: 'the battery made room',
    );
    expect(t.getRect(card(DesktopWidgetKind.battery)).overlaps(clock), isFalse);
    expect(t.getRect(icon).overlaps(clock), isFalse, reason: 'so did Notes');
    await gesture.up();
    await t.pumpAndSettle();

    final kept = {
      for (final widget in prefs.desktopWidgets) widget.kind: widget,
    };
    expect(kept[DesktopWidgetKind.clock]?.columns, 3);
    expect(kept[DesktopWidgetKind.battery]?.cell, isNot((column: 2, row: 1)));
  });

  testWidgets('moved onto another widget, it pushes that one aside', (t) async {
    prefs
      ..addWidget(DesktopWidgetKind.clock)
      ..addWidget(DesktopWidgetKind.battery)
      ..placeWidget(
        DesktopWidgetKind.clock,
        column: 0,
        row: 3,
        columns: 2,
        rows: 1,
      )
      ..placeWidget(
        DesktopWidgetKind.battery,
        column: 3,
        row: 3,
        columns: 1,
        rows: 1,
      );
    await start(t);
    await t.drag(card(DesktopWidgetKind.clock), Offset(cell.width * 2, 0));
    await t.pumpAndSettle();

    final clock = t.getRect(card(DesktopWidgetKind.clock));
    final battery = t.getRect(card(DesktopWidgetKind.battery));
    expect(clock.left, greaterThan(cell.width * 2));
    expect(clock.overlaps(battery), isFalse);
  });

  testWidgets('right-click removes a widget', (t) async {
    prefs.addWidget(DesktopWidgetKind.clock);
    await start(t);
    await t.tapAt(
      t.getRect(card(DesktopWidgetKind.clock)).center,
      buttons: kSecondaryButton,
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Remove widget'));
    await t.pumpAndSettle();
    expect(prefs.desktopWidgets, isEmpty);
    expect(card(DesktopWidgetKind.clock), findsNothing);
  });
}
