void main() {
  var estados = [
    {
      "nombre": "Estado A",
      "municipios": [120000, 85000, 94000, 78000]
    },
    {
      "nombre": "Estado B",
      "municipios": [200000, 180000, 150000]
    },
    {
      "nombre": "Estado C",
      "municipios": [95000, 102000, 110000, 120000, 87000]
    },
    {
      "nombre": "Estado D",
      "municipios": [300000, 250000]
    },
    {
      "nombre": "Estado E",
      "municipios": [70000, 65000, 90000]
    }
  ];

  double totalPais = 5000000;

  double mayorPob = -1;
  String estadoMayor = "";

  double menorPob = double.infinity;
  String estadoMenor = "";

  double sumaEstados = 0;

  for (var est in estados) {
    // CASTEO OBLIGATORIO
    String nombre = est["nombre"] as String;
    List<int> municipios = est["municipios"] as List<int>;

    int totalEstado = 0;
    for (int hab in municipios) {
      totalEstado += hab;
    }

    print("\n$totalEstado habitantes en $nombre");

    if (totalEstado > mayorPob) {
      mayorPob = totalEstado.toDouble();
      estadoMayor = nombre;
    }

    if (totalEstado < menorPob) {
      menorPob = totalEstado.toDouble();
      estadoMenor = nombre;
    }

    sumaEstados += totalEstado;
  }

  double porcentaje = ((sumaEstados / totalPais) * 100).round().toDouble();
  double promedio = (sumaEstados / estados.length).round().toDouble();

  print("\nRESULTADOS");
  print("Estado con mayor población: $estadoMayor con $mayorPob habitantes");
  print("Estado con menor población: $estadoMenor con $menorPob habitantes");
  print("Porcentaje respecto al total del país: $porcentaje%");
  print("Promedio de habitantes por Estado: $promedio");
}





















































































