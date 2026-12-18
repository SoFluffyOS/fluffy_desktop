import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:fluffy_file_tree/fluffy_file_tree.dart'
    show
        FileTreeChange,
        FileTreeChangeKind,
        FileTreeController,
        FileTreeEntry,
        FileTreeSource;
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:panes/panes.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../l10n.dart';
import '../picture_wallpaper.dart';
import 'file_workspace.dart';
import 'shortcuts.dart';

part 'actions.dart';
part 'browser_tab.dart';
part 'dialogs.dart';
part 'path_bar.dart';
part 'preview.dart';
part 'sidebar.dart';
part 'sidebar_tree.dart';
part 'status.dart';
part 'tab_strip.dart';
part 'views.dart';

/// Opens a file outside the browser, such as in another app. Return false
/// to show the built-in preview instead.
typedef FileOpener = Future<bool> Function(FileRef file);

/// A tabbed file manager over every source of a [FileWorkspace]. Actions
/// follow each source's capabilities, so a read-only source shows a
/// read-only browser.
class DesktopFileBrowser extends StatefulWidget {
  const DesktopFileBrowser({
    super.key,
    required this.workspace,
    this.source,
    this.folder,
    this.onOpenFile,
    this.onEditCopy,
  });

  final FileWorkspace workspace;

  /// Where the first tab opens. Defaults to the first source's root.
  final SourceId? source;
  final ResourceId? folder;

  final FileOpener? onOpenFile;

  /// Adds **Edit a copy** to text previews. Receives only the text.
  final ValueChanged<String>? onEditCopy;

  @override
  State<DesktopFileBrowser> createState() => _DesktopFileBrowserState();
}

class _DesktopFileBrowserState extends State<DesktopFileBrowser> {
  final _tabs = <_FileTab>[];
  final _recent = <_FileTab>[];
  final _closed = <_Place>[];
  final _ready = <SourceId, bool>{};
  int _active = 0;
  final _focus = FocusNode(debugLabel: 'Files');
  final _filter = TextEditingController();
  final _filterFocus = FocusNode(debugLabel: 'Filter folder');
  bool _filtering = false;
  bool _editingPath = false;

  /// The sidebar beside the folder: dragged narrower than its least width,
  /// it hides, and Show sidebar brings it back at its last width. Both
  /// splits start as the last window left them.
  late final _panes = PaneController(
    entries: [
      PaneEntry(
        id: 'sidebar',
        visible: workspace.panes.sidebarShown,
        initialSize: PaneSizePixel(workspace.panes.sidebar),
        minSize: PaneSizePixel(FilePanes.sidebarWidths.min),
        maxSize: PaneSizePixel(FilePanes.sidebarWidths.max),
        autoHide: true,
      ),
      const PaneEntry(id: 'main', initialSize: PaneSizeFraction(1)),
    ],
  )..addListener(_keepPanes);

  /// The folder and its preview.
  late final _previewPanes = PaneController(
    entries: [
      const PaneEntry(id: 'content', initialSize: PaneSizeFraction(1)),
      PaneEntry(
        id: 'preview',
        initialSize: PaneSizePixel(workspace.panes.preview),
        minSize: PaneSizePixel(FilePanes.previewWidths.min),
        maxSize: PaneSizePixel(FilePanes.previewWidths.max),
      ),
    ],
  )..addListener(_keepPanes);

  /// Hands the widths to the workspace once a resize ends, for new windows
  /// and the next start.
  void _keepPanes() {
    if (_panes.isResizing || _previewPanes.isResizing) return;
    final kept = workspace.panes;
    workspace.panes = kept.copyWith(
      sidebar: _panes.getVisualPixelSize('sidebar') ?? kept.sidebar,
      sidebarShown: _panes.isVisible('sidebar'),
      preview: _previewPanes.getVisualPixelSize('preview') ?? kept.preview,
    );
  }

  bool _drawer = false;
  bool _preview = false;
  late final _trees = _SidebarTrees(workspace);
  final _surface = _TabSurface();
  final _mainKey = GlobalKey(debugLabel: 'Files main');

  FileWorkspace get workspace => widget.workspace;
  _FileTab? get tab => _tabs.isEmpty ? null : _tabs[_active];

  /// For the parts of this library outside the state class.
  void update(VoidCallback change) => setState(change);

  @override
  void initState() {
    super.initState();
    workspace.addListener(_onWorkspace);
    for (final source in workspace.sources) {
      _ready[source.id] = workspace.status(source.id).ready;
    }
    _filter.addListener(() {
      if (_filtering) tab?.filter = _filter.text;
    });
    final place = _initialPlace();
    if (place != null) _open(place, activate: true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Take the keys when nothing has them, or only the scope around us.
      final primary = FocusManager.instance.primaryFocus;
      if (primary == null ||
          primary == FocusManager.instance.rootScope ||
          (primary is FocusScopeNode && _focus.ancestors.contains(primary))) {
        _focus.requestFocus();
      }
    });
  }

  _Place? _initialPlace() {
    final sources = workspace.sources;
    if (sources.isEmpty) return null;
    final source =
        sources.where((s) => s.id == widget.source).firstOrNull ??
        sources.first;
    return _Place(source, widget.folder ?? source.root);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // When the window itself gets focus, hand it to the browser so its
    // shortcuts work before anything inside is clicked. A newer route,
    // such as a menu, keeps the keys until it is dismissed.
    if (FocusScope.of(context).hasPrimaryFocus &&
        ModalRoute.isCurrentOf(context) != false) {
      _focus.requestFocus();
    }
  }

  @override
  void dispose() {
    workspace.removeListener(_onWorkspace);
    _trees.dispose();
    _surface.dispose();
    _panes.dispose();
    _previewPanes.dispose();
    for (final tab in _tabs) {
      tab.dispose();
    }
    _focus.dispose();
    _filter.dispose();
    _filterFocus.dispose();
    super.dispose();
  }

  void _onWorkspace() {
    if (!mounted) return;
    // A source that went away closes its tabs.
    final live = {for (final s in workspace.sources) s.id};
    for (final tab in [..._tabs]) {
      if (!live.contains(tab.source.id)) _close(tab, remember: false);
    }
    if (_tabs.isEmpty) {
      final place = _initialPlace();
      if (place != null) _open(place, activate: true);
    }
    // A source that just became ready, such as after the user allowed
    // access, reloads its tabs; one that lost access clears them.
    for (final source in workspace.sources) {
      final ready = workspace.status(source.id).ready;
      final was = _ready[source.id];
      if (was != null && was != ready) {
        for (final tab in _tabs.where((t) => t.source.id == source.id)) {
          unawaited(tab.refresh());
        }
      }
      _ready[source.id] = ready;
    }
    setState(() {});
  }

  void _onTab() {
    if (!mounted) return;
    setState(() {});
    _publishTitle();
  }

  void _publishTitle() {
    final title = tab?.title ?? '';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      WindowSurface.maybeOf(context)?.title.value = title;
    });
  }

  // Tabs.

  void _open(_Place place, {bool activate = true}) {
    final tab = _FileTab(
      workspace,
      place,
      this.tab?.settings ?? workspace.settings,
    )..addListener(_onTab);
    setState(() {
      final at = _tabs.isEmpty ? 0 : _active + 1;
      _tabs.insert(at, tab);
      if (activate) _activate(at);
    });
    _publishTitle();
  }

  void _activate(int index) {
    if (index < 0 || index >= _tabs.length) return;
    _active = index;
    final tab = _tabs[index];
    _recent
      ..remove(tab)
      ..add(tab);
    _filtering = false;
    _editingPath = false;
    _filter.text = tab.filter;
    _publishTitle();
  }

  void _select(int index) {
    setState(() => _activate(index));
    _focus.requestFocus();
  }

  void _close(_FileTab tab, {bool remember = true}) {
    final index = _tabs.indexOf(tab);
    if (index < 0) return;
    if (remember) {
      _closed.add(tab.place);
      if (_closed.length > 20) _closed.removeAt(0);
    }
    setState(() {
      _tabs.removeAt(index);
      _recent.remove(tab);
      tab
        ..removeListener(_onTab)
        ..dispose();
      if (_tabs.isEmpty) {
        _active = 0;
        final place = _initialPlace();
        if (place != null) _open(place);
        return;
      }
      // The most recently used tab takes over, not the neighbor.
      final next =
          _recent.lastOrNull ?? _tabs[math.min(index, _tabs.length - 1)];
      _activate(_tabs.indexOf(next));
    });
  }

  void _closeOthers(_FileTab keep) {
    for (final tab in [..._tabs]) {
      if (tab != keep) _close(tab);
    }
  }

  void _closeRight(_FileTab from) {
    final index = _tabs.indexOf(from);
    for (final tab in _tabs.sublist(index + 1)) {
      _close(tab);
    }
  }

  void _closeAll() {
    for (final tab in [..._tabs]) {
      _close(tab);
    }
  }

  void _reopen() {
    final place = _closed.isEmpty ? null : _closed.removeLast();
    if (place == null) return;
    if (workspace.source(place.source.id) == null) return;
    _open(place);
  }

  void _moveTab(int from, int to) {
    if (from == to || from < 0 || from >= _tabs.length) return;
    setState(() {
      final current = _tabs[_active];
      final moved = _tabs.removeAt(from);
      _tabs.insert(to.clamp(0, _tabs.length), moved);
      _active = _tabs.indexOf(current);
    });
  }

  void _cycle(int delta) {
    if (_tabs.length < 2) return;
    _select((_active + delta) % _tabs.length);
  }

  // Navigation.

  void _go(_Place place) {
    final tab = this.tab;
    if (tab == null) return;
    tab.go(place);
    setState(() {
      _filtering = false;
      _editingPath = false;
      _filter.clear();
      _drawer = false;
    });
    _focus.requestFocus();
  }

  void _goFolder(FileSource source, ResourceId folder) =>
      _go(_Place(source, folder));

  Future<void> _openItem(FileRef item) async {
    final tab = this.tab;
    if (tab == null) return;
    if (item.entry.folder) {
      _go(_Place(item.source, item.id));
      return;
    }
    if (await widget.onOpenFile?.call(item) ?? false) return;
    if (!mounted) return;
    tab.reveal(item.id);
    setState(() => _preview = true);
  }

  void _openInTab(FileRef folder) =>
      _open(_Place(folder.source, folder.id), activate: false);

  // Actions.

  ConflictResolver get _resolve =>
      (conflict) => _askConflict(context, conflict);

  void _track(FileOperation operation) {
    setState(() {});
    unawaited(
      operation.finished.then((_) {
        if (!mounted) return;
        setState(() {});
        if (operation.failures.isNotEmpty &&
            operation.state != OperationState.cancelled) {
          unawaited(_showFailures(context, operation));
        }
      }),
    );
  }

  void _copy({bool cut = false}) {
    final tab = this.tab;
    if (tab == null || tab.place.trash) return;
    final items = tab.selected;
    if (items.isEmpty) return;
    if (cut && !items.every((i) => _canRemove(i.source))) return;
    workspace.setClipboard(items, cut: cut, from: tab.place.folder);
  }

  static bool _canRemove(FileSource source) =>
      source.can(FileCapability.move) || source.can(FileCapability.delete);

  bool _canPasteInto(FileSource target) {
    final clip = workspace.clipboard;
    if (clip == null || clip.items.isEmpty) return false;
    final same = clip.items.every((i) => i.source.id == target.id);
    if (same) {
      return target.can(clip.cut ? FileCapability.move : FileCapability.copy);
    }
    return target.can(FileCapability.write) &&
        target.can(FileCapability.createFolder) &&
        clip.items.every((i) => i.source.can(FileCapability.read));
  }

  void _paste([FileRef? into]) {
    final tab = this.tab;
    if (tab == null || tab.place.trash) return;
    final target = into?.source ?? tab.source;
    final folder = into?.id ?? tab.place.folder;
    if (!_canPasteInto(target)) return;
    final operation = workspace.paste(
      target,
      folder,
      resolve: _resolve,
      targetLabel: into?.entry.name ?? tab.title,
    );
    if (operation != null) _track(operation);
  }

  void _drop(
    List<FileRef> items,
    FileSource target,
    ResourceId folder,
    String label, {
    bool copy = false,
  }) {
    if (items.isEmpty) return;
    final same = items.every((i) => i.source.id == target.id);
    final move = same && !copy;
    if (items.any((i) => i.id == folder && i.source.id == target.id)) return;
    final operation = (move ? workspace.move : workspace.copy)(
      items,
      target,
      folder,
      resolve: _resolve,
      targetLabel: label,
      from: tab?.source.id == items.first.source.id ? tab?.place.folder : null,
    );
    _track(operation);
  }

  Future<void> _trash() async {
    final tab = this.tab;
    if (tab == null || tab.place.trash) return;
    final items = tab.selected;
    if (items.isEmpty) return;
    if (!tab.source.can(FileCapability.trash)) {
      await _deleteForever();
      return;
    }
    if (!tab.source.can(FileCapability.restore)) {
      // The system trash keeps the items, but undo cannot bring them back.
      final l10n = desktopL10n();
      final ok = await _confirm(
        context,
        title: items.length == 1
            ? l10n.filesRecycleOneTitle(items.single.entry.name)
            : l10n.filesRecycleManyTitle(items.length),
        body: l10n.filesRecycleBody,
        action: l10n.filesMoveToRecycleBin,
      );
      if (!ok) return;
    }
    _track(workspace.trash(items, from: tab.place.folder));
  }

  Future<void> _deleteForever() async {
    final tab = this.tab;
    if (tab == null) return;
    final l10n = desktopL10n();
    if (tab.place.trash) {
      final tickets = tab.selectedTrash;
      if (tickets.isEmpty) return;
      final ok = await _confirm(
        context,
        title: tickets.length == 1
            ? l10n.filesDeleteOneTitle(tickets.single.name)
            : l10n.filesDeleteManyTitle(tickets.length),
        body: l10n.filesCantUndo,
        action: l10n.filesDelete,
        destructive: true,
      );
      if (ok) _track(workspace.purge(tab.source, tickets));
      return;
    }
    final items = tab.selected;
    if (items.isEmpty || !tab.source.can(FileCapability.delete)) return;
    final ok = await _confirm(
      context,
      title: items.length == 1
          ? l10n.filesDeleteOneTitle(items.single.entry.name)
          : l10n.filesDeleteManyTitle(items.length),
      body: l10n.filesDeleteForeverBody,
      action: l10n.filesDelete,
      destructive: true,
    );
    if (ok) _track(workspace.delete(items, from: tab.place.folder));
  }

  Future<void> _emptyTrash() async {
    final tab = this.tab;
    if (tab == null || !tab.place.trash || tab.trashed.isEmpty) return;
    final l10n = desktopL10n();
    final ok = await _confirm(
      context,
      title: l10n.filesEmptyTrashTitle(tab.source.label),
      body: l10n.filesEmptyTrashBody(tab.trashed.length),
      action: l10n.filesEmptyTrash,
      destructive: true,
    );
    if (ok) _track(workspace.purge(tab.source, tab.trashed));
  }

  void _restore() {
    final tab = this.tab;
    if (tab == null || !tab.place.trash) return;
    final tickets = tab.selectedTrash;
    if (tickets.isNotEmpty) _track(workspace.restore(tab.source, tickets));
  }

  Future<void> _newFolder() async {
    final tab = this.tab;
    if (tab == null ||
        tab.place.trash ||
        !tab.source.can(FileCapability.createFolder)) {
      return;
    }
    final taken = {for (final e in tab.entries) e.name.toLowerCase()};
    final l10n = desktopL10n();
    var name = l10n.filesNewFolderName;
    for (var n = 2; taken.contains(name.toLowerCase()); n++) {
      name = l10n.filesNewFolderNumbered(n);
    }
    try {
      final folder = await workspace.createFolder(
        tab.source,
        tab.place.folder,
        name,
      );
      await tab.refresh();
      tab.startRename(folder.id);
    } on Object catch (error) {
      if (mounted) {
        _notice(context, _problemText(FileProblem.from(error), name: name));
      }
    }
  }

  void _rename() {
    final tab = this.tab;
    final items = tab?.selected ?? const [];
    if (tab == null ||
        items.length != 1 ||
        !tab.source.can(FileCapability.rename)) {
      return;
    }
    tab.startRename(items.single.id);
  }

  Future<void> _commitRename(FileRef item, String name) async {
    final tab = this.tab;
    tab?.stopRename();
    final trimmed = name.trim();
    if (tab == null || trimmed.isEmpty || trimmed == item.entry.name) {
      _focus.requestFocus();
      return;
    }
    try {
      final renamed = await workspace.rename(
        item,
        trimmed,
        from: tab.place.folder,
      );
      await tab.refresh();
      tab.reveal(renamed.id);
    } on Object catch (error) {
      if (mounted) {
        _notice(context, _problemText(FileProblem.from(error), name: trimmed));
      }
    }
    _focus.requestFocus();
  }

  Future<void> _undo() async {
    if (!workspace.canUndo) return;
    final problem = await workspace.undo();
    if (problem != null && mounted) {
      _notice(context, desktopL10n().filesUndoFailed(_problemText(problem)));
    }
  }

  void _togglePin(FileRef folder) {
    if (workspace.isPinned(folder.source.id, folder.id)) {
      workspace.unpin(folder.source.id, folder.id);
    } else {
      workspace.pin(folder);
    }
  }

  bool _canBeWallpaper(FileRef item) =>
      context.getInheritedWidgetOfExactType<WallpaperScope>() != null &&
      item.entry.kind == FileKind.image &&
      !const {'svg', 'heic', 'heif'}.contains(item.entry.extension) &&
      (item.entry.size ?? 0) <= maxWallpaperBytes &&
      item.source.can(FileCapability.read);

  Future<void> _setWallpaper(FileRef item) async {
    final pictures = context.getInheritedWidgetOfExactType<WallpaperScope>();
    if (pictures == null) return;
    final name = item.entry.name;
    try {
      final builder = BytesBuilder(copy: false);
      await for (final chunk in item.source.openRead(item.id)) {
        builder.add(chunk);
        if (builder.length > maxWallpaperBytes) {
          if (mounted) {
            _notice(context, desktopL10n().filesTooLargeForWallpaper(name));
          }
          return;
        }
      }
      if (await pictures.use(builder.takeBytes()) || !mounted) return;
      _notice(context, desktopL10n().filesNotAWallpaper(name));
    } on Object catch (error) {
      if (mounted) {
        _notice(context, _problemText(FileProblem.from(error), name: name));
      }
    }
  }

  void _copyPath(FileRef item) {
    final path = item.source.pathOf(item.id);
    if (path != null) unawaited(Clipboard.setData(ClipboardData(text: path)));
  }

  void _applySettings(FileViewSettings settings) {
    tab?.apply(settings);
    workspace.settings = settings;
  }

  void _openFilter() {
    setState(() => _filtering = true);
    _filterFocus.requestFocus();
    _filter.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _filter.text.length,
    );
  }

  void _closeFilter() {
    setState(() {
      _filtering = false;
      _filter.clear();
      tab?.filter = '';
    });
    _focus.requestFocus();
  }

  void _toggleFilter() => _filtering ? _closeFilter() : _openFilter();

  // Keyboard.

  /// Whether a text field has the keys. Its focus node sits inside the
  /// EditableText, so look up from it.
  bool get _typing {
    final focused = FocusManager.instance.primaryFocus?.context;
    if (focused == null) return false;
    return focused.widget is EditableText ||
        focused.findAncestorWidgetOfExactType<EditableText>() != null;
  }

  /// Without a desktop around it, Files keeps its usual keys.
  static final _usualKeys = DesktopKeymap()..register(FileShortcuts.all);

  DesktopKeymap get _keys => KeymapScope.maybeOf(context) ?? _usualKeys;

  /// [command]'s shortcut, as menus show it, or null when it has none.
  String? _shortcut(AppShortcut command) =>
      _keys.appLabel(command, compact: true);

  /// [label] with [command]'s shortcut after it, for a tooltip.
  String _withShortcut(String label, AppShortcut command) =>
      switch (_shortcut(command)) {
        final key? => desktopL10n().withKeys(label, key),
        null => label,
      };

  /// Runs a command a person can rebind. False when it doesn't apply here.
  bool _runShortcut(AppShortcut command) {
    final tab = this.tab;
    if (tab == null) return false;
    switch (command) {
      case FileShortcuts.newTab:
        _open(tab.place);
      case FileShortcuts.closeTab:
        _close(tab);
      case FileShortcuts.reopenTab:
        _reopen();
      case FileShortcuts.nextTab:
        _cycle(1);
      case FileShortcuts.previousTab:
        _cycle(-1);
      case FileShortcuts.openInTab:
        for (final item in tab.selected.where((i) => i.entry.folder)) {
          _openInTab(item);
        }
      case FileShortcuts.newFolder:
        unawaited(_newFolder());
      case FileShortcuts.rename:
        _rename();
      case FileShortcuts.refresh:
        unawaited(tab.refresh());
      case FileShortcuts.preview:
        setState(() => _preview = !_preview);
      case FileShortcuts.filter:
        if (tab.place.trash) return false;
        _openFilter();
      case FileShortcuts.location:
        _editPath();
      case FileShortcuts.hidden:
        _applySettings(
          tab.settings.copyWith(showHidden: !tab.settings.showHidden),
        );
      case FileShortcuts.back:
        tab.back();
      case FileShortcuts.forward:
        tab.forward();
      case FileShortcuts.up:
        tab.up();
      default:
        return false;
    }
    return true;
  }

  KeyEventResult _key(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final tab = this.tab;
    if (tab == null) return KeyEventResult.ignored;
    final keys = HardwareKeyboard.instance;
    final ctrl = keys.isControlPressed || keys.isMetaPressed;
    final shift = keys.isShiftPressed;
    final alt = keys.isAltPressed;
    final key = event.logicalKey;

    bool handled(VoidCallback action) {
      action();
      return true;
    }

    if (_typing) {
      if (key == LogicalKeyboardKey.escape && _filtering) {
        _toggleFilter();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    // The commands a person can rebind come first.
    final command = _keys.appCommand(FileShortcuts.all, KeyChords.of(event));
    if (command != null && _runShortcut(command)) {
      return KeyEventResult.handled;
    }

    final done = switch (key) {
      LogicalKeyboardKey.digit9 when ctrl => handled(
        () => _select(_tabs.length - 1),
      ),
      final digit when ctrl && _digit(digit) != null => handled(
        () => _select(_digit(digit)! - 1),
      ),
      LogicalKeyboardKey.keyA when ctrl => handled(tab.selectAll),
      LogicalKeyboardKey.keyC when ctrl => handled(_copy),
      LogicalKeyboardKey.keyX when ctrl => handled(() => _copy(cut: true)),
      LogicalKeyboardKey.keyV when ctrl => handled(_paste),
      LogicalKeyboardKey.keyZ when ctrl => handled(() => unawaited(_undo())),
      LogicalKeyboardKey.delete when shift => handled(
        () => unawaited(_deleteForever()),
      ),
      LogicalKeyboardKey.delete => handled(
        () => unawaited(tab.place.trash ? _deleteForever() : _trash()),
      ),
      LogicalKeyboardKey.enter => handled(() {
        final items = tab.selected;
        if (items.length == 1) unawaited(_openItem(items.single));
      }),
      LogicalKeyboardKey.escape => handled(() {
        if (_preview) {
          setState(() => _preview = false);
        } else {
          tab.clearSelection();
        }
      }),
      LogicalKeyboardKey.space when ctrl => handled(tab.toggleFocused),
      LogicalKeyboardKey.arrowDown => handled(
        () => tab.moveFocus(_columns, extend: shift, focusOnly: ctrl),
      ),
      LogicalKeyboardKey.arrowUp => handled(
        () => tab.moveFocus(-_columns, extend: shift, focusOnly: ctrl),
      ),
      LogicalKeyboardKey.arrowRight when _columns > 1 => handled(
        () => tab.moveFocus(1, extend: shift, focusOnly: ctrl),
      ),
      LogicalKeyboardKey.arrowLeft when _columns > 1 => handled(
        () => tab.moveFocus(-1, extend: shift, focusOnly: ctrl),
      ),
      LogicalKeyboardKey.home => handled(
        () => tab.focusEdge(end: false, extend: shift),
      ),
      LogicalKeyboardKey.end => handled(
        () => tab.focusEdge(end: true, extend: shift),
      ),
      _ => false,
    };
    if (done) return KeyEventResult.handled;

    final character = event.character;
    if (!ctrl && !alt && character != null && character.trim().isNotEmpty) {
      tab.type(character);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  static int? _digit(LogicalKeyboardKey key) {
    const digits = [
      LogicalKeyboardKey.digit1,
      LogicalKeyboardKey.digit2,
      LogicalKeyboardKey.digit3,
      LogicalKeyboardKey.digit4,
      LogicalKeyboardKey.digit5,
      LogicalKeyboardKey.digit6,
      LogicalKeyboardKey.digit7,
      LogicalKeyboardKey.digit8,
    ];
    final index = digits.indexOf(key);
    return index < 0 ? null : index + 1;
  }

  /// Items per row in the current view, for arrow-key movement.
  int _columns = 1;

  void _editPath() {
    final tab = this.tab;
    if (tab == null ||
        tab.place.trash ||
        !tab.source.can(FileCapability.paths)) {
      return;
    }
    setState(() => _editingPath = true);
  }

  Future<void> _submitPath(String text) async {
    final tab = this.tab;
    if (tab == null) return;
    final id = await tab.source.resolve(text);
    if (!mounted) return;
    if (id == null) {
      _notice(context, desktopL10n().filesNotFound(text));
      return;
    }
    try {
      final entry = await tab.source.stat(id);
      if (!mounted) return;
      setState(() => _editingPath = false);
      if (entry.folder) {
        _goFolder(tab.source, id);
      } else {
        final parent = (await tab.source.ancestors(id)).reversed
            .skip(1)
            .firstOrNull;
        if (parent != null) _goFolder(tab.source, parent.id);
        tab.reveal(id);
      }
    } on Object catch (error) {
      if (mounted) _notice(context, _problemText(FileProblem.from(error)));
    }
  }

  // Layout.

  @override
  Widget build(BuildContext context) {
    final tab = this.tab;
    final palette = context.palette;
    if (tab == null) {
      return _Message(
        icon: LucideIcons.hardDrive,
        title: context.desktopL10n.filesNoSources,
        body: context.desktopL10n.filesNoSourcesBody,
      );
    }
    final look = DesktopLook.of(context);
    // Islands of its own only where its window gives it the whole body.
    final islands =
        look.islands && (WindowSurface.maybeOf(context)?.islands ?? true);
    return Focus(
      focusNode: _focus,
      onKeyEvent: _key,
      child: DefaultTextStyle.merge(
        style: const TextStyle(fontWeight: FontWeight.w400),
        child: ColoredBox(
          // With islands, the window shows between them.
          color: islands
              ? FluffyColors.transparent
              : look.fill(palette.surface),
          child: LayoutBuilder(
            builder: (context, box) {
              final compact = box.maxWidth < 640;
              final apart = islands && !compact;
              var main = _main(tab, compact, box.maxWidth);
              // A very short window scrolls the whole browser rather than
              // squeezing its bars.
              final least = _grown(context, compact ? 300 : 260);
              if (box.maxHeight < least) {
                main = SingleChildScrollView(
                  child: SizedBox(height: least, child: main),
                );
              }
              if (compact) {
                // One column still sits in an island, the gap in from the
                // window's edges.
                main = islands
                    ? Padding(
                        padding: EdgeInsets.fromLTRB(
                          look.spacing,
                          0,
                          look.spacing,
                          look.spacing,
                        ),
                        child: DesktopIsland(
                          color: look.fill(palette.surface),
                          child: main,
                        ),
                      )
                    : ColoredBox(
                        color: look.fill(palette.surface),
                        child: main,
                      );
                return Stack(
                  children: [
                    main,
                    if (_drawer) ...[
                      Positioned.fill(
                        child: GestureDetector(
                          onTap: () => setState(() => _drawer = false),
                          child: ColoredBox(color: const Color(0x66000000)),
                        ),
                      ),
                      Positioned(
                        top: 0,
                        bottom: 0,
                        left: 0,
                        width: math.min(300, box.maxWidth - 48),
                        child: _sidebarFor(tab, palette.solidPanel),
                      ),
                    ],
                  ],
                );
              }
              final folder = apart
                  ? DesktopIsland(
                      color: look.fill(palette.surface),
                      child: main,
                    )
                  : main;
              // The sidebar lets glass through, as on a Mac.
              final shade = look.sidebarFill(palette.sidebar);
              final panes = _splits(
                palette,
                apart ? look.spacing : 0,
                MultiPane(
                  direction: Axis.horizontal,
                  controller: _panes,
                  paneBuilder: (context, id, shown) => switch (id) {
                    // A hidden pane stays built at no width: keep its state,
                    // but out of reach of focus and screen readers.
                    'sidebar' => Visibility(
                      visible: shown > 0,
                      maintainState: true,
                      child: apart
                          ? DesktopIsland(
                              color: shade,
                              child: _sidebarFor(tab, FluffyColors.transparent),
                            )
                          : _sidebarFor(tab, palette.sidebar),
                    ),
                    _ => folder,
                  },
                ),
              );
              if (!apart) return panes;
              return Padding(
                padding: EdgeInsets.fromLTRB(
                  look.spacing,
                  0,
                  look.spacing,
                  look.spacing,
                ),
                child: panes,
              );
            },
          ),
        ),
      ),
    );
  }

  /// Splits that light up along their length, brightest at the pointer:
  /// faint on hover, full once pressed. A hairline, or with islands the
  /// clear [gap] between them.
  Widget _splits(DesktopPalette palette, double gap, Widget child) => PaneTheme(
    data: PaneThemeData(
      resizerColor: gap > 0 ? FluffyColors.transparent : palette.hairline,
      resizerHoverColor: palette.primary,
      resizerFocusedColor: palette.primary,
      resizerThickness: gap > 0 ? gap : 1,
      resizerHoverEffect: ResizerHoverEffect.glow,
      resizerHitTestThickness: math.max(8, gap),
    ),
    child: child,
  );

  Widget _sidebarFor(_FileTab tab, Color background) {
    if (_trees.showHidden != tab.settings.showHidden) {
      // Applied after this frame: the trees tell their listeners at once.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _trees.showHidden = this.tab?.settings.showHidden ?? false;
      });
    }
    return _Sidebar(
      workspace: workspace,
      trees: _trees,
      current: tab.place,
      background: background,
      onGo: _go,
      onOpenInTab: (place) => _open(place, activate: false),
      onDrop: (items, source, folder, label, copy) =>
          _drop(items, source, folder, label, copy: copy),
      onClose: _drawer ? () => setState(() => _drawer = false) : null,
    );
  }

  Widget _main(_FileTab tab, bool compact, double width) {
    final palette = context.palette;
    final showPreview =
        _preview && !tab.place.trash && tab.selected.length == 1;
    final content = _FolderContent(
      // Keeps scrolling and the selection box when the preview opens.
      key: GlobalObjectKey(tab),
      tab: tab,
      state: this,
      compact: compact,
      onColumns: (columns) => _columns = columns,
    );
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (compact)
          _CompactBar(state: this, tab: tab)
        else
          _TabStrip(state: this),
        _NavigationBar(state: this, tab: tab, compact: compact),
        // The toolbar stays while selecting, so the items never move.
        _Toolbar(state: this, tab: tab, compact: compact),
        Container(height: 1, color: palette.hairline),
        Expanded(
          child: showPreview && width >= 860
              ? _splits(
                  palette,
                  0,
                  MultiPane(
                    direction: Axis.horizontal,
                    controller: _previewPanes,
                    paneBuilder: (context, id, _) => switch (id) {
                      'preview' => _PreviewPane(
                        item: tab.selected.single,
                        onClose: () => setState(() => _preview = false),
                        onOpen: _openItem,
                        onEditCopy: widget.onEditCopy,
                      ),
                      _ => content,
                    },
                  ),
                )
              : showPreview
              ? _PreviewPane(
                  item: tab.selected.single,
                  onClose: () => setState(() => _preview = false),
                  onOpen: _openItem,
                  onEditCopy: widget.onEditCopy,
                )
              : content,
        ),
        if (compact && tab.selection.isNotEmpty)
          _SelectionBar(state: this, tab: tab)
        else
          _StatusBar(state: this, tab: tab, compact: compact),
      ],
    );
    if (compact) {
      return column;
    }
    // The active tab and the folder below it are one surface.
    return CustomPaint(
      key: _mainKey,
      painter: _TabSurfacePainter(
        surface: _surface,
        host: _mainKey,
        background: Color.alphaBlend(
          palette.titleBar.withValues(alpha: .5),
          palette.surface,
        ),
        fill: palette.surface,
      ),
      child: column,
    );
  }
}

/// [bytes] in B, KB, MB, GB or TB, its number in the language's own form.
String _size(int bytes) {
  final locale = FluffyL10n.current.toLanguageTag();
  if (bytes < 1000) return '${NumberFormat('0', locale).format(bytes)} B';
  const units = ['KB', 'MB', 'GB', 'TB'];
  var value = bytes / 1000;
  var unit = 0;
  while (value >= 1000 && unit < units.length - 1) {
    value /= 1000;
    unit++;
  }
  final number = NumberFormat(value >= 100 ? '0' : '0.0', locale);
  return '${number.format(value)} ${units[unit]}';
}

/// When [time] was, short: today or yesterday with the time, the day and
/// month this year, and the day, month and year before.
String _date(DateTime? time, {DateTime? now}) {
  if (time == null) return '';
  final l10n = desktopL10n();
  final locale = FluffyL10n.current.toLanguageTag();
  final today = now ?? DateTime.now();
  final clock = DateFormat.Hm(locale).format(time);
  final day = DateTime(time.year, time.month, time.day);
  final diff = DateTime(
    today.year,
    today.month,
    today.day,
  ).difference(day).inDays;
  if (diff == 0) return l10n.filesToday(clock);
  if (diff == 1) return l10n.filesYesterday(clock);
  return time.year == today.year
      ? DateFormat('d MMM', locale).add_Hm().format(time)
      : DateFormat('d MMM y', locale).format(time);
}

/// The sentence for a problem. [name] is the item and [source] the place.
String _problemText(FileProblem problem, {String? name, String? source}) {
  final l10n = desktopL10n();
  return switch (problem.kind) {
    FileProblemKind.notFound =>
      name == null
          ? l10n.filesProblemNotFoundItem
          : l10n.filesProblemNotFound(name),
    FileProblemKind.exists =>
      name == null
          ? l10n.filesProblemExistsItem
          : l10n.filesProblemExists(name),
    FileProblemKind.denied => l10n.filesProblemDenied,
    FileProblemKind.noSpace =>
      source == null
          ? l10n.filesProblemNoSpace
          : l10n.filesProblemNoSpaceOn(source),
    FileProblemKind.invalidName =>
      name == null
          ? l10n.filesProblemInvalidName
          : l10n.filesProblemInvalidNameNamed(name),
    FileProblemKind.busy =>
      name == null ? l10n.filesProblemBusyItem : l10n.filesProblemBusy(name),
    FileProblemKind.unsupported => l10n.filesProblemUnsupported,
    FileProblemKind.disconnected =>
      source == null
          ? l10n.filesProblemDisconnectedDevice
          : l10n.filesProblemDisconnected(source),
    FileProblemKind.cancelled => l10n.filesProblemCancelled,
    FileProblemKind.failed => l10n.filesProblemFailed,
  };
}

/// [base] plus what larger text adds to one line of 13-point type, so bars
/// and rows keep room for their labels.
double _grown(BuildContext context, double base) {
  final scaled = MediaQuery.textScalerOf(context).scale(13);
  return base + math.max(0, scaled - 13);
}

/// Whether one click opens a file or folder in the [DesktopFileBrowser]s
/// below. Without it, a click selects and a double click opens, as in
/// Windows Explorer, for a mouse and a finger alike.
class FileOpenScope extends InheritedWidget {
  const FileOpenScope({
    super.key,
    required this.singleClick,
    this.expandOnGo = false,
    required super.child,
  });

  final bool singleClick;

  /// Whether going to a folder from the sidebar also opens it in the tree.
  final bool expandOnGo;

  /// Whether going to a folder from the sidebar opens it in the tree, for
  /// the browser at [context].
  static bool expandOnGoOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<FileOpenScope>()?.expandOnGo ??
      false;

  /// Whether one click opens, for the browser at [context].
  static bool singleClickOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<FileOpenScope>()
          ?.singleClick ??
      false;

  @override
  bool updateShouldNotify(FileOpenScope oldWidget) =>
      singleClick != oldWidget.singleClick ||
      expandOnGo != oldWidget.expandOnGo;
}
