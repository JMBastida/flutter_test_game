import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:lottie/lottie.dart'; // <--- Importa Lottie
// import 'package:liquid_glass_renderer/experimental.dart'; // <--- Ya no necesitamos Glassify aquí
import 'package:provider/provider.dart';
import 'package:test_juego/firebase_options.dart';
import 'package:test_juego/screens/main_screen.dart';
import 'package:test_juego/state/locale_provider.dart';
import 'package:test_juego/state/theme_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeAndNavigate();
  }

  Future<void> _initializeAndNavigate() async {
    // Inicializa Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // Carga las preferencias del usuario (tema e idioma)
    await context.read<ThemeProvider>().loadTheme();
    await context.read<LocaleProvider>().loadLocale();

    // 1. Duración mínima para la animación Lottie (ajusta según tu animación)
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // 2. Nuevo Fondo: Un degradado simple para que la animación Lottie resalte
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          // 6. Apunta a la imagen que añadiste
          image: const AssetImage('assets/images/vertical_wall.jpg'),
          // 7. Asegura que la imagen cubra toda la pantalla
          fit: BoxFit.cover,
          alignment: Alignment.centerLeft,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 3. LA ANIMACIÓN LOTTIE
              Lottie.asset(
                'assets/animations/quiz_bump.json', // <-- ¡RUTA DE TU ARCHIVO LOTTIE!
                width: 250, // Ajusta el tamaño
                height: 250, // Ajusta el tamaño
                fit: BoxFit.contain,
                repeat: true, // Repite la animación hasta que se cargue
              ),
              const SizedBox(height: 20),

              // 4. Texto de Carga (Opcional, pero bueno para el usuario)
              Text(
                'Loading ...',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}