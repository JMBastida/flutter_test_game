import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

// 1. Importa las 3 pantallas que mostraremos
import 'package:test_juego/screens/home_screen.dart';
import 'package:test_juego/screens/leaderboard_screen.dart';
import 'package:test_juego/screens/settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // 2. Estado para saber qué pestaña está seleccionada
  int _selectedIndex = 0;

  Alignment _backgroundAlignment = Alignment.centerLeft;

  // 3. Lista de las páginas que se mostrarán
  static const List<Widget> _pages = <Widget>[
    HomeScreen(), // Índice 0
    LeaderboardScreen(), // Índice 1
    SettingsScreen(), // Índice 2
  ];

  // 4. Función para cambiar de página
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      // 2. ACTUALIZA LA ALINEACIÓN BASÁNDOTE EN LA PESTAÑA SELECCIONADA
      switch (index) {
        case 0: // Home
          _backgroundAlignment = Alignment.centerLeft;
          break;
        case 1: // Leaderboard (centro)
          _backgroundAlignment = Alignment.center;
          break;
        case 2: // Settings (derecha)
          _backgroundAlignment = Alignment.centerRight;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // 5. El fondo degradado sobre el que se verá el vidrio
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600), // Velocidad de la animación
      curve: Curves.linear,
      decoration: BoxDecoration(
        image: DecorationImage(
          // 6. Apunta a la imagen que añadiste
          image: const AssetImage('assets/images/bokeh-lights-3064.jpg'),
          // 7. Asegura que la imagen cubra toda la pantalla
          fit: BoxFit.cover,
          alignment: _backgroundAlignment,
          opacity: 0.8,
          scale: 5,
        ),
        /*gradient: LinearGradient(
          colors: [Colors.white, Colors.purple.shade800],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),*/
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent, // ¡El Scaffold DEBE ser transparente!

        body: Stack( // 6. Usamos un Stack para poner la barra "encima" de la página
          children: [

            // 7. La página actual
            IndexedStack( // IndexedStack mantiene el estado de las páginas
              index: _selectedIndex,
              children: _pages,
            ),

            // 8. LA BARRA DE NAVEGACIÓN DE VIDRIO LÍQUIDO
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 30.0, left: 20, right: 20),
                // 9. Capa de renderizado (Mejor Práctica)
                child: LiquidGlassLayer(
                  settings: const LiquidGlassSettings(
                    thickness: 15,
                    blur: 15.0, // El desenfoque del vidrio
                    glassColor: Color(0x30FFFFFF), // Tinte blanco sutil
                  ),
                  // 10. Grupo de fusión (Efecto "Lava lamp")
                  child: LiquidGlassBlendGroup(
                    blend: 25, // Cuánto se "derriten" las formas
                    child: Container(
                      height: 70,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      // El contenedor de la barra es un vidrio redondeado
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildNavItem(icon: Icons.home_rounded, index: 0),
                          _buildNavItem(icon: Icons.leaderboard_rounded, index: 1),
                          _buildNavItem(icon: Icons.settings_rounded, index: 2),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 11. Helper para construir cada icono de la barra
  Widget _buildNavItem({required IconData icon, required int index}) {
    final bool isSelected = (_selectedIndex == index);

    // Cada icono es un botón de vidrio que se "fusiona"
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: LiquidGlass.grouped(
        shape: LiquidRoundedSuperellipse(borderRadius: 30),
        child: GlassGlow( // Efecto de brillo al tocar
          glowColor: Colors.white.withOpacity(0.15),
          child: SizedBox(
            width: 60,
            height: 60,
            child: Icon(
              icon,
              // El icono seleccionado es blanco, el resto es semitransparente
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
              size: 30,
            ),
          ),
        ),
      ),
    );
  }
}