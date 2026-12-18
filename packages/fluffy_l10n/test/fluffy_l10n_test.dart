import 'dart:io';

import 'package:fluffy_l10n/checks.dart';
import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('resolve', () {
    test('a picked language wins over the system', () {
      expect(
        FluffyL10n.resolve('vi', const [Locale('en')]),
        const Locale('vi'),
      );
    });

    test('the system picks the first language the desktop ships', () {
      expect(
        FluffyL10n.resolve(FluffyL10n.system, const [
          Locale('de'),
          Locale('vi', 'VN'),
          Locale('en'),
        ]),
        const Locale('vi'),
      );
    });

    test('English when nothing matches, and for an unknown pick', () {
      expect(
        FluffyL10n.resolve(FluffyL10n.system, const [Locale('de')]),
        const Locale('en'),
      );
      expect(FluffyL10n.resolve('xx', null), const Locale('en'));
    });
  });

  testWidgets('the delegate follows the app locale, for code outside widgets', (
    t,
  ) async {
    Future<void> show(Locale locale) => t.pumpWidget(
      Localizations(
        locale: locale,
        delegates: const [
          GlobalWidgetsLocalizations.delegate,
          FluffyL10n.delegate,
        ],
        child: const SizedBox(),
      ),
    );

    await show(const Locale('vi'));
    expect(FluffyL10n.current, const Locale('vi'));
    expect(FluffyL10n.join(['Ghi chú', 'Tệp']), 'Ghi chú, Tệp');
    await show(const Locale('en'));
    expect(FluffyL10n.current, const Locale('en'));
    await show(const Locale('de'));
    expect(FluffyL10n.current, const Locale('en'), reason: 'not shipped');
  });

  group('checks', () {
    late Directory root;
    setUp(() => root = Directory.systemTemp.createTempSync('l10n_check'));
    tearDown(() => root.deleteSync(recursive: true));

    void write(String path, String text) => (File(
      '${root.path}/$path',
    )..createSync(recursive: true)).writeAsStringSync(text);

    test('typed English is found, allowed and generated code is not', () {
      write('lib/a.dart', '''
Widget a() => Text('Open folder');
Widget b() => Button(tooltip: 'Close', label: '\$count');
// Text('In a comment');
Widget c() => Text(
  'Across lines',
);
Widget d() => Text('Tiếng Việt');
''');
      write('lib/l10n/generated/x.dart', "Widget e() => Text('Generated');");

      expect(
        typedEnglish(
          root,
          ['lib'],
          allowed: {
            'lib/a.dart': {'Tiếng Việt'},
          },
        ),
        [
          'lib/a.dart:1: "Open folder"',
          'lib/a.dart:2: "Close"',
          'lib/a.dart:4: "Across lines"',
        ],
      );
    });

    test('translations keep keys and placeholders, and counts are plurals', () {
      write('arb/x_en.arb', '''
{
  "@@locale": "en",
  "open": "Open",
  "greet": "Hi {name}",
  "@greet": {"placeholders": {"name": {}}},
  "items": "{count} items",
  "@items": {"placeholders": {"count": {"type": "int"}}}
}''');
      write('arb/x_vi.arb', '''
{
  "@@locale": "vi",
  "greet": "Chào",
  "items": "{count} mục",
  "gone": "Cũ"
}''');

      expect(arbProblems(root, ['arb']), [
        'arb: items has a {count} outside a plural',
        'arb/x_vi.arb: no @@x-translation line saying who translated it',
        'arb/x_vi.arb: missing open',
        'arb/x_vi.arb: greet lacks {name}',
        'arb/x_vi.arb: gone is not in English any more',
      ]);
    });

    test('a package lacking a language is caught', () {
      write('arb/x_en.arb', '{"@@locale": "en", "open": "Open"}');

      expect(arbProblems(root, ['arb']), ['arb: no vi translation']);
    });

    test('a folder may have more languages than the desktop, when allowed, '
        'and a script counts as part of the language', () {
      const vi = '{"@@locale": "vi", "@@x-translation": "t", "open": "Mở"}';
      write('arb/x_en.arb', '{"@@locale": "en", "open": "Open"}');
      write('arb/x_vi.arb', vi);
      write(
        'arb/x_zh_Hant.arb',
        '{"@@locale": "zh_Hant", "@@x-translation": "t", "open": "開啟"}',
      );
      expect(arbProblems(root, ['arb']), [
        'arb: zh_Hant is not one of FluffyL10n.languages',
      ]);
      expect(
        arbProblems(
          root,
          ['arb'],
          more: {
            'arb': {'zh_Hant'},
          },
        ),
        isEmpty,
      );
    });
  });
}
