import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../browser/browser_tab.dart';
import '../browser/file_actions.dart';
import '../browser/file_browser.dart';
import '../common/formatting.dart';
import '../l10n.dart';
import '../workspace/view_settings.dart';

/// The actions for the selection, or for the folder when nothing is
/// selected. Labels drop away when space is short.
class FilesToolbar extends StatelessWidget {
  const FilesToolbar({
    super.key,
    required this.state,
    required this.tab,
    required this.compact,
  });

  final FileBrowserState state;
  final BrowserTab tab;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.filesL10n;
    final selected = tab.selection.isNotEmpty;
    final List<FileAction> actions;
    if (!state.workspace.status(tab.source.id).ready) {
      actions = const [];
    } else if (selected && !compact) {
      // On a phone the bar under the folder has the selection's actions.
      actions = state
          .itemActions(tab)
          .where((a) => a.run != null && a.children.isEmpty)
          .toList();
    } else if (tab.place.trash) {
      actions = state.folderActions(tab).take(1).toList();
    } else {
      final all = state.folderActions(tab);
      actions = all
          .where(
            (a) =>
                a.run != null &&
                const {
                  FileActionId.newFolder,
                  FileActionId.paste,
                  FileActionId.undo,
                }.contains(a.id),
          )
          .toList();
    }
    return SizedBox(
      height: grownForText(context, 40),
      child: Row(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, box) => ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [
                  // A phone scrolls its icons; a desktop shows the actions
                  // that fit whole, and the rest wait in More actions.
                  for (final action
                      in compact
                          ? actions
                          : _fitting(context, actions, box.maxWidth - 16))
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 2),
                        child: DesktopButton(
                          onPressed: action.run,
                          tooltip: switch (action.shortcut) {
                            final keys? => l10n.withKeys(action.label, keys),
                            null => action.label,
                          },
                          semanticLabel: action.label,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 6,
                            children: [
                              Icon(
                                action.icon,
                                size: 16,
                                color: palette.secondaryText,
                              ),
                              if (!compact)
                                Text(
                                  action.label,
                                  semanticsLabel: '',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: palette.onSurface,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (selected && !compact)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: DesktopIconButton(
                label: l10n.filesMoreActions,
                icon: LucideIcons.ellipsis,
                color: palette.secondaryText,
                size: 32,
                onPressed: () {
                  final box = context.findRenderObject()! as RenderBox;
                  unawaited(
                    state.showMenu(
                      box.localToGlobal(
                        Offset(box.size.width - 40, box.size.height),
                      ),
                      state.itemActions(tab),
                      l10n.filesActions,
                    ),
                  );
                },
              ),
            ),
          if (!tab.place.trash) ...[
            _menuButton(
              context,
              tooltip: l10n.filesSort,
              icon: tab.settings.ascending
                  ? LucideIcons.arrowDownAZ
                  : LucideIcons.arrowUpAZ,
              text: compact
                  ? null
                  : switch (tab.settings.sort) {
                      FileSort.name => l10n.filesName,
                      FileSort.modified => l10n.filesDateModified,
                      FileSort.size => l10n.filesSize,
                      FileSort.kind => l10n.filesType,
                    },
              actions: () => state
                  .folderActions(tab)
                  .where((a) => a.id == FileActionId.sort)
                  .toList(),
            ),
            _menuButton(
              context,
              tooltip: l10n.filesView,
              icon: switch (tab.settings.view) {
                FileView.list => LucideIcons.list,
                FileView.grid => LucideIcons.layoutGrid,
                FileView.details => LucideIcons.table,
              },
              actions: () {
                final all = state.folderActions(tab);
                return [
                  ...all.where((a) => a.id == FileActionId.view),
                  ...all.where((a) => a.id == FileActionId.hidden),
                ];
              },
            ),
            const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }

  Widget _menuButton(
    BuildContext context, {
    required String tooltip,
    required IconData icon,
    required List<FileAction> Function() actions,
    String? text,
  }) {
    final palette = context.palette;
    return Builder(
      builder: (context) => DesktopButton(
        tooltip: tooltip,
        semanticLabel: text == null
            ? tooltip
            : context.filesL10n.filesMenuValue(tooltip, text),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        onPressed: () {
          final box = context.findRenderObject()! as RenderBox;
          unawaited(
            state.showMenu(
              box.localToGlobal(Offset(0, box.size.height)),
              actions(),
              tooltip,
            ),
          );
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            Icon(icon, size: 16, color: palette.secondaryText),
            if (text != null)
              Text(
                text,
                semanticsLabel: '',
                style: TextStyle(fontSize: 13, color: palette.onSurface),
              ),
            Icon(
              LucideIcons.chevronDown,
              size: 12,
              color: palette.secondaryText,
            ),
          ],
        ),
      ),
    );
  }
}

/// The leading [actions] whose labelled buttons fit in [width].
List<FileAction> _fitting(
  BuildContext context,
  List<FileAction> actions,
  double width,
) {
  final style = DefaultTextStyle.of(context).style
      .merge(const TextStyle(fontSize: 13));
  final scaler = MediaQuery.textScalerOf(context);
  final shown = <FileAction>[];
  var used = 0.0;
  for (final action in actions) {
    final label = TextPainter(
      text: TextSpan(text: action.label, style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    // Padding, icon, gap, label, and the space after the button.
    used += 8 + 16 + 6 + label.width + 8 + 2;
    label.dispose();
    if (used > width) break;
    shown.add(action);
  }
  return shown;
}
