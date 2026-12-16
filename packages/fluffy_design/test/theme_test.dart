import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('host brightness is independent', () {
    expect(const DesktopStyle().theme.brightness, Brightness.dark);
    expect(const DesktopStyle(dark: false).theme.brightness, Brightness.light);
  });
}
