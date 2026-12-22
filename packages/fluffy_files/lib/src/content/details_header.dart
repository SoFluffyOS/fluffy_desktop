import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../browser/browser_tab.dart';
import '../browser/file_browser.dart';
import '../common/formatting.dart';
import '../l10n.dart';
import '../workspace/view_settings.dart';
import 'folder_layout.dart';
import '../browser/file_commands.dart';

/// The details view's column names: a click sorts by one, and dragging the
/// line before it resizes it.
class DetailsHeader extends StatelessWidget {
  const DetailsHeader({
    super.key,
    required this.browser,
    required this.tab,
    required this.compact,
    required this.widths,
    required this.onResize,
  });

  final FileBrowserState browser;
  final BrowserTab tab;
  final bool compact;

  /// How wide each column after the name is.
  final Map<FileSort, double> widths;

  /// A column's line was dragged this far towards the end.
  final void Function(FileSort column, double by) onResize;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.filesL10n;
    final settings = tab.settings;
    final trash = tab.place.trash;
    Widget column(String label, FileSort? sort, {double? width}) {
      final active = sort != null && settings.sort == sort;
      final cell = DesktopButton(
        onPressed: sort == null || trash
            ? null
            : () => browser.applySettings(
                active
                    ? settings.copyWith(ascending: !settings.ascending)
                    : settings.copyWith(
                        sort: sort,
                        ascending: sort == FileSort.name,
                      ),
              ),
        semanticLabel: active
            ? (settings.ascending
                  ? context.filesL10n.filesSortedAscending(label)
                  : context.filesL10n.filesSortedDescending(label))
            : label,
        radius: 4,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                semanticsLabel: '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: palette.secondaryText,
                ),
              ),
            ),
            if (active)
              Icon(
                settings.ascending
                    ? LucideIcons.chevronUp
                    : LucideIcons.chevronDown,
                size: 12,
                color: palette.secondaryText,
              ),
          ],
        ),
      );
      if (width == null) return Expanded(child: Center(child: cell));
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          MouseRegion(
            cursor: SystemMouseCursors.resizeColumn,
            child: GestureDetector(
              onHorizontalDragUpdate: sort == null
                  ? null
                  : (details) => onResize(sort, details.delta.dx),
              child: Container(
                width: 5,
                height: 18,
                alignment: Alignment.center,
                child: Container(width: 1, color: palette.hairline),
              ),
            ),
          ),
          SizedBox(width: width, child: cell),
        ],
      );
    }

    return Container(
      height: grownForText(context, 30),
      // Matches the rows: list padding, tile margin and tile padding.
      padding: const EdgeInsets.fromLTRB(9, 0, FolderLayout.padding + 9, 0),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: palette.hairline)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: trash
            ? [
                column(l10n.filesName, null),
                column(l10n.filesColumnFrom, null, width: 220),
                column(l10n.filesColumnDeleted, null, width: 150),
              ]
            : [
                column(l10n.filesName, FileSort.name),
                if (!compact)
                  column(
                    l10n.filesDateModified,
                    FileSort.modified,
                    width: widths[FileSort.modified],
                  ),
                column(
                  l10n.filesSize,
                  FileSort.size,
                  width: widths[FileSort.size],
                ),
                if (!compact)
                  column(
                    l10n.filesType,
                    FileSort.kind,
                    width: widths[FileSort.kind],
                  ),
              ],
      ),
    );
  }
}
