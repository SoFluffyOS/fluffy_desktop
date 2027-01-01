import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_game_controls/fluffy_game_controls.dart';
import 'package:fluffy_game_controls/src/labels.dart';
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
  Future<void> show(WidgetTester t, {GameLayout? layout}) async {
    sent = [];
    saved = [];
    toGame = [];
    touched = 0;
    controls = GameControls(
      onFinger: (finger, phase, at) => sent.add((finger, phase, at)),
      onSaved: saved.add,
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
      ..nextLabels()
      ..nextLabels()
      ..done();
    await t.pump();
    expect(saved.single.labels, LabelStrength.hidden);
    expect(find.text('Space'), findsNothing);
    await t.sendKeyEvent(LogicalKeyboardKey.space);
    expect(sent, hasLength(2), reason: 'they still play');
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
    });
  }
}

extension on CommonFinders {
  Finder byTooltipText(String text) => byWidgetPredicate(
    (widget) => widget is DesktopIconButton && widget.label == text,
  );
}
