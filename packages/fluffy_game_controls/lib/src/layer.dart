import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

import 'editor.dart';
import 'game_controls.dart';
import 'labels.dart';

/// The controls over a game's picture, which is exactly as big: the keys'
/// names while playing, and the editor while the person changes them.
///
/// [focusNode] is the host's, whose key events go to
/// [GameControls.keyEvent]. It gets the focus when the editor needs a key.
class GameControlsLayer extends StatefulWidget {
  const GameControlsLayer({
    super.key,
    required this.controls,
    required this.focusNode,
  });

  final GameControls controls;
  final FocusNode focusNode;

  @override
  State<GameControlsLayer> createState() => _GameControlsLayerState();
}

class _GameControlsLayerState extends State<GameControlsLayer> {
  late final AppLifecycleListener _lifecycle;
  final _mouse = OverlayPortalController();
  bool _keysNeeded = false;

  @override
  void initState() {
    super.initState();
    widget.controls.addListener(_changed);
    // Another app comes to the front, and the keys come up there.
    _lifecycle = AppLifecycleListener(onInactive: widget.controls.liftAll);
  }

  @override
  void didUpdateWidget(GameControlsLayer old) {
    super.didUpdateWidget(old);
    if (old.controls == widget.controls) return;
    old.controls.removeListener(_changed);
    widget.controls.addListener(_changed);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    widget.controls.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    final needed = widget.controls.waiting != null;
    if (needed && !_keysNeeded) widget.focusNode.requestFocus();
    _keysNeeded = needed;
    if (widget.controls.looking != _mouse.isShowing) {
      widget.controls.looking ? _mouse.show() : _mouse.hide();
    }
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final size = constraints.biggest;
      widget.controls.resize(size);
      return OverlayPortal(
        controller: _mouse,
        overlayLocation: OverlayChildLocation.rootOverlay,
        overlayChildBuilder: (_) => _MouseTurns(controls: widget.controls),
        child: _over(size),
      );
    },
  );

  Widget _over(Size size) => ListenableBuilder(
    listenable: widget.controls,
    builder: (context, _) => switch (widget.controls) {
      GameControls(editing: true) => GameControlsEditor(
        controls: widget.controls,
        size: size,
      ),
      GameControls(playing: true) => IgnorePointer(
        child: ExcludeSemantics(
          child: GameLabels(controls: widget.controls, size: size),
        ),
      ),
      GameControls(typing: true) => const IgnorePointer(child: GameTyping()),
      _ => const SizedBox.expand(),
    },
  );
}

/// Takes the mouse while it turns the view. It lies over everything, as the
/// pointer can be anywhere when that starts, and a click must not go to
/// another window.
class _MouseTurns extends StatelessWidget {
  const _MouseTurns({required this.controls});

  final GameControls controls;

  void _moved(PointerEvent event) {
    if (event.kind != PointerDeviceKind.mouse) {
      // A finger on the screen wants the pointer back.
      if (event is PointerDownEvent) controls.stopLooking();
      return;
    }
    controls
      ..mouseButtons(event.down ? event.buttons : 0)
      ..turn(event.delta);
  }

  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.none,
    child: Listener(
      behavior: HitTestBehavior.opaque,
      onPointerDown: _moved,
      onPointerHover: _moved,
      onPointerMove: _moved,
      onPointerUp: _moved,
      onPointerCancel: _moved,
      child: const SizedBox.expand(),
    ),
  );
}
