import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

enum DesktopCommand {
  launcher('Show launcher', 'L'),
  cycle('Next window', 'Y'),
  close('Close window', 'K'),
  left('Snap left', 'H'),
  right('Snap right', 'M');

  const DesktopCommand(this.label, this.letter);
  final String label, letter;
}

// Restrict recording to modified letters, leaving typing, OS keys and Tab alone.
class DesktopKeymap extends ChangeNotifier {
  final _custom = <DesktopCommand, String>{};
  String letter(DesktopCommand command) => _custom[command] ?? command.letter;
  String label(DesktopCommand command) => 'Ctrl + Shift + ${letter(command)}';
  static String? chord(KeyEvent event) {
    final k = HardwareKeyboard.instance;
    if (event is! KeyDownEvent ||
        !k.isControlPressed ||
        !k.isShiftPressed ||
        k.isMetaPressed ||
        k.isAltPressed) {
      return null;
    }
    final key = event.logicalKey.keyLabel.toUpperCase();
    return RegExp(r'^[A-Z]$').hasMatch(key) ? key : null;
  }

  DesktopCommand? lookup(String? key) =>
      DesktopCommand.values.where((c) => letter(c) == key).firstOrNull;
  static bool reserved(String key) => 'NTWQRIJP'.contains(key);
  bool assign(DesktopCommand command, String key) {
    if (!RegExp(r'^[A-Z]$').hasMatch(key) || reserved(key)) return false;
    final used = lookup(key);
    if (used != null && used != command) return false;
    _custom[command] = key;
    notifyListeners();
    return true;
  }

  void reset() {
    _custom.clear();
    notifyListeners();
  }
}
