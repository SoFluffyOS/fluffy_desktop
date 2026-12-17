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
    final compact = MediaQuery.sizeOf(context).width < 540;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (session is PairedSession) ...[
          if (connected)
            DesktopMenuButton(
              label: 'Demo controls',
              icon: LucideIcons.slidersHorizontal,
              entries: () => [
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
          if (compact && widget._paired)
            DesktopIconButton(
              label: 'Switch to Otter',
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
        else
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
    iconBuilder: _session.icon,
    systemTrayBuilder: _tray,
    accessBuilder: switch (_session) {
      final PairedSession session => (context, _) => _ConnectionCard(
        reconnect: session.toggleConnection,
      ),
      _ => null,
    },
  );
}

class _ConnectionCard extends StatelessWidget {
  const _ConnectionCard({required this.reconnect});
  final VoidCallback reconnect;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: GlassPanel(
      child: SingleChildScrollView(
        primary: false,
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(LucideIcons.unlink, size: 34, color: context.palette.primary),
            const SizedBox(height: 12),
            const Text(
              'Disconnected',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            const Text(
              'Pixel 9  ·  Simulated device',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),
            Button(
              variant: ButtonVariant.primary,
              onPressed: reconnect,
              label: 'Reconnect',
            ),
          ],
        ),
      ),
    ),
  );
}
