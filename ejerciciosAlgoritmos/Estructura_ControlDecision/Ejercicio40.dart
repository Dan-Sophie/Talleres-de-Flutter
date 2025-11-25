void main() {
  int lecturaAnterior = 200;
  int lecturaActual = 400;

  // La diferencia debe ser lecturaActual - lecturaAnterior,
  // porque el consumo es lo que aumentó.
  int consumo = lecturaActual - lecturaAnterior;

  double montoAPagar = 0; // Inicializa la variable

  if (consumo >= 0 && consumo <= 100) {
    montoAPagar = consumo * 2.622; // Usa punto decimal, no coma
  } else if (consumo >= 101 && consumo <= 300) {
    montoAPagar = consumo * 79.78;
  } else if (consumo >= 301 && consumo <= 500) {
    montoAPagar = consumo * 89.52;
  } else if (consumo > 500) {
    montoAPagar = consumo * 97.95;
  }

  print("El monto total a pagar es de \$${montoAPagar.round()}");
}









































