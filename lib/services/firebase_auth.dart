import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Obtiene el usuario actual (si está logueado)
  User? get currentUser => _auth.currentUser;

  // Stream para escuchar cambios de autenticación (login/logout)
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Método principal: Iniciar sesión anónimamente
  Future<User?> signInAnonymously() async {
    try {
      // Si el usuario ya está logueado, devuélvelo
      if (currentUser != null) {
        return currentUser;
      }
      // Si no, crea una nueva cuenta anónima
      final userCredential = await _auth.signInAnonymously();
      return userCredential.user;
    } catch (e) {
      print('Error al iniciar sesión anónimamente: $e');
      return null;
    }
  }

  // (Opcional) Cerrar sesión
  Future<void> signOut() async {
    await _auth.signOut();
  }
}