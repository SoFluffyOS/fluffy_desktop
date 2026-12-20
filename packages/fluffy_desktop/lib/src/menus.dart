part of '../fluffy_desktop.dart';

void _windowAction(
  DesktopController controller,
  DesktopWindow window,
  DesktopCommand action,
) {
  final id = window.id;
  switch (action) {
    case DesktopCommand.minimize:
      controller.minimize(id);
    case DesktopCommand.maximize:
      if (window.placement == Placement.maximized) {
        controller.restore(id);
      } else {
        controller.maximize(id);
      }
    case DesktopCommand.restore:
      controller.restore(id);
    case DesktopCommand.close:
      controller.requestClose(id);
    case DesktopCommand.left:
      controller.snap(id, left: true);
    case DesktopCommand.right:
      controller.snap(id, left: false);
    case DesktopCommand.topLeft:
      controller.place(id, Placement.topLeft);
    case DesktopCommand.topRight:
      controller.place(id, Placement.topRight);
    case DesktopCommand.bottomLeft:
      controller.place(id, Placement.bottomLeft);
    case DesktopCommand.bottomRight:
      controller.place(id, Placement.bottomRight);
    default:
      break;
  }
}

typedef _Item = ({
  String title,
  IconData icon,
  VoidCallback run,
  DesktopCommand? shortcut,
  String? keys,
});

/// A menu choice. Its [shortcut]'s keys show beside it, or [keys] for one
/// the keymap doesn't hold.
_Item _choice(
  String title,
  IconData icon,
  VoidCallback run, [
  DesktopCommand? shortcut,
  String? keys,
]) => (title: title, icon: icon, run: run, shortcut: shortcut, keys: keys);

Future<void> _showChoices(
  BuildContext context,
  _DesktopState shell,
  Offset point,
  String title,
  List<_Item?> choices,
) {
  final controller = shell.controller;
  final compact =
      MediaQuery.sizeOf(context).width < 360 ||
      MediaQuery.textScalerOf(context).scale(13) > 17;
  return showDesktopMenu(
    context,
    position: point,
    label: title,
    // A null choice starts a new group.
    entries: [
      for (final (index, item) in choices.indexed)
        if (item != null)
          MenuEntry(
            label: item.title,
            icon: item.icon,
            startsGroup: index > 0 && choices[index - 1] == null,
            shortcut: compact
                ? null
                : item.keys ??
                      (item.shortcut == null ||
                              shell.shortcuts.binding(item.shortcut!) == null
                          ? null
                          : shell.shortcuts
                                .label(item.shortcut!)!
                                .replaceAll(' + ', '+')),
            onSelected: item.run,
          ),
    ],
    canRun: () =>
        shell.mounted && controller == shell.controller && shell.available,
  );
}

_Item _pinChoice(_DesktopState shell, Application app) {
  final pinned = shell.preferences.isPinned(
    app.id,
    byDefault: app.pinnedByDefault,
  );
  return _choice(
    pinned ? desktopL10n().dockUnpin : desktopL10n().dockPin,
    pinned ? LucideIcons.pinOff : LucideIcons.pin,
    () => shell.preferences.pin(app.id, pinned: !pinned),
  );
}

/// Puts [app] on the wallpaper, or takes it off.
_Item _desktopIconChoice(_DesktopState shell, Application app) {
  final prefs = shell.preferences;
  if (prefs.onDesktop(app.id)) {
    return _choice(
      desktopL10n().desktopIconRemove,
      LucideIcons.squareMinus,
      () => prefs.removeDesktopIcon(app.id),
    );
  }
  return _choice(desktopL10n().desktopIconAdd, LucideIcons.squarePlus, () {
    prefs
      ..addDesktopIcon(
        app.id,
        rows: _DesktopIcons.rowsIn(shell._area.height, prefs.desktopIconSize),
      )
      ..showDesktopIcons = true;
  });
}

/// An icon on the wallpaper: open its app, or take it off.
void _desktopIconMenu(
  BuildContext context,
  _DesktopState shell,
  Application app,
  Offset point,
) {
  unawaited(
    _showChoices(context, shell, point, app.title, [
      _choice(
        app.multiple ? desktopL10n().appOpenNewWindow : desktopL10n().appOpen,
        LucideIcons.externalLink,
        () => shell.launch(app.id),
      ),
      null,
      _desktopIconChoice(shell, app),
    ]),
  );
}

void _appMenu(
  BuildContext context,
  _DesktopState shell,
  Application app,
  Offset point,
) {
  unawaited(
    _showChoices(context, shell, point, app.title, [
      _choice(
        app.multiple ? desktopL10n().appOpenNewWindow : desktopL10n().appOpen,
        LucideIcons.externalLink,
        () => shell.launch(app.id),
      ),
      if (app.listed && app.docked) _pinChoice(shell, app),
      if (app.listed) _desktopIconChoice(shell, app),
    ]),
  );
}

void _windowMenu(
  BuildContext context,
  _DesktopState shell,
  DesktopWindow window,
  Offset point, {
  bool dock = false,
}) {
  final controller = shell.controller;
  final app = window.app;
  _Item action(String title, IconData icon, DesktopCommand command) => _choice(
    title,
    icon,
    () => _windowAction(controller, window, command),
    command,
  );

  // What the window's content put in the menu comes first, as its own.
  final hosted = [
    for (final button in window.surface?.captionButtons.value ?? const [])
      if (button.placement == CaptionPlacement.menu)
        _choice(button.label(), button.icon, button.onPressed),
  ];

  unawaited(
    _showChoices(context, shell, point, app.title, [
      if (hosted.isNotEmpty) ...[...hosted, null],
      if (dock && (app.listed || app.multiple)) ...[
        if (app.listed && app.docked) _pinChoice(shell, app),
        if (app.listed) _desktopIconChoice(shell, app),
        if (app.multiple)
          _choice(
            desktopL10n().appOpenNewWindow,
            LucideIcons.externalLink,
            () => shell.launch(app.id),
          ),
        null,
      ],
      if (window.minimized || window.placement != Placement.floating)
        action(
          shellL10n().windowRestore,
          LucideIcons.copy,
          DesktopCommand.restore,
        ),
      if (!window.minimized)
        action(
          shellL10n().windowMinimize,
          LucideIcons.minus,
          DesktopCommand.minimize,
        ),
      if (window.placement != Placement.maximized && window.resizable)
        action(
          desktopL10n().windowMaximize,
          LucideIcons.square,
          DesktopCommand.maximize,
        ),
      if (shell.widget.allowSnap && window.resizable) ...[
        null,
        action(
          desktopL10n().windowSnapLeft,
          LucideIcons.panelLeft,
          DesktopCommand.left,
        ),
        action(
          desktopL10n().windowSnapRight,
          LucideIcons.panelRight,
          DesktopCommand.right,
        ),
      ],
      null,
      for (var index = 0; index < controller.desktops; index++)
        if (index != window.desktop)
          _choice(
            desktopL10n().windowMoveToDesktop(index + 1),
            LucideIcons.monitorUp,
            () => shell.moveToDesktop(window.id, index),
          ),
      if (controller.desktops < LayoutRecord.maxDesktops)
        _choice(
          desktopL10n().windowMoveToNewDesktop,
          LucideIcons.squarePlus,
          () => shell.moveToDesktop(window.id, controller.desktops),
        ),
      null,
      action(desktopL10n().windowClose, LucideIcons.x, DesktopCommand.close),
    ]),
  );
}

void _desktopMenu(BuildContext context, _DesktopState shell, Offset point) {
  final preferences = shell.preferences;
  final controller = shell.controller;
  final visible = controller.windows.where((w) => w.shown).toList();
  unawaited(
    _showChoices(context, shell, point, desktopL10n().desktop, [
      // First, by the pointer: people refresh again and again.
      _choice(
        desktopL10n().desktopRefresh,
        LucideIcons.refreshCw,
        () => shell.refresh(at: point),
        null,
        'F5',
      ),
      null,
      _choice(
        desktopL10n().launcherShow,
        LucideIcons.search,
        shell.toggleLauncher,
        DesktopCommand.launcher,
      ),
      if (shell.widget.settingsId case final id?)
        _choice(
          desktopL10n().desktopSettings,
          LucideIcons.settings,
          () => shell.launch(id),
          DesktopCommand.settings,
        ),
      if (shell.widget.style == null)
        _choice(
          preferences.dark
              ? desktopL10n().desktopLightTheme
              : desktopL10n().desktopDarkTheme,
          preferences.dark ? LucideIcons.sun : LucideIcons.moon,
          () => preferences.dark = !preferences.dark,
        ),
      if (shell.widget.allowSnap &&
          visible.length >= 2 &&
          controller.workArea.width >= 2 * Bounds.minimumWidth)
        _choice(desktopL10n().desktopSideBySide, LucideIcons.columns2, () {
          controller.snap(visible[visible.length - 2].id, left: true);
          controller.snap(visible.last.id, left: false);
        }),
      if (visible.isNotEmpty)
        _choice(desktopL10n().desktopMinimizeAll, LucideIcons.monitor, () {
          for (final window in visible) {
            controller.minimize(window.id);
          }
        }),
      if (preferences.showDesktopIcons &&
          preferences.desktopIcons.isNotEmpty) ...[
        null,
        for (final size in DesktopIconSize.values.reversed)
          _choice(
            size.label,
            size == preferences.desktopIconSize
                ? LucideIcons.check
                : LucideIcons.layoutGrid,
            () => preferences.desktopIconSize = size,
          ),
      ],
      null,
      ..._desktopChoices(shell),
    ]),
  );
}

/// Adding a virtual desktop and closing this one.
List<_Item> _desktopChoices(_DesktopState shell) {
  final controller = shell.controller;
  final here = controller.desktop;
  return [
    _choice(
      desktopL10n().overview,
      LucideIcons.layoutDashboard,
      shell.toggleOverview,
      DesktopCommand.overview,
    ),
    if (controller.desktops < LayoutRecord.maxDesktops)
      _choice(
        desktopL10n().desktopNew,
        LucideIcons.squarePlus,
        shell.newDesktop,
      ),
    if (controller.desktops > 1)
      _choice(
        desktopL10n().desktopClose(here + 1),
        LucideIcons.monitorX,
        () => controller.closeDesktop(here),
      ),
  ];
}

/// The virtual desktops, to go to one, then adding and closing them.
void _desktopsMenu(BuildContext context, _DesktopState shell, Offset point) {
  final controller = shell.controller;
  unawaited(
    _showChoices(
      context,
      shell,
      point,
      desktopL10n().desktopPosition(
        controller.desktop + 1,
        controller.desktops,
      ),
      [
        for (var index = 0; index < controller.desktops; index++)
          _choice(
            desktopL10n().desktopNumber(index + 1),
            index == controller.desktop
                ? LucideIcons.check
                : LucideIcons.monitor,
            () => shell.showDesktop(index),
          ),
        null,
        ..._desktopChoices(shell),
      ],
    ),
  );
}

/// The launcher in its panel: the host's own, or the shell's, fed from the
/// desktop's apps and windows.
Widget _launcherPanel(BuildContext context, _DesktopState shell) {
  final binding = shell.shortcuts.binding(DesktopCommand.launcher);
  void launch(AppId app) {
    // The panel may still show while it closes.
    if (shell._launcher) shell.launch(app);
  }

  return LauncherPanel(
    glass: shell.preferences.translucent,
    child:
        shell.widget.launcherBuilder?.call(context, shell.launch) ??
        AppLauncher<WindowId>(
          apps: shell.controller.provider.applications.toList(),
          windows: [
            for (final window in shell.controller.windows.reversed)
              LauncherWindow(
                id: window.id,
                app: window.app,
                label: shellL10n().windowNumbered(
                  window.app.title,
                  window.number,
                ),
              ),
          ],
          recent: shell.controller.recentApps.toList(),
          appIcon: shell.icon,
          onLaunch: launch,
          onSelectWindow: shell.selectWindow,
          isPinned: (app) =>
              app.docked &&
              shell.preferences.isPinned(
                app.id,
                byDefault: app.pinnedByDefault,
              ),
          onAppMenu: (context, app, point) =>
              _appMenu(context, shell, app, point),
          shortcut: binding == null ? null : DesktopKeymap.describe(binding),
        ),
  );
}
