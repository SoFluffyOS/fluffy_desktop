import 'dart:typed_data';

import 'contracts.dart';

/// What a media player can be asked to do.
enum MediaCommand { play, pause, next, previous, seek }

/// What plays right now, such as a song on a paired phone. It carries the
/// artwork's bytes but no platform handles: the host's provider runs the
/// commands.
class DesktopMedia {
  DesktopMedia({
    required this.app,
    required this.title,
    required this.playing,
    this.artist,
    this.appName,
    this.artwork,
    this.position,
    this.positionAt,
    this.duration,
    Set<MediaCommand> commands = const {},
  }) : commands = Set.unmodifiable(commands);

  /// The player's app. Its catalog name and icon show when the desktop has it.
  final AppId app;
  final String title;
  final String? artist;

  /// Names an app outside the desktop's catalog, such as one on a phone.
  final String? appName;

  /// A small JPEG or PNG of the cover.
  final Uint8List? artwork;
  final bool playing;

  /// Where the player was at [positionAt]; null when unknown.
  final Duration? position;

  /// When [position] was true. Null means it is true now.
  final DateTime? positionAt;

  /// Null or zero when unknown, such as a live stream.
  final Duration? duration;
  final Set<MediaCommand> commands;

  bool can(MediaCommand command) => commands.contains(command);

  /// The position at [now]: moving on from [position] while [playing], never
  /// below zero nor past a known [duration]. Null when the position is
  /// unknown.
  Duration? positionNow(DateTime now) {
    final known = position;
    if (known == null) return null;
    final at = positionAt;
    var moved = known;
    if (playing && at != null && now.isAfter(at)) {
      moved = known + now.difference(at);
    }
    if (moved < Duration.zero) return Duration.zero;
    final total = duration;
    if (total != null && total > Duration.zero && moved > total) return total;
    return moved;
  }
}
