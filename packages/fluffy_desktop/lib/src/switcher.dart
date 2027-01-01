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
      // The active one first: windows that belong to it can be in front.
      final active = controller.active;
      order = [
        ?active?.id,
        for (final window in windows)
          if (window != active) window.id,
      ];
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
/// shows. Many a program's title has its name in it already.
String _windowName(DesktopWindow window, String title) {
  final app = window.app;
  if (title.trim().isNotEmpty) {
    return _saysName(title, app.title)
        ? title
        : desktopL10n().windowTitled(app.title, title);
  }
  return app.multiple
      ? desktopL10n().windowNumberedLong(app.title, window.number)
      : app.title;
}

/// Whether [title] has the name of its program, [app], in it. Before or
/// after a dash a shorter one counts too: `song.mp3 - mpv` is from "mpv
/// Media Player".
bool _saysName(String title, String app) {
  final text = title.toLowerCase(), name = app.trim().toLowerCase();
  if (text.contains(name)) return true;
  final parts = text.split(RegExp(r'\s+[-–—]\s+'));
  if (parts.length < 2) return false;
  final first = name.split(RegExp(r'\s+')).first;
  return {
    parts.first,
    parts.last,
  }.any((part) => part.split(RegExp(r'\s+')).contains(first));
}
