# M1 verification

Local checks on December 16–17, 2026 used Flutter 3.50.3 stable, Dart 3.14.3 and PowerShell on Windows. Both host configurations use the same shell and operate independently of the original design files.

| Check | Observed result |
| --- | --- |
| `flutter pub get`, formatting check and `dart analyze --fatal-infos` | Resolved and clean |
| Core | 3 tests covering geometry, small viewports and layout decoding |
| Design | 1 theme test |
| Window manager | 5 tests covering store round trip, late results, fallback, restore, DPR and size coalescing |
| Shell | 4 widget tests covering drag, touch resize, launch retry, stable content, menus, input and isolation |
| Playground | 2 end-to-end widget scenarios covering local and simulated remote workflows, theme, keyboard and recording |
| Windows | Release playground built from the standalone checkout |
| Web | Release playground built with local CanvasKit assets and rendered through Chrome in Ubuntu 26.04 on WSL2 |
| Android consumer | Otter debug APK on a Pixel 7 running Android 17. Verified IME input, opening Files from Notes, sample folder navigation and text preview |

Use `./scripts/check.ps1 -BuildWeb` and the build commands in the README. Chrome verification used a loopback HTTP server for the web bundle and a headless screenshot at 1280 × 800. This exercises a web client in Linux. A native Linux desktop binary and an Android-hosted Linux environment remain untested.

The paired provider is synthetic. A test double covers failures and delayed launches. Input checks use Flutter pointer events, keyboard events and ADB-driven taps and text on the phone. No display routing, native device pairing, hardware peripheral or real remote transport claim follows from these results.
