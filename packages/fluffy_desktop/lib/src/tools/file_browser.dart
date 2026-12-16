import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

part 'file_listing.dart';

/// Read-only navigation and text previews over an opaque [FileProvider].
/// The host supplies the identity of the source, including any simulation label.
class DesktopFileBrowser extends StatefulWidget {
  const DesktopFileBrowser({
    super.key,
    required this.provider,
    required this.rootLabel,
    required this.sourceLabel,
    this.sourceIcon = Icons.storage_rounded,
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

  KeyEventResult _key(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.escape && _searching) {
      _toggleSearch();
      return KeyEventResult.handled;
    }
    final keyboard = HardwareKeyboard.instance;
    if (event.logicalKey == LogicalKeyboardKey.keyF &&
        keyboard.isControlPressed &&
        !keyboard.isAltPressed &&
        !keyboard.isShiftPressed &&
        !keyboard.isMetaPressed &&
        _canBrowse &&
        _isFolder) {
      if (!_searching) _toggleSearch();
      _searchFocus.requestFocus();
      _search.selection = TextSelection(
        baseOffset: 0,
        extentOffset: _search.text.length,
      );
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Widget _toolbar(double width, bool grid) {
    final colors = Theme.of(context).colorScheme;
    final compact = width < 450;
    final title = _current?.name ?? widget.rootLabel;
    Widget button(String label, IconData icon, VoidCallback? action) =>
        IconButton(
          tooltip: label,
          onPressed: action,
          color: colors.secondaryText,
          icon: Icon(icon, size: 19),
          style: IconButton.styleFrom(
            minimumSize: Size.square(compact ? 36 : 38),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: const EdgeInsets.all(5),
          ),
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
                    autofocus: true,
                  ),
                ),
                button('Close search', Icons.close_rounded, _toggleSearch),
              ],
            )
          : Row(
              children: [
                button(
                  'Back',
                  Icons.arrow_back_rounded,
                  _index == 0 ? null : () => _jump(_index - 1),
                ),
                if (!compact || _index + 1 < _history.length)
                  button(
                    'Forward',
                    Icons.arrow_forward_rounded,
                    _index + 1 >= _history.length
                        ? null
                        : () => _jump(_index + 1),
                  ),
                if (!compact)
                  button(
                    'Up one level',
                    Icons.arrow_upward_rounded,
                    _trail.isEmpty
                        ? null
                        : () => _visit(_trail.sublist(0, _trail.length - 1)),
                  ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Material(
                      color: colors.well,
                      borderRadius: BorderRadius.circular(9),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(9),
                        onTap: _trail.isEmpty ? null : () => _visit(const []),
                        child: Tooltip(
                          message: _trail.isEmpty ? title : 'Home',
                          child: Padding(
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
                                        : Icons.home_outlined,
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
                                    Icons.chevron_right_rounded,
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
                                    style: const TextStyle(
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
                    ),
                  ),
                ),
                if (_isFolder)
                  button('Search files', Icons.search_rounded, _toggleSearch),
                if (_isFolder && width >= 280)
                  button(
                    grid ? 'List view' : 'Grid view',
                    grid ? Icons.view_list_rounded : Icons.grid_view_rounded,
                    () => setState(() => _grid = !grid),
                  ),
                button('Refresh', Icons.refresh_rounded, _refresh),
              ],
            ),
    );
  }

  Widget _body(
    BuildContext context,
    AsyncSnapshot<Object> snapshot,
    bool grid,
  ) {
    if (!_canPreview && !_isFolder) {
      return const _Notice(
        icon: Icons.visibility_off_outlined,
        message: 'Preview unavailable',
      );
    }
    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(
        child: SizedBox.square(
          dimension: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            semanticsLabel: 'Loading files',
          ),
        ),
      );
    }
    final data = snapshot.requireData;
    if (data is _Failure) {
      final (label, glyph) = switch (data) {
        _Failure.denied => ('Access denied', Icons.lock_outline),
        _Failure.disconnected => ('Disconnected', Icons.link_off),
        _Failure.load => (
          'Could not load ${_isFolder ? 'folder' : 'file'}',
          Icons.error_outline_rounded,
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
    if (entries.isEmpty) {
      return const _Notice(
        icon: Icons.folder_open_rounded,
        message: 'This folder is empty',
      );
    }
    return ValueListenableBuilder(
      valueListenable: _search,
      builder: (context, value, _) {
        final query = value.text.trim().toLowerCase();
        final items = entries
            .where((e) => e.name.toLowerCase().contains(query))
            .toList();
        if (items.isEmpty) {
          return _Notice(
            icon: Icons.search_off_rounded,
            message: 'No matching files',
            action: _search.clear,
            label: 'Clear filter',
          );
        }
        return _FileListing(
          key: ValueKey(query),
          entries: items,
          grid: grid,
          canPreview: _canPreview,
          onOpen: (entry) => _visit([..._trail, entry]),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_canBrowse) {
      return const _Notice(
        icon: Icons.folder_off_outlined,
        message: 'Browsing unavailable',
      );
    }
    // FutureBuilder detaches its previous callback on refresh or navigation.
    return Focus(
      canRequestFocus: false,
      onKeyEvent: _key,
      child: LayoutBuilder(
        builder: (context, box) {
          final grid = _grid ?? box.maxWidth >= 460;
          final colors = Theme.of(context).colorScheme;
          final compact = box.maxHeight < 125 || box.maxWidth < 225;
          return FutureBuilder<Object>(
            future: _request,
            builder: (context, snapshot) {
              final data = snapshot.connectionState == ConnectionState.done
                  ? snapshot.data
                  : null;
              final count = data is List<Entry>
                  ? '${data.length} ${data.length == 1 ? 'item' : 'items'}'
                  : data is String
                  ? 'Read only'
                  : null;
              final toolbar = _toolbar(compact ? 275 : box.maxWidth, grid);
              final bar = DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  border: Border(bottom: BorderSide(color: colors.hairline)),
                ),
                child: compact
                    ? FittedBox(
                        fit: BoxFit.scaleDown,
                        child: SizedBox(width: 275, child: toolbar),
                      )
                    : toolbar,
              );
              final footer = Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: DefaultTextStyle(
                  style: TextStyle(
                    color: colors.secondaryText,
                    fontSize: 12,
                    fontFamily: DesktopStyle.font,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        widget.sourceIcon,
                        size: 15,
                        color: colors.secondaryText,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          widget.sourceLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (count != null &&
                          box.maxWidth >=
                              24 * MediaQuery.textScalerOf(context).scale(12))
                        Text(
                          count,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
              );
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: box.maxHeight * .55),
                    child: bar,
                  ),
                  Expanded(child: _body(context, snapshot, grid)),
                  if (!compact) ...[const Divider(), footer],
                ],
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
          TextButton.icon(
            onPressed: () => onCopy!(text),
            icon: const Icon(Icons.edit_note_rounded),
            label: const Text('Edit a copy'),
          ),
          const SizedBox(height: 16),
        ],
        if (text.isEmpty)
          const Text('This file is empty')
        else
          SelectableText(
            text,
            style: const TextStyle(fontSize: 15, height: 1.6),
          ),
      ],
    ),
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
          Icon(
            icon,
            size: 36,
            color: Theme.of(context).colorScheme.secondaryText,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          if (action != null && label != null)
            TextButton(onPressed: action, child: Text(label!)),
        ],
      ),
    ),
  );
}
