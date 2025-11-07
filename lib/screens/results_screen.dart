import 'package:flutter/material.dart';
import 'package:test_juego/models/quiz_enums.dart'; // Importa el modo (Diario/General)

class ResultsScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final QuizMode mode;

  const ResultsScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.mode,
  });

  @override
  Widget build(BuildContext context) {
    // Calcula la puntuación máxima (asumiendo 10 puntos por pregunta)
    final int maxScore = totalQuestions * 10;

    // Calcula el porcentaje de aciertos
    final double percentage = maxScore > 0 ? (score / maxScore) : 0.0;

    // Determina un mensaje y un color basado en el rendimiento
    final String message;
    final Color color;
    if (percentage >= 0.8) {
      message = '¡Excelente! Eres un genio.';
      color = Colors.green.shade700;
    } else if (percentage >= 0.5) {
      message = '¡Buen trabajo! Sigue así.';
      color = Colors.orange.shade700;
    } else {
      message = 'Necesitas practicar más. ¡Ánimo!';
      color = Colors.red.shade700;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(mode == QuizMode.daily ? 'Resultados Diarios' : 'Resultados Generales'),
        automaticallyImplyLeading: false, // Evita que el usuario use el botón de atrás
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                percentage >= 0.5 ? Icons.military_tech : Icons.school,
                size: 80,
                color: color,
              ),
              const SizedBox(height: 20),

              Text(
                '¡Quiz Finalizado!',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 30),

              // Puntuación en formato legible
              Text(
                'Tu puntuación fue:',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                '$score / $maxScore pts',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 10),

              // Mensaje motivacional
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 50),

              // Botón Volver al Inicio (con la lógica de retorno de valor)
              ElevatedButton.icon(
                icon: const Icon(Icons.home),
                label: const Text('Volver al Inicio'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  // 1. Prepara el resultado que HomeScreen está esperando (await)
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}