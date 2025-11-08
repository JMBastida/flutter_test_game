import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:provider/provider.dart';
import 'package:test_juego/l10n/app_localizations.dart'; // Para traducciones
import 'package:test_juego/models/quiz_config_model.dart';
import 'package:test_juego/models/quiz_enums.dart';
import 'package:test_juego/models/question_model.dart'; // Importa el modelo de pregunta
import 'package:test_juego/screens/results_screen.dart';
import 'package:test_juego/services/quiz_service.dart'; // Importa el servicio de preguntas
import 'package:test_juego/state/quiz_state.dart'; // Importa el estado del quiz

class QuizScreen extends StatefulWidget {
  final QuizConfig config;
  final QuizMode mode;

  const QuizScreen({
    super.key,
    required this.config,
    required this.mode,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final QuizService _quizService = QuizService(); // Instancia del servicio
  late QuizState _quizState; // Referencia al provider de estado
  bool _isLoaded = false;
  @override
  void initState() {
    super.initState();
    _quizState = QuizState(); // Crea la instancia del estado
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Solo cargamos la primera vez
    if (!_isLoaded) {
      _loadQuestions();
      _isLoaded = true;
    }
  }

  // Método para cargar las preguntas
  Future<void> _loadQuestions() async {
    // Obtener el languageCode del contexto
    final languageCode = Localizations.localeOf(context).languageCode;

    List<Question> questions = [];
    if (widget.mode == QuizMode.daily) {
      questions = await _quizService.getDailyQuizQuestions(languageCode);
    } else if (widget.mode == QuizMode.iq) {
      print("--- DEBUG: Cargando preguntas del Test de CI ---");
      questions = await _quizService.getIQTestQuestions(languageCode);

    } else {
      questions = await _quizService.getGeneralQuizQuestions(
          widget.config.questionCount, languageCode);
    }

    // Inicializar el estado del quiz con las preguntas cargadas
    if (questions.isNotEmpty) {
      _quizState.initQuiz(questions, widget.config.lives, widget.mode);
    } else {
      // Manejar el caso de que no haya preguntas (mostrar error o volver)
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not load questions')),
        );
        Navigator.pop(context); // Vuelve a la pantalla anterior
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Utilizamos un ChangeNotifierProvider.value para pasar el QuizState
    // que creamos en initState y poder escucharlo.
    return ChangeNotifierProvider.value(
      value: _quizState,
      child: Consumer<QuizState>(
        builder: (context, quizState, child) {
// En lib/screens/quiz_screen.dart > Consumer > builder

          if (!quizState.isLoading && (quizState.isQuizFinished || quizState.lives <= 0)) {

            // Usamos esto para navegar después de que el build termine
            WidgetsBinding.instance.addPostFrameCallback((_) async { // <-- 1. Marcar como async

              // 2. Preparamos el resultado que enviaremos a HomeScreen
              final resultToReturn = {
                'score': quizState.finalScore,
                'totalQuestions': quizState.totalQuestions,
              };

              // 3. NAVEGAMOS A RESULTADOS (CON PUSH NORMAL, NO REPLACEMENT)
              //    Y ESPERAMOS (await) a que el usuario la cierre.
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => ResultsScreen(
                    score: quizState.finalScore,
                    totalQuestions: quizState.totalQuestions,
                    mode: widget.mode,
                  ),
                ),
              );

              // 4. CUANDO EL USUARIO CIERRA RESULTS SCREEN (pulsando "Volver al Inicio"),
              //    esta línea se ejecuta.

              // Ahora, cerramos QuizScreen y devolvemos el resultado a HomeScreen
              if (context.mounted) {
                Navigator.of(context).pop(resultToReturn); // <-- EL PASO CLAVE
              }

            });

            // Muestra un loader mientras preparamos la navegación
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }          // 2. COMPRUEBA SI ESTÁ CARGANDO O ES NULO DESPUÉS (BIEN)
          if (quizState.isLoading || quizState.currentQuestion == null) {
            return Scaffold(
              appBar: AppBar(title: Text(l10n.appTitle)),
              body: const Center(child: CircularProgressIndicator()),
            );
          }

          // Estado normal: mostrando una pregunta
          final currentQuestion = quizState.currentQuestion!;
          final isCorrect = quizState.wasLastAnswerCorrect; // Para la retroalimentación visual

          return Scaffold(
            appBar: AppBar(
              title: Text(widget.mode == QuizMode.daily ? l10n.dailyQuizButton : l10n.generalQuizButton),
              automaticallyImplyLeading: false, // No permitir volver con el botón de atrás
            ),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --- Progreso del Quiz ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${l10n.questionLabel} ${quizState.currentIndex + 1} / ${quizState.totalQuestions}'),
                      Text(
                        quizState.formattedElapsedTime, // <-- El nuevo getter
                        style: const TextStyle(
                          color: Colors.black45,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: List.generate(quizState.lives, (index) => Icon(Icons.favorite, color: Colors.red.shade400)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // --- Imagen de la Pregunta (si existe) ---
                  if (currentQuestion.imageUrl != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20.0),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        // 1. EL CONTENEDOR DE VIDRIO (EL MARCO)
                        child: LiquidGlass.withOwnLayer(
                          settings: const LiquidGlassSettings(
                            thickness: 1, // Poca refracción, queremos estabilidad
                            blur: 15.0, // Desenfoque alto
                            glassColor: Color(0x1B8F04FF), // <-- Tinte blanco semitransparente (opaco)
                          ),
                          shape: LiquidRoundedSuperellipse(borderRadius: 12), // Bordes redondeados
                          child: Padding(
                            padding: const EdgeInsets.all(4.0), // Padding interno para que el borde se vea
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8), // Borde interior un poco menor
                              child: currentQuestion.imageUrl!.endsWith('.svg')
                                  ? SvgPicture.network(
                                currentQuestion.imageUrl!,
                                fit: BoxFit.cover,
                                // Si el SVG es blanco, lo ponemos sobre un fondo de color fijo
                                placeholderBuilder: (context) => Container(
                                    color: Colors.grey.shade200, // Fondo gris claro para SVGs blancos
                                    child: const Center(child: CircularProgressIndicator(color: Colors.purple))),
                              )
                                  : Image.network(
                                currentQuestion.imageUrl!,
                                fit: BoxFit.cover,
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return const Center(child: CircularProgressIndicator(color: Colors.white));
                                },
                                errorBuilder: (context, error, stackTrace) =>
                                const Center(child: Icon(Icons.broken_image, size: 50, color: Colors.white)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                  // --- Texto de la Pregunta ---
                  Text(
                    currentQuestion.questionText,
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),

                  // --- Opciones de Respuesta ---
                  Expanded(
                    child: ListView.builder(
                      itemCount: currentQuestion.options.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              // Cambiar color si la respuesta fue la correcta/incorrecta
                              backgroundColor: isCorrect == true && index == currentQuestion.correctAnswerIndex
                                  ? Colors.green.shade400 // Respuesta correcta
                                  : isCorrect == false && index != currentQuestion.correctAnswerIndex
                                  ? Colors.red.shade400 // Opción incorrecta (cuando se eligió otra)
                                  : null, // Por defecto
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: Text(
                              currentQuestion.options[index],
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: isCorrect != null ? Colors.white : null, // Texto blanco si hay retroalimentación
                              ),
                            ),
                            onPressed: quizState.wasLastAnswerCorrect != null
                                ? null // Deshabilita botones si ya se respondió
                                : () => quizState.selectOption(index),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}