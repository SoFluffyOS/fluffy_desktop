import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../browser/browser_tab.dart';
import '../l10n.dart';
import '../workspace/file_ref.dart';
import '../workspace/file_workspace.dart';
import '../workspace/source_status.dart';
import 'place_labels.dart';
import 'place_row.dart';
import 'sidebar_tree.dart';

typedef SidebarDrop = void Function(
  List<FileRef> items,
  FileSource source,
  ResourceId folder,
  String label,
  bool copy,
);

/// Pinned folders, then each source with its places and trash.
class FilesSidebar extends StatefulWidget {
  const FilesSidebar({
    super.key,
    required this.workspace,
    required this.trees,
    required this.current,
    required this.background,
    required this.onGo,
    required this.onOpenInTab,
    required this.onDrop,
    this.onClose,
  });

  final FileWorkspace workspace;
  final SidebarTrees trees;
  final BrowserPlace current;
  final Color background;
  final ValueChanged<BrowserPlace> onGo;
  final ValueChanged<BrowserPlace> onOpenInTab;
  final SidebarDrop onDrop;
  final VoidCallback? onClose;

  @override
  State<FilesSidebar> createState() => _SidebarState();
}

class _SidebarState extends State<FilesSidebar> {
  final _collapsed = <String>{};

  void _menu(Offset position, BrowserPlace place, {FilePin? pin}) {
    final workspace = widget.workspace;
    final path = place.source.pathOf(place.folder);
    final l10n = context.filesL10n;
    unawaited(
      showDesktopMenu(
        context,
        position: position,
        label: l10n.filesPlace,
        entries: [
          MenuEntry(
            label: l10n.filesOpen,
            icon: LucideIcons.folderOpen,
            onSelected: () => widget.onGo(place),
          ),
          MenuEntry(
            label: l10n.filesOpenInNewTab(1),
            icon: LucideIcons.squarePlus,
            onSelected: () => widget.onOpenInTab(place),
          ),
          if (pin != null) ...[
            MenuEntry(
              label: l10n.filesUnpinFromSidebar,
              icon: LucideIcons.pinOff,
              startsGroup: true,
              onSelected: () => workspace.unpin(pin.source, pin.id),
            ),
            if (workspace.pins.indexOf(pin) > 0)
              MenuEntry(
                label: l10n.filesMoveUp,
                icon: LucideIcons.arrowUp,
                onSelected: () {
                  final index = workspace.pins.indexOf(pin);
                  workspace.movePin(index, index - 1);
                },
              ),
          ],
          if (path != null && !place.trash)
            MenuEntry(
              label: l10n.filesCopyPath,
              icon: LucideIcons.link,
              startsGroup: pin == null,
              onSelected: () =>
                  unawaited(Clipboard.setData(ClipboardData(text: path))),
            ),
        ],
      ),
    );
  }

  Widget _header(String key, String title, {Widget? trailing, IconData? icon}) {
    final palette = context.palette;
    final collapsed = _collapsed.contains(key);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 8, 2),
      child: Row(
        children: [
          Expanded(
            child: DesktopButton(
              onPressed: () => setState(
                () => collapsed ? _collapsed.remove(key) : _collapsed.add(key),
              ),
              semanticLabel: collapsed
                  ? context.filesL10n.filesSectionCollapsed(title)
                  : context.filesL10n.filesSectionExpanded(title),
              radius: 6,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              child: Row(
                spacing: 6,
                children: [
                  if (icon != null)
                    Icon(icon, size: 14, color: palette.secondaryText),
                  Expanded(
                    child: Text(
                      title,
                      semanticsLabel: '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: palette.secondaryText,
                      ),
                    ),
                  ),
                  Icon(
                    collapsed
                        ? LucideIcons.chevronRight
                        : LucideIcons.chevronDown,
                    size: 14,
                    color: palette.secondaryText,
                  ),
                ],
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: widget.background,
    child: SafeArea(
      right: false,
      child: ListenableBuilder(
        listenable: widget.trees,
        builder: (context, _) {
          final rows = _rows();
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 12),
            itemCount: rows.length,
            itemBuilder: (context, index) => rows[index](),
          );
        },
      ),
    ),
  );

  /// Every row, built only when it scrolls into view: an open folder tree
  /// can hold thousands.
  List<Widget Function()> _rows() {
    final workspace = widget.workspace;
    final palette = context.palette;
    final pins = [
      for (final pin in workspace.pins)
        if (workspace.source(pin.source) case final source?) (pin, source),
    ];
    final rows = <Widget Function()>[
      if (widget.onClose != null)
        () => Row(
          children: [
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                context.filesL10n.filesPlaces,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            DesktopIconButton(
              label: context.filesL10n.filesClosePlaces,
              icon: LucideIcons.x,
              color: palette.secondaryText,
              onPressed: widget.onClose,
            ),
          ],
        ),
    ];
    if (pins.isNotEmpty) {
      rows.add(
        () => _header(
          'pinned',
          context.filesL10n.filesPinned,
          icon: LucideIcons.pin,
        ),
      );
      if (!_collapsed.contains('pinned')) {
        for (final (pin, source) in pins) {
          _addPlace(
            rows,
            'pinned',
            label: pin.label,
            icon: LucideIcons.folder,
            place: BrowserPlace(source, pin.id),
            pin: pin,
          );
        }
      }
    }
    for (final source in workspace.sources) {
      rows.add(
        () => _header(source.id.value, source.label, icon: sourceIcon(source)),
      );
      if (!_collapsed.contains(source.id.value)) _addSource(rows, source);
    }
    return rows;
  }

  void _addSource(List<Widget Function()> rows, FileSource source) {
    final status = widget.workspace.status(source.id);
    final palette = context.palette;
    if (!status.ready) {
      rows.add(
        () => Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 12, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Text(
                status.state == SourceState.needsAccess
                    ? context.filesL10n.filesNeedsPermissionLong(source.label)
                    : context.filesL10n.filesProblemDisconnected(source.label),
                style: TextStyle(fontSize: 12, color: palette.secondaryText),
              ),
              if (status.fix != null)
                Button(
                  variant: ButtonVariant.secondary,
                  label: status.fixLabel ?? context.filesL10n.filesFix,
                  mainAxisSize: MainAxisSize.min,
                  onPressed: status.fix,
                ),
            ],
          ),
        ),
      );
      return;
    }
    final section = source.id.value;
    _addPlace(
      rows,
      section,
      label: filesL10n().filesAllFiles,
      icon: sourceIcon(source),
      place: BrowserPlace(source, source.root),
    );
    for (final place in source.places) {
      _addPlace(
        rows,
        section,
        label: placeLabel(place),
        icon: placeIcon(place.icon),
        place: BrowserPlace(source, place.id),
      );
    }
    if (source.can(FileCapability.restore)) {
      final trash = BrowserPlace(source, source.root, trash: true);
      rows.add(
        () => PlaceRow(
          key: ValueKey('$section\u0000trash'),
          label: context.filesL10n.filesTrash,
          icon: LucideIcons.trash2,
          place: trash,
          current: widget.current,
          onGo: widget.onGo,
          onMenu: (position) => _menu(position, trash),
          onDrop: (items, target, _, _, _) {
            if (items.every((i) => i.source.id == target.id)) {
              unawaited(widget.workspace.trash(items).finished);
            }
          },
        ),
      );
    }
  }

  /// A place's row, and its folder tree when it is open.
  void _addPlace(
    List<Widget Function()> rows,
    String section, {
    required String label,
    required IconData icon,
    required BrowserPlace place,
    FilePin? pin,
  }) {
    final trees = widget.trees;
    final key = SidebarTrees.keyOf(section, place);
    final tree = trees.treeOf(key);
    final root = tree?.nodeOf(place.folder.value);
    rows.add(
      () => PlaceRow(
        key: ValueKey(key),
        label: label,
        icon: icon,
        place: place,
        current: widget.current,
        onGo: widget.onGo,
        onMenu: (position) => _menu(position, place, pin: pin),
        onDrop: widget.onDrop,
        expander: RowExpander(
          open: tree != null,
          loading: root?.isLoading ?? false,
          empty: root != null && root.isLoaded && root.children.isEmpty,
          onToggle: () => trees.toggle(key, place),
          onRest: () => trees.open(key, place),
        ),
      ),
    );
    if (tree == null) return;
    if (root?.error != null) {
      rows.add(
        () => _TreeProblem(
          key: ValueKey('$key\u0000problem'),
          depth: 1,
          onRetry: () => unawaited(tree.refresh()),
        ),
      );
    }
    for (final node in tree.rows) {
      final folder = BrowserPlace(place.source, ResourceId(node.id));
      rows.add(
        () => PlaceRow(
          key: ValueKey('$key\u0000${node.id}'),
          depth: node.depth + 1,
          label: node.name,
          icon: node.isExpanded && node.children.isNotEmpty
              ? LucideIcons.folderOpen
              : LucideIcons.folder,
          place: folder,
          current: widget.current,
          onGo: widget.onGo,
          onMenu: (position) => _menu(position, folder),
          onDrop: widget.onDrop,
          problem: node.error != null,
          expander: RowExpander(
            open: node.isExpanded,
            loading: node.isLoading,
            empty: node.isLoaded && node.children.isEmpty,
            onToggle: () => unawaited(
              node.error != null ? tree.refresh(node.id) : tree.toggle(node),
            ),
            onRest: () => unawaited(tree.expand(node)),
          ),
        ),
      );
    }
  }
}

/// A folder of the sidebar's tree that could not be listed.
class _TreeProblem extends StatelessWidget {
  const _TreeProblem({super.key, required this.depth, required this.onRetry});

  final int depth;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
      child: DesktopButton(
        onPressed: onRetry,
        semanticLabel: context.filesL10n.filesCantOpenRetry,
        radius: 8,
        padding: EdgeInsets.fromLTRB(PlaceRow.indent(depth) + 24, 7, 10, 7),
        child: Text(
          context.filesL10n.filesCantOpenFolder,
          semanticsLabel: '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 12, color: palette.secondaryText),
        ),
      ),
    );
  }
}
