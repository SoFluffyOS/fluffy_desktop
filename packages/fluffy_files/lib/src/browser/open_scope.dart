import 'package:flutter/widgets.dart';

import 'file_browser.dart';

/// Whether one click opens a file or folder in the [DesktopFileBrowser]s
/// below. Without it, a click selects and a double click opens, as in
/// Windows Explorer, for a mouse and a finger alike.
class FileOpenScope extends InheritedWidget {
  const FileOpenScope({
    super.key,
    required this.singleClick,
    this.expandOnGo = false,
    required super.child,
  });

  final bool singleClick;

  /// Whether going to a folder from the sidebar also opens it in the tree.
  final bool expandOnGo;

  /// Whether going to a folder from the sidebar opens it in the tree, for
  /// the browser at [context].
  static bool expandOnGoOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<FileOpenScope>()?.expandOnGo ??
      false;

  /// Whether one click opens, for the browser at [context].
  static bool singleClickOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<FileOpenScope>()
          ?.singleClick ??
      false;

  @override
  bool updateShouldNotify(FileOpenScope oldWidget) =>
      singleClick != oldWidget.singleClick ||
      expandOnGo != oldWidget.expandOnGo;
}
