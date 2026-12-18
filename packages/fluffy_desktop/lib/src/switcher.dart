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
        .where((w) => w.shown)
        .map((w) => w.id)
        .toSet();
    return ids.length == order.length && ids.containsAll(order);
  }

  WindowId? advance(DesktopController controller, bool backwards) {
    if (!open) {
      final live = controller.windows.reversed.where((w) => w.shown).toList();
      if (live.length < 2) return null;
      order = [for (final window in live) window.id];
    }
    _shift = HardwareKeyboard.instance.isShiftPressed;
    _alt = HardwareKeyboard.instance.isAltPressed;
    final current = order.indexOf(controller.active?.id ?? order.first);
    return order[(current + (backwards ? -1 : 1)) % order.length];
  }
}

/// The shell's switcher, built from the desktop's windows.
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
    Widget switcher(String name) => WindowSwitcher<WindowId>(
      items: [
        for (final id in shell._switcher.order)
          if (windows[id] case final window?)
            SwitcherItem(
              id: window.id,
              label: window.app.multiple
                  ? desktopL10n().windowNumbered(
                      window.app.title,
                      window.number,
                    )
                  : window.app.title,
              icon: (size) => shell.icon(window.app.id, size),
            ),
      ],
      selected: active.id,
      name: name,
      hint: _switchHint(shell.shortcuts),
      onSelect: shell.selectWindow,
      onCancel: () => shell._endSwitch(cancel: true),
      glass: shell.preferences.translucent,
    );
    final title = active.surface?.title;
    if (title == null) return switcher(_windowName(active, ''));
    return ValueListenableBuilder(
      valueListenable: title,
      builder: (context, value, _) => switcher(_windowName(active, value)),
    );
  }
}

/// The app and, when the content names it with [title], what the window
/// shows.
String _windowName(DesktopWindow window, String title) {
  final app = window.app;
  if (title.trim().isNotEmpty) {
    return desktopL10n().windowTitled(app.title, title);
  }
  return app.multiple
      ? desktopL10n().windowNumberedLong(app.title, window.number)
      : app.title;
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
