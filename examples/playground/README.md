# Desktop playground

Run `git submodule update --init --recursive` and `flutter pub get --enforce-lockfile` at the shared workspace root, then run `flutter run -d windows`, `flutter run -d linux` or `flutter run -d chrome` in this directory. Use the two arrows in the dock to switch hosts. Start at a width of at least 840 logical pixels for two initial windows. Compact layouts start with one main app.

![Launcher with app search, open windows and the local catalog](../../docs/launcher.webp)

## Local desktop

1. Type in Notes. Select text, then drag the caption and resize from an edge and a corner. The selection and draft should survive.
2. Drag to the left edge and release when the preview appears. Maximize, then restore to the left half. Use **Window menu → Restore** again to return to the floating bounds.
3. Minimize Notes. In Files, double-click **Documents**, select **Ideas.txt** and press Space to preview it. Select **Edit a copy**. Restore the first note with its dock icon. Verify that both drafts have their own text.
4. Return to Files and use Ctrl + F to filter the current folder. Clear the filter with Escape. Press Ctrl + T, go up and open Archive in the new tab to check the empty state. Close it with Ctrl + W and check that the last used tab returns. Use **View** to switch between grid, list and details, and sort from a details header. The samples are read-only, so the toolbar offers no changes.
5. Use Ctrl + Shift + L to find Settings. Try a different theme, accent and wallpaper. Unpin an open app. Its dock icon should remain until you close its last window.
6. Save the layout in **Dock & windows**. Move a window, open another note and restore the layout. The saved windows should return to their positions. The extra note should stay open.

## Keyboard and touch

1. With three windows open, hold Ctrl + Shift and press Y twice. Use E to go back. Escape cancels and releasing the modifiers commits the highlighted window.
2. In **Settings → Shortcuts**, search for **Next window**. Try Ctrl + Shift + L to see a conflict and Ctrl + C to see the reserved-key warning. Apply Ctrl + Shift + 4 with the keyboard or the touch picker. Verify that the new chord cycles windows.
3. Change to the Navigation profile, then return to Standard. Verify that your edits survived the profile change. Restore a single default or reset the active profile.
4. Shrink the window. Open the launcher, switch apps, long-press a dock icon and reach the window controls. Try a larger text size. With many windows open, swipe or scroll the icon row while the launcher and tray stay put.

## Simulated paired desktop

1. Switch to Ferret. The simulated Pixel 9 and its paired file tree are local fixtures. The local desktop's theme, shortcuts and drafts stay private to that session.
2. In Paired files, open **Downloads** and preview **Trip notes.txt**. The simulated source is read-only. Use the viewer's home icon, then **Open paired files**. Closing the viewer should leave the file window and connection intact.
3. Choose **Demo controls** in the tray. Exercise **Deny file access**, **Fail a folder request** and **Fail viewer launch** separately. Each should show a safe error and a working **Retry** or **Try again**. The other app should remain usable.
4. Press Ctrl + Shift + O. Type a reply to Mai and send it. Use **Archive** on the invoice, dismiss the bank card and select **Send a notification** in **Demo controls** to add another one. The bell count and the battery in the dock should follow.
5. Save the layout and move a window. Select **Disconnect**. Verify that content, app icons, the bell and the battery disappear. Reconnect, wait for setup to finish and verify the positions at disconnection. Manually restoring the earlier layout should still work.
6. Return to Otter. The first draft and its original settings should still be present.

The [interaction tests](test/hosts_test.dart) and [compact layout tests](test/responsive_test.dart) exercise both hosts. The [window manager tests](../../packages/fluffy_window_manager/test) cover delayed launches, hidden content, focus, disposal, layout state and resize throttling. See [verification](../../VERIFICATION.md) for the latest results.
