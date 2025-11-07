// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'App de Tests';

  @override
  String get homeScreenTitle => 'Inicio';

  @override
  String get dailyQuizButton => 'Test Diario';

  @override
  String get generalQuizButton => 'Modo General';

  @override
  String get leaderboardButton => 'Clasificación';

  @override
  String get settingsButton => 'Ajustes';

  @override
  String get settingsScreenTitle => 'Ajustes';

  @override
  String get appearanceSectionTitle => 'Apariencia';

  @override
  String get lightModeOption => 'Modo Claro';

  @override
  String get darkModeOption => 'Modo Oscuro';

  @override
  String get systemModeOption => 'Sistema por Defecto';

  @override
  String get configQuizTitle => 'Configurar Partida';

  @override
  String get configLives => 'Vidas:';

  @override
  String get configQuestionCount => 'Número de Preguntas:';

  @override
  String get startButton => 'Empezar';

  @override
  String get usernameSectionTitle => 'Nombre de Usuario';

  @override
  String get usernameHint => 'Tu nombre en la clasificación';

  @override
  String get usernameSaved => '¡Nombre guardado!';

  @override
  String get languageSectionTitle => 'Idioma';

  @override
  String get languageSystem => 'Idioma del Sistema';

  @override
  String get languageEN => 'Inglés (English)';

  @override
  String get languageES => 'Español';

  @override
  String get languageZH => 'Chino (中文)';

  @override
  String get languageJA => 'Japonés (日本語)';

  @override
  String get comeBackTomorrow =>
      'Ya has completado el test de hoy. ¡Vuelve mañana!';
}
