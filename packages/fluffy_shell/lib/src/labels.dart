import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'l10n.dart';

extension BatteryLabel on BatteryStatus {
  /// What the battery is doing, such as Charging over USB.
  String get description {
    final l10n = shellL10n();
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
  final l10n = shellL10n();
  return switch (age.unit) {
    AgeUnit.now => l10n.notificationAgeNow,
    AgeUnit.minutes => l10n.notificationAgeMinutes(age.amount),
    AgeUnit.hours => l10n.notificationAgeHours(age.amount),
    AgeUnit.yesterday => l10n.notificationAgeYesterday,
    AgeUnit.days => l10n.notificationAgeDays(age.amount),
  };
}

/// The battery's icon for [battery]: charging, or how full it is.
IconData batteryIcon(BatteryStatus battery) => battery.charging
    ? LucideIcons.batteryCharging
    : battery.level >= 75
    ? LucideIcons.batteryFull
    : battery.level >= 40
    ? LucideIcons.batteryMedium
    : battery.level >= 15
    ? LucideIcons.batteryLow
    : LucideIcons.batteryWarning;
