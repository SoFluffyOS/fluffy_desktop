part of '../fluffy_desktop.dart';

/// Freeze the order while a chord is held. Changing z-order as each window
/// activates must not trap a three-window cycle between the last two windows.
class _SwitchOrder {
  List<WindowId> order = const [];
  bool _shift = false;
  bool _alt = false;
  bool get open => order.isNotEmpty;
  void clear() => order = const [];

  bool get modifiersHeld {
    final keys = HardwareKeyboard.instance;
    return keys.isControlPressed &&
        (!_shift || keys.isShiftPressed) &&
        (!_alt || keys.isAltPressed);
  }

  bool validFor(DesktopController controller) {
    final ids = controller.windows
        .where((w) => !w.minimized)
        .map((w) => w.id)
        .toSet();
    return ids.length == order.length && ids.containsAll(order);
  }

  WindowId? advance(DesktopController controller, bool backwards) {
    if (!open) {
      final live = controller.windows.reversed
          .where((w) => !w.minimized)
          .toList();
      if (live.length < 2) return null;
      order = [for (final window in live) window.id];
    }
    _shift = HardwareKeyboard.instance.isShiftPressed;
    _alt = HardwareKeyboard.instance.isAltPressed;
    final current = order.indexOf(controller.active?.id ?? order.first);
    return order[(current + (backwards ? -1 : 1)) % order.length];
  }
}

class _Switcher extends StatelessWidget {
  const _Switcher({required this.shell});
  final _DesktopState shell;

  @override
  Widget build(BuildContext context) {
    final windows = {
      for (final window in shell.controller.windows) window.id: window,
    };
    final active = shell.controller.active;
    if (active == null) return const SizedBox.shrink();
    final palette = context.palette;
    return Stack(
      fit: StackFit.expand,
      children: [
        ModalBarrier(
          color: const Color(0x42000000),
          dismissible: true,
          onDismiss: () => shell._endSwitch(cancel: true),
          semanticsLabel: 'Cancel switching',
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: GlassPanel(
              blur: shell.preferences.translucent,
              radius: 24,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _HorizontalLane(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (final id in shell._switcher.order)
                            if (windows[id] case final window?)
                              _SwitchTile(
                                key: ObjectKey(window),
                                window: window,
                                selected: window == active,
                                shell: shell,
                              ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${active.app.title} · Window ${active.id.value}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Release to switch   ·   Esc to cancel',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: palette.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    super.key,
    required this.window,
    required this.selected,
    required this.shell,
  });

  final DesktopWindow window;
  final bool selected;
  final _DesktopState shell;

  @override
  Widget build(BuildContext context) {
    if (selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted && shell.controller.active == window) {
          Scrollable.ensureVisible(context, alignment: .5);
        }
      });
    }
    final palette = context.palette;
    final label = window.app.multiple
        ? '${window.app.title} · ${window.id.value}'
        : window.app.title;
    return Semantics(
      selected: selected,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: DesktopButton(
          onPressed: () => shell.selectWindow(window.id),
          width: 112,
          height: 120,
          radius: 16,
          padding: const EdgeInsets.all(6),
          background: selected ? palette.selected : null,
          side: selected
              ? BorderSide(color: palette.primary, width: 2)
              : BorderSide.none,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              shell.icon(window.app.id, 60),
              const SizedBox(height: 10),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
