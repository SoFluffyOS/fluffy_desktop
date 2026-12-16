import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:material_ui/material_ui.dart';

import 'sessions.dart';

/// Either demo can also be mounted alone in a bounded MaterialApp.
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
            PopupMenuButton<DemoScenario>(
              tooltip: 'Demo controls',
              onSelected: session.simulate,
              icon: const Icon(Icons.tune_rounded, size: 19),
              itemBuilder: (_) => const [
                PopupMenuItem(
                  enabled: false,
                  child: Text('Simulate a problem'),
                ),
                PopupMenuItem(
                  value: DemoScenario.denied,
                  child: Text('Deny file access'),
                ),
                PopupMenuItem(
                  value: DemoScenario.failedList,
                  child: Text('Fail a folder request'),
                ),
                PopupMenuItem(
                  value: DemoScenario.failedLaunch,
                  child: Text('Fail viewer launch'),
                ),
              ],
            ),
          IconButton(
            tooltip: connected ? 'Disconnect' : 'Reconnect',
            onPressed: session.toggleConnection,
            icon: Icon(
              connected ? Icons.link_rounded : Icons.link_off_rounded,
              size: 20,
            ),
          ),
        ],
        if (widget.onSwitch != null)
          MergeSemantics(
            child: Tooltip(
              message: widget._paired ? 'Switch to Otter' : 'Switch to Ferret',
              child: compact && widget._paired
                  ? IconButton(
                      onPressed: widget.onSwitch,
                      icon: const Icon(Icons.swap_horiz_rounded),
                    )
                  : TextButton.icon(
                      onPressed: widget.onSwitch,
                      icon: const Icon(Icons.swap_horiz_rounded, size: 19),
                      label: Text(
                        session.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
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
            Icon(
              Icons.link_off_rounded,
              size: 34,
              color: Theme.of(context).colorScheme.primary,
            ),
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
            FilledButton(onPressed: reconnect, child: const Text('Reconnect')),
          ],
        ),
      ),
    ),
  );
}
