import 'package:flutter/widgets.dart';

/// A language the desktop ships.
@immutable
class Language {
  const Language(this.tag, this.name);

  /// The language's tag, such as `vi`: what the `language` preference
  /// stores.
  final String tag;

  /// The language's name in itself, as the language picker shows it.
  final String name;

  Locale get locale => Locale(tag);

  @override
  bool operator ==(Object other) => other is Language && other.tag == tag;

  @override
  int get hashCode => tag.hashCode;
}
