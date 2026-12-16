# Desktop playground QA

Run from this folder with `flutter run -d windows` or `flutter run -d chrome` after workspace resolution.

1. Type a draft in Notes. Minimize it, open Files, browse Documents and preview Ideas.txt. Check that Archive is empty. Restore Notes and verify the draft.
2. Launch another note through the grid. Move and resize it by mouse or touch. Shrink the viewport and confirm that Close and the dock remain reachable.
3. Snap left, maximize, restore to the snapped position and restore again to floating. Cycle with Ctrl + Shift + Y. Close the front window and check focus fallback.
4. In Settings change the theme. Search for Next window and record Ctrl + Shift + F. Try a duplicate and a reserved shortcut. Reset bindings. Save the layout, move a window and restore. Live notes should retain their text.
5. Switch to Ferret. Open Downloads in Paired files. The viewer is a simulated phone screen. Disconnect, check that content disappears and reconnect. Return to Otter to confirm independent content and appearance.
6. Check the tests in the window manager and shell for delayed launch, denied access, retry, coalescing and unrelated content rebuilds.
