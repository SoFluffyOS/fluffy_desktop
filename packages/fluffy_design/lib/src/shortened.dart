import 'package:flutter/widgets.dart';

/// [text], or its start and "…" when it is longer than [most] UTF-16 units.
///
/// Cuts between letters, never inside one: Flutter shows no text at all
/// that holds half an emoji.
String shortened(String text, int most) {
  if (text.length <= most) return text;
  final cut = CharacterRange.at(text, most - 1).stringBeforeLength;
  return '${text.substring(0, cut)}…';
}
