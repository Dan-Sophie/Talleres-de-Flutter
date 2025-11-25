void main() {
  // Datos de prueba
  List<int> numFactura = [101, 102, 103];
  List<String> clientes = ['Ana', 'Luis', 'Pedro'];
  List<double> montoFactura = [1000, 1500, 2000];
  List<DateTime> fechaCompra = [
    DateTime(2025, 10, 1),
    DateTime(2025, 10, 10),
    DateTime(2025, 11, 1)
  ];
  List<DateTime> fechaPago = [
    DateTime(2025, 12, 5),
    DateTime(2025, 11, 20),
    DateTime(2025, 11, 10)
  ];

  for (int i = 0; i < numFactura.length; i++) {
    double interesMora = 0;
    double descuento = 0;
    int dias = fechaPago[i].difference(fechaCompra[i]).inDays;

    if (dias >= 60) {
      interesMora = montoFactura[i] * 0.08;
    } else if (dias >= 31) {
      interesMora = montoFactura[i] * 0.06;
    } else if (dias <= 15) {
      descuento = montoFactura[i] * 0.02;
    }

    double montoPagar = montoFactura[i] + interesMora - descuento;

    print('Factura ${numFactura[i]} - Cliente: ${clientes[i]}');
    print('Monto factura: ${montoFactura[i]}');
    print('Interés de mora: ${interesMora.round()}');
    print('Descuento por pronto pago: ${descuento.round()}');
    print('Monto total a pagar: ${montoPagar.round()}\n');
  }
}



























































