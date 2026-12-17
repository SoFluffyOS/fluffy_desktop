import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:playground/files.dart';

void main() {
  test('sample paths read and resolve both ways', () async {
    final files = SampleFiles.local();
    expect(files.can(FileCapability.paths), isTrue);
    expect(files.pathOf(files.root), '/');
    final seaside = await files.resolve('/Trips/Seaside/');
    expect(seaside, isNotNull);
    expect(files.pathOf(seaside!), '/Trips/Seaside');
    expect((await files.stat(seaside)).name, 'Seaside');
    expect(await files.resolve('/Trips/Nowhere'), isNull);
    expect(await files.resolve('/'), files.root);
  });
}
