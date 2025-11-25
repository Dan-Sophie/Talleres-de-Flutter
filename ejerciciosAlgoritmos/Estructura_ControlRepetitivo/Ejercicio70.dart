void main() {
  // Lista de temperaturas dadas por la estación.
  // Cada par representa (máxima, mínima).
  // La pareja (0,0) indica fin de datos.
  List<List<double>> datos = [
    [20, 15],
    [32, 18],   // Error: 32 fuera del rango
    [25, 14],
    [10, 20],   // Error: 10 mínimo fuera del rango
    [28, 29],
    [0, 0]      // Fin
  ];

  int dias = 0;        // Total de días ingresados
  int errores = 0;     // Total de días con datos fuera del rango
  double sumaMax = 0;  // Suma de máximas válidas
  double sumaMin = 0;  // Suma de mínimas válidas

  for (var par in datos) {
    double max = par[0];
    double min = par[1];

    // Fin del proceso
    if (max == 0 && min == 0) break;

    dias++;

    bool error = false;

    // Validación del rango permitido (14 a 30 °C)
    if (max < 14 || max > 30) error = true;
    if (min < 14 || min > 30) error = true;

    // Si hay error, se contabiliza pero no se acumulan en las medias
    if (error) {
      errores++;
    } else {
      sumaMax += max;
      sumaMin += min;
    }
  }

  int diasValidos = dias - errores;

  // Cálculo de medias usando solo días válidos
  double mediaMax = diasValidos > 0 ? sumaMax / diasValidos : 0;
  double mediaMin = diasValidos > 0 ? sumaMin / diasValidos : 0;

  // Porcentaje de errores
  double porcentajeErrores = dias > 0 ? (errores * 100) / dias : 0;

  print("Días ingresados: $dias");
  print("Media máxima: ${mediaMax.round()}");
  print("Media mínima: ${mediaMin.round()}");
  print("Errores: $errores");
  print("Porcentaje de errores: ${porcentajeErrores.round()}%");
}








































































