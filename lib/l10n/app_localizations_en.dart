// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Quiz App';

  @override
  String get homeScreenTitle => 'Home';

  @override
  String get dailyQuizButton => 'Daily Test';

  @override
  String get generalQuizButton => 'General Mode';

  @override
  String get iqTestButton => 'IQ Test';

  @override
  String get leaderboardButton => 'Leaderboard';

  @override
  String get settingsButton => 'Settings';

  @override
  String get settingsScreenTitle => 'Settings';

  @override
  String get appearanceSectionTitle => 'Appearance';

  @override
  String get lightModeOption => 'Light Mode';

  @override
  String get darkModeOption => 'Dark Mode';

  @override
  String get systemModeOption => 'System Default';

  @override
  String get configQuizTitle => 'Configure Game';

  @override
  String get configLives => 'Lives:';

  @override
  String get questionLabel => 'Question';

  @override
  String get configQuestionCount => 'Number of Questions:';

  @override
  String get startButton => 'Start';

  @override
  String get usernameSectionTitle => 'Username';

  @override
  String get usernameHint => 'Your name in the leaderboard';

  @override
  String get usernameSaved => 'Username saved!';

  @override
  String get languageSectionTitle => 'Language';

  @override
  String get languageSystem => 'System Default';

  @override
  String get languageEN => 'English';

  @override
  String get languageES => 'Spanish (Español)';

  @override
  String get languageZH => 'Chinese (中文)';

  @override
  String get languageJA => 'Japanese (日本語)';

  @override
  String get comeBackTomorrow =>
      'You have already completed today\'s test. Come back tomorrow!';

  @override
  String get loadingQuestionsError => 'Could not load questions.';

  @override
  String get quizFinishedTitle => 'Quiz Finished!';

  @override
  String get iqLevelLabel => 'Your IQ Level (Estimated):';

  @override
  String get yourScoreWas => 'Your score was:';

  @override
  String get backToHomeButton => 'Back to Home';

  @override
  String get iqLevelGenius => 'Genius';

  @override
  String get iqLevelSuperior => 'Superior';

  @override
  String get iqLevelAverage => 'Average';

  @override
  String get iqLevelNeedsImprovement => 'Needs improvement';

  @override
  String get resultsMessageExcellent => 'Excellent! You are a genius.';

  @override
  String get resultsMessageGood => 'Good job! Keep it up.';

  @override
  String get resultsMessagePractice => 'You need more practice. Keep it up!';

  @override
  String get resultsTitleDaily => 'Daily Results';

  @override
  String get resultsTitleGeneral => 'General Results';

  @override
  String get comeBackIn3Days =>
      'You have already completed this test. Come back in 3 days!';
}
