import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'shell_localizations_de.dart';
import 'shell_localizations_en.dart';
import 'shell_localizations_es.dart';
import 'shell_localizations_fr.dart';
import 'shell_localizations_id.dart';
import 'shell_localizations_it.dart';
import 'shell_localizations_ja.dart';
import 'shell_localizations_ko.dart';
import 'shell_localizations_nl.dart';
import 'shell_localizations_pl.dart';
import 'shell_localizations_pt.dart';
import 'shell_localizations_ru.dart';
import 'shell_localizations_th.dart';
import 'shell_localizations_tr.dart';
import 'shell_localizations_uk.dart';
import 'shell_localizations_vi.dart';
import 'shell_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of ShellLocalizations
/// returned by `ShellLocalizations.of(context)`.
///
/// Applications need to include `ShellLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/shell_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: ShellLocalizations.localizationsDelegates,
///   supportedLocales: ShellLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the ShellLocalizations.supportedLocales
/// property.
abstract class ShellLocalizations {
  ShellLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static ShellLocalizations of(BuildContext context) {
    return Localizations.of<ShellLocalizations>(context, ShellLocalizations)!;
  }

  static const LocalizationsDelegate<ShellLocalizations> delegate =
      _ShellLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// Read by a screen reader for the dimmed area around the window switcher, which cancels switching when tapped
  ///
  /// In en, this message translates to:
  /// **'Cancel switching'**
  String get switcherCancel;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsClose.
  ///
  /// In en, this message translates to:
  /// **'Close notifications'**
  String get notificationsClose;

  /// Removes every notification
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get notificationsClearAll;

  /// No description provided for @notificationsOpenHere.
  ///
  /// In en, this message translates to:
  /// **'Select a notification to open its app here'**
  String get notificationsOpenHere;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get notificationsEmpty;

  /// No description provided for @notificationsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'New ones appear here.'**
  String get notificationsEmptyHint;

  /// Removes one notification
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get notificationDismiss;

  /// Text field for replying to a message notification
  ///
  /// In en, this message translates to:
  /// **'Reply to {app}'**
  String notificationReplyTo(String app);

  /// Sends a reply (verb)
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get notificationSend;

  /// No description provided for @doNotDisturb.
  ///
  /// In en, this message translates to:
  /// **'Do Not Disturb'**
  String get doNotDisturb;

  /// Do Not Disturb is on for another device
  ///
  /// In en, this message translates to:
  /// **'Silencing {device}'**
  String doNotDisturbSilencing(String device);

  /// Do Not Disturb is on
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get doNotDisturbOn;

  /// Do Not Disturb is off for another device
  ///
  /// In en, this message translates to:
  /// **'Off on {device}'**
  String doNotDisturbOffOn(String device);

  /// Do Not Disturb is off
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get doNotDisturbOff;

  /// No description provided for @battery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get battery;

  /// Battery charge in percent
  ///
  /// In en, this message translates to:
  /// **'{level} %'**
  String batteryLevel(int level);

  /// The device runs on its battery, not plugged in
  ///
  /// In en, this message translates to:
  /// **'On battery'**
  String get batteryOnBattery;

  /// No description provided for @batteryCharging.
  ///
  /// In en, this message translates to:
  /// **'Charging'**
  String get batteryCharging;

  /// No description provided for @batteryChargingUsb.
  ///
  /// In en, this message translates to:
  /// **'Charging over USB'**
  String get batteryChargingUsb;

  /// No description provided for @batteryChargingWireless.
  ///
  /// In en, this message translates to:
  /// **'Charging wirelessly'**
  String get batteryChargingWireless;

  /// A notification arrived less than a minute ago; shown small beside it
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get notificationAgeNow;

  /// How long ago a notification arrived, short
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 min} other{{count} min}}'**
  String notificationAgeMinutes(int count);

  /// How long ago a notification arrived, short
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 h} other{{count} h}}'**
  String notificationAgeHours(int count);

  /// A notification arrived yesterday
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get notificationAgeYesterday;

  /// How long ago a notification arrived, in days, short
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 d} other{{count} d}}'**
  String notificationAgeDays(int count);

  /// A reply to a notification failed to send
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send. Try again.'**
  String get notificationSendFailed;

  /// No description provided for @launcherSearch.
  ///
  /// In en, this message translates to:
  /// **'Search apps'**
  String get launcherSearch;

  /// No description provided for @launcherPinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned to dock'**
  String get launcherPinned;

  /// No description provided for @launcherNotPinned.
  ///
  /// In en, this message translates to:
  /// **'Not pinned'**
  String get launcherNotPinned;

  /// Heading: windows that are open now (adjective)
  ///
  /// In en, this message translates to:
  /// **'Open windows'**
  String get launcherOpenWindows;

  /// Heading: apps used lately
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get launcherRecent;

  /// No description provided for @launcherNoApps.
  ///
  /// In en, this message translates to:
  /// **'No apps available'**
  String get launcherNoApps;

  /// No description provided for @launcherNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching apps'**
  String get launcherNoMatches;

  /// No description provided for @launcherAllApps.
  ///
  /// In en, this message translates to:
  /// **'All apps'**
  String get launcherAllApps;

  /// No description provided for @launcherResults.
  ///
  /// In en, this message translates to:
  /// **'Search results'**
  String get launcherResults;

  /// Keyboard hint at the launcher's foot; Enter and Esc are key names
  ///
  /// In en, this message translates to:
  /// **'Enter to open   ·   Esc to close'**
  String get launcherKeys;

  /// No description provided for @launcherAppCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app} other{{count} apps}}'**
  String launcherAppCount(int count);

  /// Screen reader hint on a dock icon whose app has no window
  ///
  /// In en, this message translates to:
  /// **'Launch'**
  String get appLaunch;

  /// Screen reader name of a dock icon for an app with no window
  ///
  /// In en, this message translates to:
  /// **'Open {app}'**
  String appOpenNamed(String app);

  /// An app and the number of one of its windows, when it has several
  ///
  /// In en, this message translates to:
  /// **'{app} · {number}'**
  String windowNumbered(String app, int number);

  /// Screen reader hint: bring this window to the front
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get windowActivate;

  /// Bring a minimized or maximized window back to its size
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get windowRestore;

  /// No description provided for @windowMinimize.
  ///
  /// In en, this message translates to:
  /// **'Minimize'**
  String get windowMinimize;

  /// Tooltip of the dock button that opens the list of apps
  ///
  /// In en, this message translates to:
  /// **'Launcher'**
  String get dockLauncher;

  /// A tooltip: a button's name and the keys that press it, such as Launcher (Ctrl+Shift+L)
  ///
  /// In en, this message translates to:
  /// **'{name} ({keys})'**
  String withKeys(String name, String keys);

  /// No description provided for @dockHide.
  ///
  /// In en, this message translates to:
  /// **'Hide dock'**
  String get dockHide;

  /// Name of the dock's bell with unread notifications
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Notifications, 1 new} other{Notifications, {count} new}}'**
  String notificationsNew(int count);

  /// For screen readers: charge, then what the battery is doing, such as charging
  ///
  /// In en, this message translates to:
  /// **'Battery {level} %, {state}'**
  String batteryLabel(int level, String state);

  /// Under an app's newest notification, a button that shows the app's others, stacked behind it
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more from {app}} other{{count} more from {app}}}'**
  String notificationsMoreFrom(int count, String app);

  /// Under an app's notifications, shown all, a button that stacks them behind the newest again
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get notificationsShowLess;

  /// Heading over live notifications in the panel, such as a download, directions or a call
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get notificationsOngoing;

  /// Name of the media control card that shows what plays
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get mediaNowPlaying;

  /// Button of the media control: start playing (a verb)
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get mediaPlay;

  /// Button of the media control: pause playing (a verb)
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get mediaPause;

  /// Button of the media control: skip to the next track
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get mediaNext;

  /// Button of the media control: go back to the previous track
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get mediaPrevious;

  /// How far a track has played, read by a screen reader
  ///
  /// In en, this message translates to:
  /// **'{position} of {duration}'**
  String mediaPosition(String position, String duration);

  /// Name of the media control's position line, which can be pressed to seek
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get mediaPositionLabel;

  /// How far a download or other work has come, read by a screen reader
  ///
  /// In en, this message translates to:
  /// **'{percent}% done'**
  String notificationProgress(int percent);

  /// A download or other work under way whose end isn't known, read by a screen reader
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get notificationInProgress;

  /// Shown in the media control when the player gives no title
  ///
  /// In en, this message translates to:
  /// **'Unknown title'**
  String get mediaUnknownTitle;

  /// A button in the notification panel, and a shortcut: takes a picture of the whole desktop
  ///
  /// In en, this message translates to:
  /// **'Take a screenshot'**
  String get takeScreenshot;

  /// No description provided for @soundVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get soundVolume;

  /// The speaker button in the notification panel, which stays pressed while the sound is off
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get soundMute;

  /// Tooltip of a button that opens the phone's list of speakers, monitors and headphones.
  ///
  /// In en, this message translates to:
  /// **'Choose where sound plays'**
  String get soundChooseOutput;

  /// The speaker button in the notification panel: plays the device's sound on this computer, or leaves it on the device
  ///
  /// In en, this message translates to:
  /// **'Play sound here'**
  String get soundPlayHere;

  /// The gear in the notification panel's header: opens the desktop's Settings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get panelSettings;
}

class _ShellLocalizationsDelegate
    extends LocalizationsDelegate<ShellLocalizations> {
  const _ShellLocalizationsDelegate();

  @override
  Future<ShellLocalizations> load(Locale locale) {
    return SynchronousFuture<ShellLocalizations>(
      lookupShellLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'id',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'th',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_ShellLocalizationsDelegate old) => false;
}

ShellLocalizations lookupShellLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return ShellLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return ShellLocalizationsDe();
    case 'en':
      return ShellLocalizationsEn();
    case 'es':
      return ShellLocalizationsEs();
    case 'fr':
      return ShellLocalizationsFr();
    case 'id':
      return ShellLocalizationsId();
    case 'it':
      return ShellLocalizationsIt();
    case 'ja':
      return ShellLocalizationsJa();
    case 'ko':
      return ShellLocalizationsKo();
    case 'nl':
      return ShellLocalizationsNl();
    case 'pl':
      return ShellLocalizationsPl();
    case 'pt':
      return ShellLocalizationsPt();
    case 'ru':
      return ShellLocalizationsRu();
    case 'th':
      return ShellLocalizationsTh();
    case 'tr':
      return ShellLocalizationsTr();
    case 'uk':
      return ShellLocalizationsUk();
    case 'vi':
      return ShellLocalizationsVi();
    case 'zh':
      return ShellLocalizationsZh();
  }

  throw FlutterError(
    'ShellLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
