# File manager design

Status: implemented 17 December 2026. Replaces the first version's `FileProvider` and `DesktopFileBrowser`, which are removed.

## Goals

- One Files window reaches every file source the host offers: this device, removable drives, a paired phone and, later, cloud storage. Copying between sources is a transfer with progress.
- Real storage. The shell never fakes writes. Hosts supply sources, and the UI follows each source's capabilities.
- The same UI serves Otter (a phone running its own desktop) and Ferret's desktop mode (a computer showing a paired phone). Neither host's storage rules leak into the shared code.
- Works with a keyboard and mouse on a large display and with touch on a phone screen.
- Learn from Free File's interaction design: a sidebar of places, path segments that turn into an editable path, one action model shared by the toolbar, menus and shortcuts, list, grid and details views, a range and box selection model and tabs. Fill in what Free File left unfinished: keyboard navigation, progress, cancel, undo, name clashes and visible errors.

## Non-goals for now

Search across folders, compression, file properties dialog, tags, network shares, cloud sources and a split view. Each has a place in the action model so it can be added later.

## Layers

| Layer | Package | Owns |
| --- | --- | --- |
| Contracts | `fluffy_desktop_core` | `FileSource`, `FileEntry`, capabilities, places, problems. Pure Dart, no `dart:io` |
| Local disk | `fluffy_local_files` (new) | `LocalFileSource` on `dart:io`, platform trash strategies. Never imported by web builds |
| Workflow | `fluffy_desktop` | `FileWorkspace`: sources, pins, clipboard, operation queue, conflicts, undo |
| UI | `fluffy_desktop` | `DesktopFileBrowser`: tabs, sidebar, path bar, toolbar, views, selection, menus, operation status |
| Host | Otter, Ferret, playground | Which sources exist, permissions, preferences storage, opening files in other apps |

### Sources are small, the workspace is smart

A source implements single-item primitives only. The workspace composes them into multi-item copy and move, cross-source transfers, conflict handling, progress, cancel and undo. A new source, such as Ferret's paired phone, implements a handful of methods and gets the whole workflow.

```dart
abstract interface class FileSource {
  SourceId get id;
  String get label;          // "Pixel 9", "This phone", "Local disk (C:)"
  SourceKind get kind;       // device, removable, remote, app
  Set<FileCapability> get capabilities;
  ResourceId get root;
  List<FilePlace> get places; // well-known folders shown in the sidebar

  Future<FileEntry> stat(ResourceId id);
  Future<List<FileEntry>> list(ResourceId folder);
  Future<List<FileEntry>> ancestors(ResourceId id); // root first, for the path bar
  Stream<void> watch(ResourceId folder);             // FileCapability.watch

  String? pathOf(ResourceId id);                     // FileCapability.paths
  Future<ResourceId?> resolve(String path);

  Stream<List<int>> openRead(ResourceId id, {int? start});
  Future<FileEntry> write(ResourceId folder, String name, Stream<List<int>> data,
      {int? length, FileTransfer? transfer});

  Future<FileEntry> createFolder(ResourceId parent, String name);
  Future<FileEntry> rename(ResourceId id, String name);
  Future<FileEntry> move(ResourceId id, ResourceId folder, {String? name});
  Future<FileEntry> copy(ResourceId id, ResourceId folder,
      {String? name, FileTransfer? transfer});
  Stream<List<FoundFile>> search(ResourceId folder, String query);
  Future<TrashTicket> trash(ResourceId id);
  Future<FileEntry> restore(TrashTicket ticket);
  Future<void> delete(ResourceId id);
}
```

- **IDs stay opaque.** A local ID happens to be a path. A paired-phone ID may be a token. Only `pathOf` and `resolve` expose paths, and only with `FileCapability.paths`.
- **No silent overwrite.** `write`, `copy`, `move`, `rename` and `createFolder` throw `FileProblem.exists` when the target name is taken. The workspace asks the user and retries with another name or after trashing the old item.
- **Problems are categories, not messages.** `FileProblem` has a kind (`notFound`, `exists`, `denied`, `noSpace`, `invalidName`, `busy`, `unsupported`, `disconnected`, `cancelled`) and the affected ID. The UI writes the sentence. Existing `ResourceUnavailable` maps to `denied` and `disconnected`.
- **`FileTransfer`** carries byte progress and cancellation for one item. Sources check `cancelled` between chunks and delete partial output.
- **`FileEntry`** is a class: `id`, `name`, `folder`, `size`, `modified`, `hidden`, `kind` (folder, text, image, audio, video, archive, document, other, from the extension) and `childCount` when cheap.

### Capabilities

`browse`, `read`, `write`, `createFolder`, `rename`, `move`, `copy`, `trash`, `delete`, `watch`, `paths`, `zip`. Every action declares the capabilities it needs and is hidden or disabled when a source lacks them. Cross-source copy needs `read` on the source and `write` on the target. Cross-source move also needs `delete` (or `trash`) on the source.

## Local disk source

`LocalFileSource(root, label, kind, places, trash)` on `dart:io`.

- Lists with `Directory.list`, stats in parallel batches, sorts nothing (the UI sorts).
- Copies files in 1 MiB chunks to a temporary sibling (`.name.fluffy-part`) and renames on success, so a cancelled or failed copy leaves no half file. Folders copy recursively, folder first.
- Moves with `rename` inside one volume and falls back to copy and delete across volumes.
- Hidden: a leading dot everywhere, plus the hidden attribute on Windows.
- Watches with `Directory.watch`, debounced by the UI.
- Trash is a strategy the host chooses:
  - `FreedesktopTrash` for Linux homes. It follows the freedesktop.org trash spec with `.trashinfo` files, so the system file manager sees and restores the same items.
  - `WindowsRecycleBin` sends items to the Recycle Bin through the shell API. Windows offers no supported restore call, so undo is unavailable there and the confirmation says so.
  - `FolderTrash(dir)` keeps items and their original locations in a host folder on the same volume. Otter uses it on Android under its own media folder, so moving to trash is an instant rename.
  - No strategy: `trash` is absent and Delete asks for confirmation before deleting permanently.

## Workspace

`FileWorkspace` is host-owned and shared by every Files window of one desktop.

- **Sources** can be added and removed at run time. A disconnected source keeps its sidebar entry greyed out and its open tabs show a reconnect state.
- **Pins** are `(SourceId, ResourceId, label)` and persist through `encode` and `decode`, like `DesktopPreferences`.
- **Clipboard**: copy or cut a selection from any window and paste into any other. Cut items show dimmed until pasted. Paste takes a snapshot. The clipboard stays after a copy paste and clears after a cut paste.
- **Operations queue**: copy, move, trash, delete, restore and transfer run one at a time per target source, two at most overall. Each operation reports items done, bytes done and bytes total when known, and can be cancelled. A failed item does not stop the rest. A summary lists what failed and why.
- **Conflicts**: one prompt per clash with Replace, Keep both (adds " (2)") and Skip, plus "Do this for every clash". Replacing a folder merges, as desktop file managers do, and the prompt says so.
- **Undo** (Ctrl+Z) for the last completed rename, move, copy (deletes the copies), new folder and trash (restores). Undo is offered only when the inverse is safe: the target still exists and nothing replaced it.
- **Preferences**: view mode, sort column and direction, hidden files. Each new tab copies the current tab's settings. The sidebar width, whether it shows, and the preview width carry to new windows and are kept in the workspace snapshot.

## Window layout

```
┌ Tabs ─────────────────────────────────────────────── + ┐
│ ← → ↑  [ This phone › Download › Trips           ] [⌕] │
├ Sidebar ───┬ Toolbar: selection actions    Sort▾ View▾ ┤
│ Pinned     │                                           │
│ This phone │   Folder contents                         │
│  Download  │   (list, grid or details)                 │
│  Pictures  │                                           │
│  Trash     │                                           │
│ Pixel 9    │                                           │
│  All files ├───────────────────────────────────────────┤
│            │ 3 of 41 selected · 12.4 MB  ⟳ Copying 2/5 │
└────────────┴───────────────────────────────────────────┘
```

- **Sidebar** sections: Pinned, then one section per source with All files, its places and, when it can restore, its Trash. Sections collapse. The selected location is highlighted. A source that is not ready shows why and the fix ("Allow access", "Reconnect"). Folders and files can be dropped onto a sidebar entry. The sidebar is resizable from 160 to 360 points along a hairline split that glows in the accent along its length, brightest at the pointer: faint on hover, full once pressed. Dragged narrower than that, it hides; Show sidebar brings it back at its last width.
- **Folder tree in the sidebar**: All files, each place and each pin open in place with a chevron, as in Free File, and their subfolders open the same way, as deep as you go. Clicking a row goes there. Its chevron, or Right and Left on the focused row, opens and closes it, so going somewhere never pushes the other places down. The row of the current folder is highlighted wherever it shows. Only folders show, hidden ones follow the current tab's hidden-files setting, and open folders follow changes on disk and from operations here. Items can be dropped on any folder row, and a closed folder opens when a drag rests on it. A folder that can't be listed says so in place and tries again when clicked. What is open stays open while the window is, across tabs and when the phone drawer closes. The tree is `fluffy_file_tree`'s headless `FileTreeController`, one for each place opened, over the place's source; the rows are the sidebar's own.
- **Path bar**: the folders down to this one as plain text, with small chevrons between them, the last one brightest. Long paths scroll sideways and keep the current folder in view. A folder goes there. A chevron lists the folders inside the one before it, narrowed as you type, so you can go sideways without going up first: Up and Down move, Enter goes, Escape closes. The bar has no box at rest. On hover the field shows through, with a text cursor. Selecting empty space, the last segment or Ctrl+L turns it into a text field with the full path when the source supports paths. Enter goes there, Escape restores the segments. A wrong path says what was not found.
- **Toolbar**: the actions that apply to the current selection, in a stable order, labels hidden when narrow. With nothing selected it shows New folder, Paste and Undo. Sort and View stay at its right end, so the row never jumps.
- **Status bar**: item count, selection count and size, hidden-item count and the operations chip. The chip opens a list with progress and Cancel.
- **Views**: list (icon and name), grid (large icons, image thumbnails) and details (name, modified, size, kind; sortable and resizable columns). Folders sort first in every order.
- **Preview pane** (Space or the toolbar): text and images inline, with Open and Edit a copy for text. It docks on the right when wide, behind a split like the sidebar's that resizes it from 240 to 560 points, and covers the content when narrow.

## Tabs

- Ctrl+T opens a tab at the current location, Ctrl+W closes the tab, the middle button or the tab's X closes it, and Ctrl+Tab and Ctrl+Shift+Tab or Ctrl+Page Down and Page Up switch. Ctrl+1…8 select a tab and Ctrl+9 the last one. Ctrl+Shift+T reopens the last closed tab.
- Open in new tab: Ctrl+Enter, the middle button on a folder or the menu.
- Tabs fit their title up to 200 points, then truncate. When they overflow, the strip scrolls with the mouse wheel or a swipe. The strip cuts clean at its edges, with no fade over a tab. The active tab scrolls into view: centred with a mouse, and only as far as needed on touch.
- The close button is a 12 point cross in a 24 point target on every tab with a pointer, at half strength until hovered, when a 6 point fill nests inside the tab's 8 point hover pill. In a strip narrower than 400 points only the active tab keeps it. Closing the active tab activates the most recently used tab, not its neighbour.
- Tabs reorder by dragging. The dragged tab lifts and leaves a faint ghost, and a bar marks where it will land. On touch a drag scrolls the strip instead.
- The active tab and the folder below it are one surface, with no outline or accent: the tab's top corners round like the rest of the window (continuous corners, 10 points), and 8 point concave fillets join its sides to the folder's top edge, whose corners round by 10. Within 20 points of the folder's edge the fillet and the folder's corner shrink together, so a first tab sits flush. Its icon and title are plain, inactive ones are muted, and titles keep one weight, so tabs don't change width when activated. An inactive tab shows an inset pill on hover.
- Dragging a tab with the mouse moves it along the strip live: the others slide aside, it covers the tabs it passes, the surface follows it, and on release it settles into its place. A press that moves less than 6 points is still a click. The tooltip shows the full location, and the tab is announced as selected.
- Each tab has its own history, view and selection. Two tabs with the same folder name get a muted suffix with the shortest set of parent folders that tells them apart.
- Tab context menu: Close, Close others, Close tabs to the right, Close all, Reopen closed tab, Pin folder, Copy path. Entries with nothing to do are disabled.
- On a phone the strip becomes a tab button with a count. It opens a list of tabs with close buttons and New tab.
- In a browser, Ctrl+T and Ctrl+W belong to the browser. The menu and Alt+T or Alt+W stay available there.

## Selection and keyboard

- Click selects one item. Ctrl-click toggles and Shift-click extends a range from the anchor. Dragging in empty space draws a selection box, scrolling at the edges. Ctrl adds the box to the existing selection. Clicking empty space clears the selection.
- Touch: tap opens. Long-press starts selection mode, then taps toggle. A bar at the bottom shows the actions and the count. Back or Escape leaves selection mode.
- Arrows move the focus and the selection, Shift extends, Ctrl moves focus only and Space toggles. Home and End go to the ends. Typing a few letters jumps to the next matching name.
- Enter opens, Alt+Up or Backspace goes up, Alt+Left and Alt+Right go back and forward, F2 renames inline, Delete moves to trash, Shift+Delete deletes permanently after confirmation, Ctrl+A selects all, Ctrl+C, Ctrl+X and Ctrl+V copy, cut and paste, Ctrl+Shift+N creates a folder, Ctrl+Z undoes, Ctrl+H shows hidden files, Ctrl+F filters this folder and F5 refreshes.
- These are app shortcuts inside the Files window, not desktop commands, so they do not collide with the shell keymap, which leaves Ctrl+Shift+N, T, W and the plain Ctrl letters to apps.

## Actions

One table drives the toolbar, the item menu, the background menu, the touch selection bar and the shortcuts. Each action declares:

- a label, which may depend on the selection ("Paste 3 items", "Unpin")
- an icon and an optional shortcut
- when it applies: selection count, folders or files, clipboard state
- the capabilities it needs

Item menu order: Open, Open in new tab, Preview, Open with another app, then Cut, Copy, Paste into folder, then Rename, Move to trash, Delete permanently, then Pin, Copy path. Background menu: New folder, Paste, View, Sort by, Show hidden files, Refresh.

## Drag and drop

Items drag between tabs (hover over a tab to switch to it), onto folders, onto sidebar entries and between Files windows. The same source moves and another source copies, as on other desktops. Holding Ctrl while dropping copies within the same source. The drop target highlights and the cursor badge shows Move or Copy. Dragging to other apps and in from the operating system can come later through the host.

## States and messages

- Loading: a spinner after 300 ms. Previous contents stay until the new ones arrive.
- Empty folder: "This folder is empty", with New folder and Paste when possible.
- Errors keep the window usable: "You don't have permission to open this folder", "Pixel 9 isn't connected", "This folder no longer exists" with Go up, "There isn't enough space on This phone".
- Long operations post a notification on completion when the window is in the background, using the shell's notification provider when the host gives one.

## Hosts

| Host | Sources |
| --- | --- |
| Otter on Android | Otter's own storage (always), all of shared storage once All files access is granted, each removable volume. Until access is granted, the phone storage entry explains it and opens the system setting. `FolderTrash` under Otter's media folder. Opening files in other apps goes through an Android content URI |
| Otter on Windows and Linux | Home, its well-known folders and each drive or mount, with the Recycle Bin or freedesktop trash |
| Ferret desktop mode | The paired phone through Ferret's connection, plus the computer's own disk. Ferret does not use All files access, so its phone source is limited to what Ferret's phone app can reach |
| Playground and web | The existing read-only samples |

## Testing

- `LocalFileSource` runs against temporary folders: listing, metadata, every operation, clashes, cancel cleanup, cross-volume fallback, trash and restore.
- Workspace tests use real temporary folders and two sources for transfers, conflicts, partial failure, cancel and undo.
- Widget tests cover tabs, selection by mouse, keyboard and touch, menus, inline rename, the path bar, drag and drop, the sidebar's folder tree, the compact layout and every empty and error state.
- No test touches the user's own files. On-device checks use a folder inside Otter's own storage.
