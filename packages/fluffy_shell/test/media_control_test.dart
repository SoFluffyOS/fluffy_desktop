import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late List<MediaCommand> commands;
  late MemoryMedia media;

  setUp(() {
    commands = [];
    media = MemoryMedia(onCommand: commands.add);
  });
  tearDown(() => media.dispose());

  DesktopMedia song({
    bool playing = true,
    Set<MediaCommand> can = const {
      MediaCommand.play,
      MediaCommand.pause,
      MediaCommand.next,
      MediaCommand.previous,
      MediaCommand.seek,
    },
    Duration? position = const Duration(minutes: 1),
  }) => DesktopMedia(
    app: const AppId('music'),
    appName: 'Music',
    title: 'Song',
    artist: 'Band',
    playing: playing,
    position: position,
    positionAt: DateTime.now(),
    duration: const Duration(minutes: 4),
    commands: can,
  );

  Future<void> show(WidgetTester t, {bool dark = false}) async {
    await t.pumpWidget(
      DesktopApp(
        style: DesktopStyle(dark: dark),
        localizationsDelegates: shellLocalizationsDelegates,
        home: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: 360,
            child: MediaControl(
              media: media,
              appIcon: (app, size) => SizedBox.square(
                key: ValueKey('icon ${app.value}'),
                dimension: size,
              ),
            ),
          ),
        ),
      ),
    );
    await t.pump();
  }

  DesktopIconButton button(WidgetTester t, String label) => t.widget(
    find.byWidgetPredicate((w) => w is DesktopIconButton && w.label == label),
  );

  testWidgets('shows nothing while nothing plays', (t) async {
    await show(t);
    expect(find.byKey(const ValueKey('media control')), findsNothing);
    media.nowPlaying = song();
    await t.pump();
    expect(find.text('Song'), findsOneWidget);
    expect(find.text('Band'), findsOneWidget);
    expect(find.text('Music'), findsOneWidget);
  });

  testWidgets('its buttons run the player\'s commands, and the ones it '
      'can\'t do are off', (t) async {
    media.nowPlaying = song();
    await show(t);
    await t.tap(find.bySemanticsLabel('Pause'));
    await t.tap(find.bySemanticsLabel('Next'));
    await t.tap(find.bySemanticsLabel('Previous'));
    expect(commands, [
      MediaCommand.pause,
      MediaCommand.next,
      MediaCommand.previous,
    ]);

    media.nowPlaying = song(playing: false, can: const {MediaCommand.play});
    await t.pump();
    expect(button(t, 'Play').onPressed, isNotNull);
    expect(button(t, 'Next').onPressed, isNull);
    expect(button(t, 'Previous').onPressed, isNull);
    expect(find.bySemanticsLabel('Pause'), findsNothing);
  });

  testWidgets('pins its geometry: even padding, the cover nested in the '
      'card\'s corner, one row of buttons at the end', (t) async {
    media.nowPlaying = song();
    await show(t);
    final card = find.byKey(const ValueKey('media control'));
    final cover = find.byKey(const ValueKey('media artwork'));
    expect(t.getSize(cover), const Size.square(MediaControl.artworkSize));
    expect(t.getTopLeft(cover) - t.getTopLeft(card), const Offset(8, 8));
    expect(MediaControl.artworkRadius, MediaControl.radius - 8);
    expect(
      t.widget<ClipRSuperellipse>(cover).borderRadius,
      BorderRadius.circular(MediaControl.artworkRadius),
    );
    final next = find.byWidgetPredicate(
      (w) => w is DesktopIconButton && w.label == 'Next',
    );
    expect(t.getSize(next), const Size.square(MediaControl.buttonSize));
    expect(t.getTopRight(card).dx - t.getTopRight(next).dx, 8);
    final line = find.byKey(const ValueKey('media position'));
    expect(t.getSize(line).height, MediaControl.lineHeight);
    expect(t.getBottomLeft(card).dy - t.getBottomLeft(line).dy, 8 + 6);
    expect(t.getTopLeft(line).dx - t.getTopLeft(card).dx, 8);
  });

  testWidgets('says where it is, and seeks by a press or the arrow keys', (
    t,
  ) async {
    media.nowPlaying = song(playing: false);
    await show(t);
    expect(find.bySemanticsLabel('Now playing'), findsOneWidget);
    final position = t.getSemantics(find.bySemanticsLabel('Position'));
    expect(position.value, '1:00 of 4:00');

    final line = find.byKey(const ValueKey('media position'));
    await t.tapAt(t.getCenter(line));
    expect(media.lastSeek, const Duration(minutes: 2));

    await t.tapAt(t.getCenter(line));
    await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    expect(media.lastSeek, const Duration(minutes: 1, seconds: 10));
  });

  testWidgets('a tap on the position leaves no outline, a key shows it', (
    t,
  ) async {
    final manager = FocusManager.instance
      ..highlightStrategy = FocusHighlightStrategy.automatic;
    media.nowPlaying = song(playing: false);
    await show(t);
    final line = find.byKey(const ValueKey('media position'));
    bool outlined() => t
        .widgetList<Container>(
          find.ancestor(of: line, matching: find.byType(Container)),
        )
        .any((box) => box.foregroundDecoration != null);
    await t.tapAt(t.getCenter(line));
    await t.pump();
    expect(manager.highlightMode, FocusHighlightMode.touch);
    expect(outlined(), isFalse);
    await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    media.nowPlaying = song(playing: false);
    await t.pump();
    expect(outlined(), isTrue);
  });

  testWidgets('the position moves on while it plays', (t) async {
    media.nowPlaying = DesktopMedia(
      app: const AppId('music'),
      title: 'Song',
      playing: true,
      position: const Duration(minutes: 1),
      positionAt: DateTime.now().subtract(const Duration(seconds: 2)),
      duration: const Duration(minutes: 4),
    );
    await show(t);
    await t.pump(const Duration(seconds: 1));
    final position = t.getSemantics(find.bySemanticsLabel('Position'));
    expect(position.value, '1:02 of 4:00');
    media.nowPlaying = null;
    await t.pump();
  });

  testWidgets('reads in light and dark', (t) async {
    media.nowPlaying = song(position: null);
    for (final dark in [false, true]) {
      await show(t, dark: dark);
      final card = t.widget<Container>(
        find.byKey(const ValueKey('media control')),
      );
      final decoration = card.decoration as ShapeDecoration;
      final context = t.element(find.byKey(const ValueKey('media control')));
      expect(decoration.color, context.palette.well);
      expect(decoration.shape, isA<RoundedSuperellipseBorder>());
      expect(find.byKey(const ValueKey('media position')), findsNothing);
    }
  });
}
