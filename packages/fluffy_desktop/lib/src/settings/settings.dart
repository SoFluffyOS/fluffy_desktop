import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../find_scope.dart';
import '../labels.dart';
import '../l10n.dart';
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
    this.id,
  });

  final String label;

  /// Tells the page apart from the others while its [label] follows the
  /// language, such as `linux`. Defaults to the label.
  final String? id;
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

/// Takes [DesktopSettings] to one of the host's pages, such as from a
/// notification. The host owns it.
class SettingsRoute extends ChangeNotifier {
  String? _asked;

  /// Shows the [SettingsSection] with [id]: at once where Settings is open,
  /// or when it opens next.
  void show(String id) {
    _asked = id;
    notifyListeners();
  }

  String? _take() {
    final asked = _asked;
    _asked = null;
    return asked;
  }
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
    this.allowClipboard = false,
    this.allowScreenshots = false,
    this.allowMedia = false,
    this.allowLanguage = true,
    this.sections = const [],
    this.route,
  });

  final DesktopController controller;
  final DesktopPreferences preferences;
  final bool allowSnap, showClock, allowWallpaper;

  /// Enable if the host checks DesktopPreferences.restoreOnStart at startup.
  final bool allowStartupRestore;

  /// Enable when the desktop has a notification provider, to list its
  /// shortcut.
  final bool allowNotifications;

  /// Whether the desktop has a clipboard history, so its shortcut shows.
  final bool allowClipboard;

  /// Lists the shortcut for a picture of the desktop, where the host keeps
  /// them.
  final bool allowScreenshots;

  /// Enable when the desktop has a media provider, to offer its controls on
  /// the wallpaper.
  final bool allowMedia;

  /// Lists **Language**. The host shows [DesktopPreferences.language] by
  /// passing it to its app root, such as `DesktopApp(language:)`. Turn it
  /// off when the host picks the language itself.
  final bool allowLanguage;

  /// The host's own pages, after the desktop's.
  final List<SettingsSection> sections;

  /// Lets the host choose the page. Null leaves it to the person.
  final SettingsRoute? route;

  @override
  State<DesktopSettings> createState() => _DesktopSettingsState();
}

/// A page in the Settings sidebar. Pages are the same when their ids are;
/// the label is looked up when it shows.
@immutable
class _Page {
  const _Page(this.id, this.icon, {this.section});

  _Page.of(SettingsSection section)
    : this(
        'section:${section.id ?? section.label}',
        section.icon,
        section: section,
      );

  final String id;
  final IconData icon;
  final SettingsSection? section;

  static const appearance = _Page('appearance', LucideIcons.palette);
  static const windows = _Page('windows', LucideIcons.panelsTopLeft);
  static const shortcuts = _Page('shortcuts', LucideIcons.keyboard);

  /// The page's name in the language on screen.
  String get label => labelIn(desktopL10n());

  /// The page's name in [l10n]'s language. A host's page has its own.
  String labelIn(DesktopLocalizations l10n) => switch (id) {
    'appearance' => l10n.settingsAppearance,
    'windows' => l10n.settingsDockWindows,
    'shortcuts' => l10n.settingsShortcuts,
    _ => section?.label ?? id,
  };

  @override
  bool operator ==(Object other) => other is _Page && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// Picks one string of the desktop's, so Settings can read it in the
/// language shown and in English.
typedef _Words = String Function(DesktopLocalizations l10n);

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
    for (final section in widget.sections) _Page.of(section),
  ];

  @override
  void initState() {
    super.initState();
    _search.addListener(_updateQuery);
    widget.route?.addListener(_follow);
    _page = _asked() ?? _page;
  }

  @override
  void didUpdateWidget(DesktopSettings old) {
    super.didUpdateWidget(old);
    if (old.preferences != widget.preferences) {
      _defaults.dispose();
      _defaults = widget.preferences.fresh();
    }
    if (old.route != widget.route) {
      old.route?.removeListener(_follow);
      widget.route?.addListener(_follow);
    }
  }

  /// The page the host asks for, if it's there.
  _Page? _asked() {
    final id = widget.route?._take();
    if (id == null) return null;
    return _pages.where((page) => page.id == 'section:$id').firstOrNull;
  }

  void _follow() {
    if (_asked() case final page?) _select(page);
  }

  @override
  void dispose() {
    widget.route?.removeListener(_follow);
    _search.dispose();
    _focus.dispose();
    _scroll.dispose();
    _defaults.dispose();
    super.dispose();
  }

  void _updateQuery() {
    final next = plainText(_search.text.trim());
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
    final l10n = context.desktopL10n;
    // A setting is found by its words in English too, whatever the
    // language shown.
    final english = lookupDesktopLocalizations(const Locale('en'));
    String words(_Words pick) {
      final shown = pick(l10n), other = pick(english);
      return shown == other ? shown : '$shown $other';
    }

    _Setting row(
      _Page page,
      _Words title,
      _Words terms,
      Widget child, {
      String extra = '',
      bool modified = false,
      VoidCallback? reset,
    }) => _Setting(
      page: page,
      title: title(l10n),
      keywords: plainText(
        [
          words(page.labelIn),
          words(title),
          words(terms),
          extra,
          if (modified) words((l) => l.settingsModifiedKeyword),
        ].join(' '),
      ),
      control: child,
      modified: modified,
      reset: reset,
    );
    _Setting toggle(
      _Page page,
      _Words label,
      _Words terms,
      IconData icon,
      bool enabled,
      bool initially,
      ValueChanged<bool> onChange,
    ) => row(
      page,
      label,
      terms,
      SettingsToggle(
        label: label(l10n),
        icon: icon,
        value: enabled,
        onChange: onChange,
      ),
      modified: enabled != initially,
      reset: () => onChange(initially),
    );
    _Setting choice<T>(
      _Page page,
      _Words title,
      _Words terms,
      List<T> values,
      String Function(T value) label,
      T selected,
      T initially,
      ValueChanged<T> onSelect,
    ) => row(
      page,
      title,
      terms,
      extra: values.map(label).join(' '),
      SettingsChoice<T>(
        title: title(l10n),
        values: values,
        label: label,
        selected: selected,
        onSelect: onSelect,
      ),
      modified: selected != initially,
      reset: () => onSelect(initially),
    );
    String pixels(double v) => l10n.pixels(v.round());
    const appearance = _Page.appearance, windows = _Page.windows;
    if (widget.allowLanguage) {
      yield choice<String>(
        appearance,
        (l) => l.settingsLanguage,
        (l) => l.settingsLanguageKeywords,
        [
          FluffyL10n.system,
          for (final language in FluffyL10n.languages) language.tag,
        ],
        (tag) => switch (FluffyL10n.language(tag)) {
          final language? => language.name,
          null => l10n.settingsLanguageSystem,
        },
        prefs.language,
        initial.language,
        (tag) => prefs.language = tag,
      );
    }
    yield choice(
      appearance,
      (l) => l.settingsTheme,
      (l) => l.settingsThemeKeywords,
      DesktopTheme.values,
      (v) => v.label,
      prefs.theme,
      initial.theme,
      (v) => prefs.theme = v,
    );
    yield row(
      appearance,
      (l) => l.settingsAccentColor,
      (l) => l.settingsAccentColorKeywords,
      extra: DesktopAccent.values.map((v) => v.label).join(' '),
      _AccentPicker(prefs),
      modified: prefs.accent != initial.accent,
      reset: () => prefs.accent = initial.accent,
    );
    if (widget.allowWallpaper) {
      yield row(
        appearance,
        (l) => l.settingsWallpaper,
        (l) => l.settingsWallpaperKeywords,
        extra: [
          for (final wallpaper in prefs.wallpapers) wallpaper.label,
          for (final fit in WallpaperFit.values) fit.label,
        ].join(' '),
        _WallpaperPicker(prefs),
        modified: prefs.showPicture || prefs.wallpaper != initial.wallpaper,
        reset: () => prefs.wallpaper = initial.wallpaper,
      );
    }
    yield toggle(
      appearance,
      (l) => l.settingsTransparency,
      (l) => l.settingsTransparencyKeywords,
      LucideIcons.droplets,
      prefs.translucent,
      initial.translucent,
      (v) => prefs.translucent = v,
    );
    yield toggle(
      appearance,
      (l) => l.settingsGlassWindows,
      (l) => l.settingsGlassWindowsKeywords,
      LucideIcons.sparkles,
      prefs.glassWindows,
      initial.glassWindows,
      (v) => prefs.glassWindows = v,
    );
    yield toggle(
      appearance,
      (l) => l.settingsIslands,
      (l) => l.settingsIslandsKeywords,
      LucideIcons.layoutDashboard,
      prefs.islands,
      initial.islands,
      (v) => prefs.islands = v,
    );
    yield choice(
      appearance,
      (l) => l.settingsCornerRadius,
      (l) => l.settingsCornerRadiusKeywords,
      DesktopLook.radii,
      pixels,
      prefs.cornerRadius,
      initial.cornerRadius,
      (v) => prefs.cornerRadius = v,
    );
    yield choice(
      appearance,
      (l) => l.settingsSpacing,
      (l) => l.settingsSpacingKeywords,
      DesktopLook.spacings,
      pixels,
      prefs.spacing,
      initial.spacing,
      (v) => prefs.spacing = v,
    );
    yield toggle(
      appearance,
      (l) => l.settingsReduceMotion,
      (l) => l.settingsReduceMotionKeywords,
      LucideIcons.zapOff,
      prefs.reduceMotion,
      initial.reduceMotion,
      (v) => prefs.reduceMotion = v,
    );
    yield toggle(
      appearance,
      (l) => l.settingsTouchMode,
      (l) => l.settingsTouchModeKeywords,
      LucideIcons.pointer,
      prefs.touchMode,
      initial.touchMode,
      (v) => prefs.touchMode = v,
    );
    yield toggle(
      windows,
      (l) => l.settingsDesktopIcons,
      (l) => l.settingsDesktopIconsKeywords,
      LucideIcons.layoutGrid,
      prefs.showDesktopIcons,
      initial.showDesktopIcons,
      (v) => prefs.showDesktopIcons = v,
    );
    yield choice(
      windows,
      (l) => l.settingsDesktopIconSize,
      (l) => l.settingsDesktopIconSizeKeywords,
      DesktopIconSize.values,
      (v) => v.label,
      prefs.desktopIconSize,
      initial.desktopIconSize,
      (v) => prefs.desktopIconSize = v,
    );
    if (widget.allowMedia) {
      yield toggle(
        windows,
        (l) => l.settingsMediaWidget,
        (l) => l.settingsMediaWidgetKeywords,
        LucideIcons.music,
        prefs.showMediaWidget,
        initial.showMediaWidget,
        (v) => prefs.showMediaWidget = v,
      );
    }
    yield toggle(
      windows,
      (l) => l.settingsDesktopBadge,
      (l) => l.settingsDesktopBadgeKeywords,
      LucideIcons.layers,
      prefs.desktopBadge,
      initial.desktopBadge,
      (v) => prefs.desktopBadge = v,
    );
    if (widget.showClock) {
      yield toggle(
        windows,
        (l) => l.settingsShowClock,
        (l) => l.settingsShowClockKeywords,
        LucideIcons.clock,
        prefs.showClock,
        initial.showClock,
        (v) => prefs.showClock = v,
      );
    }
    yield choice(
      windows,
      (l) => l.settingsDockBehavior,
      (l) => l.settingsDockBehaviorKeywords,
      DockBehavior.values,
      (v) => v.label,
      prefs.dockBehavior,
      initial.dockBehavior,
      (v) => prefs.dockBehavior = v,
    );
    yield toggle(
      windows,
      (l) => l.settingsDockActiveOnly,
      (l) => l.settingsDockActiveOnlyKeywords,
      LucideIcons.appWindow,
      prefs.dockActiveOnly,
      initial.dockActiveOnly,
      (v) => prefs.dockActiveOnly = v,
    );
    yield choice(
      windows,
      (l) => l.settingsDockEdge,
      (l) => l.settingsDockEdgeKeywords,
      DockEdge.values,
      (v) => v.label,
      prefs.dockEdge,
      initial.dockEdge,
      (v) => prefs.dockEdge = v,
    );
    yield row(
      windows,
      (l) => l.settingsDockSize,
      (l) => l.settingsDockSizeKeywords,
      _DockSize(prefs),
      modified: prefs.dockSize != initial.dockSize,
      reset: () => prefs.dockSize = initial.dockSize,
    );
    yield row(
      windows,
      (l) => l.settingsIndicator,
      (l) => l.settingsIndicatorKeywords,
      _IndicatorLength(prefs),
      modified: prefs.indicator != initial.indicator,
      reset: () => prefs.indicator = initial.indicator,
    );
    yield choice(
      windows,
      (l) => l.settingsDockedSize,
      (l) => l.settingsDockedSizeKeywords,
      DesktopPreferences.dockedSizes,
      pixels,
      prefs.dockedSize,
      initial.dockedSize,
      (v) => prefs.dockedSize = v,
    );
    yield choice(
      windows,
      (l) => l.settingsDockedStyle,
      (l) => l.settingsDockedStyleKeywords,
      DockedStyle.values,
      (v) => v.label,
      prefs.dockedStyle,
      initial.dockedStyle,
      (v) => prefs.dockedStyle = v,
    );
    yield toggle(
      windows,
      (l) => l.settingsMagnify,
      (l) => l.settingsMagnifyKeywords,
      LucideIcons.zoomIn,
      prefs.dockMagnify,
      initial.dockMagnify,
      (v) => prefs.dockMagnify = v,
    );
    yield toggle(
      windows,
      (l) => l.settingsSingleClick,
      (l) => l.settingsSingleClickKeywords,
      LucideIcons.mousePointerClick,
      prefs.singleClick,
      initial.singleClick,
      (v) => prefs.singleClick = v,
    );
    yield toggle(
      windows,
      (l) => l.settingsExpandOnGo,
      (l) => l.settingsExpandOnGoKeywords,
      LucideIcons.listTree,
      prefs.expandOnGo,
      initial.expandOnGo,
      (v) => prefs.expandOnGo = v,
    );
    if (widget.allowSnap) {
      yield toggle(
        windows,
        (l) => l.settingsEdgeSnap,
        (l) => l.settingsEdgeSnapKeywords,
        LucideIcons.columns2,
        prefs.edgeSnap,
        initial.edgeSnap,
        (v) => prefs.edgeSnap = v,
      );
    }
    if (widget.controller.store != null) {
      yield row(
        windows,
        (l) => l.settingsLayout,
        (l) => l.settingsLayoutKeywords,
        _LayoutPanel(controller: widget.controller),
      );
    }
    if (widget.controller.store != null && widget.allowStartupRestore) {
      yield toggle(
        windows,
        (l) => l.settingsRestoreOnStart,
        (l) => l.settingsRestoreOnStartKeywords,
        LucideIcons.history,
        prefs.restoreOnStart,
        initial.restoreOnStart,
        (v) => prefs.restoreOnStart = v,
      );
    }
    bool pinned(Application app) =>
        prefs.isPinned(app.id, byDefault: app.pinnedByDefault);
    // Apps that start out of the dock show here once pinned, so a host's
    // dozens of installed programs don't crowd the row.
    final apps = prefs.inDockOrder([
      for (final app in widget.controller.provider.applications)
        if (app.pinnedByDefault || pinned(app)) app,
    ]);
    if (apps.isNotEmpty) {
      final changed = apps
          .where((app) => pinned(app) != app.pinnedByDefault)
          .toList();
      yield row(
        windows,
        (l) => l.settingsPinnedApps,
        (l) => l.settingsPinnedAppsKeywords,
        extra: apps.map((app) => app.title).join(' '),
        _PinnedApps(apps: apps, prefs: prefs),
        modified: changed.isNotEmpty,
        reset: () {
          for (final app in changed) {
            prefs.pin(app.id, pinned: app.pinnedByDefault);
          }
        },
      );
    }
    final clashes = keys.conflicts(
      include: (command) =>
          (!command.isSnap || widget.allowSnap) &&
          (command != DesktopCommand.clipboard || widget.allowClipboard) &&
          (command != DesktopCommand.screenshot || widget.allowScreenshots) &&
          (command != DesktopCommand.notifications ||
              widget.allowNotifications),
    );
    if (clashes.isNotEmpty) {
      yield row(
        _Page.shortcuts,
        (l) => l.shortcutsConflicts,
        (l) => l.shortcutsConflictsKeywords,
        _ShortcutConflicts(keys: keys, conflicts: clashes),
      );
    }
    yield row(
      _Page.shortcuts,
      (l) => l.shortcutsKeyboard,
      (l) => l.shortcutsKeyboardKeywords,
      _ShortcutProfiles(keys),
    );
    for (final section in ShortcutSection.values) {
      final commands = [
        for (final command in section.commands)
          if ((!command.isSnap || widget.allowSnap) &&
              (command != DesktopCommand.clipboard || widget.allowClipboard) &&
              (command != DesktopCommand.screenshot ||
                  widget.allowScreenshots) &&
              (command != DesktopCommand.notifications ||
                  widget.allowNotifications))
            command,
      ];
      if (commands.isEmpty) continue;
      // Shows only while browsing, as an app's group does.
      yield _Setting(
        page: _Page.shortcuts,
        title: section.label,
        keywords: '',
        control: _ShortcutGroup(section.label),
      );
      for (final command in commands) {
        final custom = keys.isCustom(command);
        yield row(
          _Page.shortcuts,
          command.labelIn,
          (l) => l.shortcutsCommandKeywords,
          extra: [
            keys.keysOf(command),
            if (custom) words((l) => l.shortcutsCustomKeyword),
          ].join(' '),
          _ShortcutRow(
            binding: () => _Binding.desktop(keys, command),
            label: keys.keysOf(command),
            custom: custom,
          ),
          modified: custom,
          reset: () => keys.resetCommand(command),
        );
      }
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
          (_) => command.label,
          (l) => l.shortcutsCommandKeywords,
          extra: [
            app.title,
            ...label,
            if (custom) words((l) => l.shortcutsCustomKeyword),
          ].join(' '),
          _ShortcutRow(
            binding: () => _Binding.app(keys, app, command),
            label: label.isEmpty
                ? l10n.shortcutsUnassigned
                : FluffyL10n.join(label),
            custom: custom,
          ),
          modified: custom,
          reset: () => keys.resetApp(app, command),
        );
      }
    }
    yield row(
      _Page.shortcuts,
      (l) => l.shortcutsReset,
      (l) => l.shortcutsResetKeywords,
      _ResetShortcuts(keys),
    );
    for (final page in _pages) {
      final section = page.section;
      if (section == null) continue;
      for (final item in section.items()) {
        yield row(
          page,
          (_) => item.title,
          (_) => item.keywords,
          Builder(builder: item.builder),
          modified: item.modified && item.reset != null,
          reset: item.reset,
        );
      }
    }
  }

  /// Whether Settings sits on islands of its own: only where its window
  /// gives it the whole body.
  bool get _onIslands =>
      DesktopLook.of(context).islands &&
      (WindowSurface.maybeOf(context)?.islands ?? true);

  /// The gap round the sidebar's pages, the same on every side.
  static const _railGap = 10.0;

  Widget _navigation(bool rail, {bool plain = false}) {
    final colors = context.palette;
    final links = [
      for (final page in _pages)
        Semantics(
          selected: _query.isEmpty && _page == page,
          // The accent marks the page by its icon and background: in the
          // accent, its name would be too faint on the tint to read.
          child: DesktopButton(
            onPressed: () => _select(page),
            color: _query.isEmpty && _page == page ? colors.onSurface : null,
            background: _query.isEmpty && _page == page
                ? colors.selected
                : null,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            // On islands, nested in the sidebar's corners, the same gap on
            // every side.
            radius: _onIslands
                ? math.max(6.0, DesktopLook.of(context).islandRadius - _railGap)
                : 10,
            child: Row(
              spacing: 8,
              children: [
                Icon(
                  page.icon,
                  size: 18,
                  color: _query.isEmpty && _page == page
                      ? colors.primary
                      : null,
                ),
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
          padding: _onIslands
              ? const EdgeInsets.all(_railGap)
              : const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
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
              label: context.desktopL10n.settingsChooseSection,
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
                      color: _page == page ? colors.onSurface : null,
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
    // On islands, what sits [inset] in from the content island's corners
    // takes its radius less that gap, so the corners nest.
    final nested = _onIslands
        ? math.max(6.0, DesktopLook.of(context).islandRadius - inset)
        : null;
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
          hint: context.desktopL10n.settingsSearch,
          radius: nested,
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
                  ? context.desktopL10n.settingsNoMatches
                  : context.desktopL10n.settingsResults(items.length),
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
              radius: nested ?? 13,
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
    final apart = _onIslands;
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
    final colors = context.palette;
    // The control keeps its place in the tree whether or not it is marked,
    // so a slider being dragged off its default keeps the drag.
    return Stack(
      children: [
        setting.control,
        if (setting.modified && reset != null)
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 13,
            child: FluffyTooltip(
              message: context.desktopL10n.settingsModifiedTooltip,
              child: Semantics(
                button: true,
                label: context.desktopL10n.settingsResetToDefault(
                  setting.title,
                ),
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
      builder: (context) {
        final l10n = context.desktopL10n;
        return DesktopDialog(
          title: l10n.settingsResetPageTitle(page.label),
          actions: DialogActions(
            cancel: DialogActions.button(
              label: l10n.cancel,
              onPressed: () => Navigator.pop(context, false),
            ),
            primary: DialogActions.button(
              label: l10n.settingsReset,
              isPrimary: true,
              onPressed: () => Navigator.pop(context, true),
            ),
          ),
          child: Text(
            changed.length == 1
                ? l10n.settingsResetPageOne(changed.single.title)
                : l10n.settingsResetPageMany(changed.length),
          ),
        );
      },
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
        label: context.desktopL10n.settingsResetPage(page.label),
      ),
    ),
  );
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.radius, required this.children});
  final double radius;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final islands = DesktopLook.of(context).islands;
    return Container(
      decoration: roundedDecoration(
        BorderRadius.circular(radius),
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

/// What the last press of Save or Restore did.
enum _LayoutResult { saved, notSaved, restored, notRestored }

class _LayoutPanelState extends State<_LayoutPanel> {
  _LayoutResult? _result;
  void _save() {
    final saved = widget.controller.saveLayout();
    if (mounted) {
      setState(
        () => _result = saved ? _LayoutResult.saved : _LayoutResult.notSaved,
      );
    }
  }

  void _restore() {
    final restored = widget.controller.restoreLayout();
    if (mounted) {
      setState(
        () => _result = restored
            ? _LayoutResult.restored
            : _LayoutResult.notRestored,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.desktopL10n;
    final stored = widget.controller.readLayout();
    final status = stored == null
        ? l10n.settingsLayoutUnreadable
        : switch (_result) {
            _LayoutResult.saved => l10n.settingsLayoutSaved,
            _LayoutResult.notSaved => l10n.settingsLayoutNotSaved,
            _LayoutResult.restored => l10n.settingsLayoutRestored,
            _LayoutResult.notRestored => l10n.settingsLayoutNotRestored,
            null => null,
          };
    return SettingsField(
      title: l10n.settingsWindowLayout,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.settingsLayoutHint,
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
                label: l10n.settingsSaveLayout,
              ),
              Button(
                variant: ButtonVariant.ghost,
                onPressed: stored?.isEmpty == true ? null : _restore,
                label: l10n.settingsRestoreLayout,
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
    title: context.desktopL10n.settingsPinnedApps,
    child: Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final app in apps)
          ChoicePill(
            label: app.title,
            selected: prefs.isPinned(app.id, byDefault: app.pinnedByDefault),
            onPressed: () => prefs.pin(
              app.id,
              pinned: !prefs.isPinned(app.id, byDefault: app.pinnedByDefault),
            ),
          ),
      ],
    ),
  );
}
