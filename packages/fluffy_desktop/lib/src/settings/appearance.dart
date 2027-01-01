part of 'settings.dart';

/// A titled setting in [DesktopSettings], with its control below the title.
/// Hosts use it in their own [SettingsSection]s to match the desktop's.
class SettingsField extends StatelessWidget {
  const SettingsField({super.key, required this.title, required this.child});
  final String title;
  final Widget child;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        child,
      ],
    ),
  );
}

/// A setting that is on or off, as a row with a switch.
class SettingsToggle extends StatelessWidget {
  const SettingsToggle({
    super.key,
    required this.label,
    required this.icon,
    required this.value,
    required this.onChange,
  });
  final String label;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChange;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: DesktopButton(
      onPressed: () => onChange(!value),
      isButton: false,
      child: LayoutBuilder(
        builder: (context, box) => Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 10, 6),
          child: Row(
            children: [
              if (box.maxWidth > 270) ...[
                Icon(icon, size: 18, color: context.palette.secondaryText),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              ExcludeFocus(
                child: SwitchToggle(value: value, onChanged: onChange),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _AccentPicker extends StatelessWidget {
  const _AccentPicker(this.preferences);
  final DesktopPreferences preferences;
  @override
  Widget build(BuildContext context) => SettingsField(
    title: context.desktopL10n.settingsAccentColor,
    child: Wrap(
      spacing: 5,
      runSpacing: 4,
      children: [
        for (final accent in DesktopAccent.values)
          Semantics(
            selected: accent == preferences.accent,
            child: DesktopButton(
              tooltip: accent.label,
              onPressed: () => preferences.accent = accent,
              radius: 18,
              padding: const EdgeInsets.all(3),
              color: preferences.dark ? FluffyColors.black : FluffyColors.white,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: accent.color(preferences.dark),
                  shape: BoxShape.circle,
                ),
                child: accent == preferences.accent
                    ? const Icon(LucideIcons.check, size: 18)
                    : null,
              ),
            ),
          ),
      ],
    ),
  );
}

class _WallpaperPicker extends StatefulWidget {
  const _WallpaperPicker(this.preferences);
  final DesktopPreferences preferences;

  @override
  State<_WallpaperPicker> createState() => _WallpaperPickerState();
}

class _WallpaperPickerState extends State<_WallpaperPicker> {
  bool _choosing = false;

  /// The picture just chosen couldn't be used.
  bool _failed = false;

  DesktopPreferences get prefs => widget.preferences;

  Future<void> _choose(WallpaperScope pictures) async {
    final choose = pictures.choose;
    if (choose == null || _choosing) return;
    setState(() {
      _choosing = true;
      _failed = false;
    });
    bool? taken;
    try {
      taken = await choose();
    } on Object {
      taken = false;
    }
    if (!mounted) return;
    setState(() {
      _choosing = false;
      if (taken == false) _failed = true;
    });
  }

  void _showPicture(WallpaperScope pictures) {
    setState(() => _failed = false);
    if (prefs.picture != null) {
      prefs.showPicture = true;
    } else {
      unawaited(_choose(pictures));
    }
  }

  @override
  Widget build(BuildContext context) {
    final pictures = WallpaperScope.maybeOf(context);
    final palette = context.palette;
    final picked = pictures != null && prefs.showPicture;
    final count = prefs.wallpapers.length + (pictures == null ? 0 : 1);
    final l10n = context.desktopL10n;
    return SettingsField(
      title: l10n.settingsWallpaper,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, box) {
              final w = ((box.maxWidth - 8 * (count - 1)) / count).clamp(
                60.0,
                120.0,
              );
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final wallpaper in prefs.wallpapers)
                    _WallpaperButton(
                      width: w,
                      wallpaper: wallpaper,
                      dark: prefs.dark,
                      selected: !picked && wallpaper == prefs.wallpaper,
                      onTap: () {
                        setState(() => _failed = false);
                        prefs.wallpaper = wallpaper;
                      },
                    ),
                  if (pictures != null)
                    _PictureButton(
                      width: w,
                      pictures: pictures,
                      dark: prefs.dark,
                      selected: picked,
                      busy: _choosing,
                      onTap: pictures.choose == null && prefs.picture == null
                          ? null
                          : () => _showPicture(pictures),
                    ),
                ],
              );
            },
          ),
          if (pictures != null && picked) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final fit in WallpaperFit.values)
                  _SmallChoice(
                    label: fit.label,
                    selected: fit == prefs.pictureFit,
                    onTap: () => prefs.pictureFit = fit,
                  ),
                if (pictures.choose != null)
                  _SmallChoice(
                    label: l10n.settingsChooseAnother,
                    icon: LucideIcons.imageUp,
                    selected: false,
                    onTap: _choosing ? null : () => _choose(pictures),
                  ),
                if (pictures.remove case final remove?)
                  _SmallChoice(
                    label: l10n.settingsRemovePicture,
                    icon: LucideIcons.trash2,
                    selected: false,
                    onTap: _choosing ? null : () => unawaited(remove()),
                  ),
              ],
            ),
          ],
          if ((_failed ? l10n.settingsPictureUnusable : null) ?? _hint(pictures)
              case final text?) ...[
            const SizedBox(height: 8),
            Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: _failed ? palette.error : palette.secondaryText,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String? _hint(WallpaperScope? pictures) {
    if (pictures == null || pictures.choose != null || prefs.picture != null) {
      return null;
    }
    return context.desktopL10n.settingsPictureHint;
  }
}

/// The picture the person chose as their wallpaper, or a button to choose
/// one.
class _PictureButton extends StatelessWidget {
  const _PictureButton({
    required this.width,
    required this.pictures,
    required this.dark,
    required this.selected,
    required this.busy,
    required this.onTap,
  });
  final double width;
  final WallpaperScope pictures;
  final bool dark, selected, busy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final picture = pictures.picture;
    final border = BorderSide(
      color: selected ? colors.primary : colors.hairline,
      width: selected ? 2 : 1,
    );
    return Semantics(
      selected: selected,
      label: picture == null
          ? context.desktopL10n.settingsChoosePicture
          : context.desktopL10n.settingsPicture,
      excludeSemantics: true,
      button: true,
      enabled: onTap != null,
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: DesktopButton(
          onPressed: onTap,
          padding: const EdgeInsets.all(2),
          child: Column(
            children: [
              Container(
                height: width * .59,
                clipBehavior: Clip.antiAlias,
                foregroundDecoration: roundedDecoration(
                  BorderRadius.circular(9),
                  side: border,
                ),
                decoration: roundedDecoration(
                  BorderRadius.circular(9),
                  color: colors.well,
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (picture != null)
                      _StoredPicture(
                        store: pictures.store,
                        picture: picture,
                        width: width,
                      )
                    else
                      Icon(
                        LucideIcons.imagePlus,
                        size: 20,
                        color: onTap == null
                            ? colors.hairline
                            : colors.secondaryText,
                      ),
                    if (busy)
                      const Center(child: FluffySpinner(size: 18))
                    else if (selected)
                      const Center(
                        child: Icon(
                          LucideIcons.circleCheck,
                          size: 20,
                          color: FluffyColors.white,
                          shadows: [
                            Shadow(color: Color(0x99000000), blurRadius: 6),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 5),
              Text(
                picture == null
                    ? context.desktopL10n.settingsPictureMore
                    : context.desktopL10n.settingsPicture,
                style: TextStyle(
                  fontSize: 12,
                  color: selected ? colors.primary : colors.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A small copy of the stored picture.
class _StoredPicture extends StatefulWidget {
  const _StoredPicture({
    required this.store,
    required this.picture,
    required this.width,
  });
  final WallpaperStore store;
  final String picture;
  final double width;

  @override
  State<_StoredPicture> createState() => _StoredPictureState();
}

class _StoredPictureState extends State<_StoredPicture> {
  Uint8List? _bytes;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(_StoredPicture old) {
    super.didUpdateWidget(old);
    if (old.picture != widget.picture) unawaited(_load());
  }

  Future<void> _load() async {
    final picture = widget.picture;
    Uint8List? bytes;
    try {
      bytes = await widget.store.read();
    } on Object {
      bytes = null;
    }
    if (mounted && picture == widget.picture) setState(() => _bytes = bytes);
  }

  @override
  Widget build(BuildContext context) {
    final bytes = _bytes;
    if (bytes == null) return const SizedBox.shrink();
    return Image.memory(
      bytes,
      fit: BoxFit.cover,
      cacheWidth: (widget.width * MediaQuery.devicePixelRatioOf(context))
          .round(),
      gaplessPlayback: true,
      excludeFromSemantics: true,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
  }
}

/// A compact button among a few, for options under a field.
class _SmallChoice extends StatelessWidget {
  const _SmallChoice({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });
  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Semantics(
      selected: selected,
      child: DesktopButton(
        onPressed: onTap,
        background: selected ? palette.selected : palette.well,
        color: selected ? palette.primary : palette.onSurface,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            if (icon case final icon?) Icon(icon, size: 14),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _WallpaperButton extends StatelessWidget {
  const _WallpaperButton({
    required this.width,
    required this.wallpaper,
    required this.dark,
    required this.selected,
    required this.onTap,
  });
  final double width;
  final DesktopWallpaper wallpaper;
  final bool dark, selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    return Semantics(
      selected: selected,
      child: SizedBox(
        width: width,
        child: DesktopButton(
          onPressed: onTap,
          padding: const EdgeInsets.all(2),
          child: Column(
            children: [
              Container(
                height: width * .59,
                // The wallpaper itself, drawn at a screen's size and scaled
                // down, under its outline.
                foregroundDecoration: roundedDecoration(
                  BorderRadius.circular(9),
                  side: BorderSide(
                    color: selected ? colors.primary : colors.hairline,
                    width: selected ? 2 : 1,
                  ),
                ),
                child: ClipRSuperellipse(
                  borderRadius: BorderRadius.circular(9),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ExcludeSemantics(
                        child: FittedBox(
                          fit: BoxFit.cover,
                          clipBehavior: Clip.hardEdge,
                          child: SizedBox(
                            width: 1280,
                            height: 800,
                            child: wallpaper.draw(context, dark),
                          ),
                        ),
                      ),
                      if (selected)
                        const Center(
                          child: Icon(
                            LucideIcons.circleCheck,
                            size: 20,
                            color: FluffyColors.white,
                            shadows: [
                              Shadow(color: Color(0x99000000), blurRadius: 6),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                wallpaper.label,
                style: TextStyle(
                  fontSize: 12,
                  color: selected ? colors.primary : colors.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One choice of a few, as a row of buttons that wraps when narrow.
class SettingsChoice<T> extends StatelessWidget {
  const SettingsChoice({
    super.key,
    required this.title,
    required this.values,
    required this.label,
    required this.selected,
    required this.onSelect,
  });
  final String title;
  final List<T> values;
  final String Function(T value) label;
  final T selected;
  final ValueChanged<T> onSelect;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SettingsField(
      title: title,
      child: Semantics(
        container: true,
        label: title,
        child: Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final value in values)
              Semantics(
                selected: value == selected,
                inMutuallyExclusiveGroup: true,
                child: DesktopButton(
                  onPressed: () => onSelect(value),
                  radius: 8,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  background: value == selected
                      ? palette.selected
                      : palette.well,
                  side: BorderSide(
                    color: value == selected
                        ? palette.primary
                        : FluffyColors.transparent,
                  ),
                  child: Text(
                    label(value),
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The floating dock's icon size, in 4 point steps.
class _DockSize extends StatelessWidget {
  const _DockSize(this.preferences);
  final DesktopPreferences preferences;

  @override
  Widget build(BuildContext context) => _SizeSlider(
    title: context.desktopL10n.settingsDockSize,
    value: preferences.dockSize,
    range: DesktopPreferences.dockSizes,
    step: 4,
    label: (v) => context.desktopL10n.pixels(v.round()),
    onChanged: (v) => preferences.dockSize = v,
  );
}

/// How long the active app's mark under its dock icon is: a dot, or a bar
/// up to 20 points.
class _IndicatorLength extends StatelessWidget {
  const _IndicatorLength(this.preferences);
  final DesktopPreferences preferences;

  @override
  Widget build(BuildContext context) => _SizeSlider(
    title: context.desktopL10n.settingsIndicator,
    value: preferences.indicator,
    range: DesktopPreferences.indicators,
    step: 2,
    label: (v) => v <= DesktopPreferences.indicators.min
        ? context.desktopL10n.settingsIndicatorDot
        : context.desktopL10n.pixels(v.round()),
    onChanged: (v) => preferences.indicator = v,
  );
}

/// A slider over [range] in [step]s, with its value written beside it.
class _SizeSlider extends StatelessWidget {
  const _SizeSlider({
    required this.title,
    required this.value,
    required this.range,
    required this.step,
    required this.label,
    required this.onChanged,
  });

  final String title;
  final double value, step;
  final ({double min, double max}) range;
  final String Function(double) label;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) => SettingsField(
    title: title,
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            label: title,
            value: label(value),
            child: FluffySlider(
              value: value,
              min: range.min,
              max: range.max,
              divisions: ((range.max - range.min) / step).round(),
              onChanged: onChanged,
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 44,
          child: Text(
            label(value),
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 13,
              color: context.palette.secondaryText,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    ),
  );
}
