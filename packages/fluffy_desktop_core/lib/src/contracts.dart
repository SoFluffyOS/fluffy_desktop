/// A stable catalog identifier chosen by the application provider.
extension type const AppId(String value) {}

/// Unique during the lifetime of one controller. Never serialize this ID.
extension type const WindowId(int value) {}

/// Opaque to the shell. Only the issuing provider can interpret this value.
extension type const ResourceId(String value) {}

class Application {
  /// An app named [_title]. Give [_titleOf] for a translated name: it's
  /// looked up each time the name shows, so open windows, the dock and the
  /// switcher follow a change of language.
  const Application(
    this.id,
    this._title, {
    this.multiple = false,
    this.pinnedByDefault = true,
    this.restorable = true,
    this.listed = true,
    this.docked = true,
    this.onOpen,
    this.source,
    this._titleOf,
    this._keywordsOf,
  });

  final AppId id;
  final String _title;
  final String Function()? _titleOf;
  final List<String> Function()? _keywordsOf;

  /// The app's name, in the language on screen when [_titleOf] was given.
  String get title => _titleOf?.call() ?? _title;

  /// What else the launcher's search finds the app by, such as the command
  /// that starts it. Never shown.
  List<String> get keywords => _keywordsOf?.call() ?? const [];

  /// The system the app comes from, such as "Linux", for a host that lists
  /// apps of several. It shows only where two of them share a name.
  final String? source;

  /// When false, launching this app again brings its existing window forward.
  final bool multiple;

  /// Whether the app sits in the dock until the person unpins it. Apps a
  /// host lists by the dozen, such as installed programs, start out of the
  /// dock and show there only while open, or once pinned.
  final bool pinnedByDefault;

  /// Whether a saved layout reopens the app's windows. A program whose
  /// windows it opens itself, one per window it shows, isn't restored.
  final bool restorable;

  /// Whether the launcher lists the app, and the dock offers to pin it.
  /// An app that only stands for windows the host didn't start from the
  /// launcher, such as a program's dialog, isn't listed: it shows in the
  /// dock while its windows are open.
  final bool listed;

  /// Whether the dock shows the app: pinned, or while it has a window open.
  /// An app the host puts in the dock itself, such as a button of its own
  /// in the system tray, isn't docked, so it never shows twice.
  final bool docked;

  /// Opens the app outside the desktop, such as full screen on a phone. The
  /// desktop then makes no window for it. Null opens a window.
  final void Function()? onOpen;
}

enum WindowEventType { opened, ready, failed, closed }

typedef WindowEvent = ({WindowId window, AppId app, WindowEventType type});

enum Access { available, denied, disconnected }

/// An adapter can signal loss of access without disclosing transport errors.
/// Other exceptions are presented as retryable loading errors.
class ResourceUnavailable implements Exception {
  const ResourceUnavailable.denied() : access = Access.denied;
  const ResourceUnavailable.disconnected() : access = Access.disconnected;

  final Access access;
}

/// A launch that failed for a reason the host can put in the person's
/// words, such as a phone that can't send one more app. The window shows
/// [title] and [detail] in place of a plain "couldn't open", with Retry.
/// Look the words up when they are read, so they follow the language.
abstract interface class ExplainedFailure implements Exception {
  String get title;

  /// What to do about it; null when the title says enough.
  String? get detail;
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
