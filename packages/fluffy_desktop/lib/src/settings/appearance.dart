part of 'settings.dart';

class _Field extends StatelessWidget {
  const _Field({required this.title, required this.child});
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

class _Toggle extends StatelessWidget {
  const _Toggle({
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
      scales: false,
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
  Widget build(BuildContext context) => _Field(
    title: 'Accent color',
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

class _WallpaperPicker extends StatelessWidget {
  const _WallpaperPicker(this.preferences);
  final DesktopPreferences preferences;
  @override
  Widget build(BuildContext context) => _Field(
    title: 'Wallpaper',
    child: LayoutBuilder(
      builder: (context, box) {
        final w = ((box.maxWidth - 16) / 3).clamp(60.0, 120.0);
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final wallpaper in DesktopWallpaper.values)
              _WallpaperButton(
                width: w,
                wallpaper: wallpaper,
                dark: preferences.dark,
                selected: wallpaper == preferences.wallpaper,
                onTap: () => preferences.wallpaper = wallpaper,
              ),
          ],
        );
      },
    ),
  );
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
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9),
                  gradient: wallpaper.preview(dark),
                  border: Border.all(
                    color: selected ? colors.primary : colors.hairline,
                    width: selected ? 2 : 1,
                  ),
                ),
                child: selected
                    ? Center(
                        child: Icon(
                          LucideIcons.circleCheck,
                          size: 20,
                          color: dark
                              ? FluffyColors.white
                              : const Color(0xdd000000),
                        ),
                      )
                    : null,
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
class _Choice<T> extends StatelessWidget {
  const _Choice({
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
    return _Field(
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
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: value == selected
                          ? FontWeight.w600
                          : FontWeight.w500,
                    ),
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
  Widget build(BuildContext context) {
    const range = DesktopPreferences.dockSizes;
    return _Field(
      title: 'Dock size',
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              label: 'Dock size',
              value: '${preferences.dockSize.round()} px',
              child: FluffySlider(
                value: preferences.dockSize,
                min: range.min,
                max: range.max,
                divisions: ((range.max - range.min) / 4).round(),
                onChanged: (v) => preferences.dockSize = v,
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 44,
            child: Text(
              '${preferences.dockSize.round()} px',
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
}
