void main() {
  int dia = 12;
  int mes = 12;
  int year = 1988;

  int edad = 2025 - year; 

  if ((mes == 11 && dia >= 22) || (mes == 12 && dia <= 21)) {
    print("Su signo es Sagitario. Su edad es: $edad años.");
  } else if ((mes == 12 && dia >= 22) || (mes == 1 && dia <= 20)) {
    print("Su signo es Capricornio. Su edad es: $edad años.");
  } else if ((mes == 1 && dia >= 21) || (mes == 2 && dia <= 19)) {
    print("Su signo es Acuario. Su edad es: $edad años.");
  } else if ((mes == 2 && dia >= 20) || (mes == 3 && dia <= 20)) {
    print("Su signo es Piscis. Su edad es: $edad años.");
  } else if ((mes == 3 && dia >= 21) || (mes == 4 && dia <= 20)) {
    print("Su signo es Aries. Su edad es: $edad años.");
  } else if ((mes == 4 && dia >= 21) || (mes == 5 && dia <= 21)) {
    print("Su signo es Tauro. Su edad es: $edad años.");
  } else if ((mes == 5 && dia >= 22) || (mes == 6 && dia <= 21)) {
    print("Su signo es Géminis. Su edad es: $edad años.");
  } else if ((mes == 6 && dia >= 22) || (mes == 7 && dia <= 22)) {
    print("Su signo es Cáncer. Su edad es: $edad años.");
  } else if ((mes == 7 && dia >= 23) || (mes == 8 && dia <= 23)) {
    print("Su signo es Leo. Su edad es: $edad años.");
  } else if ((mes == 8 && dia >= 24) || (mes == 9 && dia <= 22)) {
    print("Su signo es Virgo. Su edad es: $edad años.");
  } else if ((mes == 9 && dia >= 23) || (mes == 10 && dia <= 22)) {
    print("Su signo es Libra. Su edad es: $edad años.");
  } else if ((mes == 10 && dia >= 23) || (mes == 11 && dia <= 21)) {
    print("Su signo es Escorpión. Su edad es: $edad años.");
  } else {
    print("Fecha inválida.");
  }
}







































