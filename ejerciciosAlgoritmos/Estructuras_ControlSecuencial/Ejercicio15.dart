void main() {
  int lecturaAnterior= 35;
  int lecturaActual= 20;
  int costoKilovatio= 3000;
  
  //Calcular el consumo a partir de las lecturas.
  int consumo= lecturaAnterior - lecturaActual;
  
  //Calcular el valor a pagar.
  int totalAPagar= consumo * costoKilovatio;
  print("El total a pagar es: \$$totalAPagar pesos.");
}

















