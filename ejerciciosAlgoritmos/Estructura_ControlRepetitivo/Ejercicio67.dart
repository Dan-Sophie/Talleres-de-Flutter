void main() {
  int deuda = 12775;
  int pago = 100;
  int incremento = 125;
  int numPagos = 0;

  while (deuda > 0) {
    if (pago > deuda) {
      pago = deuda;
    }

    print("Pago: $pago   Pendiente: ${deuda - pago}");

    deuda -= pago;
    numPagos++;
    pago += incremento;
  }

  print("\nNúmero total de pagos: $numPagos");
  print("Monto del último pago: ${pago - incremento}");
}




































































