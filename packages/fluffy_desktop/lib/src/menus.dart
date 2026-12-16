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
      controller.close(id);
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
});

_Item _choice(
  String title,
  IconData icon,
  VoidCallback run, [
  DesktopCommand? shortcut,
]) => (title: title, icon: icon, run: run, shortcut: shortcut);

Future<void> _showChoices(
  BuildContext context,
  _DesktopState shell,
  Offset point,
  String title,
  List<_Item?> choices,
) async {
  final overlay = Overlay.of(context).context.findRenderObject();
  if (overlay is! RenderBox) return;
  final controller = shell.controller;
  final local = overlay.globalToLocal(point);
  final palette = Theme.of(context).colorScheme;
  final compact =
      overlay.size.width < 360 ||
      MediaQuery.textScalerOf(context).scale(13) > 17;
  final result = await showMenu<VoidCallback>(
    context: context,
    position: RelativeRect.fromRect(
      local & Size.zero,
      Offset.zero & overlay.size,
    ),
    semanticLabel: title,
    constraints: BoxConstraints.tightFor(
      width: math.min(
        compact ? 220.0 : 292.0,
        math.max(1.0, overlay.size.width - 24),
      ),
    ),
    items: [
      PopupMenuItem(
        enabled: false,
        height: 28,
        child: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: palette.secondaryText,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      for (final item in choices)
        if (item == null)
          const PopupMenuDivider(height: 9)
        else
          PopupMenuItem(
            value: item.run,
            height: compact ? 44 : 36,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Icon(
                  item.icon,
                  size: 17,
                  color: item.shortcut == DesktopCommand.close
                      ? palette.error
                      : palette.secondaryText,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (!compact &&
                    item.shortcut != null &&
                    shell.shortcuts.binding(item.shortcut!) != null)
                  Text(
                    shell.shortcuts
                        .label(item.shortcut!)
                        .replaceAll(' + ', '+'),
                    style: TextStyle(
                      color: palette.secondaryText,
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
          ),
    ],
  );
  if (!shell.mounted ||
      !context.mounted ||
      controller != shell.controller ||
      !shell.available) {
    return;
  }
  result?.call();
}

_Item _pinChoice(_DesktopState shell, AppId app) {
  final pinned = shell.preferences.isPinned(app);
  return _choice(
    pinned ? 'Unpin from dock' : 'Pin to dock',
    pinned ? Icons.push_pin_outlined : Icons.push_pin_rounded,
    () => shell.preferences.pin(app, pinned: !pinned),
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
        app.multiple ? 'Open new window' : 'Open',
        Icons.open_in_new_rounded,
        () => shell.launch(app.id),
      ),
      _pinChoice(shell, app.id),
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

  unawaited(
    _showChoices(context, shell, point, app.title, [
      if (dock) ...[
        _pinChoice(shell, app.id),
        if (app.multiple)
          _choice(
            'Open new window',
            Icons.open_in_new_rounded,
            () => shell.launch(app.id),
          ),
        null,
      ],
      if (window.minimized || window.placement != Placement.floating)
        action('Restore', Icons.filter_none_rounded, DesktopCommand.restore),
      if (!window.minimized)
        action('Minimize', Icons.remove_rounded, DesktopCommand.minimize),
      if (window.placement != Placement.maximized)
        action('Maximize', Icons.crop_square_rounded, DesktopCommand.maximize),
      if (shell.widget.allowSnap) ...[
        null,
        action(
          'Snap left',
          Icons.align_horizontal_left_rounded,
          DesktopCommand.left,
        ),
        action(
          'Snap right',
          Icons.align_horizontal_right_rounded,
          DesktopCommand.right,
        ),
      ],
      null,
      action('Close', Icons.close_rounded, DesktopCommand.close),
    ]),
  );
}

void _desktopMenu(BuildContext context, _DesktopState shell, Offset point) {
  final preferences = shell.preferences;
  final controller = shell.controller;
  final visible = controller.windows.where((w) => !w.minimized).toList();
  unawaited(
    _showChoices(context, shell, point, 'Desktop', [
      _choice(
        'Show launcher',
        Icons.search_rounded,
        shell.toggleLauncher,
        DesktopCommand.launcher,
      ),
      if (shell.widget.settingsId case final id?)
        _choice(
          'Settings',
          Icons.settings_outlined,
          () => shell.launch(id),
          DesktopCommand.settings,
        ),
      if (shell.widget.style == null)
        _choice(
          preferences.dark ? 'Use light theme' : 'Use dark theme',
          preferences.dark
              ? Icons.light_mode_outlined
              : Icons.dark_mode_outlined,
          () => preferences.dark = !preferences.dark,
        ),
      if (shell.widget.allowSnap &&
          visible.length >= 2 &&
          controller.workArea.width >= 2 * Bounds.minimumWidth)
        _choice('Arrange side by side', Icons.vertical_split_rounded, () {
          controller.snap(visible[visible.length - 2].id, left: true);
          controller.snap(visible.last.id, left: false);
        }),
      if (visible.isNotEmpty)
        _choice('Minimize all', Icons.desktop_windows_outlined, () {
          for (final window in visible) {
            controller.minimize(window.id);
          }
        }),
    ]),
  );
}
