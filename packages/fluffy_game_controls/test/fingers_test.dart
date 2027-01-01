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

  group('the mouse turns the view', () {
    /// In the middle of 1000 by 500, where a point is a point, reaching 100.
    void look({double speed = 1, Size size = const Size(1000, 500)}) => fingers
      ..size = size
      ..layout = GameLayout(
        controls: [
          LookControl(
            const Spot(SpotSide.middle, SpotSide.middle, 0, 0),
            const {KeySlot.look: GameKey(0x70035, '~')},
            radius: .2,
            speed: speed,
          ),
        ],
      );
    const middle = Offset(500, 250);

    testWidgets(
      'a finger follows it from the middle, and lifts when it rests',
      (t) async {
        look();
        fingers
          ..turn(0, const Offset(30, -10))
          ..turn(0, const Offset(30, 0));
        expect(take(), [
          (0, FingerPhase.down, middle),
          (0, FingerPhase.move, const Offset(530, 240)),
          (0, FingerPhase.move, const Offset(560, 240)),
        ]);
        await t.pump(const Duration(seconds: 1));
        expect(take(), [(0, FingerPhase.up, const Offset(560, 240))]);
      },
    );

    testWidgets('no movement is lost or added at the edge', (t) async {
      look();
      var gone = Offset.zero;
      for (final by in [
        for (var i = 0; i < 40; i++) const Offset(23, 7),
        // Thrown across the desk, in one go.
        const Offset(-450, 30),
      ]) {
        gone += by;
        fingers.turn(0, by);
      }
      var turned = Offset.zero;
      Offset? at;
      for (final (_, phase, to) in take()) {
        expect((to - middle).distance, lessThanOrEqualTo(100.01));
        switch (phase) {
          case FingerPhase.down:
            expect(at, isNull);
            expect(to, middle);
          case FingerPhase.move:
            turned += to - at!;
          case FingerPhase.up:
            expect(to, at);
        }
        at = phase == FingerPhase.up ? null : to;
      }
      expect(turned, offsetMoreOrLessEquals(gone, epsilon: .01));
      fingers.liftAll();
    });

    testWidgets('it turns as much in any window, and as fast as chosen', (
      t,
    ) async {
      look(size: const Size(500, 250));
      fingers.turn(0, const Offset(40, 40));
      expect(take().last.$3, const Offset(270, 145), reason: 'half as big');
      look(speed: 2);
      fingers.turn(0, const Offset(20, 20));
      expect(take().last.$3, middle + const Offset(40, 40));
      fingers.liftAll();
      expect(take().single.$2, FingerPhase.up);
      await t.pump(const Duration(seconds: 1));
      expect(take(), isEmpty);
    });
  });
}
