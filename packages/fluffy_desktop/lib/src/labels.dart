import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';

import 'l10n.dart';

/// The names a person reads for the lower packages' data, which keep ids
/// and enums only. Each is looked up when it shows, in the language on
/// screen.
extension ShortcutProfileLabel on ShortcutProfile {
  String get label => switch (this) {
    ShortcutProfile.standard => desktopL10n().shortcutsProfileStandard,
    ShortcutProfile.navigation => desktopL10n().shortcutsProfileNavigation,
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
      DesktopCommand.settings => l10n.shortcutsOpenSettings,
      DesktopCommand.previousDesktop => l10n.shortcutsPreviousDesktop,
      DesktopCommand.nextDesktop => l10n.shortcutsNextDesktop,
      DesktopCommand.moveToPreviousDesktop =>
        l10n.shortcutsMoveToPreviousDesktop,
      DesktopCommand.moveToNextDesktop => l10n.shortcutsMoveToNextDesktop,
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

extension BatteryLabel on BatteryStatus {
  /// What the battery is doing, such as Charging over USB.
  String get description {
    final l10n = desktopL10n();
    return switch (power) {
      PowerSource.battery => l10n.batteryOnBattery,
      PowerSource.charger => l10n.batteryCharging,
      PowerSource.usb => l10n.batteryChargingUsb,
      PowerSource.wireless => l10n.batteryChargingWireless,
    };
  }
}

/// [age] as a notification list shows it: now, 4 min, 2 h, Yesterday, 3 d.
String notificationAgeLabel(NotificationAge age) {
  final l10n = desktopL10n();
  return switch (age.unit) {
    AgeUnit.now => l10n.notificationAgeNow,
    AgeUnit.minutes => l10n.notificationAgeMinutes(age.amount),
    AgeUnit.hours => l10n.notificationAgeHours(age.amount),
    AgeUnit.yesterday => l10n.notificationAgeYesterday,
    AgeUnit.days => l10n.notificationAgeDays(age.amount),
  };
}
