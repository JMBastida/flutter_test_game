import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:test_juego/models/question_model.dart';

class QuizService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Ya teníamos este método, no necesita cambios
  Future<List<String>> _getDailyQuizQuestionIds() async {
    try {
      final doc = await _db.collection('config').doc('daily_quiz').get();
      if (doc.exists && doc.data() != null) {
        return List<String>.from(doc.data()!['question_ids'] ?? []);
      }
      return [];
    } catch (e) {
      print('Error obteniendo IDs del test diario: $e');
      return [];
    }
  }

  /// Obtiene la lista completa de preguntas para el Test Diario,
  /// utilizando el idioma especificado.
  Future<List<Question>> getDailyQuizQuestions(String languageCode) async { // <-- Nuevo parámetro
    final ids = await _getDailyQuizQuestionIds();
    if (ids.isEmpty) return [];

    try {
      final querySnapshot = await _db
          .collection('questions')
          .where(FieldPath.documentId, whereIn: ids)
          .get();

      return querySnapshot.docs.map((doc) {
        // <-- Pasamos el languageCode aquí
        return Question.fromMap(doc.data(), doc.id, languageCode);
      }).toList();

    } catch (e) {
      print('Error obteniendo preguntas del test diario: $e');
      return [];
    }
  }

  /// Obtiene [count] preguntas aleatorias para el Modo General,
  /// utilizando el idioma especificado.
  Future<List<Question>> getGeneralQuizQuestions(int count, String languageCode) async { // <-- Nuevo parámetro
    try {
      final querySnapshot = await _db.collection('questions').get();

      List<Question> allQuestions = querySnapshot.docs.map((doc) {
        // <-- Pasamos el languageCode aquí
        return Question.fromMap(doc.data(), doc.id, languageCode);
      }).toList();

      allQuestions.shuffle();

      return allQuestions.take(count).toList();

    } catch (e) {
      print('Error obteniendo preguntas generales: $e');
      return [];
    }
  }

  Future<List<Question>> getIQTestQuestions(String languageCode) async {
    // Lee el documento 'iq_test' en lugar de 'daily_quiz'
    final doc = await _db.collection('config').doc('iq_test').get();
    if (!doc.exists) return [];

    final ids = List<String>.from(doc.data()!['question_ids'] ?? []);
    if (ids.isEmpty) return [];

    // Reutiliza la lógica de carga por IDs
    final querySnapshot = await _db.collection('questions')
        .where(FieldPath.documentId, whereIn: ids).get();

    return querySnapshot.docs.map((doc) =>
        Question.fromMap(doc.data(), doc.id, languageCode)).toList();
  }
}