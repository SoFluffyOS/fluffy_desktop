import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../l10n/generated/game_controls_localizations.dart';
import 'game_controls.dart';
import 'l10n.dart';
import 'labels.dart';
import 'layout.dart';
import 'spot.dart';

/// Changes a game's controls over its picture, which goes on showing but
/// gets no input.
class GameControlsEditor extends StatefulWidget {
  const GameControlsEditor({
    super.key,
    required this.controls,
    required this.size,
  });

  final GameControls controls;
  final Size size;

  @override
  State<GameControlsEditor> createState() => _GameControlsEditorState();
}

class _GameControlsEditorState extends State<GameControlsEditor> {
  /// Whether the person chose what to start with.
  late bool _started = !widget.controls.layout.isEmpty;

  /// The bar can cover a button of the game, so it goes to the other edge.
  bool _barBelow = false;

  GameControls get _controls => widget.controls;

  @override
  Widget build(BuildContext context) {
    if (!_started) {
      return _Shade(
        child: _Start(
          onMove: () => setState(() {
            _started = true;
            _controls.addMove();
          }),
          onEmpty: () => setState(() => _started = true),
          onClose: _controls.done,
        ),
      );
    }
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            excludeFromSemantics: true,
            onTapUp: (details) =>
                _controls.addTap(Spot.at(details.localPosition, widget.size)),
            child: const _Shade(),
          ),
        ),
        for (final (index, control) in _controls.layout.controls.indexed)
          CenteredAt(
            key: ValueKey(index),
            control.at.within(widget.size),
            child: _Handle(
              controls: _controls,
              index: index,
              size: widget.size,
            ),
          ),
        Align(
          alignment: _barBelow ? Alignment.bottomCenter : Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: _Bar(
              controls: _controls,
              below: _barBelow,
              onMoveBar: () => setState(() => _barBelow = !_barBelow),
            ),
          ),
        ),
      ],
    );
  }
}

/// Dims the game, and keeps every touch from it.
class _Shade extends StatelessWidget {
  const _Shade({this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: FluffyColors.black.withValues(alpha: .3),
    child: SizedBox.expand(child: child),
  );
}

/// What to start with, when the game has no controls.
class _Start extends StatelessWidget {
  const _Start({
    required this.onMove,
    required this.onEmpty,
    required this.onClose,
  });

  final VoidCallback onMove, onEmpty, onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = context.gameControlsL10n;
    final palette = context.palette;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: GlassPanel(
            blur: false,
            radius: 16,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.gameStart,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: palette.onSurface,
                          ),
                        ),
                      ),
                      _action(context, LucideIcons.x, l10n.gameClose, onClose),
                    ],
                  ),
                  Text(
                    l10n.gameStartAbout,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: palette.secondaryText,
                    ),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Button(
                        variant: ButtonVariant.primary,
                        label: l10n.gameStartMove,
                        onPressed: onMove,
                      ),
                      Button(
                        variant: ButtonVariant.ghost,
                        label: l10n.gameStartEmpty,
                        onPressed: onEmpty,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A control that can be dragged, and chosen to change it.
class _Handle extends StatelessWidget {
  const _Handle({
    required this.controls,
    required this.index,
    required this.size,
  });

  final GameControls controls;
  final int index;
  final Size size;

  /// Fingers get room.
  static const _room = 40.0;

  GameControl get _control => controls.layout.controls[index];
  bool get _selected => controls.selected == index;

  void _drag(DragUpdateDetails details) {
    final selected = controls.selected;
    if (selected == null) return;
    final at = controls.layout.controls[selected].at.within(size);
    controls.move(
      selected,
      Spot.at(Spot.keepInside(at + details.delta, size), size),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.gameControlsL10n;
    final control = _control;
    return Semantics(
      container: true,
      button: true,
      selected: _selected,
      label: switch (control) {
        TapControl(:final key?) => l10n.gameTapControl(key.label),
        TapControl() => l10n.gameTapNoKey,
        MoveControl(:final keys) => l10n.gameMoveControl(
          [for (final slot in MoveControl.directions) ?keys[slot]?.label]
              .join(' '),
        ),
      },
      onTap: () => controls.select(index),
      child: GestureDetector(
        excludeFromSemantics: true,
        behavior: HitTestBehavior.opaque,
        // A drag moves the control by all the way the pointer went.
        dragStartBehavior: DragStartBehavior.down,
        onTap: () => controls.select(index),
        onPanStart: (_) => controls.select(index),
        onPanUpdate: _drag,
        child: switch (control) {
          TapControl(:final key) => ExcludeSemantics(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minWidth: _room,
                minHeight: _room,
              ),
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: GameKeyCap.of(key, outlined: _selected),
              ),
            ),
          ),
          final MoveControl stick => _Stick(
            controls: controls,
            index: index,
            stick: stick,
            size: size,
          ),
        },
      ),
    );
  }
}

/// The movement stick in the editor: as far as the finger goes, its keys,
/// and a corner that makes it bigger or smaller.
class _Stick extends StatelessWidget {
  const _Stick({
    required this.controls,
    required this.index,
    required this.stick,
    required this.size,
  });

  final GameControls controls;
  final int index;
  final MoveControl stick;
  final Size size;

  @override
  Widget build(BuildContext context) {
    final l10n = context.gameControlsL10n;
    final palette = context.palette;
    final selected = controls.selected == index;
    final reach = stick.radius * size.shortestSide;
    // Room for the caps and the corner around the circle.
    final half = reach + _Handle._room / 2;
    final middle = Offset(half, half);
    return SizedBox.square(
      dimension: half * 2,
      child: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(_Handle._room / 2),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: FluffyColors.black.withValues(alpha: .25),
                  border: Border.all(
                    color: selected
                        ? palette.primary
                        : FluffyColors.white.withValues(alpha: .5),
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
          for (final (slot, way, name) in [
            (KeySlot.up, const Offset(0, -1), l10n.gameSetUp),
            (KeySlot.left, const Offset(-1, 0), l10n.gameSetLeft),
            (KeySlot.down, const Offset(0, 1), l10n.gameSetDown),
            (KeySlot.right, const Offset(1, 0), l10n.gameSetRight),
          ])
            CenteredAt(
              middle + way * reach,
              child: Semantics(
                container: true,
                button: true,
                label: name,
                onTap: () => _ask(slot),
                excludeSemantics: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _ask(slot),
                  child: GameKeyCap.of(
                    stick.keys[slot],
                    outlined: selected && controls.waiting == slot,
                  ),
                ),
              ),
            ),
          CenteredAt(
            middle + Offset(reach, reach) * math.sqrt1_2,
            child: GestureDetector(
              excludeFromSemantics: true,
              behavior: HitTestBehavior.opaque,
              dragStartBehavior: DragStartBehavior.down,
              onPanStart: (_) => controls.select(index),
              onPanUpdate: _size,
              child: SizedBox.square(
                dimension: 28,
                child: Center(
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: palette.primary,
                      border: Border.all(color: FluffyColors.white, width: 2),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _size(DragUpdateDetails details) {
    final selected = controls.selected;
    if (selected == null) return;
    // As it is now: it may have moved twice since this was built.
    if (controls.layout.controls[selected] case MoveControl(:final radius)) {
      final further = (details.delta.dx + details.delta.dy) * math.sqrt1_2;
      controls.resizeMove(selected, radius + further / size.shortestSide);
    }
  }

  void _ask(KeySlot slot) => controls
    ..select(index)
    ..awaitKey(slot);
}

/// What to do next, and what can be done with the chosen control.
class _Bar extends StatelessWidget {
  const _Bar({
    required this.controls,
    required this.below,
    required this.onMoveBar,
  });

  final GameControls controls;
  final bool below;
  final VoidCallback onMoveBar;

  String _say(GameControlsLocalizations l10n, GameControl? control) =>
      switch (controls.problem) {
        (KeyProblem.used, final key) => l10n.gameKeyUsed(key),
        (KeyProblem.reserved, '') => l10n.gameKeyUnknown,
        (KeyProblem.reserved, final key) => l10n.gameKeyReserved(key),
        null when controls.waiting != null => l10n.gamePressKey,
        null => switch (control) {
          TapControl() => l10n.gameTapHint,
          MoveControl() => l10n.gameMoveHint,
          null => l10n.gameHint,
        },
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.gameControlsL10n;
    final palette = context.palette;
    final controls = this.controls, layout = controls.layout;
    final control = switch (controls.selected) {
      final index? => layout.controls[index],
      null => null,
    };
    Widget action(IconData icon, String label, VoidCallback onPressed) =>
        _action(context, icon, label, onPressed);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 520),
      child: GlassPanel(
        blur: false,
        radius: 14,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Row(
            spacing: 2,
            children: [
              const SizedBox(width: 4),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    _say(l10n, control),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: controls.problem == null
                          ? palette.onSurface
                          : palette.error,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              if (control case TapControl(:final key?)
                  when controls.waiting == null && key.label.isNotEmpty)
                action(
                  LucideIcons.keyboard,
                  l10n.gameChangeKey,
                  () => controls.awaitKey(KeySlot.press),
                ),
              if (control is MoveControl)
                switch (control.keys[KeySlot.walk]) {
                  final key? => action(
                    LucideIcons.footprints,
                    l10n.gameClearWalk(key.label),
                    () => controls.clearKey(KeySlot.walk),
                  ),
                  null => action(
                    LucideIcons.footprints,
                    l10n.gameSetWalk,
                    () => controls.awaitKey(KeySlot.walk),
                  ),
                },
              if (control != null)
                action(
                  LucideIcons.trash2,
                  l10n.gameRemove,
                  controls.removeSelected,
                )
              else ...[
                if (!layout.controls.any((c) => c is MoveControl))
                  action(LucideIcons.move, l10n.gameAddMove, controls.addMove),
                action(
                  switch (layout.labels) {
                    LabelStrength.clear => LucideIcons.eye,
                    LabelStrength.faint => LucideIcons.eyeClosed,
                    LabelStrength.hidden => LucideIcons.eyeOff,
                  },
                  switch (layout.labels) {
                    LabelStrength.clear => l10n.gameLabelsClear,
                    LabelStrength.faint => l10n.gameLabelsFaint,
                    LabelStrength.hidden => l10n.gameLabelsHidden,
                  },
                  controls.nextLabels,
                ),
                action(
                  below ? LucideIcons.panelTop : LucideIcons.panelBottom,
                  below ? l10n.gameBarUp : l10n.gameBarDown,
                  onMoveBar,
                ),
              ],
              const SizedBox(width: 4),
              Button(
                variant: ButtonVariant.primary,
                label: l10n.gameDone,
                onPressed: controls.done,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _action(
  BuildContext context,
  IconData icon,
  String label,
  VoidCallback onPressed,
) => DesktopIconButton(
  label: label,
  icon: icon,
  onPressed: onPressed,
  size: context.fluffyDensity == FluffyDensity.touch ? 40 : 32,
  iconSize: 17,
  radius: 8,
);
