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
          semanticsLabel: desktopL10n().switcherCancel,
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: GlassPanel(
              blur: shell.preferences.translucent,
              radius: DesktopLook.of(context).radius,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Lane(
                      axis: Axis.horizontal,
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
                    _WindowName(window: active),
                    const SizedBox(height: 6),
                    Text(
                      _switchHint(shell.shortcuts),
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

/// Hold Ctrl + Shift, press Y to move · E goes back · Release to switch.
String _switchHint(DesktopKeymap keys) {
  final fallback = desktopL10n().switcherKeys;
  final next = keys.binding(DesktopCommand.cycle)?.split('+');
  final back = keys.binding(DesktopCommand.previous)?.split('+');
  if (next == null || next.length < 2) return fallback;
  // A lone letter would otherwise read as the Ctrl + Shift shorthand.
  String describe(Iterable<String> parts) => parts.length == 1
      ? (parts.single.length == 1
            ? parts.single.toUpperCase()
            : DesktopKeymap.describe(parts.single))
      : DesktopKeymap.describe(parts.join('+'));
  final hold = next.sublist(0, next.length - 1);
  final sameHold =
      back != null &&
      back.length == next.length &&
      back.take(hold.length).join('+') == hold.join('+');
  final previous = back == null
      ? null
      : sameHold
      ? describe([back.last])
      : describe(back);
  return [
    desktopL10n().switcherHold(describe(hold), describe([next.last])),
    if (previous != null) desktopL10n().switcherBack(previous),
    desktopL10n().switcherRelease,
  ].join('  ·  ');
}

/// The app and, when the content names it, what the window shows.
class _WindowName extends StatelessWidget {
  const _WindowName({required this.window});
  final DesktopWindow window;

  @override
  Widget build(BuildContext context) {
    final app = window.app;
    final fallback = app.multiple
        ? desktopL10n().windowNumberedLong(app.title, window.id.value)
        : app.title;
    final title = window.surface?.title;
    Widget text(String value) => Text(
      value,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: const TextStyle(fontWeight: FontWeight.w600),
    );
    if (title == null) return text(fallback);
    return ValueListenableBuilder(
      valueListenable: title,
      builder: (context, value, _) => text(
        value.trim().isEmpty
            ? fallback
            : desktopL10n().windowTitled(app.title, value),
      ),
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
        ? desktopL10n().windowNumbered(window.app.title, window.id.value)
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
