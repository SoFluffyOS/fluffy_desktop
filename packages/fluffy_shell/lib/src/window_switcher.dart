import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';

import 'l10n.dart';
import 'scroll_lane.dart';

/// A window as the switcher shows it, with the host's own id of type [T].
@immutable
class SwitcherItem<T> {
  const SwitcherItem({
    required this.id,
    required this.label,
    required this.icon,
    this.minimized = false,
  });

  /// The host's own id for the window.
  final T id;

  /// Under its tile, such as "Notes 2".
  final String label;

  /// Its app's icon at a size in points.
  final Widget Function(double size) icon;

  /// Whether the window is minimized: its tile is faded, and choosing it
  /// restores it.
  final bool minimized;
}

/// The windows to switch between, over a dimmed desktop, while the
/// switching keys are held: one tile per window in [items], with the
/// [selected] one marked and its [name] under the row. [T] is the host's
/// type of window id.
class WindowSwitcher<T> extends StatelessWidget {
  const WindowSwitcher({
    super.key,
    required this.items,
    required this.selected,
    required this.name,
    this.hint,
    required this.onSelect,
    required this.onCancel,
    this.glass = true,
  });

  /// The windows, in the order they're switched through.
  final List<SwitcherItem<T>> items;

  /// The id of the window that is chosen if the keys go up now.
  final T selected;

  /// The chosen window's full name, such as "Notes — Groceries".
  final String name;

  /// A line under the name, such as the keys to use. Without one, the
  /// name stands alone, as on Windows and a Mac.
  final String? hint;

  /// Called with a window's id when its tile is pressed.
  final ValueChanged<T> onSelect;

  /// Called when the dimmed area is tapped.
  final VoidCallback onCancel;

  /// Whether the panel is frosted glass, or solid.
  final bool glass;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Stack(
      fit: StackFit.expand,
      children: [
        ModalBarrier(
          color: const Color(0x42000000),
          dismissible: true,
          onDismiss: onCancel,
          semanticsLabel: context.shellL10n.switcherCancel,
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: GlassPanel(
              blur: glass,
              radius: DesktopLook.of(context).radius,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ScrollLane(
                      axis: Axis.horizontal,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (final item in items)
                            _SwitchTile(
                              key: ValueKey<T>(item.id),
                              item: item,
                              selected: item.id == selected,
                              onPressed: () => onSelect(item.id),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    if (hint case final hint?) ...[
                      const SizedBox(height: 6),
                      Text(
                        hint,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: palette.secondaryText,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    super.key,
    required this.item,
    required this.selected,
    required this.onPressed,
  });

  final SwitcherItem<Object?> item;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    if (selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          Scrollable.ensureVisible(context, alignment: .5);
        }
      });
    }
    final palette = context.palette;
    return Semantics(
      selected: selected,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: DesktopButton(
          onPressed: onPressed,
          width: 112,
          height: 120,
          radius: 16,
          padding: const EdgeInsets.all(6),
          background: selected ? palette.selected : null,
          side: selected
              ? BorderSide(color: palette.primary, width: 2)
              : BorderSide.none,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Opacity(opacity: item.minimized ? .5 : 1, child: item.icon(60)),
              const SizedBox(height: 10),
              Flexible(
                child: Text(
                  item.label,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
