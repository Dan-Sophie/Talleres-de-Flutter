void main() {
  // Datos: [edad, sexo, estadoCivil, especialidad]
  // sexo: 1=hombre, 2=mujer
  // estado civil: 1=soltero, 2=casado, 3=otro
  // especialidad: 1..N (ejemplo básico)
  List<List<int>> alumnos = [
    [18, 1, 1, 1],
    [22, 2, 2, 1],
    [25, 1, 1, 2],
    [19, 2, 1, 2],
    [30, 2, 3, 1],
    [20, 1, 1, 3],
  ];

  int total = alumnos.length;

  // Promedio edad mujeres y hombres
  int sumH = 0, countH = 0;
  int sumM = 0, countM = 0;

  // Estado civil: 1=soltero, 2=casado, 3=otro
  List<int> estadoCont = [0, 0, 0, 0]; // índice 1,2,3

  // Especialidades (tomemos máximo 10)
  List<int> espCont = List.filled(11, 0);

  int mujeresAdultas = 0; // >21
  int hombresJovenes = 0; // >17 y <21

  int hombresSolteros = 0;
  int mujeresSolteras = 0;

  for (var a in alumnos) {
    int edad = a[0];
    int sexo = a[1];
    int est = a[2];
    int esp = a[3];

    // hombres y mujeres
    if (sexo == 1) {
      sumH += edad;
      countH++;
    } else {
      sumM += edad;
      countM++;
    }

    // estado civil
    estadoCont[est]++;

    // especialidad
    espCont[esp]++;

    // mujeres adultas (>21)
    if (sexo == 2 && edad > 21) mujeresAdultas++;

    // hombres jóvenes (>17 y <21)
    if (sexo == 1 && edad > 17 && edad < 21) hombresJovenes++;

    // solteros
    if (est == 1 && sexo == 1) hombresSolteros++;
    if (est == 1 && sexo == 2) mujeresSolteras++;
  }

  double promH = countH == 0 ? 0 : sumH / countH;
  double promM = countM == 0 ? 0 : sumM / countM;

  print("Promedio edad hombres: $promH");
  print("Promedio edad mujeres: $promM");
  print("Cantidad hombres: $countH");
  print("Cantidad mujeres: $countM\n");

  print("Porcentaje por estado civil:");
  for (int i = 1; i <= 3; i++) {
    print("Estado $i: ${(estadoCont[i] / total) * 100}%");
  }

  print("\nAlumnos por especialidad:");
  for (int i = 1; i < espCont.length; i++) {
    if (espCont[i] > 0) {
      print("Especialidad $i: ${espCont[i]} alumnos (${(espCont[i] / total) * 100}%)");
    }
  }

  print("\nPorcentaje mujeres adultas (>21): ${(mujeresAdultas / total) * 100}%");
  print("Porcentaje hombres jóvenes (>17 y <21): ${(hombresJovenes / total) * 100}%");

  print("\nHombres solteros: $hombresSolteros");
  print("Mujeres solteras: $mujeresSolteras");
}

































































