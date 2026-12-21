import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'l10n.dart';
import 'labels.dart';
import 'notifications.dart';
import 'sound.dart';

/// The dock's status, in one button: the bell with what's new, the sound,
/// and the battery. It opens the notification panel, which has them all.
/// The battery's level shows only when it runs low, or under the pointer.
class DockStatusPill extends StatefulWidget {
  const DockStatusPill({
    super.key,
    required this.notifications,
    required this.system,
    required this.sound,
    required this.open,
    required this.onPressed,
    required this.size,
    required this.iconSize,
    required this.radius,
    this.keys,
    this.vertical = false,
  });

  final NotificationProvider? notifications;
  final SystemStatus? system;
  final SoundOutput? sound;

  /// Whether the panel it opens shows.
  final bool open;
  final VoidCallback? onPressed;

  /// The dock's own buttons' height, icon size and corners.
  final double size, iconSize, radius;

  /// The keys that open it, for the tooltip.
  final String? keys;

  /// Its icons one under the other, down the side of the screen.
  final bool vertical;

  /// Below this, the battery's level always shows.
  static const lowBattery = 20;

  @override
  State<DockStatusPill> createState() => _DockStatusPillState();
}

class _DockStatusPillState extends State<DockStatusPill> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final listenables = <Listenable>[
      ?widget.notifications,
      ?widget.system,
      ?widget.sound,
    ];
    return ListenableBuilder(
      listenable: Listenable.merge(listenables),
      builder: (context, _) {
        final colors = context.palette;
        final provider = widget.notifications;
        // Ongoing ones are status, not news.
        final count =
            provider?.notifications.where((item) => !item.ongoing).length ?? 0;
        final label = count == 0
            ? shellL10n().notifications
            : shellL10n().notificationsNew(count);
        final battery = widget.system?.battery;
        final sound = widget.sound;
        final low =
            battery != null &&
            !battery.charging &&
            battery.level < DockStatusPill.lowBattery;
        final badge = widget.size < 36 ? 13.0 : 17.0;
        final icons = [
          if (provider != null)
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  provider.doNotDisturb ?? false
                      ? LucideIcons.bellOff
                      : LucideIcons.bell,
                  size: widget.iconSize,
                ),
                if (count > 0)
                  Positioned(
                    top: -badge / 2,
                    right: -badge / 2,
                    child: Container(
                      key: const ValueKey('status badge'),
                      constraints: BoxConstraints(minWidth: badge),
                      height: badge,
                      padding: EdgeInsets.symmetric(horizontal: badge / 4),
                      alignment: Alignment.center,
                      decoration: roundedDecoration(
                        BorderRadius.circular(9),
                        color: const Color(0xffd93a2f),
                        side: BorderSide(color: colors.surface, width: 1.5),
                      ),
                      child: Text(
                        count > 9 ? '9+' : '$count',
                        semanticsLabel: '',
                        style: TextStyle(
                          color: FluffyColors.white,
                          fontSize: badge < 17 ? 8 : 10,
                          height: 1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          if (sound != null)
            Icon(
              sound.playsHere == false || sound.volume == 0
                  ? LucideIcons.volumeX
                  : LucideIcons.volume2,
              size: widget.iconSize,
            ),
          if (battery != null)
            Flex(
              direction: widget.vertical ? Axis.vertical : Axis.horizontal,
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                Icon(
                  batteryIcon(battery),
                  size: widget.iconSize,
                  color: low ? colors.error : null,
                ),
                if ((low || _hover) && !widget.vertical)
                  Text(
                    shellL10n().batteryLevel(battery.level),
                    key: const ValueKey('status battery level'),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: low ? colors.error : null,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
              ],
            ),
        ];
        final batteryLabel = switch (battery) {
          final battery? => shellL10n().batteryLabel(
            battery.level,
            battery.description,
          ),
          null => null,
        };
        // Without notifications, it is the battery alone.
        final name = provider == null ? battery?.description : label;
        return MouseRegion(
          onEnter: (_) => setState(() => _hover = true),
          onExit: (_) => setState(() => _hover = false),
          child: Semantics(
            // What's new, then the battery, read as one control.
            label: [
              ?(provider == null ? null : label),
              ?batteryLabel,
            ].join('. '),
            button: provider != null,
            excludeSemantics: true,
            child: DesktopButton(
              tooltip: switch ((widget.keys, provider)) {
                (_, null) => name,
                (final keys?, _) => shellL10n().withKeys(label, keys),
                (null, _) => label,
              },
              semanticLabel: name,
              height: widget.vertical ? null : widget.size,
              width: widget.vertical ? widget.size : null,
              radius: widget.radius,
              padding: widget.vertical
                  ? EdgeInsets.symmetric(vertical: widget.size / 4)
                  : EdgeInsets.symmetric(horizontal: widget.size / 4),
              background: widget.open ? colors.selected : null,
              onPressed: provider == null ? null : widget.onPressed,
              child: Flex(
                direction: widget.vertical ? Axis.vertical : Axis.horizontal,
                mainAxisSize: MainAxisSize.min,
                spacing: widget.size / 4,
                children: icons,
              ),
            ),
          ),
        );
      },
    );
  }
}
