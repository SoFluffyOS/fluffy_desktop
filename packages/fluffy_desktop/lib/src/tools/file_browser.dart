import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../find_scope.dart';

part 'file_listing.dart';

/// Read-only navigation and text previews over an opaque [FileProvider].
/// The host supplies the identity of the source, including any simulation label.
class DesktopFileBrowser extends StatefulWidget {
  const DesktopFileBrowser({
    super.key,
    required this.provider,
    required this.rootLabel,
    required this.sourceLabel,
    this.sourceIcon = LucideIcons.hardDrive,
    this.onCopyToEditor,
  });

  final FileProvider provider;
  final String rootLabel;
  final String sourceLabel;
  final IconData sourceIcon;

  /// Optional local action. The callback receives only the preview text.
  final ValueChanged<String>? onCopyToEditor;

  @override
  State<DesktopFileBrowser> createState() => _DesktopFileBrowserState();
}

enum _Failure { denied, disconnected, load }

class _DesktopFileBrowserState extends State<DesktopFileBrowser> {
  final _history = <List<Entry>>[const []];
  int _index = 0;
  final _search = TextEditingController();
  final _searchFocus = FocusNode(debugLabel: 'Search folder');
  bool _searching = false;
  bool? _grid;
  late Future<Object> _request;
  late (bool, bool) _access;
  List<Entry> get _trail => _history[_index];
  Entry? get _current => _trail.lastOrNull;
  bool get _isFolder => _current?.folder ?? true;
  bool get _canBrowse =>
      widget.provider.capabilities.contains(Capability.browse);
  bool get _canPreview =>
      widget.provider.capabilities.contains(Capability.preview);

  @override
  void initState() {
    super.initState();
    _access = (_canBrowse, _canPreview);
    _request = _load();
  }

  @override
  void didUpdateWidget(DesktopFileBrowser oldWidget) {
    super.didUpdateWidget(oldWidget);
    final access = (_canBrowse, _canPreview);
    if (widget.provider != oldWidget.provider || _access != access) {
      _access = access;
      _history
        ..clear()
        ..add(const []);
      _index = 0;
      _resetLocation();
    }
  }

  @override
  void dispose() {
    _search.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  Future<Object> _load() async {
    // An adapter can fail before the next build attaches FutureBuilder.
    // Catch that error here, and expose only the public failure category.
    try {
      final item = _current;
      if (!_canBrowse) return const <Entry>[];
      if (item != null && !item.folder) {
        if (!_canPreview) return '';
        return await widget.provider.open(item.id);
      }
      return await widget.provider.list(item?.id);
    } on ResourceUnavailable catch (error) {
      return error.access == Access.denied
          ? _Failure.denied
          : _Failure.disconnected;
    } catch (_) {
      return _Failure.load;
    }
  }

  void _refresh() {
    final request = _load();
    setState(() {
      _request = request;
    });
  }

  void _resetLocation() {
    _searching = false;
    _search.clear();
    _request = _load();
  }

  void _jump(int index) {
    if (index < 0 || index >= _history.length) return;
    setState(() {
      _index = index;
      _resetLocation();
    });
  }

  void _visit(List<Entry> path) {
    setState(() {
      _history.removeRange(_index + 1, _history.length);
      _history.add(List.unmodifiable(path));
      if (_history.length > 64) _history.removeAt(0);
      _index = _history.length - 1;
      _resetLocation();
    });
  }

  void _toggleSearch() {
    setState(() => _searching = !_searching);
    if (_searching) {
      _searchFocus.requestFocus();
    } else {
      _search.clear();
      _searchFocus.unfocus();
    }
  }

  Widget _toolbar(double width, bool grid) {
    final colors = context.palette;
    final compact = width < 450;
    final title = _current?.name ?? widget.rootLabel;
    Widget button(String label, IconData icon, VoidCallback? action) =>
        DesktopIconButton(
          label: label,
          icon: icon,
          onPressed: action,
          color: colors.secondaryText,
          size: compact ? 36 : 38,
        );
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 12, vertical: 6),
      child: _searching && _isFolder
          ? Row(
              children: [
                Expanded(
                  child: DesktopSearch(
                    controller: _search,
                    focusNode: _searchFocus,
                    hint: 'Search this folder',
                  ),
                ),
                button('Close search', LucideIcons.x, _toggleSearch),
              ],
            )
          : Row(
              children: [
                button(
                  'Back',
                  LucideIcons.arrowLeft,
                  _index == 0 ? null : () => _jump(_index - 1),
                ),
                if (!compact || _index + 1 < _history.length)
                  button(
                    'Forward',
                    LucideIcons.arrowRight,
                    _index + 1 >= _history.length
                        ? null
                        : () => _jump(_index + 1),
                  ),
                if (!compact)
                  button(
                    'Up one level',
                    LucideIcons.arrowUp,
                    _trail.isEmpty
                        ? null
                        : () => _visit(_trail.sublist(0, _trail.length - 1)),
                  ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: DesktopButton(
                      onPressed: _trail.isEmpty ? null : () => _visit(const []),
                      tooltip: _trail.isEmpty ? title : 'Home',
                      semanticLabel: _trail.isEmpty ? title : '$title, go home',
                      scales: false,
                      radius: 9,
                      background: colors.well,
                      // Disabled at the root, where it is only a heading.
                      isButton: _trail.isNotEmpty,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          if (!compact) ...[
                            Icon(
                              _trail.isEmpty
                                  ? widget.sourceIcon
                                  : LucideIcons.house,
                              size: 16,
                              color: colors.secondaryText,
                            ),
                            const SizedBox(width: 8),
                          ],
                          if (_trail.isNotEmpty && width >= 615) ...[
                            Flexible(
                              child: Text(
                                widget.rootLabel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: colors.secondaryText,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Icon(
                              LucideIcons.chevronRight,
                              size: 17,
                              color: colors.secondaryText,
                            ),
                          ],
                          Flexible(
                            flex: 2,
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: colors.onSurface,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (_isFolder)
                  button('Search files', LucideIcons.search, _toggleSearch),
                if (_isFolder && width >= 280)
                  button(
                    grid ? 'List view' : 'Grid view',
                    grid ? LucideIcons.list : LucideIcons.grid2x2,
                    () => setState(() => _grid = !grid),
                  ),
                button('Refresh', LucideIcons.refreshCw, _refresh),
              ],
            ),
    );
  }

  Widget _footer(BuildContext context, double width, String? count) {
    final colors = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: DefaultTextStyle(
        style: TextStyle(
          color: colors.secondaryText,
          fontSize: 12,
          fontFamily: DesktopStyle.font,
        ),
        child: Row(
          children: [
            Icon(widget.sourceIcon, size: 15, color: colors.secondaryText),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                widget.sourceLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (count != null &&
                width >= 24 * MediaQuery.textScalerOf(context).scale(12))
              Text(count, maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  Widget _body(Object? data, bool grid, String query) {
    if (!_canPreview && !_isFolder) {
      return const _Notice(
        icon: LucideIcons.eyeOff,
        message: 'Preview unavailable',
      );
    }
    if (data == null) {
      return Center(
        child: Semantics(
          label: 'Loading files',
          child: const FluffySpinner(size: 24),
        ),
      );
    }
    if (data is _Failure) {
      final (label, glyph) = switch (data) {
        _Failure.denied => ('Access denied', LucideIcons.lock),
        _Failure.disconnected => ('Disconnected', LucideIcons.unlink),
        _Failure.load => (
          'Could not load ${_isFolder ? 'folder' : 'file'}',
          LucideIcons.circleAlert,
        ),
      };
      return _Notice(
        icon: glyph,
        message: label,
        action: _refresh,
        label: 'Retry',
      );
    }
    if (data is String) {
      return _Preview(text: data, onCopy: widget.onCopyToEditor);
    }
    final entries = data as List<Entry>;
    if (entries.isEmpty && query.isNotEmpty) {
      return _Notice(
        icon: LucideIcons.searchX,
        message: 'No matching files',
        action: _search.clear,
        label: 'Clear filter',
      );
    }
    if (entries.isEmpty) {
      return const _Notice(
        icon: LucideIcons.folderOpen,
        message: 'This folder is empty',
      );
    }
    return _FileListing(
      key: ValueKey(query),
      entries: entries,
      grid: grid,
      canPreview: _canPreview,
      onOpen: (entry) => _visit([..._trail, entry]),
    );
  }

  @override
  Widget build(BuildContext context) {
    // The folder or file on screen names the window in the switcher.
    final surface = WindowSurface.maybeOf(context);
    final title = _current?.name ?? widget.rootLabel;
    if (surface != null && surface.title.value != title) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) surface.title.value = _current?.name ?? widget.rootLabel;
      });
    }
    if (!_canBrowse) {
      return const _Notice(
        icon: LucideIcons.folderX,
        message: 'Browsing unavailable',
      );
    }
    // FutureBuilder detaches its previous callback on refresh or navigation.
    return FindScope(
      controller: _search,
      search: _searchFocus,
      onFind: !_isFolder
          ? null
          : () {
              if (!_searching) _toggleSearch();
            },
      onDismiss: _searching ? _toggleSearch : null,
      child: LayoutBuilder(
        builder: (context, box) {
          final grid = _grid ?? box.maxWidth >= 460;
          final colors = context.palette;
          final compact = box.maxHeight < 125 || box.maxWidth < 225;
          return FutureBuilder<Object>(
            future: _request,
            builder: (context, snapshot) {
              final data = snapshot.connectionState == ConnectionState.done
                  ? snapshot.data
                  : null;
              final toolbar = _toolbar(compact ? 275 : box.maxWidth, grid);
              final bar = DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.sidebar,
                  border: Border(bottom: BorderSide(color: colors.hairline)),
                ),
                child: compact
                    ? FittedBox(
                        fit: BoxFit.scaleDown,
                        child: SizedBox(width: 275, child: toolbar),
                      )
                    : toolbar,
              );
              return ValueListenableBuilder(
                valueListenable: _search,
                child: bar,
                builder: (context, value, toolbar) {
                  final query = value.text.trim().toLowerCase();
                  Object? visible = data;
                  String? count;
                  if (data is List<Entry>) {
                    final total = data.length;
                    count = '$total ${total == 1 ? 'item' : 'items'}';
                    if (query.isNotEmpty) {
                      final matches = data
                          .where(
                            (entry) => entry.name.toLowerCase().contains(query),
                          )
                          .toList();
                      visible = matches;
                      count = '${matches.length} of $count';
                    }
                  } else if (data is String) {
                    count = 'Read only';
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: box.maxHeight * .55,
                        ),
                        child: toolbar,
                      ),
                      Expanded(child: _body(visible, grid, query)),
                      if (!compact) ...[
                        FluffyDivider(extent: 1, color: colors.hairline),
                        _footer(context, box.maxWidth, count),
                      ],
                    ],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.text, required this.onCopy});
  final String text;
  final ValueChanged<String>? onCopy;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    primary: false,
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (onCopy != null) ...[
          Button(
            variant: ButtonVariant.ghost,
            onPressed: () => onCopy!(text),
            icon: const Icon(LucideIcons.notebookPen, size: 16),
            label: 'Edit a copy',
          ),
          const SizedBox(height: 16),
        ],
        if (text.isEmpty)
          const Text('This file is empty')
        else
          _PreviewText(text),
      ],
    ),
  );
}

/// Read-only text with selection and copy.
class _PreviewText extends StatefulWidget {
  const _PreviewText(this.text);
  final String text;
  @override
  State<_PreviewText> createState() => _PreviewTextState();
}

class _PreviewTextState extends State<_PreviewText> {
  late final _text = TextEditingController(text: widget.text);

  @override
  void didUpdateWidget(_PreviewText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.text != oldWidget.text) _text.text = widget.text;
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DesktopTextArea(
    controller: _text,
    readOnly: true,
    style: const TextStyle(fontSize: 15, height: 1.6),
  );
}

class _Notice extends StatelessWidget {
  const _Notice({
    required this.icon,
    required this.message,
    this.action,
    this.label,
  });
  final String message;
  final IconData icon;
  final VoidCallback? action;
  final String? label;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      primary: false,
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 36, color: context.palette.secondaryText),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          if (action != null && label != null) ...[
            const SizedBox(height: 10),
            Button(
              variant: ButtonVariant.ghost,
              onPressed: action,
              label: label,
            ),
          ],
        ],
      ),
    ),
  );
}
