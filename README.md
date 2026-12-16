# Fluffy Desktop

A reusable Flutter window manager and shell with two offline hosts. The playground demonstrates Otter's local workspace and a simulated Ferret session. No pairing, streaming, native display control or system input forwarding runs here.

## Run

Use Flutter 3.50.3 and Dart 3.14.3. From this repository in PowerShell, run

```powershell
flutter pub get
Set-Location examples/playground
flutter run -d windows
# Or run in Chrome
flutter run -d chrome
```

In the dock, choose **Otter ⇄** to switch to Ferret. Choose **Ferret ⇄** to return. On a large screen both hosts open a pair of floating windows. On smaller screens use the dock or launcher to open Files.

From the repository root, run `./scripts/check.ps1 -BuildWeb` to resolve packages, check formatting, analyze, run every member's tests and build the playground with local renderer assets. Omit the flag for tests only. Run `flutter build windows --release` from the playground to build a Windows bundle. Keep its DLL and data directory with the executable.

## Dependency boundaries

| Workspace member | Depends on | Responsibility |
| --- | --- | --- |
| fluffy_desktop_core | Dart | IDs, events, file capabilities, logical geometry and versioned layouts |
| fluffy_design | Flutter and Material UI | Colors, motion, theme, icons and wallpaper |
| fluffy_window_manager | Core and Flutter | Window ownership, stacking, focus, size notifications and keymaps |
| fluffy_desktop | All three | Public facade, desktop widget, frames, dock, launcher and menus |
| examples/playground | Facade | App factories, files, settings, memory store and fake viewer |

Use `package:fluffy_desktop/fluffy_desktop.dart` for the whole API. A host supplies MaterialApp, localizations and bounded space. The controller and keymap are owned by the host State. Create each once and dispose both there. See [the two configured hosts](examples/playground/lib/demo.dart) and [the interaction tests](examples/playground/test/widget_test.dart).

### Local consumer

```dart
const DemoHost(remote: false)
```

The local host registers a multi-instance Notes editor, a singleton Files app and Settings. Launch another editor through the launcher. Closing a note discards its draft.

### Simulated paired consumer

```dart
const DemoHost(remote: true)
```

The paired host supplies a different file provider, a static phone viewer and connection controls. Disconnect saves geometry and drops all surfaces. Reconnect recreates them. Closing a viewer releases the view only.

## Interaction contract

- Use the title bar to drag, its title to double-click maximize, and the eight edges and corners to resize. Right-click or long-press a caption or running dock icon for the window menu. The ellipsis offers the same commands on touch screens.
- The short mark below a dock icon indicates a running instance. A longer mark identifies the active window. Select the active icon to minimize. Select it again to restore.
- Search the launcher and press Enter to open the first match. Escape cancels. Search Settings for a command, select it, press Ctrl + Shift + a letter, then Enter to apply or Escape to cancel. Duplicate assignments and selected common browser shortcuts are blocked. Platforms can intercept additional combinations. Use the menus when a key is unavailable.
- The default Ctrl + Shift letters are L for launcher, Y for cycle, K for close, H for left and M for right. Settings and drafts are session-only.
- On a narrow screen each snap fills the available work area. Restore recovers the floating geometry. The dock stays reachable while maximized.

## Ownership and migration

1. Start with an app-local provider implementing ApplicationProvider. Advertise stable app IDs and return a new WindowSurface per launch. Give file adapters opaque ResourceIds. Gate listing and preview with the advertised capabilities. Keep permissions, sessions and networking in the host.
2. Construct DesktopController with that provider and optional LayoutStore. Pass it and a DesktopKeymap to FluffyDesktop. Customize DesktopStyle, iconBuilder, launcherBuilder, systemTrayBuilder or wallpaper independently. Use allowSnap and showClock for optional controls.
3. The controller assigns window IDs scoped to a desktop. Its window list runs back to front. The optional onEvent callback reports open, ready, failure and close. Observe each DesktopWindow separately for bounds. Use setAccess for denial, disconnect and recovery. Retry failed launches through the window.
4. Return a stable widget in each surface. The shell keeps it mounted offstage while minimized. Surface callbacks receive visibility and desktop activation. Size excludes the caption and uses logical pixels. Multiply by the supplied device pixel ratio for backing pixels. The first size arrives immediately and subsequent changes settle for 80 ms. Release backend resources in onDispose. The controller releases closed, disconnected and late launch results once. Dispose the controller after unmounting a host. Providers must handle their own partial failures.
5. Save only schema v1 placement, floating bounds, minimized state and app IDs in stacking order. Restore matches living instances once, keeps unsaved extras, skips unknown apps and clamps geometry. It cannot resume a process. The sample adapter stores one string in memory. Never persist frame data, credentials, process IDs or native handles here.
6. For Ferret migration, wrap the existing trusted transport in host adapters behind an opt-in route. Keep the old route for rollback. Start with one file browser and one viewer. Validate permissions, actual stream granularity and coordinate conversion before forwarding input. For Otter, keep Android display and phone control code outside these packages.

[Manual QA](examples/playground/README.md) · [Verification](VERIFICATION.md)
