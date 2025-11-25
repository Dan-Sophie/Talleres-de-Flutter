void main() {
  double suma = 0;
  double termino = 1;
  int n = 0;

  while (suma < 1.99) {
    suma += termino;
    termino = termino / 2;
    n++;
  }

  print("Número de términos: $n");
  print("Suma aproximada: $suma");
}

































































