/// A stable catalog identifier chosen by the application provider.
extension type const AppId(String value) {}

/// Unique during the lifetime of one controller. Never serialize this ID.
extension type const WindowId(int value) {}

/// Opaque to the shell. Only the issuing provider can interpret this value.
extension type const ResourceId(String value) {}

class Application {
  const Application(this.id, this.title, {this.multiple = false});

  final AppId id;
  final String title;

  /// When false, launching this app again brings its existing window forward.
  final bool multiple;
}

enum WindowEventType { opened, ready, failed, closed }

typedef WindowEvent = ({WindowId window, AppId app, WindowEventType type});

enum Access { available, denied, disconnected }

enum Capability { browse, preview }

typedef Entry = ({ResourceId id, String name, bool folder});

/// An adapter can signal loss of access without disclosing transport errors.
/// Other exceptions are presented as retryable loading errors.
class ResourceUnavailable implements Exception {
  const ResourceUnavailable.denied() : access = Access.denied;
  const ResourceUnavailable.disconnected() : access = Access.disconnected;

  final Access access;
}

abstract interface class FileProvider {
  Set<Capability> get capabilities;

  /// A null parent denotes the provider's root.
  Future<List<Entry>> list(ResourceId? parent);

  /// Returns a textual preview, only available for [Capability.preview].
  Future<String> open(ResourceId id);
}

/// The host owns persistence. An in-memory store is sufficient for a session.
abstract interface class LayoutStore {
  String? read();
  void write(String layout);
}

class MemoryLayoutStore implements LayoutStore {
  String? _value;

  @override
  String? read() => _value;

  @override
  void write(String layout) => _value = layout;
}
