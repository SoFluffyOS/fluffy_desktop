import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../browser/browser_tab.dart';
import '../browser/file_browser.dart';
import '../common/formatting.dart';
import '../l10n.dart';

class PathField extends StatefulWidget {
  const PathField({super.key, required this.state, required this.tab});

  final FileBrowserState state;
  final BrowserTab tab;

  @override
  State<PathField> createState() => _PathFieldState();
}

class _PathFieldState extends State<PathField> {
  late final _controller = TextEditingController(
    text: widget.tab.current == null
        ? ''
        : widget.tab.source.pathOf(widget.tab.current!.id),
  );
  final _node = FocusNode(debugLabel: 'Path');

  @override
  void initState() {
    super.initState();
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _controller.text.length,
    );
    _node.addListener(() {
      if (!_node.hasFocus && mounted) _cancel();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _node.requestFocus());
  }

  @override
  void dispose() {
    _controller.dispose();
    _node.dispose();
    super.dispose();
  }

  void _cancel() {
    if (!widget.state.editingPath) return;
    widget.state.update(() => widget.state.editingPath = false);
    widget.state.focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) => Focus(
    onKeyEvent: (node, event) {
      if (event is KeyDownEvent &&
          event.logicalKey == LogicalKeyboardKey.escape) {
        _cancel();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child: SizedBox(
      height: grownForText(context, 34),
      child: InputText(
        controller: _controller,
        focusNode: _node,
        hintText: context.filesL10n.filesTypeLocation,
        textInputAction: TextInputAction.go,
        onSubmitted: (text) => unawaited(widget.state.submitPath(text)),
      ),
    ),
  );
}
