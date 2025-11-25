void main() {
  // Notas de ejemplo: -1 indica que no presentó
  List<double> mat = [12, 8, 15, 10, 18, 9];
  List<double> prog = [14, 7, 16, 12, 19, 10];
  List<double> ing = [13, -1, 14, 11, 18, -1];

  double minProg = prog[0];
  int noIngles = 0;
  int siIngles = 0;
  int aprobaronTodas = 0;
  double sumaProg = 0;
  int reprobMat = 0;
  int presentaronMat = 0;

  for (int i = 0; i < mat.length; i++) {
    // Nota menor de Programación
    if (prog[i] < minProg) minProg = prog[i];

    // Inglés
    if (ing[i] == -1)
      noIngles++;
    else
      siIngles++;

    // Aprobaron todas
    if (mat[i] >= 10 && prog[i] >= 10 && ing[i] >= 10) aprobaronTodas++;

    // Promedio Programación
    sumaProg += prog[i];

    // Matemática
    if (mat[i] >= 0) {
      presentaronMat++;
      if (mat[i] < 10) reprobMat++;
    }
  }

  double promedioProg = sumaProg / prog.length;
  double porcentajeNoIngles = siIngles > 0 ? (noIngles / siIngles) * 100 : 0;
  double porcentajeReprobMat = presentaronMat > 0 ? (reprobMat / presentaronMat) * 100 : 0;

  print('a. Nota menor de Programación: ${minProg.round()}');
  print('b. Porcentaje que no presentaron inglés: ${porcentajeNoIngles.round()}%');
  print('c. Alumnos que aprobaron todas las materias: $aprobaronTodas');
  print('d. Promedio general en Programación: ${promedioProg.round()}');
  print('e. Porcentaje que reprobaron Matemática: ${porcentajeReprobMat.round()}%');
}


























































