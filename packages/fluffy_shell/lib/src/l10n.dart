import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:flutter/widgets.dart';

import '../l10n/generated/shell_localizations.dart';

extension ShellL10nContext on BuildContext {
  /// The shell's strings in the app's language, or in the language on
  /// screen for a host that hasn't registered [shellLocalizationsDelegates].
  ShellLocalizations get shellL10n =>
      Localizations.of<ShellLocalizations>(this, ShellLocalizations) ??
      _lookup();
}

/// The shell's strings in the language on screen, for code outside a
/// widget. The shell has more languages than the desktop: Ferret's.
ShellLocalizations shellL10n() => _lookup();

ShellLocalizations _lookup() => lookupShellLocalizations(
  FluffyL10n.pick(ShellLocalizations.delegate.isSupported),
);

/// The delegates a host registers for the shell's strings, in English for
/// a language the shell doesn't ship.
final List<LocalizationsDelegate<Object?>> shellLocalizationsDelegates = [
  FluffyL10n.fallback(ShellLocalizations.delegate),
];
