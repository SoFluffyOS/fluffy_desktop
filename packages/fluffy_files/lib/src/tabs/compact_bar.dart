import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../browser/browser_tab.dart';
import '../browser/file_browser.dart';
import '../common/formatting.dart';
import '../l10n.dart';
import 'tab_titles.dart';

/// On a phone: the sidebar button, the folder title and a tab button that
/// shows the count and lists the tabs.
class CompactBar extends StatelessWidget {
  const CompactBar({super.key, required this.state, required this.tab});

  final FileBrowserState state;
  final BrowserTab tab;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final tabs = state.tabs;
    final titles = tabTitles(tabs);
    return Container(
      height: grownForText(context, 48),
      color: palette.titleBar.withValues(alpha: .5),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          DesktopIconButton(
            label: context.filesL10n.filesPlaces,
            icon: LucideIcons.panelLeft,
            color: palette.onSurface,
            onPressed: () => state.update(() => state.drawer = true),
          ),
          Expanded(
            child: Text(
              titles[state.activeIndex],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          DesktopButton(
            tooltip: context.filesL10n.filesTabs,
            semanticLabel: context.filesL10n.filesTabCount(tabs.length),
            padding: const EdgeInsets.all(8),
            onPressed: () {
              final box = context.findRenderObject()! as RenderBox;
              unawaited(
                showDesktopMenu(
                  context,
                  position: box.localToGlobal(
                    Offset(box.size.width - 200, box.size.height),
                  ),
                  label: context.filesL10n.filesTabs,
                  entries: [
                    for (var i = 0; i < tabs.length; i++)
                      MenuEntry(
                        label: titles[i],
                        icon: i == state.activeIndex
                            ? LucideIcons.check
                            : LucideIcons.folder,
                        onSelected: () => state.selectTab(i),
                      ),
                    MenuEntry(
                      label: context.filesL10n.filesNewTab,
                      icon: LucideIcons.plus,
                      startsGroup: true,
                      onSelected: () => state.openTab(tab.place),
                    ),
                    MenuEntry(
                      label: context.filesL10n.filesCloseThisTab,
                      icon: LucideIcons.x,
                      onSelected: () => state.closeTab(tab),
                    ),
                    if (state.closedTabs.isNotEmpty)
                      MenuEntry(
                        label: context.filesL10n.filesReopenTab,
                        icon: LucideIcons.undo2,
                        onSelected: state.reopenTab,
                      ),
                  ],
                ),
              );
            },
            child: Container(
              constraints: const BoxConstraints(minWidth: 26),
              height: 26,
              alignment: Alignment.center,
              decoration: roundedDecoration(
                BorderRadius.circular(7),
                side: BorderSide(color: palette.onSurface, width: 1.6),
              ),
              child: Text(
                '${tabs.length}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
