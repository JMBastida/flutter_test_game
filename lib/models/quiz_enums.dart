// Enum para saber qué tipo de widget de pregunta mostrar
enum QuestionType {
  text, // Pregunta de texto, opciones de texto
  image, // Pregunta de texto, opciones de imagen (ej. Adivina la bandera)
  map // Pregunta de imagen (mapa), opciones de texto (ej. ¿Qué país es este?)
}

// Enum para el modo de juego, útil para el leaderboard
enum QuizMode {
  daily,
  general,
  iq
}