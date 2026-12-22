import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../browser/browser_tab.dart';
import '../browser/file_browser.dart';
import '../browser/shortcuts.dart';
import '../common/formatting.dart';
import '../l10n.dart';
import 'breadcrumbs.dart';
import 'path_field.dart';
import '../browser/file_keys.dart';

class NavigationBar extends StatelessWidget {
  const NavigationBar({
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
    Widget button(String label, IconData icon, VoidCallback? action) =>
        DesktopIconButton(
          label: label,
          icon: icon,
          onPressed: action,
          color: palette.secondaryText,
          size: compact ? 36 : 32,
        );
    if (state.filtering) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(8, 6, 6, 6),
        child: Row(
          children: [
            Expanded(
              // The path bar's height, so opening the filter moves nothing.
              child: SizedBox(
                height: grownForText(context, 34),
                child: DesktopSearch(
                  controller: state.filterText,
                  focusNode: state.filterFocus,
                  hint: context.filesL10n.filesFilterNamed(tab.title),
                  radius: 9,
                ),
              ),
            ),
            const SizedBox(width: 4),
            button(
              context.filesL10n.filesCloseFilter,
              LucideIcons.x,
              state.toggleFilter,
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 6, 6, 6),
      child: Row(
        children: [
          if (!compact)
            ListenableBuilder(
              listenable: state.panes,
              builder: (context, _) => button(
                state.panes.isVisible('sidebar')
                    ? context.filesL10n.filesHideSidebar
                    : context.filesL10n.filesShowSidebar,
                LucideIcons.panelLeft,
                () => state.panes.toggle('sidebar'),
              ),
            ),
          button(
            state.withShortcut(context.filesL10n.filesBack, FileShortcuts.back),
            LucideIcons.arrowLeft,
            tab.canBack ? tab.back : null,
          ),
          if (!compact || tab.canForward)
            button(
              state.withShortcut(
                context.filesL10n.filesForward,
                FileShortcuts.forward,
              ),
              LucideIcons.arrowRight,
              tab.canForward ? tab.forward : null,
            ),
          button(
            state.withShortcut(
              context.filesL10n.filesUpOneLevel,
              FileShortcuts.up,
            ),
            LucideIcons.arrowUp,
            tab.canUp ? tab.up : null,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: state.editingPath
                ? PathField(state: state, tab: tab)
                : Breadcrumbs(state: state, tab: tab),
          ),
          const SizedBox(width: 4),
          if (!tab.place.trash)
            button(
              state.withShortcut(
                context.filesL10n.filesFilterFolder,
                FileShortcuts.filter,
              ),
              LucideIcons.search,
              state.toggleFilter,
            ),
        ],
      ),
    );
  }
}
