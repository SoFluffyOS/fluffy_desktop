# fluffy_files

A file manager you can put in any Flutter app: tabs, a folder tree, previews, copy, move, rename, trash and undo. It works over the local disk, a paired phone or anything else that implements `FileSource`.

`fluffy_desktop` uses it for its Files app and exports it, so a desktop host needs nothing more. An app without the desktop uses it on its own.

## Use it

```dart
final files = FileWorkspace(sources: [mySource]);

FluffyTheme(
  data: const DesktopStyle().theme,
  child: DesktopFileBrowser(workspace: files),
)
```

Put it under a `Navigator`, such as a `WidgetsApp`'s, for its menus and dialogs. The host owns the `FileWorkspace` and disposes it. Several windows can share one, with its clipboard, pins and undo. Keep what `encode()` gives and pass it back as `snapshot:` to restore pins and view settings.

For the computer's own disk, add `fluffy_local_files` and pass a `LocalFileSource`. For anything else, implement `FileSource`. Each source lists what it can do as `FileCapability` values, and Files offers only those actions.

## Optional

| Add | For |
|---|---|
| `onOpenFile:` | Opening a file in another app. Return false to show the preview |
| `onEditCopy:` | **Edit a copy** on text previews |
| `FileOpenScope` | One click to open, and folders that open in the tree as you go |
| `FileWallpaperScope` | **Set as wallpaper** on pictures |
| `KeymapScope` with `FileShortcuts.all` | Shortcuts a person can rebind |
| `filesLocalizationsDelegates` | The app's own language, from 18 |

## Where things are

| Folder in `lib/src` | Holds |
|---|---|
| `workspace` | The shared state: sources, clipboard, pins, settings, running operations and undo. No widgets |
| `browser` | The browser and its tabs' state, file commands, the action list and the keyboard |
| `tabs`, `toolbar`, `navigation`, `sidebar`, `content`, `preview`, `status` | One part of the window each |
| `dialogs` | Confirmations, conflicts and failures |
| `common` | Icons, thumbnails, dragging and formatting that several parts use |

Run `flutter test --timeout 60s` here. After editing a string in `lib/l10n/arb`, run `flutter gen-l10n`.
