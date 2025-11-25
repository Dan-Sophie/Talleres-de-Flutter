import 'dart:math';

void main() {
  int a = 3;
  int b = 2;
  int c = 1;
  int d = 0;

  if (d == 0) {
    double operacion1 = pow(a - c, 2).toDouble();
    print("El valor de D es $d; el resultado de la operación es $operacion1");
  } else if (d > 0) {
    double operacion2 = pow(a - b, 3).toDouble() / d;
    print("El valor de D es $d; el resultado de la operación es $operacion2");
  }
}




























