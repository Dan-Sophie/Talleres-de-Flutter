import 'dart:math';

void main() {
  int P = 10;
  int Q = 5;

  num resultado = pow(P, 3) + pow(Q, 4) - (2 * pow(P, 2));

  if (resultado > 680) {
    print("Los valores de P y Q satisfacen la expresión.");
    print("P = $P, Q = $Q");
  } else {
    print("Los valores de P y Q no satisfacen la expresión.");
  }
}


































