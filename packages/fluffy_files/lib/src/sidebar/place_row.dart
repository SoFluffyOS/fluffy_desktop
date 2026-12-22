import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../browser/browser_tab.dart';
import '../browser/open_scope.dart';
import '../common/file_drag.dart';
import '../l10n.dart';
import 'sidebar.dart';

/// How a sidebar row opens and closes its folders.
class RowExpander {
  const RowExpander({
    required this.open,
    required this.onToggle,
    required this.onRest,
    this.loading = false,
    this.empty = false,
  });

  final bool open;
  final bool loading;

  /// Listed, with no folders inside: nothing to open.
  final bool empty;
  final VoidCallback onToggle;

  /// A drag rested on the row: open it so the drop can go deeper.
  final VoidCallback onRest;
}

class PlaceRow extends StatefulWidget {
  const PlaceRow({
    super.key,
    required this.label,
    required this.icon,
    required this.place,
    required this.current,
    required this.onGo,
    required this.onMenu,
    required this.onDrop,
    this.depth = 0,
    this.expander,
    this.problem = false,
  });

  /// The start padding of a row [depth] levels into a folder tree.
  static double indent(int depth) => 2 + depth * 14;

  final String label;
  final IconData icon;
  final BrowserPlace place;
  final BrowserPlace current;
  final ValueChanged<BrowserPlace> onGo;
  final ValueChanged<Offset> onMenu;
  final SidebarDrop onDrop;

  /// 0 for a place; folders inside it go one deeper each.
  final int depth;

  /// Null for a row that never opens, such as Trash.
  final RowExpander? expander;

  /// The folder could not be listed.
  final bool problem;

  @override
  State<PlaceRow> createState() => _PlaceRowState();
}

class _PlaceRowState extends State<PlaceRow> {
  static const _restBeforeOpening = Duration(milliseconds: 700);

  bool _target = false;
  Timer? _rest;

  @override
  void dispose() {
    _rest?.cancel();
    super.dispose();
  }

  bool get _canOpen {
    final expander = widget.expander;
    return expander != null && !expander.open && !expander.empty;
  }

  /// Right opens the focused row and Left closes it, as in tree views.
  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final expander = widget.expander;
    if (expander == null || event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final opens =
        key ==
        (rtl ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight);
    final closes =
        key ==
        (rtl ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft);
    if ((opens && _canOpen) || (closes && expander.open)) {
      expander.onToggle();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _setTarget(bool target) {
    _rest?.cancel();
    if (target && _canOpen) {
      _rest = Timer(_restBeforeOpening, () => widget.expander?.onRest());
    }
    setState(() => _target = target);
  }

  /// Goes to the row's folder. When folders open as they are gone to, the
  /// folder opens in the tree too, and a second click on the folder
  /// already shown closes it again.
  void _go() {
    final expander = widget.expander;
    if (expander != null && FileOpenScope.expandOnGoOf(context)) {
      if (widget.place == widget.current) {
        expander.onToggle();
        return;
      }
      if (!expander.open) expander.onRest();
    }
    widget.onGo(widget.place);
  }

  /// The chevron, in a slot every row keeps, so names line up whether or
  /// not they open. A folder keeps its chevron while it lists and when it
  /// has no folders inside, and the chevron turns as it opens, so nothing
  /// appears, disappears or moves.
  Widget _slot(DesktopPalette palette, bool touch) {
    final size = touch ? 28.0 : 18.0;
    final expander = widget.expander;
    if (expander == null) return SizedBox(width: size);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return ExcludeSemantics(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: expander.onToggle,
        child: SizedBox.square(
          dimension: size,
          child: AnimatedRotation(
            turns: expander.open ? (rtl ? -.25 : .25) : 0,
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 150),
            curve: Curves.easeOutCubic,
            child: _Listing(
              active: expander.loading,
              child: Icon(
                rtl ? LucideIcons.chevronLeft : LucideIcons.chevronRight,
                size: 14,
                color: palette.secondaryText,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final touch = context.fluffyDensity == FluffyDensity.touch;
    final selected = widget.place == widget.current;
    final expander = widget.expander;
    final row = GestureDetector(
      onSecondaryTapUp: (details) => widget.onMenu(details.globalPosition),
      onLongPressStart: (details) => widget.onMenu(details.globalPosition),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
        child: Semantics(
          selected: selected,
          expanded: expander == null || expander.empty ? null : expander.open,
          child: Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onKeyEvent: _onKey,
            child: DesktopButton(
              onPressed: _go,
              semanticLabel: widget.label,
              background: _target || selected ? palette.selected : null,
              radius: 8,
              padding: EdgeInsetsDirectional.fromSTEB(
                PlaceRow.indent(widget.depth),
                7,
                10,
                7,
              ).resolve(Directionality.of(context)),
              child: Row(
                children: [
                  _slot(palette, touch),
                  const SizedBox(width: 6),
                  Icon(
                    widget.icon,
                    size: 16,
                    color: selected ? palette.primary : palette.secondaryText,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      widget.label,
                      semanticsLabel: '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: palette.onSurface,
                      ),
                    ),
                  ),
                  if (widget.problem) ...[
                    const SizedBox(width: 6),
                    Text(
                      context.filesL10n.filesCantOpenShort,
                      semanticsLabel: '',
                      style: TextStyle(fontSize: 11, color: palette.error),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return FluffyTooltip(
      message: widget.label,
      waitDuration: const Duration(milliseconds: 700),
      child: DragTarget<DraggedFiles>(
        onWillAcceptWithDetails: (details) {
          _setTarget(true);
          return true;
        },
        onLeave: (_) => _setTarget(false),
        onAcceptWithDetails: (details) {
          _setTarget(false);
          widget.onDrop(
            details.data.items,
            widget.place.source,
            widget.place.folder,
            widget.label,
            details.data.copy,
          );
        },
        builder: (_, _, _) => row,
      ),
    );
  }
}

/// A folder's chevron while the folder lists: it breathes in place, so the
/// row shows the wait without anything appearing or moving. With reduced
/// motion it dims instead.
class _Listing extends StatefulWidget {
  const _Listing({required this.active, required this.child});
  final bool active;
  final Widget child;

  @override
  State<_Listing> createState() => _ListingState();
}

class _ListingState extends State<_Listing>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
    lowerBound: .3,
  );

  void _sync(bool still) {
    if (widget.active && !still) {
      if (!_pulse.isAnimating) _pulse.repeat(reverse: true);
    } else {
      _pulse.stop();
      _pulse.value = widget.active ? .5 : 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync(MediaQuery.disableAnimationsOf(context));
  }

  @override
  void didUpdateWidget(_Listing old) {
    super.didUpdateWidget(old);
    if (old.active != widget.active) {
      _sync(MediaQuery.disableAnimationsOf(context));
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FadeTransition(opacity: _pulse, child: widget.child);
}
