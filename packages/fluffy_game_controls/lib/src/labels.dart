import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'game_controls.dart';
import 'key.dart';
import 'l10n.dart';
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
                    key,
                    forMouse: slot == KeySlot.look,
                    pressed: controls.isActive(slot, key),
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
    LookControl() => [(KeySlot.look, at)],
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

/// The name of a key, or a picture of a mouse's button, readable over any
/// game.
class GameKeyCap extends StatelessWidget {
  const GameKeyCap(
    this.gameKey, {
    super.key,
    this.forMouse = false,
    this.pressed = false,
    this.outlined = false,
  });

  /// Null while nobody chose one, which shows a question mark.
  final GameKey? gameKey;

  /// Whether the key has the mouse turn the view.
  final bool forMouse;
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
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            if (forMouse) _icon(LucideIcons.mouse),
            switch (gameKey) {
              GameKey.mouseLeft => _icon(LucideIcons.mouseLeft),
              GameKey.mouseRight => _icon(LucideIcons.mouseRight),
              GameKey.mouseMiddle => _icon(LucideIcons.mouse),
              final key => Text(
                key?.label ?? '?',
                maxLines: 1,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1,
                  fontWeight: FontWeight.w700,
                  color: FluffyColors.white,
                ),
              ),
            },
          ],
        ),
      ),
    );
  }

  static Widget _icon(IconData icon) =>
      Icon(icon, size: 15, color: FluffyColors.white);
}

/// Says that keys write now, and how to play on.
class GameTyping extends StatelessWidget {
  const GameTyping({super.key});

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: roundedDecoration(
          BorderRadius.circular(10),
          color: FluffyColors.black.withValues(alpha: .7),
        ),
        child: Semantics(
          liveRegion: true,
          child: Text(
            context.gameControlsL10n.gameTyping,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: FluffyColors.white,
            ),
          ),
        ),
      ),
    ),
  );
}
