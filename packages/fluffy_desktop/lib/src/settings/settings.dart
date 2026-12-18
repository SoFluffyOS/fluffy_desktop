import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../find_scope.dart';
import '../picture_wallpaper.dart';
import '../preferences.dart';

part 'appearance.dart';
part 'shortcuts.dart';

/// A page of settings a host adds to [DesktopSettings], after the
/// desktop's own. Its items are read each time Settings builds, so they show
/// the host's current values.
class SettingsSection {
  const SettingsSection({
    required this.label,
    required this.icon,
    required this.items,
    this.listenable,
  });

  final String label;
  final IconData icon;

  /// The section's settings, in order.
  final List<SettingsItem> Function() items;

  /// Builds the section again when it notifies, such as the object that
  /// holds the host's settings.
  final Listenable? listenable;
}

/// One setting in a [SettingsSection]. Build it with [SettingsToggle],
/// [SettingsChoice] or [SettingsField] to match the desktop's own settings.
class SettingsItem {
  const SettingsItem({
    required this.title,
    required this.builder,
    this.keywords = '',
    this.modified = false,
    this.reset,
  });

  /// Names the setting, for search and for its reset button.
  final String title;

  /// More words that find the setting, such as its choices.
  final String keywords;

  final WidgetBuilder builder;

  /// Whether the setting differs from its default. Settings marks it, and
  /// the mark puts back the default through [reset].
  final bool modified;

  final VoidCallback? reset;
}

/// A searchable settings window. Pass the same controller, preferences and
/// feature flags as the surrounding desktop. The host owns both objects.
class DesktopSettings extends StatefulWidget {
  const DesktopSettings({
    super.key,
    required this.controller,
    required this.preferences,
    this.allowSnap = true,
    this.showClock = true,
    this.allowWallpaper = true,
    this.allowStartupRestore = false,
    this.allowNotifications = false,
    this.sections = const [],
  });

  final DesktopController controller;
  final DesktopPreferences preferences;
  final bool allowSnap, showClock, allowWallpaper;

  /// Enable if the host checks DesktopPreferences.restoreOnStart at startup.
  final bool allowStartupRestore;

  /// Enable when the desktop has a notification provider, to list its
  /// shortcut.
  final bool allowNotifications;

  /// The host's own pages, after the desktop's.
  final List<SettingsSection> sections;

  @override
  State<DesktopSettings> createState() => _DesktopSettingsState();
}

/// A page in the Settings sidebar. Pages are the same when their labels are.
@immutable
class _Page {
  const _Page(this.label, this.icon, {this.section});

  final String label;
  final IconData icon;
  final SettingsSection? section;

  static const appearance = _Page('Appearance', LucideIcons.palette);
  static const windows = _Page('Dock & windows', LucideIcons.panelsTopLeft);
  static const shortcuts = _Page('Shortcuts', LucideIcons.keyboard);

  @override
  bool operator ==(Object other) => other is _Page && other.label == label;

  @override
  int get hashCode => label.hashCode;
}

class _Setting {
  const _Setting({
    required this.page,
    required this.title,
    required this.keywords,
    required this.control,
    this.modified = false,
    this.reset,
  });

  final _Page page;
  final String title, keywords;
  final Widget control;
  final bool modified;
  final VoidCallback? reset;
}

class _DesktopSettingsState extends State<DesktopSettings> {
  final _searchBar = GlobalKey(debugLabel: 'Settings search');
  final _search = TextEditingController();
  final _focus = FocusNode(debugLabel: 'Search settings');
  final _scroll = ScrollController();

  /// The values a fresh desktop starts with, to tell what was changed.
  late DesktopPreferences _defaults = widget.preferences.fresh();
  _Page _page = _Page.appearance;
  String _query = '';

  List<_Page> get _pages => [
    _Page.appearance,
    _Page.windows,
    _Page.shortcuts,
    for (final section in widget.sections)
      _Page(section.label, section.icon, section: section),
  ];

  @override
  void initState() {
    super.initState();
    _search.addListener(_updateQuery);
  }

  @override
  void didUpdateWidget(DesktopSettings old) {
    super.didUpdateWidget(old);
    if (old.preferences != widget.preferences) {
      _defaults.dispose();
      _defaults = widget.preferences.fresh();
    }
  }

  @override
  void dispose() {
    _search.dispose();
    _focus.dispose();
    _scroll.dispose();
    _defaults.dispose();
    super.dispose();
  }

  void _updateQuery() {
    final next = _search.text.trim().toLowerCase();
    if (next == _query) return;
    setState(() => _query = next);
    _toTop();
  }

  void _toTop() {
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _select(_Page page) {
    setState(() => _page = page);
    _search.clear();
    _focus.unfocus();
    _toTop();
  }

  Iterable<_Setting> _catalog() sync* {
    final prefs = widget.preferences;
    final initial = _defaults;
    final keys = prefs.keymap;
    _Setting row(
      _Page page,
      String title,
      String terms,
      Widget child, {
      bool modified = false,
      VoidCallback? reset,
    }) => _Setting(
      page: page,
      title: title,
      keywords: '${page.label} $title $terms ${modified ? 'modified' : ''}'
          .toLowerCase(),
      control: child,
      modified: modified,
      reset: reset,
    );
    _Setting toggle(
      _Page page,
      String label,
      String terms,
      IconData icon,
      bool enabled,
      bool initially,
      ValueChanged<bool> onChange,
    ) => row(
      page,
      label,
      terms,
      SettingsToggle(
        label: label,
        icon: icon,
        value: enabled,
        onChange: onChange,
      ),
      modified: enabled != initially,
      reset: () => onChange(initially),
    );
    _Setting choice<T>(
      _Page page,
      String title,
      String terms,
      List<T> values,
      String Function(T value) label,
      T selected,
      T initially,
      ValueChanged<T> onSelect,
    ) => row(
      page,
      title,
      '$terms ${values.map(label).join(' ')}',
      SettingsChoice<T>(
        title: title,
        values: values,
        label: label,
        selected: selected,
        onSelect: onSelect,
      ),
      modified: selected != initially,
      reset: () => onSelect(initially),
    );
    const appearance = _Page.appearance, windows = _Page.windows;
    yield toggle(
      appearance,
      'Dark theme',
      'light mode color',
      LucideIcons.moon,
      prefs.dark,
      initial.dark,
      (v) => prefs.dark = v,
    );
    yield row(
      appearance,
      'Accent color',
      DesktopAccent.values.map((v) => v.label).join(' '),
      _AccentPicker(prefs),
      modified: prefs.accent != initial.accent,
      reset: () => prefs.accent = initial.accent,
    );
    if (widget.allowWallpaper) {
      yield row(
        appearance,
        'Wallpaper',
        'background picture photo image custom fill fit ${DesktopWallpaper.values.map((v) => v.label).join(' ')}',
        _WallpaperPicker(prefs),
        modified: prefs.showPicture || prefs.wallpaper != initial.wallpaper,
        reset: () => prefs.wallpaper = initial.wallpaper,
      );
    }
    yield toggle(
      appearance,
      'Transparency',
      'blur frosted glass',
      LucideIcons.droplets,
      prefs.translucent,
      initial.translucent,
      (v) => prefs.translucent = v,
    );
    yield toggle(
      appearance,
      'Glass windows',
      'liquid glass transparent title bar blur',
      LucideIcons.sparkles,
      prefs.glassWindows,
      initial.glassWindows,
      (v) => prefs.glassWindows = v,
    );
    yield toggle(
      appearance,
      'Islands',
      'rounded panels cards gaps layout',
      LucideIcons.layoutDashboard,
      prefs.islands,
      initial.islands,
      (v) => prefs.islands = v,
    );
    yield choice(
      appearance,
      'Corner radius',
      'rounded corners windows',
      DesktopLook.radii,
      (v) => '${v.round()} px',
      prefs.cornerRadius,
      initial.cornerRadius,
      (v) => prefs.cornerRadius = v,
    );
    yield choice(
      appearance,
      'Spacing',
      'gap between islands padding',
      DesktopLook.spacings,
      (v) => '${v.round()} px',
      prefs.spacing,
      initial.spacing,
      (v) => prefs.spacing = v,
    );
    yield toggle(
      appearance,
      'Reduce motion',
      'disable animations accessibility',
      LucideIcons.zapOff,
      prefs.reduceMotion,
      initial.reduceMotion,
      (v) => prefs.reduceMotion = v,
    );
    if (widget.showClock) {
      yield toggle(
        windows,
        'Show clock',
        'date time',
        LucideIcons.clock,
        prefs.showClock,
        initial.showClock,
        (v) => prefs.showClock = v,
      );
    }
    yield choice(
      windows,
      'When windows cover the dock',
      'auto hide taskbar',
      DockBehavior.values,
      (v) => v.label,
      prefs.dockBehavior,
      initial.dockBehavior,
      (v) => prefs.dockBehavior = v,
    );
    yield toggle(
      windows,
      'Only for the active window',
      'dock cover focused',
      LucideIcons.appWindow,
      prefs.dockActiveOnly,
      initial.dockActiveOnly,
      (v) => prefs.dockActiveOnly = v,
    );
    yield choice(
      windows,
      'Dock edge',
      'position',
      DockEdge.values,
      (v) => v.label,
      prefs.dockEdge,
      initial.dockEdge,
      (v) => prefs.dockEdge = v,
    );
    yield row(
      windows,
      'Dock size',
      'icons bigger smaller',
      _DockSize(prefs),
      modified: prefs.dockSize != initial.dockSize,
      reset: () => prefs.dockSize = initial.dockSize,
    );
    yield row(
      windows,
      'Open app mark',
      'indicator dot bar running active app width length',
      _IndicatorLength(prefs),
      modified: prefs.indicator != initial.indicator,
      reset: () => prefs.indicator = initial.indicator,
    );
    yield choice(
      windows,
      'Docked icon size',
      'strip small',
      DesktopPreferences.dockedSizes,
      (v) => '${v.round()} px',
      prefs.dockedSize,
      initial.dockedSize,
      (v) => prefs.dockedSize = v,
    );
    yield choice(
      windows,
      'Docked style',
      'strip length',
      DockedStyle.values,
      (v) => v.label,
      prefs.dockedStyle,
      initial.dockedStyle,
      (v) => prefs.dockedStyle = v,
    );
    yield toggle(
      windows,
      'Magnify on hover',
      'dock zoom enlarge icons',
      LucideIcons.zoomIn,
      prefs.dockMagnify,
      initial.dockMagnify,
      (v) => prefs.dockMagnify = v,
    );
    yield toggle(
      windows,
      'Open files with one click',
      'single click double click explorer folders tap',
      LucideIcons.mousePointerClick,
      prefs.singleClick,
      initial.singleClick,
      (v) => prefs.singleClick = v,
    );
    yield toggle(
      windows,
      'Open folders in the sidebar as you go',
      'expand tree sidebar folders click navigate',
      LucideIcons.listTree,
      prefs.expandOnGo,
      initial.expandOnGo,
      (v) => prefs.expandOnGo = v,
    );
    if (widget.allowSnap) {
      yield toggle(
        windows,
        'Snap at screen edges',
        'tile drag corners',
        LucideIcons.columns2,
        prefs.edgeSnap,
        initial.edgeSnap,
        (v) => prefs.edgeSnap = v,
      );
    }
    if (widget.controller.store != null) {
      yield row(
        windows,
        'Layout',
        'save restore window positions',
        _LayoutPanel(controller: widget.controller),
      );
    }
    if (widget.controller.store != null && widget.allowStartupRestore) {
      yield toggle(
        windows,
        'Open saved layout at startup',
        'restore on start resume',
        LucideIcons.history,
        prefs.restoreOnStart,
        initial.restoreOnStart,
        (v) => prefs.restoreOnStart = v,
      );
    }
    final apps = widget.controller.provider.applications.toList();
    if (apps.isNotEmpty) {
      final unpinned = apps.where((app) => !prefs.isPinned(app.id)).toList();
      yield row(
        windows,
        'Pinned apps',
        'pin unpin taskbar ${apps.map((app) => app.title).join(' ')}',
        _PinnedApps(apps: apps, prefs: prefs),
        modified: unpinned.isNotEmpty,
        reset: () {
          for (final app in unpinned) {
            prefs.pin(app.id, pinned: true);
          }
        },
      );
    }
    final clashes = keys.conflicts(
      include: (command) =>
          (!command.isSnap || widget.allowSnap) &&
          (command != DesktopCommand.notifications ||
              widget.allowNotifications),
    );
    if (clashes.isNotEmpty) {
      yield _Setting(
        page: _Page.shortcuts,
        title: 'Conflicts',
        keywords: 'shortcuts keyboard keymap conflict conflicts',
        control: _ShortcutConflicts(keys: keys, conflicts: clashes),
      );
    }
    yield row(
      _Page.shortcuts,
      'Keyboard',
      'keymap profile standard navigation preset',
      _ShortcutProfiles(keys),
    );
    for (final command in DesktopCommand.values) {
      if (command.isSnap && !widget.allowSnap) continue;
      if (command == DesktopCommand.notifications &&
          !widget.allowNotifications) {
        continue;
      }
      final custom = keys.isCustom(command);
      yield row(
        _Page.shortcuts,
        command.label,
        'keyboard keymap ${keys.label(command)} ${custom ? 'custom' : ''}',
        _ShortcutRow(
          binding: () => _Binding.desktop(keys, command),
          label: keys.label(command),
          custom: custom,
        ),
        modified: custom,
        reset: () => keys.resetCommand(command),
      );
    }
    for (final app in keys.apps) {
      // Shows only while browsing: each command names its app for search.
      yield _Setting(
        page: _Page.shortcuts,
        title: app.title,
        keywords: '',
        control: _ShortcutGroup(app.title),
      );
      for (final command in app.commands) {
        final custom = keys.isAppCustom(command);
        final label = [
          for (final chord in keys.appBindings(command))
            KeyChords.describe(chord),
        ];
        yield row(
          _Page.shortcuts,
          command.label,
          'keyboard keymap ${app.title} ${label.join(' ')} ${custom ? 'custom' : ''}',
          _ShortcutRow(
            binding: () => _Binding.app(keys, app, command),
            label: label.isEmpty ? 'Unassigned' : label.join(', '),
            custom: custom,
          ),
          modified: custom,
          reset: () => keys.resetApp(app, command),
        );
      }
    }
    yield row(
      _Page.shortcuts,
      'Reset shortcuts',
      'keyboard keymap defaults',
      _ResetShortcuts(keys),
    );
    for (final page in _pages) {
      final section = page.section;
      if (section == null) continue;
      for (final item in section.items()) {
        yield row(
          page,
          item.title,
          item.keywords,
          Builder(builder: item.builder),
          modified: item.modified && item.reset != null,
          reset: item.reset,
        );
      }
    }
  }

  Widget _navigation(bool rail, {bool plain = false}) {
    final colors = context.palette;
    final links = [
      for (final page in _pages)
        Semantics(
          selected: _query.isEmpty && _page == page,
          child: DesktopButton(
            onPressed: () => _select(page),
            color: _query.isEmpty && _page == page ? colors.primary : null,
            background: _query.isEmpty && _page == page
                ? colors.selected
                : null,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              spacing: 8,
              children: [
                Icon(page.icon, size: 18),
                Expanded(
                  child: Text(
                    page.label,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
    ];
    if (rail) {
      return Container(
        width: 178,
        decoration: plain
            ? null
            : BoxDecoration(
                color: colors.sidebar,
                border: Border(right: BorderSide(color: colors.hairline)),
              ),
        child: SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 5,
            children: links,
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: LayoutBuilder(
        builder: (context, box) {
          final em = MediaQuery.textScalerOf(context).scale(13);
          if (box.maxWidth < em * 23 || _pages.length > 3) {
            return DesktopMenuButton(
              label: 'Choose section',
              color: colors.primary,
              entries: () => [
                for (final page in _pages)
                  MenuEntry(
                    label: page.label,
                    icon: page.icon,
                    onSelected: () => _select(page),
                  ),
              ],
              child: Row(
                children: [
                  Icon(_page.icon, size: 19),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _page.label,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  const Icon(LucideIcons.chevronDown, size: 18),
                ],
              ),
            );
          }
          return Row(
            children: [
              for (final page in _pages)
                Expanded(
                  flex: page == _Page.windows ? 4 : 3,
                  child: Semantics(
                    selected: _page == page,
                    child: DesktopButton(
                      onPressed: () => _select(page),
                      width: double.infinity,
                      color: _page == page ? colors.primary : null,
                      background: _page == page ? colors.selected : null,
                      padding: const EdgeInsets.symmetric(
                        vertical: 11,
                        horizontal: 3,
                      ),
                      child: Text(
                        page.label,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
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

  @override
  Widget build(BuildContext context) => FindScope(
    controller: _search,
    search: _focus,
    onFind: _toTop,
    onDismiss: _query.isEmpty ? null : _search.clear,
    child: ListenableBuilder(
      listenable: Listenable.merge([
        widget.preferences,
        for (final section in widget.sections) section.listenable,
      ]),
      builder: (context, _) => LayoutBuilder(builder: _body),
    ),
  );

  Widget _body(BuildContext context, BoxConstraints box) {
    final largeText = MediaQuery.textScalerOf(context).scale(14) > 18;
    final rail = box.maxWidth >= 578 && !largeText;
    final short = box.maxHeight < (largeText ? 310 : 222);
    final inset = box.maxWidth < 340 ? 10.0 : 16.0;
    final colors = context.palette;
    final terms = _query
        .split(RegExp(r'[\s+]+'))
        .where((v) => v.isNotEmpty)
        .toList();
    // A host section that went away leaves the first page showing.
    final current = _pages.contains(_page) ? _page : _Page.appearance;
    final items = _catalog().where((row) {
      if (_query.isEmpty) return row.page == current;
      // Match complete chords without matching "L" inside "Ctrl".
      if (_query.contains('+')) {
        return row.keywords
            .replaceAll(' ', '')
            .contains(_query.replaceAll(' ', ''));
      }
      return terms.every(row.keywords.contains);
    }).toList();
    final search = Column(
      key: _searchBar,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DesktopSearch(
          controller: _search,
          focusNode: _focus,
          hint: 'Search settings',
        ),
        if (!rail && _query.isEmpty) _navigation(false),
      ],
    );
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (short) search,
        if (_query.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Text(
              items.isEmpty
                  ? 'No matching settings'
                  : '${items.length} ${items.length == 1 ? 'result' : 'results'}',
              style: TextStyle(fontSize: 13, color: colors.secondaryText),
            ),
          ),
        for (final page in _pages)
          if (items.any((e) => e.page == page)) ...[
            if (rail || _query.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 4),
                child: Semantics(
                  header: true,
                  child: Text(
                    page.label,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            _SettingsGroup(
              children: [
                for (final item in items.where((e) => e.page == page))
                  _Marked(setting: item),
                if (_query.isEmpty &&
                    page != _Page.shortcuts &&
                    items.any((e) => e.page == page && e.reset != null))
                  _ResetPage(
                    page: page,
                    settings: [...items.where((e) => e.page == page)],
                  ),
              ],
            ),
          ],
      ],
    );
    final main = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!short)
          Padding(
            padding: EdgeInsets.fromLTRB(inset, inset, inset, 4),
            child: search,
          ),
        Expanded(
          child: SingleChildScrollView(
            controller: _scroll,
            padding: EdgeInsets.fromLTRB(
              inset,
              short ? inset : 0,
              inset,
              inset + 10,
            ),
            child: content,
          ),
        ),
      ],
    );
    final look = DesktopLook.of(context);
    // Islands of its own only where its window gives it the whole body.
    final apart =
        look.islands && (WindowSurface.maybeOf(context)?.islands ?? true);
    if (!apart) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (rail) _navigation(true),
          Expanded(key: const ValueKey('settings-content'), child: main),
        ],
      );
    }
    // The sidebar lets glass through, as on a Mac.
    final shade = look.sidebarFill(colors.sidebar);
    return Padding(
      padding: EdgeInsets.fromLTRB(look.spacing, 0, look.spacing, look.spacing),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: look.spacing,
        children: [
          if (rail)
            DesktopIsland(color: shade, child: _navigation(true, plain: true)),
          Expanded(
            key: const ValueKey('settings-content'),
            child: DesktopIsland(color: look.fill(colors.surface), child: main),
          ),
        ],
      ),
    );
  }
}

/// A setting, with a bar beside it while it differs from its default. The
/// bar puts the default back. It sits in the margin, so nothing moves when
/// it shows.
class _Marked extends StatefulWidget {
  const _Marked({required this.setting});
  final _Setting setting;

  @override
  State<_Marked> createState() => _MarkedState();
}

class _MarkedState extends State<_Marked> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final setting = widget.setting;
    final reset = setting.reset;
    if (!setting.modified || reset == null) return setting.control;
    final colors = context.palette;
    return Stack(
      children: [
        setting.control,
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          width: 13,
          child: FluffyTooltip(
            message: 'Modified · Select to reset',
            child: Semantics(
              button: true,
              label: 'Reset ${setting.title} to default',
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) => setState(() => _hovered = true),
                onExit: (_) => setState(() => _hovered = false),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: reset,
                  excludeFromSemantics: true,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      _hovered ? 4 : 5,
                      12,
                      _hovered ? 4 : 5,
                      12,
                    ),
                    child: DecoratedBox(
                      decoration: roundedDecoration(
                        BorderRadius.circular(2),
                        color: colors.primary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Puts back the defaults of every setting on a page, after asking.
class _ResetPage extends StatelessWidget {
  const _ResetPage({required this.page, required this.settings});
  final _Page page;
  final List<_Setting> settings;

  Iterable<_Setting> get _changed =>
      settings.where((s) => s.modified && s.reset != null);

  Future<void> _confirm(BuildContext context) async {
    final changed = _changed.toList();
    final reset = await DialogCard.show<bool>(
      context,
      builder: (context) => DesktopDialog(
        title: 'Reset ${page.label}?',
        actions: DialogActions(
          cancel: DialogActions.button(
            label: 'Cancel',
            onPressed: () => Navigator.pop(context, false),
          ),
          primary: DialogActions.button(
            label: 'Reset',
            isPrimary: true,
            onPressed: () => Navigator.pop(context, true),
          ),
        ),
        child: Text(
          changed.length == 1
              ? 'Put back the default for ${changed.single.title}.'
              : 'Put back the defaults for the ${changed.length} settings you changed on this page.',
        ),
      ),
    );
    if (reset != true) return;
    for (final setting in changed) {
      setting.reset!();
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Button(
        variant: ButtonVariant.ghost,
        onPressed: _changed.isEmpty ? null : () => _confirm(context),
        icon: const Icon(LucideIcons.rotateCcw, size: 16),
        label: 'Reset ${page.label}',
      ),
    ),
  );
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final islands = DesktopLook.of(context).islands;
    return Container(
      decoration: roundedDecoration(
        BorderRadius.circular(13),
        color: colors.sidebar,
        side: islands ? BorderSide.none : BorderSide(color: colors.hairline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (index, child) in children.indexed) ...[
            if (index > 0)
              FluffyDivider(
                extent: 1,
                indent: 13,
                endIndent: 13,
                color: colors.hairline,
              ),
            child,
          ],
        ],
      ),
    );
  }
}

class _LayoutPanel extends StatefulWidget {
  const _LayoutPanel({required this.controller});
  final DesktopController controller;
  @override
  State<_LayoutPanel> createState() => _LayoutPanelState();
}

class _LayoutPanelState extends State<_LayoutPanel> {
  String? _status;
  void _save() {
    final saved = widget.controller.saveLayout();
    if (mounted) {
      setState(
        () => _status = saved ? 'Layout saved' : 'Could not save layout',
      );
    }
  }

  void _restore() {
    final restored = widget.controller.restoreLayout();
    if (mounted) {
      setState(
        () =>
            _status = restored ? 'Layout restored' : 'Could not restore layout',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final stored = widget.controller.readLayout();
    final status = stored == null
        ? 'Could not read layout. Select Restore layout to retry.'
        : _status;
    return SettingsField(
      title: 'Window layout',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Save open apps and window positions. Drafts stay in memory.',
            style: TextStyle(
              fontSize: 12,
              color: context.palette.secondaryText,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Button(
                variant: ButtonVariant.ghost,
                onPressed: stored == null ? null : _save,
                label: 'Save layout',
              ),
              Button(
                variant: ButtonVariant.ghost,
                onPressed: stored?.isEmpty == true ? null : _restore,
                label: 'Restore layout',
              ),
            ],
          ),
          if (status != null) ...[
            const SizedBox(height: 8),
            Semantics(
              liveRegion: true,
              child: Text(
                status,
                style: TextStyle(color: context.palette.primary, fontSize: 12),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PinnedApps extends StatelessWidget {
  const _PinnedApps({required this.apps, required this.prefs});
  final List<Application> apps;
  final DesktopPreferences prefs;
  @override
  Widget build(BuildContext context) => SettingsField(
    title: 'Pinned apps',
    child: Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final app in apps)
          ChoicePill(
            label: app.title,
            selected: prefs.isPinned(app.id),
            onPressed: () => prefs.pin(app.id, pinned: !prefs.isPinned(app.id)),
          ),
      ],
    ),
  );
}
