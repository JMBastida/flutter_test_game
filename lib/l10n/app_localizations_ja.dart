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
}
