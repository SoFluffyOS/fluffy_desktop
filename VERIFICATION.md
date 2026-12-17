# Fluffy Desktop M1 verification

Checked 17 December 2026 with Flutter 3.50.3 and Dart 3.14.3. This workspace runs independently and as a pinned dependency of Otter.

## What changed

| Paths | Delivered behavior |
| --- | --- |
| `packages/fluffy_desktop_core` | Pure Dart app and window identity, opaque resources, access states, the `FileSource` contract with capabilities and typed problems, reversible geometry and versioned layout records |
| `packages/fluffy_local_files` | Local disk source with confined IDs, part-file writes, streamed copies, cross-volume moves, known folders, drives, a folder trash, the freedesktop trash and the Windows Recycle Bin |
| `packages/fluffy_design` | Light and dark sofluffy_ui themes, Lucide icons, local Inter, controls, glass panels and three procedural wallpapers |
| `packages/fluffy_window_manager` | Per-window updates, focus and stacking, async launch and retry, coalesced surface sizing and remappable shortcut profiles |
| `packages/fluffy_desktop` | Public shell and exports, dock, launcher, switcher, snapping, context menus, notification panel, battery status, settings, tabbed file manager with transfers, conflicts and undo, and editor |
| `examples/playground` | Two separately mountable hosts, local fixtures, simulated paired viewer and fault controls with web, Windows and Linux runners |
| `packages/sofluffy_ui` | Pinned Git submodule at `6c019502361c57d53953395e30bf146ced9d3d18` from `develop` |
| `scripts`, `pubspec.yaml`, `pubspec.lock` | Workspace resolution and repeatable checks |

## Commands and results

From the shared workspace root on Windows, `./scripts/check.ps1 -Offline -BuildWeb -BuildWindows` passed. On Linux the equivalent pinned workspace ran via `./scripts/check.sh --offline --build-linux --build-web`. Pub caches had already been populated. The scripts verify the lockfile, scan each member’s Dart sources, tests and manifests for disallowed UI dependencies, check WebP screenshots and formatting, enforce `dart analyze --fatal-infos` and run each member separately. The core uses the Dart test runner via `flutter pub run test --reporter expanded` so that Flutter SDK dependencies of other members can resolve. Flutter members use `flutter test --no-pub --reporter expanded`.

| Member | Passing tests | Checks include |
| --- | ---: | --- |
| Core | 11 | Movement, resize bounds, edge targets, restore order, invalid and duplicate layout data, notification records and relative times |
| Design | 8 | Theme, focus and activation, menus, button and text semantics, search and selection |
| Window manager | 21 | Instance identity, focus, delayed completion, callback isolation, disposal, keyboard-safe bounds, logical sizes, scale, final resize and new defaults yielding to saved shortcuts |
| Local files | 13 | Listing and hidden files (dot names and the Windows hidden attribute), paths kept inside the root, rejected names, renames that never replace, no moves into a folder itself, copies with progress, cancelled writes leaving nothing, both trash layouts, read-only refusal, deletes, folder watching, known folders and drive names |
| Desktop | 72 | Builder slots, independent hosts, shortcuts, stale results, accessible dock and editor actions, editing, search, selection, pointer and touch gestures, lifecycle and layout errors, notification panel, inline replies, switcher titles and snap hints, file workspace copies within and across sources, conflicts, cancel, undo, pins and settings, and the Files window: tabs, selection, inline rename, paste, trash, preview, filter, errors, read-only sources, reloads that never pile up, a 20,000-item sort within budget and the phone layout |
| Playground | 14 | Host switching, launch recovery, simulated connection and setup, active menus, compact views and large text |
| **Total** | **139** | **All passed** |

## Runtime checks

- The Windows and Linux x64 release bundles built successfully. The Linux build ran in Ubuntu 26.04.1 under WSL2 with a private X display and Mesa software rendering. Keyboard and pointer checks covered launcher search, cycling, paired file search, viewer screens and disconnection. A rendering artifact on large gradients was reproduced and fixed by painting in a smaller coordinate space.
- The web release built with `flutter build web --release --no-pub --no-web-resources-cdn --no-wasm-dry-run`. Chrome loaded the bundle over loopback with external requests blocked. Both desktops, the launcher, switcher, settings, context menu, snap preview, notification panel and disconnected state were exercised. With the pointer resting on a dock button, the first Escape closes its tooltip and the second closes the panel. In Files, double-click, the context menu, tabs, the details view with aligned columns, the side preview and the phone drawer were exercised. The WebP screenshots in both READMEs show the running web app.
- With web accessibility enabled, Chrome originally treated the editor and searches as disabled. Fields now accept typing and keep their accessible names. The clear button stays separate. Control labels are announced once in the tree, and the dock exposes the selected window and its action. In Chrome, Settings search found **Show launcher**, rejected a conflicting chord and accepted Ctrl + Shift + 4. The new shortcut opened the launcher and the old one stopped working. Screen reader speech remains untested.
- Android exposed multiple indistinguishable window controls when windows overlapped. Now the dock changes the active window before its controls become available to assistive technology. Tests also activate an editor via semantics, check that a read-only selection keeps the keyboard closed and verify that a long shortcut menu scrolls to the focused entry between the system bars and keyboard.
- The host tests mount both desktops together and separately. They exercise matching window IDs without shared settings, editors or focus. Responsive tests go down to 190 × 150 logical pixels with double text scaling. Compact layouts prioritize access to the launcher and window controls.
- A rebuild counter checks that moving or resizing a neighboring window leaves other application content intact. Timed tests cover the 80 ms resize interval, pointer release and deferred hidden-surface updates. GPU throughput has not been benchmarked.

## Limits and next milestone

All paired content is simulated. There are no credentials, transport sessions, native remote windows or live streams behind the viewer. The playground's preferences and layout store last for the current run. Browser and platform shortcuts may intercept some chords. Physical keyboard and mouse routing through a phone, separate displays and Android-hosted Linux remain unverified.

M2 belongs in the consuming continuity app. Inspect the real transport and stream granularity, then add an opt-in route using its trusted file and viewer adapters. Keep the current route available during validation. Test disconnect, permissions, letterboxing, coordinate mapping and focus loss before enabling remote input. The notification panel works with any provider, but the playground's notifications and battery are simulated. The playground's file sources are read-only samples. The file manager's write paths are covered by tests against temporary folders and an in-memory source. Hosts bring their own storage, such as Otter's phone storage. Virtual desktops are future work.
