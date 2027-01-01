import 'package:fluffy_game_controls/fluffy_game_controls.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const w = 0x7001a, a = 0x70004, s = 0x70016, d = 0x70007;
const shift = 0x700e1, space = 0x7002c;

void main() {
  late List<(int, FingerPhase, Offset)> sent;
  late GameFingers fingers;

  /// A stick in the middle that reaches 100, and a tap 50 from the corner.
  GameLayout layout() => GameLayout(
    controls: [
      MoveControl(const Spot(SpotSide.middle, SpotSide.middle, 0, 0), const {
        KeySlot.up: GameKey(w, 'W'),
        KeySlot.left: GameKey(a, 'A'),
        KeySlot.down: GameKey(s, 'S'),
        KeySlot.right: GameKey(d, 'D'),
        KeySlot.walk: GameKey(shift, 'Shift'),
      }, radius: .25),
      TapControl(
        const Spot(SpotSide.end, SpotSide.end, -.125, -.125),
        const GameKey(space, 'Space'),
      ),
    ],
  );

  setUp(() {
    sent = [];
    fingers = GameFingers((finger, phase, at) => sent.add((finger, phase, at)))
      ..size = const Size(800, 400)
      ..layout = layout();
  });

  /// What was sent since the last look.
  List<(int, FingerPhase, Offset)> take() {
    final seen = sent;
    sent = [];
    return seen;
  }

  const middle = Offset(400, 200), jump = Offset(750, 350);

  test('a finger is down on the button while its key is', () {
    expect(fingers.press(space), isTrue);
    expect(fingers.press(space), isTrue, reason: 'held');
    expect(fingers.release(space), isTrue);
    expect(take(), [(1, FingerPhase.down, jump), (1, FingerPhase.up, jump)]);
  });

  test('a key no control has is the game\'s', () {
    expect(fingers.press(0x70009), isFalse);
    expect(fingers.release(0x70009), isFalse);
    expect(take(), isEmpty);
  });

  testWidgets('the stick slides from its middle to the edge, and lifts when '
      'the keys come up', (t) async {
    fingers.press(w);
    expect(take(), [(0, FingerPhase.down, middle)]);
    await t.pump(const Duration(milliseconds: 100));
    final way = take();
    expect(way, hasLength(greaterThan(3)));
    expect(way.every((m) => m.$2 == FingerPhase.move), isTrue);
    expect(way.last.$3, const Offset(400, 100));
    fingers.release(w);
    expect(take(), [(0, FingerPhase.up, const Offset(400, 100))]);
  });

  testWidgets('two keys go between, at the same reach, and turn without '
      'lifting', (t) async {
    fingers.press(w);
    await t.pump(const Duration(milliseconds: 100));
    fingers.press(d);
    await t.pump(const Duration(milliseconds: 100));
    expect(sent.where((m) => m.$2 != FingerPhase.move), hasLength(1));
    expect((take().last.$3 - middle).distance, closeTo(100, .01));
    fingers.release(w);
    await t.pump(const Duration(milliseconds: 100));
    expect(take().last, (0, FingerPhase.move, const Offset(500, 200)));
    // Both ways at once is standing still.
    fingers.press(a);
    expect(take().single.$2, FingerPhase.up);
    fingers.release(a);
    expect(take().single.$2, FingerPhase.down);
    fingers.liftAll();
  });

  testWidgets('the walking key goes half as far', (t) async {
    fingers
      ..press(shift)
      ..press(d);
    await t.pump(const Duration(milliseconds: 100));
    expect(take().last.$3, const Offset(450, 200));
    fingers.release(shift);
    await t.pump(const Duration(milliseconds: 100));
    expect(take().last.$3, const Offset(500, 200));
    fingers.liftAll();
  });

  testWidgets('moving and tapping are two fingers', (t) async {
    fingers
      ..press(w)
      ..press(space)
      ..release(space);
    expect(
      [for (final (finger, phase, _) in take()) (finger, phase)],
      [(0, FingerPhase.down), (1, FingerPhase.down), (1, FingerPhase.up)],
    );
    fingers.liftAll();
  });

  for (final (name, how) in <(String, void Function())>[
    ('the game loses the keyboard', () => fingers.liftAll()),
    ('the layout changes', () => fingers.layout = const GameLayout()),
    ('the picture changes size', () => fingers.size = const Size(400, 400)),
  ]) {
    testWidgets('every finger lifts when $name', (t) async {
      fingers
        ..press(w)
        ..press(space);
      await t.pump(const Duration(milliseconds: 20));
      take();
      how();
      expect(
        {for (final (finger, phase, _) in take()) (finger, phase)},
        {(0, FingerPhase.up), (1, FingerPhase.up)},
      );
      await t.pump(const Duration(milliseconds: 100));
      expect(take(), isEmpty, reason: 'nothing slides on');
      // The keys come up later, and that's no news.
      expect(fingers.release(w), isFalse);
      expect(take(), isEmpty);
    });
  }

  testWidgets('a stick at the edge keeps its finger on the picture', (t) async {
    fingers.layout = GameLayout(
      controls: [
        MoveControl(const Spot(SpotSide.start, SpotSide.middle, .05, 0), const {
          KeySlot.left: GameKey(a, 'A'),
        }),
      ],
    );
    fingers.press(a);
    await t.pump(const Duration(milliseconds: 100));
    expect(take().last.$3, const Offset(0, 200));
    fingers.liftAll();
  });
}
