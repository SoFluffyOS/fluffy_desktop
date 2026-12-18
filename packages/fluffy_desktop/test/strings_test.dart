import 'dart:io';

import 'package:fluffy_l10n/checks.dart';
import 'package:flutter_test/flutter_test.dart';

/// The workspace root, where the packages sit side by side.
final _root = Directory('../..');

void main() {
  test('no English is typed into a widget', () {
    expect(
      typedEnglish(
        _root,
        [
          'packages/fluffy_design/lib',
          'packages/fluffy_shell/lib',
          'packages/fluffy_desktop/lib',
        ],
        // Nothing needs an exception. Add one per file and literal, such
        // as a language named in its own words, with the reason beside it.
        allowed: const {},
      ),
      isEmpty,
    );
  });

  test('every translation has the keys and placeholders English has', () {
    expect(
      arbProblems(_root, [
        'packages/fluffy_design/lib/l10n/arb',
        'packages/fluffy_shell/lib/l10n/arb',
        'packages/fluffy_desktop/lib/l10n/arb',
      ]),
      isEmpty,
    );
  });
}
