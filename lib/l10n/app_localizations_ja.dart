// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'クイズアプリ';

  @override
  String get homeScreenTitle => 'ホーム';

  @override
  String get dailyQuizButton => 'デイリーテスト';

  @override
  String get generalQuizButton => '一般モード';

  @override
  String get iqTestButton => 'IQ Test';

  @override
  String get leaderboardButton => 'リーダーボード';

  @override
  String get settingsButton => '設定';

  @override
  String get settingsScreenTitle => '設定';

  @override
  String get appearanceSectionTitle => '外観';

  @override
  String get lightModeOption => 'ライトモード';

  @override
  String get darkModeOption => 'ダークモード';

  @override
  String get systemModeOption => 'システムデフォルト';

  @override
  String get configQuizTitle => 'ゲーム設定';

  @override
  String get configLives => 'ライフ:';

  @override
  String get questionLabel => '问题';

  @override
  String get configQuestionCount => '質問数:';

  @override
  String get startButton => 'スタート';

  @override
  String get usernameSectionTitle => 'ユーザー名';

  @override
  String get usernameHint => 'リーダーボードでの名前';

  @override
  String get usernameSaved => 'ユーザー名を保存しました！';

  @override
  String get languageSectionTitle => '言語';

  @override
  String get languageSystem => 'システムデフォルト';

  @override
  String get languageEN => '英語 (English)';

  @override
  String get languageES => 'スペイン語 (Español)';

  @override
  String get languageZH => '中国語 (中文)';

  @override
  String get languageJA => '日本語';

  @override
  String get comeBackTomorrow => '今日のテストはすでに完了しています。また明日！';

  @override
  String get loadingQuestionsError => '質問を読み込めませんでした。';

  @override
  String get quizFinishedTitle => 'クイズ完了！';

  @override
  String get iqLevelLabel => 'あなたのIQレベル（推定）：';

  @override
  String get yourScoreWas => 'あなたのスコア：';

  @override
  String get backToHomeButton => 'ホームに戻る';

  @override
  String get iqLevelGenius => '天才';

  @override
  String get iqLevelSuperior => '優';

  @override
  String get iqLevelAverage => '平均';

  @override
  String get iqLevelNeedsImprovement => '要改善';

  @override
  String get resultsMessageExcellent => '素晴らしい！あなたは天才です。';

  @override
  String get resultsMessageGood => 'よくできました！その調子で。';

  @override
  String get resultsMessagePractice => 'もっと練習が必要です。頑張って！';

  @override
  String get resultsTitleDaily => 'デイリー結果';

  @override
  String get resultsTitleGeneral => '総合結果';

  @override
  String get comeBackIn3Days => 'このテストは既に完了しています。3日後にまたお越しください！';
}
