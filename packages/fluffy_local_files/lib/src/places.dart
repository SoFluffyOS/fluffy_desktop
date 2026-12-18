import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:path/path.dart' as p;

/// A drive or mounted volume. [label] is the volume's own name, or an
/// English stand-in when it has none; then [unnamed] says what kind of
/// drive it is, so a host can name it in its own language. [letter] is the
/// Windows drive letter.
typedef LocalVolume = ({
  String path,
  String label,
  SourceKind kind,
  DriveType? unnamed,
  String? letter,
});

/// What kind of drive a volume without a name of its own is.
enum DriveType { disk, usb, network, disc }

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
    final driveType = kernel
        .lookupFunction<
          Uint32 Function(Pointer<Utf16>),
          int Function(Pointer<Utf16>)
        >('GetDriveTypeW');
    final result = <LocalVolume>[];
    for (var i = 0; i < 26; i++) {
      if (drives & (1 << i) == 0) continue;
      final letter = String.fromCharCode(65 + i);
      final root = '$letter:\\';
      final native = root.toNativeUtf16();
      try {
        final type = driveType(native);
        final name = _volumeName(kernel, native);
        // An empty card reader or disc drive has no volume to browse.
        if (name == null && (type == _removable || type == _disc)) continue;
        final (fallback, drive, kind) = switch (type) {
          _fixed ||
          _ramDisk => ('Local disk', DriveType.disk, SourceKind.device),
          _removable => ('USB drive', DriveType.usb, SourceKind.removable),
          _network => ('Network drive', DriveType.network, SourceKind.remote),
          _disc => ('Disc drive', DriveType.disc, SourceKind.removable),
          _ => (null, null, SourceKind.device),
        };
        if (fallback == null) continue;
        final named = name != null && name.isNotEmpty;
        result.add((
          path: root,
          label: '${named ? name : fallback} ($letter:)',
          kind: kind,
          unnamed: named ? null : drive,
          letter: letter,
        ));
      } finally {
        malloc.free(native);
      }
    }
    return result;
  }

  static const _removable = 2, _fixed = 3, _network = 4, _disc = 5;
  static const _ramDisk = 6;

  /// The volume label Explorer shows, empty when it has none, or null when
  /// the drive has no readable volume.
  static String? _volumeName(DynamicLibrary kernel, Pointer<Utf16> root) {
    final info = kernel
        .lookupFunction<
          Int32 Function(
            Pointer<Utf16>,
            Pointer<Utf16>,
            Uint32,
            Pointer<Uint32>,
            Pointer<Uint32>,
            Pointer<Uint32>,
            Pointer<Utf16>,
            Uint32,
          ),
          int Function(
            Pointer<Utf16>,
            Pointer<Utf16>,
            int,
            Pointer<Uint32>,
            Pointer<Uint32>,
            Pointer<Uint32>,
            Pointer<Utf16>,
            int,
          )
        >('GetVolumeInformationW');
    const length = 261;
    final name = malloc<Uint16>(length).cast<Utf16>();
    try {
      final ok = info(
        root,
        name,
        length,
        nullptr,
        nullptr,
        nullptr,
        nullptr,
        0,
      );
      return ok == 0 ? null : name.toDartString();
    } finally {
      malloc.free(name);
    }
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
        unnamed: null,
        letter: null,
        kind: SourceKind.removable,
      ));
    }
    return result;
  }
}
