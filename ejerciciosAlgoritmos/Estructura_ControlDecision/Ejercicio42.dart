void main() {
  int edad = 19; // en años
  String sexo = "mujer";
  double hemoglobina = 30;

  double min = 0;
  double max = 0;

  if (edad <= 1) { // 0 - 1 año
    min = 13;
    max = 26;
  } else if (edad <= 6) { // 1 - 6 años
    min = 11.5;
    max = 15;
  } else if (edad <= 10) { // 6 - 10 años
    min = 12.6;
    max = 15.5;
  } else if (edad <= 15) { // 10 - 15 años
    min = 13;
    max = 15.5;
  } else if (sexo == "mujer") { // mayores de 15
    min = 12;
    max = 16;
  } else if (sexo == "hombre") {
    min = 14;
    max = 18;
  }

  if (hemoglobina < min) {
    print("Tiene anemia.");
  } else {
    print("No tiene anemia.");
  }
}










































