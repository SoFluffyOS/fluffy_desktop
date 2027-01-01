import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../l10n/generated/game_controls_localizations.dart';
import 'game_controls.dart';
import 'key.dart';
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

  void _start([VoidCallback? add]) {
    setState(() => _started = true);
    add?.call();
  }

  @override
  Widget build(BuildContext context) {
    // A file may have brought them.
    if (!_started && _controls.layout.isEmpty) {
      return _Shade(
        child: _Start(
          onMove: () => _start(_controls.addMove),
          onShooter: () => _start(_controls.addShooter),
          onEmpty: () => _start(),
          onFile: _controls.files == null
              ? null
              : () => unawaited(_controls.openFile()),
          notice: _controls.notice,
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
    required this.onShooter,
    required this.onEmpty,
    required this.onFile,
    required this.notice,
    required this.onClose,
  });

  final VoidCallback onMove, onShooter, onEmpty, onClose;

  /// Null where there are no files.
  final VoidCallback? onFile;
  final GameNotice? notice;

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
                        label: l10n.gameStartShooter,
                        onPressed: onShooter,
                      ),
                      Button(
                        variant: ButtonVariant.ghost,
                        label: l10n.gameStartEmpty,
                        onPressed: onEmpty,
                      ),
                      if (onFile case final onFile?)
                        Button(
                          variant: ButtonVariant.ghost,
                          label: l10n.gameOpenFile,
                          onPressed: onFile,
                        ),
                    ],
                  ),
                  if (notice case final notice?)
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        _noticeOf(l10n, notice),
                        style: TextStyle(fontSize: 13, color: palette.error),
                      ),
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
        TapControl(:final key?) => l10n.gameTapControl(_nameOf(l10n, key)),
        TapControl() => l10n.gameTapNoKey,
        MoveControl(:final keys) => l10n.gameMoveControl(
          [for (final slot in MoveControl.directions) ?keys[slot]?.label]
              .join(' '),
        ),
        LookControl(:final keys) => l10n.gameLookControl(
          keys[KeySlot.look]?.label ?? '?',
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
                child: GameKeyCap(key, outlined: _selected),
              ),
            ),
          ),
          final RoundControl round => _Round(
            controls: controls,
            index: index,
            round: round,
            size: size,
          ),
        },
      ),
    );
  }
}

String _noticeOf(GameControlsLocalizations l10n, GameNotice notice) =>
    switch (notice) {
      GameNotice.saved => l10n.gameSaved,
      GameNotice.notSaved => l10n.gameNotSaved,
      GameNotice.notRead => l10n.gameNotRead,
      GameNotice.notLayout => l10n.gameNotLayout,
    };

String _nameOf(GameControlsLocalizations l10n, GameKey key) => switch (key) {
  GameKey.mouseLeft => l10n.gameMouseLeft,
  GameKey.mouseRight => l10n.gameMouseRight,
  GameKey.mouseMiddle => l10n.gameMouseMiddle,
  _ => key.label,
};

/// A stick or the circle that turns the view, in the editor: as far as the
/// finger goes, its keys, and a corner that makes it bigger or smaller.
class _Round extends StatelessWidget {
  const _Round({
    required this.controls,
    required this.index,
    required this.round,
    required this.size,
  });

  final GameControls controls;
  final int index;
  final RoundControl round;
  final Size size;

  @override
  Widget build(BuildContext context) {
    final l10n = context.gameControlsL10n;
    final palette = context.palette;
    final selected = controls.selected == index;
    final reach = round.radius * size.shortestSide;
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
          for (final (slot, way, name) in switch (round) {
            MoveControl() => [
              (KeySlot.up, const Offset(0, -1), l10n.gameSetUp),
              (KeySlot.left, const Offset(-1, 0), l10n.gameSetLeft),
              (KeySlot.down, const Offset(0, 1), l10n.gameSetDown),
              (KeySlot.right, const Offset(1, 0), l10n.gameSetRight),
            ],
            LookControl() => [(KeySlot.look, Offset.zero, l10n.gameSetLook)],
          })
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
                  child: GameKeyCap(
                    round.keys[slot],
                    forMouse: slot == KeySlot.look,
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
    if (controls.layout.controls[selected] case RoundControl(:final radius)) {
      final further = (details.delta.dx + details.delta.dy) * math.sqrt1_2;
      controls.resizeControl(selected, radius + further / size.shortestSide);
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
        null when _forMouse(control) => l10n.gamePressKeyOrMouse,
        null when controls.waiting != null => l10n.gamePressKey,
        null => switch (control) {
          TapControl(opensChat: true, :final key?) => l10n.gameChatHint(
            _nameOf(l10n, key),
          ),
          TapControl() => l10n.gameTapHint,
          MoveControl() => l10n.gameMoveHint,
          LookControl(:final keys, :final speed) => l10n.gameLookHint(
            keys[KeySlot.look]?.label ?? '?',
            speed,
          ),
          null => switch (controls.notice) {
            final notice? => _noticeOf(l10n, notice),
            null => l10n.gameHint,
          },
        },
      };

  /// Whether a button of the mouse can press [control], whose key is
  /// awaited. They only do while the mouse turns the view.
  bool _forMouse(GameControl? control) =>
      control is TapControl &&
      controls.waiting != null &&
      controls.layout.controls.any((c) => c is LookControl);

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

    final text = Semantics(
      liveRegion: true,
      child: Text(
        _say(l10n, control),
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 13,
          color:
              controls.problem == null &&
                  (controls.notice ?? GameNotice.saved) == GameNotice.saved
              ? palette.onSurface
              : palette.error,
        ),
      ),
    );
    final actions = [
      if (control case TapControl(:final key?)
          when controls.waiting == null && key.label.isNotEmpty)
        action(
          LucideIcons.keyboard,
          l10n.gameChangeKey,
          () => controls.awaitKey(KeySlot.press),
        ),
      if (control case TapControl(:final key?, :final opensChat)
          when controls.waiting == null && !key.isMouse)
        action(
          opensChat ? LucideIcons.messageSquareOff : LucideIcons.messageSquare,
          opensChat ? l10n.gameChatOff : l10n.gameChatOn,
          () => controls.setChat(opens: !opensChat),
        ),
      if (_forMouse(control))
        for (final (icon, key) in const [
          (LucideIcons.mouseLeft, GameKey.mouseLeft),
          (LucideIcons.mouseRight, GameKey.mouseRight),
        ])
          action(icon, _nameOf(l10n, key), () => controls.take(key)),
      if (control is LookControl) ...[
        action(
          LucideIcons.minus,
          l10n.gameSlower,
          () => controls.pace(faster: false),
        ),
        action(
          LucideIcons.plus,
          l10n.gameFaster,
          () => controls.pace(faster: true),
        ),
      ],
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
        action(LucideIcons.trash2, l10n.gameRemove, controls.removeSelected)
      else ...[
        if (!layout.controls.any((c) => c is MoveControl))
          action(LucideIcons.move, l10n.gameAddMove, controls.addMove),
        if (!layout.controls.any((c) => c is LookControl))
          action(LucideIcons.mouse, l10n.gameAddLook, controls.addLook),
        if (controls.canUndo)
          action(LucideIcons.undo2, l10n.gameUndo, controls.undo),
        DesktopMenuButton(
          label: l10n.gameMore,
          icon: LucideIcons.ellipsis,
          size: _sizeOf(context),
          iconSize: 17,
          radius: 8,
          entries: () => [
            MenuEntry(
              label: l10n.gameLabels,
              icon: LucideIcons.eye,
              children: [
                for (final (strength, name) in [
                  (LabelStrength.clear, l10n.gameLabelsClear),
                  (LabelStrength.faint, l10n.gameLabelsFaint),
                  (LabelStrength.hidden, l10n.gameLabelsHidden),
                ])
                  MenuEntry(
                    label: name,
                    checked: layout.labels == strength,
                    onSelected: () => controls.showLabels(strength),
                  ),
              ],
            ),
            MenuEntry(
              label: below ? l10n.gameBarUp : l10n.gameBarDown,
              icon: below ? LucideIcons.panelTop : LucideIcons.panelBottom,
              onSelected: onMoveBar,
            ),
            if (controls.files != null) ...[
              MenuEntry(
                label: l10n.gameOpenFile,
                icon: LucideIcons.folderOpen,
                startsGroup: true,
                onSelected: () => unawaited(controls.openFile()),
              ),
              if (!layout.isEmpty)
                MenuEntry(
                  label: l10n.gameSaveFile,
                  icon: LucideIcons.download,
                  onSelected: () => unawaited(controls.saveFile()),
                ),
            ],
          ],
        ),
      ],
    ];
    final done = Button(
      variant: ButtonVariant.primary,
      label: l10n.gameDone,
      onPressed: controls.done,
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 560),
      child: GlassPanel(
        blur: false,
        radius: 14,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: LayoutBuilder(
            builder: (context, room) => room.maxWidth < 400
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 6,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(4, 2, 4, 0),
                        child: text,
                      ),
                      Wrap(
                        alignment: WrapAlignment.end,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 2,
                        runSpacing: 2,
                        children: [...actions, done],
                      ),
                    ],
                  )
                : Row(
                    spacing: 2,
                    children: [
                      const SizedBox(width: 4),
                      Expanded(child: text),
                      const SizedBox(width: 4),
                      ...actions,
                      const SizedBox(width: 4),
                      done,
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

double _sizeOf(BuildContext context) =>
    context.fluffyDensity == FluffyDensity.touch ? 40 : 32;

Widget _action(
  BuildContext context,
  IconData icon,
  String label,
  VoidCallback onPressed,
) => DesktopIconButton(
  label: label,
  icon: icon,
  onPressed: onPressed,
  size: _sizeOf(context),
  iconSize: 17,
  radius: 8,
);
