import 'dart:math';

import 'package:flutter/material.dart';
import 'package:test_juego/models/quiz_enums.dart';

import '../l10n/app_localizations.dart';

class ResultsScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final QuizMode mode;



  String _getIQLevel(int , context) {
    final l10n = AppLocalizations.of(context)!;
    // Estas puntuaciones son ejemplos. ¡Ajústalos!
    // Asumimos que 10 preguntas (100 puntos) - 30 seg (15 puntos) = 85
    if (score > 80) {
      return l10n.iqLevelGenius;
    } else if (score > 60) {
      return l10n.iqLevelSuperior;
    } else if (score > 40) {
      return l10n.iqLevelAverage;
    } else {
      return l10n.iqLevelNeedsImprovement;
    }
  }

  const ResultsScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.mode,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Calcula la puntuación máxima (asumiendo 10 puntos por pregunta)
    final int maxScore = totalQuestions * 10;

    // Calcula el porcentaje de aciertos
    final double percentage = maxScore > 0 ? (score / maxScore) : 0.0;

    // Determina un mensaje y un color basado en el rendimiento
    final String message;
    final Color color;
    if (percentage >= 0.8) {
      message = l10n.resultsMessageExcellent;
      color = Colors.green.shade700;
    } else if (percentage >= 0.5) {
      message = l10n.resultsMessageGood;
      color = Colors.orange.shade700;
    } else {
      message = l10n.resultsMessagePractice;
      color = Colors.red.shade700;
    }

    final bool isIQTest = (mode == QuizMode.iq);
    final String iqLevel = _getIQLevel(score, context);

    return Scaffold(
      appBar: AppBar(
        title: Text(mode == QuizMode.daily ? l10n.resultsTitleDaily : l10n.resultsTitleGeneral),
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
                l10n.quizFinishedTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 30),
              if (isIQTest)
                Column(
                  children: [
                    Text(
                      l10n.iqLevelLabel,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      iqLevel, // "Genio", "Promedio", etc.
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ],
                )
              else
                // La vista de puntuación que ya tenías
                Column(
                  children: [
                    // Puntuación en formato legible
                    Text(
                      l10n.yourScoreWas,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      '$score / $maxScore pts',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ],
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
                label: Text(l10n.backToHomeButton),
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