import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:flutter/widgets.dart';

import '../l10n/generated/files_localizations.dart';

export '../l10n/generated/files_localizations.dart';

extension FilesL10nContext on BuildContext {
  /// Files' strings in the app's language, or in the language on screen for
  /// a host that hasn't registered [filesLocalizationsDelegates].
  FilesLocalizations get filesL10n =>
      Localizations.of<FilesLocalizations>(this, FilesLocalizations) ??
      _lookup();
}

/// Files' strings in the language on screen, for code outside a widget,
/// such as a menu built on demand or a command's name.
FilesLocalizations filesL10n() => _lookup();

FilesLocalizations _lookup() => lookupFilesLocalizations(
  FluffyL10n.pick(FilesLocalizations.delegate.isSupported),
);

/// The delegates a host registers for Files' strings and its controls', in
/// English for a language Files doesn't ship.
final List<LocalizationsDelegate<Object?>> filesLocalizationsDelegates = [
  FluffyL10n.delegate,
  FluffyL10n.fallback(FilesLocalizations.delegate),
  FluffyL10n.fallback(DesignLocalizations.delegate),
];
