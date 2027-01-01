import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'l10n.dart';
import 'media.dart';

/// A compact card of what plays: its cover, title, artist and app, with
/// previous, play or pause, and next, and where it is when its length is
/// known. Shows nothing while nothing plays. The notification panel puts it
/// at its top; a host can place it anywhere else, such as on the desktop.
class MediaControl extends StatefulWidget {
  const MediaControl({
    super.key,
    required this.media,
    this.appIcon,
    this.appTitle,
  });

  final MediaProvider media;

  /// An app's icon at a size in points, shown beside its name.
  final Widget Function(AppId app, double size)? appIcon;

  /// An app's name, or null to use the name the media carries.
  final String? Function(AppId app)? appTitle;

  /// The card's padding on every side.
  static const padding = 8.0;

  /// The card's corner radius, as a notification card's.
  static const radius = 14.0;

  /// The cover's side.
  static const artworkSize = 56.0;

  /// The cover's corner radius: the card's, less the padding between them.
  static const artworkRadius = radius - padding;

  /// The side of each button.
  static const buttonSize = 32.0;

  /// The height of the position line, and of the area that seeks.
  static const lineHeight = 4.0, seekHeight = 16.0;

  /// How far the arrow keys move along the position line.
  static const seekStep = Duration(seconds: 10);

  @override
  State<MediaControl> createState() => _MediaControlState();
}

class _MediaControlState extends State<MediaControl> {
  Timer? _tick;
  final _seekFocus = FocusNode(debugLabel: 'Media position');

  @override
  void initState() {
    super.initState();
    widget.media.addListener(_changed);
    _syncTick();
  }

  @override
  void didUpdateWidget(MediaControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.media == widget.media) return;
    oldWidget.media.removeListener(_changed);
    widget.media.addListener(_changed);
    _syncTick();
  }

  @override
  void dispose() {
    widget.media.removeListener(_changed);
    _tick?.cancel();
    _seekFocus.dispose();
    super.dispose();
  }

  void _changed() {
    _syncTick();
    if (mounted) setState(() {});
  }

  /// The position only moves while something plays with a known length.
  void _syncTick() {
    final media = widget.media.nowPlaying;
    final moving =
        media != null &&
        media.playing &&
        media.position != null &&
        (media.duration ?? Duration.zero) > Duration.zero;
    if (!moving) {
      _tick?.cancel();
      _tick = null;
      return;
    }
    _tick ??= Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final media = widget.media.nowPlaying;
    if (media == null) return const SizedBox.shrink();

    final colors = context.palette;
    final provider = widget.media;
    final appName =
        widget.appTitle?.call(media.app) ?? media.appName ?? media.app.value;
    final title = media.title.isEmpty
        ? shellL10n().mediaUnknownTitle
        : media.title;
    final artist = media.artist ?? '';
    final playing = media.playing;
    final toggle = playing ? MediaCommand.pause : MediaCommand.play;
    final duration = media.duration ?? Duration.zero;
    final position = media.positionNow(DateTime.now());
    final icon = widget.appIcon;

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: shellL10n().mediaNowPlaying,
      child: Container(
        key: const ValueKey('media control'),
        padding: const EdgeInsets.all(MediaControl.padding),
        decoration: roundedDecoration(
          BorderRadius.circular(MediaControl.radius),
          color: colors.well,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              spacing: 10,
              children: [
                _Artwork(media: media),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: 6,
                        children: [
                          if (icon != null) icon(media.app, 14),
                          Flexible(
                            child: Text(
                              appName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: colors.secondaryText,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (artist.isNotEmpty)
                        Text(
                          artist,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13),
                        ),
                    ],
                  ),
                ),
                _button(
                  label: shellL10n().mediaPrevious,
                  icon: LucideIcons.skipBack,
                  onPressed: media.can(MediaCommand.previous)
                      ? provider.previous
                      : null,
                ),
                _button(
                  label: playing
                      ? shellL10n().mediaPause
                      : shellL10n().mediaPlay,
                  icon: playing ? LucideIcons.pause : LucideIcons.play,
                  onPressed: media.can(toggle)
                      ? (playing ? provider.pause : provider.play)
                      : null,
                ),
                _button(
                  label: shellL10n().mediaNext,
                  icon: LucideIcons.skipForward,
                  onPressed: media.can(MediaCommand.next)
                      ? provider.next
                      : null,
                ),
              ],
            ),
            if (position != null && duration > Duration.zero)
              Padding(
                padding: const EdgeInsets.only(top: MediaControl.padding),
                child: _PositionLine(
                  position: position,
                  duration: duration,
                  focusNode: _seekFocus,
                  onSeek: media.can(MediaCommand.seek) ? provider.seek : null,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _button({
    required String label,
    required IconData icon,
    required VoidCallback? onPressed,
  }) => DesktopIconButton(
    label: label,
    icon: icon,
    size: MediaControl.buttonSize,
    iconSize: 17,
    onPressed: onPressed,
  );
}

class _Artwork extends StatelessWidget {
  const _Artwork({required this.media});
  final DesktopMedia media;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final artwork = media.artwork;
    return ClipRSuperellipse(
      key: const ValueKey('media artwork'),
      borderRadius: BorderRadius.circular(MediaControl.artworkRadius),
      child: SizedBox.square(
        dimension: MediaControl.artworkSize,
        child: artwork == null || artwork.isEmpty
            ? ColoredBox(
                color: colors.well,
                child: Icon(
                  LucideIcons.music,
                  size: 24,
                  color: colors.secondaryText,
                ),
              )
            : Image.memory(
                artwork,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                excludeFromSemantics: true,
                errorBuilder: (context, _, _) => ColoredBox(
                  color: colors.well,
                  child: Icon(
                    LucideIcons.music,
                    size: 24,
                    color: colors.secondaryText,
                  ),
                ),
              ),
      ),
    );
  }
}

/// Where the player is. Pressing it, or the arrow keys while it has focus,
/// seek when [onSeek] is set.
class _PositionLine extends StatelessWidget {
  const _PositionLine({
    required this.position,
    required this.duration,
    required this.focusNode,
    required this.onSeek,
  });

  final Duration position, duration;
  final FocusNode focusNode;
  final ValueChanged<Duration>? onSeek;

  static String _clock(Duration time) {
    final hours = time.inHours;
    final minutes = time.inMinutes.remainder(60);
    final seconds = time.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (hours == 0) return '$minutes:$seconds';
    return '$hours:${minutes.toString().padLeft(2, '0')}:$seconds';
  }

  Duration _clamped(Duration time) {
    if (time < Duration.zero) return Duration.zero;
    if (time > duration) return duration;
    return time;
  }

  @override
  Widget build(BuildContext context) {
    final seek = onSeek;
    final fraction = position.inMilliseconds / duration.inMilliseconds;
    final line = SizedBox(
      height: MediaControl.seekHeight,
      child: Center(
        child: DesktopProgressBar(
          key: const ValueKey('media position'),
          value: fraction.clamp(0, 1).toDouble(),
          height: MediaControl.lineHeight,
        ),
      ),
    );
    final value = shellL10n().mediaPosition(_clock(position), _clock(duration));
    if (seek == null) {
      return Semantics(
        label: shellL10n().mediaPositionLabel,
        value: value,
        child: ExcludeSemantics(child: line),
      );
    }

    void step(Duration by) => seek(_clamped(position + by));
    String at(Duration by) => shellL10n().mediaPosition(
      _clock(_clamped(position + by)),
      _clock(duration),
    );
    return Semantics(
      label: shellL10n().mediaPositionLabel,
      value: value,
      increasedValue: at(MediaControl.seekStep),
      decreasedValue: at(-MediaControl.seekStep),
      slider: true,
      onIncrease: () => step(MediaControl.seekStep),
      onDecrease: () => step(-MediaControl.seekStep),
      child: ExcludeSemantics(
        child: Focus(
          focusNode: focusNode,
          onKeyEvent: (node, event) {
            if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
              return KeyEventResult.ignored;
            }
            final key = event.logicalKey;
            if (key == LogicalKeyboardKey.arrowRight) {
              step(MediaControl.seekStep);
              return KeyEventResult.handled;
            }
            if (key == LogicalKeyboardKey.arrowLeft) {
              step(-MediaControl.seekStep);
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: LayoutBuilder(
            builder: (context, box) => MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: (details) {
                  focusNode.requestFocus();
                  final at = (details.localPosition.dx / box.maxWidth).clamp(
                    0.0,
                    1.0,
                  );
                  seek(duration * at);
                },
                child: ListenableBuilder(
                  listenable: focusNode,
                  // A tap moves the focus here too, but shows nothing by it.
                  builder: (context, child) => Container(
                    foregroundDecoration:
                        focusNode.hasFocus &&
                            FocusManager.instance.highlightMode !=
                                FocusHighlightMode.touch
                        ? roundedDecoration(
                            BorderRadius.circular(MediaControl.seekHeight / 2),
                            side: BorderSide(
                              color: context.palette.primary,
                              width: 2,
                            ),
                          )
                        : null,
                    child: child,
                  ),
                  child: line,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
