import 'dart:typed_data';

/// Takes bytes in order. It doesn't keep the list it gets.
abstract interface class ByteTaker {
  void add(Uint8List piece);

  /// Nothing more comes.
  void close();
}

/// Undoes one change that makes data pack better.
abstract interface class CodeChange {
  /// Changes [bytes] back, which start [at] bytes into the data. Returns how
  /// many at the front are done: the rest need what comes after them.
  int undo(Uint8List bytes, int at);
}

/// Changes what it's given back with a [CodeChange] and passes it on.
class CodeFilter implements ByteTaker {
  CodeFilter(this._change, this._to);

  final CodeChange _change;
  final ByteTaker _to;
  var _rest = Uint8List(0);
  int _at = 0;

  @override
  void add(Uint8List piece) {
    final bytes = Uint8List(_rest.length + piece.length)
      ..setAll(0, _rest)
      ..setAll(_rest.length, piece);
    final done = _change.undo(bytes, _at);
    _at += done;
    _rest = bytes.sublist(done);
    if (done > 0) _to.add(Uint8List.sublistView(bytes, 0, done));
  }

  @override
  void close() {
    if (_rest.isNotEmpty) _to.add(_rest);
  }
}

// In a program, a jump says how far it goes, so two jumps to the same place
// look different. Packed, they say where to. These follow the decoders of XZ
// Embedded: https://github.com/tukaani-project/xz-embedded

/// Jumps and calls in programs for Intel and AMD processors.
class X86Code implements CodeChange {
  int _before = 0;

  static const _bytes = [0, 1, 2, 2, 3, 3, 3, 3];
  static const _allowed = [true, true, true, false, true, false, false, false];

  static bool _edge(int byte) => byte == 0 || byte == 0xff;

  @override
  int undo(Uint8List bytes, int at) {
    if (bytes.length < 5) return 0;
    final data = ByteData.sublistView(bytes);
    final end = bytes.length - 4;
    var last = -1;
    var mask = _before;
    var i = 0;
    for (; i < end; i++) {
      if (bytes[i] & 0xfe != 0xe8) continue;
      final since = i - last;
      last = i;
      if (since > 3) {
        mask = 0;
      } else {
        mask = mask << since - 1 & 7;
        if (mask != 0 &&
            (!_allowed[mask] || _edge(bytes[i + 4 - _bytes[mask]]))) {
          mask = mask << 1 | 1;
          continue;
        }
      }
      if (!_edge(bytes[i + 4])) {
        mask = mask << 1 | 1;
        continue;
      }
      var from = data.getUint32(i + 1, Endian.little);
      int to;
      for (;;) {
        to = from - (at + i + 5) & 0xffffffff;
        if (mask == 0) break;
        final bits = _bytes[mask] * 8;
        if (!_edge(to >> 24 - bits & 0xff)) break;
        from = to ^ (1 << 32 - bits) - 1;
      }
      to &= 0x01ffffff;
      if (to & 0x01000000 != 0) to |= 0xff000000;
      data.setUint32(i + 1, to, Endian.little);
      i += 4;
    }
    final since = i - last;
    _before = since > 3 ? 0 : mask << since - 1;
    return i;
  }
}

/// Calls and addresses in programs for 64-bit ARM processors.
class Arm64Code implements CodeChange {
  @override
  int undo(Uint8List bytes, int at) {
    final data = ByteData.sublistView(bytes);
    final end = bytes.length & ~3;
    for (var i = 0; i < end; i += 4) {
      final code = data.getUint32(i, Endian.little);
      if (code >> 26 == 0x25) {
        final to = code - (at + i >> 2);
        data.setUint32(i, 0x94000000 | to & 0x03ffffff, Endian.little);
      } else if (code & 0x9f000000 == 0x90000000) {
        var to = code >> 29 & 3 | code >> 3 & 0x1ffffc;
        if (to + 0x020000 & 0x1c0000 != 0) continue;
        to -= at + i >> 12;
        data.setUint32(
          i,
          code & 0x9000001f |
              (to & 3) << 29 |
              (to & 0x03fffc) << 3 |
              (to & 0x020000 != 0 ? 0xe00000 : 0),
          Endian.little,
        );
      }
    }
    return end;
  }
}

/// Bytes kept as the difference to the one [_distance] before, for sound and
/// pictures.
class DeltaCode implements CodeChange {
  DeltaCode(this._distance);

  final int _distance;
  final _last = Uint8List(256);

  @override
  int undo(Uint8List bytes, int at) {
    for (var i = 0; i < bytes.length; i++) {
      final slot = (at + i) % _distance;
      bytes[i] = _last[slot] += bytes[i];
    }
    return bytes.length;
  }
}

/// Puts programs for Intel and AMD processors back together whose jumps and
/// calls were packed apart from the rest, as 7-Zip's strongest setting does
/// (BCJ2). It takes the rest.
/// https://github.com/ip7z/7zip/blob/main/C/Bcj2.c
class JoinedX86Code implements ByteTaker {
  JoinedX86Code({
    required Uint8List calls,
    required Uint8List jumps,
    required this._which,
    required this._size,
    required this._to,
  }) : _calls = ByteData.sublistView(calls),
       _jumps = ByteData.sublistView(jumps) {
    for (_at = 0; _at < 5; _at++) {
      _code = (_code << 8 | _which[_at]) & 0xffffffff;
    }
  }

  final ByteData _calls, _jumps;

  /// Says, packed bit by bit, which of the jumps were taken out.
  final Uint8List _which;
  final int _size;
  final ByteTaker _to;

  final _odds = Uint16List(258)..fillRange(0, 258, 1024);
  int _code = 0, _range = 0xffffffff, _at = 0;
  int _call = 0, _jump = 0, _written = 0, _before = 0;

  /// Whether the next jump was taken out, going by how often ones like it were.
  bool _taken(int kind) {
    if (_range < 1 << 24) {
      _range = _range << 8 & 0xffffffff;
      _code = (_code << 8 | _which[_at++]) & 0xffffffff;
    }
    final odds = _odds[kind];
    final bound = (_range >> 11) * odds;
    if (_code < bound) {
      _range = bound;
      _odds[kind] += 2048 - odds >> 5;
      return false;
    }
    _range -= bound;
    _code -= bound;
    _odds[kind] -= odds >> 5;
    return true;
  }

  @override
  void add(Uint8List piece) {
    // Each byte can bring four more.
    final out = Uint8List(piece.length * 5);
    final data = ByteData.sublistView(out);
    var end = 0;
    for (final byte in piece) {
      out[end++] = byte;
      final before = _before;
      _before = byte;
      final call = byte == 0xe8;
      final jump = byte == 0xe9;
      final branch = before == 0x0f && byte & 0xf0 == 0x80;
      if (!call && !jump && !branch) continue;
      final left = _size - _written - end;
      if (left <= 0) continue;
      final kind = switch (byte) {
        0xe8 => before,
        0xe9 => 256,
        _ => 257,
      };
      if (!_taken(kind)) continue;
      final int from;
      if (call) {
        from = _calls.getUint32(_call);
        _call += 4;
      } else {
        from = _jumps.getUint32(_jump);
        _jump += 4;
      }
      final to = from - (_written + end + 4) & 0xffffffff;
      data.setUint32(end, to, Endian.little);
      end += left < 4 ? left : 4;
      _before = to >> 24;
    }
    _written += end;
    _to.add(Uint8List.sublistView(out, 0, end));
  }

  @override
  void close() {}
}
