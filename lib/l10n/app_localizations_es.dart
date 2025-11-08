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
  String get iqTestButton => 'Test de IQ';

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
  String get questionLabel => 'Pregunta';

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

  @override
  String get loadingQuestionsError => 'No se pudieron cargar las preguntas.';

  @override
  String get quizFinishedTitle => '¡Quiz Finalizado!';

  @override
  String get iqLevelLabel => 'Tu nivel de CI (Estimado):';

  @override
  String get yourScoreWas => 'Tu puntuación fue:';

  @override
  String get backToHomeButton => 'Volver al Inicio';

  @override
  String get iqLevelGenius => 'Genio';

  @override
  String get iqLevelSuperior => 'Superior';

  @override
  String get iqLevelAverage => 'Promedio';

  @override
  String get iqLevelNeedsImprovement => 'Necesita mejorar';

  @override
  String get resultsMessageExcellent => '¡Excelente! Eres un genio.';

  @override
  String get resultsMessageGood => '¡Buen trabajo! Sigue así.';

  @override
  String get resultsMessagePractice => 'Necesitas practicar más. ¡Ánimo!';

  @override
  String get resultsTitleDaily => 'Resultados Diarios';

  @override
  String get resultsTitleGeneral => 'Resultados Generales';

  @override
  String get comeBackIn3Days =>
      'Ya has completado este test. ¡Vuelve en 3 días!';
}
