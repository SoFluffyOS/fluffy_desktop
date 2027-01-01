import 'dart:convert';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';

/// A tab's folder, without the source it is in, which may not be there now.
typedef OpenFolder = ({SourceId source, ResourceId folder, bool trash});

/// The folders a [DesktopFileBrowser] has open, for a host that brings its
/// windows back at the next start. Give the browser one made from what
/// [encode] said the last time.
class FileBrowserSession {
  FileBrowserSession([String? snapshot]) {
    if (snapshot == null) return;
    try {
      if (jsonDecode(snapshot) case {
        'version': 1,
        'tabs': final List<Object?> tabs,
        'active': final int active,
      }) {
        for (final (index, tab) in tabs.take(_most).indexed) {
          if (tab case {
            'source': final String source,
            'folder': final String folder,
          }) {
            if (index == active) this.active = this.tabs.length;
            this.tabs.add((
              source: SourceId(source),
              folder: ResourceId(folder),
              trash: tab['trash'] == true,
            ));
          }
        }
      }
    } on FormatException {
      // It starts where Files always does.
    }
  }

  static const _most = 50;

  /// In the order of the tabs. The browser keeps both up to date.
  List<OpenFolder> tabs = [];
  int active = 0;

  String encode() => jsonEncode({
    'version': 1,
    'tabs': [
      for (final tab in tabs.take(_most))
        {
          'source': tab.source.value,
          'folder': tab.folder.value,
          if (tab.trash) 'trash': true,
        },
    ],
    'active': active,
  });
}
