part of '../fluffy_desktop.dart';

typedef _Drop = ({WindowId window, Placement target});

/// Only stack and catalog changes rebuild this layer. Dragging a caption
/// notifies that window and, at the screen edges, the preview layer.
class _Workspace extends StatelessWidget {
  const _Workspace({required this.shell});
  final _DesktopState shell;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      return ListenableBuilder(
        listenable: shell.controller,
        builder: (context, _) {
          final controller = shell.controller;
          final prefs = shell.preferences;
          final bar = math.min(84.0, box.maxHeight * .35);
          final height = box.maxHeight - (shell.hideDock ? 0 : bar);
          final viewport = Size(box.maxWidth, height);
          final showDock =
              !shell.hideDock ||
              shell._reveal ||
              shell._launcher ||
              shell._notifications;
          if (!shell._ready ||
              controller.workArea !=
                  (width: viewport.width, height: viewport.height)) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted && controller == shell.controller) {
                shell._setViewport(viewport);
              }
            });
          }
          return Stack(
            fit: StackFit.expand,
            children: [
              Semantics(
                container: true,
                label: shell.available ? 'Desktop menu' : null,
                button: shell.available ? true : null,
                onTap: shell.available
                    ? () {
                        final box = context.findRenderObject();
                        if (box is! RenderBox) return;
                        _desktopMenu(
                          context,
                          shell,
                          box.localToGlobal(viewport.center(Offset.zero)),
                        );
                      }
                    : null,
                child: GestureDetector(
                  excludeFromSemantics: true,
                  behavior: HitTestBehavior.opaque,
                  onTap: shell._focus.requestFocus,
                  onSecondaryTapUp: shell.available
                      ? (details) =>
                            _desktopMenu(context, shell, details.globalPosition)
                      : null,
                  onLongPressStart: shell.available
                      ? (details) =>
                            _desktopMenu(context, shell, details.globalPosition)
                      : null,
                  child:
                      shell.widget.wallpaper ??
                      Aurora(
                        wallpaper: prefs.wallpaper,
                        interactive: !prefs.reduceMotion,
                      ),
                ),
              ),
              if (!shell.available)
                Positioned.fill(
                  bottom: bar,
                  child: Center(
                    child:
                        shell.widget.accessBuilder?.call(
                          context,
                          controller.access,
                        ) ??
                        _AccessCard(access: controller.access),
                  ),
                ),
              Positioned(
                left: 0,
                top: 0,
                width: viewport.width,
                height: height,
                child: ClipRect(
                  key: shell._workspace,
                  child: ExcludeFocus(
                    excluding: shell._launcher || shell._notifications,
                    child: Stack(
                      children: [
                        for (final window in controller.windows)
                          _Frame(
                            key: ObjectKey(window),
                            window: window,
                            shell: shell,
                          ),
                        Positioned.fill(
                          child: _SnapPreview(
                            drop: shell._drop,
                            area: (width: viewport.width, height: height),
                            shortcut: shell.snapShortcut,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (shell._launcher && shell.available) ...[
                ModalBarrier(
                  dismissible: true,
                  onDismiss: shell.toggleLauncher,
                  semanticsLabel: 'Close launcher',
                  color: FluffyColors.black.withValues(alpha: .34),
                ),
                Positioned.fill(
                  bottom: bar,
                  child: _LauncherPanel(shell: shell),
                ),
              ],
              if (shell._notifications && shell.canNotify) ...[
                ModalBarrier(
                  dismissible: true,
                  onDismiss: shell.toggleNotifications,
                  semanticsLabel: 'Close notifications',
                  color: FluffyColors.transparent,
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  bottom: bar,
                  width: math.min(404.0, box.maxWidth),
                  child: _NotificationPanel(shell: shell),
                ),
              ],
              if (showDock)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: bar,
                  child: Center(child: _Dock(shell: shell)),
                )
              else
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: MouseRegion(
                      onEnter: (_) => shell._showDock(),
                      child: DesktopButton(
                        onPressed: shell._showDock,
                        tooltip: 'Show dock',
                        width: 100,
                        height: 18,
                        child: Container(
                          width: 55,
                          height: 5,
                          decoration: BoxDecoration(
                            color: context.palette.onSurface.withValues(
                              alpha: .5,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              if (shell._switcher.open) _Switcher(shell: shell),
            ],
          );
        },
      );
    },
  );
}

class _AccessCard extends StatelessWidget {
  const _AccessCard({required this.access});
  final Access access;
  @override
  Widget build(BuildContext context) => GlassPanel(
    child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(access == Access.denied ? LucideIcons.lock : LucideIcons.unlink),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              access == Access.denied ? 'Access denied' : 'Disconnected',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    ),
  );
}

class _SnapPreview extends StatelessWidget {
  const _SnapPreview({
    required this.drop,
    required this.area,
    required this.shortcut,
  });
  final ValueNotifier<_Drop?> drop;
  final WorkArea area;

  /// The chord that places a window the same way, if any.
  final String? Function(Placement target) shortcut;
  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ValueListenableBuilder(
      valueListenable: drop,
      builder: (context, preview, _) {
        if (preview == null) return const SizedBox.shrink();
        final bounds = const Bounds(0, 0, 0, 0).place(preview.target, area);
        final palette = context.palette;
        final label = switch (preview.target) {
          Placement.left => 'Left half',
          Placement.right => 'Right half',
          Placement.topLeft => 'Top left',
          Placement.topRight => 'Top right',
          Placement.bottomLeft => 'Bottom left',
          Placement.bottomRight => 'Bottom right',
          _ => 'Maximize',
        };
        final keys = shortcut(preview.target);
        return Stack(
          children: [
            Positioned(
              left: bounds.x,
              top: bounds.y,
              width: bounds.width,
              height: bounds.height,
              child: Container(
                margin: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: palette.primary.withValues(alpha: .1),
                  border: Border.all(color: palette.primary, width: 2),
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.topCenter,
                padding: const EdgeInsets.all(18),
                // Name the target and teach its shortcut, as a pill at the top.
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: GlassPanel(
                    radius: 22,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(10, 8, 16, 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 10,
                        children: [
                          if (keys != null)
                            ShortcutCaps(DesktopKeymap.describe(keys))
                          else
                            const SizedBox(width: 4),
                          Text(
                            label,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}
