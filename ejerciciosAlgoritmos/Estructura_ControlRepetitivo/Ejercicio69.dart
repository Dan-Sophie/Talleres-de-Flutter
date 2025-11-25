void main() {
  int encontrados = 0;
  int numero = 1;

  while (encontrados < 4) {  
    int a = numero;
    int sumaA = sumaDivisores(a);

    int b = sumaA;
    int sumaB = sumaDivisores(b);

    if (sumaB == a && a != b && a < b) {
      print("Pareja amiga: $a y $b");
      encontrados++;
    }

    numero++;
  }
}

int sumaDivisores(int n) {
  int suma = 0;
  for (int i = 1; i <= n ~/ 2; i++) {
    if (n % i == 0) suma += i;
  }
  return suma;
}






































































