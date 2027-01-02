import 'dart:typed_data';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

class Catalog implements ApplicationProvider {
  @override
  Iterable<Application> get applications => const [];

  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(const SizedBox());
}

void main() {
  test('a host\'s own wallpapers replace Fluffy\'s, and a saved choice the '
      'host no longer offers leaves its default', () {
    final prefs = DesktopPreferences(
      wallpapers: [DesktopWallpaper.dusk, ownWallpaper],
      wallpaper: ownWallpaper,
    );
    addTearDown(prefs.dispose);
    expect(prefs.wallpapers, [DesktopWallpaper.dusk, ownWallpaper]);
    prefs.wallpaper = DesktopWallpaper.dusk;
    final kept = DesktopPreferences(
      wallpapers: [DesktopWallpaper.dusk, ownWallpaper],
      wallpaper: ownWallpaper,
      snapshot: prefs.encode(),
    );
    addTearDown(kept.dispose);
    expect(kept.wallpaper, DesktopWallpaper.dusk);
    final gone = DesktopPreferences(
      wallpapers: [ownWallpaper],
      snapshot: prefs.encode(),
    );
    addTearDown(gone.dispose);
    expect(gone.wallpaper, ownWallpaper);
    expect(prefs.fresh().wallpapers, prefs.wallpapers);
  });

  group('preferences', () {
    test('keep the picture, whether it shows and how it fits', () {
      final prefs = DesktopPreferences()
        ..usePicture('42')
        ..pictureFit = WallpaperFit.fit;
      addTearDown(prefs.dispose);
      final loaded = DesktopPreferences(snapshot: prefs.encode());
      addTearDown(loaded.dispose);
      expect(loaded.picture, '42');
      expect(loaded.showPicture, isTrue);
      expect(loaded.pictureFit, WallpaperFit.fit);
    });

    test('a built-in wallpaper takes over from the picture', () {
      final prefs = DesktopPreferences()..usePicture('42');
      addTearDown(prefs.dispose);
      prefs.wallpaper = prefs.wallpaper;
      expect(prefs.showPicture, isFalse);
      expect(prefs.picture, '42', reason: 'the picture stays to go back to');
      prefs.showPicture = true;
      expect(prefs.showPicture, isTrue);
      prefs.forgetPicture();
      expect(prefs.showPicture, isFalse);
      prefs.showPicture = true;
      expect(prefs.showPicture, isFalse, reason: 'there is no picture');
    });

    test('a second screen has a wallpaper of its own', () {
      final prefs = DesktopPreferences()
        ..wallpaper = DesktopWallpaper.builtIn[1]
        ..usePicture('1');
      addTearDown(prefs.dispose);
      var told = 0;
      prefs.addListener(() => told++);
      prefs.secondWallpaper = true;
      expect(told, 1);
      expect(prefs.showPicture, isFalse, reason: 'the picture is the first\'s');
      expect(prefs.wallpaper, DesktopWallpaper.builtIn[1]);
      expect(prefs.encode(), isNot(contains('second_wallpaper')));

      prefs
        ..usePicture('2')
        ..pictureFit = WallpaperFit.fit;
      final loaded = DesktopPreferences(snapshot: prefs.encode());
      addTearDown(loaded.dispose);
      expect(loaded.secondWallpaper, isFalse, reason: 'the host says so');
      expect(loaded.picture, '1');
      expect(loaded.showPicture, isTrue);
      expect(loaded.pictureFit, WallpaperFit.fill);
      loaded.secondWallpaper = true;
      expect(loaded.picture, '2');
      expect(loaded.pictureFit, WallpaperFit.fit);

      loaded.wallpaper = DesktopWallpaper.builtIn[2];
      expect(loaded.showPicture, isFalse);
      loaded
        ..forgetPicture()
        ..secondWallpaper = false;
      expect(loaded.wallpaper, DesktopWallpaper.builtIn[1]);
      expect(loaded.picture, '1');
      expect(loaded.showPicture, isTrue);
    });

    test('a picture from another part of the host applies in place', () {
      final prefs = DesktopPreferences();
      addTearDown(prefs.dispose);
      final other = DesktopPreferences()..usePicture('7');
      addTearDown(other.dispose);
      prefs.apply(other.encode());
      expect(prefs.picture, '7');
      expect(prefs.showPicture, isTrue);
    });
  });

  testWidgets('reads only a picture Flutter can show', (t) async {
    final sizes = await t.runAsync(
      () async => [
        await pictureSize(onePixelPng),
        await pictureSize(Uint8List.fromList([1, 2, 3])),
        await pictureSize(Uint8List(0)),
      ],
    );
    expect(sizes, [const Size(1, 1), null, null]);
  });

  group('on the desktop', () {
    late DesktopController controller;
    late DesktopPreferences prefs;
    late MemoryWallpaperStore store;

    setUp(() {
      controller = DesktopController(Catalog());
      prefs = DesktopPreferences(
        wallpapers: [ownWallpaper, ...DesktopWallpaper.builtIn],
      );
      store = MemoryWallpaperStore();
    });
    tearDown(() {
      controller.dispose();
      prefs.dispose();
    });

    Future<void> mount(
      WidgetTester t, {
      WallpaperStore? pictures,
      WallpaperStore? second,
    }) async {
      await t.pumpWidget(
        DesktopApp(
          home: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            wallpaperStore: pictures,
            secondWallpaperStore: second,
          ),
        ),
      );
      await settleEngine(t);
    }

    testWidgets('shows the stored picture', (t) async {
      await store.write(onePixelPng);
      prefs.usePicture('1');
      await mount(t, pictures: store);
      expect(find.byType(PictureWallpaper), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(PictureWallpaper),
          matching: find.byType(Image),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(PictureWallpaper),
          matching: find.byKey(ownWallpaperKey),
        ),
        findsNothing,
      );
    });

    testWidgets('keeps its own wallpaper when the picture is gone', (t) async {
      prefs.usePicture('1');
      await mount(t, pictures: store);
      expect(find.byKey(ownWallpaperKey), findsOneWidget);
    });

    testWidgets('a second screen keeps its picture in its own store', (
      t,
    ) async {
      await store.write(onePixelPng);
      prefs.usePicture('1');
      final second = MemoryWallpaperStore();
      await mount(t, pictures: store, second: second);
      prefs.secondWallpaper = true;
      await settleEngine(t);
      expect(find.byKey(ownWallpaperKey), findsOneWidget);

      final scope = t.widget<WallpaperScope>(find.byType(WallpaperScope));
      expect(scope.store, second);
      await t.runAsync(() => scope.use(onePixelPng));
      await settleEngine(t);
      expect(find.byKey(ownWallpaperKey), findsNothing);
      expect(
        t.widget<PictureWallpaper>(find.byType(PictureWallpaper)).store,
        second,
      );
      await t.runAsync(scope.remove!);
      await settleEngine(t);
      expect(await second.read(), isNull);

      prefs.secondWallpaper = false;
      await settleEngine(t);
      expect(
        t.widget<PictureWallpaper>(find.byType(PictureWallpaper)).store,
        store,
      );
      expect(await store.read(), isNotNull);
    });

    testWidgets('without a store, a saved picture shows nothing', (t) async {
      prefs.usePicture('1');
      await mount(t);
      expect(find.byType(PictureWallpaper), findsNothing);
      expect(find.byKey(ownWallpaperKey), findsOneWidget);
    });

    testWidgets('a screen reader can press every button in Settings', (
      t,
    ) async {
      final semantics = t.ensureSemantics();
      await t.pumpWidget(
        DesktopApp(
          home: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            wallpaperStore: store,
            chooseWallpaper: () async => onePixelPng,
            wallpaper: DesktopSettings(
              controller: controller,
              preferences: prefs,
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
      for (final page in ['Appearance', 'Dock & windows', 'Shortcuts']) {
        await t.tap(find.text(page).first);
        await t.pumpAndSettle();
        expectButtonsWork(page);
      }
      semantics.dispose();
    });

    testWidgets('Settings takes a picture from the host', (t) async {
      Uint8List? offered = onePixelPng;
      // Settings shows in a window; here it sits in place of the wallpaper,
      // under the same scope.
      await t.pumpWidget(
        DesktopApp(
          home: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            wallpaperStore: store,
            chooseWallpaper: () async => offered,
            wallpaper: DesktopSettings(
              controller: controller,
              preferences: prefs,
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
      await t.tap(find.bySemanticsLabel('Choose a picture'));
      await settleEngine(t);
      expect(prefs.showPicture, isTrue);
      expect(await store.read(), onePixelPng);
      expect(find.text('Fill'), findsOneWidget);
      await t.tap(find.text('Fit'));
      await t.pump();
      expect(prefs.pictureFit, WallpaperFit.fit);

      offered = Uint8List.fromList([1, 2, 3]);
      await t.tap(find.text('Choose another'));
      await settleEngine(t);
      expect(find.text("That picture can't be used."), findsOneWidget);
      expect(await store.read(), onePixelPng);

      await t.tap(find.text('Shore'));
      await t.pump();
      expect(prefs.showPicture, isFalse);
      expect(find.text("That picture can't be used."), findsNothing);
      await t.tap(find.bySemanticsLabel('Picture'));
      await t.pump();
      expect(prefs.showPicture, isTrue);

      offered = null;
      await t.tap(find.text('Choose another'));
      await settleEngine(t);
      expect(find.text("That picture can't be used."), findsNothing);
    });

    testWidgets('Remove picture deletes the stored copy and shows the '
        'built-in wallpaper', (t) async {
      await t.pumpWidget(
        DesktopApp(
          home: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            wallpaperStore: store,
            chooseWallpaper: () async => onePixelPng,
            wallpaper: DesktopSettings(
              controller: controller,
              preferences: prefs,
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
      await t.tap(find.bySemanticsLabel('Choose a picture'));
      await settleEngine(t);
      expect(await store.read(), onePixelPng);

      await t.tap(find.text('Remove picture'));
      await settleEngine(t);
      expect(await store.read(), isNull);
      expect(prefs.picture, isNull);
      expect(prefs.showPicture, isFalse);
      expect(find.text('Remove picture'), findsNothing);
    });

    testWidgets('without a picker, Settings points to Files', (t) async {
      await t.pumpWidget(
        DesktopApp(
          home: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            wallpaperStore: store,
            wallpaper: DesktopSettings(
              controller: controller,
              preferences: prefs,
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
      expect(
        find.text(
          'To use a picture, open it in Files and choose Set as wallpaper.',
        ),
        findsOneWidget,
      );
    });
  });
}

const ownWallpaperKey = ValueKey('own wallpaper');

/// A wallpaper of the host's own, to find where the desktop draws it.
const ownWallpaper = DesktopWallpaper(
  id: 'own',
  label: _ownLabel,
  draw: _ownDraw,
  backdrop: _ownBackdrop,
);
String _ownLabel() => 'Own';
Widget _ownDraw(BuildContext context, bool dark) =>
    const SizedBox.expand(key: ownWallpaperKey);
Color _ownBackdrop(bool dark) => const Color(0xff000000);
