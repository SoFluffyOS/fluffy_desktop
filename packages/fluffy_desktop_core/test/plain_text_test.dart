import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:test/test.dart';

void main() {
  test('text is compared in lower case and without accents', () {
    expect(plainText('Dép Lào'), 'dep lao');
    expect(plainText('ĐƯỜNG Nguyễn Huệ'), 'duong nguyen hue');
    expect(plainText('Crème brûlée, Łódź, Søren'), 'creme brulee, lodz, soren');
    // A file from a Mac has the accent after its letter.
    expect(plainText('Ghi chu\u0301'), 'ghi chu');
    expect(plainText('Read me.TXT'), 'read me.txt');
  });

  test('letters that are not Latin stay', () {
    expect(plainText('설정 設定 Настройки 😀'), '설정 設定 настройки 😀');
  });
}
