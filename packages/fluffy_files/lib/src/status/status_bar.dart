import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../browser/browser_tab.dart';
import '../browser/file_browser.dart';
import '../common/formatting.dart';
import '../l10n.dart';
import 'operations_chip.dart';

/// Counts and selection on the left, running operations on the right.
class StatusBar extends StatelessWidget {
  const StatusBar({
    super.key,
    required this.state,
    required this.tab,
    required this.compact,
  });

  final FileBrowserState state;
  final BrowserTab tab;
  final bool compact;

  String _summary() {
    final l10n = filesL10n();
    if (tab.place.trash) {
      final selected = tab.selectedTrash;
      if (selected.isNotEmpty) {
        return l10n.filesSelectedOf(tab.trashed.length, selected.length);
      }
      return l10n.filesItemCount(tab.trashed.length);
    }
    final selected = tab.selected;
    if (selected.isNotEmpty) {
      final bytes = selected
          .where((i) => !i.entry.folder)
          .fold<int>(0, (sum, i) => sum + (i.entry.size ?? 0));
      final hasFiles = selected.any((i) => !i.entry.folder);
      return [
        l10n.filesSelectedOf(tab.entries.length, selected.length),
        if (hasFiles) formatSize(bytes),
      ].join(' · ');
    }
    final hidden = tab.hiddenCount;
    return [
      l10n.filesItemCount(tab.entries.length),
      if (hidden > 0) l10n.filesHiddenCount(hidden),
      if (tab.searching)
        l10n.filesSearchingStill
      else if (tab.foundMore)
        l10n.filesFoundMore
      else if (tab.filter.isNotEmpty)
        l10n.filesFiltered,
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final operations = state.workspace.operations;
    final readOnly =
        !tab.place.trash &&
        !tab.source.can(FileCapability.write) &&
        !tab.source.can(FileCapability.createFolder);
    final inset = MediaQuery.paddingOf(context).bottom;
    return Container(
      // As tall as the selection bar that takes its place on a phone.
      height: grownForText(context, compact ? barHeight : 28) + inset,
      padding: EdgeInsets.fromLTRB(12, 0, 12, inset),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: palette.hairline)),
      ),
      child: Row(
        spacing: 10,
        children: [
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Text(
                tab.loaded ? _summary() : '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, color: palette.secondaryText),
              ),
            ),
          ),
          if (readOnly)
            Flexible(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 4,
                  children: [
                    Icon(
                      LucideIcons.lock,
                      size: 12,
                      color: palette.secondaryText,
                    ),
                    Flexible(
                      child: Text(
                        context.filesL10n.filesReadOnly,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: palette.secondaryText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (operations.isNotEmpty)
            Flexible(
              // Its panel opens from its end, so it has to be at the bar's.
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: OperationsChip(state: state, operations: operations),
              ),
            ),
        ],
      ),
    );
  }
}

/// The height of the bar under the folder on a phone, with or without a
/// selection.
const barHeight = 40.0;
