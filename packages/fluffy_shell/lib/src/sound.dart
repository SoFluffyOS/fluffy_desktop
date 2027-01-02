import 'package:flutter/foundation.dart';

/// The sound of the device whose apps the desktop shows, such as a phone,
/// as it plays on this computer. The notification panel shows its volume,
/// and where it plays when the host can change that. Notify listeners on
/// any change.
abstract interface class SoundOutput implements Listenable {
  /// From 0 to 1.
  double get volume;
  void setVolume(double volume);

  /// Whether the sound plays here, rather than on the device. Null when
  /// the host can't change where it plays.
  bool? get playsHere;
  void setPlaysHere(bool here);
}

/// A [SoundOutput] the speaker in the notification panel turns off and on
/// again, for a host that can't change where the sound plays.
abstract interface class MutableSound implements SoundOutput {
  /// Its [volume] is 0 meanwhile.
  bool get muted;

  /// Turned on again, the sound is as loud as it was.
  void setMuted(bool muted);
}

/// A [SoundOutput] of a device that lists its speakers, monitors and
/// headphones itself, for a button in the notification panel to open.
abstract interface class RoutedSound implements SoundOutput {
  /// Opens the device's list. Null while there is nothing to choose from,
  /// and the button is away.
  VoidCallback? get chooseOutput;
}

/// A complete in-memory [SoundOutput] for demos, tests and hosts that
/// keep the sound's settings themselves.
class MemorySound extends ChangeNotifier implements SoundOutput {
  MemorySound({this._volume = 1, this._playsHere = true});

  double _volume;
  bool? _playsHere;

  @override
  double get volume => _volume;

  @override
  void setVolume(double volume) {
    final clamped = volume.clamp(0.0, 1.0);
    if (clamped == _volume) return;
    _volume = clamped;
    notifyListeners();
  }

  @override
  bool? get playsHere => _playsHere;

  @override
  void setPlaysHere(bool here) {
    if (_playsHere == null || here == _playsHere) return;
    _playsHere = here;
    notifyListeners();
  }
}
