import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../browser/browser_tab.dart';
import '../browser/file_actions.dart';
import '../browser/file_browser.dart';
import '../browser/shortcuts.dart';
import '../common/file_drag.dart';
import '../l10n.dart';
import 'tab_surface.dart';
import '../browser/file_commands.dart';
import '../browser/file_keys.dart';

class TabChip extends StatefulWidget {
  const TabChip({
    super.key,
    required this.state,
    required this.tab,
    required this.index,
    required this.title,
    required this.active,
    required this.closable,
    required this.onDragStart,
    required this.onDrag,
    required this.onDragEnd,
    this.ghost = false,
    this.hidden = false,
    this.dragging = false,
  });

  final FileBrowserState state;
  final BrowserTab tab;
  final int index;
  final String title;
  final bool active;
  final bool closable;

  /// The copy that follows the pointer while this tab is dragged.
  final bool ghost;

  /// The tab's own place while its copy is dragged.
  final bool hidden;

  /// A tab is being dragged: others show no hover.
  final bool dragging;

  final VoidCallback onDragStart;

  /// How far the pointer has moved since the drag began.
  final ValueChanged<double> onDrag;
  final VoidCallback onDragEnd;

  @override
  State<TabChip> createState() => _TabChipState();
}

class _TabChipState extends State<TabChip> {
  /// How far a mouse moves before a press becomes a drag.
  static const _slop = 6.0;

  bool _hover = false;
  bool _target = false;
  Timer? _switch;
  double? _downX;
  bool _dragging = false;

  @override
  void dispose() {
    _switch?.cancel();
    super.dispose();
  }

  void _menu(Offset position) {
    final state = widget.state;
    final tab = widget.tab;
    final tabs = state.tabs;
    final current = tab.current;
    final path = current == null ? null : tab.source.pathOf(current.id);
    final l10n = filesL10n();
    unawaited(
      state.showMenu(position, [
        FileAction(
          FileActionId.tab,
          l10n.filesCloseTab,
          LucideIcons.x,
          () => state.closeTab(tab),
          shortcut: state.shortcutOf(FileShortcuts.closeTab),
        ),
        FileAction(
          FileActionId.tab,
          l10n.filesCloseOtherTabs,
          LucideIcons.x,
          tabs.length > 1 ? () => state.closeOtherTabs(tab) : null,
        ),
        FileAction(
          FileActionId.tab,
          l10n.filesCloseTabsRight,
          LucideIcons.x,
          widget.index < tabs.length - 1
              ? () => state.closeTabsRight(tab)
              : null,
        ),
        FileAction(
          FileActionId.tab,
          l10n.filesCloseAllTabs,
          LucideIcons.x,
          state.closeAllTabs,
        ),
        FileAction(
          FileActionId.tab,
          l10n.filesReopenTab,
          LucideIcons.undo2,
          state.closedTabs.isEmpty ? null : state.reopenTab,
          shortcut: state.shortcutOf(FileShortcuts.reopenTab),
          group: true,
        ),
        if (current != null && tab.trail.length > 1)
          FileAction(
            FileActionId.pin,
            state.workspace.isPinned(tab.source.id, current.id)
                ? l10n.filesUnpinFromSidebar
                : l10n.filesPinToSidebar,
            LucideIcons.pin,
            () => state.togglePin(current),
            group: true,
          ),
        if (path != null)
          FileAction(
            FileActionId.copyPath,
            l10n.filesCopyPath,
            LucideIcons.link,
            () => state.copyPath(current!),
          ),
      ], l10n.filesTab),
    );
  }

  void _onDown(PointerDownEvent event) {
    _dragging = false;
    _downX = null;
    if (event.buttons == kMiddleMouseButton) {
      widget.state.closeTab(widget.tab);
      return;
    }
    if (event.kind == PointerDeviceKind.mouse &&
        event.buttons == kPrimaryMouseButton &&
        widget.state.tabs.length > 1) {
      _downX = event.position.dx;
    }
  }

  void _onMove(PointerMoveEvent event) {
    final downX = _downX;
    if (downX == null) {
      return;
    }
    final dx = event.position.dx - downX;
    if (!_dragging && dx.abs() > _slop) {
      _dragging = true;
      widget.onDragStart();
    }
    if (_dragging) {
      widget.onDrag(dx);
    }
  }

  void _onUp() {
    _downX = null;
    if (_dragging) {
      widget.onDragEnd();
    }
  }

  void _select() {
    // A press that became a drag does not also select.
    if (_dragging) {
      return;
    }
    widget.state.selectTab(widget.index);
  }

  Widget _face(DesktopPalette palette) {
    final active = widget.active;
    final pill =
        !active && (widget.ghost || _target || (_hover && !widget.dragging));
    return Padding(
      padding: const EdgeInsets.only(right: tabGap),
      child: DecoratedBox(
        // The dragged active tab covers the tabs it passes over; its fillets
        // and the folder still come from the surface behind.
        decoration: ShapeDecoration(
          color: widget.ghost && active
              ? palette.surface
              : palette.surface.withValues(alpha: 0),
          shape: const RoundedSuperellipseBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(TabSurfacePainter.tabRadius),
            ),
          ),
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          constraints: const BoxConstraints(maxWidth: 200, minWidth: 64),
          // An inactive tab's hover pill sits inside the strip, clear of the
          // folder below; the active tab is the surface behind.
          margin: const EdgeInsets.fromLTRB(0, 2, 0, 5),
          padding: EdgeInsets.only(left: 10, right: widget.closable ? 2 : 10),
          decoration: ShapeDecoration(
            color: pill ? palette.well : palette.well.withValues(alpha: 0),
            shape: const RoundedSuperellipseBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.tab.place.trash
                    ? LucideIcons.trash2
                    : LucideIcons.folder,
                size: 14,
                color: active ? palette.onSurface : palette.secondaryText,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: active ? palette.onSurface : palette.secondaryText,
                  ),
                ),
              ),
              if (widget.closable)
                _TabClose(onClose: () => widget.state.closeTab(widget.tab)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final state = widget.state;
    final tab = widget.tab;
    if (widget.ghost) {
      return ExcludeSemantics(child: _face(palette));
    }
    final path = tab.current == null
        ? null
        : tab.source.pathOf(tab.current!.id);
    final pointer = context.fluffyDensity == FluffyDensity.pointer;

    final chip = MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Listener(
        onPointerDown: _onDown,
        onPointerMove: _onMove,
        onPointerUp: (_) => _onUp(),
        onPointerCancel: (_) => _onUp(),
        child: GestureDetector(
          onSecondaryTapUp: (details) => _menu(details.globalPosition),
          onLongPressStart: pointer
              ? null
              : (details) => _menu(details.globalPosition),
          child: Semantics(
            selected: widget.active,
            button: true,
            label: context.filesL10n.filesTabPosition(
              widget.title,
              widget.index + 1,
              state.tabs.length,
            ),
            excludeSemantics: true,
            onTap: () => state.selectTab(widget.index),
            child: FluffyTooltip(
              message: path ?? widget.title,
              child: GestureDetector(onTap: _select, child: _face(palette)),
            ),
          ),
        ),
      ),
    );

    // Files held over a tab switch to it, then drop into its folder.
    final target = DragTarget<DraggedFiles>(
      onWillAcceptWithDetails: (details) {
        if (tab.place.trash) {
          return false;
        }
        _switch?.cancel();
        _switch = Timer(const Duration(milliseconds: 600), () {
          if (mounted) {
            state.selectTab(state.tabs.indexOf(tab));
          }
        });
        setState(() => _target = true);
        return true;
      },
      onLeave: (_) {
        _switch?.cancel();
        setState(() => _target = false);
      },
      onAcceptWithDetails: (details) {
        _switch?.cancel();
        setState(() => _target = false);
        state.dropFiles(
          details.data.items,
          tab.source,
          tab.place.folder,
          tab.title,
          copy: details.data.copy,
        );
      },
      builder: (context, _, _) => chip,
    );
    return widget.hidden ? Opacity(opacity: 0, child: target) : target;
  }
}

/// A tab's close button: a small cross in a 24 point target, half strength
/// until the pointer is on it. Its hover fill nests 2 points inside the
/// tab's 8 point hover pill.
class _TabClose extends StatelessWidget {
  const _TabClose({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Tappable(
      onTap: onClose,
      semanticLabel: context.filesL10n.filesCloseTab,
      semanticButton: true,
      enableHover: true,
      enableAnimation: false,
      enableFocusBorder: false,
      builder: (context, state) {
        final hover =
            state == TappableState.hover || state == TappableState.pressed;
        return Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: ShapeDecoration(
            color: hover ? palette.well : palette.well.withValues(alpha: 0),
            shape: const RoundedSuperellipseBorder(
              borderRadius: BorderRadius.all(Radius.circular(6)),
            ),
          ),
          child: Icon(
            LucideIcons.x,
            size: 12,
            color: hover
                ? palette.onSurface
                : palette.onSurface.withValues(alpha: .5),
          ),
        );
      },
    );
  }
}
