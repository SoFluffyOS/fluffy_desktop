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
    child: InkWell(
      onTap: () => onChange(!value),
      child: LayoutBuilder(
        builder: (context, box) => Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 10, 6),
          child: Row(
            children: [
              if (box.maxWidth > 270) ...[
                Icon(
                  icon,
                  size: 18,
                  color: Theme.of(context).colorScheme.secondaryText,
                ),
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
                child: Switch(
                  value: value,
                  onChanged: onChange,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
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
            child: IconButton(
              tooltip: accent.label,
              onPressed: () => preferences.accent = accent,
              style: IconButton.styleFrom(
                padding: const EdgeInsets.all(3),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: CircleAvatar(
                radius: 15,
                foregroundColor: preferences.dark ? Colors.black : Colors.white,
                backgroundColor: accent.color(preferences.dark),
                child: accent == preferences.accent
                    ? const Icon(Icons.check_rounded, size: 18)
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
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      selected: selected,
      child: SizedBox(
        width: width,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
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
                            Icons.check_circle_rounded,
                            size: 20,
                            color: dark ? Colors.white : Colors.black87,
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
      ),
    );
  }
}
