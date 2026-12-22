import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../browser/browser_tab.dart';
import '../l10n.dart';

/// The folders inside [folder], narrowed as you type. Up and Down move,
/// Enter goes, Escape closes.
class FolderPicker extends StatefulWidget {
  const FolderPicker({
    super.key,
    required this.tab,
    required this.folder,
    required this.current,
    required this.onGo,
    required this.onClose,
  });

  final BrowserTab tab;
  final FileEntry folder;
  final ResourceId current;
  final ValueChanged<ResourceId> onGo;
  final VoidCallback onClose;

  @override
  State<FolderPicker> createState() => _FolderPickerState();
}

class _FolderPickerState extends State<FolderPicker> {
  /// Rows, the filter and the gap around them, nested in the popup's
  /// corners: outer radius = inner radius + gap.
  static const _rowHeight = 30.0;
  static const _gap = 6.0;
  static const _innerRadius = 8.0;
  static const _outerRadius = _innerRadius + _gap;

  final _filter = TextEditingController();
  final _focus = FocusNode(debugLabel: 'Folder picker filter');
  final _scroll = ScrollController();
  List<FileEntry>? _folders;
  Object? _error;
  int _highlight = 0;

  @override
  void initState() {
    super.initState();
    // Focus and caret moves notify too: only a new query starts over.
    var query = '';
    _filter.addListener(() {
      if (_filter.text == query) {
        return;
      }
      query = _filter.text;
      setState(() => _highlight = 0);
    });
    unawaited(_load());
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  Future<void> _load() async {
    try {
      final entries = await widget.tab.source.list(widget.folder.id);
      if (!mounted) return;
      final folders = widget.tab.settings
          .arrange(entries)
          .where((e) => e.folder)
          .toList();
      setState(() {
        _folders = folders;
        _highlight = math.max(
          0,
          folders.indexWhere((e) => e.id == widget.current),
        );
      });
    } on Object catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  @override
  void dispose() {
    _filter.dispose();
    _focus.dispose();
    _scroll.dispose();
    super.dispose();
  }

  List<FileEntry> get _shown {
    final query = _filter.text.toLowerCase();
    final folders = _folders ?? const <FileEntry>[];
    if (query.isEmpty) return folders;
    return folders.where((e) => e.name.toLowerCase().contains(query)).toList();
  }

  void _move(int by, int count) {
    if (count == 0) return;
    final next = (_highlight + by).clamp(0, count - 1);
    setState(() => _highlight = next);
    if (!_scroll.hasClients) return;
    final top = next * _rowHeight;
    final position = _scroll.position;
    if (top < position.pixels) {
      _scroll.jumpTo(top);
    } else if (top + _rowHeight >
        position.pixels + position.viewportDimension) {
      _scroll.jumpTo(top + _rowHeight - position.viewportDimension);
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final shown = _shown;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.escape:
        widget.onClose();
      case LogicalKeyboardKey.arrowDown:
        _move(1, shown.length);
      case LogicalKeyboardKey.arrowUp:
        _move(-1, shown.length);
      case LogicalKeyboardKey.enter || LogicalKeyboardKey.numpadEnter:
        if (_highlight < shown.length) widget.onGo(shown[_highlight].id);
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final shown = _shown;
    final secondary = TextStyle(fontSize: 12, color: palette.secondaryText);
    final Widget body;
    if (_error != null) {
      body = Padding(
        padding: const EdgeInsets.all(12),
        child: Text(context.filesL10n.filesCantList, style: secondary),
      );
    } else if (_folders == null) {
      body = const Padding(
        padding: EdgeInsets.all(12),
        child: Center(child: FluffySpinner(size: 14)),
      );
    } else if (shown.isEmpty) {
      body = Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          _folders!.isEmpty
              ? context.filesL10n.filesNoFoldersInside
              : context.filesL10n.filesNoMatchingFolders,
          style: secondary,
        ),
      );
    } else {
      body = Flexible(
        child: ListView.builder(
          controller: _scroll,
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(_gap, 0, _gap, _gap),
          itemExtent: _rowHeight,
          itemCount: shown.length,
          itemBuilder: (context, index) {
            final entry = shown[index];
            final current = entry.id == widget.current;
            return Semantics(
              selected: current,
              child: DesktopButton(
                onPressed: () => widget.onGo(entry.id),
                semanticLabel: entry.name,
                background: index == _highlight ? palette.selected : null,
                radius: _innerRadius,
                height: _rowHeight,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  spacing: 8,
                  children: [
                    Icon(
                      LucideIcons.folder,
                      size: 14,
                      color: palette.secondaryText,
                    ),
                    Expanded(
                      child: Text(
                        entry.name,
                        semanticsLabel: '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: current
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: palette.onSurface,
                        ),
                      ),
                    ),
                    if (current)
                      Icon(LucideIcons.check, size: 14, color: palette.primary),
                  ],
                ),
              ),
            );
          },
        ),
      );
    }
    return Semantics(
      container: true,
      label: context.filesL10n.filesFoldersIn(widget.folder.name),
      child: Focus(
        onKeyEvent: _onKey,
        child: Container(
          width: 260,
          constraints: const BoxConstraints(maxHeight: 340),
          decoration: ShapeDecoration(
            color: palette.raised,
            shape: RoundedSuperellipseBorder(
              borderRadius: BorderRadius.circular(_outerRadius),
              side: BorderSide(color: palette.hairline),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 24,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(_gap),
                child: DesktopSearch(
                  controller: _filter,
                  focusNode: _focus,
                  hint: context.filesL10n.filesFilterFolders,
                  radius: _innerRadius,
                ),
              ),
              body,
            ],
          ),
        ),
      ),
    );
  }
}
