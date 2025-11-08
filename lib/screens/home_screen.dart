import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/experimental.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:test_juego/screens/quiz_screen.dart';
import '../l10n/app_localizations.dart';
import '../models/quiz_config_model.dart';
import '../models/quiz_enums.dart';
import '../services/daily_quiz_service.dart';
import '../services/firebase_auth.dart';
import '../services/firestore_service.dart';
import '../widgets/general_quiz_config_dialog.dart';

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
  void _navigateToIQTest(BuildContext context) async {
    // 1. Preparamos las herramientas
    final dailyService = DailyQuizService(); // Usamos el mismo servicio
    final l10n = AppLocalizations.of(context)!;
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    // 2. Comprobamos si puede jugar con el NUEVO método
    final bool canPlay = await dailyService.canPlayIQTest();

    if (canPlay && context.mounted) {
      // 3. SÍ PUEDE JUGAR: Navega al quiz
      final config = QuizConfig(lives: 1, questionCount: 0);

      final dynamic quizResult = await Navigator.push<Map<String, int>>(
        context,
        MaterialPageRoute(
          builder: (context) => QuizScreen(
            config: config,
            mode: QuizMode.iq,
          ),
        ),
      );

      // 4. Al volver, si el quiz se completó, marca el tiempo
      if (quizResult is Map<String, int>) {
        print('--- DEBUG: Test de CI completado, guardando marca de tiempo... ---');
        await dailyService.markIQTestAsPlayed(); // <-- ¡GUARDA LA MARCA!
      }

    } else if (context.mounted) {
      // 5. NO PUEDE JUGAR: Muestra el SnackBar de 3 días
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text(l10n.comeBackIn3Days), // <-- Usa la nueva traducción
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final screenSize = MediaQuery.of(context).size;
    final buttonWidth = screenSize.width * 0.7; // 70% del ancho

    // 1. Ya no hay Scaffold ni Container con degradado.
    // MainScreen lo proporciona.
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          // 2. TÍTULO CON EFECTO 'Glassify' (Experimental)
          Glassify(
            settings: const LiquidGlassSettings(
              thickness: 7,
              glassColor: Color(0x66A4A6FF), // Un tinte blanco más fuerte
              lightIntensity: 1.0,
              ambientStrength: 1.0
            ),
            child: Text(
              l10n.appTitle,
              style: TextStyle(
                fontSize: 58,
                fontWeight: FontWeight.bold,
                color: Colors.white, // El color del texto es clave
                shadows: [
                  Shadow(
                    blurRadius: 10.0,
                    color: Colors.black.withOpacity(0.3),
                    offset: Offset(2.0, 2.0),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 80),

          // --- 3. BOTONES DE JUEGO CON EFECTO "LÍQUIDO" Y "ELÁSTICO" ---

          // Botón: Test Diario
          _buildGlassButton(
            context: context,
            width: buttonWidth,
            label: l10n.dailyQuizButton,
            icon: Icons.calendar_today,
            onTap: () => _navigateToDailyQuiz(context),
          ),
          const SizedBox(height: 20),

          // Botón: Modo General
          _buildGlassButton(
            context: context,
            width: buttonWidth,
            label: l10n.generalQuizButton,
            icon: Icons.play_arrow,
            onTap: () => _navigateToGeneralQuiz(context),
          ),
          const SizedBox(height: 20),

          _buildGlassButton(
            context: context,
            width: buttonWidth,
            label: l10n.iqTestButton, // "Test de CI"
            icon: Icons.psychology, // Icono de cerebro/psicología
            onTap: () => _navigateToIQTest(context),
          ),
        ],
      ),
    );
  }

  // 4. Widget helper para los botones de vidrio líquido
  Widget _buildGlassButton({
    required BuildContext context,
    required double width,
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    // Efecto "gelatinoso" al pulsar/arrastrar
    return LiquidStretch(
      stretch: 0.5, // Cuánto se estira
      interactionScale: 1.05, // Cuánto crece al tocar
      child: LiquidGlass.withOwnLayer(
        settings: const LiquidGlassSettings(
          thickness: 10,
          blur: 10.0,
          glassColor: Color(0x30FFFFFF), // Tinte blanco sutil
        ),
        shape: LiquidRoundedSuperellipse(borderRadius: 30),
        child: GlassGlow( // Efecto de brillo al tocar
          glowColor: Colors.white.withOpacity(0.15),
          child: SizedBox(
            height: 60,
            width: width,
            child: InkWell( // InkWell para la detección de 'onTap'
              onTap: onTap,
              borderRadius: BorderRadius.circular(30),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, color: Colors.white),
                    const SizedBox(width: 12),
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}