import 'dart:math';

void main() {
  final int numCuestionarios = 64;
  final int numPreguntas = 23;
  Random rnd = Random();

  List<double> promedios = [];

  int contInferior3 = 0;
  int contSuperior4 = 0;
  int contEntre4_5y5 = 0;

  double sumaPromedios = 0;
  double maxPromedio = 0;
  double minPromedio = 5;
  int numMax = 0;
  int numMin = 0;

  for (int i = 0; i < numCuestionarios; i++) {
    double sumaPuntos = 0;

    for (int j = 0; j < numPreguntas; j++) {
      sumaPuntos += rnd.nextInt(5) + 1; // Respuesta entre 1 y 5
    }

    double promedio = sumaPuntos / numPreguntas;
    promedios.add(promedio);

    sumaPromedios += promedio;

    // Máximo y mínimo
    if (promedio > maxPromedio) {
      maxPromedio = promedio;
      numMax = i + 1;
    }
    if (promedio < minPromedio) {
      minPromedio = promedio;
      numMin = i + 1;
    }

    // Contadores para porcentajes
    if (promedio < 3) contInferior3++;
    if (promedio > 4) contSuperior4++;
    if (promedio >= 4.5 && promedio <= 5) contEntre4_5y5++;
  }

  double promedioGeneral = sumaPromedios / numCuestionarios;

  double porcentajeInferior3SobreSuperior4 =
      contSuperior4 > 0 ? (contInferior3 / contSuperior4) * 100 : 0;

  double porcentajeEntre4_5y5 = (contEntre4_5y5 / numCuestionarios) * 100;

  print('\nResultados finales:');
  print('Promedio general: ${promedioGeneral.round()}');
  print('Promedio más alto: ${maxPromedio.round()} (Cuestionario $numMax)');
  print('Promedio más bajo: ${minPromedio.round()} (Cuestionario $numMin)');
  print(
      'Porcentaje cuestionarios <3 respecto a >4: ${porcentajeInferior3SobreSuperior4.round()} %');
  print('Porcentaje cuestionarios entre 4.5 y 5: ${porcentajeEntre4_5y5.round()} %');
}






















































