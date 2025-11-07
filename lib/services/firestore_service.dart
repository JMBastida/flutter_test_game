import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:test_juego/models/quiz_enums.dart';
import 'package:test_juego/models/user_score_model.dart';
import 'package:test_juego/services/firebase_auth.dart';

import 'local_storage_service.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final AuthService _authService;

  final LocalStorageService _storageService = LocalStorageService();

  // Usamos "Inyección de Dependencias" pasando el auth service
  FirestoreService({required AuthService authService}) : _authService = authService;

  // --- MÉTODOS DE ESCRITURA ---

  Future<void> submitScore(int score, QuizMode mode) async {
    // 1. Asegurarse de que el usuario está logueado
    final user = await _authService.signInAnonymously();
    if (user == null) {
      print('Error: Usuario no autenticado, no se puede guardar puntuación.');
      return;
    }

    final String username = await _storageService.getUsername();
    // 2. Definir a qué colección va la puntuación
    final collectionName = (mode == QuizMode.daily)
        ? 'leaderboard_daily'
        : 'leaderboard_general';

    // 3. Crear el objeto UserScore
    // TODO: Dejar que el usuario elija su 'username' en Ajustes.
    final userScore = UserScore(
      userId: user.uid,
      username: username,
      score: score,
      timestamp: DateTime.now(),
      mode: mode,
    );

    // 4. Guardar en Firestore
    // Usamos .doc(user.uid) para que cada usuario solo tenga UNA puntuación
    // en el leaderboard (su puntuación más alta, que se sobrescribe).
    try {
      await _db.collection(collectionName)
          .doc(user.uid)
          .set(userScore.toMap());
    } catch (e) {
      print('Error al guardar puntuación: $e');
    }
  }

  // --- MÉTODOS DE LECTURA ---

  Stream<List<UserScore>> getLeaderboardStream(QuizMode mode) {
    final collectionName = (mode == QuizMode.daily)
        ? 'leaderboard_daily'
        : 'leaderboard_general';

    // 1. Apuntar a la colección
    return _db.collection(collectionName)
    // 2. Ordenar por puntuación (de mayor a menor)
        .orderBy('score', descending: true)
    // 3. Limitar a los 50 mejores (por ejemplo)
        .limit(50)
    // 4. Escuchar cambios en tiempo real
        .snapshots()
    // 5. Convertir los datos de Firebase (snapshots) a nuestros objetos Dart
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => UserScore.fromFirestore(doc))
          .toList();
    });
  }
}