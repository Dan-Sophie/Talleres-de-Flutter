import 'dart:math';

void main() {
  int a= 3;
  int b= 4;
  int c= 5;
  
  //Calculamos el perímetro del triángulo utilizando la fórmula.
  double p= (a + b + c)/2; // se divide sobre 2 porque estamos calculando el semiperímetro.
  
  //Calculamos el área a partir de los cálculos anteriores.
  double area= sqrt(p*(p - a) * (p - b) * (p - c));
  print("El área del triángulo es de: $area");
}












