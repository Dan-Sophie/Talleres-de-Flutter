void main() {
  double precio = 100000; // valor inicial del auto y del terreno
  double devaluacionAuto = 0.20; // 20% en 3 años
  double incrementoTerreno = 0.30; // 30% en 3 años

  // Cálculos
  double valorAuto = precio - (precio * devaluacionAuto);
  double valorTerreno = precio + (precio * incrementoTerreno);

  double perdida = precio - valorAuto;
  double ganancia = valorTerreno - precio;

  // Comparación
  if (perdida <= (ganancia / 2)) {
    print("Debe comprar el automóvil.");
  } else {
    print("No debe comprar el automóvil, es mejor el terreno.");
  }
}








































