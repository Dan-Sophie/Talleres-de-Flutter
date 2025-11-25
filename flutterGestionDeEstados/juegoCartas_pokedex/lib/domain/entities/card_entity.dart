import '../../data/models/pokemon_model.dart';

class CardEntity {
  final PokemonModel pokemon;

  /// Indica si la carta está actualmente volteada (visible al jugador).
  bool isFaceUp; 
  
  /// Indica si la carta ya fue emparejada y debe permanecer visible permanentemente.
  bool isMatched; 

  /// ID que identifica el par de cartas. Dos cartas con el mismo ID son un match.
  final int uniquePairId;

  CardEntity({
    required this.pokemon,
    required this.uniquePairId,
    this.isFaceUp = false,
    this.isMatched = false,
  });

  /// Crea una copia de esta entidad, ideal para generar los pares iniciales.
  CardEntity copyWith({bool? isFaceUp, bool? isMatched}) {
    return CardEntity(
      pokemon: pokemon,
      uniquePairId: uniquePairId,
      isFaceUp: isFaceUp ?? this.isFaceUp,
      isMatched: isMatched ?? this.isMatched,
    );
  }
}
