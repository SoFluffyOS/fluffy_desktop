import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Local Ctrl+F routing for a window. The idle node is skipped by Tab and
/// only takes focus when its enclosing scope would otherwise handle the keys.
class FindScope extends StatefulWidget {
  const FindScope({
    super.key,
    required this.controller,
    required this.search,
    required this.onFind,
    required this.child,
    this.onDismiss,
  });

  final TextEditingController controller;
  final FocusNode search;
  final VoidCallback? onFind;
  final VoidCallback? onDismiss;
  final Widget child;

  @override
  State<FindScope> createState() => _FindScopeState();
}

class _FindScopeState extends State<FindScope> {
  final _idle = FocusNode(debugLabel: 'Window search shortcuts');

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Right-click can raise a window and push its menu within one frame.
    // The newer route must keep keyboard focus until it is dismissed.
    if (FocusScope.of(context).hasPrimaryFocus &&
        ModalRoute.isCurrentOf(context) != false) {
      _idle.requestFocus();
    }
  }

  @override
  void dispose() {
    _idle.dispose();
    super.dispose();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final keyboard = HardwareKeyboard.instance;
    if (event.logicalKey == LogicalKeyboardKey.keyF &&
        keyboard.isControlPressed &&
        !keyboard.isAltPressed &&
        !keyboard.isShiftPressed &&
        !keyboard.isMetaPressed &&
        widget.onFind != null) {
      widget.onFind!();
      widget.search.requestFocus();
      widget.controller.selection = TextSelection(
        baseOffset: 0,
        extentOffset: widget.controller.text.length,
      );
      return KeyEventResult.handled;
    }

    if (event.logicalKey == LogicalKeyboardKey.escape &&
        (widget.onDismiss != null || widget.search.hasFocus) &&
        widget.controller.value.composing.isCollapsed) {
      widget.onDismiss?.call();
      _idle.requestFocus();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) => Focus(
    focusNode: _idle,
    skipTraversal: true,
    onKeyEvent: _handleKey,
    child: widget.child,
  );
}
