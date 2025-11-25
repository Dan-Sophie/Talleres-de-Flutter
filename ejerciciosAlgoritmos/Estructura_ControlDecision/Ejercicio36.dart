void main() {
  int cantidad = 138760; // Monto total a desglosar
  List<int> billetes = [50000, 20000, 10000, 5000, 2000, 1000, 500, 100, 50, 20, 10];

  print("Cantidad total: $cantidad Bs");
  print("Desglose:");

  // Recorremos cada tipo de billete
  for (int valor in billetes) {
    int cantidadBilletes = cantidad ~/ valor; // División entera: cuántos billetes de este valor caben
    cantidad = cantidad % valor; // Actualizamos la cantidad restante

    // Solo mostramos si hay al menos 1 billete de ese tipo
    if (cantidadBilletes > 0) {
      print("$cantidadBilletes billete(s) de $valor Bs");
    }
  }
}





































