import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('ja'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz App'**
  String get appTitle;

  /// No description provided for @homeScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeScreenTitle;

  /// No description provided for @dailyQuizButton.
  ///
  /// In en, this message translates to:
  /// **'Daily Test'**
  String get dailyQuizButton;

  /// No description provided for @generalQuizButton.
  ///
  /// In en, this message translates to:
  /// **'General Mode'**
  String get generalQuizButton;

  /// No description provided for @iqTestButton.
  ///
  /// In en, this message translates to:
  /// **'IQ Test'**
  String get iqTestButton;

  /// No description provided for @leaderboardButton.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get leaderboardButton;

  /// No description provided for @settingsButton.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsButton;

  /// No description provided for @settingsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsScreenTitle;

  /// No description provided for @appearanceSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceSectionTitle;

  /// No description provided for @lightModeOption.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightModeOption;

  /// No description provided for @darkModeOption.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkModeOption;

  /// No description provided for @systemModeOption.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemModeOption;

  /// No description provided for @configQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Configure Game'**
  String get configQuizTitle;

  /// No description provided for @configLives.
  ///
  /// In en, this message translates to:
  /// **'Lives:'**
  String get configLives;

  /// No description provided for @questionLabel.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get questionLabel;

  /// No description provided for @configQuestionCount.
  ///
  /// In en, this message translates to:
  /// **'Number of Questions:'**
  String get configQuestionCount;

  /// No description provided for @startButton.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startButton;

  /// No description provided for @usernameSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameSectionTitle;

  /// No description provided for @usernameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name in the leaderboard'**
  String get usernameHint;

  /// No description provided for @usernameSaved.
  ///
  /// In en, this message translates to:
  /// **'Username saved!'**
  String get usernameSaved;

  /// No description provided for @languageSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSectionTitle;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get languageSystem;

  /// No description provided for @languageEN.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEN;

  /// No description provided for @languageES.
  ///
  /// In en, this message translates to:
  /// **'Spanish (Español)'**
  String get languageES;

  /// No description provided for @languageZH.
  ///
  /// In en, this message translates to:
  /// **'Chinese (中文)'**
  String get languageZH;

  /// No description provided for @languageJA.
  ///
  /// In en, this message translates to:
  /// **'Japanese (日本語)'**
  String get languageJA;

  /// No description provided for @comeBackTomorrow.
  ///
  /// In en, this message translates to:
  /// **'You have already completed today\'s test. Come back tomorrow!'**
  String get comeBackTomorrow;

  /// No description provided for @loadingQuestionsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load questions.'**
  String get loadingQuestionsError;

  /// No description provided for @quizFinishedTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz Finished!'**
  String get quizFinishedTitle;

  /// No description provided for @iqLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Your IQ Level (Estimated):'**
  String get iqLevelLabel;

  /// No description provided for @yourScoreWas.
  ///
  /// In en, this message translates to:
  /// **'Your score was:'**
  String get yourScoreWas;

  /// No description provided for @backToHomeButton.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHomeButton;

  /// No description provided for @iqLevelGenius.
  ///
  /// In en, this message translates to:
  /// **'Genius'**
  String get iqLevelGenius;

  /// No description provided for @iqLevelSuperior.
  ///
  /// In en, this message translates to:
  /// **'Superior'**
  String get iqLevelSuperior;

  /// No description provided for @iqLevelAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get iqLevelAverage;

  /// No description provided for @iqLevelNeedsImprovement.
  ///
  /// In en, this message translates to:
  /// **'Needs improvement'**
  String get iqLevelNeedsImprovement;

  /// No description provided for @resultsMessageExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent! You are a genius.'**
  String get resultsMessageExcellent;

  /// No description provided for @resultsMessageGood.
  ///
  /// In en, this message translates to:
  /// **'Good job! Keep it up.'**
  String get resultsMessageGood;

  /// No description provided for @resultsMessagePractice.
  ///
  /// In en, this message translates to:
  /// **'You need more practice. Keep it up!'**
  String get resultsMessagePractice;

  /// No description provided for @resultsTitleDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily Results'**
  String get resultsTitleDaily;

  /// No description provided for @resultsTitleGeneral.
  ///
  /// In en, this message translates to:
  /// **'General Results'**
  String get resultsTitleGeneral;

  /// No description provided for @comeBackIn3Days.
  ///
  /// In en, this message translates to:
  /// **'You have already completed this test. Come back in 3 days!'**
  String get comeBackIn3Days;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'ja', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'ja':
      return AppLocalizationsJa();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
