# Fluffy Desktop M1 verification

Checked 17 December 2026 with Flutter 3.50.3 and Dart 3.14.3. This workspace runs independently and as a pinned dependency of Otter.

## What changed

| Paths | Delivered behavior |
| --- | --- |
| `packages/fluffy_desktop_core` | Pure Dart app and window identity, opaque resources, access states, reversible geometry and versioned layout records |
| `packages/fluffy_design` | Light and dark color tokens, control states, local Inter, glass panels and three procedural wallpapers |
| `packages/fluffy_window_manager` | Per-window updates, focus and stacking, async launch and retry, coalesced surface sizing and remappable shortcut profiles |
| `packages/fluffy_desktop` | Public shell and exports, dock, launcher, switcher, snapping, context menus, settings, file browser and editor |
| `examples/playground` | Two separately mountable hosts, local fixtures, simulated paired viewer and fault controls with web, Windows and Linux runners |
| `scripts`, `pubspec.yaml`, `pubspec.lock` | Workspace resolution and repeatable checks |

## Commands and results

From the shared workspace root on Windows, `./scripts/check.ps1 -Offline -BuildWeb -BuildWindows` passed. On Linux the equivalent pinned workspace ran via `./scripts/check.sh --offline --build-linux`. Pub caches had already been populated. The scripts check formatting without changing files, enforce `dart analyze --fatal-infos` and run each member separately. The core uses the Dart test runner via `flutter pub run test --reporter expanded` so that Flutter SDK dependencies of other members can resolve. Flutter members use `flutter test --no-pub --reporter expanded`.

| Member | Passing tests | Checks include |
| --- | ---: | --- |
| Core | 8 | Movement, resize bounds, edge targets, restore order, invalid and duplicate layout data |
| Design | 3 | Theme and common controls |
| Window manager | 20 | Instance identity, focus, delayed completion, callback isolation, disposal, keyboard-safe bounds, logical sizes, scale and final resize |
| Desktop | 38 | Builder slots, independent hosts, shortcuts, stale results, accessible dock and editor actions, editing, search, selection, pointer and touch gestures, lifecycle and layout errors |
| Playground | 14 | Host switching, launch recovery, simulated connection, active menus, compact views and large text |
| **Total** | **83** | **All passed** |

## Runtime checks

- The Windows and Linux x64 release bundles built successfully. The Linux build ran in Ubuntu 26.04.1 under WSL2 with a private X display and Mesa software rendering. Keyboard and pointer checks covered launcher search, cycling, paired file search, viewer screens and disconnection. A rendering artifact on large gradients was reproduced and fixed by painting in a smaller coordinate space.
- The web release built with `flutter build web --release --no-pub --no-web-resources-cdn --no-wasm-dry-run`. Chrome loaded the bundle over loopback with external requests blocked. Both desktops, the launcher, switcher, settings, context menu, snap preview and disconnected state were exercised. The screenshots in the READMEs show the running web app.
- With Flutter web accessibility enabled, Chrome initially exposed the dock names separately from the buttons. The dock now exposes each name, action hint and selected state on one button. The host switch includes its tooltip on the button. The editable draft keeps its name when it contains text. Widget tests check the control roles, actions and selection state. These checks cover the accessibility tree. A screen reader listening test remains open.
- The host tests mount both desktops together and separately. They exercise matching window IDs without shared settings, editors or focus. Responsive tests go down to 190 × 150 logical pixels with double text scaling. Compact layouts prioritize access to the launcher and window controls.
- A rebuild counter checks that moving or resizing a neighboring window leaves other application content intact. Timed tests cover the 80 ms resize interval, pointer release and deferred hidden-surface updates. GPU throughput has not been benchmarked.

## Limits and next milestone

All paired content is simulated. There are no credentials, transport sessions, native remote windows or live streams behind the viewer. The playground's preferences and layout store last for the current run. Browser and platform shortcuts may intercept some chords. Physical keyboard and mouse routing through a phone, separate displays and Android-hosted Linux remain unverified.

M2 belongs in the consuming continuity app. Inspect the real transport and stream granularity, then add an opt-in route using its trusted file and viewer adapters. Keep the current route available during validation. Test disconnect, permissions, letterboxing, coordinate mapping and focus loss before enabling remote input. Virtual desktops, notifications and richer file operations are future work.
