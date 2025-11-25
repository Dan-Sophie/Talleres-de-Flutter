import 'dart:math';
import 'package:flutter/material.dart';
import '../../domain/entities/card_entity.dart';

// Este widget es la carta individual del juego.
class CardWidget extends StatelessWidget {
  final CardEntity card;

  const CardWidget({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    // Si la carta está volteada o emparejada, debe girar 180 grados (pi).
    final targetAngle = (card.isFaceUp || card.isMatched) ? pi : 0.0;

    // TweenAnimationBuilder maneja la animación de giro suavemente.
    return TweenAnimationBuilder<double>(
      // Le dice a Flutter que cambie el ángulo de 0 a 180 (o viceversa) en 0.4 segundos.
      tween: Tween<double>(begin: targetAngle, end: targetAngle),
      duration: const Duration(milliseconds: 400),
      key: ValueKey(targetAngle),
      builder: (context, angle, child) {
        // Verifica si la carta está a menos de 90 grados (mostrando el dorso).
        final bool isBack = angle < (pi / 2);

        return Transform(
          // Esto aplica el efecto 3D de giro.
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.002)
            ..rotateY(angle), // Rota la carta en el eje Y (como si fuera una puerta).
          alignment: Alignment.center,
          // Muestra la cara de POKÉDEX o la cara del Pokémon dependiendo de la rotación.
          child: isBack ? _buildBackFace() : _buildFrontFace(),
        );
      },
    );
  }

  //El Frente de la Carta (donde está el Pokémon)

  Widget _buildFrontFace() {
    // Rota el contenido interno para que no se vea al revés al voltearse.
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()..rotateY(pi),
      child: Container(
        decoration: _getCardDecoration(isFront: true),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                // Muestra la imagen del Pokémon desde internet.
                child: Image.network(
                  card.pokemon.imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(
                      Icons.sentiment_dissatisfied,
                      color: Colors.redAccent,
                      size: 30,
                    ),
                  ),
                  // Muestra una ruedita de carga mientras la imagen baja.
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                        color: Colors.grey.shade400,
                      ),
                    );
                  },
                ),
              ),
            ),
            // Muestra el nombre del Pokémon en la parte inferior.
            Padding(
              padding: const EdgeInsets.only(bottom: 6.0),
              child: Text(
                card.pokemon.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: Color(0xFF333333),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //El Dorso de la Carta (donde dice POKÉDEX) 

  Widget _buildBackFace() {
    return Container(
      decoration: _getCardDecoration(isFront: false),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.catching_pokemon, 
              size: 48, 
              color: Color(0xFF424242), 
            ),
            SizedBox(height: 8), 
            Text(
              'POKÉDEX', 
              style: TextStyle(
                //Gris Oscuro para el texto
                color: Color(0xFF424242), 
                fontWeight: FontWeight.bold,
                letterSpacing: 2, 
                fontSize: 11,
              ),
            )
          ],
        ),
      ),
    );
  }

  // Define cómo se ve el borde, color y sombra de la carta.
  BoxDecoration _getCardDecoration({required bool isFront}) {
    return BoxDecoration(
      color: isFront ? const Color(0xFFF8F8F8) : const Color(0xFFE8F5E9), 
      borderRadius: BorderRadius.circular(12.0),
      border: Border.all(
        color: card.isMatched ? Colors.teal.shade400 : Colors.grey.shade300,
        width: card.isMatched ? 3.0 : 1.0,
      ),
      boxShadow: [
        BoxShadow(
          color: const Color.fromRGBO(0, 0, 0, 0.1), 
          spreadRadius: 1,
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }
}