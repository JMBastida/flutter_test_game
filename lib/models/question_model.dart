import 'quiz_enums.dart';

class Question {
  final String id;
  final QuestionType type;
  final String questionText; // Texto ya traducido
  final List<String> options;  // Opciones ya traducidas
  final int correctAnswerIndex;

  final String? imageUrl;

  Question({
    required this.id,
    required this.type,
    required this.questionText,
    required this.options,
    required this.correctAnswerIndex,
    this.imageUrl,
  });

  // --- Método de Serialización (AQUÍ OCURRE LA MAGIA) ---

  /// Crea una Pregunta desde un documento de Firestore.
  /// Extrae el idioma correcto (languageCode) de los mapas i18n.
  factory Question.fromMap(
      Map<String, dynamic> map,
      String documentId,
      String languageCode, // Ej: 'es', 'en'
      ) {

    // --- Lógica de Fallback de Idioma ---
    // Si el idioma del usuario no está en el mapa, usará 'en' (inglés)
    String getBestLang(Map<String, dynamic> i18nMap) {
      if (i18nMap.containsKey(languageCode)) {
        return languageCode; // 'es', 'zh', etc.
      }
      return 'en'; // Idioma por defecto si el actual no existe
    }

    // 1. Obtener los mapas de i18n del documento
    final Map<String, dynamic> questionTextI18n = map['questionText_i18n'] ?? {};
    final Map<String, dynamic> optionsI18n = map['options_i18n'] ?? {};

    // 2. Encontrar el mejor idioma disponible
    final langForQuestion = getBestLang(questionTextI18n);
    final langForOptions = getBestLang(optionsI18n);

    // 3. Extraer el texto y las opciones en el idioma correcto
    final String translatedQuestion = questionTextI18n[langForQuestion] ?? 'Missing question...';
    final List<String> translatedOptions = List<String>.from(optionsI18n[langForOptions] ?? []);

    // --- ---

    return Question(
      id: documentId,
      type: QuestionType.values.firstWhere(
            (e) => e.toString() == 'QuestionType.${map['type']}',
        orElse: () => QuestionType.text,
      ),
      // 4. Usar los textos traducidos
      questionText: translatedQuestion,
      options: translatedOptions,

      // Datos que no cambian
      correctAnswerIndex: map['correctAnswerIndex'] ?? 0,
      imageUrl: map['imageUrl'],
    );
  }

  /// Método para convertir nuestra clase a un Mapa (para enviar a Firebase)
  /// Asumimos que si editamos, editamos la estructura completa.
  Map<String, dynamic> toMap(Map<String, dynamic> questionTextI18n, Map<String, dynamic> optionsI18n) {
    return {
      'type': type.toString().split('.').last,
      'correctAnswerIndex': correctAnswerIndex,
      'imageUrl': imageUrl,
      'questionText_i18n': questionTextI18n,
      'options_i18n': optionsI18n,
    };
  }
}