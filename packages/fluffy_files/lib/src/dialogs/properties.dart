import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../common/formatting.dart';
import '../common/item_icon.dart';
import '../l10n.dart';
import '../workspace/file_ref.dart';

/// Tells what is known about [items], all from one source and in the folder
/// [location]. What is inside folders is counted while the person watches.
Future<void> showProperties(
  BuildContext context,
  List<FileRef> items, {
  String? location,
}) => DialogCard.show<void>(
  context,
  builder: (context) => DesktopDialog(
    title: context.filesL10n.filesProperties,
    maxWidth: 440,
    actions: DialogActions(
      primary: DialogActions.button(
        label: context.filesL10n.ok,
        isPrimary: true,
        onPressed: () => Navigator.pop(context),
      ),
    ),
    child: _Properties(items: items, location: location),
  ),
);

class _Properties extends StatefulWidget {
  const _Properties({required this.items, required this.location});

  final List<FileRef> items;
  final String? location;

  @override
  State<_Properties> createState() => _PropertiesState();
}

class _PropertiesState extends State<_Properties> {
  FolderTally _inside = (files: 0, folders: 0, bytes: 0, unread: 0);
  StreamSubscription<FolderTally>? _counting;

  List<FileRef> get _folders => [
    for (final item in widget.items)
      if (item.entry.folder) item,
  ];

  @override
  void initState() {
    super.initState();
    final folders = _folders;
    if (folders.isEmpty) return;
    _counting = folders.first.source
        .measure([for (final folder in folders) folder.id])
        .listen(
          (inside) => setState(() => _inside = inside),
          onError: (Object _) => _counted(),
          onDone: _counted,
        );
  }

  void _counted() {
    if (mounted) setState(() => _counting = null);
  }

  @override
  void dispose() {
    unawaited(_counting?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.filesL10n;
    final palette = context.palette;
    final items = widget.items;
    final one = items.length == 1 ? items.single.entry : null;
    final files = [
      for (final item in items)
        if (!item.entry.folder) item.entry,
    ];
    // A source may not know a file's size; then it says none.
    final known = one == null || one.folder || one.size != null;
    final bytes = files.fold(
      _inside.bytes,
      (sum, file) => sum + (file.size ?? 0),
    );
    final folders = _folders.length;
    final location = widget.location;
    final modified = one?.modified;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Row(
          spacing: 12,
          children: [
            ItemIcon(entry: items.first.entry, size: 40),
            Expanded(
              child: Text(
                one?.name ?? l10n.filesItemCount(items.length),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        Table(
          columnWidths: const {0: IntrinsicColumnWidth(), 1: FlexColumnWidth()},
          children: [
            if (one != null) _row(palette, l10n.filesType, kindLabel(one)),
            if (known)
              _row(
                palette,
                l10n.filesSize,
                bytes < 1000
                    ? formatSize(bytes)
                    : l10n.filesSizeInFull(formatSize(bytes), bytes),
                // The spinner keeps its place, so that its end moves nothing.
                busy: folders == 0 ? null : _counting != null,
              ),
            if (folders > 0)
              _row(
                palette,
                l10n.filesContains,
                l10n.filesInside(
                  // Beside other items, a folder counts as one of them.
                  files.length + _inside.files,
                  (one == null ? folders : 0) + _inside.folders,
                ),
              ),
            if (location != null) _row(palette, l10n.filesLocation, location),
            if (modified != null)
              _row(palette, l10n.filesDateModified, formatDateInFull(modified)),
          ],
        ),
        if (_inside.unread > 0)
          Text(
            l10n.filesUnreadInside,
            style: TextStyle(fontSize: 12, color: palette.secondaryText),
          ),
      ],
    );
  }

  TableRow _row(
    DesktopPalette palette,
    String label,
    String value, {
    bool? busy,
  }) => TableRow(
    children: [
      Padding(
        padding: const EdgeInsetsDirectional.only(end: 16, top: 4, bottom: 4),
        child: Text(
          label,
          style: TextStyle(fontSize: 13, color: palette.secondaryText),
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          spacing: 8,
          children: [
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ),
            if (busy != null)
              SizedBox(
                width: 14,
                child: busy ? const FluffySpinner(size: 14) : null,
              ),
          ],
        ),
      ),
    ],
  );
}
