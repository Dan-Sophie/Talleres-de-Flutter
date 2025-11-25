import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/card_widget.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokémon Match Game'),
        // CAMBIO 1: Rojo Oscuro Profundo para la AppBar
        backgroundColor: const Color(0xFFB71C1C), 
        foregroundColor: Colors.white, 
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => gameProvider.resetGame(),
            tooltip: 'Reiniciar Juego',
          ),
        ],
      ),
      body: _buildBody(gameProvider),
    );
  }

  Widget _buildBody(GameProvider provider) {
    if (provider.isLoading) {
      // Muestra la carga inicial de datos.
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.isGameOver) {
      // Muestra la pantalla de victoria/fin del juego.
      return _buildGameOver(provider);
    }

    // Estructura principal del tablero y marcador.
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildScoreboard(provider),
          const SizedBox(height: 20),
          // Grid principal del juego.
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                // Configuración para 3 cartas por fila (tamaño más grande).
                crossAxisCount: 3, 
                crossAxisSpacing: 12.0, 
                mainAxisSpacing: 12.0,  
                childAspectRatio: 0.85, 
              ),
              itemCount: provider.cards.length,
              itemBuilder: (context, index) {
                final card = provider.cards[index];

                // Maneja el toque de la carta y pasa la entidad al CardWidget.
                return GestureDetector(
                  onTap: () => provider.onCardTapped(index),
                  child: CardWidget(card: card), 
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Muestra la puntuación actual y el número de intentos.
 Widget _buildScoreboard(GameProvider provider) {
    // Usamos el mismo rojo oscuro como color de acento
    const colorAccent = Color(0xFFB71C1C); 
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text(
          'Pares: ${provider.score}',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: colorAccent),
        ),
        Text(
          'Intentos: ${provider.taps}',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: colorAccent),
        ),
      ],
    );
  }

  // Pantalla que se muestra al completar el juego.
 Widget _buildGameOver(GameProvider provider) {
    const colorAccent = Color(0xFFB71C1C);
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            '¡Felicidades, Atrapaste a todos!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: colorAccent, // Usamos el rojo oscuro
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            'Pares totales: ${provider.score}',
            style: const TextStyle(fontSize: 22, color: colorAccent),
          ),
          Text(
            'Intentos totales: ${provider.taps}',
            style: const TextStyle(fontSize: 22, color: colorAccent),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            icon: const Icon(Icons.refresh, color: Colors.white),
            label: const Text('Jugar de Nuevo', style: TextStyle(color: Colors.white)),
            onPressed: () => provider.resetGame(),
            style: ElevatedButton.styleFrom(
              backgroundColor: colorAccent, // Botón rojo oscuro
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              textStyle: const TextStyle(fontSize: 20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ),
    );
  }
}