import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_files/src/common/item_icon.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

void main() {
  test('letters, sheets, slides, books and PDFs can be told apart', () {
    ({IconData? glyph, Color ink}) look(String name) => itemLook(
      FileEntry(id: ResourceId('/$name'), name: name, folder: false),
      const Color(0xff00aa88),
    );
    expect(look('Budget.ods').glyph, LucideIcons.sheet);
    expect(look('Budget.XLSX'), look('Budget.ods'));
    expect(look('Talk.odp').glyph, LucideIcons.presentation);
    expect(look('Novel.epub').glyph, LucideIcons.bookOpen);
    // Lines of text on the paper, each in its own ink.
    expect(look('Letter.odt').glyph, isNull);
    expect(look('Letter.docx'), look('Letter.odt'));
    expect(look('Form.pdf').glyph, isNull);
    final inks = {
      for (final name in [
        'Budget.ods',
        'Talk.odp',
        'Novel.epub',
        'Letter.odt',
        'Form.pdf',
        'Notes.txt',
      ])
        look(name).ink,
    };
    expect(inks, hasLength(6));
  });
}
