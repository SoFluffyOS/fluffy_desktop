# Add Fluffy Desktop to an app

The app, called the host here, supplies the apps, files and storage; Fluffy Desktop draws the desktop around them. Platform plugins, IO, authentication and durable storage stay in the host. A host that browses its own disk can add `fluffy_local_files`, the only member that uses `dart:io`.

## Two example hosts

These are the two standalone widget trees exercised by [hosts_test.dart](../examples/playground/test/hosts_test.dart). The entry points use the example application's own host adapters. Embed either in a bounded area under a Navigator. `DesktopApp` provides one.

### Otter with local apps

```dart
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:playground/demo.dart';

void main() => runApp(const DesktopApp(home: DemoHost.local()));
```

[LocalSession](../examples/playground/lib/sessions.dart) supplies Files, multi-instance Notes, Settings, a mint accent and an in-memory layout store. **Edit a copy** starts a separate draft. Minimizing or switching hosts preserves the text. Closing a note clears it.

### Ferret with a simulated device

```dart
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:playground/demo.dart';

void main() => runApp(const DesktopApp(home: DemoHost.paired()));
```

[PairedSession](../examples/playground/lib/sessions.dart) supplies a different tree, a violet accent, connection controls, simulated phone notifications, a battery reading and an [illustrated phone](../examples/playground/lib/viewer.dart). **Disconnect** saves a temporary layout, drops pending launches and closes the surfaces. **Reconnect** shows a short setup state, then rebuilds them without overwriting a manually saved layout. Closing the viewer leaves the simulated connection active. No live pairing, remote input or streaming occurs.

## Step by step

1. Add this repository to the app as a Git submodule, pinned to a commit, and initialize its submodules recursively. Depend on `packages/fluffy_desktop` by path, as the [README](../README.md#-add-it-to-your-app) shows.
2. Implement `ApplicationProvider` with stable `AppId` values and a fresh `WindowSurface` per launch. Mark multi-instance apps with `multiple: true`. Implement a `FileSource` for each storage location, or use `LocalFileSource` from `fluffy_local_files`. A `ResourceId` belongs to its source and may have no filesystem representation. Advertise only supported capabilities. Put the sources in one `FileWorkspace` and show it with `DesktopFileBrowser`. Store `workspace.encode()` to keep pins and view settings, and pass it back as `snapshot`. Use `setStatus` for a source that needs permission or is disconnected. `onOpenFile` hands files to the host. Return false to preview them instead.
3. In the host State create one `DesktopController(provider, store: store)` and one `DesktopPreferences`. Pass both to `FluffyDesktop` and to the host's `DesktopSettings` window. In `onReady` restore a layout or call `openWorkspace` once a real viewport is available. [DemoHost](../examples/playground/lib/demo.dart) shows the complete wiring.
4. Supply the app icons, optional `settingsId`, `systemTrayBuilder`, `launcherBuilder`, `wallpaper` or `accessBuilder`. A tray can read `DockTray.of(context)` to stack its controls down a side dock or drop labels in the slim strip. Keep feature flags consistent with Settings. Set `visible: false` when keeping an inactive host mounted. `minimizeOnBack` is opt-in. To add pages of your own to Settings, pass `sections` to `DesktopSettings`: each `SettingsSection` lists `SettingsItem`s built with `SettingsToggle`, `SettingsChoice` or `SettingsField`, says whether each differs from its default and how to reset it, and gives a `listenable` that rebuilds the page. Give a section an `id` when its `label` follows the language, so Settings keeps it open across a switch. To open Settings on one of your pages, such as from a notification, pass a `SettingsRoute` as `route` and call `show` with the section's `id`. For wallpapers of your own, give `DesktopPreferences` a list of `DesktopWallpaper`s, each an `id` the preferences keep, a `label`, a `draw` for light and dark and a `backdrop` colour, and the default as `wallpaper`; Fluffy's own (`DesktopWallpaper.builtIn`) are soft glows of colour. A wallpaper is drawn once: draw shapes, not a shader or an animation. For picture wallpapers, pass a `wallpaperStore`: the desktop copies a chosen picture into it, so the wallpaper stays when the file moves. `MemoryWallpaperStore` keeps it until the app ends. Add `chooseWallpaper` to offer the platform's picture picker in Settings. Where the desktop moves between two screens, set `DesktopPreferences.secondWallpaper` while it is on the second one to give that screen a wallpaper of its own, and pass a `secondWallpaperStore` for its picture.
5. To show notifications, implement `NotificationProvider` or use `MemoryNotifications`, and pass it as `notifications`. Its `source` names the device in the panel. Return `null` from `doNotDisturb` to hide that tile. `reply` completes when the message is sent and throws to show a retry. Pass a `SystemStatus`, such as `MemorySystemStatus`, as `system` to show the battery. The lower packages keep data only: `BatteryStatus.description`, `notificationAgeLabel(notificationAge(time, now))`, `DesktopCommand.label`, `ShortcutOwner.name` and `ShortcutProblem.message()` come from `fluffy_desktop`, in the language on screen. Set `allowNotifications: true` on `DesktopSettings` so the shortcut can be changed. The panel's shortcut stays inactive until the host provides notifications. The same goes for the texts copied last: pass a `ClipboardHistory` as `clipboard`, `add` each text as it is copied, and set `allowClipboard: true`. The chosen text goes on the clipboard, and the focused widget gets a `PasteTextIntent`.
6. A notification with `ongoing: true` is live status, such as a download, directions or a call. The panel lists it under **Ongoing** at its top, with a bar when it carries a `NotificationProgress`. It has no dismiss button, the bell doesn't count it, and `clear` should leave it: `MemoryNotifications` does, and takes it away with `remove`.
7. To show what plays, implement `MediaProvider` or use `MemoryMedia`, and pass it as `media`. While its `nowPlaying` is set, a `MediaControl` card with the cover, title, artist, and previous, play or pause and next sits at the top of the notification panel. Commands a `DesktopMedia` doesn't list are turned off. Everything inside the desktop finds the provider with `DesktopMediaScope.maybeOf(context)`, so you can place a `MediaControl` anywhere else too.
6. An app can let a person rebind its commands. Describe them as `AppShortcuts`: an id, a function that returns the app's name, and `AppShortcut`s that each take an id, a function that returns the command's name and its default chords. The functions are static, so the shortcuts can be const, and Settings calls them each time it shows a name, so the names follow the language. Register them on the keymap with `register`, and read `KeymapScope.maybeOf(context)` to look up a key press with `appCommand(app, KeyChords.of(event))`. Settings lists them under the app's title. Files does this with `FileShortcuts`.
7. Apps can name their window for the switcher. Read `WindowSurface.maybeOf(context)` and set its `title` notifier, for example to the open document's name.
8. Translate the host's connection changes into `setAccess`, so windows show a waiting or permission state instead of stale content. A host that streams windows from another device should check permissions, scaling and focus loss before it forwards any input.

### Ownership and persistence

The host disposes its controller, preferences and providers. Preferences own their keymap. A separate keymap passed directly to the shell remains host-owned. Window IDs are local to a controller. Listen to the controller for stack changes and to a `DesktopWindow` for individual bounds or loading changes.

A controller takes ownership of every returned surface, including a late launch after close or disconnect. The shell keeps the same content widget offstage when minimized. Visibility and focus callbacks let a backend stop input and pause work. Size callbacks receive **logical content pixels** excluding the caption and a device pixel ratio. Multiply by the ratio for backing pixels. Live resize coalesces updates over 80 ms and flushes the final distinct size on release. Hidden surfaces receive the latest size on reveal. Use `onDispose` to release the view exactly once. Process termination is a separate host decision.

The playground uses `MemoryLayoutStore`. `saveLayout` writes version 1 records in stacking order with app IDs, floating bounds, placement, minimized state and optional instance slots, prior placement and virtual desktop, with the number of desktops and the current one when there are several. `restoreLayout` reuses matching live windows, preserves extra drafts, clamps to the current work area and skips invalid or unknown records. Restoring a closed app launches a new surface. To put only the open windows back, such as when the desktop goes from one screen to another, keep each window's `record` and give them to `arrange`. The record has no document text, credentials, frame data, process IDs or handles. `DesktopPreferences.encode()` is separate and can be read by passing `snapshot` to the constructor.
