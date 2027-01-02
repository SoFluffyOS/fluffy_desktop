import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:test/test.dart';

void main() {
  test('a name tells how an archive is packed and what comes out', () {
    for (final (name, packing, out) in [
      ('Photos.zip', Packing.zip, 'Photos'),
      ('Photos.ZIP', Packing.zip, 'Photos'),
      ('Mod 1.2.7z', Packing.sevenZip, 'Mod 1.2'),
      ('node-v22.1.tar.xz', Packing.tar, 'node-v22.1'),
      ('tool.tar.gz', Packing.tar, 'tool'),
      ('tool.tgz', Packing.tar, 'tool'),
      ('tool.tbz2', Packing.tar, 'tool'),
      ('tool.tar', Packing.tar, 'tool'),
      ('syslog.2.gz', Packing.one, 'syslog.2'),
      ('disk.img.xz', Packing.one, 'disk.img'),
    ]) {
      expect(packingOf(name), packing, reason: name);
      expect(unpackedName(name), out, reason: name);
    }
    for (final name in ['.gz', '.zip', 'zip', 'a.txt', 'a.rar', 'a.gz.txt']) {
      expect(packingOf(name), isNull, reason: name);
      expect(unpackedName(name), isNull, reason: name);
    }
  });
}
