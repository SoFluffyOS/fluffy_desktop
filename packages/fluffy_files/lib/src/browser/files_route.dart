import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/foundation.dart';

/// Takes Files to a folder from elsewhere, such as a notification about a
/// file that was just saved.
class FilesRoute extends ChangeNotifier {
  ({SourceId source, ResourceId folder, ResourceId? item})? _asked;

  /// Shows [folder], with [item] in it selected: at once where Files is open,
  /// or when it opens next.
  void show(SourceId source, ResourceId folder, {ResourceId? item}) {
    _asked = (source: source, folder: folder, item: item);
    notifyListeners();
  }

  /// What was asked for and not shown yet, for the browser that shows it.
  ({SourceId source, ResourceId folder, ResourceId? item})? take() {
    final asked = _asked;
    _asked = null;
    return asked;
  }
}
