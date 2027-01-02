import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_files/fluffy_files.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'memory_source.dart';
import 'support.dart';

void main() {
  late MemorySource phone;
  late MemorySource laptop;
  late FileWorkspace workspace;

  setUp(() {
    phone = MemorySource(
      'Phone',
      tree: {
        'Documents': {'Letter.txt': 'A short message', 'Plan.txt': 'Step one'},
        'Pictures': <String, Object>{},
        'Notes.txt': 'Remember the tide table',
        'Zebra.txt': 'z',
        '.hidden': 'secret',
      },
    );
    laptop = MemorySource('Laptop', tree: {'Inbox': <String, Object>{}});
    workspace = FileWorkspace(sources: [phone, laptop]);
  });

  tearDown(() => workspace.dispose());

  Future<void> mount(
    WidgetTester t, {
    Size size = const Size(1200, 800),
    ValueChanged<String>? onEditCopy,
    FileOpener? onOpenFile,
    FilePrograms? programs,
    FileSharer? onShare,
    FluffyDensity density = FluffyDensity.pointer,
    DesktopLook look = DesktopLook.plain,
    bool singleClick = false,
    bool expandOnGo = false,
    Future<bool> Function(Uint8List bytes)? useWallpaper,
    DesktopKeymap? keymap,
    String language = 'system',
    FileBrowserSession? session,
    FilesRoute? route,
  }) async {
    t.view.physicalSize = size;
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    Widget browser = DesktopFileBrowser(
      workspace: workspace,
      session: session,
      route: route,
      onEditCopy: onEditCopy,
      onOpenFile: onOpenFile,
      programs: programs,
      onShare: onShare,
    );
    if (keymap != null) {
      browser = KeymapScope(keymap: keymap, child: browser);
    }
    if (useWallpaper != null) {
      browser = FileWallpaperScope(
        use: useWallpaper,
        maxBytes: 64 * 1024 * 1024,
        child: browser,
      );
    }
    await t.pumpWidget(
      DesktopApp(
        language: language,
        home: DesktopLookScope(
          look: look,
          child: FileOpenScope(
            singleClick: singleClick,
            expandOnGo: expandOnGo,
            child: FluffyDensityScope(density: density, child: browser),
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  Future<void> settle(WidgetTester t) async {
    await t.pumpAndSettle();
    await t.pump(const Duration(milliseconds: 300));
    await t.pumpAndSettle();
  }

  /// A tile or row in the folder view.
  Finder item(String name) =>
      find.bySemanticsLabel(RegExp('^${RegExp.escape(name)},'));

  Future<void> click(
    WidgetTester t,
    Finder finder, {
    bool twice = false,
  }) async {
    await t.tap(finder, kind: PointerDeviceKind.mouse);
    if (twice) {
      await t.pump(const Duration(milliseconds: 50));
      await t.tap(finder, kind: PointerDeviceKind.mouse);
    }
    await settle(t);
  }

  Future<void> press(WidgetTester t, String tooltip) async {
    await t.tap(findTooltip(tooltip));
    await t.pumpAndSettle();
    await t.pump(const Duration(seconds: 1));
  }

  Future<void> keys(WidgetTester t, List<LogicalKeyboardKey> chord) async {
    for (final key in chord) {
      await t.sendKeyDownEvent(key);
    }
    for (final key in chord.reversed) {
      await t.sendKeyUpEvent(key);
    }
    await settle(t);
  }

  const ctrl = LogicalKeyboardKey.controlLeft;
  const shift = LogicalKeyboardKey.shiftLeft;

  testWidgets('lists folders first, opens folders and walks history', (
    t,
  ) async {
    await mount(t);
    expect(find.text('Documents'), findsWidgets);
    expect(find.text('.hidden'), findsNothing);
    expect(find.text('4 items · 1 hidden'), findsOneWidget);
    final documents = t.getTopLeft(item('Documents'));
    final notes = t.getTopLeft(item('Notes.txt'));
    expect(documents.dy < notes.dy || documents.dx < notes.dx, isTrue);

    await click(t, item('Documents'), twice: true);
    expect(item('Letter.txt'), findsOneWidget);
    expect(find.text('2 items'), findsOneWidget);

    await press(t, 'Back (Alt+Left)');
    expect(item('Notes.txt'), findsOneWidget);
    await press(t, 'Forward (Alt+Right)');
    expect(item('Letter.txt'), findsOneWidget);
    await press(t, 'Up one level (Alt+Up)');
    expect(item('Notes.txt'), findsOneWidget);
    // Coming back up selects the folder you were in.
    expect(find.text('1 of 4 items selected'), findsOneWidget);

    await keys(t, [ctrl, LogicalKeyboardKey.keyH]);
    expect(find.text('.hidden'), findsOneWidget);
  });

  testWidgets('the buttons at a mouse\'s side go back and forward', (t) async {
    await mount(t);
    await click(t, item('Documents'), twice: true);
    final at = t.getCenter(item('Letter.txt'));
    Future<void> side(int button) async {
      final mouse = await t.startGesture(
        at,
        kind: PointerDeviceKind.mouse,
        buttons: button,
      );
      await mouse.up();
      await t.pumpAndSettle();
    }

    await side(kBackMouseButton);
    expect(item('Notes.txt'), findsOneWidget);
    expect(find.textContaining('selected'), findsNothing);
    await side(kForwardMouseButton);
    expect(item('Letter.txt'), findsOneWidget);
    // Nothing further that way.
    await side(kForwardMouseButton);
    expect(item('Letter.txt'), findsOneWidget);
  });

  testWidgets('selects with clicks, modifiers, keys and typing', (t) async {
    await mount(t);
    await click(t, item('Notes.txt'));
    expect(find.textContaining('1 of 4 items selected'), findsOneWidget);
    await t.sendKeyDownEvent(ctrl);
    await click(t, item('Zebra.txt'));
    await t.sendKeyUpEvent(ctrl);
    expect(find.textContaining('2 of 4 items selected'), findsOneWidget);
    // The range runs from the last clicked item, Zebra.txt.
    await t.sendKeyDownEvent(shift);
    await click(t, item('Pictures'));
    await t.sendKeyUpEvent(shift);
    expect(find.textContaining('3 of 4 items selected'), findsOneWidget);
    await keys(t, [ctrl, LogicalKeyboardKey.keyA]);
    expect(find.textContaining('4 of 4 items selected'), findsOneWidget);
    await keys(t, [LogicalKeyboardKey.escape]);
    expect(find.text('4 items · 1 hidden'), findsOneWidget);
    await keys(t, [LogicalKeyboardKey.keyZ]);
    expect(find.textContaining('1 of 4 items selected'), findsOneWidget);
    await keys(t, [LogicalKeyboardKey.enter]);
    // Zebra.txt has no host opener, so it previews.
    expect(find.text('z'), findsOneWidget);
  });

  testWidgets('a right click on one of several items keeps them all', (
    t,
  ) async {
    for (final single in [false, true]) {
      await mount(t, singleClick: single);
      await t.sendKeyDownEvent(ctrl);
      await click(t, item('Notes.txt'));
      await click(t, item('Zebra.txt'));
      await t.sendKeyUpEvent(ctrl);
      await t.tap(
        item('Zebra.txt'),
        buttons: kSecondaryButton,
        kind: PointerDeviceKind.mouse,
      );
      await settle(t);
      expect(find.textContaining('2 of 4 items selected'), findsOneWidget);
      await t.tap(find.text('Copy').last);
      await settle(t);
      expect(workspace.clipboard!.items, hasLength(2));
      await t.pumpWidget(const SizedBox());
    }
  });

  testWidgets('tabs open, close to the last used one and reopen', (t) async {
    await mount(t);
    await keys(t, [ctrl, LogicalKeyboardKey.keyT]);
    await click(t, item('Documents'), twice: true);
    await keys(t, [ctrl, LogicalKeyboardKey.keyT]);
    await press(t, 'Up one level (Alt+Up)');
    await click(t, item('Pictures'), twice: true);
    expect(find.bySemanticsLabel(RegExp(r'tab \d of 3$')), findsNWidgets(3));
    // Go to the first tab, then close it: the last used tab comes back.
    await keys(t, [ctrl, LogicalKeyboardKey.digit1]);
    expect(item('Notes.txt'), findsOneWidget);
    await keys(t, [ctrl, LogicalKeyboardKey.keyW]);
    expect(find.text('This folder is empty'), findsOneWidget);
    await keys(t, [ctrl, shift, LogicalKeyboardKey.keyT]);
    expect(item('Notes.txt'), findsOneWidget);
    await keys(t, [ctrl, LogicalKeyboardKey.tab]);
    expect(find.bySemanticsLabel(RegExp(r'tab \d of 3$')), findsNWidgets(3));
  });

  testWidgets('opens with the tabs of the last time', (t) async {
    final last = FileBrowserSession();
    await mount(t, session: last);
    await click(t, item('Documents'), twice: true);
    await keys(t, [ctrl, LogicalKeyboardKey.keyT]);
    await press(t, 'Up one level (Alt+Up)');
    await click(t, item('Pictures'), twice: true);
    await keys(t, [ctrl, LogicalKeyboardKey.digit1]);
    expect(last.tabs.map((tab) => tab.folder.value), [
      '/Documents',
      '/Pictures',
    ]);
    expect(last.active, 0);
    await t.pumpWidget(const SizedBox());

    await mount(t, session: FileBrowserSession(last.encode()));
    expect(find.bySemanticsLabel(RegExp(r'tab \d of 2$')), findsNWidgets(2));
    expect(item('Letter.txt'), findsOneWidget);
    await keys(t, [ctrl, LogicalKeyboardKey.digit2]);
    expect(find.text('This folder is empty'), findsOneWidget);
    await t.pumpWidget(const SizedBox());

    // A memory card that was taken out, and nonsense, open nothing.
    final gone = FileBrowserSession()
      ..tabs = [
        (source: const SourceId('card'), folder: phone.root, trash: false),
      ];
    for (final snapshot in [gone.encode(), '{', '[]', '{"version":1}']) {
      await mount(t, session: FileBrowserSession(snapshot));
      expect(item('Notes.txt'), findsOneWidget, reason: snapshot);
      await t.pumpWidget(const SizedBox());
    }
  });

  testWidgets('is taken to a file from elsewhere', (t) async {
    final route = FilesRoute();
    addTearDown(route.dispose);
    final folder = const ResourceId('/Documents');
    void show(String name) =>
        route.show(phone.id, folder, item: ResourceId('/Documents/$name'));
    void expectChosen(String name) =>
        expect(t.getSemantics(item(name)), isSemantics(isSelected: true));

    // Asked before it opens, in place of the first folder.
    show('Plan.txt');
    await mount(t, route: route);
    expectChosen('Plan.txt');

    // Open elsewhere, it gets a tab, and finds it again the next time.
    await press(t, 'Up one level (Alt+Up)');
    show('Letter.txt');
    await settle(t);
    expectChosen('Letter.txt');
    show('Plan.txt');
    await settle(t);
    expectChosen('Plan.txt');
    expect(t.getSemantics(item('Letter.txt')), isSemantics(isSelected: false));
    expect(find.bySemanticsLabel(RegExp(r'tab \d of 2$')), findsNWidgets(2));
  });

  testWidgets('keys follow the keymap a person set', (t) async {
    final keymap = DesktopKeymap()..register(FileShortcuts.all);
    addTearDown(keymap.dispose);
    const files = FileShortcuts.all;
    keymap
      ..assignApp(files, FileShortcuts.rename, 'f3')
      ..assignApp(files, FileShortcuts.back, 'alt+b');
    await mount(t, keymap: keymap);
    expect(findTooltip('Back (Alt+B)'), findsOneWidget);

    await click(t, item('Notes.txt'));
    final fields = find.byType(EditableText).evaluate().length;
    await keys(t, [LogicalKeyboardKey.f2]);
    expect(find.byType(EditableText).evaluate().length, fields);
    await keys(t, [LogicalKeyboardKey.f3]);
    expect(find.byType(EditableText).evaluate().length, fields + 1);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await settle(t);

    // Changes reach an open window.
    keymap.unbindApp(FileShortcuts.back);
    await settle(t);
    expect(findTooltip('Back'), findsOneWidget);
  });

  testWidgets('Files speaks the language on screen', (t) async {
    phone.places = const [
      FilePlace(
        'Documents',
        ResourceId('/Documents'),
        icon: PlaceIcon.documents,
      ),
      FilePlace('DCIM', ResourceId('/Pictures'), icon: PlaceIcon.pictures),
    ];
    await mount(t, language: 'vi');
    expect(find.text('Tài liệu'), findsOneWidget, reason: 'a known folder');
    expect(find.text('DCIM'), findsOneWidget, reason: 'a name of its own');
    expect(find.text('Thư mục mới'), findsOneWidget, reason: 'the toolbar');
    expect(find.text('4 mục · 1 mục ẩn'), findsOneWidget);
    expect(findTooltip('Quay lại (Alt+Left)'), findsOneWidget);
    expect(item('Notes.txt'), findsOneWidget, reason: 'names stay');

    await click(t, item('Notes.txt'));
    expect(find.text('Đã chọn 1/4 mục · 23 B'), findsOneWidget);
    await keys(t, [LogicalKeyboardKey.delete]);
    expect(find.text('Hoàn tác chuyển vào thùng rác'), findsOneWidget);
  });

  testWidgets('new folder and rename edit names in place', (t) async {
    await mount(t);
    await keys(t, [ctrl, shift, LogicalKeyboardKey.keyN]);
    expect(phone.has('/New folder'), isTrue);
    await t.enterText(find.byType(EditableText).last, 'Trips');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pumpAndSettle();
    expect(phone.has('/Trips'), isTrue);
    expect(phone.has('/New folder'), isFalse);

    await click(t, item('Notes.txt'));
    await keys(t, [LogicalKeyboardKey.f2]);
    final field = find.byType(EditableText).last;
    final editable = t.widget<EditableText>(field);
    // The extension stays out of the first selection.
    expect(
      editable.controller.selection,
      const TextSelection(baseOffset: 0, extentOffset: 5),
    );
    await t.enterText(field, 'Zebra.txt');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pumpAndSettle();
    expect(find.textContaining('is already there'), findsOneWidget);
    expect(phone.has('/Notes.txt'), isTrue);
  });

  testWidgets('copy and paste across sources asks about conflicts', (t) async {
    await mount(t);
    await click(t, item('Notes.txt'));
    await keys(t, [ctrl, LogicalKeyboardKey.keyC]);
    await t.tap(find.bySemanticsLabel('All files').last);
    await settle(t);
    expect(item('Inbox'), findsOneWidget);
    await keys(t, [ctrl, LogicalKeyboardKey.keyV]);
    expect(laptop.text('/Notes.txt'), 'Remember the tide table');
    expect(item('Notes.txt'), findsOneWidget);

    await keys(t, [ctrl, LogicalKeyboardKey.keyV]);
    expect(
      find.text('An item named "Notes.txt" is already here'),
      findsOneWidget,
    );
    await t.tap(find.text('Keep both'));
    await settle(t);
    expect(laptop.has('/Notes (2).txt'), isTrue);
  });

  testWidgets('trash, undo, trash view and restore', (t) async {
    await mount(t);
    await click(t, item('Zebra.txt'));
    await keys(t, [LogicalKeyboardKey.delete]);
    expect(phone.has('/Zebra.txt'), isFalse);
    expect(item('Zebra.txt'), findsNothing);
    await keys(t, [ctrl, LogicalKeyboardKey.keyZ]);
    expect(phone.has('/Zebra.txt'), isTrue);

    await click(t, item('Zebra.txt'));
    await keys(t, [LogicalKeyboardKey.delete]);
    await t.tap(find.bySemanticsLabel('Trash').first);
    await settle(t);
    expect(item('Zebra.txt'), findsOneWidget);
    await click(t, item('Zebra.txt'));
    await t.tap(find.text('Restore'));
    await settle(t);
    expect(phone.has('/Zebra.txt'), isTrue);
    expect(find.text('The trash is empty'), findsOneWidget);
  });

  testWidgets('a ZIP file is made, and opening one unpacks it', (t) async {
    final asked = <String>[];
    await mount(
      t,
      onOpenFile: (file) async {
        asked.add(file.entry.name);
        return true;
      },
    );
    Future<void> menu(String name, String action) async {
      await t.tap(
        item(name),
        buttons: kSecondaryButton,
        kind: PointerDeviceKind.mouse,
      );
      await t.pumpAndSettle();
      await t.tap(find.text(action).last);
      await settle(t);
    }

    await menu('Notes.txt', 'Compress to ZIP file');
    expect(phone.has('/Notes.zip'), isTrue);

    // What was made is selected, so its name can be changed at once.
    await keys(t, [LogicalKeyboardKey.f2]);
    await t.enterText(find.byType(EditableText).last, 'Mine.zip');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await settle(t);
    expect(phone.has('/Mine.zip'), isTrue);

    await click(t, item('Mine.zip'), twice: true);
    expect(asked, isEmpty);
    expect(phone.text('/Mine/Notes.txt'), 'Notes.txt');
    expect(item('Mine'), findsOneWidget);

    await keys(t, [ctrl, LogicalKeyboardKey.keyZ]);
    expect(phone.has('/Mine'), isFalse);
    await menu('Mine.zip', 'Extract');
    expect(phone.has('/Mine'), isTrue);

    await click(t, item('Documents'));
    await t.sendKeyDownEvent(ctrl);
    await click(t, item('Zebra.txt'));
    await t.sendKeyUpEvent(ctrl);
    await menu('Zebra.txt', 'Compress to ZIP file');
    expect(phone.text('/Archive.zip'), 'Documents\nZebra.txt');
    await t.pump(const Duration(seconds: 10));
    await t.pumpAndSettle();
  });

  testWidgets('archives for Linux open like ZIP files', (t) async {
    phone = MemorySource(
      'Phone',
      tree: {'tool.tar.xz': 'run', 'log.txt.gz': 'a', 'other.rar': 'a'},
    );
    workspace.dispose();
    workspace = FileWorkspace(sources: [phone]);
    await mount(t);
    await click(t, item('tool.tar.xz'), twice: true);
    expect(phone.text('/tool/run'), 'run');
    await click(t, item('log.txt.gz'), twice: true);
    expect(phone.has('/log.txt'), isTrue);

    // Nothing here opens this one, so nothing offers to.
    await t.tap(
      item('other.rar'),
      buttons: kSecondaryButton,
      kind: PointerDeviceKind.mouse,
    );
    await t.pumpAndSettle();
    expect(find.text('Extract'), findsNothing);
    await t.pump(const Duration(seconds: 10));
    await t.pumpAndSettle();
  });

  testWidgets('a ZIP file with a password asks for it', (t) async {
    phone = MemorySource(
      'Phone',
      tree: {'One.zip': 'locked sesame', 'Two.zip': 'locked sesame'},
    );
    workspace.dispose();
    workspace = FileWorkspace(sources: [phone]);
    await mount(t);
    final field = find.byType(EditableText).last;
    final extract = find.ancestor(
      of: find.text('Extract'),
      matching: find.byType(Button),
    );

    await click(t, item('One.zip'), twice: true);
    expect(find.text('Password for "One.zip"'), findsOneWidget);
    expect(find.text("That password isn't right."), findsNothing);
    expect(t.widget<Button>(extract).onPressed, isNull);
    expect(t.widget<EditableText>(field).obscureText, isTrue);
    await t.tap(find.byIcon(LucideIcons.eye));
    await t.pump();
    expect(t.widget<EditableText>(field).obscureText, isFalse);

    await t.enterText(field, 'nope');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await settle(t);
    expect(find.text("That password isn't right."), findsOneWidget);
    await t.enterText(field, 'sesame');
    await t.pump();
    await t.tap(extract);
    await settle(t);
    expect(find.text('Password for "One.zip"'), findsNothing);
    expect(phone.text('/One/diary'), 'diary');

    // Giving up leaves it alone, and isn't a failure.
    await click(t, item('Two.zip'), twice: true);
    await t.tap(find.text('Cancel'));
    await settle(t);
    expect(phone.has('/Two'), isFalse);
    expect(find.textContaining("Couldn't"), findsNothing);
    await t.pump(const Duration(seconds: 10));
    await t.pumpAndSettle();
  });

  testWidgets('a file is only unpacked where it can be', (t) async {
    phone = MemorySource('Phone', zips: false, tree: {'Things.zip': 'a'});
    workspace.dispose();
    workspace = FileWorkspace(sources: [phone]);
    await mount(t);
    await t.tap(
      item('Things.zip'),
      buttons: kSecondaryButton,
      kind: PointerDeviceKind.mouse,
    );
    await t.pumpAndSettle();
    expect(find.text('Preview'), findsWidgets);
    expect(find.text('Extract'), findsNothing);
    expect(find.text('Compress to ZIP file'), findsNothing);
  });

  testWidgets('a narrow window shows how far unpacking is', (t) async {
    phone = MemorySource('Phone', tree: {'Things.zip': 'a'});
    workspace.dispose();
    workspace = FileWorkspace(sources: [phone]);
    await mount(t, size: const Size(390, 800));
    final hold = phone.holdZip = Completer<void>();
    await t.tap(item('Things.zip'), kind: PointerDeviceKind.mouse);
    await t.pump(const Duration(milliseconds: 50));
    await t.tap(item('Things.zip'), kind: PointerDeviceKind.mouse);
    // Its spinner never settles.
    await t.pump(const Duration(milliseconds: 500));
    expect(find.text('Extracting "Things.zip"'), findsOneWidget);
    hold.complete();
    await settle(t);
    expect(find.text('1 selected'), findsOneWidget);
    await t.pump(const Duration(seconds: 10));
    await t.pumpAndSettle();
  });

  testWidgets('what ended is listed inside a narrow window', (t) async {
    phone = MemorySource('Phone', tree: {'Things.zip': 'a'});
    workspace.dispose();
    workspace = FileWorkspace(sources: [phone]);
    await mount(t, size: const Size(390, 800));
    final hold = phone.holdZip = Completer<void>();
    unawaited(
      workspace.extract([
        FileRef(phone, await phone.stat(const ResourceId('/Things.zip'))),
      ], phone.root).finished,
    );
    await t.pump();
    workspace.operations.single.cancel();
    hold.complete();
    await settle(t);
    expect(phone.has('/Things'), isFalse);
    await t.tap(find.text('Done'));
    await t.pumpAndSettle();
    // Stopped, so it isn't said to be done.
    final title = find.text('Extracting "Things.zip"');
    expect(t.getTopLeft(title).dx, greaterThan(0));
    expect(
      t.getBottomRight(find.text('Clear finished')).dx,
      inInclusiveRange(330, 390),
    );
  });

  testWidgets('leaving the folder keeps the tab where it went', (t) async {
    phone = MemorySource(
      'Phone',
      tree: {
        'Things.zip': 'a',
        'Pictures': {'Tree.png': 'x'},
      },
    );
    workspace.dispose();
    workspace = FileWorkspace(sources: [phone]);
    await mount(t);
    final hold = phone.holdZip = Completer<void>();
    await click(t, item('Things.zip'), twice: true);
    expect(find.text('Extracting "Things.zip"'), findsOneWidget);
    await click(t, item('Pictures'), twice: true);
    hold.complete();
    await settle(t);
    expect(phone.has('/Things/a'), isTrue);
    expect(item('Tree.png'), findsOneWidget);
    await t.tap(find.text('Done'));
    await t.pumpAndSettle();
    expect(find.text('Extracted "Things.zip"'), findsOneWidget);
    await t.pump(const Duration(seconds: 10));
    await t.pumpAndSettle();
  });

  testWidgets('delete permanently asks first', (t) async {
    await mount(t);
    await click(t, item('Zebra.txt'));
    await keys(t, [shift, LogicalKeyboardKey.delete]);
    expect(find.text('Delete "Zebra.txt" for good?'), findsOneWidget);
    await t.tap(find.text('Cancel'));
    await t.pumpAndSettle();
    expect(phone.has('/Zebra.txt'), isTrue);
    await keys(t, [shift, LogicalKeyboardKey.delete]);
    await t.tap(find.text('Delete'));
    await t.pumpAndSettle();
    expect(phone.has('/Zebra.txt'), isFalse);
  });

  testWidgets('a read-only source offers no changes', (t) async {
    workspace.removeSource(phone.id);
    workspace.removeSource(laptop.id);
    workspace.addSource(
      MemorySource('Archive', writable: false, tree: {'Old.txt': 'x'}),
    );
    await mount(t);
    expect(find.text('Read only'), findsOneWidget);
    expect(find.text('New folder'), findsNothing);
    await click(t, item('Old.txt'));
    expect(find.text('Copy'), findsOneWidget);
    expect(find.text('Cut'), findsNothing);
    expect(find.text('Move to trash'), findsNothing);
    await keys(t, [LogicalKeyboardKey.delete]);
    expect(find.textContaining('for good'), findsNothing);
  });

  testWidgets('preview shows text and offers an edited copy', (t) async {
    String? copied;
    await mount(t, onEditCopy: (text) => copied = text);
    await click(t, item('Notes.txt'));
    await keys(t, [LogicalKeyboardKey.space]);
    expect(find.text('Remember the tide table'), findsOneWidget);
    await t.tap(find.text('Edit a copy'));
    await t.pumpAndSettle();
    expect(copied, 'Remember the tide table');
    await keys(t, [LogicalKeyboardKey.escape]);
    expect(find.text('Remember the tide table'), findsNothing);
  });

  testWidgets('the host opens files first', (t) async {
    final opened = <String>[];
    await mount(
      t,
      onOpenFile: (file) async {
        opened.add(file.entry.name);
        return true;
      },
    );
    await click(t, item('Notes.txt'), twice: true);
    expect(opened, ['Notes.txt']);
    expect(find.text('Remember the tide table'), findsNothing);
  });

  testWidgets('a file opens with a program the host has for it', (t) async {
    final opened = <String>[];
    await mount(
      t,
      programs: (file) => [
        if (file.entry.name == 'Notes.txt')
          for (final name in ['Writer', 'Mousepad'])
            FileProgram(
              label: name,
              open: () async {
                opened.add(name);
                return name == 'Writer' ? null : 'No Mousepad today';
              },
            ),
      ],
    );
    Future<void> menu(String name) async {
      await t.tap(
        item(name),
        buttons: kSecondaryButton,
        kind: PointerDeviceKind.mouse,
      );
      await t.pumpAndSettle();
    }

    Future<void> pick(String program) async {
      await menu('Notes.txt');
      await t.tap(find.text('Open with'));
      await t.pumpAndSettle();
      await t.tap(find.text(program));
      await settle(t);
    }

    await menu('Zebra.txt');
    expect(find.text('Select all'), findsNothing);
    expect(find.text('Rename'), findsNWidgets(2), reason: 'bar and menu');
    expect(find.text('Open with'), findsNothing);
    await keys(t, [LogicalKeyboardKey.escape]);

    await click(t, item('Notes.txt'));
    await keys(t, [LogicalKeyboardKey.space]);
    // The preview's own, after the toolbar's.
    await click(t, find.text('Open').last);
    expect(opened, ['Writer']);
    await keys(t, [LogicalKeyboardKey.escape]);
    opened.clear();

    await pick('Writer');
    expect(opened, ['Writer']);
    expect(find.text('No Mousepad today'), findsNothing);
    await pick('Mousepad');
    expect(opened, ['Writer', 'Mousepad']);
    expect(find.text('No Mousepad today'), findsOneWidget);
    await t.pump(const Duration(seconds: 10));
    await t.pumpAndSettle();
  });

  testWidgets('files are shared, folders are not', (t) async {
    final shared = <List<String>>[];
    await mount(
      t,
      onShare: (files) async {
        shared.add([for (final file in files) file.entry.name]);
        return shared.length == 1 ? null : 'No app for these';
      },
    );
    Future<void> menu(String name) async {
      await t.tap(
        item(name),
        buttons: kSecondaryButton,
        kind: PointerDeviceKind.mouse,
      );
      await t.pumpAndSettle();
    }

    await menu('Documents');
    expect(find.text('Copy'), findsWidgets);
    expect(find.text('Share…'), findsNothing);
    await keys(t, [LogicalKeyboardKey.escape]);

    await click(t, item('Notes.txt'));
    await t.sendKeyDownEvent(ctrl);
    await click(t, item('Zebra.txt'));
    await t.sendKeyUpEvent(ctrl);
    for (var i = 0; i < 2; i++) {
      await menu('Zebra.txt');
      await t.tap(find.text('Share…').last);
      await settle(t);
    }
    expect(shared, [
      ['Notes.txt', 'Zebra.txt'],
      ['Notes.txt', 'Zebra.txt'],
    ]);
    expect(find.text('No app for these'), findsOneWidget);

    await t.pump(const Duration(seconds: 10));
    await t.pumpAndSettle();
  });

  testWidgets('filter narrows the folder', (t) async {
    await mount(t);
    await keys(t, [ctrl, LogicalKeyboardKey.keyF]);
    await t.enterText(find.byType(EditableText).last, 'zeb');
    await t.pumpAndSettle();
    expect(item('Zebra.txt'), findsOneWidget);
    expect(item('Notes.txt'), findsNothing);
    // Accents make no difference, on either side.
    await t.enterText(find.byType(EditableText).last, 'nótes');
    await t.pumpAndSettle();
    expect(item('Notes.txt'), findsOneWidget);
    expect(item('Zebra.txt'), findsNothing);
    await keys(t, [LogicalKeyboardKey.escape]);
    expect(item('Notes.txt'), findsOneWidget);
  });

  group('search', () {
    setUp(() {
      phone = MemorySource(
        'Phone',
        tree: {
          'Report.txt': 'here',
          'Work': {
            'Old': {'report 2024.txt': 'old', 'Other.txt': 'x'},
            'Report drafts': {'One.txt': '1'},
            '.cache': {'report.tmp': 'hidden'},
          },
          'Target': <String, Object>{},
        },
      );
      workspace.dispose();
      workspace = FileWorkspace(sources: [phone]);
    });

    Future<void> search(WidgetTester t, String text) async {
      await keys(t, [ctrl, LogicalKeyboardKey.keyF]);
      await t.enterText(find.byType(EditableText).last, text);
      await settle(t);
    }

    Future<void> menu(WidgetTester t, String name, String action) async {
      await t.tap(
        item(name),
        buttons: kSecondaryButton,
        kind: PointerDeviceKind.mouse,
      );
      await t.pumpAndSettle();
      await t.tap(find.text(action).last);
      await settle(t);
    }

    for (final view in FileView.values) {
      testWidgets('finds items further inside, in ${view.name}', (t) async {
        workspace.settings = workspace.settings.copyWith(view: view);
        await mount(t);
        await search(t, 'REPORT');
        expect(item('Report.txt'), findsOneWidget);
        expect(
          find.bySemanticsLabel(RegExp('^report 2024.txt, Work/Old,')),
          findsOneWidget,
        );
        expect(find.text('Work/Old'), findsOneWidget);
        expect(item('Report drafts'), findsOneWidget);
        expect(item('report.tmp'), findsNothing);
        expect(item('Work'), findsNothing);
        expect(find.text('3 items · filtered'), findsOneWidget);

        // Hidden folders are searched once they show.
        workspace.settings = workspace.settings.copyWith(showHidden: true);
        await menu(t, 'Report.txt', 'Copy');
        await keys(t, [ctrl, LogicalKeyboardKey.keyH]);
        expect(item('report.tmp'), findsOneWidget);
      });
    }

    testWidgets('one letter stays in the folder, and typing on narrows', (
      t,
    ) async {
      await mount(t);
      await search(t, 'r');
      expect(item('Report.txt'), findsOneWidget);
      expect(item('report 2024.txt'), findsNothing);
      await t.enterText(find.byType(EditableText).last, 're');
      await settle(t);
      expect(item('report 2024.txt'), findsOneWidget);
      await t.enterText(find.byType(EditableText).last, 'report 2');
      // At once, from what is there.
      await t.pump();
      expect(item('report 2024.txt'), findsOneWidget);
      expect(item('Report drafts'), findsNothing);
      await settle(t);
      expect(find.text('1 item · filtered'), findsOneWidget);
      await t.enterText(find.byType(EditableText).last, 'nowhere');
      await t.pump();
      expect(find.text('Searching the folders inside…'), findsOneWidget);
      await settle(t);
      expect(find.text('Nothing matches "nowhere"'), findsOneWidget);
      await keys(t, [LogicalKeyboardKey.escape]);
      expect(find.text('3 items'), findsOneWidget);
    });

    testWidgets('goes to a found item, and back to the results', (t) async {
      await mount(t);
      await search(t, 'report 2024');
      await menu(t, 'report 2024.txt', 'Open its folder');
      expect(item('Other.txt'), findsOneWidget);
      expect(find.textContaining('1 of 2 items selected'), findsOneWidget);
      expect(find.byType(EditableText), findsNothing);

      await keys(t, [LogicalKeyboardKey.altLeft, LogicalKeyboardKey.arrowLeft]);
      expect(find.text('report 2024'), findsOneWidget, reason: 'the field');
      expect(item('report 2024.txt'), findsOneWidget);
      expect(item('Report.txt'), findsNothing);
    });

    testWidgets('found items rename, move and go to the trash', (t) async {
      await mount(t);
      await search(t, 'report');
      await menu(t, 'report 2024.txt', 'Rename');
      await t.enterText(find.byType(EditableText).last, 'report 2025.txt');
      await t.testTextInput.receiveAction(TextInputAction.done);
      await settle(t);
      expect(phone.has('/Work/Old/report 2025.txt'), isTrue);
      expect(item('report 2025.txt'), findsOneWidget);
      expect(item('report 2024.txt'), findsNothing);

      await menu(t, 'Report drafts', 'Move to trash');
      expect(phone.has('/Work/Report drafts'), isFalse);
      expect(item('Report drafts'), findsNothing);
      await keys(t, [ctrl, LogicalKeyboardKey.keyZ]);
      expect(phone.has('/Work/Report drafts/One.txt'), isTrue);

      // Cut from where it was found, into the folder on screen.
      await menu(t, 'report 2025.txt', 'Cut');
      await keys(t, [LogicalKeyboardKey.escape]);
      await keys(t, [ctrl, LogicalKeyboardKey.keyF]);
      await keys(t, [LogicalKeyboardKey.escape]);
      await keys(t, [ctrl, LogicalKeyboardKey.keyV]);
      expect(phone.has('/report 2025.txt'), isTrue);
      expect(phone.has('/Work/Old/report 2025.txt'), isFalse);
      await keys(t, [ctrl, LogicalKeyboardKey.keyZ]);
      expect(phone.has('/Work/Old/report 2025.txt'), isTrue);
      expect(phone.has('/report 2025.txt'), isFalse);
    });

    testWidgets('a search that finds too much says so', (t) async {
      phone = MemorySource(
        'Phone',
        tree: {
          'In': {for (var i = 0; i < 1200; i++) 'note $i.txt': ''},
        },
      );
      workspace.dispose();
      workspace = FileWorkspace(sources: [phone]);
      await mount(t);
      await search(t, 'note');
      expect(
        find.text('1000 items · only the first ones found are shown'),
        findsOneWidget,
      );
    });
  });

  group('properties', () {
    const properties = [LogicalKeyboardKey.altLeft, LogicalKeyboardKey.enter];

    testWidgets('of a folder count what is inside, as it goes', (t) async {
      phone = MemorySource(
        'Phone',
        tree: {
          'Work': {
            'Plan.txt': 'x' * 1500,
            '.old': {'Plan.txt': 'x' * 734},
          },
          'Notes.txt': 'Remember the tide table',
        },
      );
      workspace.dispose();
      workspace = FileWorkspace(sources: [phone]);
      await mount(t);
      await t.tap(
        item('Work'),
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryButton,
      );
      await settle(t);
      phone.holdList = Completer();
      await t.tap(find.text('Properties'));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(find.text('0 files, 0 folders'), findsOneWidget);
      expect(find.byType(FluffySpinner), findsOneWidget);
      final size = t.getRect(find.byType(DesktopDialog));

      phone.holdList!.complete();
      phone.holdList = null;
      await settle(t);
      expect(find.text('2 files, 1 folder'), findsOneWidget);
      expect(find.text('2.2 KB (2,234 bytes)'), findsOneWidget);
      expect(find.text('December 1, 2026 09:00'), findsOneWidget);
      expect(find.byType(FluffySpinner), findsNothing);
      expect(t.getRect(find.byType(DesktopDialog)), size);
    });

    testWidgets('of several items, and of the folder itself', (t) async {
      await mount(t);
      await click(t, item('Documents'));
      await t.sendKeyDownEvent(ctrl);
      await click(t, item('Zebra.txt'));
      await t.sendKeyUpEvent(ctrl);
      await keys(t, properties);
      Finder said(String text) => find.descendant(
        of: find.byType(DesktopDialog),
        matching: find.text(text),
      );
      expect(said('2 items'), findsOneWidget);
      expect(said('3 files, 1 folder'), findsOneWidget);
      expect(said('24 B'), findsOneWidget);
      expect(said('/'), findsOneWidget);
      await click(t, find.text('OK'));

      await click(t, item('Documents'), twice: true);
      await keys(t, properties);
      expect(said('Documents'), findsOneWidget);
      expect(said('2 files, 0 folders'), findsOneWidget);
      await click(t, find.text('OK'));

      // A file has nothing inside to count.
      await click(t, item('Plan.txt'));
      await keys(t, properties);
      expect(said('Plan.txt'), findsOneWidget);
      expect(said('8 B'), findsOneWidget);
      expect(said('/Documents'), findsOneWidget);
      expect(said('Contains'), findsNothing);
    });

    testWidgets('say when a folder could not be read', (t) async {
      await mount(t);
      await click(t, item('Documents'));
      phone.failNext = const FileProblem(FileProblemKind.denied);
      await keys(t, properties);
      expect(
        find.text("Some folders couldn't be read, so there may be more."),
        findsOneWidget,
      );
    });
  });

  testWidgets('the keyboard keeps its item in view', (t) async {
    phone = MemorySource(
      'Phone',
      tree: {for (var i = 100; i < 300; i++) 'Item $i.txt': ''},
    );
    workspace.dispose();
    workspace = FileWorkspace(sources: [phone]);
    workspace.settings = workspace.settings.copyWith(view: FileView.list);
    await mount(t);
    await click(t, item('Item 100.txt'));
    for (var i = 0; i < 60; i++) {
      await t.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    }
    await settle(t);
    expect(item('Item 160.txt').hitTestable(), findsOneWidget);
    await keys(t, [LogicalKeyboardKey.end]);
    expect(item('Item 299.txt').hitTestable(), findsOneWidget);
    await keys(t, [LogicalKeyboardKey.home]);
    expect(item('Item 100.txt').hitTestable(), findsOneWidget);

    // A click leaves the list where it is, or the second one would miss.
    final last = find
        .bySemanticsLabel(RegExp('^Item 1..\\.txt,'))
        .hitTestable();
    final before = t.getTopLeft(last.last);
    await click(t, last.last);
    expect(t.getTopLeft(last.last), before);
  });

  testWidgets('reloads of a slow folder never pile up', (t) async {
    await mount(t);
    final before = phone.listed.length;
    final hold = phone.holdList = Completer<void>();
    for (var i = 0; i < 4; i++) {
      await keys(t, [LogicalKeyboardKey.f5]);
    }
    expect(phone.listed.length, before + 1);
    phone.holdList = null;
    hold.complete();
    await settle(t);
    // The presses during the slow reload became one more reload.
    expect(phone.listed.length, before + 2);
    expect(item('Notes.txt'), findsOneWidget);
  });

  testWidgets('errors and missing access explain what to do', (t) async {
    phone.failNext = const FileProblem(FileProblemKind.denied);
    await mount(t);
    expect(
      find.text("You don't have permission to open this folder"),
      findsOneWidget,
    );
    await t.tap(find.text('Try again'));
    await t.pumpAndSettle();
    expect(item('Notes.txt'), findsOneWidget);
    expect(find.textContaining(' items'), findsOneWidget);
    expect(find.bySemanticsLabel('New folder'), findsWidgets);

    var asked = 0;
    workspace.setStatus(phone.id, SourceStatus.needsAccess(fix: () => asked++));
    await t.pumpAndSettle();
    expect(find.text('Phone needs your permission'), findsOneWidget);
    // Nothing from the folder shows or can be changed meanwhile.
    expect(find.textContaining(' items'), findsNothing);
    expect(find.bySemanticsLabel('New folder'), findsNothing);
    await t.tap(find.text('Allow access').first);
    await t.pumpAndSettle();
    expect(asked, 1);

    // Once access is allowed, the folder loads again by itself.
    final before = phone.listed.length;
    workspace.setStatus(phone.id, const SourceStatus.ready());
    await settle(t);
    expect(phone.listed.length, greaterThan(before));
    expect(item('Notes.txt'), findsOneWidget);
  });

  testWidgets('a phone width uses a tab button and touch selection', (t) async {
    await mount(
      t,
      size: const Size(390, 760),
      density: FluffyDensity.touch,
      onShare: (_) async => null,
    );
    expect(find.bySemanticsLabel('1 tab'), findsOneWidget);
    expect(find.text('Phone'), findsWidgets);
    final at = t.getRect(item('Notes.txt'));
    await t.longPress(item('Notes.txt'));
    await t.pumpAndSettle();
    expect(find.text('1 selected'), findsOneWidget);
    expect(t.getRect(item('Notes.txt')), at, reason: 'selecting moves nothing');
    await t.tap(item('Zebra.txt'));
    await t.pumpAndSettle();
    expect(find.text('2 selected'), findsOneWidget);
    // Sharing is a tap away for several; deleting for good isn't.
    expect(findTooltip('Share…'), findsOneWidget);
    expect(findTooltip('Move to trash'), findsOneWidget);
    expect(findTooltip('Delete permanently'), findsNothing);
    await press(t, 'Clear selection');
    expect(find.text('2 selected'), findsNothing);
    expect(t.getRect(item('Notes.txt')), at);

    await press(t, 'Places');
    expect(find.text('Laptop'), findsWidgets);
  });

  testWidgets('a name on two lines shows whole under its icon', (t) async {
    const name = 'Screenshot_20270102-102823.png';
    await phone.write(phone.root, name, const Stream.empty());
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    for (final density in FluffyDensity.values) {
      for (final scale in [1.0, 1.3, 2.0]) {
        t.platformDispatcher.textScaleFactorTestValue = scale;
        await mount(t, density: density);
        final text = t.renderObject<RenderParagraph>(
          find.descendant(of: find.text(name), matching: find.byType(RichText)),
        );
        expect(
          text.size.height,
          greaterThanOrEqualTo(text.getMaxIntrinsicHeight(text.size.width)),
          reason: '$density, text at $scale',
        );
      }
    }
  });

  testWidgets('with islands, the sidebar and the folder sit apart', (t) async {
    await mount(t, look: const DesktopLook());
    final islands = find.byType(DesktopIsland);
    expect(islands, findsNWidgets(2));
    final sidebar = t.getRect(islands.first);
    final folder = t.getRect(islands.last);
    expect(folder.left - sidebar.right, DesktopLook.defaultSpacing);
    expect(sidebar.left, DesktopLook.defaultSpacing);
  });

  testWidgets('one column still sits in an island', (t) async {
    await mount(t, size: const Size(520, 700), look: const DesktopLook());
    final island = find.byType(DesktopIsland);
    expect(island, findsOneWidget);
    expect(t.getRect(island).left, DesktopLook.defaultSpacing);
    expect(t.getRect(island).bottom, 700 - DesktopLook.defaultSpacing);
  });

  testWidgets('a tap selects and a double tap opens, as in Explorer', (
    t,
  ) async {
    await mount(t);
    await t.tap(item('Documents'));
    await settle(t);
    expect(item('Letter.txt'), findsNothing, reason: 'one tap selects');
    expect(find.textContaining('1 of'), findsOneWidget);
    await t.tap(item('Documents'));
    await settle(t);
    expect(item('Letter.txt'), findsOneWidget);
  });

  testWidgets('one click opens when set to', (t) async {
    await mount(t, singleClick: true);
    await click(t, item('Documents'));
    await settle(t);
    expect(item('Letter.txt'), findsOneWidget);
    await press(t, 'Back (Alt+Left)');
    await t.tap(item('Documents'));
    await settle(t);
    expect(item('Letter.txt'), findsOneWidget, reason: 'and one tap');
  });

  testWidgets('opening the filter moves nothing below it', (t) async {
    await mount(t);
    final at = t.getRect(item('Notes.txt'));
    await press(t, 'Search this folder (Ctrl+F)');
    expect(find.bySemanticsLabel(RegExp('^Search')), findsWidgets);
    expect(t.getRect(item('Notes.txt')), at);
  });

  testWidgets('in a narrow window, clicking to select moves nothing', (
    t,
  ) async {
    await mount(t, size: const Size(600, 700));
    final at = t.getRect(item('Notes.txt'));
    await click(t, item('Notes.txt'));
    expect(find.text('1 selected'), findsOneWidget);
    expect(t.getRect(item('Notes.txt')), at);
    await press(t, 'Clear selection');
    expect(find.text('1 selected'), findsNothing);
    expect(t.getRect(item('Notes.txt')), at);
  });

  testWidgets('the toolbar shows whole actions and keeps the rest in More', (
    t,
  ) async {
    await mount(t, size: const Size(700, 700));
    await click(t, item('Notes.txt'));
    final lane = find.ancestor(
      of: find.bySemanticsLabel('Open').first,
      matching: find.byType(Scrollable),
    );
    final edge = t.getRect(lane.first).right;
    final buttons = find.descendant(
      of: lane.first,
      matching: find.byType(DesktopButton),
    );
    expect(buttons, findsWidgets);
    for (final button in buttons.evaluate()) {
      final box = button.renderObject! as RenderBox;
      final right = box.localToGlobal(box.size.bottomRight(Offset.zero)).dx;
      expect(right, lessThanOrEqualTo(edge));
    }
  });

  /// Files over a phone with one picture.
  void usePictures() {
    workspace.dispose();
    workspace = FileWorkspace(
      sources: [
        MemorySource(
          'Phone',
          tree: {
            'Pictures': <String, Object>{'Shore.png': onePixelPng},
            'Notes.txt': 'Remember the tide table',
          },
        ),
      ],
    );
  }

  testWidgets('a picture can become the wallpaper', (t) async {
    usePictures();
    final used = <Uint8List>[];
    var usable = true;
    await mount(
      t,
      useWallpaper: (bytes) async {
        used.add(bytes);
        return usable;
      },
    );
    Future<void> menu(String name) async {
      await t.tapAt(
        t.getCenter(item(name)),
        buttons: kSecondaryButton,
        kind: PointerDeviceKind.mouse,
      );
      await t.pumpAndSettle();
    }

    await menu('Notes.txt');
    expect(find.text('Set as wallpaper'), findsNothing);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();

    await click(t, item('Pictures'), twice: true);
    await menu('Shore.png');
    await t.tap(find.text('Set as wallpaper').last);
    await t.pumpAndSettle();
    expect(used.single, onePixelPng);

    usable = false;
    await menu('Shore.png');
    await t.tap(find.text('Set as wallpaper').last);
    await t.pumpAndSettle();
    expect(
      find.text("Shore.png can't be used as a wallpaper."),
      findsOneWidget,
    );
  });

  testWidgets('without a wallpaper scope, pictures offer no wallpaper', (
    t,
  ) async {
    usePictures();
    await mount(t);
    await click(t, item('Pictures'), twice: true);
    await t.tapAt(
      t.getCenter(item('Shore.png')),
      buttons: kSecondaryButton,
      kind: PointerDeviceKind.mouse,
    );
    await t.pumpAndSettle();
    expect(find.text('Set as wallpaper'), findsNothing);
  });

  testWidgets('pins persist with the workspace', (t) async {
    await mount(t);
    await t.tapAt(
      t.getCenter(item('Documents')),
      buttons: kSecondaryButton,
      kind: PointerDeviceKind.mouse,
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Pin to sidebar'));
    await t.pumpAndSettle();
    expect(find.text('Pinned'), findsOneWidget);
    final restored = FileWorkspace(
      sources: [phone, laptop],
      snapshot: workspace.encode(),
    );
    addTearDown(restored.dispose);
    expect(restored.pins.single.label, 'Documents');
  });
  group('sidebar folder tree', () {
    /// The sidebar row named [label]. Folder view items carry more in their
    /// labels, so an exact match finds only sidebar rows.
    Finder row(String label) => find.bySemanticsLabel(label);

    /// The chevron of the sidebar row with [key].
    Finder chevron(String key) => find.descendant(
      of: find.byKey(ValueKey(key)),
      matching: find.byWidgetPredicate(
        (w) =>
            w is Icon &&
            (w.icon == LucideIcons.chevronRight ||
                w.icon == LucideIcons.chevronDown),
      ),
    );

    const phoneRoot = 'phone\u0000phone\u0000/';

    testWidgets('opens folders in place, goes to them and follows changes', (
      t,
    ) async {
      await phone.createFolder(const ResourceId('/'), '.git');
      await mount(t);
      expect(row('Documents'), findsNothing);

      await t.tap(chevron(phoneRoot));
      await settle(t);
      expect(row('Documents'), findsOneWidget);
      expect(row('Pictures'), findsOneWidget);
      expect(row('Notes.txt'), findsNothing, reason: 'folders only');
      expect(row('.git'), findsNothing, reason: 'hidden folders stay hidden');
      // Opening a row does not go there.
      expect(item('Notes.txt'), findsOneWidget);

      await t.tap(row('Documents'));
      await settle(t);
      expect(item('Letter.txt'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('$phoneRoot\u0000/Documents')),
          matching: find.byWidgetPredicate(
            (w) => w is Semantics && (w.properties.selected ?? false),
          ),
        ),
        findsOneWidget,
        reason: 'the current folder is highlighted',
      );

      await keys(t, [ctrl, LogicalKeyboardKey.keyH]);
      expect(row('.git'), findsOneWidget);
      await keys(t, [ctrl, LogicalKeyboardKey.keyH]);
      expect(row('.git'), findsNothing);

      await phone.createFolder(const ResourceId('/'), 'Music');
      await t.pump(const Duration(milliseconds: 300));
      await settle(t);
      expect(row('Music'), findsOneWidget);

      await t.tap(chevron(phoneRoot));
      await settle(t);
      expect(
        find.byKey(const ValueKey('$phoneRoot\u0000/Pictures')),
        findsNothing,
      );
    });

    testWidgets(
      'a folder with nothing to open keeps its chevron and its place',
      (t) async {
        await mount(t);
        await t.tap(chevron(phoneRoot));
        await settle(t);
        const documents = '$phoneRoot\u0000/Documents';
        final name = t.getRect(find.text('Documents').first);
        final below = t.getRect(row('Pictures'));
        await t.tap(chevron(documents));
        await settle(t);
        expect(chevron(documents), findsOneWidget);
        expect(t.getRect(find.text('Documents').first), name);
        expect(t.getRect(row('Pictures')), below);
      },
    );

    testWidgets('a listing folder breathes in place', (t) async {
      await mount(t);
      await t.tap(chevron(phoneRoot));
      await settle(t);
      const documents = '$phoneRoot\u0000/Documents';
      final below = t.getRect(row('Pictures'));
      double fade() => t
          .widget<FadeTransition>(
            find
                .ancestor(
                  of: chevron(documents),
                  matching: find.byType(FadeTransition),
                )
                .first,
          )
          .opacity
          .value;
      final hold = phone.holdList = Completer<void>();
      await t.tap(chevron(documents));
      await t.pump();
      await t.pump(const Duration(milliseconds: 350));
      expect(fade(), lessThan(1));
      expect(t.getRect(row('Pictures')), below);
      phone.holdList = null;
      hold.complete();
      await settle(t);
      expect(fade(), 1);
    });

    testWidgets('can open a folder in the tree as it goes there', (t) async {
      await mount(t, expandOnGo: true);
      await t.tap(chevron(phoneRoot));
      await settle(t);
      const documents = '$phoneRoot\u0000/Documents';
      double turns() => t
          .widget<AnimatedRotation>(
            find.ancestor(
              of: chevron(documents),
              matching: find.byType(AnimatedRotation),
            ),
          )
          .turns;
      expect(turns(), 0);
      await t.tap(row('Documents'));
      await settle(t);
      expect(item('Letter.txt'), findsOneWidget, reason: 'it went there');
      expect(turns(), isNot(0), reason: 'and opened in the tree');
      await t.tap(
        find.descendant(
          of: find.byKey(const ValueKey(documents)),
          matching: find.text('Documents'),
        ),
      );
      await settle(t);
      expect(turns(), 0, reason: 'a second click closes it');
      expect(item('Letter.txt'), findsOneWidget);
    });

    testWidgets('stays open across tabs', (t) async {
      await mount(t);
      await t.tap(chevron(phoneRoot));
      await settle(t);
      await keys(t, [ctrl, LogicalKeyboardKey.keyT]);
      expect(row('Pictures'), findsOneWidget);
    });

    testWidgets('says when a folder cannot be listed and tries again', (
      t,
    ) async {
      await mount(t);
      phone.failNext = const FileProblem(
        FileProblemKind.denied,
        ResourceId('/'),
      );
      await t.tap(chevron(phoneRoot));
      await settle(t);
      expect(find.text("Couldn't open this folder"), findsOneWidget);

      await t.tap(find.text("Couldn't open this folder"));
      await settle(t);
      expect(find.text("Couldn't open this folder"), findsNothing);
      expect(row('Documents'), findsOneWidget);
    });
  });

  group('location bar', () {
    Finder field() => find.descendant(
      of: find.bySemanticsLabel('Location').hitTestable(),
      matching: find.byType(EditableText),
    );

    testWidgets('a click beside the last folder edits the path', (t) async {
      await mount(t);
      await click(t, item('Documents'), twice: true);
      final bar = t.getRect(find.bySemanticsLabel('Location').last);
      await t.tapAt(bar.centerRight - const Offset(12, 0));
      await settle(t);
      final editor = find.byType(EditableText).first;
      expect((t.widget(editor) as EditableText).controller.text, '/Documents');
      await t.enterText(editor, '/Pictures');
      await t.testTextInput.receiveAction(TextInputAction.go);
      await settle(t);
      expect(phone.listed.last, const ResourceId('/Pictures'));
      expect(item('Letter.txt'), findsNothing);
      expect(field(), findsNothing);
    });

    testWidgets('a chevron lists the folders beside, to filter and go', (
      t,
    ) async {
      await mount(t);
      await click(t, item('Pictures'), twice: true);
      Future<void> openPicker() async {
        await t.tap(find.bySemanticsLabel(RegExp('^Folders in ')).first);
        await settle(t);
      }

      await openPicker();
      expect(find.text('Filter folders'), findsOneWidget);
      expect(find.byIcon(LucideIcons.check), findsOneWidget);
      // The keyboard starts on the folder you are in, the second here.
      phone.listed.clear();
      await keys(t, [LogicalKeyboardKey.enter]);
      expect(find.text('Filter folders'), findsNothing);
      expect(phone.listed, everyElement(const ResourceId('/Pictures')));

      await openPicker();
      await keys(t, [LogicalKeyboardKey.escape]);
      expect(find.text('Filter folders'), findsNothing);

      await openPicker();
      await t.enterText(find.byType(EditableText).last, 'doc');
      await t.pump();
      expect(find.byIcon(LucideIcons.check), findsNothing);
      await keys(t, [LogicalKeyboardKey.enter]);
      expect(find.text('Filter folders'), findsNothing);
      expect(item('Letter.txt'), findsOneWidget);
    });
  });

  group('tab strip', () {
    Finder tabNamed(String name, int index, int count) =>
        find.bySemanticsLabel('$name, tab $index of $count');

    Future<void> twoTabs(WidgetTester t) async {
      await mount(t);
      await keys(t, [ctrl, LogicalKeyboardKey.keyT]);
      await click(t, item('Documents'), twice: true);
      expect(tabNamed('Documents', 2, 2), findsOneWidget);
    }

    testWidgets('dragging a tab moves it along and drops it in place', (
      t,
    ) async {
      await twoTabs(t);
      final first = find.bySemanticsLabel(RegExp(r', tab 1 of 2$'));
      final name = t.getSemantics(first).label.split(',').first;
      final width = t.getSize(first).width;
      final gesture = await t.startGesture(
        t.getCenter(first),
        kind: PointerDeviceKind.mouse,
      );
      for (var i = 0; i < 10; i++) {
        await gesture.moveBy(Offset(width / 6, 0));
        await t.pump(const Duration(milliseconds: 16));
      }
      await gesture.up();
      await t.pumpAndSettle();
      await t.pump(const Duration(milliseconds: 400));
      expect(tabNamed('Documents', 1, 2), findsOneWidget);
      expect(tabNamed(name, 2, 2), findsOneWidget);
      // The folder shown is still the one that was active.
      expect(item('Letter.txt'), findsOneWidget);
    });

    testWidgets('a press that wobbles a little still selects the tab', (
      t,
    ) async {
      await twoTabs(t);
      final first = find.bySemanticsLabel(RegExp(r', tab 1 of 2$'));
      final gesture = await t.startGesture(
        t.getCenter(first),
        kind: PointerDeviceKind.mouse,
      );
      await gesture.moveBy(const Offset(3, 0));
      await gesture.up();
      await settle(t);
      expect(item('Notes.txt'), findsOneWidget);
    });
  });

  testWidgets('a host takes files dragged out, by their paths', (t) async {
    t.view.physicalSize = const Size(1200, 800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final dropped = <List<String>?>[];
    await t.pumpWidget(
      DesktopApp(
        home: Row(
          children: [
            Expanded(child: DesktopFileBrowser(workspace: workspace)),
            DragTarget<DraggedFiles>(
              onAcceptWithDetails: (details) => dropped.add(details.data.paths),
              builder: (_, _, _) => const SizedBox(width: 200, height: 800),
            ),
          ],
        ),
      ),
    );
    await t.pumpAndSettle();
    final gesture = await t.startGesture(
      t.getCenter(item('Notes.txt')),
      kind: PointerDeviceKind.mouse,
    );
    await gesture.moveBy(const Offset(20, 0));
    await t.pump();
    await gesture.moveTo(const Offset(1100, 400));
    await t.pump();
    await gesture.up();
    await settle(t);
    expect(dropped, [
      ['/Notes.txt'],
    ]);
  });

  test('files are dragged by path only where all have one', () {
    FileRef file(FileSource source, String id) =>
        FileRef(source, FileEntry(id: ResourceId(id), name: id, folder: false));
    final here = file(phone, '/a'),
        away = file(_NoPaths('Away', tree: {}), 'b');
    expect(DraggedFiles([here]).paths, ['/a']);
    expect(DraggedFiles([here, away]).paths, isNull);
  });

  group('sidebar split', () {
    Finder sidebar() => find.bySemanticsLabel('All files');

    testWidgets('the sidebar hides and comes back', (t) async {
      await mount(t);
      expect(sidebar(), findsWidgets);
      await press(t, 'Hide sidebar');
      expect(sidebar(), findsNothing);
      await press(t, 'Show sidebar');
      expect(sidebar(), findsWidgets);
    });

    testWidgets('dragging the sidebar narrower than it goes hides it', (
      t,
    ) async {
      await mount(t);
      // The sidebar starts 220 points wide, the split just after it.
      const split = 220.5;
      final gesture = await t.startGesture(
        Offset(split, 400),
        kind: PointerDeviceKind.mouse,
      );
      for (var i = 0; i < 12; i++) {
        await gesture.moveBy(const Offset(-20, 0));
        await t.pump(const Duration(milliseconds: 16));
      }
      await gesture.up();
      await t.pumpAndSettle();
      expect(sidebar(), findsNothing);
      expect(findTooltip('Show sidebar'), findsOneWidget);
    });

    testWidgets('the widths carry to the next window and the snapshot', (
      t,
    ) async {
      await mount(t);
      final gesture = await t.startGesture(
        const Offset(220.5, 400),
        kind: PointerDeviceKind.mouse,
      );
      for (var i = 0; i < 6; i++) {
        await gesture.moveBy(const Offset(10, 0));
        await t.pump(const Duration(milliseconds: 16));
      }
      expect(workspace.panes.sidebar, 220, reason: 'kept once released');
      await gesture.up();
      await t.pumpAndSettle();
      expect(workspace.panes.sidebar, 280);
      await press(t, 'Hide sidebar');
      expect(workspace.panes.sidebarShown, isFalse);

      final restored = FileWorkspace(
        sources: [phone, laptop],
        snapshot: workspace.encode(),
      );
      expect(restored.panes, workspace.panes);
      await t.pumpWidget(const SizedBox());
      workspace.dispose();
      // The next window opens with the sidebar shown and as wide as left.
      workspace = restored..panes = restored.panes.copyWith(sidebarShown: true);
      await mount(t);
      expect(sidebar(), findsWidgets);
      expect(t.getTopLeft(findTooltip('Hide sidebar')).dx, greaterThan(280));
    });

    test('odd widths in a snapshot are kept within bounds', () {
      expect(
        FilePanes.fromJson({'sidebar': 9000, 'preview': 'wide'}),
        const FilePanes(sidebar: 360),
      );
    });
  });
}

/// A source whose files aren't on this device's disk.
class _NoPaths extends MemorySource {
  _NoPaths(super.name, {required super.tree});

  @override
  String? pathOf(ResourceId id) => null;
}
