import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';

import '../browser/file_browser.dart';
import '../common/file_drag.dart';
import '../workspace/file_ref.dart';
import '../browser/file_commands.dart';

/// A folder that accepts dropped items, highlighted while they hover.
class FolderDrop extends StatefulWidget {
  const FolderDrop({
    super.key,
    required this.target,
    required this.browser,
    required this.child,
  });

  final FileRef target;
  final FileBrowserState browser;
  final Widget child;

  @override
  State<FolderDrop> createState() => _FolderDropState();
}

class _FolderDropState extends State<FolderDrop> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) => DragTarget<DraggedFiles>(
    onWillAcceptWithDetails: (details) {
      final ok = !details.data.items.contains(widget.target);
      if (ok) setState(() => _hover = true);
      return ok;
    },
    onLeave: (_) => setState(() => _hover = false),
    onAcceptWithDetails: (details) {
      setState(() => _hover = false);
      widget.browser.dropFiles(
        details.data.items,
        widget.target.source,
        widget.target.id,
        widget.target.entry.name,
        copy: details.data.copy,
      );
    },
    builder: (context, _, _) => DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: roundedDecoration(
        BorderRadius.circular(8),
        side: _hover
            ? BorderSide(color: context.palette.primary, width: 2)
            : BorderSide.none,
      ),
      child: widget.child,
    ),
  );
}
