import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'l10n.dart';

/// A host can use one of these accent pairs or pass its own seed to DesktopStyle.
enum DesktopAccent {
  blue(Color(0xff0062cc), Color(0xff65aeff)),
  violet(Color(0xff6045bd), Color(0xffb5a3ff)),
  pink(Color(0xffb0306a), Color(0xffff9cc9)),
  coral(Color(0xffad3641), Color(0xffff958d)),
  honey(Color(0xff895200), Color(0xffffbc52)),
  green(Color(0xff2e7a32), Color(0xff86dc8c)),
  mint(Color(0xff00695c), Color(0xff65decb)),
  graphite(Color(0xff545a63), Color(0xffb9bec6));

  const DesktopAccent(this.light, this.dark);
  final Color light, dark;

  /// The accent's name in the language on screen.
  String get label => switch (this) {
    blue => designL10n().accentBlue,
    mint => designL10n().accentMint,
    violet => designL10n().accentViolet,
    coral => designL10n().accentCoral,
    honey => designL10n().accentHoney,
    pink => designL10n().accentPink,
    green => designL10n().accentGreen,
    graphite => designL10n().accentGraphite,
  };

  Color color(bool isDark) => isDark ? dark : light;
}

/// Neutral chrome leaves most of the color to app artwork and the wallpaper.
/// Every tone follows the nearest [FluffyTheme], so a host can restyle the
/// shell through the kit's own theme data.
class DesktopPalette {
  const DesktopPalette(this._theme);
  final FluffyThemeData _theme;

  ColorData get _colors => _theme.colors;
  bool get isDark => _theme.isDark;
  Color _pick(int dark, int light) => Color(isDark ? dark : light);

  Color get primary => _colors.primary;
  Color get onSurface => isDark ? _colors.neutral1 : _colors.neutral7;
  Color get surface => isDark ? _colors.neutral7 : _colors.neutral1;
  Color get raised => isDark ? _colors.neutral6 : _colors.neutral2;
  Color get secondaryText => isDark ? _colors.neutral4 : _colors.neutral5;
  Color get error => _pick(0xffff8a80, 0xffb3261e);

  Color get titleBar => raised;
  Color get sidebar => _pick(0xff222225, 0xfff8f8fc);
  Color get solidPanel => _pick(0xff262629, 0xfff5f5f8);
  Color get panel => _pick(0xd6202023, 0xe0fafafe);
  Color get glass => _pick(0xa61c1c1e, 0xabffffff);
  Color get hairline => onSurface.withValues(alpha: isDark ? 0.12 : .10);
  Color get well => onSurface.withValues(alpha: isDark ? 0.085 : .055);
  Color get selected => primary.withValues(alpha: isDark ? 0.19 : .115);
}

extension DesktopPaletteContext on BuildContext {
  DesktopPalette get palette => DesktopPalette(fluffyTheme);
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

  /// For code: the system's own font with letters of one width.
  static const codeFont = 'monospace';
  static const codeFontFallback = [
    'Cascadia Mono',
    'Consolas',
    'DejaVu Sans Mono',
    'Menlo',
  ];

  FluffyThemeData get theme {
    final neutrals = dark ? _darkNeutrals : _lightNeutrals;
    return FluffyThemeData(
      brightness: dark ? Brightness.dark : Brightness.light,
      // Draw the kit's desktop layout on Android too. Touch targets follow
      // the FluffyDensityScope that the shell sets from its size.
      platform: TargetPlatform.linux,
      typography: const TypographyData(fontFamily: font, bodyFontFamily: font),
      // Custom seeds must remain readable against the neutral chrome.
      colors: neutrals.copyWith(
        primary: readableOn(
          accent,
          dark ? neutrals.neutral6 : neutrals.neutral2,
          toward: dark ? neutrals.neutral1 : neutrals.neutral7,
        ),
      ),
    );
  }

  static const _darkNeutrals = ColorData(
    primary: Color(0xff65aeff),
    secondary: Color(0xffb5a3ff),
    neutral1: Color(0xfffafaff),
    neutral2: Color(0xffe6e6ec),
    neutral3: Color(0xffd9d9df),
    neutral4: Color(0xffb2b2be),
    neutral5: Color(0xff4a4a50),
    neutral6: Color(0xff2c2c2e),
    neutral7: Color(0xff1c1c1e),
  );
  static const _lightNeutrals = ColorData(
    primary: Color(0xff0062cc),
    secondary: Color(0xff6045bd),
    neutral1: Color(0xffffffff),
    neutral2: Color(0xfff2f2f7),
    neutral3: Color(0xffe6e6ec),
    neutral4: Color(0xffd1d1d6),
    neutral5: Color(0xff606068),
    neutral6: Color(0xff2c2c2e),
    neutral7: Color(0xff1c1c1e),
  );
}
