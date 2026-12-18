import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late MemoryNotifications notifications;
  setUp(() => notifications = MemoryNotifications());
  tearDown(() => notifications.dispose());

  /// The notification panel in a host whose own language is [locale], as
  /// Ferret is in any of its 18.
  Future<void> show(WidgetTester t, Locale locale) async {
    await t.pumpWidget(
      DesktopApp(
        home: Builder(
          builder: (context) => Localizations.override(
            context: context,
            locale: locale,
            delegates: [
              FluffyL10n.delegate,
              ...shellLocalizationsDelegates,
              FluffyL10n.fallback(DesignLocalizations.delegate),
            ],
            child: NotificationPanel(
              notifications: notifications,
              appIcon: (app, size) => SizedBox.square(dimension: size),
              onOpen: (_) {},
              onClose: () {},
            ),
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  for (final locale in const [
    Locale('de'),
    Locale('ja'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    Locale('vi'),
  ]) {
    testWidgets('the shell speaks ${locale.toLanguageTag()} in a host that '
        'does, in widgets and outside them', (t) async {
      final english = lookupShellLocalizations(const Locale('en'));
      final own = lookupShellLocalizations(locale);
      expect(own.notificationsEmpty, isNot(english.notificationsEmpty));
      await show(t, locale);
      expect(find.text(own.notificationsEmpty), findsOneWidget);
      expect(FluffyL10n.app, locale);
      expect(shellL10n().notificationsEmpty, own.notificationsEmpty);
    });
  }

  testWidgets('a language the shell lacks shows English', (t) async {
    await show(t, const Locale('sw'));
    expect(
      find.text(
        lookupShellLocalizations(const Locale('en')).notificationsEmpty,
      ),
      findsOneWidget,
    );
  });

  test('every language Ferret ships has the shell\'s strings', () {
    const ferret = [
      'de', 'en', 'es', 'fr', 'id', 'it', 'ja', 'ko', 'nl', //
      'pl', 'pt', 'ru', 'th', 'tr', 'uk', 'vi', 'zh',
    ];
    for (final tag in ferret) {
      expect(
        ShellLocalizations.delegate.isSupported(Locale(tag)),
        isTrue,
        reason: tag,
      );
      expect(
        DesignLocalizations.delegate.isSupported(Locale(tag)),
        isTrue,
        reason: tag,
      );
    }
  });
}
