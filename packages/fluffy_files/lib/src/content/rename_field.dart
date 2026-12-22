import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../l10n.dart';

/// Inline name editing. The name without its extension starts selected.
class RenameField extends StatefulWidget {
  const RenameField({
    super.key,
    required this.name,
    required this.folder,
    required this.centered,
    required this.onDone,
    required this.onCancel,
  });

  final String name;
  final bool folder;
  final bool centered;
  final ValueChanged<String> onDone;
  final VoidCallback onCancel;

  @override
  State<RenameField> createState() => _RenameFieldState();
}

class _RenameFieldState extends State<RenameField> {
  late final _controller = TextEditingController(text: widget.name);
  final _node = FocusNode(debugLabel: 'Rename');
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    final dot = widget.name.lastIndexOf('.');
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: widget.folder || dot <= 0 ? widget.name.length : dot,
    );
    _node.addListener(() {
      if (!_node.hasFocus) _finish(true);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _node.requestFocus();
    });
  }

  void _finish(bool commit) {
    if (_finished) return;
    _finished = true;
    commit ? widget.onDone(_controller.text) : widget.onCancel();
  }

  @override
  void dispose() {
    _controller.dispose();
    _node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Focus(
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.escape) {
          _finish(false);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: roundedDecoration(
          BorderRadius.circular(4),
          color: palette.surface,
          side: BorderSide(color: palette.primary),
        ),
        child: Semantics(
          label: context.filesL10n.filesName,
          textField: true,
          child: EditableText(
            controller: _controller,
            focusNode: _node,
            style: TextStyle(fontSize: 13, color: palette.onSurface),
            cursorColor: palette.primary,
            backgroundCursorColor: palette.secondaryText,
            selectionColor: palette.primary.withValues(alpha: .3),
            textAlign: widget.centered ? TextAlign.center : TextAlign.start,
            maxLines: 1,
            onSubmitted: (_) => _finish(true),
          ),
        ),
      ),
    );
  }
}
