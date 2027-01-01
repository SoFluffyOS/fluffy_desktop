import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../browser/browser_tab.dart';
import '../browser/file_actions.dart';
import '../browser/file_browser.dart';
import '../common/formatting.dart';
import '../l10n.dart';
import '../status/status_bar.dart';

/// On a phone, the actions for a touch selection sit at the bottom.
class SelectionBar extends StatelessWidget {
  const SelectionBar({super.key, required this.state, required this.tab});

  final FileBrowserState state;
  final BrowserTab tab;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.filesL10n;
    final actions = state.itemActions(tab).where((a) => a.run != null).toList();
    final trash = actions.any((a) => a.id == FileActionId.trash);
    final quick = {
      // One file has Open and Rename here; several have room for Share.
      if (tab.selection.length > 1) FileActionId.share,
      FileActionId.cut,
      FileActionId.copy,
      FileActionId.rename,
      FileActionId.trash,
      FileActionId.restore,
      if (!trash) FileActionId.deleteForever,
      FileActionId.open,
    };
    final shown = actions.where((a) => quick.contains(a.id)).take(4).toList();
    final inset = MediaQuery.paddingOf(context).bottom;
    Widget button(
      String label,
      IconData icon,
      VoidCallback? run,
      Color color,
    ) => DesktopIconButton(
      label: label,
      icon: icon,
      color: color,
      size: barHeight - 4,
      iconSize: 18,
      onPressed: run,
    );
    return Container(
      // The status bar's height, so selecting never moves the items.
      height: grownForText(context, barHeight) + inset,
      decoration: BoxDecoration(
        color: palette.raised,
        border: Border(top: BorderSide(color: palette.hairline)),
      ),
      padding: EdgeInsets.fromLTRB(4, 0, 4, inset),
      child: Row(
        children: [
          button(
            l10n.filesClearSelection,
            LucideIcons.x,
            tab.clearSelection,
            palette.secondaryText,
          ),
          Expanded(
            child: Text(
              l10n.filesSelected(tab.selection.length),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          for (final action in shown)
            button(action.label, action.icon, action.run, palette.onSurface),
          button(l10n.filesMoreActions, LucideIcons.ellipsis, () {
            final box = context.findRenderObject()! as RenderBox;
            unawaited(
              state.showMenu(
                box.localToGlobal(Offset(box.size.width - 40, 0)),
                actions,
                l10n.filesActions,
              ),
            );
          }, palette.onSurface),
        ],
      ),
    );
  }
}
