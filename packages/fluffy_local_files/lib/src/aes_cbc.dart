import 'dart:typed_data';

/// Undoes AES in CBC mode, as 7z files use it. The packages at hand only go
/// the other way, or need far more with them.
/// https://csrc.nist.gov/pubs/fips/197/final
class AesCbc {
  AesCbc(Uint8List key) : _keys = _expand(key), _rounds = key.length ~/ 4 + 6;

  final Uint32List _keys;
  final int _rounds;

  static final _box = Uint8List(256);
  static final _back = Uint8List(256);

  /// What one byte turns into on the way back, in each of the four places.
  static final List<Uint32List> _mix = () {
    // Every byte but 0 is a power of 3, and its inverse the one as far from
    // the other end.
    var p = 1, q = 1;
    do {
      p = p ^ _twice(p);
      q ^= q << 1;
      q ^= q << 2;
      q = (q ^ q << 4) & 0xff;
      if (q & 0x80 != 0) q ^= 0x09;
      int turned(int by) => (q << by | q >> 8 - by) & 0xff;
      _box[p] = q ^ turned(1) ^ turned(2) ^ turned(3) ^ turned(4) ^ 0x63;
    } while (p != 1);
    _box[0] = 0x63;
    for (var i = 0; i < 256; i++) {
      _back[_box[i]] = i;
    }
    final mix = [for (var i = 0; i < 4; i++) Uint32List(256)];
    for (var i = 0; i < 256; i++) {
      var word = _unmixed(_back[i]);
      for (final table in mix) {
        table[i] = word;
        word = word >> 8 | (word & 0xff) << 24;
      }
    }
    return mix;
  }();

  static int _twice(int x) => (x << 1 ^ (x & 0x80 != 0 ? 0x1b : 0)) & 0xff;

  /// [x] times 14, 9, 13 and 11.
  static int _unmixed(int x) {
    final x2 = _twice(x), x4 = _twice(x2), x8 = _twice(x4);
    return (x8 ^ x4 ^ x2) << 24 |
        (x8 ^ x) << 16 |
        (x8 ^ x4 ^ x) << 8 |
        x8 ^ x2 ^ x;
  }

  static int _boxed(int word) =>
      _box[word >> 24] << 24 |
      _box[word >> 16 & 0xff] << 16 |
      _box[word >> 8 & 0xff] << 8 |
      _box[word & 0xff];

  /// The key of each round, in the order of the way back.
  static Uint32List _expand(Uint8List key) {
    final mix = _mix;
    final length = key.length ~/ 4;
    final rounds = length + 6;
    final words = Uint32List((rounds + 1) * 4);
    final data = ByteData.sublistView(key);
    for (var i = 0; i < length; i++) {
      words[i] = data.getUint32(i * 4);
    }
    var turn = 1;
    for (var i = length; i < words.length; i++) {
      var word = words[i - 1];
      if (i % length == 0) {
        word = _boxed((word << 8 | word >> 24) & 0xffffffff) ^ turn << 24;
        turn = _twice(turn);
      } else if (length > 6 && i % length == 4) {
        word = _boxed(word);
      }
      words[i] = words[i - length] ^ word;
    }
    final back = Uint32List(words.length);
    for (var round = 0; round <= rounds; round++) {
      for (var i = 0; i < 4; i++) {
        final word = words[(rounds - round) * 4 + i];
        back[round * 4 + i] = round == 0 || round == rounds
            ? word
            : mix[0][_box[word >> 24]] ^
                  mix[1][_box[word >> 16 & 0xff]] ^
                  mix[2][_box[word >> 8 & 0xff]] ^
                  mix[3][_box[word & 0xff]];
      }
    }
    return back;
  }

  /// Opens [bytes], whole blocks of 16, in place. The first was mixed with
  /// [before]: each other one with the locked block in front of it.
  void open(Uint8List bytes, Uint8List before) {
    final data = ByteData.sublistView(bytes);
    final start = ByteData.sublistView(before);
    final keys = _keys;
    final [m0, m1, m2, m3] = _mix;
    final back = _back;
    var p0 = start.getUint32(0), p1 = start.getUint32(4);
    var p2 = start.getUint32(8), p3 = start.getUint32(12);
    for (var at = 0; at + 16 <= bytes.length; at += 16) {
      final c0 = data.getUint32(at), c1 = data.getUint32(at + 4);
      final c2 = data.getUint32(at + 8), c3 = data.getUint32(at + 12);
      var a = c0 ^ keys[0], b = c1 ^ keys[1];
      var c = c2 ^ keys[2], d = c3 ^ keys[3];
      var k = 4;
      for (var round = 1; round < _rounds; round++, k += 4) {
        final a1 =
            m0[a >> 24] ^
            m1[d >> 16 & 0xff] ^
            m2[c >> 8 & 0xff] ^
            m3[b & 0xff] ^
            keys[k];
        final b1 =
            m0[b >> 24] ^
            m1[a >> 16 & 0xff] ^
            m2[d >> 8 & 0xff] ^
            m3[c & 0xff] ^
            keys[k + 1];
        final c1 =
            m0[c >> 24] ^
            m1[b >> 16 & 0xff] ^
            m2[a >> 8 & 0xff] ^
            m3[d & 0xff] ^
            keys[k + 2];
        d =
            m0[d >> 24] ^
            m1[c >> 16 & 0xff] ^
            m2[b >> 8 & 0xff] ^
            m3[a & 0xff] ^
            keys[k + 3];
        a = a1;
        b = b1;
        c = c1;
      }
      int last(int w, int x, int y, int z, int key) =>
          (back[w >> 24] << 24 |
              back[x >> 16 & 0xff] << 16 |
              back[y >> 8 & 0xff] << 8 |
              back[z & 0xff]) ^
          key;
      data
        ..setUint32(at, last(a, d, c, b, keys[k]) ^ p0)
        ..setUint32(at + 4, last(b, a, d, c, keys[k + 1]) ^ p1)
        ..setUint32(at + 8, last(c, b, a, d, keys[k + 2]) ^ p2)
        ..setUint32(at + 12, last(d, c, b, a, keys[k + 3]) ^ p3);
      p0 = c0;
      p1 = c1;
      p2 = c2;
      p3 = c3;
    }
  }
}
