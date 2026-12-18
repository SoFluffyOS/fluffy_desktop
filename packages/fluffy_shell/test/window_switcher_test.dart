import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// A host without a window manager, as Ferret shows Android's tasks.
  Future<List<String>> show(WidgetTester t, {required String selected}) async {
    final picked = <String>[];
    await t.pumpWidget(
      DesktopApp(
        localizationsDelegates: shellLocalizationsDelegates,
        home: WindowSwitcher<String>(
          items: [
            for (final task in ['mail', 'maps', 'chat'])
              SwitcherItem(
                id: task,
                label: task.toUpperCase(),
                icon: (size) => SizedBox.square(
                  key: ValueKey('icon $task'),
                  dimension: size,
                ),
              ),
          ],
          selected: selected,
          name: 'Maps — Hanoi',
          hint: 'Release to switch',
          onSelect: picked.add,
          onCancel: () {},
        ),
      ),
    );
    await t.pumpAndSettle();
    return picked;
  }

  testWidgets('shows the host\'s windows as tiles, marks the chosen one and '
      'names it', (t) async {
    final picked = await show(t, selected: 'maps');
    for (final label in ['MAIL', 'MAPS', 'CHAT']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(
      t.getSize(find.byKey(const ValueKey('icon mail'))),
      const Size(60, 60),
    );
    expect(find.text('Maps — Hanoi'), findsOneWidget);
    expect(find.text('Release to switch'), findsOneWidget);
    final selected = t
        .widgetList<Semantics>(find.byType(Semantics))
        .where((s) => s.properties.selected == true);
    expect(selected, hasLength(1));
    expect(
      find.descendant(
        of: find.byWidget(selected.single),
        matching: find.text('MAPS'),
      ),
      findsOneWidget,
    );

    await t.tap(find.text('CHAT'));
    expect(picked, ['chat']);
  });

  testWidgets('tapping around the panel cancels, and a screen reader names '
      'that', (t) async {
    var cancelled = 0;
    await t.pumpWidget(
      DesktopApp(
        language: 'vi',
        localizationsDelegates: shellLocalizationsDelegates,
        home: WindowSwitcher<int>(
          items: [
            for (final id in [1, 2])
              SwitcherItem(
                id: id,
                label: '$id',
                icon: (size) => SizedBox.square(dimension: size),
              ),
          ],
          selected: 1,
          name: '1',
          hint: '',
          onSelect: (_) {},
          onCancel: () => cancelled++,
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(find.bySemanticsLabel('Hủy chuyển cửa sổ'), findsOneWidget);
    await t.tapAt(const Offset(4, 4));
    expect(cancelled, 1);
  });
}
