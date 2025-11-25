import 'dart:math';

void main() {
  int A= 5;
  int B= 6;
  int C= 7;
  
  //Verificar si es un triángulo por medio de la desigualdad triangular.
  if(A + B > C && A + C > B && B + C > A) {
    print("Es un triángulo");
  
  //Clasificación de los triángulos.
  if(A==B && B==C){
    print("Es un triángulo equilátero.");
  } else if (A==B || A==C || B==C) {
    print("Es un triángulo isósceles.");
  } else if (A != B && A!=C && B!=C) {
    print("Es un triángulo escaleno.");
  }
  
  //Calcular el semiperímetro y el área.
  double semiperimetro= (A + B + C) / 2;
  double area= sqrt(semiperimetro* (semiperimetro - A) * (semiperimetro - B) * (semiperimetro - C));
  
  print("El área del triángulo es: ${area.round()}"); 
    
  } else {
    print("No es un triángulo. No se puede hacer la operación");
  }
}






































