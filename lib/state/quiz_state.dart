import 'package:flutter/material.dart';
import 'package:test_juego/models/question_model.dart';

class QuizState extends ChangeNotifier {
  List<Question> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  int _lives = 0;
  bool _isLoading = true;

  // Estado para la UI (saber si la respuesta fue correcta/incorrecta)
  bool? _wasLastAnswerCorrect;

  // --- Getters (para la UI) ---
  bool get isLoading => _isLoading;
  int get score => _score;
  int get lives => _lives;
  int get currentIndex => _currentIndex;
  int get totalQuestions => _questions.length;
  Question? get currentQuestion => (_questions.isNotEmpty && _currentIndex < _questions.length) ? _questions[_currentIndex] : null;
  bool? get wasLastAnswerCorrect => _wasLastAnswerCorrect;
  bool get isQuizFinished => _questions.isNotEmpty && _currentIndex >= _questions.length;

  // --- Métodos de Lógica ---

  // 1. Inicia y carga el test
  void initQuiz(List<Question> questions, int initialLives) {
    _questions = questions;
    _lives = initialLives;
    _score = 0;
    _currentIndex = 0;
    _isLoading = false;
    _wasLastAnswerCorrect = null;
    notifyListeners();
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
      _lives--;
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
    notifyListeners();
  }
}