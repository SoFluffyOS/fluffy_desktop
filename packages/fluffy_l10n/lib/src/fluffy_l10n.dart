import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'language.dart';

/// The languages the desktop ships, and the one it shows now.
///
/// Add [delegate] to the app's localization delegates, beside each
/// package's own. It keeps [current] in step with the app's locale, so code
/// outside widgets, such as a command's label or a notification, looks up
/// strings in the language on screen.
abstract final class FluffyL10n {
  /// The `language` preference's value for following the system.
  static const system = 'system';

  /// Every language the desktop ships. Every package that has strings
  /// ships each of these; English is the source and the fallback.
  static const languages = [
    Language('en', 'English'),
    Language('vi', 'Tiếng Việt'),
  ];

  static final List<Locale> supportedLocales = List.unmodifiable([
    for (final language in languages) language.locale,
  ]);

  /// The language with [tag], or null if the desktop doesn't ship it.
  static Language? language(String tag) {
    final code = tag.split(RegExp('[-_]')).first.toLowerCase();
    for (final language in languages) {
      if (language.tag == code) return language;
    }
    return null;
  }

  /// The locale to show for the `language` preference [setting]: the
  /// language it names, or with [system] (or a language not shipped) the
  /// first of the system's [preferred] languages the desktop has, else
  /// English.
  static Locale resolve(String setting, Iterable<Locale>? preferred) {
    if (setting != system) {
      if (language(setting) case final picked?) return picked.locale;
    }
    for (final locale in preferred ?? const <Locale>[]) {
      if (language(locale.languageCode) case final shipped?) {
        return shipped.locale;
      }
    }
    return languages.first.locale;
  }

  /// The locale the app shows now. English until the app's localizations
  /// load.
  static Locale get current => _current;
  static Locale _current = languages.first.locale;

  /// Keeps [current] in step with the app's locale, and loads the date and
  /// number formats for it.
  static const LocalizationsDelegate<FluffyLocale> delegate = _Delegate();

  /// [delegate] for any locale: in its own language when its catalog has
  /// it, else in the language the desktop shows, else English. A package
  /// may have more languages than the desktop ships, as the shell has
  /// Ferret's; a host in a language a catalog lacks shows that catalog's
  /// strings in English instead of failing to find them.
  static LocalizationsDelegate<T> fallback<T>(
    LocalizationsDelegate<T> delegate,
  ) => _Fallback(delegate);

  /// The app's own locale, which may be a language the desktop doesn't
  /// ship, such as German in Ferret. English until the app's
  /// localizations load.
  static Locale get app => _app;
  static Locale _app = languages.first.locale;

  /// The locale a catalog that [supports] some locales shows, for code
  /// outside a widget: the app's own when the catalog has it, else
  /// [current].
  static Locale pick(bool Function(Locale locale) supports) =>
      supports(_app) ? _app : _current;

  /// The shipped locale for [locale]: its language, or English.
  static Locale shipped(Locale locale) =>
      language(locale.languageCode)?.locale ?? languages.first.locale;

  /// Joins [names] with the current language's list separator.
  static String join(Iterable<String> names) {
    final separator = switch (_current.languageCode) {
      'ja' || 'zh' => '、',
      'ar' || 'fa' || 'ur' => '، ',
      _ => ', ',
    };
    return names.join(separator);
  }
}

/// The app's locale, as [FluffyL10n.delegate] loaded it.
@immutable
class FluffyLocale {
  const FluffyLocale(this.locale);
  final Locale locale;
}

class _Delegate extends LocalizationsDelegate<FluffyLocale> {
  const _Delegate();

  static bool _formatsLoaded = false;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<FluffyLocale> load(Locale locale) {
    if (!_formatsLoaded) {
      // The bundled date data initializes synchronously; the future it
      // returns is already complete.
      initializeDateFormatting();
      _formatsLoaded = true;
    }
    final shown = FluffyL10n.shipped(locale);
    if (shown != FluffyL10n._current || locale != FluffyL10n._app) {
      FluffyL10n._current = shown;
      FluffyL10n._app = locale;
      _rebuildEverything();
    }
    Intl.defaultLocale = locale.toLanguageTag();
    return SynchronousFuture(FluffyLocale(locale));
  }

  @override
  bool shouldReload(_Delegate old) => false;

  /// Text read outside `Localizations.of`, such as an enum's label, has no
  /// dependency to rebuild it. Once the new strings are in place, build
  /// every widget again, as a hot reload does: each keeps its state.
  static void _rebuildEverything() {
    final binding = WidgetsBinding.instance;
    if (binding.rootElement == null) return;
    binding.addPostFrameCallback((_) {
      void rebuild(Element element) {
        element.markNeedsBuild();
        element.visitChildren(rebuild);
      }

      binding.rootElement?.visitChildren(rebuild);
    });
    binding.scheduleFrame();
  }
}

class _Fallback<T> extends LocalizationsDelegate<T> {
  const _Fallback(this.inner);
  final LocalizationsDelegate<T> inner;

  @override
  Type get type => inner.type;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<T> load(Locale locale) => inner.load(
    inner.isSupported(locale) ? locale : FluffyL10n.shipped(locale),
  );

  @override
  bool shouldReload(_Fallback<T> old) => inner.shouldReload(old.inner);
}
