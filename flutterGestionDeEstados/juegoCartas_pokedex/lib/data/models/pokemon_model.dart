class PokemonModel {
  final int id;
  final String name;
  final String imageUrl;

  PokemonModel({
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    // Nota: La imagen se extrae de la ruta 'sprites' -> 'front_default' del JSON de la PokeAPI.
    final sprites = json['sprites'] as Map<String, dynamic>?;
    final imageUrl = sprites?['front_default'] as String? ?? '';

    final name = json['name'] as String;
    // Capitaliza la primera letra del nombre.
    final capitalizedName = name.substring(0, 1).toUpperCase() + name.substring(1);

    return PokemonModel(
      id: json['id'] as int,
      name: capitalizedName,
      imageUrl: imageUrl,
    );
  }
}