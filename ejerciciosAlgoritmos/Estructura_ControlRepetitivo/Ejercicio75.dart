void main() {
  // Datos fijos: cada mapa tiene nombre, peso anterior y 10 lecturas
  final List<Map<String, Object>> personas = [
    {
      "n": "Carlos",
      "pa": 82.0,
      "b": [82.5, 82.3, 82.1, 82.4, 82.2, 82.6, 82.5, 82.3, 82.4, 82.2]
    },
    {
      "n": "Maria",
      "pa": 70.0,
      "b": [69.8, 69.7, 69.9, 69.6, 69.8, 69.7, 69.5, 69.6, 69.7, 69.8]
    },
    {
      "n": "Luis",
      "pa": 95.0,
      "b": [94.4, 94.5, 94.3, 94.6, 94.4, 94.5, 94.3, 94.4, 94.6, 94.5]
    },
    {
      "n": "Ana",
      "pa": 60.0,
      "b": [60.2, 60.3, 60.1, 60.0, 60.2, 60.1, 60.3, 60.0, 60.1, 60.2]
    },
    {
      "n": "Jorge",
      "pa": 88.0,
      "b": [88.5, 88.4, 88.6, 88.5, 88.3, 88.4, 88.6, 88.5, 88.4, 88.3]
    }
  ];

  for (var p in personas) {
    // Casts explícitos para que Dart sepa los tipos
    final String nombre = p["n"] as String;
    final double pesoAnterior = (p["pa"] as num).toDouble();
    final List<double> lecturas = (p["b"] as List).cast<double>();

    // Sumar lecturas de forma segura
    final double suma =
        lecturas.fold(0.0, (double acc, double x) => acc + x);

    final double promedio = suma / lecturas.length;

    // Diferencia redondeada al entero más cercano
    final int diff = (promedio - pesoAnterior).round();

    if (diff > 0) {
      print("$nombre SUBIÓ $diff kg");
    } else if (diff < 0) {
      print("$nombre BAJÓ ${diff.abs()} kg");
    } else {
      print("$nombre se mantuvo igual.");
    }
  }
}



















































































