import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

class _Apps implements ApplicationProvider {
  @override
  Iterable<Application> get applications => const [];

  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(const SizedBox());
}

void main() {
  test('the desktop menu runs each command, with its keys, in sections', () {
    final controller = DesktopController(_Apps());
    addTearDown(controller.dispose);
    final keymap = DesktopKeymap();
    addTearDown(keymap.dispose);
    final ran = <DesktopCommand>[];
    final listening = controller.commandRequests.listen(ran.add);
    addTearDown(listening.cancel);

    final menu = desktopPlatformMenu(
      controller: controller,
      keymap: keymap,
      notifications: false,
    );
    expect(menu.label, 'Desktop');
    final groups = menu.menus.cast<PlatformMenuItemGroup>();
    expect(groups, hasLength(ShortcutSection.values.length));
    final items = [
      for (final group in groups) ...group.members.cast<PlatformMenuItem>(),
    ];
    PlatformMenuItem item(DesktopCommand command) =>
        items.singleWhere((item) => item.label == command.label);

    expect(
      items.any((i) => i.label == DesktopCommand.notifications.label),
      isFalse,
    );
    expect(item(DesktopCommand.overview).shortcut, isNotNull);
    expect(item(DesktopCommand.cycle).shortcut, isNull);

    item(DesktopCommand.overview).onSelected!();
    expect(ran, [DesktopCommand.overview]);
  });
}
