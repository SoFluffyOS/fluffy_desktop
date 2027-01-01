import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/widgets.dart';

import 'l10n.dart';
import 'labels.dart';

/// The desktop's commands as one menu for a Mac's menu bar, in the sections
/// the Shortcuts page has, each with its keys. Choosing one runs it as its
/// keys do.
///
/// The switcher's items have no keys here: held, those keys step through
/// windows until they go up, which a menu's keys can't do.
PlatformMenu desktopPlatformMenu({
  required DesktopController controller,
  required DesktopKeymap keymap,
  bool notifications = true,
  bool clipboard = false,
  bool snap = true,
}) => PlatformMenu(
  label: desktopL10n().desktop,
  menus: [
    for (final section in ShortcutSection.values)
      PlatformMenuItemGroup(
        members: [
          for (final command in section.commands)
            if ((notifications || command != DesktopCommand.notifications) &&
                (clipboard || command != DesktopCommand.clipboard) &&
                (snap || !command.isSnap))
              PlatformMenuItem(
                label: command.label,
                shortcut: switch ((command, keymap.binding(command))) {
                  (DesktopCommand.cycle || DesktopCommand.previous, _) => null,
                  (_, final chord?) => KeyChords.activator(chord),
                  (_, null) => null,
                },
                onSelected: () => controller.runCommand(command),
              ),
        ],
      ),
  ],
);
