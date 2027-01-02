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
    case DesktopCommand.leftThird:
      controller.place(id, Placement.leftThird);
    case DesktopCommand.middleThird:
      controller.place(id, Placement.middleThird);
    case DesktopCommand.rightThird:
      controller.place(id, Placement.rightThird);
    default:
      break;
  }
}

/// One choice in a desktop menu.
class _Item {
  const _Item(
    this.title,
    this.icon,
    this.run, {
    this.shortcut,
    this.keys,
    this.checked = false,
    this.children = const [],
  });
  final String title;
  final IconData? icon;
  final VoidCallback run;
  final DesktopCommand? shortcut;
  final String? keys;
  final bool checked;
  final List<_Item?> children;
}

/// A menu choice. Its [shortcut]'s keys show beside it, or [keys] for one
/// the keymap doesn't hold. A [checked] one shows a ✓ in place of its
/// icon.
_Item _choice(
  String title,
  IconData? icon,
  VoidCallback run, [
  DesktopCommand? shortcut,
  String? keys,
  bool checked = false,
]) => _Item(title, icon, run, shortcut: shortcut, keys: keys, checked: checked);

/// A choice that opens [children] beside itself, as a Mac's menus do;
/// null, and left out, with nothing in it.
_Item? _submenu(String title, IconData icon, List<_Item?> children) {
  if (children.every((child) => child == null)) return null;
  return _Item(title, icon, () {}, children: children);
}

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
  List<MenuEntry> entries(List<_Item?> choices) => [
    for (final (index, item) in choices.indexed)
      if (item != null)
        MenuEntry(
          label: item.title,
          icon: item.icon,
          checked: item.checked,
          children: entries(item.children),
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
  ];

  return showDesktopMenu(
    context,
    position: point,
    label: title,
    // A null choice starts a new group.
    entries: entries(choices),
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
      null,
      if (shell.widget.allowSnap && window.resizable)
        _submenu(desktopL10n().windowSnap, LucideIcons.layoutPanelLeft, [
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
          null,
          for (final corner in const [
            DesktopCommand.topLeft,
            DesktopCommand.topRight,
            DesktopCommand.bottomLeft,
            DesktopCommand.bottomRight,
          ])
            action(corner.label, LucideIcons.layoutGrid, corner),
          if (Placement.hasThirds(controller.workArea)) ...[
            null,
            for (final third in const [
              DesktopCommand.leftThird,
              DesktopCommand.middleThird,
              DesktopCommand.rightThird,
            ])
              action(third.label, LucideIcons.columns3, third),
          ],
        ]),
      if (window.placement != Placement.maximized)
        _choice(
          desktopL10n().windowKeepOnTop,
          LucideIcons.pin,
          () => controller.keepOnTop(window.id, on: !window.onTop),
          null,
          null,
          window.onTop,
        ),
      _submenu(desktopL10n().windowMoveTo, LucideIcons.monitorUp, [
        for (var index = 0; index < controller.desktops; index++)
          if (index != window.desktop)
            _choice(
              desktopL10n().desktopNumber(index + 1),
              LucideIcons.monitor,
              () => shell.moveToDesktop(window.id, index),
            ),
        if (controller.desktops < LayoutRecord.maxDesktops) ...[
          null,
          _choice(
            desktopL10n().windowMoveToNewDesktop,
            LucideIcons.squarePlus,
            () => shell.moveToDesktop(window.id, controller.desktops),
          ),
        ],
      ]),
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
      _submenu(desktopL10n().desktopView, LucideIcons.layoutGrid, [
        for (final size in DesktopIconSize.values.reversed)
          _choice(
            size.label,
            null,
            () => preferences
              ..desktopIconSize = size
              ..showDesktopIcons = true,
            null,
            null,
            preferences.showDesktopIcons && size == preferences.desktopIconSize,
          ),
        null,
        _choice(
          desktopL10n().settingsDesktopIcons,
          null,
          () => preferences.showDesktopIcons = !preferences.showDesktopIcons,
          null,
          null,
          preferences.showDesktopIcons,
        ),
      ]),
      _submenu(desktopL10n().desktopWidgets, LucideIcons.layoutDashboard, [
        for (final kind in _DesktopWidgets.available(shell))
          _choice(
            kind.label,
            kind.icon,
            () => preferences.hasWidget(kind)
                ? preferences.removeWidget(kind)
                : preferences.addWidget(kind),
            null,
            null,
            preferences.hasWidget(kind),
          ),
      ]),
      _submenu(desktopL10n().desktopArrange, LucideIcons.columns2, [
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
      ]),
      _submenu(desktopL10n().desktops, LucideIcons.layers, [
        for (var index = 0; index < controller.desktops; index++)
          _choice(
            desktopL10n().desktopNumber(index + 1),
            null,
            () => shell.showDesktop(index),
            DesktopCommand.values
                .where((command) => command.desktopIndex == index)
                .firstOrNull,
            null,
            index == controller.desktop,
          ),
        null,
        ..._desktopChoices(shell),
      ]),
      null,
      _choice(
        desktopL10n().launcherShow,
        LucideIcons.search,
        shell.toggleLauncher,
        DesktopCommand.launcher,
      ),
      if (shell.widget.style == null)
        _choice(
          preferences.dark
              ? desktopL10n().desktopLightTheme
              : desktopL10n().desktopDarkTheme,
          preferences.dark ? LucideIcons.sun : LucideIcons.moon,
          () => preferences.dark = !preferences.dark,
        ),
      if (shell.widget.settingsId case final id?)
        _choice(
          desktopL10n().desktopSettings,
          LucideIcons.settings,
          () => shell.launch(id),
          DesktopCommand.settings,
        ),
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
            LucideIcons.monitor,
            () => shell.showDesktop(index),
            null,
            null,
            index == controller.desktop,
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
    // The host's row may change while the launcher shows.
    child: ListenableBuilder(
      listenable: Listenable.merge([?shell.widget.launcherSectionChanges]),
      builder: (context, _) =>
          shell.widget.launcherBuilder?.call(context, shell.launch) ??
          AppLauncher<WindowId>(
            apps: shell.controller.provider.applications.toList(),
            windows: [
              for (final window in shell.controller.recentWindows)
                if (window.owner == null)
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
            section: shell.widget.launcherSection?.call(),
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
    ),
  );
}
