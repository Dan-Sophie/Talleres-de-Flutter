void main() {
  // Distancia recorrida por el cliente
  int kilometrosRecorridos = 1000;
  
  // Variable para almacenar el cobro total
  int cobroTotal;
  
  if (kilometrosRecorridos <= 300) {
    // Caso 1: hasta 300 km, pago fijo
    cobroTotal = 5000;
  } else if (kilometrosRecorridos < 1000) {
    // Caso 2: entre 301 y 999 km
    // Pago base de 5000 + 200 Bs por cada km adicional sobre 300
    cobroTotal = 5000 + 200 * (kilometrosRecorridos - 300);
  } else {
    // Caso 3: 1000 km o más
    // Pago base 5000 + 200 Bs/km por los 700 km entre 300 y 1000
    // + 150 Bs/km por cada km adicional sobre 1000
    cobroTotal = 5000 + (200 * 700) + 150 * (kilometrosRecorridos - 1000);
  }

  // Mostrar el resultado
  print("El cliente debe cancelar \$${cobroTotal} Bolívares.");
}

































