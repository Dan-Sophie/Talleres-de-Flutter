void main() {
  // Datos de ejemplo: [actividad, localización, trabajadores]
  List<List<int>> empresas = [
    [1, 1, 20],
    [2, 3, 50],
    [3, 2, 80],
    [3, 2, 40],
    [1, 4, 10],
    [2, 1, 60],
  ];

  int total = empresas.length;

  // i) Porcentaje de empresas agrícolas (actividad = 1)
  int agri = 0;
  for (var e in empresas) {
    if (e[0] == 1) agri++;
  }
  double porcAgri = (agri / total) * 100;

  // ii) Porcentaje de mineras del sur (actividad=3, localización=2)
  int mineras = 0;
  int minerasSur = 0;
  for (var e in empresas) {
    if (e[0] == 3) {
      mineras++;
      if (e[1] == 2) minerasSur++;
    }
  }
  double porcMinSur = mineras == 0 ? 0 : (minerasSur / mineras) * 100;

  // iii) Promedio de trabajadores por actividad (1..5)
  for (int act = 1; act <= 5; act++) {
    int suma = 0;
    int cuenta = 0;
    for (var e in empresas) {
      if (e[0] == act) {
        suma += e[2];
        cuenta++;
      }
    }
    if (cuenta == 0) {
      print("Actividad $act → sin empresas");
    } else {
      print("Actividad $act → promedio trabajadores: ${suma / cuenta}");
    }
  }

  // iv) Localización con más empresas industriales (actividad = 2)
  List<int> locCont = [0, 0, 0, 0, 0]; // índice 1-4
  for (var e in empresas) {
    if (e[0] == 2) {
      locCont[e[1]]++;
    }
  }

  int mejorLoc = 1;
  for (int i = 2; i <= 4; i++) {
    if (locCont[i] > locCont[mejorLoc]) mejorLoc = i;
  }

  print("\nRESULTADOS:");
  print("i) % agrícolas: $porcAgri%");
  print("ii) % mineras del sur: $porcMinSur%");
  print("iv) Localización con más industriales: $mejorLoc");
}






























































