import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../l10n/generated/design_localizations.dart';
import 'appearance.dart';

/// A minimal app root for a full-window desktop: a [WidgetsApp] themed with
/// the kit's [FluffyTheme]. [home] stays clear of system bars and the
/// on-screen keyboard. An app that has its own root can embed the desktop
/// without this.
///
/// It shows [language], or the system's language with
/// [FluffyL10n.system], among [FluffyL10n.languages]. A new [language]
/// switches every string at once and keeps every widget's state.
class DesktopApp extends StatelessWidget {
  const DesktopApp({
    super.key,
    required this.home,
    this.title = '',
    this.style = const DesktopStyle(),
    this.background,
    this.language = FluffyL10n.system,
    this.localizationsDelegates = const [],
  });

  final Widget home;
  final String title;
  final DesktopStyle style;

  /// The `language` preference: a tag from [FluffyL10n.languages], or
  /// [FluffyL10n.system].
  final String language;

  /// The host's own delegates, beside the desktop's. The desktop's
  /// packages bring theirs.
  final Iterable<LocalizationsDelegate<Object?>> localizationsDelegates;

  /// Shown behind the system bars. Defaults to the theme's surface.
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final theme = style.theme;
    return FluffyTheme(
      data: theme,
      child: WidgetsApp(
        title: title,
        supportedLocales: FluffyL10n.supportedLocales,
        // A picked language wins; the callback runs only when the system's
        // languages change, so it resolves the system's.
        locale: FluffyL10n.language(language)?.locale,
        localeListResolutionCallback: (preferred, _) =>
            FluffyL10n.resolve(FluffyL10n.system, preferred),
        localizationsDelegates: [
          GlobalWidgetsLocalizations.delegate,
          FluffyL10n.delegate,
          DesignLocalizations.delegate,
          ...localizationsDelegates,
        ],
        color: theme.colors.primary,
        debugShowCheckedModeBanner: false,
        textStyle: theme.typography.base2.copyWith(
          color: DesktopPalette(theme).onSurface,
        ),
        pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
          settings: settings,
          pageBuilder: (context, _, _) => builder(context),
        ),
        home: _Page(background: background, child: home),
      ),
    );
  }
}

class _Page extends StatelessWidget {
  const _Page({required this.background, required this.child});
  final Color? background;
  final Widget child;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: background ?? context.palette.surface,
    child: Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: MediaQuery.removeViewInsets(
        context: context,
        removeBottom: true,
        child: SafeArea(child: child),
      ),
    ),
  );
}
