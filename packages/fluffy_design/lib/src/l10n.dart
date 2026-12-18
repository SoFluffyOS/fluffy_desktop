import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:flutter/widgets.dart';

import '../l10n/generated/design_localizations.dart';

extension DesignL10nContext on BuildContext {
  /// fluffy_design's strings in the app's language.
  DesignLocalizations get designL10n => DesignLocalizations.of(this);
}

/// fluffy_design's strings in the language on screen, for code outside a
/// widget, such as an enum's label.
DesignLocalizations designL10n() => lookupDesignLocalizations(
  FluffyL10n.pick(DesignLocalizations.delegate.isSupported),
);
