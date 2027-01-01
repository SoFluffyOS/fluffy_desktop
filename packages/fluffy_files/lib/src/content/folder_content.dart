import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../browser/browser_tab.dart';
import '../browser/file_actions.dart';
import '../browser/file_browser.dart';
import '../browser/open_scope.dart';
import '../common/file_drag.dart';
import '../common/formatting.dart';
import '../l10n.dart';
import '../workspace/file_ref.dart';
import '../workspace/view_settings.dart';
import 'details_header.dart';
import 'folder_drop.dart';
import 'folder_layout.dart';
import 'folder_message.dart';
import 'item_tile.dart';
import 'trash_tile.dart';
import '../browser/file_commands.dart';

class FolderContent extends StatefulWidget {
  const FolderContent({
    super.key,
    required this.tab,
    required this.state,
    required this.compact,
    required this.onColumns,
  });

  final BrowserTab tab;
  final FileBrowserState state;
  final bool compact;
  final ValueChanged<int> onColumns;

  @override
  State<FolderContent> createState() => _FolderContentState();
}

class _FolderContentState extends State<FolderContent> {
  final _scroll = ScrollController();
  Timer? _spinner;
  bool _slow = false;

  // Selection box.
  bool _pressOnItem = false;
  bool _mainButton = false;
  Offset? _bandStart;
  Offset? _bandEnd;
  Set<ResourceId> _bandBase = const {};
  Timer? _edgeScroll;

  // Double click.
  ResourceId? _lastClick;
  DateTime _lastClickAt = DateTime(0);
  ResourceId? _lastTap;
  DateTime _lastTapAt = DateTime(0);
  ResourceId? _lastOpened;
  DateTime _lastOpenedAt = DateTime(0);
  Offset _downAt = Offset.zero;

  /// The focused item that was last scrolled to, or clicked.
  ResourceId? _followed;

  /// Whether one click opens, from [FileOpenScope]; read each build.
  bool _singleClick = false;

  final _columnWidths = <FileSort, double>{
    FileSort.modified: 150,
    FileSort.size: 90,
    FileSort.kind: 120,
  };

  BrowserTab get tab => widget.tab;
  FileBrowserState get browser => widget.state;
  bool get _touch => context.fluffyDensity.isTouch;

  /// The kind of the last pointer pressed here. A finger taps to open and
  /// long-presses to select, whatever the density.
  PointerDeviceKind _kind = PointerDeviceKind.mouse;
  bool get _fingers =>
      _kind == PointerDeviceKind.touch || _kind == PointerDeviceKind.stylus;

  @override
  void initState() {
    super.initState();
    _watchLoading();
  }

  @override
  void didUpdateWidget(FolderContent old) {
    super.didUpdateWidget(old);
    _watchLoading();
  }

  void _watchLoading() {
    // The spinner waits a moment, so quick folders never flash.
    if (tab.loading && _spinner == null && !_slow) {
      _spinner = Timer(const Duration(milliseconds: 300), () {
        if (mounted) setState(() => _slow = true);
      });
    } else if (!tab.loading) {
      _spinner?.cancel();
      _spinner = null;
      _slow = false;
    }
  }

  @override
  void dispose() {
    _spinner?.cancel();
    _edgeScroll?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  // Item interaction.

  void _down(PointerDownEvent event, ResourceId id, FileRef? item) {
    _kind = event.kind;
    _pressOnItem = true;
    _mainButton = event.buttons == kPrimaryMouseButton;
    browser.focus.requestFocus();
    final keys = HardwareKeyboard.instance;
    final toggle = keys.isControlPressed || keys.isMetaPressed;
    final range = keys.isShiftPressed;
    if (event.kind == PointerDeviceKind.touch) return;
    if (event.buttons == kMiddleMouseButton) {
      if (item != null && item.entry.folder) browser.openInTab(item);
      return;
    }
    if (event.buttons == kSecondaryMouseButton) {
      if (!tab.selection.contains(id)) _click(id);
      return;
    }
    if (event.buttons != kPrimaryMouseButton) return;
    _downAt = event.position;
    final now = DateTime.now();
    final again =
        _lastClick == id &&
        now.difference(_lastClickAt) < const Duration(milliseconds: 450);
    _lastClick = id;
    _lastClickAt = now;
    if (again && !toggle && !range && !_singleClick) {
      _lastClick = null;
      if (item != null) unawaited(browser.openItem(item));
      return;
    }
    // A press on a selected item keeps the selection, so it can be dragged.
    if (tab.selection.contains(id) && !toggle && !range) return;
    _click(id, toggle: toggle, range: range);
  }

  void _up(PointerUpEvent event, ResourceId id, FileRef? item) {
    final keys = HardwareKeyboard.instance;
    // Only the main button opens or picks; the others leave the selection be.
    if (event.kind == PointerDeviceKind.touch || !_mainButton) return;
    final plain =
        !keys.isControlPressed && !keys.isShiftPressed && !keys.isMetaPressed;
    final still = (event.position - _downAt).distance < kTouchSlop;
    if (_singleClick && plain && still && _bandStart == null && item != null) {
      _openOnce(id, item);
      return;
    }
    if (_bandStart == null &&
        tab.selection.contains(id) &&
        tab.selection.length > 1 &&
        !keys.isControlPressed &&
        !keys.isShiftPressed &&
        !keys.isMetaPressed &&
        _lastClick == id) {
      _click(id);
    }
  }

  /// Opens [item], unless the same click opened it a moment ago: a double
  /// click where one click opens.
  void _openOnce(ResourceId id, FileRef item) {
    final now = DateTime.now();
    if (_lastOpened == id &&
        now.difference(_lastOpenedAt) < const Duration(milliseconds: 450)) {
      return;
    }
    _lastOpened = id;
    _lastOpenedAt = now;
    unawaited(browser.openItem(item));
  }

  /// A finger: while selecting, a tap adds or removes. Otherwise, as in
  /// Windows Explorer, a tap selects and a double tap opens, unless one
  /// click opens.
  void _tapTouch(ResourceId id, FileRef? item) {
    if (tab.selecting || (_singleClick && tab.selection.isNotEmpty)) {
      _click(id, toggle: true);
      return;
    }
    if (_singleClick) {
      if (item != null) {
        unawaited(browser.openItem(item));
      } else {
        _click(id);
      }
      return;
    }
    final now = DateTime.now();
    final again =
        _lastTap == id &&
        now.difference(_lastTapAt) < const Duration(milliseconds: 450);
    _lastTap = again ? null : id;
    _lastTapAt = now;
    if (again && item != null) {
      unawaited(browser.openItem(item));
      return;
    }
    _click(id);
  }

  void _longPress(ResourceId id) {
    tab.selecting = true;
    if (!tab.selection.contains(id)) _click(id, toggle: true);
    unawaited(HapticFeedback.selectionClick());
  }

  void _click(ResourceId id, {bool toggle = false, bool range = false}) {
    _followed = id;
    tab.click(id, toggle: toggle, range: range);
  }

  /// Brings the focused item into view once the keyboard, or something that
  /// was just made, moved the focus. A click never scrolls: its item is under
  /// the pointer already, and a second click may follow.
  void _followFocus(FolderLayout layout) {
    final id = tab.focus;
    if (id == _followed) return;
    if (id == null) {
      _followed = null;
      return;
    }
    final index = tab.indexOf(id);
    // Not listed yet, as in a folder that is still loading.
    if (index < 0) return;
    _followed = id;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final position = _scroll.position;
      final item = layout.rectOf(index);
      final top = math.max(0.0, item.top - 4);
      final bottom = item.bottom + 4 - position.viewportDimension;
      final to = position.pixels > top
          ? top
          : position.pixels < bottom
          ? math.min(bottom, position.maxScrollExtent)
          : position.pixels;
      if (to != position.pixels) _scroll.jumpTo(to);
    });
  }

  void _menuFor(Offset position) {
    final actions = browser.itemActions(tab);
    unawaited(
      browser.showMenu(position, actions, filesL10n().filesItemActions),
    );
  }

  // Selection box.

  void _bgDown(PointerDownEvent event) {
    if (!_pressOnItem) _kind = event.kind;
    if (_pressOnItem) return;
    browser.focus.requestFocus();
    if (event.kind == PointerDeviceKind.touch ||
        event.buttons != kPrimaryMouseButton) {
      return;
    }
    _bandStart =
        event.localPosition +
        Offset(0, _scroll.hasClients ? _scroll.offset : 0.0);
    _bandEnd = null;
    final keys = HardwareKeyboard.instance;
    _bandBase =
        keys.isControlPressed || keys.isMetaPressed || keys.isShiftPressed
        ? {...tab.selection}
        : const {};
  }

  void _bgMove(PointerMoveEvent event, FolderLayout layout, double height) {
    final start = _bandStart;
    if (start == null || _pressOnItem) return;
    final offset = _scroll.hasClients ? _scroll.offset : 0.0;
    final end = event.localPosition + Offset(0, offset);
    if (_bandEnd == null && (end - start).distance < 6) return;
    setState(() => _bandEnd = end);
    _selectBand(layout);
    // Near an edge, keep scrolling while the pointer rests there.
    final y = event.localPosition.dy;
    final speed = y < 24
        ? -12.0
        : y > height - 24
        ? 12.0
        : 0.0;
    _edgeScroll?.cancel();
    if (speed != 0 && _scroll.hasClients) {
      _edgeScroll = Timer.periodic(const Duration(milliseconds: 30), (_) {
        if (!_scroll.hasClients || _bandEnd == null) return;
        final position = _scroll.position;
        final next = (position.pixels + speed).clamp(
          0.0,
          position.maxScrollExtent,
        );
        _scroll.jumpTo(next);
        setState(() => _bandEnd = _bandEnd! + Offset(0, speed));
        _selectBand(layout);
      });
    }
  }

  void _selectBand(FolderLayout layout) {
    final start = _bandStart;
    final end = _bandEnd;
    if (start == null || end == null) return;
    final rect = Rect.fromPoints(start, end);
    final ids = tab.place.trash
        ? [for (final t in tab.trashed) ResourceId(t.token)]
        : [for (final e in tab.entries) e.id];
    final hits = <ResourceId>{
      for (var i = 0; i < ids.length; i++)
        if (layout.rectOf(i).deflate(4).overlaps(rect)) ids[i],
    };
    tab.selectOnly({..._bandBase, ...hits});
  }

  void _bgUp(PointerUpEvent event) {
    _edgeScroll?.cancel();
    if (!mounted) return;
    final banded = _bandEnd != null;
    if (!_pressOnItem && !banded && _bandStart != null) tab.clearSelection();
    if (!_pressOnItem && event.kind == PointerDeviceKind.touch && !banded) {
      tab.clearSelection();
    }
    setState(() {
      _bandStart = null;
      _bandEnd = null;
    });
    _pressOnItem = false;
  }

  void _bgCancel() {
    _edgeScroll?.cancel();
    if (!mounted) return;
    setState(() {
      _bandStart = null;
      _bandEnd = null;
    });
    _pressOnItem = false;
  }

  @override
  Widget build(BuildContext context) {
    _watchLoading();
    _singleClick = FileOpenScope.singleClickOf(context);
    final message = folderMessage(
      context,
      browser: browser,
      tab: tab,
      slow: _slow,
    );
    return LayoutBuilder(
      builder: (context, box) {
        final view = tab.place.trash ? FileView.details : tab.settings.view;
        final layout = FolderLayout.of(
          view,
          box.maxWidth,
          touch: _touch,
          grow: grownForText(context, 0),
        );
        widget.onColumns(layout.columns);
        _followFocus(layout);
        final count = tab.place.trash ? tab.trashed.length : tab.entries.length;
        final rows = (count / layout.columns).ceil();
        final header = view == FileView.details && message == null;
        Widget body =
            message ??
            ListView.builder(
              controller: _scroll,
              padding: EdgeInsets.fromLTRB(0, layout.top, 0, 24),
              itemExtent: layout.rowHeight,
              itemCount: rows,
              itemBuilder: (context, row) => Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(width: FolderLayout.padding),
                  for (
                    var i = row * layout.columns;
                    i < math.min(count, (row + 1) * layout.columns);
                    i++
                  )
                    SizedBox(
                      width: layout.tileWidth,
                      child: tab.place.trash
                          ? _trashRow(tab.trashed[i])
                          : _item(tab.entries[i], view),
                    ),
                ],
              ),
            );
        body = Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: _bgDown,
          onPointerMove: (event) =>
              _bgMove(event, layout, box.maxHeight - (header ? 30 : 0)),
          onPointerUp: _bgUp,
          onPointerCancel: (_) => _bgCancel(),
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onSecondaryTapUp: (details) {
              if (_pressOnItem) return;
              tab.clearSelection();
              unawaited(
                browser.showMenu(
                  details.globalPosition,
                  browser.folderActions(tab),
                  context.filesL10n.filesFolderActions,
                ),
              );
            },
            onLongPressStart: (details) {
              if (_pressOnItem || !_fingers) return;
              unawaited(
                browser.showMenu(
                  details.globalPosition,
                  browser.folderActions(tab),
                  context.filesL10n.filesFolderActions,
                ),
              );
            },
            child: Stack(
              children: [
                Positioned.fill(child: body),
                if (_bandStart != null && _bandEnd != null)
                  Positioned.fromRect(
                    rect: Rect.fromPoints(_bandStart!, _bandEnd!).shift(
                      Offset(0, -(_scroll.hasClients ? _scroll.offset : 0.0)),
                    ),
                    child: IgnorePointer(
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.palette.primary.withValues(alpha: .12),
                          border: Border.all(
                            color: context.palette.primary.withValues(
                              alpha: .6,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
        // The folder itself accepts drops on its empty space.
        if (!tab.place.trash && message == null) {
          final content = body;
          body = DragTarget<DraggedFiles>(
            onWillAcceptWithDetails: (details) => !details.data.items.every(
              (i) =>
                  i.source.id == tab.source.id &&
                  tab.entries.any((e) => e.id == i.id),
            ),
            onAcceptWithDetails: (details) => browser.dropFiles(
              details.data.items,
              tab.source,
              tab.place.folder,
              tab.title,
              copy: details.data.copy,
            ),
            builder: (context, candidates, _) => DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                border: candidates.isEmpty
                    ? null
                    : Border.all(color: context.palette.primary, width: 2),
              ),
              child: content,
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (header)
              DetailsHeader(
                browser: browser,
                tab: tab,
                compact: widget.compact,
                widths: _columnWidths,
                onResize: _resizeColumn,
              ),
            Expanded(child: body),
          ],
        );
      },
    );
  }

  void _resizeColumn(FileSort column, double by) => setState(() {
    _columnWidths[column] = (_columnWidths[column]! - by).clamp(60.0, 320.0);
  });

  Widget _interactive({
    required ResourceId id,
    required FileRef? item,
    required Widget child,
    required String label,
    required bool selected,
  }) {
    final keyboardFocus = tab.focus == id;
    Widget result = Listener(
      onPointerDown: (event) => _down(event, id, item),
      onPointerUp: (event) => _up(event, id, item),
      child: GestureDetector(
        onSecondaryTapUp: (details) => _menuFor(details.globalPosition),
        onTap: () {
          if (_fingers) _tapTouch(id, item);
        },
        onLongPress: () {
          if (_fingers) _longPress(id);
        },
        child: Semantics(
          selected: selected,
          button: true,
          label: label,
          onTap: () =>
              item == null ? _click(id) : unawaited(browser.openItem(item)),
          onLongPress: () => _click(id, toggle: true),
          child: child,
        ),
      ),
    );
    if (keyboardFocus && !selected) {
      result = DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: roundedDecoration(
          BorderRadius.circular(8),
          side: BorderSide(
            color: context.palette.primary.withValues(alpha: .6),
          ),
        ),
        child: result,
      );
    }
    return result;
  }

  Widget _item(FileEntry entry, FileView view) {
    final item = tab.refOf(entry);
    final where = tab.foundAt(entry.id)?.where;
    final selected = tab.selection.contains(entry.id);
    final cut = browser.workspace.isCut(item);
    final renaming = tab.renaming == entry.id;
    final label = FluffyL10n.join([
      entry.name,
      ?where,
      kindLabel(entry),
      if (entry.size != null) formatSize(entry.size!),
      if (cut) filesL10n().filesItemCut,
    ]);
    Widget tile = _interactive(
      id: entry.id,
      item: item,
      child: ItemTile(
        item: item,
        where: where,
        browser: browser,
        tab: tab,
        view: view,
        compact: widget.compact,
        widths: _columnWidths,
      ),
      label: label,
      selected: selected,
    );
    if (entry.folder) {
      tile = FolderDrop(target: item, browser: browser, child: tile);
    }
    if (_touch || renaming) return tile;
    final dragged = selected ? tab.selected : [item];
    return SlopDraggable<DraggedFiles>(
      data: DraggedFiles(dragged),
      dragAnchorStrategy: pointerDragAnchorStrategy,
      feedback: DragFeedback(
        label: dragged.length == 1
            ? entry.name
            : filesL10n().filesItemCount(dragged.length),
        icon: entry.folder ? LucideIcons.folder : LucideIcons.file,
      ),
      onDragStarted: () {
        if (!tab.selection.contains(entry.id)) _click(entry.id);
      },
      child: tile,
    );
  }

  Widget _trashRow(TrashTicket ticket) {
    final id = ResourceId(ticket.token);
    final selected = tab.selection.contains(id);
    final from = tab.source.pathOf(ticket.from) ?? '';
    return _interactive(
      id: id,
      item: null,
      child: TrashTile(ticket: ticket, from: from, selected: selected),
      label: filesL10n().filesTrashedFrom(ticket.name, from),
      selected: selected,
    );
  }
}
