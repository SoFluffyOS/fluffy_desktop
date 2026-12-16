import 'package:material_ui/material_ui.dart';

/// A host can use one of these accent pairs or pass its own seed to DesktopStyle.
enum DesktopAccent {
  blue('Blue', Color(0xff0062cc), Color(0xff65aeff)),
  mint('Mint', Color(0xff00695c), Color(0xff65decb)),
  violet('Violet', Color(0xff6045bd), Color(0xffb5a3ff)),
  coral('Coral', Color(0xffad3641), Color(0xffff958d)),
  honey('Honey', Color(0xff895200), Color(0xffffbc52));

  const DesktopAccent(this.label, this.light, this.dark);
  final String label;
  final Color light, dark;

  Color color(bool isDark) => isDark ? dark : light;
}

/// Neutral chrome leaves most of the color to app artwork and the wallpaper.
extension DesktopPalette on ColorScheme {
  bool get isDark => brightness == Brightness.dark;
  Color get titleBar =>
      isDark ? const Color(0xff2c2c2e) : const Color(0xfff2f2f7);
  Color get hairline => onSurface.withValues(alpha: isDark ? 0.12 : .10);
  Color get well => onSurface.withValues(alpha: isDark ? 0.085 : .055);
  Color get selected => primary.withValues(alpha: isDark ? 0.19 : .115);
  Color get panel => isDark ? const Color(0xd6202023) : const Color(0xe0fafafe);
  Color get glass => isDark ? const Color(0xa61c1c1e) : const Color(0xabffffff);
  Color get secondaryText =>
      isDark ? const Color(0xffb2b2be) : const Color(0xff606068);
}

class DesktopStyle {
  const DesktopStyle({this.accent = const Color(0xff65aeff), this.dark = true});
  final Color accent;
  final bool dark;

  static const radius = 12.0;
  static const captionHeight = 36.0;
  static const dockHeight = 60.0;
  static const motion = Duration(milliseconds: 160);
  static const font = 'packages/fluffy_design/Inter';

  ThemeData get theme {
    final seed = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: dark ? Brightness.dark : Brightness.light,
    );
    // Custom seeds must remain readable against the neutral chrome.
    final luminance = accent.computeLuminance();
    final usable = dark ? luminance > .31 : luminance < .20;
    final primary = usable ? accent : seed.primary;
    final scheme = seed.copyWith(
      primary: primary,
      onPrimary: dark ? const Color(0xff0e1421) : Colors.white,
      surface: dark ? const Color(0xff1c1c1e) : Colors.white,
      onSurface: dark ? const Color(0xfffafaff) : const Color(0xff1c1c1e),
      onSurfaceVariant: dark
          ? const Color(0xffc3c3cd)
          : const Color(0xff53535d),
      surfaceContainer: dark
          ? const Color(0xff262629)
          : const Color(0xfff5f5f8),
      surfaceContainerHigh: dark
          ? const Color(0xff2c2c2e)
          : const Color(0xffeeeef2),
      surfaceContainerHighest: dark
          ? const Color(0xff3a3a3d)
          : const Color(0xffe6e6ec),
      surfaceContainerLow: dark
          ? const Color(0xff222225)
          : const Color(0xfff8f8fc),
      outlineVariant: dark ? const Color(0xff414145) : const Color(0xffd9d9df),
      outline: dark ? const Color(0xff9696a0) : const Color(0xff787882),
    );
    final outline = WidgetStateProperty.resolveWith<BorderSide?>(
      (states) => states.contains(WidgetState.focused)
          ? BorderSide(color: primary, width: 2)
          : BorderSide.none,
    );
    final overlay = WidgetStateProperty.resolveWith<Color?>((states) {
      if (states.contains(WidgetState.pressed)) return scheme.selected;
      if (states.contains(WidgetState.hovered)) return scheme.well;
      if (states.contains(WidgetState.focused)) {
        return primary.withValues(alpha: .14);
      }
      return null;
    });
    final button = ButtonStyle(
      side: outline,
      overlayColor: overlay,
      animationDuration: motion,
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
    return ThemeData(
      colorScheme: scheme,
      fontFamily: font,
      fontFamilyFallback: const ['Segoe UI', 'Roboto', 'sans-serif'],
      scaffoldBackgroundColor: scheme.surface,
      focusColor: primary.withValues(alpha: .22),
      hoverColor: scheme.well,
      dividerColor: scheme.hairline,
      dividerTheme: DividerThemeData(
        color: scheme.hairline,
        space: 1,
        thickness: 1,
      ),
      iconButtonTheme: IconButtonThemeData(style: button),
      textButtonTheme: TextButtonThemeData(style: button),
      listTileTheme: ListTileThemeData(
        textColor: scheme.onSurface,
        iconColor: scheme.secondaryText,
        selectedColor: primary,
        selectedTileColor: scheme.selected,
        titleTextStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: scheme.onSurface,
        ),
        subtitleTextStyle: TextStyle(fontSize: 12, color: scheme.secondaryText),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        minLeadingWidth: 20,
        horizontalTitleGap: 12,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: scheme.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: scheme.hairline),
        ),
        textStyle: TextStyle(fontSize: 13, color: scheme.onSurface),
      ),
      tooltipTheme: const TooltipThemeData(
        waitDuration: Duration(milliseconds: 450),
        showDuration: Duration(seconds: 2),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: TextStyle(
          color: scheme.secondaryText,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
