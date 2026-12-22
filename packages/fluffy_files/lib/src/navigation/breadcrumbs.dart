import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../browser/browser_tab.dart';
import '../browser/file_browser.dart';
import '../common/file_drag.dart';
import '../common/formatting.dart';
import '../l10n.dart';
import '../sidebar/place_labels.dart';
import '../workspace/file_ref.dart';
import 'folder_picker.dart';
import '../browser/file_commands.dart';

class Breadcrumbs extends StatefulWidget {
  const Breadcrumbs({super.key, required this.state, required this.tab});

  final FileBrowserState state;
  final BrowserTab tab;

  @override
  State<Breadcrumbs> createState() => _BreadcrumbsState();
}

/// The folders down to this one as plain text, the last brightest. A
/// folder goes there, the chevron after it lists its folders, and a click
/// beside the last one, or on it, edits the path. A long path keeps its
/// end in view.
class _BreadcrumbsState extends State<Breadcrumbs> {
  final _scroll = ScrollController();
  bool _hover = false;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final tab = widget.tab;
    final state = widget.state;
    final editable = !tab.place.trash && tab.source.can(FileCapability.paths);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) _scroll.jumpTo(_scroll.position.maxScrollExtent);
    });
    final trail = tab.trail;
    final parts = <Widget>[
      if (tab.place.trash)
        _Segment(
          label: context.filesL10n.filesTrash,
          subtitle: tab.source.label,
          icon: LucideIcons.trash2,
          onTap: null,
          last: true,
        )
      else
        for (var i = 0; i < trail.length; i++) ...[
          if (i > 0)
            _Separator(
              state: state,
              tab: tab,
              folder: trail[i - 1],
              next: trail[i].id,
            ),
          _Segment(
            label: trail[i].name,
            icon: i == 0 ? sourceIcon(tab.source) : null,
            last: i == trail.length - 1,
            onTap: i == trail.length - 1
                ? (editable ? state.editPath : null)
                : () => state.goToFolder(tab.source, trail[i].id),
            drop: (items, copy) => state.dropFiles(
              items,
              tab.source,
              trail[i].id,
              trail[i].name,
              copy: copy,
            ),
          ),
        ],
    ];
    return MouseRegion(
      cursor: editable ? SystemMouseCursors.text : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: editable ? state.editPath : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          height: grownForText(context, 34),
          // Plain text at rest; the field shows through on hover, where a
          // click edits the path.
          decoration: roundedDecoration(
            BorderRadius.circular(9),
            color: editable && _hover
                ? palette.well
                : palette.well.withValues(alpha: 0),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Semantics(
            label: context.filesL10n.filesLocation,
            container: true,
            child: ListView(
              controller: _scroll,
              scrollDirection: Axis.horizontal,
              children: [
                ...parts,
                if (editable)
                  Semantics(
                    button: true,
                    label: context.filesL10n.filesEditLocation,
                    onTap: state.editPath,
                    child: const SizedBox(width: 40),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The chevron between two folders: lists the folders inside the one
/// before it, to go sideways without going up first.
class _Separator extends StatefulWidget {
  const _Separator({
    required this.state,
    required this.tab,
    required this.folder,
    required this.next,
  });

  final FileBrowserState state;
  final BrowserTab tab;
  final FileEntry folder;

  /// The folder after the chevron, marked in the list.
  final ResourceId next;

  @override
  State<_Separator> createState() => _SeparatorState();
}

class _SeparatorState extends State<_Separator> {
  final _portal = OverlayPortalController();
  final _link = LayerLink();

  void _close() {
    if (!_portal.isShowing) return;
    _portal.hide();
    setState(() {});
    widget.state.focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final open = _portal.isShowing;
    return Center(
      child: CompositedTransformTarget(
        link: _link,
        child: OverlayPortal(
          controller: _portal,
          overlayChildBuilder: (context) => Stack(
            children: [
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: _close,
                ),
              ),
              CompositedTransformFollower(
                link: _link,
                targetAnchor: Alignment.bottomLeft,
                offset: const Offset(-8, 6),
                child: FolderPicker(
                  tab: widget.tab,
                  folder: widget.folder,
                  current: widget.next,
                  onGo: (id) {
                    _close();
                    widget.state.goToFolder(widget.tab.source, id);
                  },
                  onClose: _close,
                ),
              ),
            ],
          ),
          child: DesktopButton(
            onPressed: () => setState(_portal.toggle),
            semanticLabel: context.filesL10n.filesFoldersIn(widget.folder.name),
            background: open ? palette.selected : null,
            radius: _crumbRadius,
            width: _crumbHeight,
            height: _crumbHeight,
            child: Icon(
              open ? LucideIcons.chevronDown : LucideIcons.chevronRight,
              size: 12,
              color: palette.secondaryText.withValues(alpha: .7),
            ),
          ),
        ),
      ),
    );
  }
}

/// Breadcrumb parts and chevrons: square chevrons, and corners nested in
/// the 34 point bar (radius 9) with an even 5 point gap.
const _crumbHeight = 24.0;
const _crumbRadius = 4.0;

class _Segment extends StatefulWidget {
  const _Segment({
    required this.label,
    required this.onTap,
    required this.last,
    this.icon,
    this.subtitle,
    this.drop,
  });

  final String label;
  final String? subtitle;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool last;
  final void Function(List<FileRef> items, bool copy)? drop;

  @override
  State<_Segment> createState() => _SegmentState();
}

class _SegmentState extends State<_Segment> {
  bool _target = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final label = widget.label.length > 28
        ? '${widget.label.substring(0, 26)}…'
        : widget.label;
    Widget child = DesktopButton(
      onPressed: widget.onTap,
      tooltip: widget.label.length > 28 ? widget.label : null,
      semanticLabel: widget.label,
      background: _target ? palette.selected : null,
      radius: _crumbRadius,
      height: _crumbHeight,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          if (widget.icon != null)
            Icon(widget.icon, size: 14, color: palette.secondaryText),
          Text(
            label,
            semanticsLabel: '',
            style: TextStyle(
              fontSize: 13,
              fontWeight: widget.last ? FontWeight.w600 : FontWeight.w500,
              color: widget.last ? palette.onSurface : palette.secondaryText,
            ),
          ),
          if (widget.subtitle != null)
            Text(
              widget.subtitle!,
              style: TextStyle(fontSize: 12, color: palette.secondaryText),
            ),
        ],
      ),
    );
    final drop = widget.drop;
    if (drop == null) return Center(child: child);
    return Center(
      child: DragTarget<DraggedFiles>(
        onWillAcceptWithDetails: (_) {
          setState(() => _target = true);
          return true;
        },
        onLeave: (_) => setState(() => _target = false),
        onAcceptWithDetails: (details) {
          setState(() => _target = false);
          drop(details.data.items, details.data.copy);
        },
        builder: (_, _, _) => child,
      ),
    );
  }
}
