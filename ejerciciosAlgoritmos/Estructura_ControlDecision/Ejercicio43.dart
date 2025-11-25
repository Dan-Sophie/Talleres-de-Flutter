void main() {
  double capital = 3000; // cámbialo para probar

  double saldoFinal;
  double prestamo;

  // Decisión del préstamo
  if (capital < 0) {
    saldoFinal = 10000;
  } else if (capital <= 20000) {
    saldoFinal = 20000;
  } else {
    saldoFinal = capital;
  }

  prestamo = saldoFinal - capital;

  // Distribución del presupuesto
  double gastosFijos = 7000;
  double resto = saldoFinal - gastosFijos;

  double insumos = 0;
  double incentivos = 0;

  if (resto > 0) {
    insumos = resto / 2;
    incentivos = resto / 2;
  }

  print("Insumos: \$${insumos}");
  print("Incentivos: \$${incentivos}");
  print("Préstamo solicitado: \$${prestamo}");
}











































