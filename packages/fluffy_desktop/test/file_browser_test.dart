import 'dart:async';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';

import 'support.dart';

const folder = (
  id: ResourceId('opaque://route?no-parent'),
  name: 'Pictures',
  folder: true,
);
const letter = (
  id: ResourceId('Q29udGVudA=='),
  name: 'Letter.txt',
  folder: false,
);
const hugeName = (
  id: ResourceId('abc'),
  name: 'A longer file name than fits comfortably in a typical tile.txt',
  folder: false,
);

class Files implements FileProvider {
  @override
  Set<Capability> capabilities = {Capability.browse, Capability.preview};
  final listCalls = <ResourceId?>[];
  final previews = <ResourceId>[];
  final requests = <Completer<List<Entry>>>[];
  Object? error;
  String text = 'A short message';
  bool defer = false;
  @override
  Future<List<Entry>> list(ResourceId? parent) async {
    listCalls.add(parent);
    if (error != null) throw error!;
    if (defer) {
      final task = Completer<List<Entry>>();
      requests.add(task);
      return task.future;
    }
    return parent == null ? [folder, letter, hugeName] : [];
  }

  @override
  Future<String> open(ResourceId id) async {
    previews.add(id);
    if (error != null) throw error!;
    return text;
  }
}

void main() {
  late Files files;
  setUp(() => files = Files());

  Future<void> mount(
    WidgetTester t, {
    ValueChanged<String>? onCopy,
    double scale = 1,
  }) async {
    await t.pumpWidget(
      DesktopApp(
        home: KeyedSubtree(
          child: MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(scale)),
            child: DesktopFileBrowser(
              provider: files,
              rootLabel: 'Home folder',
              sourceLabel: 'Test data',
              onCopyToEditor: onCopy,
            ),
          ),
        ),
      ),
    );
    await t.pump();
  }

  Future<void> tap(WidgetTester t, Finder finder) async {
    await t.ensureVisible(finder);
    await t.pumpAndSettle();
    await t.tap(finder);
    await t.pumpAndSettle();
  }

  testWidgets('home, back, forward, empty folder and preview use opaque IDs', (
    t,
  ) async {
    String? copied;
    await mount(t, onCopy: (text) => copied = text);
    expect(find.text('3 items'), findsOneWidget);
    await tap(t, find.text('Pictures'));
    expect(files.listCalls, [null, folder.id]);
    expect(find.text('This folder is empty'), findsOneWidget);
    await tap(t, findTooltip('Back'));
    await tap(t, findTooltip('Forward'));
    expect(files.listCalls, [null, folder.id, null, folder.id]);
    await tap(t, findTooltip('Up one level'));
    await tap(t, find.text('Letter.txt'));
    expect(files.previews, [letter.id]);
    expect(find.text('A short message'), findsOneWidget);
    await tap(t, find.text('Edit a copy'));
    expect(copied, files.text);
    expect(findTooltip('Search files'), findsNothing);
    await tap(t, findTooltip('Home'));
    expect(find.text('3 items'), findsOneWidget);
  });

  testWidgets('loading, overlapping refresh and detach discard stale results', (
    t,
  ) async {
    files.defer = true;
    await mount(t);
    expect(find.byType(FluffySpinner), findsOneWidget);
    await t.tap(findTooltip('Refresh'));
    await t.pump();
    expect(files.requests, hasLength(2));
    files.requests.last.complete([letter]);
    await t.pumpAndSettle();
    expect(find.text('Letter.txt'), findsOneWidget);
    files.requests.first.complete([folder]);
    await t.pumpAndSettle();
    expect(find.text('Pictures'), findsNothing);
    await t.tap(findTooltip('Refresh'));
    await t.pump();
    await t.pumpWidget(const SizedBox());
    files.requests.last.completeError(StateError('late reply'));
    await t.pump();
    expect(t.takeException(), isNull);
  });

  testWidgets('retry reveals a recovered provider and hides internal errors', (
    t,
  ) async {
    files.error = const ResourceUnavailable.denied();
    await mount(t);
    expect(find.text('Access denied'), findsOneWidget);
    files.error = const ResourceUnavailable.disconnected();
    await tap(t, find.text('Retry'));
    expect(find.text('Disconnected'), findsOneWidget);
    files.error = StateError('sensitive');
    await tap(t, find.text('Retry'));
    expect(find.text('Could not load folder'), findsOneWidget);
    expect(find.textContaining('sensitive'), findsNothing);
    files.error = null;
    await tap(t, find.text('Retry'));
    files.error = StateError('expired');
    await tap(t, find.text('Letter.txt'));
    expect(find.text('Could not load file'), findsOneWidget);
    files.error = null;
    await tap(t, find.text('Retry'));
    expect(find.text('A short message'), findsOneWidget);
    expect(find.text('Edit a copy'), findsNothing);
  });

  testWidgets('missing capabilities never trigger provider calls', (t) async {
    files.capabilities = {Capability.browse};
    await mount(t);
    await tap(t, find.text('Letter.txt'));
    expect(files.previews, isEmpty);
    files = Files()..capabilities = {};
    await mount(t);
    expect(find.text('Browsing unavailable'), findsOneWidget);
    expect(findTooltip('Refresh'), findsNothing);
    expect(files.listCalls, isEmpty);
  });

  testWidgets('search, clear, escape and switching views stay local', (
    t,
  ) async {
    await mount(t);
    await tap(t, findTooltip('List view'));
    await tap(t, findTooltip('Grid view'));
    await tap(t, findTooltip('Search files'));
    await t.enterText(find.byType(EditableText), 'letter');
    await t.pumpAndSettle();
    expect(find.text('Pictures'), findsNothing);
    expect(find.text('Letter.txt'), findsOneWidget);
    expect(find.text('1 of 3 items'), findsOneWidget);
    await t.enterText(find.byType(EditableText), 'missing');
    await t.pumpAndSettle();
    expect(find.text('No matching files'), findsOneWidget);
    expect(find.text('0 of 3 items'), findsOneWidget);
    await tap(t, find.text('Clear filter'));
    expect(find.text('Pictures'), findsOneWidget);
    expect(find.text('3 items'), findsOneWidget);
    await t.tap(find.byType(EditableText));
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(find.byType(EditableText), findsNothing);
    expect(files.listCalls, [null]);
  });

  testWidgets('narrow listings with larger text and a small work area', (
    t,
  ) async {
    await t.binding.setSurfaceSize(const Size(284, 154));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await mount(t, scale: 1.9);
    await tap(t, findTooltip('Grid view'));
    await tap(t, findTooltip('List view'));
    await tap(t, findTooltip('Search files'));
    await t.binding.setSurfaceSize(const Size(180, 90));
    await t.pumpAndSettle();
    await tap(t, findTooltip('Close search'));
    expect(t.takeException(), isNull);
  });
}
