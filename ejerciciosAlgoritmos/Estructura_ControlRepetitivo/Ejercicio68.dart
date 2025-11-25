void main() {
  int encontrados = 0;
  int numero = 1;

  while (encontrados < 3) {
    int suma = 0;

    for (int i = 1; i < numero; i++) {
      if (numero % i == 0) {
        suma += i;
      }
    }

    if (suma == numero) {
      print("Perfecto: $numero");
      encontrados++;
    }

    numero++;
  }
}





































































