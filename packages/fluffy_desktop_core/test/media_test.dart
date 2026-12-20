import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:test/test.dart';

void main() {
  final at = DateTime(2026, 12, 20, 9);

  DesktopMedia song({required bool playing, Duration? position}) =>
      DesktopMedia(
        app: const AppId('music'),
        title: 'Song',
        playing: playing,
        position: position,
        positionAt: at,
        duration: const Duration(minutes: 3),
        commands: const {MediaCommand.pause, MediaCommand.next},
      );

  test('the position moves on while playing, up to the duration', () {
    final playing = song(playing: true, position: const Duration(minutes: 1));
    expect(
      playing.positionNow(at.add(const Duration(seconds: 30))),
      const Duration(minutes: 1, seconds: 30),
    );
    expect(
      playing.positionNow(at.add(const Duration(hours: 1))),
      const Duration(minutes: 3),
    );
    expect(
      playing.positionNow(at.subtract(const Duration(seconds: 5))),
      const Duration(minutes: 1),
      reason: 'a time before the report keeps the reported position',
    );
  });

  test('a paused or unknown position stays put', () {
    final paused = song(playing: false, position: const Duration(minutes: 1));
    expect(
      paused.positionNow(at.add(const Duration(minutes: 1))),
      const Duration(minutes: 1),
    );
    expect(song(playing: true).positionNow(at), isNull);
  });

  test('commands are what the player said it can do', () {
    final media = song(playing: true);
    expect(media.can(MediaCommand.pause), isTrue);
    expect(media.can(MediaCommand.previous), isFalse);
    expect(() => media.commands.add(MediaCommand.seek), throwsUnsupportedError);
  });

  test('progress is a fraction from 0 to 1, or none when its end is '
      'unknown', () {
    expect(const NotificationProgress(current: 25, max: 100).fraction, .25);
    expect(const NotificationProgress(current: 150, max: 100).fraction, 1);
    expect(const NotificationProgress(current: -1, max: 100).fraction, 0);
    const unknown = NotificationProgress.indeterminate();
    expect(unknown.indeterminate, isTrue);
    expect(unknown.fraction, isNull);
    expect(
      const NotificationProgress(current: 1, max: 2),
      const NotificationProgress(current: 1, max: 2),
    );
  });

  test('a notification is news unless it says it is ongoing', () {
    final news = DesktopNotification(
      id: const NotificationId('1'),
      app: const AppId('chat'),
      time: at,
      lines: [(title: 'Linh', body: 'Hi')],
    );
    expect(news.ongoing, isFalse);
    expect(news.progress, isNull);
  });
}
