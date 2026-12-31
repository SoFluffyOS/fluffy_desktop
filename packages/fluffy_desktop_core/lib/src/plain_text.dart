/// [text] in lower case and without accents, to compare what somebody typed
/// with a name: "dep lao" finds "Dép Lào". Letters that aren't Latin stay as
/// they are.
String plainText(String text) {
  final lower = text.toLowerCase();
  // Most names have none.
  if (lower.codeUnits.every((unit) => unit < 0x80)) return lower;
  final plain = StringBuffer();
  for (final rune in lower.runes) {
    // An accent of its own after its letter, as file names from a Mac have.
    if (rune >= 0x300 && rune <= 0x36f) continue;
    if (_plain[rune] case final letter?) {
      plain.write(letter);
    } else {
      plain.writeCharCode(rune);
    }
  }
  return plain.toString();
}

final _plain = {
  for (final MapEntry(:key, :value) in _accented.entries)
    for (final rune in value.runes) rune: key,
};

/// Every Latin letter with an accent, by the letter without it.
const _accented = {
  'a': 'àáâãäåāăąǎǟǡǻȁȃȧḁạảấầẩẫậắằẳẵặ',
  'b': 'ḃḅḇ',
  'c': 'çćĉċčḉ',
  'd': 'ďđḋḍḏḑḓ',
  'e': 'èéêëēĕėęěȅȇȩḕḗḙḛḝẹẻẽếềểễệ',
  'f': 'ḟ',
  'g': 'ĝğġģǧǵḡ',
  'h': 'ĥħȟḣḥḧḩḫẖ',
  'i': 'ìíîïĩīĭįıǐȉȋḭḯỉị',
  'j': 'ĵǰ',
  'k': 'ķǩḱḳḵ',
  'l': 'ĺļľłḷḹḻḽ',
  'm': 'ḿṁṃ',
  'n': 'ñńņňǹṅṇṉṋ',
  'o': 'òóôõöøōŏőơǒǫǭȍȏȫȭȯȱṍṏṑṓọỏốồổỗộớờởỡợ',
  'p': 'ṕṗ',
  'r': 'ŕŗřȑȓṙṛṝṟ',
  's': 'śŝşšșṡṣṥṧṩ',
  't': 'ţťŧțṫṭṯṱẗ',
  'u': 'ùúûüũūŭůűųưǔǖǘǚǜȕȗṳṵṷṹṻụủứừửữự',
  'v': 'ṽṿ',
  'w': 'ŵẁẃẅẇẉẘ',
  'x': 'ẋẍ',
  'y': 'ýÿŷȳẏẙỳỵỷỹ',
  'z': 'źżžẑẓẕ',
};
