void main() {
  // grupos → alumnos → materias → 3 notas
  var datos = [
    [
      [
        [8.0, 9.0, 10.0],
        [7.0, 8.0, 9.0]
      ],
      [
        [10.0, 9.0, 10.0],
        [9.0, 9.0, 8.0]
      ]
    ],
    [
      [
        [6.0, 7.0, 8.0],
        [7.0, 7.0, 7.0]
      ],
      [
        [9.0, 9.0, 9.0],
        [8.0, 8.0, 9.0],
        [10.0, 10.0, 9.0]
      ],
      [
        [7.0, 8.0, 7.0]
      ]
    ]
  ];

  double sumaGeneral = 0;
  int totalGrupos = datos.length;

  for (int g = 0; g < datos.length; g++) {
    double sumaGrupo = 0;
    int alumnosGrupo = datos[g].length;

    print("\nGrupo ${g + 1}");

    for (int a = 0; a < alumnosGrupo; a++) {
      double sumaAlumno = 0;
      int materias = datos[g][a].length;

      for (int m = 0; m < materias; m++) {
        var notas = datos[g][a][m];
        double sumaMateria = notas[0] + notas[1] + notas[2];
        double promMateria = sumaMateria / 3;
        sumaAlumno += promMateria;
      }

      double promAlumno = sumaAlumno / materias;
      print("Alumno ${a + 1}: promedio = ${promAlumno.round()}");

      sumaGrupo += promAlumno;
    }

    double promGrupo = sumaGrupo / alumnosGrupo;
    print("Promedio del grupo: ${promGrupo.round()}");

    sumaGeneral += promGrupo;
  }

  double promGeneral = sumaGeneral / totalGrupos;
  print("\nPROMEDIO GENERAL DE TODOS LOS GRUPOS");
  print("Promedio general: ${promGeneral.round()}");
}




















































































