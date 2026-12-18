import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'design_localizations_en.dart';
import 'design_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of DesignLocalizations
/// returned by `DesignLocalizations.of(context)`.
///
/// Applications need to include `DesignLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/design_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: DesignLocalizations.localizationsDelegates,
///   supportedLocales: DesignLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the DesignLocalizations.supportedLocales
/// property.
abstract class DesignLocalizations {
  DesignLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static DesignLocalizations of(BuildContext context) {
    return Localizations.of<DesignLocalizations>(context, DesignLocalizations)!;
  }

  static const LocalizationsDelegate<DesignLocalizations> delegate =
      _DesignLocalizationsDelegate();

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
    Locale('en'),
    Locale('vi'),
  ];

  /// An accent color's name
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get accentBlue;

  /// An accent color's name
  ///
  /// In en, this message translates to:
  /// **'Mint'**
  String get accentMint;

  /// An accent color's name
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get accentViolet;

  /// An accent color's name
  ///
  /// In en, this message translates to:
  /// **'Coral'**
  String get accentCoral;

  /// An accent color's name
  ///
  /// In en, this message translates to:
  /// **'Honey'**
  String get accentHoney;

  /// A built-in wallpaper's name: purple and blue light
  ///
  /// In en, this message translates to:
  /// **'Aurora'**
  String get wallpaperAurora;

  /// A built-in wallpaper's name: sea blue and teal
  ///
  /// In en, this message translates to:
  /// **'Shore'**
  String get wallpaperShore;

  /// A built-in wallpaper's name: orange and plum
  ///
  /// In en, this message translates to:
  /// **'Dusk'**
  String get wallpaperDusk;

  /// Button that empties a search field
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get searchClear;

  /// For screen readers: tapping outside an open menu closes it
  ///
  /// In en, this message translates to:
  /// **'Close menu'**
  String get menuClose;

  /// Text selection menu
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get textCut;

  /// Text selection menu
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get textCopy;

  /// Text selection menu
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get textPaste;

  /// Text selection menu
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get textSelectAll;

  /// Text selection menu
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get textDelete;

  /// Text selection menu: look up the selected word
  ///
  /// In en, this message translates to:
  /// **'Look up'**
  String get textLookUp;

  /// Text selection menu
  ///
  /// In en, this message translates to:
  /// **'Search web'**
  String get textSearchWeb;

  /// Text selection menu
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get textShare;

  /// Text selection menu: type text by pointing the camera at it
  ///
  /// In en, this message translates to:
  /// **'Scan text'**
  String get textScan;

  /// Text selection menu: an action an app added, with no name of its own
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get textAction;
}

class _DesignLocalizationsDelegate
    extends LocalizationsDelegate<DesignLocalizations> {
  const _DesignLocalizationsDelegate();

  @override
  Future<DesignLocalizations> load(Locale locale) {
    return SynchronousFuture<DesignLocalizations>(
      lookupDesignLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_DesignLocalizationsDelegate old) => false;
}

DesignLocalizations lookupDesignLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return DesignLocalizationsEn();
    case 'vi':
      return DesignLocalizationsVi();
  }

  throw FlutterError(
    'DesignLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
