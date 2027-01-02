part of 'fluffy_desktop.dart';

/// The shell's dock, fed from the desktop's apps, windows and preferences.
Widget _dock(
  _DesktopState shell, {
  required bool docked,
  required DockMetrics metrics,
  required DockEdge edge,
}) {
  final prefs = shell.preferences;
  final available = shell.available;
  final applications = available
      ? shell.controller.provider.applications.toList()
      : <Application>[];
  final windows = <AppId, List<DesktopWindow>>{};
  final active = shell.controller.active;
  for (final window in shell.controller.windows) {
    // A dialog is at its window's icon.
    if (window.owner == null) (windows[window.app.id] ??= []).add(window);
  }
  for (final group in windows.values) {
    group.sort((a, b) => a.id.value.compareTo(b.id.value));
  }
  bool pinned(Application app) =>
      app.docked && prefs.isPinned(app.id, byDefault: app.pinnedByDefault);
  List<DockEntry<WindowId>> entries(Iterable<Application> apps) => [
    for (final app in apps)
      if (windows[app.id] case final open?)
        for (final window in open)
          DockEntry(
            app: app,
            window: window.id,
            number: window.number,
            active: window.active || (active?.belongsTo(window) ?? false),
            minimized: window.minimized,
            multiple: open.length > 1,
          )
      else
        DockEntry(app: app),
  ];

  return Dock<WindowId>(
    pinned: entries(prefs.inDockOrder(applications.where(pinned))),
    running: entries(
      applications.where(
        (app) => app.docked && !pinned(app) && windows.containsKey(app.id),
      ),
    ),
    appIcon: shell.icon,
    onPress: (entry) {
      final id = entry.window;
      if (id == null) {
        shell.launch(entry.app.id);
      } else if (entry.active && !shell._launcher) {
        shell.controller.minimize(id);
      } else {
        shell.selectWindow(id);
      }
    },
    onMenu: (context, entry, point) {
      final id = entry.window;
      final window = id == null ? null : shell.controller.getWindow(id);
      if (window == null) {
        _appMenu(context, shell, entry.app, point);
      } else {
        _windowMenu(context, shell, window, point, dock: true);
      }
    },
    onReorder: available ? prefs.orderDock : null,
    metrics: metrics,
    edge: edge,
    docked: docked,
    dockedStyle: prefs.dockedStyle,
    magnify: prefs.dockMagnify,
    indicator: prefs.indicator,
    glass: prefs.translucent,
    onLauncher: available ? shell.toggleLauncher : null,
    launcherOpen: shell._launcher,
    launcherKeys: _keys(shell, DesktopCommand.launcher),
    notifications: available ? shell.widget.notifications : null,
    onNotifications: shell.toggleNotifications,
    notificationsKeys: _keys(shell, DesktopCommand.notifications),
    notificationsOpen: shell._notifications,
    system: shell.widget.system,
    sound: shell.widget.sound,
    onSettings: switch (shell.widget.settingsId) {
      final settings? => () => shell.launch(settings),
      null => null,
    },
    settingsOpen: shell.controller.windows.any(
      (window) => window.app.id == shell.widget.settingsId,
    ),
    settingsKeys: _keys(shell, DesktopCommand.settings),
    showClock: shell.widget.showClock && prefs.showClock,
    tray: shell.widget.systemTrayBuilder,
    status: available && shell.controller.desktops > 1
        ? (button) => [
            _DesktopsButton(
              shell: shell,
              size: button.size,
              iconSize: button.iconSize,
              radius: button.radius,
            ),
          ]
        : null,
    onHide: shell._revealed ? shell._hideDock : null,
    measureIn: shell._desk,
    onFloatingBounds: shell._measureDock,
  );
}

/// [command]'s keys as a tooltip shows them, such as `Ctrl+Shift+L`.
String? _keys(_DesktopState shell, DesktopCommand command) =>
    shell.shortcuts.label(command)?.replaceAll(' + ', '+');
