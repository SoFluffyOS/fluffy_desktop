part of '../fluffy_desktop.dart';

/// The windows a held switch steps through, frozen when it starts, and
/// the one chosen so far. Nothing changes on the desktop until the keys go
/// up: then the chosen window comes to the front, restored if it was
/// minimized, as Alt + Tab does on Windows and ⌘ + Tab on a Mac.
class _SwitchOrder {
  /// This desktop's windows, front first, minimized ones too.
  List<WindowId> order = const [];
  int _index = 0;

  /// The modifiers held when the switch started: letting go of any of them
  /// ends it. Shift only picks the direction.
  ({bool control, bool alt, bool meta}) _held = (
    control: false,
    alt: false,
    meta: false,
  );

  bool get open => order.isNotEmpty;
  WindowId get selected => order[_index];

  void clear() {
    order = const [];
    _index = 0;
  }

  bool get modifiersHeld {
    final keys = HardwareKeyboard.instance;
    final held = _held;
    if (!held.control && !held.alt && !held.meta) return false;
    return (!held.control || keys.isControlPressed) &&
        (!held.alt || keys.isAltPressed) &&
        (!held.meta || keys.isMetaPressed);
  }

  /// Takes out windows that closed or left this desktop meanwhile, keeping
  /// the choice on the window it was on, or the next. False when none is
  /// left to choose.
  bool keepTo(DesktopController controller) {
    final here = {
      for (final window in controller.windows)
        if (window.onCurrentDesktop) window.id,
    };
    if (order.every(here.contains)) return open;
    final chosen = selected;
    var index = _index;
    final kept = <WindowId>[];
    for (final (at, id) in order.indexed) {
      if (here.contains(id)) {
        kept.add(id);
        continue;
      }
      if (at < _index) index--;
    }
    order = kept;
    if (kept.isEmpty) return false;
    _index = kept.contains(chosen) ? kept.indexOf(chosen) : index;
    _index = _index.clamp(0, kept.length - 1);
    return true;
  }

  /// Moves the choice one window on, or back, starting the switch first.
  /// Null when there is nothing to switch to.
  WindowId? advance(DesktopController controller, bool backwards) {
    if (!open) {
      final windows = [
        for (final window in controller.windows.reversed)
          if (window.onCurrentDesktop) window,
      ];
      final nothingElse =
          windows.length == 1 && windows.single == controller.active;
      if (windows.isEmpty || nothingElse) return null;
      order = [for (final window in windows) window.id];
      // The front window is where the choice starts, unless all are
      // minimized: then the first press chooses the first of them.
      _index = switch ((controller.active, backwards)) {
        (null, false) => -1,
        _ => 0,
      };
      final keys = HardwareKeyboard.instance;
      _held = (
        control: keys.isControlPressed,
        alt: keys.isAltPressed,
        meta: keys.isMetaPressed,
      );
    }
    _index = (_index + (backwards ? -1 : 1)) % order.length;
    return selected;
  }

  /// Chooses [id], when it is one of the windows switched through.
  void choose(WindowId id) {
    final at = order.indexOf(id);
    if (at >= 0) _index = at;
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
    final chosen = windows[shell._switcher.selected];
    if (chosen == null) return const SizedBox.shrink();
    Widget switcher(String name) => WindowSwitcher<WindowId>(
      items: [
        for (final id in shell._switcher.order)
          if (windows[id] case final window?)
            SwitcherItem(
              id: window.id,
              label: window.app.multiple
                  ? shellL10n().windowNumbered(window.app.title, window.number)
                  : window.app.title,
              icon: (size) => shell.icon(window.app.id, size),
              minimized: window.minimized,
            ),
      ],
      selected: chosen.id,
      name: name,
      hint: _switchHint(shell.shortcuts),
      onSelect: shell.selectWindow,
      onCancel: () => shell._endSwitch(cancel: true),
      glass: shell.preferences.translucent,
    );
    final title = chosen.surface?.title;
    if (title == null) return switcher(_windowName(chosen, ''));
    return ValueListenableBuilder(
      valueListenable: title,
      builder: (context, value, _) => switcher(_windowName(chosen, value)),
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
