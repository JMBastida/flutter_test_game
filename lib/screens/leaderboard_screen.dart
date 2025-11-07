import 'package:flutter/material.dart';
import 'package:test_juego/l10n/app_localizations.dart';
import 'package:test_juego/models/quiz_enums.dart';
import 'package:test_juego/models/user_score_model.dart';
import 'package:test_juego/services/firebase_auth.dart';
import 'package:test_juego/services/firestore_service.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  // Inicializamos los servicios
  // (En un proyecto más grande, usaríamos un Provider/GetIt para esto)
  final FirestoreService _firestoreService = FirestoreService(authService: AuthService());

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Usamos DefaultTabController para manejar las pestañas
    return DefaultTabController(
      length: 2, // 2 pestañas: Diario y General
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.leaderboardButton), // "Clasificación"
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.dailyQuizButton), // "Test Diario"
              Tab(text: l10n.generalQuizButton), // "Modo General"
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Pestaña 1: Leaderboard Diario
            _LeaderboardList(
              stream: _firestoreService.getLeaderboardStream(QuizMode.daily),
            ),
            // Pestaña 2: Leaderboard General
            _LeaderboardList(
              stream: _firestoreService.getLeaderboardStream(QuizMode.general),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget reutilizable para mostrar la lista de puntuaciones
class _LeaderboardList extends StatelessWidget {
  final Stream<List<UserScore>> stream;

  const _LeaderboardList({required this.stream});

  @override
  Widget build(BuildContext context) {
    // StreamBuilder se reconstruye automáticamente cuando llegan datos nuevos
    return StreamBuilder<List<UserScore>>(
      stream: stream,
      builder: (context, snapshot) {
        // Estado: Cargando
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // Estado: Error
        if (snapshot.hasError) {
          print(snapshot.error);
          return const Center(child: Text('Error al cargar las puntuaciones.'));
        }

        // Estado: Sin datos
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Aún no hay puntuaciones. ¡Sé el primero!'));
        }

        // Estado: Datos cargados
        final scores = snapshot.data!;

        return ListView.builder(
          itemCount: scores.length,
          itemBuilder: (context, index) {
            final score = scores[index];
            final rank = index + 1;

            return ListTile(
              // Medalla para el Top 3
              leading: Text(
                _getRankEmoji(rank),
                style: const TextStyle(fontSize: 24),
              ),
              title: Text(
                score.username,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: Text(
                '${score.score} pts',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Helper para mostrar emojis en el ranking
  String _getRankEmoji(int rank) {
    switch (rank) {
      case 1:
        return '🥇';
      case 2:
        return '🥈';
      case 3:
        return '🥉';
      default:
        return '$rank.';
    }
  }
}