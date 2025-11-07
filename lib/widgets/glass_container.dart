import 'dart:ui';
import 'package:flutter/material.dart';

class GlassContainer extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;
  final Widget child;
  final VoidCallback? onTap; // Añadido: para que actúe como botón
  final IconData? icon;     // Añadido: para mostrar un icono
  final Color? iconColor;   // Añadido: color del icono

  const GlassContainer({
    super.key,
    required this.width,
    required this.height,
    required this.child,
    this.borderRadius = 30.0,
    this.onTap,
    this.icon,
    this.iconColor,
  });

  @override
  State<GlassContainer> createState() => _GlassContainerState();
}

class _GlassContainerState extends State<GlassContainer> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<AlignmentGeometry> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500), // Duración de la animación del brillo
    )..repeat(reverse: true); // Repite la animación de ida y vuelta

    // Define la animación del brillo: de izquierda a derecha
    _animation = Tween<AlignmentGeometry>(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector( // Envuelve con GestureDetector para el onTap
      onTap: widget.onTap,
      child: Container(
        width: widget.width,
        height: widget.height,
        // Usamos 'ClipRRect' para que el filtro de desenfoque y el brillo
        // respeten los bordes redondeados.
        child: ClipRRect(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: Stack(
            children: [
              // 1. El FILTRO DE DESENFOQUE (El "Vidrio")
              BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 7.0,
                  sigmaY: 7.0,
                ),
                child: Container(
                  color: Colors.transparent,
                ),
              ),

              // 2. El TINTE y el BORDE (El "Bisel")
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1.5,
                  ),
                ),
              ),

              // 3. El REFLEJO/BRILLO ESPECULAR ANIMADO (El "Toque Líquido")
              // Se dibuja *encima* del vidrio.
              // El 'ShaderMask' es clave para que el gradiente sea un 'brillo'.
              AlignTransition( // Mueve el brillo
                alignment: _animation,
                child: ShaderMask(
                  shaderCallback: (bounds) {
                    return LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.0), // Transparente en los bordes
                        Colors.white.withOpacity(0.2), // Blanco suave en el centro
                        Colors.white.withOpacity(0.0),
                      ],
                      stops: const [0.0, 0.5, 1.0], // Posición del brillo
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds);
                  },
                  blendMode: BlendMode.srcATop, // Mantiene la transparencia del fondo
                  child: Container(
                    width: widget.width * 0.8, // El brillo es más pequeño que el contenedor
                    height: widget.height * 0.8,
                    color: Colors.white, // El color base del brillo
                  ),
                ),
              ),

              // 4. El CONTENIDO (Texto e Icono)
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.icon != null) ...[ // Muestra el icono si se proporciona
                      Icon(widget.icon, color: widget.iconColor ?? Colors.white),
                      const SizedBox(width: 8), // Espacio entre icono y texto
                    ],
                    widget.child,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}