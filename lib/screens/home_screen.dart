import 'package:flutter/material.dart';
import 'package:test_juego/screens/quiz_screen.dart';
import '../l10n/app_localizations.dart';
import '../models/quiz_config_model.dart';
import '../models/quiz_enums.dart';
import '../services/daily_quiz_service.dart';
import '../services/firebase_auth.dart';
import '../services/firestore_service.dart';
import '../widgets/general_quiz_config_dialog.dart';
import 'leaderboard_screen.dart';
import 'settings_screen.dart'; // Importa la pantalla de ajustes

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // --- Helpers para navegación (los crearemos más adelante) ---

  void _navigateToDailyQuiz(BuildContext context) async {
    final dailyService = DailyQuizService();
    final firestoreService = FirestoreService(authService: AuthService()); // Instancia para guardar
    final l10n = AppLocalizations.of(context)!;
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    final bool canPlay = await dailyService.canPlayDailyQuiz();

    if (canPlay && context.mounted) {
      final config = QuizConfig(lives: 1, questionCount: 10); // Config fija para el diario

      final dynamic quizResult = await Navigator.push<Map<String, int>>( // AQUI ESPERAMOS LA PUNTUACION!
        context,
        MaterialPageRoute(
          builder: (context) => QuizScreen(
            config: config,
            mode: QuizMode.daily,
          ),
        ),
      );
      // --- AÑADE ESTOS PRINTS ---
      print('--- DEBUG: Resultado del Quiz Recibido ---');
      print('quizResult: $quizResult');
      print('Tipo de quizResult: ${quizResult.runtimeType}');
// --------------------------------

      if (quizResult is Map<String, int>) {
        print('--- DEBUG: El resultado es un Mapa, guardando puntuación... ---'); // <-- AÑADE ESTE
        await dailyService.markDailyQuizAsPlayed();
        await firestoreService.submitScore(quizResult['score']!, QuizMode.daily);
      } else {
        print('--- DEBUG: El resultado NO es un Mapa, no se guarda puntuación. ---'); // <-- AÑADE ESTE
      }

      // Si quizResult es un mapa con 'score' y 'totalQuestions' significa que se completó
      if (quizResult is Map<String, int>) {
        await dailyService.markDailyQuizAsPlayed();
        // Guardar la puntuación en Firebase
        await firestoreService.submitScore(quizResult['score']!, QuizMode.daily);
      }

    } else if (context.mounted) {
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text(l10n.comeBackTomorrow),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }
  void _navigateToGeneralQuiz(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final firestoreService = FirestoreService(authService: AuthService()); // Instancia para guardar

    final QuizConfig? config = await showDialog<QuizConfig>(
      context: context,
      builder: (BuildContext context) {
        return GeneralQuizConfigDialog(); // <-- YA NO ES CONST PORQUE TIENE LÓGICA INTERNA
      },
    );

    if (config != null && context.mounted) {
      final dynamic quizResult = await Navigator.push( // AQUI ESPERAMOS LA PUNTUACION!
        context,
        MaterialPageRoute(
          builder: (context) => QuizScreen(
            config: config,
            mode: QuizMode.general,
          ),
        ),
      );

      // Si quizResult es un mapa con 'score' y 'totalQuestions' significa que se completó
      if (quizResult is Map<String, int>) {
        // Guardar la puntuación en Firebase
        await firestoreService.submitScore(quizResult['score']!, QuizMode.general);
      }
    }
  }
  void _navigateToLeaderboard(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LeaderboardScreen()),
    );
  }
  void _navigateToSettings(BuildContext context) {

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SettingsScreen()),
      );

  }

  // --- ---

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Usamos MediaQuery para adaptar el tamaño de los botones
    final screenSize = MediaQuery.of(context).size;
    final buttonWidth = screenSize.width * 0.7; // 70% del ancho
    final buttonStyle = ElevatedButton.styleFrom(
      minimumSize: Size(buttonWidth, 60), // Tamaño fijo
      textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30), // Botones redondeados
      ),
    );

    return Scaffold(
      body: Container(
        // Fondo degradado (opcional, pero da un look de app)
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.background,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Título (Placeholder)
              Text(
          l10n.appTitle,
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary,
                  shadows: [
                    Shadow(
                      blurRadius: 10.0,
                      color: Colors.black.withOpacity(0.3),
                      offset: const Offset(2.0, 2.0),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 80),

              // --- Botones del Menú ---

              ElevatedButton.icon(
                icon: const Icon(Icons.calendar_today),
                label: Text(l10n.dailyQuizButton),
                style: buttonStyle,
                onPressed: () => _navigateToDailyQuiz(context),
              ),
              const SizedBox(height: 20),

              ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: Text(l10n.generalQuizButton),
                style: buttonStyle,
                onPressed: () => _navigateToGeneralQuiz(context),
              ),
              const SizedBox(height: 20),

              ElevatedButton.icon(
                icon: const Icon(Icons.leaderboard),
                label: Text(l10n.leaderboardButton),
                style: buttonStyle,
                onPressed: () => _navigateToLeaderboard(context),
              ),
              const SizedBox(height: 20),

              ElevatedButton.icon(
                icon: const Icon(Icons.settings),
                label: Text(l10n.settingsButton),
                style: buttonStyle,
                onPressed: () => _navigateToSettings(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}