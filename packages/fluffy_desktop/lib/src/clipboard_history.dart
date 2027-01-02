/// The texts copied last, to paste one of them again. They are in memory
/// only.
class ClipboardHistory {
  ClipboardHistory({this._look});

  final Future<void> Function()? _look;

  /// How many texts it keeps, and how long they may be together.
  static const _most = 25, _longest = 1 << 20;

  final _texts = <String>[];

  /// The texts, the last one first.
  List<String> get texts => List.unmodifiable(_texts);

  /// Keeps [text], which was just copied. One that is there already comes
  /// first again.
  void add(String text) {
    if (text.trim().isEmpty || text.length > _longest) return;
    _texts
      ..remove(text)
      ..insert(0, text);
    var length = _texts.fold(0, (sum, text) => sum + text.length);
    while (_texts.length > _most || length > _longest) {
      length -= _texts.removeLast().length;
    }
  }

  /// Forgets [text] alone.
  void remove(String text) => _texts.remove(text);

  void clear() => _texts.clear();

  /// Lets the host add what it only reads when the person asks, before the
  /// history shows.
  Future<void> look() async => _look?.call();
}
