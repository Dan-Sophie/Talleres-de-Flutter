void main() {
  int NT = 23; // total de preguntas

  // Aquí pongo los PT de cada cuestionario (los sumas tú mismo)
  int PT1 = 90;
  int PT2 = 85;
  int PT3 = 100;
  int PT4 = 70;
  int PT5 = 95;

  // Promedios
  double P1 = PT1 / NT;
  double P2 = PT2 / NT;
  double P3 = PT3 / NT;
  double P4 = PT4 / NT;
  double P5 = PT5 / NT;

  // Sumar todos los promedios
  double suma = P1 + P2 + P3 + P4 + P5;
  double promedioGeneral = suma / 5;

  // Encontrar el mayor
  double maxProm = P1;
  int numMax = 1;

  if (P2 > maxProm) { maxProm = P2; numMax = 2; }
  if (P3 > maxProm) { maxProm = P3; numMax = 3; }
  if (P4 > maxProm) { maxProm = P4; numMax = 4; }
  if (P5 > maxProm) { maxProm = P5; numMax = 5; }

  // Encontrar el menor
  double minProm = P1;
  int numMin = 1;

  if (P2 < minProm) { minProm = P2; numMin = 2; }
  if (P3 < minProm) { minProm = P3; numMin = 3; }
  if (P4 < minProm) { minProm = P4; numMin = 4; }
  if (P5 < minProm) { minProm = P5; numMin = 5; }

  // Contadores para porcentajes
  int menores3 = 0;
  int mayores4 = 0;
  int entre45y5 = 0;

  if (P1 < 3) menores3++;  if (P1 > 4) mayores4++;  if (P1 >= 4.5) entre45y5++;
  if (P2 < 3) menores3++;  if (P2 > 4) mayores4++;  if (P2 >= 4.5) entre45y5++;
  if (P3 < 3) menores3++;  if (P3 > 4) mayores4++;  if (P3 >= 4.5) entre45y5++;
  if (P4 < 3) menores3++;  if (P4 > 4) mayores4++;  if (P4 >= 4.5) entre45y5++;
  if (P5 < 3) menores3++;  if (P5 > 4) mayores4++;  if (P5 >= 4.5) entre45y5++;

  double porcentajeA = (mayores4 == 0) ? 0 : (menores3 / mayores4) * 100;
  double porcentajeB = (entre45y5 / 5) * 100;

  print("Promedio general: $promedioGeneral");
  print("Promedio más alto: $maxProm (Cuestionario $numMax)");
  print("Promedio más bajo: $minProm (Cuestionario $numMin)");
  print("Porcentaje (<3 respecto a >4): $porcentajeA%");
  print("Porcentaje (4.5 a 5 respecto al total): $porcentajeB%");
}

















































