import 'dart:convert';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/foundation.dart';

/// Desktop appearance, dock and keymap preferences. A host can retain a
/// snapshot through [encode]. No window content or layout data is included.
class DesktopPreferences extends ChangeNotifier {
  DesktopPreferences({
    this._dark = true,
    this._accent = DesktopAccent.blue,
    this._wallpaper = DesktopWallpaper.aurora,
    String? snapshot,
  }) {
    _restore(snapshot);
    keymap.addListener(notifyListeners);
  }

  final keymap = DesktopKeymap();
  final _unpinned = <AppId>{};
  bool _dark;
  DesktopAccent _accent;
  DesktopWallpaper _wallpaper;
  bool _restoreOnStart = false;
  bool _showClock = true;
  bool _hideDock = false;
  bool _edgeSnap = true;
  bool _reduceMotion = false;
  bool _translucent = true;

  DesktopStyle get style =>
      DesktopStyle(dark: _dark, accent: _accent.color(_dark));

  bool get dark => _dark;
  set dark(bool value) {
    if (value == _dark) return;
    _dark = value;
    notifyListeners();
  }

  DesktopAccent get accent => _accent;
  set accent(DesktopAccent value) {
    if (value == _accent) return;
    _accent = value;
    notifyListeners();
  }

  DesktopWallpaper get wallpaper => _wallpaper;
  set wallpaper(DesktopWallpaper value) {
    if (value == _wallpaper) return;
    _wallpaper = value;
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

  bool get hideDock => _hideDock;
  set hideDock(bool value) {
    if (value == _hideDock) return;
    _hideDock = value;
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

  bool isPinned(AppId id) => !_unpinned.contains(id);
  void pin(AppId id, {required bool pinned}) {
    final changed = pinned ? _unpinned.remove(id) : _unpinned.add(id);
    if (changed) notifyListeners();
  }

  String encode() => jsonEncode({
    'version': 1,
    'dark': dark,
    'accent': accent.name,
    'wallpaper': wallpaper.name,
    'restore_on_start': restoreOnStart,
    'show_clock': showClock,
    'hide_dock': hideDock,
    'edge_snap': edgeSnap,
    'reduce_motion': reduceMotion,
    'translucent': translucent,
    'unpinned': _unpinned.map((id) => id.value).toList(),
    'keymap': keymap.toJson(),
  });

  void _restore(String? snapshot) {
    if (snapshot == null || snapshot.length > 65536) return;
    try {
      final json = jsonDecode(snapshot);
      if (json is! Map || json['version'] != 1) return;
      if (json['dark'] case bool dark) _dark = dark;
      if (json['restore_on_start'] case bool restore) _restoreOnStart = restore;
      if (json['show_clock'] case bool show) _showClock = show;
      if (json['hide_dock'] case bool hide) _hideDock = hide;
      if (json['edge_snap'] case bool snap) _edgeSnap = snap;
      if (json['reduce_motion'] case bool reduce) _reduceMotion = reduce;
      if (json['translucent'] case bool glass) _translucent = glass;
      _accent =
          DesktopAccent.values
              .where((v) => v.name == json['accent'])
              .firstOrNull ??
          _accent;
      _wallpaper =
          DesktopWallpaper.values
              .where((v) => v.name == json['wallpaper'])
              .firstOrNull ??
          _wallpaper;
      if (json['unpinned'] case List items) {
        _unpinned.addAll(
          items.whereType<String>().where((id) => id.isNotEmpty).map(AppId.new),
        );
      }
      keymap.restore(json['keymap']);
    } on FormatException {
      // A truncated host preference should not keep the desktop from opening.
    }
  }

  @override
  void dispose() {
    keymap.removeListener(notifyListeners);
    keymap.dispose();
    super.dispose();
  }
}
