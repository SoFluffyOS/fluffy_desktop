/// Keeps each game's layout, as the text of its file.
abstract interface class GameLayoutStore {
  /// The layout of [app], or null without one.
  Future<String?> read(String app);

  Future<void> write(String app, String layout);

  Future<void> delete(String app);
}

/// Keeps layouts until the host closes.
class MemoryGameLayoutStore implements GameLayoutStore {
  final _layouts = <String, String>{};

  @override
  Future<String?> read(String app) async => _layouts[app];

  @override
  Future<void> write(String app, String layout) async => _layouts[app] = layout;

  @override
  Future<void> delete(String app) async => _layouts.remove(app);
}
