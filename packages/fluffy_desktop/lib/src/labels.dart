import 'package:fluffy_window_manager/fluffy_window_manager.dart';

import 'l10n.dart';
import 'preferences.dart';

/// The names a person reads for the lower packages' data, which keep ids
/// and enums only. Each is looked up when it shows, in the language on
/// screen.
extension ShortcutProfileLabel on ShortcutProfile {
  String get label => switch (this) {
    ShortcutProfile.standard => desktopL10n().shortcutsProfileStandard,
    ShortcutProfile.navigation => desktopL10n().shortcutsProfileNavigation,
  };
}

extension DesktopIconSizeLabel on DesktopIconSize {
  String get label => switch (this) {
    DesktopIconSize.small => desktopL10n().desktopIconsSmall,
    DesktopIconSize.medium => desktopL10n().desktopIconsMedium,
    DesktopIconSize.large => desktopL10n().desktopIconsLarge,
  };
}

extension DesktopWidgetKindLabel on DesktopWidgetKind {
  String get label => switch (this) {
    DesktopWidgetKind.media => desktopL10n().widgetMediaControls,
    DesktopWidgetKind.clock => desktopL10n().widgetClock,
    DesktopWidgetKind.calendar => desktopL10n().widgetCalendar,
    DesktopWidgetKind.battery => desktopL10n().widgetBattery,
  };
}

extension DesktopCommandLabel on DesktopCommand {
  /// The command's name, such as Snap left.
  String get label => labelIn(desktopL10n());

  /// The command's name in [l10n]'s language.
  String labelIn(DesktopLocalizations l10n) {
    return switch (this) {
      DesktopCommand.launcher => l10n.shortcutsShowLauncher,
      DesktopCommand.notifications => l10n.shortcutsShowNotifications,
      DesktopCommand.clipboard => l10n.clipboardHistory,
      DesktopCommand.screenshot => l10n.shortcutsScreenshot,
      DesktopCommand.cycle => l10n.shortcutsNextWindow,
      DesktopCommand.previous => l10n.shortcutsPreviousWindow,
      DesktopCommand.close => l10n.shortcutsCloseWindow,
      DesktopCommand.minimize => l10n.shortcutsMinimizeWindow,
      DesktopCommand.maximize => l10n.shortcutsToggleMaximize,
      DesktopCommand.restore => l10n.shortcutsRestoreWindow,
      DesktopCommand.left => l10n.shortcutsSnapLeft,
      DesktopCommand.right => l10n.shortcutsSnapRight,
      DesktopCommand.topLeft => l10n.shortcutsSnapTopLeft,
      DesktopCommand.topRight => l10n.shortcutsSnapTopRight,
      DesktopCommand.bottomLeft => l10n.shortcutsSnapBottomLeft,
      DesktopCommand.bottomRight => l10n.shortcutsSnapBottomRight,
      DesktopCommand.leftThird => l10n.snapLeftThird,
      DesktopCommand.middleThird => l10n.snapMiddleThird,
      DesktopCommand.rightThird => l10n.snapRightThird,
      DesktopCommand.settings => l10n.shortcutsOpenSettings,
      DesktopCommand.previousDesktop => l10n.shortcutsPreviousDesktop,
      DesktopCommand.nextDesktop => l10n.shortcutsNextDesktop,
      DesktopCommand.moveToPreviousDesktop =>
        l10n.shortcutsMoveToPreviousDesktop,
      DesktopCommand.moveToNextDesktop => l10n.shortcutsMoveToNextDesktop,
      DesktopCommand.overview => l10n.shortcutsShowOverview,
      DesktopCommand.desktop1 ||
      DesktopCommand.desktop2 ||
      DesktopCommand.desktop3 ||
      DesktopCommand.desktop4 ||
      DesktopCommand.desktop5 ||
      DesktopCommand.desktop6 ||
      DesktopCommand.desktop7 ||
      DesktopCommand.desktop8 ||
      DesktopCommand.desktop9 => l10n.desktopNumber((desktopIndex ?? 0) + 1),
    };
  }
}

extension DesktopKeymapLabel on DesktopKeymap {
  /// [command]'s shortcut as a person reads it, or Unassigned.
  String keysOf(DesktopCommand command) =>
      label(command) ?? desktopL10n().shortcutsUnassigned;
}

extension ShortcutOwnerName on ShortcutOwner {
  /// The command that has a chord: a desktop command's name, or an app's
  /// command with its app, such as `Files: New tab`.
  String get name => switch (this) {
    DesktopOwner(:final command) => command.label,
    AppOwner(:final app, :final command) => desktopL10n().shortcutsAppCommand(
      app.title,
      command.label,
    ),
  };
}

extension ShortcutProblemMessage on ShortcutProblem {
  /// Why a chord can't be the shortcut, as a sentence. A command of
  /// [within], the app whose shortcut is being edited, is named without
  /// its app.
  String message({AppShortcuts? within}) => switch (this) {
    ReservedChord() => desktopL10n().shortcutsReserved,
    TakenChord(owner: AppOwner(:final app, :final command))
        when app.id == within?.id =>
      desktopL10n().shortcutsTakenBy(command.label),
    TakenChord(:final owner) => desktopL10n().shortcutsTakenBy(owner.name),
  };
}

/// Where a desktop command sits on the Shortcuts page.
enum ShortcutSection {
  desktop,
  windows,
  snap,
  desktops;

  String get label => switch (this) {
    desktop => desktopL10n().shortcutsSectionDesktop,
    windows => desktopL10n().shortcutsSectionWindows,
    snap => desktopL10n().shortcutsSectionSnap,
    desktops => desktopL10n().shortcutsSectionDesktops,
  };

  /// The commands in this section, in the order they show.
  List<DesktopCommand> get commands => [
    for (final command in DesktopCommand.values)
      if (command.section == this) command,
  ];
}

extension DesktopCommandSection on DesktopCommand {
  ShortcutSection get section => switch (this) {
    DesktopCommand.launcher ||
    DesktopCommand.notifications ||
    DesktopCommand.clipboard ||
    DesktopCommand.screenshot ||
    DesktopCommand.settings => ShortcutSection.desktop,
    DesktopCommand.cycle ||
    DesktopCommand.previous ||
    DesktopCommand.close ||
    DesktopCommand.minimize ||
    DesktopCommand.maximize ||
    DesktopCommand.restore => ShortcutSection.windows,
    DesktopCommand.left ||
    DesktopCommand.right ||
    DesktopCommand.topLeft ||
    DesktopCommand.topRight ||
    DesktopCommand.bottomLeft ||
    DesktopCommand.bottomRight ||
    DesktopCommand.leftThird ||
    DesktopCommand.middleThird ||
    DesktopCommand.rightThird => ShortcutSection.snap,
    DesktopCommand.previousDesktop ||
    DesktopCommand.nextDesktop ||
    DesktopCommand.moveToPreviousDesktop ||
    DesktopCommand.moveToNextDesktop ||
    DesktopCommand.overview ||
    DesktopCommand.desktop1 ||
    DesktopCommand.desktop2 ||
    DesktopCommand.desktop3 ||
    DesktopCommand.desktop4 ||
    DesktopCommand.desktop5 ||
    DesktopCommand.desktop6 ||
    DesktopCommand.desktop7 ||
    DesktopCommand.desktop8 ||
    DesktopCommand.desktop9 => ShortcutSection.desktops,
  };
}
