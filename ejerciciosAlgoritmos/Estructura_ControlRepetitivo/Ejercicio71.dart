void main() {
  // Datos asignados: [sexo, edad, estado]
  // sexo: "M" = niño, "F" = niña
  // edad en años (usar 0 para menores de 1 año)
  List<List<dynamic>> registros = [
    ["M", 0, "Tachira"],
    ["F", 2, "Distrito Capital"],
    ["M", 5, "Zulia"],
    ["F", 7, "Tachira"],
    ["M", 3, "Bolivar"],
    ["F", 1, "Distrito Capital"],
    ["M", 8, "Aragua"],
    ["F", 4, "Carabobo"],
    ["F", 6, "Tachira"],
    ["FIN", 0, ""] // marca fin de datos
  ];

  // Contadores generales
  int total = 0;
  int tachiraCount = 0;
  int distritoCount = 0;

  // Grupos por edad
  int group1 = 0; // < 1 año
  int group2 = 0; // 1 a 3 años
  int group3 = 0; // 4 a 6 años
  int group4 = 0; // > 6 años

  // Sexo
  int ninosCount = 0;
  int ninasCount = 0;

  // Procesar registros
  for (var reg in registros) {
    String sexo = reg[0];
    int edad = reg[1];
    String estado = reg[2];

    if (sexo == "FIN") break; // fin de datos

    total++;

    // Contar por estado
    if (estado == "Tachira") tachiraCount++;
    if (estado == "Distrito Capital") distritoCount++;

    // Contar por sexo
    if (sexo == "M") ninosCount++;
    if (sexo == "F") ninasCount++;

    // Clasificar por grupo de edad
    if (edad < 1) {
      group1++;
    } else if (edad <= 3) {
      group2++;
    } else if (edad <= 6) {
      group3++;
    } else {
      group4++;
    }
  }

  // Cálculo de porcentajes (con protección contra división por cero)
  double porcTachira = total > 0 ? (tachiraCount * 100) / total : 0;
  double porcDistrito = total > 0 ? (distritoCount * 100) / total : 0;
  double porcNinos = total > 0 ? (ninosCount * 100) / total : 0;
  double porcNinas = total > 0 ? (ninasCount * 100) / total : 0;

  // Resultados
  print("Total de huérfanos: $total\n");

  print("Porcentaje Táchira: ${porcTachira.round()}%");
  print("Porcentaje Distrito Capital: ${porcDistrito.round()}%\n");

  print("Grupo 1 (<1 año): $group1");
  print("Grupo 2 (1 a 3 años): $group2");
  print("Grupo 3 (4 a 6 años): $group3");
  print("Grupo 4 (>6 años): $group4\n");

  print("Niños: $ninosCount (${porcNinos.round()}%)");
  print("Niñas: $ninasCount (${porcNinas.round()}%)");
}










































































