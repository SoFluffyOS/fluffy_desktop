import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'centre_of.dart';
import 'l10n.dart';

/// The launcher's frame: a glass panel in the middle of the desktop, at
/// most 680 by 620 points, that takes the keyboard. [child] is usually an
/// [AppLauncher], or the host's own.
class LauncherPanel extends StatelessWidget {
  const LauncherPanel({super.key, required this.child, this.glass = true});

  final Widget child;

  /// Whether the panel is frosted glass, or solid.
  final bool glass;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680, maxHeight: 620),
        child: GlassPanel(
          radius: DesktopLook.of(context).radius,
          blur: glass,
          child: FocusScope(autofocus: true, child: child),
        ),
      ),
    ),
  );
}

/// A window that's open, as the launcher lists it, with the host's own id
/// of type [T].
@immutable
class LauncherWindow<T> {
  const LauncherWindow({
    required this.id,
    required this.app,
    required this.label,
  });

  final T id;
  final Application app;

  /// Its name in the list, such as "Notes 2".
  final String label;
}

/// Search-first: type to filter the apps, Enter opens the first match,
/// and the arrow keys move through them. Without a search it also lists
/// the open [windows] and the [recent] apps that aren't open. [T] is the
/// host's type of window id.
class AppLauncher<T> extends StatefulWidget {
  const AppLauncher({
    super.key,
    required this.apps,
    required this.appIcon,
    required this.onLaunch,
    this.windows = const [],
    this.recent = const [],
    this.onSelectWindow,
    this.isPinned,
    this.onAppMenu,
    this.shortcut,
    this.section,
  });

  /// The host's own row, above the open windows, such as the apps open on
  /// a phone. Hidden while searching.
  final LauncherSection? section;

  /// Every app; the ones that aren't listed stay out.
  final List<Application> apps;

  /// The open windows, newest first.
  final List<LauncherWindow<T>> windows;

  /// Apps opened lately, newest first.
  final List<AppId> recent;

  /// An app's icon at a size in points.
  final Widget Function(AppId app, double size) appIcon;

  /// Called with the app to open.
  final ValueChanged<AppId> onLaunch;

  /// Called with the open window to bring forward.
  final ValueChanged<T>? onSelectWindow;

  /// Whether an app is pinned, read to screen readers; null leaves it out.
  final bool Function(Application app)? isPinned;

  /// Opens an app's menu at a point on screen, on a right-click or a long
  /// press.
  final void Function(BuildContext context, Application app, Offset point)?
  onAppMenu;

  /// The keys that open the launcher, in words, such as "Ctrl + Space".
  final String? shortcut;

  @override
  State<AppLauncher<T>> createState() => _LauncherState<T>();
}

class _LauncherState<T> extends State<AppLauncher<T>> {
  final _query = TextEditingController();
  final _scroll = ScrollController();
  late final FocusNode _search;

  /// The search as typed, and as it's compared: in lower case and without
  /// accents.
  String _typed = '', _filter = '';
  int _index = 0;
  int _columns = 1;

  /// The apps whose names hold the search: names that start with it
  /// first, then those with a word that does, then the rest. Last come the
  /// apps with another name for it, such as the command that starts them.
  /// Each group is in alphabetical order. Enter opens the first, so "g"
  /// opens Gmail, not Settings.
  List<Application> get _matches {
    final found = [
      for (final app in widget.apps)
        if (app.listed)
          if (_rank(app) case final rank?)
            (app: app, rank: rank, name: app.title.toLowerCase()),
    ];
    found.sort((a, b) {
      final ranked = a.rank.compareTo(b.rank);
      return ranked != 0 ? ranked : a.name.compareTo(b.name);
    });
    return [for (final match in found) match.app];
  }

  /// How well [app] matches the search, from 0 for the best, or null when
  /// it doesn't. Accents don't have to be typed; a name that has them as
  /// typed comes first among its equals.
  int? _rank(Application app) {
    final place = _place(app);
    if (place == null) return null;
    final typed = _typed.toLowerCase();
    return place * 2 + (app.title.toLowerCase().contains(typed) ? 0 : 1);
  }

  /// Where the search is in [app]'s names: 0 for the start of its title.
  int? _place(Application app) {
    final title = plainText(app.title);
    if (title.startsWith(_filter)) return 0;
    if (_startsWord(title, RegExp(r'[\s\-_.]+'))) return 1;
    if (title.contains(_filter)) return 2;
    // Only from the start of a word: nobody sees these, so a match in the
    // middle of one would look like a mistake. A dot is part of the word,
    // or "exe" would find every Windows program.
    final words = RegExp(r'[\s\-_]+');
    return app.keywords.any((k) {
          final keyword = plainText(k);
          return keyword.startsWith(_filter) || _startsWord(keyword, words);
        })
        ? 3
        : null;
  }

  bool _startsWord(String text, RegExp gap) =>
      text.split(gap).any((word) => word.startsWith(_filter));

  /// The names that apps from more than one place share, in lower case.
  Set<String> get _shared {
    final sources = <String, Set<String?>>{};
    for (final app in widget.apps) {
      if (!app.listed) continue;
      sources.putIfAbsent(app.title.toLowerCase(), () => {}).add(app.source);
    }
    return {
      for (final MapEntry(:key, :value) in sources.entries)
        if (value.length > 1) key,
    };
  }

  /// Where [app] comes from, when another app has its name.
  String? _sourceOf(Application app, Set<String> shared) =>
      shared.contains(app.title.toLowerCase()) ? app.source : null;

  @override
  void initState() {
    super.initState();
    _search = FocusNode(debugLabel: 'Find applications', onKeyEvent: _navigate);
    _query.addListener(_filterChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _search.requestFocus();
    });
  }

  @override
  void dispose() {
    _search.dispose();
    _query.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _filterChanged() {
    final typed = _query.text.trim();
    if (typed == _typed) return;
    setState(() {
      _typed = typed;
      _filter = plainText(typed);
      _index = 0;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _submit() {
    if (!mounted) return;
    final matches = _matches;
    if (matches.isNotEmpty) {
      widget.onLaunch(matches[_index.clamp(0, matches.length - 1)].id);
    }
  }

  KeyEventResult _navigate(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent || !_query.value.composing.isCollapsed) {
      return KeyEventResult.ignored;
    }
    // With a modifier, the arrows edit the search: Shift selects, Alt and
    // Cmd move by word and to the ends.
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isControlPressed ||
        keyboard.isAltPressed ||
        keyboard.isMetaPressed ||
        keyboard.isShiftPressed) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter) {
      if (event is KeyDownEvent) _submit();
      return KeyEventResult.handled;
    }
    final step = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowDown => _columns,
      LogicalKeyboardKey.arrowUp => -_columns,
      LogicalKeyboardKey.arrowLeft => -1,
      LogicalKeyboardKey.arrowRight => 1,
      _ => 0,
    };
    if (step == 0) return KeyEventResult.ignored;
    final count = _matches.length;
    if (count == 0) return KeyEventResult.ignored;
    setState(() => _index = (_index + step).clamp(0, count - 1));
    return KeyEventResult.handled;
  }

  Widget _heading(String label) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
    child: Text(
      label,
      style: TextStyle(
        color: context.palette.secondaryText,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  /// One of the host's apps: pressed, it runs; ✕ closes it; right-click or
  /// a long press opens its menu.
  Widget _item(LauncherItem item) {
    final colors = context.palette;
    void menu(Offset point) {
      if (item.menu.isEmpty) return;
      unawaited(
        showDesktopMenu(
          context,
          position: point,
          label: item.label,
          entries: item.menu,
        ),
      );
    }

    return GestureDetector(
      onSecondaryTapUp: (details) => menu(details.globalPosition),
      onLongPressStart: (details) => menu(details.globalPosition),
      child: DesktopButton(
        onPressed: item.onPressed,
        semanticLabel: item.label,
        background: colors.well,
        padding: EdgeInsets.fromLTRB(7, 6, item.onClose == null ? 12 : 4, 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            widget.appIcon(item.app, 26),
            Flexible(
              child: Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13),
              ),
            ),
            if (item.onClose case final onClose?)
              DesktopIconButton(
                label: item.closeLabel ?? shellL10n().notificationsClose,
                icon: LucideIcons.x,
                size: 22,
                iconSize: 13,
                radius: 7,
                onPressed: onClose,
              ),
          ],
        ),
      ),
    );
  }

  Widget _chip(
    Application app,
    VoidCallback onPressed, {
    String? label,
    String? source,
  }) {
    final colors = context.palette;
    final title = label ?? app.title;
    return DesktopButton(
      onPressed: onPressed,
      background: colors.well,
      padding: const EdgeInsets.fromLTRB(7, 6, 12, 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          widget.appIcon(app.id, 26),
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13),
            ),
          ),
          if (source != null)
            Text(
              source,
              style: TextStyle(fontSize: 12, color: colors.secondaryText),
            ),
        ],
      ),
    );
  }

  Widget _icon(Application app, int index, String? source) {
    final colors = context.palette;
    final selected = index == _index;
    final pinned = widget.isPinned?.call(app);
    if (selected && _index > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _index == index) {
          final element = _highlight.currentContext;
          if (element != null) Scrollable.ensureVisible(element, alignment: .5);
        }
      });
    }
    void menu(Offset point) => widget.onAppMenu?.call(context, app, point);
    // As in the dock: the app's name, its pinned state and its long-press
    // menu are one control for assistive technology, not two, and the
    // menu's gestures add no tap of their own.
    return MergeSemantics(
      key: selected ? _highlight : ValueKey(app.id.value),
      child: GestureDetector(
        excludeFromSemantics: true,
        onSecondaryTapUp: (details) => menu(details.globalPosition),
        onLongPressStart: (details) => menu(details.globalPosition),
        child: Semantics(
          selected: selected,
          onLongPress: switch (widget.onAppMenu) {
            null => null,
            _ => () => menu(centreOf(context)),
          },
          hint: switch (pinned) {
            null => null,
            true => shellL10n().launcherPinned,
            false => shellL10n().launcherNotPinned,
          },
          child: DesktopButton(
            onPressed: () => widget.onLaunch(app.id),
            width: double.infinity,
            height: double.infinity,
            radius: 13,
            padding: const EdgeInsets.all(6),
            background: selected ? colors.selected : null,
            side: selected
                ? BorderSide(
                    color: colors.primary.withValues(alpha: .75),
                    width: 1.4,
                  )
                : BorderSide.none,
            child: Column(
              children: [
                // From the top, so the icons in a row stay level when one
                // app has a second line.
                const SizedBox(height: 8),
                widget.appIcon(app.id, 44),
                SizedBox(height: source == null ? 6 : 3),
                Flexible(
                  flex: 5,
                  child: Text(
                    app.title,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      height: source == null ? null : 1.15,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (source != null)
                  Flexible(
                    flex: 4,
                    child: Text(
                      source,
                      style: TextStyle(
                        fontSize: 10.5,
                        height: 1.1,
                        color: colors.secondaryText,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  final _highlight = GlobalKey(debugLabel: 'Launcher selection');

  @override
  Widget build(BuildContext context) {
    final apps = _matches;
    final shared = _shared;
    final running = widget.windows;
    final recent = widget.recent
        .where((id) => !running.any((w) => w.app.id == id))
        .map((id) => apps.where((app) => app.id == id).firstOrNull)
        .whereType<Application>()
        .take(4)
        .toList();
    final colors = context.palette;
    final binding = widget.shortcut;
    return LayoutBuilder(
      builder: (context, box) {
        final compact = box.maxWidth < 480 || box.maxHeight < 300;
        final padding = compact ? 10.0 : 14.0;
        _columns = ((box.maxWidth - padding * 2) / 98).floor().clamp(1, 6);
        final tileWidth =
            (box.maxWidth - padding * 2 - (_columns - 1) * 6) / _columns;
        return Padding(
          padding: EdgeInsets.all(padding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (box.maxHeight > 75)
                DesktopSearch(
                  controller: _query,
                  focusNode: _search,
                  hint: shellL10n().launcherSearch,
                  onSubmitted: (_) => _submit(),
                  trailing: compact || binding == null
                      ? null
                      : Padding(
                          padding: const EdgeInsets.all(12),
                          child: ShortcutCaps(binding),
                        ),
                ),
              Flexible(
                child: SingleChildScrollView(
                  controller: _scroll,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.section case final section?
                          when _filter.isEmpty && section.items.isNotEmpty) ...[
                        _heading(section.title),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final item in section.items) _item(item),
                          ],
                        ),
                      ],
                      if (_filter.isEmpty &&
                          running.isNotEmpty &&
                          box.maxHeight >= 260) ...[
                        _heading(shellL10n().launcherOpenWindows),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final window in running)
                              _chip(
                                window.app,
                                () => widget.onSelectWindow?.call(window.id),
                                label: window.label,
                                source: _sourceOf(window.app, shared),
                              ),
                          ],
                        ),
                      ],
                      if (_filter.isEmpty && recent.isNotEmpty && !compact) ...[
                        _heading(shellL10n().launcherRecent),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final app in recent)
                              _chip(
                                app,
                                () => widget.onLaunch(app.id),
                                source: _sourceOf(app, shared),
                              ),
                          ],
                        ),
                      ],
                      if (apps.isEmpty)
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            _filter.isEmpty
                                ? shellL10n().launcherNoApps
                                : shellL10n().launcherNoMatches,
                            textAlign: TextAlign.center,
                          ),
                        )
                      else ...[
                        _heading(
                          _filter.isEmpty
                              ? shellL10n().launcherAllApps
                              : shellL10n().launcherResults,
                        ),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final (index, app) in apps.indexed)
                              SizedBox(
                                width: math.max(0, tileWidth),
                                height: 94,
                                child: _icon(
                                  app,
                                  index,
                                  _sourceOf(app, shared),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (!compact) ...[
                const SizedBox(height: 12),
                FluffyDivider(extent: 1, color: colors.hairline),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        shellL10n().launcherKeys,
                        style: TextStyle(
                          fontSize: 12,
                          color: colors.secondaryText,
                        ),
                      ),
                    ),
                    Text(
                      shellL10n().launcherAppCount(apps.length),
                      style: TextStyle(
                        fontSize: 12,
                        color: colors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

/// A row of the host's own in the launcher, above the open windows.
@immutable
class LauncherSection {
  const LauncherSection({required this.title, required this.items});
  final String title;
  final List<LauncherItem> items;
}

/// One app in a [LauncherSection], such as one open on a phone.
@immutable
class LauncherItem {
  const LauncherItem({
    required this.app,
    required this.label,
    required this.onPressed,
    this.onClose,
    this.closeLabel,
    this.menu = const [],
  });

  /// Its icon comes from the launcher's own.
  final AppId app;
  final String label;
  final VoidCallback onPressed;

  /// Shows a ✕, named [closeLabel], that runs it.
  final VoidCallback? onClose;
  final String? closeLabel;

  /// What right-click or a long press offers.
  final List<MenuEntry> menu;
}
