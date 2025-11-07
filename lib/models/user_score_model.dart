import 'package:cloud_firestore/cloud_firestore.dart';
import 'quiz_enums.dart';

class UserScore {
  final String userId;
  final String username;
  final int score;
  final DateTime timestamp;
  final QuizMode mode;

  UserScore({
    required this.userId,
    required this.username,
    required this.score,
    required this.timestamp,
    required this.mode,
  });

  // Factory para crear desde un documento de Firestore
  factory UserScore.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;

    return UserScore(
      userId: doc.id,
      username: data['username'] ?? 'Anónimo',
      score: data['score'] ?? 0,
      // Convierte el Timestamp de Firebase a DateTime de Dart
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      mode: QuizMode.values.firstWhere(
            (e) => e.toString() == 'QuizMode.${data['mode']}',
        orElse: () => QuizMode.general,
      ),
    );
  }

  // Método para convertir a un Mapa para enviar a Firestore
  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'score': score,
      'timestamp': Timestamp.fromDate(timestamp), // Convierte DateTime a Timestamp
      'mode': mode.toString().split('.').last,
    };
  }
}