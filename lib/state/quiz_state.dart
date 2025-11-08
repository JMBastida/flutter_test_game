import 'package:flutter/material.dart';
import 'package:test_juego/models/question_model.dart';
import 'dart:async';

import '../models/quiz_enums.dart'; // Importar para usar Timer

class QuizState extends ChangeNotifier {
  List<Question> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  int _lives = 0;
  bool _isLoading = true;
  late QuizMode _mode;

  // Estado para la UI (saber si la respuesta fue correcta/incorrecta)
  bool? _wasLastAnswerCorrect;

  // --- NUEVAS PROPIEDADES PARA EL TIEMPO ---
  DateTime? _startTime;
  Duration _elapsedTime = Duration.zero;
  Timer? _timer;
  // ------------------------------------------

  // --- Getters (para la UI) ---
  bool get isLoading => _isLoading;
  int get score => _score; // El score "crudo"
  int get lives => _lives;
  int get currentIndex => _currentIndex;
  int get totalQuestions => _questions.length;
  Question? get currentQuestion => (_questions.isNotEmpty && _currentIndex < _questions.length) ? _questions[_currentIndex] : null;
  bool? get wasLastAnswerCorrect => _wasLastAnswerCorrect;
  bool get isQuizFinished => _questions.isNotEmpty && _currentIndex >= _questions.length;
  
  // --- NUEVO GETTER PARA LA PUNTUACIÓN FINAL CON PENALIZACIÓN DE TIEMPO ---
  int get finalScore {
    // Definimos una penalización
    const double pointsPerSecondPenalty = 0.1;
    
    // Calculamos la penalización total
    final int timePenalty = (_elapsedTime.inSeconds * pointsPerSecondPenalty).round();
    
    // La puntuación final es la puntuación base menos la penalización, asegurando que no sea negativa
    return (_score - timePenalty).clamp(0, _score);
  }

  String get formattedElapsedTime {
    // .toString() da "0:00:15.123456"
    // Usamos split y substring para quedarnos solo con "00:15"
    final parts = _elapsedTime.toString().split(':');
    if (parts.length < 3) return '00:00';

    final minutes = parts[1].padLeft(2, '0');
    final seconds = parts[2].substring(0, 2); // Corta los milisegundos
    return '$minutes:$seconds';
  }
  // ------------------------------------------------------------------------

  // --- Métodos de Lógica ---

  // 1. Inicia y carga el test
  void initQuiz(List<Question> questions, int initialLives, QuizMode mode) {
    _questions = questions;
    _lives = initialLives;
    _mode = mode;
    _score = 0;
    _currentIndex = 0;
    _isLoading = false;
    _wasLastAnswerCorrect = null;
    _elapsedTime = Duration.zero; // Resetear tiempo
    _startTime = DateTime.now(); // Iniciar el cronómetro
    _startTimer(); // Iniciar el timer para actualizar el tiempo
    notifyListeners();
  }

  // Iniciar el temporizador para contar el tiempo
  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!isQuizFinished && _startTime != null) {
        _elapsedTime = DateTime.now().difference(_startTime!);

        notifyListeners();

      } else {
        _timer?.cancel();
      }
    });
  }

  // 2. Cuando el usuario selecciona una opción
  void selectOption(int selectedIndex) {
    if (isQuizFinished) return;

    final question = currentQuestion!;

    // Lógica de puntuación y vidas (no hay cambios aquí)
    if (question.correctAnswerIndex == selectedIndex) {
      _score += 10;
      _wasLastAnswerCorrect = true;
    } else {
      if (_mode != QuizMode.iq) {
        _lives--;
      }
      _wasLastAnswerCorrect = false;
    }

    notifyListeners();

    // Pasa a la siguiente pregunta después de un breve retraso
    Future.delayed(const Duration(seconds: 1), () {

      // Si la vida es > 0 Y NO estamos en la ÚLTIMA pregunta: AVANZA
      // (Ejemplo con 1 pregunta: 0 < 1 - 1 es FALSO, va al else)
      if (_lives > 0 && _currentIndex < _questions.length - 1) {
        _currentIndex++; // Avanza el índice
        _wasLastAnswerCorrect = null;
        notifyListeners();
      } else {
        // Si la vida es 0 O es la última pregunta: TERMINA
        _finishQuiz();
      }
    });
  }

  // 4. Avanza el índice
  void _goToNextQuestion() {
    if (_currentIndex >= _questions.length - 1) {
      // Si es así, termina el quiz
      _finishQuiz();
    } else {
      // Si no, avanza a la siguiente
      _currentIndex++;
      _wasLastAnswerCorrect = null;
      notifyListeners();
    }
  }

  // 5. Marca el quiz como terminado (para la UI)
  void _finishQuiz() {
    _currentIndex = _questions.length; // Pone el índice al final
    _timer?.cancel(); // Detener el cronómetro
    if (_startTime != null) {
      _elapsedTime = DateTime.now().difference(_startTime!); // Calcular tiempo final
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel(); // Asegurarse de cancelar el timer cuando el estado se desecha
    super.dispose();
  }
}