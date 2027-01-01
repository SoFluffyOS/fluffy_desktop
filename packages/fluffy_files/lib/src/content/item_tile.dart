import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../browser/browser_tab.dart';
import '../browser/file_browser.dart';
import '../common/formatting.dart';
import '../common/item_icon.dart';
import '../common/thumbnail.dart';
import '../workspace/file_ref.dart';
import '../workspace/view_settings.dart';
import 'details_cell.dart';
import 'rename_field.dart';
import '../browser/file_commands.dart';

/// How a file or folder looks in each view: its icon and name, and in
/// details its columns. [FolderContent] gives it clicks and drags.
class ItemTile extends StatelessWidget {
  const ItemTile({
    super.key,
    required this.item,
    required this.browser,
    required this.tab,
    required this.view,
    required this.compact,
    required this.widths,
    this.where,
  });

  final FileRef item;

  /// The folder a search found it in, shown with the name.
  final String? where;
  final FileBrowserState browser;
  final BrowserTab tab;
  final FileView view;
  final bool compact;

  /// How wide each details column after the name is.
  final Map<FileSort, double> widths;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final entry = item.entry;
    final selected = tab.selection.contains(entry.id);
    final cut = browser.workspace.isCut(item);
    final renaming = tab.renaming == entry.id;
    final details = view == FileView.details;
    final grid = view == FileView.grid;
    final iconSize = grid
        ? 56.0
        : details
        ? 20.0
        : (context.fluffyDensity.isTouch ? 30.0 : 22.0);
    final icon = Thumbnail.supports(item)
        ? Thumbnail(item: item, size: iconSize)
        : ItemIcon(entry: entry, size: iconSize);
    final secondary = TextStyle(fontSize: 12, color: palette.secondaryText);
    Widget name = renaming
        ? RenameField(
            name: entry.name,
            folder: entry.folder,
            centered: grid,
            onDone: (value) => unawaited(browser.commitRename(item, value)),
            onCancel: () {
              tab.stopRename();
              browser.focus.requestFocus();
            },
          )
        : Text(
            entry.name,
            semanticsLabel: '',
            maxLines: grid && where == null ? 2 : 1,
            textAlign: grid ? TextAlign.center : TextAlign.start,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              color: palette.onSurface,
              height: 1.25,
              fontWeight: FontWeight.w500,
            ),
          );
    if (where case final where? when !renaming) {
      final folder = Text(
        where,
        semanticsLabel: '',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: grid ? secondary.copyWith(fontSize: 11, height: 1.2) : secondary,
      );
      name = grid
          ? Column(children: [name, folder])
          : Row(
              spacing: 10,
              children: [
                Flexible(flex: 3, child: name),
                Flexible(flex: 2, child: folder),
              ],
            );
    }
    return Container(
      margin: EdgeInsets.all(grid ? 3 : 1),
      padding: grid
          ? const EdgeInsets.fromLTRB(6, 8, 6, 4)
          : const EdgeInsets.symmetric(horizontal: 8),
      decoration: roundedDecoration(
        BorderRadius.circular(grid ? 10 : 6),
        color: selected ? palette.selected : null,
      ),
      child: Opacity(
        opacity: cut || entry.hidden ? .5 : 1,
        child: grid
            ? Column(
                children: [
                  SizedBox(height: 58, child: Center(child: icon)),
                  const SizedBox(height: 6),
                  Expanded(child: name),
                ],
              )
            : Row(
                children: [
                  icon,
                  const SizedBox(width: 10),
                  Expanded(child: name),
                  if (details) ...[
                    if (!compact)
                      SizedBox(
                        width: widths[FileSort.modified]! + 5,
                        child: DetailsCell(
                          formatDate(entry.modified),
                          style: secondary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    SizedBox(
                      width: widths[FileSort.size]! + 5,
                      child: DetailsCell(
                        entry.size == null ? '' : formatSize(entry.size!),
                        style: secondary,
                        maxLines: 1,
                      ),
                    ),
                    if (!compact)
                      SizedBox(
                        width: widths[FileSort.kind]! + 5,
                        child: DetailsCell(
                          kindLabel(entry),
                          style: secondary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ],
              ),
      ),
    );
  }
}
