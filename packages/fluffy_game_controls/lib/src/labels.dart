import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'game_controls.dart';
import 'key.dart';
import 'layout.dart';

/// The keys' names over the game while playing. They take no input.
class GameLabels extends StatelessWidget {
  const GameLabels({super.key, required this.controls, required this.size});

  final GameControls controls;
  final Size size;

  @override
  Widget build(BuildContext context) {
    final layout = controls.layout;
    if (layout.labels == LabelStrength.hidden) return const SizedBox.expand();
    return Opacity(
      opacity: layout.labels == LabelStrength.faint ? .4 : .85,
      child: Stack(
        children: [
          for (final control in layout.controls)
            for (final (slot, at) in capsOf(control, size))
              if (control.keys[slot] case final key?)
                CenteredAt(
                  at,
                  child: GameKeyCap(
                    label: key.label,
                    pressed: controls.isDown(key.usage),
                  ),
                ),
        ],
      ),
    );
  }
}

/// Where the caps of [control] go in a picture of [size].
List<(KeySlot, Offset)> capsOf(GameControl control, Size size) {
  final at = control.at.within(size);
  return switch (control) {
    TapControl() => [(KeySlot.press, at)],
    MoveControl(:final radius) => [
      for (final (slot, way) in const [
        (KeySlot.up, Offset(0, -1)),
        (KeySlot.left, Offset(-1, 0)),
        (KeySlot.down, Offset(0, 1)),
        (KeySlot.right, Offset(1, 0)),
      ])
        (slot, at + way * radius * size.shortestSide),
    ],
  };
}

/// Puts the middle of [child] at [at], in a [Stack].
class CenteredAt extends StatelessWidget {
  const CenteredAt(this.at, {super.key, required this.child});

  final Offset at;
  final Widget child;

  @override
  Widget build(BuildContext context) => Positioned(
    left: at.dx,
    top: at.dy,
    child: FractionalTranslation(
      translation: const Offset(-.5, -.5),
      child: child,
    ),
  );
}

/// A key's name, readable over any picture.
class GameKeyCap extends StatelessWidget {
  const GameKeyCap({
    super.key,
    required this.label,
    this.pressed = false,
    this.outlined = false,
  });

  /// The name of [gameKey], or a question mark without one.
  GameKeyCap.of(GameKey? gameKey, {super.key, this.outlined = false})
    : label = gameKey?.label ?? '?',
      pressed = false;

  final String label;
  final bool pressed, outlined;

  static const height = 26.0;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final corners = BorderRadius.circular(8);
    return Container(
      height: height,
      constraints: const BoxConstraints(minWidth: height),
      padding: const EdgeInsets.symmetric(horizontal: 7),
      decoration: roundedDecoration(
        corners,
        color: pressed
            ? palette.primary
            : FluffyColors.black.withValues(alpha: .62),
      ),
      // Over the face, so it never changes the size.
      foregroundDecoration: roundedDecoration(
        corners,
        side: outlined
            ? BorderSide(color: palette.primary, width: 2)
            : BorderSide(color: FluffyColors.white.withValues(alpha: .35)),
      ),
      child: Center(
        widthFactor: 1,
        child: Text(
          label,
          maxLines: 1,
          style: const TextStyle(
            fontSize: 12,
            height: 1,
            fontWeight: FontWeight.w700,
            color: FluffyColors.white,
          ),
        ),
      ),
    );
  }
}
