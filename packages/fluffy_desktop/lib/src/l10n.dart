import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_files/fluffy_files.dart'
    show filesLocalizationsDelegates;
import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:flutter/widgets.dart';

import '../l10n/generated/desktop_localizations.dart';

export '../l10n/generated/desktop_localizations.dart';

extension DesktopL10nContext on BuildContext {
  /// The desktop's strings in the app's language. A widget mounted outside
  /// [FluffyDesktop], such as Files in a host's own window, reads them in
  /// the language on screen.
  DesktopLocalizations get desktopL10n =>
      Localizations.of<DesktopLocalizations>(this, DesktopLocalizations) ??
      _lookup();
}

/// The desktop's strings in the language on screen, for code outside a
/// widget, such as a menu built on demand or an enum's label: the app's
/// own language when the desktop has it, as it has Ferret's, so a label
/// and the sentence around it agree.
DesktopLocalizations desktopL10n() => _lookup();

DesktopLocalizations _lookup() => lookupDesktopLocalizations(
  FluffyL10n.pick(DesktopLocalizations.delegate.isSupported),
);

/// The delegates [FluffyDesktop] brings: its own strings and the design
/// and shell packages', in English for a language the desktop doesn't ship.
final List<LocalizationsDelegate<Object?>> desktopLocalizationsDelegates = [
  FluffyL10n.delegate,
  FluffyL10n.fallback(DesktopLocalizations.delegate),
  FluffyL10n.fallback(DesignLocalizations.delegate),
  ...filesLocalizationsDelegates,
  ...shellLocalizationsDelegates,
];
