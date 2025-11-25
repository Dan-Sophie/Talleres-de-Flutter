void main() {
  // Datos del cliente
  String nombreCliente = "Laura Valentina";
  double montoCompra = 25000;

  // Variables para almacenar el descuento y el valor final
  double descuento = 0;
  double valorFinal = 0;

  // Evaluar el monto de la compra y aplicar el descuento correspondiente
  if (montoCompra < 500) {
    // Sin descuento
    valorFinal = montoCompra;
    print("No hay descuento. El valor total es de \$$valorFinal.");
  } else if (montoCompra >= 500 && montoCompra <= 1000) {
    // 5% de descuento
    descuento = montoCompra * 0.05;
    valorFinal = montoCompra - descuento;
  } else if (montoCompra > 1000 && montoCompra <= 7000) {
    // 11% de descuento
    descuento = montoCompra * 0.11;
    valorFinal = montoCompra - descuento;
  } else if (montoCompra > 7000 && montoCompra <= 15000) {
    // 18% de descuento
    descuento = montoCompra * 0.18;
    valorFinal = montoCompra - descuento;
  } else if (montoCompra > 15000) {
    // 25% de descuento
    descuento = montoCompra * 0.25;
    valorFinal = montoCompra - descuento;
  }

  // Mostrar los resultados
  print("Cliente: $nombreCliente");
  print("Monto de la compra: \$$montoCompra");
  print("Descuento aplicado: \$$descuento");
  print("Monto a pagar: \$$valorFinal");
}


































