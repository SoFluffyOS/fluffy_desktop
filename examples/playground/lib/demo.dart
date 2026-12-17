import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'sessions.dart';

/// Either demo can also be mounted alone in a [DesktopApp].
class DemoHost extends StatefulWidget {
  const DemoHost.local({super.key, this.visible = true, this.onSwitch})
    : _paired = false;
  const DemoHost.paired({super.key, this.visible = true, this.onSwitch})
    : _paired = true;

  final bool _paired;
  final bool visible;
  final VoidCallback? onSwitch;

  @override
  State<DemoHost> createState() => _DemoHostState();
}

class _DemoHostState extends State<DemoHost> {
  late DemoSession _session;
  final _pictures = MemoryWallpaperStore();

  DemoSession _create() => widget._paired ? PairedSession() : LocalSession();

  @override
  void initState() {
    super.initState();
    _session = _create();
  }

  @override
  void didUpdateWidget(DemoHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget._paired != oldWidget._paired) {
      _session.dispose();
      _session = _create();
    }
  }

  @override
  void dispose() {
    _session.dispose();
    super.dispose();
  }

  Widget _tray(BuildContext context) {
    final session = _session;
    final connected = session.desktop.access == Access.available;
    // Down the side of the screen the controls stack, with no labels.
    final side = DockTray.of(context)?.axis == Axis.vertical;
    final compact = side || MediaQuery.sizeOf(context).width < 540;
    return Flex(
      direction: side ? Axis.vertical : Axis.horizontal,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (session is PairedSession) ...[
          if (connected)
            DesktopMenuButton(
              label: 'Demo controls',
              icon: LucideIcons.slidersHorizontal,
              entries: () => [
                MenuEntry(
                  label: 'Send a notification',
                  onSelected: session.sendNotification,
                ),
                for (final (scenario, label) in const [
                  (DemoScenario.denied, 'Deny file access'),
                  (DemoScenario.failedList, 'Fail a folder request'),
                  (DemoScenario.failedLaunch, 'Fail viewer launch'),
                ])
                  MenuEntry(
                    label: label,
                    onSelected: () => session.simulate(scenario),
                  ),
              ],
            ),
          DesktopIconButton(
            label: connected ? 'Disconnect' : 'Reconnect',
            icon: connected ? LucideIcons.link : LucideIcons.unlink,
            onPressed: session.toggleConnection,
          ),
        ],
        if (widget.onSwitch != null)
          if (compact && (widget._paired || side))
            DesktopIconButton(
              label: widget._paired ? 'Switch to Otter' : 'Switch to Ferret',
              icon: LucideIcons.arrowLeftRight,
              onPressed: widget.onSwitch,
            )
          else
            DesktopButton(
              tooltip: widget._paired ? 'Switch to Otter' : 'Switch to Ferret',
              onPressed: widget.onSwitch,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  const Icon(LucideIcons.arrowLeftRight, size: 18),
                  Text(
                    session.name,
                    // The action names the button.
                    semanticsLabel: '',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            )
        else if (!side)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(session.name),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => FluffyDesktop(
    controller: _session.desktop,
    onReady: (_) => _session.start(),
    visible: widget.visible,
    preferences: _session.preferences,
    settingsId: settings,
    // A picture set from Files lasts until the page reloads.
    wallpaperStore: _pictures,
    iconBuilder: _session.icon,
    systemTrayBuilder: _tray,
    notifications: _session.notifications,
    system: _session.system,
    accessBuilder: switch (_session) {
      final PairedSession session => (context, _) => ValueListenableBuilder(
        valueListenable: session.connecting,
        builder: (context, connecting, _) => connecting
            ? const _SettingUp()
            : _ConnectionCard(
                reconnect: session.toggleConnection,
                close: widget.onSwitch,
              ),
      ),
      _ => null,
    },
  );
}

/// The design's wording for a phone that went away.
class _ConnectionCard extends StatelessWidget {
  const _ConnectionCard({required this.reconnect, this.close});
  final VoidCallback reconnect;

  /// Returns to the other host when the playground has one.
  final VoidCallback? close;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 380),
      child: GlassPanel(
        child: SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                LucideIcons.unplug,
                size: 26,
                color: Color(0xffe8a23a),
              ),
              const SizedBox(height: 12),
              const Text(
                "Pixel 9 isn't connected anymore",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                'Its apps are back on the phone. This connection is simulated.',
                style: TextStyle(color: context.palette.secondaryText),
              ),
              const SizedBox(height: 18),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (close != null)
                    Button(
                      variant: ButtonVariant.secondary,
                      onPressed: close,
                      label: 'Close',
                    ),
                  Button(
                    variant: ButtonVariant.primary,
                    onPressed: reconnect,
                    label: 'Reconnect',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _SettingUp extends StatelessWidget {
  const _SettingUp();

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FluffySpinner(size: 30),
        SizedBox(height: 16),
        Text(
          "Setting up Pixel 9's desktop…",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ],
    ),
  );
}
