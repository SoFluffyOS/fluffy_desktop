import 'dart:convert';
import 'dart:math' as math;

import 'package:fluffy_files/fluffy_files.dart' show FileShortcuts;
import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart' show BoxFit, Size;

import 'l10n.dart';

/// Whether the desktop is light or dark.
enum DesktopTheme {
  /// As the system around it: the host's own theme.
  automatic,
  light,
  dark;

  String get label => switch (this) {
    automatic => desktopL10n().prefsThemeAutomatic,
    light => desktopL10n().prefsThemeLight,
    dark => desktopL10n().prefsThemeDark,
  };
}

/// What the dock does when a window covers it.
enum DockBehavior {
  /// Attaches to its edge as a slim strip with smaller icons.
  shrink,

  /// Hides until the pointer reaches its edge.
  hide,

  /// Stays where it floats, and windows go over it.
  overlap,

  /// Stays a slim strip on its edge, covered or not.
  docked;

  String get label => switch (this) {
    shrink => desktopL10n().prefsDockShrink,
    hide => desktopL10n().prefsDockHide,
    overlap => desktopL10n().prefsDockOverlap,
    docked => desktopL10n().prefsDockDocked,
  };
}

/// The screen edge's name in Settings.
extension DockEdgeLabel on DockEdge {
  String get label => switch (this) {
    DockEdge.bottom => desktopL10n().prefsEdgeBottom,
    DockEdge.left => desktopL10n().prefsEdgeLeft,
    DockEdge.right => desktopL10n().prefsEdgeRight,
  };
}

/// The strip's length's name in Settings.
extension DockedStyleLabel on DockedStyle {
  String get label => switch (this) {
    DockedStyle.fit => desktopL10n().prefsDockedFit,
    DockedStyle.full => desktopL10n().prefsDockedFull,
  };
}

/// How a picture wallpaper takes the screen.
enum WallpaperFit {
  /// Covers the whole screen, cutting off what doesn't fit.
  fill(BoxFit.cover),

  /// Shows all of the picture, with the wallpaper's colors beside it.
  fit(BoxFit.contain);

  const WallpaperFit(this.boxFit);
  final BoxFit boxFit;

  String get label => switch (this) {
    fill => desktopL10n().prefsWallpaperFill,
    fit => desktopL10n().prefsWallpaperFit,
  };
}

/// What one screen shows behind its windows.
class _Wallpaper {
  _Wallpaper(this.drawn);

  DesktopWallpaper drawn;

  /// The id of the picture the host's store holds.
  String? picture;
  bool showPicture = false;
  WallpaperFit fit = WallpaperFit.fill;

  Map<String, Object?> toJson() => {
    'wallpaper': drawn.id,
    'picture': {'id': picture, 'show': showPicture, 'fit': fit.name},
  };

  void restore(Map json, List<DesktopWallpaper> wallpapers) {
    // One the host no longer offers leaves its default.
    drawn =
        wallpapers.where((v) => v.id == json['wallpaper']).firstOrNull ?? drawn;
    final saved = json['picture'];
    if (saved is! Map) return;
    picture = switch (saved['id']) {
      final String id when id.isNotEmpty => id,
      _ => null,
    };
    if (saved['show'] case bool show) showPicture = show;
    fit =
        WallpaperFit.values.where((v) => v.name == saved['fit']).firstOrNull ??
        fit;
  }
}

/// Desktop appearance, dock and keymap preferences. A host can retain a
/// snapshot through [encode]. No window content or layout data is included.
class DesktopPreferences extends ChangeNotifier {
  /// [theme], when given, wins over [dark], which picks light or dark.
  DesktopPreferences({
    bool dark = true,
    DesktopTheme? theme,
    DesktopAccent accent = DesktopAccent.blue,
    List<DesktopWallpaper> wallpapers = DesktopWallpaper.builtIn,
    DesktopWallpaper? wallpaper,
    String? snapshot,
  }) : assert(wallpapers.isNotEmpty, 'A desktop needs a wallpaper'),
       wallpapers = List.unmodifiable(wallpapers),
       _theme = theme ?? (dark ? DesktopTheme.dark : DesktopTheme.light),
       _accent = accent,
       _first = _Wallpaper(wallpaper ?? wallpapers.first),
       _start = (
         theme: theme ?? (dark ? DesktopTheme.dark : DesktopTheme.light),
         accent: accent,
         wallpaper: wallpaper ?? wallpapers.first,
       ) {
    // Before restoring, so Files' saved shortcuts have their commands.
    keymap.register(FileShortcuts.all);
    _restore(snapshot);
    keymap.addListener(notifyListeners);
  }

  /// The values the host started these preferences with.
  final ({DesktopTheme theme, DesktopAccent accent, DesktopWallpaper wallpaper})
  _start;

  /// New preferences with the values these started with and none of the
  /// changes since: the defaults Settings puts back.
  DesktopPreferences fresh() => DesktopPreferences(
    theme: _start.theme,
    accent: _start.accent,
    wallpapers: wallpapers,
    wallpaper: _start.wallpaper,
  );

  /// The wallpapers to choose from: the host's, or Fluffy's own.
  final List<DesktopWallpaper> wallpapers;

  final keymap = DesktopKeymap();
  final _unpinned = <AppId>{};

  /// Apps pinned that start out of the dock.
  final _pinned = <AppId>{};

  /// The dock's apps in the order the person put them.
  final _dockOrder = <AppId>[];

  /// The apps on the wallpaper, each in its cell.
  final _desktopIcons = <DesktopIcon>[];
  bool _showDesktopIcons = true;
  DesktopIconSize _desktopIconSize = DesktopIconSize.medium;

  /// The widgets on the wallpaper, in the order added.
  final _widgets = <DesktopWidget>[];
  DesktopTheme _theme;
  bool _systemDark = true;
  DesktopAccent _accent;
  final _Wallpaper _first;

  /// Null until one is chosen for the second screen.
  _Wallpaper? _second;
  bool _secondWallpaper = false;
  bool _restoreOnStart = false;
  bool _showClock = true;
  DockBehavior _dockBehavior = DockBehavior.shrink;
  bool _dockActiveOnly = false;
  DockEdge _dockEdge = DockEdge.bottom;
  double _dockSize = 40;
  double _dockedSize = 24;
  double _indicator = indicators.min;
  DockedStyle _dockedStyle = DockedStyle.fit;
  bool _dockMagnify = false;
  bool _edgeSnap = true;
  bool _reduceMotion = false;
  bool _touchMode = false;
  bool _desktopBadge = true;
  bool _translucent = true;
  bool _islands = true;
  double _cornerRadius = DesktopLook.defaultRadius;
  double _spacing = DesktopLook.defaultSpacing;
  bool _glassWindows = true;
  bool _singleClick = false;
  bool _expandOnGo = false;
  String _language = FluffyL10n.system;

  DesktopStyle get style =>
      DesktopStyle(dark: dark, accent: _accent.color(dark));

  DesktopTheme get theme => _theme;
  set theme(DesktopTheme value) {
    if (value == _theme) return;
    _theme = value;
    notifyListeners();
  }

  /// Whether the desktop shows dark now: with [DesktopTheme.automatic],
  /// as the system is. Setting it picks light or dark for good.
  bool get dark => switch (_theme) {
    DesktopTheme.automatic => _systemDark,
    DesktopTheme.light => false,
    DesktopTheme.dark => true,
  };
  set dark(bool value) =>
      theme = value ? DesktopTheme.dark : DesktopTheme.light;

  /// Tells these preferences whether the system around the desktop is dark,
  /// as the desktop reads it from its host. [quietly], before the desktop
  /// first shows, tells no listener.
  void systemIsDark(bool value, {bool quietly = false}) {
    if (value == _systemDark) return;
    _systemDark = value;
    if (_theme == DesktopTheme.automatic && !quietly) notifyListeners();
  }

  DesktopAccent get accent => _accent;
  set accent(DesktopAccent value) {
    if (value == _accent) return;
    _accent = value;
    notifyListeners();
  }

  /// Whether the desktop is on a second screen with a wallpaper of its own,
  /// as the host says. [wallpaper] and the picture are then that screen's:
  /// a choice leaves the first screen's alone. Until the first choice it
  /// shows the first screen's [wallpaper], without the picture. Not part of
  /// [encode], which keeps the wallpapers of both.
  bool get secondWallpaper => _secondWallpaper;
  set secondWallpaper(bool value) {
    if (value == _secondWallpaper) return;
    _secondWallpaper = value;
    notifyListeners();
  }

  /// What the desktop shows now.
  _Wallpaper get _shown =>
      _secondWallpaper ? _second ?? _Wallpaper(_first.drawn) : _first;

  /// The same, to change.
  _Wallpaper get _chosen =>
      _secondWallpaper ? _second ??= _Wallpaper(_first.drawn) : _first;

  /// The wallpaper the desktop draws, one of [wallpapers]. Choosing one
  /// shows it in place of a picture.
  DesktopWallpaper get wallpaper => _shown.drawn;
  set wallpaper(DesktopWallpaper value) {
    assert(wallpapers.contains(value), 'Not one of this desktop\'s wallpapers');
    if (value == _shown.drawn && !_shown.showPicture) return;
    _chosen
      ..drawn = value
      ..showPicture = false;
    notifyListeners();
  }

  /// The id of the picture the host's wallpaper store holds, or null when
  /// it holds none. A new picture gets a new id.
  String? get picture => _shown.picture;

  /// Whether the desktop shows [picture] rather than [wallpaper].
  bool get showPicture => _shown.showPicture && picture != null;
  set showPicture(bool value) {
    if (value && picture == null) return;
    if (value == _shown.showPicture) return;
    _chosen.showPicture = value;
    notifyListeners();
  }

  WallpaperFit get pictureFit => _shown.fit;
  set pictureFit(WallpaperFit value) {
    if (value == pictureFit) return;
    _chosen.fit = value;
    notifyListeners();
  }

  /// Shows the picture the store now holds as [id].
  void usePicture(String id) {
    if (id.isEmpty || (id == picture && _shown.showPicture)) return;
    _chosen
      ..picture = id
      ..showPicture = true;
    notifyListeners();
  }

  /// The store no longer holds a picture: back to [wallpaper].
  void forgetPicture() {
    if (picture == null && !_shown.showPicture) return;
    _chosen
      ..picture = null
      ..showPicture = false;
    notifyListeners();
  }

  /// Host opt-in. The shell never launches applications on its own.
  bool get restoreOnStart => _restoreOnStart;
  set restoreOnStart(bool value) {
    if (value == _restoreOnStart) return;
    _restoreOnStart = value;
    notifyListeners();
  }

  bool get showClock => _showClock;
  set showClock(bool value) {
    if (value == _showClock) return;
    _showClock = value;
    notifyListeners();
  }

  /// The icon sizes the floating dock can take, in logical pixels.
  static const dockSizes = (min: 32.0, max: 56.0);

  /// The icon sizes the docked strip can take, in logical pixels.
  static const dockedSizes = [16.0, 20.0, 24.0, 32.0];

  /// The lengths the active app's mark in the dock can take, from a dot to
  /// a bar, in logical pixels.
  static const indicators = (min: 4.0, max: 20.0);

  /// What the dock does when a window covers it.
  DockBehavior get dockBehavior => _dockBehavior;
  set dockBehavior(DockBehavior value) {
    if (value == _dockBehavior) return;
    _dockBehavior = value;
    notifyListeners();
  }

  /// Whether only the active window counts as covering the dock.
  bool get dockActiveOnly => _dockActiveOnly;
  set dockActiveOnly(bool value) {
    if (value == _dockActiveOnly) return;
    _dockActiveOnly = value;
    notifyListeners();
  }

  DockEdge get dockEdge => _dockEdge;
  set dockEdge(DockEdge value) {
    if (value == _dockEdge) return;
    _dockEdge = value;
    notifyListeners();
  }

  /// The floating dock's icon size, within [dockSizes].
  double get dockSize => _dockSize;
  set dockSize(double value) {
    if (!value.isFinite) return;
    final next = value.clamp(dockSizes.min, dockSizes.max).roundToDouble();
    if (next == _dockSize) return;
    _dockSize = next;
    notifyListeners();
  }

  /// The docked strip's icon size, one of [dockedSizes].
  double get dockedSize => _dockedSize;
  set dockedSize(double value) {
    if (!dockedSizes.contains(value) || value == _dockedSize) return;
    _dockedSize = value;
    notifyListeners();
  }

  /// How long the active app's mark under its dock icon is, within
  /// [indicators]. The smallest is a dot, as other open apps have.
  double get indicator => _indicator;
  set indicator(double value) {
    if (!value.isFinite) return;
    final next = value.clamp(indicators.min, indicators.max).roundToDouble();
    if (next == _indicator) return;
    _indicator = next;
    notifyListeners();
  }

  DockedStyle get dockedStyle => _dockedStyle;
  set dockedStyle(DockedStyle value) {
    if (value == _dockedStyle) return;
    _dockedStyle = value;
    notifyListeners();
  }

  /// Whether the floating dock enlarges the icon under the pointer.
  bool get dockMagnify => _dockMagnify;
  set dockMagnify(bool value) {
    if (value == _dockMagnify) return;
    _dockMagnify = value;
    notifyListeners();
  }

  bool get edgeSnap => _edgeSnap;
  set edgeSnap(bool value) {
    if (value == _edgeSnap) return;
    _edgeSnap = value;
    notifyListeners();
  }

  bool get reduceMotion => _reduceMotion;
  set reduceMotion(bool value) {
    if (value == _reduceMotion) return;
    _reduceMotion = value;
    notifyListeners();
  }

  bool get translucent => _translucent;
  set translucent(bool value) {
    if (value == _translucent) return;
    _translucent = value;
    notifyListeners();
  }

  /// Whether windows lay out their parts as rounded islands.
  bool get islands => _islands;
  set islands(bool value) {
    if (value == _islands) return;
    _islands = value;
    notifyListeners();
  }

  /// A window's corner radius, one of [DesktopLook.radii].
  double get cornerRadius => _cornerRadius;
  set cornerRadius(double value) {
    if (value == _cornerRadius || !DesktopLook.radii.contains(value)) return;
    _cornerRadius = value;
    notifyListeners();
  }

  /// The gap between islands, one of [DesktopLook.spacings].
  double get spacing => _spacing;
  set spacing(double value) {
    if (value == _spacing || !DesktopLook.spacings.contains(value)) return;
    _spacing = value;
    notifyListeners();
  }

  /// Whether windows show glass behind their title bars and islands.
  bool get glassWindows => _glassWindows;
  set glassWindows(bool value) {
    if (value == _glassWindows) return;
    _glassWindows = value;
    notifyListeners();
  }

  /// The language the desktop shows: [FluffyL10n.system], or a tag from
  /// [FluffyL10n.languages]. Anything else follows the system.
  String get language => _language;
  set language(String value) {
    final tag = FluffyL10n.language(value)?.tag ?? FluffyL10n.system;
    if (tag == _language) return;
    _language = tag;
    notifyListeners();
  }

  /// Whether the desktop is sized for a finger on any screen: title bars,
  /// window controls and the dock, with room around every target. Off,
  /// only a phone's small screen gets finger sizes; a computer keeps the
  /// mouse's. Never turned on for the person.
  bool get touchMode => _touchMode;
  set touchMode(bool value) {
    if (value == _touchMode) return;
    _touchMode = value;
    notifyListeners();
  }

  /// Whether a switch between desktops names the one gone to for a moment.
  /// Off, only a screen reader hears it.
  bool get desktopBadge => _desktopBadge;
  set desktopBadge(bool value) {
    if (value == _desktopBadge) return;
    _desktopBadge = value;
    notifyListeners();
  }

  /// Whether one click opens a file or folder, rather than two.
  bool get singleClick => _singleClick;
  set singleClick(bool value) {
    if (value == _singleClick) return;
    _singleClick = value;
    notifyListeners();
  }

  /// Whether going to a folder from the Files sidebar also opens it in the
  /// sidebar's tree.
  bool get expandOnGo => _expandOnGo;
  set expandOnGo(bool value) {
    if (value == _expandOnGo) return;
    _expandOnGo = value;
    notifyListeners();
  }

  /// How windows are shaped, from the settings above.
  DesktopLook get look => DesktopLook(
    islands: _islands,
    radius: _cornerRadius,
    spacing: _spacing,
    glass: _glassWindows,
  );

  /// Whether the app [id] is in the dock: as it starts ([byDefault], from
  /// [Application.pinnedByDefault]), unless the person pinned or unpinned
  /// it.
  bool isPinned(AppId id, {bool byDefault = true}) =>
      byDefault ? !_unpinned.contains(id) : _pinned.contains(id);
  void pin(AppId id, {required bool pinned}) {
    final changed = pinned
        ? _unpinned.remove(id) | _pinned.add(id)
        : _unpinned.add(id) | _pinned.remove(id);
    if (changed) notifyListeners();
  }

  /// [apps] in the dock's order: those the person placed first, where they
  /// put them, then the rest as they came.
  List<Application> inDockOrder(Iterable<Application> apps) {
    int rank(Application app) {
      final at = _dockOrder.indexOf(app.id);
      return at < 0 ? _dockOrder.length : at;
    }

    final list = apps.toList();
    // Stable, so the apps not placed keep the order they came in.
    mergeSort(list, compare: (a, b) => rank(a) - rank(b));
    return list;
  }

  /// Puts the dock's pinned apps in the order of [apps], pinning any that
  /// weren't, as dragging one along the dock does.
  void orderDock(List<AppId> apps) {
    for (final id in apps) {
      _unpinned.remove(id);
      _pinned.add(id);
    }
    _dockOrder
      ..removeWhere(apps.contains)
      ..insertAll(0, apps);
    notifyListeners();
  }

  /// The apps on the wallpaper, in the cells they were put in.
  List<DesktopIcon> get desktopIcons => List.unmodifiable(_desktopIcons);

  /// Whether the app [id] is on the wallpaper.
  bool onDesktop(AppId id) => _desktopIcons.any((icon) => icon.app == id);

  /// Puts the app [id] on the wallpaper, in the first free cell going down
  /// the columns from the top left, with [rows] in a column.
  void addDesktopIcon(AppId id, {int rows = 6}) {
    if (onDesktop(id)) return;
    final taken = {for (final icon in _desktopIcons) (icon.column, icon.row)};
    final height = math.max(rows, 1);
    var cell = 0;
    while (taken.contains((cell ~/ height, cell % height))) {
      cell++;
    }
    _desktopIcons.add((app: id, column: cell ~/ height, row: cell % height));
    notifyListeners();
  }

  void removeDesktopIcon(AppId id) {
    final before = _desktopIcons.length;
    _desktopIcons.removeWhere((icon) => icon.app == id);
    if (_desktopIcons.length != before) notifyListeners();
  }

  /// Moves the app [id]'s icon to [column] and [row]. An icon already
  /// there takes the cell it left.
  void moveDesktopIcon(AppId id, {required int column, required int row}) {
    final at = _desktopIcons.indexWhere((icon) => icon.app == id);
    if (at < 0 || column < 0 || row < 0) return;
    final from = _desktopIcons[at];
    if ((from.column, from.row) == (column, row)) return;
    final other = _desktopIcons.indexWhere(
      (icon) => icon.column == column && icon.row == row,
    );
    if (other >= 0) {
      _desktopIcons[other] = (
        app: _desktopIcons[other].app,
        column: from.column,
        row: from.row,
      );
    }
    _desktopIcons[at] = (app: id, column: column, row: row);
    notifyListeners();
  }

  /// How big the icons on the wallpaper are, as Windows' View menu sets.
  DesktopIconSize get desktopIconSize => _desktopIconSize;
  set desktopIconSize(DesktopIconSize value) {
    if (value == _desktopIconSize) return;
    _desktopIconSize = value;
    notifyListeners();
  }

  /// Whether the apps put on the wallpaper show there.
  bool get showDesktopIcons => _showDesktopIcons;
  set showDesktopIcons(bool value) {
    if (value == _showDesktopIcons) return;
    _showDesktopIcons = value;
    notifyListeners();
  }

  /// The widgets on the wallpaper, in the order they were added, each on
  /// the icons' grid. One the person hasn't moved has no cell: it takes
  /// the first free one from the top right.
  List<DesktopWidget> get desktopWidgets => List.unmodifiable(_widgets);

  /// Whether [kind] is on the wallpaper.
  bool hasWidget(DesktopWidgetKind kind) =>
      _widgets.any((widget) => widget.kind == kind);

  /// Puts [kind] on the wallpaper at its own size; one of each kind.
  void addWidget(DesktopWidgetKind kind) {
    if (hasWidget(kind)) return;
    _widgets.add((
      kind: kind,
      cell: null,
      columns: kind.columns,
      rows: kind.rows,
    ));
    notifyListeners();
  }

  void removeWidget(DesktopWidgetKind kind) {
    final before = _widgets.length;
    _widgets.removeWhere((widget) => widget.kind == kind);
    if (_widgets.length != before) notifyListeners();
  }

  /// Puts every widget in [widgets] where it says, at once: where they
  /// went as one was moved or resized and the others made room.
  void placeWidgets(List<DesktopWidget> widgets) {
    var changed = false;
    for (final placed in widgets) {
      final index = _widgets.indexWhere((widget) => widget.kind == placed.kind);
      if (index < 0 || _widgets[index] == placed) continue;
      _widgets[index] = placed;
      changed = true;
    }
    if (changed) notifyListeners();
  }

  /// Puts [kind] at [column] and [row] of the icons' grid, [columns] by
  /// [rows] cells, where the person moved or resized it.
  void placeWidget(
    DesktopWidgetKind kind, {
    required int column,
    required int row,
    required int columns,
    required int rows,
  }) {
    final index = _widgets.indexWhere((widget) => widget.kind == kind);
    if (index < 0 || column < 0 || row < 0 || columns < 1 || rows < 1) {
      return;
    }
    final placed = (
      kind: kind,
      cell: (column: column, row: row),
      columns: columns,
      rows: rows,
    );
    if (_widgets[index] == placed) return;
    _widgets[index] = placed;
    notifyListeners();
  }

  /// Whether the media controls widget is on the wallpaper.
  bool get showMediaWidget => hasWidget(DesktopWidgetKind.media);
  set showMediaWidget(bool value) => value
      ? addWidget(DesktopWidgetKind.media)
      : removeWidget(DesktopWidgetKind.media);

  String encode() => jsonEncode({
    'version': 1,
    'theme': theme.name,
    // For a host that still reads the older key.
    'dark': dark,
    'accent': accent.name,
    ..._first.toJson(),
    'second_wallpaper': ?_second?.toJson(),
    'restore_on_start': restoreOnStart,
    'show_clock': showClock,
    'dock': {
      'behavior': dockBehavior.name,
      'active_only': dockActiveOnly,
      'edge': dockEdge.name,
      'size': dockSize,
      'docked_size': dockedSize,
      'indicator': indicator,
      'docked_style': dockedStyle.name,
      'magnify': dockMagnify,
    },
    'edge_snap': edgeSnap,
    'reduce_motion': reduceMotion,
    'touch_mode': touchMode,
    'desktop_badge': desktopBadge,
    'translucent': translucent,
    'look': {
      'islands': islands,
      'radius': cornerRadius,
      'spacing': spacing,
      'glass': glassWindows,
    },
    'language': language,
    'single_click': singleClick,
    'expand_on_go': expandOnGo,
    'unpinned': _unpinned.map((id) => id.value).toList(),
    'pinned': _pinned.map((id) => id.value).toList(),
    'dock_order': _dockOrder.map((id) => id.value).toList(),
    'desktop_icons': [
      for (final icon in _desktopIcons)
        {'app': icon.app.value, 'column': icon.column, 'row': icon.row},
    ],
    'show_desktop_icons': showDesktopIcons,
    'desktop_icon_size': desktopIconSize.name,
    'widgets': [
      for (final widget in _widgets)
        {
          'kind': widget.kind.name,
          if (widget.cell case final cell?) 'cell': [cell.column, cell.row],
          'span': [widget.columns, widget.rows],
        },
    ],
    'keymap': keymap.toJson(),
  });

  /// Takes the settings in [snapshot], as [encode] wrote them, in place:
  /// for preferences another part of the host saved meanwhile. Settings
  /// [snapshot] lacks keep their values.
  void apply(String snapshot) {
    final unpinned = Set.of(_unpinned), pinned = Set.of(_pinned);
    final order = List.of(_dockOrder);
    final icons = List.of(_desktopIcons);
    final widgets = List.of(_widgets);
    _unpinned.clear();
    _pinned.clear();
    _dockOrder.clear();
    _desktopIcons.clear();
    _widgets.clear();
    _restore(snapshot);
    if (_unpinned.isEmpty && !snapshot.contains('"unpinned"')) {
      _unpinned.addAll(unpinned);
    }
    if (_pinned.isEmpty && !snapshot.contains('"pinned"')) {
      _pinned.addAll(pinned);
    }
    if (!snapshot.contains('"dock_order"')) _dockOrder.addAll(order);
    // Like the dock's apps, the wallpaper's stay when another host's
    // snapshot leaves them out.
    if (!snapshot.contains('"desktop_icons"')) _desktopIcons.addAll(icons);
    if (!snapshot.contains('"widgets"') &&
        !snapshot.contains('"media_widget"')) {
      _widgets.addAll(widgets);
    }
    notifyListeners();
  }

  void _restoreIcons(List icons) {
    final cells = <(int, int)>{};
    for (final icon in icons) {
      if (icon case {'app': String app, 'column': int column, 'row': int row}
          when app.isNotEmpty && column >= 0 && row >= 0) {
        if (onDesktop(AppId(app)) || !cells.add((column, row))) continue;
        _desktopIcons.add((app: AppId(app), column: column, row: row));
      }
    }
  }

  void _restore(String? snapshot) {
    if (snapshot == null || snapshot.length > 65536) return;
    try {
      final json = jsonDecode(snapshot);
      if (json is! Map || json['version'] != 1) return;
      if (json['dark'] case bool dark) {
        _theme = dark ? DesktopTheme.dark : DesktopTheme.light;
      }
      _theme =
          DesktopTheme.values
              .where((v) => v.name == json['theme'])
              .firstOrNull ??
          _theme;
      if (json['restore_on_start'] case bool restore) _restoreOnStart = restore;
      if (json['show_clock'] case bool show) _showClock = show;
      // Before the dock had behaviors, one switch hid it under a maximized
      // window.
      if (json['hide_dock'] case true) _dockBehavior = DockBehavior.hide;
      if (json['dock'] case Map dock) _restoreDock(dock);
      if (json['edge_snap'] case bool snap) _edgeSnap = snap;
      if (json['reduce_motion'] case bool reduce) _reduceMotion = reduce;
      if (json['touch_mode'] case bool touch) _touchMode = touch;
      if (json['desktop_badge'] case bool badge) _desktopBadge = badge;
      if (json['translucent'] case bool glass) _translucent = glass;
      if (json['look'] case Map look) _restoreLook(look);
      if (json['language'] case String tag) {
        _language = FluffyL10n.language(tag)?.tag ?? FluffyL10n.system;
      }
      if (json['single_click'] case bool single) _singleClick = single;
      if (json['expand_on_go'] case bool expand) _expandOnGo = expand;
      _accent =
          DesktopAccent.values
              .where((v) => v.name == json['accent'])
              .firstOrNull ??
          _accent;
      _first.restore(json, wallpapers);
      if (json['second_wallpaper'] case Map second) {
        (_second ??= _Wallpaper(_first.drawn)).restore(second, wallpapers);
      }
      if (json['unpinned'] case List items) {
        _unpinned.addAll(
          items.whereType<String>().where((id) => id.isNotEmpty).map(AppId.new),
        );
      }
      if (json['pinned'] case List items) {
        _pinned.addAll(
          items.whereType<String>().where((id) => id.isNotEmpty).map(AppId.new),
        );
      }
      if (json['dock_order'] case List items) {
        for (final id in items.whereType<String>()) {
          if (id.isNotEmpty && !_dockOrder.contains(AppId(id))) {
            _dockOrder.add(AppId(id));
          }
        }
      }
      if (json['desktop_icons'] case List icons) _restoreIcons(icons);
      if (json['show_desktop_icons'] case bool show) _showDesktopIcons = show;
      _desktopIconSize =
          DesktopIconSize.values
              .where((size) => size.name == json['desktop_icon_size'])
              .firstOrNull ??
          _desktopIconSize;
      if (json['widgets'] case List widgets) _restoreWidgets(widgets);
      // Before there were widgets, only the media controls.
      if (json['media_widget'] case Map media when json['widgets'] == null) {
        _restoreMediaWidget(media);
      }
      keymap.restore(json['keymap']);
    } on FormatException {
      // A truncated host preference should not keep the desktop from opening.
    }
  }

  void _restoreWidgets(List widgets) {
    for (final entry in widgets) {
      if (entry is! Map) continue;
      final kind = DesktopWidgetKind.values
          .where((kind) => kind.name == entry['kind'])
          .firstOrNull;
      if (kind == null || hasWidget(kind)) continue;
      final (columns, rows) = switch (entry['span']) {
        [int columns, int rows]
            when columns > 0 && rows > 0 && columns <= 64 && rows <= 64 =>
          (columns, rows),
        _ => (kind.columns, kind.rows),
      };
      _widgets.add((
        kind: kind,
        cell: switch (entry['cell']) {
          [int column, int row]
              when column >= 0 && row >= 0 && column < 256 && row < 256 =>
            (column: column, row: row),
          _ => null,
        },
        columns: columns,
        rows: rows,
      ));
    }
  }

  /// Before there were widgets, only the media controls, in a corner: it
  /// takes the first free cells.
  void _restoreMediaWidget(Map media) {
    if (media['show'] != true) return;
    final kind = DesktopWidgetKind.media;
    _widgets.add((
      kind: kind,
      cell: null,
      columns: kind.columns,
      rows: kind.rows,
    ));
  }

  void _restoreLook(Map look) {
    if (look['islands'] case bool islands) _islands = islands;
    if (look['glass'] case bool glass) _glassWindows = glass;
    if (look['radius'] case num radius
        when DesktopLook.radii.contains(radius.toDouble())) {
      _cornerRadius = radius.toDouble();
    }
    if (look['spacing'] case num spacing
        when DesktopLook.spacings.contains(spacing.toDouble())) {
      _spacing = spacing.toDouble();
    }
  }

  void _restoreDock(Map dock) {
    T? named<T extends Enum>(List<T> values, Object? name) =>
        values.where((v) => v.name == name).firstOrNull;
    _dockBehavior =
        named(DockBehavior.values, dock['behavior']) ?? _dockBehavior;
    _dockEdge = named(DockEdge.values, dock['edge']) ?? _dockEdge;
    _dockedStyle =
        named(DockedStyle.values, dock['docked_style']) ?? _dockedStyle;
    if (dock['active_only'] case bool only) _dockActiveOnly = only;
    if (dock['magnify'] case bool magnify) _dockMagnify = magnify;
    if (dock['size'] case num size when size.isFinite) {
      _dockSize = size.toDouble().clamp(dockSizes.min, dockSizes.max);
    }
    if (dock['docked_size'] case num size
        when dockedSizes.contains(size.toDouble())) {
      _dockedSize = size.toDouble();
    }
    if (dock['indicator'] case num length when length.isFinite) {
      _indicator = length
          .toDouble()
          .clamp(indicators.min, indicators.max)
          .roundToDouble();
    }
  }

  @override
  void dispose() {
    keymap.removeListener(notifyListeners);
    keymap.dispose();
    super.dispose();
  }
}

/// An app put on the wallpaper, in the cell at [column] and [row], counted
/// from the top left.
typedef DesktopIcon = ({AppId app, int column, int row});

/// How big the icons on the wallpaper are.
enum DesktopIconSize {
  small(32, Size(76, 80)),
  medium(48, Size(92, 100)),
  large(64, Size(112, 120));

  const DesktopIconSize(this.icon, this.cell);

  /// The app's tile.
  final double icon;

  /// The room each icon takes, its label too.
  final Size cell;

  /// The next size up, or down with [smaller]; null past the end.
  DesktopIconSize? step({bool smaller = false}) {
    final to = index + (smaller ? -1 : 1);
    if (to < 0 || to >= values.length) return null;
    return values[to];
  }
}

/// A cell of the wallpaper's icon grid.
typedef DesktopCell = ({int column, int row});

/// A widget on the wallpaper: its first cell, null until the person moves
/// it, and how many cells it spans.
typedef DesktopWidget = ({
  DesktopWidgetKind kind,
  DesktopCell? cell,
  int columns,
  int rows,
});

/// What a widget on the wallpaper shows, and the cells it starts with.
enum DesktopWidgetKind {
  /// What plays, with its controls.
  media(4, 1),

  /// The time and the date.
  clock(2, 1),

  /// This month, with today marked.
  calendar(3, 2),

  /// The device's battery.
  battery(1, 1);

  const DesktopWidgetKind(this.columns, this.rows);
  final int columns, rows;
}
