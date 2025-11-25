import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart'; 
import 'package:flutter_application_1/data/models/repositories/pokemones_repository.dart';
import '../../domain/entities/card_entity.dart';

// GameProvider es como el cerebro del juego. Guarda las cartas, el puntaje y maneja las reglas.
class GameProvider extends ChangeNotifier {
  final PokemonRepository _repository = PokemonRepository();

  // Siempre habrá 8 pares, lo que significa 16 cartas en total.
  static const int _numberOfPairs = 8; 

  // --- Cosas que el juego necesita recordar ---
  List<CardEntity> _cards = []; // La lista de todas las cartas en el tablero.
  bool _isLoading = true;      // Nos dice si la aplicación está esperando las cartas de internet.
  int _score = 0;              // El número de pares encontrados.
  int _taps = 0;               // Cuántas veces hemos intentado voltear una carta.

  // Estas son las dos cartas que el jugador volteó en el turno actual.
  CardEntity? _firstCard;
  CardEntity? _secondCard;

  // --- Dejar que la pantalla vea el estado ---
  List<CardEntity> get cards => _cards;
  bool get isLoading => _isLoading;
  int get score => _score;
  int get taps => _taps;

  // ¿Ya se encontraron todos los pares? (Para saber si el juego terminó).
  bool get isGameOver =>
      _cards.isNotEmpty && _cards.every((card) => card.isMatched);

  // --- Cómo hacer funcionar el juego ---

  /// Prepara el juego: pide los Pokémon y coloca las cartas en el tablero.
  Future<void> initializeGame() async {
    // Ponemos todos los contadores y estados a cero antes de empezar.
    _isLoading = true;
    _score = 0;
    _taps = 0;
    _firstCard = null;
    _secondCard = null;
    notifyListeners(); 

    try {
      // Pedimos los Pokémon únicos (8 de ellos).
      final uniquePokemons = await _repository.fetchRandomPokemons(
        _numberOfPairs,
      );

      // Creamos dos cartas por cada Pokémon y las ponemos en la lista.
      _cards = uniquePokemons.expand((pokemon) {
        final uniqueId = pokemon.id;
        final card1 = CardEntity(pokemon: pokemon, uniquePairId: uniqueId);
        final card2 = card1.copyWith(); // Hacemos una copia para el par.
        return [card1, card2];
      }).toList();

      // Mezclamos las cartas para que no estén ordenadas.
      _cards.shuffle(Random());
    } catch (e) {
      print('Error al inicializar el juego: $e');
    }

    _isLoading = false;
    notifyListeners(); // Avisamos que el tablero ya está listo.
  }

  /// Esto pasa cada vez que el jugador toca una carta.
  void onCardTapped(int index) {
    // Si la carta ya está volteada o esperando, o si ya hay dos cartas, no hacemos nada.
    if (_isLoading || _cards[index].isFaceUp || _cards[index].isMatched) {
      return;
    }
    if (_firstCard != null && _secondCard != null) {
      return;
    }

    _taps++;
    _cards[index].isFaceUp = true;
    final tappedCard = _cards[index];

    if (_firstCard == null) {
      _firstCard = tappedCard; // Es la primera carta volteada.
    } else {
      _secondCard = tappedCard; // Es la segunda carta volteada.
      // Esperamos un poquito (0.7 segundos) y luego vemos si son un par.
      Timer(const Duration(milliseconds: 700), _checkForMatch);
    }

    notifyListeners();
  }

  /// Revisa si las dos cartas volteadas son iguales.
  void _checkForMatch() {
    if (_firstCard == null || _secondCard == null) return;

    // Si los IDs coinciden, ¡encontramos un par!
    if (_firstCard!.uniquePairId == _secondCard!.uniquePairId) {
      // Las marcamos para que se queden visibles.
      _firstCard!.isMatched = true;
      _secondCard!.isMatched = true;
      _score++;
    } else {
      // Si no coinciden, las volteamos de nuevo (boca abajo).
      _firstCard!.isFaceUp = false;
      _secondCard!.isFaceUp = false;
    }

    // Olvidamos cuáles eran las cartas para que el jugador pueda empezar un nuevo turno.
    _firstCard = null;
    _secondCard = null;

    notifyListeners(); // La pantalla se actualiza con los nuevos cambios.
  }

  /// Reinicia el juego, volviendo a llamar a la función de inicializar.
  void resetGame() {
    initializeGame();
  }
}