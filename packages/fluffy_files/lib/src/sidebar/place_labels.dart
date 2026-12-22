import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../l10n.dart';

IconData sourceIcon(FileSource source) => switch (source.kind) {
  SourceKind.device => LucideIcons.hardDrive,
  SourceKind.removable => LucideIcons.usb,
  SourceKind.remote => LucideIcons.smartphone,
  SourceKind.app => LucideIcons.folder,
};

IconData placeIcon(PlaceIcon icon) => switch (icon) {
  PlaceIcon.home => LucideIcons.house,
  PlaceIcon.desktop => LucideIcons.monitor,
  PlaceIcon.documents => LucideIcons.fileText,
  PlaceIcon.downloads => LucideIcons.download,
  PlaceIcon.pictures => LucideIcons.images,
  PlaceIcon.music => LucideIcons.music,
  PlaceIcon.videos => LucideIcons.film,
  PlaceIcon.folder => LucideIcons.folder,
  PlaceIcon.drive => LucideIcons.hardDrive,
  PlaceIcon.phone => LucideIcons.smartphone,
  PlaceIcon.sdCard => LucideIcons.hardDrive,
  PlaceIcon.usb => LucideIcons.usb,
  PlaceIcon.app => LucideIcons.folder,
};

/// The sidebar's name for [place]. A known folder that keeps its usual
/// English name on disk shows in the language on screen; one the system
/// named itself, such as a translated XDG folder or DCIM, keeps its name.
String placeLabel(FilePlace place) {
  final l10n = filesL10n();
  final (names, label) = switch (place.icon) {
    PlaceIcon.home => (const {'Home'}, l10n.filesPlaceHome),
    PlaceIcon.desktop => (const {'Desktop'}, l10n.filesPlaceDesktop),
    PlaceIcon.documents => (const {'Documents'}, l10n.filesPlaceDocuments),
    PlaceIcon.downloads => (
      const {'Downloads', 'Download'},
      l10n.filesPlaceDownloads,
    ),
    PlaceIcon.pictures => (const {'Pictures'}, l10n.filesPlacePictures),
    PlaceIcon.music => (const {'Music'}, l10n.filesPlaceMusic),
    PlaceIcon.videos => (const {'Videos', 'Movies'}, l10n.filesPlaceVideos),
    _ => (const <String>{}, place.label),
  };
  return names.contains(place.label) ? label : place.label;
}
