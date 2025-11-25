import 'dart:math';

void main() {
  int a = 2;
  int b = 9;
  int c = 4;

  // Cálculo del discriminante: d = b² - 4ac
  int d = (b * b) - (4 * a * c);

  // Caso 1: d > 0 → dos soluciones reales
  if (d > 0) {
    double raiz = sqrt(d);  // √d

    double x1 = (-b + raiz) / (2 * a);
    double x2 = (-b - raiz) / (2 * a);

    print("El valor de d es $d → dos soluciones reales.");
    print("x1 = $x1");
    print("x2 = $x2");
  }

  // Caso 2: d == 0 → una solución real doble
  else if (d == 0) {
    double x = (-b) / (2 * a);

    print("El valor de d es $d → una solución real doble.");
    print("x = $x");
  }

  // Caso 3: d < 0 → no tiene soluciones reales
  else {
    print("El valor de d es $d → no existen soluciones reales.");
  }
}













































