void main() {
  double descuento= 0.15;
  int precioCompra= 1600;
  
  //Calculamos cuánto deberá pagar el cliente con descuento incluído.
  double descuentoAplicado= precioCompra * descuento;
  double precioFinal= precioCompra - descuentoAplicado;
  print("El dinero total a pagar es de: \$${precioFinal.round()} pesos.");
}












