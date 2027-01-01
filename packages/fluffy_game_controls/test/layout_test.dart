import 'package:fluffy_game_controls/fluffy_game_controls.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'a place keeps its distance from its nearest sides in another window',
    () {
      const wide = Size(1600, 800);
      // 80 from the right and 160 from the bottom.
      final spot = Spot.at(const Offset(1520, 640), wide);
      expect(spot.within(wide), const Offset(1520, 640));
      // Half as high: half as far from the same sides, in any width.
      expect(spot.within(const Size(1000, 400)), const Offset(960, 320));
      final middle = Spot.at(const Offset(800, 40), wide);
      expect(middle.within(const Size(1000, 400)), const Offset(500, 20));
    },
  );

  test('a layout comes back from its file as it was', () {
    final layout = GameLayout(
      labels: LabelStrength.faint,
      controls: [
        MoveControl.usual()
            .sized(.2)
            .withKey(KeySlot.walk, const GameKey(0x700e1, 'Shift')),
        TapControl(
          const Spot(SpotSide.end, SpotSide.end, -.1, -.2),
          const GameKey(0x7002c, 'Space'),
        ),
      ],
    );
    final back = GameLayout.decode(layout.encode())!;
    expect(back.encode(), layout.encode());
    expect(back.labels, LabelStrength.faint);
    expect(back.controls, hasLength(2));
    expect((back.controls.first as MoveControl).radius, .2);
    expect(back.find(0x700e1), (0, KeySlot.walk));
    expect(back.find(0x7002c), (1, KeySlot.press));
  });

  test(
    'a file that is no layout gives none, and a newer one what is known',
    () {
      for (final text in ['', 'hello', '[]', '{}', '{"version": 1}']) {
        expect(GameLayout.decode(text), isNull, reason: text);
      }
      final tap = TapControl(
        const Spot(SpotSide.start, SpotSide.start, .1, .1),
        const GameKey(4, 'A'),
      );
      final text = GameLayout(controls: [tap])
          .encode()
          .replaceFirst('"controls": [', '"controls": [{"type": "dance"}, 7, ')
          .replaceFirst('"labels": "clear"', '"labels": "neon"');
      final layout = GameLayout.decode(text)!;
      expect(layout.controls.single, isA<TapControl>());
      expect(layout.labels, LabelStrength.clear);
    },
  );

  test('a stick from a file is never too big or too small', () {
    for (final (radius, kept) in [
      (9, RoundControl.mostRadius),
      (-1, RoundControl.leastRadius),
    ]) {
      final json = {...MoveControl.usual().toJson(), 'radius': radius};
      expect((GameControl.fromJson(json)! as MoveControl).radius, kept);
    }
  });

  test('a key is its place, and what was printed on it', () {
    GameKey? key(PhysicalKeyboardKey place, LogicalKeyboardKey name) =>
        GameKey.of(
          KeyDownEvent(
            physicalKey: place,
            logicalKey: name,
            timeStamp: Duration.zero,
          ),
        );
    final z = key(PhysicalKeyboardKey.keyW, LogicalKeyboardKey.keyZ)!;
    expect((z.usage, z.label), (0x7001a, 'Z'));
    expect(
      key(PhysicalKeyboardKey.numpad1, LogicalKeyboardKey.numpad1)!.label,
      'Num 1',
    );
    expect(
      key(PhysicalKeyboardKey.shiftLeft, LogicalKeyboardKey.shiftLeft)!.label,
      'Shift',
    );
    for (final (place, name) in [
      (PhysicalKeyboardKey.f12, LogicalKeyboardKey.f12),
      (PhysicalKeyboardKey.escape, LogicalKeyboardKey.escape),
      (PhysicalKeyboardKey.metaLeft, LogicalKeyboardKey.metaLeft),
      // Not a place on a keyboard.
      (PhysicalKeyboardKey.mediaPlayPause, LogicalKeyboardKey.keyA),
    ]) {
      expect(key(place, name), isNull);
    }
  });

  test('looking around comes back from its file, with mouse buttons', () {
    final layout = GameLayout(
      controls: [
        LookControl.usual().paced(faster: true).sized(.3),
        TapControl(
          const Spot(SpotSide.end, SpotSide.end, -.2, -.2),
          GameKey.mouseLeft,
        ),
      ],
    );
    final back = GameLayout.decode(layout.encode())!;
    expect(back.encode(), layout.encode());
    final look = back.controls.first as LookControl;
    expect((look.speed, look.radius), (1.25, .3));
    expect(back.find(GameKey.mouseLeft.usage), (1, KeySlot.press));
    var slow = look;
    for (var i = 0; i < 20; i++) {
      slow = slow.paced(faster: false);
    }
    expect(slow.speed, LookControl.speeds.first);
  });
}
