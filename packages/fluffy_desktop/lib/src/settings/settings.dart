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
  });

  final DesktopController controller;
  final DesktopPreferences preferences;
  final bool allowSnap, showClock, allowWallpaper;

  /// Enable if the host checks DesktopPreferences.restoreOnStart at startup.
  final bool allowStartupRestore;

  /// Enable when the desktop has a notification provider, to list its
  /// shortcut.
  final bool allowNotifications;

  @override
  State<DesktopSettings> createState() => _DesktopSettingsState();
}

enum _Page {
  appearance('Appearance', LucideIcons.palette),
  windows('Dock & windows', LucideIcons.panelsTopLeft),
  shortcuts('Shortcuts', LucideIcons.keyboard);

  const _Page(this.label, this.icon);
  final String label;
  final IconData icon;
}

typedef _Setting = ({_Page page, String keywords, Widget control});

class _DesktopSettingsState extends State<DesktopSettings> {
  final _searchBar = GlobalKey(debugLabel: 'Settings search');
  final _search = TextEditingController();
  final _focus = FocusNode(debugLabel: 'Search settings');
  final _scroll = ScrollController();
  _Page _page = _Page.appearance;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _search.addListener(_updateQuery);
  }

  @override
  void dispose() {
    _search.dispose();
    _focus.dispose();
    _scroll.dispose();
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
    final keys = prefs.keymap;
    _Setting row(_Page page, String label, Widget child) => (
      page: page,
      keywords: '${page.label} $label'.toLowerCase(),
      control: child,
    );
    _Setting toggle(
      _Page page,
      String label,
      String terms,
      IconData icon,
      bool enabled,
      ValueChanged<bool> onChange,
    ) => row(
      page,
      '$label $terms',
      _Toggle(label: label, icon: icon, value: enabled, onChange: onChange),
    );
    yield toggle(
      _Page.appearance,
      'Dark theme',
      'light mode color',
      LucideIcons.moon,
      prefs.dark,
      (v) => prefs.dark = v,
    );
    yield row(
      _Page.appearance,
      'Accent color ${DesktopAccent.values.map((v) => v.label).join(' ')}',
      _AccentPicker(prefs),
    );
    if (widget.allowWallpaper) {
      yield row(
        _Page.appearance,
        'Wallpaper background picture photo image custom fill fit ${DesktopWallpaper.values.map((v) => v.label).join(' ')}',
        _WallpaperPicker(prefs),
      );
    }
    yield toggle(
      _Page.appearance,
      'Transparency',
      'blur frosted glass',
      LucideIcons.droplets,
      prefs.translucent,
      (v) => prefs.translucent = v,
    );
    yield toggle(
      _Page.appearance,
      'Glass windows',
      'liquid glass transparent title bar blur',
      LucideIcons.sparkles,
      prefs.glassWindows,
      (v) => prefs.glassWindows = v,
    );
    yield toggle(
      _Page.appearance,
      'Islands',
      'rounded panels cards gaps layout',
      LucideIcons.layoutDashboard,
      prefs.islands,
      (v) => prefs.islands = v,
    );
    yield row(
      _Page.appearance,
      'Corner radius rounded corners windows',
      _Choice(
        title: 'Corner radius',
        values: DesktopLook.radii,
        label: (v) => '${v.round()} px',
        selected: prefs.cornerRadius,
        onSelect: (v) => prefs.cornerRadius = v,
      ),
    );
    yield row(
      _Page.appearance,
      'Spacing gap between islands padding',
      _Choice(
        title: 'Spacing',
        values: DesktopLook.spacings,
        label: (v) => '${v.round()} px',
        selected: prefs.spacing,
        onSelect: (v) => prefs.spacing = v,
      ),
    );
    yield toggle(
      _Page.appearance,
      'Reduce motion',
      'disable animations accessibility',
      LucideIcons.zapOff,
      prefs.reduceMotion,
      (v) => prefs.reduceMotion = v,
    );
    if (widget.showClock) {
      yield toggle(
        _Page.windows,
        'Show clock',
        'date time',
        LucideIcons.clock,
        prefs.showClock,
        (v) => prefs.showClock = v,
      );
    }
    yield row(
      _Page.windows,
      'When windows cover the dock ${DockBehavior.values.map((v) => v.label).join(' ')} auto hide taskbar',
      _Choice(
        title: 'When windows cover the dock',
        values: DockBehavior.values,
        label: (v) => v.label,
        selected: prefs.dockBehavior,
        onSelect: (v) => prefs.dockBehavior = v,
      ),
    );
    yield toggle(
      _Page.windows,
      'Only for the active window',
      'dock cover focused',
      LucideIcons.appWindow,
      prefs.dockActiveOnly,
      (v) => prefs.dockActiveOnly = v,
    );
    yield row(
      _Page.windows,
      'Dock edge position ${DockEdge.values.map((v) => v.label).join(' ')}',
      _Choice(
        title: 'Dock edge',
        values: DockEdge.values,
        label: (v) => v.label,
        selected: prefs.dockEdge,
        onSelect: (v) => prefs.dockEdge = v,
      ),
    );
    yield row(
      _Page.windows,
      'Dock size icons bigger smaller',
      _DockSize(prefs),
    );
    yield row(
      _Page.windows,
      'Docked icon size strip small',
      _Choice(
        title: 'Docked icon size',
        values: DesktopPreferences.dockedSizes,
        label: (v) => '${v.round()} px',
        selected: prefs.dockedSize,
        onSelect: (v) => prefs.dockedSize = v,
      ),
    );
    yield row(
      _Page.windows,
      'Docked style strip length ${DockedStyle.values.map((v) => v.label).join(' ')}',
      _Choice(
        title: 'Docked style',
        values: DockedStyle.values,
        label: (v) => v.label,
        selected: prefs.dockedStyle,
        onSelect: (v) => prefs.dockedStyle = v,
      ),
    );
    yield toggle(
      _Page.windows,
      'Magnify on hover',
      'dock zoom enlarge icons',
      LucideIcons.zoomIn,
      prefs.dockMagnify,
      (v) => prefs.dockMagnify = v,
    );
    yield toggle(
      _Page.windows,
      'Open files with one click',
      'single click double click explorer folders tap',
      LucideIcons.mousePointerClick,
      prefs.singleClick,
      (v) => prefs.singleClick = v,
    );
    yield toggle(
      _Page.windows,
      'Open folders in the sidebar as you go',
      'expand tree sidebar folders click navigate',
      LucideIcons.listTree,
      prefs.expandOnGo,
      (v) => prefs.expandOnGo = v,
    );
    if (widget.allowSnap) {
      yield toggle(
        _Page.windows,
        'Snap at screen edges',
        'tile drag corners',
        LucideIcons.columns2,
        prefs.edgeSnap,
        (v) => prefs.edgeSnap = v,
      );
    }
    if (widget.controller.store != null) {
      yield row(
        _Page.windows,
        'Layout save restore window positions',
        _LayoutPanel(controller: widget.controller),
      );
    }
    if (widget.controller.store != null && widget.allowStartupRestore) {
      yield toggle(
        _Page.windows,
        'Open saved layout at startup',
        'restore on start resume',
        LucideIcons.history,
        prefs.restoreOnStart,
        (v) => prefs.restoreOnStart = v,
      );
    }
    final apps = widget.controller.provider.applications.toList();
    if (apps.isNotEmpty) {
      yield row(
        _Page.windows,
        'Pinned apps pin unpin taskbar ${apps.map((app) => app.title).join(' ')}',
        _PinnedApps(apps: apps, prefs: prefs),
      );
    }
    yield row(
      _Page.shortcuts,
      'Keyboard keymap profile standard navigation preset',
      _ShortcutProfiles(keys),
    );
    for (final command in DesktopCommand.values) {
      if (command.isSnap && !widget.allowSnap) continue;
      if (command == DesktopCommand.notifications &&
          !widget.allowNotifications) {
        continue;
      }
      yield row(
        _Page.shortcuts,
        'Keyboard keymap ${command.label} ${keys.label(command)} ${keys.isCustom(command) ? 'modified custom' : ''}',
        _ShortcutRow(keys: keys, command: command),
      );
    }
    yield row(
      _Page.shortcuts,
      'Keyboard keymap reset defaults',
      _ResetShortcuts(keys),
    );
  }

  Widget _navigation(bool rail, {bool plain = false}) {
    final colors = context.palette;
    final links = [
      for (final page in _Page.values)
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
          if (box.maxWidth < em * 23) {
            return DesktopMenuButton(
              label: 'Choose section',
              color: colors.primary,
              entries: () => [
                for (final page in _Page.values)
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
              for (final page in _Page.values)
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
      listenable: widget.preferences,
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
    final items = _catalog().where((row) {
      if (_query.isEmpty) return row.page == _page;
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
        for (final page in _Page.values)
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
                  item.control,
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

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: colors.sidebar,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: colors.hairline),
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
    return _Field(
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
  Widget build(BuildContext context) => _Field(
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
