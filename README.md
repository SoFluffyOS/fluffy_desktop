# Fluffy Desktop

A Flutter desktop shell with two independent, offline hosts. **Otter** opens local sample files and editable notes. **Ferret** demonstrates a paired file tree and a simulated phone viewer. Both desktops can stay mounted in the same Flutter tree. Each has its own controller, keymap, preferences, layout store and providers.

## Run the playground

Tested with Flutter 3.50.3 and Dart 3.14.3. Install the Flutter toolchain for the target you want to run. From this repository root, fetch the design kit and resolve the workspace once.

```sh
git submodule update --init --recursive
flutter pub get --enforce-lockfile
cd examples/playground
flutter run -d windows
```

Use `flutter run -d linux` on Linux or `flutter run -d chrome` for a browser preview. The launchers, documents, font, icons, shader and phone artwork are local. First-time dependency resolution and SDK setup may need a connection. A running desktop needs no phone, account, network or privileged service.

Use the **Otter** button with the two arrows in the dock to switch to **Ferret**. Use the same control to return. On a narrow screen, or with the dock on a side edge, the button shows just the arrows. Use **Demo controls** in its tray to try permission errors and retries.

## Workspace dependencies

The package graph is acyclic. The table lists direct dependencies within the workspace. The UI is built on [sofluffy_ui](https://github.com/SoFluffyOS/sofluffy_ui), pinned at `packages/sofluffy_ui` from its `develop` branch. The [fluffy_file_tree](https://github.com/SoFluffyOS/fluffy_file_tree) package, which draws the folder tree in the Files sidebar, is pinned at `packages/fluffy_file_tree` from its `main` branch. Resizable splits come from [panes](https://pub.dev/packages/panes). Icons come from Lucide. The window manager uses the Flutter SDK directly.

| Member | Workspace dependencies | Responsibility |
| --- | --- | --- |
| [fluffy_desktop_core](packages/fluffy_desktop_core/lib/fluffy_desktop_core.dart) | None | Pure Dart IDs, metadata, events, the `FileSource` contract, notification and battery records, geometry and layout records |
| [fluffy_local_files](packages/fluffy_local_files/lib/fluffy_local_files.dart) | Core | Optional local disk `FileSource`: IDs confined to a root, safe writes, streamed copies, known folders, drives and trash |
| [fluffy_design](packages/fluffy_design/lib/fluffy_design.dart) | None | Desktop theme for sofluffy_ui, app root, menus, document text, glass panels, window islands and wallpaper |
| [fluffy_shell](packages/fluffy_shell/lib/fluffy_shell.dart) | Core, design | The desktop's pieces as widgets that take plain data, for any host: the dock, the launcher, the window switcher, the notification panel with `NotificationProvider`, and the scrolling icon lane. A host without the window manager, such as a phone mirror that shows Android's own windows, uses them alone. See [shell widgets](docs/design/shell-widgets.md) |
| [fluffy_window_manager](packages/fluffy_window_manager/lib/fluffy_window_manager.dart) | Core | Window identity and stacking, focus, lifecycle, resize delivery and keymaps |
| [fluffy_desktop](packages/fluffy_desktop/lib/fluffy_desktop.dart) | Core, design, shell, window manager, fluffy_file_tree | Public facade, shell, window controls, the dock and panels fed from its windows, settings, the file manager and reusable tools |
| [playground](examples/playground/lib/main.dart) | Desktop facade | Local and paired demo sessions, app factories, fixtures and recovery scenarios |

Consumers import `package:fluffy_desktop/fluffy_desktop.dart`. The facade re-exports every public type needed to compose a desktop. Platform plugins, IO, authentication and durable storage belong to the host. A host that browses its own disk can add `fluffy_local_files`, the only member that uses `dart:io`. See the [bundled Inter license](packages/fluffy_design/fonts/OFL.txt).

Use the kit's controls first. `DesktopApp` hosts `WidgetsApp` under `FluffyTheme`. Search uses `InputText`, actions use `Button` or `Tappable`, and dialogs and menus use `DialogCard` and `MenuOverlay`. Add missing desktop controls to `fluffy_design` using the kit and Flutter widgets. For example, `DesktopTextArea` adds a full-window editor with independent undo and scroll controllers.

## Two working consumers

These are the two standalone widget trees exercised by [hosts_test.dart](examples/playground/test/hosts_test.dart). The entry points use the example application's own host adapters. Embed either in a bounded area under a Navigator. `DesktopApp` provides one.

### Otter with local apps

```dart
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:playground/demo.dart';

void main() => runApp(const DesktopApp(home: DemoHost.local()));
```

[LocalSession](examples/playground/lib/sessions.dart) supplies Files, multi-instance Notes, Settings, a mint accent and an in-memory layout store. **Edit a copy** starts a separate draft. Minimizing or switching hosts preserves the text. Closing a note clears it.

### Ferret with a simulated device

```dart
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:playground/demo.dart';

void main() => runApp(const DesktopApp(home: DemoHost.paired()));
```

[PairedSession](examples/playground/lib/sessions.dart) supplies a different tree, a violet accent, connection controls, simulated phone notifications, a battery reading and an [illustrated phone](examples/playground/lib/viewer.dart). **Disconnect** saves a temporary layout, drops pending launches and closes the surfaces. **Reconnect** shows a short setup state, then rebuilds them without overwriting a manually saved layout. Closing the viewer leaves the simulated connection active. No live pairing, remote input or streaming occurs.

## Using the desktop

- Drag the title bar to move a window. Double-click its title to maximize or restore. Resize floating windows from any edge or corner. Drag to an edge to preview a snap. Narrow displays use the available space and retain the floating bounds.
- A long dock indicator marks the active window. A dot marks another running instance and a hollow ring marks a minimized one. Select the active icon to minimize it. Select a minimized icon to restore it. Use the mouse wheel or swipe a crowded dock. With assistive technology, use the dock to switch windows. Only the front window exposes its controls.
- The dock floats clear of windows. When a window covers it, it attaches to its edge as a slim strip with smaller icons, and floats back a moment after the window leaves. The work area always leaves the strip free, so maximized windows never resize. In **Dock & windows** it can instead hide, let windows go over it or stay docked, count only the active window, sit on the bottom, left or right edge, take another floating or docked icon size, span the edge and magnify on hover.
- Virtual desktops hold separate sets of windows. Choose **New desktop** in the wallpaper's menu, or **Move to a new desktop** in a window's menu. With two or more, the dock shows the current desktop's number: select it to go to another desktop, add one or close this one, or scroll over it to go to the next. Closing a desktop moves its windows to the one before it. The dock lists every desktop's windows, and choosing one goes to its desktop. The window switcher and the dock's shrinking count only the current desktop's windows. A badge names the desktop after each switch. See [the design](docs/design/virtual-desktops.md).
- Windows are rounded islands on glass by default, set apart by their gaps and shadows with no outlines: the title bar and the gaps between a window's parts show the desktop through frosted glass, and Files and Settings keep their sidebar and content apart. Window content shows the glass too, a little less than the frame. In **Appearance**, turn off **Glass windows**, or **Islands** for one surface per window with outlines and dividers, or pick the corner radius and spacing. Corners nest, as on a Mac: an island's radius is the window's minus the gap. A host whose window content lays out its own islands passes `islands: true` to its `WindowSurface`.
- Window content can put its own buttons in the title bar, before the window's, through `WindowSurface.captionButtons`: a `CaptionButton` with an icon, a label, an action and whether it shows as on. A narrow title bar leaves them out.
- The wallpaper can be a picture. In Files, right-click a picture and choose **Set as wallpaper**, or pick one in **Appearance** when the host offers a picker. Choose **Fill** or **Fit** under the picture. A built-in wallpaper shows again from the same row, and the picture stays there to go back to.
- Right-click or long-press the wallpaper, a caption, a dock icon or a launcher tile to see available actions. Use the caption’s ellipsis for the window menu. The arrow keys, Home and End move through menus. Enter selects and Escape closes. A hidden dock comes back when the pointer reaches its edge, or from the handle there.
- Search the launcher and use the arrow keys and Enter to open an app. Escape cancels. In Settings, Ctrl + F focuses search. A bar beside a setting marks a change from its default: select it to put the default back, or use the reset at the end of the page. Search for **modified** to list your changes.
- Files shows every source of a `FileWorkspace` in one window, with pinned folders, each source's places and its trash in the sidebar. Open folders in tabs: Ctrl + T, Ctrl + W, Ctrl + Tab, Ctrl + 1 to 9, and Ctrl + Shift + T to reopen. Closing a tab returns to the one used last. Middle-click a tab to close it and drag tabs to reorder them.
- In Files, click to select and double-click or press Enter to open, as in Windows Explorer. **Open files with one click** in **Dock & windows** opens on the first click instead, and **Open folders in the sidebar as you go** opens a folder in the sidebar's tree when you click its name. Select with Ctrl, Shift, a selection box, the arrow keys or by typing a name. Copy, cut and paste work within a source and across sources, with a choice to replace, keep both or skip on a clash. Rename with F2, make a folder with Ctrl + Shift + N, move to the trash with Delete and undo with Ctrl + Z. Shift + Delete deletes permanently after a confirmation. Ctrl + F filters the folder, Ctrl + H shows hidden files, Ctrl + L types a location and Space previews text and images. Drag items onto folders, path segments, tabs or the sidebar. Hold Ctrl to copy within a source.
- On a phone, Files keeps one column. A tab button lists tabs, the sidebar opens as a drawer, a tap selects, a double tap opens and a long press starts selecting, with actions at the bottom. Actions follow each source's capabilities, so a read-only source shows a read-only browser.
- Select the bell in the dock or press Ctrl + Shift + O to open notifications. Select a card to open its app on the desktop, reply inline where the source allows it, use an action or dismiss it. **Clear all** empties the list. The quick tiles show Do Not Disturb and the battery when the host reports them. Escape or a click outside closes the panel.
- Drag a window to an edge and the preview names the matching shortcut. While cycling windows, the switcher shows each window's title and the keys to continue.
- Open **Settings → Shortcuts** to select a profile. Search by command or chord, then record a shortcut or use **Choose shortcut** on touch screens. Apply, unassign or restore a default. A changed shortcut carries a mark that puts it back. Desktop commands take any chord with Ctrl or Alt, and function keys, except typing, text editing, the system's keys, and Ctrl with a letter or digit, which apps and browsers keep. On a Mac, Option with a letter types a character and stays free, while Option + Space, Option + Tab and Control + Option with a letter can be shortcuts. Command never runs desktop commands; the Mac and apps keep it. Shortcuts saved before keep working. When a profile switch leaves one chord on two commands, a banner at the top of the page names them, with **Change** beside each. Reset affects the selected profile and app shortcuts. Duplicate and reserved combinations leave the original binding intact.
- Files' own commands, such as New tab, Rename and Back, are listed under **Files** on the same page. They take any chord except typing, editing and system keys, and a command can have more than one: **Add** keeps the others. When a chord is taken, **Move it here** frees it from the other command. Menus and tooltips show the current one.

| Command | Standard | Navigation |
| --- | --- | --- |
| Launcher | Ctrl + Shift + L | Ctrl + Shift + Space |
| Notifications | Ctrl + Shift + O | Ctrl + Shift + O |
| Next or previous window | Ctrl + Shift + Y or E | Ctrl + Alt + Page Down or Page Up |
| Close | Ctrl + Shift + K | Ctrl + Shift + K |
| Minimize | Ctrl + Shift + 2 | Ctrl + Alt + Down |
| Toggle maximize | Ctrl + Shift + 8 | Ctrl + Alt + Up |
| Restore | Ctrl + Shift + 5 | Ctrl + Shift + 5 |
| Left or right half | Ctrl + Shift + H or M | Ctrl + Alt + Left or Right |
| Top left, top right, bottom left, bottom right | Ctrl + Shift + 7, 9, 1, 3 | Same |
| Settings | Ctrl + , | Ctrl + , |
| Previous or next desktop | Ctrl + Alt + Shift + Left or Right | Same |
| Move the window to the previous or next desktop | Ctrl + Alt + Shift + Page Up or Page Down | Same |

Hold the modifiers to keep cycling in a stable order. Release to switch or press Escape to cancel. OS or browser shortcuts can take precedence. Use the menus or assign a different chord if one is intercepted.

## Migration guide

1. Add the facade as a dependency. In a local checkout point at `packages/fluffy_desktop` within this repository. Pin the repository to a reviewed immutable commit in each host and initialize its submodules recursively. Keep the host's Pub workspace separate.
2. Implement `ApplicationProvider` with stable `AppId` values and a fresh `WindowSurface` per launch. Mark multi-instance apps with `multiple: true`. Implement a `FileSource` for each storage location, or use `LocalFileSource` from `fluffy_local_files`. A `ResourceId` belongs to its source and may have no filesystem representation. Advertise only supported capabilities. Put the sources in one `FileWorkspace` and show it with `DesktopFileBrowser`. Store `workspace.encode()` to keep pins and view settings, and pass it back as `snapshot`. Use `setStatus` for a source that needs permission or is disconnected. `onOpenFile` hands files to the host. Return false to preview them instead.
3. In the host State create one `DesktopController(provider, store: store)` and one `DesktopPreferences`. Pass both to `FluffyDesktop` and to the host's `DesktopSettings` window. In `onReady` restore a layout or call `openWorkspace` once a real viewport is available. [DemoHost](examples/playground/lib/demo.dart) shows the complete wiring.
4. Supply the app icons, optional `settingsId`, `systemTrayBuilder`, `launcherBuilder`, `wallpaper` or `accessBuilder`. A tray can read `DockTray.of(context)` to stack its controls down a side dock or drop labels in the slim strip. Keep feature flags consistent with Settings. Set `visible: false` when keeping an inactive host mounted. `minimizeOnBack` is opt-in. To add pages of your own to Settings, pass `sections` to `DesktopSettings`: each `SettingsSection` lists `SettingsItem`s built with `SettingsToggle`, `SettingsChoice` or `SettingsField`, says whether each differs from its default and how to reset it, and gives a `listenable` that rebuilds the page. Give a section an `id` when its `label` follows the language, so Settings keeps it open across a switch. For picture wallpapers, pass a `wallpaperStore`: the desktop copies a chosen picture into it, so the wallpaper stays when the file moves. `MemoryWallpaperStore` keeps it until the app ends. Add `chooseWallpaper` to offer the platform's picture picker in Settings.
5. To show notifications, implement `NotificationProvider` or use `MemoryNotifications`, and pass it as `notifications`. Its `source` names the device in the panel. Return `null` from `doNotDisturb` to hide that tile. `reply` completes when the message is sent and throws to show a retry. Pass a `SystemStatus`, such as `MemorySystemStatus`, as `system` to show the battery. The lower packages keep data only: `BatteryStatus.description`, `notificationAgeLabel(notificationAge(time, now))`, `DesktopCommand.label`, `ShortcutOwner.name` and `ShortcutProblem.message()` come from `fluffy_desktop`, in the language on screen. Set `allowNotifications: true` on `DesktopSettings` so the shortcut can be changed. The panel's shortcut stays inactive until the host provides notifications.
6. An app can let a person rebind its commands. Describe them as `AppShortcuts`: an id, a function that returns the app's name, and `AppShortcut`s that each take an id, a function that returns the command's name and its default chords. The functions are static, so the shortcuts can be const, and Settings calls them each time it shows a name, so the names follow the language. Register them on the keymap with `register`, and read `KeymapScope.maybeOf(context)` to look up a key press with `appCommand(app, KeyChords.of(event))`. Settings lists them under the app's title. Files does this with `FileShortcuts`.
7. Apps can name their window for the switcher. Read `WindowSurface.maybeOf(context)` and set its `title` notifier, for example to the open document's name.
8. Translate host connection changes into `setAccess`. Bring up real adapters behind an opt-in route with the old route available for rollback. In Ferret, verify file permissions, actual stream granularity, scaling and focus loss before forwarding input. In Otter, keep display discovery and phone controls in Android-specific code.

### Ownership and persistence

The host disposes its controller, preferences and providers. Preferences own their keymap. A separate keymap passed directly to the shell remains host-owned. Window IDs are local to a controller. Listen to the controller for stack changes and to a `DesktopWindow` for individual bounds or loading changes.

A controller takes ownership of every returned surface, including a late launch after close or disconnect. The shell keeps the same content widget offstage when minimized. Visibility and focus callbacks let a backend stop input and pause work. Size callbacks receive **logical content pixels** excluding the caption and a device pixel ratio. Multiply by the ratio for backing pixels. Live resize coalesces updates over 80 ms and flushes the final distinct size on release. Hidden surfaces receive the latest size on reveal. Use `onDispose` to release the view exactly once. Process termination is a separate host decision.

The playground uses `MemoryLayoutStore`. `saveLayout` writes version 1 records in stacking order with app IDs, floating bounds, placement, minimized state and optional instance slots, prior placement and virtual desktop, with the number of desktops and the current one when there are several. `restoreLayout` reuses matching live windows, preserves extra drafts, clamps to the current work area and skips invalid or unknown records. Restoring a closed app launches a new surface. The record has no document text, credentials, frame data, process IDs or handles. `DesktopPreferences.encode()` is separate and can be read by passing `snapshot` to the constructor.

## Check the workspace

Run either script from the repository root. Omitting build flags runs resolution, formatting checks, analysis and every member's tests. Add `-Offline` or `--offline` with a populated Pub cache. Checks enforce the committed dependency versions, reject Material and Cupertino UI dependencies and require WebP screenshots in `docs/`.

```powershell
./scripts/check.ps1 -BuildWeb -BuildWindows
```

```sh
./scripts/check.sh --build-web --build-linux
```

See [manual exercises](examples/playground/README.md) and [verification results](VERIFICATION.md) for tested targets, limitations and the next milestone.
