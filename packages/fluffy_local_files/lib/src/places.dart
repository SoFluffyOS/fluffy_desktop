import 'dart:ffi';
import 'dart:io';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:path/path.dart' as p;

typedef LocalVolume = ({String path, String label, SourceKind kind});

/// Finds the usual folders and drives of the machine the host runs on.
abstract final class LocalPlaces {
  /// The current user's home folder on Windows, Linux and macOS.
  static String? homePath() {
    final env = Platform.environment;
    final home = Platform.isWindows ? env['USERPROFILE'] : env['HOME'];
    return home == null || home.isEmpty ? null : home;
  }

  /// Desktop, Documents, Downloads, Pictures, Music and Videos that exist
  /// under [home]. On Linux the user's XDG folder names are honored.
  static List<FilePlace> knownFolders(String home) {
    final names = {
      PlaceIcon.desktop: 'Desktop',
      PlaceIcon.documents: 'Documents',
      PlaceIcon.downloads: 'Downloads',
      PlaceIcon.pictures: 'Pictures',
      PlaceIcon.music: 'Music',
      PlaceIcon.videos: Platform.isMacOS ? 'Movies' : 'Videos',
    };
    final paths = {
      for (final MapEntry(:key, :value) in names.entries)
        key: p.join(home, value),
      if (Platform.isLinux) ..._xdg(home),
    };
    return [
      for (final MapEntry(key: icon, value: path) in paths.entries)
        if (Directory(path).existsSync())
          FilePlace(names[icon]!, ResourceId(p.normalize(path)), icon: icon),
    ];
  }

  static Map<PlaceIcon, String> _xdg(String home) {
    final file = File(p.join(home, '.config', 'user-dirs.dirs'));
    if (!file.existsSync()) return const {};
    const keys = {
      'XDG_DESKTOP_DIR': PlaceIcon.desktop,
      'XDG_DOCUMENTS_DIR': PlaceIcon.documents,
      'XDG_DOWNLOAD_DIR': PlaceIcon.downloads,
      'XDG_PICTURES_DIR': PlaceIcon.pictures,
      'XDG_MUSIC_DIR': PlaceIcon.music,
      'XDG_VIDEOS_DIR': PlaceIcon.videos,
    };
    final result = <PlaceIcon, String>{};
    for (final line in file.readAsLinesSync()) {
      final match = RegExp(r'^(\w+)="(.*)"$').firstMatch(line.trim());
      final icon = keys[match?.group(1)];
      if (match == null || icon == null) continue;
      final value = match.group(2)!.replaceFirst(r'$HOME', home);
      if (p.normalize(value) != p.normalize(home)) result[icon] = value;
    }
    return result;
  }

  /// The standard folders of Android shared storage under [root].
  static List<FilePlace> androidFolders(String root) => [
    for (final (label, icon) in const [
      ('Download', PlaceIcon.downloads),
      ('Documents', PlaceIcon.documents),
      ('DCIM', PlaceIcon.pictures),
      ('Pictures', PlaceIcon.pictures),
      ('Music', PlaceIcon.music),
      ('Movies', PlaceIcon.videos),
    ])
      if (Directory(p.join(root, label)).existsSync())
        FilePlace(label, ResourceId(p.join(root, label)), icon: icon),
  ];

  /// Drives on Windows and mounted removable volumes on Linux.
  static List<LocalVolume> volumes() {
    if (Platform.isWindows) return _windowsDrives();
    if (Platform.isLinux) return _linuxMounts();
    return const [];
  }

  static List<LocalVolume> _windowsDrives() {
    final kernel = DynamicLibrary.open('kernel32.dll');
    final drives = kernel.lookupFunction<Uint32 Function(), int Function()>(
      'GetLogicalDrives',
    )();
    final system = (Platform.environment['SystemDrive'] ?? 'C:').toUpperCase();
    return [
      for (var i = 0; i < 26; i++)
        if (drives & (1 << i) != 0)
          if (String.fromCharCode(65 + i) case final letter)
            (
              path: '$letter:\\',
              label: '$letter:' == system
                  ? 'Local disk ($letter:)'
                  : 'Drive ($letter:)',
              kind: '$letter:' == system
                  ? SourceKind.device
                  : SourceKind.removable,
            ),
    ];
  }

  static List<LocalVolume> _linuxMounts() {
    final user = Platform.environment['USER'] ?? '';
    final roots = ['/media/$user/', '/run/media/$user/', '/media/', '/mnt/'];
    final mounts = File('/proc/mounts');
    if (!mounts.existsSync()) return const [];
    final seen = <String>{};
    final result = <LocalVolume>[];
    for (final line in mounts.readAsLinesSync()) {
      final parts = line.split(' ');
      if (parts.length < 2) continue;
      final path = parts[1].replaceAll(r'\040', ' ');
      if (!roots.any(path.startsWith) || !seen.add(path)) continue;
      result.add((
        path: path,
        label: p.basename(path),
        kind: SourceKind.removable,
      ));
    }
    return result;
  }
}
