import 'package:flutter/material.dart';
import 'package:test_juego/l10n/app_localizations.dart';
import 'package:test_juego/models/quiz_enums.dart';
import 'package:test_juego/models/user_score_model.dart';
import 'package:test_juego/services/firestore_service.dart';

import '../services/firebase_auth.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  // Mantenemos el servicio
  final FirestoreService _firestoreService = FirestoreService(authService: AuthService());

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // 1. MANTENEMOS el DefaultTabController para que las pestañas funcionen
    return DefaultTabController(
      length: 2,
      child: SafeArea( // 2. ELIMINAMOS Scaffold/AppBar, usamos SafeArea
        bottom: false, // El padding inferior ya lo da MainScreen
        child: Column( // 3. Usamos Column para poner la TabBar encima del TabBarView
          children: [

            // 4. LA NUEVA TABBAR (dentro del contenido)
            TabBar(
              // 5. Estilos para que se vea bien sobre el fondo oscuro
              labelColor: Colors.white, // Color del texto seleccionado
              unselectedLabelColor: Colors.white.withOpacity(0.7), // Color del texto no seleccionado
              indicatorColor: Colors.white, // Color de la línea de abajo
              indicatorWeight: 3.0,
              tabs: [
                Tab(text: l10n.dailyQuizButton), // "Test Diario"
                Tab(text: l10n.generalQuizButton), // "Modo General"
              ],
            ),

            // 6. El TabBarView debe expandirse para llenar el resto del espacio
            Expanded(
              child: TabBarView(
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

            // 7. Padding al final para que no tape la barra de vidrio
            const SizedBox(height: 100),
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
    return StreamBuilder<List<UserScore>>(
      stream: stream,
      builder: (context, snapshot) {
        // Estado: Cargando
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: Colors.white));
        }

        // Estado: Error
        if (snapshot.hasError) {
          print(snapshot.error);
          return Center(
            child: Text(
              'Error al cargar las puntuaciones.',
              style: TextStyle(color: Colors.white.withOpacity(0.7)),
            ),
          );
        }

        // Estado: Sin datos
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Text(
              'Aún no hay puntuaciones. ¡Sé el primero!',
              style: TextStyle(color: Colors.white.withOpacity(0.7)),
            ),
          );
        }

        // Estado: Datos cargados
        final scores = snapshot.data!;

        return ListView.builder(
          itemCount: scores.length,
          itemBuilder: (context, index) {
            final score = scores[index];
            final rank = index + 1;

            return ListTile(
              // 8. ESTILOS DE TEXTO EN BLANCO
              leading: Text(
                _getRankEmoji(rank),
                style: const TextStyle(fontSize: 24, color: Colors.white),
              ),
              title: Text(
                score.username,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              trailing: Text(
                '${score.score} pts',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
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