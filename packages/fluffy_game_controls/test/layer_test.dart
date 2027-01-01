import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_game_controls/fluffy_game_controls.dart';
import 'package:fluffy_game_controls/src/labels.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late GameControls controls;
  late List<(int, FingerPhase, Offset)> sent;
  late List<GameLayout> saved;
  late List<LogicalKeyboardKey> toGame;
  late int touched;

  /// The controls over a game of 600 by 300, with the host's part as small
  /// as it can be.
  Future<void> show(
    WidgetTester t, {
    GameLayout? layout,
    GameLayoutFiles? files,
  }) async {
    sent = [];
    saved = [];
    toGame = [];
    touched = 0;
    controls = GameControls(
      onFinger: (finger, phase, at) => sent.add((finger, phase, at)),
      onSaved: saved.add,
      files: files,
    );
    if (layout != null) controls.load(layout);
    final focus = FocusNode();
    addTearDown(focus.dispose);
    addTearDown(controls.dispose);
    await t.pumpWidget(
      DesktopApp(
        localizationsDelegates: gameControlsLocalizationsDelegates,
        home: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 600,
            height: 300,
            child: Focus(
              focusNode: focus,
              autofocus: true,
              onKeyEvent: (_, event) {
                final done = controls.keyEvent(event);
                if (done != null) return done;
                if (event is KeyDownEvent) toGame.add(event.logicalKey);
                return KeyEventResult.handled;
              },
              child: Stack(
                children: [
                  Listener(
                    behavior: HitTestBehavior.opaque,
                    onPointerDown: (_) => touched++,
                    child: const SizedBox.expand(),
                  ),
                  GameControlsLayer(controls: controls, focusNode: focus),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await t.pump();
  }

  final jump = TapControl(
    const Spot(SpotSide.end, SpotSide.end, -.2, -.2),
    const GameKey(0x7002c, 'Space'),
  );
  const at = Offset(540, 240);

  testWidgets('keys play, and others and touches reach the game', (t) async {
    await show(t, layout: GameLayout(controls: [jump]));
    expect(find.text('Space'), findsOneWidget);
    await t.sendKeyDownEvent(LogicalKeyboardKey.space);
    await t.pump();
    expect(t.widget<GameKeyCap>(find.byType(GameKeyCap)).pressed, isTrue);
    await t.sendKeyUpEvent(LogicalKeyboardKey.space);
    await t.sendKeyEvent(LogicalKeyboardKey.keyT);
    expect(sent, [(0, FingerPhase.down, at), (0, FingerPhase.up, at)]);
    expect(toGame, [LogicalKeyboardKey.keyT]);
    // The name over the button is not in the way.
    await t.tapAt(at);
    expect(touched, 1);
  });

  testWidgets('F12 turns the controls off for typing, and on', (t) async {
    await show(t, layout: GameLayout(controls: [jump]));
    await t.sendKeyDownEvent(LogicalKeyboardKey.space);
    await t.sendKeyEvent(LogicalKeyboardKey.f12);
    expect(sent.last.$2, FingerPhase.up, reason: 'nothing stays down');
    await t.sendKeyUpEvent(LogicalKeyboardKey.space);
    await t.pump();
    expect(find.text('Space'), findsNothing);
    await t.sendKeyEvent(LogicalKeyboardKey.space);
    expect(toGame, [LogicalKeyboardKey.space]);
    await t.sendKeyEvent(LogicalKeyboardKey.f12);
    await t.pump();
    expect(find.text('Space'), findsOneWidget);
  });

  testWidgets('a game without controls keeps F12', (t) async {
    await show(t);
    await t.sendKeyEvent(LogicalKeyboardKey.f12);
    expect(toGame, [LogicalKeyboardKey.f12]);
  });

  testWidgets('fingers lift when another app comes to the front', (t) async {
    await show(t, layout: GameLayout(controls: [jump]));
    await t.sendKeyDownEvent(LogicalKeyboardKey.space);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    expect(sent.last, (0, FingerPhase.up, at));
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await t.sendKeyUpEvent(LogicalKeyboardKey.space);
  });

  testWidgets('controls claim their keys before the desktop\'s shortcuts', (
    t,
  ) async {
    await show(t, layout: GameLayout(controls: [MoveControl.usual()]));
    KeyEvent down(PhysicalKeyboardKey place) => KeyDownEvent(
      physicalKey: place,
      logicalKey: LogicalKeyboardKey.keyW,
      timeStamp: Duration.zero,
    );
    expect(controls.claims(down(PhysicalKeyboardKey.keyW)), isTrue);
    expect(controls.claims(down(PhysicalKeyboardKey.tab)), isFalse);
    controls.toggle();
    expect(controls.claims(down(PhysicalKeyboardKey.keyW)), isFalse);
  });

  testWidgets('a click on a button and a key make a control', (t) async {
    await show(t);
    controls.edit();
    await t.pump();
    // The first time says that some games don't allow it.
    expect(find.textContaining('ban'), findsOneWidget);
    await t.tap(find.text('Start empty'));
    await t.pump();
    await t.tapAt(at);
    await t.pump();
    expect(find.text('Press a key on the keyboard.'), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.space);
    await t.pump();
    expect(find.text('Space'), findsOneWidget);
    await t.tap(find.text('Done'));
    await t.pump();
    expect(saved.single.encode(), GameLayout(controls: [jump]).encode());
    expect(toGame, isEmpty);
    expect(touched, 0);
    await t.sendKeyEvent(LogicalKeyboardKey.space);
    expect(sent.first, (0, FingerPhase.down, at));
  });

  testWidgets('a control without a key is not kept', (t) async {
    await show(t, layout: GameLayout(controls: [jump]));
    controls.edit();
    await t.pump();
    await t.tapAt(const Offset(300, 200));
    await t.pump();
    await t.tapAt(const Offset(200, 200));
    await t.pump();
    expect(find.text('?'), findsOneWidget, reason: 'the last one only');
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pump();
    expect(find.text('?'), findsNothing);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pump();
    expect(controls.editing, isFalse);
    expect(saved.single.controls, hasLength(1));
  });

  testWidgets('one key has one control, and the editor says so', (t) async {
    await show(t, layout: GameLayout(controls: [jump]));
    controls.edit();
    await t.pump();
    await t.tapAt(const Offset(300, 200));
    await t.sendKeyEvent(LogicalKeyboardKey.space);
    await t.pump();
    expect(
      find.text('Space is already on another control. Press another key.'),
      findsOneWidget,
    );
    await t.sendKeyEvent(LogicalKeyboardKey.f12);
    await t.pump();
    expect(find.textContaining("F12 can't be used"), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.keyR);
    await t.pump();
    expect(find.text('R'), findsOneWidget);
    expect(controls.waiting, isNull);
  });

  testWidgets('a control follows the pointer that drags it', (t) async {
    await show(t, layout: GameLayout(controls: [jump]));
    controls.edit();
    await t.pump();
    await t.dragFrom(at, const Offset(-100, 20));
    await t.pump();
    expect(
      controls.layout.controls.single.at.within(const Size(600, 300)),
      offsetMoreOrLessEquals(at + const Offset(-100, 20), epsilon: .1),
    );
  });

  testWidgets('the stick is added, sized by its corner, and given other keys', (
    t,
  ) async {
    await show(t);
    controls.edit();
    await t.pump();
    await t.tap(find.text('Start with W A S D'));
    await t.pump();
    MoveControl stick() => controls.layout.controls.single as MoveControl;
    final middle = stick().at.within(const Size(600, 300));
    final reach = stick().radius * 300;
    await t.dragFrom(
      middle + Offset(reach, reach) * .7071,
      const Offset(30, 30),
    );
    await t.pump();
    expect(stick().radius * 300, closeTo(reach + 30 * 1.4142, .5));
    await t.tap(find.text('W'));
    await t.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await t.pump();
    expect(stick().keys[KeySlot.up]!.label, '↑');
    await t.tap(find.byTooltipText('Set a walking key'));
    await t.sendKeyEvent(LogicalKeyboardKey.shiftLeft);
    await t.pump();
    expect(stick().keys[KeySlot.walk]!.label, 'Shift');
    await t.tap(find.byTooltipText('Remove this control'));
    await t.pump();
    expect(controls.layout.isEmpty, isTrue);
  });

  testWidgets('the names can be faint or hidden while playing', (t) async {
    await show(t, layout: GameLayout(controls: [jump]));
    controls
      ..edit()
      ..showLabels(LabelStrength.hidden)
      ..done();
    await t.pump();
    expect(saved.single.labels, LabelStrength.hidden);
    expect(find.text('Space'), findsNothing);
    await t.sendKeyEvent(LogicalKeyboardKey.space);
    expect(sent, hasLength(2), reason: 'they still play');
  });

  testWidgets('each change can be taken back, and a drag is one', (t) async {
    await show(t, layout: GameLayout(controls: [jump]));
    controls.edit();
    await t.pump();
    final before = controls.layout.encode();
    expect(find.byTooltipText('Undo'), findsNothing);
    await t.timedDragFrom(
      at,
      const Offset(-100, 20),
      const Duration(milliseconds: 300),
    );
    await t.tapAt(const Offset(300, 200));
    await t.sendKeyEvent(LogicalKeyboardKey.keyR);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pump();
    expect(controls.layout.controls, hasLength(2));
    await t.tap(find.byTooltipText('Undo'));
    await t.pump();
    expect(controls.layout.controls, hasLength(1));
    expect(controls.layout.encode(), isNot(before));
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.keyZ);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pump();
    expect(controls.layout.encode(), before);
    expect(controls.canUndo, isFalse);
    controls.addShooter();
    expect(controls.layout.controls.length, greaterThan(2));
    controls.undo();
    expect(controls.layout.encode(), before);
  });

  group('a key that opens the chat', () {
    final chat = TapControl(
      const Spot(SpotSide.middle, SpotSide.start, 0, .2),
      const GameKey(0x70017, 'T'),
    ).withChat(opens: true);
    final layout = GameLayout(
      controls: [MoveControl.usual(), LookControl.usual(), chat],
    );

    testWidgets('has the keys write until Enter, and the mouse back after', (
      t,
    ) async {
      await show(t, layout: GameLayout.decode(layout.encode()));
      await t.sendKeyEvent(LogicalKeyboardKey.backquote);
      await t.sendKeyEvent(LogicalKeyboardKey.keyT);
      await t.pump();
      expect(sent.map((s) => (s.$1, s.$2)), [
        (2, FingerPhase.down),
        (2, FingerPhase.up),
      ]);
      sent.clear();
      expect(controls.looking, isFalse);
      expect(find.textContaining('Typing.'), findsOneWidget);
      await t.sendKeyEvent(LogicalKeyboardKey.keyW);
      await t.sendKeyEvent(LogicalKeyboardKey.keyT);
      await t.sendKeyEvent(LogicalKeyboardKey.enter);
      await t.pump();
      expect(toGame, [
        LogicalKeyboardKey.keyW,
        LogicalKeyboardKey.keyT,
        LogicalKeyboardKey.enter,
      ]);
      expect(sent, isEmpty);
      expect((controls.playing, controls.looking), (true, true));
      expect(find.textContaining('Typing.'), findsNothing);
      await t.sendKeyEvent(LogicalKeyboardKey.keyW);
      expect(sent.first.$1, 0);
    });

    testWidgets('ends with F12 or Escape too, and the mouse stays with '
        'another window', (t) async {
      await show(t, layout: layout);
      for (final key in [LogicalKeyboardKey.f12, LogicalKeyboardKey.escape]) {
        await t.sendKeyEvent(LogicalKeyboardKey.backquote);
        await t.sendKeyEvent(LogicalKeyboardKey.keyT);
        expect(controls.typing, isTrue);
        controls.liftAll();
        await t.sendKeyEvent(key);
        await t.pump();
        expect((controls.playing, controls.looking), (true, false));
      }
      expect(toGame, [LogicalKeyboardKey.escape]);
    });

    testWidgets('can be Enter itself', (t) async {
      await show(
        t,
        layout: GameLayout(
          controls: [
            chat.withKey(KeySlot.press, const GameKey(0x70028, 'Enter')),
          ],
        ),
      );
      for (var i = 0; i < 2; i++) {
        await t.sendKeyEvent(LogicalKeyboardKey.enter);
        expect(controls.typing, isTrue);
        await t.sendKeyEvent(LogicalKeyboardKey.enter);
        expect(controls.playing, isTrue);
      }
      expect(sent, hasLength(4));
      expect(toGame, hasLength(2));
    });

    testWidgets('is chosen in the editor', (t) async {
      await show(t, layout: GameLayout(controls: [jump]));
      controls.edit();
      await t.pump();
      await t.tap(find.text('Space'));
      await t.pump();
      await t.tap(
        find.byTooltipText('This opens the chat: keys write until Enter'),
      );
      await t.pump();
      expect(
        find.textContaining("Space opens the game's chat"),
        findsOneWidget,
      );
      controls.done();
      expect((saved.single.controls.single as TapControl).opensChat, isTrue);
    });
  });

  group('files', () {
    Future<void> openFile(WidgetTester t) async {
      await t.ensureVisible(find.text('Open a controls file'));
      await t.pump();
      await t.tap(find.text('Open a controls file'));
    }

    testWidgets('a layout goes out and comes in', (t) async {
      final files = _Files();
      await show(
        t,
        layout: GameLayout(controls: [jump]),
        files: files,
      );
      controls.edit();
      await t.pump();
      await t.tap(find.byTooltipText('More'));
      await t.pumpAndSettle();
      await t.tap(find.text('Save as a file'));
      await t.pumpAndSettle();
      expect(files.text, controls.layout.encode());
      expect(find.textContaining('Saved.'), findsOneWidget);

      files.text = GameLayout(controls: [MoveControl.usual()]).encode();
      await t.tap(find.byTooltipText('More'));
      await t.pumpAndSettle();
      await t.tap(find.text('Open a controls file'));
      await t.pumpAndSettle();
      expect(find.text('W'), findsOneWidget);
      expect(find.text('Space'), findsNothing);
      controls.undo();
      await t.pump();
      expect(find.text('Space'), findsOneWidget);
    });

    testWidgets('a game without controls starts with one, and hears why a '
        'file is no good', (t) async {
      final files = _Files();
      await show(t, files: files);
      controls.edit();
      await t.pump();
      for (final (text, says) in [
        (null, null),
        ('a letter', 'There are no game controls in that file.'),
        (const GameLayout().encode(), 'There are no game controls'),
        (_Files.broken, "Couldn't read that file."),
      ]) {
        files.text = text;
        await openFile(t);
        await t.pump();
        if (says != null) expect(find.textContaining(says), findsOneWidget);
        expect(find.text('Start empty'), findsOneWidget);
      }
      files.text = GameLayout(controls: [jump]).encode();
      await openFile(t);
      await t.pump();
      expect(find.text('Space'), findsOneWidget);
      controls.done();
      expect(saved.single.encode(), files.text);
    });
  });

  for (final size in const [Size(220, 180), Size(300, 560)]) {
    testWidgets('the editor fits a window of $size', (t) async {
      await show(t);
      controls.edit();
      await t.pumpWidget(
        DesktopApp(
          localizationsDelegates: gameControlsLocalizationsDelegates,
          language: 'vi',
          home: Center(
            child: SizedBox.fromSize(
              size: size,
              child: GameControlsLayer(
                controls: controls,
                focusNode: FocusNode(),
              ),
            ),
          ),
        ),
      );
      await t.pump();
      expect(t.takeException(), isNull);
      await t.ensureVisible(find.text('Bắt đầu với W A S D'));
      await t.tap(find.text('Bắt đầu với W A S D'));
      await t.pump();
      expect(t.takeException(), isNull);
      controls.select(null);
      await t.pump();
      expect(t.takeException(), isNull);
      controls.addShooter();
      for (var i = 0; i < controls.layout.controls.length; i++) {
        controls.select(i);
        await t.pump();
        expect(t.takeException(), isNull);
      }
    });
  }

  group('with a shooter\'s controls', () {
    final shooter = GameLayout(
      controls: [
        MoveControl.usual(),
        LookControl.usual(),
        TapControl(
          const Spot(SpotSide.end, SpotSide.end, -.2, -.2),
          GameKey.mouseLeft,
        ),
      ],
    );

    testWidgets('a key takes the mouse, which turns and fires, and Escape '
        'gives it back', (t) async {
      await show(t, layout: shooter);
      final mouse = await t.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: const Offset(700, 500));
      await mouse.moveBy(const Offset(10, 0));
      expect(sent, isEmpty);

      await t.sendKeyEvent(LogicalKeyboardKey.backquote);
      await t.pump();
      expect(controls.looking, isTrue);
      // Outside the game, where the pointer happens to be.
      await mouse.moveBy(const Offset(10, 0));
      expect(sent.map((s) => (s.$1, s.$2)), [
        (1, FingerPhase.down),
        (1, FingerPhase.move),
      ]);
      sent.clear();
      await mouse.down(const Offset(710, 500));
      expect(sent, [(2, FingerPhase.down, at)]);
      await mouse.moveBy(const Offset(10, 0));
      expect(sent.last.$1, 1, reason: 'firing stops no turn');
      await mouse.up();
      expect(sent.last, (2, FingerPhase.up, at));
      expect(touched, 0);

      await mouse.down(const Offset(710, 500));
      await t.sendKeyDownEvent(LogicalKeyboardKey.keyW);
      sent.clear();
      await t.sendKeyEvent(LogicalKeyboardKey.escape);
      await t.pump();
      expect(controls.looking, isFalse);
      expect(sent.where((s) => s.$2 == FingerPhase.up).map((s) => s.$1), [
        1,
        2,
      ], reason: 'the stick goes on');
      expect(toGame, isEmpty);
      await mouse.up();
      await mouse.moveTo(const Offset(300, 100));
      await mouse.down(const Offset(300, 100));
      expect(touched, 1);
      await t.sendKeyUpEvent(LogicalKeyboardKey.keyW);
    });

    testWidgets('the pointer comes back when the controls stop', (t) async {
      await show(t, layout: shooter);
      for (final stop in [
        () => t.sendKeyEvent(LogicalKeyboardKey.backquote),
        () async => controls.liftAll(),
        () => t.tapAt(const Offset(700, 500)),
        () async => controls.edit(),
      ]) {
        await t.sendKeyEvent(LogicalKeyboardKey.backquote);
        await t.pump();
        expect(controls.looking, isTrue);
        controls.turn(const Offset(5, 5));
        await stop();
        await t.pump();
        expect(controls.looking, isFalse);
        expect(sent.last.$2, FingerPhase.up);
      }
      expect(touched, 0);
    });

    testWidgets('they are made with one button', (t) async {
      await show(t);
      controls.edit();
      await t.pump();
      await t.tap(find.text('Start for a shooter'));
      await t.pump();
      expect(controls.layout.controls.map((c) => c.runtimeType), [
        MoveControl,
        LookControl,
        TapControl,
      ]);
      controls.select(1);
      await t.pump();
      expect(find.textContaining('Speed: 100%'), findsOneWidget);
      await t.tap(find.byTooltipText('Turn faster'));
      await t.pump();
      expect(find.textContaining('Speed: 125%'), findsOneWidget);
    });

    testWidgets('a mouse button is chosen in the bar', (t) async {
      await show(t, layout: GameLayout(controls: [jump]));
      controls.edit();
      await t.pump();
      await t.tapAt(const Offset(300, 200));
      await t.pump();
      expect(find.byTooltipText('Right mouse button'), findsNothing);
      controls.addLook();
      await t.pump();
      await t.tapAt(const Offset(200, 260));
      await t.pump();
      await t.tap(find.byTooltipText('Right mouse button'));
      await t.pump();
      expect(controls.waiting, isNull);
      expect(
        (controls.layout.controls.last as TapControl).key,
        GameKey.mouseRight,
      );
    });
  });
}

class _Files implements GameLayoutFiles {
  static const broken = 'broken';

  String? text;

  @override
  Future<String?> open() async => text == broken ? throw Exception('no') : text;

  @override
  Future<bool> save(String layout) async {
    text = layout;
    return true;
  }
}

extension on CommonFinders {
  Finder byTooltipText(String text) => byWidgetPredicate(
    (widget) => widget is DesktopIconButton && widget.label == text,
  );
}
