part of '../fluffy_desktop.dart';

typedef _Drop = ({WindowId window, Placement target});

/// Only stack and catalog changes rebuild this layer. Dragging a caption
/// notifies that window and, at the screen edges, the preview layer.
class _Workspace extends StatelessWidget {
  const _Workspace({required this.shell});
  final _DesktopState shell;

  Widget _wallpaper(BuildContext context, DesktopPreferences prefs) {
    final wallpaper = prefs.wallpaper;
    final drawn = ExcludeSemantics(
      child: RepaintBoundary(child: wallpaper.draw(context, prefs.dark)),
    );
    final store = shell._pictures;
    final picture = prefs.picture;
    if (store == null || picture == null || !prefs.showPicture) return drawn;
    return PictureWallpaper(
      store: store,
      picture: picture,
      fit: prefs.pictureFit.boxFit,
      fallback: drawn,
      backdrop: ColoredBox(color: wallpaper.backdrop(prefs.dark)),
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      return ListenableBuilder(
        listenable: shell.controller,
        builder: (context, _) {
          final controller = shell.controller;
          final prefs = shell.preferences;
          final edge = prefs.dockEdge;
          final vertical = edge.vertical;
          final depth = vertical ? box.maxWidth : box.maxHeight;
          final metrics = DockMetrics.sized(
            size: prefs.dockSize,
            dockedSize: prefs.dockedSize,
            compact: (vertical ? box.maxHeight : box.maxWidth) < 530,
            touch: context.fluffyDensity != FluffyDensity.pointer,
          );
          final floating = math.min(metrics.extent, depth * .35);
          final strip = math.min(metrics.strip, depth * .35);
          final mode = shell.dockMode;
          // The work area leaves the strip free in every state, so maximized
          // windows never resize as the dock moves.
          final reserve = switch (prefs.dockBehavior) {
            DockBehavior.shrink || DockBehavior.docked => strip,
            DockBehavior.hide || DockBehavior.overlap => 0.0,
          };
          final viewport = vertical
              ? Size(box.maxWidth - reserve, box.maxHeight)
              : Size(box.maxWidth, box.maxHeight - reserve);
          final area =
              Offset(edge == DockEdge.left ? reserve : 0, 0) & viewport;
          if (area != shell._area) {
            shell._area = area;
            shell._scheduleCover();
          }
          // Panels keep clear of the dock as it shows.
          final shown = switch (mode) {
            _DockMode.floating => floating,
            _DockMode.docked => strip,
            _DockMode.hidden => 0.0,
          };
          final clear = switch (edge) {
            DockEdge.bottom => EdgeInsets.only(bottom: shown),
            DockEdge.left => EdgeInsets.only(left: shown),
            DockEdge.right => EdgeInsets.only(right: shown),
          };
          final under =
              prefs.dockBehavior == DockBehavior.overlap &&
              !shell._launcher &&
              !shell._notifications;
          final dock = mode == _DockMode.hidden
              ? _RevealDock(shell: shell, edge: edge)
              : Positioned(
                  left: edge == DockEdge.right ? null : 0,
                  right: edge == DockEdge.left ? null : 0,
                  top: vertical ? 0 : null,
                  bottom: 0,
                  width: vertical ? floating : null,
                  height: vertical ? null : floating,
                  child: _dock(
                    shell,
                    docked: mode == _DockMode.docked,
                    metrics: metrics,
                    edge: edge,
                  ),
                );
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
            key: shell._desk,
            fit: StackFit.expand,
            children: [
              Semantics(
                container: true,
                label: shell.available ? desktopL10n().desktopMenu : null,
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
                  child: Listener(
                    onPointerSignal: shell._zoomIcons,
                    child: _DesktopSwipe(
                      shell: shell,
                      child:
                          shell.widget.wallpaper ?? _wallpaper(context, prefs),
                    ),
                  ),
                ),
              ),
              if (shell.available)
                Positioned.fromRect(
                  rect: area,
                  child: _DesktopIcons(shell: shell),
                ),
              if (shell.available)
                Positioned.fromRect(
                  rect: area,
                  child: _DesktopWidgets(shell: shell),
                ),
              Positioned.fill(
                child: _RefreshRipple(
                  refreshes: shell._refreshes,
                  from: () => shell._refreshAt,
                  still: prefs.reduceMotion,
                ),
              ),
              if (!shell.available)
                Positioned.fill(
                  left: clear.left,
                  right: clear.right,
                  bottom: clear.bottom,
                  child: Center(
                    child:
                        shell.widget.accessBuilder?.call(
                          context,
                          controller.access,
                        ) ??
                        _AccessCard(access: controller.access),
                  ),
                ),
              if (under) dock,
              Positioned.fromRect(
                rect: area,
                // Task view takes the windows' place once it has their
                // pictures.
                child: AnimatedOpacity(
                  opacity: shell._overview && shell._overviewShot ? 0 : 1,
                  duration: prefs.reduceMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 150),
                  child: ClipRect(
                    key: shell._workspace,
                    child: ExcludeFocus(
                      excluding:
                          shell._launcher ||
                          shell._notifications ||
                          shell._overview,
                      child: _DesktopSlide(
                        switches: shell._desktopSwitch,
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
                                controller: shell.controller,
                                shortcut: shell.snapShortcut,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: area.top + 16,
                left: area.left,
                width: area.width,
                child: Center(
                  child: _DesktopBadge(
                    switches: shell._desktopSwitch,
                    shows: shell.preferences.desktopBadge,
                  ),
                ),
              ),
              if (shell._launcher && shell.available) ...[
                ModalBarrier(
                  dismissible: true,
                  onDismiss: shell.toggleLauncher,
                  semanticsLabel: desktopL10n().launcherClose,
                  color: FluffyColors.black.withValues(alpha: .34),
                ),
                Positioned.fill(
                  left: clear.left,
                  right: clear.right,
                  bottom: clear.bottom,
                  child: _launcherPanel(context, shell),
                ),
              ],
              if (shell._notifications && shell.canNotify) ...[
                ModalBarrier(
                  dismissible: true,
                  onDismiss: shell.toggleNotifications,
                  semanticsLabel: shellL10n().notificationsClose,
                  color: FluffyColors.transparent,
                ),
                Positioned(
                  top: 0,
                  right: clear.right,
                  bottom: clear.bottom,
                  width: math.min(404.0, box.maxWidth - clear.horizontal),
                  child: NotificationPanel(
                    notifications: shell.widget.notifications!,
                    system: shell.widget.system,
                    sound: shell.widget.sound,
                    onScreenshot: shell.widget.onScreenshot == null
                        ? null
                        : () => unawaited(shell.takeScreenshot()),
                    screenshotKeys: _keys(shell, DesktopCommand.screenshot),
                    onSettings: switch (shell.widget.settingsId) {
                      final settings? => () {
                        shell.toggleNotifications();
                        shell.launch(settings);
                      },
                      null => null,
                    },
                    settingsKeys: _keys(shell, DesktopCommand.settings),
                    appIcon: shell.icon,
                    appTitle: (id) => shell.controller.provider.applications
                        .where((app) => app.id == id)
                        .firstOrNull
                        ?.title,
                    onOpen: shell.openNotification,
                    onClose: shell.toggleNotifications,
                    glass: shell.preferences.translucent,
                  ),
                ),
              ],
              if (!under) dock,
              if (shell._switcher.open) _Switcher(shell: shell),
              if (shell._overview && shell.available) _Overview(shell: shell),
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
              access == Access.denied
                  ? desktopL10n().windowAccessDenied
                  : desktopL10n().windowDisconnected,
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
    required this.controller,
    required this.shortcut,
  });
  final ValueNotifier<_Drop?> drop;
  final DesktopController controller;

  /// The chord that places a window the same way, if any.
  final String? Function(Placement target) shortcut;
  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ValueListenableBuilder(
      valueListenable: drop,
      builder: (context, preview, _) {
        if (preview == null) return const SizedBox.shrink();
        final bounds = controller.boundsAt(preview.window, preview.target);
        if (bounds == null) return const SizedBox.shrink();
        final palette = context.palette;
        final label = switch (preview.target) {
          Placement.left => desktopL10n().snapLeftHalf,
          Placement.right => desktopL10n().snapRightHalf,
          Placement.topLeft => desktopL10n().snapTopLeft,
          Placement.topRight => desktopL10n().snapTopRight,
          Placement.bottomLeft => desktopL10n().snapBottomLeft,
          Placement.bottomRight => desktopL10n().snapBottomRight,
          Placement.leftThird => desktopL10n().snapLeftThird,
          Placement.middleThird => desktopL10n().snapMiddleThird,
          Placement.rightThird => desktopL10n().snapRightThird,
          _ => desktopL10n().windowMaximize,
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
                decoration: roundedDecoration(
                  BorderRadius.circular(14),
                  color: palette.primary.withValues(alpha: .1),
                  side: BorderSide(color: palette.primary, width: 2),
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

/// The way back to a hidden dock: reaching its edge, or the handle on it.
class _RevealDock extends StatelessWidget {
  const _RevealDock({required this.shell, required this.edge});
  final _DesktopState shell;
  final DockEdge edge;

  @override
  Widget build(BuildContext context) {
    final vertical = edge.vertical;
    final handle = MouseRegion(
      onEnter: (_) => shell._showDock(),
      child: DesktopButton(
        onPressed: shell._showDock,
        tooltip: desktopL10n().dockShow,
        width: vertical ? 18 : 100,
        height: vertical ? 100 : 18,
        child: Container(
          width: vertical ? 5 : 55,
          height: vertical ? 55 : 5,
          decoration: roundedDecoration(
            BorderRadius.circular(6),
            color: context.palette.onSurface.withValues(alpha: .5),
          ),
        ),
      ),
    );
    return Positioned(
      left: edge == DockEdge.right ? null : 0,
      right: edge == DockEdge.left ? null : 0,
      top: vertical ? 0 : null,
      bottom: 0,
      child: Stack(
        alignment: switch (edge) {
          DockEdge.bottom => Alignment.bottomCenter,
          DockEdge.left => Alignment.centerLeft,
          DockEdge.right => Alignment.centerRight,
        },
        children: [
          // The whole edge reveals the dock, as the pointer reaches it.
          Positioned(
            left: edge == DockEdge.right ? null : 0,
            right: edge == DockEdge.left ? null : 0,
            top: vertical ? 0 : null,
            bottom: 0,
            width: vertical ? 2 : null,
            height: vertical ? null : 2,
            child: MouseRegion(
              opaque: false,
              onEnter: (_) => shell._showDock(),
            ),
          ),
          handle,
        ],
      ),
    );
  }
}
