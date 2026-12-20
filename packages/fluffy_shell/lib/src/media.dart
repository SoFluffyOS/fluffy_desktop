import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';

/// The host's player: what plays and how to control it. The shell shows
/// [nowPlaying] and forwards the person's choices. Notify listeners on any
/// change.
abstract interface class MediaProvider implements Listenable {
  /// Null when nothing plays, which hides the media control.
  DesktopMedia? get nowPlaying;

  void play();
  void pause();
  void next();
  void previous();
  void seek(Duration position);
}

/// A complete in-memory [MediaProvider] for demos, tests and hosts that set
/// what plays themselves. [onCommand] hears every command.
class MemoryMedia extends ChangeNotifier implements MediaProvider {
  MemoryMedia({this._nowPlaying, this.onCommand});

  final ValueChanged<MediaCommand>? onCommand;
  DesktopMedia? _nowPlaying;

  /// Where the last [seek] asked to go.
  Duration? lastSeek;

  @override
  DesktopMedia? get nowPlaying => _nowPlaying;
  set nowPlaying(DesktopMedia? value) {
    if (identical(value, _nowPlaying)) return;
    _nowPlaying = value;
    notifyListeners();
  }

  @override
  void play() => onCommand?.call(MediaCommand.play);

  @override
  void pause() => onCommand?.call(MediaCommand.pause);

  @override
  void next() => onCommand?.call(MediaCommand.next);

  @override
  void previous() => onCommand?.call(MediaCommand.previous);

  @override
  void seek(Duration position) {
    lastSeek = position;
    onCommand?.call(MediaCommand.seek);
  }
}

/// Hands the desktop's [MediaProvider] to what shows it below, such as the
/// notification panel or a widget the host places on the desktop.
class DesktopMediaScope extends InheritedWidget {
  const DesktopMediaScope({
    super.key,
    required this.media,
    required super.child,
  });

  final MediaProvider media;

  static MediaProvider? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DesktopMediaScope>()?.media;

  @override
  bool updateShouldNotify(DesktopMediaScope oldWidget) =>
      media != oldWidget.media;
}
