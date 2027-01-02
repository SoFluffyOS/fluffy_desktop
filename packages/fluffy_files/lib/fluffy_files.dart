/// A tabbed file manager over any [FileSource]: the local disk, a paired
/// device, a server. Give a [FileWorkspace] its sources and show it with a
/// [DesktopFileBrowser]. Everything else is optional.
library;

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';

import 'src/browser/file_browser.dart';
import 'src/workspace/file_workspace.dart';

export 'package:fluffy_desktop_core/fluffy_desktop_core.dart';

export 'l10n/generated/files_localizations.dart' show FilesLocalizations;
export 'src/browser/browser_session.dart';
export 'src/browser/file_browser.dart' show DesktopFileBrowser, FileOpener;
export 'src/browser/file_program.dart';
export 'src/browser/files_route.dart';
export 'src/browser/open_scope.dart';
export 'src/browser/shortcuts.dart';
export 'src/browser/wallpaper_scope.dart';
export 'src/common/file_drag.dart' show DraggedFiles;
export 'src/l10n.dart'
    show FilesL10nContext, filesL10n, filesLocalizationsDelegates;
export 'src/sidebar/place_labels.dart';
export 'src/status/operation_text.dart';
export 'src/workspace/file_ref.dart';
export 'src/workspace/file_workspace.dart';
export 'src/workspace/natural_compare.dart';
export 'src/workspace/source_status.dart';
export 'src/workspace/view_settings.dart';
