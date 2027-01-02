<h1 align="center">Fluffy Desktop</h1>

<p align="center">
  <b>A desktop made of Flutter widgets: windows, a dock, a launcher, notifications, Settings and a file manager.</b>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="License: MIT"></a>
  <img src="https://img.shields.io/badge/Flutter-3.50%2B-02569B?logo=flutter" alt="Flutter 3.50 or later">
  <img src="https://img.shields.io/badge/platforms-Android%20%7C%20Linux%20%7C%20Web%20%7C%20Windows-informational" alt="Platforms: Android, Linux, Web, Windows">
  <img src="https://img.shields.io/badge/status-early-orange" alt="Status: early">
  <a href="https://github.com/sponsors/simonpham"><img src="https://img.shields.io/badge/sponsor-%E2%9D%A4-db61a2" alt="Sponsor"></a>
</p>

Hi folks 👋

Your app wants a desktop: a phone that drives a monitor, a remote device shown on a computer, a kiosk, a Linux session. The windows are the easy part. Then come snapping, focus and stacking, a dock that gets out of the way, a launcher and a window switcher on the keyboard, notifications, settings people can change, a file manager, touch and screen readers, and all of it in their language.

**Fluffy Desktop** is all of that as widgets. Your app supplies the apps and the files; the desktop draws everything around them.

<p align="center">
  <img src="docs/images/desktop.webp" alt="Files and Notes side by side on Fluffy Desktop, with the dock below" width="820">
</p>

- 🪟 **Windows.** Move, resize, snap to halves, quarters and thirds, maximize, minimize, and several windows of one app. Windows sit as rounded islands on glass, with continuous corners that nest.
- 🧭 **A shell to get around.** A dock that floats clear of windows and docks to an edge when one covers it, a launcher, a window switcher, virtual desktops and a notification panel with inline replies, ongoing status with progress bars, and a media control for what plays.
- ⚙️ **Settings people can change.** Theme, accent, wallpaper, glass, corner radius and spacing, the dock's edge, size and behaviour, and every shortcut, with profiles and conflict checks.
- 🗂️ **A file manager.** Tabs, several sources in one window, copy and move across them, conflicts, trash and undo. The local disk comes built in; any other storage is one class away.
- 👆 **Mouse, keyboard and touch.** Phone layouts, 40-point touch targets, keyboard paths through every menu, and screen reader labels.
- 🌐 **Translated.** Every string comes from a catalog. The desktop speaks English and Vietnamese, and 16 more languages when its host asks for them, as Ferret does.
- 🧩 **Use only what you need.** Take the whole desktop, or only the dock, launcher, switcher and notification panel for a host that has windows of its own.

No Material or Cupertino: it's built on Flutter's widgets and [sofluffy_ui](https://github.com/SoFluffyOS/sofluffy_ui).

## 🚧 Status

Early. It runs Otter, an Android desktop that isn't public yet, and is coming to [Ferret](https://github.com/SoFluffyOS/ferret)'s desktop mode. The API still changes between commits, and nothing is on pub.dev: add it to your app as a Git submodule pinned to a commit.

Checked on Windows, Linux, the web (Chrome) and Android phones. macOS and iOS should work but haven't been tried. On Windows and Linux the glass falls back to a plain blur, because Flutter GPU isn't available there yet.

## ▶️ Try it

The playground runs two desktops side by side, with sample files and notes, and a simulated paired phone. It needs no phone, account or network.

```sh
git clone --recurse-submodules https://github.com/SoFluffyOS/fluffy_desktop.git
cd fluffy_desktop
flutter pub get --enforce-lockfile
cd examples/playground
flutter run -d windows    # or linux, chrome
```

Use the button with two arrows in the dock to switch desktops. [The playground's guide](examples/playground/README.md) walks through what to try, and [Using the desktop](docs/using.md) lists everything a person can do, with the default keys.

## 📦 Add it to your app

Add the repository as a submodule, pinned to a commit:

```sh
git submodule add https://github.com/SoFluffyOS/fluffy_desktop.git packages/fluffy_desktop
git submodule update --init --recursive
```

Depend on the desktop by path:

```yaml
dependencies:
  fluffy_desktop:
    path: packages/fluffy_desktop/packages/fluffy_desktop
```

Then give it your apps and show it:

```dart
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';

void main() => runApp(const DesktopApp(home: MyDesktop()));

class MyDesktop extends StatefulWidget {
  const MyDesktop({super.key});

  @override
  State<MyDesktop> createState() => _MyDesktopState();
}

class _MyDesktopState extends State<MyDesktop> {
  final _controller = DesktopController(MyApps()); // your ApplicationProvider
  final _preferences = DesktopPreferences();

  @override
  void dispose() {
    _controller.dispose();
    _preferences.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FluffyDesktop(controller: _controller, preferences: _preferences);
}
```

[Add Fluffy Desktop to an app](docs/integrating.md) covers the rest: files, notifications, Settings pages of your own, shortcuts for your apps, layouts and who owns what. The playground's [DemoHost](examples/playground/lib/demo.dart) shows a complete host.

## 🧱 Packages

| Package | What it holds |
| --- | --- |
| [fluffy_desktop](packages/fluffy_desktop) | The desktop: windows, dock, panels, Settings, the file manager and small tools. Import `package:fluffy_desktop/fluffy_desktop.dart`; it re-exports what a host needs |
| [fluffy_files](packages/fluffy_files) | The file manager, for a desktop or any app: tabs, a folder tree, previews, copy, move, trash and undo over any `FileSource`. See [its README](packages/fluffy_files/README.md) |
| [fluffy_shell](packages/fluffy_shell) | The dock, launcher, window switcher, notification panel and media control as widgets that take plain data, for a host with windows of its own. See [shell widgets](docs/design/shell-widgets.md) |
| [fluffy_game_controls](packages/fluffy_game_controls) | Plays touch games with a keyboard: keys over the game's own buttons, an editor for them and their files, for any host that shows a game and can send it touches. See [game controls](docs/design/game-controls.md) |
| [fluffy_window_manager](packages/fluffy_window_manager) | Window identity, stacking, focus, lifecycle, resizing and keymaps |
| [fluffy_design](packages/fluffy_design) | The desktop's theme over sofluffy_ui, the app root, menus, glass panels, islands and wallpapers |
| [fluffy_desktop_core](packages/fluffy_desktop_core) | Pure Dart: ids, events, the `FileSource` contract, notification, media and battery records, geometry and layouts |
| [fluffy_local_files](packages/fluffy_local_files) | A `FileSource` for the local disk: known folders, drives, trash, safe writes and streamed copies |
| [fluffy_l10n](packages/fluffy_l10n) | The language list, picking the locale, and the checks every repository runs on its strings |

The folder tree in Files is [fluffy_file_tree](https://github.com/SoFluffyOS/fluffy_file_tree). Splits come from [panes](https://pub.dev/packages/panes), icons from [Lucide](https://lucide.dev), and the font is [Inter](packages/fluffy_design/fonts/OFL.txt).

## 📚 Docs

- [Using the desktop](docs/using.md): windows, the dock, Files, Settings and every default shortcut.
- [Add Fluffy Desktop to an app](docs/integrating.md): the host's side, step by step.
- Design notes: [shell widgets](docs/design/shell-widgets.md), [virtual desktops](docs/design/virtual-desktops.md), [the file manager](docs/design/file-manager.md), [game controls](docs/design/game-controls.md) and [languages](docs/design/l10n.md).

## 🤝 Contributing

Bug reports, translations and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md), and [SECURITY.md](SECURITY.md) for anything security-related.

## 📄 License

[MIT](LICENSE). The bundled Inter font is under the [SIL Open Font License](packages/fluffy_design/fonts/OFL.txt).
