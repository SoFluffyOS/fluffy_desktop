import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'appearance.dart';

/// A minimal app root for a full-window desktop: a [WidgetsApp] themed with
/// the kit's [FluffyTheme]. [home] stays clear of system bars and the
/// on-screen keyboard. An app that has its own root can embed the desktop
/// without this.
class DesktopApp extends StatelessWidget {
  const DesktopApp({
    super.key,
    required this.home,
    this.title = '',
    this.style = const DesktopStyle(),
    this.background,
  });

  final Widget home;
  final String title;
  final DesktopStyle style;

  /// Shown behind the system bars. Defaults to the theme's surface.
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final theme = style.theme;
    return FluffyTheme(
      data: theme,
      child: WidgetsApp(
        title: title,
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
