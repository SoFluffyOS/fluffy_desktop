part of '../fluffy_desktop.dart';

/// A window card being dragged onto a desktop.
typedef _DraggedWindow = ({WindowId window});

/// Task view, as on Windows: the virtual desktops in a row along the top,
/// and every window of the one showing as a card below, minimized ones too.
/// A card brings its window to the front; dragged onto a desktop, the window
/// moves there. A desktop goes there and shows its windows; ＋ adds one.
class _Overview extends StatelessWidget {
  const _Overview({required this.shell});
  final _DesktopState shell;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: shell.controller,
    builder: (context, _) => Stack(
      fit: StackFit.expand,
      children: [
        _OverviewBackdrop(glass: shell.preferences.translucent),
        ModalBarrier(
          dismissible: true,
          onDismiss: shell.toggleOverview,
          semanticsLabel: desktopL10n().overviewClose,
        ),
        Focus(
          focusNode: shell._overviewFocus,
          autofocus: true,
          onKeyEvent: shell._overviewKey,
          child: Semantics(
            container: true,
            label: desktopL10n().overview,
            explicitChildNodes: true,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: Column(
                children: [
                  _DesktopStrip(shell: shell),
                  const SizedBox(height: 20),
                  Expanded(child: _WindowGrid(shell: shell)),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// Behind task view: the wallpaper, blurred and dimmed with glass on, or
/// the theme's solid panel colour without it, so the cards stand out from it.
class _OverviewBackdrop extends StatelessWidget {
  const _OverviewBackdrop({required this.glass});
  final bool glass;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    if (!glass) return ColoredBox(color: palette.solidPanel);
    return ClipRect(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 28, sigmaY: 28),
        child: ColoredBox(color: palette.surface.withValues(alpha: .5)),
      ),
    );
  }
}

/// The desktops, each a small picture of where its windows are.
class _DesktopStrip extends StatelessWidget {
  const _DesktopStrip({required this.shell});
  final _DesktopState shell;

  @override
  Widget build(BuildContext context) {
    final controller = shell.controller;
    return Center(
      child: ScrollLane(
        axis: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var index = 0; index < controller.desktops; index++)
              _DesktopCard(shell: shell, index: index),
            if (controller.desktops < LayoutRecord.maxDesktops)
              _NewDesktopCard(shell: shell),
          ],
        ),
      ),
    );
  }
}

/// How wide a desktop's picture is in the strip.
const double _desktopCardWidth = 200;

double _desktopCardHeight(DesktopController controller) {
  final area = controller.workArea;
  if (area.width <= 0) return 112;
  return (_desktopCardWidth * area.height / area.width).clamp(72.0, 136.0);
}

class _DesktopCard extends StatelessWidget {
  const _DesktopCard({required this.shell, required this.index});
  final _DesktopState shell;
  final int index;

  @override
  Widget build(BuildContext context) {
    final controller = shell.controller;
    final palette = context.palette;
    final current = index == controller.desktop;
    final name = desktopL10n().desktopNumber(index + 1);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: DragTarget<_DraggedWindow>(
        onWillAcceptWithDetails: (details) =>
            controller.getWindow(details.data.window)?.desktop != index,
        onAcceptWithDetails: (details) =>
            shell.moveToDesktop(details.data.window, index),
        builder: (context, over, _) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              selected: current,
              child: DesktopButton(
                semanticLabel: name,
                onPressed: () => shell.showDesktop(index),
                width: _desktopCardWidth,
                height: _desktopCardHeight(controller),
                radius: 12,
                background: palette.well,
                side: switch ((current, over.isNotEmpty)) {
                  (true, _) => BorderSide(color: palette.primary, width: 2),
                  (false, true) => BorderSide(color: palette.primary),
                  (false, false) => BorderSide.none,
                },
                child: _MiniDesktop(shell: shell, index: index),
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: _desktopCardWidth,
              height: 24,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: current ? FontWeight.w600 : null,
                      ),
                    ),
                  ),
                  if (controller.desktops > 1)
                    DesktopIconButton(
                      label: desktopL10n().desktopClose(index + 1),
                      icon: LucideIcons.x,
                      size: 24,
                      iconSize: 14,
                      radius: 6,
                      color: palette.secondaryText,
                      onPressed: () => controller.closeDesktop(index),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Desktop [index] in small: its wallpaper and its windows where they sit,
/// each showing what it last showed, or its app's icon before it has
/// shown anything.
class _MiniDesktop extends StatelessWidget {
  const _MiniDesktop({required this.shell, required this.index});
  final _DesktopState shell;
  final int index;

  @override
  Widget build(BuildContext context) {
    final controller = shell.controller;
    final area = controller.workArea;
    final palette = context.palette;
    final prefs = shell.preferences;
    return ClipRSuperellipse(
      borderRadius: BorderRadius.circular(10),
      child: LayoutBuilder(
        builder: (context, box) {
          // The wallpaper drawn at the desktop's size, scaled to the card.
          final wallpaper = ExcludeSemantics(
            child: FittedBox(
              fit: BoxFit.cover,
              clipBehavior: Clip.hardEdge,
              child: SizedBox(
                width: math.max(area.width, 1),
                height: math.max(area.height, 1),
                child: prefs.wallpaper.draw(context, prefs.dark),
              ),
            ),
          );
          if (area.width <= 0 || area.height <= 0) return wallpaper;
          final scale = math.min(
            box.maxWidth / area.width,
            box.maxHeight / area.height,
          );
          return Stack(
            fit: StackFit.expand,
            children: [
              wallpaper,
              for (final window in controller.windows)
                if (window.desktop == index && !window.minimized)
                  Positioned(
                    left: window.bounds.x * scale,
                    top: window.bounds.y * scale,
                    width: math.max(window.bounds.width * scale, 6),
                    height: math.max(window.bounds.height * scale, 6),
                    child: switch (shell._shots[window.id]) {
                      final shot? => RawImage(image: shot, fit: BoxFit.fill),
                      null => DecoratedBox(
                        decoration: roundedDecoration(
                          BorderRadius.circular(3),
                          color: palette.surface,
                        ),
                        child: Center(
                          child: shell.icon(
                            window.app.id,
                            math.min(16, window.bounds.height * scale * .6),
                          ),
                        ),
                      ),
                    },
                  ),
            ],
          );
        },
      ),
    );
  }
}

/// ＋: a new desktop to go to, or to drop a window on.
class _NewDesktopCard extends StatelessWidget {
  const _NewDesktopCard({required this.shell});
  final _DesktopState shell;

  @override
  Widget build(BuildContext context) {
    final controller = shell.controller;
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: DragTarget<_DraggedWindow>(
        onAcceptWithDetails: (details) =>
            shell.moveToDesktop(details.data.window, controller.desktops),
        builder: (context, over, _) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DesktopButton(
              semanticLabel: desktopL10n().desktopNew,
              tooltip: desktopL10n().desktopNew,
              onPressed: shell.newDesktop,
              width: _desktopCardWidth * .6,
              height: _desktopCardHeight(controller),
              radius: 12,
              background: over.isNotEmpty ? palette.selected : null,
              side: BorderSide(color: palette.hairline),
              child: Icon(LucideIcons.plus, color: palette.secondaryText),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

/// This desktop's windows as cards, front first, as large as fit.
class _WindowGrid extends StatelessWidget {
  const _WindowGrid({required this.shell});
  final _DesktopState shell;

  static const gap = 20.0;

  /// A card's title row above its picture.
  static const header = 32.0;

  /// The room a card leaves around its title and picture.
  static const padding = EdgeInsets.fromLTRB(10, 4, 4, 10);

  @override
  Widget build(BuildContext context) {
    final controller = shell.controller;
    final windows = shell._overviewWindows;
    if (windows.isEmpty) {
      return Center(
        child: Text(
          desktopL10n().overviewEmpty,
          style: TextStyle(color: context.palette.secondaryText),
        ),
      );
    }
    final area = controller.workArea;
    final aspect = switch (area.height) {
      > 0 => area.width / area.height,
      _ => 16 / 10,
    };
    return LayoutBuilder(
      builder: (context, box) {
        final width = _cardWidth(windows.length, aspect, box.biggest);
        shell._overviewColumns = math.max(
          1,
          ((box.maxWidth + gap) / (width + gap)).floor(),
        );
        final chosen = shell._overviewIndex.clamp(0, windows.length - 1);
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: box.maxHeight),
            child: Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final (index, window) in windows.indexed)
                    _WindowCard(
                      key: ObjectKey(window),
                      shell: shell,
                      window: window,
                      width: width,
                      aspect: aspect,
                      index: index,
                      chosen: index == chosen,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// The widest a card can be with [count] of them fitting in [space], in
  /// rows, each picture of [aspect]: a card's whole width, its padding
  /// too.
  static double _cardWidth(int count, double aspect, Size space) {
    var best = 120.0;
    for (var columns = 1; columns <= count; columns++) {
      final rows = (count / columns).ceil();
      final byWidth = (space.width - gap * (columns - 1)) / columns;
      final picture =
          (space.height - gap * (rows - 1)) / rows - header - padding.vertical;
      final byHeight = picture * aspect + padding.horizontal;
      best = math.max(best, math.min(byWidth, byHeight));
    }
    return best.clamp(120.0, 440.0);
  }
}

class _WindowCard extends StatelessWidget {
  const _WindowCard({
    super.key,
    required this.shell,
    required this.window,
    required this.width,
    required this.aspect,
    required this.index,
    required this.chosen,
  });
  final _DesktopState shell;
  final DesktopWindow window;
  final double width, aspect;

  /// Where the card is, counted from the front window's.
  final int index;

  /// Whether the keys act on this card: Enter chooses it, Delete closes
  /// its window.
  final bool chosen;

  void _close() => shell.controller.requestClose(window.id);

  @override
  Widget build(BuildContext context) {
    final title = window.surface?.title;
    if (title == null) return _card(context, _windowName(window, ''));
    return ValueListenableBuilder(
      valueListenable: title,
      builder: (context, value, _) =>
          _card(context, _windowName(window, value)),
    );
  }

  Widget _card(BuildContext context, String name) {
    final palette = context.palette;
    final card = SizedBox(
      width: width - _WindowGrid.padding.horizontal,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: _WindowGrid.header,
            child: Row(
              children: [
                shell.icon(window.app.id, 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                DesktopIconButton(
                  label: desktopL10n().windowClose,
                  icon: LucideIcons.x,
                  size: 26,
                  iconSize: 15,
                  radius: 8,
                  color: palette.secondaryText,
                  hoverColor: palette.error.withValues(alpha: .25),
                  onPressed: _close,
                ),
              ],
            ),
          ),
          AspectRatio(
            aspectRatio: aspect,
            child: _WindowPicture(shell: shell, window: window),
          ),
        ],
      ),
    );
    void choose() => shell._chooseFromOverview(window.id);
    final radius = DesktopLook.of(context).radius;
    final button = MouseRegion(
      // Pointing at a card chooses it, as the arrows do.
      onEnter: (_) => shell._chooseCard(index),
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: roundedDecoration(
          BorderRadius.circular(radius),
          side: chosen
              ? BorderSide(color: palette.primary, width: 2)
              : BorderSide.none,
        ),
        child: Semantics(
          selected: chosen,
          child: DesktopButton(
            semanticLabel: name,
            onPressed: choose,
            radius: radius,
            padding: _WindowGrid.padding,
            background: palette.surface.withValues(alpha: .9),
            child: card,
          ),
        ),
      ),
    );
    final picture = Size(math.min(width, 220), math.min(width, 220) / aspect);
    return Draggable<_DraggedWindow>(
      data: (window: window.id),
      // The picture follows the pointer, centred on it.
      dragAnchorStrategy: pointerDragAnchorStrategy,
      feedback: Transform.translate(
        offset: Offset(-picture.width / 2, -picture.height / 2),
        child: Opacity(
          opacity: .85,
          child: SizedBox.fromSize(
            size: picture,
            child: _WindowPicture(shell: shell, window: window),
          ),
        ),
      ),
      childWhenDragging: Opacity(opacity: .3, child: button),
      child: button,
    );
  }
}

/// What the window showed as task view opened, or its app's icon for one
/// that was minimized.
class _WindowPicture extends StatelessWidget {
  const _WindowPicture({required this.shell, required this.window});
  final _DesktopState shell;
  final DesktopWindow window;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final shot = shell._shots[window.id];
    return ClipRSuperellipse(
      borderRadius: BorderRadius.circular(8),
      child: ColoredBox(
        color: palette.well,
        child: switch (shot) {
          final image? => RawImage(image: image, fit: BoxFit.contain),
          null => Center(
            child: Opacity(
              opacity: window.minimized ? .5 : 1,
              child: shell.icon(window.app.id, 56),
            ),
          ),
        },
      ),
    );
  }
}
