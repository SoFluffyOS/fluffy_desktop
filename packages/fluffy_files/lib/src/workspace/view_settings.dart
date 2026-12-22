import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/foundation.dart';

import 'natural_compare.dart';

enum FileView { list, grid, details }

enum FileSort { name, modified, size, kind }

/// The widths of the Files sidebar and preview, and whether the sidebar
/// shows. New windows open with the last ones, and the snapshot keeps them.
@immutable
class FilePanes {
  const FilePanes({
    this.sidebar = 220,
    this.sidebarShown = true,
    this.preview = 340,
  });

  static const sidebarWidths = (min: 160.0, max: 360.0);
  static const previewWidths = (min: 240.0, max: 560.0);

  final double sidebar;
  final bool sidebarShown;
  final double preview;

  FilePanes copyWith({double? sidebar, bool? sidebarShown, double? preview}) =>
      FilePanes(
        sidebar: (sidebar ?? this.sidebar).clamp(
          sidebarWidths.min,
          sidebarWidths.max,
        ),
        sidebarShown: sidebarShown ?? this.sidebarShown,
        preview: (preview ?? this.preview).clamp(
          previewWidths.min,
          previewWidths.max,
        ),
      );

  Map<String, Object> toJson() => {
    'sidebar': sidebar,
    'sidebar_shown': sidebarShown,
    'preview': preview,
  };

  static FilePanes fromJson(Object? json) {
    if (json is! Map) return const FilePanes();
    double? width(Object? value) =>
        value is num && value.isFinite ? value.toDouble() : null;
    return const FilePanes().copyWith(
      sidebar: width(json['sidebar']),
      sidebarShown: json['sidebar_shown'] is bool
          ? json['sidebar_shown'] as bool
          : null,
      preview: width(json['preview']),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is FilePanes &&
      other.sidebar == sidebar &&
      other.sidebarShown == sidebarShown &&
      other.preview == preview;

  @override
  int get hashCode => Object.hash(sidebar, sidebarShown, preview);
}

/// How a tab shows a folder. New tabs copy the current tab's settings.
@immutable
class FileViewSettings {
  const FileViewSettings({
    this.view = FileView.grid,
    this.sort = FileSort.name,
    this.ascending = true,
    this.showHidden = false,
  });

  final FileView view;
  final FileSort sort;
  final bool ascending;
  final bool showHidden;

  FileViewSettings copyWith({
    FileView? view,
    FileSort? sort,
    bool? ascending,
    bool? showHidden,
  }) => FileViewSettings(
    view: view ?? this.view,
    sort: sort ?? this.sort,
    ascending: ascending ?? this.ascending,
    showHidden: showHidden ?? this.showHidden,
  );

  Map<String, Object> toJson() => {
    'view': view.name,
    'sort': sort.name,
    'ascending': ascending,
    'showHidden': showHidden,
  };

  static FileViewSettings fromJson(Object? json) {
    if (json is! Map) return const FileViewSettings();
    T pick<T extends Enum>(List<T> values, Object? name, T fallback) =>
        values.where((v) => v.name == name).firstOrNull ?? fallback;
    return FileViewSettings(
      view: pick(FileView.values, json['view'], FileView.grid),
      sort: pick(FileSort.values, json['sort'], FileSort.name),
      ascending: json['ascending'] != false,
      showHidden: json['showHidden'] == true,
    );
  }

  /// Folders first, then by [sort]. Names compare without case and with
  /// numbers in numeric order, so "Photo 2" comes before "Photo 10".
  List<FileEntry> arrange(Iterable<FileEntry> entries) {
    // Each name is lowercased once, not on every comparison, so folders with
    // tens of thousands of items still sort within a frame or two.
    final keyed = [
      for (final entry in entries)
        if (showHidden || !entry.hidden) (entry, entry.name.toLowerCase()),
    ];
    int compare((FileEntry, String) left, (FileEntry, String) right) {
      final (a, lowerA) = left;
      final (b, lowerB) = right;
      if (a.folder != b.folder) return a.folder ? -1 : 1;
      final order = switch (sort) {
        FileSort.name => 0,
        FileSort.modified => (a.modified ?? DateTime(0)).compareTo(
          b.modified ?? DateTime(0),
        ),
        FileSort.size => (a.size ?? -1).compareTo(b.size ?? -1),
        FileSort.kind =>
          a.kind.index.compareTo(b.kind.index) != 0
              ? a.kind.index.compareTo(b.kind.index)
              : a.extension.compareTo(b.extension),
      };
      final result = order != 0
          ? order
          : naturalLower(lowerA, lowerB, a.name, b.name);
      return ascending ? result : -result;
    }

    keyed.sort(compare);
    return [for (final (entry, _) in keyed) entry];
  }
}
