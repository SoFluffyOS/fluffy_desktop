import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:flutter/widgets.dart';

import '../l10n/generated/game_controls_localizations.dart';

extension GameControlsL10nContext on BuildContext {
  /// The controls' strings in the app's language, or in the language on
  /// screen for a host that hasn't registered
  /// [gameControlsLocalizationsDelegates].
  GameControlsLocalizations get gameControlsL10n =>
      Localizations.of<GameControlsLocalizations>(
        this,
        GameControlsLocalizations,
      ) ??
      _lookup();
}

/// The controls' strings in the language on screen, for code outside a
/// widget, such as a title bar's button.
GameControlsLocalizations gameControlsL10n() => _lookup();

GameControlsLocalizations _lookup() => lookupGameControlsLocalizations(
  FluffyL10n.pick(GameControlsLocalizations.delegate.isSupported),
);

/// The delegates a host registers for the controls' strings, in English for
/// a language they don't have.
final List<LocalizationsDelegate<Object?>> gameControlsLocalizationsDelegates =
    [FluffyL10n.fallback(GameControlsLocalizations.delegate)];
