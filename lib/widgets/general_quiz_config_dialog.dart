import 'package:flutter/material.dart';
import 'package:test_juego/l10n/app_localizations.dart';
import 'package:test_juego/models/quiz_config_model.dart';

class GeneralQuizConfigDialog extends StatefulWidget {
  const GeneralQuizConfigDialog({super.key});

  @override
  State<GeneralQuizConfigDialog> createState() => _GeneralQuizConfigDialogState();
}

class _GeneralQuizConfigDialogState extends State<GeneralQuizConfigDialog> {
  // Valores por defecto
  int _questionCount = 10;
  int _lives = 3;

  // Opciones para las vidas (índices: 0, 1, 2)
  final List<int> _liveOptions = [1, 3, 5];
  // Control para los ToggleButtons
  List<bool> _selectedLives = [false, true, false]; // 3 vidas por defecto

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.configQuizTitle), // "Configurar Partida"
      content: Column(
        mainAxisSize: MainAxisSize.min, // Para que el dialog no sea gigante
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // --- Selector de Vidas ---
          Text(l10n.configLives, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Center(
            child: ToggleButtons(
              isSelected: _selectedLives,
              onPressed: (index) {
                setState(() {
                  // Lógica para que solo uno esté seleccionado
                  for (int i = 0; i < _selectedLives.length; i++) {
                    _selectedLives[i] = (i == index);
                  }
                  // Actualiza el valor de vidas
                  _lives = _liveOptions[index];
                });
              },
              borderRadius: BorderRadius.circular(10),
              children: const [
                Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('1')),
                Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('3')),
                Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('5')),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // --- Selector de Preguntas ---
          Text(l10n.configQuestionCount, style: const TextStyle(fontWeight: FontWeight.bold)),

          // Mostramos el valor actual encima del slider
          Text(
            _questionCount.toString(),
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),

          Slider(
            value: _questionCount.toDouble(),
            min: 5,
            max: 20,
            divisions: 3, // (20-5)/5 = 3 secciones (5, 10, 15, 20)
            label: _questionCount.toString(),
            onChanged: (newValue) {
              setState(() {
                _questionCount = newValue.round();
              });
            },
          ),
        ],
      ),
      actions: [
        // Botón de Cancelar (opcional, pero buena UX)
        TextButton(
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel), // Texto de "Cancelar" localizado
          onPressed: () {
            Navigator.of(context).pop(); // Cierra el dialog sin devolver nada
          },
        ),

        // Botón de Empezar
        FilledButton.icon(
          icon: const Icon(Icons.play_arrow),
          label: Text(l10n.startButton), // "Empezar"
          onPressed: () {
            // Crea el objeto de configuración
            final config = QuizConfig(
              lives: _lives,
              questionCount: _questionCount,
            );
            // Cierra el dialog y devuelve la configuración
            Navigator.of(context).pop(config);
          },
        ),
      ],
    );
  }
}