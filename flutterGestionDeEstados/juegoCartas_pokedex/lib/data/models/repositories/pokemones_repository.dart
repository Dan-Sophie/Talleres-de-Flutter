import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/data/models/pokemon_model.dart';
import 'dart:math';

class PokemonRepository {
  final String _baseUrl = 'https://pokeapi.co/api/v2/pokemon/';

  /// Obtiene una lista de [count] Pokémon aleatorios y únicos.
  Future<List<PokemonModel>> fetchRandomPokemons(int count) async {
    List<PokemonModel> pokemons = [];
    final Random random = Random();

    // Utilizamos un Set para garantizar que los IDs sean únicos.
    Set<int> selectedIds = {};
    
    // Rango seguro para IDs de Pokémon.
    const int maxPokemonId = 500; 

    // Generamos los IDs únicos necesarios.
    while (selectedIds.length < count) {
      selectedIds.add(random.nextInt(maxPokemonId) + 1);
    }

    List<int> idsToFetch = selectedIds.toList();

    // Realiza todas las llamadas a la API de forma concurrente (Future.wait).
    List<Future<PokemonModel>> fetchFutures = idsToFetch
        .map((id) => _fetchPokemonDetails(id))
        .toList();

    pokemons = await Future.wait(fetchFutures);

    return pokemons;
  }

  /// Método privado para obtener los detalles de un solo Pokémon por ID.
  Future<PokemonModel> _fetchPokemonDetails(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl$id'));

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      return PokemonModel.fromJson(jsonResponse);
    } else {
      // Manejo de errores de HTTP.
      throw Exception(
        'Failed to load Pokémon with ID $id. Status code: ${response.statusCode}',
      );
    }
  }
}
