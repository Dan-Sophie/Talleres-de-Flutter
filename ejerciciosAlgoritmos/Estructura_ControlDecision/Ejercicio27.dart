import 'dart:math';

void main() {
  int valor1= 2; 
  int valor2= 3;
  int valor3= 6;
  
  //Definir las operaciones que se pueden realizar.
  double areaTriangulo= (valor1 * valor2) / 2;
  double areaCirculo=valor2 * pow (valor1, 2).toDouble();
  int areaRectangulo= valor1 * valor2;
  
  //Manejo de condicionales para comparación de las variables.
  //A partir de la comparación se define qué figura es y su área.
  if(valor3== areaTriangulo) {
    print("La figura es un triángulo. El área del triángulo es $areaTriangulo");
  } else if(valor3== areaCirculo) {
    print("La figura es un círculo. El área del círculo es $areaCirculo");
  } else if (valor3 == areaRectangulo) {
    print("La figura es un rectángulo. El área del rectángulo es $areaRectangulo");
  } else {
    print("El valor no coincide con ninguna figura.");
  }
}





























