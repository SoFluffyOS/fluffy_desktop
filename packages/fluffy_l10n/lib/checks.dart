/// Checks that keep a repository ready for translation. Run them from a
/// test; each returns the problems it found, one line each, or nothing.
library;

import 'dart:convert';
import 'dart:io';

import 'src/fluffy_l10n.dart';

/// Text a person reads, passed as a literal where a string from an ARB
/// file belongs: `Text('…')`, or a named argument such as `tooltip: '…'`.
final _userFacing = RegExp(
  r'''(?:\bText\(\s*|\b(?:label|tooltip|semanticsLabel|title|subtitle|hintText|hint|message|description|placeholder|confirmLabel|cancelLabel|actionLabel):\s*)(['"])((?:(?!\1)[^\n\\]|\\.)*)\1''',
);

/// A literal that holds a word: two letters in a row.
final _word = RegExp(r'\p{L}{2,}', unicode: true);

/// Interpolations, which hold code rather than words.
final _interpolation = RegExp(r'\$\{[^}]*\}|\$\w+');

/// English typed straight into widgets in the Dart files under [folders]
/// (paths relative to [root]), skipping generated code. [allowed] lists,
/// by file path relative to [root], literals that aren't words to
/// translate, such as a language's own name. Keep it short, with a reason.
List<String> typedEnglish(
  Directory root,
  List<String> folders, {
  Map<String, Set<String>> allowed = const {},
}) {
  final found = <String>[];
  for (final folder in folders) {
    final directory = Directory('${root.path}/$folder');
    if (!directory.existsSync()) continue;
    final files =
        directory
            .listSync(recursive: true)
            .whereType<File>()
            .where(
              (file) =>
                  file.path.endsWith('.dart') &&
                  !_slashes(file.path).contains('/generated/'),
            )
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));
    for (final file in files) {
      final path = _relative(root, file);
      final skip = allowed[path] ?? const <String>{};
      final source = file.readAsStringSync();
      final lines = const LineSplitter().convert(source);
      for (final match in _userFacing.allMatches(source)) {
        final literal = match.group(2) ?? '';
        final words = literal.replaceAll(_interpolation, '');
        if (!_word.hasMatch(words) || skip.contains(literal)) continue;
        final line = '\n'.allMatches(source.substring(0, match.start)).length;
        if (lines[line].trimLeft().startsWith('//')) continue;
        found.add('$path:${line + 1}: "$literal"');
      }
    }
  }
  return found;
}

/// Problems in the ARB folders [folders] (paths relative to [root]), each
/// holding one package's `<name>_<language>.arb` files:
///
/// - a package that lacks one of [FluffyL10n.languages], or has another
///   than those or the [more] its folder may have;
/// - a translation missing a key or a placeholder English has, keeping a
///   key English no longer has, or not saying who translated it
///   (`@@x-translation`);
/// - a `count` placeholder outside a plural.
List<String> arbProblems(
  Directory root,
  List<String> folders, {
  Map<String, Set<String>> more = const {},
}) {
  final problems = <String>[];
  final wanted = {for (final language in FluffyL10n.languages) language.tag};
  for (final folder in folders) {
    final directory = Directory('${root.path}/$folder');
    if (!directory.existsSync()) {
      problems.add('$folder: no such folder');
      continue;
    }
    final files = {
      for (final file in directory.listSync().whereType<File>())
        if (file.path.endsWith('.arb')) _language(file): file,
    };
    final languages = files.keys.toSet();
    for (final missing in wanted.difference(languages)) {
      problems.add('$folder: no $missing translation');
    }
    for (final extra in languages.difference({...wanted, ...?more[folder]})) {
      problems.add('$folder: $extra is not one of FluffyL10n.languages');
    }
    final englishFile = files['en'];
    if (englishFile == null) continue;
    final english = _arb(englishFile);
    problems.addAll(_countsArePlurals(folder, english));
    for (final MapEntry(key: language, value: file) in files.entries) {
      if (language == 'en') continue;
      final name = '$folder/${file.uri.pathSegments.last}';
      problems.addAll(_translationProblems(name, english, _arb(file)));
    }
  }
  return problems;
}

Iterable<String> _translationProblems(
  String name,
  Map<String, Object?> english,
  Map<String, Object?> translated,
) sync* {
  if (!translated.containsKey('@@x-translation')) {
    yield '$name: no @@x-translation line saying who translated it';
  }
  for (final MapEntry(:key, :value) in english.entries) {
    if (key.startsWith('@') || value is! String) continue;
    final other = translated[key];
    if (other is! String) {
      yield '$name: missing $key';
      continue;
    }
    for (final placeholder in _placeholders(english, key)) {
      if (value.contains('{$placeholder') && !other.contains('{$placeholder')) {
        yield '$name: $key lacks {$placeholder}';
      }
    }
  }
  for (final key in translated.keys) {
    if (!key.startsWith('@') && !english.containsKey(key)) {
      yield '$name: $key is not in English any more';
    }
  }
}

Iterable<String> _countsArePlurals(
  String folder,
  Map<String, Object?> english,
) sync* {
  for (final MapEntry(:key, :value) in english.entries) {
    if (key.startsWith('@') || value is! String) continue;
    final counts = _placeholders(english, key).contains('count');
    if (counts && !value.contains('{count, plural,')) {
      yield '$folder: $key has a {count} outside a plural';
    }
  }
}

Set<String> _placeholders(Map<String, Object?> arb, String key) =>
    switch (arb['@$key']) {
      {'placeholders': final Map<Object?, Object?> placeholders} => {
        for (final name in placeholders.keys) '$name',
      },
      _ => const {},
    };

Map<String, Object?> _arb(File file) =>
    (jsonDecode(file.readAsStringSync()) as Map).cast<String, Object?>();

/// The language of `<catalog>_<language>.arb`, such as `vi`, or `zh_Hant`
/// with a script.
String _language(File file) {
  final name = file.uri.pathSegments.last.replaceAll('.arb', '');
  final tag = RegExp(r'_([a-z]{2,3}(?:_[A-Z][a-z]{3})?(?:_[A-Z]{2})?)$');
  return tag.firstMatch(name)?.group(1) ?? name;
}

String _slashes(String path) => path.replaceAll(r'\', '/');

String _relative(Directory root, File file) {
  final base = _slashes(root.absolute.path).replaceAll(RegExp(r'/+$'), '');
  return _slashes(file.absolute.path).replaceFirst('$base/', '');
}
