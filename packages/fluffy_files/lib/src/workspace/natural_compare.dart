/// Compares names without case, with runs of digits compared as numbers.
int naturalCompare(String a, String b) =>
    naturalLower(a.toLowerCase(), b.toLowerCase(), a, b);

bool _digit(int c) => c >= 48 && c <= 57;

int naturalLower(String x, String y, String a, String b) {
  var i = 0;
  var j = 0;
  while (i < x.length && j < y.length) {
    final cx = x.codeUnitAt(i);
    final cy = y.codeUnitAt(j);
    if (_digit(cx) && _digit(cy)) {
      // Numbers of any length compare by value: without leading zeros, a
      // longer run is larger, and runs of one length compare digit by digit.
      while (i < x.length - 1 &&
          x.codeUnitAt(i) == 48 &&
          _digit(x.codeUnitAt(i + 1))) {
        i++;
      }
      while (j < y.length - 1 &&
          y.codeUnitAt(j) == 48 &&
          _digit(y.codeUnitAt(j + 1))) {
        j++;
      }
      var ei = i;
      var ej = j;
      while (ei < x.length && _digit(x.codeUnitAt(ei))) {
        ei++;
      }
      while (ej < y.length && _digit(y.codeUnitAt(ej))) {
        ej++;
      }
      final length = (ei - i).compareTo(ej - j);
      if (length != 0) return length;
      for (var k = 0; k < ei - i; k++) {
        final order = x.codeUnitAt(i + k).compareTo(y.codeUnitAt(j + k));
        if (order != 0) return order;
      }
      i = ei;
      j = ej;
      continue;
    }
    if (cx != cy) return cx.compareTo(cy);
    i++;
    j++;
  }
  final rest = (x.length - i).compareTo(y.length - j);
  return rest != 0 ? rest : a.compareTo(b);
}
