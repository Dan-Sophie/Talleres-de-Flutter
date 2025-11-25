import 'dart:math';

void main() {
  const double G = 6.67259e-11; 
  const double Mearth = 5.97e24; 

  // Tipamos correctamente la lista
  final List<List<dynamic>> satellites = [
    ['Canadá 1', 'Canadá', 8300.0, 31200000.0],
    ['Alfa 1', 'Chile', 5500.0, 36000000.0],
    ['Boby 4', 'EE.UU.', 12000.0, 33450000.0],
    ['Che 3', 'Argentina', 3350.0, 34200000.0],
  ];

  List<double> forces = [];
  double sumaMasas = 0;
  double sumaFuerzas = 0;
  double minAlt = double.infinity;
  double maxAlt = -double.infinity;
  double maxMass = -double.infinity;

  for (var s in satellites) {
    double m = s[2] as double; // casteo
    double r = s[3] as double; // casteo

    double F = G * m * Mearth / pow(r, 2);
    forces.add(F);
    sumaFuerzas += F;
    sumaMasas += m;

    if (m > maxMass) maxMass = m;
    if (r < minAlt) minAlt = r;
    if (r > maxAlt) maxAlt = r;
  }

  double mayorF = forces.reduce((a, b) => a > b ? a : b);
  double menorF = forces.reduce((a, b) => a < b ? a : b);
  double promedioF = sumaFuerzas / forces.length;
  double promedioMasa = sumaMasas / satellites.length;

  print('Resultados:');
  print('Mayor fuerza: ${round(mayorF)} N');
  print('Menor fuerza: ${round(menorF)} N');
  print('Fuerza promedio: ${round(promedioF)} N');
  print('Mayor masa satélite: ${round(maxMass)} kg');
  print('Masa promedio: ${round(promedioMasa)} kg');
  print('Menor altura: ${round(minAlt)} m');
  print('Mayor altura: ${round(maxAlt)} m');
}

int round(double x) => x.round();











































































